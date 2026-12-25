import { WebAuthCancelledError, WebAuthTimeoutError, startDeviceCodeAuth, toHostWebAuthResult } from "./device-code.mjs";
import * as crypto from "node:crypto";
import * as http from "node:http";
import { apiRequest, deviceAuthStartApi, deviceAuthTokenApi, getValidationErrors } from "@ha/api";
import { DEVICE_AUTH_LOCAL_CALLBACK_PATH, DEVICE_AUTH_OOB_REDIRECT_URI, WEB_AUTH_TIMEOUT_MS } from "@ha/shared";
//#region src/index.ts
/**
* Native-host web sign-in for desktop / VS Code / CLI.
*
* Grants that end in a device JWT via set-session:
* - Loopback (RFC 8252): PKCE auth code redirected to 127.0.0.1; preferred locally.
* - Device code (RFC 8628): user code + poll; for remotes / when loopback fails.
* - OOB: PKCE auth code shown in the browser for paste into the CLI (no poll).
*
* Hosts call `runHostWebAuth` and only supply openExternal + device metadata.
* The device-code grant lives in `./device-code`, which has no Node imports,
* so the browser editor can use it too (`@ha/device-auth/device-code`).
*/
/** S256 PKCE pair: verifier stays on the device; only the challenge is sent to start. */
function generatePkcePair() {
	const codeVerifier = crypto.randomBytes(32).toString("base64url");
	return {
		codeVerifier,
		codeChallenge: crypto.createHash("sha256").update(codeVerifier).digest().toString("base64url")
	};
}
function generateOAuthState() {
	return crypto.randomBytes(16).toString("base64url");
}
/**
* Authorization Code + PKCE with loopback redirect.
* Binds an ephemeral localhost server, opens the browser, waits for ?code=&state=,
* then exchanges the code for a device JWT. The JWT never appears in the browser URL.
*/
function startWebAuth(options) {
	const timeoutMs = options.timeoutMs ?? WEB_AUTH_TIMEOUT_MS;
	const pkce = generatePkcePair();
	const state = generateOAuthState();
	let server;
	let timeoutId;
	let cancelled = false;
	let settled = false;
	const cleanup = () => {
		if (timeoutId) {
			clearTimeout(timeoutId);
			timeoutId = void 0;
		}
		if (server) {
			server.close();
			server = void 0;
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
					const bound = await listenOnEphemeralPort((req, res) => {
						handleCallback(req, res, {
							expectedState: state,
							completeUrl: new URL("/device-auth/complete", options.webBaseUrl).toString(),
							onSuccess: (code) => {
								exchangeToken({
									apiBaseUrl: options.apiBaseUrl,
									code,
									codeVerifier: pkce.codeVerifier,
									deviceId: options.deviceId,
									clientType: options.clientType
								}).then(succeed).catch(fail);
							},
							onError: fail
						});
					});
					if (settled) {
						bound.server.close();
						return;
					}
					server = bound.server;
					const redirectUri = `http://127.0.0.1:${bound.port}${DEVICE_AUTH_LOCAL_CALLBACK_PATH}`;
					const startResponse = await apiRequest({
						api: deviceAuthStartApi,
						body: {
							codeChallenge: pkce.codeChallenge,
							redirectUri,
							deviceId: options.deviceId,
							clientType: options.clientType,
							clientHost: options.clientHost,
							extensionHost: options.extensionHost
						},
						config: { baseUrl: options.apiBaseUrl }
					});
					const startJson = await startResponse.json().catch(() => ({}));
					if (settled) return;
					if (!startResponse.ok) throw new Error(startJson.message ?? "Failed to start web authentication");
					const parsedStart = deviceAuthStartApi.responseSchema.safeParse(startJson);
					if (!parsedStart.success) throw new Error(`Invalid start response: ${getValidationErrors(parsedStart)}`);
					const browserUrl = new URL(parsedStart.data.loginUrl, options.webBaseUrl);
					browserUrl.searchParams.set("state", state);
					await options.openExternal(browserUrl.toString());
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
* Host-side wrapper: runs loopback, device-code, or OOB web auth, maps the token
* response to the ResourceDevice signInViaWeb shape, and converts cancel/timeout
* into IPCError codes the editor can check across the IPC boundary.
*/
async function runHostWebAuth(options, onHandle) {
	const handle = options.mode === "device_code" ? startDeviceCodeAuth(options) : options.mode === "oob" ? startOobAuth(options) : startWebAuth(options);
	onHandle(handle);
	return toHostWebAuthResult(handle);
}
/**
* Authorization Code + PKCE with out-of-band code delivery (CLI).
* Opens the browser for consent; the user pastes the shown code into the host.
*/
function startOobAuth(options) {
	const timeoutMs = options.timeoutMs ?? WEB_AUTH_TIMEOUT_MS;
	const readAuthorizationCode = options.readAuthorizationCode;
	if (!readAuthorizationCode) throw new Error("readAuthorizationCode is required for OOB web auth");
	const pkce = generatePkcePair();
	const state = generateOAuthState();
	let timeoutId;
	let cancelled = false;
	let settled = false;
	const cleanup = () => {
		if (timeoutId) {
			clearTimeout(timeoutId);
			timeoutId = void 0;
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
						api: deviceAuthStartApi,
						body: {
							codeChallenge: pkce.codeChallenge,
							redirectUri: DEVICE_AUTH_OOB_REDIRECT_URI,
							deviceId: options.deviceId,
							clientType: options.clientType,
							clientHost: options.clientHost,
							extensionHost: options.extensionHost
						},
						config: { baseUrl: options.apiBaseUrl }
					});
					const startJson = await startResponse.json().catch(() => ({}));
					if (settled) return;
					if (!startResponse.ok) throw new Error(startJson.message ?? "Failed to start web authentication");
					const parsedStart = deviceAuthStartApi.responseSchema.safeParse(startJson);
					if (!parsedStart.success) throw new Error(`Invalid start response: ${getValidationErrors(parsedStart)}`);
					const browserUrl = new URL(parsedStart.data.loginUrl, options.webBaseUrl);
					browserUrl.searchParams.set("state", state);
					const browserUrlString = browserUrl.toString();
					options.onProgress?.({
						mode: "oob",
						verificationUri: parsedStart.data.loginUrl,
						verificationUriComplete: browserUrlString
					});
					await options.openExternal(browserUrlString);
					if (cancelled || settled) return;
					const code = (await readAuthorizationCode()).trim();
					if (cancelled || settled) return;
					if (!code) throw new Error("Authorization code is required");
					const result = await exchangeToken({
						apiBaseUrl: options.apiBaseUrl,
						code,
						codeVerifier: pkce.codeVerifier,
						deviceId: options.deviceId,
						clientType: options.clientType
					});
					succeed(result);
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
/** Trade the one-time auth code + PKCE verifier for the device session JWT. */
async function exchangeToken(options) {
	const response = await apiRequest({
		api: deviceAuthTokenApi,
		body: {
			code: options.code,
			codeVerifier: options.codeVerifier,
			deviceId: options.deviceId,
			clientType: options.clientType
		},
		config: { baseUrl: options.apiBaseUrl }
	});
	const json = await response.json().catch(() => ({}));
	if (!response.ok) throw new Error(json.message ?? "Failed to exchange authorization code");
	const parsed = deviceAuthTokenApi.responseSchema.safeParse(json);
	if (!parsed.success) throw new Error(`Invalid token response: ${getValidationErrors(parsed)}`);
	return parsed.data;
}
/** Bind 127.0.0.1:0 so the OS assigns an unused port for the OAuth redirect. */
function listenOnEphemeralPort(handler) {
	return new Promise((resolve, reject) => {
		const server = http.createServer(handler);
		server.on("error", reject);
		server.listen(0, "127.0.0.1", () => {
			const address = server.address();
			if (!address || typeof address === "string") {
				server.close();
				reject(/* @__PURE__ */ new Error("Failed to bind localhost callback server"));
				return;
			}
			resolve({
				server,
				port: address.port
			});
		});
	});
}
/**
* Loopback redirect target: validate state, 302 the browser to pen.dev/complete,
* then continue token exchange asynchronously via onSuccess.
*/
function handleCallback(req, res, options) {
	try {
		if (req.method !== "GET" || !req.url) {
			res.writeHead(404);
			res.end();
			return;
		}
		const url = new URL(req.url, "http://127.0.0.1");
		if (url.pathname !== DEVICE_AUTH_LOCAL_CALLBACK_PATH) {
			res.writeHead(404);
			res.end();
			return;
		}
		const code = url.searchParams.get("code")?.trim();
		const state = url.searchParams.get("state")?.trim();
		if (!code || !state || state !== options.expectedState) {
			const errorUrl = new URL(options.completeUrl);
			errorUrl.searchParams.set("error", "invalid_request");
			res.writeHead(302, { Location: errorUrl.toString() });
			res.end();
			options.onError(/* @__PURE__ */ new Error("Invalid OAuth callback"));
			return;
		}
		res.writeHead(302, { Location: options.completeUrl });
		res.end();
		options.onSuccess(code);
	} catch (error) {
		options.onError(error instanceof Error ? error : new Error(String(error)));
	}
}
//#endregion
export { runHostWebAuth };

//# sourceMappingURL=index.mjs.map