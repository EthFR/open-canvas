/**
 * Device-code web sign-in (RFC 8628), without Node imports so the browser
 * editor can use it too: an embedded editor can't open a login tab that
 * shares its storage, so it shows a code and polls the API instead.
 */
import {
  apiRequest,
  type DeviceAuthTokenResponse,
  deviceAuthDeviceCodePollApi,
  deviceAuthDeviceCodeStartApi,
  getValidationErrors,
} from "@ha/api";
import type {
  ClientType,
  SignInViaWebOptions,
  SignInViaWebProgress,
} from "@ha/shared";
import { IPCError, WEB_AUTH_DEVICE_CODE_TIMEOUT_MS } from "@ha/shared";

export interface StartWebAuthOptions extends SignInViaWebOptions {
  openExternal: (url: string) => void | Promise<void>;
  deviceId: string;
  clientType: ClientType;
  clientHost?: string;
  extensionHost?: string;
  timeoutMs?: number;
  onProgress?: (progress: SignInViaWebProgress) => void;
  /**
   * Required for `mode: "oob"`: prompt the user for the authorization code
   * shown in the browser after consent.
   */
  readAuthorizationCode?: () => Promise<string>;
}

/** Cancellable in-flight auth; hosts keep the handle so Cancel can abort the wait. */
export interface WebAuthHandle {
  promise: Promise<DeviceAuthTokenResponse>;
  cancel: () => void;
}

export type HostWebAuthResult = {
  email: string;
  token: string;
  slug?: string;
  profileUrl?: string;
};

export class WebAuthCancelledError extends Error {
  constructor() {
    super("Web authentication was cancelled");
    this.name = "WebAuthCancelledError";
  }
}

export class WebAuthTimeoutError extends Error {
  constructor() {
    super("Web authentication timed out");
    this.name = "WebAuthTimeoutError";
  }
}

/**
 * RFC 8628 device-code grant: show a user code, open the verification URL,
 * and poll until the browser session authorizes the device.
 */
export function startDeviceCodeAuth(
  options: StartWebAuthOptions,
): WebAuthHandle {
  const timeoutMs = options.timeoutMs ?? WEB_AUTH_DEVICE_CODE_TIMEOUT_MS;

  let timeoutId: ReturnType<typeof setTimeout> | undefined;
  let pollTimeoutId: ReturnType<typeof setTimeout> | undefined;
  let cancelled = false;
  let settled = false;

  const cleanup = () => {
    if (timeoutId) {
      clearTimeout(timeoutId);
      timeoutId = undefined;
    }
    if (pollTimeoutId) {
      clearTimeout(pollTimeoutId);
      pollTimeoutId = undefined;
    }
  };

  let rejectPromise: ((error: Error) => void) | undefined;

  const promise = new Promise<DeviceAuthTokenResponse>((resolve, reject) => {
    rejectPromise = reject;

    const fail = (error: Error) => {
      if (settled) {
        return;
      }
      settled = true;
      cleanup();
      reject(error);
    };

    const succeed = (result: DeviceAuthTokenResponse) => {
      if (settled) {
        return;
      }
      settled = true;
      cleanup();
      resolve(result);
    };

    timeoutId = setTimeout(() => {
      fail(new WebAuthTimeoutError());
    }, timeoutMs);

    void (async () => {
      try {
        const startResponse = await apiRequest({
          api: deviceAuthDeviceCodeStartApi,
          body: {
            deviceId: options.deviceId,
            clientType: options.clientType,
            clientHost: options.clientHost,
            extensionHost: options.extensionHost,
          },
          config: { baseUrl: options.apiBaseUrl },
        });

        const startJson = await startResponse.json().catch(() => ({}));
        // Cancelled or timed out while the request was in flight.
        if (settled) {
          return;
        }
        if (!startResponse.ok) {
          const data = startJson as { message?: string };
          throw new Error(
            data.message ?? "Failed to start device-code sign-in",
          );
        }

        const parsedStart =
          deviceAuthDeviceCodeStartApi.responseSchema.safeParse(startJson);
        if (!parsedStart.success) {
          throw new Error(
            `Invalid device-code response: ${getValidationErrors(parsedStart)}`,
          );
        }

        const started = parsedStart.data;
        // Surface code + URLs to the editor UI before opening the browser.
        options.onProgress?.({
          mode: "device_code",
          userCode: started.userCode,
          verificationUri: started.verificationUri,
          verificationUriComplete: started.verificationUriComplete,
          expiresIn: started.expiresIn,
        });

        const verificationUrl = new URL(
          started.verificationUriComplete,
          options.webBaseUrl,
        ).toString();
        await options.openExternal(verificationUrl);
        if (settled) {
          return;
        }

        let intervalMs = Math.max(1, started.interval) * 1000;

        const poll = async () => {
          if (cancelled || settled) {
            return;
          }

          try {
            const pollResponse = await apiRequest({
              api: deviceAuthDeviceCodePollApi,
              body: {
                deviceCode: started.deviceCode,
                deviceId: options.deviceId,
                clientType: options.clientType,
              },
              config: { baseUrl: options.apiBaseUrl },
            });

            const pollJson = await pollResponse.json().catch(() => ({}));

            if (pollResponse.ok) {
              const parsed =
                deviceAuthDeviceCodePollApi.responseSchema.safeParse(pollJson);
              if (!parsed.success) {
                fail(
                  new Error(
                    `Invalid device-code token response: ${getValidationErrors(parsed)}`,
                  ),
                );
                return;
              }
              succeed(parsed.data);
              return;
            }

            // 400 + authorization_pending / slow_down is expected until the user confirms.
            const pending =
              deviceAuthDeviceCodePollApi.pendingErrorSchema.safeParse(
                pollJson,
              );
            if (pending.success) {
              if (pending.data.error === "expired_token") {
                fail(new Error(pending.data.message ?? "Device code expired"));
                return;
              }
              if (pending.data.error === "slow_down" && pending.data.interval) {
                intervalMs = Math.max(1, pending.data.interval) * 1000;
              }
              pollTimeoutId = setTimeout(() => {
                void poll();
              }, intervalMs);
              return;
            }

            const data = pollJson as { message?: string };
            fail(
              new Error(data.message ?? "Failed to poll device-code status"),
            );
          } catch (error) {
            if (cancelled) {
              fail(new WebAuthCancelledError());
              return;
            }
            fail(error instanceof Error ? error : new Error(String(error)));
          }
        };

        pollTimeoutId = setTimeout(() => {
          void poll();
        }, intervalMs);
      } catch (error) {
        if (cancelled) {
          fail(new WebAuthCancelledError());
          return;
        }
        fail(error instanceof Error ? error : new Error(String(error)));
      }
    })();
  });

  return {
    promise,
    cancel: () => {
      if (settled) {
        return;
      }
      cancelled = true;
      settled = true;
      cleanup();
      rejectPromise?.(new WebAuthCancelledError());
    },
  };
}

/**
 * Maps a finished sign-in to the ResourceDevice signInViaWeb shape, and
 * cancel/timeout to IPCError codes the editor can check across the IPC
 * boundary.
 */
export async function toHostWebAuthResult(
  handle: WebAuthHandle,
): Promise<HostWebAuthResult> {
  try {
    const result = await handle.promise;
    return {
      email: result.email,
      token: result.sessionToken,
      slug: result.slug,
      profileUrl: result.profileUrl,
    };
  } catch (error) {
    if (error instanceof WebAuthCancelledError) {
      throw new IPCError("WEB_AUTH_CANCELLED", error.message);
    }
    if (error instanceof WebAuthTimeoutError) {
      throw new IPCError("WEB_AUTH_TIMEOUT", error.message);
    }
    throw error;
  }
}
