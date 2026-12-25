export type BrowserImportImageFormat =
  | "avif"
  | "bmp"
  | "gif"
  | "ico"
  | "jpg"
  | "png"
  | "svg"
  | "webp";

export type BrowserImportFontFormat = "otf" | "ttf" | "woff" | "woff2";

export type BrowserImportAssetFormat =
  | BrowserImportImageFormat
  | BrowserImportFontFormat;

export const BROWSER_IMPORT_IMAGE_FORMATS: ReadonlySet<string> = new Set([
  "avif",
  "bmp",
  "gif",
  "ico",
  "jpg",
  "png",
  "svg",
  "webp",
] satisfies BrowserImportImageFormat[]);

export const BROWSER_IMPORT_FONT_FORMATS: ReadonlySet<string> = new Set([
  "otf",
  "ttf",
  "woff",
  "woff2",
] satisfies BrowserImportFontFormat[]);

export const SKIA_IMAGE_FORMATS: ReadonlySet<string> = new Set([
  "png",
  "jpg",
  "gif",
  "webp",
  "bmp",
  "svg",
] satisfies BrowserImportImageFormat[]);

export function browserImportAssetMime(
  format: BrowserImportAssetFormat,
): string {
  switch (format) {
    case "jpg":
      return "image/jpeg";
    case "svg":
      return "image/svg+xml";
    case "ico":
      return "image/x-icon";
    case "avif":
    case "bmp":
    case "gif":
    case "png":
    case "webp":
      return `image/${format}`;
    case "otf":
    case "ttf":
    case "woff":
    case "woff2":
      return `font/${format}`;
  }
}

export interface BrowserImportRemoteAssetSuccess {
  success: true;
  fileContents: ArrayBufferLike;
  format: BrowserImportAssetFormat;
  name?: string;
  url: string;
}

export interface BrowserImportRemoteAssetFailure {
  success: false;
  error: string;
  url: string;
}

export type BrowserImportRemoteAssetResult =
  | BrowserImportRemoteAssetSuccess
  | BrowserImportRemoteAssetFailure;

export interface BrowserImportRemoteAssetResults {
  fonts: BrowserImportRemoteAssetResult[];
  images: BrowserImportRemoteAssetResult[];
}

export function browserImportAssetFileName(
  url: string,
  format: BrowserImportAssetFormat,
  name?: string,
): string {
  let base = name ?? "";
  if (!base && !url.startsWith("data:")) {
    try {
      base = decodeURIComponent(new URL(url).pathname.split("/").pop() ?? "");
    } catch {}
  }
  base = base
    .replace(/\.[a-z0-9]+$/i, "")
    .replace(/[/\\:*?"<>|]/g, "")
    .trim()
    .slice(0, 80);
  return `${base || "browser-import"}.${format}`;
}
