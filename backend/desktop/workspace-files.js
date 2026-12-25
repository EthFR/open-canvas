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
exports.WorkspaceFiles = void 0;
const path = __importStar(require("node:path"));
const node_worker_threads_1 = require("node:worker_threads");
const logger_1 = require("./logger");
class WorkspaceFiles {
    constructor() {
        this.nextId = 0;
        this.pending = new Map();
    }
    search(root, query, refresh) {
        let worker;
        try {
            worker = this.getWorker();
        }
        catch (error) {
            return Promise.reject(error);
        }
        const id = this.nextId++;
        return new Promise((resolve, reject) => {
            this.pending.set(id, { resolve, reject });
            const request = { id, root, query, refresh };
            worker.postMessage(request);
        });
    }
    dispose() {
        const worker = this.worker;
        this.worker = undefined;
        void (worker === null || worker === void 0 ? void 0 : worker.terminate());
    }
    getWorker() {
        if (this.worker) {
            return this.worker;
        }
        const { rgPath } = require("@vscode/ripgrep");
        const workerData = {
            rgPath: rgPath.replace(/\.asar([\\/])/, ".asar.unpacked$1"),
        };
        const worker = new node_worker_threads_1.Worker(path.join(__dirname, "workspace-files-worker.mjs"), { workerData });
        worker.unref();
        worker.on("message", (response) => {
            const pending = this.pending.get(response.id);
            this.pending.delete(response.id);
            if ("error" in response) {
                pending === null || pending === void 0 ? void 0 : pending.reject(new Error(response.error));
            }
            else {
                pending === null || pending === void 0 ? void 0 : pending.resolve(response.files);
            }
        });
        const fail = (error) => {
            if (this.worker !== worker) {
                return;
            }
            this.worker = undefined;
            for (const { reject } of this.pending.values()) {
                reject(error);
            }
            this.pending.clear();
        };
        worker.on("error", (error) => {
            logger_1.logger.error("workspace files worker failed", error);
            fail(error);
        });
        worker.on("exit", (code) => {
            fail(new Error(`workspace files worker exited with code ${code}`));
        });
        this.worker = worker;
        return worker;
    }
}
exports.WorkspaceFiles = WorkspaceFiles;
