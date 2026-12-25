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
exports.isLocalPage = isLocalPage;
exports.setupBrowserAdBlocking = setupBrowserAdBlocking;
const promises_1 = __importDefault(require("node:fs/promises"));
const node_net_1 = __importDefault(require("node:net"));
const node_path_1 = __importDefault(require("node:path"));
const node_worker_threads_1 = require("node:worker_threads");
const adblocker_electron_1 = require("@ghostery/adblocker-electron");
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = __importDefault(require("electron"));
const config_1 = require("./config");
const constants_1 = require("./constants");
const file_io_1 = require("./file-io");
const logger_1 = require("./logger");
// The library turns Electron's security warnings off for the whole app when
// it is imported.
delete process.env.ELECTRON_DISABLE_SECURITY_WARNINGS;
const ENGINE_MAX_AGE_MS = 24 * 60 * 60 * 1000;
let enabled = false;
let blocker;
let ready;
function enginePath() {
    return node_path_1.default.join(electron_1.default.app.getPath("userData"), "browser-adblock.bin");
}
const localAddresses = new node_net_1.default.BlockList();
localAddresses.addSubnet("10.0.0.0", 8);
localAddresses.addSubnet("127.0.0.0", 8);
localAddresses.addSubnet("169.254.0.0", 16);
localAddresses.addSubnet("172.16.0.0", 12);
localAddresses.addSubnet("192.168.0.0", 16);
localAddresses.addAddress("::1", "ipv6");
localAddresses.addSubnet("fc00::", 7, "ipv6");
localAddresses.addSubnet("fe80::", 10, "ipv6");
// Pages the user is building are never filtered.
function isLocalPage(url) {
    if (!url) {
        return false;
    }
    let parsed;
    try {
        parsed = new URL(url);
    }
    catch (_a) {
        return false;
    }
    if (parsed.protocol === "file:") {
        return true;
    }
    const host = parsed.hostname.replace(/^\[|\]$/g, "").toLowerCase();
    if (host === "localhost" ||
        host.endsWith(".localhost") ||
        host.endsWith(".local")) {
        return true;
    }
    const family = node_net_1.default.isIP(host);
    return (family !== 0 && localAddresses.check(host, family === 4 ? "ipv4" : "ipv6"));
}
function pageUrl(contents) {
    return contents && !contents.isDestroyed() ? contents.getURL() : "";
}
function isApplyConfig(script) {
    return script.includes("(function proxyApplyConfig(");
}
function exemptLocalPages(target) {
    const { onBeforeRequest, onHeadersReceived, onInjectCosmeticFilters } = target;
    target.onBeforeRequest = (details, callback) => {
        if (isLocalPage(pageUrl(details.webContents))) {
            callback({});
            return;
        }
        onBeforeRequest(details, callback);
    };
    target.onHeadersReceived = (details, callback) => {
        if (isLocalPage(pageUrl(details.webContents) || details.url)) {
            callback({});
            return;
        }
        onHeadersReceived(details, callback);
    };
    target.onInjectCosmeticFilters = async (event, url, message) => {
        const { sender } = event;
        if (isLocalPage(pageUrl(sender) || url)) {
            return;
        }
        // The library runs each scriptlet as its own script, and every one
        // redeclares shared helpers at the top level, resetting their state. One
        // script per page declares each helper once, as uBlock Origin does.
        const scripts = new Set();
        const collector = {
            insertCSS: (css, options) => sender.insertCSS(css, options),
            executeJavaScript: async (code) => {
                scripts.add(code);
            },
        };
        await onInjectCosmeticFilters({
            frameId: event.frameId,
            processId: event.processId,
            sender: collector,
        }, url, message);
        if (scripts.size === 0 || sender.isDestroyed()) {
            return;
        }
        // proxy-apply-config must run before the first scriptlet that wraps a
        // function, or its options come too late. On x.com it turns off wrapping
        // Function.prototype.toString, which the site's tamper check would
        // otherwise turn into a prototype cycle.
        const ordered = [...scripts].sort((a, b) => Number(isApplyConfig(b)) - Number(isApplyConfig(a)));
        sender.executeJavaScript(ordered.join("\n;\n"), true).catch((error) => {
            logger_1.logger.debug(`[adblock] Scriptlets failed on ${url}: ${error}`);
        });
    };
}
function setBlocking(isOn) {
    if (!blocker) {
        return;
    }
    const session = electron_1.default.session.fromPartition(constants_1.BROWSER_PARTITION);
    if (isOn === blocker.isBlockingEnabled(session)) {
        return;
    }
    if (isOn) {
        blocker.enableBlockingInSession(session);
    }
    else {
        blocker.disableBlockingInSession(session);
    }
}
function use(bytes) {
    const next = adblocker_electron_1.ElectronBlocker.deserialize(bytes);
    exemptLocalPages(next);
    setBlocking(false);
    blocker = next;
    setBlocking(enabled);
}
const fetchFilters = async (url) => {
    const response = await electron_1.default.net.fetch(url);
    if (!response.ok) {
        throw new Error(`Filter list request failed with ${response.status}`);
    }
    return response;
};
async function buildEngine() {
    const [lists, resources] = await Promise.all([
        (0, adblocker_electron_1.fetchLists)(fetchFilters, adblocker_electron_1.fullLists),
        (0, adblocker_electron_1.fetchResources)(fetchFilters),
    ]);
    return new Promise((resolve, reject) => {
        const worker = new node_worker_threads_1.Worker(node_path_1.default.join(__dirname, "browser-adblock-worker.js"), { workerData: { lists, resources } });
        worker.once("message", (buffer) => resolve(new Uint8Array(buffer)));
        worker.once("error", reject);
        worker.once("exit", (code) => {
            reject(new Error(`Filter list worker exited with code ${code}`));
        });
    });
}
async function readCachedEngine() {
    try {
        const file = enginePath();
        const [bytes, stat] = await Promise.all([promises_1.default.readFile(file), promises_1.default.stat(file)]);
        return {
            bytes,
            needsUpdate: Date.now() - stat.mtimeMs >= ENGINE_MAX_AGE_MS,
        };
    }
    catch (_a) {
        return undefined;
    }
}
// Resolves once filters are in use. Stale filters are in use while newer ones
// are fetched.
async function load() {
    let needsUpdate = true;
    const cached = await readCachedEngine();
    if (cached) {
        try {
            use(cached.bytes);
            needsUpdate = cached.needsUpdate;
        }
        catch (error) {
            // An engine written by another version of the library.
            logger_1.logger.info(`[adblock] Discarding the cached filters: ${error}`);
        }
    }
    if (!needsUpdate) {
        return;
    }
    const update = buildEngine()
        .then(async (bytes) => {
        use(bytes);
        await (0, file_io_1.writeFileAtomic)(enginePath(), bytes);
    })
        .catch((error) => {
        // Usually offline. The cached filters stay in use until the next launch.
        logger_1.logger.warn(`[adblock] Failed to update the filters: ${error}`);
    });
    if (!blocker) {
        await update;
    }
}
function setEnabled(next) {
    enabled = next;
    setBlocking(next);
    if (!next) {
        return Promise.resolve();
    }
    ready !== null && ready !== void 0 ? ready : (ready = load()
        .catch((error) => {
        logger_1.logger.error("[adblock] Failed to start", error);
        Sentry.captureException(error);
    })
        .then(() => {
        if (!blocker) {
            // Nothing loaded, so the next attempt starts over.
            ready = undefined;
        }
    }));
    return ready;
}
let didStart = false;
function setupBrowserAdBlocking(ipc) {
    if (!didStart) {
        didStart = true;
        void setEnabled(config_1.desktopConfig.get("browserAdBlocking"));
    }
    ipc.handle("browser-get-ad-blocking", async () => config_1.desktopConfig.get("browserAdBlocking"));
    ipc.handle("browser-set-ad-blocking", async (enabled) => {
        if (config_1.desktopConfig.get("browserAdBlocking") !== enabled) {
            config_1.desktopConfig.set("browserAdBlocking", enabled);
        }
        await setEnabled(enabled);
    });
}
