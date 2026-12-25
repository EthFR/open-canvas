import * as os from "node:os";
import * as path from "node:path";
import type { Credential, Model } from "@earendil-works/pi-ai";
import type { ModelRuntime } from "@earendil-works/pi-coding-agent";
import {
  type AgentProvider,
  type CustomProviderConfig,
  type CustomProviderInput,
  type ILogger,
  isModelNameSupported,
  PEN_PROVIDER_ID,
  type PenModelInfo,
  SUBQ_PROVIDER,
  SUBQ_PROVIDER_ID,
  type SupportedModel,
} from "@ha/shared";
import {
  loadCustomProviders,
  PEN_MODELS_JSON_PATH,
  removeCustomProvider,
  upsertCustomProvider,
} from "./pi/custom-providers.js";
import {
  buildPencilProviderConfig,
  createGzipRequestFetch,
} from "./pi/pencil-provider.js";

const AUTH_STORAGE_PATH = path.join(os.homedir(), ".pencil", "agent-auth");

const MODELS_STORE_PATH = path.join(
  os.homedir(),
  ".pencil",
  "models-store.json",
);

const CATALOG_REFRESH_TIMEOUT_MS = 15_000;

async function loadPiAgentDependencies() {
  const [{ ModelRuntime, readStoredCredential }, openAICompletions, piAi] =
    await Promise.all([
      import("@earendil-works/pi-coding-agent"),
      import("@earendil-works/pi-ai/api/openai-completions"),
      import("@earendil-works/pi-ai"),
    ]);

  return {
    ModelRuntime,
    readStoredCredential,
    streamOpenAICompletions: openAICompletions.streamSimple,
    getSupportedThinkingLevels: piAi.getSupportedThinkingLevels,
  };
}

export class AgentAuthStore {
  private logger: ILogger | undefined;
  private modelRuntime: ModelRuntime | undefined;
  private readStoredCredential:
    | ((providerId: string, authPath?: string) => Credential | undefined)
    | undefined;
  private getSupportedThinkingLevels:
    | typeof import("@earendil-works/pi-ai").getSupportedThinkingLevels
    | undefined;

  async migrateApiKeys(legacy: {
    anthropicApiKey?: string;
    codexApiKey?: string;
    googleApiKey?: string;
  }): Promise<void> {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");

    this.logger?.info("[AuthStore.migrateApiKeys]");

    if (legacy.anthropicApiKey) {
      await this.setApiKey("anthropic", legacy.anthropicApiKey);
    }
    if (legacy.codexApiKey) {
      await this.setApiKey("openai-codex", legacy.codexApiKey);
    }
    if (legacy.googleApiKey) {
      await this.setApiKey("google", legacy.googleApiKey);
    }
  }

  async initialize(options?: {
    logger?: ILogger;
    pencilInference?: { baseUrl: string; models: readonly PenModelInfo[] };
  }) {
    const {
      ModelRuntime,
      readStoredCredential,
      streamOpenAICompletions,
      getSupportedThinkingLevels,
    } = await loadPiAgentDependencies();

    this.readStoredCredential = readStoredCredential;
    this.getSupportedThinkingLevels = getSupportedThinkingLevels;
    this.logger = options?.logger;
    this.logger?.debug("[AuthStore.initialize]");

    this.modelRuntime = await ModelRuntime.create({
      authPath: AUTH_STORAGE_PATH,
      modelsPath: PEN_MODELS_JSON_PATH,
      modelsStorePath: MODELS_STORE_PATH,
    });

    this.modelRuntime.registerProvider(SUBQ_PROVIDER_ID, SUBQ_PROVIDER);

    if (options?.pencilInference) {
      const gzipFetch = createGzipRequestFetch();
      this.modelRuntime.registerProvider(PEN_PROVIDER_ID, {
        ...buildPencilProviderConfig(
          options.pencilInference.baseUrl,
          options.pencilInference.models,
        ),
        streamSimple: (model, context, streamOptions) =>
          streamOpenAICompletions(
            model as Model<"openai-completions">,
            context,
            { ...streamOptions, fetch: gzipFetch },
          ),
      });
    }
  }

  has(provider: AgentProvider): boolean {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");
    const a = this.modelRuntime.hasConfiguredAuth(provider);

    return a;
  }

  hasOAuth(provider: AgentProvider): boolean {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");

    return this.modelRuntime.isUsingOAuth(provider);
  }

  async remove(provider: AgentProvider): Promise<void> {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");

    this.logger?.info("[AuthStore.remove] provider:", provider);

    await this.modelRuntime.logout(provider);
  }

  getApiKey(provider: AgentProvider): string | undefined {
    if (!this.modelRuntime || !this.readStoredCredential) {
      throw new Error("AuthStore not initialized");
    }

    // Keys saved via login(provider, "api_key") live in the credential store;
    // getRegisteredProviderConfig only covers extension-registered providers.
    const credential = this.readStoredCredential(provider, AUTH_STORAGE_PATH);
    if (credential?.type === "api_key" && credential.key) {
      return credential.key;
    }

    const config = this.modelRuntime.getRegisteredProviderConfig(provider);

    if (config?.apiKey) {
      return config.apiKey;
    }

    return undefined;
  }

  async setApiKey(provider: AgentProvider, apiKey: string): Promise<void> {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");

    this.logger?.info("[AuthStore.setApiKey] provider:", provider);

    await this.modelRuntime.login(provider, "api_key", {
      prompt: async (prompt) => {
        this.logger?.info("[AuthStore.login] onPrompt", prompt.type);
        return apiKey;
      },
      notify: (event) => {
        this.logger?.info("[AuthStore.login] notify", event.type);
      },
    });
  }

  async login(
    provider: AgentProvider,
    onProgress: (progress: {
      url: string;
      userCode?: string;
      instructions?: string;
    }) => void,
    options?: {
      textPromptResponse?: string;
      loginMethod?: string;
      signal?: AbortSignal;
      promptManualCode?: (prompt: {
        message: string;
        placeholder?: string;
        signal?: AbortSignal;
      }) => Promise<string>;
    },
  ): Promise<boolean> {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");

    await this.modelRuntime.login(provider, "oauth", {
      signal: options?.signal,
      prompt: async (prompt) => {
        this.logger?.info("[AuthStore.login] onPrompt", prompt.type);
        if (prompt.type === "select") {
          return options?.loginMethod ?? "browser";
        }

        if (prompt.type === "text") {
          return options?.textPromptResponse ?? "";
        }

        if (prompt.type === "manual_code" && options?.promptManualCode) {
          return options.promptManualCode(prompt);
        }

        // 2 minutes timeout to complete OAuth in the browser.
        return new Promise((resolve) => {
          if (options?.signal?.aborted) {
            resolve("");
            return;
          }
          const finish = () => {
            clearTimeout(timeout);
            options?.signal?.removeEventListener("abort", finish);
            resolve("");
          };
          const timeout = setTimeout(finish, 2 * 60 * 1000);
          options?.signal?.addEventListener("abort", finish, { once: true });
        });
      },
      notify: (event) => {
        switch (event.type) {
          case "auth_url": {
            this.logger?.info("[AuthStore.login] onAuth");
            onProgress({ url: event.url, instructions: event.instructions });
            break;
          }
          case "device_code": {
            this.logger?.info("[AuthStore.login] onDeviceCode");
            onProgress({
              url: event.verificationUri,
              userCode: event.userCode,
            });
            break;
          }
        }
      },
    });

    return this.modelRuntime.getProviderAuthStatus(provider).configured;
  }

  async logout(provider: AgentProvider): Promise<void> {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");

    this.logger?.info("[AuthStore.logout] provider:", provider);

    await this.modelRuntime.logout(provider);
  }

  async getModels(provider: AgentProvider): Promise<SupportedModel[]> {
    // The editor fills pen.dev models from the server's catalog.
    if (provider === PEN_PROVIDER_ID) {
      return [];
    }

    const { modelRuntime, getSupportedThinkingLevels } = this;
    if (!modelRuntime || !getSupportedThinkingLevels) {
      throw new Error("AuthStore not initialized");
    }

    const customProviders = await loadCustomProviders();
    const isCustom = customProviders.some((p) => p.id === provider);
    const models = await modelRuntime.getAvailable(provider);

    return models
      .map((model) => ({
        id: `pi;${provider};${model.id}`,
        displayName: model.name,
        effortLevels: getSupportedThinkingLevels(model),
      }))
      .filter((o) => isCustom || isModelNameSupported(o.displayName));
  }

  async refreshModelCatalogs(
    providers: AgentProvider[],
    options?: { force?: boolean },
  ): Promise<boolean> {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");

    if (providers.length === 0) {
      return false;
    }

    this.logger?.info(
      "[AuthStore.refreshModelCatalogs] providers:",
      providers.join(", "),
    );

    const startTime = Date.now();
    const controller = new AbortController();
    const timer = setTimeout(
      () => controller.abort(),
      CATALOG_REFRESH_TIMEOUT_MS,
    );

    try {
      const result = await this.modelRuntime.refresh({
        providers,
        force: options?.force,
        signal: controller.signal,
      });

      for (const [provider, error] of result.errors) {
        this.logger?.warn(
          `[AuthStore.refreshModelCatalogs] ${provider} failed:`,
          error.message,
        );
      }

      this.logger?.info(
        `[AuthStore.refreshModelCatalogs] finished in ${
          Date.now() - startTime
        }ms${result.aborted ? " (timed out)" : ""}`,
      );
    } catch (error) {
      this.logger?.warn("[AuthStore.refreshModelCatalogs] failed:", error);
    } finally {
      clearTimeout(timer);
    }

    return true;
  }

  listCustomProviders(): Promise<CustomProviderConfig[]> {
    return loadCustomProviders();
  }

  async setCustomProvider(
    input: CustomProviderInput,
  ): Promise<CustomProviderConfig> {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");

    const apiKey = input.apiKey?.trim();
    const stored = await upsertCustomProvider(input);

    this.logger?.info("[AuthStore.setCustomProvider] provider:", stored.id);

    // Reload models.json before touching credentials so the runtime knows
    // the provider.
    await this.modelRuntime.refresh({ allowNetwork: false });

    if (apiKey) {
      await this.setApiKey(stored.id, apiKey);
    }

    return stored;
  }

  async deleteCustomProvider(id: string): Promise<void> {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");

    this.logger?.info("[AuthStore.deleteCustomProvider] provider:", id);

    try {
      await this.modelRuntime.logout(id);
    } catch (error) {
      this.logger?.warn(
        "[AuthStore.deleteCustomProvider] logout failed:",
        error,
      );
    }

    await removeCustomProvider(id);
    await this.modelRuntime.refresh({ allowNetwork: false });
  }

  getModelRuntime(): ModelRuntime {
    if (!this.modelRuntime) throw new Error("AuthStore not initialized");

    this.logger?.info("[AuthStore.getModelRuntime]");

    return this.modelRuntime;
  }
}
