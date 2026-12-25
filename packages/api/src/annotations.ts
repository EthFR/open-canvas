import { z } from "zod";

export const annotationReactionEmojis = ["👍", "❤️", "👀", "✅"] as const;

export type AnnotationReactionEmoji = (typeof annotationReactionEmojis)[number];

/** Image types accepted as comment references. */
export const commentReferenceImageMimeTypes = [
  "image/png",
  "image/jpeg",
  "image/webp",
  "image/gif",
] as const;

/** Max bytes per reference upload (10 MB). */
export const COMMENT_REFERENCE_MAX_FILE_SIZE = 10 * 1024 * 1024;

/** Max references attached to a single comment. */
export const COMMENT_REFERENCE_MAX_PER_COMMENT = 8;

/** Guards against decompression bombs. */
export const COMMENT_REFERENCE_MAX_PIXEL_DIMENSION = 8192;

export const annotationTargetSchema = z.discriminatedUnion("type", [
  z.object({
    type: z.literal("document"),
    /** World-space point where the canvas marker is placed. */
    position: z.object({
      x: z.number(),
      y: z.number(),
    }),
  }),
  z.object({
    type: z.literal("node"),
    objectId: z.string().trim().min(1).max(128),
    anchor: z.object({
      x: z.number(),
      y: z.number(),
    }),
  }),
]);

export const annotationAuthorSchema = z.object({
  displayName: z.string().min(1).max(64),
  userId: z.uuid().optional(),
  /** Verified email when the comment was authored under a restricted identity. */
  email: z.email().optional(),
  provider: z.string().min(1).optional(),
});

export const annotationReactionSchema = z.object({
  id: z.uuid(),
  emoji: z.enum(annotationReactionEmojis),
  author: annotationAuthorSchema,
  createdAt: z.string(),
});

export const commentReferenceStatuses = [
  "uploading",
  "ready",
  "failed",
] as const;

/**
 * Visual context attached to a comment. Storage layout stays server-side: a
 * client only ever holds `id` and fetches bytes through the reference route.
 */
export const commentReferenceSchema = z.discriminatedUnion("type", [
  z.object({
    id: z.uuid(),
    type: z.literal("image"),
    status: z.enum(commentReferenceStatuses),
    mimeType: z.string(),
    size: z.number().int().nonnegative().optional(),
    width: z.number().int().positive().optional(),
    height: z.number().int().positive().optional(),
    createdAt: z.string(),
  }),
]);

export const annotationCommentSchema = z.object({
  id: z.uuid(),
  body: z.string(),
  author: annotationAuthorSchema,
  createdAt: z.string(),
  deletedAt: z.string().optional(),
  reactions: z.array(annotationReactionSchema),
  /** Ordered by upload; attached references are always `ready` and immutable. */
  references: z.array(commentReferenceSchema).default([]),
});

export const annotationThreadSchema = z.object({
  id: z.uuid(),
  // Snapshot number; `0` is the comments-only draft placeholder before first publish
  shareVersion: z.number().int().nonnegative(),
  target: annotationTargetSchema,
  status: z.enum(["open", "resolved", "archived"]),
  // Future kinds: "task" | "suggestion" | "ai-review"
  kind: z.enum(["comment"]),
  createdAt: z.string(),
  updatedAt: z.string(),
  comments: z.array(annotationCommentSchema),
});

export const annotationThreadsResponseSchema = z.object({
  threads: z.array(annotationThreadSchema),
});

const authorTokenSchema = z.string().trim().min(16).max(128);
const displayNameSchema = z.string().trim().min(1).max(64);
const commentBodySchema = z.string().trim().min(1).max(5000);

/**
 * Secret identifying one compose session. It owns unattached references, so a
 * reviewer whose identity token changes can still submit an in-flight draft.
 */
const draftTokenSchema = z.string().trim().min(16).max(128);

const referenceIdsSchema = z
  .array(z.uuid())
  .max(COMMENT_REFERENCE_MAX_PER_COMMENT);

const registerReferenceBodyShape = {
  draftToken: draftTokenSchema,
  contentType: z.enum(commentReferenceImageMimeTypes),
  size: z.number().int().positive().max(COMMENT_REFERENCE_MAX_FILE_SIZE),
  width: z
    .number()
    .int()
    .positive()
    .max(COMMENT_REFERENCE_MAX_PIXEL_DIMENSION)
    .optional(),
  height: z
    .number()
    .int()
    .positive()
    .max(COMMENT_REFERENCE_MAX_PIXEL_DIMENSION)
    .optional(),
  fileName: z.string().trim().min(1).max(255).optional(),
} as const;

/**
 * How the client should deliver the bytes: a signed PUT to object storage.
 */
export const commentReferenceUploadTargetSchema = z.object({
  kind: z.literal("signed-put"),
  url: z.string(),
  headers: z.record(z.string().min(1), z.string().min(1)),
});

export const registerCommentReferenceResponseSchema = z.object({
  reference: commentReferenceSchema,
  upload: commentReferenceUploadTargetSchema,
});

export const commentReferenceResponseSchema = z.object({
  reference: commentReferenceSchema,
});

export const commentReferenceUrlResponseSchema = z.object({
  url: z.string(),
});

/**
 * GET /s/<token>/comments — list threads for a public share link.
 */
export const listPublicShareCommentsApi = {
  method: "GET" as const,
  path: "/s/:token/comments",
  pathParams: z.object({
    token: z.string().min(1),
  }),
  responseSchema: annotationThreadsResponseSchema,
  bodySchema: z.undefined().optional(),
} as const;

/**
 * POST /s/<token>/comments — create a thread with the first comment.
 */
export const createPublicShareCommentThreadApi = {
  method: "POST" as const,
  path: "/s/:token/comments",
  pathParams: z.object({
    token: z.string().min(1),
  }),
  bodySchema: z.object({
    target: annotationTargetSchema,
    body: commentBodySchema,
    displayName: displayNameSchema,
    authorToken: authorTokenSchema,
    /** Snapshot version the reviewer is viewing. Defaults to latest ready. */
    shareVersion: z.number().int().positive().optional(),
    referenceIds: referenceIdsSchema.optional(),
    draftToken: draftTokenSchema.optional(),
  }),
  responseSchema: annotationThreadSchema,
} as const;

/**
 * POST /s/<token>/comments/<threadId> — reply to a thread (anonymous reviewer).
 */
export const replyPublicShareCommentThreadApi = {
  method: "POST" as const,
  path: "/s/:token/comments/:threadId",
  pathParams: z.object({
    token: z.string().min(1),
    threadId: z.uuid(),
  }),
  bodySchema: z.object({
    body: commentBodySchema,
    displayName: displayNameSchema,
    authorToken: authorTokenSchema,
    referenceIds: referenceIdsSchema.optional(),
    draftToken: draftTokenSchema.optional(),
  }),
  responseSchema: annotationCommentSchema,
} as const;

/**
 * POST /s/<token>/comments/<threadId>/reactions — toggle a reaction (anonymous).
 */
export const togglePublicShareCommentReactionApi = {
  method: "POST" as const,
  path: "/s/:token/comments/:threadId/reactions",
  pathParams: z.object({
    token: z.string().min(1),
    threadId: z.uuid(),
  }),
  bodySchema: z.object({
    commentId: z.uuid(),
    emoji: z.enum(annotationReactionEmojis),
    displayName: displayNameSchema,
    authorToken: authorTokenSchema,
  }),
  responseSchema: z.object({
    reaction: annotationReactionSchema.optional(),
    removed: z.boolean(),
  }),
} as const;

/**
 * GET /api/share/comments?shareId=|fileToken= — list threads for the owner.
 */
export const listShareCommentsApi = {
  method: "GET" as const,
  path: "/api/share/comments",
  queryParams: z
    .object({
      shareId: z.uuid().optional(),
      fileToken: z.uuid().optional(),
    })
    .refine(
      (query) =>
        (query.shareId !== undefined) !== (query.fileToken !== undefined),
      { message: "Exactly one of shareId or fileToken is required" },
    ),
  responseSchema: annotationThreadsResponseSchema,
  bodySchema: z.undefined().optional(),
} as const;

/**
 * POST /api/share/comments — create a thread as the share owner.
 * Attaches to a share version. Defaults to latest ready, or `0` for comments-only drafts.
 */
export const createShareCommentThreadApi = {
  method: "POST" as const,
  path: "/api/share/comments",
  bodySchema: z
    .object({
      target: annotationTargetSchema,
      body: commentBodySchema,
      displayName: displayNameSchema.optional(),
      shareId: z.uuid().optional(),
      fileToken: z.uuid().optional(),
      shareVersion: z.number().int().nonnegative().optional(),
      referenceIds: referenceIdsSchema.optional(),
      draftToken: draftTokenSchema.optional(),
    })
    .refine(
      (body) => (body.shareId !== undefined) !== (body.fileToken !== undefined),
      { message: "Exactly one of shareId or fileToken is required" },
    ),
  responseSchema: annotationThreadSchema,
} as const;

/**
 * POST /api/share/comments/<threadId> — owner reply.
 */
export const replyShareCommentThreadApi = {
  method: "POST" as const,
  path: "/api/share/comments/:threadId",
  pathParams: z.object({
    threadId: z.uuid(),
  }),
  bodySchema: z.object({
    body: commentBodySchema,
    displayName: displayNameSchema.optional(),
    referenceIds: referenceIdsSchema.optional(),
    draftToken: draftTokenSchema.optional(),
  }),
  responseSchema: annotationCommentSchema,
} as const;

/**
 * POST /s/<token>/references — register a reviewer reference upload.
 */
export const registerPublicCommentReferenceApi = {
  method: "POST" as const,
  path: "/s/:token/references",
  pathParams: z.object({
    token: z.string().min(1),
  }),
  bodySchema: z.object({
    ...registerReferenceBodyShape,
    authorToken: authorTokenSchema,
  }),
  responseSchema: registerCommentReferenceResponseSchema,
} as const;

/**
 * POST /s/<token>/references/<referenceId>/complete — confirm the upload.
 */
export const completePublicCommentReferenceApi = {
  method: "POST" as const,
  path: "/s/:token/references/:referenceId/complete",
  pathParams: z.object({
    token: z.string().min(1),
    referenceId: z.uuid(),
  }),
  bodySchema: z.object({
    draftToken: draftTokenSchema,
  }),
  responseSchema: commentReferenceResponseSchema,
} as const;

/**
 * DELETE /s/<token>/references/<referenceId> — drop an unattached draft.
 */
export const deletePublicCommentReferenceApi = {
  method: "DELETE" as const,
  path: "/s/:token/references/:referenceId",
  pathParams: z.object({
    token: z.string().min(1),
    referenceId: z.uuid(),
  }),
  bodySchema: z.object({
    draftToken: draftTokenSchema,
  }),
  responseSchema: z.object({
    deleted: z.literal(true),
  }),
} as const;

/**
 * POST /api/share/comments/references — register an author reference upload.
 */
export const registerShareCommentReferenceApi = {
  method: "POST" as const,
  path: "/api/share/comments/references",
  bodySchema: z
    .object({
      ...registerReferenceBodyShape,
      shareId: z.uuid().optional(),
      fileToken: z.uuid().optional(),
    })
    .refine(
      (body) => (body.shareId !== undefined) !== (body.fileToken !== undefined),
      { message: "Exactly one of shareId or fileToken is required" },
    ),
  responseSchema: registerCommentReferenceResponseSchema,
} as const;

/**
 * POST /api/share/comments/references/<referenceId>/complete — confirm upload.
 */
export const completeShareCommentReferenceApi = {
  method: "POST" as const,
  path: "/api/share/comments/references/:referenceId/complete",
  pathParams: z.object({
    referenceId: z.uuid(),
  }),
  bodySchema: z.object({
    draftToken: draftTokenSchema,
  }),
  responseSchema: commentReferenceResponseSchema,
} as const;

/**
 * DELETE /api/share/comments/references/<referenceId> — drop a draft.
 */
export const deleteShareCommentReferenceApi = {
  method: "DELETE" as const,
  path: "/api/share/comments/references/:referenceId",
  pathParams: z.object({
    referenceId: z.uuid(),
  }),
  bodySchema: z.object({
    draftToken: draftTokenSchema,
  }),
  responseSchema: z.object({
    deleted: z.literal(true),
  }),
} as const;

/**
 * GET /api/share/comments/references/<referenceId> — reference bytes via signed URL.
 *
 * With `format=url` answers `{ url }`; otherwise redirects to the signed URL.
 */
export const getShareCommentReferenceContentApi = {
  method: "GET" as const,
  path: "/api/share/comments/references/:referenceId",
  pathParams: z.object({
    referenceId: z.uuid(),
  }),
  queryParams: z.object({
    format: z.literal("url").optional(),
    size: z.number().int().positive().optional(),
  }),
  responseSchema: commentReferenceUrlResponseSchema,
  bodySchema: z.undefined().optional(),
} as const;

/**
 * PATCH /api/share/comments/<threadId> — resolve / reopen / archive.
 */
export const updateShareCommentThreadStatusApi = {
  method: "PATCH" as const,
  path: "/api/share/comments/:threadId",
  pathParams: z.object({
    threadId: z.uuid(),
  }),
  bodySchema: z.object({
    status: z.enum(["open", "resolved", "archived"]),
  }),
  responseSchema: annotationThreadSchema,
} as const;

/**
 * PATCH /api/share/comments/<threadId>/target — move a thread marker (owner).
 */
export const updateShareCommentThreadTargetApi = {
  method: "PATCH" as const,
  path: "/api/share/comments/:threadId/target",
  pathParams: z.object({
    threadId: z.uuid(),
  }),
  bodySchema: z.object({
    target: annotationTargetSchema,
  }),
  responseSchema: annotationThreadSchema,
} as const;

/**
 * PATCH /s/<token>/comments/<threadId>/target — move a thread marker (public).
 */
export const updatePublicShareCommentThreadTargetApi = {
  method: "PATCH" as const,
  path: "/s/:token/comments/:threadId/target",
  pathParams: z.object({
    token: z.string().min(1),
    threadId: z.uuid(),
  }),
  bodySchema: z.object({
    target: annotationTargetSchema,
    displayName: displayNameSchema,
    authorToken: authorTokenSchema,
  }),
  responseSchema: annotationThreadSchema,
} as const;

/**
 * POST /api/share/comments/<threadId>/reactions — owner toggle reaction.
 */
export const toggleShareCommentReactionApi = {
  method: "POST" as const,
  path: "/api/share/comments/:threadId/reactions",
  pathParams: z.object({
    threadId: z.uuid(),
  }),
  bodySchema: z.object({
    commentId: z.uuid(),
    emoji: z.enum(annotationReactionEmojis),
    displayName: displayNameSchema.optional(),
  }),
  responseSchema: z.object({
    reaction: annotationReactionSchema.optional(),
    removed: z.boolean(),
  }),
} as const;

/**
 * DELETE /api/share/comments/items/<commentId> — soft-delete a comment (owner).
 */
export const deleteShareCommentApi = {
  method: "DELETE" as const,
  path: "/api/share/comments/items/:commentId",
  pathParams: z.object({
    commentId: z.uuid(),
  }),
  responseSchema: z.object({
    deleted: z.literal(true),
  }),
  bodySchema: z.undefined().optional(),
} as const;

const cloudDocCommentsPathParams = z.object({
  id: z.uuid(),
});

/**
 * A pen.dev account comments under its own name. A reviewer without one
 * names themselves and keeps an author token, like on a public share.
 */
const cloudDocReviewerShape = {
  displayName: displayNameSchema.optional(),
  authorToken: authorTokenSchema.optional(),
} as const;

/**
 * GET /api/cloud-docs/<id>/comments — threads on a cloud document. Anyone who
 * can comment.
 */
export const listCloudDocCommentsApi = {
  method: "GET" as const,
  path: "/api/cloud-docs/:id/comments",
  pathParams: cloudDocCommentsPathParams,
  responseSchema: annotationThreadsResponseSchema,
  bodySchema: z.undefined().optional(),
} as const;

/**
 * POST /api/cloud-docs/<id>/comments — start a thread. Threads belong to the
 * document, not to a version.
 */
export const createCloudDocCommentThreadApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/:id/comments",
  pathParams: cloudDocCommentsPathParams,
  bodySchema: z.object({
    target: annotationTargetSchema,
    body: commentBodySchema,
    ...cloudDocReviewerShape,
    referenceIds: referenceIdsSchema.optional(),
    draftToken: draftTokenSchema.optional(),
  }),
  responseSchema: annotationThreadSchema,
} as const;

/**
 * POST /api/cloud-docs/<id>/comments/<threadId> — reply to a thread.
 */
export const replyCloudDocCommentThreadApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/:id/comments/:threadId",
  pathParams: cloudDocCommentsPathParams.extend({
    threadId: z.uuid(),
  }),
  bodySchema: z.object({
    body: commentBodySchema,
    ...cloudDocReviewerShape,
    referenceIds: referenceIdsSchema.optional(),
    draftToken: draftTokenSchema.optional(),
  }),
  responseSchema: annotationCommentSchema,
} as const;

/**
 * PATCH /api/cloud-docs/<id>/comments/<threadId> — resolve / reopen /
 * archive. Anyone who can edit the document.
 */
export const updateCloudDocCommentThreadStatusApi = {
  method: "PATCH" as const,
  path: "/api/cloud-docs/:id/comments/:threadId",
  pathParams: cloudDocCommentsPathParams.extend({
    threadId: z.uuid(),
  }),
  bodySchema: z.object({
    status: z.enum(["open", "resolved", "archived"]),
  }),
  responseSchema: annotationThreadSchema,
} as const;

/**
 * PATCH /api/cloud-docs/<id>/comments/<threadId>/target — move a thread's
 * marker. Editors move any thread; others only the threads they started.
 */
export const updateCloudDocCommentThreadTargetApi = {
  method: "PATCH" as const,
  path: "/api/cloud-docs/:id/comments/:threadId/target",
  pathParams: cloudDocCommentsPathParams.extend({
    threadId: z.uuid(),
  }),
  bodySchema: z.object({
    target: annotationTargetSchema,
    authorToken: authorTokenSchema.optional(),
  }),
  responseSchema: annotationThreadSchema,
} as const;

/**
 * POST /api/cloud-docs/<id>/comments/references — register an image upload.
 */
export const registerCloudDocCommentReferenceApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/:id/comments/references",
  pathParams: cloudDocCommentsPathParams,
  bodySchema: z.object({
    ...registerReferenceBodyShape,
    authorToken: authorTokenSchema.optional(),
  }),
  responseSchema: registerCommentReferenceResponseSchema,
} as const;

/**
 * POST /api/cloud-docs/<id>/comments/references/<referenceId>/complete —
 * confirm the upload.
 */
export const completeCloudDocCommentReferenceApi = {
  method: "POST" as const,
  path: "/api/cloud-docs/:id/comments/references/:referenceId/complete",
  pathParams: cloudDocCommentsPathParams.extend({
    referenceId: z.uuid(),
  }),
  bodySchema: z.object({
    draftToken: draftTokenSchema,
  }),
  responseSchema: commentReferenceResponseSchema,
} as const;

/**
 * DELETE /api/cloud-docs/<id>/comments/references/<referenceId> — drop an
 * unattached draft.
 */
export const deleteCloudDocCommentReferenceApi = {
  method: "DELETE" as const,
  path: "/api/cloud-docs/:id/comments/references/:referenceId",
  pathParams: cloudDocCommentsPathParams.extend({
    referenceId: z.uuid(),
  }),
  bodySchema: z.object({
    draftToken: draftTokenSchema,
  }),
  responseSchema: z.object({
    deleted: z.literal(true),
  }),
} as const;

/**
 * GET /api/cloud-docs/<id>/comments/references/<referenceId> — reference
 * bytes via signed URL. With `format=url` answers `{ url }`; otherwise
 * redirects to the signed URL.
 */
export const getCloudDocCommentReferenceContentApi = {
  method: "GET" as const,
  path: "/api/cloud-docs/:id/comments/references/:referenceId",
  pathParams: cloudDocCommentsPathParams.extend({
    referenceId: z.uuid(),
  }),
  queryParams: z.object({
    format: z.literal("url").optional(),
    size: z.number().int().positive().optional(),
  }),
  responseSchema: commentReferenceUrlResponseSchema,
  bodySchema: z.undefined().optional(),
} as const;

export type AnnotationTarget = z.infer<typeof annotationTargetSchema>;
export type AnnotationThread = z.infer<typeof annotationThreadSchema>;
export type AnnotationComment = z.infer<typeof annotationCommentSchema>;
export type AnnotationReaction = z.infer<typeof annotationReactionSchema>;
export type AnnotationThreadsResponse = z.infer<
  typeof annotationThreadsResponseSchema
>;
export type CommentReference = z.infer<typeof commentReferenceSchema>;
export type CommentReferenceImageMimeType =
  (typeof commentReferenceImageMimeTypes)[number];
export type CommentReferenceStatus = (typeof commentReferenceStatuses)[number];
export type CommentReferenceUploadTarget = z.infer<
  typeof commentReferenceUploadTargetSchema
>;
export type RegisterCommentReferenceResponse = z.infer<
  typeof registerCommentReferenceResponseSchema
>;
