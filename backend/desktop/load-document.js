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
exports.loadDocument = loadDocument;
const fs = __importStar(require("node:fs"));
const shared_1 = require("@ha/shared");
const file_storage_1 = require("./file-storage");
const logger_1 = require("./logger");
const utils_1 = require("./utils");
async function loadDocument(fileURI) {
    const fileToRead = (0, utils_1.getFilePathForURI)(fileURI);
    const kind = (0, utils_1.documentKindForURI)(fileURI);
    const fileHandle = await fs.promises.open(fileToRead, "r");
    let fileContent;
    let fileModifiedAt;
    try {
        fileContent = await fileHandle.readFile("utf8");
        fileModifiedAt = (await fileHandle.stat()).mtime;
    }
    finally {
        await fileHandle.close();
    }
    let content = fileContent;
    let source = shared_1.DocumentSource.File;
    if (kind !== shared_1.DocumentKind.Bundled) {
        try {
            const backupPath = (0, file_storage_1.backupPathFor)(fileURI);
            let backupStat;
            try {
                backupStat = await fs.promises.stat(backupPath);
            }
            catch (_a) { }
            if (backupStat) {
                if (fileModifiedAt >= backupStat.mtime) {
                    // NOTE(sedivy): The file already holds newer content than the backup.
                    await fs.promises.unlink(backupPath);
                }
                else {
                    const backupContent = await fs.promises.readFile(backupPath, "utf8");
                    if (backupContent === fileContent) {
                        await fs.promises.unlink(backupPath);
                    }
                    else {
                        content = backupContent;
                        source = shared_1.DocumentSource.RecoveredBackup;
                        // NOTE(sedivy): Managed documents normally auto-save into the
                        // main file, but the system used to auto-save them into the backup
                        // file, so legacy documents are still left behind in the backup
                        // folder. Move them over to the main file so they load like any
                        // other document instead of a recovery.
                        if (kind === shared_1.DocumentKind.Managed) {
                            await fs.promises.rename(backupPath, fileToRead);
                            source = shared_1.DocumentSource.File;
                        }
                    }
                }
            }
        }
        catch (e) {
            logger_1.logger.error(`Failed to recover backup for ${fileURI}`, e);
        }
    }
    return { fileURI, kind, source, content };
}
