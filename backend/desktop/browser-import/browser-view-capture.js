"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.commitViewport = commitViewport;
exports.sanitizeSite = sanitizeSite;
exports.persistCaptureAssets = persistCaptureAssets;
const node_crypto_1 = require("node:crypto");
const node_fs_1 = require("node:fs");
const promises_1 = require("node:fs/promises");
const node_path_1 = __importDefault(require("node:path"));
/**
 * Waits until the page has redrawn at its current size, then returns that
 * size. Needs the debugger attached. After a resize Chromium keeps showing the
 * old image until the page redraws, and the copy request completes only once
 * the new image is on screen. A hidden page never draws, hence the cap.
 */
async function commitViewport(wc) {
    await Promise.race([
        wc.capturePage({ x: 0, y: 0, width: 1, height: 1 }).catch(() => undefined),
        new Promise((resolve) => setTimeout(resolve, 2000)),
    ]);
    const metrics = await wc.debugger.sendCommand("Page.getLayoutMetrics");
    const inner = (await wc.mainFrame.executeJavaScript("({width: window.innerWidth, height: window.innerHeight})", true));
    return {
        width: Math.min(inner.width, metrics.cssVisualViewport.clientWidth),
        height: Math.min(inner.height, metrics.cssVisualViewport.clientHeight),
    };
}
/**
 * Write bytes to `<dir>/<sha1>.<ext>` and return the path relative to the
 * resource folder (`<relativeBase>/<sha1>.<ext>`). Content-addressed:
 * identical bytes map to one file, deduped within a capture via `cache`
 * (keyed by hash + extension, so the same bytes under two extensions get
 * two files).
 */
async function writeHashedAsset(bytes, ext, dir, relativeBase, cache) {
    const hash = (0, node_crypto_1.createHash)("sha1").update(bytes).digest("hex").slice(0, 16);
    const file = `${hash}.${ext}`;
    const cached = cache.get(file);
    if (cached)
        return cached;
    const full = node_path_1.default.join(dir, file);
    if (!(0, node_fs_1.existsSync)(full)) {
        await (0, promises_1.mkdir)(dir, { recursive: true });
        await (0, promises_1.writeFile)(full, bytes);
    }
    const relative = `${relativeBase}/${file}`;
    cache.set(file, relative);
    return relative;
}
function sanitizeSite(url) {
    try {
        const host = new URL(url).hostname.replace(/^www\./, "");
        return host.replace(/[^a-z0-9.-]/gi, "-") || "site";
    }
    catch (_a) {
        return "site";
    }
}
/** Persists a capture's in-memory assets under the document's resource folder. */
async function persistCaptureAssets(capture, device) {
    const site = sanitizeSite(capture.snapshot.url);
    const folder = device.getResourceFolderPath();
    const imageUrls = {};
    const fontUrls = {};
    const fontCache = new Map();
    for (const font of capture.assets.fonts) {
        fontUrls[font.url] = await writeHashedAsset(Buffer.from(new Uint8Array(font.fileContents)), font.format, node_path_1.default.join(folder, "fonts", site), `fonts/${site}`, fontCache);
    }
    const imageCache = new Map();
    for (const image of capture.assets.images) {
        imageUrls[image.url] = await writeHashedAsset(Buffer.from(new Uint8Array(image.fileContents)), image.format, node_path_1.default.join(folder, "images", site), `images/${site}`, imageCache);
    }
    return { imageUrls, fontUrls };
}
