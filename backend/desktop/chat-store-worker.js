"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const node_fs_1 = __importDefault(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const node_sqlite_1 = require("node:sqlite");
const node_worker_threads_1 = require("node:worker_threads");
const chat_database_1 = require("./chat-database");
const chat_store_protocol_1 = require("./chat-store-protocol");
const port = node_worker_threads_1.parentPort;
const { databasePath, legacySessionsDir, mode } = node_worker_threads_1.workerData;
function warn(warning) {
    port.postMessage({ warning });
}
node_fs_1.default.mkdirSync(node_path_1.default.dirname(databasePath), { recursive: true });
const database = new chat_database_1.ChatDatabase(new node_sqlite_1.DatabaseSync(databasePath), warn);
function handle(request) {
    switch (request.type) {
        case chat_store_protocol_1.ChatStoreRequestType.ListConversations:
            database.deleteExpired(request.expiresBefore);
            return database.listConversations(request.request);
        case chat_store_protocol_1.ChatStoreRequestType.ListRecentChats:
            return database.listRecentChats(request.limit, request.expiresBefore);
        case chat_store_protocol_1.ChatStoreRequestType.ListMessages:
            return database.listMessages(request.request);
        case chat_store_protocol_1.ChatStoreRequestType.GetConversation:
            return database.getConversation(request.request);
        case chat_store_protocol_1.ChatStoreRequestType.GetMessageData:
            return database.getMessageData(request.request);
        case chat_store_protocol_1.ChatStoreRequestType.SaveChanges:
            database.saveChanges(request.request, request.workspaceFolder);
            return undefined;
        case chat_store_protocol_1.ChatStoreRequestType.DeleteConversation:
            database.deleteConversation(request.request);
            return undefined;
        case chat_store_protocol_1.ChatStoreRequestType.ListWorkspaceEntries:
            return database.listWorkspaceEntries();
        case chat_store_protocol_1.ChatStoreRequestType.SetWorkspaceFolders:
            database.setWorkspaceFolders(request.folders);
            return undefined;
        case chat_store_protocol_1.ChatStoreRequestType.Close:
            database.close();
            return undefined;
        default: {
            const missing = request;
            throw new Error(`Unknown chat store request ${missing}`);
        }
    }
}
switch (mode) {
    case chat_store_protocol_1.ChatStoreWorkerMode.ImportLegacySessions:
        database.importLegacySessions(legacySessionsDir);
        database.close();
        port.close();
        break;
    case chat_store_protocol_1.ChatStoreWorkerMode.Store:
        port.on("message", (request) => {
            let response;
            try {
                response = { id: request.id, result: handle(request) };
            }
            catch (error) {
                response = { id: request.id, error: String(error) };
            }
            port.postMessage(response);
            if (request.type === chat_store_protocol_1.ChatStoreRequestType.Close) {
                port.close();
            }
        });
        break;
    default: {
        const missing = mode;
        throw new Error(`Unknown chat store worker mode ${missing}`);
    }
}
