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
exports.ChatStore = void 0;
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const node_worker_threads_1 = require("node:worker_threads");
const Sentry = __importStar(require("@sentry/electron/main"));
const eventemitter3_1 = __importDefault(require("eventemitter3"));
const chat_store_protocol_1 = require("./chat-store-protocol");
const chat_workspace_index_1 = require("./chat-workspace-index");
const config_1 = require("./config");
const logger_1 = require("./logger");
const workspace_folders_1 = require("./workspace-folders");
const MAX_AGE_MS = 20 * 24 * 60 * 60 * 1000;
// NOTE(sedivy): Requests move text and single images, so the worker stays far
// below this. A worker over it is stopped on its own instead of taking the
// main process down.
const WORKER_MAX_OLD_GENERATION_MB = 512;
class ChatStore extends eventemitter3_1.default {
    constructor(workerData) {
        super();
        this.workerData = workerData;
        this.workspaces = new chat_workspace_index_1.ChatWorkspaceIndex();
        this.nextId = 0;
        this.pending = new Map();
    }
    // The folders of the chats are known once this resolves.
    async ready() {
        await this.getWorker();
    }
    folder(conversationId) {
        return this.workspaces.folder(conversationId);
    }
    isSaved(conversationId) {
        return this.workspaces.isSaved(conversationId);
    }
    setFolder(conversationId, folder) {
        const normalized = folder == null ? undefined : (0, workspace_folders_1.normalizeWorkspaceFolder)(folder);
        if (!this.workspaces.setFolder(conversationId, normalized)) {
            return;
        }
        // NOTE: A chat that isn't saved yet has no row, so the update does
        // nothing and its first save writes the folder.
        this.request({
            type: chat_store_protocol_1.ChatStoreRequestType.SetWorkspaceFolders,
            folders: [{ id: conversationId, folder: normalized }],
        }).catch((error) => {
            logger_1.logger.error("Failed to store the folder of a chat", error);
            Sentry.captureException(error);
        });
        // NOTE: Only saved chats are listed.
        if (this.workspaces.isSaved(conversationId)) {
            this.emit("workspaces-changed");
        }
    }
    // The chats listed in the workspace with this key.
    workspaceConversationIds(key) {
        const chosenFolders = config_1.desktopConfig.get("workspaceFolders");
        return this.workspaces.conversationIds(key, (entry) => (0, workspace_folders_1.chatWorkspaceKey)(entry.startingFile, entry.folder, chosenFolders));
    }
    // The folder of every saved chat that works in one, by chat id.
    workspaceFolders() {
        const chosenFolders = config_1.desktopConfig.get("workspaceFolders");
        const folders = {};
        for (const entry of this.workspaces.entries()) {
            const folder = (0, workspace_folders_1.workspaceFolderOfKey)((0, workspace_folders_1.chatWorkspaceKey)(entry.startingFile, entry.folder, chosenFolders));
            if (folder != null) {
                folders[entry.id] = folder;
            }
        }
        return folders;
    }
    listConversations(request) {
        return this.request({
            type: chat_store_protocol_1.ChatStoreRequestType.ListConversations,
            request,
            expiresBefore: Date.now() - MAX_AGE_MS,
        });
    }
    async listRecentChats(limit) {
        const chats = (await this.request({
            type: chat_store_protocol_1.ChatStoreRequestType.ListRecentChats,
            limit,
            expiresBefore: Date.now() - MAX_AGE_MS,
        }));
        const chosenFolders = config_1.desktopConfig.get("workspaceFolders");
        for (const chat of chats) {
            chat.workspace = (0, workspace_folders_1.workspaceFolderOfKey)((0, workspace_folders_1.chatWorkspaceKey)(chat.fileURI, chat.workspace, chosenFolders));
        }
        return chats;
    }
    listMessages(request) {
        return this.request({
            type: chat_store_protocol_1.ChatStoreRequestType.ListMessages,
            request,
        });
    }
    getConversation(request) {
        return this.request({
            type: chat_store_protocol_1.ChatStoreRequestType.GetConversation,
            request,
        });
    }
    getMessageData(request) {
        return this.request({
            type: chat_store_protocol_1.ChatStoreRequestType.GetMessageData,
            request,
        });
    }
    async saveChanges(changes) {
        const worker = await this.getWorker();
        const { id } = changes.conversation;
        await this.send(worker, {
            type: chat_store_protocol_1.ChatStoreRequestType.SaveChanges,
            request: changes,
            workspaceFolder: this.workspaces.isSaved(id)
                ? undefined
                : this.workspaces.folder(id),
        });
        if (this.workspaces.markSaved(id, changes.startingFile)) {
            this.emit("workspaces-changed");
        }
    }
    async deleteConversation(request) {
        await this.request({
            type: chat_store_protocol_1.ChatStoreRequestType.DeleteConversation,
            request,
        });
        this.workspaces.delete(request.conversationId);
    }
    async close() {
        if (!this.worker) {
            return;
        }
        try {
            await this.request({ type: chat_store_protocol_1.ChatStoreRequestType.Close });
        }
        catch (error) {
            logger_1.logger.error("chat store failed to close", error);
        }
    }
    async request(command) {
        return this.send(await this.getWorker(), command);
    }
    send(worker, command) {
        const id = this.nextId++;
        return new Promise((resolve, reject) => {
            this.pending.set(id, { resolve, reject });
            worker.postMessage(Object.assign({ id }, command));
        });
    }
    async loadWorkspaces(worker) {
        const entries = (await this.send(worker, {
            type: chat_store_protocol_1.ChatStoreRequestType.ListWorkspaceEntries,
        }));
        this.workspaces.load(entries);
    }
    // NOTE: Runs before the first request, so every listed chat has its folder.
    async migrateChatWorkspaceFolders(worker) {
        try {
            const folders = (0, workspace_folders_1.configuredChatWorkspaceFolders)();
            if (folders.length > 0) {
                await this.send(worker, {
                    type: chat_store_protocol_1.ChatStoreRequestType.SetWorkspaceFolders,
                    folders,
                });
                (0, workspace_folders_1.forgetChatWorkspaceFolders)();
            }
        }
        catch (error) {
            logger_1.logger.error("Failed to move the folders of chats to the store", error);
            Sentry.captureException(error);
        }
    }
    getWorker() {
        var _a;
        if (this.failure) {
            return Promise.reject(this.failure);
        }
        (_a = this.worker) !== null && _a !== void 0 ? _a : (this.worker = this.startWorker());
        return this.worker;
    }
    // NOTE(sedivy): Session files from before the database are imported first,
    // in a worker without the heap limit. The largest one an older version
    // could write is parsed whole and needs more than the store ever does.
    async importLegacySessions() {
        try {
            await fs.promises.access(this.workerData.legacySessionsDir);
        }
        catch (_a) {
            return;
        }
        await new Promise((resolve) => {
            const worker = new node_worker_threads_1.Worker(path.join(__dirname, "chat-store-worker.js"), {
                workerData: Object.assign(Object.assign({}, this.workerData), { mode: chat_store_protocol_1.ChatStoreWorkerMode.ImportLegacySessions }),
            });
            worker.on("message", (response) => {
                if ("warning" in response) {
                    logger_1.logger.warn(`[chat-store] ${response.warning}`);
                }
            });
            // NOTE(sedivy): The store still starts. The files that weren't imported
            // stay on disk for the next launch.
            worker.on("error", (error) => {
                logger_1.logger.error("chat session import failed", error);
                Sentry.captureException(error);
            });
            worker.on("exit", () => resolve());
        });
    }
    async startWorker() {
        await this.importLegacySessions();
        const worker = new node_worker_threads_1.Worker(path.join(__dirname, "chat-store-worker.js"), {
            workerData: Object.assign(Object.assign({}, this.workerData), { mode: chat_store_protocol_1.ChatStoreWorkerMode.Store }),
            resourceLimits: { maxOldGenerationSizeMb: WORKER_MAX_OLD_GENERATION_MB },
        });
        worker.unref();
        worker.on("message", (response) => {
            if ("warning" in response) {
                logger_1.logger.warn(`[chat-store] ${response.warning}`);
                return;
            }
            const pending = this.pending.get(response.id);
            this.pending.delete(response.id);
            if ("error" in response) {
                pending === null || pending === void 0 ? void 0 : pending.reject(new Error(response.error));
            }
            else {
                pending === null || pending === void 0 ? void 0 : pending.resolve(response.result);
            }
        });
        const fail = (error) => {
            if (this.storeWorker !== worker) {
                return;
            }
            this.storeWorker = undefined;
            this.worker = undefined;
            for (const { reject } of this.pending.values()) {
                reject(error);
            }
            this.pending.clear();
        };
        // NOTE(sedivy): A worker that fails, like on a database that can't be
        // opened, would fail the same way again, so it isn't restarted until
        // relaunch.
        worker.on("error", (error) => {
            logger_1.logger.error("chat store worker failed", error);
            Sentry.captureException(error);
            this.failure = error;
            fail(error);
        });
        worker.on("exit", (code) => {
            fail(new Error(`chat store worker exited with code ${code}`));
        });
        this.storeWorker = worker;
        await this.migrateChatWorkspaceFolders(worker);
        await this.loadWorkspaces(worker);
        if (this.storeWorker !== worker) {
            throw new Error("chat store worker stopped while starting");
        }
        return worker;
    }
}
exports.ChatStore = ChatStore;
