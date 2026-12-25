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
exports.PreviewQueue = void 0;
const fs = __importStar(require("node:fs"));
const os = __importStar(require("node:os"));
const path = __importStar(require("node:path"));
const headless_1 = require("@ha/headless");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const constants_1 = require("./constants");
const logger_1 = require("./logger");
const managed_documents_1 = require("./managed-documents");
const previews_1 = require("./previews");
const recent_files_1 = require("./recent-files");
const utils_1 = require("./utils");
class PreviewRenderTimeoutError extends Error {
}
class PreviewRenderError extends Error {
    constructor(message, output) {
        super(message);
        this.output = output;
    }
}
class PreviewQueue {
    constructor(options) {
        this.scanning = false;
        this.scanRequested = false;
        this.child = undefined;
        this.disposed = false;
        this.options = options;
    }
    async scan() {
        this.scanRequested = true;
        if (!this.scanning) {
            this.scanning = true;
            try {
                while (this.scanRequested && !this.disposed) {
                    this.scanRequested = false;
                    for (const document of await this.listOutdatedDocuments()) {
                        if (this.scanRequested || this.disposed) {
                            break;
                        }
                        try {
                            await this.updatePreview(document.fileURI);
                        }
                        catch (e) {
                            logger_1.logger.error(`Failed to update the preview of ${document.fileURI}`, e);
                            Sentry.captureException(e);
                        }
                    }
                }
            }
            catch (e) {
                logger_1.logger.error("Failed to update the previews", e);
                Sentry.captureException(e);
            }
            finally {
                this.scanning = false;
            }
        }
    }
    dispose() {
        var _a;
        this.disposed = true;
        (_a = this.child) === null || _a === void 0 ? void 0 : _a.kill();
    }
    async listOutdatedDocuments() {
        var _a;
        const opened = (0, recent_files_1.getOpenedDocuments)();
        const uris = new Set(Object.keys(opened));
        for (const uri of await (0, managed_documents_1.listManagedDocumentURIs)()) {
            uris.add(uri);
        }
        const outdated = [];
        for (const fileURI of uris) {
            const kind = (0, utils_1.documentKindForURI)(fileURI);
            switch (kind) {
                case shared_1.DocumentKind.Bundled: {
                    break;
                }
                case shared_1.DocumentKind.Managed:
                case shared_1.DocumentKind.File: {
                    try {
                        const documentStamp = await this.readOutdatedStamp(fileURI);
                        if (documentStamp != null) {
                            outdated.push({
                                fileURI,
                                lastUsedAt: Math.max((_a = opened[fileURI]) !== null && _a !== void 0 ? _a : 0, documentStamp * 1000),
                            });
                        }
                    }
                    catch (e) {
                        logger_1.logger.warn(`Could not check the preview of ${fileURI}`, e);
                    }
                    break;
                }
                default: {
                    const missing = kind;
                    logger_1.logger.error(`Unhandled document kind: ${missing}`);
                    break;
                }
            }
        }
        outdated.sort((a, b) => b.lastUsedAt - a.lastUsedAt);
        return outdated;
    }
    async readOutdatedStamp(fileURI) {
        const documentStamp = await readStamp((0, utils_1.getFilePathForURI)(fileURI));
        if (documentStamp != null) {
            const previewStamp = await readStamp((0, previews_1.getPreviewPathForURI)(fileURI));
            if (previewStamp !== documentStamp) {
                return documentStamp;
            }
        }
    }
    async updatePreview(fileURI) {
        const documentPath = (0, utils_1.getFilePathForURI)(fileURI);
        const previewPath = (0, previews_1.getPreviewPathForURI)(fileURI);
        const documentStamp = await this.readOutdatedStamp(fileURI);
        if (documentStamp != null && !this.disposed) {
            let failure;
            try {
                await this.render({
                    documentPath,
                    previewPath,
                    appFolderPath: electron_1.app.getAppPath(),
                    browserPreviewsFolder: constants_1.BROWSER_PREVIEWS_FOLDER,
                    hostVersion: electron_1.app.getVersion(),
                });
            }
            catch (e) {
                failure = e;
            }
            if (!this.disposed) {
                if (failure == null) {
                    // NOTE(sedivy): The document changed while it rendered, so the
                    // preview that was just written is already outdated. An open
                    // document keeps auto-saving while it is edited, so it waits for
                    // the next scan instead of rendering in a loop.
                    const currentStamp = await readStamp(documentPath);
                    if (currentStamp != null &&
                        currentStamp !== documentStamp &&
                        !this.options.isDocumentOpen(fileURI)) {
                        this.scanRequested = true;
                    }
                    this.options.onPreviewChanged(fileURI);
                }
                else if ((await readStamp(documentPath)) == null) {
                    logger_1.logger.info(`${fileURI} was removed while its preview rendered`);
                }
                else {
                    if (failure instanceof PreviewRenderTimeoutError) {
                        logger_1.logger.warn(failure.message);
                    }
                    else if (failure instanceof PreviewRenderError) {
                        logger_1.logger.error(`Failed to render the preview of ${fileURI}`, failure, failure.output);
                        Sentry.captureException(failure, {
                            extra: { output: failure.output },
                        });
                    }
                    else {
                        logger_1.logger.error(`Failed to render the preview of ${fileURI}`, failure);
                        Sentry.captureException(failure);
                    }
                    // NOTE(sedivy): A failed render is not retried on purpose. The blank
                    // preview marks the document as done until it changes.
                    await fs.promises.mkdir(path.dirname(previewPath), {
                        recursive: true,
                    });
                    await fs.promises.writeFile(previewPath, headless_1.EMPTY_PREVIEW_PNG);
                    await fs.promises.utimes(previewPath, documentStamp, documentStamp);
                    this.options.onPreviewChanged(fileURI);
                }
            }
        }
    }
    render(request) {
        return new Promise((resolve, reject) => {
            var _a;
            const child = electron_1.utilityProcess.fork(path.join(__dirname, "preview-process.js"), [JSON.stringify(request)], {
                serviceName: "OpenCanvas preview renderer",
                stdio: ["ignore", "ignore", "pipe"],
                // NOTE(sedivy): The editor windows use this session too, so fonts
                // and images they already downloaded come from its cache.
                session: electron_1.session.defaultSession,
            });
            this.child = child;
            let timedOut = false;
            let errorOutput = "";
            const timeout = setTimeout(() => {
                timedOut = true;
                child.kill();
            }, 120000);
            (_a = child.stderr) === null || _a === void 0 ? void 0 : _a.on("data", (chunk) => {
                errorOutput = (errorOutput + chunk.toString()).slice(-4000);
            });
            child.once("spawn", () => {
                if (child.pid != null) {
                    try {
                        os.setPriority(child.pid, os.constants.priority.PRIORITY_LOW);
                    }
                    catch (e) {
                        logger_1.logger.warn("Failed to lower the preview renderer priority", e);
                    }
                }
            });
            child.once("exit", (code) => {
                clearTimeout(timeout);
                this.child = undefined;
                if (timedOut) {
                    reject(new PreviewRenderTimeoutError(`Rendering the preview of ${request.documentPath} took too long`));
                }
                else if (code === 0 && !this.disposed) {
                    resolve();
                }
                else {
                    reject(new PreviewRenderError(`Preview renderer exited with code ${code}`, errorOutput));
                }
            });
        });
    }
}
exports.PreviewQueue = PreviewQueue;
async function readStamp(filePath) {
    try {
        const stats = await fs.promises.stat(filePath);
        return (0, headless_1.toPreviewStamp)(stats.mtimeMs);
    }
    catch (e) {
        if (e.code !== "ENOENT") {
            throw e;
        }
    }
}
