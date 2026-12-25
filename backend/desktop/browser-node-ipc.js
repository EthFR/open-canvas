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
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.registerBrowserNodeIpc = registerBrowserNodeIpc;
const browserInject = __importStar(require("@ha/browser-inject"));
const electron_browser_import_1 = require("@ha/electron-browser-import");
const i18n_1 = require("@ha/i18n");
const shared_1 = require("@ha/shared");
const electron_1 = __importDefault(require("electron"));
const browser_element_drag_1 = require("./browser-element-drag");
const browser_view_capture_1 = require("./browser-import/browser-view-capture");
const device_user_agent_1 = require("./browser-import/device-user-agent");
const browser_node_capture_1 = require("./browser-node-capture");
const browser_popups_1 = require("./browser-popups");
const constants_1 = require("./constants");
const dialog_messages_1 = require("./dialog-messages");
const logger_1 = require("./logger");
const transfer_buffers_1 = require("./transfer-buffers");
const MAX_WAIT_BEFORE_SCROLL_MS = 250;
const MAX_WAIT_FOR_PAINT_MS = 500;
const MAX_WAIT_FOR_CONTENT_MS = 1500;
/**
 * Webview operations for browser nodes. The element's promise-returning
 * methods (capturePage, executeJavaScript) crash the embedder renderer, so
 * the renderer addresses the WebContents by id here instead.
 */
function registerBrowserNodeIpc(ipc, device, getHostContents, loadPageState, savePageState) {
    var _a, _b, _c;
    const webContentsFromId = (webContentsId) => {
        var _a, _b;
        const contents = electron_1.default.webContents.fromId(webContentsId);
        if (!contents || contents.isDestroyed()) {
            return undefined;
        }
        if (contents.getType() !== "webview" ||
            ((_a = contents.hostWebContents) === null || _a === void 0 ? void 0 : _a.id) !== ((_b = getHostContents()) === null || _b === void 0 ? void 0 : _b.id)) {
            return undefined;
        }
        return contents;
    };
    const capture = (0, browser_node_capture_1.registerBrowserNodeCaptureIpc)({
        ipc,
        device,
        webContentsFromId,
    });
    // capturePage only covers the on-window part of the webview. Raw pixels so a
    // background-less page keeps its transparency instead of encoding to black.
    ipc.handle("browser-node:capture-page", async ({ webContentsId, rect }) => {
        const contents = webContentsFromId(webContentsId);
        if (!contents) {
            return null;
        }
        try {
            // A frozen page cannot run script; its picker is already down.
            if (!stillFreezes.has(webContentsId)) {
                await capture.settlePickerTeardown(contents);
            }
            (0, electron_browser_import_1.ensureDebugger)(contents);
            const viewport = await (0, browser_view_capture_1.commitViewport)(contents).catch(() => null);
            if (!viewport || viewport.width < 1 || viewport.height < 1) {
                return null;
            }
            const presented = await contents.capturePage(rect);
            if (presented.isEmpty()) {
                return null;
            }
            const size = presented.getSize();
            const bitmap = presented.toBitmap({
                colorSpace: browser_node_capture_1.RAW_BITMAP_COLOR_SPACE,
            });
            if (bitmap.byteLength === 0) {
                return null;
            }
            const buffer = (bitmap.byteOffset === 0 &&
                bitmap.byteLength === bitmap.buffer.byteLength
                ? bitmap.buffer
                : bitmap.buffer.slice(bitmap.byteOffset, bitmap.byteOffset + bitmap.byteLength));
            return {
                url: `${constants_1.APP_PROTOCOL}://${constants_1.TRANSFER_BUFFER_URL_HOST}/${(0, transfer_buffers_1.stageTransferBuffer)(buffer)}`,
                width: size.width,
                height: size.height,
                colorSpace: isWebContentsDisplayP3(contents.hostWebContents)
                    ? "display-p3"
                    : "srgb",
            };
        }
        catch (error) {
            logger_1.logger.warn("[IPC] browser-node:capture-page failed:", error);
            return null;
        }
    });
    const stillFreezes = new Map();
    // Animated images tick on the compositor thread; this property (behind the
    // CSSImageAnimation Blink feature, enabled in main.ts) is what stops them
    // on their current frame. noscript stays hidden as a guard: with script
    // execution disabled, Blink attached its content as raw text, permanently.
    const FREEZE_CSS = "* { image-animation: paused !important } noscript { display: none !important }";
    // 1. Script must stop with a debugger pause, as Emulation.setScriptExecutionDisabled
    //    would drop callbacks due while disabled, so e.g. a RAF loop would die.
    // 2. The pause must also land at a JS task boundary. Plain Debugger.pause interrupts the
    //    current task, often a rAF callback mid-frame, and captures would then hang.
    //    Evaluating a `debugger` statement pauses *after* the current task.
    const pauseScript = async (contents) => {
        await contents.debugger.sendCommand("Debugger.enable");
        const paused = new Promise((resolve) => {
            const timer = setTimeout(() => {
                contents.debugger.off("message", onMessage);
                resolve(false);
            }, 2000);
            const onMessage = (_event, method) => {
                if (method === "Debugger.paused") {
                    clearTimeout(timer);
                    contents.debugger.off("message", onMessage);
                    resolve(true);
                }
            };
            contents.debugger.on("message", onMessage);
        });
        contents.debugger
            .sendCommand("Runtime.evaluate", { expression: "debugger; 1" })
            .catch(() => { });
        return paused;
    };
    const thawStill = async (contents) => {
        const freeze = stillFreezes.get(contents.id);
        stillFreezes.delete(contents.id);
        if (!freeze) {
            return;
        }
        if (contents.debugger.isAttached()) {
            await contents.debugger
                .sendCommand("Input.setIgnoreInputEvents", { ignore: false })
                .catch(() => { });
            if (freeze.paused) {
                await contents.debugger.sendCommand("Debugger.resume").catch(() => { });
            }
            await contents.debugger.sendCommand("Debugger.disable").catch(() => { });
        }
        if (freeze.cssKey !== undefined) {
            await contents.removeInsertedCSS(freeze.cssKey).catch(() => { });
        }
        await capture.setChromeVisible(contents, true);
    };
    ipc.on("browser-node:resume-media", ({ webContentsId }) => {
        const contents = webContentsFromId(webContentsId);
        if (contents) {
            void (0, browser_node_capture_1.resumeVideos)(contents);
        }
    });
    ipc.handle("browser-node:still-freeze", async ({ webContentsId, frozen }) => {
        const contents = webContentsFromId(webContentsId);
        if (!contents) {
            return;
        }
        if (!frozen) {
            await thawStill(contents);
            return;
        }
        if (stillFreezes.has(webContentsId)) {
            return;
        }
        await (0, browser_node_capture_1.pauseVideos)(contents);
        await contents.mainFrame
            .executeJavaScript(`${browserInject.pickerNotify("hideOverlay")}; ${browserInject.agentNotify("setChromeVisible", false)}`, true)
            .catch(() => { });
        await capture.refreshPickerOverlay(contents.id);
        await (0, electron_browser_import_1.waitForPageRepaint)(contents);
        const cssKey = await contents
            .insertCSS(FREEZE_CSS, { cssOrigin: "user" })
            .catch(() => undefined);
        try {
            (0, electron_browser_import_1.ensureDebugger)(contents);
        }
        catch (error) {
            logger_1.logger.warn("[IPC] browser-node:still-freeze attach failed:", error);
        }
        const freeze = { cssKey, paused: false };
        stillFreezes.set(webContentsId, freeze);
        if (contents.debugger.isAttached()) {
            await contents.debugger.sendCommand("Debugger.enable").catch(() => { });
            freeze.paused = await pauseScript(contents).catch((error) => {
                logger_1.logger.warn("[IPC] browser-node:still-freeze pause failed:", error);
                return false;
            });
            await contents.debugger
                .sendCommand("Input.setIgnoreInputEvents", { ignore: true })
                .catch(() => { });
        }
    });
    // `frozen` hides the page; `active` does not show it again. Revealing the
    // container does.
    ipc.handle("browser-node:set-parked", async ({ webContentsId, parked }) => {
        const contents = webContentsFromId(webContentsId);
        if (!contents) {
            return;
        }
        // The freeze pauses media; only tagged videos resume on reveal.
        try {
            (0, electron_browser_import_1.ensureDebugger)(contents);
            if (parked) {
                await (0, browser_node_capture_1.pauseVideos)(contents);
            }
            await contents.debugger.sendCommand("Page.setWebLifecycleState", {
                state: parked ? "frozen" : "active",
            });
        }
        catch (error) {
            logger_1.logger.warn("[IPC] browser-node:set-parked failed:", error);
        }
    });
    ipc.handle("browser-node:capture-still-band", async ({ webContentsId, rect }) => {
        const contents = webContentsFromId(webContentsId);
        if (!contents) {
            return null;
        }
        try {
            // The surface follows the move only after the embedder's next frame;
            // until then the rect is outside it and the copy rejects.
            let image;
            for (let attempt = 0;; attempt++) {
                try {
                    image = await contents.capturePage(rect);
                    break;
                }
                catch (error) {
                    if (attempt >= 4) {
                        throw error;
                    }
                    await new Promise((resolve) => setTimeout(resolve, 100));
                }
            }
            if (image.isEmpty()) {
                return null;
            }
            const size = image.getSize();
            const bitmap = image.toBitmap({
                colorSpace: browser_node_capture_1.RAW_BITMAP_COLOR_SPACE,
            });
            const buffer = (bitmap.byteOffset === 0 &&
                bitmap.byteLength === bitmap.buffer.byteLength
                ? bitmap.buffer
                : bitmap.buffer.slice(bitmap.byteOffset, bitmap.byteOffset + bitmap.byteLength));
            return {
                url: `${constants_1.APP_PROTOCOL}://${constants_1.TRANSFER_BUFFER_URL_HOST}/${(0, transfer_buffers_1.stageTransferBuffer)(buffer)}`,
                width: size.width,
                height: size.height,
                colorSpace: isWebContentsDisplayP3(contents.hostWebContents)
                    ? "display-p3"
                    : "srgb",
            };
        }
        catch (error) {
            logger_1.logger.warn("[IPC] browser-node:capture-still-band failed:", error);
            return null;
        }
    });
    // beginFrameSubscription delivers frames only when the webview presents one
    // and without touching the page (polled captures jank or flicker it).
    // Throttle before the resize/encode so dropped frames cost nothing.
    const feeds = new Map();
    const FEED_FORWARD_INTERVAL_MS = 400;
    const FEED_MAX_WIDTH = 1024;
    ipc.on("browser-node:snapshot-feed", ({ webContentsId, enabled }) => {
        const contents = webContentsFromId(webContentsId);
        if (!contents) {
            return;
        }
        try {
            if (enabled) {
                if (feeds.has(webContentsId)) {
                    return;
                }
                const state = { lastForward: 0 };
                feeds.set(webContentsId, state);
                contents.beginFrameSubscription(false, (image) => {
                    if (feeds.get(webContentsId) !== state) {
                        return;
                    }
                    const now = Date.now();
                    if (now - state.lastForward < FEED_FORWARD_INTERVAL_MS) {
                        return;
                    }
                    state.lastForward = now;
                    const scaled = image.getSize().width > FEED_MAX_WIDTH
                        ? image.resize({ width: FEED_MAX_WIDTH })
                        : image;
                    const bytes = scaled.toJPEG(70);
                    ipc.notify("browser-node:snapshot-frame", {
                        webContentsId,
                        bytes: bytes.buffer.slice(bytes.byteOffset, bytes.byteOffset + bytes.byteLength),
                    });
                });
            }
            else {
                if (!feeds.delete(webContentsId)) {
                    return;
                }
                contents.endFrameSubscription();
            }
        }
        catch (error) {
            logger_1.logger.warn("[IPC] browser-node:snapshot-feed failed:", error);
            feeds.delete(webContentsId);
        }
    });
    ipc.handle("browser-node:get-scroll", async ({ webContentsId }) => {
        const contents = webContentsFromId(webContentsId);
        if (!contents) {
            return null;
        }
        try {
            return (await contents.mainFrame.executeJavaScript("({x: Math.round(window.scrollX), y: Math.round(window.scrollY)})"));
        }
        catch (_a) {
            return null;
        }
    });
    ipc.on("browser-node:set-scroll", async ({ webContentsId, x, y }) => {
        var _a;
        try {
            await ((_a = webContentsFromId(webContentsId)) === null || _a === void 0 ? void 0 : _a.mainFrame.executeJavaScript(`window.scrollTo({left: ${Number(x)}, top: ${Number(y)}, behavior: "instant"})`));
        }
        catch (_b) {
            // the page may be mid-navigation.
        }
    });
    // NOTE(zaza):
    // 1. Chromium treats a page opened with navigationHistory.restore
    //    as if the user went back to it. When it finishes loading (i.e. `did-finish-loading`),
    //    the page is scrolled to the position saved in that history entry, or the top if
    //    there was no cached pageState. Setting history.scrollRestoration to "manual" turns this off,
    //    so we can safely set the scroll position right after `dom-ready`.
    // 2. After we scroll, the <webview> may still shows the old position for a few frames,
    //    depending on page complexity.
    //    To wait for the actual update, we use a dummy <span> with 1% opacity, and an `elementtiming`
    //    performance observer.
    // 3. This whole scroll-restoration waits up to 250ms for document `load`, because a still-loading
    //    page may not have its final height.
    ipc.handle("browser-node:restore-scroll", async ({ webContentsId, x, y }) => {
        var _a;
        try {
            await ((_a = webContentsFromId(webContentsId)) === null || _a === void 0 ? void 0 : _a.mainFrame.executeJavaScript(`new Promise((resolve) => {
            const restoration = history.scrollRestoration;
            history.scrollRestoration = "manual";
            window.addEventListener("pagehide", () => { history.scrollRestoration = restoration; }, {once: true});
            let scrolled = false;
            const scroll = () => {
              if (scrolled) return;
              scrolled = true;
              const probe = document.createElement("span");
              probe.textContent = ".";
              probe.setAttribute("elementtiming", "pen-scroll-restore");
              probe.style.cssText = "position:fixed;left:0;top:0;font-size:1px;line-height:1px;color:rgba(0,0,0,0.01);pointer-events:none;user-select:none";
              const done = () => { observer.disconnect(); probe.remove(); resolve(); };
              const observer = new PerformanceObserver((entries) => {
                if (entries.getEntries().some((entry) => entry.identifier === "pen-scroll-restore")) done();
              });
              observer.observe({type: "element"});
              setTimeout(done, ${MAX_WAIT_FOR_PAINT_MS});
              window.scrollTo({left: ${Number(x)}, top: ${Number(y)}, behavior: "instant"});
              document.documentElement.appendChild(probe);
            };
            setTimeout(scroll, ${MAX_WAIT_BEFORE_SCROLL_MS});
            if (document.readyState === "complete") scroll();
            else window.addEventListener("load", scroll, {once: true});
          })`));
        }
        catch (_b) { }
    });
    // The paint entry is reported once its frame is on screen, so the page
    // can be shown as soon as this resolves. A page that never paints content
    // is shown after MAX_WAIT_FOR_CONTENT_MS. The outer timeout is for a page
    // that navigates away first: its script never settles.
    ipc.handle("browser-node:await-painted", async ({ webContentsId }) => {
        var _a;
        const frame = (_a = webContentsFromId(webContentsId)) === null || _a === void 0 ? void 0 : _a.mainFrame;
        if (!frame) {
            return;
        }
        await Promise.race([
            frame
                .executeJavaScript(`new Promise((resolve) => {
              const done = () => { observer.disconnect(); resolve(); };
              const observer = new PerformanceObserver((entries) => {
                if (entries.getEntriesByName("first-contentful-paint").length > 0) done();
              });
              observer.observe({type: "paint", buffered: true});
              setTimeout(done, ${MAX_WAIT_FOR_CONTENT_MS});
            })`)
                .catch(() => undefined),
            new Promise((resolve) => setTimeout(resolve, MAX_WAIT_FOR_CONTENT_MS + 500)),
        ]);
    });
    ipc.on("browser-node:set-muted", ({ webContentsId, muted }) => {
        var _a;
        (_a = webContentsFromId(webContentsId)) === null || _a === void 0 ? void 0 : _a.setAudioMuted(muted);
    });
    ipc.on("browser-node:set-device", ({ webContentsId, deviceId }) => {
        const contents = webContentsFromId(webContentsId);
        if (!contents) {
            return;
        }
        const userAgent = (0, device_user_agent_1.buildDeviceUserAgent)((0, shared_1.getBrowserViewDevicePreset)(deviceId), contents.session.getUserAgent());
        // Also the reload guard: re-applying the same device would reload on
        // every dom-ready, forever.
        if (contents.getUserAgent() === userAgent) {
            return;
        }
        contents.setUserAgent(userAgent);
        // The current page was served for the previous user agent.
        const url = contents.getURL();
        if (url && !url.startsWith("about:")) {
            contents.reload();
        }
    });
    ipc.on("browser-node:invalidate", ({ webContentsId }) => {
        var _a;
        const contents = webContentsFromId(webContentsId);
        contents === null || contents === void 0 ? void 0 : contents.invalidate();
        (_a = contents === null || contents === void 0 ? void 0 : contents.hostWebContents) === null || _a === void 0 ? void 0 : _a.invalidate();
    });
    // NOTE(zaza): after a resize or rescale, Chromium keeps showing the old
    // page image until the guest has redrawn at the new size. The capturePage()
    // below completes only once that new image is on screen. Call it one frame
    // after the geometry change.
    // See:
    // - https://source.chromium.org/chromium/chromium/src/+/main:third_party/blink/renderer/core/frame/remote_frame.cc (SynchronizeVisualProperties)
    // - https://source.chromium.org/chromium/chromium/src/+/main:components/viz/service/surfaces/surface.cc (ResolveFrameDeadline)
    // - https://source.chromium.org/chromium/chromium/src/+/main:content/browser/renderer_host/render_widget_host_view_child_frame.cc (CopyFromSurface)
    // - https://source.chromium.org/chromium/chromium/src/+/main:components/viz/service/frame_sinks/compositor_frame_sink_support.cc (TakeCopyOutputRequests)
    ipc.handle("browser-node:await-presented", async ({ webContentsId }) => {
        const contents = webContentsFromId(webContentsId);
        if (!contents) {
            return;
        }
        await Promise.race([
            contents
                .capturePage({ x: 0, y: 0, width: 1, height: 1 })
                .catch(() => undefined),
            new Promise((resolve) => setTimeout(resolve, 1000)),
        ]);
    });
    ipc.on("browser-node:clear-site-data", async ({ webContentsId }) => {
        const contents = webContentsFromId(webContentsId);
        const window = electron_1.default.BrowserWindow.fromWebContents(getHostContents());
        if (!contents || !window || window.isDestroyed()) {
            return;
        }
        let parsed;
        try {
            parsed = new URL(contents.getURL());
        }
        catch (_a) {
            return;
        }
        if (parsed.protocol !== "http:" && parsed.protocol !== "https:") {
            return;
        }
        const intl = (0, i18n_1.getIntl)();
        const { response } = await electron_1.default.dialog.showMessageBox(window, {
            type: "warning",
            buttons: [
                intl.formatMessage({
                    id: "desktop.clearSiteData.confirm",
                    defaultMessage: "Clear Data",
                }),
                intl.formatMessage(dialog_messages_1.dialogMessages.cancel),
            ],
            defaultId: 0,
            cancelId: 1,
            message: intl.formatMessage({
                id: "desktop.clearSiteData.title",
                defaultMessage: "Do you want to clear all the website data for {origin}?",
            }, { origin: parsed.origin }),
            detail: intl.formatMessage({
                id: "desktop.clearSiteData.detail",
                defaultMessage: "Cookies, storage, and caches for this site will be removed and the page will reload.",
            }),
        });
        if (response !== 0 || contents.isDestroyed()) {
            return;
        }
        try {
            const session = contents.session;
            await session.clearStorageData({ origin: parsed.origin });
            // clearStorageData's origin filter does not reliably cover cookies;
            // remove them explicitly, parent and subdomains included (a mobile
            // preference usually lives on `.example.com`).
            const host = parsed.hostname;
            const cookies = await session.cookies.get({});
            await Promise.all(cookies
                .filter((cookie) => {
                var _a;
                const domain = (_a = cookie.domain) === null || _a === void 0 ? void 0 : _a.replace(/^\./, "");
                return (!!domain &&
                    (host === domain ||
                        host.endsWith(`.${domain}`) ||
                        domain.endsWith(`.${host}`)));
            })
                .map((cookie) => { var _a; var _b; return session.cookies.remove(`${cookie.secure ? "https" : "http"}://${(_a = cookie.domain) === null || _a === void 0 ? void 0 : _a.replace(/^\./, "")}${(_b = cookie.path) !== null && _b !== void 0 ? _b : "/"}`, cookie.name); }));
        }
        catch (error) {
            logger_1.logger.warn(`Browser node failed to clear site data: ${error}`);
        }
        if (!contents.isDestroyed()) {
            contents.reload();
        }
    });
    const MOUSE_PRESENCE_EVENTS = new Set([
        "mouseDown",
        "mouseUp",
        "mouseMove",
        "mouseEnter",
        "mouseWheel",
    ]);
    let pointerGuest;
    const elementDrag = new browser_element_drag_1.BrowserElementDrag(ipc, capture);
    (_a = getHostContents()) === null || _a === void 0 ? void 0 : _a.on("input-event", (_event, input) => {
        if (input.type === "mouseUp") {
            elementDrag.release();
        }
        else if (input.type === "mouseMove") {
            elementDrag.handleEditorMouseMove(input);
        }
        if (input.type === "mouseLeave") {
            if (pointerGuest !== undefined) {
                ipc.notify("browser-node:pointer-leave", {
                    webContentsId: pointerGuest,
                });
                pointerGuest = undefined;
            }
        }
        else if (MOUSE_PRESENCE_EVENTS.has(input.type)) {
            pointerGuest = undefined;
        }
    });
    const sendToFrames = (contents, channel) => {
        for (const frame of contents.mainFrame.framesInSubtree) {
            // NOTE(zaza): contrary to the TypeScript API, `framesInSubtree` can contain `null`s for frames about to be removed.
            // https://github.com/electron/electron/blob/v44.2.0/shell/browser/api/electron_api_web_frame_main.cc#L658-L660
            if (frame !== null) {
                frame.send(channel);
            }
        }
    };
    const released = new Set();
    ipc.on("browser-node:capture-zoom", ({ webContentsId }) => {
        const contents = webContentsFromId(webContentsId);
        if (contents) {
            released.delete(webContentsId);
            sendToFrames(contents, "browser-node:capture-zoom");
        }
    });
    ipc.on("browser-node:release-zoom", ({ webContentsId }) => {
        const contents = webContentsFromId(webContentsId);
        if (contents) {
            released.add(webContentsId);
            sendToFrames(contents, "browser-node:release-zoom");
        }
    });
    // NOTE(zaza): this is a bit f-ed up, but here's how it works:
    //
    // 1. `WebContents.navigationHistory.restore()` can only be used if the WebContents hasn't loaded its first page yet.
    // 2. `WebContents` only becomes available in did-attach-webview. It's not yet available in `will-attach-webview`.
    // 3. The only way to prevent a `WebContents` from loading its first page is to keep its `src` an empty string.
    // 4. But ther `WebContents` won't even be created if the webview is created as `<webview src="">`!
    //
    // So the _only_ way to use `navigationHistory.restore()` on the `WebContents` of a `<webview>` is to:
    //
    // 1. Create the webview with a nonempty src: `<webview src="https://example.com">`
    // 2. In `will-attach-webview` wipe `params.src` with an empty string, so the `WebContents` is created, but won't load anything.
    // 3. The original URL is saved in a map, keyed by the undocumented `params.instanceId`,
    //    because there's no other way to correlate `will-attach-webview` with its corresponding `did-attach-webview`.
    // 4. In `did-attach-webview` use `navigationHistory.restore()` with the original URL.
    //
    // And the reason we need `navigationHistory.restore()` is that this is the only way Chromium can be forced to load
    // a page from its disk cache, instead of fetching it from scratch.
    const restores = new Map();
    (_b = getHostContents()) === null || _b === void 0 ? void 0 : _b.on("will-attach-webview", (_event, webPreferences, params) => {
        const preferences = webPreferences;
        if (params.partition !== constants_1.BROWSER_PARTITION ||
            preferences.restore !== true) {
            return;
        }
        restores.set(Number(params.instanceId), {
            url: params.src,
            key: preferences.pageStateKey === undefined
                ? undefined
                : decodeURIComponent(preferences.pageStateKey),
        });
        preferences.restore = undefined;
        preferences.pageStateKey = undefined;
        params.src = "";
    });
    const secondPressDeadlines = new Map();
    ipc.on("browser-node:listen-for-second-press", ({ webContentsId, deadline }) => {
        secondPressDeadlines.set(webContentsId, deadline);
    });
    (_c = getHostContents()) === null || _c === void 0 ? void 0 : _c.on("did-attach-webview", async (_event, guest) => {
        const webContentsId = guest.id;
        let swallowMouseUp = false;
        guest.on("before-mouse-event", (event, mouse) => {
            if (mouse.type === "mouseUp" && swallowMouseUp) {
                swallowMouseUp = false;
                event.preventDefault();
                return;
            }
            if (mouse.type !== "mouseDown") {
                return;
            }
            swallowMouseUp = false;
            if (mouse.button !== "left") {
                return;
            }
            const deadline = secondPressDeadlines.get(webContentsId);
            if (deadline === undefined) {
                return;
            }
            secondPressDeadlines.delete(webContentsId);
            if (Date.now() < deadline) {
                event.preventDefault();
                swallowMouseUp = true;
                ipc.notify("browser-node:second-press", { webContentsId });
            }
        });
        guest.once("destroyed", () => secondPressDeadlines.delete(webContentsId));
        const { viewInstanceId } = guest;
        const restore = restores.get(viewInstanceId);
        if (!restore) {
            return;
        }
        restores.delete(viewInstanceId);
        const entry = restore.key === undefined
            ? undefined
            : await loadPageState(restore.key, restore.url);
        if (!guest.isDestroyed()) {
            void guest.navigationHistory.restore({
                entries: [entry !== null && entry !== void 0 ? entry : { url: restore.url, title: "" }],
            });
        }
    });
    ipc.on("browser-node:save-page-state", ({ webContentsId, key, src }) => {
        var _a;
        const history = (_a = webContentsFromId(webContentsId)) === null || _a === void 0 ? void 0 : _a.navigationHistory;
        const entry = history === null || history === void 0 ? void 0 : history.getEntryAtIndex(history.getActiveIndex());
        if (!(entry === null || entry === void 0 ? void 0 : entry.pageState)) {
            return;
        }
        savePageState(key, src, {
            url: entry.url,
            title: entry.title,
            pageState: entry.pageState,
        }).catch((error) => {
            logger_1.logger.warn("Failed to cache browser page state:", error);
        });
    });
    const hookedWebContents = new Set();
    ipc.on("browser-node:webview-ready", ({ webContentsId, opensLinksOnCanvas }) => {
        const contents = webContentsFromId(webContentsId);
        if (!contents || hookedWebContents.has(webContentsId)) {
            return;
        }
        hookedWebContents.add(webContentsId);
        // NOTE(zaza): `isolated`, not `disabled` to prevent loading values from previous versions.
        contents.setZoomMode("isolated");
        contents.setZoomFactor(1);
        (0, browser_popups_1.handleBrowserPopups)(contents, opensLinksOnCanvas
            ? (url) => {
                ipc.notify("browser-node:open-url", { webContentsId, url });
            }
            : undefined);
        contents.on("before-mouse-event", (event, mouse) => {
            // The press that presents the node was already taken.
            if (event.defaultPrevented)
                return;
            if (elementDrag.handlePageMouse(webContentsId, mouse)) {
                event.preventDefault();
            }
        });
        contents.on("did-start-navigation", (navigation) => {
            if (navigation.isMainFrame && !navigation.isSameDocument) {
                elementDrag.cancel(webContentsId);
            }
        });
        // An interacting browser node has keyboard focus, so Escape must be
        // intercepted before the page sees it. A webview forwards unconsumed
        // keys to the embedder, so letting the page's picker act on Escape
        // would also exit the node in the same keystroke.
        contents.on("before-input-event", (event, input) => {
            if (input.type !== "keyDown") {
                return;
            }
            if (input.key === "Escape") {
                event.preventDefault();
                if (elementDrag.cancel(webContentsId) ||
                    capture.cancelPicker(webContentsId)) {
                    return;
                }
            }
            else if ((input.key.toLowerCase() === "r" ||
                input.key.toLowerCase() === "l") &&
                (constants_1.IS_MAC ? input.meta : input.control) &&
                !input.shift &&
                !input.alt) {
                event.preventDefault();
            }
            else if (input.key === "Enter" &&
                (input.meta || input.control) &&
                !released.has(webContentsId)) {
                event.preventDefault();
            }
            else {
                return;
            }
            ipc.notify("browser-node:key", {
                webContentsId,
                key: input.key,
                meta: input.meta,
                control: input.control,
                shift: input.shift,
                alt: input.alt,
            });
        });
        contents.on("input-event", (_event, input) => {
            if (input.type === "mouseLeave") {
                if (pointerGuest === webContentsId) {
                    pointerGuest = undefined;
                }
            }
            else if (MOUSE_PRESENCE_EVENTS.has(input.type)) {
                if (pointerGuest !== webContentsId) {
                    pointerGuest = webContentsId;
                    ipc.notify("browser-node:pointer-enter", { webContentsId });
                }
            }
        });
        contents.once("destroyed", () => {
            elementDrag.cancel(webContentsId);
            hookedWebContents.delete(webContentsId);
            feeds.delete(webContentsId);
            released.delete(webContentsId);
            capture.forget(webContentsId);
        });
    });
}
function isWebContentsDisplayP3(contents) {
    const window = electron_1.default.BrowserWindow.fromWebContents(contents);
    const display = window
        ? electron_1.default.screen.getDisplayMatching(window.getBounds())
        : electron_1.default.screen.getPrimaryDisplay();
    return display.colorSpace.toLowerCase().includes("p3");
}
