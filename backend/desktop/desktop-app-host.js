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
exports.DesktopAppHost = void 0;
const crypto = __importStar(require("node:crypto"));
const fs = __importStar(require("node:fs"));
const os = __importStar(require("node:os"));
const path = __importStar(require("node:path"));
const node_url_1 = require("node:url");
const device_auth_1 = require("@ha/device-auth");
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = __importStar(require("electron"));
const eventemitter3_1 = __importDefault(require("eventemitter3"));
const claude_1 = require("./claude");
const codex_1 = require("./codex");
const config_1 = require("./config");
const constants_1 = require("./constants");
const logger_1 = require("./logger");
const sessionFilePath = path.join(constants_1.CONFIG_FOLDER, `session-desktop${constants_1.IS_DEV ? "-dev" : ""}.json`);
const legacyLicenseFilePath = path.join(constants_1.CONFIG_FOLDER, `license-token${constants_1.IS_DEV ? "-dev" : ""}.json`);
function readSessionFile(filePath) {
    var _a;
    try {
        return (_a = JSON.parse(fs.readFileSync(filePath, "utf8"))) !== null && _a !== void 0 ? _a : undefined;
    }
    catch (_b) {
        return undefined;
    }
}
function getDesktopDeviceId() {
    const machineId = os.hostname() + os.platform() + os.arch();
    return crypto.createHash("md5").update(machineId).digest("hex");
}
function getDesktopSession(data) {
    if ((data === null || data === void 0 ? void 0 : data.email) && data.token) {
        return { email: data.email, token: data.token };
    }
    const legacy = readSessionFile(legacyLicenseFilePath);
    if ((legacy === null || legacy === void 0 ? void 0 : legacy.email) && legacy.licenseToken) {
        return { email: legacy.email, token: legacy.licenseToken };
    }
    return undefined;
}
async function writeSessionFile(data) {
    try {
        await fs.promises.mkdir(constants_1.CONFIG_FOLDER, { recursive: true });
        await fs.promises.writeFile(sessionFilePath, JSON.stringify(data, null, 2));
    }
    catch (error) {
        Sentry.captureException(error, { extra: { sessionFilePath } });
        logger_1.logger.error("Failed to write session file", error);
    }
}
async function signOutDesktop() {
    for (const filePath of [sessionFilePath, legacyLicenseFilePath]) {
        try {
            await fs.promises.rm(filePath, { force: true });
        }
        catch (error) {
            Sentry.captureException(error, { extra: { filePath } });
            logger_1.logger.error("Failed to remove a desktop session file", error);
        }
    }
}
function openDesktopExternalUrl(url, options) {
    let scheme;
    try {
        scheme = new URL(url).protocol.toLowerCase();
    }
    catch (_a) {
        logger_1.logger.warn("[openExternalUrl] ignoring unparsable url");
        return;
    }
    if ((options === null || options === void 0 ? void 0 : options.showInFolder) && scheme === "file:") {
        electron_1.shell.showItemInFolder((0, node_url_1.fileURLToPath)(url));
        return;
    }
    if (scheme !== "http:" && scheme !== "https:" && scheme !== "file:") {
        logger_1.logger.warn("[openExternalUrl] ignoring url with scheme", scheme);
        return;
    }
    electron_1.shell.openExternal(url);
}
// The app-wide part of the desktop host. Documents forward to it, and Home
// uses it directly.
class DesktopAppHost extends eventemitter3_1.default {
    constructor(agentAuthStore) {
        super();
        this.agentAuthStore = agentAuthStore;
        this.sessionData = readSessionFile(sessionFilePath);
        this.session = getDesktopSession(this.sessionData);
        this.sessionWrite = Promise.resolve();
        this.accountController = new AbortController();
        this.hostSettings = new config_1.HostSettingsStore();
    }
    getHostSettings() {
        return this.hostSettings.settings;
    }
    setHostSettings(update) {
        this.hostSettings.update(update);
    }
    getDeviceId() {
        return getDesktopDeviceId();
    }
    getHostVersion() {
        return electron_1.default.app.getVersion();
    }
    // Cloud tabs retain this account's session for their final save and lock release.
    getSession() {
        return this.session;
    }
    get accountSignal() {
        return this.accountController.signal;
    }
    setSession(email, token) {
        var _a;
        const data = Object.assign(Object.assign({}, this.sessionData), { email, token });
        this.sessionData = data;
        this.queueSessionWrite(async () => {
            await writeSessionFile(data);
            await fs.promises.rm(legacyLicenseFilePath, { force: true });
        });
        if (((_a = this.session) === null || _a === void 0 ? void 0 : _a.email.toLowerCase()) === email.toLowerCase()) {
            this.session.email = email;
            this.session.token = token;
        }
        else {
            this.session = { email, token };
            this.notifyAccountChanged();
        }
    }
    getLastOnlineAt() {
        var _a;
        return (_a = this.sessionData) === null || _a === void 0 ? void 0 : _a.lastOnlineAt;
    }
    setLastOnlineAt(timestamp) {
        if (this.sessionData) {
            const data = Object.assign(Object.assign({}, this.sessionData), { lastOnlineAt: timestamp });
            this.sessionData = data;
            this.queueSessionWrite(() => writeSessionFile(data));
        }
    }
    getCurrentWorkspace() {
        var _a;
        return (_a = this.sessionData) === null || _a === void 0 ? void 0 : _a.currentWorkspace;
    }
    setCurrentWorkspace(selection) {
        if (this.sessionData) {
            const data = Object.assign(Object.assign({}, this.sessionData), { currentWorkspace: selection });
            this.sessionData = data;
            this.queueSessionWrite(() => writeSessionFile(data));
        }
    }
    signOut() {
        const signedIn = this.session !== undefined;
        this.session = undefined;
        this.sessionData = undefined;
        this.queueSessionWrite(signOutDesktop);
        if (signedIn) {
            this.notifyAccountChanged();
        }
    }
    flushSessionWrites() {
        return this.sessionWrite;
    }
    notifyAccountChanged() {
        const previous = this.accountController;
        this.accountController = new AbortController();
        previous.abort();
        this.emit("account-changed");
    }
    queueSessionWrite(write) {
        this.sessionWrite = this.sessionWrite.then(write).catch((error) => {
            Sentry.captureException(error, { extra: { sessionFilePath } });
            logger_1.logger.error("Failed to persist desktop session", error);
        });
    }
    supportsWebAuthLoopback() {
        return true;
    }
    async signInViaWeb(options, onProgress) {
        var _a;
        this.cancelSignInViaWeb();
        const mode = (_a = options.mode) !== null && _a !== void 0 ? _a : "loopback";
        let activeHandle;
        try {
            return await (0, device_auth_1.runHostWebAuth)(Object.assign(Object.assign({}, options), { mode, openExternal: (url) => {
                    electron_1.shell.openExternal(url);
                }, deviceId: this.getDeviceId(), clientType: "desktop", clientHost: os.platform(), onProgress }), (handle) => {
                activeHandle = handle;
                this.webAuthHandle = handle;
            });
        }
        finally {
            if (this.webAuthHandle === activeHandle) {
                this.webAuthHandle = undefined;
            }
        }
    }
    cancelSignInViaWeb() {
        var _a;
        (_a = this.webAuthHandle) === null || _a === void 0 ? void 0 : _a.cancel();
        this.webAuthHandle = undefined;
    }
    openExternalUrl(url, options) {
        openDesktopExternalUrl(url, options);
    }
    getAgentPackagePath(type) {
        return type === "codex"
            ? (0, codex_1.getCodexPackagePath)()
            : type === "claude"
                ? (0, claude_1.getClaudeCodePackagePath)()
                : undefined;
    }
    getAgentExecutablePath(type) {
        return type === "claude"
            ? config_1.desktopConfig.get("claudeExecutablePath")
            : undefined;
    }
    getAgentUseHttp1(type) {
        return type === "cursor" ? config_1.desktopConfig.get("cursorUseHttp1") : undefined;
    }
    getAgentLoginType(type) {
        switch (type) {
            case "codex":
                return config_1.desktopConfig.get("codexLoginType");
            case "claude":
                return config_1.desktopConfig.get("claudeLoginType");
            case "cursor":
                return config_1.desktopConfig.get("cursorLoginType");
            case "pi":
                return "api-key";
            default: {
                const _missing = type;
                return _missing;
            }
        }
    }
    getAgentApiKey(type) {
        switch (type) {
            case "cursor":
                return config_1.desktopConfig.get("cursorApiKey");
            case "codex":
                return config_1.desktopConfig.get("codexLoginType") === "api-key"
                    ? this.agentAuthStore.getApiKey("openai-codex")
                    : undefined;
            case "claude":
                return config_1.desktopConfig.get("claudeLoginType") === "api-key"
                    ? this.agentAuthStore.getApiKey("anthropic")
                    : undefined;
            // Pi providers authenticate through the credential store inside pi.
            case "pi":
                return undefined;
            default: {
                const _missing = type;
                return _missing;
            }
        }
    }
    getAgentEnv(type) {
        return type === "claude"
            ? (0, claude_1.getClaudeCodeEnv)(this.agentAuthStore.getApiKey("anthropic"))
            : undefined;
    }
    agentIncludePartialMessages() {
        return true;
    }
}
exports.DesktopAppHost = DesktopAppHost;
