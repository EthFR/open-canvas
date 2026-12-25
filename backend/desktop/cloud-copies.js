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
exports.CloudCopies = void 0;
const node_crypto_1 = require("node:crypto");
const node_fs_1 = require("node:fs");
const promises_1 = require("node:fs/promises");
const node_path_1 = __importDefault(require("node:path"));
const promises_2 = require("node:stream/promises");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const cloud_documents_1 = require("./cloud-documents");
const cloud_export_1 = require("./cloud-export");
const constants_1 = require("./constants");
const logger_1 = require("./logger");
const save_to_cloud_1 = require("./save-to-cloud");
const workspace_folders_1 = require("./workspace-folders");
class CloudCopies {
    constructor(onChange) {
        this.onChange = onChange;
        this.jobs = new Map();
        this.queue = new shared_1.TaskQueue();
        this.revision = 0;
        this.clearing = Promise.resolve();
        this.swept = Promise.resolve();
    }
    /**
     * Removes what a crash left behind. That can be large, so launch doesn't
     * wait for it; a new job does, before it makes its folder.
     */
    sweep() {
        this.swept = (0, promises_1.rm)(constants_1.CLOUD_COPIES_FOLDER, {
            recursive: true,
            force: true,
            maxRetries: 3,
        }).catch((error) => {
            logger_1.logger.warn("Could not remove abandoned cloud copy files", error);
            Sentry.captureException(error);
        });
    }
    list() {
        return {
            revision: this.revision,
            jobs: Array.from(this.jobs.values(), (job) => job.state),
        };
    }
    hasActiveJobs() {
        return Array.from(this.jobs.values()).some((job) => this.isActive(job));
    }
    start(source) {
        if (this.hasActiveJob(source.sourceURI)) {
            return;
        }
        const controller = new AbortController();
        const job = {
            state: {
                id: (0, node_crypto_1.randomUUID)(),
                sourceURI: source.sourceURI,
                name: source.name,
                status: shared_1.CloudCopyStatus.Confirming,
            },
            source,
            controller,
            signal: controller.signal,
            uploaded: new Map(),
        };
        this.jobs.set(job.state.id, job);
        this.update(job, {});
        job.work = this.capture(job);
    }
    retry(id) {
        const job = this.jobs.get(id);
        if (!(job === null || job === void 0 ? void 0 : job.state.canRetry) ||
            job.signal.aborted ||
            this.hasActiveJob(job.state.sourceURI)) {
            return;
        }
        this.update(job, {
            status: shared_1.CloudCopyStatus.Running,
            cause: undefined,
            canRetry: false,
        });
        job.work = this.upload(job);
    }
    async open(id, openDocument) {
        const job = this.jobs.get(id);
        if ((job === null || job === void 0 ? void 0 : job.state.status) === shared_1.CloudCopyStatus.Done &&
            job.cloudURI &&
            (await openDocument(job.cloudURI))) {
            this.dismiss(id);
        }
    }
    dismiss(id) {
        const job = this.jobs.get(id);
        if (job && !this.isActive(job)) {
            this.remove(job);
            void this.cleanup(job);
        }
    }
    async clear() {
        const jobs = Array.from(this.jobs.values());
        for (const job of jobs) {
            job.controller.abort();
            this.remove(job);
        }
        const dropped = jobs.map(async (job) => {
            await job.work;
            await this.cleanup(job);
        });
        this.clearing = Promise.all([this.clearing, ...dropped]).then(() => { });
        await this.clearing;
    }
    hasActiveJob(sourceURI) {
        return Array.from(this.jobs.values()).some((job) => job.state.sourceURI === sourceURI && this.isActive(job));
    }
    isActive(job) {
        return (0, shared_1.isCloudCopyActive)(job.state.status);
    }
    update(job, state) {
        if (this.jobs.has(job.state.id)) {
            job.state = Object.assign(Object.assign({}, job.state), state);
            this.onChange({ revision: ++this.revision, job: job.state });
        }
    }
    remove(job) {
        this.update(job, { status: shared_1.CloudCopyStatus.Dismissed });
        this.jobs.delete(job.state.id);
    }
    async capture(job) {
        var _a, _b;
        let cause = shared_1.CloudCopyFailure.Save;
        try {
            const saved = await ((_b = (_a = job.source).save) === null || _b === void 0 ? void 0 : _b.call(_a, job.signal));
            if (saved === shared_1.DocumentSaveResult.Cancelled) {
                this.remove(job);
                return;
            }
            if (saved !== undefined &&
                saved !== shared_1.DocumentSaveResult.Saved &&
                saved !== shared_1.DocumentSaveResult.NothingToSave) {
                throw new Error("Local document save failed");
            }
            this.update(job, { status: shared_1.CloudCopyStatus.Running });
            cause = shared_1.CloudCopyFailure.Read;
            const { documentPath } = job.source;
            job.signal.throwIfAborted();
            const source = await (0, promises_1.open)(documentPath, node_fs_1.constants.O_RDONLY | node_fs_1.constants.O_NONBLOCK);
            let jobFolder;
            try {
                const before = await source.stat();
                if (!before.isFile()) {
                    throw new Error("Cloud copy source must be a regular file");
                }
                cause = shared_1.CloudCopyFailure.Prepare;
                await this.swept;
                await (0, promises_1.mkdir)(constants_1.CLOUD_COPIES_FOLDER, { recursive: true });
                jobFolder = await (0, promises_1.mkdtemp)(node_path_1.default.join(constants_1.CLOUD_COPIES_FOLDER, "copy-"));
                job.folder = jobFolder;
                await (0, promises_2.pipeline)(source.createReadStream({ autoClose: false }), (0, node_fs_1.createWriteStream)(node_path_1.default.join(jobFolder, "source.pen"), {
                    flags: "wx",
                }), { signal: job.signal });
                const after = await source.stat();
                if (before.size !== after.size || before.mtimeMs !== after.mtimeMs) {
                    cause = shared_1.CloudCopyFailure.Read;
                    throw new Error("Cloud copy source changed while it was read");
                }
            }
            finally {
                await source.close();
            }
            job.prepared = await this.queue.add(0, async () => {
                const prepared = await (0, cloud_export_1.prepareCloudCopy)({ documentPath, jobFolder }, job.signal);
                await (0, promises_1.rm)(node_path_1.default.join(jobFolder, "source.pen"));
                return prepared;
            });
            if (job.prepared.files.length > shared_1.SHARE_MAX_FILES) {
                cause = shared_1.CloudCopyFailure.TooManyFiles;
                throw new Error("The cloud copy has too many files");
            }
            await this.upload(job);
        }
        catch (error) {
            this.fail(job, cause, error, false);
            await this.cleanup(job);
        }
    }
    async upload(job) {
        try {
            await this.queue.add(0, async () => {
                var _a;
                job.signal.throwIfAborted();
                const { name, workspaceId, token, workspaceFolder } = job.source;
                const prepared = job.prepared;
                (_a = job.cloudURI) !== null && _a !== void 0 ? _a : (job.cloudURI = await (0, cloud_documents_1.createCloudCopyDocument)(token, {
                    name: (0, save_to_cloud_1.cloudCopyName)(name),
                    workspaceId,
                    signal: job.signal,
                }));
                await (0, save_to_cloud_1.uploadCloudCopy)({
                    prepared,
                    uri: job.cloudURI,
                    token,
                    uploaded: job.uploaded,
                    signal: job.signal,
                });
                job.signal.throwIfAborted();
                try {
                    (0, workspace_folders_1.chooseWorkspaceFolder)(job.cloudURI, workspaceFolder);
                }
                catch (error) {
                    logger_1.logger.warn("Could not set the cloud copy workspace folder", error);
                    Sentry.captureException(error);
                }
                const skipped = [
                    ...prepared.skippedFiles,
                    ...prepared.files
                        .filter((file) => !job.uploaded.has(file.path))
                        .map((file) => file.source),
                ];
                if (skipped.length > 0) {
                    logger_1.logger.warn("Files left out of the cloud copy", skipped);
                }
                this.update(job, {
                    status: shared_1.CloudCopyStatus.Done,
                    skippedFiles: skipped.length,
                });
                await this.cleanup(job);
            });
        }
        catch (error) {
            // NOTE: OpenCanvas removes a copy nobody finished, after a day. The next
            // attempt then starts a new one.
            if (error instanceof shared_1.CloudDocumentHttpError && error.status === 404) {
                job.cloudURI = undefined;
                job.uploaded.clear();
            }
            this.fail(job, shared_1.CloudCopyFailure.Upload, error, true);
            if (job.signal.aborted) {
                await this.cleanup(job);
            }
        }
    }
    fail(job, cause, error, canRetry) {
        if (!job.signal.aborted) {
            logger_1.logger.error("Save to Cloud failed", job.source.sourceURI, error);
            // NOTE: Saving, reading and the network fail for reasons the user is
            // told. A document that can't be prepared is one to look into.
            if (cause === shared_1.CloudCopyFailure.Prepare) {
                Sentry.captureException(error);
            }
            this.update(job, { status: shared_1.CloudCopyStatus.Failed, cause, canRetry });
        }
    }
    async cleanup(job) {
        const { folder } = job;
        if (folder) {
            job.folder = undefined;
            job.prepared = undefined;
            try {
                await (0, promises_1.rm)(folder, { recursive: true, force: true, maxRetries: 3 });
            }
            catch (error) {
                logger_1.logger.warn("Could not remove cloud copy files", folder, error);
                Sentry.captureException(error);
            }
        }
    }
}
exports.CloudCopies = CloudCopies;
