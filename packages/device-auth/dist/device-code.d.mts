import { DeviceAuthTokenResponse } from "@ha/api";
import { ClientType, SignInViaWebOptions, SignInViaWebProgress } from "@ha/shared";
//#region src/device-code.d.ts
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
export declare class WebAuthCancelledError extends Error {
  constructor();
}
export declare class WebAuthTimeoutError extends Error {
  constructor();
}
/**
 * RFC 8628 device-code grant: show a user code, open the verification URL,
 * and poll until the browser session authorizes the device.
 */
export declare function startDeviceCodeAuth(options: StartWebAuthOptions): WebAuthHandle;
/**
 * Maps a finished sign-in to the ResourceDevice signInViaWeb shape, and
 * cancel/timeout to IPCError codes the editor can check across the IPC
 * boundary.
 */
export declare function toHostWebAuthResult(handle: WebAuthHandle): Promise<HostWebAuthResult>;
//#endregion
//# sourceMappingURL=device-code.d.mts.map