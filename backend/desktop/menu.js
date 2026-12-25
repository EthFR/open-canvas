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
var _a;
Object.defineProperty(exports, "__esModule", { value: true });
exports.menuMessages = void 0;
exports.buildRecentFilesMenu = buildRecentFilesMenu;
exports.applyStoredLocale = applyStoredLocale;
exports.setupMenu = setupMenu;
exports.refreshApplicationMenu = refreshApplicationMenu;
exports.updateMenuLocale = updateMenuLocale;
exports.updateAgentTextSizeMenu = updateAgentTextSizeMenu;
exports.handleCheckForUpdates = handleCheckForUpdates;
exports.getApplicationMenuData = getApplicationMenuData;
exports.runApplicationMenuItem = runApplicationMenuItem;
const node_path_1 = __importDefault(require("node:path"));
const i18n_1 = require("@ha/i18n");
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const cloud_documents_1 = require("./cloud-documents");
const config_1 = require("./config");
const constants_1 = require("./constants");
const dev_web_import_1 = require("./dev-web-import");
const logger_1 = require("./logger");
const updater_1 = require("./updater");
const packageJson = require("../package.json");
const appDisplayName = (_a = packageJson.productName) !== null && _a !== void 0 ? _a : "Pen";
exports.menuMessages = (0, i18n_1.defineMessages)({
    file: { id: "desktopMenu.file", defaultMessage: "File" },
    newChat: { id: "desktopMenu.newChat", defaultMessage: "New Chat" },
    newFile: { id: "desktopMenu.newFile", defaultMessage: "New File" },
    open: { id: "desktopMenu.open", defaultMessage: "Open…" },
    openRecent: { id: "desktopMenu.openRecent", defaultMessage: "Open Recent" },
    noRecentFiles: {
        id: "desktopMenu.noRecentFiles",
        defaultMessage: "No Recent Files",
    },
    clearRecentFiles: {
        id: "desktopMenu.clearRecentFiles",
        defaultMessage: "Clear Recent Files",
    },
    home: { id: "desktopMenu.home", defaultMessage: "Home" },
    newLocalFile: {
        id: "desktopMenu.newLocalFile",
        defaultMessage: "New Local File",
    },
    newCloudFile: {
        id: "desktopMenu.newCloudFile",
        defaultMessage: "New Cloud File",
    },
    importAssets: {
        id: "desktopMenu.importAssets",
        defaultMessage: "Import Image/SVG/Figma...",
    },
    exportSelection: {
        id: "desktopMenu.exportSelection",
        defaultMessage: "Export Selection to...",
    },
    exportSnapshot: {
        id: "desktopMenu.exportSnapshot",
        defaultMessage: "Export Snapshot...",
    },
    figmaGuide: {
        id: "desktopMenu.figmaGuide",
        defaultMessage: "Guide: How to Import from Figma...",
    },
    installCli: {
        id: "desktopMenu.installCli",
        defaultMessage: "Install 'pen' CLI...",
    },
    save: { id: "desktopMenu.save", defaultMessage: "Save" },
    saveAs: { id: "desktopMenu.saveAs", defaultMessage: "Save As…" },
    closeTab: { id: "desktopMenu.closeTab", defaultMessage: "Close Tab" },
    reopenClosedTab: {
        id: "desktopMenu.reopenClosedTab",
        defaultMessage: "Reopen Closed Tab",
    },
    settings: { id: "desktopMenu.settings", defaultMessage: "Settings…" },
    edit: { id: "desktopMenu.edit", defaultMessage: "Edit" },
    undo: { id: "desktopMenu.undo", defaultMessage: "Undo" },
    redo: { id: "desktopMenu.redo", defaultMessage: "Redo" },
    view: { id: "desktopMenu.view", defaultMessage: "View" },
    toggleUI: { id: "desktopMenu.toggleUI", defaultMessage: "Show/Hide UI" },
    agentTextSize: {
        id: "desktopMenu.chatTextSize",
        defaultMessage: "Chat Text Size",
    },
    window: { id: "desktopMenu.window", defaultMessage: "Window" },
    toggleTheme: {
        id: "desktopMenu.toggleTheme",
        defaultMessage: "Toggle Light/Dark Mode",
    },
    previousTab: {
        id: "desktopMenu.previousTab",
        defaultMessage: "Show Previous Tab",
    },
    nextTab: { id: "desktopMenu.nextTab", defaultMessage: "Show Next Tab" },
    moveTabLeft: {
        id: "desktopMenu.moveTabLeft",
        defaultMessage: "Move Tab Left",
    },
    moveTabRight: {
        id: "desktopMenu.moveTabRight",
        defaultMessage: "Move Tab Right",
    },
    help: { id: "desktopMenu.help", defaultMessage: "Help" },
    promptGallery: {
        id: "desktopMenu.promptGallery",
        defaultMessage: "Prompt Gallery && Tips",
    },
    website: { id: "desktopMenu.website", defaultMessage: "OpenCanvas Website" },
    cursorExtension: {
        id: "desktopMenu.cursorExtension",
        defaultMessage: "Cursor Extension",
    },
    vscodeExtension: {
        id: "desktopMenu.vscodeExtension",
        defaultMessage: "VSCode Extension",
    },
    discord: { id: "desktopMenu.discord", defaultMessage: "Join Our Discord" },
    cut: { id: "desktopMenu.cut", defaultMessage: "Cut" },
    copy: { id: "desktopMenu.copy", defaultMessage: "Copy" },
    paste: { id: "desktopMenu.paste", defaultMessage: "Paste" },
    delete: { id: "desktopMenu.delete", defaultMessage: "Delete" },
    selectAll: { id: "desktopMenu.selectAll", defaultMessage: "Select All" },
    toggleFullScreen: {
        id: "desktopMenu.toggleFullScreen",
        defaultMessage: "Toggle Full Screen",
    },
    minimize: { id: "desktopMenu.minimize", defaultMessage: "Minimize" },
    zoom: { id: "desktopMenu.zoom", defaultMessage: "Zoom" },
    bringAllToFront: {
        id: "desktopMenu.bringAllToFront",
        defaultMessage: "Bring All to Front",
    },
    services: { id: "desktopMenu.services", defaultMessage: "Services" },
    hideOthers: { id: "desktopMenu.hideOthers", defaultMessage: "Hide Others" },
    showAll: { id: "desktopMenu.showAll", defaultMessage: "Show All" },
    textSizeSmall: { id: "desktopMenu.textSizeSmall", defaultMessage: "Small" },
    textSizeMedium: {
        id: "desktopMenu.textSizeMedium",
        defaultMessage: "Medium",
    },
    textSizeLarge: { id: "desktopMenu.textSizeLarge", defaultMessage: "Large" },
    restartToUpdate: {
        id: "desktopMenu.restartToUpdate",
        defaultMessage: "Restart && Install Update",
    },
    checkForUpdates: {
        id: "desktopMenu.checkForUpdates",
        defaultMessage: "Check for Updates…",
    },
    noUpdatesTitle: {
        id: "desktopMenu.noUpdatesTitle",
        defaultMessage: "No Updates Available",
    },
    noUpdatesMessage: {
        id: "desktopMenu.noUpdatesMessage",
        defaultMessage: "There are currently no updates available.",
    },
});
// NOTE: Docked DevTools would open inside the page's own view, under the tab
// bar or squeezed into the editor, so they open in their own window.
function toggleDetachedDevTools(contents) {
    if (contents.isDevToolsOpened()) {
        contents.closeDevTools();
    }
    else {
        contents.openDevTools({ mode: "detach" });
    }
}
const AGENT_TEXT_SIZE_MENU_OPTIONS = [
    { label: exports.menuMessages.textSizeSmall, value: "small" },
    { label: exports.menuMessages.textSizeMedium, value: "medium" },
    { label: exports.menuMessages.textSizeLarge, value: "large" },
];
let menuDependencies;
let agentTextSizeMenuValue = "small";
const MAX_RECENT_MENU_FILES = 14;
function buildRecentFilesMenu(recent) {
    const intl = (0, i18n_1.getIntl)();
    const files = recent.getRecentFiles(MAX_RECENT_MENU_FILES);
    if (files.length === 0) {
        return [
            {
                label: intl.formatMessage(exports.menuMessages.noRecentFiles),
                enabled: false,
            },
        ];
    }
    return [
        ...files.map((fileURI) => { var _a; return ({
            label: (_a = (0, cloud_documents_1.cloudDocumentFileName)(fileURI)) !== null && _a !== void 0 ? _a : node_path_1.default.basename(fileURI),
            click: async () => {
                await recent.openRecentFile(fileURI);
            },
        }); }),
        { type: "separator" },
        {
            label: intl.formatMessage(exports.menuMessages.clearRecentFiles),
            click: () => {
                recent.clearRecentFiles();
            },
        },
    ];
}
function buildOpenRecentMenuItem(recent) {
    const intl = (0, i18n_1.getIntl)();
    return {
        label: intl.formatMessage(exports.menuMessages.openRecent),
        submenu: buildRecentFilesMenu(recent),
    };
}
function buildApplicationMenuTemplate(deps) {
    const { ipcDeviceManager, appWindow, getFocusedAppWindow, handleShowDashboard, handleNewChat, handleCreateNewFile, handleOpenDialog, handleToggleTheme, handleReopenClosedTab, recentFiles, handleCreateCloudFile, } = deps;
    const intl = (0, i18n_1.getIntl)();
    // NOTE: Commands go to the document in the active tab. Home has none.
    const getActiveResourceAndIPC = () => { var _a; return (_a = getFocusedAppWindow().getActiveTab()) !== null && _a !== void 0 ? _a : {
        device: undefined,
        ipc: undefined,
    }; };
    const settingsItem = {
        label: intl.formatMessage(exports.menuMessages.settings),
        accelerator: "CmdOrCtrl+,",
        click: () => {
            const { ipc } = getActiveResourceAndIPC();
            (ipc !== null && ipc !== void 0 ? ipc : appWindow.getIPC()).notify("open-settings", {
                section: "general",
            });
        },
    };
    const template = [
        {
            label: intl.formatMessage(exports.menuMessages.file),
            submenu: [
                {
                    label: intl.formatMessage(exports.menuMessages.newChat),
                    accelerator: "CmdOrCtrl+N",
                    click: () => {
                        handleNewChat();
                    },
                },
                {
                    label: intl.formatMessage(exports.menuMessages.newLocalFile),
                    accelerator: "CmdOrCtrl+Shift+N",
                    click: async () => {
                        return handleCreateNewFile();
                    },
                },
                {
                    label: intl.formatMessage(exports.menuMessages.newCloudFile),
                    click: async () => {
                        return handleCreateCloudFile();
                    },
                },
                {
                    label: intl.formatMessage(exports.menuMessages.open),
                    accelerator: "CmdOrCtrl+O",
                    click: async () => {
                        return handleOpenDialog();
                    },
                },
                buildOpenRecentMenuItem(recentFiles),
                {
                    label: intl.formatMessage(exports.menuMessages.home),
                    click: () => {
                        handleShowDashboard();
                    },
                },
                {
                    type: "separator",
                },
                {
                    label: intl.formatMessage(exports.menuMessages.importAssets),
                    click: () => {
                        const { ipc } = getActiveResourceAndIPC();
                        ipc === null || ipc === void 0 ? void 0 : ipc.notify("import-images");
                    },
                },
                {
                    label: intl.formatMessage(exports.menuMessages.exportSelection),
                    submenu: [
                        {
                            label: "PDF",
                            click: () => {
                                const { ipc } = getActiveResourceAndIPC();
                                ipc === null || ipc === void 0 ? void 0 : ipc.notify("export-selection", { format: "pdf" });
                            },
                        },
                        {
                            label: "SVG",
                            click: () => {
                                const { ipc } = getActiveResourceAndIPC();
                                ipc === null || ipc === void 0 ? void 0 : ipc.notify("export-selection", { format: "svg" });
                            },
                        },
                        {
                            label: "PNG",
                            click: () => {
                                const { ipc } = getActiveResourceAndIPC();
                                ipc === null || ipc === void 0 ? void 0 : ipc.notify("export-selection", { format: "png" });
                            },
                        },
                        {
                            label: "JPEG",
                            click: () => {
                                const { ipc } = getActiveResourceAndIPC();
                                ipc === null || ipc === void 0 ? void 0 : ipc.notify("export-selection", { format: "jpeg" });
                            },
                        },
                        {
                            label: "WebP",
                            click: () => {
                                const { ipc } = getActiveResourceAndIPC();
                                ipc === null || ipc === void 0 ? void 0 : ipc.notify("export-selection", { format: "webp" });
                            },
                        },
                    ],
                },
                {
                    label: intl.formatMessage(exports.menuMessages.exportSnapshot),
                    click: () => {
                        const { ipc } = getActiveResourceAndIPC();
                        ipc === null || ipc === void 0 ? void 0 : ipc.notify("open-export-snapshot-dialog");
                    },
                },
                ...(constants_1.IS_DEV
                    ? [
                        { type: "separator" },
                        {
                            label: "[DEV] Start Onboarding",
                            click: () => {
                                appWindow.showHome();
                                appWindow.getIPC().notify("start-onboarding");
                            },
                        },
                        {
                            label: "[DEV] Reset to First Run",
                            click: async () => {
                                const { ipc } = getActiveResourceAndIPC();
                                recentFiles.clearLocalRecentFiles();
                                await appWindow.getIPC().request("reset-first-run-state");
                                await (ipc === null || ipc === void 0 ? void 0 : ipc.request("reset-first-run-state"));
                                electron_1.app.relaunch();
                                electron_1.app.quit();
                            },
                        },
                    ]
                    : []),
                {
                    type: "separator",
                },
                {
                    label: intl.formatMessage(exports.menuMessages.figmaGuide),
                    click: () => {
                        const { ipc } = getActiveResourceAndIPC();
                        ipc === null || ipc === void 0 ? void 0 : ipc.notify("show-figma-import-guide");
                    },
                },
                {
                    type: "separator",
                },
                {
                    label: intl.formatMessage(exports.menuMessages.installCli),
                    click: async () => {
                        await electron_1.shell.openExternal("https://docs.pen.dev/for-developers/pen-cli");
                    },
                },
                {
                    type: "separator",
                },
                {
                    label: intl.formatMessage(exports.menuMessages.save),
                    accelerator: "CmdOrCtrl+S",
                    click: async () => {
                        const { device } = getActiveResourceAndIPC();
                        if (device) {
                            await device.saveResource();
                        }
                    },
                },
                {
                    label: intl.formatMessage(exports.menuMessages.saveAs),
                    accelerator: "CmdOrCtrl+Shift+S",
                    click: async () => {
                        const { device } = getActiveResourceAndIPC();
                        if (device) {
                            await device.saveResource({ saveAs: true });
                        }
                    },
                },
                { type: "separator" },
                ...(!constants_1.IS_MAC
                    ? [
                        settingsItem,
                        { type: "separator" },
                    ]
                    : []),
                {
                    label: intl.formatMessage(exports.menuMessages.closeTab),
                    accelerator: "CmdOrCtrl+W",
                    click: () => getFocusedAppWindow().closeActive(),
                },
                {
                    label: intl.formatMessage(exports.menuMessages.reopenClosedTab),
                    accelerator: "CmdOrCtrl+Shift+T",
                    click: async () => {
                        return handleReopenClosedTab();
                    },
                },
            ],
        },
        {
            label: intl.formatMessage(exports.menuMessages.edit),
            submenu: [
                {
                    label: intl.formatMessage(exports.menuMessages.undo),
                    accelerator: "CmdOrCtrl+Z",
                    click: () => {
                        const { ipc } = getActiveResourceAndIPC();
                        ipc === null || ipc === void 0 ? void 0 : ipc.notify("undo");
                    },
                },
                {
                    label: intl.formatMessage(exports.menuMessages.redo),
                    accelerator: "CmdOrCtrl+Shift+Z",
                    click: () => {
                        const { ipc } = getActiveResourceAndIPC();
                        ipc === null || ipc === void 0 ? void 0 : ipc.notify("redo");
                    },
                },
                { type: "separator" },
                { role: "cut", label: intl.formatMessage(exports.menuMessages.cut) },
                { role: "copy", label: intl.formatMessage(exports.menuMessages.copy) },
                { role: "paste", label: intl.formatMessage(exports.menuMessages.paste) },
                { role: "delete", label: intl.formatMessage(exports.menuMessages.delete) },
                { type: "separator" },
                {
                    role: "selectAll",
                    label: intl.formatMessage(exports.menuMessages.selectAll),
                },
            ],
        },
        {
            label: intl.formatMessage(exports.menuMessages.view),
            submenu: [
                {
                    label: intl.formatMessage(exports.menuMessages.toggleUI),
                    accelerator: "CmdOrCtrl+\\",
                    click: () => {
                        const { ipc } = getActiveResourceAndIPC();
                        ipc === null || ipc === void 0 ? void 0 : ipc.notify("toggle-ui-visibility");
                    },
                },
                {
                    label: intl.formatMessage(exports.menuMessages.agentTextSize),
                    submenu: AGENT_TEXT_SIZE_MENU_OPTIONS.map(({ label, value }) => ({
                        label: intl.formatMessage(label),
                        type: "radio",
                        checked: agentTextSizeMenuValue === value,
                        click: () => {
                            agentTextSizeMenuValue = value;
                            const { ipc } = getActiveResourceAndIPC();
                            ipc === null || ipc === void 0 ? void 0 : ipc.notify("set-agent-text-size", { value });
                        },
                    })),
                },
                { type: "separator" },
                {
                    role: "togglefullscreen",
                    label: intl.formatMessage(exports.menuMessages.toggleFullScreen),
                },
                ...(constants_1.IS_DEV
                    ? [
                        // Not the reload/forceReload/toggleDevTools roles: they target
                        // the focused webContents, and every <webview> in a focused
                        // window reports itself focused, so a parked browser node's
                        // webview would be picked over the editor.
                        {
                            label: "Reload",
                            accelerator: "CmdOrCtrl+R",
                            click: () => {
                                var _a;
                                (_a = getFocusedAppWindow().getActiveWebContents()) === null || _a === void 0 ? void 0 : _a.reload();
                            },
                        },
                        {
                            label: "Force Reload",
                            accelerator: "CmdOrCtrl+Shift+R",
                            click: () => {
                                var _a;
                                (_a = getFocusedAppWindow()
                                    .getActiveWebContents()) === null || _a === void 0 ? void 0 : _a.reloadIgnoringCache();
                            },
                        },
                        {
                            label: "Toggle Developer Tools",
                            accelerator: constants_1.IS_MAC ? "Cmd+Alt+I" : "Ctrl+Shift+I",
                            click: () => {
                                toggleDetachedDevTools(getFocusedAppWindow().getActiveWebContents());
                            },
                        },
                        {
                            label: "Toggle Browser Node DevTools",
                            accelerator: constants_1.IS_MAC ? "Cmd+Alt+Shift+I" : "Ctrl+Shift+Alt+I",
                            click: () => {
                                var _a;
                                const host = getFocusedAppWindow().getActiveWebContents();
                                if (!host) {
                                    return;
                                }
                                for (const contents of electron_1.webContents.getAllWebContents()) {
                                    if (contents.getType() === "webview" &&
                                        ((_a = contents.hostWebContents) === null || _a === void 0 ? void 0 : _a.id) === host.id) {
                                        toggleDetachedDevTools(contents);
                                    }
                                }
                            },
                        },
                    ]
                    : [
                        {
                            label: "Toggle Developer Tools",
                            accelerator: "CmdOrCtrl+Shift+Alt+D",
                            visible: false,
                            click: () => {
                                toggleDetachedDevTools(getFocusedAppWindow().getActiveWebContents());
                            },
                        },
                    ]),
            ],
        },
        {
            label: intl.formatMessage(exports.menuMessages.window),
            submenu: [
                ...(constants_1.IS_DEV
                    ? [
                        {
                            label: "OpenCanvas web import",
                            click: async () => {
                                try {
                                    await (0, dev_web_import_1.showDevWebImport)(getFocusedAppWindow().getActiveWebContents(), getFocusedAppWindow().getTitlebarWebContents());
                                }
                                catch (error) {
                                    logger_1.logger.error("Could not open dev web import", error);
                                    Sentry.captureException(error);
                                    electron_1.dialog.showErrorBox("OpenCanvas web import", String(error));
                                }
                            },
                        },
                    ]
                    : []),
                { role: "minimize", label: intl.formatMessage(exports.menuMessages.minimize) },
                { role: "zoom", label: intl.formatMessage(exports.menuMessages.zoom) },
                { type: "separator" },
                {
                    label: intl.formatMessage(exports.menuMessages.toggleTheme),
                    click: () => handleToggleTheme(),
                },
                { type: "separator" },
                {
                    label: intl.formatMessage(exports.menuMessages.previousTab),
                    accelerator: constants_1.IS_MAC ? "Cmd+Shift+[" : "Ctrl+PageUp",
                    click: () => getFocusedAppWindow().selectNext(-1),
                },
                {
                    label: intl.formatMessage(exports.menuMessages.nextTab),
                    accelerator: constants_1.IS_MAC ? "Cmd+Shift+]" : "Ctrl+PageDown",
                    click: () => getFocusedAppWindow().selectNext(1),
                },
                {
                    label: intl.formatMessage(exports.menuMessages.moveTabLeft),
                    accelerator: "Ctrl+Shift+PageUp",
                    click: () => getFocusedAppWindow().moveActive(-1),
                },
                {
                    label: intl.formatMessage(exports.menuMessages.moveTabRight),
                    accelerator: "Ctrl+Shift+PageDown",
                    click: () => getFocusedAppWindow().moveActive(1),
                },
                ...Array.from({ length: 9 }, (_, i) => ({
                    label: i === 8 ? "Show Last Tab" : `Show Tab ${i + 1}`,
                    accelerator: `CmdOrCtrl+${i + 1}`,
                    visible: false,
                    click: () => i === 8
                        ? getFocusedAppWindow().selectLast()
                        : getFocusedAppWindow().selectPosition(i),
                })),
                ...(constants_1.IS_MAC
                    ? [
                        { type: "separator" },
                        {
                            role: "front",
                            label: intl.formatMessage(exports.menuMessages.bringAllToFront),
                        },
                        { type: "separator" },
                        { role: "window" },
                    ]
                    : []),
            ],
        },
        {
            role: "help",
            label: intl.formatMessage(exports.menuMessages.help),
            submenu: [
                {
                    label: intl.formatMessage({
                        id: "desktopMenu.documentation",
                        defaultMessage: "{app} Documentation",
                    }, { app: appDisplayName }),
                    click: async () => {
                        await electron_1.shell.openExternal("https://docs.pen.dev");
                    },
                },
                {
                    label: intl.formatMessage(exports.menuMessages.promptGallery),
                    click: async () => {
                        await electron_1.shell.openExternal("https://pen.dev/prompts");
                    },
                },
                {
                    label: intl.formatMessage(exports.menuMessages.website),
                    click: async () => {
                        await electron_1.shell.openExternal("https://pen.dev");
                    },
                },
                {
                    type: "separator",
                },
                {
                    label: intl.formatMessage(exports.menuMessages.cursorExtension),
                    click: async () => {
                        await electron_1.shell.openExternal("cursor:extension/highagency.pencildev");
                    },
                },
                {
                    label: intl.formatMessage(exports.menuMessages.vscodeExtension),
                    click: async () => {
                        await electron_1.shell.openExternal("https://marketplace.visualstudio.com/items?itemName=highagency.pencildev");
                    },
                },
                {
                    type: "separator",
                },
                {
                    label: intl.formatMessage(exports.menuMessages.discord),
                    click: async () => {
                        await electron_1.shell.openExternal("https://discord.gg/Azsk8cnnVp");
                    },
                },
                ...(!constants_1.IS_MAC
                    ? [
                        { type: "separator" },
                        {
                            label: intl.formatMessage((0, updater_1.isUpdateDownloaded)()
                                ? exports.menuMessages.restartToUpdate
                                : exports.menuMessages.checkForUpdates),
                            click: () => (0, updater_1.isUpdateDownloaded)()
                                ? (0, updater_1.requestUpdateInstall)()
                                : handleCheckForUpdates(ipcDeviceManager, appWindow),
                        },
                        { type: "separator" },
                        {
                            role: "about",
                            label: intl.formatMessage({ id: "desktopMenu.about", defaultMessage: "About {app}" }, { app: appDisplayName }),
                        },
                    ]
                    : []),
            ],
        },
    ];
    if (process.platform === "darwin") {
        template.unshift({
            label: appDisplayName,
            submenu: [
                {
                    role: "about",
                    label: intl.formatMessage({ id: "desktopMenu.about", defaultMessage: "About {app}" }, { app: appDisplayName }),
                },
                {
                    label: intl.formatMessage((0, updater_1.isUpdateDownloaded)()
                        ? exports.menuMessages.restartToUpdate
                        : exports.menuMessages.checkForUpdates),
                    click: () => (0, updater_1.isUpdateDownloaded)()
                        ? (0, updater_1.requestUpdateInstall)()
                        : handleCheckForUpdates(ipcDeviceManager, appWindow),
                },
                { type: "separator" },
                settingsItem,
                { type: "separator" },
                { role: "services", label: intl.formatMessage(exports.menuMessages.services) },
                { type: "separator" },
                {
                    role: "hide",
                    label: intl.formatMessage({ id: "desktopMenu.hide", defaultMessage: "Hide {app}" }, { app: appDisplayName }),
                },
                {
                    role: "hideOthers",
                    label: intl.formatMessage(exports.menuMessages.hideOthers),
                },
                { role: "unhide", label: intl.formatMessage(exports.menuMessages.showAll) },
                { type: "separator" },
                {
                    role: "quit",
                    label: intl.formatMessage({ id: "desktopMenu.quit", defaultMessage: "Quit {app}" }, { app: appDisplayName }),
                },
            ],
        });
    }
    return template;
}
// The main process has no stored language of its own until a page reports one,
// so it starts from the last reported language or the system's.
function applyStoredLocale() {
    const stored = config_1.desktopConfig.get("locale");
    (0, i18n_1.setLocale)(stored !== null && stored !== void 0 ? stored : (0, i18n_1.resolveLocale)("system", electron_1.app.getPreferredSystemLanguages()));
}
function setupMenu(dependencies) {
    menuDependencies = dependencies;
    applyStoredLocale();
    electron_1.app.setAboutPanelOptions({ applicationName: appDisplayName });
    refreshApplicationMenu();
}
function refreshApplicationMenu() {
    var _a;
    if (!menuDependencies) {
        return;
    }
    const menu = electron_1.Menu.buildFromTemplate(buildApplicationMenuTemplate(menuDependencies));
    electron_1.Menu.setApplicationMenu(menu);
    if (constants_1.IS_MAC) {
        const { handleShowDashboard } = menuDependencies;
        (_a = electron_1.app.dock) === null || _a === void 0 ? void 0 : _a.setMenu(electron_1.Menu.buildFromTemplate([
            {
                label: (0, i18n_1.getIntl)().formatMessage(exports.menuMessages.newFile),
                click: () => handleShowDashboard(),
            },
        ]));
    }
}
// The editor pages own the language setting and report the language they
// resolved, so the menu follows it and the next launch starts in it.
function updateMenuLocale(locale) {
    if (!(0, i18n_1.isLocale)(locale)) {
        return;
    }
    config_1.desktopConfig.set("locale", locale);
    if (locale !== (0, i18n_1.getLocale)()) {
        (0, i18n_1.setLocale)(locale);
        refreshApplicationMenu();
    }
}
function updateAgentTextSizeMenu(value) {
    if (agentTextSizeMenuValue === value) {
        return;
    }
    agentTextSizeMenuValue = value;
    refreshApplicationMenu();
}
async function handleCheckForUpdates(ipcDeviceManager, appWindow) {
    if (constants_1.IS_DEV) {
        return;
    }
    try {
        const isUpdateAvailable = await (0, updater_1.checkForUpdates)();
        if (isUpdateAvailable) {
            // If user already choose "install on app quit" we do not show dialog anymore.
            if (!config_1.desktopConfig.get("installOnAppQuit")) {
                ipcDeviceManager.notifyAll("desktop-update-available", {});
            }
        }
        else {
            electron_1.dialog.showMessageBox(appWindow.getWindow(), {
                type: "info",
                title: (0, i18n_1.getIntl)().formatMessage(exports.menuMessages.noUpdatesTitle),
                message: (0, i18n_1.getIntl)().formatMessage(exports.menuMessages.noUpdatesMessage),
            });
        }
    }
    catch (error) {
        logger_1.logger.error("Error checking for updates from menu:", error);
        Sentry.captureException(error);
    }
}

function menuAcceleratorLabel(accelerator) {
    if (!accelerator) {
        return undefined;
    }
    return String(accelerator)
        .replace("CmdOrCtrl", "Ctrl")
        .replace("CommandOrControl", "Ctrl")
        .replace("Control", "Ctrl")
        .replace("Command", "Cmd");
}
function serializeMenuItem(item, path) {
    const out = {
        id: path,
        type: item.type || "normal",
        enabled: item.enabled !== false,
        visible: item.visible !== false,
    };
    if (item.label) {
        out.label = String(item.label).replace(/&&/g, "&");
    }
    if (typeof item.checked === "boolean") {
        out.checked = item.checked;
    }
    if (item.accelerator) {
        out.detail = menuAcceleratorLabel(item.accelerator);
    }
    if (item.submenu) {
        out.submenu = item.submenu.items
            .map((child, index) => serializeMenuItem(child, `${path}.${index}`))
            .filter((child) => child.visible);
    }
    return out;
}
// Serializes the native application menu so the renderer can draw a styled dropdown.
function getApplicationMenuData() {
    const menu = electron_1.Menu.getApplicationMenu();
    if (!menu) {
        return [];
    }
    return menu.items
        .map((item, index) => serializeMenuItem(item, String(index)))
        .filter((item) => item.visible && item.type !== "separator");
}
// Runs an application menu entry chosen in the styled dropdown.
function runApplicationMenuItem(path) {
    const menu = electron_1.Menu.getApplicationMenu();
    if (!menu) {
        return;
    }
    let item;
    let parent = { submenu: menu };
    for (const key of String(path).split(".")) {
        const list = parent.submenu ? parent.submenu.items : [];
        item = list[Number(key)];
        parent = item;
        if (!item) {
            return;
        }
    }
    if (!item || item.type === "separator" || item.type === "submenu") {
        return;
    }
    const win = (menuDependencies && menuDependencies.getFocusedAppWindow && menuDependencies.getFocusedAppWindow()) || electron_1.BrowserWindow.getFocusedWindow();
    const wc = win ? (win.getActiveWebContents ? win.getActiveWebContents() : win.webContents) : electron_1.webContents.getFocusedWebContents();
    if (item.role) {
        switch (item.role) {
            case "undo":
                wc && wc.undo();
                return;
            case "redo":
                wc && wc.redo();
                return;
            case "cut":
                wc && wc.cut();
                return;
            case "copy":
                wc && wc.copy();
                return;
            case "paste":
                wc && wc.paste();
                return;
            case "pasteAndMatchStyle":
                wc && wc.pasteAndMatchStyle();
                return;
            case "delete":
                wc && wc.delete();
                return;
            case "selectAll":
                wc && wc.selectAll();
                return;
            case "reload":
                wc && wc.reload();
                return;
            case "forcereload":
                wc && wc.reloadIgnoringCache();
                return;
            case "toggledevtools":
                wc && toggleDetachedDevTools(wc);
                return;
            case "togglefullscreen":
                win && win.setFullScreen(!win.isFullScreen());
                return;
            case "minimize":
                win && win.minimize();
                return;
            case "zoom":
                if (win) {
                    win.isMaximized() ? win.unmaximize() : win.maximize();
                }
                return;
            case "close":
                win && win.close();
                return;
            case "about":
                electron_1.app.showAboutPanel();
                return;
            case "quit":
                electron_1.app.quit();
                return;
            case "front":
                win && win.focus();
                return;
            case "hide":
                electron_1.app.hide && electron_1.app.hide();
                return;
            case "hideOthers":
                electron_1.app.hide && electron_1.app.hide();
                return;
            case "unhide":
                electron_1.app.show && electron_1.app.show();
                return;
            default:
                break;
        }
    }
    try {
        if (typeof item.click === "function") {
            item.click(item, win, {});
        }
    }
    catch (error) {
        logger_1.logger.error("Application menu action failed", error);
    }
}
