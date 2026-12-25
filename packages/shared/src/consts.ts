/** Maximum duration a client can remain offline before forced sign-out. */
export const MAX_OFFLINE_MS = 24 * 60 * 60 * 1000; // 24 hours

/** How long the native app waits for browser-based sign-in to complete. */
export const WEB_AUTH_TIMEOUT_MS = 5 * 60 * 1000; // 5 minutes

/** How long device-code (RFC 8628) sign-in may wait for browser confirmation. */
export const WEB_AUTH_DEVICE_CODE_TIMEOUT_MS = 15 * 60 * 1000; // 15 minutes

/** Loopback OAuth callback path (RFC 8252); must match server redirect validation. */
export const DEVICE_AUTH_LOCAL_CALLBACK_PATH = "/callback";

/**
 * Sentinel redirect_uri for CLI out-of-band (paste-code) sign-in — not a real
 * browser URL. Historical OAuth URN: `urn:` = name not location;
 * `ietf:wg:oauth:2.0` = OAuth WG namespace; `oob` = deliver the auth code
 * out-of-band (show it on web for the user to paste) instead of redirecting
 * to a loopback callback.
 */
export const DEVICE_AUTH_OOB_REDIRECT_URI = "urn:ietf:wg:oauth:2.0:oob";

/** Max dimensions for agent chat image attachments (editor canvas resize + CLI). */
export const AGENT_IMAGE_ATTACHMENT_MAX_WIDTH = 1920;
export const AGENT_IMAGE_ATTACHMENT_MAX_HEIGHT = 1080;

/** Shared snapshot archive file extension. */
export const SHARE_EXTENSION = ".zip";

/** Allowed file extensions for workspace uploads / items. */
export const WORKSPACE_ALLOWED_EXTENSIONS = [
  ".md",
  ".png",
  ".jpg",
  ".jpeg",
  SHARE_EXTENSION,
] as const;

export type WorkspaceAllowedExtension =
  (typeof WORKSPACE_ALLOWED_EXTENSIONS)[number];

const WORKSPACE_IMAGE_EXTENSIONS = [
  ".png",
  ".jpg",
  ".jpeg",
] as const satisfies ReadonlyArray<WorkspaceAllowedExtension>;

export function normalizeFileExtension(extension: string): string {
  const trimmed = extension.trim().toLowerCase();
  if (!trimmed) {
    return "";
  }
  return trimmed.startsWith(".") ? trimmed : `.${trimmed}`;
}

export function isWorkspaceAllowedExtension(
  extension: string,
): extension is WorkspaceAllowedExtension {
  return (WORKSPACE_ALLOWED_EXTENSIONS as readonly string[]).includes(
    normalizeFileExtension(extension),
  );
}

export function isWorkspaceImageExtension(extension: string): boolean {
  return (WORKSPACE_IMAGE_EXTENSIONS as readonly string[]).includes(
    normalizeFileExtension(extension),
  );
}

/**
 * Extensions that can be attached to chat from a workspace.
 * Workspace-allowed types except share zips (and never `.pen`, which is not
 * uploadable to workspaces — use share links instead).
 */
export function isWorkspaceChatAttachableExtension(extension: string): boolean {
  const normalized = normalizeFileExtension(extension);
  return (
    isWorkspaceAllowedExtension(normalized) && normalized !== SHARE_EXTENSION
  );
}

/** Max dimensions for Open Graph preview images. */
export const OG_PREVIEW_IMAGE_WIDTH = 1200;
export const OG_PREVIEW_IMAGE_HEIGHT = 630;
