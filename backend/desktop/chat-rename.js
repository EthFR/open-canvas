"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.renameStoredChat = renameStoredChat;
const shared_1 = require("@ha/shared");
async function renameStoredChat(store, request) {
    const title = (0, shared_1.normalizeChatTitle)(request.title);
    const stored = await store.getConversation({
        conversationId: request.conversationId,
    });
    if (!stored || title === "") {
        return undefined;
    }
    await store.saveChanges({
        conversation: {
            id: stored.id,
            title,
            parentConversationId: stored.parentConversationId,
            updatedAt: stored.updatedAt,
            data: Object.assign(Object.assign({}, stored.data), { hasCustomTitle: true }),
        },
        upsert: [],
        remove: [],
    });
    return { conversationId: stored.id, title };
}
