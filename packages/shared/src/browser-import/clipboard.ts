import { bytesFromBase64, bytesToBase64 } from "../base64.js";
import { fontFormatFromMime, imageFormatFromMime } from "./data-uri.js";
import type {
  CapturedFontFace,
  DomRect,
  DomSnapshot,
  DomSnapshotNode,
} from "./dom-snapshot.js";
import {
  BROWSER_IMPORT_FONT_FORMATS,
  BROWSER_IMPORT_IMAGE_FORMATS,
  type BrowserImportFontFormat,
  type BrowserImportImageFormat,
  type BrowserImportRemoteAssetSuccess,
  browserImportAssetMime,
} from "./remote-assets.js";

export const BROWSER_IMPORT_CLIPBOARD_VERSION = 1;
export const BROWSER_IMPORT_CLIPBOARD_MIME_TYPE =
  "web application/vnd.pen.dev.browser-import+json";

export interface BrowserImportClipboardAsset {
  base64: string;
  contentType: string;
  name?: string;
  url: string;
}

export interface BrowserImportClipboardAssets {
  fonts: BrowserImportRemoteAssetSuccess[];
  images: BrowserImportRemoteAssetSuccess[];
}

export interface ParsedBrowserImportClipboardData
  extends BrowserImportClipboardAssets {
  snapshot: DomSnapshot;
}

export interface BrowserImportClipboardData {
  fonts: BrowserImportClipboardAsset[];
  images: BrowserImportClipboardAsset[];
  snapshot: DomSnapshot;
  version: typeof BROWSER_IMPORT_CLIPBOARD_VERSION;
}

const isObject = (value: unknown): value is Record<string, unknown> =>
  typeof value === "object" && value !== null && !Array.isArray(value);

const isNumber = (value: unknown): value is number =>
  typeof value === "number" && Number.isFinite(value);

const isOptionalString = (value: unknown): value is string | undefined =>
  value === undefined || typeof value === "string";

const isOptionalBoolean = (value: unknown): value is boolean | undefined =>
  value === undefined || typeof value === "boolean";

function isRect(value: unknown): value is DomRect {
  return (
    isObject(value) &&
    isNumber(value.x) &&
    isNumber(value.y) &&
    isNumber(value.w) &&
    isNumber(value.h)
  );
}

function isStringRecord(value: unknown): value is Record<string, string> {
  return (
    isObject(value) &&
    Object.values(value).every((entry) => typeof entry === "string")
  );
}

function isOptionalSize(
  value: unknown,
): value is { w: number; h: number } | undefined {
  return (
    value === undefined ||
    (isObject(value) && isNumber(value.w) && isNumber(value.h))
  );
}

function isOptionalPoint(
  value: unknown,
): value is { x: number; y: number } | undefined {
  return (
    value === undefined ||
    (isObject(value) && isNumber(value.x) && isNumber(value.y))
  );
}

function hasValidNodeFields(value: Record<string, unknown>): boolean {
  return (
    typeof value.tag === "string" &&
    isRect(value.rect) &&
    isStringRecord(value.style) &&
    Array.isArray(value.children) &&
    isOptionalString(value.componentName) &&
    isOptionalSize(value.box) &&
    (value.styleScale === undefined || isNumber(value.styleScale)) &&
    (value.dataset === undefined || isStringRecord(value.dataset)) &&
    isOptionalString(value.htmlId) &&
    isOptionalString(value.href) &&
    isOptionalString(value.inputType) &&
    isOptionalString(value.text) &&
    isOptionalBoolean(value.isTextLeaf) &&
    (value.textRect === undefined || isRect(value.textRect)) &&
    isOptionalString(value.imageSrc) &&
    isOptionalString(value.svgSource) &&
    isOptionalString(value.maskSrc) &&
    isOptionalBoolean(value.rasterize) &&
    isOptionalString(value.embedSrc) &&
    (value.captureRect === undefined || isRect(value.captureRect)) &&
    isOptionalPoint(value.scroll) &&
    isOptionalBoolean(value.enabled)
  );
}

export function isDomSnapshotNode(value: unknown): value is DomSnapshotNode {
  if (!isObject(value)) {
    return false;
  }

  const pending: Record<string, unknown>[] = [value];
  while (pending.length > 0) {
    const node = pending.pop();
    if (!node || !hasValidNodeFields(node)) {
      return false;
    }
    for (const child of node.children as unknown[]) {
      if (!isObject(child)) {
        return false;
      }
      pending.push(child);
    }
  }
  return true;
}

function isFontFace(value: unknown): value is CapturedFontFace {
  return (
    isObject(value) &&
    typeof value.family === "string" &&
    typeof value.src === "string" &&
    isOptionalString(value.weight) &&
    isOptionalString(value.style)
  );
}

export function isDomSnapshot(value: unknown): value is DomSnapshot {
  return (
    isObject(value) &&
    typeof value.url === "string" &&
    isObject(value.viewport) &&
    isNumber(value.viewport.w) &&
    isNumber(value.viewport.h) &&
    (value.documentHeight === undefined ||
      (isNumber(value.documentHeight) && value.documentHeight > 0)) &&
    isNumber(value.dpr) &&
    isDomSnapshotNode(value.root) &&
    isOptionalString(value.pageBackground) &&
    (value.fontFaces === undefined ||
      (Array.isArray(value.fontFaces) && value.fontFaces.every(isFontFace))) &&
    isOptionalBoolean(value.truncated)
  );
}

function isHttpUrl(value: string): boolean {
  try {
    const url = new URL(value);
    return url.protocol === "http:" || url.protocol === "https:";
  } catch {
    return false;
  }
}

function isClipboardAsset(
  value: unknown,
): value is BrowserImportClipboardAsset {
  return (
    isObject(value) &&
    typeof value.url === "string" &&
    // `sprite:` keys address pre-cut sprite tiles shipped in the payload.
    (isHttpUrl(value.url) || value.url.startsWith("sprite:")) &&
    typeof value.contentType === "string" &&
    typeof value.base64 === "string" &&
    isOptionalString(value.name)
  );
}

function encodeAsset(
  asset: BrowserImportRemoteAssetSuccess,
): BrowserImportClipboardAsset {
  return {
    base64: bytesToBase64(new Uint8Array(asset.fileContents)),
    contentType: browserImportAssetMime(asset.format),
    name: asset.name,
    url: asset.url,
  };
}

export function serializeBrowserImportClipboardData(
  snapshot: DomSnapshot,
  assets: BrowserImportClipboardAssets = { fonts: [], images: [] },
): string {
  if (!isDomSnapshot(snapshot)) {
    throw new Error("Cannot copy an invalid browser import snapshot.");
  }
  if (
    assets.fonts.some(
      (asset) => !BROWSER_IMPORT_FONT_FORMATS.has(asset.format),
    ) ||
    assets.images.some(
      (asset) => !BROWSER_IMPORT_IMAGE_FORMATS.has(asset.format),
    )
  ) {
    throw new Error("Cannot copy invalid browser import assets.");
  }
  const data: BrowserImportClipboardData = {
    fonts: assets.fonts
      .filter((asset) => !asset.url.startsWith("data:"))
      .map(encodeAsset),
    images: assets.images.map(encodeAsset),
    snapshot,
    version: BROWSER_IMPORT_CLIPBOARD_VERSION,
  };
  return JSON.stringify(data);
}

export function parseBrowserImportClipboardData(
  text: string,
): ParsedBrowserImportClipboardData {
  let value: unknown;
  try {
    value = JSON.parse(text);
  } catch {
    throw new Error("The browser import payload is not valid JSON.");
  }

  if (!isObject(value)) {
    throw new Error("The browser import payload is malformed.");
  }
  if (value.version !== BROWSER_IMPORT_CLIPBOARD_VERSION) {
    throw new Error("This browser import uses an unsupported version.");
  }
  if (!isDomSnapshot(value.snapshot)) {
    throw new Error("The browser import snapshot is invalid.");
  }
  const fonts = decodeAssets(value.fonts, fontFormatFromMime);
  const images = decodeAssets(value.images, imageFormatFromMime);
  if (!fonts || !images) {
    throw new Error("The browser import assets are invalid.");
  }
  return { fonts, images, snapshot: value.snapshot };
}

function decodeAssets(
  value: unknown,
  formatFromMime: (
    mime: string,
  ) => BrowserImportFontFormat | BrowserImportImageFormat | undefined,
): BrowserImportRemoteAssetSuccess[] | undefined {
  if (!Array.isArray(value)) {
    return undefined;
  }
  const assets: BrowserImportRemoteAssetSuccess[] = [];
  for (const entry of value) {
    if (!isClipboardAsset(entry)) {
      return undefined;
    }
    const format = formatFromMime(entry.contentType);
    if (!format) {
      return undefined;
    }
    assets.push({
      fileContents: bytesFromBase64(entry.base64).buffer,
      format,
      name: entry.name,
      success: true,
      url: entry.url,
    });
  }
  return assets;
}
