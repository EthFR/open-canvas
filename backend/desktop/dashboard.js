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
exports.Dashboard = void 0;
const i18n_1 = require("@ha/i18n");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const cloud_documents_1 = require("./cloud-documents");
const dashboard_documents_1 = require("./dashboard-documents");
const dialog_messages_1 = require("./dialog-messages");
const logger_1 = require("./logger");
const managed_documents_1 = require("./managed-documents");
const recent_files_1 = require("./recent-files");
const rename_1 = require("./rename");
const temp_files_1 = require("./temp-files");
const utils_1 = require("./utils");
const DASHBOARD_CHAT_LIMIT = 100;
function documentName(uri) {
    return (0, shared_1.getDocumentDisplayName)((0, shared_1.getDocumentFileName)(uri), (0, utils_1.documentKindForURI)(uri));
}
async function removeDocuments(window, deps, request) {
    switch (request.removal) {
        case shared_1.DashboardRemoval.FromRecents: {
            const local = [];
            const cloud = [];
            for (const uri of request.uris) {
                ((0, cloud_documents_1.isCloudDocumentURI)(uri) ? cloud : local).push(uri);
            }
            (0, recent_files_1.forgetDocuments)(local);
            if (cloud.length > 0) {
                try {
                    await deps.removeCloudRecents(cloud);
                }
                catch (error) {
                    logger_1.logger.error("Failed to remove cloud documents from Recents", error);
                    Sentry.captureException(error);
                    if (local.length === 0) {
                        throw error;
                    }
                    return local;
                }
            }
            return request.uris;
        }
        case shared_1.DashboardRemoval.Delete: {
            const intl = (0, i18n_1.getIntl)();
            const confirmed = await electron_1.dialog.showMessageBox(window, {
                type: "warning",
                buttons: [
                    intl.formatMessage({
                        id: "desktop.deleteDraft.confirm",
                        defaultMessage: "Delete",
                        description: "Button that deletes drafts",
                    }),
                    intl.formatMessage(dialog_messages_1.dialogMessages.cancel),
                ],
                defaultId: 0,
                cancelId: 1,
                message: request.uris.length === 1
                    ? intl.formatMessage({
                        id: "desktop.deleteDraft.confirmNamed",
                        defaultMessage: "Delete “{name}”?",
                    }, { name: documentName(request.uris[0]) })
                    : intl.formatMessage({
                        id: "desktop.deleteDraft.title",
                        defaultMessage: "{count, plural, one {Delete this draft?} other {Delete # drafts?}}",
                    }, { count: request.uris.length }),
                detail: intl.formatMessage({
                    id: "desktop.deleteDraft.detail",
                    defaultMessage: "Drafts only exist in OpenCanvas. Deleted drafts can't be recovered.",
                }),
            });
            if (confirmed.response !== 0) {
                return [];
            }
            const removed = [];
            const failed = [];
            for (const uri of request.uris) {
                try {
                    const device = deps.ipcDeviceManager.getResourceDevice(uri);
                    if (device != null) {
                        await device.discardAndClose();
                    }
                    await (0, managed_documents_1.deleteManagedDocument)(uri);
                    removed.push(uri);
                }
                catch (e) {
                    logger_1.logger.error(`[dashboard] failed to delete ${uri}`, e);
                    Sentry.captureException(e);
                    failed.push(uri);
                }
            }
            if (failed.length > 0) {
                const intl = (0, i18n_1.getIntl)();
                await electron_1.dialog.showMessageBox(window, {
                    type: "error",
                    buttons: [intl.formatMessage(dialog_messages_1.dialogMessages.ok)],
                    message: failed.length === 1
                        ? intl.formatMessage({
                            id: "desktop.deleteDraft.failedNamed",
                            defaultMessage: "OpenCanvas couldn't delete “{name}”.",
                        }, { name: documentName(failed[0]) })
                        : intl.formatMessage({
                            id: "desktop.deleteDraft.failed",
                            defaultMessage: "{count, plural, one {OpenCanvas couldn't delete # draft.} other {OpenCanvas couldn't delete # drafts.}}",
                        }, { count: failed.length }),
                    detail: intl.formatMessage({
                        id: "desktop.deleteDraft.failedDetail",
                        defaultMessage: "Check that they aren't open in another app.",
                    }),
                });
            }
            return removed;
        }
        default: {
            const missing = request.removal;
            logger_1.logger.error(`[dashboard] unhandled removal: ${missing}`);
            return [];
        }
    }
}
function describeOpenFailure(request) {
    switch (request.kind) {
        case shared_1.DashboardOpenKind.NewFile: {
            return (0, i18n_1.getIntl)().formatMessage({
                id: "desktop.dashboardOpen.newFileFailed",
                defaultMessage: "OpenCanvas couldn't create a new file.",
            });
        }
        case shared_1.DashboardOpenKind.NewCloudFile: {
            return (0, i18n_1.getIntl)().formatMessage({
                id: "desktop.dashboardOpen.newCloudFileFailed",
                defaultMessage: "OpenCanvas couldn't create a cloud file.",
            });
        }
        case shared_1.DashboardOpenKind.Document:
        case shared_1.DashboardOpenKind.OpenDialog:
        case shared_1.DashboardOpenKind.Chat: {
            return (0, i18n_1.getIntl)().formatMessage({
                id: "desktop.dashboardOpen.documentFailed",
                defaultMessage: "OpenCanvas couldn't open that document.",
            });
        }
        default: {
            const missing = request;
            logger_1.logger.error(`[dashboard] unhandled open request: ${missing}`);
            return (0, i18n_1.getIntl)().formatMessage({
                id: "desktop.dashboardOpen.failed",
                defaultMessage: "OpenCanvas couldn't finish that.",
            });
        }
    }
}
async function handleOpenRequest(deps, request) {
    switch (request.kind) {
        case shared_1.DashboardOpenKind.NewFile: {
            await deps.createNewFile();
            break;
        }
        case shared_1.DashboardOpenKind.NewCloudFile: {
            await deps.createCloudFile();
            break;
        }
        case shared_1.DashboardOpenKind.Document: {
            await deps.openDocument(request.uri);
            break;
        }
        case shared_1.DashboardOpenKind.OpenDialog: {
            await deps.openDialog();
            break;
        }
        case shared_1.DashboardOpenKind.Chat: {
            await deps.openChat(request.conversationId, request.fileURI, request.workspace);
            break;
        }
        default: {
            const missing = request;
            throw new Error(`Unhandled dashboard selection: ${missing}`);
        }
    }
}
// Home, the first tab. It renders in the window's own page, below the tab
// bar, so it shares that page's IPC.
class Dashboard {
    constructor(deps, ipc) {
        this.deps = deps;
        this.ipc = ipc;
        this.isOpening = false;
        this.setupIPC();
    }
    async refreshDocuments() {
        try {
            const documents = await (0, dashboard_documents_1.listDashboardDocuments)();
            this.ipc.notify("dashboard:documents-changed", documents);
        }
        catch (e) {
            logger_1.logger.error("[dashboard] failed to refresh documents", e);
            Sentry.captureException(e);
        }
    }
    clearLocalRecents() {
        (0, recent_files_1.clearRecentDocuments)();
        this.ipc.notify("dashboard:local-recents-cleared");
    }
    notifyCloudRecentsCleared() {
        this.ipc.notify("dashboard:cloud-recents-cleared");
    }
    async refreshChats() {
        try {
            const chats = await this.deps.listRecentChats(DASHBOARD_CHAT_LIMIT);
            this.ipc.notify("dashboard:chats-changed", chats);
        }
        catch (e) {
            logger_1.logger.error("[dashboard] failed to refresh chats", e);
            Sentry.captureException(e);
        }
    }
    async refreshPreview(fileURI) {
        try {
            const change = {
                uri: fileURI,
                preview: await (0, dashboard_documents_1.getPreviewForURI)(fileURI),
            };
            this.ipc.notify("dashboard:preview-changed", change);
        }
        catch (e) {
            logger_1.logger.error(`[dashboard] failed to refresh the preview of ${fileURI}`, e);
            Sentry.captureException(e);
        }
    }
    setupIPC() {
        const deps = this.deps;
        const ipc = this.ipc;
        ipc.handle("dashboard:load", () => {
            return (0, dashboard_documents_1.listDashboardDocuments)();
        });
        ipc.handle("dashboard:chats", () => {
            return deps.listRecentChats(DASHBOARD_CHAT_LIMIT);
        });
        ipc.handle("dashboard:cloud-documents", (request) => {
            return deps.listCloudDocuments(request);
        });
        ipc.handle("dashboard:remove", (request) => {
            return removeDocuments(deps.getWindow(), deps, request);
        });
        ipc.handle("dashboard:delete-cloud-document", ({ uri }) => deps.deleteCloudDocument(uri));
        ipc.handle("dashboard:rename-chat", async (request) => {
            await deps.renameChat(request);
            await this.refreshChats();
        });
        ipc.handle("copy-reference", (request) => deps.copyReference(request));
        ipc.handle("rename-file", async ({ uri, name }) => {
            const device = deps.ipcDeviceManager.getResourceDevice(uri);
            if (device != null) {
                await device.rename(uri, name);
            }
            else if (!(await deps.renameCloudDocument(uri, name))) {
                await (0, rename_1.renameDocument)(uri, name);
            }
            await this.refreshDocuments();
        });
        ipc.handle("save-temp-file", async ({ bytes, ext, name }) => {
            return { path: await (0, temp_files_1.saveTempFile)(new Uint8Array(bytes), ext, name) };
        });
        ipc.on("cleanup-temp-files", ({ paths }) => {
            void (0, temp_files_1.cleanupTempFiles)(paths);
        });
        ipc.on("dashboard:reveal", ({ uri }) => {
            electron_1.shell.showItemInFolder((0, utils_1.getFilePathForURI)(uri));
        });
        this.listenForOpen(ipc);
    }
    listenForOpen(ipc) {
        const deps = this.deps;
        ipc.on("dashboard:open", async (request) => {
            if (this.isOpening) {
                return;
            }
            this.isOpening = true;
            try {
                await handleOpenRequest(deps, request);
            }
            catch (e) {
                logger_1.logger.error("[dashboard] failed to open selection", e);
                Sentry.captureException(e);
                const window = deps.getWindow();
                if (!window.isDestroyed()) {
                    await electron_1.dialog.showMessageBox(window, {
                        type: "error",
                        buttons: [(0, i18n_1.getIntl)().formatMessage(dialog_messages_1.dialogMessages.ok)],
                        message: describeOpenFailure(request),
                        detail: (0, i18n_1.getIntl)().formatMessage({
                            id: "desktop.dashboardOpen.failedDetail",
                            defaultMessage: "Try again, and restart OpenCanvas if the problem continues.",
                        }),
                    });
                }
            }
            finally {
                this.isOpening = false;
            }
        });
    }
}
exports.Dashboard = Dashboard;
