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
exports.renameWithRetry = renameWithRetry;
exports.writeFileAtomic = writeFileAtomic;
const crypto = __importStar(require("node:crypto"));
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const logger_1 = require("./logger");
const RENAME_RETRIES = 3;
const RENAME_RETRY_DELAY_MS = 100;
async function syncDirectory(directoryPath) {
    if (process.platform === "win32") {
        return;
    }
    try {
        const handle = await fs.promises.open(directoryPath, "r");
        try {
            await handle.sync();
        }
        finally {
            await handle.close();
        }
    }
    catch (e) {
        const code = e.code;
        switch (code) {
            case "EINVAL":
            case "ENOTSUP":
            case "ENOSYS":
            case "EACCES":
            case "EPERM": {
                return;
            }
        }
        logger_1.logger.error(`Failed to fsync the directory ${directoryPath}`, e);
    }
}
// NOTE(sedivy): On Windows a virus scanner or the search indexer can hold a
// file open for a moment after it was written, and the rename fails while
// they do.
async function renameWithRetry(fromPath, toPath) {
    for (let attempt = 0;; attempt++) {
        try {
            await fs.promises.rename(fromPath, toPath);
            break;
        }
        catch (e) {
            const code = e.code;
            if (code !== "EPERM" && code !== "EBUSY" && code !== "EACCES") {
                throw e;
            }
            if (attempt >= RENAME_RETRIES) {
                throw e;
            }
            await new Promise((resolve) => {
                setTimeout(resolve, RENAME_RETRY_DELAY_MS);
            });
        }
    }
}
async function writeFileAtomic(filePath, content) {
    let targetPath = filePath;
    let mode;
    try {
        targetPath = await fs.promises.realpath(filePath);
        mode = (await fs.promises.stat(targetPath)).mode & 0o777;
    }
    catch (_a) {
        // NOTE(sedivy): The file doesn't exist yet, so there is no link to follow and no permissions to carry over.
    }
    const tempPath = path.join(path.dirname(targetPath), `.${path.basename(targetPath)}.${crypto.randomUUID()}.tmp`);
    try {
        const handle = await fs.promises.open(tempPath, "wx", mode !== null && mode !== void 0 ? mode : 0o666);
        try {
            await handle.writeFile(content, "utf8");
            if (mode != null) {
                await handle.chmod(mode);
            }
            await handle.sync();
        }
        finally {
            await handle.close();
        }
        await renameWithRetry(tempPath, targetPath);
    }
    catch (e) {
        try {
            await fs.promises.unlink(tempPath);
        }
        catch (_b) { }
        throw e;
    }
    await syncDirectory(path.dirname(targetPath));
}
