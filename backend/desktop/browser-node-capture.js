"use strict";
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
Object.defineProperty(exports, "__esModule", { value: true });
exports.RAW_BITMAP_COLOR_SPACE = void 0;
exports.pauseVideos = pauseVideos;
exports.resumeVideos = resumeVideos;
exports.registerBrowserNodeCaptureIpc = registerBrowserNodeCaptureIpc;
const path = __importStar(require("node:path"));
const node_worker_threads_1 = require("node:worker_threads");
const browserInject = __importStar(require("@ha/browser-inject"));
const electron_browser_import_1 = require("@ha/electron-browser-import");
const shared_1 = require("@ha/shared");
const electron_1 = require("electron");
const browser_cdp_1 = require("./browser-cdp");
const browser_view_capture_1 = require("./browser-import/browser-view-capture");
const logger_1 = require("./logger");
const png_display_p3_1 = require("./png-display-p3");
const FULL_PAGE_SLICE_HEIGHT = 4096;
const MAX_FULL_PAGE_SLICES = 16;
// Screenshots returned to the agent are downscaled and JPEG-encoded; the
// canvas paths keep full resolution. 1568px suits vision models.
const MAX_AGENT_SCREENSHOT_DIM = 1568;
exports.RAW_BITMAP_COLOR_SPACE = {
    matrix: "invalid",
    primaries: "invalid",
    range: "invalid",
    transfer: "invalid",
};
function isDisplayP3(wc) {
    var _a;
    const host = (_a = wc.hostWebContents) !== null && _a !== void 0 ? _a : wc;
    const window = electron_1.BrowserWindow.fromWebContents(host);
    const display = window
        ? electron_1.screen.getDisplayMatching(window.getBounds())
        : electron_1.screen.getPrimaryDisplay();
    return display.colorSpace.toLowerCase().includes("p3");
}
function pngHasIccp(png) {
    let off = 8;
    while (off + 12 <= png.length) {
        const len = png.readUInt32BE(off);
        const end = off + 12 + len;
        if (end > png.length) {
            break;
        }
        if (png.toString("latin1", off + 4, off + 8) === "iCCP") {
            return true;
        }
        off = end;
    }
    return false;
}
// PNG wants colour chunks like iCCP before IDAT.
function pngWithChunkAfterIHDR(png, chunk) {
    const ihdrEnd = 8 + 12 + png.readUInt32BE(8);
    return Buffer.concat([
        png.subarray(0, ihdrEnd),
        chunk,
        png.subarray(ihdrEnd),
    ]);
}
async function pauseVideos(wc) {
    await wc.mainFrame
        .executeJavaScript("for (const v of document.querySelectorAll('video')) { if (!v.paused) { v.__pencilResume = true; v.pause(); } } true", true)
        .catch(() => { });
}
async function resumeVideos(wc) {
    await wc.mainFrame
        .executeJavaScript("for (const v of document.querySelectorAll('video')) { if (v.__pencilResume) { delete v.__pencilResume; v.play().catch(() => {}); } } true", true)
        .catch(() => { });
}
/**
 * Element picking, DOM import and screenshots for browser nodes, through the
 * same `window.__pencil` page API the sidebar uses. A node addresses its
 * webview by webContents id, and picker results come back as notifications
 * because a pick outlives any request timeout.
 */
function encodePng(bitmap, width, height, displayP3) {
    const transfer = bitmap.buffer.slice(bitmap.byteOffset, bitmap.byteOffset + bitmap.byteLength);
    return new Promise((resolve, reject) => {
        const worker = new node_worker_threads_1.Worker(path.join(__dirname, "png-encode-worker.js"), {
            workerData: { bitmap: transfer, width, height, displayP3 },
            transferList: [transfer],
        });
        worker.once("message", (png) => resolve(Buffer.from(png)));
        worker.once("error", reject);
        worker.once("exit", (code) => {
            if (code !== 0) {
                reject(new Error(`PNG encoder exited with code ${code}`));
            }
        });
    });
}
function registerBrowserNodeCaptureIpc({ ipc, device, webContentsFromId, }) {
    const capturers = new Map();
    // Imports and screenshots share the picker state and the CDP debugger; one
    // at a time per webview.
    const busy = new Set();
    const capturerFor = (wc) => {
        const webContentsId = wc.id;
        let capturer = capturers.get(webContentsId);
        if (!capturer) {
            capturer = new electron_browser_import_1.PenCapturer(wc, {
                onWarning: (message) => logger_1.logger.warn(message),
                screenshots: true,
                onSpacingLabels: (labels) => ipc.notify("browser-node:picker-labels", { webContentsId, labels }),
            });
            capturer.on("picker", (state) => {
                const payload = {
                    webContentsId,
                    picking: state !== undefined && state.pick === undefined,
                    pick: state === null || state === void 0 ? void 0 : state.pick,
                };
                ipc.notify("browser-node:picker-state", payload);
            });
            capturer.on("action", (action) => {
                ipc.notify("browser-node:picker-action", { webContentsId, action });
            });
            capturers.set(webContentsId, capturer);
        }
        return capturer;
    };
    const settlePickerTeardown = async (wc) => {
        var _a;
        await ((_a = capturers.get(wc.id)) === null || _a === void 0 ? void 0 : _a.settlePickerTeardown());
    };
    const stopPicker = async (webContentsId) => {
        var _a;
        await ((_a = capturers.get(webContentsId)) === null || _a === void 0 ? void 0 : _a.endPicking());
    };
    const setChromeVisible = async (wc, visible) => {
        var _a;
        await wc.mainFrame
            .executeJavaScript(`${browserInject.pickerNotify(visible ? "showOverlay" : "hideOverlay")}; ${browserInject.agentNotify("setChromeVisible", visible)}`, true)
            .catch(() => { });
        await ((_a = capturers.get(wc.id)) === null || _a === void 0 ? void 0 : _a.refreshPickerOverlay());
        if (!visible) {
            // Wait for a presented frame without the chrome.
            await (0, electron_browser_import_1.waitForPageRepaint)(wc);
        }
    };
    const tilePlan = (width, height, limit) => {
        const tileW = Math.min(width, Math.max(64, Math.floor(limit.width)));
        const tileH = Math.min(height, Math.max(64, Math.floor(limit.height)));
        return {
            tileW,
            tileH,
            count: Math.ceil(width / tileW) * Math.ceil(height / tileH),
        };
    };
    // The renderer's capture staging holds the clock for its whole duration;
    // a capture inside it defers to that hold rather than restoring midway.
    const clockHolds = new Set();
    const stopAnimationClock = async (wc) => {
        try {
            await wc.debugger.sendCommand("Animation.enable");
            await wc.debugger.sendCommand("Animation.setPlaybackRate", {
                playbackRate: 0,
            });
        }
        catch (error) {
            logger_1.logger.warn(`Browser node could not freeze animations: ${error}`);
        }
    };
    const holdClock = async (wc) => {
        await pauseVideos(wc);
        await stopAnimationClock(wc);
    };
    const freezeAnimations = async (wc) => {
        if (!clockHolds.has(wc.id)) {
            await holdClock(wc);
        }
        const origin = await wc.debugger
            .sendCommand("Page.getLayoutMetrics")
            .then((metrics) => ({
            x: metrics.cssVisualViewport.pageX,
            y: metrics.cssVisualViewport.pageY,
        }))
            .catch(() => ({ x: 0, y: 0 }));
        await (0, electron_browser_import_1.captureRegion)(wc, Object.assign(Object.assign({}, origin), { width: 64, height: 64 })).catch(() => { }); // NOTE(zaza): a dummy capture to force redraw.
    };
    const restoreAnimations = async (wc) => {
        if (clockHolds.has(wc.id)) {
            return;
        }
        await wc.debugger
            .sendCommand("Animation.setPlaybackRate", { playbackRate: 1 })
            .catch(() => { });
        await wc.debugger.sendCommand("Animation.disable").catch(() => { });
        await resumeVideos(wc);
    };
    ipc.handle("browser-node:animation-clock", async ({ webContentsId, stopped }) => {
        const wc = webContentsFromId(webContentsId);
        if (!stopped) {
            const held = clockHolds.delete(webContentsId);
            if (held && wc) {
                await restoreAnimations(wc);
            }
            return;
        }
        if (!wc || clockHolds.has(webContentsId)) {
            return;
        }
        try {
            (0, electron_browser_import_1.ensureDebugger)(wc);
        }
        catch (error) {
            logger_1.logger.warn(`Browser node could not attach for animations: ${error}`);
            return;
        }
        clockHolds.add(webContentsId);
        await holdClock(wc);
    });
    const notifyCaptureProgress = (wc, progress) => {
        ipc.notify("browser-node:capture-progress", {
            webContentsId: wc.id,
            progress: Math.min(1, Math.max(0, progress)),
        });
    };
    const FULL_PAGE_SWEEP_PROGRESS_WEIGHT = 0.2;
    // NOTE(zaza): the largest area Chromium can capture reliably is <webview> ∩ window.
    // E.g. if a <webview> is larger than the window, we can only capture it in window-sized tiles.
    const captureStitched = async (wc, rect, limit, onTile) => {
        const width = Math.ceil(rect.width);
        const height = Math.ceil(rect.height);
        const p3 = isDisplayP3(wc);
        const { tileW, tileH } = tilePlan(width, height, limit);
        if (tileW >= width && tileH >= height) {
            const bytes = await (0, electron_browser_import_1.captureRegion)(wc, {
                x: rect.x,
                y: rect.y,
                width,
                height,
            });
            onTile();
            // NOTE(zaza): Chromium has a bug where it won't tag off-viewport captures
            // with color metadata, so we must add it ourselves.
            const tagged = p3 && !pngHasIccp(bytes)
                ? pngWithChunkAfterIHDR(bytes, png_display_p3_1.PNG_DISPLAY_P3_ICCP_CHUNK)
                : bytes;
            return { fileContents: (0, electron_browser_import_1.toArrayBuffer)(tagged), width, height };
        }
        let out;
        let dsf = 1;
        let bitmapW = 0;
        let bitmapH = 0;
        const timing = { decode: 0, toBitmap: 0, copy: 0, tiles: 0 };
        for (let ty = 0; ty < height; ty += tileH) {
            for (let tx = 0; tx < width; tx += tileW) {
                const tw = Math.min(tileW, width - tx);
                const th = Math.min(tileH, height - ty);
                const bytes = await (0, electron_browser_import_1.captureRegion)(wc, {
                    x: rect.x + tx,
                    y: rect.y + ty,
                    width: tw,
                    height: th,
                });
                let mark = Date.now();
                const tile = electron_1.nativeImage.createFromBuffer(bytes);
                const size = tile.getSize();
                timing.decode += Date.now() - mark;
                if (!out) {
                    dsf = size.width / tw;
                    bitmapW = Math.round(width * dsf);
                    bitmapH = Math.round(height * dsf);
                    out = Buffer.alloc(bitmapW * bitmapH * 4);
                }
                // NOTE(zaza): yield, to avoid stalling the event loop.
                await new Promise((resolve) => setImmediate(resolve));
                mark = Date.now();
                const bmp = tile.toBitmap({ colorSpace: exports.RAW_BITMAP_COLOR_SPACE });
                timing.toBitmap += Date.now() - mark;
                mark = Date.now();
                const ox = Math.round(tx * dsf);
                const oy = Math.round(ty * dsf);
                const rowBytes = Math.min(size.width, bitmapW - ox) * 4;
                const rows = Math.min(size.height, bitmapH - oy);
                for (let y = 0; y < rows; y++) {
                    bmp.copy(out, ((oy + y) * bitmapW + ox) * 4, y * size.width * 4, y * size.width * 4 + rowBytes);
                }
                timing.copy += Date.now() - mark;
                timing.tiles++;
                onTile();
            }
        }
        if (!out) {
            throw new Error("Stitched capture produced no tiles.");
        }
        logger_1.logger.info(`[capture-timing] stitch ${timing.tiles} tile(s): decode ${timing.decode}ms, toBitmap ${timing.toBitmap}ms, copy ${timing.copy}ms`);
        const encodeStart = Date.now();
        const png = await encodePng(out, bitmapW, bitmapH, p3);
        logger_1.logger.info(`[capture-timing] encodePng ${bitmapW}x${bitmapH}: ${Date.now() - encodeStart}ms`);
        return { fileContents: (0, electron_browser_import_1.toArrayBuffer)(png), width, height };
    };
    const captureSelectedElement = async (wc, limit) => {
        const rect = (await wc.mainFrame
            .executeJavaScript(browserInject.pickerQuery("getSelectedRect"), true)
            .catch(() => null));
        if (!rect || rect.width < 1 || rect.height < 1) {
            return undefined;
        }
        (0, electron_browser_import_1.ensureDebugger)(wc);
        await (0, browser_view_capture_1.commitViewport)(wc);
        const maxCss = await (0, electron_browser_import_1.maxCaptureCssSize)(wc);
        await freezeAnimations(wc);
        try {
            const region = {
                x: rect.x,
                y: rect.y,
                width: Math.min(Math.ceil(rect.width), maxCss),
                height: Math.min(Math.ceil(rect.height), maxCss),
            };
            const tiles = tilePlan(region.width, region.height, limit).count;
            let tilesDone = 0;
            return await captureStitched(wc, region, limit, () => {
                tilesDone++;
                notifyCaptureProgress(wc, tilesDone / tiles);
            });
        }
        finally {
            await restoreAnimations(wc);
        }
    };
    const measureContentBounds = async (wc, size) => {
        const measured = (await wc.mainFrame
            .executeJavaScript(browserInject.pageApiCall("measureContentEdges"), true)
            .catch(() => null));
        const fallback = {
            x: 0,
            y: 0,
            width: Math.ceil(size.width),
            height: Math.ceil(size.height),
        };
        if (!measured) {
            return fallback;
        }
        const x = Math.min(Math.max(0, Math.floor(measured.left)), size.width);
        const y = Math.min(Math.max(0, Math.floor(measured.top)), size.height);
        const width = Math.ceil(Math.min(measured.right, size.width)) - x;
        const height = Math.ceil(Math.min(measured.bottom, size.height)) - y;
        if (width < 1 || height < 1) {
            return fallback;
        }
        return { x, y, width, height };
    };
    // The viewport height is the natural stride for IntersectionObservers; the
    // /32 term caps round trips for small viewports on very tall pages.
    const sweepStep = (height, viewportHeight) => Math.max(200, viewportHeight, height / 32);
    // Beyond-viewport painting does not fire IntersectionObservers; lazy content
    // must be scrolled into view first.
    const sweepForLazyContent = async (wc, height, step, onStep) => {
        const scroll = (await wc.mainFrame
            .executeJavaScript(browserInject.pageApiCall("scrollPosition"), true)
            .catch(() => undefined));
        for (let y = 0; y < height; y += step) {
            await wc.mainFrame
                .executeJavaScript(browserInject.pageApiCall("settleScroll", 0, y), true)
                .catch(() => { });
            onStep === null || onStep === void 0 ? void 0 : onStep();
        }
        if (scroll) {
            await wc.mainFrame
                .executeJavaScript(browserInject.pageApiCall("scrollTo", scroll.x, scroll.y), true)
                .catch(() => { });
        }
        await (0, electron_browser_import_1.waitForPageRepaint)(wc);
    };
    const captureFullPage = async (wc, limit) => {
        var _a, _b;
        const scrollable = (await wc.mainFrame
            .executeJavaScript(browserInject.pageApiCall("allowsVerticalScrolling"), true)
            .catch(() => undefined));
        if (scrollable === false) {
            const viewport = await captureViewport(wc, limit);
            return viewport ? [viewport] : [];
        }
        (0, electron_browser_import_1.ensureDebugger)(wc);
        const dbg = wc.debugger;
        const committed = await (0, browser_view_capture_1.commitViewport)(wc);
        const maxCss = await (0, electron_browser_import_1.maxCaptureCssSize)(wc);
        const preMetrics = await dbg.sendCommand("Page.getLayoutMetrics");
        const preSize = (_a = preMetrics.cssContentSize) !== null && _a !== void 0 ? _a : preMetrics.contentSize;
        const originalScroll = (await wc.mainFrame
            .executeJavaScript(browserInject.pageApiCall("scrollPosition"), true)
            .catch(() => undefined));
        const sweepHeight = Math.min(preSize.height, FULL_PAGE_SLICE_HEIGHT * MAX_FULL_PAGE_SLICES);
        const step = sweepStep(sweepHeight, committed.height);
        const sweepSteps = Math.ceil(sweepHeight / step);
        const sliceMax = Math.max(64, Math.floor(committed.height));
        let sweptSteps = 0;
        await sweepForLazyContent(wc, sweepHeight, step, () => {
            sweptSteps++;
            notifyCaptureProgress(wc, (FULL_PAGE_SWEEP_PROGRESS_WEIGHT * sweptSteps) / sweepSteps);
        });
        // Slices are offset clips of one unscrolled render. Fixed elements
        // paint at the real scroll position, so scroll is pinned to the top and
        // they land once, in the first slice.
        await wc.mainFrame
            .executeJavaScript(browserInject.pageApiCall("settleScroll", 0, 0), true)
            .catch(() => { });
        await (0, electron_browser_import_1.waitForPageRepaint)(wc);
        // Measured before the freeze: measureContentBounds runs page JS.
        const metrics = await dbg.sendCommand("Page.getLayoutMetrics");
        const size = (_b = metrics.cssContentSize) !== null && _b !== void 0 ? _b : metrics.contentSize;
        const content = await measureContentBounds(wc, size);
        await freezeAnimations(wc);
        const images = [];
        try {
            const width = Math.min(content.width, maxCss);
            const height = Math.min(content.height, FULL_PAGE_SLICE_HEIGHT * MAX_FULL_PAGE_SLICES);
            let tiles = 0;
            for (let dy = 0; dy < height; dy += sliceMax) {
                tiles += tilePlan(width, Math.min(sliceMax, height - dy), limit).count;
            }
            let tilesDone = 0;
            notifyCaptureProgress(wc, FULL_PAGE_SWEEP_PROGRESS_WEIGHT);
            for (let dy = 0; dy < height; dy += sliceMax) {
                const sliceHeight = Math.min(sliceMax, height - dy);
                images.push(await captureStitched(wc, {
                    x: content.x,
                    y: content.y + dy,
                    width,
                    height: sliceHeight,
                }, limit, () => {
                    tilesDone++;
                    notifyCaptureProgress(wc, FULL_PAGE_SWEEP_PROGRESS_WEIGHT +
                        ((1 - FULL_PAGE_SWEEP_PROGRESS_WEIGHT) * tilesDone) / tiles);
                }));
            }
        }
        finally {
            await restoreAnimations(wc);
        }
        if (originalScroll) {
            await wc.mainFrame
                .executeJavaScript(browserInject.pageApiCall("scrollTo", originalScroll.x, originalScroll.y), true)
                .catch(() => { });
        }
        return images;
    };
    // CDP, not capturePage: capturePage composites at CSS x display density
    // regardless of raster density. The clip is in document coordinates.
    const captureViewport = async (wc, limit) => {
        const viewport = (await wc.mainFrame
            .executeJavaScript("({x: window.scrollX, y: window.scrollY, width: window.innerWidth, height: window.innerHeight})", true)
            .catch(() => null));
        if (!viewport || viewport.width < 1 || viewport.height < 1) {
            return undefined;
        }
        (0, electron_browser_import_1.ensureDebugger)(wc);
        const t0 = Date.now();
        const committed = await (0, browser_view_capture_1.commitViewport)(wc);
        logger_1.logger.info(`[capture-timing] commit-viewport: ${Date.now() - t0}ms`);
        const maxCss = await (0, electron_browser_import_1.maxCaptureCssSize)(wc);
        const width = Math.min(Math.ceil(Math.min(viewport.width, committed.width)), maxCss);
        const height = Math.min(Math.ceil(Math.min(viewport.height, committed.height)), maxCss);
        await freezeAnimations(wc);
        const t1 = Date.now();
        try {
            const tiles = tilePlan(width, height, limit).count;
            let tilesDone = 0;
            return await captureStitched(wc, { x: viewport.x, y: viewport.y, width, height }, limit, () => {
                tilesDone++;
                notifyCaptureProgress(wc, tilesDone / tiles);
            });
        }
        finally {
            logger_1.logger.info(`[capture-timing] stitch: ${Date.now() - t1}ms`);
            await restoreAnimations(wc);
        }
    };
    ipc.handle("browser-node:picker", async (request) => {
        if (request.action === "stop") {
            await stopPicker(request.webContentsId);
            return;
        }
        const wc = webContentsFromId(request.webContentsId);
        if (!wc) {
            return;
        }
        if (request.action === "start") {
            capturerFor(wc).startPicking({ pageZoom: request.zoom });
            return;
        }
        if (Number.isInteger(request.index) && request.index >= 0) {
            await capturerFor(wc).selectPathEntry(request.index);
        }
    });
    // Picker chrome is sized in screen pixels, so it counter-scales against the
    // presented factor (canvas zoom times page zoom).
    ipc.on("browser-node:picker-zoom", ({ webContentsId, zoom }) => {
        var _a;
        void ((_a = capturers.get(webContentsId)) === null || _a === void 0 ? void 0 : _a.setPickerZoom(zoom));
    });
    /** Captures the picked element, or the whole page without one. */
    const captureForImport = async (wc) => {
        const capture = await capturerFor(wc).capture({
            onProgress: (progress) => notifyCaptureProgress(wc, progress),
        });
        const { imageUrls, fontUrls } = await (0, browser_view_capture_1.persistCaptureAssets)(capture, device);
        return { snapshot: capture.snapshot, imageUrls, fontUrls };
    };
    const runImport = async (wc, webContentsId, options) => {
        var _a, _b;
        try {
            const response = await ipc.request("import-dom-snapshot", Object.assign(Object.assign({}, (await captureForImport(wc))), { pageId: options.pageId }));
            if (response.success && options.clearSelection) {
                // The element is on the canvas; a lingering highlight would suggest
                // the action is still pending.
                await stopPicker(webContentsId);
            }
            return {
                success: response.success,
                error: response.error,
                rootId: (_a = response.result) === null || _a === void 0 ? void 0 : _a.rootId,
                warnings: (_b = response.result) === null || _b === void 0 ? void 0 : _b.warnings,
            };
        }
        catch (error) {
            logger_1.logger.warn(`Browser node import failed: ${error}`);
            return {
                success: false,
                error: error instanceof Error ? error.message : String(error),
            };
        }
    };
    ipc.handle("browser-node:import", async ({ webContentsId, pageId }) => {
        const wc = webContentsFromId(webContentsId);
        if (!wc) {
            return { success: false, error: "The page is not running." };
        }
        if (busy.has(webContentsId)) {
            return { success: false, error: "A capture is already running." };
        }
        busy.add(webContentsId);
        try {
            return await runImport(wc, webContentsId, {
                clearSelection: true,
                pageId,
            });
        }
        finally {
            busy.delete(webContentsId);
        }
    });
    ipc.handle("browser-node:import-element", async ({ webContentsId, pageId, parentId, x, y, index }) => {
        var _a, _b, _c;
        const wc = webContentsFromId(webContentsId);
        if (!wc) {
            return { success: false, error: "The page is not running." };
        }
        if (busy.has(webContentsId)) {
            return { success: false, error: "A capture is already running." };
        }
        if (!((_b = (_a = capturers.get(webContentsId)) === null || _a === void 0 ? void 0 : _a.picker) === null || _b === void 0 ? void 0 : _b.pick)) {
            return { success: false, error: "No element is selected." };
        }
        busy.add(webContentsId);
        try {
            const response = await ipc.request("import-dom-element", Object.assign(Object.assign({}, (await captureForImport(wc))), { pageId,
                parentId,
                x,
                y,
                index }));
            return {
                success: response.success,
                error: response.error,
                warnings: (_c = response.result) === null || _c === void 0 ? void 0 : _c.warnings,
            };
        }
        catch (error) {
            logger_1.logger.warn(`Browser element import failed: ${error}`);
            return {
                success: false,
                error: error instanceof Error ? error.message : String(error),
            };
        }
        finally {
            busy.delete(webContentsId);
        }
    });
    const captureImages = async (wc, target, clipLimit) => {
        const started = Date.now();
        let mark = started;
        const lap = (label) => {
            const now = Date.now();
            logger_1.logger.info(`[capture-timing] ${label}: ${now - mark}ms`);
            mark = now;
        };
        await settlePickerTeardown(wc);
        await (0, electron_browser_import_1.ensurePageApi)(wc);
        await setChromeVisible(wc, false);
        lap("prepare");
        try {
            if (target === "full-page") {
                return await captureFullPage(wc, clipLimit);
            }
            const image = target === "element"
                ? await captureSelectedElement(wc, clipLimit)
                : await captureViewport(wc, clipLimit);
            return image ? [image] : [];
        }
        finally {
            lap("capture");
            await setChromeVisible(wc, true);
            logger_1.logger.info(`[capture-timing] ${target} total: ${Date.now() - started}ms`);
        }
    };
    const runScreenshotToCanvas = async (wc, webContentsId, target, options) => {
        try {
            const started = Date.now();
            const images = await captureImages(wc, target, options.clipLimit);
            const captured = Date.now();
            if (images.length === 0) {
                return {
                    success: false,
                    error: target === "element"
                        ? "No element is selected."
                        : "The page could not be captured.",
                };
            }
            // NOTE(zaza): persist the images here, to avoid multi-megabyte PNGs roundtripping over IPC.
            const base = `screenshot-${(0, browser_view_capture_1.sanitizeSite)(wc.getURL())}`;
            const imported = await device.importFiles(images.map((image, index) => ({
                kind: "image",
                fileName: images.length === 1 ? `${base}.png` : `${base}-${index + 1}.png`,
                fileContents: image.fileContents,
            })));
            const response = await ipc.request("import-screenshot", {
                name: wc.getTitle() || undefined,
                pageId: options.pageId,
                images: images.map((image, index) => ({
                    fileURI: imported[index].fileURI,
                    width: image.width,
                    height: image.height,
                })),
            });
            logger_1.logger.info(`[capture-timing] import-screenshot: ${Date.now() - captured}ms (capture ${captured - started}ms, ${images.length} image(s))`);
            if (response.success && target === "element" && options.clearSelection) {
                await stopPicker(webContentsId);
            }
            return response;
        }
        catch (error) {
            logger_1.logger.warn(`Browser node screenshot failed: ${error}`);
            return {
                success: false,
                error: error instanceof Error ? error.message : String(error),
            };
        }
    };
    ipc.handle("browser-node:screenshot", async ({ webContentsId, target, clipLimit, pageId }) => {
        const wc = webContentsFromId(webContentsId);
        if (!wc) {
            return { success: false, error: "The page is not running." };
        }
        if (busy.has(webContentsId)) {
            return { success: false, error: "A capture is already running." };
        }
        busy.add(webContentsId);
        try {
            return await runScreenshotToCanvas(wc, webContentsId, target, {
                clearSelection: true,
                clipLimit,
                pageId,
            });
        }
        finally {
            busy.delete(webContentsId);
        }
    });
    const prepareAgentTarget = async (wc, webContentsId, target, querySelector) => {
        var _a, _b;
        if (target === "full-page") {
            // A leftover selection would scope the crawl to it.
            await stopPicker(webContentsId);
            return {};
        }
        if (target === "selection") {
            if (!((_b = (_a = capturers.get(webContentsId)) === null || _a === void 0 ? void 0 : _a.picker) === null || _b === void 0 ? void 0 : _b.pick)) {
                return {
                    error: "No element is selected in the browser. Ask the user to pick one with the element picker, or use target 'query' with a CSS selector.",
                };
            }
            return {};
        }
        const selector = querySelector === null || querySelector === void 0 ? void 0 : querySelector.trim();
        if (!selector) {
            return {
                error: "target 'query' requires a 'querySelector' CSS selector.",
            };
        }
        const pick = await capturerFor(wc).select(selector);
        if (!pick) {
            return {
                error: `No element matched the CSS selector ${JSON.stringify(selector)}.`,
            };
        }
        return {};
    };
    /** Moves the agent cursor onto what was just read and rings it; the animation runs in the page, nothing awaits it. */
    const showAgentPresence = async (wc, options) => {
        const presence = browserInject.buildAgentPresenceCall(Object.assign(Object.assign({}, options.presence), { selector: options.selector, pageZoom: options.pageZoom, 
            // Agent reads hold longer than writes, as they do on canvas.
            longHold: true }));
        try {
            await (0, electron_browser_import_1.ensurePageApi)(wc);
            await wc.mainFrame.executeJavaScript(presence, true);
        }
        catch (error) {
            logger_1.logger.warn(`Browser node agent presence failed: ${error}`);
        }
    };
    const captureDomForAgent = async (wc, kind) => {
        await (0, electron_browser_import_1.ensurePageApi)(wc);
        const content = (await wc.mainFrame.executeJavaScript(browserInject.pageApiQuery("exportDom", kind), true));
        return typeof content === "string" && content.length > 0
            ? content
            : undefined;
    };
    const describeTarget = (verb, target, querySelector) => {
        if (target === "query") {
            return `${verb} the element matching \`${querySelector}\``;
        }
        if (target === "selection") {
            return `${verb} the selected element`;
        }
        return `${verb} the full page`;
    };
    const encodeAgentScreenshots = (slices) => {
        const sources = slices.map((bytes) => electron_1.nativeImage.createFromBuffer(Buffer.from(bytes)));
        // Full-page slices differ in height (the last is shorter); one scale from
        // the largest edge keeps every slice at the same zoom.
        const longest = Math.max(...sources.map((source) => {
            const size = source.getSize();
            return Math.max(size.width, size.height);
        }));
        const scale = longest > MAX_AGENT_SCREENSHOT_DIM
            ? MAX_AGENT_SCREENSHOT_DIM / longest
            : 1;
        return sources.map((source) => {
            const size = source.getSize();
            const scaled = scale < 1
                ? source.resize({
                    width: Math.round(size.width * scale),
                    quality: "good",
                })
                : source;
            return {
                image: (0, shared_1.bytesToBase64)(scaled.toJPEG(80)),
                mimeType: "image/jpeg",
            };
        });
    };
    ipc.handle("browser-node:agent-tool", async (input) => {
        var _a, _b, _c;
        var _d, _e, _f;
        const { webContentsId } = input;
        const wc = webContentsFromId(webContentsId);
        if (!wc) {
            return { success: false, error: "The page is not running." };
        }
        if (busy.has(webContentsId)) {
            return { success: false, error: "A capture is already running." };
        }
        busy.add(webContentsId);
        try {
            if (input.action === "cdp") {
                await stopPicker(webContentsId);
                return await (0, browser_cdp_1.runCdpCommand)(wc, input.method, input.params);
            }
            const { action, querySelector, agentPresence } = input;
            const target = (_d = input.target) !== null && _d !== void 0 ? _d : "full-page";
            const prep = await prepareAgentTarget(wc, webContentsId, target, querySelector);
            if (prep.error) {
                return { success: false, error: prep.error };
            }
            const picked = (_c = (_b = (_a = capturers.get(webContentsId)) === null || _a === void 0 ? void 0 : _a.picker) === null || _b === void 0 ? void 0 : _b.pick) === null || _c === void 0 ? void 0 : _c.element;
            const isElement = !!picked && picked.tag !== "body" && picked.tag !== "html";
            // `picked.selector` is the picker's stamped attribute and survives the
            // cleanup below; page-wide reads ring the viewport.
            const showPresence = () => void showAgentPresence(wc, {
                selector: isElement ? picked === null || picked === void 0 ? void 0 : picked.selector : undefined,
                presence: agentPresence,
                pageZoom: input.overlayZoom,
            });
            try {
                switch (action) {
                    case "import-to-canvas": {
                        const result = await runImport(wc, webContentsId, {
                            clearSelection: false,
                            pageId: (_e = input.pageId) !== null && _e !== void 0 ? _e : "",
                        });
                        if (!result.success) {
                            return { success: false, error: result.error };
                        }
                        showPresence();
                        const idNote = result.rootId
                            ? ` The imported frame's id is "${result.rootId}".`
                            : "";
                        const warningNote = result.warnings && result.warnings.length > 0
                            ? ` Warnings: ${result.warnings.join(" ")}`
                            : "";
                        return {
                            success: true,
                            message: `${describeTarget("Imported", target, querySelector)} onto the canvas as editable layers.${idNote}${warningNote}`,
                        };
                    }
                    case "screenshot-to-canvas": {
                        const result = await runScreenshotToCanvas(wc, webContentsId, isElement ? "element" : "full-page", {
                            clearSelection: false,
                            clipLimit: input.clipLimit,
                            pageId: (_f = input.pageId) !== null && _f !== void 0 ? _f : "",
                        });
                        if (!result.success) {
                            return { success: false, error: result.error };
                        }
                        showPresence();
                        return {
                            success: true,
                            message: `${describeTarget("Added a screenshot of", target, querySelector)} to the canvas.`,
                        };
                    }
                    case "return-screenshot": {
                        const images = await captureImages(wc, isElement ? "element" : "full-page", input.clipLimit);
                        if (images.length === 0) {
                            return {
                                success: false,
                                error: isElement
                                    ? "No element is selected to screenshot."
                                    : "The page could not be captured.",
                            };
                        }
                        const encoded = encodeAgentScreenshots(images.map((image) => image.fileContents));
                        showPresence();
                        return {
                            success: true,
                            images: encoded,
                            message: `${describeTarget("Screenshot of", target, querySelector)} (${encoded.length} image${encoded.length === 1 ? "" : "s"}).`,
                        };
                    }
                    case "return-element": {
                        const parts = (await Promise.all([
                            captureDomForAgent(wc, "element"),
                            captureDomForAgent(wc, "styled-tree"),
                        ])).filter((part) => !!part);
                        if (parts.length === 0) {
                            return {
                                success: false,
                                error: isElement
                                    ? "No element is selected, or the selector matched nothing."
                                    : "Could not read the page contents.",
                            };
                        }
                        showPresence();
                        return { success: true, message: parts.join("\n\n") };
                    }
                    default: {
                        const missing = action;
                        return {
                            success: false,
                            error: `Unknown browser action: ${missing}`,
                        };
                    }
                }
            }
            finally {
                if (target === "query") {
                    await stopPicker(webContentsId);
                }
            }
        }
        catch (error) {
            logger_1.logger.warn(`Browser node agent tool failed: ${error}`);
            return {
                success: false,
                error: error instanceof Error ? error.message : String(error),
            };
        }
        finally {
            busy.delete(webContentsId);
        }
    });
    return {
        cancelPicker(webContentsId) {
            const capturer = capturers.get(webContentsId);
            if (!(capturer === null || capturer === void 0 ? void 0 : capturer.picker)) {
                return false;
            }
            void capturer.endPicking();
            return true;
        },
        forget(webContentsId) {
            var _a;
            (_a = capturers.get(webContentsId)) === null || _a === void 0 ? void 0 : _a.dispose();
            capturers.delete(webContentsId);
            busy.delete(webContentsId);
        },
        settlePickerTeardown,
        async refreshPickerOverlay(webContentsId) {
            var _a;
            await ((_a = capturers.get(webContentsId)) === null || _a === void 0 ? void 0 : _a.refreshPickerOverlay());
        },
        setChromeVisible,
        canDragElement(webContentsId) {
            var _a, _b;
            return (((_b = (_a = capturers.get(webContentsId)) === null || _a === void 0 ? void 0 : _a.picker) === null || _b === void 0 ? void 0 : _b.pick) !== undefined &&
                !busy.has(webContentsId));
        },
    };
}
