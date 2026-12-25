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
exports.UNKNOWN_OPENED_AT = void 0;
exports.getOpenedDocuments = getOpenedDocuments;
exports.saveOpenedDocuments = saveOpenedDocuments;
exports.getExistingRecentDocuments = getExistingRecentDocuments;
exports.recordDocumentOpened = recordDocumentOpened;
exports.forgetDocuments = forgetDocuments;
exports.renameRecentDocument = renameRecentDocument;
exports.clearRecentDocuments = clearRecentDocuments;
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const node_url_1 = require("node:url");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const file_io_1 = require("./file-io");
const logger_1 = require("./logger");
const menu_1 = require("./menu");
const MAX_TRACKED_DOCUMENTS = 200;
exports.UNKNOWN_OPENED_AT = 0;
const RECENT_DOCUMENTS_PATH = path.join(electron_1.app.getPath("userData"), "recent-documents.json");
let openedDocuments;
function getOpenedDocuments() {
    if (openedDocuments == null) {
        openedDocuments = loadOpenedDocuments();
    }
    return openedDocuments;
}
function loadOpenedDocuments() {
    let content;
    try {
        content = fs.readFileSync(RECENT_DOCUMENTS_PATH, "utf8");
    }
    catch (e) {
        if (e.code !== "ENOENT") {
            logger_1.logger.error("Failed to read the recent documents", e);
            Sentry.captureException(e);
        }
        return {};
    }
    let parsed;
    try {
        parsed = JSON.parse(content);
    }
    catch (e) {
        logger_1.logger.error("Discarding malformed recent documents", e);
        Sentry.captureException(e);
        return {};
    }
    const file = parsed;
    if (file == null || !Array.isArray(file.documents)) {
        logger_1.logger.error("Discarding recent documents without a documents array");
        return {};
    }
    const documents = {};
    for (const entry of file.documents) {
        if (typeof (entry === null || entry === void 0 ? void 0 : entry.uri) === "string" && typeof entry.openedAt === "number") {
            documents[entry.uri] = entry.openedAt;
        }
    }
    return documents;
}
let pendingSave = Promise.resolve();
function saveOpenedDocuments() {
    const opened = getOpenedDocuments();
    const file = { documents: [] };
    for (const uri of Object.keys(opened)) {
        file.documents.push({ uri, openedAt: opened[uri] });
    }
    file.documents.sort((a, b) => b.openedAt - a.openedAt);
    const content = JSON.stringify(file, null, 2);
    pendingSave = pendingSave
        .then(() => (0, file_io_1.writeFileAtomic)(RECENT_DOCUMENTS_PATH, content))
        .catch((e) => {
        logger_1.logger.error("Failed to save the recent documents", e);
        Sentry.captureException(e);
    });
}
function getExistingRecentDocuments(limit) {
    const opened = getOpenedDocuments();
    const uris = Object.keys(opened);
    uris.sort((a, b) => opened[b] - opened[a]);
    const existing = [];
    for (const uri of uris) {
        if (existing.length >= limit) {
            break;
        }
        if (uri.startsWith("file:") && fs.existsSync((0, node_url_1.fileURLToPath)(uri))) {
            existing.push({ uri, openedAt: opened[uri] });
        }
    }
    return existing;
}
function recordDocumentOpened(fileURI) {
    // OpenCanvas keeps cloud opens on the server for the signed-in account.
    if ((0, shared_1.isBundledDocumentURI)(fileURI) || !fileURI.startsWith("file:")) {
        return;
    }
    const opened = getOpenedDocuments();
    opened[fileURI] = Date.now();
    const uris = Object.keys(opened);
    if (uris.length > MAX_TRACKED_DOCUMENTS) {
        uris.sort((a, b) => opened[b] - opened[a]);
        for (let i = MAX_TRACKED_DOCUMENTS; i < uris.length; i++) {
            delete opened[uris[i]];
        }
    }
    saveOpenedDocuments();
    (0, menu_1.refreshApplicationMenu)();
}
function forgetDocuments(fileURIs) {
    const opened = getOpenedDocuments();
    let changed = false;
    for (const uri of fileURIs) {
        if (opened[uri] != null) {
            delete opened[uri];
            changed = true;
        }
    }
    if (!changed) {
        return;
    }
    saveOpenedDocuments();
    (0, menu_1.refreshApplicationMenu)();
}
function renameRecentDocument(fromURI, toURI) {
    const opened = getOpenedDocuments();
    const openedAt = opened[fromURI];
    if (openedAt == null) {
        return;
    }
    delete opened[fromURI];
    opened[toURI] = openedAt;
    saveOpenedDocuments();
    (0, menu_1.refreshApplicationMenu)();
}
function clearRecentDocuments() {
    openedDocuments = {};
    saveOpenedDocuments();
    (0, menu_1.refreshApplicationMenu)();
}
