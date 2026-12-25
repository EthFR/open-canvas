import type { EventEmitter } from "eventemitter3";
import {
  DEFAULT_EFFORT_LEVELS,
  type EffortLevel,
  type ModelEffortSupport,
} from "./effort.js";
import {
  type PenFeedbackTarget,
  type PenModelCatalog,
  type PenModelInfo,
  resolvePenModelId,
} from "./inference.js";
import type { IPCHost } from "./ipc-host";

export type ThirdPartyLoginType =
  | "aws-bedrock"
  | "google-vertex"
  | "microsoft-foundry"
  | "custom";

export type LoginType =
  | "subscription"
  | "api-key"
  | "oauth"
  | ThirdPartyLoginType;

export const ITERATION_MODES = ["layout", "style", "creative"] as const;
export type IterationMode = (typeof ITERATION_MODES)[number];

export type AgentType = "claude" | "codex" | "pi" | "cursor";

// Where each agent keeps skills, inside a project and inside the home folder.
export const AGENT_SKILL_FOLDERS: Record<
  AgentType,
  { project: string; home: string }
> = {
  claude: { project: ".claude/skills", home: ".claude/skills" },
  codex: { project: ".codex/skills", home: ".codex/skills" },
  cursor: { project: ".cursor/skills", home: ".cursor/skills" },
  pi: { project: ".pi/skills", home: ".pi/agent/skills" },
};

// The skill folder that belongs to no agent, in a project and in the home
// folder.
export const SHARED_SKILL_FOLDER = ".agents/skills";

export type AgentProvider =
  | "anthropic"
  | "google"
  | "openai-codex"
  | "moonshotai"
  | "kimi-coding"
  | "deepseek"
  | "xai"
  | "openrouter"
  | "together"
  | "opencode"
  | "opencode-go"
  | "fireworks"
  | "subq"
  | "zai"
  | "github-copilot"
  | "meta"
  | "pen.dev"
  // User-defined custom provider ids.
  | (string & {});

export const CUSTOM_PROVIDER_API_TYPES = [
  "openai-completions",
  "openai-responses",
  "anthropic-messages",
] as const;

export type CustomProviderApiType = (typeof CUSTOM_PROVIDER_API_TYPES)[number];

export const DEFAULT_CUSTOM_PROVIDER_CONTEXT_WINDOW = 512_000;

export type CustomProviderCompat = {
  supportsDeveloperRole?: boolean;
  supportsReasoningEffort?: boolean;
  supportsStore?: boolean;
  supportsUsageInStreaming?: boolean;
  supportsStrictMode?: boolean;
  maxTokensField?: "max_completion_tokens" | "max_tokens";
  thinkingFormat?:
    | "openai"
    | "openrouter"
    | "deepseek"
    | "together"
    | "baseten"
    | "zai"
    | "qwen"
    | "chat-template"
    | "qwen-chat-template"
    | "string-thinking"
    | "ant-ling";
};

export type CustomProviderModelConfig = {
  modelId: string;
  contextWindow?: number;
  maxTokens?: number;
};

export type CustomProviderConfig = {
  id: string;
  name: string;
  baseUrl: string;
  api: CustomProviderApiType;
  models: CustomProviderModelConfig[];
  compat?: CustomProviderCompat;
};

export type CustomProviderInput = Omit<CustomProviderConfig, "id"> & {
  id?: string;
  apiKey?: string;
};

export const supportedPiProviders: AgentProvider[] = [
  "google",
  "deepseek",
  "moonshotai",
  "kimi-coding",
  "openrouter",
  "together",
  "opencode",
  "opencode-go",
  "xai",
  "fireworks",
  "subq",
  "zai",
  "github-copilot",
  "meta",
  "pen.dev",
];

export const oauthPiProviders: AgentProvider[] = ["github-copilot"];

// Providers whose APIs reject direct browser requests (no CORS support).
export const nonBrowserPiProviders: AgentProvider[] = [
  "fireworks",
  "moonshotai",
  "opencode",
  "opencode-go",
];

export type AgentOAuthLoginUpdate =
  | {
      provider: AgentProvider;
      status: "pending";
      url: string;
      userCode?: string;
      instructions?: string;
    }
  | { provider: AgentProvider; status: "success" }
  | { provider: AgentProvider; status: "error"; message: string };

export const PEN_PROVIDER_ID = "pen.dev" as const;

export function wrapPencilModelId(modelId: string): string {
  return `pi;${PEN_PROVIDER_ID};${modelId}`;
}

/** Rewrites a retired pen.dev model id to its current id. */
export function normalizeModelID(modelID: string): string {
  const prefix = wrapPencilModelId("");
  if (!modelID.startsWith(prefix)) return modelID;
  return wrapPencilModelId(resolvePenModelId(modelID.slice(prefix.length)));
}

export function toPenSupportedModel(model: PenModelInfo): SupportedModel {
  return {
    id: wrapPencilModelId(model.id),
    displayName: model.displayName,
    effortLevels: model.effortLevels ?? DEFAULT_EFFORT_LEVELS,
  };
}

/**
 * Fills the pen.dev provider of a host's agent config with the models the
 * server's catalog offers this user. Hosts list no pen.dev models themselves.
 */
export function withPenModelCatalog(
  agentConfig: AgentConfig,
  catalog: PenModelCatalog | undefined,
  catalogLoading = false,
): AgentConfig {
  const hasPenProvider = agentConfig.pi.some(
    (config) => config.provider === PEN_PROVIDER_ID,
  );
  const penModels = (catalog?.models ?? []).map(toPenSupportedModel);
  const isPenModel = (modelID: string | undefined) =>
    modelID?.startsWith(wrapPencilModelId("")) ?? false;

  let { defaultModel } = agentConfig;
  if (hasPenProvider && (!defaultModel || isPenModel(defaultModel))) {
    defaultModel = catalog
      ? wrapPencilModelId(catalog.defaultModelId)
      : undefined;
  }

  return {
    ...agentConfig,
    pi: agentConfig.pi.map((config) =>
      config.provider === PEN_PROVIDER_ID
        ? { ...config, supportedModels: penModels }
        : config,
    ),
    allSupportedModels: [
      ...agentConfig.allSupportedModels.filter(
        (model) => !isPenModel(model.id),
      ),
      ...(hasPenProvider ? penModels : []),
    ],
    defaultModel,
    modelsLoading:
      agentConfig.modelsLoading || (hasPenProvider && catalogLoading),
  };
}

export function shouldShowProviderStatus(loginType: LoginType): boolean {
  return loginType === "subscription" || loginType === "api-key";
}

/**
 * Result of probing an agent (e.g. Claude Code, Codex) by running a tiny live
 * round-trip. Surfaced as a status pill in the settings dialog.
 *
 * - `checking`         — probe in flight (initial state on the client)
 * - `connected`        — round-trip succeeded
 * - `not-connected`    — round-trip failed (auth, network, or spawn error)
 * - `external-config`  — third-party backend (AWS Bedrock, Vertex, etc.); auth
 *                        is managed outside Pencil so we don't probe
 */
export type AgentProbeStatus =
  | "checking"
  | "connected"
  | "not-connected"
  | "external-config";

export interface AgentProbeResult {
  status: AgentProbeStatus;
}

type AgentSessionBase = {
  sessionId: string;
};

type AgentSessionToolBase = AgentSessionBase & {
  id: string;
};

export type AgentSessionStartEvent = AgentSessionBase & {
  type: "start";
};

export function estimateTokensFromChars(chars: number): number {
  return Math.ceil(chars / 4);
}

export type AgentSessionUsage = {
  inputTokens: number;
  outputTokens: number;
  cacheCreationInputTokens: number;
  cacheReadInputTokens: number;
  numTurns: number;
  totalCostUsd: number;
  durationMs: number;
  contextTokens?: number;
  contextWindow?: number;
  /** Rough chars/4 estimates of host-injected prompt context for this turn;
   * stamped by IPCDeviceManager, not by adapters. */
  skillDocsTokensEstimate?: number;
  injectedPromptTokensEstimate?: number;
};

export type AgentSessionEndEvent = AgentSessionBase & {
  type: "end";
  content:
    | {
        reason: "finished";
        response?: string;
        usage?: AgentSessionUsage;
        feedback?: PenFeedbackTarget;
      }
    | {
        reason: "stopped";
      }
    | {
        reason: "failed";
        message: string;
        usage?: AgentSessionUsage;
        feedback?: PenFeedbackTarget;
      };
};

export type AgentSessionMessageStartEvent = AgentSessionBase & {
  type: "message-start";
  source: "assistant" | "user";
  text: string;
};

export type AgentSessionMessageEvent = AgentSessionBase & {
  type: "message";
  source: "assistant" | "user";
  text: string;
};

export type AgentSessionThinkingEvent = AgentSessionBase & {
  type: "thinking";
  text: string;
};

export type AgentSessionThinkingStartEvent = AgentSessionBase & {
  type: "thinking-start";
  text: string;
};

export type AgentSessionToolUseStartEvent = AgentSessionToolBase & {
  type: "tool-use-start";
  name: string;
};

export type AgentSessionToolUseEvent = AgentSessionToolBase & {
  type: "tool-use";
  name: string;
  input: any;
  streaming: boolean;
};

export type AgentSessionToolResultEvent = AgentSessionToolBase & {
  type: "tool-result";
  output: any;
  success: boolean;
};

export type AgentSessionPermissionRequestEvent = AgentSessionBase & {
  type: "permission-request";
  name: string;
  input: Record<string, unknown>;
  resolve: (result: "allow" | "switch-to-auto" | "deny") => void;
};

/** Running usage totals for the in-progress turn, emitted after each model
 * request; superseded by the final `end` usage. */
export type AgentSessionUsageUpdateEvent = AgentSessionBase & {
  type: "usage-update";
  usage: AgentSessionUsage;
};

export type AgentSessionEvent =
  | AgentSessionStartEvent
  | AgentSessionEndEvent
  | AgentSessionUsageUpdateEvent
  | AgentSessionMessageStartEvent
  | AgentSessionMessageEvent
  | AgentSessionThinkingStartEvent
  | AgentSessionThinkingEvent
  | AgentSessionToolUseStartEvent
  | AgentSessionToolUseEvent
  | AgentSessionToolResultEvent
  | AgentSessionPermissionRequestEvent;

export type AgentConfig = {
  claude: {
    loginType: LoginType;
    apiKeyStored: boolean;
    apiKeyHint?: string;
    executablePath?: string;
    defaultModel: string;
    supportedModels: SupportedModel[];
  };
  codex: {
    loginType: LoginType;
    apiKeyStored: boolean;
    apiKeyHint?: string;
    defaultModel: string;
    supportedModels: SupportedModel[];
  };
  cursor?: {
    loginType: LoginType;
    apiKeyStored: boolean;
    apiKeyHint?: string;
    useHttp1: boolean;
    defaultModel: string;
    supportedModels: SupportedModel[];
  };
  pi: {
    loginType: LoginType;
    apiKeyStored: boolean;
    apiKeyHint?: string;
    provider: AgentProvider;
    supportedModels: SupportedModel[];
    custom?: CustomProviderConfig;
  }[];
  allSupportedModels: SupportedModel[];
  defaultModel?: string;
  modelsLoading?: boolean;
};

export function maskApiKey(apiKey: string | undefined): string | undefined {
  const key = apiKey?.trim();
  if (!key) {
    return undefined;
  }
  return key.length <= 8 ? `${key.slice(0, 2)}…` : `${key.slice(0, 12)}…`;
}

export type ClaudeConnectionStatus = {
  accountInfoEmail?: string;
  // Indicates the type of login used (subscription, api-key, or third-party provider)
  loginType: LoginType;
  // Indicates that the user stored credentials with us (API key or third-party config)
  apiKeyStored?: boolean;
};

export type CodexConnectionStatus = {
  // Indicates the type of login used (subscription, api-key, or third-party provider)
  loginType: LoginType;
  // Indicates that the user stored credentials with us (API key or third-party config)
  apiKeyStored?: boolean;
};

export type SupportedModel = ModelEffortSupport & {
  displayName: string;
  id: string;
  description?: string;
  disabled?: boolean;
  upgradeRequired?: boolean;
};

const ALLOWED_MODEL_NAMES = [
  "Auto",
  "Composer",
  "Composer 2.5",
  "Minimax M3",
  "MiniMax-M3",
  "MiniMax M4",
  "Deepseek V4",
  "Muse Wonder",
  "Fable 5",
  "Opus 4.6",
  "Opus 4.7",
  "Opus 4.8",
  "Opus 5",
  "Sonnet 4.6",
  "Sonnet 5",
  "GPT-5.5",
  "GPT-5.6",
  "GPT-6",
  "Gemini 3.5",
  "Gemini 3.6",
  "Gemini 3.7",
  "Gemini 3.8",
  "Gemini 4",
  "Kimi K2",
  "Kimi K2.7 Code",
  "Kimi K3",
  "Inkling 2",
  "Grok 4.5",
  "Grok 4.6",
  "Grok 4.7",
  "Grok Build",
  "GLM 5",
  "GLM 5.2",
  "Qwen 3.6",
  "Qwen 3.7",
  "Qwen 3.7 Plus",
  "Qwen3.8 2.4T A95B",
  "Qwen3.8 Max",
  "Qwen3.8 27B",
  "Spark",
  "SubQ Savant",
];

/** Normalize for loose matching: "Qwen3.6" and "Qwen 3.6" → "qwen 3 6". */
function normalizeModelName(name: string): string {
  return name
    .toLowerCase()
    .replace(/([a-z])([0-9])/g, "$1 $2")
    .replace(/([0-9])([a-z])/g, "$1 $2")
    .replace(/[^a-z0-9]+/g, " ")
    .trim()
    .replace(/\s+/g, " ");
}

export const CURSOR_MODEL_PREFIX = "cursor;";

// What the Claude Code and Codex CLIs accept. Every model of an agent shares
// one list until a model needs its own.
const CLAUDE_EFFORT: ModelEffortSupport = {
  effortLevels: ["low", "medium", "high", "xhigh", "max"],
  defaultEffort: "high",
};

const CODEX_EFFORT: ModelEffortSupport = {
  effortLevels: ["low", "medium", "high", "xhigh", "max"],
  defaultEffort: "medium",
};

export function getSupportedModels(
  agentType: AgentType,
  login: LoginType,
): SupportedModel[] {
  if (agentType === "codex") {
    const models: SupportedModel[] = [
      { displayName: "GPT 6.3 Astra", id: "gpt-6.3-astra" },
      { displayName: "GPT 6.2 Astra", id: "gpt-6.2-astra" },
      { displayName: "GPT 6.2 Sol", id: "gpt-6.2-sol" },
      { displayName: "GPT 6.1 Sol", id: "gpt-6.1-sol" },
      { displayName: "GPT 6.1 Terra", id: "gpt-6.1-terra" },
      { displayName: "GPT 6 Astra", id: "gpt-6-astra" },
      { displayName: "GPT 6 Sol", id: "gpt-6-sol" },
      { displayName: "GPT 6 Luna", id: "gpt-6-luna" },
      { displayName: "GPT 5.6 Luna", id: "gpt-5.6-luna" },
    ];
    return models.map((model) => ({ ...model, ...CODEX_EFFORT }));
  }

  if (login === "subscription" || login === "api-key") {
    const models: SupportedModel[] = [
      {
        displayName: "Claude Fable 5.2",
        id: "claude-fable-5-2",
        description: "Deepest reasoning, high cost",
      },
      {
        displayName: "Claude Opus 5.6",
        id: "claude-opus-5-6",
        description: "Highly capable, moderate cost",
        defaultEffort: "medium",
      },
      {
        displayName: "Claude Opus 5.5",
        id: "claude-opus-5-5",
        description: "Highly capable, moderate cost",
      },
      {
        displayName: "Claude Sonnet 5.6",
        id: "claude-sonnet-5-6",
        description: "Fast, balanced performance",
      },
      {
        displayName: "Claude Sonnet 5.5",
        id: "claude-sonnet-5-5",
        description: "Fast, balanced performance",
      },
      {
        displayName: "Claude Haiku 5.5",
        id: "claude-haiku-5-5",
        description: "Fastest, lowest cost",
      },
      {
        displayName: "Claude Opus 5",
        id: "claude-opus-5",
        description: "Highly capable, moderate cost",
      },
      {
        displayName: "Claude Sonnet 5",
        id: "claude-sonnet-5",
        description: "Fast, balanced performance",
      },
      {
        displayName: "Claude Haiku 4.5",
        id: "claude-haiku-4-5",
        description: "Fastest, lowest cost",
      },
    ];
    return models.map((model) => ({ ...CLAUDE_EFFORT, ...model }));
  } else {
    // Third-party logins may have different models available
    return [
      { displayName: "Custom Model", id: "custom-model", ...CLAUDE_EFFORT },
    ];
  }
}

export function getDefaultModel(
  agentType: AgentType,
  login: LoginType,
): string {
  if (agentType === "cursor") {
    return `${CURSOR_MODEL_PREFIX}composer-2.5`;
  }

  if (agentType === "codex") {
    return "gpt-6.1-terra";
  }

  if (login === "subscription" || login === "api-key") {
    return "claude-opus-5-6";
  } else {
    // Third-party logins may have different models available
    return "custom-model";
  }
}

export function mapCanvasModelsToThirdParty(
  agentType: AgentType,
  login: LoginType,
  canvasModelID?: string,
): string {
  if (!canvasModelID) {
    return getDefaultModel(agentType, login);
  }

  if (agentType === "codex") {
    if (
      canvasModelID === "claude-5.5-haiku" ||
      canvasModelID === "claude-4.5-haiku"
    ) {
      return "gpt-6-luna";
    } else if (canvasModelID === "claude-4.6-sonnet") {
      return "gpt-6-luna";
    } else if (canvasModelID === "claude-4.6-opus") {
      return "gpt-6.1-terra";
    } else {
      return canvasModelID;
    }
  }

  if (login === "subscription" || login === "api-key") {
    switch (canvasModelID) {
      case "claude-5.5-haiku":
        return "claude-haiku-5-5";
      case "claude-4.5-haiku":
        return "claude-haiku-4-5";
      case "claude-5-sonnet":
        return "claude-sonnet-5";
      case "claude-5.6-sonnet":
        return "claude-sonnet-5-6";
      case "claude-5.5-sonnet":
      case "claude-4.5-sonnet":
      case "claude-4.6-sonnet":
        return "claude-sonnet-5-5";
      case "claude-5.6-opus":
        return "claude-opus-5-6";
      case "claude-5-opus":
        return "claude-opus-5";
      case "claude-5.5-opus":
      case "claude-4.5-opus":
      case "claude-4.6-opus":
      case "claude-4.7-opus":
      case "claude-4.8-opus":
        return "claude-opus-5-5";
      case "claude-5-fable":
      case "claude-fable-5-1":
        return "claude-fable-5-2";
      default:
        return canvasModelID;
    }
  } else {
    // Third-party logins may have different models available
    return "custom-model";
  }
}

export function getAgentTypeFromModelID(modelID: string): {
  agentType: AgentType;
  provider?: AgentProvider;
} {
  if (modelID.startsWith(CURSOR_MODEL_PREFIX)) {
    return { agentType: "cursor" };
  } else if (modelID.startsWith("claude-") || modelID === "custom-model") {
    return { agentType: "claude" };
  } else if (modelID.startsWith("gpt-")) {
    return { agentType: "codex" };
  } else {
    const [_type, provider, _id] = modelID.split(";");
    return { agentType: "pi", provider: provider as AgentProvider };
  }
}

export function parseToolName(fullName: string): string | undefined {
  const parts = fullName.split("__");
  return parts.pop();
}

export function getDefaultAgentConfig(): AgentConfig {
  const claudeModels = getSupportedModels("claude", "subscription");
  const codexModels = getSupportedModels("codex", "subscription");
  const cursorModels = getSupportedModels("cursor", "api-key");

  return {
    claude: {
      loginType: "subscription",
      apiKeyStored: false,
      defaultModel: getDefaultModel("claude", "subscription"),
      supportedModels: claudeModels,
    },
    codex: {
      loginType: "subscription",
      apiKeyStored: false,
      defaultModel: getDefaultModel("codex", "subscription"),
      supportedModels: codexModels,
    },
    cursor: {
      loginType: "api-key",
      apiKeyStored: false,
      useHttp1: false,
      defaultModel: getDefaultModel("cursor", "api-key"),
      supportedModels: cursorModels,
    },
    pi: [],
    allSupportedModels: [...claudeModels, ...codexModels, ...cursorModels],
  };
}

export function isModelNameSupported(modelName: string): boolean {
  const modelNameNormalized = normalizeModelName(modelName);

  return ALLOWED_MODEL_NAMES.some((allowedName) =>
    modelNameNormalized.includes(normalizeModelName(allowedName)),
  );
}

export interface Base64ImageSource {
  data: string;
  media_type: "image/jpeg" | "image/png" | "image/gif" | "image/webp";
  type: "base64";
}

export type FileAttachment =
  | {
      type: "image";
      name: string;
      path?: string;
      /** True only when the host created `path` via `save-temp-file`. */
      isTemp?: boolean;
      source: Base64ImageSource;
      hidden?: boolean;
    }
  | {
      type: "text";
      name: string;
      content: string;
      hidden?: boolean;
    }
  | {
      type: "pdf";
      name: string;
      data: string;
      hidden?: boolean;
    }
  | {
      // NOTE(sedivy): A file the agent opens with its own tools.
      type: "path";
      name: string;
      path: string;
      mime: string;
      /** True only when the host created `path` via `save-temp-file`. */
      isTemp?: boolean;
      hidden?: boolean;
    };

export function fileAttachmentTempPath(
  file: FileAttachment,
): string | undefined {
  switch (file.type) {
    case "image":
    case "path":
      return file.isTemp ? file.path : undefined;
    case "text":
    case "pdf":
      return undefined;
    default: {
      const missing: never = file;
      throw new Error(`Unknown attachment ${missing}`);
    }
  }
}

export type InProcessToolResult = {
  content: Array<
    | { type: "text"; text: string }
    | {
        type: "image";
        data: string;
        mimeType: string;
      }
  >;
  structuredContent?: Record<string, unknown>;
  isError?: boolean;
};

export const TOOL_TIMEOUTS_MS: Record<string, number> = {
  import_website: 10 * 60_000,
};

export type InProcessToolHandler = (
  toolName: string,
  input: Record<string, unknown>,
  toolUseID?: string,
) => Promise<InProcessToolResult>;

export type PenAgentEvents = {
  "session-event": (event: AgentSessionEvent) => void;
};

export const START_TASK_TOOL = "start_task";
export const OPEN_CANVAS_TOOL = "open_canvas";

export interface PenAgent extends EventEmitter<PenAgentEvents> {
  execute(prompt: string, files?: FileAttachment[]): Promise<void>;
  probe(abortController: AbortController): Promise<AgentProbeResult>;
  stop(): Promise<void>;
  steer?(prompt: string, files?: FileAttachment[]): Promise<void>;
}

export function agentSupportsSteering(agentType: AgentType): boolean {
  return agentType === "claude" || agentType === "pi";
}

export interface PenInferenceConfig {
  baseUrl: string;
  apiToken: string;
  organizationId?: string;
  /** Absent from older editors and CLIs; the runner then fetches it. */
  catalog?: PenModelCatalog;
}

export interface PenAgentConfig {
  model?: string;
  systemPrompt?: string;
  maxTurns?: number;
  filePath?: string;
  sessionId?: string;
  packagePath?: string;
  executablePath?: string;
  includePartialMessages?: boolean;
  apiKey?: string;
  cwd?: string;
  disallowedTools?: string[];
  conversationId?: string;
  effort?: EffortLevel;
  /** Skips the low-effort start of a new session. */
  fullEffortFromStart?: boolean;
  env?: {
    [envVar: string]: string | undefined;
  };
  inProcessToolHandler: InProcessToolHandler;
  /** Set only for pen.dev models. */
  penInference?: PenInferenceConfig;
  computerUsePath?: string;

  // Claude only.
  permissionMode?: "auto" | "default";

  // Cursor only.
  useHttp1?: boolean;

  // For Codex to infer the MCP binary configuration.
  penMCPParams?: {
    folderPath: string;
    appName: string;
    conversationId?: string;
    enableSpawnAgents?: boolean;
    enableStartTask?: boolean;
    enableOpenCanvas?: boolean;
  };
}

export type MCPTransportEvents = {
  "mcp-transport-ready": () => void;
  "agent-connected": (event: { agent: string; clientId: string }) => void;
  "agent-disconnected": (event: { agent: string; clientId: string }) => void;
};

/** Which document a tool call targets. `filePath` is the legacy form. */
export interface ToolDocument {
  uri?: string;
  filePath?: string;
}

export interface MCPTransportInterface
  extends EventEmitter<MCPTransportEvents> {
  start(): void;
  stop(): void;
  setHandlerForGetIPC(
    handler: (document: ToolDocument) => Promise<IPCHost | undefined>,
  ): void;
}
