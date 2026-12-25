import { apiRequest, deviceAuthDeviceCodePollApi, deviceAuthDeviceCodeStartApi, getValidationErrors } from "@ha/api";
import { IPCError, WEB_AUTH_DEVICE_CODE_TIMEOUT_MS } from "@ha/shared";
//#region src/device-code.ts
/**
* Device-code web sign-in (RFC 8628), without Node imports so the browser
* editor can use it too: an embedded editor can't open a login tab that
* shares its storage, so it shows a code and polls the API instead.
*/
var WebAuthCancelledError = class extends Error {
	constructor() {
		super("Web authentication was cancelled");
		this.name = "WebAuthCancelledError";
	}
};
var WebAuthTimeoutError = class extends Error {
	constructor() {
		super("Web authentication timed out");
		this.name = "WebAuthTimeoutError";
	}
};
/**
* RFC 8628 device-code grant: show a user code, open the verification URL,
* and poll until the browser session authorizes the device.
*/
function startDeviceCodeAuth(options) {
	const timeoutMs = options.timeoutMs ?? WEB_AUTH_DEVICE_CODE_TIMEOUT_MS;
	let timeoutId;
	let pollTimeoutId;
	let cancelled = false;
	let settled = false;
	const cleanup = () => {
		if (timeoutId) {
			clearTimeout(timeoutId);
			timeoutId = void 0;
		}
		if (pollTimeoutId) {
			clearTimeout(pollTimeoutId);
			pollTimeoutId = void 0;
		}
	};
	let rejectPromise;
	return {
		promise: new Promise((resolve, reject) => {
			rejectPromise = reject;
			const fail = (error) => {
				if (settled) return;
				settled = true;
				cleanup();
				reject(error);
			};
			const succeed = (result) => {
				if (settled) return;
				settled = true;
				cleanup();
				resolve(result);
			};
			timeoutId = setTimeout(() => {
				fail(new WebAuthTimeoutError());
			}, timeoutMs);
			(async () => {
				try {
					const startResponse = await apiRequest({
						api: deviceAuthDeviceCodeStartApi,
						body: {
							deviceId: options.deviceId,
							clientType: options.clientType,
							clientHost: options.clientHost,
							extensionHost: options.extensionHost
						},
						config: { baseUrl: options.apiBaseUrl }
					});
					const startJson = await startResponse.json().catch(() => ({}));
					if (settled) return;
					if (!startResponse.ok) throw new Error(startJson.message ?? "Failed to start device-code sign-in");
					const parsedStart = deviceAuthDeviceCodeStartApi.responseSchema.safeParse(startJson);
					if (!parsedStart.success) throw new Error(`Invalid device-code response: ${getValidationErrors(parsedStart)}`);
					const started = parsedStart.data;
					options.onProgress?.({
						mode: "device_code",
						userCode: started.userCode,
						verificationUri: started.verificationUri,
						verificationUriComplete: started.verificationUriComplete,
						expiresIn: started.expiresIn
					});
					const verificationUrl = new URL(started.verificationUriComplete, options.webBaseUrl).toString();
					await options.openExternal(verificationUrl);
					if (settled) return;
					let intervalMs = Math.max(1, started.interval) * 1e3;
					const poll = async () => {
						if (cancelled || settled) return;
						try {
							const pollResponse = await apiRequest({
								api: deviceAuthDeviceCodePollApi,
								body: {
									deviceCode: started.deviceCode,
									deviceId: options.deviceId,
									clientType: options.clientType
								},
								config: { baseUrl: options.apiBaseUrl }
							});
							const pollJson = await pollResponse.json().catch(() => ({}));
							if (pollResponse.ok) {
								const parsed = deviceAuthDeviceCodePollApi.responseSchema.safeParse(pollJson);
								if (!parsed.success) {
									fail(/* @__PURE__ */ new Error(`Invalid device-code token response: ${getValidationErrors(parsed)}`));
									return;
								}
								succeed(parsed.data);
								return;
							}
							const pending = deviceAuthDeviceCodePollApi.pendingErrorSchema.safeParse(pollJson);
							if (pending.success) {
								if (pending.data.error === "expired_token") {
									fail(new Error(pending.data.message ?? "Device code expired"));
									return;
								}
								if (pending.data.error === "slow_down" && pending.data.interval) intervalMs = Math.max(1, pending.data.interval) * 1e3;
								pollTimeoutId = setTimeout(() => {
									poll();
								}, intervalMs);
								return;
							}
							fail(new Error(pollJson.message ?? "Failed to poll device-code status"));
						} catch (error) {
							if (cancelled) {
								fail(new WebAuthCancelledError());
								return;
							}
							fail(error instanceof Error ? error : new Error(String(error)));
						}
					};
					pollTimeoutId = setTimeout(() => {
						poll();
					}, intervalMs);
				} catch (error) {
					if (cancelled) {
						fail(new WebAuthCancelledError());
						return;
					}
					fail(error instanceof Error ? error : new Error(String(error)));
				}
			})();
		}),
		cancel: () => {
			if (settled) return;
			cancelled = true;
			settled = true;
			cleanup();
			rejectPromise?.(new WebAuthCancelledError());
		}
	};
}
/**
* Maps a finished sign-in to the ResourceDevice signInViaWeb shape, and
* cancel/timeout to IPCError codes the editor can check across the IPC
* boundary.
*/
async function toHostWebAuthResult(handle) {
	try {
		const result = await handle.promise;
		return {
			email: result.email,
			token: result.sessionToken,
			slug: result.slug,
			profileUrl: result.profileUrl
		};
	} catch (error) {
		if (error instanceof WebAuthCancelledError) throw new IPCError("WEB_AUTH_CANCELLED", error.message);
		if (error instanceof WebAuthTimeoutError) throw new IPCError("WEB_AUTH_TIMEOUT", error.message);
		throw error;
	}
}
//#endregion
export { WebAuthCancelledError, WebAuthTimeoutError, startDeviceCodeAuth, toHostWebAuthResult };

//# sourceMappingURL=device-code.mjs.map