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
exports.HostSettingsStore = exports.desktopConfig = void 0;
exports.migrateDesktopConfig = migrateDesktopConfig;
exports.getWindowBackgroundColor = getWindowBackgroundColor;
const node_fs_1 = __importDefault(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const node_url_1 = require("node:url");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const electron_store_1 = __importDefault(require("electron-store"));
const eventemitter3_1 = __importDefault(require("eventemitter3"));
const desktop_mcp_adapter_1 = require("./desktop-mcp-adapter");
const logger_1 = require("./logger");
const recent_files_1 = require("./recent-files");
const defaults = {
    configVersion: 0,
    windowBounds: {
        width: 1352,
        height: 878,
        x: undefined,
        y: undefined,
    },
    claudeApiKey: undefined,
    claudeLoginType: "subscription",
    claudeExecutablePath: undefined,
    enabledIntegrations: desktop_mcp_adapter_1.DesktopMCPAdapter.getSupportedIntegrations(),
    codexApiKey: undefined,
    codexLoginType: "subscription",
    geminiApiKey: undefined,
    cursorApiKey: undefined,
    cursorLoginType: "api-key",
    cursorUseHttp1: false,
    workspaceFolders: {},
    lastWorkspaceFolder: undefined,
    installOnAppQuit: undefined,
    didMigrateApiKeys: false,
    didMigrateManagedDocumentNames: false,
    customSkills: [],
    lastDialogDirectory: undefined,
    locale: undefined,
    browserAdBlocking: true,
    hostSettings: {},
};
// Migrate Pencil config folder for packaged Pen app.
function resolveConfigCwd() {
    if (!electron_1.app.isPackaged) {
        return undefined;
    }
    const pencilDir = node_path_1.default.join(electron_1.app.getPath("appData"), "Pencil");
    const penDir = node_path_1.default.join(electron_1.app.getPath("appData"), "Pen");
    const penConfigPath = node_path_1.default.join(penDir, "config.json");
    const pencilConfigPath = node_path_1.default.join(pencilDir, "config.json");
    try {
        if (!node_fs_1.default.existsSync(penConfigPath) && node_fs_1.default.existsSync(pencilConfigPath)) {
            node_fs_1.default.mkdirSync(penDir, { recursive: true });
            node_fs_1.default.copyFileSync(pencilConfigPath, penConfigPath);
        }
        return penDir;
    }
    catch (_a) {
        return pencilDir;
    }
}
const store = new electron_store_1.default({
    defaults,
    cwd: resolveConfigCwd(),
});
class DesktopConfig {
    constructor(store, defaults) {
        this.store = store;
        this.defaults = defaults;
    }
    // Since entire store is one json file, if there is malformed value, entire store
    // is "broken" so we must clear it.
    handleMalformedStore(error) {
        const errorName = error instanceof Error ? error.name : String(error);
        const errorMessage = error instanceof Error ? error.message : String(error);
        if (error instanceof SyntaxError ||
            errorName === "SyntaxError" ||
            // Covers both expected and unexpected.
            errorMessage.toLowerCase().includes("expected")) {
            this.store.clear();
            return true;
        }
        return false;
    }
    get(key) {
        try {
            // @ts-expect-error
            return this.store.get(key);
        }
        catch (error) {
            if (this.handleMalformedStore(error)) {
                return this.defaults[key];
            }
            const errorMessage = error instanceof Error ? error.message : String(error);
            // Let's ignore permission issues and return default value instead.
            if (errorMessage.toLowerCase().includes("eperm")) {
                return this.defaults[key];
            }
            throw error;
        }
    }
    delete(key) {
        try {
            // @ts-expect-error
            this.store.delete(key);
        }
        catch (error) {
            if (this.handleMalformedStore(error)) {
                return;
            }
            const errorMessage = error instanceof Error ? error.message : String(error);
            // Let's ignore permission issues.
            if (errorMessage.toLowerCase().includes("eperm")) {
                return;
            }
            throw error;
        }
    }
    set(key, value) {
        try {
            // @ts-expect-error
            this.store.set(key, value);
        }
        catch (error) {
            if (this.handleMalformedStore(error)) {
                // @ts-expect-error
                this.store.set(key, value);
            }
            const errorMessage = error instanceof Error ? error.message : String(error);
            // Let's ignore permission issues.
            if (errorMessage.toLowerCase().includes("eperm")) {
                return;
            }
            // Let's ignore out-of-space issues.
            if (errorMessage.toLowerCase().includes("enospc")) {
                return;
            }
            throw error;
        }
    }
}
exports.desktopConfig = new DesktopConfig(store, defaults);
const migrations = [
    () => {
        var _a;
        const v0 = new DesktopConfig(store, {});
        const opened = (0, recent_files_1.getOpenedDocuments)();
        for (const entry of (_a = v0.get("recentFiles")) !== null && _a !== void 0 ? _a : []) {
            const uri = entry.startsWith("file:") ? entry : (0, node_url_1.pathToFileURL)(entry).href;
            if (opened[uri] == null) {
                opened[uri] = recent_files_1.UNKNOWN_OPENED_AT;
            }
        }
        (0, recent_files_1.saveOpenedDocuments)();
        v0.delete("recentFiles");
    },
];
function migrateDesktopConfig() {
    const version = exports.desktopConfig.get("configVersion");
    if (version >= migrations.length) {
        return;
    }
    try {
        for (let i = version; i < migrations.length; i++) {
            migrations[i]();
        }
    }
    catch (e) {
        logger_1.logger.error(`Failed to migrate config from version ${version}`, e);
        Sentry.captureException(e);
        return;
    }
    exports.desktopConfig.set("configVersion", migrations.length);
}
function getWindowBackgroundColor(isDark) {
    return isDark ? "#18181b" : "#f6f6f6";
}
class HostSettingsStore extends eventemitter3_1.default {
    constructor() {
        super(...arguments);
        this.current = readStoredHostSettings();
    }
    get settings() {
        return this.current;
    }
    update(update) {
        const next = Object.assign(Object.assign({}, this.current), update);
        exports.desktopConfig.set("hostSettings", next);
        this.current = next;
        this.emit("changed", next);
    }
}
exports.HostSettingsStore = HostSettingsStore;
function readStoredHostSettings() {
    const settings = Object.assign({}, shared_1.HOST_SETTING_DEFAULTS);
    const stored = exports.desktopConfig.get("hostSettings");
    if (typeof stored !== "object" || stored == null || Array.isArray(stored)) {
        const error = new Error("Stored host settings are not an object");
        logger_1.logger.error(error.message, stored);
        Sentry.captureException(error);
        return settings;
    }
    for (const key in shared_1.HOST_SETTING_DEFAULTS) {
        const value = stored[key];
        if (value === undefined) {
            continue;
        }
        if (!(0, shared_1.isHostSettingValue)(key, value)) {
            const error = new Error(`Stored host setting ${key} is invalid`);
            logger_1.logger.error(error.message, value);
            Sentry.captureException(error);
            continue;
        }
        settings[key] = value;
    }
    return settings;
}
