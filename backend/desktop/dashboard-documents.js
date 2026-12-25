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
exports.listDashboardDocuments = listDashboardDocuments;
exports.getPreviewForURI = getPreviewForURI;
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const node_url_1 = require("node:url");
const shared_1 = require("@ha/shared");
const constants_1 = require("./constants");
const logger_1 = require("./logger");
const managed_documents_1 = require("./managed-documents");
const previews_1 = require("./previews");
const recent_files_1 = require("./recent-files");
const utils_1 = require("./utils");
async function listDashboardDocuments() {
    const documents = [];
    for (const bundled of shared_1.BUNDLED_DOCUMENTS) {
        documents.push({
            uri: `${shared_1.BUNDLED_URI_SCHEME}${bundled.fileName}`,
            kind: shared_1.DocumentKind.Bundled,
            name: bundled.title,
            preview: {
                kind: shared_1.DashboardPreviewKind.Artwork,
                imageName: bundled.thumbnail,
            },
        });
    }
    const uris = new Set();
    for (const uri of await (0, managed_documents_1.listManagedDocumentURIs)()) {
        uris.add(uri);
    }
    for (const uri of Object.keys((0, recent_files_1.getOpenedDocuments)())) {
        if (uri.startsWith("file:")) {
            uris.add(uri);
        }
    }
    const results = await Promise.all(Array.from(uris, readFileDocument));
    // Recents can be cleared while the file stats and previews are loading.
    const opened = (0, recent_files_1.getOpenedDocuments)();
    for (const document of results) {
        if (!document) {
            continue;
        }
        const lastOpenedAt = opened[document.uri];
        if (document.kind === shared_1.DocumentKind.File && lastOpenedAt === undefined) {
            continue;
        }
        document.timestamps.lastOpenedAt = lastOpenedAt;
        documents.push(document);
    }
    return documents;
}
async function readFileDocument(uri) {
    const kind = (0, utils_1.documentKindForURI)(uri);
    const filePath = (0, node_url_1.fileURLToPath)(uri);
    let stats;
    try {
        stats = await fs.promises.stat(filePath);
    }
    catch (e) {
        if (e.code !== "ENOENT") {
            logger_1.logger.error(`Failed to read ${filePath}`, e);
        }
        return;
    }
    let folderName;
    if (kind !== shared_1.DocumentKind.Managed) {
        const folder = path.basename(path.dirname(filePath));
        if (folder.length > 0) {
            folderName = folder;
        }
    }
    return {
        uri,
        kind,
        name: (0, shared_1.getDocumentDisplayName)(path.basename(filePath), kind),
        folderName,
        preview: await getPreviewForURI(uri),
        timestamps: {
            createdAt: stats.birthtimeMs || stats.ctimeMs,
            lastEditedAt: stats.mtimeMs,
        },
    };
}
async function getPreviewForURI(uri) {
    const previewPath = (0, previews_1.getPreviewPathForURI)(uri);
    try {
        const stats = await fs.promises.stat(previewPath);
        const fileName = path.basename(previewPath);
        return {
            kind: shared_1.DashboardPreviewKind.Snapshot,
            url: `${constants_1.APP_PROTOCOL}://${previews_1.PREVIEW_URL_HOST}/${fileName}?v=${stats.mtimeMs}`,
        };
    }
    catch (e) {
        if (e.code !== "ENOENT") {
            logger_1.logger.error(`Failed to read preview for ${uri}`, e);
        }
        return { kind: shared_1.DashboardPreviewKind.None };
    }
}
