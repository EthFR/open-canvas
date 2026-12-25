import { z } from "zod";

const exportPathSchema = z
  .string()
  .min(1)
  .refine(
    (path) => {
      const normalized = path.replace(/\\/g, "/").replace(/^\/+/, "");
      return (
        normalized.length > 0 &&
        !normalized.includes("..") &&
        !normalized.startsWith("/")
      );
    },
    { message: "Invalid export path" },
  );

export const shareExporterFileSchema = z.object({
  path: exportPathSchema,
  objectKey: z.string().min(1),
  contentType: z.string().min(1),
});

export const shareExporterManifestSchema = z
  .object({
    versionId: z.string().min(1),
    archiveName: z.string().min(1),
    rootPath: exportPathSchema,
    bucket: z.string().min(1),
    files: z.array(shareExporterFileSchema).min(1),
  })
  .refine((m) => m.files.some((f) => f.path === m.rootPath), {
    message: "rootPath must match a file entry path",
  })
  .refine(
    (m) => {
      const paths = new Set<string>();
      for (const f of m.files) {
        if (paths.has(f.path)) {
          return false;
        }
        paths.add(f.path);
      }
      return true;
    },
    { message: "Duplicate export paths" },
  );

export type ShareExporterManifest = z.infer<typeof shareExporterManifestSchema>;

export const shareExporterBuildResponseSchema = z.object({
  bucket: z.string().min(1),
  objectKey: z.string().min(1),
});

/** POST /build — materialize a .zip into temporary export storage. */
export const shareExporterBuildApi = {
  method: "POST" as const,
  path: "/build",
  bodySchema: shareExporterManifestSchema,
  responseSchema: shareExporterBuildResponseSchema,
} as const;
