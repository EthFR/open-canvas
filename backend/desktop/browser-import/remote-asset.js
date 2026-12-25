"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.fetchRemoteAsset = fetchRemoteAsset;
const shared_1 = require("@ha/shared");
const FETCH_TIMEOUT_MS = 15000;
const MAX_REMOTE_ASSET_BYTES = 50 * 1024 * 1024;
const RASTER_URL_EXTENSIONS = new Set([
    "png",
    "jpg",
    "jpeg",
    "gif",
    "webp",
    "avif",
    "bmp",
    "ico",
]);
function imageExtFromUrl(url) {
    var _a;
    var _b;
    if ((0, shared_1.isSvgUrl)(url)) {
        return "svg";
    }
    try {
        const pathname = new URL(url).pathname;
        const ext = (_b = (_a = pathname.split(".").pop()) === null || _a === void 0 ? void 0 : _a.toLowerCase()) !== null && _b !== void 0 ? _b : "";
        return RASTER_URL_EXTENSIONS.has(ext) ? ext : "";
    }
    catch (_c) {
        return "";
    }
}
function assetFileName(url, ext) {
    var _a;
    let base = "";
    try {
        base = decodeURIComponent((_a = new URL(url).pathname.split("/").pop()) !== null && _a !== void 0 ? _a : "");
    }
    catch (_b) { }
    base = base.replace(/[/\\:*?"<>|]/g, "").trim();
    if (!base) {
        return `image.${ext}`;
    }
    return base.toLowerCase().endsWith(`.${ext}`) ? base : `${base}.${ext}`;
}
/** Fetch an HTTP image; HTML and other non-images return undefined. */
async function fetchRemoteAsset(url, fetchImpl = fetch) {
    var _a;
    const response = await fetchImpl(url, {
        signal: AbortSignal.timeout(FETCH_TIMEOUT_MS),
    });
    if (!response.ok) {
        return undefined;
    }
    const contentType = (_a = response.headers.get("content-type")) !== null && _a !== void 0 ? _a : "";
    const ext = (0, shared_1.imageFormatFromMime)(contentType) || imageExtFromUrl(url);
    if (!ext) {
        return undefined;
    }
    const contentLength = Number(response.headers.get("content-length"));
    if (contentLength > MAX_REMOTE_ASSET_BYTES) {
        throw new Error("Image is too large to import.");
    }
    const fileContents = await response.arrayBuffer();
    if (fileContents.byteLength > MAX_REMOTE_ASSET_BYTES) {
        throw new Error("Image is too large to import.");
    }
    const mimeType = ext === "svg"
        ? "image/svg+xml"
        : contentType.split(";")[0].trim() || "application/octet-stream";
    return { fileName: assetFileName(url, ext), mimeType, fileContents };
}
