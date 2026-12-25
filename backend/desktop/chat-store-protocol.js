"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.ChatStoreRequestType = exports.ChatStoreWorkerMode = void 0;
var ChatStoreWorkerMode;
(function (ChatStoreWorkerMode) {
    ChatStoreWorkerMode[ChatStoreWorkerMode["Store"] = 0] = "Store";
    ChatStoreWorkerMode[ChatStoreWorkerMode["ImportLegacySessions"] = 1] = "ImportLegacySessions";
})(ChatStoreWorkerMode || (exports.ChatStoreWorkerMode = ChatStoreWorkerMode = {}));
var ChatStoreRequestType;
(function (ChatStoreRequestType) {
    ChatStoreRequestType[ChatStoreRequestType["ListConversations"] = 0] = "ListConversations";
    ChatStoreRequestType[ChatStoreRequestType["ListRecentChats"] = 1] = "ListRecentChats";
    ChatStoreRequestType[ChatStoreRequestType["ListMessages"] = 2] = "ListMessages";
    ChatStoreRequestType[ChatStoreRequestType["GetConversation"] = 3] = "GetConversation";
    ChatStoreRequestType[ChatStoreRequestType["GetMessageData"] = 4] = "GetMessageData";
    ChatStoreRequestType[ChatStoreRequestType["SaveChanges"] = 5] = "SaveChanges";
    ChatStoreRequestType[ChatStoreRequestType["DeleteConversation"] = 6] = "DeleteConversation";
    ChatStoreRequestType[ChatStoreRequestType["SetWorkspaceFolders"] = 7] = "SetWorkspaceFolders";
    ChatStoreRequestType[ChatStoreRequestType["ListWorkspaceEntries"] = 8] = "ListWorkspaceEntries";
    ChatStoreRequestType[ChatStoreRequestType["Close"] = 9] = "Close";
})(ChatStoreRequestType || (exports.ChatStoreRequestType = ChatStoreRequestType = {}));
