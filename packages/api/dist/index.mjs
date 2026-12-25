import { z } from "zod";
import { CLOUD_DOCUMENT_MAX_BLOB_SIZE, CLOUD_DOCUMENT_MAX_BLOB_SIZE as CLOUD_DOCUMENT_MAX_BLOB_SIZE$1, CLOUD_DOCUMENT_RECENTS_LIMIT, CLOUD_DOCUMENT_ROOT_PATH, DEVICE_AUTH_OOB_REDIRECT_URI, IMAGE_GENERATOR_PROVIDER_INPUTS, MAX_ICON_SET_SIZE, SHARE_MAX_FILES, SHARE_MAX_FILES as SHARE_MAX_FILES$1, SVG_GENERATOR_PROVIDERS, isValidCloudDocumentPath, normalizeImageGeneratorProvider } from "@ha/shared";
//#region src/annotations.ts
const annotationReactionEmojis = [
	"👍",
	"❤️",
	"👀",
	"✅"
];
/** Image types accepted as comment references. */
const commentReferenceImageMimeTypes = [
	"image/png",
	"image/jpeg",
	"image/webp",
	"image/gif"
];
/** Max bytes per reference upload (10 MB). */
const COMMENT_REFERENCE_MAX_FILE_SIZE = 10485760;
/** Max references attached to a single comment. */
const COMMENT_REFERENCE_MAX_PER_COMMENT = 8;
/** Guards against decompression bombs. */
const COMMENT_REFERENCE_MAX_PIXEL_DIMENSION = 8192;
const annotationTargetSchema = z.discriminatedUnion("type", [z.object({
	type: z.literal("document"),
	/** World-space point where the canvas marker is placed. */
	position: z.object({
		x: z.number(),
		y: z.number()
	})
}), z.object({
	type: z.literal("node"),
	objectId: z.string().trim().min(1).max(128),
	anchor: z.object({
		x: z.number(),
		y: z.number()
	})
})]);
const annotationAuthorSchema = z.object({
	displayName: z.string().min(1).max(64),
	userId: z.uuid().optional(),
	/** Verified email when the comment was authored under a restricted identity. */
	email: z.email().optional(),
	provider: z.string().min(1).optional()
});
const annotationReactionSchema = z.object({
	id: z.uuid(),
	emoji: z.enum(annotationReactionEmojis),
	author: annotationAuthorSchema,
	createdAt: z.string()
});
const commentReferenceStatuses = [
	"uploading",
	"ready",
	"failed"
];
/**
* Visual context attached to a comment. Storage layout stays server-side: a
* client only ever holds `id` and fetches bytes through the reference route.
*/
const commentReferenceSchema = z.discriminatedUnion("type", [z.object({
	id: z.uuid(),
	type: z.literal("image"),
	status: z.enum(commentReferenceStatuses),
	mimeType: z.string(),
	size: z.number().int().nonnegative().optional(),
	width: z.number().int().positive().optional(),
	height: z.number().int().positive().optional(),
	createdAt: z.string()
})]);
const annotationCommentSchema = z.object({
	id: z.uuid(),
	body: z.string(),
	author: annotationAuthorSchema,
	createdAt: z.string(),
	deletedAt: z.string().optional(),
	reactions: z.array(annotationReactionSchema),
	/** Ordered by upload; attached references are always `ready` and immutable. */
	references: z.array(commentReferenceSchema).default([])
});
const annotationThreadSchema = z.object({
	id: z.uuid(),
	shareVersion: z.number().int().nonnegative(),
	target: annotationTargetSchema,
	status: z.enum([
		"open",
		"resolved",
		"archived"
	]),
	kind: z.enum(["comment"]),
	createdAt: z.string(),
	updatedAt: z.string(),
	comments: z.array(annotationCommentSchema)
});
const annotationThreadsResponseSchema = z.object({ threads: z.array(annotationThreadSchema) });
const authorTokenSchema = z.string().trim().min(16).max(128);
const displayNameSchema = z.string().trim().min(1).max(64);
const commentBodySchema = z.string().trim().min(1).max(5e3);
/**
* Secret identifying one compose session. It owns unattached references, so a
* reviewer whose identity token changes can still submit an in-flight draft.
*/
const draftTokenSchema = z.string().trim().min(16).max(128);
const referenceIdsSchema = z.array(z.uuid()).max(8);
const registerReferenceBodyShape = {
	draftToken: draftTokenSchema,
	contentType: z.enum(commentReferenceImageMimeTypes),
	size: z.number().int().positive().max(COMMENT_REFERENCE_MAX_FILE_SIZE),
	width: z.number().int().positive().max(COMMENT_REFERENCE_MAX_PIXEL_DIMENSION).optional(),
	height: z.number().int().positive().max(COMMENT_REFERENCE_MAX_PIXEL_DIMENSION).optional(),
	fileName: z.string().trim().min(1).max(255).optional()
};
/**
* How the client should deliver the bytes: a signed PUT to object storage.
*/
const commentReferenceUploadTargetSchema = z.object({
	kind: z.literal("signed-put"),
	url: z.string(),
	headers: z.record(z.string().min(1), z.string().min(1))
});
const registerCommentReferenceResponseSchema = z.object({
	reference: commentReferenceSchema,
	upload: commentReferenceUploadTargetSchema
});
const commentReferenceResponseSchema = z.object({ reference: commentReferenceSchema });
const commentReferenceUrlResponseSchema = z.object({ url: z.string() });
/**
* GET /s/<token>/comments — list threads for a public share link.
*/
const listPublicShareCommentsApi = {
	method: "GET",
	path: "/s/:token/comments",
	pathParams: z.object({ token: z.string().min(1) }),
	responseSchema: annotationThreadsResponseSchema,
	bodySchema: z.undefined().optional()
};
/**
* POST /s/<token>/comments — create a thread with the first comment.
*/
const createPublicShareCommentThreadApi = {
	method: "POST",
	path: "/s/:token/comments",
	pathParams: z.object({ token: z.string().min(1) }),
	bodySchema: z.object({
		target: annotationTargetSchema,
		body: commentBodySchema,
		displayName: displayNameSchema,
		authorToken: authorTokenSchema,
		/** Snapshot version the reviewer is viewing. Defaults to latest ready. */
		shareVersion: z.number().int().positive().optional(),
		referenceIds: referenceIdsSchema.optional(),
		draftToken: draftTokenSchema.optional()
	}),
	responseSchema: annotationThreadSchema
};
/**
* POST /s/<token>/comments/<threadId> — reply to a thread (anonymous reviewer).
*/
const replyPublicShareCommentThreadApi = {
	method: "POST",
	path: "/s/:token/comments/:threadId",
	pathParams: z.object({
		token: z.string().min(1),
		threadId: z.uuid()
	}),
	bodySchema: z.object({
		body: commentBodySchema,
		displayName: displayNameSchema,
		authorToken: authorTokenSchema,
		referenceIds: referenceIdsSchema.optional(),
		draftToken: draftTokenSchema.optional()
	}),
	responseSchema: annotationCommentSchema
};
/**
* POST /s/<token>/comments/<threadId>/reactions — toggle a reaction (anonymous).
*/
const togglePublicShareCommentReactionApi = {
	method: "POST",
	path: "/s/:token/comments/:threadId/reactions",
	pathParams: z.object({
		token: z.string().min(1),
		threadId: z.uuid()
	}),
	bodySchema: z.object({
		commentId: z.uuid(),
		emoji: z.enum(annotationReactionEmojis),
		displayName: displayNameSchema,
		authorToken: authorTokenSchema
	}),
	responseSchema: z.object({
		reaction: annotationReactionSchema.optional(),
		removed: z.boolean()
	})
};
/**
* GET /api/share/comments?shareId=|fileToken= — list threads for the owner.
*/
const listShareCommentsApi = {
	method: "GET",
	path: "/api/share/comments",
	queryParams: z.object({
		shareId: z.uuid().optional(),
		fileToken: z.uuid().optional()
	}).refine((query) => query.shareId !== void 0 !== (query.fileToken !== void 0), { message: "Exactly one of shareId or fileToken is required" }),
	responseSchema: annotationThreadsResponseSchema,
	bodySchema: z.undefined().optional()
};
/**
* POST /api/share/comments — create a thread as the share owner.
* Attaches to a share version. Defaults to latest ready, or `0` for comments-only drafts.
*/
const createShareCommentThreadApi = {
	method: "POST",
	path: "/api/share/comments",
	bodySchema: z.object({
		target: annotationTargetSchema,
		body: commentBodySchema,
		displayName: displayNameSchema.optional(),
		shareId: z.uuid().optional(),
		fileToken: z.uuid().optional(),
		shareVersion: z.number().int().nonnegative().optional(),
		referenceIds: referenceIdsSchema.optional(),
		draftToken: draftTokenSchema.optional()
	}).refine((body) => body.shareId !== void 0 !== (body.fileToken !== void 0), { message: "Exactly one of shareId or fileToken is required" }),
	responseSchema: annotationThreadSchema
};
/**
* POST /api/share/comments/<threadId> — owner reply.
*/
const replyShareCommentThreadApi = {
	method: "POST",
	path: "/api/share/comments/:threadId",
	pathParams: z.object({ threadId: z.uuid() }),
	bodySchema: z.object({
		body: commentBodySchema,
		displayName: displayNameSchema.optional(),
		referenceIds: referenceIdsSchema.optional(),
		draftToken: draftTokenSchema.optional()
	}),
	responseSchema: annotationCommentSchema
};
/**
* POST /s/<token>/references — register a reviewer reference upload.
*/
const registerPublicCommentReferenceApi = {
	method: "POST",
	path: "/s/:token/references",
	pathParams: z.object({ token: z.string().min(1) }),
	bodySchema: z.object({
		...registerReferenceBodyShape,
		authorToken: authorTokenSchema
	}),
	responseSchema: registerCommentReferenceResponseSchema
};
/**
* POST /s/<token>/references/<referenceId>/complete — confirm the upload.
*/
const completePublicCommentReferenceApi = {
	method: "POST",
	path: "/s/:token/references/:referenceId/complete",
	pathParams: z.object({
		token: z.string().min(1),
		referenceId: z.uuid()
	}),
	bodySchema: z.object({ draftToken: draftTokenSchema }),
	responseSchema: commentReferenceResponseSchema
};
/**
* DELETE /s/<token>/references/<referenceId> — drop an unattached draft.
*/
const deletePublicCommentReferenceApi = {
	method: "DELETE",
	path: "/s/:token/references/:referenceId",
	pathParams: z.object({
		token: z.string().min(1),
		referenceId: z.uuid()
	}),
	bodySchema: z.object({ draftToken: draftTokenSchema }),
	responseSchema: z.object({ deleted: z.literal(true) })
};
/**
* POST /api/share/comments/references — register an author reference upload.
*/
const registerShareCommentReferenceApi = {
	method: "POST",
	path: "/api/share/comments/references",
	bodySchema: z.object({
		...registerReferenceBodyShape,
		shareId: z.uuid().optional(),
		fileToken: z.uuid().optional()
	}).refine((body) => body.shareId !== void 0 !== (body.fileToken !== void 0), { message: "Exactly one of shareId or fileToken is required" }),
	responseSchema: registerCommentReferenceResponseSchema
};
/**
* POST /api/share/comments/references/<referenceId>/complete — confirm upload.
*/
const completeShareCommentReferenceApi = {
	method: "POST",
	path: "/api/share/comments/references/:referenceId/complete",
	pathParams: z.object({ referenceId: z.uuid() }),
	bodySchema: z.object({ draftToken: draftTokenSchema }),
	responseSchema: commentReferenceResponseSchema
};
/**
* DELETE /api/share/comments/references/<referenceId> — drop a draft.
*/
const deleteShareCommentReferenceApi = {
	method: "DELETE",
	path: "/api/share/comments/references/:referenceId",
	pathParams: z.object({ referenceId: z.uuid() }),
	bodySchema: z.object({ draftToken: draftTokenSchema }),
	responseSchema: z.object({ deleted: z.literal(true) })
};
/**
* GET /api/share/comments/references/<referenceId> — reference bytes via signed URL.
*
* With `format=url` answers `{ url }`; otherwise redirects to the signed URL.
*/
const getShareCommentReferenceContentApi = {
	method: "GET",
	path: "/api/share/comments/references/:referenceId",
	pathParams: z.object({ referenceId: z.uuid() }),
	queryParams: z.object({
		format: z.literal("url").optional(),
		size: z.number().int().positive().optional()
	}),
	responseSchema: commentReferenceUrlResponseSchema,
	bodySchema: z.undefined().optional()
};
/**
* PATCH /api/share/comments/<threadId> — resolve / reopen / archive.
*/
const updateShareCommentThreadStatusApi = {
	method: "PATCH",
	path: "/api/share/comments/:threadId",
	pathParams: z.object({ threadId: z.uuid() }),
	bodySchema: z.object({ status: z.enum([
		"open",
		"resolved",
		"archived"
	]) }),
	responseSchema: annotationThreadSchema
};
/**
* PATCH /api/share/comments/<threadId>/target — move a thread marker (owner).
*/
const updateShareCommentThreadTargetApi = {
	method: "PATCH",
	path: "/api/share/comments/:threadId/target",
	pathParams: z.object({ threadId: z.uuid() }),
	bodySchema: z.object({ target: annotationTargetSchema }),
	responseSchema: annotationThreadSchema
};
/**
* PATCH /s/<token>/comments/<threadId>/target — move a thread marker (public).
*/
const updatePublicShareCommentThreadTargetApi = {
	method: "PATCH",
	path: "/s/:token/comments/:threadId/target",
	pathParams: z.object({
		token: z.string().min(1),
		threadId: z.uuid()
	}),
	bodySchema: z.object({
		target: annotationTargetSchema,
		displayName: displayNameSchema,
		authorToken: authorTokenSchema
	}),
	responseSchema: annotationThreadSchema
};
/**
* POST /api/share/comments/<threadId>/reactions — owner toggle reaction.
*/
const toggleShareCommentReactionApi = {
	method: "POST",
	path: "/api/share/comments/:threadId/reactions",
	pathParams: z.object({ threadId: z.uuid() }),
	bodySchema: z.object({
		commentId: z.uuid(),
		emoji: z.enum(annotationReactionEmojis),
		displayName: displayNameSchema.optional()
	}),
	responseSchema: z.object({
		reaction: annotationReactionSchema.optional(),
		removed: z.boolean()
	})
};
/**
* DELETE /api/share/comments/items/<commentId> — soft-delete a comment (owner).
*/
const deleteShareCommentApi = {
	method: "DELETE",
	path: "/api/share/comments/items/:commentId",
	pathParams: z.object({ commentId: z.uuid() }),
	responseSchema: z.object({ deleted: z.literal(true) }),
	bodySchema: z.undefined().optional()
};
const cloudDocCommentsPathParams = z.object({ id: z.uuid() });
/**
* A pen.dev account comments under its own name. A reviewer without one
* names themselves and keeps an author token, like on a public share.
*/
const cloudDocReviewerShape = {
	displayName: displayNameSchema.optional(),
	authorToken: authorTokenSchema.optional()
};
/**
* GET /api/cloud-docs/<id>/comments — threads on a cloud document. Anyone who
* can comment.
*/
const listCloudDocCommentsApi = {
	method: "GET",
	path: "/api/cloud-docs/:id/comments",
	pathParams: cloudDocCommentsPathParams,
	responseSchema: annotationThreadsResponseSchema,
	bodySchema: z.undefined().optional()
};
/**
* POST /api/cloud-docs/<id>/comments — start a thread. Threads belong to the
* document, not to a version.
*/
const createCloudDocCommentThreadApi = {
	method: "POST",
	path: "/api/cloud-docs/:id/comments",
	pathParams: cloudDocCommentsPathParams,
	bodySchema: z.object({
		target: annotationTargetSchema,
		body: commentBodySchema,
		...cloudDocReviewerShape,
		referenceIds: referenceIdsSchema.optional(),
		draftToken: draftTokenSchema.optional()
	}),
	responseSchema: annotationThreadSchema
};
/**
* POST /api/cloud-docs/<id>/comments/<threadId> — reply to a thread.
*/
const replyCloudDocCommentThreadApi = {
	method: "POST",
	path: "/api/cloud-docs/:id/comments/:threadId",
	pathParams: cloudDocCommentsPathParams.extend({ threadId: z.uuid() }),
	bodySchema: z.object({
		body: commentBodySchema,
		...cloudDocReviewerShape,
		referenceIds: referenceIdsSchema.optional(),
		draftToken: draftTokenSchema.optional()
	}),
	responseSchema: annotationCommentSchema
};
/**
* PATCH /api/cloud-docs/<id>/comments/<threadId> — resolve / reopen /
* archive. Anyone who can edit the document.
*/
const updateCloudDocCommentThreadStatusApi = {
	method: "PATCH",
	path: "/api/cloud-docs/:id/comments/:threadId",
	pathParams: cloudDocCommentsPathParams.extend({ threadId: z.uuid() }),
	bodySchema: z.object({ status: z.enum([
		"open",
		"resolved",
		"archived"
	]) }),
	responseSchema: annotationThreadSchema
};
/**
* PATCH /api/cloud-docs/<id>/comments/<threadId>/target — move a thread's
* marker. Editors move any thread; others only the threads they started.
*/
const updateCloudDocCommentThreadTargetApi = {
	method: "PATCH",
	path: "/api/cloud-docs/:id/comments/:threadId/target",
	pathParams: cloudDocCommentsPathParams.extend({ threadId: z.uuid() }),
	bodySchema: z.object({
		target: annotationTargetSchema,
		authorToken: authorTokenSchema.optional()
	}),
	responseSchema: annotationThreadSchema
};
/**
* POST /api/cloud-docs/<id>/comments/references — register an image upload.
*/
const registerCloudDocCommentReferenceApi = {
	method: "POST",
	path: "/api/cloud-docs/:id/comments/references",
	pathParams: cloudDocCommentsPathParams,
	bodySchema: z.object({
		...registerReferenceBodyShape,
		authorToken: authorTokenSchema.optional()
	}),
	responseSchema: registerCommentReferenceResponseSchema
};
/**
* POST /api/cloud-docs/<id>/comments/references/<referenceId>/complete —
* confirm the upload.
*/
const completeCloudDocCommentReferenceApi = {
	method: "POST",
	path: "/api/cloud-docs/:id/comments/references/:referenceId/complete",
	pathParams: cloudDocCommentsPathParams.extend({ referenceId: z.uuid() }),
	bodySchema: z.object({ draftToken: draftTokenSchema }),
	responseSchema: commentReferenceResponseSchema
};
/**
* DELETE /api/cloud-docs/<id>/comments/references/<referenceId> — drop an
* unattached draft.
*/
const deleteCloudDocCommentReferenceApi = {
	method: "DELETE",
	path: "/api/cloud-docs/:id/comments/references/:referenceId",
	pathParams: cloudDocCommentsPathParams.extend({ referenceId: z.uuid() }),
	bodySchema: z.object({ draftToken: draftTokenSchema }),
	responseSchema: z.object({ deleted: z.literal(true) })
};
/**
* GET /api/cloud-docs/<id>/comments/references/<referenceId> — reference
* bytes via signed URL. With `format=url` answers `{ url }`; otherwise
* redirects to the signed URL.
*/
const getCloudDocCommentReferenceContentApi = {
	method: "GET",
	path: "/api/cloud-docs/:id/comments/references/:referenceId",
	pathParams: cloudDocCommentsPathParams.extend({ referenceId: z.uuid() }),
	queryParams: z.object({
		format: z.literal("url").optional(),
		size: z.number().int().positive().optional()
	}),
	responseSchema: commentReferenceUrlResponseSchema,
	bodySchema: z.undefined().optional()
};
//#endregion
//#region src/client.ts
/**
* Type-safe API request function that validates request body against the schema
* and ensures all required parameters are provided based on the API definition.
*
* @example
* ```typescript
* // API without path parameters (with config)
* const response = await apiRequest({
*   api: downloadSignerApi,
*   body: {
*     bucket: "pencil-desktop-releases",
*     file: "file.zip",
*     signedUrlTtl: 60000
*   },
*   config: {
*     baseUrl: "https://api.example.com",
*     authToken: "token123"
*   }
* });
*
* // API with path parameters (config is optional)
* const response = await apiRequest({
*   api: createDirectoryApi,
*   pathParams: {
*     workspaceId: "workspace-123"
*   },
*   body: {
*     type: "directory",
*     name: "New Folder",
*     parentId: null
*   },
*   // config is optional - defaults to empty baseUrl and authToken
* });
*
* // JSON body request (e.g. signed upload)
* const response = await apiRequest({
*   api: uploadFileBySignedUrlApi,
*   pathParams: {
*     workspaceId: "workspace-123"
*   },
*   body: {
*     fileName: "design.pen",
*     fileSize: 1024,
*     fileType: "application/octet-stream",
*     parentId: null,
*   },
* });
* ```
*/
async function apiRequest(options) {
	const { api, body, config } = options;
	const credentials = config?.credentials;
	const pathParams = "pathParams" in options ? options.pathParams : void 0;
	const queryParams = "queryParams" in options ? options.queryParams : void 0;
	const apiHeaders = "headers" in options ? options.headers : void 0;
	const validationResult = api.bodySchema.safeParse(body);
	if (!validationResult.success) throw new Error(`Invalid request body: ${validationResult.error.issues.map((err) => `${err.path.join(".")}: ${err.message}`).join(", ")}`);
	let resolvedPath = api.path;
	if ("pathParams" in api && api.pathParams) {
		const pathParamsSchema = api.pathParams;
		if (!pathParams) throw new Error("Path parameters are required but not provided");
		const pathParamsValidation = pathParamsSchema.safeParse(pathParams);
		if (!pathParamsValidation.success) throw new Error(`Invalid path parameters: ${pathParamsValidation.error.issues.map((err) => `${err.path.map(String).join(".")}: ${err.message}`).join(", ")}`);
		const validatedParams = pathParamsValidation.data;
		for (const [key, value] of Object.entries(validatedParams)) resolvedPath = resolvedPath.replace(`:${key}`, String(value));
		const remainingParams = resolvedPath.match(/:[a-zA-Z0-9_]+/g);
		if (remainingParams && remainingParams.length > 0) throw new Error(`Missing path parameters: ${remainingParams.join(", ")}`);
	}
	const baseUrl = config?.baseUrl ?? "";
	const authToken = config?.authToken ?? "";
	const redirect = config?.redirect;
	const signal = config?.signal;
	const extraHeaders = config?.extraHeaders;
	const resolvedPathForHost = (() => {
		if (!baseUrl.startsWith("http://") && !baseUrl.startsWith("https://")) return false;
		try {
			const url = new URL(baseUrl);
			return url.hostname.startsWith("api.") || url.pathname.endsWith("/api");
		} catch {
			return false;
		}
	})() && resolvedPath.startsWith("/api") ? resolvedPath === "/api" ? "/" : resolvedPath.replace(/^\/api(\/|$)/, "/") : resolvedPath;
	let queryString = "";
	if ("queryParams" in api && api.queryParams) {
		const queryParamsSchema = api.queryParams;
		if (!queryParams) throw new Error("Query parameters are required but not provided");
		const queryParamsValidation = queryParamsSchema.safeParse(queryParams);
		if (!queryParamsValidation.success) throw new Error(`Invalid query parameters: ${queryParamsValidation.error.issues.map((err) => `${err.path.map(String).join(".")}: ${err.message}`).join(", ")}`);
		const validatedQuery = queryParamsValidation.data;
		const searchParams = new URLSearchParams();
		for (const [key, value] of Object.entries(validatedQuery)) {
			if (value === void 0) continue;
			searchParams.set(key, String(value));
		}
		const query = searchParams.toString();
		queryString = query.length > 0 ? `?${query}` : "";
	}
	const url = `${baseUrl}${resolvedPathForHost}${queryString}`;
	const apiDefinedHeaders = "headers" in api && apiHeaders ? apiHeaders : {};
	const headers = {
		Accept: "application/json",
		...!("headers" in api) && { "Content-Type": "application/json" },
		...apiDefinedHeaders,
		...extraHeaders ?? {},
		...authToken && { Authorization: `Bearer ${authToken}` }
	};
	return await fetch(url, {
		method: api.method,
		headers,
		body: JSON.stringify(validationResult.data),
		...redirect !== void 0 && { redirect },
		...signal !== void 0 && { signal },
		...credentials !== void 0 && { credentials }
	});
}
/**
* Type-safe streaming API request. Returns the raw Response so callers can
* passthrough SSE bodies without parsing.
*/
async function apiStreamRequest(options) {
	const { api, body, config } = options;
	const validationResult = api.bodySchema.safeParse(body);
	if (!validationResult.success) throw new Error(`Invalid request body: ${validationResult.error.issues.map((err) => `${err.path.join(".")}: ${err.message}`).join(", ")}`);
	const baseUrl = config?.baseUrl ?? "";
	const authToken = config?.authToken ?? "";
	const signal = config?.signal;
	const extraHeaders = config?.extraHeaders;
	const headers = {
		"Content-Type": "application/json",
		..."headers" in api ? api.headers ?? {} : {},
		...extraHeaders ?? {},
		...authToken && { Authorization: `Bearer ${authToken}` }
	};
	const url = `${baseUrl}${api.path}`;
	return fetch(url, {
		method: api.method,
		headers,
		body: JSON.stringify(validationResult.data),
		...signal !== void 0 && { signal }
	});
}
function getValidationErrors(validationResult) {
	const { issues } = validationResult.error;
	if (issues.length === 1) return issues[0].message;
	return issues.map((issue) => {
		const path = issue.path.join(".");
		return path.length > 0 ? `[${path}]: ${issue.message}` : issue.message;
	}).join("\n");
}
/** A non-2xx response, with the server's message when it sent one. */
var ApiResponseError = class extends Error {
	constructor(message, status) {
		super(message);
		this.status = status;
	}
};
/**
* Parses a response from `apiRequest`, which doesn't throw on an error
* status: throws ApiResponseError with the server's message instead.
*/
async function readJson(response, schema) {
	const json = await response.json().catch(() => void 0);
	if (!response.ok) throw new ApiResponseError(json && typeof json === "object" && "message" in json ? String(json.message) : `Request failed (${response.status})`, response.status);
	const parsed = schema.safeParse(json);
	if (!parsed.success) {
		const issues = parsed.error.issues.map((issue) => issue.message).join(", ");
		throw new Error(`Invalid response: ${issues}`);
	}
	return parsed.data;
}
//#endregion
//#region src/share.ts
/**
* Snapshot = immutable versions, no edit. Cloud = live A/B slots, edit allowed.
* Document = a cloud document stored as versioned files (`/d/<id>`).
*/
const shareLinkKindSchema = z.enum([
	"snapshot",
	"cloud",
	"document"
]);
const shareTooManyFilesMessage = `A share can include at most ${SHARE_MAX_FILES$1} files`;
const shareCapabilitySchema = z.enum([
	"view",
	"comment",
	"download",
	"copy",
	"edit"
]);
const shareAccessRuleTypeSchema = z.enum([
	"anyone",
	"email",
	"domain",
	"organization",
	"workspace"
]);
const shareCapabilityPolicyModeSchema = z.enum(["inherit", "explicit"]);
const shareAccessRuleSchema = z.object({
	id: z.uuid().optional(),
	capability: shareCapabilitySchema,
	ruleType: shareAccessRuleTypeSchema,
	organizationId: z.uuid().optional(),
	organizationName: z.string().min(1).optional(),
	workspaceId: z.uuid().optional(),
	workspaceName: z.string().min(1).optional(),
	email: z.string().email().optional(),
	domain: z.string().trim().min(1).regex(/^[a-z0-9.-]+\.[a-z]{2,}$/i, "Invalid domain").optional()
});
const shareAccessModeSchema = z.enum(["anyone", "restricted"]);
const shareAccessStateSchema = z.object({
	mode: shareAccessModeSchema,
	viewRules: z.array(shareAccessRuleSchema),
	commentRules: z.array(shareAccessRuleSchema),
	editRules: z.array(shareAccessRuleSchema).optional(),
	downloadRules: z.array(shareAccessRuleSchema).optional(),
	commentPolicyMode: shareCapabilityPolicyModeSchema,
	editPolicyMode: shareCapabilityPolicyModeSchema.optional(),
	downloadPolicyMode: shareCapabilityPolicyModeSchema
});
const identityOAuthProviderSchema = z.enum(["google", "microsoft"]);
const sha256Hex$1 = z.string().length(64).regex(/^[0-9a-f]+$/, "sha256 must be lowercase hex");
const shareFileWithPathSchema = z.object({
	path: z.string().trim().min(1),
	sha256: sha256Hex$1,
	size: z.number().int().positive(),
	contentType: z.string().trim().min(1)
});
const shareFileMetaSchema = z.object({
	sha256: sha256Hex$1,
	size: z.number().int().positive(),
	contentType: z.string().trim().min(1)
});
const sharePreviewMetaSchema = z.object({
	sha256: sha256Hex$1,
	size: z.number().int().positive(),
	contentType: z.literal("image/png")
});
/**
* `live` — A/B slots + mutable root for auto-publish (web-editor).
* `snapshot` (default) — append immutable versions.
*/
const sharePublishModeSchema = z.enum(["snapshot", "live"]);
/**
* POST /api/share/start — create share link, draft version + file mappings.
*/
const shareStartApi = {
	method: "POST",
	path: "/api/share/start",
	bodySchema: z.object({
		rootFilePath: z.string().trim().min(1),
		files: z.array(shareFileWithPathSchema).min(1).max(SHARE_MAX_FILES$1, shareTooManyFilesMessage),
		/** Omit for a new share link (created here). Pass when appending a version. */
		shareId: z.uuid().optional(),
		/** Required when creating a new share link. Ignored when appending a version. */
		fileToken: z.uuid().optional(),
		/** Path on disk when the link was first created (audit / hint only). */
		sourcePathAtShare: z.string().trim().min(1).optional(),
		/** Target workspace for a new link. Omit to use personal Shared workspace. */
		workspaceId: z.uuid().optional(),
		expiresAt: z.iso.datetime().optional(),
		maxDownloads: z.number().int().positive().optional(),
		/** Optional PNG preview for Open Graph link unfurling. */
		preview: sharePreviewMetaSchema.optional(),
		mode: sharePublishModeSchema.optional()
	}).refine((body) => body.shareId !== void 0 || body.fileToken !== void 0, { message: "fileToken is required when creating a new share link" }),
	responseSchema: z.object({
		workspaceId: z.string(),
		shareId: z.string(),
		shareToken: z.string().min(1),
		shareUrl: z.url(),
		versionId: z.uuid(),
		missing: z.array(sha256Hex$1),
		/**
		* Live mode only: head was already flipped because nothing needed upload.
		* Client should skip `/api/share/finish`.
		*/
		complete: z.boolean().optional(),
		/**
		* Present for `mode: "live"` when blobs still need upload — signed PUT URLs
		* so the client can skip a separate `/api/share/sign` round trip.
		*/
		uploads: z.array(z.object({
			sha256: sha256Hex$1,
			signedUploadUrl: z.url(),
			headers: z.record(z.string().min(1), z.string().min(1))
		})).optional()
	})
};
/**
* POST /api/share/sign — signed PUT URLs for blobs still uploading in the draft version.
*/
const shareSignApi = {
	method: "POST",
	path: "/api/share/sign",
	bodySchema: z.object({
		shareId: z.uuid(),
		versionId: z.uuid(),
		uploads: z.array(shareFileMetaSchema).max(SHARE_MAX_FILES$1, shareTooManyFilesMessage)
	}),
	responseSchema: z.object({ uploads: z.array(z.object({
		sha256: sha256Hex$1,
		signedUploadUrl: z.url(),
		headers: z.record(z.string().min(1), z.string().min(1))
	})) })
};
/**
* POST /api/share/finish — mark draft version ready after blobs are uploaded.
*/
const shareFinishApi = {
	method: "POST",
	path: "/api/share/finish",
	bodySchema: z.object({
		shareId: z.uuid(),
		versionId: z.uuid(),
		rootFilePath: z.string().trim().min(1),
		files: z.array(shareFileWithPathSchema).min(1).max(SHARE_MAX_FILES$1, shareTooManyFilesMessage),
		preview: sharePreviewMetaSchema.optional(),
		mode: sharePublishModeSchema.optional()
	}),
	responseSchema: z.object({
		workspaceId: z.string(),
		shareId: z.string(),
		shareToken: z.string().min(1),
		versionId: z.string(),
		versionNumber: z.number().int().positive(),
		shareUrl: z.url()
	})
};
/**
* GET /api/share?shareId=<uuid> — list versions for a share link (workspace versions modal).
*/
const listShareVersionsApi = {
	method: "GET",
	path: "/api/share",
	queryParams: z.object({ shareId: z.uuid("shareId must be a valid UUID") }),
	responseSchema: z.object({ versions: z.array(z.object({
		id: z.uuid(),
		versionNumber: z.number().int().positive(),
		createdAt: z.string()
	})) }),
	bodySchema: z.undefined().optional()
};
/** GET /s/<token>/manifest (?v=<version> for a specific version) */
const shareRuntimeManifestSchema = z.object({
	version: z.number().int().positive(),
	rootPath: z.string().min(1),
	previewObjectId: z.uuid().optional(),
	etag: z.string().min(1).optional(),
	files: z.record(z.string(), z.object({
		id: z.uuid(),
		contentType: z.string().min(1),
		sha256: z.string().optional()
	})),
	/** Granted capabilities for the caller's identity (view is always true when manifest returns 200). */
	capabilities: z.object({
		view: z.literal(true),
		comment: z.boolean(),
		download: z.boolean(),
		/** Anonymous caller; commenting requires a verified identity. */
		commentAuthRequired: z.boolean().optional(),
		commentRestriction: z.enum(["membership", "recipients"]).optional(),
		/** Anonymous caller; downloading requires a verified identity. */
		downloadAuthRequired: z.boolean().optional(),
		downloadRestriction: z.enum(["membership", "recipients"]).optional(),
		/** Caller may edit the live share (pen.dev account with an edit grant, or the owner). */
		edit: z.boolean().optional(),
		/** Edit is granted to specific people; sign in with a pen.dev account to use it. */
		editAuthRequired: z.boolean().optional(),
		/** Share link id the publish endpoints take. Present only with `edit`. */
		shareId: z.uuid().optional(),
		/** Verified share-viewer email when the caller has an identity session. */
		viewerEmail: z.email().optional()
	}).optional()
});
/** GET /s/<token>/objects/<id>?format=url — signed download URL for direct client fetch */
const shareObjectSignedUrlSchema = z.object({ url: z.url() });
/**
* GET /api/share/status?shareId=<uuid>|fileToken=<uuid>&targetWorkspaceId=<uuid?>
* Share link metadata and workspace mismatch check for the editor.
*/
const shareStatusApi = {
	method: "GET",
	path: "/api/share/status",
	queryParams: z.object({
		shareId: z.uuid().optional(),
		fileToken: z.uuid().optional(),
		targetWorkspaceId: z.uuid().optional(),
		hintPath: z.string().optional()
	}).refine((query) => query.shareId !== void 0 !== (query.fileToken !== void 0), { message: "Exactly one of shareId or fileToken is required" }),
	responseSchema: z.object({
		shareId: z.string(),
		shareToken: z.string(),
		shareUrl: z.url(),
		/** False for comments-only drafts and in-flight uploads with no ready snapshot. */
		hasReadyVersion: z.boolean(),
		/** Snapshot or cloud. Source of truth for what the link allows. */
		kind: shareLinkKindSchema,
		/** True when kind is cloud. Kept for older clients. */
		isLive: z.boolean().optional(),
		workspaceId: z.string(),
		workspaceName: z.string().min(1),
		isDisabled: z.boolean(),
		targetWorkspaceId: z.string(),
		targetWorkspaceName: z.string().min(1),
		workspaceMismatch: z.boolean(),
		sourcePathAtShare: z.string().optional(),
		pathMismatch: z.boolean().optional(),
		access: shareAccessStateSchema,
		expiresAt: z.iso.datetime().nullable().optional(),
		maxDownloads: z.number().int().positive().nullable().optional()
	}),
	bodySchema: z.undefined().optional()
};
/**
* POST /api/share/convert — flip a share between snapshot and cloud in place.
* Owner-only. Same shareId and token; freeze keeps the active head pointer and
* clears edit grants.
*/
const convertShareApi = {
	method: "POST",
	path: "/api/share/convert",
	bodySchema: z.object({
		shareId: z.uuid("shareId must be a valid UUID"),
		kind: z.enum(["snapshot", "cloud"])
	}),
	responseSchema: z.object({
		shareId: z.uuid(),
		shareToken: z.string().min(1),
		shareUrl: z.url(),
		kind: shareLinkKindSchema
	})
};
/**
* GET /api/share/resolve?shareId= — ACL-aware open path for a cloud (or
* snapshot) share by id. Returns the token and the caller's capabilities for
* view-allowed callers; 404 otherwise so a shareId never reveals existence.
*/
const resolveShareApi = {
	method: "GET",
	path: "/api/share/resolve",
	queryParams: z.object({ shareId: z.uuid("shareId must be a valid UUID") }),
	responseSchema: z.object({
		shareId: z.uuid(),
		shareToken: z.string().min(1),
		shareUrl: z.url(),
		kind: shareLinkKindSchema,
		capabilities: z.object({
			view: z.literal(true),
			comment: z.boolean(),
			download: z.boolean(),
			edit: z.boolean(),
			editAuthRequired: z.boolean().optional(),
			shareId: z.uuid().optional(),
			commentAuthRequired: z.boolean().optional(),
			commentRestriction: z.enum(["membership", "recipients"]).optional(),
			downloadAuthRequired: z.boolean().optional(),
			downloadRestriction: z.enum(["membership", "recipients"]).optional(),
			viewerEmail: z.email().optional()
		})
	}),
	bodySchema: z.undefined().optional()
};
/** One cloud document in a dashboard catalog (the share link itself). */
const cloudDocListItemSchema = z.object({
	shareId: z.uuid(),
	shareToken: z.string().min(1),
	shareUrl: z.url(),
	kind: z.literal("cloud"),
	/** Display name derived from the path recorded at share time. */
	name: z.string().min(1),
	sourcePathAtShare: z.string().optional(),
	workspaceId: z.uuid(),
	workspaceName: z.string().min(1).optional(),
	updatedAt: z.iso.datetime(),
	createdAt: z.iso.datetime(),
	/**
	* owner = link creator; editor = can publish; viewer = can open read-only
	* (workspace catalog only).
	*/
	role: z.enum([
		"owner",
		"editor",
		"viewer"
	])
});
/**
* GET /api/share/cloud-docs?workspaceId= — cloud-kind links in a workspace the
* caller can access, filtered to links they may view.
*/
const listWorkspaceCloudDocsApi = {
	method: "GET",
	path: "/api/share/cloud-docs",
	queryParams: z.object({ workspaceId: z.uuid("workspaceId must be a valid UUID") }),
	responseSchema: z.object({ items: z.array(cloudDocListItemSchema) }),
	bodySchema: z.undefined().optional()
};
/**
* GET /api/share/cloud-docs/shared-with-me — cloud links where the caller has
* edit (not merely view), excluding links they created and links in workspaces
* they already belong to (those show under the workspace catalog).
*/
const listSharedWithMeCloudDocsApi = {
	method: "GET",
	path: "/api/share/cloud-docs/shared-with-me",
	responseSchema: z.object({ items: z.array(cloudDocListItemSchema) }),
	bodySchema: z.undefined().optional()
};
const shareAccessRuleInputSchema = shareAccessRuleSchema.omit({
	id: true,
	capability: true
}).extend({ ruleType: shareAccessRuleTypeSchema });
/**
* POST /api/share/access — replace view rules and optional capability policy modes.
*/
const updateShareAccessApi = {
	method: "POST",
	path: "/api/share/access",
	bodySchema: z.object({
		shareId: z.uuid(),
		/**
		* Empty means owner-only restricted access (the share dialog shows the
		* author without requiring an explicit email rule). An empty list must
		* include at least one capability policy mode so persistence leaves a
		* restricted marker — otherwise legacy defaults treat “no rules and no
		* policies” as a public anyone link. Use a single
		* `{ ruleType: "anyone" }` rule for a public link.
		*/
		viewRules: z.array(shareAccessRuleInputSchema).max(100),
		commentPolicyMode: shareCapabilityPolicyModeSchema.optional(),
		commentRules: z.array(shareAccessRuleInputSchema).max(100).optional(),
		editPolicyMode: shareCapabilityPolicyModeSchema.optional(),
		editRules: z.array(shareAccessRuleInputSchema).max(100).optional(),
		downloadPolicyMode: shareCapabilityPolicyModeSchema.optional(),
		downloadRules: z.array(shareAccessRuleInputSchema).max(100).optional()
	}).superRefine((body, ctx) => {
		if (body.viewRules.some((r) => r.ruleType === "anyone") && body.viewRules.length > 1) ctx.addIssue({
			code: "custom",
			message: "Anyone cannot be combined with other view rules",
			path: ["viewRules"]
		});
		if (body.viewRules.length === 0 && body.commentPolicyMode === void 0 && body.editPolicyMode === void 0 && body.downloadPolicyMode === void 0) ctx.addIssue({
			code: "custom",
			message: "Empty viewRules requires at least one capability policy mode to mark restricted access",
			path: ["viewRules"]
		});
		if (body.commentPolicyMode === "explicit" && body.commentRules === void 0) ctx.addIssue({
			code: "custom",
			message: "commentRules required when commentPolicyMode is explicit",
			path: ["commentRules"]
		});
		if (body.editPolicyMode === "explicit" && body.editRules === void 0) ctx.addIssue({
			code: "custom",
			message: "editRules required when editPolicyMode is explicit",
			path: ["editRules"]
		});
		if (body.downloadPolicyMode === "explicit" && body.downloadRules === void 0) ctx.addIssue({
			code: "custom",
			message: "downloadRules required when downloadPolicyMode is explicit",
			path: ["downloadRules"]
		});
	}),
	responseSchema: z.object({ access: shareAccessStateSchema })
};
/**
* POST /api/share/ensure-draft — create a comments-only share link + version 0
* without uploading document bytes. Does not return a public share URL.
*/
const ensureDraftShareApi = {
	method: "POST",
	path: "/api/share/ensure-draft",
	bodySchema: z.object({
		fileToken: z.uuid(),
		workspaceId: z.uuid().optional(),
		sourcePathAtShare: z.string().trim().min(1).optional()
	}),
	responseSchema: z.object({
		shareId: z.uuid(),
		status: z.enum(["new", "existing"])
	})
};
/** DELETE /api/share — revoke, disable, delete link, or delete one version. */
const revokeShareApi = {
	method: "DELETE",
	path: "/api/share",
	bodySchema: z.object({
		shareId: z.uuid("shareId must be a valid UUID"),
		action: z.enum([
			"disable",
			"revoke",
			"delete",
			"delete-version"
		]),
		versionId: z.uuid("versionId must be a valid UUID").optional()
	}),
	responseSchema: z.object({
		shareUrl: z.url().optional(),
		shareToken: z.string().min(1).optional(),
		disabled: z.literal(true).optional(),
		deletedWholeShare: z.boolean().optional(),
		remainingVersionCount: z.number().int().nonnegative().optional(),
		deletedWorkspaceItemCount: z.number().int().nonnegative().optional()
	})
};
/**
* POST /api/share-viewer/editor-session/mint
* NextAuth session required. Mints a one-time code for web-editor device JWT handoff.
*/
const mintEditorSessionHandoffApi = {
	method: "POST",
	path: "/api/share-viewer/editor-session/mint",
	bodySchema: z.undefined().optional(),
	responseSchema: z.object({
		code: z.string().min(1),
		/** The account the code signs in, so the editor can name it. */
		email: z.string().optional()
	})
};
/**
* POST /api/share-viewer/editor-session/exchange
* Body: { code, deviceId }. Exchanges the handoff code for a web-editor device JWT.
*/
const exchangeEditorSessionHandoffApi = {
	method: "POST",
	path: "/api/share-viewer/editor-session/exchange",
	bodySchema: z.object({
		code: z.string().trim().min(1, "code is required"),
		deviceId: z.string().trim().min(1, "deviceId is required")
	}),
	responseSchema: z.object({
		email: z.email(),
		sessionToken: z.string().min(1),
		slug: z.string().optional(),
		profileUrl: z.string().optional()
	})
};
//#endregion
//#region src/cloud-docs.ts
const CLOUD_DOCUMENT_MAX_PREVIEW_SIZE = 5242880;
const CLOUD_DOCUMENT_PREVIEW_TYPES = [
	"image/png",
	"image/webp",
	"image/jpeg"
];
const sha256Hex = z.string().length(64).regex(/^[0-9a-f]+$/, "sha256 must be lowercase hex");
const cloudDocPathSchema = z.string().refine(isValidCloudDocumentPath, { message: "Invalid document path" });
const cloudDocNameSchema = z.string().trim().min(1).max(200).regex(/^[^/\\\u0000-\u001f\u007f]+$/, "Invalid document name");
const createCloudDocApi = {
	method: "POST",
	path: "/api/cloud-docs",
	bodySchema: z.object({
		name: cloudDocNameSchema.optional(),
		workspaceId: z.uuid().optional(),
		/** Start an import: hidden until `cloudDocImportApi` finishes it. */
		pending: z.literal(true).optional()
	}),
	responseSchema: z.object({
		shareId: z.uuid(),
		fileName: z.string().min(1),
		version: z.literal(0)
	})
};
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
	previewUrl: z.url().optional()
});
/**
* GET /api/cloud-docs?scope=workspace&workspaceId= — documents the caller can
* open in one of their workspaces. `scope=shared` — documents someone else
* created, in workspaces the caller is not a member of, that they can open.
* `scope=dashboard` combines the requested/default workspace with shared docs.
* `scope=recent` lists documents the caller has opened across workspaces.
*/
const listCloudDocsApi = {
	method: "GET",
	path: "/api/cloud-docs",
	queryParams: z.object({
		scope: z.enum([
			"workspace",
			"shared",
			"dashboard",
			"recent"
		]).default("workspace"),
		workspaceId: z.uuid().optional()
	}),
	responseSchema: z.object({
		workspaceId: z.uuid().optional(),
		items: z.array(documentListItemSchema)
	})
};
const recordCloudDocumentOpenedApi = {
	method: "POST",
	path: "/api/cloud-docs/recents",
	bodySchema: z.object({ shareId: z.uuid() })
};
const removeCloudDocumentRecentsApi = {
	method: "DELETE",
	path: "/api/cloud-docs/recents",
	bodySchema: z.union([z.object({ shareIds: z.array(z.uuid()).min(1).max(CLOUD_DOCUMENT_RECENTS_LIMIT) }), z.strictObject({ all: z.literal(true) })])
};
const renameCloudDocApi = {
	method: "PATCH",
	path: "/api/cloud-docs/:id",
	bodySchema: z.object({ name: cloudDocNameSchema }),
	responseSchema: z.object({
		shareId: z.uuid(),
		fileName: z.string().min(1)
	})
};
const getCloudDocApi = {
	method: "GET",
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
			editAuthRequired: z.boolean()
		}),
		previewVersion: z.number().int().positive().optional()
	})
};
/**
* POST /api/cloud-docs/<id>/preview — store an uploaded image as the preview
* of a version. Anyone who can edit. 400 `MISSING_BLOBS` when the image was
* not uploaded through `/uploads` first.
*/
const cloudDocPreviewApi = {
	method: "POST",
	path: "/api/cloud-docs/:id/preview",
	bodySchema: z.object({
		version: z.number().int().positive(),
		sha256: sha256Hex
	}),
	responseSchema: z.object({ version: z.number().int().positive() })
};
/**
* POST /api/cloud-docs/<id>/uploads — signed PUT URLs for the hashes the
* document does not have yet.
*/
const cloudDocUploadsApi = {
	method: "POST",
	path: "/api/cloud-docs/:id/uploads",
	bodySchema: z.object({ files: z.array(z.object({
		sha256: sha256Hex,
		size: z.number().int().nonnegative().max(CLOUD_DOCUMENT_MAX_BLOB_SIZE$1),
		contentType: z.string().trim().min(1).max(100)
	})).min(1).max(SHARE_MAX_FILES) }),
	responseSchema: z.object({ uploads: z.array(z.object({
		sha256: sha256Hex,
		signedUploadUrl: z.url(),
		headers: z.record(z.string(), z.string())
	})) })
};
const editSessionIdSchema = z.string().trim().min(16).max(128);
const editTokenSchema = z.number().int().positive();
const editLockStatusSchema = z.object({
	held: z.boolean(),
	token: editTokenSchema.optional(),
	version: z.number().int().nonnegative().optional(),
	holder: z.object({
		name: z.string().min(1),
		sameUser: z.boolean(),
		idle: z.boolean()
	}).optional(),
	claimable: z.boolean(),
	canTakeOver: z.boolean()
});
/**
* POST /api/cloud-docs/<id>/lock — claim the edit lock for a window under a
* new token, or take it over. Answers who holds it. Anyone who can edit.
*/
const cloudDocEditLockApi = {
	method: "POST",
	path: "/api/cloud-docs/:id/lock",
	bodySchema: z.object({
		sessionId: editSessionIdSchema,
		takeOver: z.boolean().optional()
	}),
	responseSchema: editLockStatusSchema
};
/**
* POST /api/cloud-docs/<id>/sync — the head version and the paths written
* after `since`; for a window naming itself, who holds the edit lock, and
* with its token a heartbeat that keeps it. Never claims the lock. Anyone
* who can view.
*/
const cloudDocSyncApi = {
	method: "POST",
	path: "/api/cloud-docs/:id/sync",
	bodySchema: z.object({
		since: z.number().int().nonnegative(),
		sessionId: editSessionIdSchema.optional(),
		token: editTokenSchema.optional()
	}),
	responseSchema: z.object({
		version: z.number().int().nonnegative(),
		paths: z.array(z.string()),
		lock: editLockStatusSchema.optional()
	})
};
const cloudDocReleaseEditLockApi = {
	method: "DELETE",
	path: "/api/cloud-docs/:id/lock",
	bodySchema: z.object({
		sessionId: editSessionIdSchema,
		token: editTokenSchema
	}),
	responseSchema: z.object({ released: z.boolean() })
};
const missingBlobsSchema = z.object({
	code: z.literal("MISSING_BLOBS"),
	sha256: z.array(sha256Hex)
});
/**
* POST /api/cloud-docs/<id>/commit — write version `baseVersion + 1`.
* 409 `STALE_BASE` when the head moved, 400 `MISSING_BLOBS` when a hash was
* never uploaded, 423 `EDIT_LOCKED` unless the window holds the edit lock
* under the token it sends.
*/
const cloudDocCommitApi = {
	method: "POST",
	path: "/api/cloud-docs/:id/commit",
	bodySchema: z.object({
		baseVersion: z.number().int().nonnegative(),
		changes: z.array(z.object({
			path: cloudDocPathSchema,
			sha256: sha256Hex.nullable()
		})).min(1).max(SHARE_MAX_FILES).refine((changes) => new Set(changes.map((c) => c.path)).size === changes.length, { message: "Each path may appear once" }),
		editSessionId: editSessionIdSchema.optional(),
		editToken: editTokenSchema.optional()
	}),
	responseSchema: z.object({ version: z.number().int().positive() }),
	editLockedSchema: z.object({ code: z.literal("EDIT_LOCKED") }),
	staleBaseSchema: z.object({
		code: z.literal("STALE_BASE"),
		version: z.number().int().nonnegative()
	}),
	missingBlobsSchema
};
/**
* POST /api/cloud-docs/<id>/import — finish an import: write version 1 from
* blobs uploaded to a document created with `pending`, and show the document.
* Its creator only. Once the document is no longer pending this answers its
* head version, so a finish whose answer was lost can be sent again. 400
* `MISSING_BLOBS` when a hash was never uploaded.
*/
const cloudDocImportApi = {
	method: "POST",
	path: "/api/cloud-docs/:id/import",
	bodySchema: z.object({ files: z.array(z.object({
		path: cloudDocPathSchema,
		sha256: sha256Hex
	})).min(1).max(SHARE_MAX_FILES).refine((files) => new Set(files.map((f) => f.path)).size === files.length, { message: "Each path may appear once" }).refine((files) => files.some((f) => f.path === CLOUD_DOCUMENT_ROOT_PATH), { message: `An import needs ${CLOUD_DOCUMENT_ROOT_PATH}` }) }),
	responseSchema: z.object({ version: z.number().int().positive() }),
	missingBlobsSchema
};
const cloudDocFileApi = {
	method: "GET",
	path: "/d/:id/:path*",
	queryParams: z.object({
		v: z.coerce.number().int().positive().optional(),
		format: z.literal("url").optional()
	}),
	responseSchema: z.object({ url: z.url() })
};
//#endregion
//#region src/device-auth.ts
const clientTypeSchema = z.enum([
	"desktop",
	"extension",
	"cli",
	"web"
]);
/** Loopback http URL or the OOB URN used by CLI paste-code sign-in. */
const deviceAuthRedirectUriSchema = z.union([z.url("Invalid redirectUri"), z.literal(DEVICE_AUTH_OOB_REDIRECT_URI)]);
const deviceLoginStatusSchema = z.enum([
	"user_with_password",
	"user_no_password",
	"migrated_new"
]);
/** PKCE S256 code_challenge / code_verifier (RFC 7636). */
const pkceValueSchema = z.string().regex(/^[A-Za-z0-9\-._~]{43,128}$/, "Must be a base64url string between 43 and 128 characters");
const deviceAuthSessionResponseSchema = z.object({
	sessionToken: z.string().min(1),
	email: z.email(),
	hasSetPassword: z.boolean(),
	needsCompletion: z.boolean(),
	slug: z.string().optional(),
	profileUrl: z.string().optional(),
	status: deviceLoginStatusSchema
});
/**
* POST /api/auth/device-auth/start — native client starts a browser sign-in
* request (PKCE + localhost redirect URI).
*/
const deviceAuthStartApi = {
	method: "POST",
	path: "/api/auth/device-auth/start",
	bodySchema: z.object({
		codeChallenge: pkceValueSchema,
		redirectUri: deviceAuthRedirectUriSchema,
		deviceId: z.string().min(1, "deviceId is required"),
		clientType: clientTypeSchema,
		clientHost: z.string().optional(),
		extensionHost: z.string().optional()
	}),
	responseSchema: z.object({
		requestId: z.string().min(1),
		loginUrl: z.string().min(1)
	})
};
/**
* POST /api/auth/device-auth/token — native client exchanges an authorization
* code + PKCE verifier for a device session JWT.
*/
const deviceAuthTokenApi = {
	method: "POST",
	path: "/api/auth/device-auth/token",
	bodySchema: z.object({
		code: z.string().min(1, "code is required"),
		codeVerifier: pkceValueSchema,
		deviceId: z.string().min(1, "deviceId is required"),
		clientType: clientTypeSchema
	}),
	responseSchema: deviceAuthSessionResponseSchema
};
/**
* POST /api/auth/device-auth/device-code — start an RFC 8628 device-code grant
* (no loopback; suitable for VS Code Remote / constrained hosts).
*/
const deviceAuthDeviceCodeStartApi = {
	method: "POST",
	path: "/api/auth/device-auth/device-code",
	bodySchema: z.object({
		deviceId: z.string().min(1, "deviceId is required"),
		clientType: clientTypeSchema,
		clientHost: z.string().optional(),
		extensionHost: z.string().optional()
	}),
	responseSchema: z.object({
		deviceCode: z.string().min(1),
		userCode: z.string().min(1),
		verificationUri: z.string().min(1),
		verificationUriComplete: z.string().min(1),
		expiresIn: z.number().int().positive(),
		interval: z.number().int().positive()
	})
};
/**
* POST /api/auth/device-auth/device-code/token — poll until the user authorizes
* the device code on the web, then receive a device session JWT.
*
* Pending polls return HTTP 400 with `{ error: "authorization_pending" }`
* (RFC 8628). Approved polls return the same session body as /token.
*/
const deviceAuthDeviceCodePollApi = {
	method: "POST",
	path: "/api/auth/device-auth/device-code/token",
	bodySchema: z.object({
		deviceCode: z.string().min(1, "deviceCode is required"),
		deviceId: z.string().min(1, "deviceId is required"),
		clientType: clientTypeSchema
	}),
	/** Successful (authorized) response body. */
	responseSchema: deviceAuthSessionResponseSchema,
	pendingErrorSchema: z.object({
		error: z.enum([
			"authorization_pending",
			"slow_down",
			"expired_token"
		]),
		interval: z.number().int().positive().optional(),
		message: z.string().optional()
	})
};
/**
* API route definition for the download signer endpoint.
*/
const downloadSignerApi = {
	method: "POST",
	path: "/download",
	bodySchema: z.object({
		bucket: z.string().min(1, "Bucket is required"),
		file: z.string().min(1, "File name is required"),
		downloadFileName: z.string().min(1).optional(),
		signedUrlTtl: z.number().positive().optional()
	})
};
//#endregion
//#region src/gcp-media-provider.ts
const imageGenerationResponseSchema = z.object({
	success: z.boolean(),
	image: z.string().optional(),
	error: z.string().optional(),
	content_violation: z.boolean().optional(),
	request_id: z.string().optional(),
	version: z.string().optional(),
	credits_used: z.number().optional(),
	credits_remaining: z.number().optional()
});
const imageGeneratorGenerateBodySchema = z.object({
	prompt: z.string().min(1),
	imageGeneratorProvider: z.enum(IMAGE_GENERATOR_PROVIDER_INPUTS).transform(normalizeImageGeneratorProvider).optional()
});
const svgGeneratorGenerateBodySchema = z.discriminatedUnion("type", [z.object({
	type: z.literal("single-image").default("single-image"),
	prompt: z.string().min(1),
	svgGeneratorProvider: z.enum(SVG_GENERATOR_PROVIDERS).optional()
}), z.object({
	type: z.literal("icon-set"),
	style: z.string().min(1),
	subjects: z.array(z.string().min(1)).min(1).max(MAX_ICON_SET_SIZE)
})]);
/** POST /generate-image — raster image generation via upstream providers. */
const imageGeneratorGenerateApi = {
	method: "POST",
	path: "/generate-image",
	bodySchema: imageGeneratorGenerateBodySchema,
	responseSchema: imageGenerationResponseSchema
};
/** POST /generate-svg — SVG generation streamed as SSE. */
const svgGeneratorGenerateApi = {
	method: "POST",
	path: "/generate-svg",
	bodySchema: svgGeneratorGenerateBodySchema,
	headers: { Accept: "text/event-stream" }
};
const stockImageAttributionSchema = z.object({
	name: z.string(),
	username: z.string(),
	link: z.string(),
	service: z.string()
});
const stockImageSchema = z.object({
	id: z.string(),
	url: z.string(),
	thumb_url: z.string(),
	width: z.number(),
	height: z.number(),
	description: z.string().nullable(),
	attribution: stockImageAttributionSchema
});
const getStockImageBodySchema = z.object({ prompt: z.string().min(1) });
const getStockImageResponseSchema = z.object({
	success: z.boolean(),
	image: stockImageSchema.optional(),
	error: z.string().optional()
});
/** POST /get-stock-image — Unsplash stock image lookup. */
const getStockImageApi = {
	method: "POST",
	path: "/get-stock-image",
	bodySchema: getStockImageBodySchema,
	responseSchema: getStockImageResponseSchema
};
//#endregion
//#region src/gcp-share-exporter.ts
const exportPathSchema = z.string().min(1).refine((path) => {
	const normalized = path.replace(/\\/g, "/").replace(/^\/+/, "");
	return normalized.length > 0 && !normalized.includes("..") && !normalized.startsWith("/");
}, { message: "Invalid export path" });
const shareExporterFileSchema = z.object({
	path: exportPathSchema,
	objectKey: z.string().min(1),
	contentType: z.string().min(1)
});
const shareExporterManifestSchema = z.object({
	versionId: z.string().min(1),
	archiveName: z.string().min(1),
	rootPath: exportPathSchema,
	bucket: z.string().min(1),
	files: z.array(shareExporterFileSchema).min(1)
}).refine((m) => m.files.some((f) => f.path === m.rootPath), { message: "rootPath must match a file entry path" }).refine((m) => {
	const paths = /* @__PURE__ */ new Set();
	for (const f of m.files) {
		if (paths.has(f.path)) return false;
		paths.add(f.path);
	}
	return true;
}, { message: "Duplicate export paths" });
const shareExporterBuildResponseSchema = z.object({
	bucket: z.string().min(1),
	objectKey: z.string().min(1)
});
/** POST /build — materialize a .zip into temporary export storage. */
const shareExporterBuildApi = {
	method: "POST",
	path: "/build",
	bodySchema: shareExporterManifestSchema,
	responseSchema: shareExporterBuildResponseSchema
};
//#endregion
//#region src/gcp-website-importer.ts
function isHttpUrl(value) {
	try {
		const url = new URL(value);
		return url.protocol === "http:" || url.protocol === "https:";
	} catch {
		return false;
	}
}
const websiteImportBodySchema = z.object({
	url: z.string().min(1, "A website URL is required").max(2048, "The website URL is too long").refine(isHttpUrl, "Only http(s) URLs are supported"),
	viewportWidth: z.number().int().min(320).max(2560).optional()
});
const websiteImportErrorSchema = z.object({
	success: z.literal(false),
	error: z.string()
});
/**
* POST /import — Cloud Run: render a public website headlessly and return the
* browser-import payload (`BrowserImportClipboardData` JSON) that the editor
* turns into nodes.
*/
const websiteImporterImportApi = {
	method: "POST",
	path: "/import",
	bodySchema: websiteImportBodySchema
};
/** POST /api/public/import-website — web-pencil proxy in front of the importer. */
const importWebsiteApi = {
	method: "POST",
	path: "/api/public/import-website",
	bodySchema: websiteImportBodySchema
};
//#endregion
//#region src/mcp-connect-token.ts
const mcpConnectTokenApi = {
	method: "POST",
	path: "/api/mcp/connect-token",
	bodySchema: z.undefined().optional(),
	responseSchema: z.object({
		token: z.string().min(1),
		expiresAt: z.string()
	})
};
//#endregion
//#region src/organization.ts
const ORGANIZATION_DOMAIN_VERIFICATION_PROVIDERS = ["google"];
const organizationDomainVerificationProviderSchema = z.enum(ORGANIZATION_DOMAIN_VERIFICATION_PROVIDERS);
const organizationWithSlugSchema = z.object({
	id: z.uuid(),
	name: z.string(),
	description: z.string().nullish(),
	is_personal: z.boolean(),
	is_disabled: z.boolean(),
	storage_provider_id: z.uuid().nullish(),
	verified_domain: z.string().nullish(),
	domain_verified_via: organizationDomainVerificationProviderSchema.nullish(),
	domain_verified_at: z.union([z.string(), z.date()]).nullish(),
	domain_verified_by: z.uuid().nullish(),
	domain_verification_meta: z.record(z.string(), z.unknown()).nullish(),
	created_by: z.uuid(),
	created_at: z.union([z.string(), z.date()]),
	slug: z.string().nullable()
});
/**
* POST /api/org/:id/domain/start
* Begin IdP domain verification for an organization.
* Body may be empty; provider defaults to google.
*/
const startOrganizationDomainVerificationApi = {
	method: "POST",
	path: "/api/org/:id/domain/start",
	pathParams: z.object({ id: z.uuid() }),
	bodySchema: z.object({ provider: organizationDomainVerificationProviderSchema.optional() }).default({}),
	responseSchema: z.object({ authUrl: z.url() })
};
/**
* DELETE /api/org/:id/domain
* Clear the verified domain claim from an organization.
*/
const clearOrganizationVerifiedDomainApi = {
	method: "DELETE",
	path: "/api/org/:id/domain",
	pathParams: z.object({ id: z.uuid() }),
	bodySchema: z.undefined().optional(),
	responseSchema: organizationWithSlugSchema
};
//#endregion
//#region src/share-comments-client.ts
/** 404: never shared (or not by this user); 401: the session was rejected. */
async function listShareComments(config, fileToken) {
	const response = await apiRequest({
		api: listShareCommentsApi,
		queryParams: { fileToken },
		body: void 0,
		config
	});
	try {
		const { threads } = await readJson(response, listShareCommentsApi.responseSchema);
		return {
			status: "shared",
			threads
		};
	} catch (error) {
		if (error instanceof ApiResponseError && error.status === 404) return { status: "not-shared" };
		if (error instanceof ApiResponseError && error.status === 401) return { status: "signed-out" };
		throw error;
	}
}
/** Creates or reuses the private comments-only share for a document. */
async function ensureDraftShare(config, fileToken) {
	const { shareId } = await readJson(await apiRequest({
		api: ensureDraftShareApi,
		body: { fileToken },
		config
	}), ensureDraftShareApi.responseSchema);
	return { shareId };
}
async function createShareCommentThread(config, params) {
	return readJson(await apiRequest({
		api: createShareCommentThreadApi,
		body: params,
		config
	}), createShareCommentThreadApi.responseSchema);
}
async function replyShareCommentThread(config, params) {
	const { threadId, ...body } = params;
	return readJson(await apiRequest({
		api: replyShareCommentThreadApi,
		pathParams: { threadId },
		body,
		config
	}), replyShareCommentThreadApi.responseSchema);
}
async function updateShareCommentThreadStatus(config, params) {
	return readJson(await apiRequest({
		api: updateShareCommentThreadStatusApi,
		pathParams: { threadId: params.threadId },
		body: { status: params.status },
		config
	}), updateShareCommentThreadStatusApi.responseSchema);
}
async function updateShareCommentThreadTarget(config, params) {
	return readJson(await apiRequest({
		api: updateShareCommentThreadTargetApi,
		pathParams: { threadId: params.threadId },
		body: { target: params.target },
		config
	}), updateShareCommentThreadTargetApi.responseSchema);
}
/** A short-lived URL to a comment image's bytes, optionally resized. */
async function getShareCommentReferenceUrl(config, params) {
	const { url } = await readJson(await apiRequest({
		api: getShareCommentReferenceContentApi,
		pathParams: { referenceId: params.referenceId },
		queryParams: {
			format: "url",
			size: params.size
		},
		body: void 0,
		config
	}), getShareCommentReferenceContentApi.responseSchema);
	return url;
}
//#endregion
//#region src/storage-providers.ts
const STORAGE_PROVIDER_TYPES = ["gcs"];
const storageProviderTypeSchema = z.enum(STORAGE_PROVIDER_TYPES, { message: `Invalid provider. Must be one of: ${STORAGE_PROVIDER_TYPES.join(", ")}` });
/**
* API route definition for creating a storage provider (admin).
*
* POST /api/admin/storage-providers
* Content-Type: application/json
*/
const createStorageProviderApi = {
	method: "POST",
	path: "/api/admin/storage-providers",
	bodySchema: z.object({
		provider: storageProviderTypeSchema,
		region: z.string().trim().min(1, "Region is required"),
		container: z.string().trim().min(1, "Container is required"),
		artifactsContainer: z.string().trim().min(1).optional(),
		config: z.unknown().optional(),
		isDefault: z.boolean().optional()
	})
};
/**
* API route definition for updating a storage provider (admin).
*
* PATCH /api/admin/storage-providers
* Content-Type: application/json
*/
const updateStorageProviderApi = {
	method: "PATCH",
	path: "/api/admin/storage-providers",
	bodySchema: z.object({
		id: z.string().min(1, "Missing id field"),
		provider: storageProviderTypeSchema.optional(),
		region: z.string().trim().min(1, "Region is required").optional(),
		container: z.string().trim().min(1, "Container is required").optional(),
		artifactsContainer: z.union([z.string().trim().min(1), z.null()]).optional(),
		config: z.unknown().optional(),
		isDefault: z.boolean().optional(),
		isDisabled: z.boolean().optional()
	})
};
/**
* API route definition for deleting a storage provider (admin).
*
* DELETE /api/admin/storage-providers?id={id}
*/
const deleteStorageProviderApi = {
	method: "DELETE",
	path: "/api/admin/storage-providers",
	queryParams: z.object({ id: z.string().min(1, "Missing id field") })
};
//#endregion
//#region src/tutorials.ts
let LearnCategory = /* @__PURE__ */ function(LearnCategory) {
	LearnCategory[LearnCategory["All"] = 0] = "All";
	LearnCategory[LearnCategory["GettingStarted"] = 1] = "GettingStarted";
	LearnCategory[LearnCategory["EditorBasics"] = 2] = "EditorBasics";
	LearnCategory[LearnCategory["DesignSystems"] = 3] = "DesignSystems";
	LearnCategory[LearnCategory["DesignAndCode"] = 4] = "DesignAndCode";
	return LearnCategory;
}({});
const tutorialFeedsSchema = z.array(z.object({
	category: z.enum(LearnCategory),
	videos: z.array(z.object({
		id: z.string().regex(/^[\w-]{11}$/),
		title: z.string().min(1)
	}))
})).max(4);
//#endregion
//#region src/upgrade-options.ts
let SubscriptionCancellation = /* @__PURE__ */ function(SubscriptionCancellation) {
	/** Stripe couldn't be reached, so the cancellation state is unknown. */
	SubscriptionCancellation[SubscriptionCancellation["Unknown"] = 0] = "Unknown";
	SubscriptionCancellation[SubscriptionCancellation["NotScheduled"] = 1] = "NotScheduled";
	/** Set to cancel at the end of the period; still active until then. */
	SubscriptionCancellation[SubscriptionCancellation["Scheduled"] = 2] = "Scheduled";
	return SubscriptionCancellation;
}({});
/** A single recurring price for a plan, on a given billing interval. */
const planPriceSchema = z.object({
	priceId: z.string(),
	unitAmount: z.number().nullable(),
	currency: z.string(),
	interval: z.enum(["month", "year"])
});
/** A purchasable plan a user can upgrade to, with monthly and annual prices. */
const upgradeOptionSchema = z.object({
	id: z.string(),
	name: z.string(),
	description: z.string().nullable(),
	monthly: planPriceSchema.nullable(),
	annual: planPriceSchema.nullable()
});
/**
* Early-user discount applied to new subscriptions for eligible organizations.
* Present only when the org qualifies (created before the cutoff, no active
* subscription); used to show struck-out vs. discounted pricing.
*/
const earlyBirdOfferSchema = z.object({
	percentOff: z.number(),
	durationInMonths: z.number(),
	endsAt: z.iso.datetime().optional()
});
/**
* Discount applied to the first subscription bought by an account that signed
* up from a partner ad.
*/
const partnerOfferSchema = z.object({
	percentOff: z.number(),
	durationInMonths: z.number()
});
/**
* POST /api/public/upgrade-options — device-authenticated, read-only list of
* upgrade plans for the editor's upgrade modal.
*/
const upgradeOptionsApi = {
	method: "POST",
	path: "/api/public/upgrade-options",
	bodySchema: z.object({ organizationId: z.string().min(1).optional() }),
	responseSchema: z.object({
		billingEnabled: z.boolean(),
		planName: z.string(),
		canManageBilling: z.boolean(),
		/** Whether the organization has a paid subscription it can cancel. */
		hasSubscription: z.boolean(),
		/** Only set when `hasSubscription` is true. */
		cancellation: z.enum(SubscriptionCancellation).optional(),
		/** When a paid subscription renews. */
		renewsAt: z.iso.datetime().optional(),
		/** When a scheduled cancellation takes effect. */
		cancelsAt: z.iso.datetime().optional(),
		/** A subscription payment failed or needs confirmation. */
		paymentIssue: z.boolean().optional(),
		upgradeOptions: z.array(upgradeOptionSchema),
		upgradeUrl: z.url(),
		earlyBird: earlyBirdOfferSchema.nullable(),
		partnerOffer: partnerOfferSchema.optional()
	})
};
//#endregion
//#region src/usage-summary.ts
const featureUsageSummarySchema = z.object({
	key: z.string(),
	name: z.string(),
	description: z.string().nullable(),
	unit: z.string(),
	scope: z.enum(["per_organization", "per_seat"]),
	pooled: z.boolean().optional(),
	used: z.number(),
	limit: z.union([z.number(), z.literal("unlimited")]),
	remaining: z.union([z.number(), z.literal("unlimited")]),
	binary: z.boolean(),
	percentage: z.boolean().optional()
});
/**
* GET /api/usage/summary — current-period usage of every active metered
* feature for an organization. Accepts a web session or device credentials;
* without `organizationId` it uses the caller's personal organization.
*/
const usageSummaryApi = {
	method: "GET",
	path: "/api/usage/summary",
	queryParams: z.object({ organizationId: z.string().min(1).optional() }),
	bodySchema: z.undefined().optional(),
	responseSchema: z.object({
		billingEnabled: z.boolean(),
		periodStart: z.string().nullable(),
		periodEnd: z.string().nullable(),
		/** When usage resets: the subscription's renewal, or the first day of
		* next month on the free tier. */
		resetsAt: z.string().nullable(),
		features: z.array(featureUsageSummarySchema)
	})
};
//#endregion
//#region src/user-notifications.ts
const notificationOrganizationSchema = z.object({
	organizationId: z.uuid(),
	name: z.string(),
	slug: z.string().nullable(),
	/** True only for the signed-in user's own personal organization, not other users' personal orgs they belong to. */
	isOwnPersonalOrganization: z.boolean(),
	/** True when the user is an owner or admin of the organization. */
	canManageOrganization: z.boolean(),
	emailEnabled: z.boolean()
});
const listUserNotificationPreferencesResponseSchema = z.object({ organizations: z.array(notificationOrganizationSchema) });
const patchUserNotificationPreferenceItemSchema = z.object({
	organizationId: z.uuid(),
	channel: z.literal("email"),
	enabled: z.boolean()
});
const patchUserNotificationPreferencesBodySchema = z.object({ preferences: z.array(patchUserNotificationPreferenceItemSchema).min(1) });
const patchUserNotificationPreferencesResponseSchema = z.object({ preferences: z.array(z.object({
	organizationId: z.uuid(),
	emailEnabled: z.boolean()
})) });
/** GET /api/user/notifications — org-scoped share comment email preferences. */
const listUserNotificationPreferencesApi = {
	method: "GET",
	path: "/api/user/notifications",
	bodySchema: z.undefined().optional(),
	responseSchema: listUserNotificationPreferencesResponseSchema
};
/** PATCH /api/user/notifications — update share comment email prefs for multiple orgs. */
const patchUserNotificationPreferencesApi = {
	method: "PATCH",
	path: "/api/user/notifications",
	bodySchema: patchUserNotificationPreferencesBodySchema,
	responseSchema: patchUserNotificationPreferencesResponseSchema
};
//#endregion
//#region src/workspace.ts
/**
* API route definition for creating a directory in a workspace.
*
* POST /api/workspace/${workspaceId}/items/create
* Content-Type: application/json
* Body: { type: "directory", name: string, parentId: string | null }
*/
const createDirectoryApi = {
	method: "POST",
	path: "/api/workspace/:workspaceId/items/create",
	bodySchema: z.object({
		type: z.literal("directory"),
		name: z.string().min(1, "Name is required"),
		parentId: z.string().nullable()
	}),
	pathParams: z.object({ workspaceId: z.string() })
};
/**
* API route definition for uploading a file to a workspace by signed URL.
*
* POST /api/workspace/${workspaceId}/items/upload
* Content-Type: application/json
* Body: { filename: string, contentType: string }
*/
const uploadFileBySignedUrlApi = {
	method: "POST",
	path: "/api/workspace/:workspaceId/items/upload",
	bodySchema: z.object({
		fileName: z.string().min(1, "File name is required"),
		fileSize: z.number().int().positive("File size must be a positive integer"),
		fileType: z.string().min(1, "File type is required"),
		displayName: z.string().optional(),
		parentId: z.string().nullable()
	}),
	pathParams: z.object({ workspaceId: z.string() })
};
const workspaceItemSchema = z.object({
	id: z.string(),
	workspace_id: z.string(),
	parent_id: z.string().nullable(),
	type: z.enum([
		"file",
		"directory",
		"share_object"
	]),
	name: z.string(),
	mime_type: z.string().nullable(),
	size: z.coerce.number().nullable(),
	file_name: z.string().nullable(),
	is_uploading: z.boolean().nullish(),
	is_disabled: z.boolean().nullish()
});
/**
* GET /api/workspace/:workspaceId/items
* List items in a directory (omit includeShares for a bare item array).
*/
const listWorkspaceItemsApi = {
	method: "GET",
	path: "/api/workspace/:workspaceId/items",
	pathParams: z.object({ workspaceId: z.string() }),
	queryParams: z.object({
		parentId: z.string().nullable().optional(),
		recursive: z.boolean().optional(),
		includeShares: z.boolean().optional()
	}),
	bodySchema: z.undefined().optional(),
	responseSchema: z.array(workspaceItemSchema)
};
/**
* GET /api/workspace/:workspaceId/items/:itemId/download
* Downloads a workspace file.
* GCS returns `{ url }` for API clients (`Accept: application/json` /
* `Authorization`) or redirects browsers to a signed URL.
*/
const downloadWorkspaceItemApi = {
	method: "GET",
	path: "/api/workspace/:workspaceId/items/:itemId/download",
	pathParams: z.object({
		workspaceId: z.string(),
		itemId: z.string()
	}),
	bodySchema: z.undefined().optional(),
	responseSchema: z.object({ url: z.url() })
};
/**
* GET /api/workspace/:workspaceId/items/:itemId/thumbnail
* Returns a derived image thumbnail as `{ url }` for a signed GCS URL.
* Returns 404 when the thumbnail object does not exist yet.
*/
const downloadWorkspaceItemThumbnailApi = {
	method: "GET",
	path: "/api/workspace/:workspaceId/items/:itemId/thumbnail",
	pathParams: z.object({
		workspaceId: z.string(),
		itemId: z.string()
	}),
	queryParams: z.object({ size: z.coerce.number().int().positive().optional() }),
	bodySchema: z.undefined().optional(),
	responseSchema: z.object({ url: z.url() })
};
//#endregion
export { ApiResponseError, CLOUD_DOCUMENT_MAX_BLOB_SIZE, CLOUD_DOCUMENT_MAX_PREVIEW_SIZE, CLOUD_DOCUMENT_PREVIEW_TYPES, COMMENT_REFERENCE_MAX_FILE_SIZE, COMMENT_REFERENCE_MAX_PER_COMMENT, COMMENT_REFERENCE_MAX_PIXEL_DIMENSION, LearnCategory, ORGANIZATION_DOMAIN_VERIFICATION_PROVIDERS, SHARE_MAX_FILES, STORAGE_PROVIDER_TYPES, SubscriptionCancellation, annotationAuthorSchema, annotationCommentSchema, annotationReactionEmojis, annotationReactionSchema, annotationTargetSchema, annotationThreadSchema, annotationThreadsResponseSchema, apiRequest, apiStreamRequest, clearOrganizationVerifiedDomainApi, cloudDocCommitApi, cloudDocEditLockApi, cloudDocFileApi, cloudDocImportApi, cloudDocListItemSchema, cloudDocPathSchema, cloudDocPreviewApi, cloudDocReleaseEditLockApi, cloudDocSyncApi, cloudDocUploadsApi, commentReferenceImageMimeTypes, commentReferenceResponseSchema, commentReferenceSchema, commentReferenceStatuses, commentReferenceUploadTargetSchema, commentReferenceUrlResponseSchema, completeCloudDocCommentReferenceApi, completePublicCommentReferenceApi, completeShareCommentReferenceApi, convertShareApi, createCloudDocApi, createCloudDocCommentThreadApi, createDirectoryApi, createPublicShareCommentThreadApi, createShareCommentThread, createShareCommentThreadApi, createStorageProviderApi, deleteCloudDocCommentReferenceApi, deletePublicCommentReferenceApi, deleteShareCommentApi, deleteShareCommentReferenceApi, deleteStorageProviderApi, deviceAuthDeviceCodePollApi, deviceAuthDeviceCodeStartApi, deviceAuthStartApi, deviceAuthTokenApi, downloadSignerApi, downloadWorkspaceItemApi, downloadWorkspaceItemThumbnailApi, earlyBirdOfferSchema, ensureDraftShare, ensureDraftShareApi, exchangeEditorSessionHandoffApi, featureUsageSummarySchema, getCloudDocApi, getCloudDocCommentReferenceContentApi, getShareCommentReferenceContentApi, getShareCommentReferenceUrl, getStockImageApi, getStockImageBodySchema, getStockImageResponseSchema, getValidationErrors, identityOAuthProviderSchema, imageGenerationResponseSchema, imageGeneratorGenerateApi, imageGeneratorGenerateBodySchema, importWebsiteApi, listCloudDocCommentsApi, listCloudDocsApi, listPublicShareCommentsApi, listShareComments, listShareCommentsApi, listShareVersionsApi, listSharedWithMeCloudDocsApi, listUserNotificationPreferencesApi, listUserNotificationPreferencesResponseSchema, listWorkspaceCloudDocsApi, listWorkspaceItemsApi, mcpConnectTokenApi, mintEditorSessionHandoffApi, notificationOrganizationSchema, organizationDomainVerificationProviderSchema, organizationWithSlugSchema, patchUserNotificationPreferenceItemSchema, patchUserNotificationPreferencesApi, patchUserNotificationPreferencesBodySchema, patchUserNotificationPreferencesResponseSchema, planPriceSchema, readJson, recordCloudDocumentOpenedApi, registerCloudDocCommentReferenceApi, registerCommentReferenceResponseSchema, registerPublicCommentReferenceApi, registerShareCommentReferenceApi, removeCloudDocumentRecentsApi, renameCloudDocApi, replyCloudDocCommentThreadApi, replyPublicShareCommentThreadApi, replyShareCommentThread, replyShareCommentThreadApi, resolveShareApi, revokeShareApi, shareAccessRuleSchema, shareExporterBuildApi, shareExporterBuildResponseSchema, shareExporterManifestSchema, shareFinishApi, shareLinkKindSchema, shareObjectSignedUrlSchema, sharePublishModeSchema, shareRuntimeManifestSchema, shareSignApi, shareStartApi, shareStatusApi, startOrganizationDomainVerificationApi, stockImageSchema, svgGeneratorGenerateApi, svgGeneratorGenerateBodySchema, togglePublicShareCommentReactionApi, toggleShareCommentReactionApi, tutorialFeedsSchema, updateCloudDocCommentThreadStatusApi, updateCloudDocCommentThreadTargetApi, updatePublicShareCommentThreadTargetApi, updateShareAccessApi, updateShareCommentThreadStatus, updateShareCommentThreadStatusApi, updateShareCommentThreadTarget, updateShareCommentThreadTargetApi, updateStorageProviderApi, upgradeOptionSchema, upgradeOptionsApi, uploadFileBySignedUrlApi, usageSummaryApi, websiteImportBodySchema, websiteImportErrorSchema, websiteImporterImportApi };

//# sourceMappingURL=index.mjs.map