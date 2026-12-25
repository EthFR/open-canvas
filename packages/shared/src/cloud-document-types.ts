/**
 * Wire types of the cloud document API, as the client reads and writes them.
 * `@ha/api` cannot be imported here, so its Zod contracts assert that they
 * match these.
 */

export type CloudDocumentInfo = {
  shareId: string;
  fileName: string;
  /** Head version. 0 means the document has no files yet. */
  version: number;
};

export type CloudDocumentCapabilities = {
  view: true;
  comment: boolean;
  download: boolean;
  edit: boolean;
  /** Signing in with a pen.dev account that has an edit grant would allow edit. */
  editAuthRequired: boolean;
};

export type CloudDocumentDetails = CloudDocumentInfo & {
  /** The caller created the document; only the owner changes who has access. */
  isOwner: boolean;
  capabilities: CloudDocumentCapabilities;
  /** The newest version with a preview image. Absent when none has one. */
  previewVersion?: number;
};

export type CloudDocumentPreviewRequest = {
  version: number;
  sha256: string;
};

export type CloudDocumentPreviewResponse = {
  version: number;
};

export type CloudDocumentPreviewState = {
  enabled: boolean;
  stale: boolean;
};

export type CloudDocumentCommentsState = {
  canComment: boolean;
  canManage: boolean;
};

export type CloudDocumentSetPreviewRequest = {
  bytes: ArrayBuffer;
  contentType: string;
};

export type CloudDocumentCreateRequest = {
  name?: string;
  workspaceId?: string;
  pending?: true;
};

export type CloudDocumentListScope =
  | "workspace"
  | "shared"
  | "dashboard"
  | "recent";

export const CLOUD_DOCUMENT_MAX_BLOB_SIZE = 100 * 1024 * 1024;
export const SHARE_MAX_FILES = 500;

export const CLOUD_DOCUMENT_RECENTS_LIMIT = 200;

export type CloudDocumentListRequest = {
  /** `recent` lists the account's own opens across all workspaces. */
  scope: CloudDocumentListScope;
  /**
   * For `workspace` or `dashboard`. Omitted, the workspace new documents go
   * to by default.
   */
  workspaceId?: string;
};

export type CloudDocumentListItem = {
  shareId: string;
  fileName: string;
  workspaceId: string;
  workspaceName?: string;
  organizationId?: string;
  organizationName?: string;
  ownerName?: string;
  isOwner: boolean;
  canEdit: boolean;
  createdAt: string;
  /** When the last version was written, or `createdAt` for an empty document. */
  updatedAt: string;
  lastOpenedAt?: string;
  previewUrl?: string;
};

export type RemoveCloudDocumentRecentsRequest =
  | { shareIds: string[] }
  | { all: true };

export type CloudDocumentList = {
  workspaceId?: string;
  items: CloudDocumentListItem[];
};

export type CloudDocumentRenameRequest = {
  name: string;
};

export type CloudDocumentRenameResponse = {
  shareId: string;
  fileName: string;
};

export type CloudDocumentBlobInfo = {
  sha256: string;
  size: number;
  contentType: string;
};

export type CloudDocumentUploadsRequest = {
  files: CloudDocumentBlobInfo[];
};

export type CloudDocumentUploadsResponse = {
  uploads: {
    sha256: string;
    signedUploadUrl: string;
    headers: Record<string, string>;
  }[];
};

export type CloudDocumentChange = {
  path: string;
  /** null deletes the path. */
  sha256: string | null;
};

export type CloudDocumentCommitRequest = {
  baseVersion: number;
  changes: CloudDocumentChange[];
  /** The window committing; refused unless it holds the edit lock. */
  editSessionId?: string;
  editToken?: number;
};

export type CloudDocumentCommitResponse = {
  version: number;
};

/** Every file of an imported document, uploaded beforehand. */
export type CloudDocumentImportRequest = {
  files: { path: string; sha256: string }[];
};

export type CloudDocumentImportResponse = {
  version: number;
};

export type CloudDocumentStaleBase = {
  code: "STALE_BASE";
  version: number;
};

export type CloudDocumentEditLocked = {
  code: "EDIT_LOCKED";
};

export type CloudDocumentEditLockRequest = {
  /** Identifies one window; reloading it keeps the id. */
  sessionId: string;
  /** Take the lock from its holder: the owner may, and so may the holder elsewhere. */
  takeOver?: boolean;
};

/**
 * Body of `POST /api/cloud-docs/<id>/sync`, the one request a window repeats
 * while a document is open.
 */
export type CloudDocumentSyncRequest = {
  since: number;
  sessionId?: string;
  /**
   * The window holds the lock under this token: the request is its
   * heartbeat. Never claims the lock.
   */
  token?: number;
};

export type CloudDocumentSync = CloudDocumentChanges & {
  lock?: CloudDocumentEditLockStatus;
};

export type CloudDocumentEditLockStatus = {
  held: boolean;
  /**
   * The fencing token this window holds the lock under, when it does. Commits
   * and heartbeats send it; once the lock moves on, it never works again.
   */
  token?: number;
  version?: number;
  holder?: {
    name: string;
    /** The caller themselves, in another window. */
    sameUser: boolean;
    idle: boolean;
  };
  /** Nobody edits, or the holder stopped: claiming the lock now succeeds. */
  claimable: boolean;
  canTakeOver: boolean;
};

export type CloudDocumentEditLockState = CloudDocumentEditLockStatus & {
  canEdit: boolean;
  /** This window lost the lock with changes it may not have saved. */
  lost: boolean;
  /**
   * This window's last claim failed (offline, or refused), so it stays
   * read-only though nobody may be editing.
   */
  claimFailed: boolean;
};

export type CloudDocumentClaimEditLockRequest = {
  takeOver: boolean;
};

export type CloudDocumentMissingBlobs = {
  code: "MISSING_BLOBS";
  sha256: string[];
};

export type CloudDocumentChanges = {
  version: number;
  paths: string[];
};

export type CloudDocumentFileUrl = {
  url: string;
};
