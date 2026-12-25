import { z } from "zod";

/**
 * API route definition for creating a directory in a workspace.
 *
 * POST /api/workspace/${workspaceId}/items/create
 * Content-Type: application/json
 * Body: { type: "directory", name: string, parentId: string | null }
 */
export const createDirectoryApi = {
  method: "POST" as const,
  path: "/api/workspace/:workspaceId/items/create",
  bodySchema: z.object({
    type: z.literal("directory"),
    name: z.string().min(1, "Name is required"),
    parentId: z.string().nullable(),
  }),
  pathParams: z.object({
    workspaceId: z.string(),
  }),
} as const;

/**
 * API route definition for uploading a file to a workspace by signed URL.
 *
 * POST /api/workspace/${workspaceId}/items/upload
 * Content-Type: application/json
 * Body: { filename: string, contentType: string }
 */
export const uploadFileBySignedUrlApi = {
  method: "POST" as const,
  path: "/api/workspace/:workspaceId/items/upload",
  bodySchema: z.object({
    fileName: z.string().min(1, "File name is required"),
    fileSize: z.number().int().positive("File size must be a positive integer"),
    fileType: z.string().min(1, "File type is required"),
    displayName: z.string().optional(),
    parentId: z.string().nullable(),
  }),
  pathParams: z.object({
    workspaceId: z.string(),
  }),
} as const;

const workspaceItemSchema = z.object({
  id: z.string(),
  workspace_id: z.string(),
  parent_id: z.string().nullable(),
  type: z.enum(["file", "directory", "share_object"]),
  name: z.string(),
  mime_type: z.string().nullable(),
  // Neon/Postgres bigint columns often serialize as strings over JSON.
  size: z.coerce.number().nullable(),
  file_name: z.string().nullable(),
  is_uploading: z.boolean().nullish(),
  is_disabled: z.boolean().nullish(),
});

export type WorkspaceItem = z.infer<typeof workspaceItemSchema>;

/**
 * GET /api/workspace/:workspaceId/items
 * List items in a directory (omit includeShares for a bare item array).
 */
export const listWorkspaceItemsApi = {
  method: "GET" as const,
  path: "/api/workspace/:workspaceId/items",
  pathParams: z.object({
    workspaceId: z.string(),
  }),
  queryParams: z.object({
    parentId: z.string().nullable().optional(),
    recursive: z.boolean().optional(),
    includeShares: z.boolean().optional(),
  }),
  bodySchema: z.undefined().optional(),
  responseSchema: z.array(workspaceItemSchema),
} as const;

/**
 * GET /api/workspace/:workspaceId/items/:itemId/download
 * Downloads a workspace file.
 * GCS returns `{ url }` for API clients (`Accept: application/json` /
 * `Authorization`) or redirects browsers to a signed URL.
 */
export const downloadWorkspaceItemApi = {
  method: "GET" as const,
  path: "/api/workspace/:workspaceId/items/:itemId/download",
  pathParams: z.object({
    workspaceId: z.string(),
    itemId: z.string(),
  }),
  bodySchema: z.undefined().optional(),
  responseSchema: z.object({
    url: z.url(),
  }),
} as const;

/**
 * GET /api/workspace/:workspaceId/items/:itemId/thumbnail
 * Returns a derived image thumbnail as `{ url }` for a signed GCS URL.
 * Returns 404 when the thumbnail object does not exist yet.
 */
export const downloadWorkspaceItemThumbnailApi = {
  method: "GET" as const,
  path: "/api/workspace/:workspaceId/items/:itemId/thumbnail",
  pathParams: z.object({
    workspaceId: z.string(),
    itemId: z.string(),
  }),
  queryParams: z.object({
    size: z.coerce.number().int().positive().optional(),
  }),
  bodySchema: z.undefined().optional(),
  responseSchema: z.object({
    url: z.url(),
  }),
} as const;
