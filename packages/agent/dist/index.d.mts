import { AgentProbeResult, AgentProvider, AgentType, CustomProviderConfig, CustomProviderInput, FileAttachment, ILogger, PenAgent, PenAgentConfig, PenAgentEvents, PenModelInfo, SupportedModel } from "@ha/shared";
import { EventEmitter } from "eventemitter3";
import { LoadedMcpConfig, ModelRuntime } from "@earendil-works/pi-coding-agent";
//#region src/auth-store.d.ts
export declare class AgentAuthStore {
  private logger;
  private modelRuntime;
  private readStoredCredential;
  private getSupportedThinkingLevels;
  migrateApiKeys(legacy: {
    anthropicApiKey?: string;
    codexApiKey?: string;
    googleApiKey?: string;
  }): Promise<void>;
  initialize(options?: {
    logger?: ILogger;
    pencilInference?: {
      baseUrl: string;
      models: readonly PenModelInfo[];
    };
  }): Promise<void>;
  has(provider: AgentProvider): boolean;
  hasOAuth(provider: AgentProvider): boolean;
  remove(provider: AgentProvider): Promise<void>;
  getApiKey(provider: AgentProvider): string | undefined;
  setApiKey(provider: AgentProvider, apiKey: string): Promise<void>;
  login(provider: AgentProvider, onProgress: (progress: {
    url: string;
    userCode?: string;
    instructions?: string;
  }) => void, options?: {
    textPromptResponse?: string;
    loginMethod?: string;
    signal?: AbortSignal;
    promptManualCode?: (prompt: {
      message: string;
      placeholder?: string;
      signal?: AbortSignal;
    }) => Promise<string>;
  }): Promise<boolean>;
  logout(provider: AgentProvider): Promise<void>;
  getModels(provider: AgentProvider): Promise<SupportedModel[]>;
  refreshModelCatalogs(providers: AgentProvider[], options?: {
    force?: boolean;
  }): Promise<boolean>;
  listCustomProviders(): Promise<CustomProviderConfig[]>;
  setCustomProvider(input: CustomProviderInput): Promise<CustomProviderConfig>;
  deleteCustomProvider(id: string): Promise<void>;
  getModelRuntime(): ModelRuntime;
}
//#endregion
//#region src/claude/index.d.ts
export declare class ClaudeAgent extends EventEmitter<PenAgentEvents> implements PenAgent {
  private readonly logger;
  private readonly config;
  private agentQuery;
  private sessionId;
  private abortController;
  private sessionStore;
  private input;
  private lowEffortUntilFirstTool;
  private pendingSteerUuids;
  constructor(logger: ILogger, config: PenAgentConfig);
  execute(prompt: string, files?: FileAttachment[]): Promise<void>;
  private run;
  steer(prompt: string, files?: FileAttachment[]): Promise<void>;
  stop(): Promise<void>;
  /**
   * How to resume a stored session, or undefined when it no longer exists and
   * the run starts a new one.
   */
  private resolveResume;
  private restoreEffort;
  private isAllowedPath;
  private getMcpServer;
  private buildUserMessage;
  private getExecutablePath;
  probe(abortController: AbortController): Promise<AgentProbeResult>;
}
//#endregion
//#region src/codex/index.d.ts
export declare class CodexAgent extends EventEmitter<PenAgentEvents> implements PenAgent {
  private readonly logger;
  private readonly config;
  private thread;
  private abortController;
  private sessionId;
  constructor(logger: ILogger, config: PenAgentConfig);
  execute(prompt: string, files?: FileAttachment[]): Promise<void>;
  stop(): Promise<void>;
  private getMcpConfig;
  private buildPromptWithFiles;
  private getExecutablePath;
  probe(abortController: AbortController): Promise<AgentProbeResult>;
}
//#endregion
//#region src/create-agent.d.ts
export declare function createAgent(logger: ILogger, type: AgentType, config: PenAgentConfig): PenAgent;
//#endregion
//#region src/cursor/index.d.ts
export declare class CursorAgent extends EventEmitter<PenAgentEvents> implements PenAgent {
  private readonly logger;
  private readonly config;
  private agent;
  private run;
  private sessionId;
  private streamedBatchDesignLen;
  constructor(logger: ILogger, config: PenAgentConfig);
  private streamBatchDesignDelta;
  execute(prompt: string, files?: FileAttachment[]): Promise<void>;
  stop(): Promise<void>;
  probe(abortController: AbortController): Promise<AgentProbeResult>;
  private getModelId;
  private buildMessage;
  private getCustomTools;
  private toUsage;
}
export declare function listCursorModels(apiKey: string): Promise<SupportedModel[]>;
//#endregion
//#region src/pi/custom-providers.d.ts
export declare const PEN_MODELS_JSON_PATH: string;
export declare function loadCustomProviders(): Promise<CustomProviderConfig[]>;
export declare function upsertCustomProvider(input: CustomProviderInput): Promise<CustomProviderConfig>;
export declare function removeCustomProvider(id: string): Promise<void>;
//#endregion
//#region src/pi/index.d.ts
export declare class PiAgent extends EventEmitter<PenAgentEvents> implements PenAgent {
  private readonly logger;
  private readonly config;
  private provider;
  private session;
  private stopped;
  constructor(logger: ILogger, config: PenAgentConfig, provider: string);
  execute(prompt: string, files?: FileAttachment[]): Promise<void>;
  private closeSession;
  steer(prompt: string, files?: FileAttachment[]): Promise<void>;
  probe(_abortController: AbortController): Promise<AgentProbeResult>;
  stop(): Promise<void>;
}
//#endregion
//#region src/pi/mcp-config.d.ts
export declare const PEN_MCP_JSON_PATH: string;
export type PenMcpServer = {
  name: string;
  type: "stdio";
  command: string;
  args: string[];
  env?: Record<string, string>;
  cwd?: string;
} | {
  name: string;
  type: "http";
  url: string;
  headers?: Record<string, string>;
};
export declare function readMcpConfigText(): Promise<string>;
export declare function writeMcpConfigText(text: string): Promise<void>;
/**
 * The enabled servers from `mcp.json` for agents other than Pi, with `${VAR}`
 * references resolved. Pi reads the file itself through `loadPenMcpConfig`.
 */
export declare function loadPenMcpServers(logger?: {
  warn(...args: unknown[]): void;
}, computerUsePath?: string): PenMcpServer[];
export declare function loadPenMcpConfig(computerUsePath?: string): LoadedMcpConfig;
//#endregion
//#region src/session-file.d.ts
export declare function agentSessionFilePath(agentType: AgentType, sessionId: string): Promise<string | undefined>;
//#endregion
//#region src/types.d.ts
type AgentProbeSettings = {
  prompt: string;
  model: string;
  timeoutMs: number;
};
export declare const AGENT_PROBE_SETTINGS: Record<Exclude<AgentType, "pi">, AgentProbeSettings>;
//#endregion
//# sourceMappingURL=index.d.mts.map