"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.DesktopCloudDocument = void 0;
exports.createCloudCanvas = createCloudCanvas;
const node_path_1 = __importDefault(require("node:path"));
const node_url_1 = require("node:url");
const i18n_1 = require("@ha/i18n");
const shared_1 = require("@ha/shared");
const electron_1 = __importDefault(require("electron"));
const cloud_document_save_as_1 = require("./cloud-document-save-as");
const cloud_documents_1 = require("./cloud-documents");
const dialog_messages_1 = require("./dialog-messages");
const file_dialog_1 = require("./file-dialog");
const logger_1 = require("./logger");
const workspace_folders_1 = require("./workspace-folders");
// biome-ignore lint/suspicious/noControlCharactersInRegex: control characters are what this replaces.
const UNSAFE_FILE_NAME_CHARACTERS = /[/\\\u0000-\u001f\u007f]/g;
async function createCloudCanvas(appHost, fileName, signal) {
    var _a, _b, _c;
    let opened;
    try {
        const uri = await (0, cloud_documents_1.createCloudDocumentURI)(appHost, {
            signal,
            workspaceId: (_a = appHost.getCurrentWorkspace()) === null || _a === void 0 ? void 0 : _a.workspaceId,
            name: fileName,
        });
        opened = await (0, cloud_documents_1.openCloudDocument)(uri, appHost, { signal });
        if (!((_b = opened === null || opened === void 0 ? void 0 : opened.editLock) === null || _b === void 0 ? void 0 : _b.held)) {
            throw new Error("The new cloud document couldn't be opened for editing");
        }
        return opened;
    }
    catch (e) {
        await ((_c = opened === null || opened === void 0 ? void 0 : opened.editLock) === null || _c === void 0 ? void 0 : _c.release());
        throw e;
    }
}
/**
 * The OpenCanvas side of a desktop tab whose document lives on OpenCanvas. URIs
 * inside the document's folder are served by the cloud document client; the
 * tab leaves every other URI to the disk.
 */
class DesktopCloudDocument {
    constructor(tab, cloud) {
        var _a, _b, _c, _d;
        this.watchedCloudFiles = new Map();
        /** This window lost the edit lock with changes it couldn't save. */
        this.editLockLost = false;
        this.editLockHandedOver = false;
        /**
         * The tab is closing or handed the lock over: a loss reported now must not
         * discard anything or reload.
         */
        this.editLockDetached = false;
        this.claimingFreeEditLock = false;
        this.recoveringEditLock = false;
        this.handleEditLockChange = () => {
            this.tab.emit("edit-lock-changed");
        };
        this.handleEditLockLost = () => {
            void this.onEditLockLost();
        };
        this.handleEditLockFree = () => {
            void this.claimFreeEditLock();
        };
        this.handleDeleted = () => {
            void this.onDeleted();
        };
        this.tab = tab;
        this.uri = tab.uri;
        this.accountEmail = cloud.accountEmail;
        this.accountSignal = tab.appHost.accountSignal;
        this.client = cloud.client;
        this.canEdit = cloud.details.capabilities.edit;
        this.capabilities = cloud.details.capabilities;
        this.previewVersion = cloud.details.previewVersion;
        this.editLock = cloud.editLock;
        (_a = this.editLock) === null || _a === void 0 ? void 0 : _a.on("change", this.handleEditLockChange);
        (_b = this.editLock) === null || _b === void 0 ? void 0 : _b.on("lost", this.handleEditLockLost);
        (_c = this.editLock) === null || _c === void 0 ? void 0 : _c.on("free", this.handleEditLockFree);
        this.client.on("deleted", this.handleDeleted);
        this.watcher = new shared_1.CloudDocumentWatcher({
            client: cloud.client,
            logger: logger_1.logger,
            editLock: cloud.editLock,
            onAssetsChanged: (paths) => this.notifyCloudFilesChanged(paths),
            onDocumentChanged: (content) => {
                if (this.openedDocument.updateSnapshot(content)) {
                    this.tab.emit("document-content-changed");
                }
            },
        });
        // NOTE: The watcher's sync is the holder's heartbeat, so it starts now,
        // not when the editor is ready: a slow start can't cost the lock. Only
        // the holder writes, so nothing changes under the editor meanwhile.
        if ((_d = this.editLock) === null || _d === void 0 ? void 0 : _d.held) {
            this.watcher.start();
        }
    }
    get openedDocument() {
        const document = this.tab.document();
        if (!document) {
            throw new Error(`${this.uri} has no document`);
        }
        return document;
    }
    get editSessionId() {
        return this.client.editSessionId;
    }
    get canSave() {
        var _a;
        var _b;
        return this.canEdit && ((_b = (_a = this.editLock) === null || _a === void 0 ? void 0 : _a.held) !== null && _b !== void 0 ? _b : true);
    }
    editLockState() {
        if (!this.editLock) {
            return {
                held: false,
                claimable: false,
                canTakeOver: false,
                canEdit: false,
                lost: false,
                claimFailed: false,
            };
        }
        return Object.assign(Object.assign({}, this.editLock.status), { canEdit: this.canEdit, lost: this.editLockLost, claimFailed: this.editLock.claimFailed });
    }
    /**
     * Claims the edit lock for this window, taking it over when asked and
     * allowed, and reopens the editor for editing once it holds it.
     */
    async claimEditLock(takeOver) {
        if (!this.editLock) {
            return this.editLockState();
        }
        const status = await this.editLock.claim(takeOver);
        if (status.held) {
            this.editLockLost = false;
            // NOTE: Catch up with the last commit before the lock moved here, so
            // editing starts from the head; a missed one fails the first commit
            // rather than being written over.
            await this.watcher.pollOnce();
            await this.tab.reloadWindow();
        }
        return this.editLockState();
    }
    /**
     * Nobody edits the document, so this window takes the lock without asking,
     * as it does on open, and reopens for editing. A failure leaves the banner
     * offering to try again; the next sync that finds the lock free tries too.
     */
    async claimFreeEditLock() {
        if (this.editLockDetached ||
            this.claimingFreeEditLock ||
            this.recoveringEditLock) {
            return;
        }
        this.claimingFreeEditLock = true;
        try {
            await this.claimEditLock(false);
        }
        catch (e) {
            logger_1.logger.warn("Failed to start editing the cloud document", e);
        }
        finally {
            this.claimingFreeEditLock = false;
        }
    }
    handOverEditLock() {
        this.editLockHandedOver = true;
        this.detachEditLock();
    }
    /**
     * Stops polling and following the edit lock, for a tab that is closing or
     * handed the lock over. A commit refused meanwhile (its token moved on)
     * then changes nothing here.
     */
    detachEditLock() {
        var _a, _b, _c, _d;
        this.editLockDetached = true;
        this.watcher.stop();
        (_a = this.editLock) === null || _a === void 0 ? void 0 : _a.off("change", this.handleEditLockChange);
        (_b = this.editLock) === null || _b === void 0 ? void 0 : _b.off("lost", this.handleEditLockLost);
        (_c = this.editLock) === null || _c === void 0 ? void 0 : _c.off("free", this.handleEditLockFree);
        (_d = this.editLock) === null || _d === void 0 ? void 0 : _d.dispose();
    }
    async onDeleted() {
        var _a;
        if (this.editLockDetached) {
            return;
        }
        this.detachEditLock();
        (_a = this.tab.document()) === null || _a === void 0 ? void 0 : _a.suspendSerialization();
        this.tab.focusWindow();
        const intl = (0, i18n_1.getIntl)();
        await electron_1.default.dialog.showMessageBox(this.tab.getWindow(), {
            type: "info",
            message: intl.formatMessage(dialog_messages_1.cloudDocumentDeletedMessages.title, {
                name: this.documentFileName,
            }),
            detail: intl.formatMessage(dialog_messages_1.cloudDocumentDeletedMessages.closingDetail),
            buttons: [intl.formatMessage(dialog_messages_1.dialogMessages.ok)],
        });
        await this.tab.discardAndClose();
    }
    /**
     * Another window edits now. Changes not committed can't be anymore, so the
     * document goes back to what the cloud has and reopens read-only.
     */
    async onEditLockLost() {
        // NOTE: A sync in here may find the lock free; claiming it waits until
        // the tab is back on the cloud's content.
        this.recoveringEditLock = true;
        try {
            this.openedDocument.suspendSerialization();
            await this.openedDocument.writesSettled();
            if (this.editLockDetached) {
                return;
            }
            // NOTE: Only a window with changes the cloud doesn't have lost anything.
            this.editLockLost = this.openedDocument.isDirty;
            let content = this.openedDocument.content;
            try {
                // NOTE: Also learns who edits now, for the banner.
                await this.watcher.pollOnce();
                const bytes = await this.client.read(shared_1.CLOUD_DOCUMENT_ROOT_PATH);
                if (bytes) {
                    content = new TextDecoder().decode(bytes);
                }
            }
            catch (e) {
                logger_1.logger.warn("Failed to read the cloud document after losing the lock", e);
            }
            // NOTE: The tab may have started closing while this read.
            if (this.editLockDetached) {
                return;
            }
            this.client.discardStaged();
            this.openedDocument.discardChanges(content);
            this.tab.emit("edit-lock-changed");
            await this.tab.reloadWindow();
        }
        catch (e) {
            logger_1.logger.error("Failed to reopen the tab after losing the edit lock", e);
        }
        finally {
            this.recoveringEditLock = false;
        }
    }
    owns(uri) {
        return this.cloudPath(uri) !== undefined;
    }
    async readFile(uri) {
        const path = this.requirePath(uri);
        const bytes = await this.client.read(path);
        if (!bytes) {
            throw new shared_1.IPCError(shared_1.FileReadErrorCode.NotFound, `${path} does not exist`);
        }
        return bytes;
    }
    async statFile(uri) {
        const exists = await this.client.has(this.requirePath(uri));
        return { exists, isFile: exists };
    }
    async writeFile(uri, contents) {
        const path = this.requirePath(uri);
        // NOTE: A change this window can't save would leave the document dirty
        // for good.
        if (!this.canSave) {
            throw new Error("This document is read-only");
        }
        this.client.stage(path, contents);
        this.openedDocument.markChanged();
        if (this.watchedCloudFiles.has(uri)) {
            this.tab.emit("file-changed", uri);
        }
    }
    watchFile(uri) {
        var _a;
        this.watchedCloudFiles.set(uri, ((_a = this.watchedCloudFiles.get(uri)) !== null && _a !== void 0 ? _a : 0) + 1);
    }
    unwatchFile(uri) {
        const count = this.watchedCloudFiles.get(uri);
        if (count === undefined) {
            return;
        }
        if (count <= 1) {
            this.watchedCloudFiles.delete(uri);
        }
        else {
            this.watchedCloudFiles.set(uri, count - 1);
        }
    }
    async importFiles(files) {
        if (!this.canSave) {
            throw new Error("This document is read-only");
        }
        const result = [];
        let staged = false;
        for (const { kind, fileName, fileContents } of files) {
            const bytes = new Uint8Array(fileContents);
            const { path, exists } = await this.claimImportPath(`${kind}s`, fileName, bytes);
            if (!exists) {
                this.client.stage(path, bytes);
                staged = true;
            }
            result.push({ fileURI: (0, shared_1.cloudDocumentFileURI)(this.uri, path) });
        }
        if (staged) {
            this.openedDocument.markChanged();
        }
        return result;
    }
    commentsState() {
        return {
            canComment: this.capabilities.comment,
            canManage: this.capabilities.edit,
        };
    }
    previewState() {
        var _a;
        const head = this.client.head;
        return {
            enabled: this.canSave,
            stale: head > 0 && ((_a = this.previewVersion) !== null && _a !== void 0 ? _a : 0) < head,
        };
    }
    /**
     * Stores a preview image the editor rendered. Pending edits are committed
     * first so the preview belongs to the version that holds them.
     */
    async setPreview(bytes, contentType) {
        if (!this.canSave) {
            return;
        }
        await this.openedDocument.flush();
        await this.client.setPreview(bytes, contentType);
        this.previewVersion = this.client.head;
    }
    async saveResource(params) {
        if (params === null || params === void 0 ? void 0 : params.saveAs) {
            return this.saveLocalCopy({ inThisTab: true });
        }
        return this.openedDocument.flush();
    }
    /**
     * Save As: writes a local copy of the document and the files it uses, then
     * opens the copy, in this tab or else in the main window. The cloud document
     * stays, with every edit made so far committed.
     */
    async saveLocalCopy({ inThisTab, }) {
        const intl = (0, i18n_1.getIntl)();
        const fileName = this.documentFileName;
        const response = await (0, file_dialog_1.showSaveDialog)(this.tab.getWindow(), {
            title: intl.formatMessage({
                id: "desktop.fileDialog.savePenFileAs",
                defaultMessage: "Save .pen file as…",
            }),
            filters: [
                {
                    name: intl.formatMessage(dialog_messages_1.fileFilterMessages.designFiles),
                    extensions: ["pen"],
                },
            ],
            defaultPath: node_path_1.default.join(electron_1.default.app.getPath("documents"), fileName),
            properties: ["showOverwriteConfirmation", "createDirectory"],
        });
        if (response.canceled) {
            return shared_1.DocumentSaveResult.Cancelled;
        }
        // NOTE: The copy is made from the open document, so a commit that fails
        // here only means the cloud document lags behind the copy.
        const committed = await this.openedDocument.flush();
        if (committed !== shared_1.DocumentSaveResult.Saved &&
            committed !== shared_1.DocumentSaveResult.NothingToSave) {
            logger_1.logger.warn(`The cloud document lags behind its copy: ${(0, shared_1.describeSaveFailure)(committed)}`);
        }
        const targetURI = (0, node_url_1.pathToFileURL)(response.filePath).href;
        const result = await (0, cloud_document_save_as_1.saveCloudDocumentCopy)({
            targetURI,
            documentFolderURI: this.uri.slice(0, this.uri.lastIndexOf("/") + 1),
            serialize: this.tab.serialize,
            read: (uri) => this.tab.readFile(uri),
        });
        if (result !== shared_1.DocumentSaveResult.Saved) {
            await electron_1.default.dialog.showMessageBox(this.tab.getWindow(), {
                type: "error",
                message: intl.formatMessage({
                    id: "desktop.saveFailed.title",
                    defaultMessage: "OpenCanvas couldn't save {name}.",
                }, { name: node_path_1.default.basename(response.filePath) }),
                // NOTE: The cloud document still holds the edits; nothing needs a backup.
                detail: (0, dialog_messages_1.formatSaveFailureDetail)(result, shared_1.DocumentSaveResult.Saved),
                buttons: [intl.formatMessage(dialog_messages_1.dialogMessages.ok)],
            });
            return result;
        }
        // The copy works in the folder it was saved to.
        (0, workspace_folders_1.chooseWorkspaceFolder)(targetURI, undefined);
        this.tab.emit("load-file", inThisTab
            ? {
                fileURI: targetURI,
                zoomToFit: false,
                closeCurrent: true,
                keepCurrentOnFailure: true,
            }
            : { fileURI: targetURI, zoomToFit: false });
        return result;
    }
    /**
     * Closes without asking: the account that opened the document is no longer
     * signed in. Changes that didn't save go to a local copy, or are discarded,
     * as the user picks; the cloud keeps no backup of them.
     */
    async saveAndClose() {
        const result = await this.tab.flushBeforeClose();
        let saved = result === shared_1.DocumentSaveResult.Saved ||
            result === shared_1.DocumentSaveResult.NothingToSave;
        while (!saved && (await this.askToSaveCopy(result))) {
            saved =
                (await this.saveLocalCopy({
                    // If the final cloud save fails during sign-out, open the saved local
                    // copy in a new tab in the main window. Closing the cloud tab can
                    // also close its pop-out window.
                    inThisTab: false,
                })) === shared_1.DocumentSaveResult.Saved;
        }
        if (saved) {
            this.tab.close();
        }
        else {
            await this.tab.discardAndClose();
        }
    }
    async askToSaveCopy(failure) {
        this.tab.focusWindow();
        const intl = (0, i18n_1.getIntl)();
        const { response } = await electron_1.default.dialog.showMessageBox(this.tab.getWindow(), {
            type: "warning",
            message: intl.formatMessage(dialog_messages_1.signedOutSaveMessages.failed, {
                name: this.documentFileName,
            }),
            detail: intl.formatMessage({
                id: "desktop.signedOutSaveFailed.detail",
                defaultMessage: "{cause} This tab closes because the account that opened it is no longer signed in. Save a copy on this computer to keep your changes.",
            }, { cause: (0, dialog_messages_1.formatSaveFailureCause)(failure) }),
            buttons: [
                intl.formatMessage({
                    id: "desktop.signedOutSaveFailed.saveCopy",
                    defaultMessage: "Save a Copy…",
                }),
                intl.formatMessage({
                    id: "desktop.signedOutSaveFailed.discard",
                    defaultMessage: "Discard Changes",
                }),
            ],
            defaultId: 0,
            cancelId: 0,
        });
        return response === 0;
    }
    get documentFileName() {
        return decodeURIComponent(this.uri.slice(this.uri.lastIndexOf("/") + 1));
    }
    /**
     * Renames the document for everyone, then reopens the tab under the new
     * URI, as a renamed file does. Pending edits are committed first, under the
     * old URI.
     */
    async rename(name) {
        const saved = await this.openedDocument.flush();
        if (saved !== shared_1.DocumentSaveResult.Saved &&
            saved !== shared_1.DocumentSaveResult.NothingToSave) {
            throw new Error((0, shared_1.describeSaveFailure)(saved));
        }
        if (!this.isAccountActive) {
            return;
        }
        const renamedURI = await (0, cloud_documents_1.renameCloudDocumentURI)(this.tab.appHost, this.uri, name);
        if (!this.isAccountActive) {
            return;
        }
        if (!renamedURI) {
            throw new Error("This tab is not a cloud document");
        }
        this.tab.emit("document-renamed");
        this.tab.emit("load-file", {
            fileURI: renamedURI,
            zoomToFit: false,
            closeCurrent: true,
            keepCurrentOnFailure: true,
        });
    }
    editorInitialized() {
        this.watcher.start();
    }
    reportOpened(onSettled) {
        return this.client.reportOpened(onSettled);
    }
    get isAccountActive() {
        return !this.accountSignal.aborted;
    }
    // NOTE: Nobody sees a hidden tab, so it stops asking the server for
    // changes and catches up once it is shown again. Saves and edit lock
    // heartbeats go on.
    setShown(shown) {
        if (shown) {
            this.watcher.resume();
        }
        else {
            this.watcher.pause();
        }
    }
    async dispose(closeTab) {
        var _a;
        this.detachEditLock();
        await closeTab();
        this.client.off("deleted", this.handleDeleted);
        // NOTE: Released after the last commit, so someone else can edit at once.
        if (!this.editLockHandedOver) {
            await ((_a = this.editLock) === null || _a === void 0 ? void 0 : _a.release());
        }
    }
    cloudPath(uri) {
        return (0, shared_1.cloudDocumentPath)(uri, this.uri);
    }
    requirePath(uri) {
        const path = this.cloudPath(uri);
        if (path === undefined) {
            throw new Error(`${uri} is not in ${this.uri}`);
        }
        return path;
    }
    notifyCloudFilesChanged(paths) {
        const changed = new Set(paths);
        for (const uri of this.watchedCloudFiles.keys()) {
            const path = this.cloudPath(uri);
            if (path !== undefined && changed.has(path)) {
                this.tab.emit("file-changed", uri);
            }
        }
    }
    /**
     * A path in `folder` for an imported file: its own name, or the same name
     * with a counter when that path already holds different bytes. `exists`
     * says the path already holds these bytes.
     */
    async claimImportPath(folder, fileName, bytes) {
        const safeName = fileName.replace(UNSAFE_FILE_NAME_CHARACTERS, "-").replace(/^\.+/, "") ||
            "file";
        const dot = safeName.lastIndexOf(".");
        const base = dot > 0 ? safeName.substring(0, dot) : safeName;
        const ext = dot > 0 ? safeName.substring(dot) : "";
        for (let counter = 0;; counter++) {
            const path = `${folder}/${counter === 0 ? base : `${base}-${counter}`}${ext}`;
            const existing = await this.client.read(path);
            if (!existing) {
                return { path, exists: false };
            }
            if (equalBytes(existing, bytes)) {
                return { path, exists: true };
            }
        }
    }
}
exports.DesktopCloudDocument = DesktopCloudDocument;
function equalBytes(a, b) {
    if (a.byteLength !== b.byteLength) {
        return false;
    }
    for (let i = 0; i < a.byteLength; i++) {
        if (a[i] !== b[i]) {
            return false;
        }
    }
    return true;
}
