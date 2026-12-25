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
exports.DesktopResourceDevice = void 0;
const fs = __importStar(require("node:fs"));
const fsPromise = __importStar(require("node:fs/promises"));
const path = __importStar(require("node:path"));
const node_url_1 = require("node:url");
const i18n_1 = require("@ha/i18n");
const ipc_1 = require("@ha/ipc");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const chokidar_1 = __importDefault(require("chokidar"));
const electron_1 = __importStar(require("electron"));
const eventemitter3_1 = __importDefault(require("eventemitter3"));
const app_window_1 = require("./app-window");
const browser_previews_1 = require("./browser-previews");
const cloud_documents_1 = require("./cloud-documents");
const computer_use_1 = require("./computer-use");
const config_1 = require("./config");
const constants_1 = require("./constants");
const desktop_cloud_document_1 = require("./desktop-cloud-document");
const dialog_messages_1 = require("./dialog-messages");
const file_dialog_1 = require("./file-dialog");
const file_storage_1 = require("./file-storage");
const load_document_1 = require("./load-document");
const logger_1 = require("./logger");
const managed_documents_1 = require("./managed-documents");
const new_document_1 = require("./new-document");
const quit_state_1 = require("./quit-state");
const rename_1 = require("./rename");
const save_document_as_1 = require("./save-document-as");
const temp_files_1 = require("./temp-files");
const transfer_buffers_1 = require("./transfer-buffers");
const utils_1 = require("./utils");
const workspace_folders_1 = require("./workspace-folders");
const DOCUMENT_TRANSFER_BUFFER_EXPIRY_MS = 5 * 60000;
const crashMessages = (0, i18n_1.defineMessages)({
    reload: {
        id: "desktop.tabCrashed.reloadDetail",
        defaultMessage: "Reload to bring your document back.",
    },
    reloadRecentMissing: {
        id: "desktop.tabCrashed.reloadRecentMissing",
        defaultMessage: "Reload to bring your document back. Your last few seconds of edits may be missing.",
    },
    reloadNothingLost: {
        id: "desktop.tabCrashed.reloadNothingLost",
        defaultMessage: "Reload to bring your document back. None of your edits were lost.",
    },
});
const unsavedChangesMessages = (0, i18n_1.defineMessages)({
    save: { id: "desktop.unsavedChanges.save", defaultMessage: "Save" },
    dontSave: {
        id: "desktop.unsavedChanges.dontSave",
        defaultMessage: "Don't Save",
    },
    discardBackup: {
        id: "desktop.unsavedChanges.discardBackup",
        defaultMessage: "Don't Save and Discard Backup",
    },
    fileDetail: {
        id: "desktop.unsavedChanges.fileDetail",
        defaultMessage: "Your changes will be lost if you don't save them.",
    },
    recoveredDetail: {
        id: "desktop.unsavedChanges.recoveredDetail",
        defaultMessage: "The recovered changes stay in the backup and come back the next time you open this file.",
    },
});
function unsavedChangesDetail(source) {
    switch (source) {
        case shared_1.DocumentSource.File:
            return unsavedChangesMessages.fileDetail;
        case shared_1.DocumentSource.RecoveredBackup:
            return unsavedChangesMessages.recoveredDetail;
        default: {
            const missing = source;
            throw new Error(`Unhandled document source: ${missing}`);
        }
    }
}
var UnsavedChangesChoice;
(function (UnsavedChangesChoice) {
    UnsavedChangesChoice[UnsavedChangesChoice["Save"] = 0] = "Save";
    UnsavedChangesChoice[UnsavedChangesChoice["Discard"] = 1] = "Discard";
    UnsavedChangesChoice[UnsavedChangesChoice["DiscardBackup"] = 2] = "DiscardBackup";
    UnsavedChangesChoice[UnsavedChangesChoice["Cancel"] = 3] = "Cancel";
})(UnsavedChangesChoice || (UnsavedChangesChoice = {}));
class DesktopResourceDevice extends eventemitter3_1.default {
    constructor(appHost, fileURI, loadedDocument, connectedAgents, browserUrl, skillsManager, serialize, appWindow, activeConversationId, chatFolders, cloud) {
        super();
        this.shown = true;
        this.pendingClose = undefined;
        this.closing = false;
        this.shareUploadInProgress = false;
        this.savingBeforeClose = false;
        // NOTE(sedivy): The conversation open in this tab. A page reload or a
        // save-as opens it again.
        this.activeConversationId = undefined;
        this.chatTitle = undefined;
        this.watchedFiles = new Map();
        this.hostSettingsChanged = (settings) => {
            var _a;
            (_a = this.document) === null || _a === void 0 ? void 0 : _a.setFileAutoSaveTarget(fileAutoSaveTarget(settings));
        };
        this.appHost = appHost;
        this.fileURI = fileURI;
        this.browserUrl = browserUrl;
        this.skillsManager = skillsManager;
        this.serialize = serialize;
        this.document = loadedDocument
            ? this.openDocument(loadedDocument, cloud === null || cloud === void 0 ? void 0 : cloud.storage)
            : undefined;
        this.cloudDocument =
            cloud && new desktop_cloud_document_1.DesktopCloudDocument(this.cloudTab(), cloud);
        this.appWindow = appWindow;
        this.activeConversationId = activeConversationId;
        this.chatFolders = chatFolders;
        const initParams = (0, shared_1.getInitParamsForDevice)(this, connectedAgents);
        const view = new electron_1.WebContentsView({
            webPreferences: {
                nodeIntegration: false,
                contextIsolation: true,
                preload: path.join(__dirname, "preload.js"),
                additionalArguments: [`--init-params=${JSON.stringify(initParams)}`],
                webviewTag: true,
            },
        });
        view.setBackgroundColor((0, config_1.getWindowBackgroundColor)(electron_1.default.nativeTheme.shouldUseDarkColors));
        const contents = view.webContents;
        // browser-node-preload.ts forwards canvas gestures to the embedder.
        contents.on("will-attach-webview", (_event, webPreferences, params) => {
            if (params.partition === constants_1.BROWSER_PARTITION) {
                webPreferences.preload = path.join(__dirname, "browser-node-preload.js");
                // NOTE(zaza): this enables the preload script in subframes.
                // See: https://github.com/electron/electron/blob/v44.2.0/shell/renderer/renderer_client_base.cc#L207-L219
                // And despite the name, this will NOT enable node integration in subframes,
                // as node integration is inherited from the main frame, where it's disabled.
                // See: https://github.com/electron/electron/blob/v44.2.0/lib/browser/guest-view-manager.ts#L53-L70
                webPreferences.nodeIntegrationInSubFrames = true;
            }
        });
        contents.setWindowOpenHandler(({ url }) => {
            if (url.startsWith("http://") || url.startsWith("https://")) {
                electron_1.shell.openExternal(url);
                return { action: "deny" };
            }
            return { action: "allow" };
        });
        contents.on("will-prevent-unload", (event) => {
            event.preventDefault();
        });
        contents.on("render-process-gone", async (_event, details) => {
            var _a;
            if (details.reason === "clean-exit") {
                return;
            }
            logger_1.logger.error(`Editor process gone: ${details.reason}`, details);
            Sentry.captureException(new Error(`Editor process gone: ${details.reason}`));
            // NOTE(sedivy): At this point we can't ask the editor to serialize the
            // document so the best option is to back up the latest content we have.
            const document = this.document;
            document === null || document === void 0 ? void 0 : document.suspendSerialization();
            const backupResult = (_a = (await (document === null || document === void 0 ? void 0 : document.writeLastSnapshotOrBackup()))) !== null && _a !== void 0 ? _a : shared_1.DocumentSaveResult.NothingToSave;
            if (contents.isDestroyed() || (0, quit_state_1.isQuitting)()) {
                return;
            }
            const intl = (0, i18n_1.getIntl)();
            let detail;
            if (!(document === null || document === void 0 ? void 0 : document.isDirty)) {
                detail = intl.formatMessage(crashMessages.reload);
            }
            else {
                switch (backupResult) {
                    case shared_1.DocumentSaveResult.Saved:
                    case shared_1.DocumentSaveResult.NothingToSave: {
                        if (document.changeState === shared_1.DocumentChangeState.Unserialized) {
                            detail = intl.formatMessage(crashMessages.reloadRecentMissing);
                        }
                        else {
                            detail = intl.formatMessage(crashMessages.reloadNothingLost);
                        }
                        break;
                    }
                    default: {
                        // NOTE(sedivy): Every other result is a reason the backup couldn't
                        // reach the disk, so this tab is the only place the edits exist.
                        detail = intl.formatMessage({
                            id: "desktop.tabCrashed.backupFailed",
                            defaultMessage: "{cause} Reload to bring your document back. If you close the tab instead, you'll lose your unsaved changes.",
                        }, { cause: (0, dialog_messages_1.formatSaveFailureCause)(backupResult) });
                        break;
                    }
                }
            }
            try {
                this.focusWindow();
                const response = await electron_1.default.dialog.showMessageBox(this.getWindow(), {
                    type: "error",
                    message: intl.formatMessage({
                        id: "desktop.tabCrashed.title",
                        defaultMessage: "OpenCanvas stopped running in {name}.",
                    }, { name: this.getTab().name }),
                    detail,
                    buttons: [
                        intl.formatMessage({
                            id: "desktop.tabCrashed.reload",
                            defaultMessage: "Reload",
                        }),
                        intl.formatMessage(app_window_1.tabMenuMessages.closeTab),
                    ],
                    defaultId: 0,
                    cancelId: 1,
                });
                if (contents.isDestroyed()) {
                    return;
                }
                if (response.response === 0) {
                    contents.reload();
                }
                else {
                    this.close();
                }
            }
            catch (e) {
                // NOTE(sedivy): The backup is already on disk, so a tab that went
                // away under the dialog costs the user nothing.
                logger_1.logger.error("Failed to ask about the tab that stopped running", e);
                Sentry.captureException(e);
            }
        });
        appHost.hostSettings.on("changed", this.hostSettingsChanged);
        contents.on("destroyed", () => {
            this.appHost.hostSettings.off("changed", this.hostSettingsChanged);
            this.closing = true;
            this.emit("closed");
        });
        contents.on("did-navigate", () => {
            var _a;
            (_a = this.document) === null || _a === void 0 ? void 0 : _a.suspendSerialization();
        });
        contents.on("did-finish-load", () => {
            // Reset zoom level for users who may got stuck on incorrect zoom levels.
            contents.setZoomLevel(0);
        });
        this.view = view;
    }
    getView() {
        return this.view;
    }
    getWebContents() {
        return this.view.webContents;
    }
    getWindow() {
        return this.appWindow.getWindow();
    }
    get cloud() {
        return this.cloudDocument;
    }
    cloudTab() {
        return {
            uri: this.fileURI,
            appHost: this.appHost,
            serialize: this.serialize,
            document: () => this.document,
            emit: (...args) => this.emit(...args),
            readFile: (uri) => this.readFile(uri),
            getWindow: () => this.getWindow(),
            focusWindow: () => this.focusWindow(),
            reloadWindow: () => this.reloadWindow(),
            flushBeforeClose: () => this.flushBeforeClose(),
            close: () => this.close(),
            discardAndClose: () => this.discardAndClose(),
        };
    }
    openDocument(loadedDocument, storage) {
        const document = new shared_1.OpenDocument(logger_1.logger, storage !== null && storage !== void 0 ? storage : new file_storage_1.FileStorage(loadedDocument), loadedDocument, this.serialize, fileAutoSaveTarget(this.appHost.hostSettings.settings));
        document.on("state-changed", () => {
            this.emit("document-state-changed");
        });
        document.on("auto-save-failed", (failure) => {
            this.emit("auto-save-failed", failure);
        });
        document.on("error", (err) => {
            Sentry.captureException(err);
        });
        return document;
    }
    async attachDocument(request) {
        if (this.document) {
            throw new Error(`${this.fileURI} already has a document`);
        }
        if (request.kind === shared_1.AttachDocumentKind.New &&
            request.location === shared_1.CanvasLocation.Cloud &&
            this.appHost.getSession() != null) {
            await this.attachCloudCanvas(request.fileName);
            return;
        }
        let fileURI;
        switch (request.kind) {
            case shared_1.AttachDocumentKind.New: {
                fileURI = await this.createChatDocument(request.fileName != null &&
                    (0, shared_1.isValidDocumentFileName)(request.fileName, process.platform === "win32")
                    ? request.fileName
                    : undefined);
                break;
            }
            case shared_1.AttachDocumentKind.Existing: {
                fileURI = request.uri;
                break;
            }
            default: {
                const missing = request;
                throw new Error(`Unhandled attach request: ${JSON.stringify(missing)}`);
            }
        }
        let loadedDocument;
        try {
            loadedDocument = await (0, load_document_1.loadDocument)(fileURI);
            if (this.closing) {
                throw new Error(`Document closed: ${this.fileURI}`);
            }
        }
        catch (e) {
            if (request.kind === shared_1.AttachDocumentKind.New) {
                try {
                    if ((0, utils_1.isManagedDocumentURI)(fileURI)) {
                        await (0, managed_documents_1.deleteManagedDocument)(fileURI);
                    }
                    else {
                        await fs.promises.rm((0, node_url_1.fileURLToPath)(fileURI), { force: true });
                    }
                }
                catch (removeError) {
                    logger_1.logger.error(`Failed to remove the unused ${fileURI}`, removeError);
                    Sentry.captureException(removeError);
                }
            }
            throw e;
        }
        this.takeDocument(loadedDocument, request.kind === shared_1.AttachDocumentKind.New);
    }
    async attachCloudCanvas(fileName) {
        var _a;
        const signal = this.appHost.accountSignal;
        let opened;
        try {
            opened = await (0, desktop_cloud_document_1.createCloudCanvas)(this.appHost, fileName, signal);
            if (this.closing) {
                throw new Error(`Document closed: ${this.fileURI}`);
            }
            if (signal.aborted) {
                throw new Error("The account that created the document signed out");
            }
        }
        catch (e) {
            await ((_a = opened === null || opened === void 0 ? void 0 : opened.editLock) === null || _a === void 0 ? void 0 : _a.release());
            throw new Error(`The cloud canvas couldn't be created (${e instanceof Error ? e.message : String(e)}), so there is no canvas to work on. Don't work in another document instead. Tell the user it failed and why.`, { cause: e });
        }
        this.takeDocument(opened.loadedDocument, true, opened);
    }
    takeDocument(loadedDocument, isNew, cloud) {
        const chatWorkspace = this.getAgentWorkspace();
        this.fileURI = loadedDocument.fileURI;
        this.document = this.openDocument(loadedDocument, cloud === null || cloud === void 0 ? void 0 : cloud.storage);
        if (cloud) {
            this.cloudDocument = new desktop_cloud_document_1.DesktopCloudDocument(this.cloudTab(), cloud);
            if (!this.shown) {
                this.cloudDocument.setShown(false);
            }
        }
        // A new document keeps the chat's folder.
        if (isNew) {
            (0, workspace_folders_1.chooseWorkspaceFolder)(this.fileURI, chatWorkspace.folder);
        }
        this.emit("document-attached");
        this.agentWorkspaceChanged(chatWorkspace);
        this.emit("document-state-changed");
    }
    async createChatDocument(fileName) {
        const { folder } = this.getAgentWorkspace();
        if (folder == null) {
            return (0, managed_documents_1.createManagedDocument)(undefined, fileName);
        }
        try {
            return await (0, new_document_1.createDocumentInFolder)(folder, fileName);
        }
        catch (e) {
            logger_1.logger.warn(`Failed to create a document in ${folder}`, e);
            return (0, managed_documents_1.createManagedDocument)(undefined, fileName);
        }
    }
    focusWindow() {
        this.appWindow.activate(this);
    }
    getAppWindow() {
        return this.appWindow;
    }
    setAppWindow(appWindow) {
        this.appWindow = appWindow;
    }
    /**
     * The tab became visible, or hidden: it is the active tab of a window that
     * is shown and not minimized. Nothing to do for a document on disk.
     */
    setShown(shown) {
        var _a;
        this.shown = shown;
        (_a = this.cloud) === null || _a === void 0 ? void 0 : _a.setShown(shown);
    }
    refreshTab() {
        this.appWindow.refreshTabs();
    }
    setChatTitle(title) {
        if (title !== this.chatTitle) {
            this.chatTitle = title;
            this.refreshTab();
        }
    }
    getTab() {
        const document = this.document;
        if (!document) {
            return {
                id: this.fileURI,
                name: this.chatTitle || (0, utils_1.chatTabName)(),
                canRename: this.chatTitle != null,
                workspaceFolder: this.getAgentWorkspace().folder,
            };
        }
        const isBundled = document.kind === shared_1.DocumentKind.Bundled;
        return Object.assign({ id: this.fileURI, name: document.displayName, canRename: !isBundled && document.autoSaveTarget !== shared_1.AutoSaveTarget.None, document: {
                kind: document.kind,
                source: document.source,
                isDirty: document.isDirty,
                isReadonly: isBundled || document.autoSaveTarget === shared_1.AutoSaveTarget.None,
                autoSaveTarget: document.autoSaveTarget,
            }, workspaceFolder: this.getAgentWorkspace().folder }, (this.savingBeforeClose ? { isSaving: true } : {}));
    }
    getRepresentedFilename() {
        return this.fileURI.startsWith("file:")
            ? (0, node_url_1.fileURLToPath)(this.fileURI)
            : undefined;
    }
    getResourceURI() {
        return this.fileURI;
    }
    requestClose() {
        if (this.closing) {
            return Promise.resolve(true);
        }
        if (this.pendingClose == null) {
            this.pendingClose = this.performClose();
        }
        return this.pendingClose;
    }
    async performClose() {
        try {
            const approved = await this.confirmClose();
            if (approved || this.closing) {
                this.close();
                return true;
            }
            return false;
        }
        catch (e) {
            if (this.closing) {
                return true;
            }
            logger_1.logger.error("Failed to run the checks for closing the window", e);
            Sentry.captureException(e);
            return false;
        }
        finally {
            this.pendingClose = undefined;
        }
    }
    close() {
        if (!this.closing && !this.view.webContents.isDestroyed()) {
            this.closing = true;
            this.view.webContents.close();
        }
    }
    /**
     * Saves what it can, then closes without asking. Cloud tabs, the ones closed
     * this way when the account changes, ask about changes that don't save.
     */
    async saveAndClose() {
        if (this.cloud) {
            await this.cloud.saveAndClose();
            return;
        }
        try {
            await this.flushBeforeClose();
        }
        catch (e) {
            logger_1.logger.error("Failed to save before closing", e);
        }
        this.close();
    }
    /**
     * Reports the close-time save until the tab closes or the save fails.
     */
    async flushBeforeClose() {
        const document = this.document;
        if (!document) {
            return shared_1.DocumentSaveResult.NothingToSave;
        }
        this.setSavingBeforeClose(true);
        let saved = false;
        try {
            const result = await document.flush();
            saved =
                result === shared_1.DocumentSaveResult.Saved ||
                    result === shared_1.DocumentSaveResult.NothingToSave;
            return result;
        }
        finally {
            // NOTE: A saved tab closes next and keeps showing it until then.
            if (!saved) {
                this.setSavingBeforeClose(false);
            }
        }
    }
    setSavingBeforeClose(saving) {
        if (this.savingBeforeClose !== saving) {
            this.savingBeforeClose = saving;
            this.emit("document-state-changed");
        }
    }
    async discardAndClose() {
        var _a;
        await ((_a = this.document) === null || _a === void 0 ? void 0 : _a.closeDiscardingChanges(shared_1.BackupOnClose.DiscardBackup));
        this.close();
    }
    async confirmClose() {
        if (this.shareUploadInProgress) {
            this.focusWindow();
            const intl = (0, i18n_1.getIntl)();
            const response = await electron_1.default.dialog.showMessageBox(this.getWindow(), {
                type: "warning",
                message: intl.formatMessage({
                    id: "desktop.uploadInProgress.title",
                    defaultMessage: "A snapshot upload is still in progress.",
                }),
                detail: intl.formatMessage({
                    id: "desktop.uploadInProgress.detail",
                    defaultMessage: "Quitting now will leave an incomplete snapshot. The share link may not work until you publish again.",
                }),
                buttons: [
                    intl.formatMessage({
                        id: "desktop.uploadInProgress.stay",
                        defaultMessage: "Stay",
                    }),
                    intl.formatMessage({
                        id: "desktop.uploadInProgress.quitAnyway",
                        defaultMessage: "Quit Anyway",
                    }),
                ],
                defaultId: 0,
                cancelId: 0,
            });
            if (response.response === 0) {
                return false;
            }
        }
        // NOTE(sedivy): A crashed renderer can't serialize. The crash handler
        // already persisted the latest content it had.
        const rendererGone = this.view.webContents.isDestroyed() || this.view.webContents.isCrashed();
        const document = this.document;
        if (!rendererGone && (document === null || document === void 0 ? void 0 : document.isDirty)) {
            switch (document.autoSaveTarget) {
                // NOTE(sedivy): Auto-save already keeps the document's own file
                // up to date, so there is nothing to ask about.
                case shared_1.AutoSaveTarget.DocumentFile: {
                    const saveResult = await this.flushBeforeClose();
                    switch (saveResult) {
                        case shared_1.DocumentSaveResult.Saved:
                        case shared_1.DocumentSaveResult.NothingToSave: {
                            break;
                        }
                        default: {
                            this.focusWindow();
                            const response = await electron_1.default.dialog.showMessageBox(this.getWindow(), {
                                type: "warning",
                                message: (0, i18n_1.getIntl)().formatMessage({
                                    id: "desktop.closeSaveFailed.title",
                                    defaultMessage: "OpenCanvas couldn't save your changes.",
                                }),
                                detail: (0, i18n_1.getIntl)().formatMessage({
                                    id: "desktop.closeSaveFailed.detail",
                                    defaultMessage: "{cause} Closing this tab will lose your unsaved changes.",
                                }, { cause: (0, dialog_messages_1.formatSaveFailureCause)(saveResult) }),
                                buttons: [
                                    (0, i18n_1.getIntl)().formatMessage({
                                        id: "desktop.closeSaveFailed.keepOpen",
                                        defaultMessage: "Keep Open",
                                    }),
                                    (0, i18n_1.getIntl)().formatMessage({
                                        id: "desktop.closeSaveFailed.closeAnyway",
                                        defaultMessage: "Close Anyway",
                                    }),
                                ],
                                defaultId: 0,
                                cancelId: 0,
                            });
                            if (response.response === 0) {
                                return false;
                            }
                            break;
                        }
                    }
                    break;
                }
                // NOTE(sedivy): There is no auto-save, ask the user about their unsaved changes.
                case shared_1.AutoSaveTarget.BackupFile: {
                    const choice = await this.confirmUnsavedChanges(document);
                    switch (choice) {
                        case UnsavedChangesChoice.Save: {
                            const saveResult = await this.saveResource();
                            if (saveResult !== shared_1.DocumentSaveResult.Saved) {
                                // NOTE(sedivy): The user was prompted to save, but the save failed. Don't close the window.
                                return false;
                            }
                            break;
                        }
                        case UnsavedChangesChoice.Discard: {
                            await document.closeDiscardingChanges(shared_1.BackupOnClose.KeepBackup);
                            break;
                        }
                        case UnsavedChangesChoice.DiscardBackup: {
                            await document.closeDiscardingChanges(shared_1.BackupOnClose.DiscardBackup);
                            break;
                        }
                        case UnsavedChangesChoice.Cancel: {
                            // NOTE(sedivy): Stop the close attempt.
                            return false;
                        }
                        default: {
                            const missing = choice;
                            logger_1.logger.error(`Unhandled unsaved changes choice: ${missing}`);
                            return false;
                        }
                    }
                    break;
                }
                case shared_1.AutoSaveTarget.None: {
                    // NOTE(sedivy): A document that auto-saves nowhere is read only,
                    // so there is nothing of the user's to protect when it closes.
                    break;
                }
                default: {
                    const missing = document.autoSaveTarget;
                    logger_1.logger.error(`Unhandled auto-save target: ${missing}`);
                    break;
                }
            }
        }
        return true;
    }
    getDeviceId() {
        return this.appHost.getDeviceId();
    }
    getHostVersion() {
        return this.appHost.getHostVersion();
    }
    getDocumentState() {
        const document = this.document;
        if (!document) {
            return undefined;
        }
        return {
            fileURI: this.fileURI,
            isDirty: document.isDirty,
            kind: document.kind,
            source: document.source,
        };
    }
    getLoadDocumentContent() {
        if (!this.document) {
            throw new Error(`${this.fileURI} has no document`);
        }
        const bufferId = (0, transfer_buffers_1.stageTransferBuffer)(this.document.content, {
            expiresInMs: DOCUMENT_TRANSFER_BUFFER_EXPIRY_MS,
        });
        return {
            content: {
                kind: shared_1.DocumentContentKind.URL,
                url: `${constants_1.APP_PROTOCOL}://${constants_1.TRANSFER_BUFFER_URL_HOST}/${bufferId}`,
            },
            source: this.document.source,
        };
    }
    onDocumentStateChanged(listener) {
        this.on("document-state-changed", listener);
    }
    getShareUploadInProgress() {
        return this.shareUploadInProgress;
    }
    setShareUploadInProgress(inProgress) {
        this.shareUploadInProgress = inProgress;
    }
    async confirmUnsavedChanges(document) {
        var _a;
        // NOTE(sedivy): Bundled design system files are read only.
        if (document.kind === shared_1.DocumentKind.Bundled) {
            return UnsavedChangesChoice.Discard;
        }
        this.focusWindow();
        const intl = (0, i18n_1.getIntl)();
        const source = document.source;
        const buttons = [
            intl.formatMessage(unsavedChangesMessages.save),
            intl.formatMessage(unsavedChangesMessages.dontSave),
        ];
        const choices = [UnsavedChangesChoice.Save, UnsavedChangesChoice.Discard];
        switch (source) {
            case shared_1.DocumentSource.RecoveredBackup: {
                buttons.push(intl.formatMessage(unsavedChangesMessages.discardBackup));
                choices.push(UnsavedChangesChoice.DiscardBackup);
                break;
            }
            case shared_1.DocumentSource.File: {
                break;
            }
            default: {
                const missing = source;
                logger_1.logger.error(`Unhandled document source: ${missing}`);
                break;
            }
        }
        buttons.push(intl.formatMessage(dialog_messages_1.dialogMessages.cancel));
        choices.push(UnsavedChangesChoice.Cancel);
        const response = await electron_1.default.dialog.showMessageBox(this.getWindow(), {
            type: "warning",
            message: intl.formatMessage({
                id: "desktop.unsavedChanges.title",
                defaultMessage: "Do you want to save the changes you made to {name}?",
            }, { name: document.displayName }),
            buttons,
            detail: intl.formatMessage(unsavedChangesDetail(source)),
            defaultId: 0,
            cancelId: buttons.length - 1,
        });
        return (_a = choices[response.response]) !== null && _a !== void 0 ? _a : UnsavedChangesChoice.Cancel;
    }
    getSession() {
        return this.appHost.getSession();
    }
    setSession(email, token) {
        this.appHost.setSession(email, token);
    }
    getLastOnlineAt() {
        return this.appHost.getLastOnlineAt();
    }
    setLastOnlineAt(timestamp) {
        this.appHost.setLastOnlineAt(timestamp);
    }
    getHostSettings() {
        return this.appHost.getHostSettings();
    }
    setHostSettings(update) {
        this.appHost.setHostSettings(update);
    }
    getCurrentWorkspace() {
        return this.appHost.getCurrentWorkspace();
    }
    setCurrentWorkspace(selection) {
        this.appHost.setCurrentWorkspace(selection);
    }
    async pickSnapshotExtractDirectory() {
        const result = await (0, file_dialog_1.showOpenDialog)(this.getWindow(), {
            properties: ["openDirectory", "createDirectory"],
            title: (0, i18n_1.getIntl)().formatMessage({
                id: "desktop.fileDialog.snapshotFolder",
                defaultMessage: "Choose folder to extract snapshot",
            }),
        });
        if (result.canceled || result.filePaths.length === 0) {
            return { cancelled: true };
        }
        return { cancelled: false, directoryPath: result.filePaths[0] };
    }
    async writeSnapshotImport(destinationDir, items, rootPenRelativePath) {
        const entries = items.map((item) => ({
            relativePath: item.relativePath,
            data: item.data instanceof Uint8Array
                ? item.data
                : new Uint8Array(item.data),
        }));
        for (const entry of entries) {
            const outputPath = path.join(destinationDir, entry.relativePath);
            await fsPromise.mkdir(path.dirname(outputPath), { recursive: true });
            await fsPromise.writeFile(outputPath, entry.data);
        }
        const rootFilePath = path.join(destinationDir, rootPenRelativePath);
        return { rootFilePath };
    }
    async readFile(uri) {
        var _a;
        if ((_a = this.cloud) === null || _a === void 0 ? void 0 : _a.owns(uri)) {
            return this.cloud.readFile(uri);
        }
        const resolvedPath = this.resolveFilePath(uri);
        let data;
        try {
            data = await fs.promises.readFile(resolvedPath);
        }
        catch (error) {
            const code = error === null || error === void 0 ? void 0 : error.code;
            const message = error instanceof Error ? error.message : String(error);
            switch (code) {
                case "ENOENT": {
                    throw new shared_1.IPCError(shared_1.FileReadErrorCode.NotFound, message);
                }
                case "EACCES":
                case "EPERM": {
                    throw new shared_1.IPCError(shared_1.FileReadErrorCode.NotPermitted, message);
                }
                case "EISDIR": {
                    throw new shared_1.IPCError(shared_1.FileReadErrorCode.IsFolder, message);
                }
                default: {
                    throw error;
                }
            }
        }
        return new Uint8Array(data);
    }
    async rename(uri, name) {
        if (this.cloud) {
            return this.cloud.rename(name);
        }
        if (!this.document) {
            throw new Error("Only files on disk can be renamed");
        }
        const renamedURI = await (0, rename_1.renameDocument)(uri, name, this.document);
        this.emit("document-renamed");
        this.emit("load-file", {
            fileURI: renamedURI,
            zoomToFit: false,
            closeCurrent: true,
        });
    }
    async statFile(uri) {
        var _a;
        if ((_a = this.cloud) === null || _a === void 0 ? void 0 : _a.owns(uri)) {
            return this.cloud.statFile(uri);
        }
        const resolvedPath = this.resolveFilePath(uri);
        try {
            const stats = await fs.promises.stat(resolvedPath);
            return {
                exists: true,
                isFile: stats.isFile(),
                mtimeMs: stats.mtimeMs,
            };
        }
        catch (error) {
            if (error &&
                typeof error === "object" &&
                "code" in error &&
                error.code === "ENOENT") {
                return { exists: false, isFile: false };
            }
            throw error;
        }
    }
    watchFile(uri) {
        var _a;
        if ((_a = this.cloud) === null || _a === void 0 ? void 0 : _a.owns(uri)) {
            this.cloud.watchFile(uri);
            return;
        }
        const existing = this.watchedFiles.get(uri);
        if (existing != null) {
            existing.refCount++;
            return;
        }
        if (!uri.startsWith("file:")) {
            return;
        }
        const fsPath = (0, node_url_1.fileURLToPath)(uri);
        const watcher = chokidar_1.default.watch(fsPath, {
            persistent: true,
            ignoreInitial: true,
            awaitWriteFinish: {
                stabilityThreshold: 100,
                pollInterval: 50,
            },
        });
        this.watchedFiles.set(uri, { refCount: 1, watcher });
        watcher.on("all", () => {
            this.emit("file-changed", uri);
        });
        watcher.on("error", (e) => {
            logger_1.logger.warn(`File watcher error for ${fsPath}`, e);
        });
    }
    unwatchFile(uri) {
        var _a;
        if ((_a = this.cloud) === null || _a === void 0 ? void 0 : _a.owns(uri)) {
            this.cloud.unwatchFile(uri);
            return;
        }
        const entry = this.watchedFiles.get(uri);
        if (entry == null) {
            return;
        }
        entry.refCount--;
        if (entry.refCount > 0) {
            return;
        }
        entry.watcher.close();
        this.watchedFiles.delete(uri);
    }
    async writeFile(uri, contents) {
        var _a;
        if ((_a = this.cloud) === null || _a === void 0 ? void 0 : _a.owns(uri)) {
            return this.cloud.writeFile(uri, contents);
        }
        const resolvedPath = this.resolveFilePath(uri);
        await fs.promises.mkdir(path.dirname(resolvedPath), { recursive: true });
        await fs.promises.writeFile(resolvedPath, contents);
    }
    async pickSavePath(options) {
        var _a;
        let defaultPath = options.defaultPath;
        if (!path.isAbsolute(defaultPath)) {
            defaultPath = path.join(this.getResourceFolderPath(), defaultPath);
        }
        let filePath;
        if (!options.askUser && ((_a = this.document) === null || _a === void 0 ? void 0 : _a.kind) !== shared_1.DocumentKind.Bundled) {
            filePath = defaultPath;
        }
        else {
            const response = await (0, file_dialog_1.showSaveDialog)(this.getWindow(), {
                title: options.title,
                defaultPath,
                buttonLabel: options.buttonLabel,
                filters: options.filters,
                properties: ["showOverwriteConfirmation", "createDirectory"],
            });
            if (!response.canceled) {
                filePath = response.filePath;
            }
        }
        if (filePath != null) {
            return (0, node_url_1.pathToFileURL)(filePath).toString();
        }
    }
    async saveResource(params) {
        if (this.cloud) {
            return this.cloud.saveResource(params);
        }
        let targetURI;
        let currentPath;
        let dialogDefaultPath;
        const document = this.document;
        if (!document) {
            return shared_1.DocumentSaveResult.NothingToSave;
        }
        switch (document.kind) {
            case shared_1.DocumentKind.File: {
                currentPath = (0, node_url_1.fileURLToPath)(this.fileURI);
                dialogDefaultPath = currentPath;
                if (!(params === null || params === void 0 ? void 0 : params.saveAs)) {
                    targetURI = this.fileURI;
                }
                break;
            }
            case shared_1.DocumentKind.Managed: {
                currentPath = (0, node_url_1.fileURLToPath)(this.fileURI);
                dialogDefaultPath = path.join(electron_1.default.app.getPath("documents"), path.basename(currentPath));
                if (!(params === null || params === void 0 ? void 0 : params.saveAs)) {
                    targetURI = this.fileURI;
                }
                break;
            }
            case shared_1.DocumentKind.Bundled: {
                currentPath = undefined;
                dialogDefaultPath = path.join(electron_1.default.app.getPath("documents"), path.basename((0, utils_1.getBundledDocumentPath)(this.fileURI)));
                // NOTE(sedivy): Bundled files are read only, so they always need a new location.
                targetURI = undefined;
                break;
            }
            default: {
                const missing = document.kind;
                logger_1.logger.error(`Unhandled document kind: ${missing}`);
                return shared_1.DocumentSaveResult.Cancelled;
            }
        }
        // NOTE(sedivy): The document is moving to a new file. Ask the user where to save it.
        if (targetURI == null) {
            const response = await (0, file_dialog_1.showSaveDialog)(this.getWindow(), {
                title: (0, i18n_1.getIntl)().formatMessage({
                    id: "desktop.fileDialog.savePenFileAs",
                    defaultMessage: "Save .pen file as…",
                }),
                filters: [
                    {
                        name: (0, i18n_1.getIntl)().formatMessage(dialog_messages_1.fileFilterMessages.designFiles),
                        extensions: ["pen"],
                    },
                ],
                defaultPath: dialogDefaultPath,
                properties: ["showOverwriteConfirmation", "createDirectory"],
            });
            if (response.canceled) {
                return shared_1.DocumentSaveResult.Cancelled;
            }
            targetURI = (0, node_url_1.pathToFileURL)(response.filePath).href;
        }
        const targetPath = (0, node_url_1.fileURLToPath)(targetURI);
        let saveResult;
        if (targetPath === currentPath) {
            // NOTE(sedivy): Saving into the same file. Just do a simple save.
            saveResult = await document.saveTo(this.fileURI);
        }
        else {
            // NOTE(sedivy): Saving into a different file. Dependencies will need to be
            // copied if the destination is outside the workspace.
            const workspace = this.getAgentWorkspace();
            // NOTE(sedivy): If the target path is a child of the current workspace, we
            // can keep it. Target path outside the workspace will be its own workspace.
            const newWorkspacePath = workspace.folder != null && (0, utils_1.isPathInside)(targetPath, workspace.folder)
                ? workspace.folder
                : path.dirname(targetPath);
            // NOTE: A draft keeps its files in its own folder, also when the user
            // picked a workspace folder for it.
            const currentWorkspacePath = document.kind === shared_1.DocumentKind.File && workspace.folder != null
                ? workspace.folder
                : this.getResourceFolderPath();
            document.suspendSerialization();
            await document.writesSettled();
            saveResult = await (0, save_document_as_1.saveDocumentAs)({
                documentKind: document.kind,
                sourceWorkspacePath: currentWorkspacePath,
                targetURI,
                targetWorkspacePath: newWorkspacePath,
                serialize: this.serialize,
            });
            if (saveResult === shared_1.DocumentSaveResult.Saved) {
                await document.closeDiscardingChanges(shared_1.BackupOnClose.DiscardBackup);
                // A draft keeps the folder the user picked for it, wherever it is
                // saved.
                const savedWorkspacePath = document.kind === shared_1.DocumentKind.Managed && workspace.folder != null
                    ? workspace.folder
                    : newWorkspacePath;
                (0, workspace_folders_1.chooseWorkspaceFolder)(targetURI, savedWorkspacePath);
                switch (document.kind) {
                    case shared_1.DocumentKind.Managed: {
                        // NOTE(sedivy): A managed document is always deleted after a "save-as" operation.
                        for (const entry of this.watchedFiles.values()) {
                            await entry.watcher.close();
                        }
                        this.watchedFiles.clear();
                        try {
                            await (0, managed_documents_1.deleteManagedDocument)(this.fileURI);
                        }
                        catch (e) {
                            logger_1.logger.error(`Failed to remove the draft ${this.fileURI}`, e);
                            Sentry.captureException(e);
                        }
                        break;
                    }
                    case shared_1.DocumentKind.File:
                    case shared_1.DocumentKind.Bundled: {
                        break;
                    }
                    default: {
                        const missing = document.kind;
                        logger_1.logger.error(`Unhandled document kind: ${missing}`);
                        break;
                    }
                }
                this.emit("load-file", {
                    fileURI: targetURI,
                    zoomToFit: false,
                    closeCurrent: true,
                });
            }
            else {
                document.resumeSerialization();
            }
        }
        if (saveResult !== shared_1.DocumentSaveResult.Saved) {
            // NOTE(sedivy): We have failed to save the document. Our only option is to backup the latest content.
            const backupResult = await document.writeLastSnapshotOrBackup();
            await electron_1.default.dialog.showMessageBox(this.getWindow(), {
                type: "error",
                message: (0, i18n_1.getIntl)().formatMessage({
                    id: "desktop.saveFailed.title",
                    defaultMessage: "OpenCanvas couldn't save {name}.",
                }, { name: path.basename(targetPath) }),
                detail: (0, dialog_messages_1.formatSaveFailureDetail)(saveResult, backupResult),
                buttons: [(0, i18n_1.getIntl)().formatMessage(dialog_messages_1.dialogMessages.ok)],
            });
        }
        return saveResult;
    }
    loadFile(fileURI) {
        this.emit("load-file", { fileURI, zoomToFit: true });
    }
    fileChanged() {
        var _a;
        (_a = this.document) === null || _a === void 0 ? void 0 : _a.markChanged();
    }
    /**
     * Saves the document before it is copied to the cloud, the way it is saved
     * anyway: an auto-saved one without asking, a hand-saved one after asking
     * in `window`, where the command was given. `Cancelled` stops the copy
     * quietly: the user said no, or was already told why the save failed.
     */
    async saveForCopy(window, signal) {
        signal.throwIfAborted();
        const document = this.document;
        if (!(document === null || document === void 0 ? void 0 : document.isDirty)) {
            return shared_1.DocumentSaveResult.NothingToSave;
        }
        switch (document.autoSaveTarget) {
            case shared_1.AutoSaveTarget.DocumentFile: {
                return document.flush();
            }
            case shared_1.AutoSaveTarget.BackupFile: {
                break;
            }
            case shared_1.AutoSaveTarget.None: {
                // NOTE: A document that auto-saves nowhere is read only, so its file
                // is all there is to copy.
                return shared_1.DocumentSaveResult.NothingToSave;
            }
            default: {
                const missing = document.autoSaveTarget;
                logger_1.logger.error(`Unhandled auto-save target: ${missing}`);
                return shared_1.DocumentSaveResult.NotPermitted;
            }
        }
        const uri = this.fileURI;
        const intl = (0, i18n_1.getIntl)();
        const { response } = await electron_1.default.dialog.showMessageBox(window, {
            type: "warning",
            message: intl.formatMessage({
                id: "desktop.cloudCopy.saveBeforeCopy",
                defaultMessage: "“{name}” has unsaved changes. Save them before saving it to the cloud?",
            }, { name: document.displayName }),
            buttons: [
                intl.formatMessage(unsavedChangesMessages.save),
                intl.formatMessage(dialog_messages_1.dialogMessages.cancel),
            ],
            defaultId: 0,
            cancelId: 1,
            signal,
        });
        if (response !== 0 || signal.aborted) {
            return shared_1.DocumentSaveResult.Cancelled;
        }
        if (this.document !== document || this.fileURI !== uri || this.closing) {
            return shared_1.DocumentSaveResult.DocumentUnreadable;
        }
        // NOTE: A save that fails shows why, so there is nothing left to report.
        return (await this.saveResource()) === shared_1.DocumentSaveResult.Saved
            ? shared_1.DocumentSaveResult.Saved
            : shared_1.DocumentSaveResult.Cancelled;
    }
    async flushAutoSave() {
        var _a;
        if (((_a = this.document) === null || _a === void 0 ? void 0 : _a.autoSaveTarget) === shared_1.AutoSaveTarget.DocumentFile) {
            await this.document.flush();
        }
    }
    async editorCrashed() {
        var _a;
        var _b;
        return (_b = (await ((_a = this.document) === null || _a === void 0 ? void 0 : _a.flush()))) !== null && _b !== void 0 ? _b : shared_1.DocumentSaveResult.NothingToSave;
    }
    editorInitialized() {
        var _a, _b;
        (_a = this.document) === null || _a === void 0 ? void 0 : _a.resumeSerialization();
        (_b = this.cloud) === null || _b === void 0 ? void 0 : _b.editorInitialized();
    }
    async reloadWindow() {
        var _a;
        await ((_a = this.document) === null || _a === void 0 ? void 0 : _a.flush());
        if (!this.view.webContents.isDestroyed()) {
            this.view.webContents.reload();
        }
    }
    async importFiles(files) {
        var _a;
        if (this.cloud) {
            return this.cloud.importFiles(files);
        }
        const baseDirectory = this.getResourceFolderPath();
        const result = new Array(files.length).fill(undefined);
        for (let i = 0; i < files.length; i++) {
            const { kind, fileName, fileContents } = files[i];
            let directory = baseDirectory;
            if (((_a = this.document) === null || _a === void 0 ? void 0 : _a.kind) === shared_1.DocumentKind.Managed) {
                directory = path.join(baseDirectory, `${kind}s`);
                await fs.promises.mkdir(directory, { recursive: true });
            }
            const ext = path.extname(fileName);
            const base = path.basename(fileName, ext);
            const buffer = Buffer.from(fileContents);
            let candidate = path.join(directory, `${base}${ext}`);
            let counter = 0;
            // NOTE(sedivy): Loop to find a non-colliding destination file name we
            // can use to store the imported file.
            for (;;) {
                // NOTE(sedivy): Try to claim the file name. If we fail to do an exclusive
                // create, it means the file name is taken.
                try {
                    await fs.promises.writeFile(candidate, buffer, { flag: "wx" });
                    result[i] = { fileURI: (0, node_url_1.pathToFileURL)(candidate).href };
                    break;
                }
                catch (e) {
                    if (e.code !== "EEXIST") {
                        throw e;
                    }
                }
                // NOTE(sedivy): File name is taken, see if the existing file is
                // identical to what we want to import.
                let existing;
                try {
                    existing = await fs.promises.readFile(candidate);
                }
                catch (e) {
                    if (e.code === "ENOENT") {
                        continue;
                    }
                    if (e.code !== "EISDIR") {
                        throw e;
                    }
                }
                if (existing === null || existing === void 0 ? void 0 : existing.equals(buffer)) {
                    result[i] = { fileURI: (0, node_url_1.pathToFileURL)(candidate).href };
                    break;
                }
                // NOTE(sedivy): File name is taken with a different content, try next candidate.
                counter++;
                candidate = path.join(directory, `${base}-${counter}${ext}`);
            }
        }
        return result;
    }
    async importFileByUri(fileUriString, kind) {
        // Simple implementation - copy file to pen directory
        const sourceFile = (0, node_url_1.fileURLToPath)(fileUriString);
        const fileName = path.basename(sourceFile);
        const fileContents = fs.readFileSync(sourceFile);
        const [imported] = await this.importFiles([
            { kind, fileName, fileContents: fileContents.buffer },
        ]);
        if (!imported) {
            throw new Error("Failed to import file");
        }
        return {
            fileURI: imported.fileURI,
            fileContents: fileContents.buffer,
        };
    }
    getActiveThemeKind() {
        return electron_1.default.nativeTheme.shouldUseDarkColors ? "dark" : "light";
    }
    async submitPrompt(prompt, modelID, _selectedIDs, files) {
        logger_1.logger.info("submitPrompt", modelID);
        this.emit("prompt-agent", prompt, modelID, files);
    }
    async loadURL() {
        if (constants_1.IS_DEV) {
            return this.view.webContents.loadURL(`http://localhost:${constants_1.EDITOR_PORT}/#/editor`);
        }
        else {
            return this.view.webContents.loadURL(`${constants_1.APP_PROTOCOL}://editor/#/editor`);
        }
    }
    toggleDesignMode() { }
    setLeftSidebarVisible(_visible) { }
    signOut() {
        this.appHost.signOut();
    }
    supportsWebAuthLoopback() {
        return this.appHost.supportsWebAuthLoopback();
    }
    signInViaWeb(options, onProgress) {
        return this.appHost.signInViaWeb(options, onProgress);
    }
    cancelSignInViaWeb() {
        this.appHost.cancelSignInViaWeb();
    }
    openExternalUrl(url, options) {
        this.appHost.openExternalUrl(url, options);
    }
    getAgentPackagePath(type) {
        return this.appHost.getAgentPackagePath(type);
    }
    getAgentExecutablePath(type) {
        return this.appHost.getAgentExecutablePath(type);
    }
    getComputerUsePath() {
        void (0, computer_use_1.showComputerUsePermissions)();
        return (0, computer_use_1.getComputerUsePath)();
    }
    getAgentUseHttp1(type) {
        return this.appHost.getAgentUseHttp1(type);
    }
    getAgentLoginType(type) {
        return this.appHost.getAgentLoginType(type);
    }
    getAgentApiKey(type) {
        return this.appHost.getAgentApiKey(type);
    }
    getAgentEnv(type) {
        return this.appHost.getAgentEnv(type);
    }
    agentIncludePartialMessages() {
        return this.appHost.agentIncludePartialMessages();
    }
    getBrowserUrl() {
        return this.browserUrl;
    }
    getResourceFolderPath() {
        if (this.cloud) {
            return (0, cloud_documents_1.cloudDocumentScratchFolder)(this.fileURI);
        }
        const res = this.getResourceURI();
        if (!this.document) {
            return electron_1.default.app.getPath("documents");
        }
        return path.dirname((0, utils_1.getFilePathForURI)(res));
    }
    async saveTempFile(bytes, ext, name) {
        return (0, temp_files_1.saveTempFile)(bytes, ext, name);
    }
    async cleanupTempFiles(paths) {
        await (0, temp_files_1.cleanupTempFiles)(paths);
    }
    async dispose() {
        if (this.cloud) {
            await this.cloud.dispose(() => this.closeDocument());
            return;
        }
        await this.closeDocument();
    }
    async closeDocument() {
        var _a, _b, _c;
        (_a = this.document) === null || _a === void 0 ? void 0 : _a.suspendSerialization();
        await ((_b = this.document) === null || _b === void 0 ? void 0 : _b.flush());
        await ((_c = this.document) === null || _c === void 0 ? void 0 : _c.close());
        for (const entry of this.watchedFiles.values()) {
            entry.watcher.close();
        }
        this.watchedFiles.clear();
        this.removeAllListeners();
    }
    async turnIntoLibrary() {
        const document = this.document;
        if ((document === null || document === void 0 ? void 0 : document.kind) !== shared_1.DocumentKind.File ||
            this.fileURI.toLowerCase().endsWith(".lib.pen")) {
            throw new Error(`Can't turn ${this.fileURI} into a library`);
        }
        const filePath = (0, node_url_1.fileURLToPath)(this.fileURI);
        if (document.isDirty) {
            const choice = await this.confirmUnsavedChanges(document);
            switch (choice) {
                case UnsavedChangesChoice.Save: {
                    const saveResult = await this.saveResource();
                    if (saveResult !== shared_1.DocumentSaveResult.Saved) {
                        return;
                    }
                    break;
                }
                case UnsavedChangesChoice.Discard:
                case UnsavedChangesChoice.DiscardBackup: {
                    break;
                }
                case UnsavedChangesChoice.Cancel: {
                    return;
                }
                default: {
                    const missing = choice;
                    logger_1.logger.error(`Unhandled unsaved changes choice: ${missing}`);
                    return;
                }
            }
        }
        let counter = 0;
        let newFilePath;
        while (true) {
            newFilePath = `${filePath.slice(0, -".pen".length)}${counter === 0 ? "" : `-${counter}`}.lib.pen`;
            counter++;
            try {
                await fs.promises.access(newFilePath, fs.constants.F_OK);
            }
            catch (_a) {
                break;
            }
        }
        // NOTE(zaza): possible race condition, but NodeJS doesn't support atomic file move.
        await fs.promises.rename(filePath, newFilePath);
        await document.closeDiscardingChanges(shared_1.BackupOnClose.DiscardBackup);
        this.emit("load-file", {
            fileURI: (0, node_url_1.pathToFileURL)(newFilePath).href,
            zoomToFit: false,
            closeCurrent: true,
        });
    }
    async findLibraries() {
        if (!this.fileURI.startsWith("file:")) {
            return [];
        }
        const libraries = [];
        const ignored = new Set(["node_modules", ".git"]);
        const visited = new Set();
        const collectLibraries = async (_path) => {
            let entries;
            try {
                let stats = await fsPromise.stat(_path);
                if (stats.isSymbolicLink()) {
                    _path = await fsPromise.realpath(_path);
                    stats = await fsPromise.stat(_path);
                }
                if (visited.has(_path)) {
                    return;
                }
                visited.add(_path);
                if (stats.isDirectory()) {
                    entries = await fsPromise.readdir(_path);
                }
                else {
                    if (stats.isFile() && _path.toLowerCase().endsWith(".lib.pen")) {
                        libraries.push(_path);
                    }
                    return;
                }
            }
            catch (error) {
                logger_1.logger.error(`Failed to traverse ${_path}`, error);
                return;
            }
            for (const entry of entries) {
                if (!ignored.has(entry)) {
                    await collectLibraries(path.join(_path, entry));
                }
            }
        };
        await collectLibraries(path.dirname((0, node_url_1.fileURLToPath)(this.fileURI)));
        return libraries.map((libraryPath) => (0, node_url_1.pathToFileURL)(libraryPath).toString());
    }
    async browseLibraries(multiple) {
        const result = await (0, file_dialog_1.showOpenDialog)(this.getWindow(), {
            filters: [
                {
                    name: (0, i18n_1.getIntl)().formatMessage(dialog_messages_1.fileFilterMessages.libraries),
                    extensions: ["lib.pen"],
                },
            ],
            properties: multiple ? ["multiSelections"] : undefined,
        });
        if (!result.canceled) {
            const uris = [];
            for (const filePath of result.filePaths) {
                uris.push((0, node_url_1.pathToFileURL)(filePath).toString());
            }
            return uris;
        }
    }
    async pickFiles(options) {
        const properties = ["openFile"];
        if (options.multiple) {
            properties.push("multiSelections");
        }
        const result = await (0, file_dialog_1.showOpenDialog)(this.getWindow(), {
            title: options.title,
            filters: options.filters,
            properties,
        });
        const files = [];
        if (!result.canceled) {
            for (const filePath of result.filePaths) {
                const bytes = await fsPromise.readFile(filePath);
                files.push({
                    name: path.basename(filePath),
                    contents: new Uint8Array(bytes).buffer,
                });
            }
        }
        return files;
    }
    // A tab without a document works where its open chat does.
    getAgentWorkspace() {
        var _a;
        if (this.document) {
            return (0, workspace_folders_1.documentAgentWorkspace)(this.fileURI, this.document.kind, this.getResourceFolderPath());
        }
        const conversationId = this.activeConversationId;
        return (0, workspace_folders_1.agentWorkspace)(conversationId == null
            ? undefined
            : (_a = this.chatFolders) === null || _a === void 0 ? void 0 : _a.folder(conversationId), this.getResourceFolderPath(), workspace_folders_1.CHATS_WITHOUT_FOLDER_KEY);
    }
    setActiveConversation(conversationId) {
        var _a, _b;
        const before = this.getAgentWorkspace();
        // A chat that hasn't started works where the tab did.
        if (!this.document && !((_a = this.chatFolders) === null || _a === void 0 ? void 0 : _a.isSaved(conversationId))) {
            (_b = this.chatFolders) === null || _b === void 0 ? void 0 : _b.setFolder(conversationId, before.folder);
        }
        this.activeConversationId = conversationId;
        this.agentWorkspaceChanged(before);
    }
    // Without a folder, a chat starts its canvas as a managed document, and a
    // file on disk goes back to the folder it is in.
    setWorkspaceFolder(folder) {
        var _a;
        const before = this.getAgentWorkspace();
        if (this.document) {
            if (this.document.kind !== shared_1.DocumentKind.Bundled) {
                (0, workspace_folders_1.chooseWorkspaceFolder)(this.fileURI, folder);
            }
        }
        else if (this.activeConversationId != null) {
            (_a = this.chatFolders) === null || _a === void 0 ? void 0 : _a.setFolder(this.activeConversationId, folder);
        }
        this.agentWorkspaceChanged(before);
    }
    agentWorkspaceChanged(before) {
        const workspace = this.getAgentWorkspace();
        if (workspace.key !== before.key ||
            workspace.folder !== before.folder ||
            workspace.chosen !== before.chosen ||
            workspace.cwd !== before.cwd) {
            this.emit("agent-workspace-changed");
        }
    }
    getFileURIForPath(filePath) {
        if (!path.isAbsolute(filePath)) {
            const { cwd } = this.getAgentWorkspace();
            filePath = path.join(cwd !== null && cwd !== void 0 ? cwd : this.getResourceFolderPath(), filePath);
        }
        return (0, node_url_1.pathToFileURL)(filePath).toString();
    }
    resolveFilePath(uri) {
        const previewNodePath = (0, shared_1.browserPreviewNodePath)(uri);
        const goodie = (0, shared_1.goodiesFilePath)(uri);
        let filePath;
        if (previewNodePath != null) {
            filePath = (0, ipc_1.browserPreviewFilePath)(constants_1.BROWSER_PREVIEWS_FOLDER, this.getResourceURI(), previewNodePath);
        }
        else if (uri.startsWith("file:")) {
            filePath = (0, node_url_1.fileURLToPath)(uri);
        }
        else if (goodie !== undefined) {
            filePath = path.join(constants_1.GOODIES_FOLDER, goodie);
        }
        else if ((0, shared_1.isBundledDocumentURI)(uri)) {
            filePath = (0, utils_1.getBundledDocumentPath)(decodeURIComponent(uri));
        }
        else {
            filePath = decodeURIComponent(uri);
        }
        return path.isAbsolute(filePath)
            ? filePath
            : path.join(this.getResourceFolderPath(), filePath);
    }
    syncBrowserPreviews(keepNodePaths, before) {
        return (0, browser_previews_1.syncBrowserPreviews)(constants_1.BROWSER_PREVIEWS_FOLDER, this.fileURI, keepNodePaths, before);
    }
    async readSkillFile(relativePath) {
        const skillRoot = path.join(constants_1.APP_FOLDER_PATH, "out", "skills", "pen-dev");
        const filePath = path.resolve(skillRoot, relativePath);
        if (!filePath.startsWith(skillRoot)) {
            throw new Error(`Invalid skill path: "${relativePath}"`);
        }
        return fsPromise.readFile(filePath, "utf8");
    }
    async getSkills(names, agentType) {
        const context = { agentType, folder: this.getAgentWorkspace().folder };
        const skills = await Promise.all(names.map((name) => this.skillsManager.getSkill(name, context)));
        return skills
            .filter((skill) => skill !== undefined)
            .map((skill) => ({
            type: "text",
            name: skill.path,
            content: skill.content,
        }));
    }
}
exports.DesktopResourceDevice = DesktopResourceDevice;
function fileAutoSaveTarget(settings) {
    if (settings.autoSaveFiles === true) {
        return shared_1.AutoSaveTarget.DocumentFile;
    }
    return shared_1.AutoSaveTarget.BackupFile;
}
