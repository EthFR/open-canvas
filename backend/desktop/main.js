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
require("./dev-app-name");
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const node_url_1 = require("node:url");
const i18n_1 = require("@ha/i18n");
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const app_1 = require("./app");
const browser_autofill_1 = require("./browser-autofill");
const browser_previews_1 = require("./browser-previews");
const constants_1 = require("./constants");
const dialog_messages_1 = require("./dialog-messages");
const logger_1 = require("./logger");
const menu_1 = require("./menu");
const previews_1 = require("./previews");
const quit_state_1 = require("./quit-state");
const text_stream_1 = require("./text-stream");
const transfer_buffers_1 = require("./transfer-buffers");
const updater_1 = require("./updater");
// pi loads the user's own extensions from disk. When one of them throws, the
// error is in their code, not ours. Library frames are skipped so a throw
// inside pi on behalf of the extension counts as the extension's.
function isFromUserPiExtension(event) {
    var _a, _b, _c, _d;
    var _e, _f;
    const frames = (_e = (_d = (_c = (_b = (_a = event.exception) === null || _a === void 0 ? void 0 : _a.values) === null || _b === void 0 ? void 0 : _b.at(-1)) === null || _c === void 0 ? void 0 : _c.stacktrace) === null || _d === void 0 ? void 0 : _d.frames) !== null && _e !== void 0 ? _e : [];
    for (let i = frames.length - 1; i >= 0; i--) {
        const file = (_f = frames[i].filename) !== null && _f !== void 0 ? _f : "";
        if (file.includes("node_modules") || file.startsWith("node:")) {
            continue;
        }
        return !file.startsWith("app:///") && /[\\/]extensions[\\/]/.test(file);
    }
    return false;
}
Sentry.init({
    dsn: "https://1f085c3019b029471bf9e444f4734eb5@o4510271844122624.ingest.us.sentry.io/4510753382400000",
    release: `desktop@${electron_1.app.getVersion()}`,
    // Intentionally sending PIIs like IP addresses, user IDs for now.
    sendDefaultPii: true,
    // Disable Sentry in development environment
    enabled: !constants_1.IS_DEV && !constants_1.IS_RECOVERED_BUILD,
    beforeSend(event) {
        if (isFromUserPiExtension(event)) {
            return null;
        }
        if (!event.contexts) {
            event.contexts = {};
        }
        if (!event.contexts.device) {
            event.contexts.device = {};
        }
        event.contexts.device["Is Online"] = electron_1.net.isOnline();
        return event;
    },
});
const TRANSFER_BUFFER_TEXT_CHUNK_BYTES = 1024 * 1024;
let initArgs;
let penApp;
const gotTheLock = electron_1.app.requestSingleInstanceLock();
if (!gotTheLock) {
    electron_1.app.quit();
}
else {
    // NOTE(sedivy): Only the instance that holds the lock writes the log files.
    (0, logger_1.startLogOutput)({
        logFilePath: path.join(electron_1.app.getPath("logs"), "main.log"),
        level: constants_1.IS_DEV ? "debug" : "info",
        printToTerminal: constants_1.IS_DEV,
    });
    electron_1.app.on("second-instance", (_event, commandLine, _workingDirectory) => {
        logger_1.logger.info("[app] second-instance", commandLine.join(" "));
        if (!penApp) {
            return;
        }
        const resolvedPath = findDocumentArg(commandLine);
        // NOTE: Opening a document shows the window on its own.
        if (resolvedPath) {
            void penApp.loadFile((0, node_url_1.pathToFileURL)(resolvedPath).href, true);
            return;
        }
        penApp.focusWindow();
    });
}
// Register custom protocol for serving editor files
electron_1.protocol.registerSchemesAsPrivileged([
    {
        scheme: constants_1.APP_PROTOCOL,
        privileges: {
            standard: true,
            secure: true,
            supportFetchAPI: true,
            corsEnabled: true,
        },
    },
]);
// `image-animation: paused` (browser-node stills) is behind this flag.
electron_1.app.commandLine.appendSwitch("enable-blink-features", "CSSImageAnimation");
// Smoother scrolling, clicking and animations: keep renderers at full speed,
// prefer the fast GPU path and do not throttle occluded windows.
electron_1.app.commandLine.appendSwitch("enable-smooth-scrolling");
electron_1.app.commandLine.appendSwitch("disable-background-timer-throttling");
electron_1.app.commandLine.appendSwitch("disable-renderer-backgrounding");
electron_1.app.commandLine.appendSwitch("disable-backgrounding-occluded-windows");
electron_1.app.commandLine.appendSwitch("disable-features", "CalculateNativeWinOcclusion");
electron_1.app.commandLine.appendSwitch("enable-gpu-rasterization");
electron_1.app.commandLine.appendSwitch("enable-zero-copy");
electron_1.app.commandLine.appendSwitch("ignore-gpu-blocklist");
electron_1.app.commandLine.appendSwitch("force_high_performance_gpu");
electron_1.app.whenReady().then(async () => {
    logger_1.logger.info(`[app] ready - version: ${electron_1.app.getVersion()}, platform: ${process.platform} ${process.getSystemVersion()} ${process.arch}, IS_DEV: ${constants_1.IS_DEV}, NODE_ENV: ${process.env.NODE_ENV}`);
    // Before any document reopens and re-stamps its folder.
    await (0, browser_previews_1.pruneBrowserPreviews)(constants_1.BROWSER_PREVIEWS_FOLDER).catch((error) => {
        logger_1.logger.warn("Failed to prune browser previews", error);
    });
    // Check for app launched from dmg on MacOS.
    if (!constants_1.IS_DEV && constants_1.IS_MAC && isRunningFromReadOnlyVolume()) {
        (0, menu_1.applyStoredLocale)();
        const intl = (0, i18n_1.getIntl)();
        electron_1.dialog.showMessageBoxSync({
            type: "error",
            buttons: [intl.formatMessage(dialog_messages_1.dialogMessages.ok)],
            message: intl.formatMessage({
                id: "desktop.readOnlyVolume.title",
                defaultMessage: "Move OpenCanvas to the Applications folder",
            }),
            detail: intl.formatMessage({
                id: "desktop.readOnlyVolume.detail",
                defaultMessage: "OpenCanvas can't run from a disk image or another read-only location. Drag it to the Applications folder and open it from there.",
            }),
        });
        electron_1.app.quit();
        return;
    }
    (0, browser_autofill_1.registerBrowserAutofill)();
    electron_1.protocol.handle(constants_1.APP_PROTOCOL, (request) => {
        try {
            const url = new URL(request.url);
            if (url.host === constants_1.TRANSFER_BUFFER_URL_HOST) {
                const buffer = (0, transfer_buffers_1.takeTransferBuffer)(url.pathname.slice(1));
                if (buffer == null) {
                    return new Response(undefined, { status: 404 });
                }
                if (typeof buffer === "string") {
                    // NOTE(sedivy): Encoding a large text at once blocks every window.
                    return new Response((0, text_stream_1.streamText)(buffer, TRANSFER_BUFFER_TEXT_CHUNK_BYTES), {
                        headers: { "content-type": "text/plain; charset=utf-8" },
                    });
                }
                return new Response(buffer, {
                    headers: { "content-type": "application/octet-stream" },
                });
            }
            // NOTE(sedivy): Serve document thumbnail images from the previews folder.
            if (url.host === previews_1.PREVIEW_URL_HOST) {
                const previewPath = (0, previews_1.getPreviewPathForRequest)(url.pathname);
                if (!previewPath) {
                    return new Response(undefined, { status: 404 });
                }
                return electron_1.net.fetch((0, node_url_1.pathToFileURL)(previewPath).toString());
            }
            if (constants_1.IS_DEV || url.host !== "editor") {
                return new Response(undefined, { status: 404 });
            }
            let fileName = decodeURIComponent(url.pathname);
            if (fileName === "/") {
                fileName = "/index.html";
            }
            const editorFolder = path.join(__dirname, "editor");
            const filePath = path.join(editorFolder, fileName);
            const relativePath = path.relative(editorFolder, filePath);
            if (relativePath === "" ||
                relativePath.startsWith("..") ||
                path.isAbsolute(relativePath)) {
                return new Response(undefined, { status: 404 });
            }
            return electron_1.net.fetch((0, node_url_1.pathToFileURL)(filePath).href);
        }
        catch (error) {
            logger_1.logger.error("Protocol handler error:", error);
            throw error;
        }
    });
    penApp = new app_1.PenApp();
    // Windows passes a double-clicked document as an argument. macOS sends open-file.
    const filePath = findDocumentArg(process.argv);
    await penApp.initialize(initArgs ?? (filePath ? { filePath } : undefined));
});
electron_1.app.on("window-all-closed", () => {
    logger_1.logger.info("[app] window-all-closed");
    if (!constants_1.IS_MAC || (0, quit_state_1.isQuitting)()) {
        electron_1.app.quit();
    }
});
electron_1.app.on("will-quit", (event) => {
    logger_1.logger.info("[app] will-quit");
    (0, updater_1.installUpdateIfPending)(() => {
        event.preventDefault();
        (0, quit_state_1.cancelQuit)();
    });
});
electron_1.app.on("before-quit", (event) => {
    logger_1.logger.info("[app] before-quit");
    if (penApp != null && !penApp.requestQuit()) {
        event.preventDefault();
    }
});
electron_1.app.on("quit", (_event, exitCode) => {
    logger_1.logger.info(`[app] quit (exitCode=${exitCode})`);
});
electron_1.app.on("activate", async () => {
    var _a;
    const isVisible = (_a = penApp === null || penApp === void 0 ? void 0 : penApp.isWindowVisible()) !== null && _a !== void 0 ? _a : false;
    logger_1.logger.info(`[app] activate (windowVisible=${isVisible})`);
    // NOTE: Closing the window only hides it, so the dock icon shows it again
    // as it was.
    if (penApp && !isVisible && !(0, quit_state_1.isQuitting)()) {
        penApp.focusWindow();
    }
});
electron_1.app.on("open-file", async (event, filePath) => {
    logger_1.logger.info(`[app] open-file: ${filePath}`);
    event.preventDefault();
    if (path.extname(filePath) !== ".pen") {
        return;
    }
    if ((0, quit_state_1.isQuitting)()) {
        return;
    }
    if (penApp) {
        // App is already running, open the file directly
        penApp.loadFile((0, node_url_1.pathToFileURL)(filePath).href, true);
    }
    else {
        // App is starting, store the file to open after initialization
        initArgs = { filePath };
    }
});
function findDocumentArg(commandLine) {
    const args = commandLine.slice(electron_1.app.isPackaged ? 1 : 2);
    const fileArg = args.find((arg) => arg.endsWith(".pen"));
    const resolvedPath = fileArg ? resolveFilePath(fileArg) : undefined;
    return resolvedPath && fs.existsSync(resolvedPath) ? resolvedPath : undefined;
}
function resolveFilePath(filePath) {
    if (path.isAbsolute(filePath)) {
        return filePath;
    }
    return path.resolve(process.cwd(), filePath);
}
function isRunningFromReadOnlyVolume() {
    try {
        fs.accessSync(process.resourcesPath, fs.constants.W_OK);
    }
    catch (error) {
        return error.code === "EROFS";
    }
    return false;
}
