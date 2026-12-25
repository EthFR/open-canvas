import { bytesFromBase64 } from "../base64.js";
import { getFirstCSSURL, splitCSSArguments } from "./css-url.js";
import type {
  BrowserImportFontFormat,
  BrowserImportImageFormat,
} from "./remote-assets.js";

export interface DecodedDataUri {
  bytes: Uint8Array;
  /** MIME type from the URI header, e.g. `"image/png"` ("" if absent). */
  mime: string;
}

/**
 * Decode a `data:` URI (base64 or percent-encoded) into its bytes + MIME type.
 * Returns undefined for anything that isn't a decodable `data:` URI.
 *
 * For non-base64 payloads a literal `%` that isn't a valid escape (e.g.
 * `width='100%'` in an un-encoded `data:image/svg+xml`) falls back to the raw
 * payload rather than failing.
 */
export function decodeDataUri(url: string): DecodedDataUri | undefined {
  if (!url.startsWith("data:")) {
    return undefined;
  }
  const comma = url.indexOf(",");
  if (comma < 0) {
    return undefined;
  }
  const meta = url.slice(0, comma);
  const payload = url.slice(comma + 1);
  const mime = meta.slice("data:".length).split(";")[0];

  if (/;base64/i.test(meta)) {
    try {
      return { bytes: bytesFromBase64(payload), mime };
    } catch {
      return undefined;
    }
  }

  let text: string;
  try {
    text = decodeURIComponent(payload);
  } catch {
    text = payload;
  }
  return { bytes: new TextEncoder().encode(text), mime };
}

export function decodeDataUriText(url: string): string | undefined {
  const decoded = decodeDataUri(url);
  return decoded ? new TextDecoder().decode(decoded.bytes) : undefined;
}

export function isSvgUrl(url: string): boolean {
  if (url.startsWith("data:")) {
    return url.startsWith("data:image/svg+xml");
  }
  return url.split(/[?#]/)[0].toLowerCase().endsWith(".svg");
}

/** Image format for a MIME type (undefined if unrecognized). */
export function imageFormatFromMime(
  mime: string,
): BrowserImportImageFormat | undefined {
  switch (mime.split(";")[0].trim().toLowerCase()) {
    case "image/png":
      return "png";
    case "image/jpeg":
    case "image/jpg":
      return "jpg";
    case "image/gif":
      return "gif";
    case "image/webp":
      return "webp";
    case "image/svg+xml":
      return "svg";
    case "image/avif":
      return "avif";
    case "image/bmp":
      return "bmp";
    case "image/x-icon":
    case "image/vnd.microsoft.icon":
      return "ico";
    default:
      return undefined;
  }
}

/** Font format for a MIME type (undefined if unrecognized). */
export function fontFormatFromMime(
  mime: string,
): BrowserImportFontFormat | undefined {
  switch (mime.split(";")[0].trim().toLowerCase()) {
    case "font/woff2":
    case "application/font-woff2":
      return "woff2";
    case "font/woff":
    case "application/font-woff":
    case "application/x-font-woff":
      return "woff";
    case "font/ttf":
    case "font/truetype":
    case "application/x-font-ttf":
    case "application/x-font-truetype":
    case "application/font-sfnt":
      return "ttf";
    case "font/otf":
    case "font/opentype":
    case "application/x-font-otf":
    case "application/x-font-opentype":
    case "application/vnd.ms-opentype":
      return "otf";
    default:
      return undefined;
  }
}

export interface FontFaceSource {
  url: string;
  format?: string;
}

function parseFontSources(src: string): FontFaceSource[] {
  const sources: FontFaceSource[] = [];
  for (const part of splitCSSArguments(src)) {
    if (!part.includes("url(")) {
      continue;
    }
    const url = getFirstCSSURL(part);
    if (!url) {
      continue;
    }
    const format = part
      .match(/format\(\s*(['"]?)([^'")]+)\1\s*\)/i)?.[2]
      ?.toLowerCase()
      .trim();
    sources.push({ url, format });
  }
  return sources;
}

const FONT_FORMAT_RANK: Record<BrowserImportFontFormat, number> = {
  woff2: 0,
  woff: 1,
  ttf: 2,
  otf: 3,
};

const FONT_EXT_BY_FORMAT = new Map<string, BrowserImportFontFormat>([
  ["woff2", "woff2"],
  ["woff2-variations", "woff2"],
  ["woff", "woff"],
  ["woff-variations", "woff"],
  ["truetype", "ttf"],
  ["truetype-variations", "ttf"],
  ["ttf", "ttf"],
  ["opentype", "otf"],
  ["opentype-variations", "otf"],
  ["otf", "otf"],
]);

/** Font format for a CSS `format()` hint (undefined if unrecognized). */
export function fontFormatFromCssFormat(
  format: string | undefined,
): BrowserImportFontFormat | undefined {
  return format === undefined
    ? undefined
    : FONT_EXT_BY_FORMAT.get(format.toLowerCase().trim());
}

const UNSUPPORTED_FONT_MIMES = new Set([
  "application/vnd.ms-fontobject",
  "image/svg+xml",
]);

function canUseFontSource(source: FontFaceSource): boolean {
  if (fontSourceFormat(source) !== undefined) {
    return true;
  }
  if (source.format !== undefined) {
    return false;
  }
  if (source.url.startsWith("data:")) {
    const mime = source.url.slice(5).split(/[;,]/)[0].toLowerCase();
    return !UNSUPPORTED_FONT_MIMES.has(mime);
  }
  const path = source.url.split(/[?#]/)[0];
  const fileName = path.slice(path.lastIndexOf("/") + 1);
  return !fileName.includes(".");
}

/** Detect a font file extension from a source. */
export function fontSourceFormat(
  source: FontFaceSource,
): BrowserImportFontFormat | undefined {
  const hinted = source.format && FONT_EXT_BY_FORMAT.get(source.format);
  if (hinted) {
    return hinted;
  }
  if (source.url.startsWith("data:")) {
    const mime = source.url.slice(5).split(/[;,]/)[0].toLowerCase();
    const ext = fontFormatFromMime(mime);
    if (ext) return ext;
  }
  const ext = source.url
    .split(/[?#]/)[0]
    .toLowerCase()
    .match(/\.(woff2|woff|ttf|otf)$/);
  return ext ? FONT_EXT_BY_FORMAT.get(ext[1]) : undefined;
}

function fontSourceRank(source: FontFaceSource): number {
  const ext = fontSourceFormat(source);
  return ext !== undefined ? FONT_FORMAT_RANK[ext] : Number.POSITIVE_INFINITY;
}

/**
 * Pick the single most broadly useful source from a CSS `@font-face` `src`
 * value (woff2 > woff > ttf > otf). Downloaders and the DOM importer must
 * agree on this choice so pre-downloaded font URLs match up.
 */
export function pickBestFontSource(src: string): FontFaceSource | undefined {
  const sources = parseFontSources(src).filter(canUseFontSource);
  if (sources.length === 0) return undefined;
  return sources.reduce((a, b) =>
    fontSourceRank(b) < fontSourceRank(a) ? b : a,
  );
}
