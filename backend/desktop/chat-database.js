"use strict";
var __rest = (this && this.__rest) || function (s, e) {
    var t = {};
    for (var p in s) if (Object.prototype.hasOwnProperty.call(s, p) && e.indexOf(p) < 0)
        t[p] = s[p];
    if (s != null && typeof Object.getOwnPropertySymbols === "function")
        for (var i = 0, p = Object.getOwnPropertySymbols(s); i < p.length; i++) {
            if (e.indexOf(p[i]) < 0 && Object.prototype.propertyIsEnumerable.call(s, p[i]))
                t[p[i]] = s[p[i]];
        }
    return t;
};
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.ChatDatabase = void 0;
const node_fs_1 = __importDefault(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const shared_1 = require("@ha/shared");
const SCHEMA = `
CREATE TABLE IF NOT EXISTS conversations (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  agent TEXT,
  starting_file TEXT,
  updated_at INTEGER NOT NULL,
  parent_id TEXT,
  data TEXT NOT NULL,
  bindings TEXT
);
CREATE INDEX IF NOT EXISTS conversations_updated_at ON conversations (updated_at);
CREATE TABLE IF NOT EXISTS messages (
  conversation_id TEXT NOT NULL REFERENCES conversations (id) ON DELETE CASCADE,
  position INTEGER NOT NULL,
  data TEXT NOT NULL,
  PRIMARY KEY (conversation_id, position)
) WITHOUT ROWID;
-- NOTE(sedivy): Message rows carry their JSON inline, so counting them
-- through the primary key reads every row. This index holds only the keys.
CREATE INDEX IF NOT EXISTS messages_keys ON messages (conversation_id, position);
`;
const MIGRATIONS = [
    `
-- NOTE: Where a chat works while it has no document. A chat with one is in
-- the workspace of its document.
ALTER TABLE conversations ADD COLUMN workspace_folder TEXT;
`,
];
const CONVERSATION_COLUMNS = `
c.id, c.title, c.updated_at, c.parent_id, c.starting_file, c.data,
(SELECT COUNT(*) FROM messages m WHERE m.conversation_id = c.id) AS message_count,
(SELECT MAX(position) FROM messages m WHERE m.conversation_id = c.id) AS max_seq
`;
// NOTE(sedivy): Rows past this never reach JavaScript, so the worker can't
// run out of memory on one. octet_length reads the stored size, so their
// contents aren't read either.
const MAX_READ_MESSAGE_BYTES = 64 * 1024 * 1024;
class ChatDatabase {
    constructor(db, warn) {
        this.db = db;
        this.warn = warn;
        db.exec(`
PRAGMA journal_mode = WAL;
PRAGMA synchronous = NORMAL;
PRAGMA foreign_keys = ON;
PRAGMA busy_timeout = 5000;
`);
        this.migrate();
        this.selectConversations = db.prepare(`SELECT ${CONVERSATION_COLUMNS} FROM conversations c`);
        this.updateWorkspaceFolder = db.prepare("UPDATE conversations SET workspace_folder = ? WHERE id = ?");
        this.selectWorkspaceEntries = db.prepare("SELECT id, starting_file, workspace_folder FROM conversations");
        this.selectConversation = db.prepare(`SELECT ${CONVERSATION_COLUMNS}, c.bindings FROM conversations c WHERE c.id = ?`);
        this.selectRecentChats = db.prepare(`
SELECT c.id, c.title, c.updated_at, c.starting_file, c.workspace_folder FROM conversations c
WHERE c.parent_id IS NULL AND c.updated_at >= ?
  AND EXISTS (SELECT 1 FROM messages m WHERE m.conversation_id = c.id)
ORDER BY c.updated_at DESC LIMIT ?
`);
        this.selectMessagesBefore = db.prepare(`
SELECT position, CASE WHEN octet_length(data) <= ${MAX_READ_MESSAGE_BYTES} THEN data END AS data
FROM messages WHERE conversation_id = ? AND position < ? ORDER BY position DESC
`);
        this.selectMessage = db.prepare("SELECT data FROM messages WHERE conversation_id = ? AND position = ?");
        this.conversationExists = db.prepare("SELECT 1 FROM conversations WHERE id = ?");
        this.upsertConversation = db.prepare(`
INSERT INTO conversations (id, title, agent, starting_file, updated_at, parent_id, data, bindings, workspace_folder)
VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
ON CONFLICT (id) DO UPDATE SET
  title = excluded.title,
  agent = excluded.agent,
  starting_file = coalesce(conversations.starting_file, excluded.starting_file),
  updated_at = excluded.updated_at,
  parent_id = excluded.parent_id,
  data = excluded.data,
  bindings = coalesce(excluded.bindings, conversations.bindings)
`);
        this.upsertMessage = db.prepare(`
INSERT INTO messages (conversation_id, position, data) VALUES (?, ?, ?)
ON CONFLICT (conversation_id, position) DO UPDATE SET data = excluded.data
`);
        this.deleteMessage = db.prepare("DELETE FROM messages WHERE conversation_id = ? AND position = ?");
        this.deleteConversationRow = db.prepare("DELETE FROM conversations WHERE id = ?");
        this.deleteConversationsBefore = db.prepare("DELETE FROM conversations WHERE updated_at < ?");
        this.selectConversationData = db.prepare("SELECT id, data FROM conversations WHERE id = ?");
        this.updateConversationData = db.prepare("UPDATE conversations SET data = ? WHERE id = ?");
        this.messageExists = db.prepare("SELECT 1 FROM messages WHERE conversation_id = ? AND position = ?");
        // NOTE(sedivy): Usage messages are a few hundred bytes. octet_length
        // reads the stored size, so larger rows are skipped without being read.
        this.selectUsageMessages = db.prepare(`
SELECT position, data FROM messages
WHERE conversation_id = ? AND octet_length(data) < 4096 AND instr(data, '"usage":') > 0
ORDER BY position
`);
    }
    deleteExpired(expiresBefore) {
        this.deleteConversationsBefore.run(expiresBefore);
    }
    // NOTE(sedivy): Summaries are small, so every conversation fits one page.
    listConversations(_request) {
        const records = [];
        for (const row of this.selectConversations.iterate()) {
            const stored = this.parseConversationData(row);
            if (stored != null) {
                records.push(recordFromRow(row, stored));
            }
        }
        return { items: records };
    }
    // The newest top-level chats that have messages, without their data.
    listRecentChats(limit, expiresBefore) {
        const rows = this.selectRecentChats.all(expiresBefore, limit);
        return rows.map((row) => { var _a, _b; return ({
            id: row.id,
            title: row.title,
            updatedAt: row.updated_at,
            fileURI: (_a = row.starting_file) !== null && _a !== void 0 ? _a : undefined,
            workspace: (_b = row.workspace_folder) !== null && _b !== void 0 ? _b : undefined,
        }); });
    }
    // NOTE: A save only writes the folder of a new chat. It changes when the
    // user picks another one.
    setWorkspaceFolders(folders) {
        this.transaction(() => {
            for (const { id, folder } of folders) {
                this.updateWorkspaceFolder.run(folder !== null && folder !== void 0 ? folder : null, id);
            }
        });
    }
    listWorkspaceEntries() {
        const rows = this.selectWorkspaceEntries.all();
        return rows.map((row) => { var _a, _b; return ({
            id: row.id,
            folder: (_a = row.workspace_folder) !== null && _a !== void 0 ? _a : undefined,
            startingFile: (_b = row.starting_file) !== null && _b !== void 0 ? _b : undefined,
        }); });
    }
    getConversation(request) {
        var _a;
        const row = this.selectConversation.get(request.conversationId);
        if (row == null) {
            return undefined;
        }
        const stored = this.parseConversationData(row);
        if (stored == null) {
            return undefined;
        }
        // NOTE(sedivy): Conversations saved before usage was kept are counted
        // once, the first time they're opened.
        let usage = stored.usage;
        if (usage == null) {
            usage = this.foldStoredUsage(row.id);
            this.updateConversationData.run(JSON.stringify(Object.assign(Object.assign({}, stored), { usage })), row.id);
        }
        return Object.assign(Object.assign({}, recordFromRow(row, stored)), { usage, bindings: (_a = row.bindings) !== null && _a !== void 0 ? _a : undefined });
    }
    // NOTE(sedivy): The cursor is the seq of the oldest message already sent.
    listMessages(request) {
        const { conversationId, cursor } = request;
        const before = cursor == null ? Number.MAX_SAFE_INTEGER : Number(cursor);
        if (!Number.isInteger(before)) {
            throw new Error(`Invalid message cursor ${cursor}`);
        }
        const page = { items: [] };
        let chars = 0;
        for (const row of this.selectMessagesBefore.iterate(conversationId, before)) {
            if (page.items.length >= shared_1.MAX_PAGE_MESSAGES) {
                page.nextCursor = String(page.items[page.items.length - 1].seq);
                break;
            }
            const json = this.loadedMessageJson(conversationId, row);
            if (page.items.length > 0 && chars + json.length > shared_1.MAX_PAGE_CHARS) {
                page.nextCursor = String(page.items[page.items.length - 1].seq);
                break;
            }
            chars += json.length;
            page.items.push({ seq: row.position, json });
        }
        page.items.reverse();
        return page;
    }
    getMessageData(request) {
        const { conversationId, seq } = request;
        const row = this.selectMessage.get(conversationId, seq);
        const message = this.parseStoredMessage(conversationId, seq, row === null || row === void 0 ? void 0 : row.data);
        return (0, shared_1.readStoredMessageData)(message, request);
    }
    // Returns true when the conversation is new.
    // `workspaceFolder` is where a new chat works.
    saveChanges(changes, workspaceFolder) {
        this.transaction(() => {
            var _a;
            var _b, _c, _d, _e;
            const { conversation } = changes;
            // NOTE(sedivy): Usage messages are written once and never change, so
            // only ones the store doesn't have yet add to the totals.
            const row = this.selectConversationData.get(conversation.id);
            let usage;
            if (row == null) {
                usage = (0, shared_1.createConversationUsage)();
            }
            else {
                usage = (_b = (_a = this.parseConversationData(row)) === null || _a === void 0 ? void 0 : _a.usage) !== null && _b !== void 0 ? _b : this.foldStoredUsage(conversation.id);
            }
            for (const message of changes.upsert) {
                if (message.json.includes('"usage":') &&
                    this.messageExists.get(conversation.id, message.seq) == null) {
                    const parsed = this.parseStoredMessage(conversation.id, message.seq, message.json);
                    if ((parsed === null || parsed === void 0 ? void 0 : parsed.usage) != null) {
                        (0, shared_1.addConversationUsage)(usage, parsed.usage);
                    }
                }
            }
            this.upsertConversation.run(conversation.id, conversation.title, agentOfConversation(conversation.data), (_c = changes.startingFile) !== null && _c !== void 0 ? _c : null, Math.round(conversation.updatedAt), (_d = conversation.parentConversationId) !== null && _d !== void 0 ? _d : null, JSON.stringify(Object.assign(Object.assign({}, conversation.data), { usage })), (_e = changes.bindings) !== null && _e !== void 0 ? _e : null, workspaceFolder !== null && workspaceFolder !== void 0 ? workspaceFolder : null);
            for (const message of changes.upsert) {
                let json = message.json;
                // NOTE(sedivy): Loaded images and attachments come back as
                // references, so the stored data goes back in.
                if ((0, shared_1.hasStoredDataReferences)(json)) {
                    const loaded = JSON.parse(json);
                    const stored = this.selectMessage.get(conversation.id, message.seq);
                    (0, shared_1.restoreStoredData)(loaded, this.parseStoredMessage(conversation.id, message.seq, stored === null || stored === void 0 ? void 0 : stored.data));
                    json = JSON.stringify(loaded);
                }
                this.upsertMessage.run(conversation.id, message.seq, json);
            }
            for (const seq of changes.remove) {
                this.deleteMessage.run(conversation.id, seq);
            }
        });
    }
    deleteConversation(request) {
        this.deleteConversationRow.run(request.conversationId);
    }
    close() {
        this.db.close();
    }
    importLegacySessions(legacySessionsDir) {
        var _a;
        // NOTE(sedivy): A file is removed once its conversation is committed, so
        // one that fails stays on disk and is retried on the next start.
        let names;
        try {
            names = node_fs_1.default.readdirSync(legacySessionsDir);
        }
        catch (error) {
            if ((error === null || error === void 0 ? void 0 : error.code) !== "ENOENT") {
                this.warn(`Failed to read ${legacySessionsDir}: ${error}`);
            }
            return;
        }
        for (const name of names) {
            if (!name.endsWith(".json")) {
                continue;
            }
            const id = node_path_1.default.basename(name, ".json");
            const filePath = node_path_1.default.join(legacySessionsDir, name);
            try {
                if (!this.conversationExists.get(id)) {
                    const session = JSON.parse(node_fs_1.default.readFileSync(filePath, "utf8"));
                    (_a = session.updatedAt) !== null && _a !== void 0 ? _a : (session.updatedAt = node_fs_1.default.statSync(filePath).mtimeMs);
                    this.transaction(() => this.importSession(id, session));
                }
                node_fs_1.default.rmSync(filePath);
            }
            catch (error) {
                this.warn(`Failed to import chat session ${filePath}: ${error}`);
            }
        }
        try {
            node_fs_1.default.rmdirSync(legacySessionsDir);
        }
        catch (_b) { }
    }
    importSession(id, session) {
        const { bindings, updatedAt, conversation } = session;
        const { id: _id, title, parentConversationId, messages } = conversation, data = __rest(conversation, ["id", "title", "parentConversationId", "messages"]);
        this.upsertConversation.run(id, title, agentOfConversation(data), null, Math.round(updatedAt), parentConversationId !== null && parentConversationId !== void 0 ? parentConversationId : null, JSON.stringify(data), bindings === undefined ? null : JSON.stringify(bindings), null);
        for (let i = 0; i < messages.length; i++) {
            this.upsertMessage.run(id, i, JSON.stringify(messages[i]));
        }
    }
    // NOTE(sedivy): Only text leaves the worker. Attachments and tool output
    // images become references.
    loadedMessageJson(conversationId, row) {
        const seq = row.position;
        const json = row.data;
        if (json == null) {
            return unavailableJson(seq, shared_1.ChatMessageUnavailable.TooLarge);
        }
        // NOTE(sedivy): Most messages have neither, so they skip the parse.
        if (json.length <= shared_1.MAX_LOADED_MESSAGE_CHARS &&
            !json.includes('"image"') &&
            !json.includes('"files"')) {
            return json;
        }
        const message = this.parseStoredMessage(conversationId, seq, json);
        if (message == null) {
            return unavailableJson(seq, shared_1.ChatMessageUnavailable.Unreadable);
        }
        const loaded = (0, shared_1.prepareStoredMessage)(message, conversationId, seq)
            ? JSON.stringify(message)
            : json;
        if (loaded.length > shared_1.MAX_LOADED_MESSAGE_CHARS) {
            return unavailableJson(seq, shared_1.ChatMessageUnavailable.TooLarge);
        }
        return loaded;
    }
    parseConversationData(row) {
        try {
            return JSON.parse(row.data);
        }
        catch (error) {
            this.warn(`Failed to read conversation ${row.id}: ${error}`);
            return undefined;
        }
    }
    foldStoredUsage(conversationId) {
        const usage = (0, shared_1.createConversationUsage)();
        for (const row of this.selectUsageMessages.iterate(conversationId)) {
            const message = this.parseStoredMessage(conversationId, row.position, row.data);
            if ((message === null || message === void 0 ? void 0 : message.usage) != null) {
                (0, shared_1.addConversationUsage)(usage, message.usage);
            }
        }
        return usage;
    }
    parseStoredMessage(conversationId, seq, json) {
        if (json == null) {
            return undefined;
        }
        try {
            return JSON.parse(json);
        }
        catch (error) {
            this.warn(`Failed to read message ${conversationId}/${seq}: ${error}`);
            return undefined;
        }
    }
    migrate() {
        this.transaction(() => {
            const { user_version: version } = this.db
                .prepare("PRAGMA user_version")
                .get();
            if (version > MIGRATIONS.length) {
                throw new Error(`Chat database version ${version} is newer than this app supports (${MIGRATIONS.length})`);
            }
            if (version === 0) {
                this.db.exec(SCHEMA);
            }
            for (let i = version; i < MIGRATIONS.length; i++) {
                this.db.exec(MIGRATIONS[i]);
            }
            this.db.exec(`PRAGMA user_version = ${MIGRATIONS.length}`);
        });
    }
    transaction(run) {
        this.db.exec("BEGIN IMMEDIATE");
        try {
            run();
            this.db.exec("COMMIT");
        }
        catch (error) {
            this.db.exec("ROLLBACK");
            throw error;
        }
    }
}
exports.ChatDatabase = ChatDatabase;
function recordFromRow(row, stored) {
    var _a, _b;
    const { usage: _usage } = stored, data = __rest(stored, ["usage"]);
    return {
        id: row.id,
        title: row.title,
        parentConversationId: (_a = row.parent_id) !== null && _a !== void 0 ? _a : undefined,
        updatedAt: row.updated_at,
        startingFile: (_b = row.starting_file) !== null && _b !== void 0 ? _b : undefined,
        data,
        messageCount: row.message_count,
        nextSeq: row.max_seq == null ? 0 : row.max_seq + 1,
    };
}
function unavailableJson(seq, reason) {
    return JSON.stringify((0, shared_1.unavailableChatMessage)(seq, reason));
}
function agentOfConversation(data) {
    if (data.modelID == null) {
        return null;
    }
    return (0, shared_1.getAgentTypeFromModelID)(data.modelID).agentType;
}
