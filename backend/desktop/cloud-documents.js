"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.CloudDocumentSignInRequiredError = exports.NEW_CLOUD_DOCUMENT_FILE_NAME = void 0;
exports.isCloudDocumentURI = isCloudDocumentURI;
exports.isSameCloudDocument = isSameCloudDocument;
exports.cloudDocumentScratchFolder = cloudDocumentScratchFolder;
exports.cloudDocumentFileName = cloudDocumentFileName;
exports.openCloudDocument = openCloudDocument;
exports.cloudDocumentURIForLink = cloudDocumentURIForLink;
exports.createCloudDocumentURI = createCloudDocumentURI;
exports.createCloudCopyDocument = createCloudCopyDocument;
exports.createCloudCopyClient = createCloudCopyClient;
exports.listCloudDashboardDocuments = listCloudDashboardDocuments;
exports.removeCloudDashboardRecents = removeCloudDashboardRecents;
exports.clearCloudDashboardRecents = clearCloudDashboardRecents;
exports.cloudDashboardDocument = cloudDashboardDocument;
exports.renameCloudDocumentURI = renameCloudDocumentURI;
exports.deleteCloudDocumentURI = deleteCloudDocumentURI;
const node_crypto_1 = require("node:crypto");
const node_fs_1 = __importDefault(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const node_util_1 = require("node:util");
const node_zlib_1 = __importDefault(require("node:zlib"));
const schema_1 = require("@ha/schema");
const shared_1 = require("@ha/shared");
const constants_1 = require("./constants");
const logger_1 = require("./logger");
const zstdCompress = (0, node_util_1.promisify)(node_zlib_1.default.zstdCompress);
const zstdDecompress = (0, node_util_1.promisify)(node_zlib_1.default.zstdDecompress);
exports.NEW_CLOUD_DOCUMENT_FILE_NAME = "untitled.pen";
class CloudDocumentSignInRequiredError extends Error {
    constructor() {
        super("Sign in to OpenCanvas to open cloud documents.");
        this.name = "CloudDocumentSignInRequiredError";
    }
}
exports.CloudDocumentSignInRequiredError = CloudDocumentSignInRequiredError;
function isCloudDocumentURI(fileURI) {
    return (0, shared_1.parseCloudDocumentURI)(fileURI, constants_1.WEB_HOSTNAME) !== undefined;
}
function isSameCloudDocument(a, b) {
    var _a;
    const first = (0, shared_1.parseCloudDocumentURI)(a, constants_1.WEB_HOSTNAME);
    return (first !== undefined &&
        first.id === ((_a = (0, shared_1.parseCloudDocumentURI)(b, constants_1.WEB_HOSTNAME)) === null || _a === void 0 ? void 0 : _a.id));
}
/** The folder agents work in for a cloud document. Nothing in it syncs. */
function cloudDocumentScratchFolder(fileURI) {
    const parsed = (0, shared_1.parseCloudDocumentURI)(fileURI, constants_1.WEB_HOSTNAME);
    if (!parsed) {
        throw new Error(`${fileURI} is not a cloud document`);
    }
    return node_path_1.default.join(constants_1.CLOUD_DOCUMENTS_FOLDER, parsed.id);
}
function cloudDocumentFileName(fileURI) {
    var _a;
    return (_a = (0, shared_1.parseCloudDocumentURI)(fileURI, constants_1.WEB_HOSTNAME)) === null || _a === void 0 ? void 0 : _a.fileName;
}
function requireSession(appHost) {
    const session = appHost.getSession();
    if (!(session === null || session === void 0 ? void 0 : session.token)) {
        throw new CloudDocumentSignInRequiredError();
    }
    return session;
}
function requireToken(appHost) {
    const session = requireSession(appHost);
    return () => session.token;
}
function fetchWithSignal(input, init, signal) {
    if (!signal) {
        return fetch(input, init);
    }
    return fetch(input, Object.assign(Object.assign({}, init), { signal: (init === null || init === void 0 ? void 0 : init.signal) ? AbortSignal.any([signal, init.signal]) : signal }));
}
function emptyDocumentContent() {
    const document = {
        version: schema_1.CURRENT_SCHEMA_VERSION,
        children: [],
    };
    return JSON.stringify(document, null, 2);
}
function createClient(options) {
    return new shared_1.CloudDocumentClient({
        origin: constants_1.BACKEND_HOSTNAME,
        shareId: options.shareId,
        editSessionId: options.editSessionId,
        getAuthToken: options.getAuthToken,
        fetch: (input, init) => fetchWithSignal(input, init, options.getSignal()),
        compressPen: async (bytes) => new Uint8Array(await zstdCompress(bytes)),
        decompressPen: async (bytes) => new Uint8Array(await zstdDecompress(bytes)),
    });
}
/**
 * Loads a cloud document for a tab. Returns undefined for any URI that is not
 * a cloud document on `WEB_HOSTNAME`.
 */
async function openCloudDocument(fileURI, appHost, options = {}) {
    var _a;
    const parsed = (0, shared_1.parseCloudDocumentURI)(fileURI, constants_1.WEB_HOSTNAME);
    if (!parsed) {
        return undefined;
    }
    const { signal } = options;
    signal === null || signal === void 0 ? void 0 : signal.throwIfAborted();
    const session = requireSession(appHost);
    let requestSignal = signal;
    const client = createClient({
        shareId: parsed.id,
        editSessionId: (_a = options.editSessionId) !== null && _a !== void 0 ? _a : (0, node_crypto_1.randomUUID)(),
        getAuthToken: () => session.token,
        getSignal: () => requestSignal,
    });
    const storage = new shared_1.CloudDocumentStorage(client, {
        emptyContent: emptyDocumentContent(),
        logger: logger_1.logger,
    });
    let details = await client.load();
    signal === null || signal === void 0 ? void 0 : signal.throwIfAborted();
    let editLock;
    if (details.capabilities.edit) {
        // Let a claim already sent finish so we can release it with the server's token.
        requestSignal = undefined;
        editLock = await claimEditLock(client);
        requestSignal = signal;
    }
    let stopKeepingLock;
    let record;
    try {
        signal === null || signal === void 0 ? void 0 : signal.throwIfAborted();
        stopKeepingLock = (0, shared_1.keepEditLockWhileLoading)({ client, logger: logger_1.logger, editLock });
        // NOTE: Editing starts from the head the lock was claimed at; a commit
        // that landed in between would otherwise be written over.
        const claimedAt = editLock === null || editLock === void 0 ? void 0 : editLock.status.version;
        if (claimedAt !== undefined && claimedAt !== details.version) {
            details = await client.load();
            signal === null || signal === void 0 ? void 0 : signal.throwIfAborted();
        }
        record = await storage.load();
        signal === null || signal === void 0 ? void 0 : signal.throwIfAborted();
        await node_fs_1.default.promises.mkdir(cloudDocumentScratchFolder(fileURI), {
            recursive: true,
        });
        signal === null || signal === void 0 ? void 0 : signal.throwIfAborted();
    }
    catch (e) {
        stopKeepingLock === null || stopKeepingLock === void 0 ? void 0 : stopKeepingLock();
        requestSignal = undefined;
        await (editLock === null || editLock === void 0 ? void 0 : editLock.release());
        throw e;
    }
    stopKeepingLock === null || stopKeepingLock === void 0 ? void 0 : stopKeepingLock();
    // The loaded tab owns the client and can finish saving during sign-out.
    requestSignal = undefined;
    return {
        accountEmail: session.email,
        loadedDocument: {
            fileURI,
            kind: shared_1.DocumentKind.Managed,
            source: shared_1.DocumentSource.File,
            content: record.content,
        },
        client,
        storage,
        details,
        editLock,
    };
}
/**
 * The first window to open a document edits it; the others open read-only
 * until it's free. A failed claim opens read-only too, with a way to retry.
 */
async function claimEditLock(client) {
    const editLock = new shared_1.CloudDocumentEditLock({ client, logger: logger_1.logger });
    try {
        await editLock.claim();
    }
    catch (e) {
        logger_1.logger.warn("Failed to claim the edit lock", e);
    }
    return editLock;
}
async function cloudDocumentURIForLink(link, appHost) {
    if (isCloudDocumentURI(link)) {
        return link;
    }
    const id = (0, shared_1.cloudDocumentIdFromLink)(link);
    if (id === undefined) {
        return undefined;
    }
    const details = await new shared_1.CloudDocumentClient({
        origin: constants_1.BACKEND_HOSTNAME,
        shareId: id,
        getAuthToken: requireToken(appHost),
        compressPen: async (bytes) => new Uint8Array(await zstdCompress(bytes)),
        decompressPen: async (bytes) => new Uint8Array(await zstdDecompress(bytes)),
    }).load();
    return (0, shared_1.cloudDocumentURI)(constants_1.WEB_HOSTNAME, details.shareId, details.fileName);
}
/**
 * Creates an empty cloud document and returns the URI to open it with.
 * Without a workspace it goes to the one OpenCanvas picks by default.
 */
async function createCloudDocumentURI(appHost, options = {}) {
    const info = await (0, shared_1.createCloudDocument)({
        origin: constants_1.BACKEND_HOSTNAME,
        getAuthToken: requireToken(appHost),
        fetch: (input, init) => fetchWithSignal(input, init, options.signal),
        request: Object.assign(Object.assign({}, (options.workspaceId ? { workspaceId: options.workspaceId } : {})), (options.name ? { name: options.name } : {})),
    });
    return (0, shared_1.cloudDocumentURI)(constants_1.WEB_HOSTNAME, info.shareId, info.fileName);
}
/**
 * Creates the document a cloud copy fills. Nobody sees it, and nobody else
 * opens it, until the copy's files are in (`CloudDocumentClient.finishImport`).
 */
async function createCloudCopyDocument(token, options) {
    const info = await (0, shared_1.createCloudDocument)({
        origin: constants_1.BACKEND_HOSTNAME,
        getAuthToken: () => token,
        fetch: (input, init) => fetchWithSignal(input, init, options.signal),
        request: Object.assign({ name: options.name, pending: true }, (options.workspaceId ? { workspaceId: options.workspaceId } : {})),
    });
    return (0, shared_1.cloudDocumentURI)(constants_1.WEB_HOSTNAME, info.shareId, info.fileName);
}
/** A client that fills the document of a cloud copy. */
function createCloudCopyClient(options) {
    const parsed = (0, shared_1.parseCloudDocumentURI)(options.uri, constants_1.WEB_HOSTNAME);
    if (!parsed) {
        throw new Error("Invalid cloud copy URI");
    }
    return createClient({
        shareId: parsed.id,
        getAuthToken: () => options.token,
        getSignal: () => options.signal,
    });
}
async function listCloudDashboardDocuments(appHost, request) {
    const signal = appHost.accountSignal;
    const list = await (0, shared_1.listCloudDocuments)({
        origin: constants_1.BACKEND_HOSTNAME,
        getAuthToken: requireToken(appHost),
        request,
        fetch: (input, init) => fetchWithSignal(input, init, signal),
    });
    signal.throwIfAborted();
    return { documents: list.items.map(cloudDashboardDocument) };
}
async function removeCloudDashboardRecents(appHost, uris) {
    const shareIds = new Set();
    for (const uri of uris) {
        const document = (0, shared_1.parseCloudDocumentURI)(uri, constants_1.WEB_HOSTNAME);
        if (document) {
            shareIds.add(document.id);
        }
    }
    if (shareIds.size > 0) {
        await changeCloudDashboardRecents(appHost, { shareIds: [...shareIds] });
    }
}
function clearCloudDashboardRecents(appHost) {
    return changeCloudDashboardRecents(appHost, { all: true });
}
async function changeCloudDashboardRecents(appHost, request) {
    const signal = appHost.accountSignal;
    await (0, shared_1.removeCloudDocumentRecents)({
        origin: constants_1.BACKEND_HOSTNAME,
        getAuthToken: requireToken(appHost),
        request,
        fetch: (input, init) => fetchWithSignal(input, init, signal),
    });
    signal.throwIfAborted();
}
function cloudDashboardDocument(item) {
    return Object.assign(Object.assign({ uri: (0, shared_1.cloudDocumentURI)(constants_1.WEB_HOSTNAME, item.shareId, item.fileName), kind: shared_1.DocumentKind.Managed, name: (0, shared_1.getDocumentDisplayName)(item.fileName, shared_1.DocumentKind.Managed) }, (item.ownerName ? { folderName: item.ownerName } : {})), { preview: item.previewUrl
            ? { kind: shared_1.DashboardPreviewKind.Snapshot, url: item.previewUrl }
            : { kind: shared_1.DashboardPreviewKind.None }, timestamps: Object.assign({ createdAt: Date.parse(item.createdAt), lastEditedAt: Date.parse(item.updatedAt) }, (item.lastOpenedAt
            ? { lastOpenedAt: Date.parse(item.lastOpenedAt) }
            : {})), cloud: {
            canEdit: item.canEdit,
            isOwner: item.isOwner,
            workspaceId: item.workspaceId,
            workspaceName: item.workspaceName,
            organizationId: item.organizationId,
            organizationName: item.organizationName,
        } });
}
/**
 * Renames a cloud document for everyone and returns its URI under the new
 * name. Undefined when `fileURI` is not a cloud document.
 */
async function renameCloudDocumentURI(appHost, fileURI, name) {
    const parsed = (0, shared_1.parseCloudDocumentURI)(fileURI, constants_1.WEB_HOSTNAME);
    if (!parsed) {
        return undefined;
    }
    const renamed = await (0, shared_1.renameCloudDocument)({
        origin: constants_1.BACKEND_HOSTNAME,
        shareId: parsed.id,
        getAuthToken: requireToken(appHost),
        request: { name },
    });
    return (0, shared_1.cloudDocumentURI)(constants_1.WEB_HOSTNAME, parsed.id, renamed.fileName);
}
async function deleteCloudDocumentURI(appHost, fileURI) {
    const parsed = (0, shared_1.parseCloudDocumentURI)(fileURI, constants_1.WEB_HOSTNAME);
    if (!parsed) {
        return false;
    }
    await (0, shared_1.deleteCloudDocument)({
        origin: constants_1.BACKEND_HOSTNAME,
        shareId: parsed.id,
        getAuthToken: requireToken(appHost),
    });
    return true;
}
