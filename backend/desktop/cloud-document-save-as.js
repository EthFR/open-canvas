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
exports.saveCloudDocumentCopy = saveCloudDocumentCopy;
const fs = __importStar(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const node_url_1 = require("node:url");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const constants_1 = require("./constants");
const file_io_1 = require("./file-io");
const file_storage_1 = require("./file-storage");
const logger_1 = require("./logger");
const save_document_as_1 = require("./save-document-as");
const utils_1 = require("./utils");
/**
 * Writes a local copy of a cloud document: the `.pen` at `targetURI` and every
 * file it uses in an asset folder next to it. The cloud document stays, so the
 * copy is a separate document with its own file token. Nothing is left behind
 * when the copy fails.
 */
async function saveCloudDocumentCopy(request) {
    const documentPath = (0, node_url_1.fileURLToPath)(request.targetURI);
    // NOTE: Don't allow saving into `~/.pencil/*`, as Save As elsewhere.
    if ((0, utils_1.isPathInside)(documentPath, constants_1.CONFIG_FOLDER)) {
        return shared_1.DocumentSaveResult.NotPermitted;
    }
    let assetFolder;
    try {
        assetFolder = await (0, save_document_as_1.createAssetFolder)(documentPath);
    }
    catch (e) {
        logger_1.logger.error(`Failed to create an asset folder next to ${request.targetURI}`, e);
        return reportedFailure(e);
    }
    let serialized;
    try {
        serialized = await request.serialize({
            fileURI: request.targetURI,
            userInitiated: true,
            newFileToken: true,
            dependencyMove: {
                assetFolderURI: (0, save_document_as_1.folderURI)(assetFolder),
                sourceWorkspaceURI: request.documentFolderURI,
                targetWorkspaceURI: (0, save_document_as_1.folderURI)(node_path_1.default.dirname(documentPath)),
            },
        });
    }
    catch (e) {
        logger_1.logger.error("Failed to serialize the cloud document for a copy", e);
        Sentry.captureException(e);
    }
    let result;
    if (serialized == null) {
        result = shared_1.DocumentSaveResult.DocumentUnreadable;
    }
    else {
        try {
            for (const dependency of serialized.movedDependencies) {
                const bytes = await readDependency(request, dependency.fromURI);
                if (bytes != null) {
                    await fs.promises.writeFile((0, node_url_1.fileURLToPath)(dependency.toURI), bytes, {
                        flag: "wx",
                    });
                }
            }
            for (const library of serialized.libraries) {
                await fs.promises.writeFile((0, node_url_1.fileURLToPath)(library.fileURI), library.content, { flag: "wx" });
            }
            await (0, file_io_1.writeFileAtomic)(documentPath, serialized.content);
            result = shared_1.DocumentSaveResult.Saved;
        }
        catch (e) {
            logger_1.logger.error(`Failed to save a copy to ${request.targetURI}`, e);
            result = reportedFailure(e);
        }
    }
    if (result === shared_1.DocumentSaveResult.Saved) {
        // NOTE: The document may use no files, so an empty asset folder goes.
        await (0, save_document_as_1.removeAssetFolderIfEmpty)(assetFolder);
    }
    else {
        try {
            await fs.promises.rm(assetFolder, { recursive: true, force: true });
        }
        catch (e) {
            logger_1.logger.error(`Failed to remove the folder ${assetFolder}`, e);
            Sentry.captureException(e);
        }
    }
    return result;
}
/** A file that doesn't exist was already a broken reference: it is skipped. */
async function readDependency(request, uri) {
    try {
        return await request.read(uri);
    }
    catch (e) {
        if (e instanceof shared_1.IPCError && e.code === shared_1.FileReadErrorCode.NotFound) {
            logger_1.logger.warn(`Skipping ${uri}, it does not exist`);
            return undefined;
        }
        throw e;
    }
}
function reportedFailure(e) {
    const failure = (0, file_storage_1.writeFailureResult)(e);
    if (failure === shared_1.DocumentSaveResult.WriteFailed) {
        Sentry.captureException(e);
    }
    return failure;
}
