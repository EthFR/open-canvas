import { DEVICE_AUTH_OOB_REDIRECT_URI } from "@ha/shared";
import { z } from "zod";

const clientTypeSchema = z.enum(["desktop", "extension", "cli", "web"]);

/** Loopback http URL or the OOB URN used by CLI paste-code sign-in. */
const deviceAuthRedirectUriSchema = z.union([
  z.url("Invalid redirectUri"),
  z.literal(DEVICE_AUTH_OOB_REDIRECT_URI),
]);

const deviceLoginStatusSchema = z.enum([
  "user_with_password",
  "user_no_password",
  "migrated_new",
]);

/** PKCE S256 code_challenge / code_verifier (RFC 7636). */
const pkceValueSchema = z
  .string()
  .regex(
    /^[A-Za-z0-9\-._~]{43,128}$/,
    "Must be a base64url string between 43 and 128 characters",
  );

const deviceAuthSessionResponseSchema = z.object({
  sessionToken: z.string().min(1),
  email: z.email(),
  hasSetPassword: z.boolean(),
  needsCompletion: z.boolean(),
  slug: z.string().optional(),
  profileUrl: z.string().optional(),
  status: deviceLoginStatusSchema,
});

/**
 * POST /api/auth/device-auth/start — native client starts a browser sign-in
 * request (PKCE + localhost redirect URI).
 */
export const deviceAuthStartApi = {
  method: "POST" as const,
  path: "/api/auth/device-auth/start",
  bodySchema: z.object({
    codeChallenge: pkceValueSchema,
    redirectUri: deviceAuthRedirectUriSchema,
    deviceId: z.string().min(1, "deviceId is required"),
    clientType: clientTypeSchema,
    clientHost: z.string().optional(),
    extensionHost: z.string().optional(),
  }),
  responseSchema: z.object({
    requestId: z.string().min(1),
    loginUrl: z.string().min(1),
  }),
} as const;

export type DeviceAuthStartResponse = z.infer<
  typeof deviceAuthStartApi.responseSchema
>;

/**
 * POST /api/auth/device-auth/token — native client exchanges an authorization
 * code + PKCE verifier for a device session JWT.
 */
export const deviceAuthTokenApi = {
  method: "POST" as const,
  path: "/api/auth/device-auth/token",
  bodySchema: z.object({
    code: z.string().min(1, "code is required"),
    codeVerifier: pkceValueSchema,
    deviceId: z.string().min(1, "deviceId is required"),
    clientType: clientTypeSchema,
  }),
  responseSchema: deviceAuthSessionResponseSchema,
} as const;

export type DeviceAuthTokenResponse = z.infer<
  typeof deviceAuthTokenApi.responseSchema
>;

/**
 * POST /api/auth/device-auth/device-code — start an RFC 8628 device-code grant
 * (no loopback; suitable for VS Code Remote / constrained hosts).
 */
export const deviceAuthDeviceCodeStartApi = {
  method: "POST" as const,
  path: "/api/auth/device-auth/device-code",
  bodySchema: z.object({
    deviceId: z.string().min(1, "deviceId is required"),
    clientType: clientTypeSchema,
    clientHost: z.string().optional(),
    extensionHost: z.string().optional(),
  }),
  responseSchema: z.object({
    deviceCode: z.string().min(1),
    userCode: z.string().min(1),
    verificationUri: z.string().min(1),
    verificationUriComplete: z.string().min(1),
    expiresIn: z.number().int().positive(),
    interval: z.number().int().positive(),
  }),
} as const;

export type DeviceAuthDeviceCodeStartResponse = z.infer<
  typeof deviceAuthDeviceCodeStartApi.responseSchema
>;

/**
 * POST /api/auth/device-auth/device-code/token — poll until the user authorizes
 * the device code on the web, then receive a device session JWT.
 *
 * Pending polls return HTTP 400 with `{ error: "authorization_pending" }`
 * (RFC 8628). Approved polls return the same session body as /token.
 */
export const deviceAuthDeviceCodePollApi = {
  method: "POST" as const,
  path: "/api/auth/device-auth/device-code/token",
  bodySchema: z.object({
    deviceCode: z.string().min(1, "deviceCode is required"),
    deviceId: z.string().min(1, "deviceId is required"),
    clientType: clientTypeSchema,
  }),
  /** Successful (authorized) response body. */
  responseSchema: deviceAuthSessionResponseSchema,
  pendingErrorSchema: z.object({
    error: z.enum(["authorization_pending", "slow_down", "expired_token"]),
    interval: z.number().int().positive().optional(),
    message: z.string().optional(),
  }),
} as const;
