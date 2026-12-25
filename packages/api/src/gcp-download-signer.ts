import { z } from "zod";

const downloadRequestSchema = z.object({
  bucket: z.string().min(1, "Bucket is required"),
  file: z.string().min(1, "File name is required"),
  downloadFileName: z.string().min(1).optional(),
  signedUrlTtl: z.number().positive().optional(),
});

/**
 * API route definition for the download signer endpoint.
 */
export const downloadSignerApi = {
  method: "POST" as const,
  path: "/download",
  bodySchema: downloadRequestSchema,
} as const;
