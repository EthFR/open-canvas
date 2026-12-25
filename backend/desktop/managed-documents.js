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
exports.createManagedDocument = createManagedDocument;
exports.migrateLegacyManagedDocumentNames = migrateLegacyManagedDocumentNames;
exports.listManagedDocumentURIs = listManagedDocumentURIs;
exports.deleteManagedDocument = deleteManagedDocument;
const node_crypto_1 = require("node:crypto");
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const node_url_1 = require("node:url");
const shared_1 = require("@ha/shared");
const constants_1 = require("./constants");
const logger_1 = require("./logger");
const new_document_1 = require("./new-document");
const previews_1 = require("./previews");
const recent_files_1 = require("./recent-files");
const utils_1 = require("./utils");
const workspace_folders_1 = require("./workspace-folders");
async function createManagedDocument(templateFile, fileName = templateFile !== null && templateFile !== void 0 ? templateFile : shared_1.NEW_DOCUMENT_FILE_NAME) {
    const documentFolder = path.join(constants_1.DOCUMENTS_FOLDER, (0, node_crypto_1.randomUUID)());
    await fs.promises.mkdir(documentFolder, { recursive: true });
    const newFilePath = path.join(documentFolder, fileName);
    if (templateFile == null) {
        await fs.promises.writeFile(newFilePath, (0, new_document_1.emptyDocumentContent)());
    }
    else {
        await fs.promises.copyFile(path.join(constants_1.BUNDLED_DOCUMENTS_FOLDER, templateFile), newFilePath);
    }
    return (0, node_url_1.pathToFileURL)(newFilePath).href;
}
const LEGACY_MANAGED_FILE_NAME_PREFIX = "pencil-";
function isLegacyManagedFileName(fileName) {
    const lower = fileName.toLowerCase();
    return (lower.startsWith(LEGACY_MANAGED_FILE_NAME_PREFIX) && lower.endsWith(".pen"));
}
async function migrateLegacyManagedDocumentNames() {
    let folders;
    try {
        folders = await fs.promises.readdir(constants_1.DOCUMENTS_FOLDER, {
            withFileTypes: true,
        });
    }
    catch (e) {
        if (e.code === "ENOENT") {
            return;
        }
        throw e;
    }
    for (const folder of folders) {
        if (!folder.isDirectory()) {
            continue;
        }
        const folderPath = path.join(constants_1.DOCUMENTS_FOLDER, folder.name);
        const files = await fs.promises.readdir(folderPath, {
            withFileTypes: true,
        });
        const targetPath = path.join(folderPath, shared_1.NEW_DOCUMENT_FILE_NAME);
        if (files.some((file) => file.name === shared_1.NEW_DOCUMENT_FILE_NAME)) {
            continue;
        }
        const legacy = files.find((file) => file.isFile() && isLegacyManagedFileName(file.name));
        if (legacy == null) {
            continue;
        }
        const legacyPath = path.join(folderPath, legacy.name);
        await fs.promises.rename(legacyPath, targetPath);
        (0, recent_files_1.renameRecentDocument)((0, node_url_1.pathToFileURL)(legacyPath).href, (0, node_url_1.pathToFileURL)(targetPath).href);
    }
}
async function listManagedDocumentURIs() {
    let folders;
    try {
        folders = await fs.promises.readdir(constants_1.DOCUMENTS_FOLDER, {
            withFileTypes: true,
        });
    }
    catch (e) {
        if (e.code !== "ENOENT") {
            logger_1.logger.error("Failed to list managed documents", e);
        }
        return [];
    }
    const pending = [];
    for (const folder of folders) {
        if (folder.isDirectory()) {
            pending.push(readManagedDocumentFolder(path.join(constants_1.DOCUMENTS_FOLDER, folder.name)));
        }
    }
    const results = await Promise.all(pending);
    const uris = [];
    for (const uri of results) {
        if (uri != null) {
            uris.push(uri);
        }
    }
    return uris;
}
async function readManagedDocumentFolder(folderPath) {
    let files;
    try {
        files = await fs.promises.readdir(folderPath, { withFileTypes: true });
    }
    catch (e) {
        logger_1.logger.error(`Failed to list managed document ${folderPath}`, e);
        return;
    }
    for (const file of files) {
        if (file.isFile() && path.extname(file.name).toLowerCase() === ".pen") {
            return (0, node_url_1.pathToFileURL)(path.join(folderPath, file.name)).href;
        }
    }
    return;
}
async function deleteManagedDocument(fileURI) {
    if (!(0, utils_1.isManagedDocumentURI)(fileURI)) {
        throw new Error(`${fileURI} is not a managed document`);
    }
    await fs.promises.rm(path.dirname((0, node_url_1.fileURLToPath)(fileURI)), {
        recursive: true,
        force: true,
    });
    (0, recent_files_1.forgetDocuments)([fileURI]);
    (0, workspace_folders_1.chooseWorkspaceFolder)(fileURI, undefined);
    await (0, previews_1.deletePreview)(fileURI);
}
