import { z } from "zod";

export const STORAGE_PROVIDER_TYPES = ["gcs"] as const;

const storageProviderTypeSchema = z.enum(STORAGE_PROVIDER_TYPES, {
  message: `Invalid provider. Must be one of: ${STORAGE_PROVIDER_TYPES.join(", ")}`,
});

/**
 * API route definition for creating a storage provider (admin).
 *
 * POST /api/admin/storage-providers
 * Content-Type: application/json
 */
export const createStorageProviderApi = {
  method: "POST" as const,
  path: "/api/admin/storage-providers",
  bodySchema: z.object({
    provider: storageProviderTypeSchema,
    region: z.string().trim().min(1, "Region is required"),
    container: z.string().trim().min(1, "Container is required"),
    artifactsContainer: z.string().trim().min(1).optional(),
    config: z.unknown().optional(),
    isDefault: z.boolean().optional(),
  }),
} as const;

/**
 * API route definition for updating a storage provider (admin).
 *
 * PATCH /api/admin/storage-providers
 * Content-Type: application/json
 */
export const updateStorageProviderApi = {
  method: "PATCH" as const,
  path: "/api/admin/storage-providers",
  bodySchema: z.object({
    id: z.string().min(1, "Missing id field"),
    provider: storageProviderTypeSchema.optional(),
    region: z.string().trim().min(1, "Region is required").optional(),
    container: z.string().trim().min(1, "Container is required").optional(),
    artifactsContainer: z
      .union([z.string().trim().min(1), z.null()])
      .optional(),
    config: z.unknown().optional(),
    isDefault: z.boolean().optional(),
    isDisabled: z.boolean().optional(),
  }),
} as const;

/**
 * API route definition for deleting a storage provider (admin).
 *
 * DELETE /api/admin/storage-providers?id={id}
 */
export const deleteStorageProviderApi = {
  method: "DELETE" as const,
  path: "/api/admin/storage-providers",
  queryParams: z.object({
    id: z.string().min(1, "Missing id field"),
  }),
} as const;
