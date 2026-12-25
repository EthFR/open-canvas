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
exports.BROWSER_PREVIEWS_MAX_AGE_MS = void 0;
exports.syncBrowserPreviews = syncBrowserPreviews;
exports.pruneBrowserPreviews = pruneBrowserPreviews;
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const ipc_1 = require("@ha/ipc");
const browser_page_states_1 = require("./browser-page-states");
exports.BROWSER_PREVIEWS_MAX_AGE_MS = 30 * 24 * 60 * 60 * 1000;
async function syncBrowserPreviews(root, documentURI, keepNodePaths, before) {
    const dir = (0, ipc_1.browserPreviewsDocumentDir)(root, documentURI);
    await fs.promises.mkdir(dir, { recursive: true });
    const now = new Date();
    await fs.promises.utimes(dir, now, now);
    const keep = new Set(keepNodePaths.flatMap((nodePath) => [
        (0, ipc_1.browserPreviewFileName)(nodePath),
        (0, browser_page_states_1.browserPageStateFileName)(nodePath),
    ]));
    for (const entry of await fs.promises.readdir(dir)) {
        if (keep.has(entry)) {
            continue;
        }
        const file = path.join(dir, entry);
        const stats = await fs.promises.stat(file).catch(() => { });
        if (stats && stats.mtimeMs < before) {
            await fs.promises.rm(file, { recursive: true, force: true });
        }
    }
}
async function pruneBrowserPreviews(root, maxAgeMs = exports.BROWSER_PREVIEWS_MAX_AGE_MS) {
    let entries;
    try {
        entries = await fs.promises.readdir(root, { withFileTypes: true });
    }
    catch (error) {
        if (error.code === "ENOENT") {
            return;
        }
        throw error;
    }
    const cutoff = Date.now() - maxAgeMs;
    for (const entry of entries) {
        if (!entry.isDirectory()) {
            continue;
        }
        const dir = path.join(root, entry.name);
        const stats = await fs.promises.stat(dir);
        if (stats.mtimeMs < cutoff) {
            await fs.promises.rm(dir, { recursive: true, force: true });
        }
    }
}
