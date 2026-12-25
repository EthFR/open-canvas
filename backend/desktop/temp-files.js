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
exports.saveTempFile = saveTempFile;
exports.cleanupTempFiles = cleanupTempFiles;
const crypto = __importStar(require("node:crypto"));
const fs = __importStar(require("node:fs"));
const fsPromise = __importStar(require("node:fs/promises"));
const os = __importStar(require("node:os"));
const path = __importStar(require("node:path"));
const logger_1 = require("./logger");
function getTempDir() {
    return path.resolve(os.tmpdir(), "pen-clipboard");
}
async function saveTempFile(bytes, ext, name) {
    const tmpDir = getTempDir();
    if (!fs.existsSync(tmpDir)) {
        await fs.promises.mkdir(tmpDir, { recursive: true });
    }
    const baseName = name ? path.basename(name) : `clipboard.${ext}`;
    const fileName = `${crypto.randomUUID()}-${baseName}`;
    const filePath = path.join(tmpDir, fileName);
    await fs.promises.writeFile(filePath, bytes);
    return filePath;
}
async function cleanupTempFiles(paths) {
    // Treat renderer-provided paths as untrusted. Only files created by
    // saveTempFile are eligible for cleanup.
    const tmpDir = getTempDir();
    for (const p of paths) {
        const resolved = path.resolve(p);
        if (path.dirname(resolved) !== tmpDir) {
            logger_1.logger.warn("refusing to clean up non-temp file", p);
            continue;
        }
        try {
            await fsPromise.rm(resolved, { force: true });
        }
        catch (err) {
            logger_1.logger.warn("failed to clean up temp file", err.toString());
        }
    }
}
