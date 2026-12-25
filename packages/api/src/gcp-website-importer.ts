import { z } from "zod";

function isHttpUrl(value: string): boolean {
  try {
    const url = new URL(value);
    return url.protocol === "http:" || url.protocol === "https:";
  } catch {
    return false;
  }
}

export const websiteImportBodySchema = z.object({
  url: z
    .string()
    .min(1, "A website URL is required")
    .max(2048, "The website URL is too long")
    .refine(isHttpUrl, "Only http(s) URLs are supported"),
  viewportWidth: z.number().int().min(320).max(2560).optional(),
});

export const websiteImportErrorSchema = z.object({
  success: z.literal(false),
  error: z.string(),
});

export type WebsiteImportError = z.infer<typeof websiteImportErrorSchema>;

/**
 * POST /import — Cloud Run: render a public website headlessly and return the
 * browser-import payload (`BrowserImportClipboardData` JSON) that the editor
 * turns into nodes.
 */
export const websiteImporterImportApi = {
  method: "POST" as const,
  path: "/import",
  bodySchema: websiteImportBodySchema,
} as const;

/** POST /api/public/import-website — web-pencil proxy in front of the importer. */
export const importWebsiteApi = {
  method: "POST" as const,
  path: "/api/public/import-website",
  bodySchema: websiteImportBodySchema,
} as const;
