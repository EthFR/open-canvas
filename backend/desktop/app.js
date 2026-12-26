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
exports.PenApp = void 0;
const node_child_process_1 = require("node:child_process");
const node_crypto_1 = require("node:crypto");
const node_fs_1 = __importDefault(require("node:fs"));
const node_os_1 = __importDefault(require("node:os"));
const node_path_1 = __importDefault(require("node:path"));
const node_url_1 = require("node:url");
const agent_1 = require("@ha/agent");
const i18n_1 = require("@ha/i18n");
const ipc_1 = require("@ha/ipc");
const mcp_1 = require("@ha/mcp");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const agent_config_manager_1 = require("./agent-config-manager");
const agent_documents_1 = require("./agent-documents");
const app_window_1 = require("./app-window");
const browser_adblock_1 = require("./browser-adblock");
const setup_1 = require("./browser-import/setup");
const browser_node_ipc_1 = require("./browser-node-ipc");
const browser_page_states_1 = require("./browser-page-states");
const chat_rename_1 = require("./chat-rename");
const chat_store_1 = require("./chat-store");
const cloud_copies_1 = require("./cloud-copies");
const cloud_documents_1 = require("./cloud-documents");
const cloud_recents_1 = require("./cloud-recents");
const computer_use_1 = require("./computer-use");
const config_1 = require("./config");
const constants_1 = require("./constants");
const dashboard_1 = require("./dashboard");
const desktop_app_host_1 = require("./desktop-app-host");
const desktop_mcp_adapter_1 = require("./desktop-mcp-adapter");
const desktop_resource_device_1 = require("./desktop-resource-device");
const desktop_tabs_1 = require("./desktop-tabs");
const discord_presence_1 = require("./discord-presence");
const dialog_messages_1 = require("./dialog-messages");
const file_dialog_1 = require("./file-dialog");
const file_reference_1 = require("./file-reference");
const file_storage_1 = require("./file-storage");
const files_panel_1 = require("./files-panel");
const git_refs_1 = require("./git-refs");
const ide_1 = require("./ide");
const ipc_electron_1 = require("./ipc-electron");
const load_document_1 = require("./load-document");
const logger_1 = require("./logger");
const managed_documents_1 = require("./managed-documents");
const menu_1 = require("./menu");
const pencil_cleanup_1 = require("./pencil-cleanup");
const preview_queue_1 = require("./preview-queue");
const quit_state_1 = require("./quit-state");
const recent_files_1 = require("./recent-files");
const skills_manager_1 = require("./skills-manager");
const updater_1 = require("./updater");
const utils_1 = require("./utils");
const workspace_files_1 = require("./workspace-files");
const workspace_folders_1 = require("./workspace-folders");
const POPOUT_OFFSET = 32;
const RECENT_CHAT_LIMIT = 100;
const MAX_CLOSED_TABS = 25;
const GIT_REF_PAGE_SIZE = 50;
class PenApp {
    constructor() {
        this.workspaceFiles = new workspace_files_1.WorkspaceFiles();
        this.chatStore = new chat_store_1.ChatStore({
            databasePath: node_path_1.default.join(constants_1.CONFIG_FOLDER, "conversations.db"),
            legacySessionsDir: node_path_1.default.join(constants_1.CONFIG_FOLDER, "sessions"),
        });
        this.documentClosed = new Map();
        this.pendingLoads = new Map();
        this.pendingCloudLoads = new Map();
        this.oauthLogins = new Map();
        this.didCleanup = false;
        this.popouts = new Set();
        this.closedTabs = [];
        this.discordPresence = new discord_presence_1.DiscordPresence(logger_1.logger);
        this.cloudCopies = new cloud_copies_1.CloudCopies((change) => this.ipcDeviceManager.notifyAll("cloud-copy:changed", change));
        this.cloudRecents = new cloud_recents_1.CloudRecents(() => {
            try {
                (0, menu_1.refreshApplicationMenu)();
            }
            catch (error) {
                logger_1.logger.error("Failed to refresh the application menu for cloud Recents", error);
                Sentry.captureException(error);
            }
        });
        this.recentFiles = {
            getRecentFiles: (limit) => this.cloudRecents.list((0, recent_files_1.getExistingRecentDocuments)(limit), limit),
            openRecentFile: async (file) => {
                await this.loadFile(file, true);
            },
            clearRecentFiles: () => void this.clearRecentFiles(),
            clearLocalRecentFiles: () => this.dashboard.clearLocalRecents(),
        };
        this.mcpAdapter = new desktop_mcp_adapter_1.DesktopMCPAdapter(constants_1.APP_FOLDER_PATH);
        // Answers get_app_state from every window's tabs, not from one editor,
        // for MCP clients and the in-app agents alike.
        const getAppState = () => (0, shared_1.formatAppState)({
            documents: [this.appWindow, ...this.popouts].flatMap((window) => window.documents()),
            isSignedIn: this.appHost.getSession() != null,
            shouldAgentMakeImages: false,
        });
        const mcpTransport = new mcp_1.MCPTransport(logger_1.logger, this.mcpAdapter.getAppName(), Object.assign({ getAppState }, (0, shared_1.documentTools)({
            documents: () => [this.appWindow, ...this.popouts].flatMap((window) => window.documents()),
            isDirty: (uri) => { var _a, _b; return ((_b = (_a = this.ipcDeviceManager.getResourceDevice(uri)) === null || _a === void 0 ? void 0 : _a.getDocumentState()) === null || _b === void 0 ? void 0 : _b.isDirty) === true; },
            createDocument: (fileName) => (0, managed_documents_1.createManagedDocument)(undefined, fileName),
            cloudDocumentURI: (link) => (0, cloud_documents_1.cloudDocumentURIForLink)(link, this.appHost),
            ensureFile: agent_documents_1.ensurePenFile,
            open: (uri) => this.loadFile(uri, false, { quietFailure: true }),
            waitForDocumentReady: (uri) => this.ipcDeviceManager.waitForDocumentReady(uri),
            close: (uri) => this.releaseDocument(uri),
        })));
        this.ipcDeviceManager = new ipc_1.IPCDeviceManager(mcpTransport, constants_1.APP_FOLDER_PATH, this.mcpAdapter.getAppName(), (type, config) => (0, agent_1.createAgent)(logger_1.logger, type, config), getAppState, (uri) => this.openFileForAgent(uri), (uri) => this.releaseDocument(uri));
        this.agentAuthStore = new agent_1.AgentAuthStore();
        this.appHost = new desktop_app_host_1.DesktopAppHost(this.agentAuthStore);
        // NOTE: An open cloud document belongs to the account that opened it.
        this.appHost.on("account-changed", () => {
            this.cloudCopies.clear().catch((e) => {
                logger_1.logger.error("Failed to stop cloud copies", e);
                Sentry.captureException(e);
            });
            this.pendingCloudLoads = new Map();
            this.cloudRecents.clear();
            void this.refreshMenuCloudRecents();
            this.closeCloudTabs().catch((e) => {
                logger_1.logger.error("Failed to close cloud documents", e);
                Sentry.captureException(e);
            });
        });
        this.agentConfigManager = new agent_config_manager_1.AgentConfigManager(this.ipcDeviceManager, this.agentAuthStore);
        this.skillsManager = new skills_manager_1.SkillsManager(logger_1.logger);
        this.appWindow = new app_window_1.AppWindow({
            openTab: async (uri, activeConversationId, browserUrl) => {
                await this.loadFile(uri, true, { activeConversationId, browserUrl });
            },
            onActivate: (device) => this.onActivate(device),
            toggleTheme: () => this.handleToggleTheme(),
            resolveReference: (request) => (0, file_reference_1.resolveFileReference)(this.chatStore, request),
            canCopyToCloud: (uri) => this.cloudCopySource(uri) !== undefined,
            isCopyingToCloud: (uri) => this.cloudCopies.hasActiveJob(uri),
            onTabClosed: (tab) => this.rememberClosedTab(tab),
            popOut: (tab) => this.popOut(tab),
            newTab: () => this.handleNewChat(),
            newDesign: () => this.handleCreateNewFile(),
            presenceChanged: (info) => this.updatePresence(info),
        });
        this.dashboard = new dashboard_1.Dashboard({
            ipcDeviceManager: this.ipcDeviceManager,
            getWindow: () => this.appWindow.getWindow(),
            createNewFile: () => this.handleCreateNewFile(),
            createCloudFile: () => this.handleCreateCloudDocument(),
            openDocument: async (uri) => {
                await this.loadFile(uri, true);
            },
            openDialog: () => this.handleOpenDialog(),
            listCloudDocuments: (request) => this.listDashboardCloudDocuments(request),
            removeCloudRecents: async (uris) => {
                const signal = this.appHost.accountSignal;
                await (0, cloud_documents_1.removeCloudDashboardRecents)(this.appHost, uris);
                signal.throwIfAborted();
                this.cloudRecents.forget(uris);
            },
            deleteCloudDocument: async (uri) => {
                var _a;
                const openURI = (_a = [this.appWindow, ...this.popouts]
                    .flatMap((window) => window.documents())
                    .find((document) => (0, cloud_documents_1.isSameCloudDocument)(document.uri, uri))) === null || _a === void 0 ? void 0 : _a.uri;
                const tabClosed = await this.releaseDocument(openURI !== null && openURI !== void 0 ? openURI : uri);
                if (!tabClosed) {
                    return false;
                }
                if (!(await (0, cloud_documents_1.deleteCloudDocumentURI)(this.appHost, uri))) {
                    throw new Error("Only cloud documents can be deleted here");
                }
                this.cloudRecents.forget([uri]);
                return true;
            },
            renameCloudDocument: async (uri, name) => {
                const signal = this.appHost.accountSignal;
                const renamed = await (0, cloud_documents_1.renameCloudDocumentURI)(this.appHost, uri, name);
                if (renamed && !signal.aborted) {
                    this.cloudRecents.rename(renamed);
                }
                return renamed !== undefined;
            },
            openChat: (conversationId, fileURI, workspace) => this.openChat(conversationId, fileURI, workspace),
            listRecentChats: (limit) => this.chatStore.listRecentChats(limit),
            renameChat: (request) => this.renameChat(request),
            copyReference: (request) => this.copyReference(request),
        }, this.appWindow.getIPC());
        this.dashboard.listenForOpen(this.appWindow.getTabBarIPC());
        this.previewQueue = new preview_queue_1.PreviewQueue({
            isDocumentOpen: (fileURI) => this.ipcDeviceManager.getResourceDevice(fileURI) != null,
            onPreviewChanged: (fileURI) => this.dashboard.refreshPreview(fileURI),
        });
        const homeIPC = this.appWindow.getIPC();
        const removeHomePage = this.ipcDeviceManager.addAppPage(homeIPC, this.appHost);
        this.appWindow.getWindow().once("closed", removeHomePage);
        this.addTabBarPage(this.appWindow);
        this.registerAppIPC(homeIPC);
        (0, updater_1.handleUpdaterNotifications)(homeIPC);
    }
    updatePresence(info) {
        this.discordPresence?.setState((0, discord_presence_1.presenceActivity)(info));
    }
    async cleanup() {
        this.discordPresence?.stop();
        this.previewQueue.dispose();
        await this.ipcDeviceManager.stopAllAgents();
        this.ipcDeviceManager.stopMCPTransport();
        this.workspaceFiles.dispose();
        await this.chatStore.close();
    }
    requestQuit() {
        const phase = (0, quit_state_1.getQuitPhase)();
        switch (phase) {
            case quit_state_1.QuitPhase.Idle: {
                (0, quit_state_1.setQuitPhase)(quit_state_1.QuitPhase.ClosingWindows);
                void this.quit();
                return false;
            }
            case quit_state_1.QuitPhase.ClosingWindows: {
                return false;
            }
            case quit_state_1.QuitPhase.Approved: {
                return true;
            }
            default: {
                const missing = phase;
                logger_1.logger.error(`Unhandled quit phase: ${missing}`);
                return true;
            }
        }
    }
    async quit() {
        let approved;
        try {
            approved = await this.confirmQuitCloudCopies();
            if (approved) {
                for (const window of [this.appWindow, ...this.popouts]) {
                    if (!(await window.requestCloseAll())) {
                        approved = false;
                        break;
                    }
                }
            }
        }
        catch (e) {
            logger_1.logger.error("Failed to close a document for quit", e);
            Sentry.captureException(e);
            approved = false;
        }
        if (approved) {
            try {
                await this.cloudCopies.clear();
            }
            catch (e) {
                logger_1.logger.error("Failed to stop cloud copies for quit", e);
                Sentry.captureException(e);
            }
            if (!this.didCleanup) {
                this.didCleanup = true;
                try {
                    logger_1.logger.info("[app] Running cleanup…");
                    await this.cleanup();
                    logger_1.logger.info("[app] Cleanup done");
                }
                catch (e) {
                    logger_1.logger.error("Failed to clean up before quitting", e);
                    Sentry.captureException(e);
                }
            }
            await Promise.all([
                (0, desktop_tabs_1.flushDesktopTabs)(),
                this.appHost.flushSessionWrites(),
            ]);
            (0, quit_state_1.setQuitPhase)(quit_state_1.QuitPhase.Approved);
            electron_1.app.quit();
        }
        else {
            (0, quit_state_1.setQuitPhase)(quit_state_1.QuitPhase.Idle);
            this.appWindow.saveTabs();
        }
    }
    async confirmQuitCloudCopies() {
        if (!this.cloudCopies.hasActiveJobs()) {
            return true;
        }
        const intl = (0, i18n_1.getIntl)();
        const { response } = await electron_1.dialog.showMessageBox(this.focusedAppWindow().getWindow(), {
            type: "warning",
            message: intl.formatMessage({
                id: "desktop.cloudCopy.quitPending",
                defaultMessage: "A document is still being saved to the cloud.",
            }),
            buttons: [
                intl.formatMessage(dialog_messages_1.dialogMessages.cancel),
                intl.formatMessage({
                    id: "desktop.uploadInProgress.quitAnyway",
                    defaultMessage: "Quit Anyway",
                }),
            ],
            defaultId: 0,
            cancelId: 0,
        });
        return response === 1;
    }
    // What a copy to the cloud needs from a local document, or undefined when
    // the document can't be turned into a cloud file.
    cloudCopySource(uri) {
        const session = this.appHost.getSession();
        if ((0, quit_state_1.isQuitting)() || !(session === null || session === void 0 ? void 0 : session.token) || typeof uri !== "string") {
            return undefined;
        }
        const kind = (0, utils_1.documentKindForURI)(uri);
        if (!(0, shared_1.canCopyToCloud)(uri, kind)) {
            return undefined;
        }
        try {
            return { documentPath: (0, node_url_1.fileURLToPath)(uri), kind, token: session.token };
        }
        catch (error) {
            logger_1.logger.warn("Invalid cloud copy source", error);
            return undefined;
        }
    }
    startCloudCopy(uri) {
        var _a;
        const source = this.cloudCopySource(uri);
        if (!source) {
            return;
        }
        const { documentPath, kind, token } = source;
        const device = this.ipcDeviceManager.getResourceDevice(uri);
        // NOTE: The command came from this window, so its questions show here.
        const window = this.focusedAppWindow().getWindow();
        const workspace = (0, workspace_folders_1.documentAgentWorkspace)(uri, kind, node_path_1.default.dirname(documentPath));
        this.cloudCopies.start({
            sourceURI: uri,
            documentPath,
            name: (0, shared_1.getDocumentDisplayName)(node_path_1.default.basename(documentPath), kind),
            workspaceFolder: workspace.folder,
            workspaceId: (_a = this.appHost.getCurrentWorkspace()) === null || _a === void 0 ? void 0 : _a.workspaceId,
            token,
            save: device instanceof desktop_resource_device_1.DesktopResourceDevice
                ? (signal) => device.saveForCopy(window, signal)
                : undefined,
        });
    }
    async initialize(args) {
        this.discordPresence?.start();
        this.updatePresence(this.appWindow.getPresenceInfo());
        this.cloudCopies.sweep();
        await this.agentAuthStore.initialize({ logger: logger_1.logger });
        (0, config_1.migrateDesktopConfig)();
        if (!config_1.desktopConfig.get("didMigrateApiKeys")) {
            await this.agentAuthStore.migrateApiKeys({
                anthropicApiKey: config_1.desktopConfig.get("claudeApiKey"),
                codexApiKey: config_1.desktopConfig.get("codexApiKey"),
                googleApiKey: config_1.desktopConfig.get("geminiApiKey"),
            });
            config_1.desktopConfig.set("didMigrateApiKeys", true);
        }
        if (!config_1.desktopConfig.get("didMigrateManagedDocumentNames")) {
            try {
                await (0, managed_documents_1.migrateLegacyManagedDocumentNames)();
                config_1.desktopConfig.set("didMigrateManagedDocumentNames", true);
            }
            catch (err) {
                logger_1.logger.warn(`Failed to migrate managed document names, retrying on next launch: ${err}`);
            }
        }
        this.agentConfigManager.refreshAllCatalogs();
        // Non-blocking: sessions read whatever bundle is on disk.
        void this.skillsManager.refresh();
        this.ipcDeviceManager.startMCPTransport();
        this.ipcDeviceManager.on("mcp-transport-ready", async () => {
            await this.mcpAdapter.setupIntegrations(config_1.desktopConfig.get("enabledIntegrations"));
        });
        this.ipcDeviceManager.on("open-temporary-document", async (name) => {
            const fileURI = await (0, managed_documents_1.createManagedDocument)((0, shared_1.templateFileName)(name));
            await this.loadFile(fileURI);
        });
        if (!constants_1.IS_DEV && !constants_1.IS_RECOVERED_BUILD) {
            await (0, updater_1.setupUpdater)(this.ipcDeviceManager);
        }
        (0, pencil_cleanup_1.cleanupPencilArtifacts)();
        (0, menu_1.setupMenu)({
            ipcDeviceManager: this.ipcDeviceManager,
            appWindow: this.appWindow,
            getFocusedAppWindow: () => this.focusedAppWindow(),
            handleShowDashboard: () => this.showDashboard(),
            handleNewChat: () => this.handleNewChat(),
            handleCreateNewFile: () => this.handleCreateNewFile(),
            handleOpenDialog: async () => {
                await this.handleOpenDialog();
            },
            handleToggleTheme: () => this.handleToggleTheme(),
            handleReopenClosedTab: () => this.reopenClosedTab(),
            recentFiles: this.recentFiles,
            handleCreateCloudFile: () => this.handleCreateCloudDocument(),
        });
        void this.refreshMenuCloudRecents();
        const fileArgURI = (args === null || args === void 0 ? void 0 : args.filePath)
            ? (0, node_url_1.pathToFileURL)(args.filePath).href
            : undefined;
        const restored = await this.restoreTabs((0, desktop_tabs_1.readDesktopTabs)(), !fileArgURI);
        if (fileArgURI) {
            await this.loadFile(fileArgURI, true);
        }
        else if (!restored) {
            this.showDashboard();
        }
        this.appWindow.startSavingTabs();
        void this.previewQueue.scan();
    }
    async restoreTabs(tabs, selectActive) {
        var _a;
        // NOTE: A cloud document comes back only for the account it was opened
        // as; tabs saved before they recorded one don't.
        const email = (_a = this.appHost.getSession()) === null || _a === void 0 ? void 0 : _a.email.toLowerCase();
        const exists = await Promise.all(tabs.uris.map((uri) => { var _a, _b; return (0, cloud_documents_1.isCloudDocumentURI)(uri)
            ? email !== undefined &&
                ((_b = (_a = tabs.tabData[uri]) === null || _a === void 0 ? void 0 : _a.accountEmail) === null || _b === void 0 ? void 0 : _b.toLowerCase()) === email
            : !uri.startsWith("file:") || documentExists(uri); }));
        const uris = tabs.uris.filter((_, index) => exists[index]);
        if (uris.length === 0) {
            return false;
        }
        const restored = await Promise.all(uris.map(async (uri) => {
            var _a, _b, _c;
            const conversationId = (_a = tabs.tabData[uri]) === null || _a === void 0 ? void 0 : _a.conversationId;
            const chatId = (0, shared_1.chatDocumentId)(uri);
            return {
                uri,
                conversationId,
                browserUrl: (_b = tabs.tabData[uri]) === null || _b === void 0 ? void 0 : _b.browserUrl,
                accountEmail: (_c = tabs.tabData[uri]) === null || _c === void 0 ? void 0 : _c.accountEmail,
                name: chatId == null
                    ? undefined
                    : await this.chatTitle(conversationId !== null && conversationId !== void 0 ? conversationId : chatId),
            };
        }));
        this.appWindow.restore(restored, tabs.active, selectActive);
        return true;
    }
    async renameChat(request) {
        const renamed = await (0, chat_rename_1.renameStoredChat)(this.chatStore, request);
        if (!renamed) {
            return;
        }
        for (const window of [this.appWindow, ...this.popouts]) {
            window.chatRenamed(renamed);
        }
    }
    rememberClosedTab(tab) {
        this.closedTabs = this.closedTabs.filter((closed) => closed.uri !== tab.uri);
        this.closedTabs.push(tab);
        if (this.closedTabs.length > MAX_CLOSED_TABS) {
            this.closedTabs.shift();
        }
    }
    async reopenClosedTab() {
        for (;;) {
            const closed = this.closedTabs.pop();
            if (!closed) {
                return;
            }
            // The document may have been deleted or moved since.
            if ((0, shared_1.chatDocumentId)(closed.uri) == null &&
                !(0, cloud_documents_1.isCloudDocumentURI)(closed.uri) &&
                !(await documentExists(closed.uri))) {
                continue;
            }
            await this.loadFile(closed.uri, true, {
                activeConversationId: closed.conversationId,
                browserUrl: closed.browserUrl,
            });
            return;
        }
    }
    async copyReference(request) {
        const reference = await (0, file_reference_1.resolveFileReference)(this.chatStore, request);
        if (!reference) {
            return false;
        }
        await (0, file_reference_1.copyFileReference)(reference);
        return true;
    }
    async chatTitle(conversationId) {
        try {
            const conversation = await this.chatStore.getConversation({
                conversationId,
            });
            return (conversation === null || conversation === void 0 ? void 0 : conversation.title) || undefined;
        }
        catch (e) {
            logger_1.logger.error("Failed to read the chat title", e);
            Sentry.captureException(e);
            return undefined;
        }
    }
    async loadFile(fileURI, zoomToFit = false, options) {
        const isCloud = (0, cloud_documents_1.isCloudDocumentURI)(fileURI);
        const loads = isCloud ? this.pendingCloudLoads : this.pendingLoads;
        const pending = loads.get(fileURI);
        if (pending) {
            return pending;
        }
        const signal = isCloud ? this.appHost.accountSignal : undefined;
        const load = this.openFile(fileURI, zoomToFit, options, signal);
        loads.set(fileURI, load);
        try {
            return await load;
        }
        finally {
            loads.delete(fileURI);
        }
    }
    async openFile(fileURI, zoomToFit, options, signal) {
        var _a, _b, _c, _d;
        var _e, _f, _g, _h;
        logger_1.logger.info("loadFile", fileURI, "zoomToFit:", zoomToFit);
        const existingDevice = this.ipcDeviceManager.getResourceDevice(fileURI);
        if (existingDevice) {
            const desktopDevice = existingDevice;
            if (((_a = desktopDevice.cloud) === null || _a === void 0 ? void 0 : _a.isAccountActive) === false) {
                return false;
            }
            if (!(options === null || options === void 0 ? void 0 : options.silent)) {
                desktopDevice.focusWindow();
            }
            return true;
        }
        const conversationId = (0, shared_1.chatDocumentId)(fileURI);
        if (conversationId != null) {
            await this.addTab(fileURI, undefined, Object.assign(Object.assign({}, options), { activeConversationId: (_e = options === null || options === void 0 ? void 0 : options.activeConversationId) !== null && _e !== void 0 ? _e : conversationId }));
            return true;
        }
        const appWindow = (_f = options === null || options === void 0 ? void 0 : options.appWindow) !== null && _f !== void 0 ? _f : this.appWindow;
        // NOTE: A cloud document is fetched before it can open; its tab shows
        // the loading state meanwhile instead of appearing only at the end.
        const pending = (0, cloud_documents_1.isCloudDocumentURI)(fileURI) && !(options === null || options === void 0 ? void 0 : options.replace) && !(options === null || options === void 0 ? void 0 : options.silent)
            ? appWindow.openPendingTab({ id: fileURI })
            : undefined;
        // NOTE: A renamed cloud document reopens as the same window, so it keeps
        // its edit lock.
        const handingOver = (_b = options === null || options === void 0 ? void 0 : options.replace) === null || _b === void 0 ? void 0 : _b.cloud;
        let loadedDocument;
        let cloudDocument;
        try {
            cloudDocument = await (0, cloud_documents_1.openCloudDocument)(fileURI, this.appHost, {
                editSessionId: handingOver === null || handingOver === void 0 ? void 0 : handingOver.editSessionId,
                signal,
            });
            loadedDocument = (_g = cloudDocument === null || cloudDocument === void 0 ? void 0 : cloudDocument.loadedDocument) !== null && _g !== void 0 ? _g : (await (0, load_document_1.loadDocument)(fileURI));
        }
        catch (e) {
            pending === null || pending === void 0 ? void 0 : pending.remove();
            if (signal === null || signal === void 0 ? void 0 : signal.aborted) {
                return false;
            }
            const filePath = (_h = (0, cloud_documents_1.cloudDocumentFileName)(fileURI)) !== null && _h !== void 0 ? _h : (0, utils_1.getFilePathForURI)(fileURI);
            if (options === null || options === void 0 ? void 0 : options.quietFailure) {
                logger_1.logger.warn(`Skipping ${filePath}, it no longer opens`, e);
                return false;
            }
            logger_1.logger.error(`Failed to open ${filePath}`, e);
            const messageBoxOptions = {
                type: "error",
                message: (0, i18n_1.getIntl)().formatMessage({
                    id: "desktop.openFailure.title",
                    defaultMessage: "OpenCanvas couldn't open {name}.",
                }, { name: node_path_1.default.basename(filePath) }),
                detail: (0, file_storage_1.openFailureMessage)(e, filePath),
                buttons: [(0, i18n_1.getIntl)().formatMessage(dialog_messages_1.dialogMessages.ok)],
            };
            const window = this.appWindow.getWindow();
            if (!window.isVisible()) {
                this.showDashboard();
            }
            await electron_1.dialog.showMessageBox(window, messageBoxOptions);
            return false;
        }
        if ((pending === null || pending === void 0 ? void 0 : pending.closed) || (signal === null || signal === void 0 ? void 0 : signal.aborted)) {
            void ((_c = cloudDocument === null || cloudDocument === void 0 ? void 0 : cloudDocument.editLock) === null || _c === void 0 ? void 0 : _c.release());
            return false;
        }
        // NOTE: Only a lock the new tab got is handed over. When its claim
        // failed, the old tab gives its lock up as it closes, so the new one
        // finds it free on its next sync instead of a minute later.
        if (((_d = cloudDocument === null || cloudDocument === void 0 ? void 0 : cloudDocument.editLock) === null || _d === void 0 ? void 0 : _d.held) && handingOver) {
            handingOver.handOverEditLock();
        }
        await this.addTab(loadedDocument.fileURI, loadedDocument, options, cloudDocument);
        return true;
    }
    canUseCloudRecents() {
        return this.appHost.getSession() !== undefined;
    }
    listDashboardCloudDocuments(request) {
        const fetchDocuments = () => (0, cloud_documents_1.listCloudDashboardDocuments)(this.appHost, request);
        return request.scope === "recent" && this.canUseCloudRecents()
            ? this.cloudRecents.load(fetchDocuments)
            : fetchDocuments();
    }
    async refreshMenuCloudRecents() {
        if (!this.canUseCloudRecents()) {
            return;
        }
        const signal = this.appHost.accountSignal;
        try {
            await this.listDashboardCloudDocuments({ scope: "recent" });
        }
        catch (error) {
            if (!signal.aborted) {
                logger_1.logger.warn("Failed to load cloud Recents for the File menu", error);
            }
        }
    }
    async clearRecentFiles() {
        var _a;
        var _b;
        this.dashboard.clearLocalRecents();
        if (!this.canUseCloudRecents()) {
            return;
        }
        const signal = this.appHost.accountSignal;
        try {
            await (0, cloud_documents_1.clearCloudDashboardRecents)(this.appHost);
            if (!signal.aborted) {
                this.cloudRecents.clear();
                this.dashboard.notifyCloudRecentsCleared();
            }
        }
        catch (error) {
            if (!signal.aborted) {
                logger_1.logger.error("Failed to clear cloud Recents", error);
                Sentry.captureException(error);
                const window = this.focusedAppWindow();
                const ipc = (_b = (_a = window.getActiveTab()) === null || _a === void 0 ? void 0 : _a.ipc) !== null && _b !== void 0 ? _b : window.getIPC();
                ipc.notify("dashboard:recents-clear-failed");
            }
        }
    }
    async releaseDocument(uri) {
        const open = this.ipcDeviceManager.getResourceDevice(uri);
        if (open == null) {
            return true;
        }
        const closed = new Promise((resolve) => {
            this.documentClosed.set(uri, resolve);
        });
        if (!(await open.requestClose())) {
            this.documentClosed.delete(uri);
            return false;
        }
        await closed;
        return true;
    }
    async openNewChat(workspace) {
        await this.loadFile((0, shared_1.chatDocumentURI)((0, node_crypto_1.randomUUID)()), false, {
            chatWorkspace: workspace,
        });
    }
    handleNewChat() {
        void this.openNewChat().catch((e) => {
            logger_1.logger.error("Failed to open a new chat", e);
            Sentry.captureException(e);
        });
    }
    async openChat(conversationId, fileURI, workspace) {
        if (conversationId == null) {
            await this.openNewChat(workspace);
            return;
        }
        // A tab keeps its URI while it moves between chats, so the tab that shows
        // the chat comes before the one the chat started in.
        let tab = this.findLoadedTab((device) => device.activeConversationId === conversationId);
        if (tab == null) {
            const chatURI = (0, shared_1.chatDocumentURI)(conversationId);
            const uri = fileURI != null &&
                ((0, cloud_documents_1.isCloudDocumentURI)(fileURI) || (await documentExists(fileURI)))
                ? fileURI
                : chatURI;
            tab = this.findLoadedTab((device) => device.getResourceURI() === uri);
            if (tab == null) {
                const opened = await this.loadFile(uri, true, {
                    activeConversationId: conversationId,
                });
                if (!opened && uri !== chatURI) {
                    await this.loadFile(chatURI, true, {
                        activeConversationId: conversationId,
                    });
                }
                return;
            }
        }
        tab.device.focusWindow();
        tab.ipc.notify("chat-select-conversation", conversationId);
    }
    findLoadedTab(matches) {
        for (const window of [this.appWindow, ...this.popouts]) {
            const tab = window.findLoadedTab(matches);
            if (tab != null) {
                return tab;
            }
        }
        return undefined;
    }
    async addTab(fileURI, loadedDocument, options, cloudDocument) {
        var _a, _b;
        const appWindow = (_a = options === null || options === void 0 ? void 0 : options.appWindow) !== null && _a !== void 0 ? _a : this.appWindow;
        const serialize = (request) => {
            return ipc.request("serialize", request);
        };
        const conversationId = (_b = options === null || options === void 0 ? void 0 : options.activeConversationId) !== null && _b !== void 0 ? _b : (0, shared_1.chatDocumentId)(fileURI);
        if (!loadedDocument && conversationId != null) {
            await this.prepareChat(conversationId, options === null || options === void 0 ? void 0 : options.chatWorkspace);
        }
        const device = new desktop_resource_device_1.DesktopResourceDevice(this.appHost, fileURI, loadedDocument, this.ipcDeviceManager.getConnectedAgents(), options === null || options === void 0 ? void 0 : options.browserUrl, this.skillsManager, serialize, appWindow, conversationId, loadedDocument ? undefined : this.chatStore, loadedDocument ? cloudDocument : undefined);
        device.on("closed", async () => {
            var _a;
            const closedURI = device.getResourceURI();
            try {
                await this.ipcDeviceManager.removeResource(closedURI);
            }
            catch (e) {
                logger_1.logger.error("Failed to clean up after a closed document", e);
                Sentry.captureException(e);
            }
            (_a = this.documentClosed.get(closedURI)) === null || _a === void 0 ? void 0 : _a();
            this.documentClosed.delete(closedURI);
            if (!(0, quit_state_1.isQuitting)()) {
                void this.previewQueue.scan();
            }
        });
        const ipc = new ipc_electron_1.IPCElectron(device.getWebContents());
        appWindow.add(device, ipc, {
            replace: options === null || options === void 0 ? void 0 : options.replace,
            silent: options === null || options === void 0 ? void 0 : options.silent,
            accountEmail: cloudDocument === null || cloudDocument === void 0 ? void 0 : cloudDocument.accountEmail,
        });
        this.registerAppIPC(ipc);
        const cloud = device.cloud;
        if (cloud) {
            this.registerCloudDocumentIPC(ipc, device, cloud);
        }
        ipc.handle("get-fullscreen", () => {
            return device.getWindow().isFullScreen();
        });
        ipc.on("reload-window", () => {
            device.reloadWindow();
        });
        const offeredWorkspaceFolders = new Set();
        ipc.on("change-workspace-folder", async (change) => {
            let folder;
            switch (change.kind) {
                case shared_1.WorkspaceFolderChangeKind.Choose: {
                    const result = await (0, file_dialog_1.showOpenDialog)(device.getWindow(), {
                        title: (0, i18n_1.getIntl)().formatMessage({
                            id: "desktop.fileDialog.selectWorkspaceFolder",
                            defaultMessage: "Select Workspace Folder",
                        }),
                        properties: ["openDirectory"],
                        defaultPath: device.getAgentWorkspace().folder,
                    });
                    if (result.canceled || result.filePaths.length === 0) {
                        return;
                    }
                    folder = result.filePaths[0];
                    break;
                }
                case shared_1.WorkspaceFolderChangeKind.Recent: {
                    if (!offeredWorkspaceFolders.has(change.path)) {
                        return;
                    }
                    folder = change.path;
                    break;
                }
                case shared_1.WorkspaceFolderChangeKind.Clear: {
                    break;
                }
                default: {
                    const missing = change;
                    throw new Error(`Unhandled workspace folder change: ${JSON.stringify(missing)}`);
                }
            }
            device.setWorkspaceFolder(folder);
            // A new chat starts where the last one did.
            if (!device.getDocumentState()) {
                const picked = device.getAgentWorkspace().folder;
                if (picked == null) {
                    config_1.desktopConfig.delete("lastWorkspaceFolder");
                }
                else {
                    config_1.desktopConfig.set("lastWorkspaceFolder", picked);
                }
            }
        });
        const notifyAgentWorkspace = () => {
            ipc.notify("agent-workspace-changed", device.getAgentWorkspace());
        };
        device.on("agent-workspace-changed", () => {
            notifyAgentWorkspace();
            device.refreshTab();
        });
        ipc.handle("recent-workspace-folders", async () => {
            const folders = await this.loadRecentWorkspaceFolders();
            for (const folder of folders) {
                offeredWorkspaceFolders.add(folder);
            }
            return folders.map((folder) => ({
                path: folder,
                parentPath: (0, workspace_folders_1.abbreviateHomeFolder)(node_path_1.default.dirname(folder)),
            }));
        });
        const gitFolder = () => {
            return device.getAgentWorkspace().folder;
        };
        ipc.handle("git-head", async () => {
            const folder = gitFolder();
            return folder == null ? undefined : (0, git_refs_1.readGitHead)(folder);
        });
        ipc.handle("git-refs-search", async (request) => {
            const folder = gitFolder();
            if (folder == null) {
                return { refs: [], totalCount: 0 };
            }
            return (0, git_refs_1.searchGitRefs)(folder, request, GIT_REF_PAGE_SIZE);
        });
        const changeGitBranch = async (change) => {
            const folder = gitFolder();
            if (folder == null) {
                return {};
            }
            try {
                await change(folder);
            }
            catch (error) {
                return {
                    head: await (0, git_refs_1.readGitHead)(folder),
                    error: error instanceof Error ? error.message : String(error),
                };
            }
            return { head: await (0, git_refs_1.readGitHead)(folder) };
        };
        ipc.handle("git-switch-ref", (ref) => changeGitBranch((folder) => (0, git_refs_1.switchGitRef)(folder, ref)));
        ipc.handle("git-create-branch", ({ name }) => changeGitBranch((folder) => (0, git_refs_1.createGitBranch)(folder, name)));
        const filesPanelFolder = () => device.getAgentWorkspace().folder;
        ipc.handle("files-panel-list", async ({ path: relativePath } = {}) => {
            const folder = filesPanelFolder();
            if (folder == null) {
                return { folder: null, name: "", entries: [] };
            }
            return (0, files_panel_1.listFolder)(folder, relativePath);
        });
        ipc.handle("files-panel-read", async ({ path: relativePath }) => {
            const folder = filesPanelFolder();
            if (folder == null) {
                throw new Error("No workspace folder is open.");
            }
            return (0, files_panel_1.readTextFile)(folder, relativePath);
        });
        ipc.handle("files-panel-write", async ({ path: relativePath, content }) => {
            const folder = filesPanelFolder();
            if (folder == null) {
                throw new Error("No workspace folder is open.");
            }
            await (0, files_panel_1.writeTextFile)(folder, relativePath, content);
            return true;
        });
        ipc.handle("files-panel-create", async ({ dir, name, kind }) => {
            const folder = filesPanelFolder();
            if (folder == null) {
                throw new Error("No workspace folder is open.");
            }
            return (0, files_panel_1.createEntry)(folder, dir, name, kind === "folder" ? "folder" : "file");
        });
        ipc.handle("files-panel-rename", async ({ path: relativePath, name }) => {
            const folder = filesPanelFolder();
            if (folder == null) {
                throw new Error("No workspace folder is open.");
            }
            return (0, files_panel_1.renameEntry)(folder, relativePath, name);
        });
        ipc.handle("files-panel-delete", async ({ path: relativePath }) => {
            const folder = filesPanelFolder();
            if (folder == null) {
                throw new Error("No workspace folder is open.");
            }
            await (0, files_panel_1.removeEntry)(folder, relativePath);
            return true;
        });
        ipc.on("files-panel-reveal", ({ path: relativePath } = {}) => {
            const folder = filesPanelFolder();
            if (folder == null) {
                return;
            }
            try {
                (0, files_panel_1.revealEntry)(folder, relativePath);
            }
            catch (error) {
                logger_1.logger.warn("Failed to reveal workspace file", error);
            }
        });
        ipc.handle("workspace-files-search", async ({ query, refresh, }) => {
            const { folder } = device.getAgentWorkspace();
            if (folder == null) {
                return [];
            }
            return this.workspaceFiles.search(folder, query, refresh);
        });
        ipc.handle("open-files-list", async () => {
            const current = device.getRepresentedFilename();
            const { folder } = device.getAgentWorkspace();
            const files = new Map();
            for (const window of [this.appWindow, ...this.popouts]) {
                for (const filePath of window.getFilePaths()) {
                    if (filePath !== current && !files.has(filePath)) {
                        files.set(filePath, {
                            path: filePath,
                            relativePath: folder != null && (0, utils_1.isPathInside)(filePath, folder)
                                ? node_path_1.default.relative(folder, filePath).replaceAll(node_path_1.default.sep, "/")
                                : undefined,
                        });
                    }
                }
            }
            return [...files.values()];
        });
        ipc.on("open-workspace-folder", async () => {
            const { folder } = device.getAgentWorkspace();
            if (!folder) {
                return;
            }
            const error = await electron_1.shell.openPath(folder);
            if (error) {
                logger_1.logger.error("Failed to open workspace folder", error);
            }
        });
        ipc.on("open-dashboard", () => {
            this.showDashboard();
        });
        ipc.on("agent-text-size-changed", ({ value }) => {
            (0, menu_1.updateAgentTextSizeMenu)(value);
        });
        ipc.on("computer-use-enabled", () => {
            void (0, computer_use_1.showComputerUsePermissions)();
        });
        ipc.handle("skills-list", async ({ agentType }) => {
            return this.skillsManager.listSkills({
                agentType,
                folder: device.getAgentWorkspace().folder,
            });
        });
        ipc.handle("skills-add", async () => {
            const result = await (0, file_dialog_1.showOpenDialog)(device.getWindow(), {
                title: (0, i18n_1.getIntl)().formatMessage({
                    id: "desktop.fileDialog.selectSkill",
                    defaultMessage: "Select a skill",
                }),
                properties: ["openFile", "openDirectory"],
                filters: [
                    {
                        name: "all",
                        extensions: ["md"],
                    },
                ],
                defaultPath: electron_1.app.getPath("desktop"),
            });
            if (result.canceled || result.filePaths.length === 0) {
                return;
            }
            this.skillsManager.addSkill(result.filePaths[0]);
        });
        ipc.handle("skills-remove", async ({ skillPath, name, }) => {
            const intl = (0, i18n_1.getIntl)();
            const response = await electron_1.dialog.showMessageBox(device.getWindow(), {
                type: "warning",
                message: intl.formatMessage({
                    id: "desktop.removeSkill.title",
                    defaultMessage: "Do you want to remove the {name} skill from OpenCanvas?",
                }, { name }),
                buttons: [
                    intl.formatMessage({
                        id: "desktop.removeSkill.remove",
                        defaultMessage: "Remove",
                    }),
                    intl.formatMessage(dialog_messages_1.dialogMessages.cancel),
                ],
                detail: intl.formatMessage({
                    id: "desktop.removeSkill.detail",
                    defaultMessage: "The folder and the SKILL.md won't be deleted.",
                }),
            });
            if (response.response > 0) {
                return;
            }
            return this.skillsManager.removeSkill(skillPath);
        });
        const showChatTitle = async (conversationId) => {
            const title = await this.chatTitle(conversationId);
            if (device.activeConversationId === conversationId) {
                device.setChatTitle(title);
            }
        };
        ipc.on("chat-active-conversation-changed", (conversationId) => {
            device.setActiveConversation(conversationId);
            device.getAppWindow().saveTabs();
            void showChatTitle(conversationId);
        });
        if (device.activeConversationId != null) {
            void showChatTitle(device.activeConversationId);
        }
        (0, shared_1.handleChatSessions)(ipc, this.chatStore, {
            startingFile: () => { var _a; return (_a = device.getDocumentState()) === null || _a === void 0 ? void 0 : _a.fileURI; },
            activeConversationId: () => device.activeConversationId,
            onSaved: (conversation) => {
                if (conversation.id === device.activeConversationId) {
                    device.setChatTitle(conversation.title);
                }
            },
        });
        ipc.handle("copy-reference", (request) => this.copyReference(request));
        ipc.handle("chat-workspace-conversations", (key) => this.chatStore.workspaceConversationIds(key));
        ipc.handle("chat-workspace-folders", () => {
            const folders = this.chatStore.workspaceFolders();
            // A new chat can start in any of them.
            for (const id in folders) {
                offeredWorkspaceFolders.add(folders[id]);
            }
            return folders;
        });
        const notifyChatWorkspaces = () => {
            ipc.notify("chat-workspaces-changed");
        };
        this.chatStore.on("workspaces-changed", notifyChatWorkspaces);
        device.once("closed", () => {
            this.chatStore.off("workspaces-changed", notifyChatWorkspaces);
        });
        ipc.on("chat-open-conversation", (request) => {
            this.openChat(request.conversationId, request.fileURI, request.workspace).catch((e) => {
                logger_1.logger.error("Failed to open a chat from the history", e);
                Sentry.captureException(e);
            });
        });
        ipc.on("agent-activity", (activity) => {
            device.agentActivity = {
                running: !!activity?.running,
                waiting: !!activity?.waiting,
            };
            this.updatePresence(this.appWindow.getPresenceInfo());
        });
        ipc.on("initialized", () => {
            this.agentConfigManager.notify();
            // NOTE: A reloaded editor starts from the workspace the tab opened with.
            notifyAgentWorkspace();
        });
        (0, setup_1.setupBrowserImport)(ipc);
        (0, browser_adblock_1.setupBrowserAdBlocking)(ipc);
        (0, browser_node_ipc_1.registerBrowserNodeIpc)(ipc, device, () => device.getWebContents(), (key, src) => (0, browser_page_states_1.loadBrowserPageState)(device.getResourceURI(), key, src), (key, src, entry) => (0, browser_page_states_1.saveBrowserPageState)(device.getResourceURI(), key, src, entry));
        ipc.handle("browser-previews-cleanup", ({ keepNodePaths, before }) => device.syncBrowserPreviews(keepNodePaths, before));
        await (0, ide_1.handleExtensionToIDEInstall)(ipc);
        this.ipcDeviceManager.addResource(ipc, device);
        device.on("load-file", async (ev) => {
            let opened = false;
            try {
                opened = await this.loadFile(ev.fileURI, ev.zoomToFit, {
                    activeConversationId: ev.closeCurrent
                        ? device.activeConversationId
                        : undefined,
                    browserUrl: ev.closeCurrent
                        ? device.getAppWindow().getBrowserUrl(device)
                        : undefined,
                    replace: ev.closeCurrent ? device : undefined,
                    appWindow: ev.closeCurrent ? device.getAppWindow() : undefined,
                });
            }
            catch (e) {
                logger_1.logger.error(`Failed to open ${ev.fileURI}`, e);
                Sentry.captureException(e);
            }
            if (ev.closeCurrent && (opened || !ev.keepCurrentOnFailure)) {
                device.close();
            }
        });
        device.on("auto-save-failed", (failure) => {
            ipc.notify("auto-save-failed", failure);
        });
        device.on("file-changed", (uri) => {
            ipc.notify("file-changed", uri);
        });
        device.on("document-content-changed", () => {
            ipc.notify("load-document-content", device.getLoadDocumentContent());
        });
        device.on("document-renamed", () => {
            this.dashboard.refreshDocuments();
        });
        ipc.on("share-upload-changed", ({ inProgress }) => {
            device.setShareUploadInProgress(inProgress);
        });
        device.on("prompt-agent", async (prompt, modelID, files) => {
            const loginType = config_1.desktopConfig.get("claudeLoginType");
            if (loginType === undefined) {
                logger_1.logger.warn("Cannot prompt agent: Claude login type is not set.");
                return;
            }
            ipc.notify("prompt-agent", {
                prompt,
                modelID: (0, shared_1.mapCanvasModelsToThirdParty)("claude", loginType, modelID),
                files,
            });
        });
        (0, updater_1.handleUpdaterNotifications)(ipc);
        ipc.on("desktop-update-app", () => {
            if ((0, updater_1.isUpdateDownloaded)()) {
                (0, updater_1.requestUpdateInstall)();
            }
            else {
                void (0, menu_1.handleCheckForUpdates)(this.ipcDeviceManager, device.getAppWindow());
            }
        });
        ipc.on("desktop-save-file", ({ saveAs }) => {
            device.saveResource({ saveAs }).catch((error) => {
                logger_1.logger.error("Failed to save file:", error);
                Sentry.captureException(error);
            });
        });
        ipc.on("desktop-new-file", () => {
            this.handleCreateNewFile().catch((error) => {
                logger_1.logger.error("Failed to create file:", error);
                Sentry.captureException(error);
            });
        });
        ipc.on("desktop-open-file", () => {
            this.handleOpenDialog().catch((error) => {
                logger_1.logger.error("Failed to open file:", error);
                Sentry.captureException(error);
            });
        });
        ipc.on("desktop-close-tab", () => {
            device
                .getAppWindow()
                .close(device)
                .catch((error) => {
                logger_1.logger.error("Failed to close tab:", error);
                Sentry.captureException(error);
            });
        });
        device.on("document-attached", () => {
            const attached = device.cloud;
            if (attached) {
                this.registerCloudDocumentIPC(ipc, device, attached);
                device.getAppWindow().setAccountEmail(device, attached.accountEmail);
                this.reportCloudDocumentOpened(attached, device.getResourceURI());
            }
            else {
                (0, recent_files_1.recordDocumentOpened)(device.getResourceURI());
            }
            this.dashboard.refreshDocuments();
        });
        if (loadedDocument && !cloudDocument) {
            (0, recent_files_1.recordDocumentOpened)(fileURI);
        }
        await device.loadURL();
        if (cloud) {
            this.reportCloudDocumentOpened(cloud, fileURI);
        }
    }
    registerCloudDocumentIPC(ipc, device, cloud) {
        ipc.handle("cloud-document:preview-state", () => cloud.previewState());
        ipc.handle("cloud-document:comments-state", () => cloud.commentsState());
        ipc.handle("cloud-document:edit-lock", () => cloud.editLockState());
        ipc.handle("cloud-document:claim-edit-lock", ({ takeOver }) => cloud.claimEditLock(takeOver));
        device.on("edit-lock-changed", () => {
            ipc.notify("cloud-document:edit-lock-changed", cloud.editLockState());
        });
        ipc.handle("cloud-document:set-preview", ({ bytes, contentType }) => cloud.setPreview(new Uint8Array(bytes), contentType));
    }
    reportCloudDocumentOpened(cloud, uri) {
        if (!cloud.isAccountActive) {
            return;
        }
        const onSettled = this.canUseCloudRecents()
            ? this.cloudRecents.record(uri, Date.now())
            : undefined;
        void cloud.reportOpened(onSettled).catch((error) => {
            if (cloud.isAccountActive) {
                logger_1.logger.warn("Failed to record a recent cloud document", error);
            }
        });
    }
    // A saved chat opens where it worked, also when that folder is missing right
    // now, like on a drive that isn't mounted. A new one starts in `workspace`,
    // or where the last new chat did.
    async prepareChat(conversationId, workspace) {
        try {
            await this.chatStore.ready();
        }
        catch (e) {
            logger_1.logger.error("Failed to read the folders of the chats", e);
            Sentry.captureException(e);
            return;
        }
        if (this.chatStore.isSaved(conversationId)) {
            return;
        }
        let folder;
        if (workspace == null) {
            folder = config_1.desktopConfig.get("lastWorkspaceFolder");
        }
        else if (workspace.folder != null &&
            // Only a folder that has chats can be asked for.
            Object.values(this.chatStore.workspaceFolders()).includes(workspace.folder)) {
            folder = workspace.folder;
        }
        this.chatStore.setFolder(conversationId, folder != null && (await (0, workspace_folders_1.isWorkspaceFolder)(folder)) ? folder : undefined);
    }
    async loadRecentWorkspaceFolders() {
        const chatWorkspaces = [];
        try {
            const chats = await this.chatStore.listRecentChats(RECENT_CHAT_LIMIT);
            for (const chat of chats) {
                if (chat.workspace != null) {
                    chatWorkspaces.push(chat.workspace);
                }
            }
        }
        catch (error) {
            logger_1.logger.error("Failed to list the recent chats", error);
            Sentry.captureException(error);
        }
        return (0, workspace_folders_1.recentWorkspaceFolders)(chatWorkspaces);
    }
    async openFileForAgent(uri) {
        const filePath = (0, agent_documents_1.penFilePath)(uri);
        if (filePath === undefined) {
            return undefined;
        }
        try {
            if (!(await node_fs_1.default.promises.stat(filePath)).isFile()) {
                return undefined;
            }
        }
        catch (_a) {
            return undefined;
        }
        const fileURI = (0, node_url_1.pathToFileURL)(filePath).href;
        await this.loadFile(fileURI, true, { silent: true, quietFailure: true });
        return this.ipcDeviceManager.getResourceDevice(fileURI)
            ? fileURI
            : undefined;
    }
    onActivate(device) {
        if (device) {
            this.ipcDeviceManager.updateLastResource(device.getResourceURI());
        }
        else {
            void this.dashboard.refreshDocuments();
            void this.dashboard.refreshChats();
            void this.refreshPreviews();
        }
    }
    popOut(tab) {
        const bounds = this.appWindow.getWindow().getBounds();
        const popout = new app_window_1.AppWindow({
            openTab: async () => { },
            onActivate: (device) => this.onActivate(device),
            toggleTheme: () => this.handleToggleTheme(),
            resolveReference: (request) => (0, file_reference_1.resolveFileReference)(this.chatStore, request),
            canCopyToCloud: (uri) => this.cloudCopySource(uri) !== undefined,
            isCopyingToCloud: (uri) => this.cloudCopies.hasActiveJob(uri),
            onTabClosed: (tab) => this.rememberClosedTab(tab),
        }, {
            popout: {
                bounds: Object.assign(Object.assign({}, bounds), { x: bounds.x + POPOUT_OFFSET, y: bounds.y + POPOUT_OFFSET }),
            },
        });
        this.addTabBarPage(popout);
        this.popouts.add(popout);
        popout.getWindow().once("closed", () => this.popouts.delete(popout));
        popout.adopt(tab);
    }
    addTabBarPage(window) {
        const removeTabBarPage = this.ipcDeviceManager.addAppPage(window.getTabBarIPC(), this.appHost);
        window.getWindow().once("closed", removeTabBarPage);
        window.getTabBarIPC().on("tabs:change-workspace-folder", (change) => {
            void this.changeWorkspaceFolderFromTabBar(window, change).catch((e) => {
                logger_1.logger.error("Failed to change the workspace folder from the tab bar", e);
            });
        });
    }
    async changeWorkspaceFolderFromTabBar(window, change) {
        var _a, _b;
        const device = (_a = window.getActiveTab()) === null || _a === void 0 ? void 0 : _a.device;
        let folder;
        switch (change.kind) {
            case shared_1.WorkspaceFolderChangeKind.Choose: {
                const result = await (0, file_dialog_1.showOpenDialog)(window.getWindow(), {
                    title: (0, i18n_1.getIntl)().formatMessage({
                        id: "desktop.fileDialog.selectWorkspaceFolder",
                        defaultMessage: "Select Workspace Folder",
                    }),
                    properties: ["openDirectory"],
                    defaultPath: device != null
                        ? device.getAgentWorkspace().folder
                        : config_1.desktopConfig.get("lastWorkspaceFolder"),
                });
                if (result.canceled || result.filePaths.length === 0) {
                    return;
                }
                folder = result.filePaths[0];
                break;
            }
            case shared_1.WorkspaceFolderChangeKind.Clear: {
                break;
            }
            default: {
                return;
            }
        }
        if (device != null) {
            device.setWorkspaceFolder(folder);
            return;
        }
        // Home has no document, so remember the folder for the next chat.
        if (folder == null) {
            config_1.desktopConfig.delete("lastWorkspaceFolder");
        }
        else {
            config_1.desktopConfig.set("lastWorkspaceFolder", folder);
        }
        (_b = window.refreshTabs) === null || _b === void 0 ? void 0 : _b.call(window);
    }
    // An auto-save can be seconds behind, and previews come from the files.
    async refreshPreviews() {
        try {
            await Promise.all([this.appWindow, ...this.popouts].flatMap((window) => window.getLoadedDevices().map((device) => device.flushAutoSave())));
        }
        catch (e) {
            logger_1.logger.error("Failed to save the open documents for their previews", e);
            Sentry.captureException(e);
        }
        void this.previewQueue.scan();
    }
    async closeCloudTabs() {
        await Promise.all([this.appWindow, ...this.popouts].map((window) => window.closeCloudTabs()));
    }
    // Menu commands go to the window in front, or to the main window when
    // none of ours is.
    focusedAppWindow() {
        const focused = electron_1.BrowserWindow.getFocusedWindow();
        for (const popout of this.popouts) {
            if (popout.getWindow() === focused) {
                return popout;
            }
        }
        return this.appWindow;
    }
    isWindowVisible() {
        return this.appWindow.isVisible();
    }
    focusWindow() {
        this.appWindow.show();
    }
    // Requests every page can make, with or without a document: settings,
    // agents, and theme.
    registerAppIPC(ipc) {
        ipc.handle("cloud-copy:list", () => this.cloudCopies.list());
        ipc.on("cloud-copy:start", ({ uri }) => this.startCloudCopy(uri));
        ipc.on("cloud-copy:retry", ({ id }) => {
            if (!(0, quit_state_1.isQuitting)()) {
                this.cloudCopies.retry(id);
            }
        });
        ipc.on("cloud-copy:dismiss", ({ id }) => this.cloudCopies.dismiss(id));
        ipc.on("cloud-copy:open", ({ id }) => {
            this.cloudCopies
                .open(id, (uri) => this.loadFile(uri, true, { appWindow: this.focusedAppWindow() }))
                .catch((e) => {
                logger_1.logger.error("Failed to open a cloud copy", e);
                Sentry.captureException(e);
            });
        });
        ipc.handle("home:new-chat", async () => {
            try {
                await this.openNewChat();
            }
            catch (e) {
                logger_1.logger.error("Failed to open a new chat", e);
                Sentry.captureException(e);
            }
        });
        ipc.on("locale-changed", ({ locale }) => {
            (0, menu_1.updateMenuLocale)(locale);
        });
        ipc.handle("agent-config-get", () => {
            return this.agentConfigManager.get();
        });
        ipc.handle("get-active-integrations", () => {
            return {
                active: config_1.desktopConfig.get("enabledIntegrations"),
                supported: desktop_mcp_adapter_1.DesktopMCPAdapter.getSupportedIntegrations(),
            };
        });
        ipc.handle("get-mcp-config", () => {
            const mcpConfig = (0, mcp_1.getMcpConfiguration)({
                folderPath: constants_1.APP_FOLDER_PATH,
                appName: this.mcpAdapter.getAppName(),
            });
            return JSON.stringify(mcpConfig);
        });
        ipc.on("toggle-theme", () => {
            this.handleToggleTheme();
        });
        ipc.on("set-native-theme", (payload) => {
            this.setNativeTheme(payload.theme);
        });
        ipc.on("desktop-open-terminal", ({ workspaceFolder, agentType, }) => {
            openTerminal(workspaceFolder, agentType);
        });
        ipc.handle("agent-set-api-key", async ({ agentType, loginType, apiKey, provider, }) => {
            await this.agentConfigManager.set({
                agentType,
                loginType,
                apiKey,
                provider,
            });
        });
        ipc.handle("custom-provider-set", async (input) => {
            await this.agentConfigManager.setCustomProvider(input);
        });
        ipc.handle("custom-provider-remove", async ({ id }) => {
            await this.agentConfigManager.removeCustomProvider(id);
        });
        ipc.handle("agent-mcp-config-get", () => {
            return (0, agent_1.readMcpConfigText)();
        });
        ipc.handle("agent-mcp-config-set", async ({ config }) => {
            await (0, agent_1.writeMcpConfigText)(config);
        });
        ipc.handle("agent-set-executable-path", async ({ agentType, path: executablePath, }) => {
            if (agentType !== "claude") {
                return;
            }
            const trimmed = executablePath === null || executablePath === void 0 ? void 0 : executablePath.trim();
            if (trimmed) {
                config_1.desktopConfig.set("claudeExecutablePath", trimmed);
            }
            else {
                config_1.desktopConfig.delete("claudeExecutablePath");
            }
            this.agentConfigManager.notify();
        });
        ipc.handle("agent-set-use-http1", async ({ agentType, useHttp1, }) => {
            if (agentType !== "cursor") {
                return;
            }
            config_1.desktopConfig.set("cursorUseHttp1", useHttp1);
            this.agentConfigManager.notify();
        });
        ipc.handle("agent-browse-executable-path", async ({ agentType, }) => {
            if (agentType !== "claude") {
                return undefined;
            }
            const result = await (0, file_dialog_1.showOpenDialog)(this.appWindow.getWindow(), {
                title: (0, i18n_1.getIntl)().formatMessage({
                    id: "desktop.fileDialog.selectClaudeExecutable",
                    defaultMessage: "Select Claude Executable",
                    description: "Claude is a product name",
                }),
                properties: ["openFile", "showHiddenFiles"],
            });
            if (result.canceled || result.filePaths.length === 0) {
                return undefined;
            }
            return result.filePaths[0];
        });
        ipc.on("agent-oauth-login", async ({ provider, enterpriseDomain, }) => {
            var _a;
            (_a = this.oauthLogins.get(provider)) === null || _a === void 0 ? void 0 : _a.abort();
            const controller = new AbortController();
            this.oauthLogins.set(provider, controller);
            const notifyUpdate = (update) => {
                if (!controller.signal.aborted) {
                    ipc.notify("agent-oauth-login-update", update);
                }
            };
            try {
                const success = await this.agentAuthStore.login(provider, (progress) => {
                    notifyUpdate(Object.assign({ provider, status: "pending" }, progress));
                    electron_1.shell.openExternal(progress.url);
                }, {
                    textPromptResponse: enterpriseDomain,
                    signal: controller.signal,
                });
                if (success) {
                    this.agentConfigManager.notify();
                    this.agentConfigManager.refreshCatalogs({
                        providers: [provider],
                        force: true,
                    });
                    notifyUpdate({ provider, status: "success" });
                }
                else {
                    notifyUpdate({
                        provider,
                        status: "error",
                        message: (0, i18n_1.getIntl)().formatMessage({
                            id: "desktop.agentSignIn.notCompleted",
                            defaultMessage: "Sign-in was not completed.",
                        }),
                    });
                }
            }
            catch (error) {
                notifyUpdate({
                    provider,
                    status: "error",
                    message: error instanceof Error ? error.message : String(error),
                });
            }
            finally {
                if (this.oauthLogins.get(provider) === controller) {
                    this.oauthLogins.delete(provider);
                }
            }
        });
        ipc.on("agent-oauth-logout", async ({ provider }) => {
            await this.agentAuthStore.logout(provider);
            this.agentConfigManager.notify();
        });
        ipc.handle("toggle-mcp-integration", async ({ integration, state, }) => {
            await this.mcpAdapter.toggleIntegration(integration, state);
            const active = config_1.desktopConfig.get("enabledIntegrations");
            this.ipcDeviceManager.notifyAll("active-integrations", {
                active,
                supported: desktop_mcp_adapter_1.DesktopMCPAdapter.getSupportedIntegrations(),
            });
            return active.includes(integration);
        });
        ipc.on("show-about", () => {
            electron_1.app.showAboutPanel();
        });
    }
    showDashboard() {
        this.appWindow.showHome();
        void this.previewQueue.scan();
    }
    async handleCreateNewFile() {
        const newFileURI = await (0, managed_documents_1.createManagedDocument)();
        await this.loadFile(newFileURI, false);
    }
    async handleCreateCloudDocument() {
        var _a;
        const appWindow = this.appWindow;
        // NOTE: Creating takes a round trip; the new tab shows its loading state
        // meanwhile and opens the document once it exists.
        const pending = appWindow.openPendingTab({
            id: `pending:${(0, node_crypto_1.randomUUID)()}`,
            name: cloud_documents_1.NEW_CLOUD_DOCUMENT_FILE_NAME,
            placeholder: true,
        });
        const signal = this.appHost.accountSignal;
        let uri;
        try {
            uri = await (0, cloud_documents_1.createCloudDocumentURI)(this.appHost, {
                signal,
                workspaceId: (_a = this.appHost.getCurrentWorkspace()) === null || _a === void 0 ? void 0 : _a.workspaceId,
            });
        }
        catch (e) {
            pending.remove();
            if (!signal.aborted) {
                await this.showCloudDocumentError("Couldn't create a cloud document.", e);
            }
            return;
        }
        // NOTE: Closed while it was being created: it stays in Home's Cloud section.
        if (pending.closed || signal.aborted) {
            pending.remove();
            return;
        }
        pending.setURI(uri);
        await this.loadFile(uri, false, { appWindow });
    }
    async showCloudDocumentError(message, error) {
        if (error !== undefined) {
            logger_1.logger.error(message, error);
        }
        await electron_1.dialog.showMessageBox(this.focusedAppWindow().getWindow(), {
            type: "error",
            message,
            detail: error === undefined
                ? undefined
                : error instanceof Error
                    ? error.message
                    : String(error),
            buttons: [(0, i18n_1.getIntl)().formatMessage(dialog_messages_1.dialogMessages.ok)],
        });
    }
    async handleOpenDialog() {
        const intl = (0, i18n_1.getIntl)();
        const result = await (0, file_dialog_1.showOpenDialog)({
            title: intl.formatMessage({
                id: "desktop.fileDialog.openPenFile",
                defaultMessage: "Open .pen file",
            }),
            filters: [
                {
                    name: intl.formatMessage(dialog_messages_1.fileFilterMessages.designFiles),
                    extensions: ["pen"],
                },
                {
                    name: intl.formatMessage({
                        id: "desktop.fileDialog.allFiles",
                        defaultMessage: "All Files",
                    }),
                    extensions: ["*"],
                },
            ],
            properties: ["openFile"],
        });
        if (result.canceled || result.filePaths.length === 0) {
            return false;
        }
        await this.loadFile((0, node_url_1.pathToFileURL)(result.filePaths[0]).href, true);
        return true;
    }
    handleToggleTheme() {
        const theme = electron_1.nativeTheme.shouldUseDarkColors ? "light" : "dark";
        this.setNativeTheme(theme);
        this.ipcDeviceManager.notifyAll("set-theme", { theme });
    }
    setNativeTheme(theme) {
        electron_1.nativeTheme.themeSource = theme;
        const color = (0, config_1.getWindowBackgroundColor)(theme === "dark");
        for (const window of [this.appWindow, ...this.popouts]) {
            window.setBackgroundColor(color);
        }
    }
}
exports.PenApp = PenApp;
function openTerminal(workspaceFolder, agentType) {
    const platform = node_os_1.default.platform();
    let scriptPath;
    if (agentType) {
        const agentCommand = agentType === "claude" ? "claude" : "codex";
        const dir = workspaceFolder !== null && workspaceFolder !== void 0 ? workspaceFolder : electron_1.app.getPath("downloads");
        if (platform === "win32") {
            scriptPath = node_path_1.default.join(node_os_1.default.tmpdir(), `pencil-open-${agentType}.bat`);
            node_fs_1.default.writeFileSync(scriptPath, `@echo off\r\ncd /d "${dir}"\r\n${agentCommand}\r\n`);
        }
        else {
            scriptPath = node_path_1.default.join(node_os_1.default.tmpdir(), `pencil-open-${agentType}.sh`);
            node_fs_1.default.writeFileSync(scriptPath, `#!/bin/bash\ncd "${dir}"\nexec ${agentCommand}\n`, { mode: 0o755 });
        }
    }
    if (platform === "darwin") {
        (0, node_child_process_1.exec)(scriptPath ? `open -a Terminal "${scriptPath}"` : `open -a Terminal`);
    }
    else if (platform === "win32") {
        (0, node_child_process_1.exec)(scriptPath ? `start cmd.exe /k "${scriptPath}"` : `start cmd.exe`);
    }
}
async function documentExists(uri) {
    try {
        await node_fs_1.default.promises.access((0, utils_1.getFilePathForURI)(uri));
        return true;
    }
    catch (_a) {
        return false;
    }
}
