import { isKnownFontFamily } from "@ha/fonts";
import {
  BROWSER_IMPORT_FONT_FORMATS,
  BROWSER_IMPORT_IMAGE_FORMATS,
  type BrowserImportFontFormat,
  type BrowserImportImageFormat,
  type BrowserImportRemoteAssetFailure,
  type BrowserImportRemoteAssetResult,
  type BrowserImportRemoteAssetResults,
  type CapturedFontFace,
  type DomSnapshot,
  type DomSnapshotNode,
  decodeDataUri,
  detectFileType,
  fontFormatFromCssFormat,
  fontFormatFromMime,
  getFirstCSSURL,
  imageFormatFromMime,
  isSvgUrl,
  pickBestFontSource,
  splitCSSArguments,
  svgImageHrefs,
} from "@ha/shared";
import { looksLikeSvgBytes } from "./svg-detector.js";

const FETCH_TIMEOUT_MS = 15_000;
const FETCH_CONCURRENCY = 6;

export interface BrowserImportRemoteAssetRequest {
  fonts: { cssFormat?: string; name: string; url: string }[];
  images: { url: string }[];
}

export interface BrowserImportFontReference {
  cssFormat?: string;
  name: string;
  url: string;
}

function fontAssetName(face: CapturedFontFace): string {
  const slug = (value: string | undefined, fallback: string) =>
    value
      ?.toLowerCase()
      .replace(/[^a-z0-9]+/g, "-")
      .replace(/^-+|-+$/g, "") || fallback;
  return [
    slug(face.family, "font"),
    slug(face.weight, "400"),
    slug(face.style, "normal"),
  ].join("-");
}

export interface BrowserImportImageReference {
  backgroundNodes: Set<DomSnapshotNode>;
  imageNodes: Set<DomSnapshotNode>;
  url: string;
}

export interface BrowserImportAssetReferences {
  fonts: BrowserImportFontReference[];
  images: BrowserImportImageReference[];
  unsupportedFonts: number;
  unsupportedImages: number;
}

export interface BrowserImportAssetFetchOptions {
  maxBytes?: number; // all assets combined
}

export type BrowserImportResolvedAsset<Reference> = Reference &
  BrowserImportRemoteAssetResult;

export interface BrowserImportAssetResolution {
  fonts: BrowserImportResolvedAsset<BrowserImportFontReference>[];
  images: BrowserImportResolvedAsset<BrowserImportImageReference>[];
  unsupportedFonts: number;
  unsupportedImages: number;
}

export function absoluteHttpUrl(
  rawUrl: string,
  baseUrl: string,
): string | undefined {
  try {
    const url = new URL(rawUrl, baseUrl);
    return url.protocol === "http:" || url.protocol === "https:"
      ? url.href
      : undefined;
  } catch {
    return undefined;
  }
}

export function collectBrowserImportAssetReferences(
  snapshot: DomSnapshot,
): BrowserImportAssetReferences {
  const imagesByUrl = new Map<string, BrowserImportImageReference>();
  const fontsByUrl = new Map<string, BrowserImportFontReference>();
  let unsupportedFonts = 0;
  let unsupportedImages = 0;

  const addImage = (
    rawUrl: string,
    node: DomSnapshotNode,
    background = false,
  ) => {
    if (rawUrl.startsWith("data:")) {
      return;
    }
    const url = absoluteHttpUrl(rawUrl, snapshot.url);
    if (!url) {
      unsupportedImages++;
      return;
    }
    let reference = imagesByUrl.get(url);
    if (!reference) {
      reference = {
        backgroundNodes: new Set(),
        imageNodes: new Set(),
        url,
      };
      imagesByUrl.set(url, reference);
    }
    if (background) {
      reference.backgroundNodes.add(node);
    } else {
      reference.imageNodes.add(node);
    }
  };

  const visit = (node: DomSnapshotNode) => {
    if (node.imageSrc) {
      addImage(node.imageSrc, node);
    }
    // Raster images drawn inside an inline SVG are downloaded like any other
    // image; the importer points the markup at the saved copy.
    if (node.svgSource?.includes("<image")) {
      for (const url of svgImageHrefs(node.svgSource)) {
        if (!isSvgUrl(url)) {
          addImage(url, node);
        }
      }
    }
    const image = node.style.backgroundImage;
    if (image && image !== "none") {
      for (const layer of splitCSSArguments(image)) {
        if (layer === "none" || layer.includes("gradient(")) {
          continue;
        }
        const url = layer.includes("url(") ? getFirstCSSURL(layer) : undefined;
        if (url) {
          addImage(url, node, true);
        }
      }
    }
    for (const child of node.children) {
      visit(child);
    }
  };
  visit(snapshot.root);

  for (const face of snapshot.fontFaces ?? []) {
    const best = pickBestFontSource(face.src);
    if (!best || isKnownFontFamily(face.family)) {
      continue;
    }
    const url = best.url.startsWith("data:")
      ? best.url
      : absoluteHttpUrl(best.url, snapshot.url);
    if (!url) {
      unsupportedFonts++;
      continue;
    }
    if (!fontsByUrl.has(url)) {
      fontsByUrl.set(url, {
        cssFormat: best.format,
        name: fontAssetName(face),
        url,
      });
    }
  }

  return {
    fonts: [...fontsByUrl.values()],
    images: [...imagesByUrl.values()],
    unsupportedFonts,
    unsupportedImages,
  };
}

export function urlPathExtension(url: string): string | undefined {
  try {
    return new URL(url).pathname.match(/\.([a-z0-9]+)$/i)?.[1].toLowerCase();
  } catch {
    return undefined;
  }
}

function asImageFormat(
  value: string | undefined,
): BrowserImportImageFormat | undefined {
  const canonical = value === "jpeg" ? "jpg" : value;
  return canonical !== undefined && BROWSER_IMPORT_IMAGE_FORMATS.has(canonical)
    ? (canonical as BrowserImportImageFormat)
    : undefined;
}

function fontFormatFromUrl(url: string): BrowserImportFontFormat | undefined {
  const extension = urlPathExtension(url);
  return extension !== undefined && BROWSER_IMPORT_FONT_FORMATS.has(extension)
    ? (extension as BrowserImportFontFormat)
    : undefined;
}

function fontFormatFromBytes(
  bytes: Uint8Array,
): BrowserImportFontFormat | undefined {
  if (bytes.length < 4) {
    return undefined;
  }
  const signature = String.fromCharCode(...bytes.subarray(0, 4));
  if (signature === "wOF2") {
    return "woff2";
  }
  if (signature === "wOFF") {
    return "woff";
  }
  if (signature === "OTTO") {
    return "otf";
  }
  if (
    signature === "true" ||
    (bytes[0] === 0 && bytes[1] === 1 && bytes[2] === 0 && bytes[3] === 0)
  ) {
    return "ttf";
  }
  return undefined;
}

async function downloadAsset(
  url: string,
  fetchImpl: typeof fetch,
  maxBytes: number,
): Promise<
  | {
      success: true;
      bytes: Uint8Array;
      contentType: string;
      href: string;
    }
  | BrowserImportRemoteAssetFailure
> {
  const failed = (error: string): BrowserImportRemoteAssetFailure => ({
    error,
    success: false,
    url,
  });
  if (url.startsWith("data:")) {
    const decoded = decodeDataUri(url);
    if (!decoded) {
      return failed("Invalid data URI.");
    }
    if (decoded.bytes.byteLength > maxBytes) {
      return failed("Asset is too large.");
    }
    if (decoded.bytes.byteLength === 0) {
      return failed("Asset response is empty.");
    }
    return {
      bytes: decoded.bytes,
      contentType: decoded.mime,
      href: url,
      success: true,
    };
  }
  let parsed: URL;
  try {
    parsed = new URL(url);
  } catch {
    return failed("Invalid URL.");
  }
  if (parsed.protocol !== "http:" && parsed.protocol !== "https:") {
    return failed("Only HTTP(S) assets can be downloaded.");
  }

  let response: Response;
  try {
    response = await fetchImpl(parsed.href, {
      redirect: "follow",
      signal: AbortSignal.timeout(FETCH_TIMEOUT_MS),
    });
  } catch (error) {
    return failed(error instanceof Error ? error.message : "Download failed.");
  }
  if (!response.ok) {
    return failed(`HTTP ${response.status}.`);
  }

  const contentLength = Number(response.headers.get("content-length"));
  if (contentLength > maxBytes) {
    return failed("Asset is too large.");
  }

  let fileContents: ArrayBuffer;
  try {
    fileContents = await response.arrayBuffer();
  } catch (error) {
    return failed(
      error instanceof Error ? error.message : "Could not read response.",
    );
  }
  if (fileContents.byteLength > maxBytes) {
    return failed("Asset is too large.");
  }
  if (fileContents.byteLength === 0) {
    return failed("Asset response is empty.");
  }

  return {
    bytes: new Uint8Array(fileContents),
    contentType: response.headers.get("content-type") ?? "",
    href: parsed.href,
    success: true,
  };
}

async function fetchImageAsset(
  asset: BrowserImportRemoteAssetRequest["images"][number],
  fetchImpl: typeof fetch,
  maxBytes: number,
): Promise<BrowserImportRemoteAssetResult> {
  const downloaded = await downloadAsset(asset.url, fetchImpl, maxBytes);
  if (!downloaded.success) {
    return downloaded;
  }

  const { bytes, contentType, href } = downloaded;
  let format =
    asImageFormat(detectFileType(bytes)?.ext) ||
    imageFormatFromMime(contentType) ||
    asImageFormat(urlPathExtension(href));
  if ((!format || format === "png") && looksLikeSvgBytes(bytes)) {
    format = "svg";
  }
  if (!format) {
    return {
      error: "Response is not a supported image.",
      success: false,
      url: asset.url,
    };
  }

  return {
    fileContents: bytes.buffer,
    format,
    success: true,
    url: asset.url,
  };
}

async function fetchFontAsset(
  asset: BrowserImportRemoteAssetRequest["fonts"][number],
  fetchImpl: typeof fetch,
  maxBytes: number,
): Promise<BrowserImportRemoteAssetResult> {
  const downloaded = await downloadAsset(asset.url, fetchImpl, maxBytes);
  if (!downloaded.success) {
    return downloaded;
  }

  const { bytes, contentType, href } = downloaded;
  const format =
    fontFormatFromBytes(bytes) ??
    fontFormatFromMime(contentType) ??
    fontFormatFromUrl(href) ??
    fontFormatFromCssFormat(asset.cssFormat);
  if (!format || contentType.toLowerCase().startsWith("text/html")) {
    return {
      error: "Response is not a supported font.",
      success: false,
      url: asset.url,
    };
  }

  return {
    fileContents: bytes.buffer,
    format,
    name: asset.name,
    success: true,
    url: asset.url,
  };
}

export async function fetchBrowserImportAssets(
  request: BrowserImportRemoteAssetRequest,
  fetchImpl: typeof fetch = fetch,
  options: BrowserImportAssetFetchOptions = {},
): Promise<BrowserImportRemoteAssetResults> {
  const maxBytes = options.maxBytes ?? Number.POSITIVE_INFINITY;
  const images = request.images;
  const fonts = request.fonts;
  const results: BrowserImportRemoteAssetResults = {
    fonts: new Array(fonts.length),
    images: new Array(images.length),
  };
  const tasks = [
    ...images.map((asset, index) => ({
      index,
      out: results.images,
      run: () => fetchImageAsset(asset, fetchImpl, maxBytes),
    })),
    ...fonts.map((asset, index) => ({
      index,
      out: results.fonts,
      run: () => fetchFontAsset(asset, fetchImpl, maxBytes),
    })),
  ];
  let next = 0;
  let totalBytes = 0;

  const worker = async () => {
    while (next < tasks.length) {
      const task = tasks[next++];
      const result = await task.run();
      const byteLength = result.success ? result.fileContents.byteLength : 0;
      if (result.success && totalBytes + byteLength > maxBytes) {
        task.out[task.index] = {
          error: "Combined browser import assets are too large.",
          success: false,
          url: result.url,
        };
      } else {
        totalBytes += byteLength;
        task.out[task.index] = result;
      }
    }
  };

  await Promise.all(
    Array.from({ length: Math.min(FETCH_CONCURRENCY, tasks.length) }, worker),
  );
  return results;
}

export async function resolveBrowserImportAssets(
  snapshot: DomSnapshot,
  fetchImpl: typeof fetch = fetch,
  options: BrowserImportAssetFetchOptions = {},
): Promise<BrowserImportAssetResolution> {
  const references = collectBrowserImportAssetReferences(snapshot);
  const results = await fetchBrowserImportAssets(
    {
      fonts: references.fonts.map(({ cssFormat, name, url }) => ({
        cssFormat,
        name,
        url,
      })),
      images: references.images.map(({ url }) => ({ url })),
    },
    fetchImpl,
    options,
  );

  return {
    fonts: references.fonts.map((reference, i) => ({
      ...reference,
      ...results.fonts[i],
    })),
    images: references.images.map((reference, i) => ({
      ...reference,
      ...results.images[i],
    })),
    unsupportedFonts: references.unsupportedFonts,
    unsupportedImages: references.unsupportedImages,
  };
}
