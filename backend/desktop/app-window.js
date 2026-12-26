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
exports.AppWindow = exports.tabMenuMessages = void 0;
const path = __importStar(require("node:path"));
const node_url_1 = require("node:url");
const i18n_1 = require("@ha/i18n");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const cloud_documents_1 = require("./cloud-documents");
const config_1 = require("./config");
const constants_1 = require("./constants");
const desktop_tabs_1 = require("./desktop-tabs");
const dev_web_import_1 = require("./dev-web-import");
const dialog_messages_1 = require("./dialog-messages");
const file_reference_1 = require("./file-reference");
const ipc_electron_1 = require("./ipc-electron");
const menu_1 = require("./menu");
const logger_1 = require("./logger");
const quit_state_1 = require("./quit-state");
const utils_1 = require("./utils");
exports.tabMenuMessages = (0, i18n_1.defineMessages)({
    renameDocument: {
        id: "desktopTabMenu.renameDocument",
        defaultMessage: "Rename document",
    },
    renameChat: {
        id: "desktopTabMenu.renameChat",
        defaultMessage: "Rename chat",
    },
    copyDocument: {
        id: "desktopTabMenu.copyDocument",
        defaultMessage: "Copy document",
    },
    copyChat: {
        id: "desktopTabMenu.copyChat",
        defaultMessage: "Copy chat",
    },
    revealInFinder: {
        id: "desktopTabMenu.revealInFinder",
        defaultMessage: "Reveal in Finder",
    },
    showInFolder: {
        id: "desktopTabMenu.showInFolder",
        defaultMessage: "Show in Folder",
    },
    turnIntoCloudFile: {
        id: "desktopTabMenu.turnIntoCloudFile",
        defaultMessage: "Turn into cloud file",
    },
    popOut: { id: "desktopTabMenu.popOut", defaultMessage: "Pop Out to Window" },
    closeWindow: {
        id: "desktopTabMenu.closeWindow",
        defaultMessage: "Close Window",
    },
    closeTab: { id: "desktopTabMenu.closeTab", defaultMessage: "Close Tab" },
    closeOthers: {
        id: "desktopTabMenu.closeOthers",
        defaultMessage: "Close Other Tabs",
    },
});
const penMenuMessages = (0, i18n_1.defineMessages)({
    toggleTheme: {
        id: "penMenu.toggleTheme",
        defaultMessage: "Toggle Light/Dark mode",
    },
    toggleInterface: {
        id: "penMenu.toggleInterface",
        defaultMessage: "Show/Hide UI",
    },
    cliDocs: {
        id: "penMenu.cliDocs",
        defaultMessage: "'pen' CLI docs",
        description: "'pen' is the name of the command-line tool",
    },
});
const TRAFFIC_LIGHT_SIZE = 14;
const HOME_REVEAL_TIMEOUT_MS = 150;
const RESIZE_SETTLE_MS = 250;
class AppWindow {
    constructor(deps, options = {}) {
        this.deps = deps;
        this.options = options;
        this.tabs = [];
        this.openingTabs = new Set();
        this.replacedTabs = new Set();
        this.homeRevealToken = 0;
        this.savingTabs = false;
        this.tabBarExpanded = false;
        this.window = this.createWindow();
        this.tabBar = this.createTabBar();
        this.ipc = new ipc_electron_1.IPCElectron(this.window.webContents);
        this.tabBarIPC = new ipc_electron_1.IPCElectron(this.tabBar.webContents);
        this.ipc.handle("tabs:load", () => this.getState());
        this.setupTabBarIPC(this.tabBarIPC);
        this.ipc.on("titlebar-state", (state) => {
            this.homeTitlebar = state;
            if (this.active == null) {
                this.pushState();
            }
        });
        this.layout();
        if (!this.isPopout()) {
            this.loadPage(this.window.webContents, "home");
        }
        this.loadPage(this.tabBar.webContents, "tabbar");
    }
    isPopout() {
        return this.options.popout != null;
    }
    getWindow() {
        return this.window;
    }
    getActiveTab() {
        var _a;
        return (_a = this.active) === null || _a === void 0 ? void 0 : _a.loaded;
    }
    findLoadedTab(matches) {
        return this.loadedTabs().find((tab) => matches(tab.device));
    }
    chatRenamed(renamed) {
        var _a;
        let changed = false;
        for (const tab of this.tabs) {
            if (tab.loaded) {
                tab.loaded.ipc.notify("chat-conversation-renamed", renamed);
                if (tab.loaded.device.activeConversationId === renamed.conversationId) {
                    tab.loaded.device.setChatTitle(renamed.title);
                }
                continue;
            }
            const chatId = (0, shared_1.chatDocumentId)(tab.id);
            if (chatId != null &&
                ((_a = tab.conversationId) !== null && _a !== void 0 ? _a : chatId) === renamed.conversationId) {
                tab.name = renamed.title;
                changed = true;
            }
        }
        if (changed) {
            this.pushState();
        }
    }
    getLoadedDevices() {
        return this.loadedTabs().map((tab) => tab.device);
    }
    getFilePaths() {
        const paths = [];
        for (const tab of this.tabs) {
            const filePath = this.filePathOf(tab);
            if (filePath) {
                paths.push(filePath);
            }
        }
        return paths;
    }
    getBrowserUrl(device) {
        var _a, _b, _c;
        return (_c = (_b = (_a = this.findTab(device)) === null || _a === void 0 ? void 0 : _a.loaded) === null || _b === void 0 ? void 0 : _b.titlebar) === null || _c === void 0 ? void 0 : _c.browserViewUrl;
    }
    getActiveWebContents() {
        var _a, _b;
        var _c;
        return ((_c = (_b = (_a = this.active) === null || _a === void 0 ? void 0 : _a.loaded) === null || _b === void 0 ? void 0 : _b.device.getWebContents()) !== null && _c !== void 0 ? _c : this.window.webContents);
    }
    getIPC() {
        return this.ipc;
    }
    getTitlebarWebContents() {
        return this.tabBar.webContents;
    }
    getTabBarIPC() {
        return this.tabBarIPC;
    }
    show() {
        if (this.window.isMinimized()) {
            this.window.restore();
        }
        this.window.show();
        this.window.focus();
        this.getActiveWebContents().focus();
    }
    showHome() {
        this.setActive(undefined);
        this.show();
    }
    isVisible() {
        return this.window.isVisible();
    }
    setBackgroundColor(color) {
        this.window.setBackgroundColor(color);
        for (const { device } of this.loadedTabs()) {
            device.getView().setBackgroundColor(color);
        }
    }
    restore(tabs, active, select) {
        for (const tab of tabs) {
            if (this.findTabById(tab.uri) == null) {
                this.tabs.push({
                    id: tab.uri,
                    name: tab.name,
                    conversationId: tab.conversationId,
                    browserUrl: tab.browserUrl,
                    accountEmail: tab.accountEmail,
                });
            }
        }
        if (!select) {
            this.pushState();
            return;
        }
        const activeTab = this.findTabById(active);
        if (activeTab) {
            this.setActive(activeTab);
            this.show();
        }
        else {
            this.showHome();
        }
    }
    /**
     * Shows and selects a tab right away for a document that is still being
     * created or fetched, so the user waits on a loading tab rather than on
     * nothing. `add` fills it in once a device for `id` (or the URI given to
     * `setURI`) is ready.
     */
    openPendingTab(options) {
        var _a;
        const state = {
            name: options.name,
            placeholder: (_a = options.placeholder) !== null && _a !== void 0 ? _a : false,
            closed: false,
        };
        let tab = this.findTabById(options.id);
        if (tab === null || tab === void 0 ? void 0 : tab.loaded) {
            return { setURI: () => { }, closed: false, remove: () => { } };
        }
        // NOTE: A tab that is already loading (a new document that now has its
        // URI) keeps its place; the user may have moved to another tab.
        const handoff = (tab === null || tab === void 0 ? void 0 : tab.pending) != null;
        if (tab) {
            tab.pending = state;
        }
        else {
            tab = { id: options.id, pending: state };
            this.tabs.push(tab);
        }
        const pendingTab = tab;
        if (handoff) {
            this.pushState();
        }
        else {
            this.setActive(pendingTab);
            this.show();
        }
        return {
            setURI: (uri) => {
                if (pendingTab.loaded == null) {
                    pendingTab.id = uri;
                    state.placeholder = false;
                    state.name = undefined;
                    this.pushState();
                }
            },
            get closed() {
                return state.closed;
            },
            remove: () => {
                if (pendingTab.loaded == null) {
                    this.removeTab(pendingTab, true);
                }
            },
        };
    }
    add(device, ipc, options) {
        var _a;
        var _b;
        device.setAppWindow(this);
        const onChanged = () => {
            const changed = this.findTab(device);
            const id = device.getResourceURI();
            if (changed && changed.id !== id) {
                const tab = this.findTabById(id);
                if (tab && tab.loaded == null) {
                    this.tabs.splice(this.tabs.indexOf(tab), 1);
                    this.openingTabs.delete(tab);
                }
                changed.id = id;
            }
            this.pushState();
        };
        const onClosed = () => this.remove(device);
        const onTitlebar = (state) => {
            var _a;
            const browserUrl = (_a = loaded.titlebar) === null || _a === void 0 ? void 0 : _a.browserViewUrl;
            loaded.titlebar = state;
            if (tab === this.active || browserUrl !== state.browserViewUrl) {
                this.pushState();
            }
        };
        const onBrowserInset = (inset) => {
            loaded.browserInset = inset;
            if (tab === this.active) {
                this.layoutTabBar();
            }
        };
        device.on("document-state-changed", onChanged);
        device.on("closed", onClosed);
        ipc.on("titlebar-state", onTitlebar);
        ipc.on("browser-inset", onBrowserInset);
        const loaded = {
            device,
            ipc,
            titlebar: options.titlebar,
            browserInset: options.browserInset,
            dispose: () => {
                device.off("document-state-changed", onChanged);
                device.off("closed", onClosed);
                ipc.off("titlebar-state", onTitlebar);
                ipc.off("browser-inset", onBrowserInset);
            },
        };
        const id = device.getResourceURI();
        let tab = this.findTabById(id);
        const wasPending = (tab === null || tab === void 0 ? void 0 : tab.loaded) == null && (tab === null || tab === void 0 ? void 0 : tab.pending) != null;
        const selected = tab != null && (this.openingTabs.delete(tab) || wasPending);
        if (tab && tab.loaded == null) {
            tab.loaded = loaded;
            tab.pending = undefined;
            tab.accountEmail = options.accountEmail;
        }
        else {
            tab = { id, loaded, accountEmail: options.accountEmail };
            const replaced = options.replace && this.findTab(options.replace);
            if (replaced) {
                this.tabs[this.tabs.indexOf(replaced)] = tab;
                this.replacedTabs.add(replaced);
                (_b = loaded.titlebar) !== null && _b !== void 0 ? _b : (loaded.titlebar = (_a = replaced.loaded) === null || _a === void 0 ? void 0 : _a.titlebar);
            }
            else {
                this.tabs.push(tab);
            }
        }
        const added = tab;
        this.window.contentView.addChildView(device.getView());
        // NOTE: Adding a child view again moves it to the top.
        this.window.contentView.addChildView(this.tabBar);
        this.layout();
        if (added !== this.active && (selected || options.silent)) {
            this.updateVisibility(false);
            this.pushState();
            return;
        }
        this.setActive(added);
        this.show();
    }
    adopt({ device, ipc, titlebar, browserInset, accountEmail }) {
        this.add(device, ipc, { titlebar, browserInset, accountEmail });
        ipc.notify("fullscreen-change", this.window.isFullScreen());
    }
    popOut(tab) {
        const loaded = tab.loaded;
        if (loaded == null || this.deps.popOut == null) {
            return;
        }
        loaded.ipc.notify("titlebar-dismiss");
        this.removeTab(tab);
        this.deps.popOut({
            device: loaded.device,
            ipc: loaded.ipc,
            titlebar: loaded.titlebar,
            browserInset: loaded.browserInset,
            accountEmail: tab.accountEmail,
        });
    }
    activate(device) {
        const tab = this.findTab(device);
        if (tab) {
            this.setActive(tab);
            this.show();
        }
    }
    setAccountEmail(device, accountEmail) {
        const tab = this.findTab(device);
        if (tab) {
            tab.accountEmail = accountEmail;
        }
    }
    refreshTabs() {
        this.pushState();
    }
    selectIndex(index) {
        const tab = this.tabs[index];
        if (tab) {
            this.setActive(tab);
        }
    }
    selectPosition(position) {
        if (this.isPopout()) {
            this.selectIndex(position);
        }
        else if (position === 0) {
            this.setActive(undefined);
        }
        else {
            this.selectIndex(position - 1);
        }
    }
    selectLast() {
        this.selectIndex(this.tabs.length - 1);
    }
    // From Home, the next tab is the first and the previous one the last.
    selectNext(delta) {
        const count = this.tabs.length;
        if (this.isPopout()) {
            if (count === 0) {
                return;
            }
            const current = this.active ? this.tabs.indexOf(this.active) : 0;
            this.selectIndex((current + delta + count) % count);
            return;
        }
        const positions = count + 1;
        const current = this.active ? this.tabs.indexOf(this.active) + 1 : 0;
        const next = (current + delta + positions) % positions;
        this.setActive(next === 0 ? undefined : this.tabs[next - 1]);
    }
    moveActive(delta) {
        if (this.active) {
            this.move(this.active, this.tabs.indexOf(this.active) + delta);
        }
    }
    move(tab, index) {
        const from = this.tabs.indexOf(tab);
        const to = Math.max(0, Math.min(index, this.tabs.length - 1));
        if (from === -1 || from === to) {
            return;
        }
        this.tabs.splice(from, 1);
        this.tabs.splice(to, 0, tab);
        this.pushState();
    }
    closeActive() {
        if (this.active) {
            void this.closeTab(this.active);
        }
    }
    async close(device) {
        const tab = this.findTab(device);
        if (tab) {
            await this.closeTab(tab);
        }
    }
    async closeTab(tab) {
        var _a, _b;
        const closed = this.closedTabOf(tab);
        if (tab.loaded) {
            if (!(await tab.loaded.device.requestClose())) {
                return false;
            }
        }
        else {
            this.removeTab(tab);
        }
        if (closed) {
            (_b = (_a = this.deps).onTabClosed) === null || _b === void 0 ? void 0 : _b.call(_a, closed);
        }
        return true;
    }
    closedTabOf(tab) {
        var _a;
        // NOTE: A tab still creating its document has no URI to reopen yet.
        if ((_a = tab.pending) === null || _a === void 0 ? void 0 : _a.placeholder) {
            return undefined;
        }
        if ((0, shared_1.chatDocumentId)(tab.id) != null && !this.tabInfo(tab).canRename) {
            return undefined;
        }
        return {
            uri: tab.id,
            conversationId: tab.loaded
                ? tab.loaded.device.activeConversationId
                : tab.conversationId,
            browserUrl: this.browserUrlOf(tab),
        };
    }
    /**
     * Closes every cloud document's tab, also ones still being created or
     * fetched, without asking: they belong to the account signed in before.
     * Open ones save first, and ask about changes that don't save, one at a
     * time. Reopen Closed Tab doesn't offer them.
     */
    async closeCloudTabs() {
        var _a;
        // NOTE: Only cloud documents open in a pending tab.
        const tabs = this.tabs.filter((tab) => tab.pending != null || (0, cloud_documents_1.isCloudDocumentURI)(tab.id));
        for (const tab of tabs) {
            if (!tab.loaded) {
                this.removeTab(tab);
            }
        }
        for (const tab of tabs) {
            const device = (_a = tab.loaded) === null || _a === void 0 ? void 0 : _a.device;
            if (!device) {
                continue;
            }
            try {
                await device.saveAndClose();
            }
            catch (e) {
                logger_1.logger.error("Failed to save a cloud document before closing it", e);
                Sentry.captureException(e);
                const intl = (0, i18n_1.getIntl)();
                await electron_1.dialog.showMessageBox(this.window, {
                    type: "error",
                    message: intl.formatMessage(dialog_messages_1.signedOutSaveMessages.failed, {
                        name: (0, shared_1.getDocumentFileName)(tab.id),
                    }),
                    detail: e instanceof Error ? e.message : String(e),
                    buttons: [intl.formatMessage(dialog_messages_1.dialogMessages.ok)],
                });
                // NOTE: It closes all the same: it belongs to the account before.
                device.close();
            }
        }
    }
    // Asks every document to close, one at a time, and stops at the first one
    // the user keeps open. Documents opened while it runs are asked too.
    requestCloseAll() {
        if (this.closingAll == null) {
            this.closingAll = this.closeAllTabs().finally(() => {
                this.closingAll = undefined;
            });
        }
        return this.closingAll;
    }
    // Only documents are asked: a tab that was never opened has nothing to save.
    async closeAllTabs() {
        const asked = new Set();
        for (;;) {
            const next = this.tabs.find((tab) => tab.loaded && !asked.has(tab));
            if ((next === null || next === void 0 ? void 0 : next.loaded) == null) {
                return true;
            }
            asked.add(next);
            if (!(await next.loaded.device.requestClose())) {
                return false;
            }
        }
    }
    async closeTabs(tabs) {
        for (const tab of tabs) {
            if (!(await this.closeTab(tab))) {
                return false;
            }
        }
        return true;
    }
    loadedTabs() {
        const loaded = [];
        for (const tab of this.tabs) {
            if (tab.loaded) {
                loaded.push(tab.loaded);
            }
        }
        return loaded;
    }
    findTab(device) {
        return this.tabs.find((tab) => { var _a; return ((_a = tab.loaded) === null || _a === void 0 ? void 0 : _a.device) === device; });
    }
    // The document tabs, including ones restored at launch that haven't opened
    // their document yet. A chat without a canvas isn't a document.
    documents() {
        return this.tabs
            .filter((tab) => (0, shared_1.chatDocumentId)(tab.id) == null)
            .map((tab) => ({
            uri: tab.id,
            name: (0, shared_1.getDocumentFileName)(tab.id),
            focusedAt: tab.focusedAt,
        }));
    }
    findTabById(id) {
        if (id == null) {
            return undefined;
        }
        return this.tabs.find((tab) => tab.id === id);
    }
    remove(device) {
        var _a;
        const tab = this.findTab(device);
        if (tab) {
            this.removeTab(tab);
            return;
        }
        for (const replaced of this.replacedTabs) {
            if (((_a = replaced.loaded) === null || _a === void 0 ? void 0 : _a.device) === device) {
                this.replacedTabs.delete(replaced);
                replaced.loaded.dispose();
                if (!this.window.isDestroyed()) {
                    this.window.contentView.removeChildView(device.getView());
                }
            }
        }
    }
    removeTab(tab, showHome = false) {
        var _a;
        var _b;
        const index = this.tabs.indexOf(tab);
        if (index === -1) {
            return;
        }
        this.tabs.splice(index, 1);
        this.openingTabs.delete(tab);
        if (tab.pending) {
            tab.pending.closed = true;
        }
        (_a = tab.loaded) === null || _a === void 0 ? void 0 : _a.dispose();
        if (this.window.isDestroyed()) {
            if (tab === this.active) {
                this.active = undefined;
            }
            return;
        }
        if (tab.loaded) {
            this.window.contentView.removeChildView(tab.loaded.device.getView());
        }
        if (this.isPopout() && this.tabs.length === 0) {
            this.active = undefined;
            this.window.destroy();
            return;
        }
        if (tab === this.active) {
            this.active = undefined;
            this.setActive(showHome ? undefined : ((_b = this.tabs[index]) !== null && _b !== void 0 ? _b : this.tabs[index - 1]));
        }
        else {
            this.pushState();
        }
    }
    setActive(tab, focus = true) {
        var _a, _b;
        var _c;
        const previous = this.active;
        if (previous !== tab) {
            (0, dev_web_import_1.closeDevWebImport)(this.getActiveWebContents());
            ((_c = (_a = previous === null || previous === void 0 ? void 0 : previous.loaded) === null || _a === void 0 ? void 0 : _a.ipc) !== null && _c !== void 0 ? _c : this.ipc).notify("titlebar-dismiss");
        }
        this.active = tab;
        if (tab != null) {
            tab.focusedAt = Date.now();
        }
        if (tab == null && previous != null) {
            this.revealHome();
        }
        else {
            this.updateVisibility(focus);
        }
        this.pushState();
        if (tab != null && tab.loaded == null) {
            if (tab.pending == null) {
                void this.openTab(tab);
            }
        }
        else {
            this.deps.onActivate((_b = tab === null || tab === void 0 ? void 0 : tab.loaded) === null || _b === void 0 ? void 0 : _b.device);
        }
    }
    // A tab whose document does not open is removed, and Home is shown rather
    // than the next tab, which would open another document.
    async openTab(tab) {
        if (this.openingTabs.has(tab)) {
            return;
        }
        this.openingTabs.add(tab);
        try {
            await this.deps.openTab(tab.id, tab.conversationId, tab.browserUrl);
        }
        catch (e) {
            logger_1.logger.error(`[app-window] failed to open ${tab.id}`, e);
            Sentry.captureException(e);
        }
        this.openingTabs.delete(tab);
        if (tab.loaded == null && this.tabs.includes(tab)) {
            this.removeTab(tab, true);
        }
    }
    // NOTE: Home is hidden while a document is open, so it needs a frame to
    // paint after it learns it is active. Hiding the document first shows the
    // empty window for that frame, so the document stays until Home has painted.
    revealHome() {
        const token = ++this.homeRevealToken;
        let done = false;
        const reveal = () => {
            if (done) {
                return;
            }
            done = true;
            clearTimeout(timeout);
            this.ipc.off("home:shown", reveal);
            if (token === this.homeRevealToken && this.active == null) {
                this.updateVisibility();
            }
        };
        const timeout = setTimeout(reveal, HOME_REVEAL_TIMEOUT_MS);
        this.ipc.on("home:shown", reveal);
    }
    updateVisibility(focus = true) {
        var _a;
        for (const tab of this.tabs) {
            (_a = tab.loaded) === null || _a === void 0 ? void 0 : _a.device.getView().setVisible(tab === this.active);
        }
        this.updateShown();
        this.layoutTabBar();
        if (focus) {
            this.focusActive();
        }
    }
    // NOTE: Only the active tab of a window that is shown and not minimized is
    // seen. Cloud documents poll for changes only then.
    updateShown() {
        var _a;
        const windowShown = !this.window.isDestroyed() &&
            this.window.isVisible() &&
            !this.window.isMinimized();
        for (const tab of this.tabs) {
            (_a = tab.loaded) === null || _a === void 0 ? void 0 : _a.device.setShown(windowShown && tab === this.active);
        }
    }
    focusActive() {
        const contents = this.getActiveWebContents();
        if (!contents.isDestroyed() && this.window.isFocused()) {
            contents.focus();
        }
    }
    updateTitle() {
        var _a;
        if (this.window.isDestroyed()) {
            return;
        }
        this.window.setTitle(this.active ? this.tabInfo(this.active).name : "OpenCanvas");
        if (constants_1.IS_MAC) {
            this.window.setRepresentedFilename((_a = (this.active && this.filePathOf(this.active))) !== null && _a !== void 0 ? _a : "");
        }
    }
    layout() {
        if (this.window.isDestroyed()) {
            return;
        }
        const { width, height } = this.window.getContentBounds();
        for (const { device } of this.loadedTabs()) {
            device.getView().setBounds({ x: 0, y: 0, width, height });
        }
        this.layoutTabBar();
    }
    layoutTabBar() {
        var _a, _b, _c, _d;
        var _e, _f;
        if (this.window.isDestroyed()) {
            return;
        }
        const { width, height: contentHeight } = this.window.getContentBounds();
        const inset = (_b = (_a = this.active) === null || _a === void 0 ? void 0 : _a.loaded) === null || _b === void 0 ? void 0 : _b.browserInset;
        const animate = (_e = inset === null || inset === void 0 ? void 0 : inset.animate) !== null && _e !== void 0 ? _e : false;
        const inner = Math.max(0, width - ((_f = inset === null || inset === void 0 ? void 0 : inset.width) !== null && _f !== void 0 ? _f : 0));
        this.tabBar.setBounds({
            x: 0,
            y: 0,
            width: animate ? width : inner,
            // NOTE: dropdowns rendered in the tab bar page need room below the bar.
            height: this.tabBarExpanded ? contentHeight : shared_1.DESKTOP_TAB_BAR_HEIGHT,
        });
        const next = {
            width: animate || inner < width ? inner : undefined,
            animate,
        };
        if (next.width !== ((_c = this.tabBarWidth) === null || _c === void 0 ? void 0 : _c.width) ||
            next.animate !== ((_d = this.tabBarWidth) === null || _d === void 0 ? void 0 : _d.animate)) {
            this.tabBarWidth = next;
            this.tabBarIPC.notify("tabs:width", next);
        }
    }
    browserUrlOf(tab) {
        var _a;
        return ((_a = tab.loaded) === null || _a === void 0 ? void 0 : _a.titlebar)
            ? tab.loaded.titlebar.browserViewUrl
            : tab.browserUrl;
    }
    tabInfo(tab) {
        var _a, _b;
        var _c, _d, _e;
        const browserUrl = this.browserUrlOf(tab);
        if (tab.loaded) {
            return Object.assign(Object.assign({}, tab.loaded.device.getTab()), { browserUrl });
        }
        if ((_a = tab.pending) === null || _a === void 0 ? void 0 : _a.placeholder) {
            return {
                id: tab.id,
                name: (_c = tab.pending.name) !== null && _c !== void 0 ? _c : "",
                document: {
                    kind: shared_1.DocumentKind.Managed,
                    source: shared_1.DocumentSource.File,
                    isDirty: false,
                    isReadonly: false,
                    autoSaveTarget: shared_1.AutoSaveTarget.DocumentFile,
                },
                isLoading: true,
            };
        }
        if ((0, shared_1.chatDocumentId)(tab.id) != null) {
            return {
                id: tab.id,
                name: (_d = tab.name) !== null && _d !== void 0 ? _d : (0, utils_1.chatTabName)(),
                canRename: tab.name != null,
                browserUrl,
            };
        }
        const kind = (0, utils_1.documentKindForURI)(tab.id);
        return Object.assign({ id: tab.id, name: (_e = (_b = tab.pending) === null || _b === void 0 ? void 0 : _b.name) !== null && _e !== void 0 ? _e : (0, shared_1.getDocumentDisplayName)((0, shared_1.getDocumentFileName)(tab.id), kind), canRename: kind !== shared_1.DocumentKind.Bundled, browserUrl, document: {
                kind,
                source: shared_1.DocumentSource.File,
                isDirty: false,
                isReadonly: kind === shared_1.DocumentKind.Bundled,
                autoSaveTarget: (0, shared_1.autoSaveTargetFor)(kind, shared_1.AutoSaveTarget.BackupFile),
            } }, (tab.pending ? { isLoading: true } : {}));
    }
    filePathOf(tab) {
        if (tab.loaded) {
            return tab.loaded.device.getRepresentedFilename();
        }
        return tab.id.startsWith("file:") ? (0, node_url_1.fileURLToPath)(tab.id) : undefined;
    }
    getState() {
        var _a, _b;
        return {
            tabs: this.tabs.map((tab) => this.tabInfo(tab)),
            activeTabId: (_a = this.active) === null || _a === void 0 ? void 0 : _a.id,
            isFullscreen: this.window.isFullScreen(),
            isMaximized: this.window.isMaximized(),
            isPopout: this.isPopout(),
            titlebar: this.active ? (_b = this.active.loaded) === null || _b === void 0 ? void 0 : _b.titlebar : this.homeTitlebar,
            workspace: this.tabBarWorkspace(),
        };
    }
    // The tab bar shows the active document's workspace. Home has none, so it
    // shows the folder the next chat starts in.
    tabBarWorkspace() {
        var _a;
        const device = (_a = this.getActiveTab()) === null || _a === void 0 ? void 0 : _a.device;
        if (device) {
            return device.getAgentWorkspace();
        }
        const folder = config_1.desktopConfig.get("lastWorkspaceFolder");
        return folder == null
            ? { folder: undefined, chosen: false, cwd: "", key: "home" }
            : { folder, chosen: true, cwd: folder, key: "home" };
    }
    getPresenceInfo() {
        var _a;
        const tab = this.active;
        if (!tab) {
            return { kind: "home" };
        }
        const info = this.tabInfo(tab);
        const isChat = (0, shared_1.chatDocumentId)(tab.id) != null;
        return {
            kind: isChat ? "chat" : "design",
            name: (info === null || info === void 0 ? void 0 : info.name) || tab.name || undefined,
            activity: (_a = tab.loaded) === null || _a === void 0 ? void 0 : _a.device.agentActivity,
        };
    }
    pushState() {
        var _a;
        if (this.window.isDestroyed()) {
            return;
        }
        this.updateTitle();
        const state = this.getState();
        if (!this.isPopout()) {
            this.deps.presenceChanged?.(this.getPresenceInfo());
        }
        // NOTE: The tab bar view takes presses even where it is transparent, so a
        // page that covers the whole window hides it.
        this.tabBar.setVisible(((_a = state.titlebar) === null || _a === void 0 ? void 0 : _a.cover) !== shared_1.DesktopTitlebarCover.Hidden);
        this.ipc.notify("tabs:state", state);
        this.tabBarIPC.notify("tabs:state", state);
        this.saveTabs();
    }
    startSavingTabs() {
        this.savingTabs = true;
        this.saveTabs();
    }
    saveTabs() {
        if (!this.savingTabs || (0, quit_state_1.isQuitting)()) {
            return;
        }
        // NOTE: A tab whose document is still being created has no URI yet.
        const saved = this.tabs.filter((tab) => { var _a; return !((_a = tab.pending) === null || _a === void 0 ? void 0 : _a.placeholder); });
        const tabData = {};
        for (const tab of saved) {
            tabData[tab.id] = {
                conversationId: tab.loaded
                    ? tab.loaded.device.activeConversationId
                    : tab.conversationId,
                browserUrl: this.browserUrlOf(tab),
                accountEmail: tab.accountEmail,
            };
        }
        (0, desktop_tabs_1.saveDesktopTabs)({
            uris: saved.map((tab) => tab.id),
            active: this.active && saved.includes(this.active) ? this.active.id : undefined,
            tabData,
        });
    }
    routeAction(request) {
        let target = this.active;
        if (request.tabId != null) {
            target = this.findTabById(request.tabId);
            if (!target) {
                return;
            }
        }
        if (!target) {
            this.window.webContents.focus();
            this.ipc.notify("titlebar-action", request);
            return;
        }
        if (target !== this.active) {
            this.setActive(target);
        }
        if (target.loaded) {
            target.loaded.device.getWebContents().focus();
            target.loaded.ipc.notify("titlebar-action", request);
        }
    }
    referenceRequest(tab) {
        var _a;
        if (this.tabInfo(tab).document) {
            return { kind: shared_1.ReferenceKind.Document, uri: tab.id };
        }
        const conversationId = tab.loaded
            ? tab.loaded.device.activeConversationId
            : ((_a = tab.conversationId) !== null && _a !== void 0 ? _a : (0, shared_1.chatDocumentId)(tab.id));
        return conversationId == null
            ? undefined
            : { kind: shared_1.ReferenceKind.Chat, conversationId };
    }
    async showTabMenu(id, anchor) {
        const tab = this.findTabById(id);
        if (!tab) {
            return;
        }
        const request = this.referenceRequest(tab);
        let reference;
        if (request != null) {
            try {
                reference = await this.deps.resolveReference(request);
            }
            catch (e) {
                logger_1.logger.error("Failed to resolve the tab's reference", e);
                Sentry.captureException(e);
            }
        }
        if (this.window.isDestroyed() || !this.tabs.includes(tab)) {
            return;
        }
        const intl = (0, i18n_1.getIntl)();
        const filePath = this.filePathOf(tab);
        const others = this.tabs.filter((other) => other !== tab);
        const menu = electron_1.Menu.buildFromTemplate([
            {
                label: intl.formatMessage(this.tabInfo(tab).document
                    ? exports.tabMenuMessages.renameDocument
                    : exports.tabMenuMessages.renameChat),
                enabled: tab.loaded != null && this.tabInfo(tab).canRename === true,
                click: () => {
                    this.routeAction({
                        action: shared_1.DesktopTitlebarAction.Rename,
                        anchor,
                        tabId: id,
                        open: true,
                    });
                },
            },
            {
                label: intl.formatMessage(this.tabInfo(tab).document
                    ? exports.tabMenuMessages.copyDocument
                    : exports.tabMenuMessages.copyChat),
                enabled: reference != null,
                click: () => {
                    if (reference) {
                        (0, file_reference_1.copyFileReference)(reference).catch((e) => {
                            logger_1.logger.error("Failed to copy a reference", e);
                            Sentry.captureException(e);
                        });
                    }
                },
            },
            {
                label: intl.formatMessage(constants_1.IS_MAC
                    ? exports.tabMenuMessages.revealInFinder
                    : exports.tabMenuMessages.showInFolder),
                enabled: filePath != null,
                click: () => {
                    if (filePath) {
                        electron_1.shell.showItemInFolder(filePath);
                    }
                },
            },
            ...(this.deps.canCopyToCloud(tab.id)
                ? [
                    {
                        label: intl.formatMessage(exports.tabMenuMessages.turnIntoCloudFile),
                        enabled: tab.loaded != null && !this.deps.isCopyingToCloud(tab.id),
                        click: () => {
                            var _a;
                            if (tab !== this.active) {
                                this.setActive(tab);
                            }
                            this.focusActive();
                            (_a = tab.loaded) === null || _a === void 0 ? void 0 : _a.ipc.notify("turn-into-cloud-file");
                        },
                    },
                ]
                : []),
            { type: "separator" },
            ...(this.isPopout()
                ? []
                : [
                    {
                        label: intl.formatMessage(exports.tabMenuMessages.popOut),
                        enabled: tab.loaded != null,
                        click: () => this.popOut(tab),
                    },
                    { type: "separator" },
                ]),
            {
                label: intl.formatMessage(this.isPopout()
                    ? exports.tabMenuMessages.closeWindow
                    : exports.tabMenuMessages.closeTab),
                click: () => {
                    void this.closeTab(tab);
                },
            },
            ...(this.isPopout()
                ? []
                : [
                    {
                        label: intl.formatMessage(exports.tabMenuMessages.closeOthers),
                        enabled: others.length > 0,
                        click: () => {
                            void this.closeTabs(others);
                        },
                    },
                ]),
        ]);
        menu.popup({ window: this.window });
    }
    showApplicationMenu(anchor) {
        const menu = electron_1.Menu.getApplicationMenu();
        if (constants_1.IS_MAC || !menu) {
            return;
        }
        // Native Edit roles must target the document instead of the tab bar view.
        this.focusActive();
        menu.popup({
            window: this.window,
            x: Math.round(anchor.x),
            y: Math.round(anchor.y + anchor.height + 4),
        });
    }
    showPenMenu(anchor, links, fromKeyboard) {
        var _a;
        const intl = (0, i18n_1.getIntl)();
        const menu = electron_1.Menu.buildFromTemplate([
            ...links
                .filter(({ url }) => url.startsWith("https://"))
                .map(({ label, url }) => ({
                label,
                click: () => {
                    void electron_1.shell.openExternal(url);
                },
            })),
            { type: "separator" },
            {
                label: intl.formatMessage(penMenuMessages.toggleTheme),
                click: () => this.deps.toggleTheme(),
            },
            {
                label: intl.formatMessage(penMenuMessages.toggleInterface),
                accelerator: "CmdOrCtrl+\\",
                registerAccelerator: false,
                enabled: ((_a = this.active) === null || _a === void 0 ? void 0 : _a.loaded) != null,
                click: () => {
                    var _a, _b;
                    (_b = (_a = this.active) === null || _a === void 0 ? void 0 : _a.loaded) === null || _b === void 0 ? void 0 : _b.ipc.notify("toggle-ui-visibility");
                },
            },
            { type: "separator" },
            {
                label: intl.formatMessage(penMenuMessages.cliDocs),
                click: () => {
                    void electron_1.shell.openExternal("https://docs.pen.dev/for-developers/pen-cli");
                },
            },
        ]);
        menu.popup({
            window: this.window,
            x: Math.round(anchor.x),
            y: Math.round(anchor.y + anchor.height + 4),
            callback: () => {
                if (!fromKeyboard) {
                    this.focusActive();
                }
            },
        });
    }
    showNewTabMenu(anchor) {
        const intl = (0, i18n_1.getIntl)();
        const menu = electron_1.Menu.buildFromTemplate([
            {
                label: intl.formatMessage({ id: "tabBar.newDesignFile", defaultMessage: "Design file" }),
                click: () => {
                    var _a, _b;
                    (_b = (_a = this.deps).newDesign) === null || _b === void 0 ? void 0 : _b.call(_a);
                },
            },
            {
                label: intl.formatMessage({ id: "tabBar.newChat", defaultMessage: "Chat" }),
                click: () => {
                    var _a, _b;
                    (_b = (_a = this.deps).newTab) === null || _b === void 0 ? void 0 : _b.call(_a);
                },
            },
        ]);
        menu.popup({
            window: this.window,
            x: Math.round(anchor.x),
            y: Math.round(anchor.y + anchor.height + 4),
            callback: () => {
                this.focusActive();
            },
        });
    }
    createWindow() {
        var _a;
        var _b;
        const bounds = (_b = (_a = this.options.popout) === null || _a === void 0 ? void 0 : _a.bounds) !== null && _b !== void 0 ? _b : config_1.desktopConfig.get("windowBounds");
        const options = {
            width: bounds.width,
            height: bounds.height,
            x: bounds.x,
            y: bounds.y,
            minWidth: 560,
            minHeight: 400,
            show: false,
            title: "OpenCanvas",
            autoHideMenuBar: process.platform === "linux",
            frame: !constants_1.IS_MAC && process.platform !== "win32",
            backgroundColor: (0, config_1.getWindowBackgroundColor)(electron_1.nativeTheme.shouldUseDarkColors),
            webPreferences: {
                nodeIntegration: false,
                contextIsolation: true,
                backgroundThrottling: false,
                preload: path.join(__dirname, "preload.js"),
            },
        };
        if (constants_1.IS_MAC) {
            options.titleBarStyle = "hiddenInset";
            options.trafficLightPosition = {
                x: shared_1.DESKTOP_TAB_BAR_ISLAND_INSET + 10,
                y: shared_1.DESKTOP_TAB_BAR_ISLAND_INSET +
                    Math.round((shared_1.DESKTOP_TAB_BAR_ISLAND_HEIGHT - TRAFFIC_LIGHT_SIZE) / 2) -
                    2,
            };
        }
        const window = new electron_1.BrowserWindow(options);
        if (process.platform === "win32") {
            // Auto-hide lets Alt reveal the bar. Hide it while keeping menu shortcuts active.
            window.setMenuBarVisibility(false);
        }
        window.on("page-title-updated", (e) => e.preventDefault());
        window.webContents.on("will-navigate", (e) => {
            // NOTE(sedivy): Reloads pass, Vite's dev client reloads the page after re-optimizing deps.
            if (e.url !== window.webContents.getURL()) {
                e.preventDefault();
            }
        });
        window.webContents.setWindowOpenHandler(({ url }) => {
            if (url.startsWith("http://") || url.startsWith("https://")) {
                void electron_1.shell.openExternal(url);
            }
            return { action: "deny" };
        });
        window.on("resize", () => {
            this.layout();
            this.dismissTitlebarOnResize();
        });
        window.on("resized", () => {
            this.endResize();
            if (!this.isPopout() && !window.isDestroyed() && !window.isFullScreen()) {
                config_1.desktopConfig.set("windowBounds", window.getBounds());
            }
        });
        window.on("focus", () => {
            var _a;
            this.focusActive();
            const tab = this.active;
            if (tab == null) {
                return;
            }
            tab.focusedAt = Date.now();
            const device = (_a = tab.loaded) === null || _a === void 0 ? void 0 : _a.device;
            if (device == null) {
                return;
            }
            this.deps.onActivate(device);
        });
        window.on("show", () => this.updateShown());
        window.on("hide", () => this.updateShown());
        window.on("minimize", () => this.updateShown());
        window.on("restore", () => this.updateShown());
        window.on("enter-full-screen", () => this.onFullscreenChanged(true));
        window.on("leave-full-screen", () => this.onFullscreenChanged(false));
        window.on("maximize", () => this.pushState());
        window.on("unmaximize", () => this.pushState());
        window.on("close", (event) => {
            if ((0, quit_state_1.isQuitApproved)()) {
                return;
            }
            event.preventDefault();
            if (this.isPopout()) {
                this.closeActive();
                return;
            }
            // NOTE: Closing the only window quits on platforms where that is
            // expected. Quitting asks about every open document. On macOS the
            // window only hides, and everything in it keeps running until it is
            // shown again.
            if (!constants_1.IS_MAC) {
                electron_1.app.quit();
                return;
            }
            this.hideWindow();
        });
        window.on("closed", () => {
            this.ipc.dispose();
            this.tabBarIPC.dispose();
            this.endResize();
            this.tabBar.webContents.close();
            for (const { device } of this.loadedTabs()) {
                device.getWebContents().close();
            }
        });
        return window;
    }
    // NOTE: A full-screen window hidden as it is leaves an empty Space behind,
    // so it leaves full screen first.
    hideWindow() {
        if (this.window.isFullScreen()) {
            this.window.once("leave-full-screen", () => this.window.hide());
            this.window.setFullScreen(false);
            return;
        }
        this.window.hide();
    }
    onFullscreenChanged(isFullscreen) {
        for (const { ipc } of this.loadedTabs()) {
            ipc.notify("fullscreen-change", isFullscreen);
        }
        this.pushState();
        // NOTE(zaza): Electron has a bug where it only ends the HTML fullscreen mode for the window's own `webContents`.
        // Tabs are nested `WebContentsView`s so we must do for them manually.
        if (!isFullscreen) {
            for (const { device } of this.loadedTabs()) {
                device
                    .getView()
                    .webContents.executeJavaScript("document.fullscreenElement && document.exitFullscreen()", true)
                    .catch(() => { });
            }
        }
    }
    // NOTE: Popups anchored to the tab bar would stay where they were, so they
    // close once when a resize starts.
    dismissTitlebarOnResize() {
        var _a, _b;
        var _c;
        if (this.resizeSettleTimeout == null) {
            ((_c = (_b = (_a = this.active) === null || _a === void 0 ? void 0 : _a.loaded) === null || _b === void 0 ? void 0 : _b.ipc) !== null && _c !== void 0 ? _c : this.ipc).notify("titlebar-dismiss");
        }
        else {
            clearTimeout(this.resizeSettleTimeout);
        }
        this.resizeSettleTimeout = setTimeout(() => this.endResize(), RESIZE_SETTLE_MS);
    }
    endResize() {
        clearTimeout(this.resizeSettleTimeout);
        this.resizeSettleTimeout = undefined;
    }
    // The tab bar is its own transparent view above the editors.
    createTabBar() {
        const view = new electron_1.WebContentsView({
            webPreferences: {
                nodeIntegration: false,
                contextIsolation: true,
                backgroundThrottling: false,
                preload: path.join(__dirname, "preload.js"),
            },
        });
        view.setBackgroundColor("#00000000");
        const contents = view.webContents;
        contents.on("will-navigate", (e) => {
            // NOTE(sedivy): Reloads pass, Vite's dev client reloads the page after re-optimizing deps.
            if (e.url !== contents.getURL()) {
                e.preventDefault();
            }
        });
        contents.setWindowOpenHandler(() => ({ action: "deny" }));
        this.window.contentView.addChildView(view);
        return view;
    }
    setupTabBarIPC(ipc) {
        ipc.handle("tabs:load", () => this.getState());
        ipc.handle("tabs:application-menu-data", () => (0, menu_1.getApplicationMenuData)());
        ipc.on("tabs:application-menu-action", ({ path }) => {
            (0, menu_1.runApplicationMenuItem)(path);
        });
        ipc.on("tabs:menu-expanded", ({ expanded }) => {
            this.tabBarExpanded = !!expanded;
            this.layoutTabBar();
        });
        ipc.on("tabs:activate", ({ id, focus = true }) => {
            if (id == null) {
                this.setActive(undefined);
                return;
            }
            const tab = this.findTabById(id);
            if (tab) {
                this.setActive(tab, focus);
            }
        });
        ipc.on("tabs:focus", () => this.focusActive());
        ipc.on("window:minimize", () => {
            if (!this.window.isDestroyed()) {
                this.window.minimize();
            }
        });
        ipc.on("window:toggle-maximize", () => {
            if (this.window.isDestroyed() || this.window.isFullScreen()) {
                return;
            }
            if (this.window.isMaximized()) {
                this.window.unmaximize();
            }
            else {
                this.window.maximize();
            }
        });
        ipc.on("window:close", () => {
            if (!this.window.isDestroyed()) {
                this.window.close();
            }
        });
        ipc.on("tabs:dismiss-dialog", () => {
            var _a, _b;
            var _c;
            ((_c = (_b = (_a = this.active) === null || _a === void 0 ? void 0 : _a.loaded) === null || _b === void 0 ? void 0 : _b.ipc) !== null && _c !== void 0 ? _c : this.ipc).notify("titlebar-dismiss-dialog");
        });
        ipc.on("tabs:move", ({ id, index }) => {
            const tab = this.findTabById(id);
            if (tab) {
                this.move(tab, index);
            }
            else {
                this.pushState();
            }
        });
        ipc.on("tabs:close", ({ id }) => {
            const tab = this.findTabById(id);
            if (tab) {
                void this.closeTab(tab);
            }
        });
        ipc.on("tabs:action", (request) => {
            this.routeAction(request);
        });
        ipc.on("tabs:application-menu", ({ anchor }) => {
            this.showApplicationMenu(anchor);
        });
        ipc.on("tabs:pen-menu", ({ anchor, links, fromKeyboard = false, }) => {
            this.showPenMenu(anchor, links, fromKeyboard);
        });
        ipc.on("tabs:new", () => {
            var _a, _b;
            (_b = (_a = this.deps).newTab) === null || _b === void 0 ? void 0 : _b.call(_a);
        });
        ipc.on("tabs:new-design", () => {
            var _a, _b;
            (_b = (_a = this.deps).newDesign) === null || _b === void 0 ? void 0 : _b.call(_a);
        });
        ipc.on("tabs:new-menu", ({ anchor }) => {
            this.showNewTabMenu(anchor);
        });
        ipc.on("tabs:context-menu", ({ id, anchor }) => {
            this.showTabMenu(id, anchor).catch((e) => {
                logger_1.logger.error("Failed to show the tab menu", e);
                Sentry.captureException(e);
            });
        });
    }
    loadPage(contents, route) {
        contents.on("render-process-gone", (_event, details) => {
            if (details.reason === "clean-exit" ||
                contents.isDestroyed() ||
                (0, quit_state_1.isQuitting)()) {
                return;
            }
            logger_1.logger.error(`[app-window] ${route} process gone: ${details.reason}`);
            Sentry.captureException(new Error(`${route} process gone: ${details.reason}`));
            this.load(contents, route);
        });
        this.load(contents, route);
    }
    load(contents, route) {
        const url = constants_1.IS_DEV
            ? `http://localhost:${constants_1.EDITOR_PORT}/#/${route}`
            : `${constants_1.APP_PROTOCOL}://editor/#/${route}`;
        contents.loadURL(url).catch((e) => {
            logger_1.logger.error(`[app-window] failed to load ${url}`, e);
            Sentry.captureException(e);
        });
    }
}
exports.AppWindow = AppWindow;
