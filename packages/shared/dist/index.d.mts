import { _ as PEN_CURSOR_SVG_PATH, a as AGENT_CURSOR_SHADOW_COLOR, c as AGENT_CURSOR_TIP_X, d as AGENT_PRESENCE_COLOR, f as AgentCursorGeometry, g as PEN_CURSOR_LABEL_OFFSET, h as AgentCursorMoveResult, i as AGENT_CURSOR_OUTLINE_COLOR, l as AGENT_CURSOR_TIP_Y, m as AgentCursorMotionStyle, n as AGENT_CURSOR_FONT_FAMILY, o as AGENT_CURSOR_SVG_PATH, p as AgentCursorMotion, r as AGENT_CURSOR_NAME_WEIGHT, s as AGENT_CURSOR_TEXT_COLOR, t as AGENT_CURSOR_DETAIL_WEIGHT, u as AGENT_CURSOR_VIEWBOX, v as getAgentCursorFill, y as getAgentCursorGeometry } from "./agent-cursor-B5HMvz8Q.mjs";
import { AgentFlashTiming, getAgentFlashTiming } from "./agent-flash.mjs";
import { bytesFromBase64, bytesToBase64 } from "./base64.mjs";
import { n as hexToRgba, t as COLORS } from "./colors-BHL0_71T.mjs";
import { n as splitCSSArguments, t as getFirstCSSURL } from "./css-url-ClHcKs9Q.mjs";
import { S as browserImportAssetMime, _ as BrowserImportRemoteAssetResult, a as fontFormatFromCssFormat, b as SKIA_IMAGE_FORMATS, c as imageFormatFromMime, d as BROWSER_IMPORT_FONT_FORMATS, f as BROWSER_IMPORT_IMAGE_FORMATS, g as BrowserImportRemoteAssetFailure, h as BrowserImportImageFormat, i as decodeDataUriText, l as isSvgUrl, m as BrowserImportFontFormat, n as FontFaceSource, o as fontFormatFromMime, p as BrowserImportAssetFormat, r as decodeDataUri, s as fontSourceFormat, t as DecodedDataUri, u as pickBestFontSource, v as BrowserImportRemoteAssetResults, x as browserImportAssetFileName, y as BrowserImportRemoteAssetSuccess } from "./data-uri-H-9lgl9D.mjs";
import { a as Logger, i as LogOutputFn, n as LOG_LEVELS, r as LogLevel, t as ILogger } from "./logger-BMn-GJO0.mjs";
import EventEmitter$1, { EventEmitter } from "eventemitter3";
//#region src/effort.d.ts
export declare const EFFORT_LEVELS: readonly ["off", "minimal", "low", "medium", "high", "xhigh", "max"];
export type EffortLevel = (typeof EFFORT_LEVELS)[number];
export type EffortByModel = {
  [modelId: string]: EffortLevel | undefined;
};
/**
 * Pi's map from its thinking levels to what a model takes. A string is sent
 * as the level, `null` marks the level as unsupported.
 */
export type ThinkingLevelMap = { [level in EffortLevel]?: string | null; };
export interface ModelEffortSupport {
  /** The effort levels the model accepts, weakest first. */
  effortLevels?: readonly EffortLevel[];
  defaultEffort?: EffortLevel;
}
export declare function isEffortLevel(value: unknown): value is EffortLevel;
/** What a reasoning model offers when its provider says nothing more. */
export declare const DEFAULT_EFFORT_LEVELS: readonly EffortLevel[];
/** Tells Pi exactly which levels a model accepts. */
export declare function toThinkingLevelMap(levels: readonly EffortLevel[]): ThinkingLevelMap;
/** The supported level closest to `level`, preferring more effort. */
export declare function clampEffortLevel(levels: readonly EffortLevel[], level: EffortLevel): EffortLevel | undefined;
export declare function hasEffortChoice(model: ModelEffortSupport | undefined): boolean;
/**
 * The effort a run on the model uses: the user's choice when the model
 * accepts it, otherwise the model's default. Undefined when the model has no
 * effort setting.
 */
export declare function resolveModelEffort(model: ModelEffortSupport | undefined, preferred: EffortLevel | undefined): EffortLevel | undefined;
//#endregion
//#region src/inference.d.ts
export interface PenModelPricing {
  /** USD per million uncached input tokens. */
  input: number;
  /** USD per million output tokens. */
  output: number;
  /** USD per million cached input tokens. */
  cacheRead: number;
}
export interface PenModelInfo {
  id: string;
  displayName: string;
  pricing: PenModelPricing;
  contextWindow: number;
  maxTokens: number;
  /** Whether runs on this model can be rated to train it. */
  feedback?: boolean;
  /** The effort levels the model accepts, weakest first. */
  effortLevels?: readonly EffortLevel[];
}
export interface PenModelCatalog {
  defaultModelId: string;
  models: PenModelInfo[];
}
export declare function resolvePenModelId(modelId: string): string;
export declare function fetchPenModelCatalog(baseUrl: string, token: string, organizationId: string | undefined, signal?: AbortSignal): Promise<PenModelCatalog>;
export declare enum PenFeedbackRating {
  Bad = 0,
  Good = 1
}
/** The model replies of one agent run, as Woov names them. */
export interface PenFeedbackTarget {
  /** The id of the conversation's first served reply. */
  conversationId: string;
  turnIndexes: number[];
}
export interface PenFeedbackRequest extends PenFeedbackTarget {
  organizationId?: string;
  rating: PenFeedbackRating;
  comment?: string;
}
export interface PenFeedbackResponse {
  annotationIds: string[];
}
export interface PenFeedbackRetractRequest {
  organizationId?: string;
  conversationId: string;
  annotationIds: string[];
}
export declare class PenFeedbackError extends Error {
  readonly status: number;
  readonly annotationIds: string[];
  constructor(status: number, annotationIds: string[]);
}
export declare function sendPenFeedback(baseUrl: string, token: string, request: PenFeedbackRequest): Promise<PenFeedbackResponse>;
export declare function retractPenFeedback(baseUrl: string, token: string, request: PenFeedbackRetractRequest): Promise<void>;
export declare const PEN_INFERENCE_BUDGET_EXCEEDED_CODE = "budget_exceeded";
export declare function isPenInferenceBudgetError(message: string | undefined): boolean;
export declare const PEN_INFERENCE_REQUEST_TOO_LARGE_ERROR = "request_too_large";
export declare function isPenInferenceRequestTooLargeError(message: string | undefined): boolean;
export interface InferenceTokenUsage {
  promptTokens: number;
  completionTokens: number;
  /** Subset of `promptTokens` served from the provider's prompt cache. */
  cachedTokens: number;
}
/**
 * Cost of a request in micro-dollars (1e-6 USD). Prices are USD per million
 * tokens, so tokens × price is already micro-dollars.
 */
export declare function computeInferenceCostMicroUsd(pricing: PenModelPricing, usage: InferenceTokenUsage): number;
/**
 * Read the `usage` object of an OpenAI-compatible completion response or
 * stream chunk. Returns undefined when it carries no token counts.
 */
export declare function parseCompletionUsage(value: unknown): InferenceTokenUsage | undefined;
export declare const ESTIMATED_CHARS_PER_TOKEN = 3;
export declare const ESTIMATED_TOKENS_PER_IMAGE = 1600;
export declare function estimateBilledTokensFromChars(chars: number): number;
/** Output tokens a request is assumed to produce when its cost is reserved up front. */
export declare const RESERVED_OUTPUT_TOKENS = 16000;
/**
 * Conservative up-front cost of a request in micro-dollars. The proxy reserves
 * this against the budget before forwarding, so concurrent or oversized
 * requests cannot all pass the same balance check, and reconciles it with the
 * provider's usage afterwards. Output is assumed at the request's own cap or
 * RESERVED_OUTPUT_TOKENS, whichever is lower.
 */
export declare function estimateReservationMicroUsd(pricing: PenModelPricing, promptTokens: number, maxOutputTokens?: number): number;
/**
 * Estimate the prompt tokens of an OpenAI-compatible `messages` array from
 * its text length, counting each image as a fixed block instead of its
 * base64 payload.
 */
export declare function estimatePromptTokens(messages: unknown): number;
/**
 * Scans an OpenAI-compatible SSE completion stream as it passes through the
 * proxy, capturing the final `usage` chunk and counting the streamed output
 * so an aborted stream can still be charged.
 */
export declare class CompletionStreamScanner {
  usage: InferenceTokenUsage | undefined;
  outputChars: number;
  private buffer;
  feed(text: string): void;
  end(): void;
  private handleLine;
}
//#endregion
//#region src/ipc-types.d.ts
/**
 * Shared types for IPC communication between VSCode extension and webview
 */
export type MessageId = string;
export interface IPCMessage<T = unknown> {
  id: MessageId;
  type: "notification" | "request" | "response";
  method: string;
  payload?: T;
  error?: {
    code: string;
    message: string;
    stack?: string;
  };
}
export interface IPCNotification<T = unknown> extends Omit<IPCMessage<T>, "type"> {
  type: "notification";
}
export interface IPCRequest<T = unknown> extends Omit<IPCMessage<T>, "type"> {
  type: "request";
}
export interface IPCResponse<T = unknown> extends Omit<IPCMessage<T>, "type"> {
  type: "response";
}
export declare enum IPCSendResult {
  Sent = 0,
  Unreachable = 1
}
export declare enum IPCDisconnectReason {
  Disposed = 0,
  ConnectionLost = 1
}
export type IPCHandler<TRequest = unknown, TResponse = unknown> = (payload: TRequest) => Promise<TResponse> | TResponse;
export type IPCNotificationHandler<T = unknown> = (payload: T) => void;
export interface IPCEventEmitter {
  on<T = unknown>(method: string, handler: IPCNotificationHandler<T>): void;
  off<T = unknown>(method: string, handler: IPCNotificationHandler<T>): void;
  emit<T = unknown>(method: string, payload: T): void;
}
export interface IPCRequestHandler {
  handle<TRequest = unknown, TResponse = unknown>(method: string, handler: IPCHandler<TRequest, TResponse>): void;
  unhandle(method: string): void;
}
export interface IPCClient {
  /**
   * Send a notification (fire-and-forget)
   */
  notify<T = unknown>(method: string, payload?: T): void;
  /**
   * Send a request and wait for response
   */
  request<TRequest = unknown, TResponse = unknown>(method: string, payload?: TRequest): Promise<TResponse>;
  /**
   * Listen for notifications
   */
  on<T = unknown>(method: string, handler: IPCNotificationHandler<T>): void;
  /**
   * Remove notification listener
   */
  off<T = unknown>(method: string, handler: IPCNotificationHandler<T>): void;
}
export interface IPCServer extends IPCClient {
  /**
   * Handle incoming requests
   */
  handle<TRequest = unknown, TResponse = unknown>(method: string, handler: IPCHandler<TRequest, TResponse>): void;
  /**
   * Remove request handler
   */
  unhandle(method: string): void;
}
export declare class IPCError extends Error {
  code: string;
  constructor(code: string, message: string, stack?: string);
}
export interface SelectionChangedNotification {
  nodes: {
    id: string;
    type: string;
    name?: string;
  }[];
}
export interface WorkspaceFile {
  path: string;
  relativePath?: string;
}
//#endregion
//#region src/ipc-host.d.ts
export declare class IPCHost implements IPCServer {
  private requestHandlers;
  private notificationHandlers;
  private pendingRequests;
  private messageIdCounter;
  private disposed;
  private onMessageReceivedHandler;
  private sendMessageHandler;
  private removeMessageListener?;
  constructor(onMessageReceivedHandler: (callback: (message: IPCMessage) => void) => (() => void) | undefined, sendMessageHandler: (message: IPCMessage) => IPCSendResult);
  private setupMessageListener;
  private handleMessage;
  private handleNotification;
  private handleRequest;
  private handleResponse;
  private generateMessageId;
  private sendMessage;
  private sendResponse;
  notify<T = unknown>(method: string, payload?: T): void;
  request<TRequest = unknown, TResponse = unknown>(method: string, payload?: TRequest, timeoutMs?: number): Promise<TResponse>;
  on<T = unknown>(method: string, handler: IPCNotificationHandler<T>, options?: {
    signal?: AbortSignal;
  }): void;
  off<T = unknown>(method: string, handler: IPCNotificationHandler<T>): void;
  handle<TRequest = unknown, TResponse = unknown>(method: string, handler: IPCHandler<TRequest, TResponse>, options?: {
    signal?: AbortSignal;
  }): void;
  unhandle(method: string): void;
  rejectPendingRequests(reason: IPCDisconnectReason): void;
  clearHandlers(): void;
  dispose(): void;
}
//#endregion
//#region src/agent.d.ts
export type ThirdPartyLoginType = "aws-bedrock" | "google-vertex" | "microsoft-foundry" | "custom";
export type LoginType = "subscription" | "api-key" | "oauth" | ThirdPartyLoginType;
export declare const ITERATION_MODES: readonly ["layout", "style", "creative"];
export type IterationMode = (typeof ITERATION_MODES)[number];
export type AgentType = "claude" | "codex" | "pi" | "cursor";
export declare const AGENT_SKILL_FOLDERS: Record<AgentType, {
  project: string;
  home: string;
}>;
export declare const SHARED_SKILL_FOLDER = ".agents/skills";
export type AgentProvider = "anthropic" | "google" | "openai-codex" | "moonshotai" | "kimi-coding" | "deepseek" | "xai" | "openrouter" | "together" | "opencode" | "opencode-go" | "fireworks" | "subq" | "zai" | "github-copilot" | "meta" | "pen.dev" | (string & {});
export declare const CUSTOM_PROVIDER_API_TYPES: readonly ["openai-completions", "openai-responses", "anthropic-messages"];
export type CustomProviderApiType = (typeof CUSTOM_PROVIDER_API_TYPES)[number];
export declare const DEFAULT_CUSTOM_PROVIDER_CONTEXT_WINDOW = 512000;
export type CustomProviderCompat = {
  supportsDeveloperRole?: boolean;
  supportsReasoningEffort?: boolean;
  supportsStore?: boolean;
  supportsUsageInStreaming?: boolean;
  supportsStrictMode?: boolean;
  maxTokensField?: "max_completion_tokens" | "max_tokens";
  thinkingFormat?: "openai" | "openrouter" | "deepseek" | "together" | "baseten" | "zai" | "qwen" | "chat-template" | "qwen-chat-template" | "string-thinking" | "ant-ling";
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
export declare const supportedPiProviders: AgentProvider[];
export declare const oauthPiProviders: AgentProvider[];
export declare const nonBrowserPiProviders: AgentProvider[];
export type AgentOAuthLoginUpdate = {
  provider: AgentProvider;
  status: "pending";
  url: string;
  userCode?: string;
  instructions?: string;
} | {
  provider: AgentProvider;
  status: "success";
} | {
  provider: AgentProvider;
  status: "error";
  message: string;
};
export declare const PEN_PROVIDER_ID: "pen.dev";
export declare function wrapPencilModelId(modelId: string): string;
/** Rewrites a retired pen.dev model id to its current id. */
export declare function normalizeModelID(modelID: string): string;
export declare function toPenSupportedModel(model: PenModelInfo): SupportedModel;
/**
 * Fills the pen.dev provider of a host's agent config with the models the
 * server's catalog offers this user. Hosts list no pen.dev models themselves.
 */
export declare function withPenModelCatalog(agentConfig: AgentConfig, catalog: PenModelCatalog | undefined, catalogLoading?: boolean): AgentConfig;
export declare function shouldShowProviderStatus(loginType: LoginType): boolean;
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
export type AgentProbeStatus = "checking" | "connected" | "not-connected" | "external-config";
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
export declare function estimateTokensFromChars(chars: number): number;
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
  content: {
    reason: "finished";
    response?: string;
    usage?: AgentSessionUsage;
    feedback?: PenFeedbackTarget;
  } | {
    reason: "stopped";
  } | {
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
export type AgentSessionEvent = AgentSessionStartEvent | AgentSessionEndEvent | AgentSessionUsageUpdateEvent | AgentSessionMessageStartEvent | AgentSessionMessageEvent | AgentSessionThinkingStartEvent | AgentSessionThinkingEvent | AgentSessionToolUseStartEvent | AgentSessionToolUseEvent | AgentSessionToolResultEvent | AgentSessionPermissionRequestEvent;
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
export declare function maskApiKey(apiKey: string | undefined): string | undefined;
export type ClaudeConnectionStatus = {
  accountInfoEmail?: string;
  loginType: LoginType;
  apiKeyStored?: boolean;
};
export type CodexConnectionStatus = {
  loginType: LoginType;
  apiKeyStored?: boolean;
};
export type SupportedModel = ModelEffortSupport & {
  displayName: string;
  id: string;
  description?: string;
  disabled?: boolean;
  upgradeRequired?: boolean;
};
export declare const CURSOR_MODEL_PREFIX = "cursor;";
export declare function getSupportedModels(agentType: AgentType, login: LoginType): SupportedModel[];
export declare function getDefaultModel(agentType: AgentType, login: LoginType): string;
export declare function mapCanvasModelsToThirdParty(agentType: AgentType, login: LoginType, canvasModelID?: string): string;
export declare function getAgentTypeFromModelID(modelID: string): {
  agentType: AgentType;
  provider?: AgentProvider;
};
export declare function parseToolName(fullName: string): string | undefined;
export declare function getDefaultAgentConfig(): AgentConfig;
export declare function isModelNameSupported(modelName: string): boolean;
export interface Base64ImageSource {
  data: string;
  media_type: "image/jpeg" | "image/png" | "image/gif" | "image/webp";
  type: "base64";
}
export type FileAttachment = {
  type: "image";
  name: string;
  path?: string;
  /** True only when the host created `path` via `save-temp-file`. */
  isTemp?: boolean;
  source: Base64ImageSource;
  hidden?: boolean;
} | {
  type: "text";
  name: string;
  content: string;
  hidden?: boolean;
} | {
  type: "pdf";
  name: string;
  data: string;
  hidden?: boolean;
} | {
  type: "path";
  name: string;
  path: string;
  mime: string;
  /** True only when the host created `path` via `save-temp-file`. */
  isTemp?: boolean;
  hidden?: boolean;
};
export declare function fileAttachmentTempPath(file: FileAttachment): string | undefined;
export type InProcessToolResult = {
  content: Array<{
    type: "text";
    text: string;
  } | {
    type: "image";
    data: string;
    mimeType: string;
  }>;
  structuredContent?: Record<string, unknown>;
  isError?: boolean;
};
export declare const TOOL_TIMEOUTS_MS: Record<string, number>;
export type InProcessToolHandler = (toolName: string, input: Record<string, unknown>, toolUseID?: string) => Promise<InProcessToolResult>;
export type PenAgentEvents = {
  "session-event": (event: AgentSessionEvent) => void;
};
export declare const START_TASK_TOOL = "start_task";
export declare const OPEN_CANVAS_TOOL = "open_canvas";
export interface PenAgent extends EventEmitter<PenAgentEvents> {
  execute(prompt: string, files?: FileAttachment[]): Promise<void>;
  probe(abortController: AbortController): Promise<AgentProbeResult>;
  stop(): Promise<void>;
  steer?(prompt: string, files?: FileAttachment[]): Promise<void>;
}
export declare function agentSupportsSteering(agentType: AgentType): boolean;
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
  permissionMode?: "auto" | "default";
  useHttp1?: boolean;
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
  "agent-connected": (event: {
    agent: string;
    clientId: string;
  }) => void;
  "agent-disconnected": (event: {
    agent: string;
    clientId: string;
  }) => void;
};
/** Which document a tool call targets. `filePath` is the legacy form. */
export interface ToolDocument {
  uri?: string;
  filePath?: string;
}
export interface MCPTransportInterface extends EventEmitter<MCPTransportEvents> {
  start(): void;
  stop(): void;
  setHandlerForGetIPC(handler: (document: ToolDocument) => Promise<IPCHost | undefined>): void;
}
//#endregion
//#region src/app-state.d.ts
export interface AppStateDocument {
  uri: string;
  name: string;
  focusedAt?: number;
}
export interface AppState {
  documents: readonly AppStateDocument[];
  isSignedIn: boolean;
  shouldAgentMakeImages: boolean;
}
export declare function formatAppState(state: AppState): string;
//#endregion
//#region src/browser-import/browser-view.d.ts
export interface BrowserViewFlexSizing {
  grow: string;
  shrink: string;
  basis: string;
}
export interface BrowserViewPickedStyles {
  backgroundColor?: string;
  /** Only present if contains at least one gradient. */
  backgroundImage?: string;
  color?: string;
  border?: string;
  borderColor?: string;
  borderRadius?: string;
  padding?: string;
  margin?: string;
  fontFamily?: string;
  fontSize?: string;
  fontWeight?: string;
  lineHeight?: string;
  display?: string;
  flexDirection?: string;
  justifyContent?: string;
  alignItems?: string;
  gap?: string;
  flex?: BrowserViewFlexSizing;
  position?: string;
  top?: string;
  right?: string;
  bottom?: string;
  left?: string;
  zIndex?: string;
  opacity?: string;
  boxShadow?: string;
}
export interface BrowserViewPathEntry {
  label: string;
  componentName?: string;
}
export interface BrowserViewPickedElement {
  tag: string;
  width: number;
  height: number;
  x?: number;
  y?: number;
  /** DevTools-style descriptor, e.g. `div#hero.container.flex`. */
  label?: string;
  selector?: string;
  componentName?: string;
  className?: string;
  styles?: BrowserViewPickedStyles;
}
export interface BrowserViewPick {
  element: BrowserViewPickedElement;
  path: BrowserViewPathEntry[];
  pathIndex: number;
}
export interface BrowserViewState {
  url: string;
  title: string;
  canGoBack: boolean;
  canGoForward: boolean;
  loading: boolean;
  zoom: number;
  pickerActive?: boolean;
  pick?: BrowserViewPick;
  loadError?: string;
}
export type BrowserToolTarget = "full-page" | "selection" | "query";
/** The editor's picker requests to a webview's page. */
export type BrowserPickerRequest = {
  action: "start";
  zoom: number;
} | {
  action: "stop";
} | {
  action: "select-path";
  index: number;
};
export type BrowserScreenshotTarget = "viewport" | "full-page" | "element";
export type BrowserToolAction = "load-page" | "import-to-canvas" | "screenshot-to-canvas" | "return-element" | "return-screenshot" | "cdp";
/**
 * Resolved in the editor renderer: ChatManager and the editor config are not
 * reachable from the Electron main process.
 */
export interface BrowserAgentPresence {
  /** #rrggbb. Absent when there is no agent profile to colour with. */
  color?: string;
  label?: string;
  detail?: string;
  /** Omitted when the agentCursorSize setting is "hidden". */
  cursorSizePx?: number;
}
/** Actions that read or capture the page from the main process. */
export type BrowserNodeCaptureAction = Exclude<BrowserToolAction, "load-page" | "cdp">;
export interface BrowserNodeCaptureRequest {
  webContentsId: number;
  action: BrowserNodeCaptureAction;
  target: BrowserToolTarget;
  querySelector?: string;
  /** The page an import-to-canvas or screenshot-to-canvas result is added to. */
  pageId?: string;
  /** Factor page-space overlay chrome counter-scales by, as presented. */
  overlayZoom: number;
  /** Largest single screenshot clip, in page CSS px; larger areas are tiled. */
  clipLimit: {
    width: number;
    height: number;
  };
  agentPresence?: BrowserAgentPresence;
}
export interface BrowserNodeCdpRequest {
  webContentsId: number;
  action: "cdp";
  method: string;
  params?: Record<string, unknown>;
}
/** The main-process half of a browser tool action, for one webview. */
export type BrowserNodeAgentToolRequest = BrowserNodeCaptureRequest | BrowserNodeCdpRequest;
export interface BrowserToolResponseImage {
  image: string;
  mimeType: string;
}
export interface BrowserToolResponse {
  success: boolean;
  error?: string;
  message?: string;
  images?: BrowserToolResponseImage[];
}
/** Bounds of the native view within the host window, in CSS pixels. */
export interface BrowserViewBounds {
  x: number;
  y: number;
  width: number;
  height: number;
  /** Visible portion of an oversized device preview. */
  clip?: {
    x: number;
    y: number;
    width: number;
    height: number;
  };
}
type BrowserViewDevicePlatform = "desktop" | "ios" | "android";
export type BrowserViewDeviceId = "responsive" | "phone" | "tablet-landscape";
export interface BrowserViewDevicePreset {
  id: BrowserViewDeviceId;
  label: string;
  /** CSS viewport size. Responsive mode intentionally leaves both undefined. */
  width?: number;
  height?: number;
  platform: BrowserViewDevicePlatform;
  mobile: boolean;
  /** Model token used in the emulated User-Agent header. */
  model?: string;
}
/** The viewports the Browser sidebar cycles through. */
export declare const BROWSER_VIEW_DEVICE_PRESETS: readonly BrowserViewDevicePreset[];
export declare function getBrowserViewDevicePreset(id: string): BrowserViewDevicePreset;
export declare function hasBrowserViewDeviceViewport(device: BrowserViewDevicePreset): device is BrowserViewDevicePreset & {
  width: number;
  height: number;
};
export declare const BROWSER_VIEW_ZOOM_DEFAULT = 0.5;
/** Lower fit-to-panel scale used by named device previews. */
export declare const BROWSER_VIEW_DEVICE_ZOOM_MIN = 0.1;
export declare const BROWSER_VIEW_ZOOM_MIN = 0.25;
export declare const BROWSER_VIEW_ZOOM_MAX = 1.5;
export declare function getBrowserViewMinZoom(deviceId: string): number;
export declare function clampBrowserViewZoom(deviceId: string, zoom: number): number;
/**
 * A press on a webview in selection mode moved far enough to drag the picked
 * element out of the page. `x` and `y` are the pressed point in CSS px of the
 * page's viewport.
 */
export interface BrowserElementDragStart {
  webContentsId: number;
  x: number;
  y: number;
}
/**
 * Imports the picked element of a page into the node at path `parentId`, the
 * page when left out, with its top-left at world `x`, `y`. A parent with a
 * layout places it at child `index` instead.
 */
export interface BrowserElementImportRequest {
  webContentsId: number;
  pageId: string;
  parentId?: string;
  x: number;
  y: number;
  index?: number;
}
//#endregion
//#region src/browser-import/dom-snapshot.d.ts
/**
 * A rectangle in absolute page coordinates (CSS pixels).
 * `getBoundingClientRect` values are converted by adding `window.scrollX/Y`
 * (except `position: fixed`, which stays viewport-pinned). Sticky elements are
 * measured in their natural in-flow position, not while stuck to the viewport.
 */
export interface DomRect {
  x: number;
  y: number;
  w: number;
  h: number;
}
export interface DomSnapshotNode {
  tag: string;
  componentName?: string;
  rect: DomRect;
  /**
   * Untransformed border-box size (`offsetWidth`/`offsetHeight`), captured only
   * when the element has a CSS `transform`. `rect` is the rotated element's
   * axis-aligned bounding box, so it is larger than the element; `box` is the
   * true size used for rotated nodes.
   */
  box?: {
    w: number;
    h: number;
  };
  style: Record<string, string>;
  /**
   * Uniform scale between this node's `style` lengths and its measured `rect`,
   * accumulated from its own and its ancestors' CSS `transform` (a design mock
   * shrunk into a card with `transform: scale(0.4)`). Rects are measured after
   * those transforms while computed lengths stay authored, so the importer
   * multiplies the style lengths by this factor. Omitted when 1.
   */
  styleScale?: number;
  dataset?: Record<string, string>;
  htmlId?: string;
  href?: string;
  /**
   * An `<input>` element's `type` attribute (lowercased; defaults to `"text"`
   * when omitted). Used so empty checkboxes/radios/etc. aren't imported as
   * text-field frames.
   */
  inputType?: string;
  text?: string;
  isTextLeaf?: boolean;
  /**
   * Tight bounds of a text leaf's rendered text (union of its line boxes,
   * measured with a Range). Distinguishes a single line centered in a tall box
   * from soft-wrapped lines that fill it — `rect` alone can't tell them apart.
   */
  textRect?: DomRect;
  imageSrc?: string;
  svgSource?: string;
  /**
   * `mask-image` URL of an icon painted via mask + `background-color`. The
   * capture host fetches it; when it's an SVG the markup goes to `svgSource`
   * and the importer vectorizes it recolored to the element's background
   * (dropping the `captureRect` screenshot fallback).
   */
  maskSrc?: string;
  /**
   * Element should be reproduced as a single image — canvas/video/etc. No
   * capture is available, so the importer emits a placeholder frame.
   */
  rasterize?: boolean;
  /**
   * `src` of a cross-origin `<iframe>` embed. The capture host may resolve a
   * poster thumbnail into `imageSrc`; otherwise `rasterize` applies.
   * Iframes are not compositor-screenshotted — stacked overlays (sticky
   * headers, hero text) would paint into the capture. Same-origin iframes are
   * crawled instead: their document is the node's child subtree.
   */
  embedSrc?: string;
  /**
   * Page-coordinate region (CSS px) of an element whose pixels couldn't be
   * captured in the page (video without a grabbable frame, tainted canvas,
   * object, embed). The capture host may screenshot this region and set
   * `imageSrc`; otherwise `rasterize` applies.
   */
  captureRect?: DomRect;
  /**
   * Scroll offset of a scrolled clipping container (`overflow` ≠ visible with
   * `scrollTop`/`scrollLeft` > 0). Its children's rects are shifted by this
   * offset relative to its own box, so the importer positions them absolutely
   * instead of reconstructing a flow layout from the geometry.
   */
  scroll?: {
    x: number;
    y: number;
  };
  /**
   * When `false`, the element is in the DOM tree with a measurable box but not
   * shown (e.g. content inside a closed `<details>`). The importer keeps the
   * node and sets Pencil `enabled: false` so it appears hidden in the layer
   * list. Omitted/`true` means visible.
   */
  enabled?: boolean;
  children: DomSnapshotNode[];
}
/**
 * A captured `@font-face` rule. `src` is the raw CSS `src` value with relative
 * `url(...)`s resolved to absolute (data: URIs are left inline). Weight/style
 * are raw CSS strings (e.g. `"700"`, `"100 900"`, `"italic"`).
 */
export interface CapturedFontFace {
  family: string;
  src: string;
  weight?: string;
  style?: string;
}
export interface DomSnapshot {
  url: string;
  viewport: {
    w: number;
    h: number;
  };
  documentHeight?: number;
  dpr: number;
  root: DomSnapshotNode;
  /**
   * Effective page canvas color for whole-page imports (not element picks).
   * Resolved as body → html → CSS `Canvas` system color, because both
   * `<body>` and `<html>` often compute to transparent while the browser
   * still paints a solid viewport background.
   */
  pageBackground?: string;
  /** Captured `@font-face` rules. */
  fontFaces?: CapturedFontFace[];
  truncated?: boolean;
}
//#endregion
//#region src/browser-import/clipboard.d.ts
export declare const BROWSER_IMPORT_CLIPBOARD_VERSION = 1;
export declare const BROWSER_IMPORT_CLIPBOARD_MIME_TYPE = "web application/vnd.pen.dev.browser-import+json";
export interface BrowserImportClipboardAsset {
  base64: string;
  contentType: string;
  name?: string;
  url: string;
}
export interface BrowserImportClipboardAssets {
  fonts: BrowserImportRemoteAssetSuccess[];
  images: BrowserImportRemoteAssetSuccess[];
}
export interface ParsedBrowserImportClipboardData extends BrowserImportClipboardAssets {
  snapshot: DomSnapshot;
}
export interface BrowserImportClipboardData {
  fonts: BrowserImportClipboardAsset[];
  images: BrowserImportClipboardAsset[];
  snapshot: DomSnapshot;
  version: typeof BROWSER_IMPORT_CLIPBOARD_VERSION;
}
export declare function isDomSnapshotNode(value: unknown): value is DomSnapshotNode;
export declare function isDomSnapshot(value: unknown): value is DomSnapshot;
export declare function serializeBrowserImportClipboardData(snapshot: DomSnapshot, assets?: BrowserImportClipboardAssets): string;
export declare function parseBrowserImportClipboardData(text: string): ParsedBrowserImportClipboardData;
//#endregion
//#region src/browser-import/css-background-sprite.d.ts
export interface Size {
  width: number;
  height: number;
}
export interface Bounds {
  x: number;
  y: number;
  width: number;
  height: number;
}
/**
 * Returns the intrinsic-pixel crop of `intrinsic` that the element paints,
 * or `undefined` when the background isn't a clipped sprite (the whole
 * image fits in the box, or size/position don't clip).
 */
export declare function cssBackgroundBounds(box: Size, style: {
  backgroundImage?: string;
  backgroundSize?: string;
  backgroundPosition?: string;
}, intrinsic: Size): Bounds | undefined;
interface BackgroundLayerStyle {
  backgroundSize?: string;
  backgroundPosition?: string;
  backgroundRepeat?: string;
}
/** Pick size/position/repeat for the first URL background layer. */
export declare function backgroundUrlLayerStyle(style: {
  backgroundImage?: string;
} & BackgroundLayerStyle): BackgroundLayerStyle;
/** Split a computed background value on spaces outside parentheses. */
export declare function splitCssBackgroundTokens(value: string): string[];
/**
 * Resolve one computed `background-position` token to px. `free` is the box
 * size minus the image size on that axis, which percentages resolve against.
 * Handles the `calc(50% + 2px)` form computed styles keep for mixed units.
 */
export declare function resolveCssPositionToken(token: string, free: number): number | undefined;
//#endregion
//#region src/browser-import/css-filter.d.ts
export declare const CSS_COLOR_FILTER_NAMES: Set<string>;
export interface CssFilterFunction {
  name: string;
  args: string;
  raw: string;
}
/** Parse top-level CSS filter functions, including nested argument functions. */
export declare function parseCssFilterFunctions(filter: string | undefined): CssFilterFunction[];
export declare function cssColorFilterFragment(filter: string | undefined): string | undefined;
//#endregion
//#region src/browser-import/handoff.d.ts
export declare const BROWSER_IMPORT_CHUNK_LENGTH: number;
export declare const BROWSER_IMPORT_MAX_LENGTH: number;
export declare const BROWSER_IMPORT_TIMEOUT_MS = 30000;
export interface BrowserImportPort {
  name: string;
  postMessage(message: unknown): void;
  disconnect(): void;
  onMessage: {
    addListener(listener: (message: unknown) => void): void;
    removeListener(listener: (message: unknown) => void): void;
  };
  onDisconnect: {
    addListener(listener: () => void): void;
    removeListener(listener: () => void): void;
  };
}
export declare function receiveBrowserImport(port: BrowserImportPort, importPayload: (serialized: string) => Promise<boolean>, onFinished: (success: boolean) => void): () => void;
//#endregion
//#region src/browser-import/svg-sprite-crop.d.ts
/**
 * Extract the nested SVG tile that best overlaps a sprite crop.
 * Returns `undefined` for flat atlases so callers can raster-crop them.
 */
export declare function cropSvgSpriteMarkup(markup: string, crop: Bounds): string | undefined;
/** Intrinsic size from the root `<svg>` width/height or viewBox. */
export declare function svgRootIntrinsicSize(markup: string): {
  width: number;
  height: number;
} | undefined;
/**
 * Rewrite the `href` of every `<image>` in SVG markup. `resolve` gets the
 * decoded URL and returns its replacement, or undefined to keep it.
 */
export declare function rewriteSvgImageHrefs(markup: string, resolve: (url: string) => string | undefined): string;
/** The decoded `href` of every `<image>` in SVG markup. */
export declare function svgImageHrefs(markup: string): string[];
//#endregion
//#region src/browser-previews.d.ts
export declare function browserPreviewURI(nodePath: string): string;
export declare function browserPreviewNodePath(uriString: string): string | undefined;
//#endregion
//#region src/bundled-documents.d.ts
export declare const BUNDLED_URI_SCHEME = "pencil:";
export declare const NEW_DOCUMENT_FILE_NAME = "untitled.pen";
export declare enum BundledDocumentCategory {
  ComponentKit = 0,
  DesignSystem = 1
}
export interface BundledDocument {
  fileName: string;
  title: string;
  category: BundledDocumentCategory;
  thumbnail: string;
}
export declare const BUNDLED_DOCUMENTS: BundledDocument[];
export declare function isBundledDocumentURI(uri: string): boolean;
export declare function bundledDocumentFileName(uri: string): string | undefined;
/**
 * The file name of a library that ships with pen.dev, like `lunaris.lib.pen`
 * for `pencil:lunaris.lib.pen`. A document links to it instead of holding a
 * copy, and a host's `read-file` reads it from the libraries it ships
 * (`lib/pencil-editor/data`).
 */
export declare function bundledLibraryFileName(uri: string): string | undefined;
export declare function findBundledDocument(fileName: string): BundledDocument | undefined;
export declare function templateFileName(templateName: string): string | undefined;
//#endregion
//#region src/chat-attachments.d.ts
export declare const MAX_ATTACHMENT_BYTES: number;
export declare const MAX_COPIED_ATTACHMENT_BYTES: number;
export declare const MAX_IMAGE_ATTACHMENT_BASE64_BYTES: number;
export declare class AttachmentError extends Error {
  constructor(message: string);
}
export type ImageFileAttachment = Extract<FileAttachment, {
  type: "image";
}>;
export type AttachmentImageMime = Base64ImageSource["media_type"];
export type CreateImageAttachment = (name: string, bytes: Uint8Array<ArrayBuffer>, mime: AttachmentImageMime) => Promise<ImageFileAttachment>;
export declare function createInlineAttachment(name: string, bytes: Uint8Array<ArrayBuffer>, createImage: CreateImageAttachment): Promise<FileAttachment | undefined>;
export declare function noPathAttachmentError(name: string): AttachmentError;
export declare function tooLargeToCopyError(name: string): AttachmentError;
export declare function undecodableImageError(name: string): AttachmentError;
export declare function checkResizedImageSize(name: string, byteLength: number): void;
export declare function isAgentImageMime(mime: string): mime is AttachmentImageMime;
export declare function imageAttachmentFitsAsIs(width: number, height: number, byteLength: number): boolean;
export declare function fitImageAttachmentSize(width: number, height: number): {
  width: number;
  height: number;
};
export declare function resizedImageMime(mime: AttachmentImageMime): "image/png" | "image/jpeg" | "image/webp";
export declare function isText(bytes: Uint8Array): boolean;
//#endregion
//#region src/client-types.d.ts
export type ClientType = "desktop" | "extension" | "cli" | "web";
export type DeviceLoginMethod = "otp" | "password" | "migrate";
export type DeviceLoginStatus = "user_with_password" | "user_no_password" | "migrated_new";
/** Options for native web sign-in (URLs come from the editor build env). */
export interface SignInViaWebOptions {
  apiBaseUrl: string;
  webBaseUrl: string;
  /**
   * Defaults to loopback when the host supports it; otherwise device_code.
   * `oob` is for CLI: browser shows a code to paste (no loopback, no poll).
   */
  mode?: "loopback" | "device_code" | "oob";
  /** Sign in with another account than the one prepareSignInViaWeb found. */
  switchAccount?: boolean;
}
/** The pen.dev account a host would sign in with, for "Continue as …". */
export interface SignInViaWebAccount {
  email: string;
}
/** Progress events while web sign-in is waiting on the user. */
export type SignInViaWebProgress = {
  mode: "device_code";
  userCode: string;
  verificationUri: string;
  verificationUriComplete: string;
  expiresIn: number;
} | {
  mode: "oob";
  verificationUri: string;
  verificationUriComplete: string;
};
export interface AgentWorkspace {
  folder?: string;
  chosen: boolean;
  cwd?: string;
  key: string;
}
export interface NewChatWorkspace {
  folder?: string;
}
export interface DocumentInitParams {
  documentState?: DocumentState;
  theme: "light" | "dark";
  connectedAgents: string[];
  browserUrl?: string;
  hostVersion: string;
  agentWorkspace: AgentWorkspace;
  /**
   * Open the document read-only whatever its URI: someone else edits this
   * cloud document.
   */
  readonly?: boolean;
}
export interface OpenDocumentInitParams extends DocumentInitParams {
  documentState: DocumentState;
}
export declare enum DocumentSource {
  File = 0,
  RecoveredBackup = 1
}
export declare enum DocumentSaveResult {
  Saved = 0,
  NothingToSave = 1,
  Cancelled = 2,
  DiskFull = 3,
  NotPermitted = 4,
  ReadOnlyDisk = 5,
  FolderMissing = 6,
  FileInUse = 7,
  DocumentUnreadable = 8,
  WriteFailed = 9
}
export declare enum DocumentKind {
  File = 0,
  Managed = 1,
  Bundled = 2
}
export declare enum AttachDocumentKind {
  New = 0,
  Existing = 1
}
export declare enum CanvasLocation {
  Local = 0,
  Cloud = 1
}
export type AttachDocumentRequest = {
  kind: AttachDocumentKind.New;
  fileName?: string;
  location?: CanvasLocation;
} | {
  kind: AttachDocumentKind.Existing;
  uri: string;
};
export declare enum WorkspaceFolderChangeKind {
  Clear = 0,
  Recent = 1,
  Choose = 2
}
export type WorkspaceFolderChange = {
  kind: WorkspaceFolderChangeKind.Choose;
} | {
  kind: WorkspaceFolderChangeKind.Recent;
  path: string;
} | {
  kind: WorkspaceFolderChangeKind.Clear;
};
export declare enum GitRefKind {
  Branch = 0,
  RemoteBranch = 1,
  Tag = 2
}
export interface GitRef {
  kind: GitRefKind;
  name: string;
  current?: boolean;
  isDefault?: boolean;
}
export interface GitHead {
  name: string;
  detached: boolean;
}
export interface GitRefSearchRequest {
  query: string;
  cursor: number;
  refresh: boolean;
}
export interface GitRefSearchResult {
  refs: GitRef[];
  totalCount: number;
  newBranchName?: string;
}
export interface GitSwitchResult {
  head?: GitHead;
  error?: string;
}
export interface DocumentState {
  fileURI: string;
  isDirty: boolean;
  kind: DocumentKind;
  source: DocumentSource;
}
export interface DocumentContent {
  content: string;
  source: DocumentSource;
}
export declare enum DocumentContentKind {
  Text = 0,
  URL = 1
}
export interface LoadDocumentContent {
  content: {
    kind: DocumentContentKind.Text;
    text: string;
  } | {
    kind: DocumentContentKind.URL;
    url: string;
  };
  source: DocumentSource;
  state?: DocumentState;
}
export interface PenSkill {
  name: string;
  path: string;
  description: string;
  custom: boolean;
  author?: string;
  location?: string;
}
export type PenSkillWithContent = PenSkill & {
  content: string;
};
export interface ToolResponse {
  success: boolean;
  result?: {
    message: string;
    images?: {
      image: string;
      mimeType: string;
      nodeId?: string;
    }[];
  };
  error: string;
}
export declare const AGENT_CURSOR_SIZES: readonly ["hidden", "small", "medium", "large"];
export type AgentCursorSize = (typeof AGENT_CURSOR_SIZES)[number];
export interface AgentCursorParams {
  color: [number, number, number];
  label: string;
  detail?: string;
  size: AgentCursorSize;
}
//#endregion
//#region src/chat-sessions.d.ts
export type AgentProfile = {
  name: string;
  color: [number, number, number];
  modelID?: string;
};
export interface ToolUseInfo {
  name: string;
  input: any;
  output?: any;
  toolUseId?: string;
  isError?: boolean;
}
export interface PermissionRequestInfo {
  toolName: string;
  input: Record<string, unknown>;
}
export interface OmittedFileAttachment {
  type: "omitted";
  name: string;
  originalType: FileAttachment["type"];
  hidden?: boolean;
  estimatedTokens: number;
  storedFile?: ChatStoredFile;
}
export interface ChatStoredFile {
  request: ChatMessageDataRequest;
  mime: string;
}
export type ChatSessionFile = FileAttachment | OmittedFileAttachment;
export declare enum ChatMessageUnavailable {
  TooLarge = 0,
  Unreadable = 1
}
export interface ChatMessageFeedback extends PenFeedbackTarget {
  rating?: PenFeedbackRating;
  comment?: string;
  annotationIds?: string[];
}
export interface ChatSessionMessage {
  id: string;
  role: "user" | "assistant" | "system" | "tool";
  text: string;
  thinking?: boolean;
  thinkingDurationMs?: number;
  createdAt: number;
  toolUse?: ToolUseInfo;
  permissionRequest?: PermissionRequestInfo;
  files?: ChatSessionFile[];
  agentError?: string;
  /** When set, the UI shows this instead of `text` for user messages. */
  displayText?: string;
  stopped?: boolean;
  usage?: AgentSessionUsage;
  /** On a run's usage message when the run's model can be rated. */
  feedback?: ChatMessageFeedback;
  unavailable?: ChatMessageUnavailable;
}
export interface ChatSessionConversation {
  id: string;
  title: string;
  hasCustomTitle?: boolean;
  profile: AgentProfile;
  sessionId?: string;
  messages: ChatSessionMessage[];
  isRunning: false;
  lastUpdatedAt: number;
  parentConversationId?: string;
  modelID?: string;
  pendingModelID?: string;
  tempFilePaths?: string[];
}
export interface ChatSession {
  version: 1;
  updatedAt: number;
  conversation: ChatSessionConversation;
  bindings?: Record<string, unknown>;
}
export type ChatConversationData = Omit<ChatSessionConversation, "id" | "title" | "parentConversationId" | "messages">;
export interface ChatConversationUsage {
  inputTokens: number;
  outputTokens: number;
  cacheReadInputTokens: number;
  cacheCreationInputTokens: number;
  modelRequests: number;
  totalCostUsd: number;
  injectedContext: number;
  skillDocs?: number;
  contextTokens?: number;
  contextWindow?: number;
}
export interface ChatConversationRecord {
  id: string;
  title: string;
  parentConversationId?: string;
  updatedAt: number;
  startingFile?: string;
  data: ChatConversationData;
  messageCount: number;
  nextSeq: number;
}
export interface ChatConversationDetails extends ChatConversationRecord {
  usage: ChatConversationUsage;
  bindings?: string;
}
export declare function createConversationUsage(): ChatConversationUsage;
export declare function addConversationUsage(total: ChatConversationUsage, usage: AgentSessionUsage): void;
export interface ChatStoredMessage {
  seq: number;
  json: string;
}
export interface ChatPage<T> {
  items: T[];
  nextCursor?: string;
}
export interface ChatConversationsRequest {
  cursor?: string;
}
export interface ChatMessagesRequest {
  conversationId: string;
  cursor?: string;
}
export interface ChatConversationRequest {
  conversationId: string;
}
export interface ChatRenameRequest {
  conversationId: string;
  title: string;
}
export declare const CHAT_TITLE_MAX_LENGTH = 100;
export declare function normalizeChatTitle(title: string): string;
export declare enum ChatMessageDataKind {
  ToolOutputImage = 0,
  File = 1
}
export interface ChatMessageDataRequest {
  conversationId: string;
  seq: number;
  kind: ChatMessageDataKind;
  index: number;
}
export interface ChatConversationChanges {
  conversation: Omit<ChatConversationRecord, "messageCount" | "nextSeq">;
  upsert: ChatStoredMessage[];
  remove: number[];
  bindings?: string;
  startingFile?: string;
}
export interface ChatOpenRequest {
  conversationId?: string;
  fileURI?: string;
  workspace?: NewChatWorkspace;
}
export interface ChatSessionStore {
  listConversations(request: ChatConversationsRequest): Promise<ChatPage<ChatConversationRecord>>;
  listMessages(request: ChatMessagesRequest): Promise<ChatPage<ChatStoredMessage>>;
  getConversation(request: ChatConversationRequest): Promise<ChatConversationDetails | undefined>;
  getMessageData(request: ChatMessageDataRequest): Promise<string | undefined>;
  saveChanges(changes: ChatConversationChanges): Promise<void>;
  deleteConversation(request: ChatConversationRequest): Promise<void>;
}
export declare function handleChatSessions(ipc: IPCHost, store: ChatSessionStore, options?: {
  startingFile?: () => string | undefined;
  activeConversationId?: () => string | undefined;
  onSaved?: (conversation: ChatConversationChanges["conversation"]) => void;
}): void;
export interface ChatImageData {
  data: string;
  chatImage?: ChatMessageDataRequest;
}
export declare function estimateChatSessionFileTokens(file: ChatSessionFile): number;
export declare function omitChatSessionFile(file: ChatSessionFile, request: ChatMessageDataRequest): OmittedFileAttachment;
export declare const MAX_LOADED_MESSAGE_CHARS: number;
export declare const MAX_PAGE_MESSAGES = 200;
export declare const MAX_PAGE_CHARS: number;
export declare function unavailableChatMessage(seq: number, reason: ChatMessageUnavailable): ChatSessionMessage;
export declare function prepareStoredMessage(message: ChatSessionMessage, conversationId: string, seq: number): boolean;
export declare function restoreStoredData(message: ChatSessionMessage, stored: ChatSessionMessage | undefined): void;
export declare function hasStoredDataReferences(json: string): boolean;
export declare function readStoredMessageData(message: ChatSessionMessage | undefined, request: ChatMessageDataRequest): string | undefined;
export declare function collectToolOutputImages(output: unknown): ChatImageData[];
//#endregion
//#region src/cloud-copy.d.ts
export declare enum CloudCopyStatus {
  Confirming = 0,
  Running = 1,
  Done = 2,
  Failed = 3,
  Dismissed = 4
}
/** Whether a copy with this status is still under way. */
export declare function isCloudCopyActive(status: CloudCopyStatus): boolean;
/**
 * Whether a document can be turned into a cloud file: a local `.pen` that is
 * neither a library nor one of pen.dev's own.
 */
export declare function canCopyToCloud(uri: string, kind: DocumentKind): boolean;
export declare enum CloudCopyFailure {
  Save = 0,
  Read = 1,
  Prepare = 2,
  TooManyFiles = 3,
  Upload = 4
}
export interface CloudCopyState {
  id: string;
  sourceURI: string;
  name: string;
  status: CloudCopyStatus;
  cause?: CloudCopyFailure;
  canRetry?: boolean;
  skippedFiles?: number;
}
export interface CloudCopyList {
  revision: number;
  jobs: CloudCopyState[];
}
export interface CloudCopyChange {
  revision: number;
  job: CloudCopyState;
}
//#endregion
//#region src/cloud-document-types.d.ts
/**
 * Wire types of the cloud document API, as the client reads and writes them.
 * `@ha/api` cannot be imported here, so its Zod contracts assert that they
 * match these.
 */
export type CloudDocumentInfo = {
  shareId: string;
  fileName: string;
  /** Head version. 0 means the document has no files yet. */
  version: number;
};
export type CloudDocumentCapabilities = {
  view: true;
  comment: boolean;
  download: boolean;
  edit: boolean;
  /** Signing in with a pen.dev account that has an edit grant would allow edit. */
  editAuthRequired: boolean;
};
export type CloudDocumentDetails = CloudDocumentInfo & {
  /** The caller created the document; only the owner changes who has access. */
  isOwner: boolean;
  capabilities: CloudDocumentCapabilities;
  /** The newest version with a preview image. Absent when none has one. */
  previewVersion?: number;
};
export type CloudDocumentPreviewRequest = {
  version: number;
  sha256: string;
};
export type CloudDocumentPreviewResponse = {
  version: number;
};
export type CloudDocumentPreviewState = {
  enabled: boolean;
  stale: boolean;
};
export type CloudDocumentCommentsState = {
  canComment: boolean;
  canManage: boolean;
};
export type CloudDocumentSetPreviewRequest = {
  bytes: ArrayBuffer;
  contentType: string;
};
export type CloudDocumentCreateRequest = {
  name?: string;
  workspaceId?: string;
  pending?: true;
};
export type CloudDocumentListScope = "workspace" | "shared" | "dashboard" | "recent";
export declare const CLOUD_DOCUMENT_MAX_BLOB_SIZE: number;
export declare const SHARE_MAX_FILES = 500;
export declare const CLOUD_DOCUMENT_RECENTS_LIMIT = 200;
export type CloudDocumentListRequest = {
  /** `recent` lists the account's own opens across all workspaces. */
  scope: CloudDocumentListScope;
  /**
   * For `workspace` or `dashboard`. Omitted, the workspace new documents go
   * to by default.
   */
  workspaceId?: string;
};
export type CloudDocumentListItem = {
  shareId: string;
  fileName: string;
  workspaceId: string;
  workspaceName?: string;
  organizationId?: string;
  organizationName?: string;
  ownerName?: string;
  isOwner: boolean;
  canEdit: boolean;
  createdAt: string;
  /** When the last version was written, or `createdAt` for an empty document. */
  updatedAt: string;
  lastOpenedAt?: string;
  previewUrl?: string;
};
export type RemoveCloudDocumentRecentsRequest = {
  shareIds: string[];
} | {
  all: true;
};
export type CloudDocumentList = {
  workspaceId?: string;
  items: CloudDocumentListItem[];
};
export type CloudDocumentRenameRequest = {
  name: string;
};
export type CloudDocumentRenameResponse = {
  shareId: string;
  fileName: string;
};
export type CloudDocumentBlobInfo = {
  sha256: string;
  size: number;
  contentType: string;
};
export type CloudDocumentUploadsRequest = {
  files: CloudDocumentBlobInfo[];
};
export type CloudDocumentUploadsResponse = {
  uploads: {
    sha256: string;
    signedUploadUrl: string;
    headers: Record<string, string>;
  }[];
};
export type CloudDocumentChange = {
  path: string;
  /** null deletes the path. */
  sha256: string | null;
};
export type CloudDocumentCommitRequest = {
  baseVersion: number;
  changes: CloudDocumentChange[];
  /** The window committing; refused unless it holds the edit lock. */
  editSessionId?: string;
  editToken?: number;
};
export type CloudDocumentCommitResponse = {
  version: number;
};
/** Every file of an imported document, uploaded beforehand. */
export type CloudDocumentImportRequest = {
  files: {
    path: string;
    sha256: string;
  }[];
};
export type CloudDocumentImportResponse = {
  version: number;
};
export type CloudDocumentStaleBase = {
  code: "STALE_BASE";
  version: number;
};
export type CloudDocumentEditLocked = {
  code: "EDIT_LOCKED";
};
export type CloudDocumentEditLockRequest = {
  /** Identifies one window; reloading it keeps the id. */
  sessionId: string;
  /** Take the lock from its holder: the owner may, and so may the holder elsewhere. */
  takeOver?: boolean;
};
/**
 * Body of `POST /api/cloud-docs/<id>/sync`, the one request a window repeats
 * while a document is open.
 */
export type CloudDocumentSyncRequest = {
  since: number;
  sessionId?: string;
  /**
   * The window holds the lock under this token: the request is its
   * heartbeat. Never claims the lock.
   */
  token?: number;
};
export type CloudDocumentSync = CloudDocumentChanges & {
  lock?: CloudDocumentEditLockStatus;
};
export type CloudDocumentEditLockStatus = {
  held: boolean;
  /**
   * The fencing token this window holds the lock under, when it does. Commits
   * and heartbeats send it; once the lock moves on, it never works again.
   */
  token?: number;
  version?: number;
  holder?: {
    name: string;
    /** The caller themselves, in another window. */
    sameUser: boolean;
    idle: boolean;
  };
  /** Nobody edits, or the holder stopped: claiming the lock now succeeds. */
  claimable: boolean;
  canTakeOver: boolean;
};
export type CloudDocumentEditLockState = CloudDocumentEditLockStatus & {
  canEdit: boolean;
  /** This window lost the lock with changes it may not have saved. */
  lost: boolean;
  /**
   * This window's last claim failed (offline, or refused), so it stays
   * read-only though nobody may be editing.
   */
  claimFailed: boolean;
};
export type CloudDocumentClaimEditLockRequest = {
  takeOver: boolean;
};
export type CloudDocumentMissingBlobs = {
  code: "MISSING_BLOBS";
  sha256: string[];
};
export type CloudDocumentChanges = {
  version: number;
  paths: string[];
};
export type CloudDocumentFileUrl = {
  url: string;
};
//#endregion
//#region src/cloud-document-client.d.ts
type Fetch = typeof fetch;
export type CloudDocumentClientOptions = {
  origin: string;
  shareId: string;
  getAuthToken: () => string | undefined;
  compressPen: (bytes: Uint8Array) => Promise<Uint8Array>;
  decompressPen: (bytes: Uint8Array) => Promise<Uint8Array>;
  fetch?: Fetch;
  /**
   * Credentials for API requests. A browser on another origin sends
   * `include`, so a share-viewer identity cookie can authorize a viewer.
   */
  credentials?: RequestCredentials;
  /**
   * Names this window for the edit lock. Commits carry it, and the server
   * refuses them while another window holds the lock.
   */
  editSessionId?: string;
};
export type CloudDocumentSyncResult = {
  /**
   * Paths written elsewhere, now part of `head`. Left out when nothing
   * changed, and while a commit runs: the next sync brings them.
   */
  changes?: CloudDocumentChanges;
  /**
   * Who edits, for a client naming its window. Left out when a claim or a
   * release changed this window's token while the request was out.
   */
  lock?: CloudDocumentEditLockStatus;
};
type CloudDocumentClientEvents = {
  /**
   * A commit was refused: this window doesn't hold the edit lock under its
   * token anymore, or the head moved under it.
   */
  "edit-locked": () => void;
  /**
   * Paths someone else changed, found while catching up before a commit and
   * not overwritten by it. The next sync won't report them.
   */
  "remote-changes": (paths: string[]) => void;
  deleted: () => void;
};
export declare class CloudDocumentHttpError extends Error {
  readonly status: number;
  readonly body: unknown;
  constructor(status: number, message: string, body?: unknown);
}
export declare function createCloudDocument(options: {
  origin: string;
  getAuthToken: () => string | undefined;
  request?: CloudDocumentCreateRequest;
  fetch?: Fetch;
}): Promise<CloudDocumentInfo>;
export declare function listCloudDocuments(options: {
  origin: string;
  getAuthToken: () => string | undefined;
  request: CloudDocumentListRequest;
  fetch?: Fetch;
}): Promise<CloudDocumentList>;
export declare function removeCloudDocumentRecents(options: {
  origin: string;
  getAuthToken: () => string | undefined;
  request: RemoveCloudDocumentRecentsRequest;
  fetch?: Fetch;
}): Promise<void>;
export declare function renameCloudDocument(options: {
  origin: string;
  shareId: string;
  getAuthToken: () => string | undefined;
  request: CloudDocumentRenameRequest;
  fetch?: Fetch;
}): Promise<CloudDocumentRenameResponse>;
export declare function deleteCloudDocument(options: {
  origin: string;
  shareId: string;
  getAuthToken: () => string | undefined;
  fetch?: Fetch;
}): Promise<void>;
/**
 * Reads and writes one cloud document. Asset changes are staged in memory
 * and go up with the next commit. Commits run one at a time.
 */
export declare class CloudDocumentClient extends EventEmitter$1<CloudDocumentClientEvents> {
  readonly shareId: string;
  readonly editSessionId?: string;
  private editToken?;
  private readonly origin;
  private readonly getAuthToken;
  private readonly compressPen;
  private readonly decompressPen;
  private readonly doFetch;
  private readonly credentials?;
  private readonly commitQueue;
  private readonly staged;
  /** sha256 of each path's bytes (uncompressed for `.pen`) as last read or committed. */
  private readonly knownHashes;
  private commitsInFlight;
  private headVersion;
  private openedReport?;
  constructor(options: CloudDocumentClientOptions);
  get head(): number;
  get isCommitting(): boolean;
  load(): Promise<CloudDocumentDetails>;
  reportOpened(onSettled?: () => void): Promise<void>;
  private sendOpenedReport;
  read(path: string): Promise<Uint8Array | undefined>;
  has(path: string): Promise<boolean>;
  /** Holds an asset change until the next commit. `null` deletes the path. */
  stage(path: string, bytes: Uint8Array | null): void;
  isStaged(path: string): boolean;
  /**
   * Uploads what changed since the last commit and writes a new version.
   * Returns the head afterwards. Only the window holding the edit lock
   * commits; a refusal emits `edit-locked`.
   */
  commit(penContent?: string): Promise<number>;
  /**
   * Stores `bytes` as the preview image of the head version. Runs after the
   * commits already queued, so it pictures what they wrote. Does nothing
   * before the first commit.
   */
  setPreview(bytes: Uint8Array, contentType?: string): Promise<void>;
  /**
   * Uploads files of an import without writing a version, and answers what
   * `finishImport` names them by. The document goes up compressed, as a
   * commit sends it.
   */
  uploadImportFiles(files: {
    path: string;
    bytes: Uint8Array;
  }[]): Promise<CloudDocumentImportRequest["files"]>;
  /**
   * Finishes an import: the server writes the uploaded files as version 1
   * and shows the document. Asked again after a lost answer, it answers the
   * document's head.
   */
  finishImport(files: CloudDocumentImportRequest["files"]): Promise<number>;
  discardStaged(): void;
  get holdsEditLock(): boolean;
  /**
   * Claims the edit lock for this window under a new token. `takeOver` takes
   * it from a holder who is still editing; only the owner, and the holder in
   * another window, may.
   */
  claimEditLock(takeOver?: boolean): Promise<CloudDocumentEditLockStatus>;
  /**
   * Gives this window's edit lock up, and its token with it. `keepalive`
   * lets the request finish while a page unloads.
   */
  releaseEditLock(options?: {
    keepalive?: boolean;
  }): Promise<void>;
  /**
   * The one request an open window repeats: what changed after `head`,
   * moving `head` along, and, for a client naming its window, who holds the
   * edit lock. Holding it, this is the heartbeat that keeps it; it never
   * claims the lock.
   */
  sync(): Promise<CloudDocumentSyncResult>;
  private requestSync;
  private commitNow;
  /**
   * Moves the head to the latest version before writing on top of it. Paths
   * changed there that this commit doesn't overwrite are reported, since
   * the next sync starts after them.
   */
  private catchUp;
  private adoptRemoteChanges;
  private prepareChanges;
  private uploadPreview;
  private uploadBlobs;
  private uploadBlobList;
  private markCommitted;
  private signedUrl;
  private requireEditSessionId;
  private request;
}
//#endregion
//#region src/cloud-document-edit-lock.d.ts
export type CloudDocumentEditLockOptions = {
  client: CloudDocumentClient;
  logger: ILogger;
};
type CloudDocumentEditLockEvents = {
  change: (status: CloudDocumentEditLockStatus) => void;
  lost: () => void;
  /**
   * Nobody holds the lock: this window takes it without asking, as it does
   * when the document opens. Sent with every answer that says so, so a claim
   * that failed is tried again.
   */
  free: () => void;
};
/**
 * One window's side of a cloud document's edit lock: who holds it, as this
 * window last heard. The window's `CloudDocumentWatcher` keeps it current;
 * its sync is the heartbeat while the window holds the lock. Losing the
 * lock is final for that token: only an explicit `claim` gets it back.
 */
export declare class CloudDocumentEditLock extends EventEmitter$1<CloudDocumentEditLockEvents> {
  private readonly client;
  private readonly logger;
  private current;
  private failed;
  private readonly handleEditLocked;
  constructor(options: CloudDocumentEditLockOptions);
  get status(): CloudDocumentEditLockStatus;
  get held(): boolean;
  /** The last claim failed; the next successful one clears it. */
  get claimFailed(): boolean;
  /**
   * Claims the lock for this window. `takeOver` takes it from a holder who is
   * still editing; only the owner, and the holder elsewhere, may.
   */
  claim(takeOver?: boolean): Promise<CloudDocumentEditLockStatus>;
  observe(status: CloudDocumentEditLockStatus): void;
  /**
   * Gives the lock up, so someone else can edit at once: the window is
   * closing. Giving the lock up isn't losing it, so nothing is reported
   * lost, now or when a later sync says this window doesn't hold it.
   */
  release(options?: {
    keepalive?: boolean;
  }): Promise<void>;
  /**
   * Stops following the client's commits, for a window that is going away: a
   * commit refused while it closes no longer reports a loss.
   */
  dispose(): void;
  /**
   * A commit was refused, so this window's token is no good. It gives the
   * lock up in case the server still lists it, and reports the loss; the
   * next sync says who holds it now.
   */
  private drop;
  private update;
}
//#endregion
//#region src/open-document.d.ts
export declare const AUTO_SAVE_THROTTLE_MS = 5000;
export declare enum AutoSaveTarget {
  DocumentFile = 0,
  BackupFile = 1,
  None = 2
}
export declare function autoSaveTargetFor(kind: DocumentKind, fileAutoSaveTarget: AutoSaveTarget): AutoSaveTarget;
export declare enum BackupOnClose {
  KeepBackup = 0,
  DiscardBackup = 1
}
export declare enum DocumentChangeState {
  Saved = 0,
  Serialized = 1,
  Unserialized = 2
}
export interface DependencyMove {
  assetFolderURI: string;
  sourceWorkspaceURI: string;
  targetWorkspaceURI: string;
}
export interface SerializeRequest {
  fileURI: string;
  userInitiated: boolean;
  newFileToken: boolean;
  dependencyMove?: DependencyMove;
}
export interface MovedDependency {
  fromURI: string;
  toURI: string;
}
export interface SerializedDocument {
  content: string;
  libraries: {
    fileURI: string;
    content: string;
  }[];
  movedDependencies: MovedDependency[];
}
export type SerializeDocument = (request: SerializeRequest) => Promise<SerializedDocument>;
export interface LoadedDocument {
  fileURI: string;
  kind: DocumentKind;
  source: DocumentSource;
  content: string;
}
export interface DocumentStorageRecord {
  filePath: string;
  content: string;
  updatedAt: number;
}
export interface DocumentStorage {
  load: () => Promise<DocumentStorageRecord>;
  write: (fileURI: string, content: string) => Promise<DocumentSaveResult>;
  writeBackup: (content: string) => Promise<DocumentSaveResult>;
  deleteBackup: () => Promise<void>;
  readAsset: (path: string) => Promise<Uint8Array | undefined>;
  writeAsset: (path: string, data: Uint8Array) => Promise<void>;
  hasAsset: (path: string) => Promise<boolean>;
}
type OpenDocumentEvents = {
  error: (err: unknown) => void;
  "state-changed": () => void;
  "auto-save-failed": (failure: DocumentSaveResult) => void;
};
export declare class OpenDocument extends EventEmitter$1<OpenDocumentEvents> {
  readonly kind: DocumentKind;
  source: DocumentSource;
  private readonly logger;
  private readonly storage;
  private readonly fileURI;
  private readonly serialize;
  private readonly serializeQueue;
  private readonly writeQueue;
  private readonly recoveredContent?;
  private revision;
  private snapshot;
  private autoSavedRevision;
  private savedRevision;
  private lifecycle;
  private throttleTimeout?;
  private saveCycle?;
  private fileAutoSaveTarget;
  constructor(logger: ILogger, storage: DocumentStorage, loaded: LoadedDocument, serialize: SerializeDocument, fileAutoSaveTarget: AutoSaveTarget);
  get autoSaveTarget(): AutoSaveTarget;
  setFileAutoSaveTarget(target: AutoSaveTarget): void;
  get content(): string;
  get displayName(): string;
  get changeState(): DocumentChangeState;
  get isDirty(): boolean;
  updateSnapshot(content: string): boolean;
  /**
   * Takes `content` as the saved document and forgets unsaved changes, which
   * can't be saved anymore: another window now edits the cloud document.
   */
  discardChanges(content: string): void;
  markChanged(): void;
  flush(): Promise<DocumentSaveResult>;
  writesSettled(): Promise<void>;
  writeLastSnapshot(): Promise<DocumentSaveResult>;
  saveTo(fileURI: string): Promise<DocumentSaveResult>;
  writeBackupSnapshot(): Promise<DocumentSaveResult>;
  writeLastSnapshotOrBackup(): Promise<DocumentSaveResult>;
  suspendSerialization(): void;
  resumeSerialization(): void;
  close(): Promise<void>;
  closeDiscardingChanges(backup: BackupOnClose): Promise<void>;
  private startAutoSaveIfIdle;
  private runSaveCycle;
  private serializeAndWrite;
  private takeSnapshot;
  private markSaved;
  private notifyStateChanged;
}
//#endregion
//#region src/cloud-document-storage.d.ts
export type CloudDocumentStorageOptions = {
  emptyContent: string;
  logger: ILogger;
  /**
   * Called after an asset is staged. The host marks the document changed so
   * an asset-only change still commits.
   */
  onAssetStaged?: () => void;
};
/**
 * `DocumentStorage` for a cloud document. `OpenDocument` drives it as it does
 * a managed file: every write is a commit, and assets are relative paths in
 * the document's folder.
 */
export declare class CloudDocumentStorage implements DocumentStorage {
  private readonly client;
  private readonly options;
  constructor(client: CloudDocumentClient, options: CloudDocumentStorageOptions);
  load(): Promise<DocumentStorageRecord>;
  write(_fileURI: string, content: string): Promise<DocumentSaveResult>;
  writeBackup(_content: string): Promise<DocumentSaveResult>;
  deleteBackup(): Promise<void>;
  readAsset(path: string): Promise<Uint8Array | undefined>;
  writeAsset(path: string, data: Uint8Array): Promise<void>;
  hasAsset(path: string): Promise<boolean>;
}
//#endregion
//#region src/cloud-document-uri.d.ts
/** Every cloud document stores its root `.pen` at this path. */
export declare const CLOUD_DOCUMENT_ROOT_PATH = "design.pen";
export declare const CLOUD_DOCUMENT_PATH_MAX_LENGTH = 1024;
/**
 * A path inside a cloud document: relative, `/`-separated, with no empty,
 * `.` or `..` segment, and no backslash or control character.
 */
export declare function isValidCloudDocumentPath(path: string): boolean;
export declare function isCloudDocumentId(value: string): boolean;
/**
 * The URI a cloud document opens under: `<origin>/d/<id>/<fileName>`. The file
 * name carries the document's name, so title bars and export names work as
 * they do for files. Nothing fetches this URI: the root is stored at
 * `design.pen`.
 */
export declare function cloudDocumentURI(origin: string, id: string, fileName: string): string;
/**
 * What stays of a cloud document's URI when the document is renamed:
 * `<origin>/d/<id>`. Undefined for any other URI.
 */
export declare function cloudDocumentIdentity(uri: string): string | undefined;
export type ParsedCloudDocumentURI = {
  id: string;
  fileName: string;
};
export declare function parseCloudDocumentURI(uri: string, origin: string): ParsedCloudDocumentURI | undefined;
/**
 * The path of `uri` relative to the folder of the cloud document at
 * `documentURI`, or undefined when `uri` is outside that folder.
 */
export declare function cloudDocumentPath(uri: string, documentURI: string): string | undefined;
export declare function cloudDocumentFileURI(documentURI: string, path: string): string;
/**
 * The link people open a cloud document with: the web editor's
 * `<editorOrigin>/d/<id>`.
 */
export declare function cloudDocumentPageURL(editorOrigin: string, id: string): string;
export declare function cloudDocumentIdFromLink(link: string): string | undefined;
//#endregion
//#region src/cloud-document-watcher.d.ts
/** How often a window that doesn't edit checks for changes. */
export declare const CLOUD_DOCUMENT_POLL_INTERVAL_MS = 5000;
/**
 * How often the window holding the edit lock checks in. Nobody else writes
 * then, so it's only the heartbeat; the server frees the lock after a
 * minute without one.
 */
export declare const CLOUD_DOCUMENT_HEARTBEAT_INTERVAL_MS = 20000;
export type CloudDocumentWatcherOptions = {
  client: CloudDocumentClient;
  logger: ILogger;
  /** Assets someone else changed. Paths staged locally are left out. */
  onAssetsChanged: (paths: string[]) => void;
  /**
   * Someone else changed `design.pen`. The host offers the content to the
   * open document, which refuses it while it has unsaved changes.
   */
  onDocumentChanged: (content: string) => void;
  /**
   * For someone who can edit: each check also says who holds the lock, and
   * keeps it while this window holds it.
   */
  editLock?: CloudDocumentEditLock;
  intervalMs?: number;
  heartbeatMs?: number;
};
/**
 * A window's one poller for a cloud document: versions written elsewhere,
 * and the edit lock, in one request. The holder checks in every 20 s, others
 * every 5 s, counted from when the last check started. A failed check is
 * tried again after 5 s, so the holder gets three tries in before the server
 * frees the lock a minute after its last heartbeat.
 */
export declare class CloudDocumentWatcher {
  private readonly options;
  private timer?;
  private running;
  private stopped;
  private paused;
  private polling?;
  private lastPollFailed;
  private readonly handleRemoteChanges;
  constructor(options: CloudDocumentWatcherOptions);
  /** Starts polling. Does nothing once stopped. */
  start(): void;
  /** Stops for good: the window is going away. */
  stop(): void;
  /**
   * Stops polling until `resume`, for a document nobody can see. Commits go
   * on, and so do the holder's heartbeats, or it would lose the lock.
   */
  pause(): void;
  /** Polls at once to catch up, then on the usual interval. */
  resume(): void;
  /** One poll, or the one already in flight. Nothing once stopped. */
  pollOnce(): Promise<void>;
  private get holdsLock();
  /** Plans the next check after the one that started at `startedAt`. */
  private schedule;
  private poll;
  /** Tells the host about paths someone else changed. */
  private report;
  private reportAssets;
}
/**
 * Keeps an edit lock this window just claimed while its document loads,
 * before the watcher of the tab that shows it starts: the same check-ins,
 * so a slow download doesn't outlast the server's one-minute lapse. There
 * is nothing to report meanwhile, since nobody else writes while this
 * window holds the lock. Returns what stops it, once the document is open.
 */
export declare function keepEditLockWhileLoading(options: {
  client: CloudDocumentClient;
  logger: ILogger;
  editLock: CloudDocumentEditLock | undefined;
}): () => void;
//#endregion
//#region src/consts.d.ts
/** Maximum duration a client can remain offline before forced sign-out. */
export declare const MAX_OFFLINE_MS: number;
/** How long the native app waits for browser-based sign-in to complete. */
export declare const WEB_AUTH_TIMEOUT_MS: number;
/** How long device-code (RFC 8628) sign-in may wait for browser confirmation. */
export declare const WEB_AUTH_DEVICE_CODE_TIMEOUT_MS: number;
/** Loopback OAuth callback path (RFC 8252); must match server redirect validation. */
export declare const DEVICE_AUTH_LOCAL_CALLBACK_PATH = "/callback";
/**
 * Sentinel redirect_uri for CLI out-of-band (paste-code) sign-in — not a real
 * browser URL. Historical OAuth URN: `urn:` = name not location;
 * `ietf:wg:oauth:2.0` = OAuth WG namespace; `oob` = deliver the auth code
 * out-of-band (show it on web for the user to paste) instead of redirecting
 * to a loopback callback.
 */
export declare const DEVICE_AUTH_OOB_REDIRECT_URI = "urn:ietf:wg:oauth:2.0:oob";
/** Max dimensions for agent chat image attachments (editor canvas resize + CLI). */
export declare const AGENT_IMAGE_ATTACHMENT_MAX_WIDTH = 1920;
export declare const AGENT_IMAGE_ATTACHMENT_MAX_HEIGHT = 1080;
/** Shared snapshot archive file extension. */
export declare const SHARE_EXTENSION = ".zip";
/** Allowed file extensions for workspace uploads / items. */
export declare const WORKSPACE_ALLOWED_EXTENSIONS: readonly [".md", ".png", ".jpg", ".jpeg", ".zip"];
export type WorkspaceAllowedExtension = (typeof WORKSPACE_ALLOWED_EXTENSIONS)[number];
export declare function normalizeFileExtension(extension: string): string;
export declare function isWorkspaceAllowedExtension(extension: string): extension is WorkspaceAllowedExtension;
export declare function isWorkspaceImageExtension(extension: string): boolean;
/**
 * Extensions that can be attached to chat from a workspace.
 * Workspace-allowed types except share zips (and never `.pen`, which is not
 * uploadable to workspaces — use share links instead).
 */
export declare function isWorkspaceChatAttachableExtension(extension: string): boolean;
/** Max dimensions for Open Graph preview images. */
export declare const OG_PREVIEW_IMAGE_WIDTH = 1200;
export declare const OG_PREVIEW_IMAGE_HEIGHT = 630;
//#endregion
//#region src/dashboard.d.ts
export declare enum DashboardPreviewKind {
  None = 0,
  Snapshot = 1,
  Artwork = 2
}
export type DashboardPreview = {
  kind: DashboardPreviewKind.None;
} | {
  kind: DashboardPreviewKind.Snapshot;
  url: string;
} | {
  kind: DashboardPreviewKind.Artwork;
  imageName: string;
};
export interface DashboardTimestamps {
  createdAt: number;
  lastEditedAt: number;
  lastOpenedAt?: number;
}
export interface DashboardDocument {
  uri: string;
  kind: DocumentKind;
  name: string;
  preview: DashboardPreview;
  description?: string;
  folderName?: string;
  timestamps?: DashboardTimestamps;
  cloud?: {
    canEdit: boolean;
    isOwner: boolean;
    workspaceId: string;
    workspaceName?: string;
    organizationId?: string;
    organizationName?: string;
  };
}
export type DashboardCloudRequest = CloudDocumentListRequest;
export interface DashboardCloudDocuments {
  documents: DashboardDocument[];
}
export interface DashboardChat {
  id: string;
  title: string;
  updatedAt: number;
  fileURI?: string;
  workspace?: string;
}
export interface DashboardPreviewChange {
  uri: string;
  preview: DashboardPreview;
}
export declare enum DashboardRemoval {
  FromRecents = 0,
  Delete = 1
}
export interface DashboardRemoveRequest {
  uris: string[];
  removal: DashboardRemoval;
}
export interface DashboardConfirmRequest {
  title: string;
  description: string;
  confirmLabel: string;
}
export declare enum DashboardOpenKind {
  NewFile = 0,
  Document = 1,
  OpenDialog = 2,
  Chat = 3,
  NewCloudFile = 4
}
export interface DashboardCreateSubmission {
  prompt: string;
  files?: FileAttachment[];
  modelID?: string;
  agentMultiplier?: number;
  agentModels?: string[];
  parallelMode?: "split" | "side-by-side";
  designCount?: number;
  iterateMode?: IterationMode;
  effortByModel?: EffortByModel;
}
export type DashboardOpenRequest = {
  kind: DashboardOpenKind.NewFile;
} | {
  kind: DashboardOpenKind.NewCloudFile;
} | {
  kind: DashboardOpenKind.Document;
  uri: string;
} | {
  kind: DashboardOpenKind.OpenDialog;
} | {
  kind: DashboardOpenKind.Chat;
  conversationId?: string;
  fileURI?: string;
  workspace?: NewChatWorkspace;
};
//#endregion
//#region src/desktop-tabs.d.ts
export declare const DESKTOP_TAB_BAR_ISLAND_INSET = 8;
export declare const DESKTOP_TAB_BAR_ISLAND_HEIGHT = 40;
export declare const DESKTOP_TAB_BAR_TABS_HEIGHT = 38;
export declare const DESKTOP_TAB_BAR_HEIGHT: number;
export declare const DESKTOP_BROWSER_SIDEBAR_TRANSITION_MS = 250;
export interface DesktopBrowserInset {
  width: number;
  animate: boolean;
}
export interface DesktopTabBarWidth {
  width?: number;
  animate: boolean;
}
export interface DesktopTabDocument {
  kind: DocumentKind;
  source: DocumentSource;
  isDirty: boolean;
  isReadonly: boolean;
  autoSaveTarget: AutoSaveTarget;
}
export interface DesktopTab {
  id: string;
  name: string;
  canRename?: boolean;
  document?: DesktopTabDocument;
  browserUrl?: string;
  workspaceFolder?: string;
  isLoading?: boolean;
  isSaving?: boolean;
}
export interface DesktopTabsState {
  tabs: DesktopTab[];
  activeTabId?: string;
  isFullscreen: boolean;
  isPopout: boolean;
  titlebar?: DesktopTitlebarState;
}
export declare enum DesktopTitlebarAction {
  Share = 0,
  Goodies = 1,
  Settings = 2,
  Account = 3,
  Present = 4,
  BrowserView = 5,
  SignIn = 6,
  WorkspaceMenu = 7,
  Rename = 8,
  AddToIDE = 9,
  ToggleSidebar = 10
}
export interface DesktopTitlebarAccount {
  initial: string;
  planName?: string;
  planLoading: boolean;
  limitReached: boolean;
}
export declare enum DesktopShareStatus {
  Hidden = 0,
  Idle = 1,
  Uploading = 2,
  Failed = 3
}
export declare enum DesktopTitlebarCover {
  None = 0,
  Dialog = 1,
  SignIn = 2,
  Hidden = 3
}
export interface DesktopTitlebarState {
  disabled: boolean;
  isChatEntry?: boolean;
  isSignedIn: boolean;
  isOffline: boolean;
  share: DesktopShareStatus;
  shareProgress: number;
  needsProfileCompletion: boolean;
  account?: DesktopTitlebarAccount;
  browserViewOpen: boolean;
  browserViewUrl?: string;
  sidebarOpen?: boolean;
  sidebarHasBrokenImports?: boolean;
  ideName?: string;
  openAction?: DesktopTitlebarAction;
  cover: DesktopTitlebarCover;
}
export interface DesktopTitlebarRect {
  x: number;
  y: number;
  width: number;
  height: number;
}
export interface DesktopTitlebarActionRequest {
  action: DesktopTitlebarAction;
  anchor: DesktopTitlebarRect;
  open: boolean;
  tabId?: string;
}
//#endregion
//#region src/document.d.ts
export declare function describeSaveFailure(failure: DocumentSaveResult): string;
/** The resource URI of a chat that has no document yet, by its conversation. */
export declare function chatDocumentURI(id: string): string;
export declare function chatDocumentId(documentURI: string): string | undefined;
export declare function getDocumentFileName(documentURI: string): string;
export declare function getDocumentDisplayName(fileName: string, kind: DocumentKind): string;
export declare function isValidDocumentFileName(name: string, isWindows: boolean): boolean;
//#endregion
//#region src/document-link.d.ts
export declare function linkToNode(link: string, nodePath: string): string;
export declare function linkedNodePath(link: string): string | undefined;
//#endregion
//#region src/document-tools.d.ts
export interface OpenDocumentRequest {
  uri?: string;
  name?: string;
}
export interface MCPAppHost {
  getAppState(): string;
  openDocument(request: OpenDocumentRequest): Promise<string>;
  closeDocument(uri: string): Promise<string>;
}
export declare const OPEN_DOCUMENT_REQUEST = "open-document";
export declare const CLOSE_DOCUMENT_REQUEST = "close-document";
export interface DocumentToolsHost {
  documents(): AppStateDocument[];
  isDirty(uri: string): boolean;
  createDocument(fileName: string | undefined): Promise<string>;
  cloudDocumentURI?(link: string): Promise<string | undefined>;
  ensureFile(uri: string): Promise<{
    uri: string;
    created: boolean;
  } | undefined>;
  open(uri: string): Promise<boolean>;
  waitForDocumentReady(uri: string): Promise<void>;
  close(uri: string): Promise<boolean>;
}
export declare function penFileName(name: string | undefined): string | undefined;
export declare function openedDocumentText({ uri, name, created }: {
  uri: string;
  name: string;
  created: boolean;
}): string;
export declare function documentTools(host: DocumentToolsHost): Pick<MCPAppHost, "openDocument" | "closeDocument">;
//#endregion
//#region src/email.d.ts
/** Same rule used by web-pencil login/signup and share-viewer OTP. */
export declare function isValidEmailAddress(email: string): boolean;
//#endregion
//#region src/file-path-key.d.ts
/**
 * Canonical file path key for comparisons and storage maps.
 * Normalizes `\` vs `/` and (on Windows) case-only differences for the same file.
 */
export declare function normalizeFilePathKey(filePath: string): string | undefined;
//#endregion
//#region src/file-reference.d.ts
export declare enum ReferenceKind {
  Chat = 0,
  Document = 1
}
export type ReferenceRequest = {
  kind: ReferenceKind.Chat;
  conversationId: string;
} | {
  kind: ReferenceKind.Document;
  uri: string;
};
export interface FileReference {
  path: string;
  label: string;
}
export declare function fileReferenceClipboard(reference: FileReference): {
  text: string;
  html: string;
};
//#endregion
//#region src/file-type.d.ts
export type FileType = {
  magic: Uint8Array;
  mask?: Uint8Array;
  mime: string;
  ext: string;
};
export declare function detectFileType(input: Uint8Array): FileType | undefined;
export declare function fileTypeForMime(mime: string): FileType | undefined;
export declare function fileTypeForExtension(extension: string): FileType | undefined;
//#endregion
//#region src/format-relative-time.d.ts
/**
 * Formats a timestamp as a short relative string (e.g. "5 mins ago").
 * Dates older than 30 days fall back to a locale date.
 */
export declare function formatRelativeTime(date: Date | string | undefined): string;
//#endregion
//#region src/goodies.d.ts
/**
 * The file of a Goodies url, like `pencil://shaders/paper.glsl` or
 * `pencil://scripts/clock.js`, relative to the Goodies folder that ships with
 * the editor (`lib/editor/public/goodies`). A host's `read-file` reads it
 * from there.
 */
export declare function goodiesFilePath(url: string): string | undefined;
//#endregion
//#region src/host-settings.d.ts
export interface HostSettings {
  autoSaveFiles?: boolean;
}
export declare const HOST_SETTING_DEFAULTS: Required<HostSettings>;
export declare function isHostSettingKey(key: string): key is keyof HostSettings;
export declare function isHostSettingValue(key: string, value: unknown): boolean;
export declare function parseHostSettingsUpdate(value: unknown): HostSettings;
//#endregion
//#region src/http-error-diagnostics.d.ts
export declare function summarizeHttpErrorBody(bodyText: string): Record<string, string | number>;
//#endregion
//#region src/image-generator-provider.d.ts
export declare const IMAGE_GENERATOR_PROVIDERS: readonly ["nano_banana", "nano_banana_lite", "nano_banana_3", "openai_gpt_image_2_6_flare", "openai_gpt_image_2_6_sunburst"];
export type ImageGeneratorProvider = (typeof IMAGE_GENERATOR_PROVIDERS)[number];
export declare const DEFAULT_IMAGE_GENERATOR_PROVIDER: ImageGeneratorProvider;
export declare const DEFAULT_PREMIUM_IMAGE_GENERATOR_PROVIDER: ImageGeneratorProvider;
export declare const FREE_IMAGE_GENERATOR_PROVIDERS: Array<ImageGeneratorProvider>;
export declare function isPremiumImageGeneratorProvider(provider: ImageGeneratorProvider): boolean;
export declare const IMAGE_GENERATOR_PROVIDER_INPUTS: readonly ["nano_banana", "nano_banana_lite", "nano_banana_3", "openai_gpt_image_2_6_flare", "openai_gpt_image_2_6_sunburst", "openai", "openai_gpt_image_2", "openai_gpt_image_flare", "openai_gpt_image_sunburst"];
export declare function normalizeImageGeneratorProvider(provider: (typeof IMAGE_GENERATOR_PROVIDER_INPUTS)[number]): ImageGeneratorProvider;
//#endregion
//#region src/image-transform-provider.d.ts
export declare const IMAGE_TRANSFORM_PROVIDERS: readonly ["recraft"];
export type ImageTransformProvider = (typeof IMAGE_TRANSFORM_PROVIDERS)[number];
export declare const DEFAULT_IMAGE_TRANSFORM_PROVIDER: ImageTransformProvider;
export declare const IMAGE_GENERATION_TYPES: readonly ["ai", "svg", "stock"];
export type ImageGenerationTypes = (typeof IMAGE_GENERATION_TYPES)[number];
export declare const UNPROMPTED_IMAGE_TRANSFORM_OPERATIONS: readonly ["remove-background", "vectorize-image"];
export type UnpromptedImageTransformOperations = (typeof UNPROMPTED_IMAGE_TRANSFORM_OPERATIONS)[number];
export declare const PROMPTED_IMAGE_TRANSFORM_OPERATIONS: readonly ["replace-background"];
export type PromptedImageTransformOperations = (typeof PROMPTED_IMAGE_TRANSFORM_OPERATIONS)[number];
export declare const IMAGE_TRANSFORM_OPERATIONS: readonly ["remove-background", "vectorize-image", "replace-background"];
export type ImageTransformOperations = (typeof IMAGE_TRANSFORM_OPERATIONS)[number];
export declare const IMAGE_TRANSFORM_ALLOWED_MIME_TYPES: readonly ["image/jpeg", "image/png", "image/webp"];
export type ImageTransformAllowedMimeTypes = (typeof IMAGE_TRANSFORM_ALLOWED_MIME_TYPES)[number];
export interface ImageTransformLimits {
  maxByteSize: number;
  minDimension: number;
  maxDimension: number;
  allowedMimeTypes: readonly ImageTransformAllowedMimeTypes[];
}
export declare const IMAGE_TRANSFORM_LIMITS: Record<ImageTransformProvider, Record<ImageTransformOperations, ImageTransformLimits>>;
export declare function getImageTransformLimits(provider: ImageTransformProvider, operation: ImageTransformOperations): ImageTransformLimits;
export declare function isImageWithinTransformByteSizeLimit(provider: ImageTransformProvider, operation: ImageTransformOperations, byteSize: number): boolean;
export declare function isImageWithinTransformDimensionLimits(provider: ImageTransformProvider, operation: ImageTransformOperations, { width, height }: {
  width: number;
  height: number;
}): boolean;
//#endregion
//#region src/mcp-types.d.ts
export type MCPIntegration = "claudeCodeCLI" | "codexCLI" | "geminiCLI" | "windsurfIDE" | "cursorCLI" | "antigravityIDE" | "antigravity" | "openCodeCLI" | "copilotIDE" | "kiroCLI" | "claudeDesktop";
//#endregion
//#region src/workspace-types.d.ts
/**
 * The user's current cloud workspace (and its organization), persisted per
 * device. `workspaceId` is undefined when only an organization is selected
 * (e.g. the personal org default). Used to scope billing/usage to an org.
 */
export interface UserCurrentWorkspace {
  organizationId: string;
  workspaceId?: string;
  /** Human-readable slug path, e.g. "alice" or "alice/designs". */
  slug: string;
  /** Display label, e.g. "Personal" or "Acme / Marketing". */
  label: string;
}
export declare const WORKSPACE_MEMBER_ROLES: readonly ["owner", "admin", "contributor", "viewer"];
export type PencilWorkspaceMemberRole = (typeof WORKSPACE_MEMBER_ROLES)[number];
export interface WorkspaceSummary {
  id: string;
  name: string;
  slug: string;
  role: PencilWorkspaceMemberRole;
}
export interface WorkspaceOrgGroup {
  id: string;
  name: string;
  isPersonal: boolean;
  createdBy?: string;
  ownerSlug?: string;
  workspaces: WorkspaceSummary[];
}
export interface UserWorkspacesResponse {
  userId?: string;
  userSlug?: string;
  organizations: WorkspaceOrgGroup[];
}
//#endregion
//#region src/resource-device.d.ts
export declare enum FileReadErrorCode {
  NotFound = "FILE_NOT_FOUND",
  NotPermitted = "FILE_NOT_PERMITTED",
  IsFolder = "FILE_IS_FOLDER"
}
export interface FileFilter {
  name: string;
  extensions: string[];
}
export interface ImportedFile {
  kind: "image" | "font" | "shader" | "script";
  fileName: string;
  fileContents: ArrayBufferLike;
}
export interface PickFilesOptions {
  title: string;
  filters: FileFilter[];
  multiple: boolean;
}
export interface PickedFile {
  name: string;
  contents: ArrayBuffer;
}
export interface OpenExternalUrlOptions {
  showInFolder?: boolean;
}
export interface StatFileResult {
  exists: boolean;
  isFile: boolean;
  /** Present when `exists && isFile`. */
  mtimeMs?: number;
}
export interface RenameFileRequest {
  uri: string;
  name: string;
}
export interface SavePathOptions {
  title: string;
  defaultPath: string;
  askUser: boolean;
  buttonLabel?: string;
  filters?: {
    name: string;
    extensions: string[];
  }[];
}
export interface AppHost {
  getDeviceId(): string;
  getHostVersion(): string;
  getSession(): {
    email: string;
    token: string;
  } | undefined;
  setSession(email: string, token: string): void;
  getLastOnlineAt(): number | undefined;
  setLastOnlineAt(timestamp: number): void;
  getCurrentWorkspace(): UserCurrentWorkspace | undefined;
  setCurrentWorkspace(selection: UserCurrentWorkspace): void;
  signOut(): void;
  /** False for VS Code Remote / environments where localhost loopback cannot reach the browser. */
  supportsWebAuthLoopback(): boolean;
  /**
   * The sign-in screen opened: a host can get ready for signInViaWeb, and
   * name the account it would sign in with.
   */
  prepareSignInViaWeb?(): Promise<SignInViaWebAccount | undefined>;
  signInViaWeb(options: SignInViaWebOptions, onProgress?: (progress: SignInViaWebProgress) => void): Promise<{
    email: string;
    token: string;
    slug?: string;
    profileUrl?: string;
  }>;
  cancelSignInViaWeb(): void;
  openExternalUrl(url: string, options?: OpenExternalUrlOptions): void;
  getAgentPackagePath(type: AgentType): string | undefined;
  getAgentExecutablePath?(type: AgentType): string | undefined;
  getComputerUsePath?(): string | undefined;
  getAgentLoginType?(type: AgentType): LoginType | undefined;
  getAgentUseHttp1?(type: AgentType): boolean | undefined;
  getAgentEnv(type: AgentType): {
    [envVar: string]: string | undefined;
  } | undefined;
  agentIncludePartialMessages(): boolean | undefined;
  getAgentApiKey(type: AgentType): string | undefined;
  /** Whether agents get the import_website tool instead of browser. */
  supportsWebsiteImport?(): boolean;
  /**
   * Whether the editor can reach this document's comments, so agents get the
   * comments tool. Defaults to true.
   */
  supportsComments?(): boolean;
  getHostSettings?(): HostSettings;
  setHostSettings?(update: HostSettings): void;
}
export interface ResourceDevice extends AppHost {
  getResourceURI(): string;
  getDocumentState(): DocumentState | undefined;
  getLoadDocumentContent(): LoadDocumentContent;
  onDocumentStateChanged?(listener: () => void): void;
  attachDocument?(request: AttachDocumentRequest): Promise<void>;
  readFile(uri: string): Promise<Uint8Array<ArrayBufferLike>>;
  statFile(uri: string): Promise<StatFileResult>;
  rename(uri: string, name: string): Promise<void>;
  watchFile(uri: string): void;
  unwatchFile(uri: string): void;
  writeFile(uri: string, contents: Uint8Array<ArrayBufferLike>): Promise<void>;
  pickSavePath(options: SavePathOptions): Promise<string | undefined>;
  saveResource(params?: {
    saveAs?: boolean;
    destinationPath?: string;
  }): Promise<DocumentSaveResult>;
  editorCrashed?(): Promise<DocumentSaveResult>;
  editorInitialized?(): void;
  submitPrompt(prompt: string, model: string | undefined, selectedIDs?: string[], files?: FileAttachment[]): Promise<void>;
  fileChanged(): void;
  importFiles(files: ImportedFile[]): Promise<{
    fileURI: string;
  }[]>;
  importFileByUri(fileUriString: string, kind: ImportedFile["kind"]): Promise<{
    fileURI: string;
    fileContents: ArrayBufferLike;
  }>;
  getActiveThemeKind(): "dark" | "light";
  toggleDesignMode(): void;
  setLeftSidebarVisible(visible: boolean): void;
  getBrowserUrl?(): string | undefined;
  getResourceFolderPath(): string;
  dispose(): Promise<void>;
  saveTempFile(bytes: Uint8Array, ext: string, name?: string): Promise<string>;
  cleanupTempFiles(paths: string[]): Promise<void>;
  getAgentWorkspace(): AgentWorkspace;
  getFileURIForPath(filePath: string): string;
  loadFile(fileURI: string): void;
  findLibraries(): Promise<string[]>;
  turnIntoLibrary(): Promise<void>;
  browseLibraries(multiple: boolean): Promise<string[] | undefined>;
  pickFiles(options: PickFilesOptions): Promise<PickedFile[]>;
  pickSnapshotExtractDirectory(): Promise<{
    cancelled: boolean;
    directoryPath?: string;
  }>;
  writeSnapshotImport(destinationDir: string, entries: {
    relativePath: string;
    data: Uint8Array<ArrayBufferLike>;
  }[], rootPenRelativePath: string): Promise<{
    rootFilePath: string;
  }>;
  getSkills(names: string[], agentType: AgentType): Promise<FileAttachment[]>;
  readSkillFile(relativePath: string): Promise<string>;
}
export declare function getInitParamsForDevice(device: ResourceDevice, connectedAgents: string[]): DocumentInitParams;
//#endregion
//#region src/shared-document-provider.d.ts
/**
 * The part of the share manifest (`shareRuntimeManifestSchema` in `@ha/api`)
 * that document readers use. `@ha/api` depends on this package, so the type is
 * declared structurally here; the full manifest is assignable to it.
 */
export type SharedDocumentManifest = {
  version: number;
  rootPath: string;
  etag?: string;
  files: Record<string, {
    id: string;
    contentType: string;
    sha256?: string;
  }>;
};
type SharedDocumentProviderOptions = {
  webHost: string;
  version?: number;
  getAuthToken?: () => string | undefined;
};
type SharedDocumentReadResult = {
  bytes: Uint8Array;
  contentType: string;
};
export declare class SharedDocumentProvider {
  readonly shareToken: string;
  private manifestPromise;
  private cachedManifest;
  private manifestEtag;
  private readonly version?;
  private readonly webHost;
  private readonly getAuthToken;
  constructor(shareToken: string, options: SharedDocumentProviderOptions);
  getManifest(): Promise<SharedDocumentManifest>;
  refreshManifest(): Promise<SharedDocumentManifest>;
  read(filePath: string): Promise<SharedDocumentReadResult>;
  private fetchObjectDownloadUrl;
  private fetchManifest;
  /** Only for the share API; the signed storage URL must not receive the token. */
  private authHeaders;
  private buildManifestUrl;
  private buildObjectUrl;
}
//#endregion
//#region src/share-live-update.d.ts
export declare const SHARE_LIVE_UPDATE_POLL_MS = 5000;
export type ShareManifestSource = {
  getManifest(): Promise<SharedDocumentManifest>;
  refreshManifest(): Promise<SharedDocumentManifest>;
};
/**
 * Polls the share manifest while the page is visible and hands every newly
 * published manifest to `onChange`. The manifest counts as handled only once
 * `onChange` has resolved; a failed check or `onChange` keeps the previous
 * fingerprint so the next poll retries.
 */
export declare class ShareLiveUpdateWatcher {
  private readonly source;
  private readonly onChange;
  private fingerprint;
  private timer;
  private checking;
  private disposed;
  private readonly onVisibilityChange;
  constructor(source: ShareManifestSource, onChange: (manifest: SharedDocumentManifest) => Promise<void>);
  dispose(): void;
  private start;
  private isVisible;
  private check;
}
//#endregion
//#region src/share-pen-bytes.d.ts
/** MIME type written to share manifests for zstd-compressed `.pen` objects. */
export declare const SHARE_PEN_ZSTD_CONTENT_TYPE = "application/zstd";
/**
 * Max decompressed size for a share `.pen` object.
 * Stops compression-bomb OOM attacks in viewers/exporters.
 */
export declare const SHARE_PEN_MAX_DECODED_BYTES: number;
export declare class SharePenDecompressLimitError extends Error {
  readonly maxDecodedBytes: number;
  constructor(maxDecodedBytes: number);
}
/**
 * Decompress share `.pen` bytes when the manifest contentType is zstd;
 * otherwise return the input unchanged (legacy UTF-8 JSON objects).
 * Zstd output is capped at {@link SHARE_PEN_MAX_DECODED_BYTES} (override via
 * `maxDecodedBytes` for tests).
 */
export declare function decompressSharePenBytes(bytes: Uint8Array, contentType: string, options?: {
  maxDecodedBytes?: number;
}): Uint8Array;
//#endregion
//#region src/sse.d.ts
export interface SSEMessage {
  event?: string;
  data: string;
}
export declare function parseSSEStream(body: ReadableStream<Uint8Array>): AsyncGenerator<SSEMessage>;
//#endregion
//#region src/subq.d.ts
export declare const SUBQ_PROVIDER_ID = "subq";
export declare const SUBQ_BASE_URL = "https://api.subq.ai/v1";
export declare const SUBQ_SAVANT: {
  id: string;
  name: string;
  pricing: PenModelPricing;
  contextWindow: number;
  maxTokens: number;
  effortLevels: ("high" | "low" | "max")[];
};
export declare const SUBQ_PROVIDER: {
  name: string;
  baseUrl: string;
  api: "openai-completions";
  models: {
    id: string;
    name: string;
    reasoning: boolean;
    input: ("text" | "image")[];
    cost: {
      input: number;
      output: number;
      cacheRead: number;
      cacheWrite: number;
    };
    contextWindow: number;
    maxTokens: number;
    thinkingLevelMap: ThinkingLevelMap;
    compat: {
      supportsDeveloperRole: boolean;
      supportsStore: boolean;
      supportsReasoningEffort: boolean;
      supportsUsageInStreaming: boolean;
      supportsStrictMode: boolean;
      maxTokensField: "max_tokens";
      thinkingFormat: "openai";
    };
  }[];
};
//#endregion
//#region src/svg-generator-provider.d.ts
export declare const SVG_GENERATOR_PROVIDERS: readonly ["pen", "pen_pro", "quiver", "quiver_telos", "recraft"];
export type SvgGeneratorProvider = (typeof SVG_GENERATOR_PROVIDERS)[number];
export declare const DEFAULT_SVG_GENERATOR_PROVIDER: SvgGeneratorProvider;
export declare function defaultSvgGeneratorProvider(premiumModelsEnabled: boolean): SvgGeneratorProvider;
export declare const FREE_SVG_GENERATOR_PROVIDERS: Array<SvgGeneratorProvider>;
export declare function isSvgGeneratorProvider(value: string): value is SvgGeneratorProvider;
export declare function isPremiumSvgGeneratorProvider(provider: SvgGeneratorProvider): boolean;
export declare const MAX_ICON_SET_SIZE = 9;
export type SvgGenerationRequest = {
  type: "single-image";
  prompt: string;
  svgGeneratorProvider?: SvgGeneratorProvider;
} | {
  type: "icon-set";
  style: string;
  subjects: readonly string[];
};
export type SvgGenerationStreamEvent = {
  type: "draft";
  svg: string;
  index?: number;
} | {
  type: "content";
  svg: string;
  index?: number;
} | {
  type: "error";
  message: string;
};
//#endregion
//#region src/task-queue.d.ts
export declare class TaskQueue {
  private readonly buckets;
  private readonly concurrency;
  private running;
  private pendingCount;
  private idleWaiters;
  constructor(concurrency?: number);
  add<T>(priority: number, task: () => Promise<T>): Promise<T>;
  waitUntilIdle(): Promise<void>;
  private drain;
}
//#endregion
//#region src/unique-id.d.ts
/**
 * Generates a unique ID for nodes in .pen documents.
 *
 * IDs always start with a letter so they're valid JS identifiers —
 * `execute` parses operations like `U(abc12, ...)` as JS, which breaks if
 * an ID starts with a digit.
 */
export declare function createUniqueId(): string;
//#endregion
//#region src/uri.d.ts
export declare class URI {
  readonly scheme: string | undefined;
  readonly authority: string | undefined;
  readonly path: string;
  readonly query: string | undefined;
  readonly fragment: string | undefined;
  private static uriRegex;
  private constructor();
  static from(uri: string): URI | undefined;
  get isRelative(): boolean;
  get isAbsolute(): boolean;
  get decodedPath(): string;
  withBase(base: URI): URI;
  relativeTo(base: URI): URI;
  toString(): string;
}
export declare function uriBasename(uri: URI): string;
export declare function uriDisplayString(uri: URI, baseURI?: URI): string;
export declare function uriStringDisplayString(uriString: string, baseURI?: URI): string;
export declare function uriWithFilePath(path: string): URI;
//#endregion
//#region src/uri-segment.d.ts
export interface URISegmentOptions {
  allowDots?: boolean;
  /** Set to false to keep leading/trailing hyphens/underscores (useful during live typing). Default: true. */
  trimEdges?: boolean;
  minLength?: number;
  maxLength?: number;
}
/**
 * Sanitize a string into a valid URI segment.
 * Strips forbidden characters, collapses runs of hyphens, trims edges.
 *
 * With `allowDots: true`, dots are preserved (for filenames).
 */
export declare function sanitizeURISegment(value: string, options?: URISegmentOptions): string;
/**
 * Validate a URI segment (slug, username, filename base) for safe use in URLs.
 * Returns an error message string if invalid, or null if valid.
 *
 * With `allowDots: true`, dots are permitted (for filenames).
 * Must start and end with a letter or digit.
 */
export declare function validateURISegment(value: string, options?: URISegmentOptions): string | null;
//#endregion
//#region src/usage.d.ts
/**
 * Feature key for the per-organization MCP active-days meter. Rather than
 * counting individual tool calls, this meters the number of distinct calendar
 * days (in the user's local timezone) on which any MCP tool was used during the
 * current billing period. Single source of truth shared by the host gate
 * (lib/ipc) and the editor usage UI (lib/editor).
 */
export declare const MCP_USAGE_DAYS_FEATURE_KEY = "mcp_usage_days";
/**
 * Feature key for pen.dev Pro inference access. Binary access: a configured
 * limit of 0 disables it, unlimited (or unset) enables it. Gates the inference
 * proxy and the editor's pen.dev model dropdown; the spend cap is a separate
 * metered feature, PEN_INFERENCE_BUDGET_FEATURE_KEY.
 */
export declare const PEN_INFERENCE_FEATURE_KEY = "pen_inference";
/**
 * Feature key for the pen.dev Pro inference budget. Metered per organization:
 * the limit is whole USD per billing period and usage is the spend recorded
 * by the inference proxy, stored in $0.0001 units. An org needs both this
 * budget and PEN_INFERENCE_FEATURE_KEY access to run pen.dev models.
 */
export declare const PEN_INFERENCE_BUDGET_FEATURE_KEY = "pen_inference_budget_usd";
/**
 * Feature key for the per-organization parallel-agents cap. Its limit value is
 * the maximum number of parallel agents a user may select in the prompt
 * toolbar.
 */
export declare const PARALLEL_AGENTS_FEATURE_KEY = "parallel_agents";
/**
 * Feature key for the per-seat image/SVG generation meter. Each member of an
 * organization gets the configured limit for their own seat.
 */
export declare const IMAGE_GENERATIONS_FEATURE_KEY = "image_generations";
/**
 * Feature key for premium image models, every image generator provider except
 * Nano Banana Lite. Binary access: a configured limit of 0 disables it,
 * unlimited (or unset) enables it.
 */
export declare const PREMIUM_IMAGE_MODELS_FEATURE_KEY = "premium_image_models";
export declare function setBillingEnabled(enabled: boolean): void;
export declare function isBillingEnabled(): boolean;
//#endregion
//#region src/workspace.d.ts
export declare const SHARED_WORKSPACE_NAME = "Shared";
/** The user's own personal org: personal and created by them. */
export declare function isOwnPersonalOrganization(org: {
  isPersonal: boolean;
  createdBy?: string;
}, userId: string): boolean;
export declare function findOwnPersonalOrganization<T extends {
  isPersonal: boolean;
  createdBy?: string;
}>(organizations: T[], userId: string): T | undefined;
//#endregion
export { AGENT_CURSOR_DETAIL_WEIGHT, AGENT_CURSOR_FONT_FAMILY, AGENT_CURSOR_NAME_WEIGHT, AGENT_CURSOR_OUTLINE_COLOR, AGENT_CURSOR_SHADOW_COLOR, AGENT_CURSOR_SVG_PATH, AGENT_CURSOR_TEXT_COLOR, AGENT_CURSOR_TIP_X, AGENT_CURSOR_TIP_Y, AGENT_CURSOR_VIEWBOX, AGENT_PRESENCE_COLOR, AgentCursorGeometry, AgentCursorMotion, AgentCursorMotionStyle, AgentCursorMoveResult, AgentFlashTiming, BROWSER_IMPORT_FONT_FORMATS, BROWSER_IMPORT_IMAGE_FORMATS, BrowserImportAssetFormat, BrowserImportFontFormat, BrowserImportImageFormat, BrowserImportRemoteAssetFailure, BrowserImportRemoteAssetResult, BrowserImportRemoteAssetResults, BrowserImportRemoteAssetSuccess, COLORS, DecodedDataUri, FontFaceSource, ILogger, LOG_LEVELS, LogLevel, LogOutputFn, Logger, PEN_CURSOR_LABEL_OFFSET, PEN_CURSOR_SVG_PATH, SKIA_IMAGE_FORMATS, browserImportAssetFileName, browserImportAssetMime, bytesFromBase64, bytesToBase64, decodeDataUri, decodeDataUriText, fontFormatFromCssFormat, fontFormatFromMime, fontSourceFormat, getAgentCursorFill, getAgentCursorGeometry, getAgentFlashTiming, getFirstCSSURL, hexToRgba, imageFormatFromMime, isSvgUrl, pickBestFontSource, splitCSSArguments };
//# sourceMappingURL=index.d.mts.map