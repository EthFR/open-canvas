"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
var _a, _b;
Object.defineProperty(exports, "__esModule", { value: true });
exports.BLOB_STORAGE_URL = exports.GOODIES_FOLDER = exports.BUNDLED_DOCUMENTS_FOLDER = exports.BROWSER_PREVIEWS_FOLDER = exports.DOCUMENTS_FOLDER = exports.CLOUD_COPIES_FOLDER = exports.CLOUD_DOCUMENTS_FOLDER = exports.BACKEND_HOSTNAME = exports.WEB_HOSTNAME = exports.CONFIG_FOLDER = exports.BROWSER_PARTITION = exports.IS_MAC = exports.APP_FOLDER_PATH = exports.WS_PORT = exports.EDITOR_PORT = exports.TRANSFER_BUFFER_URL_HOST = exports.APP_PROTOCOL = exports.IS_DEV = void 0;
const node_os_1 = __importDefault(require("node:os"));
const node_path_1 = __importDefault(require("node:path"));
const electron_1 = require("electron");
exports.IS_DEV = process.env.NODE_ENV === "development";
exports.APP_PROTOCOL = "pencil";
exports.TRANSFER_BUFFER_URL_HOST = "transfer-buffer";
exports.EDITOR_PORT = process.env.EDITOR_PORT || "3000";
exports.WS_PORT = process.env.WS_PORT
    ? Number.parseInt(process.env.WS_PORT, 10)
    : undefined;
exports.APP_FOLDER_PATH = electron_1.app.isPackaged
    ? node_path_1.default.resolve(__dirname, "..", "..", "app.asar.unpacked")
    : node_path_1.default.resolve(__dirname, "..");
exports.IS_MAC = process.platform === "darwin";
// The webview session the Browser sidebar and browser nodes share; matches
// BROWSER_PARTITION in lib/editor.
exports.BROWSER_PARTITION = "persist:pencil-browser-view";
exports.CONFIG_FOLDER = node_path_1.default.join(node_os_1.default.homedir(), ".pencil");
/**
 * Web origin in document URIs. Must match the editor's `VITE_WEB_HOSTNAME`,
 * or the editor won't recognize a cloud document.
 */
exports.WEB_HOSTNAME = (_a = process.env.PENCIL_WEB_HOSTNAME) !== null && _a !== void 0 ? _a : "https://pen.dev";
// The web host redirects to www.pen.dev, which strips Authorization.
exports.BACKEND_HOSTNAME = (_b = process.env.PENCIL_API_HOSTNAME) !== null && _b !== void 0 ? _b : "https://api.pen.dev";
exports.CLOUD_DOCUMENTS_FOLDER = node_path_1.default.join(exports.CONFIG_FOLDER, "cloud");
// Where a local document is staged while Save to Cloud uploads it.
exports.CLOUD_COPIES_FOLDER = node_path_1.default.join(exports.CONFIG_FOLDER, "cloud-copies");
exports.DOCUMENTS_FOLDER = node_path_1.default.join(exports.CONFIG_FOLDER, "documents");
exports.BROWSER_PREVIEWS_FOLDER = node_path_1.default.join(exports.CONFIG_FOLDER, "browser-previews");
exports.BUNDLED_DOCUMENTS_FOLDER = node_path_1.default.join(electron_1.app.getAppPath(), "out", "data");
exports.GOODIES_FOLDER = node_path_1.default.join(electron_1.app.getAppPath(), "out", "goodies");
exports.BLOB_STORAGE_URL = "https://hctfc8iexhqk0x3o.public.blob.vercel-storage.com";
// Set by desktop/build.mjs. Rebuilt apps skip Pen's crash reporting and updates.
exports.IS_RECOVERED_BUILD = require("../package.json").recoveredBuild === true;
