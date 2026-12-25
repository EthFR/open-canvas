"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.cleanupPencilArtifacts = cleanupPencilArtifacts;
const node_fs_1 = __importDefault(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const constants_1 = require("./constants");
const logger_1 = require("./logger");
// Written by the old Pencil app when it handed users over to Pen.
const UNINSTALL_FILE = node_path_1.default.join(constants_1.CONFIG_FOLDER, "pencil-uninstall");
function cleanupPencilArtifacts() {
    void removeLeftoverPenInstallers();
    void uninstallPencilApp();
}
async function removeLeftoverPenInstallers() {
    let entries;
    try {
        entries = await node_fs_1.default.promises.readdir(constants_1.CONFIG_FOLDER);
    }
    catch (_a) {
        return;
    }
    for (const entry of entries) {
        if (!entry.startsWith("Pen-")) {
            continue;
        }
        const filePath = node_path_1.default.join(constants_1.CONFIG_FOLDER, entry);
        try {
            await node_fs_1.default.promises.rm(filePath, { force: true });
            logger_1.logger.info(`[pencil-cleanup] Removed leftover installer ${filePath}`);
        }
        catch (error) {
            logger_1.logger.warn(`[pencil-cleanup] Failed to remove leftover installer ${filePath}:`, error);
        }
    }
}
async function readUninstallFile() {
    let content;
    try {
        content = await node_fs_1.default.promises.readFile(UNINSTALL_FILE, "utf8");
    }
    catch (_a) {
        return undefined;
    }
    const appPath = content.trim();
    if (!node_path_1.default.isAbsolute(appPath)) {
        logger_1.logger.warn(`[pencil-cleanup] Removing invalid uninstall file: ${appPath}`);
        await removeUninstallFile();
        return undefined;
    }
    return appPath;
}
async function removeUninstallFile() {
    await node_fs_1.default.promises.rm(UNINSTALL_FILE, { force: true });
}
async function uninstallPencilApp() {
    try {
        const pencilPath = await readUninstallFile();
        if (!pencilPath) {
            return;
        }
        logger_1.logger.info(`[pencil-cleanup] Uninstalling the Pencil app at ${pencilPath}`);
        // NOTE(zaza): Electron's patched `fs` treats *.asar as a directory of
        // read-only entries, making the recursive delete fail with ENOTEMPTY;
        // Temporarily setting `process.noAsar = true` makes it a plain file.
        // And deletion must be synchronous, because `process.noAsar` is global.
        process.noAsar = true;
        try {
            node_fs_1.default.rmSync(pencilPath, { recursive: true, force: true });
        }
        finally {
            process.noAsar = false;
        }
        await removeUninstallFile();
        logger_1.logger.info(`[pencil-cleanup] Uninstalled the Pencil app at ${pencilPath}`);
    }
    catch (error) {
        logger_1.logger.error("[pencil-cleanup] Failed to uninstall the Pencil app:", error);
    }
}
