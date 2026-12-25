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
exports.readDesktopTabs = readDesktopTabs;
exports.saveDesktopTabs = saveDesktopTabs;
exports.flushDesktopTabs = flushDesktopTabs;
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const zod_1 = require("zod");
const file_io_1 = require("./file-io");
const logger_1 = require("./logger");
const DESKTOP_TABS_PATH = path.join(electron_1.app.getPath("userData"), "desktop-tabs.json");
const desktopTabsSchema = zod_1.z.object({
    uris: zod_1.z.array(zod_1.z.string()).catch([]),
    active: zod_1.z.string().optional().catch(undefined),
    tabData: zod_1.z
        .record(zod_1.z.string(), zod_1.z.object({
        conversationId: zod_1.z.string().optional().catch(undefined),
        browserUrl: zod_1.z.string().optional().catch(undefined),
        accountEmail: zod_1.z.string().optional().catch(undefined),
    }))
        .catch({}),
});
// Read once at startup, before the window has tabs.
function readDesktopTabs() {
    let content;
    try {
        content = fs.readFileSync(DESKTOP_TABS_PATH, "utf8");
    }
    catch (e) {
        if (e.code !== "ENOENT") {
            logger_1.logger.error("Failed to read the desktop tabs", e);
            Sentry.captureException(e);
        }
        return { uris: [], tabData: {} };
    }
    try {
        // Some Windows editors save the file with a BOM.
        const { uris, active, tabData } = desktopTabsSchema.parse(JSON.parse(content.replace(/^\uFEFF/, "")));
        return {
            uris,
            active: active != null && uris.includes(active) ? active : undefined,
            tabData: Object.fromEntries(Object.entries(tabData).filter(([uri]) => uris.includes(uri))),
        };
    }
    catch (e) {
        logger_1.logger.error("Discarding malformed desktop tabs", e);
        Sentry.captureException(e);
        return { uris: [], tabData: {} };
    }
}
let lastSaved;
let pendingSave = Promise.resolve();
function saveDesktopTabs(tabs) {
    const content = JSON.stringify(tabs);
    if (content === lastSaved) {
        return;
    }
    lastSaved = content;
    pendingSave = pendingSave
        .then(() => (0, file_io_1.writeFileAtomic)(DESKTOP_TABS_PATH, content))
        .catch((e) => {
        if (lastSaved === content) {
            lastSaved = undefined;
        }
        logger_1.logger.error("Failed to save the desktop tabs", e);
        Sentry.captureException(e);
    });
}
function flushDesktopTabs() {
    return pendingSave;
}
