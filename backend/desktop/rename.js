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
exports.renameDocument = renameDocument;
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const node_url_1 = require("node:url");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const file_io_1 = require("./file-io");
const file_storage_1 = require("./file-storage");
const logger_1 = require("./logger");
const previews_1 = require("./previews");
const recent_files_1 = require("./recent-files");
const utils_1 = require("./utils");
const workspace_folders_1 = require("./workspace-folders");
async function renameDocument(uri, name, openDocument) {
    const kind = (0, utils_1.documentKindForURI)(uri);
    switch (kind) {
        case shared_1.DocumentKind.File:
        case shared_1.DocumentKind.Managed: {
            break;
        }
        case shared_1.DocumentKind.Bundled: {
            throw new Error("Only files on disk can be renamed");
        }
        default: {
            const missing = kind;
            throw new Error(`Unhandled document kind: ${missing}`);
        }
    }
    // NOTE(sedivy): The name is joined onto the document's folder, so anything
    // but a plain file name would move the document somewhere else.
    if (!(0, shared_1.isValidDocumentFileName)(name, process.platform === "win32")) {
        throw new Error(`"${name}" is not a valid file name`);
    }
    const currentPath = (0, utils_1.getFilePathForURI)(uri);
    const targetPath = path.join(path.dirname(currentPath), name);
    if (targetPath === currentPath) {
        throw new Error(`The file is already named "${name}"`);
    }
    let target;
    try {
        target = await fs.promises.stat(targetPath, { bigint: true });
    }
    catch (e) {
        if (e.code !== "ENOENT") {
            throw e;
        }
    }
    // NOTE: On a case-insensitive filesystem a case-only rename resolves to the
    // same entry, which isn't a collision.
    if (target != null) {
        const current = await fs.promises.stat(currentPath, { bigint: true });
        if (target.dev !== current.dev || target.ino !== current.ino) {
            throw new Error(`"${name}" already exists`);
        }
    }
    if (openDocument != null) {
        // NOTE(sedivy): The renamed document reopens from its file, so every
        // unsaved change has to be in the file. That includes changes recovered
        // from a backup. Renaming the document keeps what is on screen.
        if (openDocument.isDirty) {
            const saveResult = await openDocument.saveTo(uri);
            if (saveResult !== shared_1.DocumentSaveResult.Saved) {
                throw new Error(`${(0, shared_1.describeSaveFailure)(saveResult)} The file wasn't renamed.`);
            }
        }
        openDocument.suspendSerialization();
        await openDocument.writesSettled();
    }
    const targetURI = (0, node_url_1.pathToFileURL)(targetPath).href;
    const targetBackupPath = (0, file_storage_1.backupPathFor)(targetURI);
    try {
        // NOTE(sedivy): A backup under the new name belongs to a file that is
        // gone. Left there it would load as this document's recovered content.
        await fs.promises.rm(targetBackupPath, { force: true });
        await (0, file_io_1.renameWithRetry)(currentPath, targetPath);
    }
    catch (e) {
        openDocument === null || openDocument === void 0 ? void 0 : openDocument.resumeSerialization();
        logger_1.logger.error(`Failed to rename ${uri} to ${name}`, e);
        Sentry.captureException(e);
        throw new Error(`${(0, shared_1.describeSaveFailure)((0, file_storage_1.writeFailureResult)(e))} The file wasn't renamed.`);
    }
    if (openDocument != null) {
        // NOTE(sedivy): The open document still points at the old name. Close it
        // so the window going away can't write the file or its backup back there.
        await openDocument.close();
    }
    else {
        // NOTE(sedivy): Nothing saved a file that isn't open, so a backup from a
        // crash still holds the user's unsaved changes and follows the file.
        try {
            await (0, file_io_1.renameWithRetry)((0, file_storage_1.backupPathFor)(uri), targetBackupPath);
        }
        catch (e) {
            if (e.code !== "ENOENT") {
                logger_1.logger.error(`Failed to move the backup of ${uri}`, e);
                Sentry.captureException(e);
            }
        }
    }
    (0, recent_files_1.renameRecentDocument)(uri, targetURI);
    (0, workspace_folders_1.moveChosenWorkspaceFolder)(uri, targetURI);
    await (0, previews_1.movePreview)(uri, targetURI);
    return targetURI;
}
