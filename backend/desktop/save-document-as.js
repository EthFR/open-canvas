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
exports.saveDocumentAs = saveDocumentAs;
exports.createAssetFolder = createAssetFolder;
exports.folderURI = folderURI;
exports.removeAssetFolderIfEmpty = removeAssetFolderIfEmpty;
const fs = __importStar(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const node_url_1 = require("node:url");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const constants_1 = require("./constants");
const file_io_1 = require("./file-io");
const file_storage_1 = require("./file-storage");
const logger_1 = require("./logger");
const utils_1 = require("./utils");
async function saveDocumentAs(request) {
    const documentPath = (0, node_url_1.fileURLToPath)(request.targetURI);
    // NOTE(sedivy): Don't allow saving into `~/.pencil/*`.
    if ((0, utils_1.isPathInside)(documentPath, constants_1.CONFIG_FOLDER)) {
        return shared_1.DocumentSaveResult.NotPermitted;
    }
    let newFileToken;
    switch (request.documentKind) {
        case shared_1.DocumentKind.Managed: {
            // NOTE(sedivy): The draft is deleted once this save lands, so the
            // document keeps the identity it already has.
            newFileToken = false;
            break;
        }
        case shared_1.DocumentKind.File:
        case shared_1.DocumentKind.Bundled: {
            // NOTE(sedivy): The original stays where it is, so the new file is a
            // separate document and needs its own identity.
            newFileToken = true;
            break;
        }
        default: {
            const missing = request.documentKind;
            throw new Error(`Unhandled document kind: ${missing}`);
        }
    }
    let assetFolder;
    let dependencyMove;
    // NOTE(sedivy): When saving to a different workspace we need to create a
    // unique assets folder next to the file and copy all dependencies into it.
    if (request.targetWorkspacePath !== request.sourceWorkspacePath) {
        // NOTE(sedivy): The asset folder is claimed before serializing so we can
        // serialize the document and rewrite the moved references together.
        try {
            assetFolder = await createAssetFolder(documentPath);
        }
        catch (e) {
            logger_1.logger.error(`Failed to create an asset folder next to ${request.targetURI}`, e);
            const failure = (0, file_storage_1.writeFailureResult)(e);
            if (failure === shared_1.DocumentSaveResult.WriteFailed) {
                Sentry.captureException(e);
            }
            return failure;
        }
        dependencyMove = {
            assetFolderURI: folderURI(assetFolder),
            sourceWorkspaceURI: folderURI(request.sourceWorkspacePath),
            targetWorkspaceURI: folderURI(request.targetWorkspacePath),
        };
    }
    let serialized;
    try {
        serialized = await request.serialize({
            fileURI: request.targetURI,
            userInitiated: true,
            newFileToken,
            dependencyMove,
        });
    }
    catch (e) {
        logger_1.logger.error("Failed to serialize the document for a save", e);
        Sentry.captureException(e);
    }
    let result;
    if (serialized != null) {
        try {
            for (const dependency of serialized.movedDependencies) {
                const sourcePath = (0, node_url_1.fileURLToPath)(dependency.fromURI);
                let sourceIsFile = false;
                try {
                    sourceIsFile = (await fs.promises.stat(sourcePath)).isFile();
                }
                catch (e) {
                    const code = e.code;
                    if (code !== "ENOENT" && code !== "ENOTDIR") {
                        throw e;
                    }
                }
                // NOTE(sedivy): A source that is missing or not a file was already a
                // broken reference.
                if (sourceIsFile) {
                    await fs.promises.copyFile(sourcePath, (0, node_url_1.fileURLToPath)(dependency.toURI), fs.constants.COPYFILE_EXCL | fs.constants.COPYFILE_FICLONE);
                }
                else {
                    logger_1.logger.warn(`Skipping ${dependency.fromURI}, it is not a file`);
                }
            }
            for (const library of serialized.libraries) {
                await fs.promises.writeFile((0, node_url_1.fileURLToPath)(library.fileURI), library.content, { flag: "wx" });
            }
            await (0, file_io_1.writeFileAtomic)(documentPath, serialized.content);
            result = shared_1.DocumentSaveResult.Saved;
        }
        catch (e) {
            logger_1.logger.error(`Failed to save the document to ${request.targetURI}`, e);
            result = (0, file_storage_1.writeFailureResult)(e);
            if (result === shared_1.DocumentSaveResult.WriteFailed) {
                Sentry.captureException(e);
            }
        }
    }
    else {
        result = shared_1.DocumentSaveResult.DocumentUnreadable;
    }
    if (assetFolder != null) {
        switch (result) {
            case shared_1.DocumentSaveResult.Saved: {
                // NOTE(sedivy): The document may not use any assets, so remove the
                // new claimed asset folder if we didn't put anything inside.
                await removeAssetFolderIfEmpty(assetFolder);
                break;
            }
            case shared_1.DocumentSaveResult.NothingToSave:
            case shared_1.DocumentSaveResult.Cancelled:
            case shared_1.DocumentSaveResult.DiskFull:
            case shared_1.DocumentSaveResult.NotPermitted:
            case shared_1.DocumentSaveResult.ReadOnlyDisk:
            case shared_1.DocumentSaveResult.FolderMissing:
            case shared_1.DocumentSaveResult.FileInUse:
            case shared_1.DocumentSaveResult.DocumentUnreadable:
            case shared_1.DocumentSaveResult.WriteFailed: {
                // NOTE(sedivy): The document was not saved. A failed save leaves
                // nothing behind, so the asset folder goes together with every
                // dependency already copied into it.
                try {
                    await fs.promises.rm(assetFolder, { recursive: true, force: true });
                }
                catch (e) {
                    logger_1.logger.error(`Failed to remove the folder ${assetFolder}`, e);
                    Sentry.captureException(e);
                }
                break;
            }
            default: {
                const missing = result;
                logger_1.logger.error(`Unhandled save result: ${missing}`);
                break;
            }
        }
    }
    return result;
}
async function createAssetFolder(documentPath) {
    const name = node_path_1.default.basename(documentPath, node_path_1.default.extname(documentPath));
    const basePath = node_path_1.default.join(node_path_1.default.dirname(documentPath), `${name}-assets`);
    let candidate = basePath;
    let assetFolder;
    for (let counter = 2; assetFolder == null && counter <= 100; counter++) {
        try {
            await fs.promises.mkdir(candidate);
            assetFolder = candidate;
        }
        catch (e) {
            if (e.code !== "EEXIST") {
                throw e;
            }
            candidate = `${basePath}-${counter}`;
        }
    }
    if (assetFolder == null) {
        throw new Error(`No free asset folder name next to ${basePath}`);
    }
    return assetFolder;
}
function folderURI(folderPath) {
    let href = (0, node_url_1.pathToFileURL)(folderPath).href;
    if (!href.endsWith("/")) {
        href = `${href}/`;
    }
    return href;
}
async function removeAssetFolderIfEmpty(assetFolder) {
    try {
        // NOTE(sedivy): this rmdir only removes an empty folder. A folder with files
        // in it fails with ENOTEMPTY, which is handled below.
        await fs.promises.rmdir(assetFolder);
    }
    catch (e) {
        const code = e.code;
        switch (code) {
            case "ENOTEMPTY":
            case "EEXIST": {
                break;
            }
            default: {
                logger_1.logger.error(`Failed to remove the empty folder ${assetFolder}`, e);
                Sentry.captureException(e);
                break;
            }
        }
    }
}
