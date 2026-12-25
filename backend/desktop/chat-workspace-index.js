"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.ChatWorkspaceIndex = void 0;
// The chat store's in-memory view of where its chats work. Only the store
// writes to it, in the same calls that write the database, so nothing else
// keeps a copy to sync.
class ChatWorkspaceIndex {
    constructor() {
        this.saved = new Map();
        // NOTE: A chat gets its folder when it opens, before its first save.
        this.unsaved = new Map();
    }
    load(entries) {
        for (const entry of entries) {
            this.saved.set(entry.id, entry);
        }
    }
    folder(conversationId) {
        var _a;
        var _b;
        return ((_b = (_a = this.saved.get(conversationId)) === null || _a === void 0 ? void 0 : _a.folder) !== null && _b !== void 0 ? _b : this.unsaved.get(conversationId));
    }
    isSaved(conversationId) {
        return this.saved.has(conversationId);
    }
    // Returns false when the chat already works in the folder.
    setFolder(conversationId, folder) {
        if (this.folder(conversationId) === folder) {
            return false;
        }
        const saved = this.saved.get(conversationId);
        if (saved != null) {
            saved.folder = folder;
        }
        else {
            this.unsaved.set(conversationId, folder);
        }
        return true;
    }
    // Returns true when the chat is new to the store.
    markSaved(conversationId, startingFile) {
        var _a;
        const saved = this.saved.get(conversationId);
        if (saved != null) {
            // NOTE: Like the database, it keeps the first document.
            (_a = saved.startingFile) !== null && _a !== void 0 ? _a : (saved.startingFile = startingFile);
            return false;
        }
        this.saved.set(conversationId, {
            id: conversationId,
            folder: this.unsaved.get(conversationId),
            startingFile,
        });
        this.unsaved.delete(conversationId);
        return true;
    }
    delete(conversationId) {
        this.saved.delete(conversationId);
        this.unsaved.delete(conversationId);
    }
    entries() {
        return this.saved.values();
    }
    conversationIds(key, keyOf) {
        const ids = [];
        for (const entry of this.saved.values()) {
            if (keyOf(entry) === key) {
                ids.push(entry.id);
            }
        }
        return ids;
    }
}
exports.ChatWorkspaceIndex = ChatWorkspaceIndex;
