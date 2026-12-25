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
exports.AgentConfigManager = void 0;
const agent_1 = require("@ha/agent");
const shared_1 = require("@ha/shared");
const Sentry = __importStar(require("@sentry/electron/main"));
const config_1 = require("./config");
const logger_1 = require("./logger");
const MODEL_LIST_TIMEOUT_MS = 10000;
async function modelsOrEmpty(source, load, options) {
    let timer;
    try {
        return await Promise.race([
            load(),
            new Promise((_resolve, reject) => {
                timer = setTimeout(() => reject(new Error(`Listing ${source} models timed out`)), MODEL_LIST_TIMEOUT_MS);
            }),
        ]);
    }
    catch (error) {
        logger_1.logger.warn(`Failed to list ${source} models:`, error);
        if ((options === null || options === void 0 ? void 0 : options.report) !== false) {
            Sentry.captureException(error);
        }
        return [];
    }
    finally {
        clearTimeout(timer);
    }
}
class AgentConfigManager {
    constructor(ipcDeviceManager, authStore) {
        this.ipcDeviceManager = ipcDeviceManager;
        this.authStore = authStore;
    }
    refreshAllCatalogs() {
        this.refreshCatalogs({ providers: this.catalogProviders() });
    }
    refreshCatalogs(options) {
        void this.authStore
            .refreshModelCatalogs(options.providers, { force: options.force })
            .then((refreshed) => {
            if (refreshed) {
                this.notify();
            }
        })
            .catch((error) => {
            logger_1.logger.warn("Model catalog update failed:", error);
        });
    }
    catalogProviders() {
        const providers = shared_1.supportedPiProviders.filter((provider) => provider !== shared_1.PEN_PROVIDER_ID && this.authStore.has(provider));
        const claudeLogin = config_1.desktopConfig.get("claudeLoginType");
        const codexLogin = config_1.desktopConfig.get("codexLoginType");
        const claudeOAuthConnected = claudeLogin === "oauth" && this.authStore.hasOAuth("anthropic");
        const codexOAuthConnected = codexLogin === "oauth" && this.authStore.hasOAuth("openai-codex");
        if (claudeOAuthConnected) {
            providers.push("anthropic");
        }
        if (codexOAuthConnected) {
            providers.push("openai-codex");
        }
        return providers;
    }
    async get() {
        var _a, _b;
        var _c, _d;
        const claudeLogin = config_1.desktopConfig.get("claudeLoginType");
        const codexLogin = config_1.desktopConfig.get("codexLoginType");
        const cursorLogin = config_1.desktopConfig.get("cursorLoginType");
        const claudeOAuthConnected = claudeLogin === "oauth" && this.authStore.hasOAuth("anthropic");
        const codexOAuthConnected = codexLogin === "oauth" && this.authStore.hasOAuth("openai-codex");
        const cursorApiKeyStored = Boolean(config_1.desktopConfig.get("cursorApiKey"));
        const claudeApiKey = this.authStore.getApiKey("anthropic");
        const codexApiKey = this.authStore.getApiKey("openai-codex");
        const claudeModelsPromise = modelsOrEmpty("Claude", () => this.getCliAgentModels("claude", "anthropic", claudeLogin, claudeOAuthConnected, claudeApiKey));
        const codexModelsPromise = modelsOrEmpty("Codex", () => this.getCliAgentModels("codex", "openai-codex", codexLogin, codexOAuthConnected, codexApiKey));
        const cursorModelsPromise = this.getCursorModels();
        const builtInPiConfigsPromise = this.getBuiltInPiConfigs();
        const customPiConfigsPromise = this.getCustomPiConfigs();
        const [claudeModels, codexModels, cursorModels, builtInPiConfigs, customPiConfigs,] = await Promise.all([
            claudeModelsPromise,
            codexModelsPromise,
            cursorModelsPromise,
            builtInPiConfigsPromise,
            customPiConfigsPromise,
        ]);
        const piConfigs = [...builtInPiConfigs, ...customPiConfigs];
        const allPiModels = piConfigs.flatMap((config) => config.supportedModels);
        const result = {
            claude: {
                loginType: claudeLogin,
                apiKeyStored: claudeLogin === "oauth"
                    ? claudeOAuthConnected
                    : Boolean(claudeApiKey),
                apiKeyHint: claudeLogin === "oauth" ? undefined : (0, shared_1.maskApiKey)(claudeApiKey),
                executablePath: config_1.desktopConfig.get("claudeExecutablePath"),
                defaultModel: claudeLogin === "oauth"
                    ? ((_c = (_a = claudeModels[0]) === null || _a === void 0 ? void 0 : _a.id) !== null && _c !== void 0 ? _c : (0, shared_1.getDefaultModel)("claude", claudeLogin))
                    : (0, shared_1.getDefaultModel)("claude", claudeLogin),
                supportedModels: claudeModels,
            },
            codex: {
                loginType: codexLogin,
                apiKeyStored: codexLogin === "oauth" ? codexOAuthConnected : Boolean(codexApiKey),
                apiKeyHint: codexLogin === "oauth" ? undefined : (0, shared_1.maskApiKey)(codexApiKey),
                defaultModel: (_d = (_b = codexModels[0]) === null || _b === void 0 ? void 0 : _b.id) !== null && _d !== void 0 ? _d : (0, shared_1.getDefaultModel)("codex", codexLogin),
                supportedModels: codexModels,
            },
            pi: piConfigs,
            allSupportedModels: [
                ...claudeModels,
                ...codexModels,
                ...cursorModels,
                ...allPiModels,
            ],
        };
        if (cursorModels.length > 0) {
            result.cursor = {
                loginType: cursorLogin,
                apiKeyStored: cursorApiKeyStored,
                apiKeyHint: (0, shared_1.maskApiKey)(config_1.desktopConfig.get("cursorApiKey")),
                useHttp1: config_1.desktopConfig.get("cursorUseHttp1"),
                defaultModel: (0, shared_1.getDefaultModel)("cursor", cursorLogin),
                supportedModels: cursorModels,
            };
        }
        return result;
    }
    async set({ agentType, loginType, apiKey, provider, }) {
        logger_1.logger.debug("AgentConfigManager.set()", agentType, loginType, Boolean(apiKey), provider);
        if (agentType === "claude") {
            config_1.desktopConfig.set("claudeLoginType", loginType);
            if (loginType !== "oauth") {
                if (!apiKey) {
                    await this.authStore.remove("anthropic");
                }
                else if (apiKey) {
                    await this.authStore.setApiKey("anthropic", apiKey);
                }
            }
        }
        else if (agentType === "codex") {
            config_1.desktopConfig.set("codexLoginType", loginType);
            // Selecting the oauth login type must not wipe an existing ChatGPT
            // sign-in. The OAuth credential is managed via login/logout instead.
            if (loginType !== "oauth") {
                if (!apiKey) {
                    await this.authStore.remove("openai-codex");
                }
                else if (apiKey) {
                    await this.authStore.setApiKey("openai-codex", apiKey);
                }
            }
        }
        else if (agentType === "cursor") {
            config_1.desktopConfig.set("cursorLoginType", loginType);
            if (!apiKey) {
                config_1.desktopConfig.delete("cursorApiKey");
            }
            else {
                config_1.desktopConfig.set("cursorApiKey", apiKey);
            }
        }
        else if (agentType === "pi" && provider) {
            if (!apiKey) {
                await this.authStore.remove(provider);
            }
            else if (apiKey) {
                await this.authStore.setApiKey(provider, apiKey);
                this.refreshCatalogs({ providers: [provider], force: true });
            }
        }
        this.notify();
    }
    async setCustomProvider(input) {
        logger_1.logger.debug("AgentConfigManager.setCustomProvider()", input.id);
        await this.authStore.setCustomProvider(input);
        this.notify();
    }
    async removeCustomProvider(id) {
        logger_1.logger.debug("AgentConfigManager.removeCustomProvider()", id);
        await this.authStore.deleteCustomProvider(id);
        this.notify();
    }
    notify() {
        void this.get()
            .then((agentConfig) => {
            this.ipcDeviceManager.notifyAll("agent-config-changed", agentConfig);
        })
            .catch((error) => {
            logger_1.logger.warn("Failed to broadcast agent config:", error);
        });
    }
    getCliAgentModels(agentType, provider, login, oauthConnected, apiKey) {
        if (login === "oauth") {
            return oauthConnected ? this.authStore.getModels(provider) : [];
        }
        if (login === "api-key" && !apiKey) {
            return [];
        }
        return (0, shared_1.getSupportedModels)(agentType, login);
    }
    getBuiltInPiConfigs() {
        return Promise.all(shared_1.supportedPiProviders.map(async (piProvider) => {
            const isPencilAvailable = piProvider === shared_1.PEN_PROVIDER_ID;
            const isOAuth = this.authStore.hasOAuth(piProvider);
            const available = isPencilAvailable || this.authStore.has(piProvider);
            const supportedModels = available
                ? await modelsOrEmpty(piProvider, () => this.authStore.getModels(piProvider))
                : [];
            return {
                loginType: (isOAuth ? "oauth" : "api-key"),
                apiKeyStored: available,
                apiKeyHint: isOAuth || isPencilAvailable
                    ? undefined
                    : (0, shared_1.maskApiKey)(this.authStore.getApiKey(piProvider)),
                provider: piProvider,
                supportedModels,
            };
        }));
    }
    async getCustomPiConfigs() {
        let customProviders;
        try {
            customProviders = await this.authStore.listCustomProviders();
        }
        catch (error) {
            logger_1.logger.warn("Failed to list custom providers:", error);
            Sentry.captureException(error);
            return [];
        }
        return Promise.all(customProviders.map(async (custom) => {
            const apiKey = this.authStore.getApiKey(custom.id);
            const supportedModels = await modelsOrEmpty(custom.id, () => this.authStore.getModels(custom.id));
            return {
                loginType: "api-key",
                apiKeyStored: Boolean(apiKey),
                apiKeyHint: (0, shared_1.maskApiKey)(apiKey),
                provider: custom.id,
                supportedModels,
                custom,
            };
        }));
    }
    async getCursorModels() {
        const apiKey = config_1.desktopConfig.get("cursorApiKey");
        if (!apiKey) {
            return [];
        }
        // NOTE: This one reaches the network, so it also fails offline.
        return modelsOrEmpty("Cursor", () => (0, agent_1.listCursorModels)(apiKey), {
            report: false,
        });
    }
}
exports.AgentConfigManager = AgentConfigManager;
