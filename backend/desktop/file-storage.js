"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.FileStorage = exports.BACKUP_FOLDER = void 0;
exports.backupPathFor = backupPathFor;
exports.writeFailureResult = writeFailureResult;
exports.openFailureMessage = openFailureMessage;
const node_crypto_1 = __importDefault(require("node:crypto"));
const node_fs_1 = __importDefault(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const node_url_1 = require("node:url");
const i18n_1 = require("@ha/i18n");
const shared_1 = require("@ha/shared");
const constants_1 = require("./constants");
const file_io_1 = require("./file-io");
const logger_1 = require("./logger");
exports.BACKUP_FOLDER = node_path_1.default.join(constants_1.CONFIG_FOLDER, "backup");
function backupPathFor(fileURI) {
    return node_path_1.default.join(exports.BACKUP_FOLDER, node_crypto_1.default.hash("sha1", fileURI));
}
class FileStorage {
    constructor(loaded) {
        this.kind = loaded.kind;
        this.source = loaded.source;
        this.backupPath = backupPathFor(loaded.fileURI);
    }
    async write(fileURI, content) {
        const filePath = (0, node_url_1.fileURLToPath)(fileURI);
        try {
            await (0, file_io_1.writeFileAtomic)(filePath, content);
            return shared_1.DocumentSaveResult.Saved;
        }
        catch (e) {
            return writeFailureResult(e);
        }
    }
    async writeBackup(content) {
        try {
            await node_fs_1.default.promises.mkdir(exports.BACKUP_FOLDER, { recursive: true });
            return await this.write((0, node_url_1.pathToFileURL)(this.backupPath).href, content);
        }
        catch (e) {
            logger_1.logger.error(`Failed to write backup ${this.backupPath}`, e);
            return writeFailureResult(e);
        }
    }
    async deleteBackup() {
        try {
            await node_fs_1.default.promises.rm(this.backupPath, {
                force: true,
                recursive: true,
                maxRetries: 3,
                retryDelay: 100,
            });
        }
        catch (e) {
            logger_1.logger.error(`Failed to remove backup ${this.backupPath}`, e);
        }
    }
    async readAsset(_path) {
        return undefined;
    }
    async writeAsset(_path, _data) { }
    async hasAsset(_path) {
        return false;
    }
    async load() {
        throw new Error("not implemented");
    }
}
exports.FileStorage = FileStorage;
function writeFailureResult(error) {
    const code = error === null || error === void 0 ? void 0 : error.code;
    switch (code) {
        case "ENOSPC": {
            return shared_1.DocumentSaveResult.DiskFull;
        }
        case "EACCES":
        case "EPERM": {
            return shared_1.DocumentSaveResult.NotPermitted;
        }
        case "EROFS": {
            return shared_1.DocumentSaveResult.ReadOnlyDisk;
        }
        case "ENOENT": {
            return shared_1.DocumentSaveResult.FolderMissing;
        }
        case "EBUSY": {
            return shared_1.DocumentSaveResult.FileInUse;
        }
        default: {
            return shared_1.DocumentSaveResult.WriteFailed;
        }
    }
}
function openFailureMessage(error, filePath) {
    const code = error === null || error === void 0 ? void 0 : error.code;
    const intl = (0, i18n_1.getIntl)();
    switch (code) {
        case "ENOENT": {
            return intl.formatMessage({
                id: "desktop.openFailure.missing",
                defaultMessage: "There is no file at {path}. It may have been moved, renamed, or deleted.",
            }, { path: filePath });
        }
        case "EACCES":
        case "EPERM": {
            return intl.formatMessage({
                id: "desktop.openFailure.notPermitted",
                defaultMessage: "OpenCanvas doesn't have permission to read {path}.",
            }, { path: filePath });
        }
        case "EISDIR": {
            return intl.formatMessage({
                id: "desktop.openFailure.isFolder",
                defaultMessage: "{path} is a folder, not a .pen file.",
            }, { path: filePath });
        }
        case "EBUSY": {
            return intl.formatMessage({
                id: "desktop.openFailure.inUse",
                defaultMessage: "{path} is in use by another program.",
            }, { path: filePath });
        }
        default: {
            const message = error instanceof Error ? error.message : String(error);
            return intl.formatMessage({
                id: "desktop.openFailure.unreadable",
                defaultMessage: "{path} couldn't be read.\n\n{error}",
            }, { path: filePath, error: message });
        }
    }
}
