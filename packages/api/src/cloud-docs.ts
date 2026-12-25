import {
  CLOUD_DOCUMENT_MAX_BLOB_SIZE,
  CLOUD_DOCUMENT_RECENTS_LIMIT,
  CLOUD_DOCUMENT_ROOT_PATH,
  type CloudDocumentCommitRequest,
  type CloudDocumentCommitResponse,
  type CloudDocumentCreateRequest,
  type CloudDocumentDetails,
  type CloudDocumentEditLocked,
  type CloudDocumentEditLockRequest,
  type CloudDocumentEditLockStatus,
  type CloudDocumentFileUrl,
  type CloudDocumentImportRequest,
  type CloudDocumentImportResponse,
  type CloudDocumentInfo,
  type CloudDocumentList,
  type CloudDocumentListRequest,
  type CloudDocumentMissingBlobs,
  type CloudDocumentPreviewRequest,
  type CloudDocumentPreviewResponse,
  type CloudDocumentRenameRequest,
  type CloudDocumentRenameResponse,
  type CloudDocumentStaleBase,
  type CloudDocumentSync,
  type CloudDocumentSyncRequest,
  type CloudDocumentUploadsRequest,
  type CloudDocumentUploadsResponse,
  isValidCloudDocumentPath,
} from "@ha/shared";
import { z } from "zod";
import { SHARE_MAX_FILES } from "./share.js";

export { CLOUD_DOCUMENT_MAX_BLOB_SIZE } from "@ha/shared";

export const CLOUD_DOCUMENT_MAX_PREVIEW_SIZE = 5 * 1024 * 1024;

export const CLOUD_DOCUMENT_PREVIEW_TYPES = [
  "image/png",
  "image/webp",
  "image/jpeg",
] as const;

const sha256Hex = z
  .string()
  .length(64)
  .regex(/^[0-9a-f]+$/, "sha256 must be lowercase hex");

export const cloudDocPathSchema = z
  .string()
  .refine(isValidCloudDocumentPath, { message: "Invalid document path" });

const cloudDocNameSchema = z
  .string()
  .trim()
  .min(1)
  .max(200)
  // biome-ignore lint/suspicious/noControlCharactersInRegex: control characters are what this rejects.
  .regex(/^[^/\\\u0000-\u001f\u007f]+$/, "Invalid document name");

export const createCloudDocApi = {
  method: "POST" as const,
  path: "/api/cloud-docs",
  bodySchema: z.object({
    name: cloudDocNameSchema.optional(),
    workspaceId: z.uuid().optional(),
    /** Start an import: hidden until `cloudDocImportApi` finishes it. */
    pending: z.literal(true).optional(),
  }),
  responseSchema: z.object({
    shareId: z.uuid(),
    fileName: z.string().min(1),
    version: z.literal(0),
  }),
} as const;

const documentListItemSchema = z.object({
  shareId: z.uuid(),
  fileName: z.string().min(1),
  workspaceId: z.uuid(),
  workspaceName: z.string().optional(),
  organizationId: z.uuid().optional(),
  organizationName: z.string().optional(),
  ownerName: z.string().optional(),
  isOwner: z.boolean(),
  canEdit: z.boolean(),
  createdAt: z.iso.datetime(),
  updatedAt: z.iso.datetime(),
  lastOpenedAt: z.iso.datetime().optional(),
  previewUrl: z.url().optional(),
});

/**
 * GET /api/cloud-docs?scope=workspace&workspaceId= — documents the caller can
 * open in one of their workspaces. `scope=shared` — documents someone else
 * created, in workspaces the caller is not a member of, that they can open.
 * `scope=dashboard` combines the requested/default workspace with shared docs.
 * `scope=recent` lists documents the caller has opened across workspaces.
 */
export const listCloudDocsApi = {
  method: "GET" as const,
  path: "/api/cloud-docs",
  queryParams: z.object({
    scope: z
      .enum(["workspace", "shared", "dashboard", "recent"])
      .default("workspace"),
    workspaceId: z.uuid().optional(),
  }),
  responseSchema: z.object({
    workspaceId: z.uuid().optional(),
    items: z.array(documentListItemSchema),
  }),
} as const;

export const recordCloudDocumentOpenedApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/recents",
  bodySchema: z.object({ shareId: z.uuid() }),
} as const;

export const removeCloudDocumentRecentsApi = {
  method: "DELETE" as const,
  path: "/api/cloud-docs/recents",
  bodySchema: z.union([
    z.object({
      shareIds: z.array(z.uuid()).min(1).max(CLOUD_DOCUMENT_RECENTS_LIMIT),
    }),
    z.strictObject({ all: z.literal(true) }),
  ]),
} as const;

export const renameCloudDocApi = {
  method: "PATCH" as const,
  path: "/api/cloud-docs/:id",
  bodySchema: z.object({ name: cloudDocNameSchema }),
  responseSchema: z.object({
    shareId: z.uuid(),
    fileName: z.string().min(1),
  }),
} as const;

export const getCloudDocApi = {
  method: "GET" as const,
  path: "/api/cloud-docs/:id",
  responseSchema: z.object({
    shareId: z.uuid(),
    fileName: z.string().min(1),
    version: z.number().int().nonnegative(),
    isOwner: z.boolean(),
    capabilities: z.object({
      view: z.literal(true),
      comment: z.boolean(),
      download: z.boolean(),
      edit: z.boolean(),
      editAuthRequired: z.boolean(),
    }),
    previewVersion: z.number().int().positive().optional(),
  }),
} as const;

/**
 * POST /api/cloud-docs/<id>/preview — store an uploaded image as the preview
 * of a version. Anyone who can edit. 400 `MISSING_BLOBS` when the image was
 * not uploaded through `/uploads` first.
 */
export const cloudDocPreviewApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/:id/preview",
  bodySchema: z.object({
    version: z.number().int().positive(),
    sha256: sha256Hex,
  }),
  responseSchema: z.object({
    version: z.number().int().positive(),
  }),
} as const;

/**
 * POST /api/cloud-docs/<id>/uploads — signed PUT URLs for the hashes the
 * document does not have yet.
 */
export const cloudDocUploadsApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/:id/uploads",
  bodySchema: z.object({
    files: z
      .array(
        z.object({
          sha256: sha256Hex,
          size: z
            .number()
            .int()
            .nonnegative()
            .max(CLOUD_DOCUMENT_MAX_BLOB_SIZE),
          contentType: z.string().trim().min(1).max(100),
        }),
      )
      .min(1)
      .max(SHARE_MAX_FILES),
  }),
  responseSchema: z.object({
    uploads: z.array(
      z.object({
        sha256: sha256Hex,
        signedUploadUrl: z.url(),
        headers: z.record(z.string(), z.string()),
      }),
    ),
  }),
} as const;

const editSessionIdSchema = z.string().trim().min(16).max(128);

const editTokenSchema = z.number().int().positive();

const editLockStatusSchema = z.object({
  held: z.boolean(),
  token: editTokenSchema.optional(),
  version: z.number().int().nonnegative().optional(),
  holder: z
    .object({
      name: z.string().min(1),
      sameUser: z.boolean(),
      idle: z.boolean(),
    })
    .optional(),
  claimable: z.boolean(),
  canTakeOver: z.boolean(),
});

/**
 * POST /api/cloud-docs/<id>/lock — claim the edit lock for a window under a
 * new token, or take it over. Answers who holds it. Anyone who can edit.
 */
export const cloudDocEditLockApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/:id/lock",
  bodySchema: z.object({
    sessionId: editSessionIdSchema,
    takeOver: z.boolean().optional(),
  }),
  responseSchema: editLockStatusSchema,
} as const;

/**
 * POST /api/cloud-docs/<id>/sync — the head version and the paths written
 * after `since`; for a window naming itself, who holds the edit lock, and
 * with its token a heartbeat that keeps it. Never claims the lock. Anyone
 * who can view.
 */
export const cloudDocSyncApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/:id/sync",
  bodySchema: z.object({
    since: z.number().int().nonnegative(),
    sessionId: editSessionIdSchema.optional(),
    token: editTokenSchema.optional(),
  }),
  responseSchema: z.object({
    version: z.number().int().nonnegative(),
    paths: z.array(z.string()),
    lock: editLockStatusSchema.optional(),
  }),
} as const;

export const cloudDocReleaseEditLockApi = {
  method: "DELETE" as const,
  path: "/api/cloud-docs/:id/lock",
  bodySchema: z.object({
    sessionId: editSessionIdSchema,
    token: editTokenSchema,
  }),
  responseSchema: z.object({ released: z.boolean() }),
} as const;

const missingBlobsSchema = z.object({
  code: z.literal("MISSING_BLOBS"),
  sha256: z.array(sha256Hex),
});

/**
 * POST /api/cloud-docs/<id>/commit — write version `baseVersion + 1`.
 * 409 `STALE_BASE` when the head moved, 400 `MISSING_BLOBS` when a hash was
 * never uploaded, 423 `EDIT_LOCKED` unless the window holds the edit lock
 * under the token it sends.
 */
export const cloudDocCommitApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/:id/commit",
  bodySchema: z.object({
    baseVersion: z.number().int().nonnegative(),
    changes: z
      .array(
        z.object({
          path: cloudDocPathSchema,
          sha256: sha256Hex.nullable(),
        }),
      )
      .min(1)
      .max(SHARE_MAX_FILES)
      .refine(
        (changes) =>
          new Set(changes.map((c) => c.path)).size === changes.length,
        { message: "Each path may appear once" },
      ),
    editSessionId: editSessionIdSchema.optional(),
    editToken: editTokenSchema.optional(),
  }),
  responseSchema: z.object({
    version: z.number().int().positive(),
  }),
  editLockedSchema: z.object({
    code: z.literal("EDIT_LOCKED"),
  }),
  staleBaseSchema: z.object({
    code: z.literal("STALE_BASE"),
    version: z.number().int().nonnegative(),
  }),
  missingBlobsSchema,
} as const;

/**
 * POST /api/cloud-docs/<id>/import — finish an import: write version 1 from
 * blobs uploaded to a document created with `pending`, and show the document.
 * Its creator only. Once the document is no longer pending this answers its
 * head version, so a finish whose answer was lost can be sent again. 400
 * `MISSING_BLOBS` when a hash was never uploaded.
 */
export const cloudDocImportApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/:id/import",
  bodySchema: z.object({
    files: z
      .array(z.object({ path: cloudDocPathSchema, sha256: sha256Hex }))
      .min(1)
      .max(SHARE_MAX_FILES)
      .refine(
        (files) => new Set(files.map((f) => f.path)).size === files.length,
        { message: "Each path may appear once" },
      )
      .refine(
        (files) => files.some((f) => f.path === CLOUD_DOCUMENT_ROOT_PATH),
        { message: `An import needs ${CLOUD_DOCUMENT_ROOT_PATH}` },
      ),
  }),
  responseSchema: z.object({
    version: z.number().int().positive(),
  }),
  missingBlobsSchema,
} as const;

export const cloudDocFileApi = {
  method: "GET" as const,
  path: "/d/:id/:path*",
  queryParams: z.object({
    v: z.coerce.number().int().positive().optional(),
    format: z.literal("url").optional(),
  }),
  responseSchema: z.object({ url: z.url() }),
} as const;

export type CreateCloudDocBody = z.infer<typeof createCloudDocApi.bodySchema>;
export type CreateCloudDocResponse = z.infer<
  typeof createCloudDocApi.responseSchema
>;
export type GetCloudDocResponse = z.infer<typeof getCloudDocApi.responseSchema>;
export type CloudDocPreviewBody = z.infer<typeof cloudDocPreviewApi.bodySchema>;
export type CloudDocPreviewResponse = z.infer<
  typeof cloudDocPreviewApi.responseSchema
>;
export type ListCloudDocsResponse = z.infer<
  typeof listCloudDocsApi.responseSchema
>;
export type CloudDocumentListItemBody = z.infer<typeof documentListItemSchema>;
export type RenameCloudDocBody = z.infer<typeof renameCloudDocApi.bodySchema>;
export type RenameCloudDocResponse = z.infer<
  typeof renameCloudDocApi.responseSchema
>;
export type CloudDocUploadsBody = z.infer<typeof cloudDocUploadsApi.bodySchema>;
export type CloudDocUploadsResponse = z.infer<
  typeof cloudDocUploadsApi.responseSchema
>;
export type CloudDocCommitBody = z.infer<typeof cloudDocCommitApi.bodySchema>;
export type CloudDocCommitResponse = z.infer<
  typeof cloudDocCommitApi.responseSchema
>;
export type CloudDocImportBody = z.infer<typeof cloudDocImportApi.bodySchema>;
export type CloudDocImportResponse = z.infer<
  typeof cloudDocImportApi.responseSchema
>;
export type CloudDocSyncBody = z.infer<typeof cloudDocSyncApi.bodySchema>;
export type CloudDocSyncResponse = z.infer<
  typeof cloudDocSyncApi.responseSchema
>;

/** Fails to compile when these contracts and the client's wire types drift. */
type AssertExtends<_Sub extends Super, Super> = true;
type _CloudDocContracts = [
  AssertExtends<CloudDocumentCreateRequest, CreateCloudDocBody>,
  AssertExtends<CreateCloudDocResponse, CloudDocumentInfo>,
  AssertExtends<GetCloudDocResponse, CloudDocumentDetails>,
  AssertExtends<ListCloudDocsResponse, CloudDocumentList>,
  AssertExtends<
    CloudDocumentListRequest,
    z.input<typeof listCloudDocsApi.queryParams>
  >,
  AssertExtends<CloudDocumentRenameRequest, RenameCloudDocBody>,
  AssertExtends<CloudDocumentPreviewRequest, CloudDocPreviewBody>,
  AssertExtends<CloudDocPreviewResponse, CloudDocumentPreviewResponse>,
  AssertExtends<RenameCloudDocResponse, CloudDocumentRenameResponse>,
  AssertExtends<CloudDocumentUploadsRequest, CloudDocUploadsBody>,
  AssertExtends<CloudDocUploadsResponse, CloudDocumentUploadsResponse>,
  AssertExtends<CloudDocumentCommitRequest, CloudDocCommitBody>,
  AssertExtends<CloudDocCommitResponse, CloudDocumentCommitResponse>,
  AssertExtends<
    z.infer<typeof cloudDocCommitApi.staleBaseSchema>,
    CloudDocumentStaleBase
  >,
  AssertExtends<
    z.infer<typeof cloudDocCommitApi.missingBlobsSchema>,
    CloudDocumentMissingBlobs
  >,
  AssertExtends<CloudDocumentImportRequest, CloudDocImportBody>,
  AssertExtends<CloudDocImportResponse, CloudDocumentImportResponse>,
  AssertExtends<
    z.infer<typeof cloudDocImportApi.missingBlobsSchema>,
    CloudDocumentMissingBlobs
  >,
  AssertExtends<CloudDocumentSyncRequest, CloudDocSyncBody>,
  AssertExtends<CloudDocSyncResponse, CloudDocumentSync>,
  AssertExtends<
    CloudDocumentEditLockRequest,
    z.infer<typeof cloudDocEditLockApi.bodySchema>
  >,
  AssertExtends<
    z.infer<typeof cloudDocEditLockApi.responseSchema>,
    CloudDocumentEditLockStatus
  >,
  AssertExtends<
    z.infer<typeof cloudDocCommitApi.editLockedSchema>,
    CloudDocumentEditLocked
  >,
  AssertExtends<
    z.infer<typeof cloudDocFileApi.responseSchema>,
    CloudDocumentFileUrl
  >,
];
