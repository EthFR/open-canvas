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
exports.browserPageStateFileName = browserPageStateFileName;
exports.saveBrowserPageState = saveBrowserPageState;
exports.loadBrowserPageState = loadBrowserPageState;
const node_crypto_1 = require("node:crypto");
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const ipc_1 = require("@ha/ipc");
const constants_1 = require("./constants");
function browserPageStateFileName(key) {
    return `${(0, node_crypto_1.createHash)("sha256").update(key).digest("hex")}.page-state.json`;
}
function pageStateFilePath(documentURI, key) {
    return path.join((0, ipc_1.browserPreviewsDocumentDir)(constants_1.BROWSER_PREVIEWS_FOLDER, documentURI), browserPageStateFileName(key));
}
async function saveBrowserPageState(documentURI, key, src, entry) {
    const file = pageStateFilePath(documentURI, key);
    await fs.promises.mkdir(path.dirname(file), { recursive: true });
    const state = { src, entry };
    await fs.promises.writeFile(file, JSON.stringify(state));
}
async function loadBrowserPageState(documentURI, key, src) {
    try {
        const state = JSON.parse(await fs.promises.readFile(pageStateFilePath(documentURI, key), "utf8"));
        return state.src === src ? state.entry : undefined;
    }
    catch (_a) {
        return undefined;
    }
}
