import { _ as getAgentCursorFill, a as AGENT_CURSOR_SHADOW_COLOR, c as AGENT_CURSOR_TIP_X, d as AGENT_PRESENCE_COLOR, f as AgentCursorMotion, g as PEN_CURSOR_SVG_PATH, h as PEN_CURSOR_LABEL_OFFSET, i as AGENT_CURSOR_OUTLINE_COLOR, l as AGENT_CURSOR_TIP_Y, m as AgentCursorMoveResult, n as AGENT_CURSOR_FONT_FAMILY, o as AGENT_CURSOR_SVG_PATH, p as AgentCursorMotionStyle, r as AGENT_CURSOR_NAME_WEIGHT, s as AGENT_CURSOR_TEXT_COLOR, t as AGENT_CURSOR_DETAIL_WEIGHT, u as AGENT_CURSOR_VIEWBOX, v as getAgentCursorGeometry } from "./agent-cursor-DV-WBKvW.mjs";
import { getAgentFlashTiming } from "./agent-flash.mjs";
import { bytesFromBase64, bytesToBase64 } from "./base64.mjs";
import { getFirstCSSURL, splitCSSArguments } from "./browser-import/css-url.mjs";
import { decodeDataUri, decodeDataUriText, fontFormatFromCssFormat, fontFormatFromMime, fontSourceFormat, imageFormatFromMime, isSvgUrl, pickBestFontSource } from "./browser-import/data-uri.mjs";
import { COLORS, hexToRgba } from "./browser-import/colors.mjs";
import EventEmitter$1 from "eventemitter3";
import * as fzstd from "fzstd";
import ShortUniqueId from "short-unique-id";
//#region src/effort.ts
const EFFORT_LEVELS = [
	"off",
	"minimal",
	"low",
	"medium",
	"high",
	"xhigh",
	"max"
];
const FALLBACK_EFFORT = "medium";
function isEffortLevel(value) {
	return EFFORT_LEVELS.includes(value);
}
/** What a reasoning model offers when its provider says nothing more. */
const DEFAULT_EFFORT_LEVELS = [
	"off",
	"minimal",
	"low",
	"medium",
	"high"
];
/** Tells Pi exactly which levels a model accepts. */
function toThinkingLevelMap(levels) {
	const map = {};
	for (const level of EFFORT_LEVELS) map[level] = levels.includes(level) ? level : null;
	return map;
}
/** The supported level closest to `level`, preferring more effort. */
function clampEffortLevel(levels, level) {
	if (levels.includes(level)) return level;
	const index = EFFORT_LEVELS.indexOf(level);
	return EFFORT_LEVELS.slice(index + 1).find((other) => levels.includes(other)) ?? EFFORT_LEVELS.slice(0, index).reverse().find((other) => levels.includes(other));
}
function hasEffortChoice(model) {
	return (model?.effortLevels?.length ?? 0) > 1;
}
/**
* The effort a run on the model uses: the user's choice when the model
* accepts it, otherwise the model's default. Undefined when the model has no
* effort setting.
*/
function resolveModelEffort(model, preferred) {
	const levels = model?.effortLevels;
	if (!levels || levels.length === 0) return void 0;
	if (preferred && levels.includes(preferred)) return preferred;
	return clampEffortLevel(levels, model.defaultEffort ?? FALLBACK_EFFORT);
}
//#endregion
//#region src/inference.ts
const PEN_LEGACY_MODEL_IDS = {
	"accounts/fireworks/models/minimax-m3p1-flash": "minimax-m3.1-flash",
	"accounts/fireworks/models/minimax-m3": "deepseek-v4.1-flash",
	"accounts/fireworks/models/glm-5p3-flash": "deepseek-v4.1-flash",
	"glm-5.3-flash": "deepseek-v4.1-flash",
	"accounts/fireworks/models/qwen3p8-max": "deepseek-v4.1-flash",
	"accounts/fireworks/models/deepseek-v4p1-flash": "deepseek-v4.1-flash",
	"accounts/fireworks/models/deepseek-v4p1-flash-1017": "deepseek-v4.1-flash",
	"accounts/fireworks/models/deepseek-v4p1-flash-1214": "deepseek-v4.1-flash"
};
function resolvePenModelId(modelId) {
	return PEN_LEGACY_MODEL_IDS[modelId] ?? modelId;
}
async function fetchPenModelCatalog(baseUrl, token, organizationId, signal) {
	const query = organizationId ? `?${new URLSearchParams({ organizationId })}` : "";
	const res = await fetch(`${baseUrl}/models${query}`, {
		headers: { Authorization: `Bearer ${token}` },
		signal
	});
	if (!res.ok) throw new Error(`Failed to load pen.dev models: ${res.status}`);
	const catalog = await res.json();
	if (!catalog) throw new Error("Invalid pen.dev model catalog.");
	return catalog;
}
let PenFeedbackRating = /* @__PURE__ */ function(PenFeedbackRating) {
	PenFeedbackRating[PenFeedbackRating["Bad"] = 0] = "Bad";
	PenFeedbackRating[PenFeedbackRating["Good"] = 1] = "Good";
	return PenFeedbackRating;
}({});
var PenFeedbackError = class extends Error {
	status;
	annotationIds;
	constructor(status, annotationIds) {
		super(`pen.dev feedback failed: ${status}`);
		this.status = status;
		this.annotationIds = annotationIds;
	}
};
async function sendPenFeedbackRequest(method, baseUrl, token, body) {
	const res = await fetch(`${baseUrl}/feedback`, {
		method,
		headers: {
			Authorization: `Bearer ${token}`,
			"Content-Type": "application/json"
		},
		body: JSON.stringify(body)
	});
	if (!res.ok) {
		const annotationIds = (await res.json().catch(() => void 0))?.error?.annotationIds;
		throw new PenFeedbackError(res.status, Array.isArray(annotationIds) ? annotationIds.filter((id) => typeof id === "string") : []);
	}
	return res;
}
async function sendPenFeedback(baseUrl, token, request) {
	return await (await sendPenFeedbackRequest("POST", baseUrl, token, request)).json();
}
async function retractPenFeedback(baseUrl, token, request) {
	await sendPenFeedbackRequest("DELETE", baseUrl, token, request);
}
const PEN_INFERENCE_BUDGET_EXCEEDED_CODE = "budget_exceeded";
function isPenInferenceBudgetError(message) {
	return message?.includes("budget_exceeded") ?? false;
}
const PEN_INFERENCE_REQUEST_TOO_LARGE_ERROR = "request_too_large";
function isPenInferenceRequestTooLargeError(message) {
	if (!message) return false;
	return message.startsWith("413 ") || message.includes("FUNCTION_PAYLOAD_TOO_LARGE");
}
/**
* Cost of a request in micro-dollars (1e-6 USD). Prices are USD per million
* tokens, so tokens × price is already micro-dollars.
*/
function computeInferenceCostMicroUsd(pricing, usage) {
	const cached = Math.min(usage.cachedTokens, usage.promptTokens);
	const uncached = usage.promptTokens - cached;
	return Math.round(uncached * pricing.input + cached * pricing.cacheRead + usage.completionTokens * pricing.output);
}
function toCount(value) {
	return typeof value === "number" && Number.isFinite(value) && value >= 0 ? Math.floor(value) : void 0;
}
/**
* Read the `usage` object of an OpenAI-compatible completion response or
* stream chunk. Returns undefined when it carries no token counts.
*/
function parseCompletionUsage(value) {
	if (!value || typeof value !== "object") return void 0;
	const usage = value;
	const promptTokens = toCount(usage.prompt_tokens);
	const completionTokens = toCount(usage.completion_tokens);
	if (promptTokens === void 0 && completionTokens === void 0) return;
	const details = usage.prompt_tokens_details;
	const cachedTokens = (details && typeof details === "object" ? toCount(details.cached_tokens) : void 0) ?? toCount(usage.cached_prompt_tokens) ?? 0;
	return {
		promptTokens: promptTokens ?? 0,
		completionTokens: completionTokens ?? 0,
		cachedTokens
	};
}
const ESTIMATED_CHARS_PER_TOKEN = 3;
const ESTIMATED_TOKENS_PER_IMAGE = 1600;
function estimateBilledTokensFromChars(chars) {
	return Math.ceil(Math.max(0, chars) / 3);
}
/** Output tokens a request is assumed to produce when its cost is reserved up front. */
const RESERVED_OUTPUT_TOKENS = 16e3;
/**
* Conservative up-front cost of a request in micro-dollars. The proxy reserves
* this against the budget before forwarding, so concurrent or oversized
* requests cannot all pass the same balance check, and reconciles it with the
* provider's usage afterwards. Output is assumed at the request's own cap or
* RESERVED_OUTPUT_TOKENS, whichever is lower.
*/
function estimateReservationMicroUsd(pricing, promptTokens, maxOutputTokens) {
	return computeInferenceCostMicroUsd(pricing, {
		promptTokens,
		completionTokens: Math.min(maxOutputTokens ?? 16e3, RESERVED_OUTPUT_TOKENS),
		cachedTokens: 0
	});
}
/**
* Estimate the prompt tokens of an OpenAI-compatible `messages` array from
* its text length, counting each image as a fixed block instead of its
* base64 payload.
*/
function estimatePromptTokens(messages) {
	if (!Array.isArray(messages)) return 0;
	let chars = 0;
	let images = 0;
	for (const message of messages) {
		if (!message || typeof message !== "object") continue;
		const { content, tool_calls: toolCalls } = message;
		if (typeof content === "string") chars += content.length;
		else if (Array.isArray(content)) for (const part of content) {
			if (!part || typeof part !== "object") continue;
			const { type, text } = part;
			if (type === "image_url") images += 1;
			else if (typeof text === "string") chars += text.length;
		}
		if (Array.isArray(toolCalls)) for (const call of toolCalls) {
			const args = call?.function?.arguments;
			if (typeof args === "string") chars += args.length;
		}
	}
	return estimateBilledTokensFromChars(chars) + images * ESTIMATED_TOKENS_PER_IMAGE;
}
/**
* Scans an OpenAI-compatible SSE completion stream as it passes through the
* proxy, capturing the final `usage` chunk and counting the streamed output
* so an aborted stream can still be charged.
*/
var CompletionStreamScanner = class {
	usage;
	outputChars = 0;
	buffer = "";
	feed(text) {
		this.buffer += text;
		let newline = this.buffer.indexOf("\n");
		while (newline !== -1) {
			this.handleLine(this.buffer.slice(0, newline));
			this.buffer = this.buffer.slice(newline + 1);
			newline = this.buffer.indexOf("\n");
		}
	}
	end() {
		if (this.buffer.length > 0) {
			this.handleLine(this.buffer);
			this.buffer = "";
		}
	}
	handleLine(rawLine) {
		const line = rawLine.trimEnd();
		if (!line.startsWith("data:")) return;
		const data = line.slice(5).trim();
		if (!data || data === "[DONE]") return;
		let chunk;
		try {
			chunk = JSON.parse(data);
		} catch {
			return;
		}
		if (!chunk || typeof chunk !== "object") return;
		const { usage, choices } = chunk;
		const parsedUsage = parseCompletionUsage(usage);
		if (parsedUsage) this.usage = parsedUsage;
		if (!Array.isArray(choices)) return;
		for (const choice of choices) {
			const delta = choice?.delta;
			if (!delta) continue;
			if (typeof delta.content === "string") this.outputChars += delta.content.length;
			if (typeof delta.reasoning_content === "string") this.outputChars += delta.reasoning_content.length;
			if (typeof delta.reasoning === "string") this.outputChars += delta.reasoning.length;
			if (Array.isArray(delta.tool_calls)) for (const call of delta.tool_calls) {
				const args = call?.function?.arguments;
				if (typeof args === "string") this.outputChars += args.length;
			}
		}
	}
};
//#endregion
//#region src/agent.ts
const ITERATION_MODES = [
	"layout",
	"style",
	"creative"
];
const AGENT_SKILL_FOLDERS = {
	claude: {
		project: ".claude/skills",
		home: ".claude/skills"
	},
	codex: {
		project: ".codex/skills",
		home: ".codex/skills"
	},
	cursor: {
		project: ".cursor/skills",
		home: ".cursor/skills"
	},
	pi: {
		project: ".pi/skills",
		home: ".pi/agent/skills"
	}
};
const SHARED_SKILL_FOLDER = ".agents/skills";
const CUSTOM_PROVIDER_API_TYPES = [
	"openai-completions",
	"openai-responses",
	"anthropic-messages"
];
const DEFAULT_CUSTOM_PROVIDER_CONTEXT_WINDOW = 512e3;
const supportedPiProviders = [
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
	"pen.dev"
];
const oauthPiProviders = ["github-copilot"];
const nonBrowserPiProviders = [
	"fireworks",
	"moonshotai",
	"opencode",
	"opencode-go"
];
const PEN_PROVIDER_ID = "pen.dev";
function wrapPencilModelId(modelId) {
	return `pi;${PEN_PROVIDER_ID};${modelId}`;
}
/** Rewrites a retired pen.dev model id to its current id. */
function normalizeModelID(modelID) {
	const prefix = wrapPencilModelId("");
	if (!modelID.startsWith(prefix)) return modelID;
	return wrapPencilModelId(resolvePenModelId(modelID.slice(prefix.length)));
}
function toPenSupportedModel(model) {
	return {
		id: wrapPencilModelId(model.id),
		displayName: model.displayName,
		effortLevels: model.effortLevels ?? DEFAULT_EFFORT_LEVELS
	};
}
/**
* Fills the pen.dev provider of a host's agent config with the models the
* server's catalog offers this user. Hosts list no pen.dev models themselves.
*/
function withPenModelCatalog(agentConfig, catalog, catalogLoading = false) {
	const hasPenProvider = agentConfig.pi.some((config) => config.provider === PEN_PROVIDER_ID);
	const penModels = (catalog?.models ?? []).map(toPenSupportedModel);
	const isPenModel = (modelID) => modelID?.startsWith(wrapPencilModelId("")) ?? false;
	let { defaultModel } = agentConfig;
	if (hasPenProvider && (!defaultModel || isPenModel(defaultModel))) defaultModel = catalog ? wrapPencilModelId(catalog.defaultModelId) : void 0;
	return {
		...agentConfig,
		pi: agentConfig.pi.map((config) => config.provider === "pen.dev" ? {
			...config,
			supportedModels: penModels
		} : config),
		allSupportedModels: [...agentConfig.allSupportedModels.filter((model) => !isPenModel(model.id)), ...hasPenProvider ? penModels : []],
		defaultModel,
		modelsLoading: agentConfig.modelsLoading || hasPenProvider && catalogLoading
	};
}
function shouldShowProviderStatus(loginType) {
	return loginType === "subscription" || loginType === "api-key";
}
function estimateTokensFromChars(chars) {
	return Math.ceil(chars / 4);
}
function maskApiKey(apiKey) {
	const key = apiKey?.trim();
	if (!key) return;
	return key.length <= 8 ? `${key.slice(0, 2)}…` : `${key.slice(0, 12)}…`;
}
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
	"SubQ Savant"
];
/** Normalize for loose matching: "Qwen3.6" and "Qwen 3.6" → "qwen 3 6". */
function normalizeModelName(name) {
	return name.toLowerCase().replace(/([a-z])([0-9])/g, "$1 $2").replace(/([0-9])([a-z])/g, "$1 $2").replace(/[^a-z0-9]+/g, " ").trim().replace(/\s+/g, " ");
}
const CURSOR_MODEL_PREFIX = "cursor;";
const CLAUDE_EFFORT = {
	effortLevels: [
		"low",
		"medium",
		"high",
		"xhigh",
		"max"
	],
	defaultEffort: "high"
};
const CODEX_EFFORT = {
	effortLevels: [
		"low",
		"medium",
		"high",
		"xhigh",
		"max"
	],
	defaultEffort: "medium"
};
function getSupportedModels(agentType, login) {
	if (agentType === "codex") return [
		{
			displayName: "GPT 6.3 Astra",
			id: "gpt-6.3-astra"
		},
		{
			displayName: "GPT 6.2 Astra",
			id: "gpt-6.2-astra"
		},
		{
			displayName: "GPT 6.2 Sol",
			id: "gpt-6.2-sol"
		},
		{
			displayName: "GPT 6.1 Sol",
			id: "gpt-6.1-sol"
		},
		{
			displayName: "GPT 6.1 Terra",
			id: "gpt-6.1-terra"
		},
		{
			displayName: "GPT 6 Astra",
			id: "gpt-6-astra"
		},
		{
			displayName: "GPT 6 Sol",
			id: "gpt-6-sol"
		},
		{
			displayName: "GPT 6 Luna",
			id: "gpt-6-luna"
		},
		{
			displayName: "GPT 5.6 Luna",
			id: "gpt-5.6-luna"
		}
	].map((model) => ({
		...model,
		...CODEX_EFFORT
	}));
	if (login === "subscription" || login === "api-key") return [
		{
			displayName: "Claude Fable 5.2",
			id: "claude-fable-5-2",
			description: "Deepest reasoning, high cost"
		},
		{
			displayName: "Claude Opus 5.6",
			id: "claude-opus-5-6",
			description: "Highly capable, moderate cost",
			defaultEffort: "medium"
		},
		{
			displayName: "Claude Opus 5.5",
			id: "claude-opus-5-5",
			description: "Highly capable, moderate cost"
		},
		{
			displayName: "Claude Sonnet 5.6",
			id: "claude-sonnet-5-6",
			description: "Fast, balanced performance"
		},
		{
			displayName: "Claude Sonnet 5.5",
			id: "claude-sonnet-5-5",
			description: "Fast, balanced performance"
		},
		{
			displayName: "Claude Haiku 5.5",
			id: "claude-haiku-5-5",
			description: "Fastest, lowest cost"
		},
		{
			displayName: "Claude Opus 5",
			id: "claude-opus-5",
			description: "Highly capable, moderate cost"
		},
		{
			displayName: "Claude Sonnet 5",
			id: "claude-sonnet-5",
			description: "Fast, balanced performance"
		},
		{
			displayName: "Claude Haiku 4.5",
			id: "claude-haiku-4-5",
			description: "Fastest, lowest cost"
		}
	].map((model) => ({
		...CLAUDE_EFFORT,
		...model
	}));
	else return [{
		displayName: "Custom Model",
		id: "custom-model",
		...CLAUDE_EFFORT
	}];
}
function getDefaultModel(agentType, login) {
	if (agentType === "cursor") return `${CURSOR_MODEL_PREFIX}composer-2.5`;
	if (agentType === "codex") return "gpt-6.1-terra";
	if (login === "subscription" || login === "api-key") return "claude-opus-5-6";
	else return "custom-model";
}
function mapCanvasModelsToThirdParty(agentType, login, canvasModelID) {
	if (!canvasModelID) return getDefaultModel(agentType, login);
	if (agentType === "codex") {
		if (canvasModelID === "claude-5.5-haiku" || canvasModelID === "claude-4.5-haiku") return "gpt-6-luna";
		else if (canvasModelID === "claude-4.6-sonnet") return "gpt-6-luna";
		else if (canvasModelID === "claude-4.6-opus") return "gpt-6.1-terra";
		else return canvasModelID;
	}
	if (login === "subscription" || login === "api-key") switch (canvasModelID) {
		case "claude-5.5-haiku": return "claude-haiku-5-5";
		case "claude-4.5-haiku": return "claude-haiku-4-5";
		case "claude-5-sonnet": return "claude-sonnet-5";
		case "claude-5.6-sonnet": return "claude-sonnet-5-6";
		case "claude-5.5-sonnet":
		case "claude-4.5-sonnet":
		case "claude-4.6-sonnet": return "claude-sonnet-5-5";
		case "claude-5.6-opus": return "claude-opus-5-6";
		case "claude-5-opus": return "claude-opus-5";
		case "claude-5.5-opus":
		case "claude-4.5-opus":
		case "claude-4.6-opus":
		case "claude-4.7-opus":
		case "claude-4.8-opus": return "claude-opus-5-5";
		case "claude-5-fable":
		case "claude-fable-5-1": return "claude-fable-5-2";
		default: return canvasModelID;
	}
	else return "custom-model";
}
function getAgentTypeFromModelID(modelID) {
	if (modelID.startsWith("cursor;")) return { agentType: "cursor" };
	else if (modelID.startsWith("claude-") || modelID === "custom-model") return { agentType: "claude" };
	else if (modelID.startsWith("gpt-")) return { agentType: "codex" };
	else {
		const [_type, provider, _id] = modelID.split(";");
		return {
			agentType: "pi",
			provider
		};
	}
}
function parseToolName(fullName) {
	return fullName.split("__").pop();
}
function getDefaultAgentConfig() {
	const claudeModels = getSupportedModels("claude", "subscription");
	const codexModels = getSupportedModels("codex", "subscription");
	const cursorModels = getSupportedModels("cursor", "api-key");
	return {
		claude: {
			loginType: "subscription",
			apiKeyStored: false,
			defaultModel: getDefaultModel("claude", "subscription"),
			supportedModels: claudeModels
		},
		codex: {
			loginType: "subscription",
			apiKeyStored: false,
			defaultModel: getDefaultModel("codex", "subscription"),
			supportedModels: codexModels
		},
		cursor: {
			loginType: "api-key",
			apiKeyStored: false,
			useHttp1: false,
			defaultModel: getDefaultModel("cursor", "api-key"),
			supportedModels: cursorModels
		},
		pi: [],
		allSupportedModels: [
			...claudeModels,
			...codexModels,
			...cursorModels
		]
	};
}
function isModelNameSupported(modelName) {
	const modelNameNormalized = normalizeModelName(modelName);
	return ALLOWED_MODEL_NAMES.some((allowedName) => modelNameNormalized.includes(normalizeModelName(allowedName)));
}
function fileAttachmentTempPath(file) {
	switch (file.type) {
		case "image":
		case "path": return file.isTemp ? file.path : void 0;
		case "text":
		case "pdf": return;
		default: throw new Error(`Unknown attachment ${file}`);
	}
}
const TOOL_TIMEOUTS_MS = { import_website: 6e5 };
const START_TASK_TOOL = "start_task";
const OPEN_CANVAS_TOOL = "open_canvas";
function agentSupportsSteering(agentType) {
	return agentType === "claude" || agentType === "pi";
}
//#endregion
//#region src/app-state.ts
function formatAppState(state) {
	return ["# Current App State", ...[{
		title: "Open Documents",
		lines: documentLines(state)
	}, {
		title: "Capabilities",
		lines: capabilityLines(state)
	}].filter((section) => section.lines.length > 0).map((section) => [`## ${section.title}`, ...section.lines].join("\n"))].join("\n\n");
}
function documentLines({ documents }) {
	if (documents.length === 0) return ["- No document is open."];
	const documentsByFocus = [...documents].sort((a, b) => (b.focusedAt ?? 0) - (a.focusedAt ?? 0));
	const [first] = documentsByFocus;
	const mostRecentlyFocused = first.focusedAt != null ? first : void 0;
	return documentsByFocus.map((document) => {
		const focus = document === mostRecentlyFocused ? " (most recently focused)" : "";
		return `- \`${document.uri}\`: ${document.name}${focus}`;
	});
}
function capabilityLines({ isSignedIn, shouldAgentMakeImages }) {
	if (shouldAgentMakeImages) return ["- Generate: unavailable. Create images with your own tools instead."];
	if (!isSignedIn) return ["- Generate: unavailable until the user signs in to pen.dev. Create images with your own tools instead."];
	return [];
}
//#endregion
//#region src/browser-import/browser-view.ts
/** The viewports the Browser sidebar cycles through. */
const BROWSER_VIEW_DEVICE_PRESETS = [
	{
		id: "responsive",
		label: "Desktop (Responsive)",
		platform: "desktop",
		mobile: false
	},
	{
		id: "phone",
		label: "Phone",
		width: 390,
		height: 844,
		platform: "ios",
		mobile: true,
		model: "iPhone"
	},
	{
		id: "tablet-landscape",
		label: "Tablet",
		width: 1180,
		height: 820,
		platform: "ios",
		mobile: true,
		model: "iPad"
	}
];
function getBrowserViewDevicePreset(id) {
	return BROWSER_VIEW_DEVICE_PRESETS.find((preset) => preset.id === id) ?? BROWSER_VIEW_DEVICE_PRESETS[0];
}
function hasBrowserViewDeviceViewport(device) {
	return device.width !== void 0 && device.height !== void 0;
}
const BROWSER_VIEW_ZOOM_DEFAULT = .5;
/** Lower fit-to-panel scale used by named device previews. */
const BROWSER_VIEW_DEVICE_ZOOM_MIN = .1;
const BROWSER_VIEW_ZOOM_MIN = .25;
const BROWSER_VIEW_ZOOM_MAX = 1.5;
function getBrowserViewMinZoom(deviceId) {
	return hasBrowserViewDeviceViewport(getBrowserViewDevicePreset(deviceId)) ? BROWSER_VIEW_DEVICE_ZOOM_MIN : BROWSER_VIEW_ZOOM_MIN;
}
function clampBrowserViewZoom(deviceId, zoom) {
	return Math.min(BROWSER_VIEW_ZOOM_MAX, Math.max(getBrowserViewMinZoom(deviceId), zoom));
}
//#endregion
//#region src/browser-import/remote-assets.ts
const BROWSER_IMPORT_IMAGE_FORMATS = /* @__PURE__ */ new Set([
	"avif",
	"bmp",
	"gif",
	"ico",
	"jpg",
	"png",
	"svg",
	"webp"
]);
const BROWSER_IMPORT_FONT_FORMATS = /* @__PURE__ */ new Set([
	"otf",
	"ttf",
	"woff",
	"woff2"
]);
const SKIA_IMAGE_FORMATS = /* @__PURE__ */ new Set([
	"png",
	"jpg",
	"gif",
	"webp",
	"bmp",
	"svg"
]);
function browserImportAssetMime(format) {
	switch (format) {
		case "jpg": return "image/jpeg";
		case "svg": return "image/svg+xml";
		case "ico": return "image/x-icon";
		case "avif":
		case "bmp":
		case "gif":
		case "png":
		case "webp": return `image/${format}`;
		case "otf":
		case "ttf":
		case "woff":
		case "woff2": return `font/${format}`;
	}
}
function browserImportAssetFileName(url, format, name) {
	let base = name ?? "";
	if (!base && !url.startsWith("data:")) try {
		base = decodeURIComponent(new URL(url).pathname.split("/").pop() ?? "");
	} catch {}
	base = base.replace(/\.[a-z0-9]+$/i, "").replace(/[/\\:*?"<>|]/g, "").trim().slice(0, 80);
	return `${base || "browser-import"}.${format}`;
}
//#endregion
//#region src/browser-import/clipboard.ts
const BROWSER_IMPORT_CLIPBOARD_VERSION = 1;
const BROWSER_IMPORT_CLIPBOARD_MIME_TYPE = "web application/vnd.pen.dev.browser-import+json";
const isObject = (value) => typeof value === "object" && value !== null && !Array.isArray(value);
const isNumber = (value) => typeof value === "number" && Number.isFinite(value);
const isOptionalString = (value) => value === void 0 || typeof value === "string";
const isOptionalBoolean = (value) => value === void 0 || typeof value === "boolean";
function isRect(value) {
	return isObject(value) && isNumber(value.x) && isNumber(value.y) && isNumber(value.w) && isNumber(value.h);
}
function isStringRecord(value) {
	return isObject(value) && Object.values(value).every((entry) => typeof entry === "string");
}
function isOptionalSize(value) {
	return value === void 0 || isObject(value) && isNumber(value.w) && isNumber(value.h);
}
function isOptionalPoint(value) {
	return value === void 0 || isObject(value) && isNumber(value.x) && isNumber(value.y);
}
function hasValidNodeFields(value) {
	return typeof value.tag === "string" && isRect(value.rect) && isStringRecord(value.style) && Array.isArray(value.children) && isOptionalString(value.componentName) && isOptionalSize(value.box) && (value.styleScale === void 0 || isNumber(value.styleScale)) && (value.dataset === void 0 || isStringRecord(value.dataset)) && isOptionalString(value.htmlId) && isOptionalString(value.href) && isOptionalString(value.inputType) && isOptionalString(value.text) && isOptionalBoolean(value.isTextLeaf) && (value.textRect === void 0 || isRect(value.textRect)) && isOptionalString(value.imageSrc) && isOptionalString(value.svgSource) && isOptionalString(value.maskSrc) && isOptionalBoolean(value.rasterize) && isOptionalString(value.embedSrc) && (value.captureRect === void 0 || isRect(value.captureRect)) && isOptionalPoint(value.scroll) && isOptionalBoolean(value.enabled);
}
function isDomSnapshotNode(value) {
	if (!isObject(value)) return false;
	const pending = [value];
	while (pending.length > 0) {
		const node = pending.pop();
		if (!node || !hasValidNodeFields(node)) return false;
		for (const child of node.children) {
			if (!isObject(child)) return false;
			pending.push(child);
		}
	}
	return true;
}
function isFontFace(value) {
	return isObject(value) && typeof value.family === "string" && typeof value.src === "string" && isOptionalString(value.weight) && isOptionalString(value.style);
}
function isDomSnapshot(value) {
	return isObject(value) && typeof value.url === "string" && isObject(value.viewport) && isNumber(value.viewport.w) && isNumber(value.viewport.h) && (value.documentHeight === void 0 || isNumber(value.documentHeight) && value.documentHeight > 0) && isNumber(value.dpr) && isDomSnapshotNode(value.root) && isOptionalString(value.pageBackground) && (value.fontFaces === void 0 || Array.isArray(value.fontFaces) && value.fontFaces.every(isFontFace)) && isOptionalBoolean(value.truncated);
}
function isHttpUrl(value) {
	try {
		const url = new URL(value);
		return url.protocol === "http:" || url.protocol === "https:";
	} catch {
		return false;
	}
}
function isClipboardAsset(value) {
	return isObject(value) && typeof value.url === "string" && (isHttpUrl(value.url) || value.url.startsWith("sprite:")) && typeof value.contentType === "string" && typeof value.base64 === "string" && isOptionalString(value.name);
}
function encodeAsset(asset) {
	return {
		base64: bytesToBase64(new Uint8Array(asset.fileContents)),
		contentType: browserImportAssetMime(asset.format),
		name: asset.name,
		url: asset.url
	};
}
function serializeBrowserImportClipboardData(snapshot, assets = {
	fonts: [],
	images: []
}) {
	if (!isDomSnapshot(snapshot)) throw new Error("Cannot copy an invalid browser import snapshot.");
	if (assets.fonts.some((asset) => !BROWSER_IMPORT_FONT_FORMATS.has(asset.format)) || assets.images.some((asset) => !BROWSER_IMPORT_IMAGE_FORMATS.has(asset.format))) throw new Error("Cannot copy invalid browser import assets.");
	const data = {
		fonts: assets.fonts.filter((asset) => !asset.url.startsWith("data:")).map(encodeAsset),
		images: assets.images.map(encodeAsset),
		snapshot,
		version: 1
	};
	return JSON.stringify(data);
}
function parseBrowserImportClipboardData(text) {
	let value;
	try {
		value = JSON.parse(text);
	} catch {
		throw new Error("The browser import payload is not valid JSON.");
	}
	if (!isObject(value)) throw new Error("The browser import payload is malformed.");
	if (value.version !== 1) throw new Error("This browser import uses an unsupported version.");
	if (!isDomSnapshot(value.snapshot)) throw new Error("The browser import snapshot is invalid.");
	const fonts = decodeAssets(value.fonts, fontFormatFromMime);
	const images = decodeAssets(value.images, imageFormatFromMime);
	if (!fonts || !images) throw new Error("The browser import assets are invalid.");
	return {
		fonts,
		images,
		snapshot: value.snapshot
	};
}
function decodeAssets(value, formatFromMime) {
	if (!Array.isArray(value)) return;
	const assets = [];
	for (const entry of value) {
		if (!isClipboardAsset(entry)) return;
		const format = formatFromMime(entry.contentType);
		if (!format) return;
		assets.push({
			fileContents: bytesFromBase64(entry.base64).buffer,
			format,
			name: entry.name,
			success: true,
			url: entry.url
		});
	}
	return assets;
}
//#endregion
//#region src/browser-import/css-background-sprite.ts
/**
* Returns the intrinsic-pixel crop of `intrinsic` that the element paints,
* or `undefined` when the background isn't a clipped sprite (the whole
* image fits in the box, or size/position don't clip).
*/
function cssBackgroundBounds(box, style, intrinsic) {
	if (box.width <= 0 || box.height <= 0 || intrinsic.width <= 0 || intrinsic.height <= 0) return;
	const layer = spriteUrlLayer(style);
	let sized = resolveBackgroundSize(intrinsic, box, layer.backgroundSize);
	let pos = resolveBackgroundPosition(sized, box, layer.backgroundPosition);
	if ((pos.x < -.5 || pos.y < -.5) && sized.width <= box.width + 1 && sized.height <= box.height + 1 && (intrinsic.width > box.width + 1 || intrinsic.height > box.height + 1)) {
		const s = intrinsic.width > 0 ? box.width / intrinsic.width : 1;
		sized = {
			width: box.width,
			height: round(intrinsic.height * s)
		};
		pos = resolveBackgroundPosition(sized, box, layer.backgroundPosition);
	}
	if (sized.width <= box.width + 1 && sized.height <= box.height + 1 && pos.x >= -.5 && pos.y >= -.5) return;
	const crop = cropFromSizedPosition(intrinsic, box, sized, pos);
	if (!crop) return;
	if (crop.x <= 1 && crop.y <= 1 && crop.width >= intrinsic.width - 1 && crop.height >= intrinsic.height - 1) return;
	return crop;
}
function cropFromSizedPosition(intrinsic, box, sized, pos) {
	if (sized.width < 1 || sized.height < 1) return;
	const sx = intrinsic.width / sized.width;
	const sy = intrinsic.height / sized.height;
	const cropX = -pos.x * sx;
	const cropY = -pos.y * sy;
	const cropW = box.width * sx;
	const cropH = box.height * sy;
	const x = Math.max(0, cropX);
	const y = Math.max(0, cropY);
	const right = Math.min(intrinsic.width, cropX + cropW);
	const bottom = Math.min(intrinsic.height, cropY + cropH);
	const width = right - x;
	const height = bottom - y;
	if (width < 1 || height < 1) return;
	return {
		x: round(x),
		y: round(y),
		width: round(width),
		height: round(height)
	};
}
/** Pick size/position/repeat for the first URL background layer. */
function backgroundUrlLayerStyle(style) {
	return spriteUrlLayer(style);
}
function spriteUrlLayer(style) {
	const images = splitCssList(style.backgroundImage ?? "");
	let urlIndex = 0;
	for (let i = 0; i < images.length; i++) if (images[i].includes("url(")) {
		urlIndex = i;
		break;
	}
	const pick = (value, fallback) => {
		const layers = splitCssList(value ?? fallback);
		return layers.length > 0 ? layers[urlIndex % layers.length] : fallback;
	};
	return {
		backgroundSize: pick(style.backgroundSize, "auto"),
		backgroundPosition: pick(style.backgroundPosition, "0% 0%"),
		backgroundRepeat: pick(style.backgroundRepeat, "repeat")
	};
}
function splitCssList(value) {
	const raw = value.trim();
	if (!raw) return [];
	const parts = [];
	let depth = 0;
	let start = 0;
	for (let i = 0; i < raw.length; i++) {
		const ch = raw[i];
		if (ch === "(") depth++;
		else if (ch === ")") depth = Math.max(0, depth - 1);
		else if (ch === "," && depth === 0) {
			parts.push(raw.slice(start, i).trim());
			start = i + 1;
		}
	}
	parts.push(raw.slice(start).trim());
	return parts.filter((p) => p.length > 0);
}
function resolveBackgroundSize(intrinsic, box, backgroundSize) {
	const raw = (backgroundSize ?? "auto").trim().toLowerCase();
	if (raw === "cover") {
		const s = Math.max(box.width / intrinsic.width, box.height / intrinsic.height);
		return {
			width: round(intrinsic.width * s),
			height: round(intrinsic.height * s)
		};
	}
	if (raw === "contain") {
		const s = Math.min(box.width / intrinsic.width, box.height / intrinsic.height);
		return {
			width: round(intrinsic.width * s),
			height: round(intrinsic.height * s)
		};
	}
	const parts = splitCssBackgroundTokens(raw);
	const parseAxis = (token, boxAxis, intrinsicAxis) => {
		if (!token || token === "auto") return intrinsicAxis;
		const resolved = resolveCssPositionToken(token, boxAxis);
		return resolved !== void 0 ? round(resolved) : intrinsicAxis;
	};
	if (parts.length === 1) {
		if (parts[0] === "auto") return {
			width: intrinsic.width,
			height: intrinsic.height
		};
		const w = parseAxis(parts[0], box.width, intrinsic.width);
		const s = intrinsic.width > 0 ? w / intrinsic.width : 1;
		return {
			width: w,
			height: round(intrinsic.height * s)
		};
	}
	const wAuto = !parts[0] || parts[0] === "auto";
	const hAuto = !parts[1] || parts[1] === "auto";
	if (wAuto && hAuto) return {
		width: intrinsic.width,
		height: intrinsic.height
	};
	if (!wAuto && hAuto) {
		const w = parseAxis(parts[0], box.width, intrinsic.width);
		const s = intrinsic.width > 0 ? w / intrinsic.width : 1;
		return {
			width: w,
			height: round(intrinsic.height * s)
		};
	}
	if (wAuto && !hAuto) {
		const h = parseAxis(parts[1], box.height, intrinsic.height);
		const s = intrinsic.height > 0 ? h / intrinsic.height : 1;
		return {
			width: round(intrinsic.width * s),
			height: h
		};
	}
	return {
		width: parseAxis(parts[0], box.width, intrinsic.width),
		height: parseAxis(parts[1], box.height, intrinsic.height)
	};
}
function resolveBackgroundPosition(size, box, backgroundPosition) {
	const parts = splitCssBackgroundTokens((backgroundPosition ?? "0% 0%").trim().toLowerCase());
	const axis = (value, boxAxis, sizeAxis) => round(resolveCssPositionToken(value, boxAxis - sizeAxis) ?? 0);
	if (parts.length === 1) return {
		x: axis(parts[0], box.width, size.width),
		y: round((box.height - size.height) / 2)
	};
	return {
		x: axis(parts[0], box.width, size.width),
		y: axis(parts[1], box.height, size.height)
	};
}
/** Split a computed background value on spaces outside parentheses. */
function splitCssBackgroundTokens(value) {
	const tokens = [];
	let depth = 0;
	let current = "";
	for (const char of value.trim()) {
		if (char === "(") depth++;
		if (char === ")") depth--;
		if (depth === 0 && /\s/.test(char)) {
			if (current) tokens.push(current);
			current = "";
		} else current += char;
	}
	if (current) tokens.push(current);
	return tokens;
}
/**
* Resolve one computed `background-position` token to px. `free` is the box
* size minus the image size on that axis, which percentages resolve against.
* Handles the `calc(50% + 2px)` form computed styles keep for mixed units.
*/
function resolveCssPositionToken(token, free) {
	const calc = token.match(/^calc\((.*)\)$/);
	const body = calc ? calc[1] : token;
	if (/[*/(]/.test(body)) return;
	let total = 0;
	let matched = false;
	for (const term of body.matchAll(/([+-])?\s*(\d*\.?\d+)(px|%)?/g)) {
		const value = Number.parseFloat(term[2]) * (term[1] === "-" ? -1 : 1);
		total += term[3] === "%" ? value / 100 * free : value;
		matched = true;
	}
	return matched && Number.isFinite(total) ? total : void 0;
}
function round(n) {
	return Math.round(n * 100) / 100;
}
//#endregion
//#region src/browser-import/css-filter.ts
const CSS_COLOR_FILTER_NAMES = /* @__PURE__ */ new Set([
	"invert",
	"grayscale",
	"brightness",
	"contrast",
	"saturate",
	"sepia",
	"hue-rotate",
	"opacity"
]);
/** Parse top-level CSS filter functions, including nested argument functions. */
function parseCssFilterFunctions(filter) {
	if (!filter || filter === "none") return [];
	const functions = [];
	let i = 0;
	while (i < filter.length) {
		while (i < filter.length && /\s/.test(filter[i])) i++;
		if (i >= filter.length) break;
		const nameStart = i;
		while (i < filter.length && /[a-zA-Z0-9_-]/.test(filter[i])) i++;
		const name = filter.slice(nameStart, i);
		if (!name || filter[i] !== "(") {
			while (i < filter.length && !/\s/.test(filter[i])) i++;
			continue;
		}
		const argsStart = i + 1;
		let depth = 0;
		for (; i < filter.length; i++) if (filter[i] === "(") depth++;
		else if (filter[i] === ")" && --depth === 0) {
			functions.push({
				name,
				args: filter.slice(argsStart, i),
				raw: filter.slice(nameStart, i + 1)
			});
			i++;
			break;
		}
	}
	return functions;
}
function cssColorFilterFragment(filter) {
	const functions = parseCssFilterFunctions(filter).filter((fn) => CSS_COLOR_FILTER_NAMES.has(fn.name)).map((fn) => fn.raw);
	return functions.length > 0 ? functions.join(" ") : void 0;
}
//#endregion
//#region src/browser-import/handoff.ts
const BROWSER_IMPORT_CHUNK_LENGTH = 262144;
const BROWSER_IMPORT_MAX_LENGTH = 268435456;
const BROWSER_IMPORT_TIMEOUT_MS = 3e4;
function receiveBrowserImport(port, importPayload, onFinished) {
	const chunks = [];
	let length = 0;
	let importing = false;
	let disposed = false;
	let keepAlive;
	let timer = setTimeout(fail, BROWSER_IMPORT_TIMEOUT_MS);
	function dispose() {
		disposed = true;
		clearTimeout(timer);
		clearInterval(keepAlive);
		chunks.length = 0;
		port.onMessage.removeListener(onMessage);
		port.onDisconnect.removeListener(fail);
		port.disconnect();
	}
	function fail() {
		if (disposed) return;
		dispose();
		onFinished(false);
	}
	function requestChunk() {
		port.postMessage({
			type: "next",
			offset: length
		});
	}
	async function complete() {
		importing = true;
		keepAlive = setInterval(() => {
			try {
				port.postMessage({ type: "importing" });
			} catch {
				fail();
			}
		}, BROWSER_IMPORT_TIMEOUT_MS / 3);
		const serialized = chunks.join("");
		chunks.length = 0;
		const success = await importPayload(serialized).catch(() => false);
		if (disposed) return;
		try {
			port.postMessage({
				type: "result",
				success
			});
		} finally {
			dispose();
			onFinished(success);
		}
	}
	function onMessage(message) {
		if (disposed) return;
		if (importing || !message || typeof message !== "object" || !("type" in message)) {
			fail();
			return;
		}
		clearTimeout(timer);
		timer = setTimeout(fail, BROWSER_IMPORT_TIMEOUT_MS);
		try {
			if (message.type === "chunk" && "offset" in message && message.offset === length && "data" in message && typeof message.data === "string" && message.data.length > 0 && message.data.length <= 262144 && length + message.data.length <= 268435456) {
				chunks.push(message.data);
				length += message.data.length;
				requestChunk();
			} else if (message.type === "end") {
				clearTimeout(timer);
				complete().catch(fail);
			} else fail();
		} catch {
			fail();
		}
	}
	port.onMessage.addListener(onMessage);
	port.onDisconnect.addListener(fail);
	try {
		requestChunk();
	} catch {
		fail();
	}
	return dispose;
}
//#endregion
//#region src/browser-import/svg-sprite-crop.ts
/**
* Extract the nested SVG tile that best overlaps a sprite crop.
* Returns `undefined` for flat atlases so callers can raster-crop them.
*/
function cropSvgSpriteMarkup(markup, crop) {
	if (crop.width < 1 || crop.height < 1) return void 0;
	const tiles = listNestedSvgTiles(markup);
	if (tiles.length === 0) return void 0;
	let best;
	for (const tile of tiles) {
		const area = intersectionArea(tile, crop);
		if (area <= 0) continue;
		if (!best || area > best.area) best = {
			tile,
			area
		};
	}
	if (!best) return void 0;
	const cropArea = crop.width * crop.height;
	if (best.area < cropArea * .5 && best.area < best.tile.w * best.tile.h * .5) return;
	return standaloneNestedSvg(best.tile.markup);
}
function intersectionArea(tile, crop) {
	const left = Math.max(tile.x, crop.x);
	const top = Math.max(tile.y, crop.y);
	const right = Math.min(tile.x + tile.w, crop.x + crop.width);
	const bottom = Math.min(tile.y + tile.h, crop.y + crop.height);
	return Math.max(0, right - left) * Math.max(0, bottom - top);
}
function listNestedSvgTiles(markup) {
	const rootOpen = markup.match(/<svg\b[^>]*>/i);
	if (!rootOpen || rootOpen.index == null) return [];
	const bodyStart = rootOpen.index + rootOpen[0].length;
	const rootClose = markup.lastIndexOf("</svg>");
	if (rootClose <= bodyStart) return [];
	const body = markup.slice(bodyStart, rootClose);
	const tiles = [];
	let i = 0;
	while (i < body.length) {
		const openRel = body.slice(i).search(/<svg\b/i);
		if (openRel < 0) break;
		const openStart = i + openRel;
		const openEnd = body.indexOf(">", openStart);
		if (openEnd < 0) break;
		const openTag = body.slice(openStart, openEnd + 1);
		const closeEnd = findMatchingSvgClose(body, openEnd + 1);
		if (closeEnd < 0) break;
		const tileMarkup = body.slice(openStart, closeEnd);
		const attrs = parseSvgOpenAttrs(openTag);
		const w = attrs.width;
		const h = attrs.height;
		if (w != null && h != null && w > 0 && h > 0) tiles.push({
			x: attrs.x ?? 0,
			y: attrs.y ?? 0,
			w,
			h,
			markup: tileMarkup
		});
		i = closeEnd;
	}
	return tiles;
}
function findMatchingSvgClose(body, from) {
	let depth = 1;
	let i = from;
	while (i < body.length && depth > 0) {
		const nextOpen = body.slice(i).search(/<svg\b/i);
		const nextClose = body.slice(i).search(/<\/svg>/i);
		if (nextClose < 0) return -1;
		if (nextOpen >= 0 && nextOpen < nextClose) {
			depth++;
			i += nextOpen + 4;
			continue;
		}
		depth--;
		i += nextClose + 6;
		if (depth === 0) return i;
	}
	return -1;
}
function parseSvgOpenAttrs(openTag) {
	const num = (name) => {
		const m = openTag.match(new RegExp(`\\b${name}\\s*=\\s*["']([^"']+)["']`, "i"));
		if (!m) return void 0;
		const n = Number.parseFloat(m[1]);
		return Number.isFinite(n) ? n : void 0;
	};
	return {
		x: num("x"),
		y: num("y"),
		width: num("width"),
		height: num("height")
	};
}
function standaloneNestedSvg(tileMarkup) {
	let out = tileMarkup.trim();
	out = out.replace(/\s\bx\s*=\s*["'][^"']*["']/i, "");
	out = out.replace(/\s\by\s*=\s*["'][^"']*["']/i, "");
	out = out.replace(/\bxlink:href\s*=/gi, "href=");
	out = out.replace(/\sxmlns:xlink\s*=\s*["'][^"']*["']/i, "");
	if (!/\sxmlns\s*=/i.test(out)) out = out.replace(/<svg\b/i, "<svg xmlns=\"http://www.w3.org/2000/svg\"");
	if (!out.startsWith("<?xml")) out = `<?xml version="1.0" encoding="UTF-8"?>${out}`;
	return out;
}
/** Intrinsic size from the root `<svg>` width/height or viewBox. */
function svgRootIntrinsicSize(markup) {
	const open = markup.match(/<svg\b[^>]*>/i)?.[0];
	if (!open) return void 0;
	const attrs = parseSvgOpenAttrs(open);
	if (attrs.width != null && attrs.height != null && attrs.width > 0 && attrs.height > 0) return {
		width: attrs.width,
		height: attrs.height
	};
	const vb = open.match(/\bviewBox\s*=\s*["']([^"']+)["']/i)?.[1];
	if (!vb) return void 0;
	const parts = vb.trim().split(/[\s,]+/).map(Number.parseFloat);
	if (parts.length >= 4 && Number.isFinite(parts[2]) && Number.isFinite(parts[3]) && parts[2] > 0 && parts[3] > 0) return {
		width: parts[2],
		height: parts[3]
	};
}
const SVG_IMAGE_HREF = /(<image\b[^>]*?\s(?:xlink:)?href\s*=\s*)(["'])(.*?)\2/gi;
/**
* Rewrite the `href` of every `<image>` in SVG markup. `resolve` gets the
* decoded URL and returns its replacement, or undefined to keep it.
*/
function rewriteSvgImageHrefs(markup, resolve) {
	return markup.replace(SVG_IMAGE_HREF, (match, head, quote, raw) => {
		const resolved = resolve(raw.replace(/&amp;/g, "&"));
		return resolved === void 0 ? match : `${head}${quote}${resolved.replace(/&/g, "&amp;")}${quote}`;
	});
}
/** The decoded `href` of every `<image>` in SVG markup. */
function svgImageHrefs(markup) {
	const urls = [];
	rewriteSvgImageHrefs(markup, (url) => {
		urls.push(url);
	});
	return urls;
}
//#endregion
//#region src/browser-previews.ts
const BROWSER_PREVIEW_URI_PREFIX = "pencil:browser-";
function browserPreviewURI(nodePath) {
	return `${BROWSER_PREVIEW_URI_PREFIX}${encodeURIComponent(nodePath)}`;
}
function browserPreviewNodePath(uriString) {
	return uriString.startsWith(BROWSER_PREVIEW_URI_PREFIX) ? decodeURIComponent(uriString.slice(15)) : void 0;
}
//#endregion
//#region src/bundled-documents.ts
const BUNDLED_URI_SCHEME = "pencil:";
const NEW_DOCUMENT_FILE_NAME = "untitled.pen";
let BundledDocumentCategory = /* @__PURE__ */ function(BundledDocumentCategory) {
	BundledDocumentCategory[BundledDocumentCategory["ComponentKit"] = 0] = "ComponentKit";
	BundledDocumentCategory[BundledDocumentCategory["DesignSystem"] = 1] = "DesignSystem";
	return BundledDocumentCategory;
}({});
const BUNDLED_DOCUMENTS = [
	{
		fileName: "pencil-shadcn.pen",
		title: "shadcn/ui",
		category: 0,
		thumbnail: "design-kit-shadcn"
	},
	{
		fileName: "pencil-heroui.pen",
		title: "HeroUI",
		category: 0,
		thumbnail: "design-kit-heroui"
	},
	{
		fileName: "pencil-halo.pen",
		title: "Halo",
		category: 1,
		thumbnail: "design-kit-halo"
	},
	{
		fileName: "pencil-lunaris.pen",
		title: "Lunaris",
		category: 1,
		thumbnail: "design-kit-lunaris"
	},
	{
		fileName: "pencil-nitro.pen",
		title: "Nitro",
		category: 1,
		thumbnail: "design-kit-nitro"
	}
];
function isBundledDocumentURI(uri) {
	return uri.startsWith(BUNDLED_URI_SCHEME);
}
function bundledDocumentFileName(uri) {
	if (isBundledDocumentURI(uri)) return uri.substring(7);
}
const BUNDLED_LIBRARY_PATTERN = /^[a-z0-9_-]+\.lib\.pen$/i;
/**
* The file name of a library that ships with pen.dev, like `lunaris.lib.pen`
* for `pencil:lunaris.lib.pen`. A document links to it instead of holding a
* copy, and a host's `read-file` reads it from the libraries it ships
* (`lib/pencil-editor/data`).
*/
function bundledLibraryFileName(uri) {
	const name = bundledDocumentFileName(uri);
	return name !== void 0 && BUNDLED_LIBRARY_PATTERN.test(name) ? name : void 0;
}
function findBundledDocument(fileName) {
	for (const bundled of BUNDLED_DOCUMENTS) if (bundled.fileName === fileName) return bundled;
}
function templateFileName(templateName) {
	if (templateName === "new") return;
	if (templateName.endsWith(".pen")) return templateName;
	return `pencil-${templateName}.pen`;
}
//#endregion
//#region src/consts.ts
/** Maximum duration a client can remain offline before forced sign-out. */
const MAX_OFFLINE_MS = 864e5;
/** How long the native app waits for browser-based sign-in to complete. */
const WEB_AUTH_TIMEOUT_MS = 3e5;
/** How long device-code (RFC 8628) sign-in may wait for browser confirmation. */
const WEB_AUTH_DEVICE_CODE_TIMEOUT_MS = 9e5;
/** Loopback OAuth callback path (RFC 8252); must match server redirect validation. */
const DEVICE_AUTH_LOCAL_CALLBACK_PATH = "/callback";
/**
* Sentinel redirect_uri for CLI out-of-band (paste-code) sign-in — not a real
* browser URL. Historical OAuth URN: `urn:` = name not location;
* `ietf:wg:oauth:2.0` = OAuth WG namespace; `oob` = deliver the auth code
* out-of-band (show it on web for the user to paste) instead of redirecting
* to a loopback callback.
*/
const DEVICE_AUTH_OOB_REDIRECT_URI = "urn:ietf:wg:oauth:2.0:oob";
/** Max dimensions for agent chat image attachments (editor canvas resize + CLI). */
const AGENT_IMAGE_ATTACHMENT_MAX_WIDTH = 1920;
const AGENT_IMAGE_ATTACHMENT_MAX_HEIGHT = 1080;
/** Shared snapshot archive file extension. */
const SHARE_EXTENSION = ".zip";
/** Allowed file extensions for workspace uploads / items. */
const WORKSPACE_ALLOWED_EXTENSIONS = [
	".md",
	".png",
	".jpg",
	".jpeg",
	SHARE_EXTENSION
];
const WORKSPACE_IMAGE_EXTENSIONS = [
	".png",
	".jpg",
	".jpeg"
];
function normalizeFileExtension(extension) {
	const trimmed = extension.trim().toLowerCase();
	if (!trimmed) return "";
	return trimmed.startsWith(".") ? trimmed : `.${trimmed}`;
}
function isWorkspaceAllowedExtension(extension) {
	return WORKSPACE_ALLOWED_EXTENSIONS.includes(normalizeFileExtension(extension));
}
function isWorkspaceImageExtension(extension) {
	return WORKSPACE_IMAGE_EXTENSIONS.includes(normalizeFileExtension(extension));
}
/**
* Extensions that can be attached to chat from a workspace.
* Workspace-allowed types except share zips (and never `.pen`, which is not
* uploadable to workspaces — use share links instead).
*/
function isWorkspaceChatAttachableExtension(extension) {
	const normalized = normalizeFileExtension(extension);
	return isWorkspaceAllowedExtension(normalized) && normalized !== ".zip";
}
/** Max dimensions for Open Graph preview images. */
const OG_PREVIEW_IMAGE_WIDTH = 1200;
const OG_PREVIEW_IMAGE_HEIGHT = 630;
//#endregion
//#region src/file-type.ts
/**
* ISO-BMFF signature: an `ftyp` box at offset 4 with the given brand at
* offset 8. The first 4 bytes are the box size, masked out.
*/
function isoBmff(brand) {
	const text = `ftyp${brand}`;
	const magic = /* @__PURE__ */ new Uint8Array(12);
	const mask = /* @__PURE__ */ new Uint8Array(12);
	for (let i = 0; i < text.length; i++) {
		magic[i + 4] = text.charCodeAt(i);
		mask[i + 4] = 255;
	}
	return {
		magic,
		mask
	};
}
const FILE_TYPES = [
	{
		magic: new Uint8Array([
			137,
			80,
			78,
			71,
			13,
			10,
			26,
			10
		]),
		mime: "image/png",
		ext: "png"
	},
	{
		magic: new Uint8Array([
			71,
			73,
			70,
			56,
			55,
			97
		]),
		mime: "image/gif",
		ext: "gif"
	},
	{
		magic: new Uint8Array([
			71,
			73,
			70,
			56,
			57,
			97
		]),
		mime: "image/gif",
		ext: "gif"
	},
	{
		magic: new Uint8Array([
			255,
			216,
			255
		]),
		mime: "image/jpeg",
		ext: "jpg"
	},
	{
		magic: new Uint8Array([
			82,
			73,
			70,
			70,
			0,
			0,
			0,
			0,
			87,
			69,
			66,
			80
		]),
		mask: new Uint8Array([
			255,
			255,
			255,
			255,
			0,
			0,
			0,
			0,
			255,
			255,
			255,
			255
		]),
		mime: "image/webp",
		ext: "webp"
	},
	{
		...isoBmff("avif"),
		mime: "image/avif",
		ext: "avif"
	},
	{
		...isoBmff("avis"),
		mime: "image/avif",
		ext: "avif"
	},
	{
		...isoBmff("heic"),
		mime: "image/heic",
		ext: "heic"
	},
	{
		...isoBmff("heix"),
		mime: "image/heic",
		ext: "heic"
	},
	{
		...isoBmff("hevc"),
		mime: "image/heic",
		ext: "heic"
	},
	{
		...isoBmff("mif1"),
		mime: "image/heif",
		ext: "heif"
	},
	{
		...isoBmff("msf1"),
		mime: "image/heif",
		ext: "heif"
	},
	{
		magic: new Uint8Array([
			0,
			0,
			1,
			0
		]),
		mime: "image/x-icon",
		ext: "ico"
	},
	{
		magic: new Uint8Array([
			37,
			80,
			68,
			70,
			45
		]),
		mime: "application/pdf",
		ext: "pdf"
	},
	{
		magic: new Uint8Array([66, 77]),
		mime: "image/bmp",
		ext: "bmp"
	}
];
function compareMagic(input, magic, mask) {
	if (input.length < magic.length) return false;
	for (let i = 0; i < magic.length; i++) {
		if (mask && mask[i] === 0) continue;
		if (magic[i] !== input[i]) return false;
	}
	return true;
}
function detectFileType(input) {
	for (const item of FILE_TYPES) if (compareMagic(input, item.magic, item.mask)) return item;
}
function fileTypeForMime(mime) {
	const normalized = mime.trim().toLowerCase();
	for (const item of FILE_TYPES) if (item.mime === normalized) return item;
}
function fileTypeForExtension(extension) {
	let normalized = extension.trim().toLowerCase();
	if (normalized.startsWith(".")) normalized = normalized.slice(1);
	if (normalized === "jpeg") normalized = "jpg";
	for (const item of FILE_TYPES) if (item.ext === normalized) return item;
}
//#endregion
//#region src/chat-attachments.ts
const MAX_ATTACHMENT_BYTES = 20971520;
const MAX_COPIED_ATTACHMENT_BYTES = 104857600;
const MAX_IMAGE_ATTACHMENT_BASE64_BYTES = 5242880;
var AttachmentError = class extends Error {
	constructor(message) {
		super(message);
		this.name = "AttachmentError";
	}
};
async function createInlineAttachment(name, bytes, createImage) {
	if (bytes.length > 20971520) return;
	const mime = detectFileType(bytes)?.mime;
	if (mime === "application/pdf") return {
		type: "pdf",
		name,
		data: bytesToBase64(bytes)
	};
	if (mime != null) {
		if (isAgentImageMime(mime)) return createImage(name, bytes, mime);
		return;
	}
	if (isText(bytes)) return {
		type: "text",
		name,
		content: new TextDecoder().decode(bytes)
	};
}
function noPathAttachmentError(name) {
	return new AttachmentError(`${name} can't be attached here. Only images, PDFs, and text files up to ${megabytes(MAX_ATTACHMENT_BYTES)} MB can.`);
}
function tooLargeToCopyError(name) {
	return new AttachmentError(`${name} is larger than ${megabytes(MAX_COPIED_ATTACHMENT_BYTES)} MB. Attach it from a file on disk instead.`);
}
function undecodableImageError(name) {
	return new AttachmentError(`${name} couldn't be read as an image.`);
}
function checkResizedImageSize(name, byteLength) {
	if (base64Length(byteLength) > 5242880) throw new AttachmentError(`${name} is still larger than ${megabytes(MAX_IMAGE_ATTACHMENT_BASE64_BYTES)} MB after resizing.`);
}
function isAgentImageMime(mime) {
	switch (mime) {
		case "image/png":
		case "image/jpeg":
		case "image/gif":
		case "image/webp": return true;
		default: return false;
	}
}
function imageAttachmentFitsAsIs(width, height, byteLength) {
	return width <= 1920 && height <= 1080 && base64Length(byteLength) <= 5242880;
}
function fitImageAttachmentSize(width, height) {
	const scale = Math.min(1, AGENT_IMAGE_ATTACHMENT_MAX_WIDTH / width, AGENT_IMAGE_ATTACHMENT_MAX_HEIGHT / height);
	return {
		width: Math.max(1, Math.round(width * scale)),
		height: Math.max(1, Math.round(height * scale))
	};
}
function resizedImageMime(mime) {
	switch (mime) {
		case "image/png":
		case "image/jpeg":
		case "image/webp": return mime;
		case "image/gif": return "image/png";
		default: throw new Error(`Unknown image type ${mime}`);
	}
}
function base64Length(byteLength) {
	return Math.ceil(byteLength / 3) * 4;
}
function isText(bytes) {
	if (bytes.length === 0) return true;
	let controls = 0;
	for (let i = 0; i < bytes.length; i++) {
		const byte = bytes[i];
		if (byte === 0) return false;
		if (byte < 9 || byte > 13 && byte < 32) controls++;
	}
	try {
		new TextDecoder("utf-8", { fatal: true }).decode(bytes);
	} catch {
		return false;
	}
	return controls / bytes.length <= .3;
}
function megabytes(bytes) {
	return Math.round(bytes / 1048576);
}
//#endregion
//#region src/chat-sessions.ts
let ChatMessageUnavailable = /* @__PURE__ */ function(ChatMessageUnavailable) {
	ChatMessageUnavailable[ChatMessageUnavailable["TooLarge"] = 0] = "TooLarge";
	ChatMessageUnavailable[ChatMessageUnavailable["Unreadable"] = 1] = "Unreadable";
	return ChatMessageUnavailable;
}({});
function createConversationUsage() {
	return {
		inputTokens: 0,
		outputTokens: 0,
		cacheReadInputTokens: 0,
		cacheCreationInputTokens: 0,
		modelRequests: 0,
		totalCostUsd: 0,
		injectedContext: 0
	};
}
function addConversationUsage(total, usage) {
	total.inputTokens += usage.inputTokens;
	total.outputTokens += usage.outputTokens;
	total.cacheReadInputTokens += usage.cacheReadInputTokens;
	total.cacheCreationInputTokens += usage.cacheCreationInputTokens;
	total.modelRequests += usage.numTurns;
	total.totalCostUsd += usage.totalCostUsd;
	total.injectedContext += usage.injectedPromptTokensEstimate ?? 0;
	if (usage.skillDocsTokensEstimate !== void 0) total.skillDocs = usage.skillDocsTokensEstimate;
	if (usage.contextTokens !== void 0) {
		total.contextTokens = usage.contextTokens;
		total.contextWindow = usage.contextWindow;
	}
}
const CHAT_TITLE_MAX_LENGTH = 100;
function normalizeChatTitle(title) {
	return title.trim().slice(0, 100);
}
let ChatMessageDataKind = /* @__PURE__ */ function(ChatMessageDataKind) {
	ChatMessageDataKind[ChatMessageDataKind["ToolOutputImage"] = 0] = "ToolOutputImage";
	ChatMessageDataKind[ChatMessageDataKind["File"] = 1] = "File";
	return ChatMessageDataKind;
}({});
function handleChatSessions(ipc, store, options = {}) {
	ipc.handle("chat-active-conversation", () => options.activeConversationId?.());
	ipc.handle("chat-conversations", (request) => store.listConversations(request));
	ipc.handle("chat-messages", (request) => store.listMessages(request));
	ipc.handle("chat-conversation", (request) => store.getConversation(request));
	ipc.handle("chat-message-data", (request) => store.getMessageData(request));
	ipc.handle("chat-save", async (changes) => {
		changes.startingFile = options.startingFile?.();
		await store.saveChanges(changes);
		options.onSaved?.(changes.conversation);
		return changes.startingFile;
	});
	ipc.handle("chat-delete", (request) => store.deleteConversation(request));
}
const IMAGE_ATTACHMENT_TOKENS_ESTIMATE = 400;
const PDF_ATTACHMENT_TOKENS_ESTIMATE = 2e3;
function estimateChatSessionFileTokens(file) {
	switch (file.type) {
		case "text": return estimateTokensFromChars(file.content.length);
		case "image": return IMAGE_ATTACHMENT_TOKENS_ESTIMATE;
		case "pdf": return PDF_ATTACHMENT_TOKENS_ESTIMATE;
		case "path": return estimateTokensFromChars(file.path.length);
		case "omitted": return file.estimatedTokens;
		default: throw new Error(`Unknown attachment ${file}`);
	}
}
function chatSessionFileMime(file) {
	switch (file.type) {
		case "image": return file.source.media_type;
		case "text": return "text/plain";
		case "pdf": return "application/pdf";
		case "path": return file.mime;
		default: throw new Error(`Unknown attachment ${file}`);
	}
}
function omitChatSessionFile(file, request) {
	switch (file.type) {
		case "text":
		case "image":
		case "pdf":
		case "path": return {
			type: "omitted",
			name: file.name,
			originalType: file.type,
			hidden: file.hidden,
			estimatedTokens: estimateChatSessionFileTokens(file),
			storedFile: {
				request,
				mime: chatSessionFileMime(file)
			}
		};
		case "omitted": return file;
		default: throw new Error(`Unknown attachment ${file}`);
	}
}
const MAX_LOADED_MESSAGE_CHARS = 4194304;
const MAX_PAGE_MESSAGES = 200;
const MAX_PAGE_CHARS = 8388608;
function unavailableChatMessage(seq, reason) {
	let text;
	switch (reason) {
		case 0:
			text = "This message is too large to show.";
			break;
		case 1:
			text = "This message couldn't be read.";
			break;
		default: throw new Error(`Unknown unavailable reason ${reason}`);
	}
	return {
		id: `unavailable-${seq}`,
		role: "system",
		text,
		createdAt: 0,
		unavailable: reason
	};
}
function prepareStoredMessage(message, conversationId, seq) {
	let changed = false;
	const files = message.files;
	if (files != null) {
		for (let i = 0; i < files.length; i++) if (files[i].type !== "omitted") {
			files[i] = omitChatSessionFile(files[i], {
				conversationId,
				seq,
				kind: 1,
				index: i
			});
			changed = true;
		}
	}
	const images = collectToolOutputImages(message.toolUse?.output);
	for (let i = 0; i < images.length; i++) {
		images[i].data = "";
		images[i].chatImage = {
			conversationId,
			seq,
			kind: 0,
			index: i
		};
		changed = true;
	}
	return changed;
}
function restoreStoredData(message, stored) {
	const files = message.files;
	if (files != null) for (let i = 0; i < files.length; i++) {
		const file = files[i];
		if (file.type !== "omitted" || file.storedFile == null) continue;
		const storedFile = stored?.files?.[file.storedFile.request.index];
		if (storedFile != null && storedFile.type !== "omitted") files[i] = storedFile;
		else delete file.storedFile;
	}
	const storedImages = collectToolOutputImages(stored?.toolUse?.output);
	for (const image of collectToolOutputImages(message.toolUse?.output)) if (image.chatImage != null) {
		image.data = storedImages[image.chatImage.index]?.data ?? "";
		delete image.chatImage;
	}
}
function hasStoredDataReferences(json) {
	return json.includes("\"chatImage\"") || json.includes("\"storedFile\"");
}
function readStoredMessageData(message, request) {
	switch (request.kind) {
		case 0: return collectToolOutputImages(message?.toolUse?.output)[request.index]?.data;
		case 1: {
			const file = message?.files?.[request.index];
			if (file == null) return;
			switch (file.type) {
				case "image": return file.source.data;
				case "text": return file.content;
				case "pdf": return file.data;
				case "path": return file.path;
				case "omitted": return;
				default: throw new Error(`Unknown attachment ${file}`);
			}
		}
		default: {
			const missing = request.kind;
			throw new Error(`Unknown message data ${missing}`);
		}
	}
}
function collectToolOutputImages(output) {
	const images = [];
	collectToolOutputImagesAt(output, images, 0);
	return images;
}
const MAX_TOOL_OUTPUT_IMAGE_DEPTH = 4;
function collectToolOutputImagesAt(value, out, depth) {
	if (depth > MAX_TOOL_OUTPUT_IMAGE_DEPTH || value == null) return;
	if (typeof value !== "object") return;
	if (Array.isArray(value)) {
		for (const item of value) collectToolOutputImagesAt(item, out, depth + 1);
		return;
	}
	const block = value;
	if (block.type === "image") {
		if (block.source != null && typeof block.source.data === "string") {
			out.push(block.source);
			return;
		}
		if (typeof block.data === "string") {
			out.push(block);
			return;
		}
	}
	for (const key in block) collectToolOutputImagesAt(block[key], out, depth + 1);
}
//#endregion
//#region src/client-types.ts
let DocumentSource = /* @__PURE__ */ function(DocumentSource) {
	DocumentSource[DocumentSource["File"] = 0] = "File";
	DocumentSource[DocumentSource["RecoveredBackup"] = 1] = "RecoveredBackup";
	return DocumentSource;
}({});
let DocumentSaveResult = /* @__PURE__ */ function(DocumentSaveResult) {
	DocumentSaveResult[DocumentSaveResult["Saved"] = 0] = "Saved";
	DocumentSaveResult[DocumentSaveResult["NothingToSave"] = 1] = "NothingToSave";
	DocumentSaveResult[DocumentSaveResult["Cancelled"] = 2] = "Cancelled";
	DocumentSaveResult[DocumentSaveResult["DiskFull"] = 3] = "DiskFull";
	DocumentSaveResult[DocumentSaveResult["NotPermitted"] = 4] = "NotPermitted";
	DocumentSaveResult[DocumentSaveResult["ReadOnlyDisk"] = 5] = "ReadOnlyDisk";
	DocumentSaveResult[DocumentSaveResult["FolderMissing"] = 6] = "FolderMissing";
	DocumentSaveResult[DocumentSaveResult["FileInUse"] = 7] = "FileInUse";
	DocumentSaveResult[DocumentSaveResult["DocumentUnreadable"] = 8] = "DocumentUnreadable";
	DocumentSaveResult[DocumentSaveResult["WriteFailed"] = 9] = "WriteFailed";
	return DocumentSaveResult;
}({});
let DocumentKind = /* @__PURE__ */ function(DocumentKind) {
	DocumentKind[DocumentKind["File"] = 0] = "File";
	DocumentKind[DocumentKind["Managed"] = 1] = "Managed";
	DocumentKind[DocumentKind["Bundled"] = 2] = "Bundled";
	return DocumentKind;
}({});
let AttachDocumentKind = /* @__PURE__ */ function(AttachDocumentKind) {
	AttachDocumentKind[AttachDocumentKind["New"] = 0] = "New";
	AttachDocumentKind[AttachDocumentKind["Existing"] = 1] = "Existing";
	return AttachDocumentKind;
}({});
let CanvasLocation = /* @__PURE__ */ function(CanvasLocation) {
	CanvasLocation[CanvasLocation["Local"] = 0] = "Local";
	CanvasLocation[CanvasLocation["Cloud"] = 1] = "Cloud";
	return CanvasLocation;
}({});
let WorkspaceFolderChangeKind = /* @__PURE__ */ function(WorkspaceFolderChangeKind) {
	WorkspaceFolderChangeKind[WorkspaceFolderChangeKind["Clear"] = 0] = "Clear";
	WorkspaceFolderChangeKind[WorkspaceFolderChangeKind["Recent"] = 1] = "Recent";
	WorkspaceFolderChangeKind[WorkspaceFolderChangeKind["Choose"] = 2] = "Choose";
	return WorkspaceFolderChangeKind;
}({});
let GitRefKind = /* @__PURE__ */ function(GitRefKind) {
	GitRefKind[GitRefKind["Branch"] = 0] = "Branch";
	GitRefKind[GitRefKind["RemoteBranch"] = 1] = "RemoteBranch";
	GitRefKind[GitRefKind["Tag"] = 2] = "Tag";
	return GitRefKind;
}({});
let DocumentContentKind = /* @__PURE__ */ function(DocumentContentKind) {
	DocumentContentKind[DocumentContentKind["Text"] = 0] = "Text";
	DocumentContentKind[DocumentContentKind["URL"] = 1] = "URL";
	return DocumentContentKind;
}({});
const AGENT_CURSOR_SIZES = [
	"hidden",
	"small",
	"medium",
	"large"
];
//#endregion
//#region src/cloud-copy.ts
let CloudCopyStatus = /* @__PURE__ */ function(CloudCopyStatus) {
	CloudCopyStatus[CloudCopyStatus["Confirming"] = 0] = "Confirming";
	CloudCopyStatus[CloudCopyStatus["Running"] = 1] = "Running";
	CloudCopyStatus[CloudCopyStatus["Done"] = 2] = "Done";
	CloudCopyStatus[CloudCopyStatus["Failed"] = 3] = "Failed";
	CloudCopyStatus[CloudCopyStatus["Dismissed"] = 4] = "Dismissed";
	return CloudCopyStatus;
}({});
/** Whether a copy with this status is still under way. */
function isCloudCopyActive(status) {
	return status === 0 || status === 1;
}
/**
* Whether a document can be turned into a cloud file: a local `.pen` that is
* neither a library nor one of pen.dev's own.
*/
function canCopyToCloud(uri, kind) {
	const lower = uri.toLowerCase();
	return kind !== 2 && lower.startsWith("file:") && lower.endsWith(".pen") && !lower.endsWith(".lib.pen");
}
let CloudCopyFailure = /* @__PURE__ */ function(CloudCopyFailure) {
	CloudCopyFailure[CloudCopyFailure["Save"] = 0] = "Save";
	CloudCopyFailure[CloudCopyFailure["Read"] = 1] = "Read";
	CloudCopyFailure[CloudCopyFailure["Prepare"] = 2] = "Prepare";
	CloudCopyFailure[CloudCopyFailure["TooManyFiles"] = 3] = "TooManyFiles";
	CloudCopyFailure[CloudCopyFailure["Upload"] = 4] = "Upload";
	return CloudCopyFailure;
}({});
//#endregion
//#region src/uri.ts
var URI = class URI {
	scheme;
	authority;
	path;
	query;
	fragment;
	static uriRegex = /^([^:/?#]+:)?(\/\/[^/?#]*)?([^?#]*)(\?[^#]*)?(#.*)?$/;
	constructor(scheme, authority, path, query, fragment) {
		this.scheme = scheme;
		this.authority = authority;
		this.path = path;
		this.query = query;
		this.fragment = fragment;
	}
	static from(uri) {
		const matches = uri.match(URI.uriRegex);
		return matches ? new URI(matches[1], matches[2], matches[3], matches[4], matches[5]) : void 0;
	}
	get isRelative() {
		return this.scheme === void 0;
	}
	get isAbsolute() {
		return !this.isRelative;
	}
	get decodedPath() {
		return decodeURIComponent(this.path);
	}
	withBase(base) {
		if (base.isRelative) throw new Error("Base URI must be absolute!");
		let scheme;
		let authority;
		let path;
		let query;
		if (this.scheme !== void 0) {
			scheme = this.scheme;
			authority = this.authority;
			path = removeDotSegments(this.path);
			query = this.query;
		} else {
			if (this.authority !== void 0) {
				authority = this.authority;
				path = removeDotSegments(this.path);
				query = this.query;
			} else {
				if (this.path === "") {
					path = base.path;
					if (this.query !== void 0) query = this.query;
					else query = base.query;
				} else {
					if (this.path.startsWith("/")) path = removeDotSegments(this.path);
					else {
						path = mergePaths(this, base);
						path = removeDotSegments(path);
					}
					query = this.query;
				}
				authority = base.authority;
			}
			scheme = base.scheme;
		}
		return new URI(scheme, authority, path, query, this.fragment);
	}
	relativeTo(base) {
		if (this.isRelative || base.isRelative) throw new Error("Both URIs must be absolute!");
		if (this.scheme !== base.scheme || this.authority !== base.authority) return this;
		if (this.path === base.path) {
			if (this.query === base.query) return new URI(void 0, void 0, "", void 0, this.fragment);
			else if (this.query === void 0) {
				if (this.path === "" || !canBeginRelativeURIWithPath(this.path)) return new URI(void 0, this.authority, this.path, this.query, this.fragment);
				else return new URI(void 0, void 0, this.path, this.query, this.fragment);
			} else return new URI(void 0, void 0, "", this.query, this.fragment);
		} else if (this.path === "") return new URI(void 0, this.authority, this.path, this.query, this.fragment);
		else {
			const thisPathComponents = this.path.split("/");
			const basePathComponents = base.path.split("/");
			const relativePathComponents = [];
			let i = 0;
			while (i < thisPathComponents.length - 1 && i < basePathComponents.length - 1 && thisPathComponents[i] === basePathComponents[i]) i++;
			for (let j = i; j < basePathComponents.length - 1; j++) relativePathComponents.push("..");
			while (i < thisPathComponents.length) {
				relativePathComponents.push(thisPathComponents[i]);
				i++;
			}
			let relativePath = relativePathComponents.join("/");
			if (relativePath === "" || !canBeginRelativeURIWithPath(relativePath)) relativePath = `./${relativePath}`;
			return new URI(void 0, void 0, relativePath, this.query, this.fragment);
		}
	}
	toString() {
		return `${this.scheme ?? ""}${this.authority ?? ""}${this.path ?? ""}${this.query ?? ""}${this.fragment ?? ""}`;
	}
};
function canBeginRelativeURIWithPath(path) {
	if (path.startsWith("//")) return false;
	const colon = path.indexOf(":");
	if (colon < 0) return true;
	const slash = path.indexOf("/");
	if (slash < 0) return false;
	return slash < colon;
}
function mergePaths(uri, base) {
	if (base.authority !== void 0 && base.path === "") return `/${uri.path}`;
	else {
		const lastSlashIndex = base.path.lastIndexOf("/");
		return lastSlashIndex < 0 ? uri.path : base.path.substring(0, lastSlashIndex + 1).concat(uri.path);
	}
}
function removeDotSegments(path) {
	let result = "";
	while (path.length !== 0) if (path.startsWith("../")) path = path.substring(3);
	else if (path.startsWith("./")) path = path.substring(2);
	else if (path.startsWith("/./") || path === "/.") path = path.substring(2);
	else if (path.startsWith("/../") || path === "/..") {
		path = path.substring(3);
		const lastSlash = result.lastIndexOf("/");
		result = lastSlash < 0 ? "" : result.substring(0, lastSlash);
	} else if (path === "." || path === "..") path = "";
	else {
		const slash = path.indexOf("/", 1);
		if (slash === -1) {
			result += path;
			path = "";
		} else {
			result += path.substring(0, slash);
			path = path.substring(slash);
		}
	}
	return result;
}
function uriBasename(uri) {
	const pathComponents = uri.path.split("/");
	for (let i = pathComponents.length - 1; i >= 0; i--) if (pathComponents[i] !== "") return decodeURIComponent(pathComponents[i]);
	return "";
}
function uriDisplayString(uri, baseURI) {
	if (uri.isAbsolute && baseURI?.isAbsolute) uri = uri.relativeTo(baseURI);
	return (uri.scheme ?? baseURI?.scheme) === "file:" ? uri.decodedPath : uri.toString();
}
function uriStringDisplayString(uriString, baseURI) {
	const uri = URI.from(uriString);
	if (!uri) return uriString;
	return uriDisplayString(uri, baseURI);
}
function uriWithFilePath(path) {
	return URI.from((path.startsWith("/") ? "file://" : "").concat(path.split("/").map(encodeURIComponent).join("/")));
}
//#endregion
//#region src/cloud-document-uri.ts
/** Every cloud document stores its root `.pen` at this path. */
const CLOUD_DOCUMENT_ROOT_PATH = "design.pen";
const CLOUD_DOCUMENT_PATH_MAX_LENGTH = 1024;
const UUID_PATTERN = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const FORBIDDEN_PATH_CHARACTERS = /[\\\u0000-\u001f\u007f]/;
/**
* A path inside a cloud document: relative, `/`-separated, with no empty,
* `.` or `..` segment, and no backslash or control character.
*/
function isValidCloudDocumentPath(path) {
	if (path.length === 0 || path.length > 1024) return false;
	if (FORBIDDEN_PATH_CHARACTERS.test(path)) return false;
	return !path.split("/").some((s) => s === "" || s === "." || s === "..");
}
function isCloudDocumentId(value) {
	return UUID_PATTERN.test(value);
}
function originPrefix(origin) {
	const uri = URI.from(origin.replace(/\/+$/, ""));
	if (!uri?.scheme || !uri.authority || uri.path !== "") return;
	return `${uri.scheme}${uri.authority}`.toLowerCase();
}
function encodePath$1(path) {
	return path.split("/").map(encodeURIComponent).join("/");
}
function decodeSegments(segments) {
	try {
		return segments.map((s) => decodeURIComponent(s));
	} catch {
		return;
	}
}
/**
* The URI a cloud document opens under: `<origin>/d/<id>/<fileName>`. The file
* name carries the document's name, so title bars and export names work as
* they do for files. Nothing fetches this URI: the root is stored at
* `design.pen`.
*/
function cloudDocumentURI(origin, id, fileName) {
	return `${origin.replace(/\/+$/, "")}/d/${id}/${encodeURIComponent(fileName)}`;
}
/**
* What stays of a cloud document's URI when the document is renamed:
* `<origin>/d/<id>`. Undefined for any other URI.
*/
function cloudDocumentIdentity(uri) {
	const match = uri.match(/^(https?:\/\/[^/?#]+\/d\/([^/?#]+))\/[^/?#]+$/i);
	return match && isCloudDocumentId(match[2]) ? match[1] : void 0;
}
function parseCloudDocumentURI(uri, origin) {
	const prefix = originPrefix(origin);
	const parsed = URI.from(uri);
	if (!prefix || !parsed?.scheme || !parsed.authority || parsed.query !== void 0 || parsed.fragment !== void 0 || `${parsed.scheme}${parsed.authority}`.toLowerCase() !== prefix) return;
	const match = parsed.path.match(/^\/d\/([^/]+)\/([^/]+)$/);
	if (!match || !isCloudDocumentId(match[1])) return;
	const decoded = decodeSegments([match[2]]);
	if (!decoded || !decoded[0].toLowerCase().endsWith(".pen")) return;
	return {
		id: match[1],
		fileName: decoded[0]
	};
}
/**
* The path of `uri` relative to the folder of the cloud document at
* `documentURI`, or undefined when `uri` is outside that folder.
*/
function cloudDocumentPath(uri, documentURI) {
	const document = URI.from(documentURI);
	const target = URI.from(uri);
	if (!document?.scheme || !document.authority || !target?.scheme || !target.authority || target.query !== void 0 || target.fragment !== void 0) return;
	if (`${document.scheme}${document.authority}`.toLowerCase() !== `${target.scheme}${target.authority}`.toLowerCase()) return;
	const folder = document.path.substring(0, document.path.lastIndexOf("/") + 1);
	if (!/^\/d\/[^/]+\/$/.test(folder) || !target.path.startsWith(folder)) return;
	const segments = decodeSegments(target.path.substring(folder.length).split("/"));
	if (!segments) return;
	const path = segments.join("/");
	return isValidCloudDocumentPath(path) ? path : void 0;
}
function cloudDocumentFileURI(documentURI, path) {
	return `${documentURI.substring(0, documentURI.lastIndexOf("/") + 1)}${encodePath$1(path)}`;
}
/**
* The link people open a cloud document with: the web editor's
* `<editorOrigin>/d/<id>`.
*/
function cloudDocumentPageURL(editorOrigin, id) {
	return `${editorOrigin.replace(/\/+$/, "")}/d/${id}`;
}
function cloudDocumentIdFromLink(link) {
	const parsed = URI.from(link.trim());
	if (!parsed?.authority || parsed.scheme?.toLowerCase() !== "https:" && parsed.scheme?.toLowerCase() !== "http:") return;
	const match = parsed.path.match(/^\/d\/([^/]+)(?:\/[^/]*)?\/?$/);
	return match && isCloudDocumentId(match[1]) ? match[1].toLowerCase() : void 0;
}
//#endregion
//#region src/logger.ts
const LOG_LEVELS = [
	"debug",
	"info",
	"warn",
	"error"
];
/**
* Logger that prepends the log level and its prefix to every log.
*
* @remarks
* - Log level and output are global, shared by every Logger.
* - Enabled state is global, but it can be overridden in a Logger (and its
*   extended Loggers) by calling `logger.setEnabled()`.
*
* @example
* ```ts
* const logger = new Logger("foo");
*
* logger.debug("hello", { a: 1 });
* // => [DEBUG] [foo] hello { a: 1 }
* ```
*/
var Logger = class Logger {
	/**
	* Index in LOG_LEVELS of the minimum level to log.
	*/
	static minLevelIndex = 0;
	static enabled = true;
	static output = consoleOutput;
	prefix;
	/**
	* Logger from which this one was created via `extend()`.
	*/
	parent;
	/**
	* If set, it overrides the enabled state inherited from the parent Logger
	* (or the global one).
	*/
	enabled;
	/**
	* Set log level for all Loggers.
	*
	* @example
	* ```ts
	* Logger.setLevel("warn");
	* ```
	*/
	static setLevel(level) {
		Logger.minLevelIndex = LOG_LEVELS.indexOf(level);
	}
	/**
	* Enable or disable all Loggers.
	*
	* @example
	* ```ts
	* Logger.setEnabled(true);
	* ```
	*/
	static setEnabled(enabled) {
		Logger.enabled = enabled;
	}
	/**
	* Send the logs of all Loggers somewhere else than the console.
	*
	* @example
	* ```ts
	* Logger.setOutput((level, prefix, args) => {
	*   myLogger[level](`[${prefix}]`, ...args);
	* });
	* ```
	*/
	static setOutput(output) {
		Logger.output = output;
	}
	constructor(prefix) {
		this.prefix = prefix;
	}
	/**
	* Enable or disable this Logger and its extended Loggers (unless they
	* override it). `undefined` removes the override, so the enabled state is
	* inherited again from the parent Logger (or the global one).
	*
	* @example
	* ```ts
	* Logger.setEnabled(false);
	* logger.setEnabled(true);
	* ```
	*/
	setEnabled(enabled) {
		this.enabled = enabled;
	}
	debug(...args) {
		if (this.shouldLog(0)) Logger.output("debug", this.prefix, args);
	}
	info(...args) {
		if (this.shouldLog(1)) Logger.output("info", this.prefix, args);
	}
	warn(...args) {
		if (this.shouldLog(2)) Logger.output("warn", this.prefix, args);
	}
	error(...args) {
		if (this.shouldLog(3)) Logger.output("error", this.prefix, args);
	}
	/**
	* Create a new Logger whose prefix is the prefix of this Logger followed by
	* `:${subprefix}`.
	*
	* @example
	* ```ts
	* const logger = new Logger("foo");
	* const sublogger = logger.extend("bar");
	*
	* sublogger.warn("hello");
	* // => [WARN] [foo:bar] hello
	* ```
	*/
	extend(subprefix) {
		const logger = new Logger(`${this.prefix}:${subprefix}`);
		logger.parent = this;
		return logger;
	}
	shouldLog(levelIndex) {
		return levelIndex >= Logger.minLevelIndex && this.isEnabled();
	}
	isEnabled() {
		let logger = this;
		while (logger) {
			if (logger.enabled !== void 0) return logger.enabled;
			logger = logger.parent;
		}
		return Logger.enabled;
	}
};
/**
* Default LogOutputFn. It writes logs into the console.
*/
function consoleOutput(level, prefix, args) {
	switch (level) {
		case "debug":
			console.log(`[DEBUG] [${prefix}]`, ...args);
			break;
		case "info":
			console.info(`[INFO] [${prefix}]`, ...args);
			break;
		case "warn":
			console.warn(`[WARN] [${prefix}]`, ...args);
			break;
		case "error": console.error(`[ERROR] [${prefix}]`, ...args);
	}
}
//#endregion
//#region src/share-pen-bytes.ts
const logger$3 = new Logger("share-pen-bytes");
/** MIME type written to share manifests for zstd-compressed `.pen` objects. */
const SHARE_PEN_ZSTD_CONTENT_TYPE = "application/zstd";
/**
* Max decompressed size for a share `.pen` object.
* Stops compression-bomb OOM attacks in viewers/exporters.
*/
const SHARE_PEN_MAX_DECODED_BYTES = 536870912;
var SharePenDecompressLimitError = class extends Error {
	maxDecodedBytes;
	constructor(maxDecodedBytes) {
		super(`Share .pen zstd output exceeds the ${maxDecodedBytes} byte limit`);
		this.name = "SharePenDecompressLimitError";
		this.maxDecodedBytes = maxDecodedBytes;
	}
};
function concatUint8(parts) {
	let total = 0;
	for (const part of parts) total += part.byteLength;
	const out = new Uint8Array(total);
	let offset = 0;
	for (const part of parts) {
		out.set(part, offset);
		offset += part.byteLength;
	}
	return out;
}
function decompressZstdCapped(bytes, maxDecodedBytes) {
	const parts = [];
	let total = 0;
	new fzstd.Decompress((chunk) => {
		total += chunk.byteLength;
		if (total > maxDecodedBytes) {
			const error = new SharePenDecompressLimitError(maxDecodedBytes);
			logger$3.warn(`decompressZstdCapped() ${error.message}`, {
				maxDecodedBytes,
				compressedByteLength: bytes.byteLength,
				decodedByteLength: total
			});
			throw error;
		}
		const copy = new Uint8Array(chunk.byteLength);
		copy.set(chunk);
		parts.push(copy);
	}).push(bytes, true);
	return concatUint8(parts);
}
/**
* Decompress share `.pen` bytes when the manifest contentType is zstd;
* otherwise return the input unchanged (legacy UTF-8 JSON objects).
* Zstd output is capped at {@link SHARE_PEN_MAX_DECODED_BYTES} (override via
* `maxDecodedBytes` for tests).
*/
function decompressSharePenBytes(bytes, contentType, options) {
	if (contentType === "application/zstd") return decompressZstdCapped(bytes, options?.maxDecodedBytes ?? 536870912);
	return bytes;
}
//#endregion
//#region src/task-queue.ts
var TaskQueue = class {
	buckets = [];
	concurrency;
	running = 0;
	pendingCount = 0;
	idleWaiters = [];
	constructor(concurrency = 1) {
		this.concurrency = concurrency;
	}
	add(priority, task) {
		if (!Number.isInteger(priority) || priority < 0) throw new Error("Task priority must be a non-negative integer");
		let bucket = this.buckets[priority];
		if (bucket == null) {
			bucket = [];
			this.buckets[priority] = bucket;
		}
		return new Promise((resolve, reject) => {
			bucket.push({ run: async () => {
				try {
					resolve(await task());
				} catch (e) {
					reject(e);
				}
			} });
			this.pendingCount++;
			queueMicrotask(() => {
				this.drain();
			});
		});
	}
	waitUntilIdle() {
		if (this.running === 0 && this.pendingCount === 0) return Promise.resolve();
		return new Promise((resolve) => {
			this.idleWaiters.push(resolve);
		});
	}
	drain() {
		while (this.running < this.concurrency) {
			let next;
			for (let priority = 0; priority < this.buckets.length; priority++) {
				const bucket = this.buckets[priority];
				if (bucket != null && bucket.length > 0) {
					next = bucket.shift();
					break;
				}
			}
			if (next == null) break;
			this.pendingCount--;
			this.running++;
			next.run().then(() => {
				this.running--;
				this.drain();
			});
		}
		if (this.running === 0 && this.pendingCount === 0) {
			const waiters = this.idleWaiters;
			this.idleWaiters = [];
			for (const resolve of waiters) resolve();
		}
	}
};
//#endregion
//#region src/cloud-document-client.ts
const API_TIMEOUT_MS = 3e4;
/**
* A sync is the edit lock holder's heartbeat: one that hangs gives up in
* time for the watcher to try again before the server frees the lock.
*/
const SYNC_TIMEOUT_MS = 1e4;
const TRANSFER_TIMEOUT_MS = 3e5;
const UPLOAD_CONCURRENCY = 4;
const TEXT_CONTENT_TYPES = {
	glsl: "text/plain",
	frag: "text/plain",
	js: "text/javascript",
	mjs: "text/javascript",
	json: "application/json",
	svg: "image/svg+xml",
	txt: "text/plain"
};
var CloudDocumentHttpError = class extends Error {
	status;
	body;
	constructor(status, message, body) {
		super(message);
		this.name = "CloudDocumentHttpError";
		this.status = status;
		this.body = body;
	}
};
async function createCloudDocument(options) {
	const response = await (options.fetch ?? globalThis.fetch.bind(globalThis))(`${trimOrigin(options.origin)}/api/cloud-docs`, {
		method: "POST",
		headers: jsonHeaders(options.getAuthToken()),
		body: JSON.stringify(options.request ?? {}),
		signal: AbortSignal.timeout(API_TIMEOUT_MS)
	});
	if (!response.ok) throw await httpError(response, "create the cloud document");
	return await response.json();
}
async function listCloudDocuments(options) {
	const doFetch = options.fetch ?? globalThis.fetch.bind(globalThis);
	const query = new URLSearchParams({ scope: options.request.scope });
	if (options.request.workspaceId) query.set("workspaceId", options.request.workspaceId);
	const response = await doFetch(`${trimOrigin(options.origin)}/api/cloud-docs?${query}`, {
		headers: jsonHeaders(options.getAuthToken()),
		signal: AbortSignal.timeout(API_TIMEOUT_MS)
	});
	if (!response.ok) throw await httpError(response, "list cloud documents");
	return await response.json();
}
async function removeCloudDocumentRecents(options) {
	const response = await (options.fetch ?? globalThis.fetch.bind(globalThis))(`${trimOrigin(options.origin)}/api/cloud-docs/recents`, {
		method: "DELETE",
		headers: jsonHeaders(options.getAuthToken()),
		body: JSON.stringify(options.request),
		signal: AbortSignal.timeout(API_TIMEOUT_MS)
	});
	if (!response.ok) throw await httpError(response, "remove recent cloud documents");
}
async function renameCloudDocument(options) {
	const response = await (options.fetch ?? globalThis.fetch.bind(globalThis))(`${trimOrigin(options.origin)}/api/cloud-docs/${options.shareId}`, {
		method: "PATCH",
		headers: jsonHeaders(options.getAuthToken()),
		body: JSON.stringify(options.request),
		signal: AbortSignal.timeout(API_TIMEOUT_MS)
	});
	if (!response.ok) throw await httpError(response, "rename the cloud document");
	return await response.json();
}
async function deleteCloudDocument(options) {
	const response = await (options.fetch ?? globalThis.fetch.bind(globalThis))(`${trimOrigin(options.origin)}/api/cloud-docs/${options.shareId}`, {
		method: "DELETE",
		headers: jsonHeaders(options.getAuthToken()),
		signal: AbortSignal.timeout(API_TIMEOUT_MS)
	});
	if (!response.ok) throw await httpError(response, "delete the cloud document");
}
/**
* Reads and writes one cloud document. Asset changes are staged in memory
* and go up with the next commit. Commits run one at a time.
*/
var CloudDocumentClient = class extends EventEmitter$1 {
	shareId;
	editSessionId;
	editToken = void 0;
	origin;
	getAuthToken;
	compressPen;
	decompressPen;
	doFetch;
	credentials;
	commitQueue = new TaskQueue();
	staged = /* @__PURE__ */ new Map();
	/** sha256 of each path's bytes (uncompressed for `.pen`) as last read or committed. */
	knownHashes = /* @__PURE__ */ new Map();
	commitsInFlight = 0;
	headVersion = 0;
	openedReport;
	constructor(options) {
		super();
		this.origin = trimOrigin(options.origin);
		this.shareId = options.shareId;
		this.getAuthToken = options.getAuthToken;
		this.compressPen = options.compressPen;
		this.decompressPen = options.decompressPen;
		this.doFetch = options.fetch ?? globalThis.fetch.bind(globalThis);
		this.credentials = options.credentials;
		this.editSessionId = options.editSessionId;
	}
	get head() {
		return this.headVersion;
	}
	get isCommitting() {
		return this.commitsInFlight > 0;
	}
	async load() {
		const response = await this.request(`/api/cloud-docs/${this.shareId}`);
		if (!response.ok) throw await httpError(response, "load the cloud document");
		const details = await response.json();
		this.headVersion = details.version;
		return details;
	}
	reportOpened(onSettled) {
		this.openedReport ??= {
			token: this.getAuthToken(),
			onSettled
		};
		return this.sendOpenedReport();
	}
	async sendOpenedReport() {
		const report = this.openedReport;
		if (!report || report.token !== this.getAuthToken()) {
			this.openedReport = void 0;
			report?.onSettled?.();
			return;
		}
		report.inFlight ??= this.request("/api/cloud-docs/recents", {
			method: "POST",
			body: JSON.stringify({ shareId: this.shareId })
		}).then(async (response) => {
			if (response.status < 500 && this.openedReport === report) {
				this.openedReport = void 0;
				report.onSettled?.();
			}
			if (!response.ok) throw await httpError(response, "record the recent cloud document");
		}).finally(() => {
			report.inFlight = void 0;
		});
		return report.inFlight;
	}
	async read(path) {
		const staged = this.staged.get(path);
		if (staged) return staged.bytes ? staged.bytes.slice() : void 0;
		const url = await this.signedUrl(path);
		if (!url) return;
		const response = await this.doFetch(url, { signal: AbortSignal.timeout(TRANSFER_TIMEOUT_MS) });
		if (!response.ok) throw await httpError(response, `download ${path}`);
		let bytes = new Uint8Array(await response.arrayBuffer());
		if (isPenPath(path) && isZstd(bytes)) bytes = new Uint8Array(await this.decompressPen(bytes));
		if (!this.staged.has(path)) this.knownHashes.set(path, await sha256Hex(bytes));
		return bytes;
	}
	async has(path) {
		const staged = this.staged.get(path);
		if (staged) return staged.bytes !== null;
		return await this.signedUrl(path) !== void 0;
	}
	/** Holds an asset change until the next commit. `null` deletes the path. */
	stage(path, bytes) {
		if (path === "design.pen") throw new Error(`${path} is saved with the document, not staged`);
		this.staged.set(path, { bytes: bytes ? bytes.slice() : null });
	}
	isStaged(path) {
		return this.staged.has(path);
	}
	/**
	* Uploads what changed since the last commit and writes a new version.
	* Returns the head afterwards. Only the window holding the edit lock
	* commits; a refusal emits `edit-locked`.
	*/
	commit(penContent) {
		this.commitsInFlight++;
		return this.commitQueue.add(0, () => this.commitNow(penContent)).finally(() => {
			this.commitsInFlight--;
		});
	}
	/**
	* Stores `bytes` as the preview image of the head version. Runs after the
	* commits already queued, so it pictures what they wrote. Does nothing
	* before the first commit.
	*/
	setPreview(bytes, contentType = "image/png") {
		return this.commitQueue.add(0, () => this.uploadPreview(bytes.slice(), contentType));
	}
	/**
	* Uploads files of an import without writing a version, and answers what
	* `finishImport` names them by. The document goes up compressed, as a
	* commit sends it.
	*/
	async uploadImportFiles(files) {
		const blobs = await Promise.all(files.map(async ({ path, bytes }) => {
			const isRoot = path === CLOUD_DOCUMENT_ROOT_PATH;
			const body = isRoot ? new Uint8Array(await this.compressPen(bytes)) : bytes;
			return {
				path,
				bytes: body,
				info: {
					sha256: await sha256Hex(body),
					size: body.byteLength,
					contentType: isRoot ? SHARE_PEN_ZSTD_CONTENT_TYPE : contentTypeForPath(path)
				}
			};
		}));
		await this.uploadBlobList(blobs);
		return blobs.map(({ path, info }) => ({
			path,
			sha256: info.sha256
		}));
	}
	/**
	* Finishes an import: the server writes the uploaded files as version 1
	* and shows the document. Asked again after a lost answer, it answers the
	* document's head.
	*/
	async finishImport(files) {
		const response = await this.request(`/api/cloud-docs/${this.shareId}/import`, {
			method: "POST",
			body: JSON.stringify({ files })
		});
		if (!response.ok) throw await httpError(response, "finish the cloud document");
		const { version } = await response.json();
		this.headVersion = version;
		return version;
	}
	discardStaged() {
		this.staged.clear();
	}
	get holdsEditLock() {
		return this.editToken !== void 0;
	}
	/**
	* Claims the edit lock for this window under a new token. `takeOver` takes
	* it from a holder who is still editing; only the owner, and the holder in
	* another window, may.
	*/
	async claimEditLock(takeOver = false) {
		const body = {
			sessionId: this.requireEditSessionId(),
			...takeOver ? { takeOver } : {}
		};
		const response = await this.request(`/api/cloud-docs/${this.shareId}/lock`, {
			method: "POST",
			body: JSON.stringify(body)
		});
		if (!response.ok) throw await httpError(response, "claim the edit lock");
		const status = await response.json();
		this.editToken = status.held ? status.token : void 0;
		return status;
	}
	/**
	* Gives this window's edit lock up, and its token with it. `keepalive`
	* lets the request finish while a page unloads.
	*/
	async releaseEditLock(options = {}) {
		const token = this.editToken;
		if (token === void 0) return;
		this.editToken = void 0;
		const response = await this.request(`/api/cloud-docs/${this.shareId}/lock`, {
			method: "DELETE",
			body: JSON.stringify({
				sessionId: this.requireEditSessionId(),
				token
			}),
			...options.keepalive ? { keepalive: true } : {}
		});
		if (!response.ok) throw await httpError(response, "release the edit lock");
	}
	/**
	* The one request an open window repeats: what changed after `head`,
	* moving `head` along, and, for a client naming its window, who holds the
	* edit lock. Holding it, this is the heartbeat that keeps it; it never
	* claims the lock.
	*/
	async sync() {
		const since = this.headVersion;
		const token = this.editToken;
		const { lock, ...changes } = await this.requestSync(since, token);
		if (this.openedReport && !this.openedReport.inFlight) this.sendOpenedReport().catch(() => {});
		const result = {};
		if (lock && this.editToken === token) {
			result.lock = lock;
			if (!lock.held) this.editToken = void 0;
		}
		if (changes.version > since && this.headVersion === since && !this.isCommitting) {
			this.adoptRemoteChanges(changes);
			result.changes = changes;
		}
		return result;
	}
	async requestSync(since, token) {
		const body = {
			since,
			...this.editSessionId ? { sessionId: this.editSessionId } : {},
			...token !== void 0 ? { token } : {}
		};
		const response = await this.request(`/api/cloud-docs/${this.shareId}/sync`, {
			method: "POST",
			body: JSON.stringify(body)
		}, SYNC_TIMEOUT_MS);
		if (!response.ok) throw await httpError(response, "check for changes");
		return await response.json();
	}
	async commitNow(penContent) {
		const prepared = await this.prepareChanges(penContent);
		if (prepared.length === 0) return this.headVersion;
		let uploadedMissing = false;
		let caughtUp = false;
		for (;;) {
			await this.uploadBlobs(prepared);
			const body = {
				baseVersion: this.headVersion,
				changes: prepared.map((p) => p.change),
				...this.editSessionId ? { editSessionId: this.editSessionId } : {},
				...this.editToken !== void 0 ? { editToken: this.editToken } : {}
			};
			const response = await this.request(`/api/cloud-docs/${this.shareId}/commit`, {
				method: "POST",
				body: JSON.stringify(body)
			});
			if (response.ok) {
				const { version } = await response.json();
				this.headVersion = version;
				this.markCommitted(prepared);
				return version;
			}
			if (response.status === 409 && !caughtUp) {
				caughtUp = true;
				await this.catchUp(prepared);
				continue;
			}
			if (response.status === 423 || response.status === 409) {
				this.emit("edit-locked");
				throw await httpError(response, "save the cloud document");
			}
			if (response.status === 400 && !uploadedMissing) {
				const error = await httpError(response, "save the cloud document");
				if (error.body?.code === "MISSING_BLOBS") {
					uploadedMissing = true;
					continue;
				}
				throw error;
			}
			throw await httpError(response, "save the cloud document");
		}
	}
	/**
	* Moves the head to the latest version before writing on top of it. Paths
	* changed there that this commit doesn't overwrite are reported, since
	* the next sync starts after them.
	*/
	async catchUp(prepared) {
		const { lock: _lock, ...changes } = await this.requestSync(this.headVersion, this.editToken);
		this.adoptRemoteChanges(changes);
		const written = new Set(prepared.map((p) => p.change.path));
		const others = changes.paths.filter((path) => !written.has(path));
		if (others.length > 0) this.emit("remote-changes", others);
	}
	adoptRemoteChanges(changes) {
		this.headVersion = changes.version;
		for (const path of changes.paths) this.knownHashes.delete(path);
	}
	async prepareChanges(penContent) {
		const prepared = [];
		if (penContent !== void 0) {
			const bytes = new TextEncoder().encode(penContent);
			const logicalHash = await sha256Hex(bytes);
			if (this.knownHashes.get("design.pen") !== logicalHash) {
				const compressed = new Uint8Array(await this.compressPen(bytes));
				const sha256 = await sha256Hex(compressed);
				prepared.push({
					change: {
						path: CLOUD_DOCUMENT_ROOT_PATH,
						sha256
					},
					logicalHash,
					blob: {
						bytes: compressed,
						info: {
							sha256,
							size: compressed.byteLength,
							contentType: SHARE_PEN_ZSTD_CONTENT_TYPE
						}
					}
				});
			}
		}
		for (const [path, entry] of this.staged) {
			if (entry.bytes === null) {
				prepared.push({
					change: {
						path,
						sha256: null
					},
					logicalHash: null,
					staged: entry
				});
				continue;
			}
			const sha256 = await sha256Hex(entry.bytes);
			if (this.knownHashes.get(path) === sha256) {
				if (this.staged.get(path) === entry) this.staged.delete(path);
				continue;
			}
			prepared.push({
				change: {
					path,
					sha256
				},
				logicalHash: sha256,
				staged: entry,
				blob: {
					bytes: entry.bytes,
					info: {
						sha256,
						size: entry.bytes.byteLength,
						contentType: contentTypeForPath(path)
					}
				}
			});
		}
		return prepared;
	}
	async uploadPreview(bytes, contentType) {
		const version = this.headVersion;
		if (version === 0) return;
		const blob = {
			bytes,
			info: {
				sha256: await sha256Hex(bytes),
				size: bytes.byteLength,
				contentType
			}
		};
		for (let attempt = 0;; attempt++) {
			await this.uploadBlobList([blob]);
			const response = await this.request(`/api/cloud-docs/${this.shareId}/preview`, {
				method: "POST",
				body: JSON.stringify({
					version,
					sha256: blob.info.sha256
				})
			});
			if (response.ok) return;
			const error = await httpError(response, "store the preview");
			if (response.status === 400 && attempt === 0 && error.body?.code === "MISSING_BLOBS") continue;
			throw error;
		}
	}
	uploadBlobs(prepared) {
		const blobs = [];
		for (const p of prepared) if (p.blob) blobs.push(p.blob);
		return this.uploadBlobList(blobs);
	}
	async uploadBlobList(list) {
		const blobs = /* @__PURE__ */ new Map();
		for (const blob of list) blobs.set(blob.info.sha256, blob);
		if (blobs.size === 0) return;
		const response = await this.request(`/api/cloud-docs/${this.shareId}/uploads`, {
			method: "POST",
			body: JSON.stringify({ files: [...blobs.values()].map((b) => b.info) })
		});
		if (!response.ok) throw await httpError(response, "prepare the upload");
		const { uploads } = await response.json();
		const queue = new TaskQueue(UPLOAD_CONCURRENCY);
		await Promise.all(uploads.map((upload) => queue.add(0, async () => {
			const blob = blobs.get(upload.sha256);
			if (!blob) return;
			const put = await this.doFetch(upload.signedUploadUrl, {
				method: "PUT",
				headers: upload.headers,
				body: blob.bytes,
				signal: AbortSignal.timeout(TRANSFER_TIMEOUT_MS)
			});
			if (!put.ok) throw await httpError(put, "upload a file");
		})));
	}
	markCommitted(prepared) {
		for (const p of prepared) {
			if (p.logicalHash === null) this.knownHashes.delete(p.change.path);
			else this.knownHashes.set(p.change.path, p.logicalHash);
			if (p.staged && this.staged.get(p.change.path) === p.staged) this.staged.delete(p.change.path);
		}
	}
	async signedUrl(path) {
		if (this.headVersion === 0) return;
		const response = await this.request(`/d/${this.shareId}/${encodePath(path)}?format=url&v=${this.headVersion}`);
		if (response.status === 404) return;
		if (!response.ok) throw await httpError(response, `find ${path}`);
		return (await response.json()).url;
	}
	requireEditSessionId() {
		if (!this.editSessionId) throw new Error("This client has no edit session");
		return this.editSessionId;
	}
	async request(path, init = {}, timeoutMs = API_TIMEOUT_MS) {
		const response = await this.doFetch(`${this.origin}${path}`, {
			...init,
			headers: jsonHeaders(this.getAuthToken()),
			...this.credentials ? { credentials: this.credentials } : {},
			signal: AbortSignal.timeout(timeoutMs)
		});
		if (response.status === 410) this.emit("deleted");
		return response;
	}
};
function jsonHeaders(token) {
	const headers = { "Content-Type": "application/json" };
	if (token) headers.Authorization = `Bearer ${token}`;
	return headers;
}
async function httpError(response, action) {
	let body;
	let detail = "";
	try {
		body = await response.json();
		const message = body?.message;
		if (typeof message === "string") detail = `: ${message}`;
	} catch {}
	return new CloudDocumentHttpError(response.status, `Failed to ${action} (HTTP ${response.status})${detail}`, body);
}
function trimOrigin(origin) {
	return origin.replace(/\/+$/, "");
}
function encodePath(path) {
	return path.split("/").map(encodeURIComponent).join("/");
}
function isPenPath(path) {
	return path.toLowerCase().endsWith(".pen");
}
function isZstd(bytes) {
	return bytes.length >= 4 && bytes[0] === 40 && bytes[1] === 181 && bytes[2] === 47 && bytes[3] === 253;
}
function contentTypeForPath(path) {
	const dot = path.lastIndexOf(".");
	const extension = dot < 0 ? "" : path.substring(dot + 1).toLowerCase();
	return TEXT_CONTENT_TYPES[extension] ?? fileTypeForExtension(extension)?.mime ?? "application/octet-stream";
}
async function sha256Hex(bytes) {
	const digest = await globalThis.crypto.subtle.digest("SHA-256", bytes);
	return Array.from(new Uint8Array(digest), (b) => b.toString(16).padStart(2, "0")).join("");
}
//#endregion
//#region src/cloud-document-edit-lock.ts
const UNKNOWN = {
	held: false,
	claimable: false,
	canTakeOver: false
};
/** Nobody holds the lock, and this window may claim it. */
function isFree(status) {
	return !status.held && status.claimable && status.holder === void 0;
}
/**
* One window's side of a cloud document's edit lock: who holds it, as this
* window last heard. The window's `CloudDocumentWatcher` keeps it current;
* its sync is the heartbeat while the window holds the lock. Losing the
* lock is final for that token: only an explicit `claim` gets it back.
*/
var CloudDocumentEditLock = class extends EventEmitter$1 {
	client;
	logger;
	current = UNKNOWN;
	failed = false;
	handleEditLocked = () => {
		this.drop();
	};
	constructor(options) {
		super();
		this.client = options.client;
		this.logger = options.logger;
		this.client.on("edit-locked", this.handleEditLocked);
	}
	get status() {
		return this.current;
	}
	get held() {
		return this.current.held;
	}
	/** The last claim failed; the next successful one clears it. */
	get claimFailed() {
		return this.failed;
	}
	/**
	* Claims the lock for this window. `takeOver` takes it from a holder who is
	* still editing; only the owner, and the holder elsewhere, may.
	*/
	async claim(takeOver = false) {
		let status;
		try {
			status = await this.client.claimEditLock(takeOver);
		} catch (e) {
			this.update(this.current, true);
			throw e;
		}
		this.update(status, false);
		return status;
	}
	observe(status) {
		this.update(status, this.failed);
		if (isFree(status)) this.emit("free");
	}
	/**
	* Gives the lock up, so someone else can edit at once: the window is
	* closing. Giving the lock up isn't losing it, so nothing is reported
	* lost, now or when a later sync says this window doesn't hold it.
	*/
	async release(options = {}) {
		if (!this.client.holdsEditLock) return;
		const released = this.client.releaseEditLock(options);
		this.update(UNKNOWN, this.failed, false);
		try {
			await released;
		} catch (e) {
			this.logger.warn("Failed to release the edit lock", e);
		}
	}
	/**
	* Stops following the client's commits, for a window that is going away: a
	* commit refused while it closes no longer reports a loss.
	*/
	dispose() {
		this.client.off("edit-locked", this.handleEditLocked);
	}
	/**
	* A commit was refused, so this window's token is no good. It gives the
	* lock up in case the server still lists it, and reports the loss; the
	* next sync says who holds it now.
	*/
	async drop() {
		if (!this.current.held) return;
		try {
			await this.client.releaseEditLock();
		} catch (e) {
			this.logger.warn("Failed to release the edit lock", e);
		}
		this.update(UNKNOWN, this.failed);
	}
	update(status, failed, reportLoss = true) {
		const previous = this.current;
		const wasFailed = this.failed;
		this.current = status;
		this.failed = failed;
		if (!sameStatus(previous, status) || wasFailed !== failed) this.emit("change", status);
		if (reportLoss && previous.held && !status.held) this.emit("lost");
	}
};
function sameStatus(a, b) {
	return a.held === b.held && a.claimable === b.claimable && a.canTakeOver === b.canTakeOver && a.holder?.name === b.holder?.name && a.holder?.sameUser === b.holder?.sameUser && a.holder?.idle === b.holder?.idle;
}
//#endregion
//#region src/cloud-document-storage.ts
/**
* `DocumentStorage` for a cloud document. `OpenDocument` drives it as it does
* a managed file: every write is a commit, and assets are relative paths in
* the document's folder.
*/
var CloudDocumentStorage = class {
	client;
	options;
	constructor(client, options) {
		this.client = client;
		this.options = options;
	}
	async load() {
		const bytes = await this.client.read(CLOUD_DOCUMENT_ROOT_PATH);
		return {
			filePath: CLOUD_DOCUMENT_ROOT_PATH,
			content: bytes ? new TextDecoder().decode(bytes) : this.options.emptyContent,
			updatedAt: Date.now()
		};
	}
	async write(_fileURI, content) {
		try {
			await this.client.commit(content);
			return 0;
		} catch (e) {
			this.options.logger.warn("Failed to commit the cloud document", e);
			if (e instanceof CloudDocumentHttpError) switch (e.status) {
				case 401:
				case 403:
				case 404:
				case 410: return 4;
			}
			return 9;
		}
	}
	async writeBackup(_content) {
		return 4;
	}
	async deleteBackup() {}
	async readAsset(path) {
		return this.client.read(path);
	}
	async writeAsset(path, data) {
		this.client.stage(path, data);
		this.options.onAssetStaged?.();
	}
	async hasAsset(path) {
		return this.client.has(path);
	}
};
//#endregion
//#region src/cloud-document-types.ts
const CLOUD_DOCUMENT_MAX_BLOB_SIZE = 104857600;
const SHARE_MAX_FILES = 500;
const CLOUD_DOCUMENT_RECENTS_LIMIT = 200;
//#endregion
//#region src/cloud-document-watcher.ts
/** How often a window that doesn't edit checks for changes. */
const CLOUD_DOCUMENT_POLL_INTERVAL_MS = 5e3;
/**
* How often the window holding the edit lock checks in. Nobody else writes
* then, so it's only the heartbeat; the server frees the lock after a
* minute without one.
*/
const CLOUD_DOCUMENT_HEARTBEAT_INTERVAL_MS = 2e4;
/** The least time between two checks, for a check slower than its interval. */
const MIN_POLL_GAP_MS = 1e3;
/**
* A window's one poller for a cloud document: versions written elsewhere,
* and the edit lock, in one request. The holder checks in every 20 s, others
* every 5 s, counted from when the last check started. A failed check is
* tried again after 5 s, so the holder gets three tries in before the server
* frees the lock a minute after its last heartbeat.
*/
var CloudDocumentWatcher = class {
	options;
	timer = void 0;
	running = false;
	stopped = false;
	paused = false;
	polling = void 0;
	lastPollFailed = false;
	handleRemoteChanges = (paths) => {
		this.report(paths).catch((e) => {
			this.options.logger.warn("Failed to read a cloud document change", e);
		});
	};
	constructor(options) {
		this.options = options;
		options.client.on("remote-changes", this.handleRemoteChanges);
	}
	/** Starts polling. Does nothing once stopped. */
	start() {
		if (this.running || this.stopped) return;
		this.running = true;
		this.schedule();
	}
	/** Stops for good: the window is going away. */
	stop() {
		this.running = false;
		this.stopped = true;
		clearTimeout(this.timer);
		this.timer = void 0;
		this.options.client.off("remote-changes", this.handleRemoteChanges);
	}
	/**
	* Stops polling until `resume`, for a document nobody can see. Commits go
	* on, and so do the holder's heartbeats, or it would lose the lock.
	*/
	pause() {
		this.paused = true;
		if (!this.holdsLock) {
			clearTimeout(this.timer);
			this.timer = void 0;
		}
	}
	/** Polls at once to catch up, then on the usual interval. */
	resume() {
		if (!this.paused) return;
		this.paused = false;
		if (this.running) {
			clearTimeout(this.timer);
			this.timer = void 0;
			this.pollOnce().finally(() => this.schedule(Date.now()));
		}
	}
	/** One poll, or the one already in flight. Nothing once stopped. */
	pollOnce() {
		if (this.stopped) return Promise.resolve();
		this.polling ??= this.poll().finally(() => {
			this.polling = void 0;
		});
		return this.polling;
	}
	get holdsLock() {
		return this.options.editLock?.held ?? false;
	}
	/** Plans the next check after the one that started at `startedAt`. */
	schedule(startedAt) {
		if (!this.running || this.paused && !this.holdsLock || this.timer !== void 0) return;
		const pollMs = this.options.intervalMs ?? 5e3;
		const intervalMs = this.holdsLock ? this.options.heartbeatMs ?? 2e4 : pollMs;
		let delayMs = intervalMs;
		if (startedAt !== void 0) delayMs = this.lastPollFailed ? Math.min(intervalMs, pollMs) : Math.max(MIN_POLL_GAP_MS, intervalMs - (Date.now() - startedAt));
		this.timer = setTimeout(() => {
			this.timer = void 0;
			const nextStartedAt = Date.now();
			this.pollOnce().finally(() => this.schedule(nextStartedAt));
		}, delayMs);
	}
	async poll() {
		const { client, logger, editLock } = this.options;
		this.lastPollFailed = false;
		try {
			const { changes, lock } = await client.sync();
			if (lock && !this.stopped) editLock?.observe(lock);
			if (changes) await this.report(changes.paths);
		} catch (e) {
			this.lastPollFailed = true;
			logger.warn("Failed to check the cloud document for changes", e);
		}
	}
	/** Tells the host about paths someone else changed. */
	async report(paths) {
		this.reportAssets(paths);
		if (paths.includes("design.pen")) {
			const bytes = await this.options.client.read(CLOUD_DOCUMENT_ROOT_PATH);
			if (bytes && !this.stopped) this.options.onDocumentChanged(new TextDecoder().decode(bytes));
		}
	}
	reportAssets(paths) {
		const assets = paths.filter((path) => path !== "design.pen" && !this.options.client.isStaged(path));
		if (assets.length > 0 && !this.stopped) this.options.onAssetsChanged(assets);
	}
};
/**
* Keeps an edit lock this window just claimed while its document loads,
* before the watcher of the tab that shows it starts: the same check-ins,
* so a slow download doesn't outlast the server's one-minute lapse. There
* is nothing to report meanwhile, since nobody else writes while this
* window holds the lock. Returns what stops it, once the document is open.
*/
function keepEditLockWhileLoading(options) {
	if (!options.editLock?.held) return () => {};
	const watcher = new CloudDocumentWatcher({
		client: options.client,
		logger: options.logger,
		editLock: options.editLock,
		onAssetsChanged: () => {},
		onDocumentChanged: () => {}
	});
	watcher.start();
	return () => watcher.stop();
}
//#endregion
//#region src/dashboard.ts
let DashboardPreviewKind = /* @__PURE__ */ function(DashboardPreviewKind) {
	DashboardPreviewKind[DashboardPreviewKind["None"] = 0] = "None";
	DashboardPreviewKind[DashboardPreviewKind["Snapshot"] = 1] = "Snapshot";
	DashboardPreviewKind[DashboardPreviewKind["Artwork"] = 2] = "Artwork";
	return DashboardPreviewKind;
}({});
let DashboardRemoval = /* @__PURE__ */ function(DashboardRemoval) {
	DashboardRemoval[DashboardRemoval["FromRecents"] = 0] = "FromRecents";
	DashboardRemoval[DashboardRemoval["Delete"] = 1] = "Delete";
	return DashboardRemoval;
}({});
let DashboardOpenKind = /* @__PURE__ */ function(DashboardOpenKind) {
	DashboardOpenKind[DashboardOpenKind["NewFile"] = 0] = "NewFile";
	DashboardOpenKind[DashboardOpenKind["Document"] = 1] = "Document";
	DashboardOpenKind[DashboardOpenKind["OpenDialog"] = 2] = "OpenDialog";
	DashboardOpenKind[DashboardOpenKind["Chat"] = 3] = "Chat";
	DashboardOpenKind[DashboardOpenKind["NewCloudFile"] = 4] = "NewCloudFile";
	return DashboardOpenKind;
}({});
//#endregion
//#region src/desktop-tabs.ts
const DESKTOP_TAB_BAR_ISLAND_INSET = 8;
const DESKTOP_TAB_BAR_ISLAND_HEIGHT = 40;
const DESKTOP_TAB_BAR_TABS_HEIGHT = 38;
const DESKTOP_TAB_BAR_HEIGHT = 8 + Math.max(40, 38);
const DESKTOP_BROWSER_SIDEBAR_TRANSITION_MS = 250;
let DesktopTitlebarAction = /* @__PURE__ */ function(DesktopTitlebarAction) {
	DesktopTitlebarAction[DesktopTitlebarAction["Share"] = 0] = "Share";
	DesktopTitlebarAction[DesktopTitlebarAction["Goodies"] = 1] = "Goodies";
	DesktopTitlebarAction[DesktopTitlebarAction["Settings"] = 2] = "Settings";
	DesktopTitlebarAction[DesktopTitlebarAction["Account"] = 3] = "Account";
	DesktopTitlebarAction[DesktopTitlebarAction["Present"] = 4] = "Present";
	DesktopTitlebarAction[DesktopTitlebarAction["BrowserView"] = 5] = "BrowserView";
	DesktopTitlebarAction[DesktopTitlebarAction["SignIn"] = 6] = "SignIn";
	DesktopTitlebarAction[DesktopTitlebarAction["WorkspaceMenu"] = 7] = "WorkspaceMenu";
	DesktopTitlebarAction[DesktopTitlebarAction["Rename"] = 8] = "Rename";
	DesktopTitlebarAction[DesktopTitlebarAction["AddToIDE"] = 9] = "AddToIDE";
	DesktopTitlebarAction[DesktopTitlebarAction["ToggleSidebar"] = 10] = "ToggleSidebar";
	return DesktopTitlebarAction;
}({});
let DesktopShareStatus = /* @__PURE__ */ function(DesktopShareStatus) {
	DesktopShareStatus[DesktopShareStatus["Hidden"] = 0] = "Hidden";
	DesktopShareStatus[DesktopShareStatus["Idle"] = 1] = "Idle";
	DesktopShareStatus[DesktopShareStatus["Uploading"] = 2] = "Uploading";
	DesktopShareStatus[DesktopShareStatus["Failed"] = 3] = "Failed";
	return DesktopShareStatus;
}({});
let DesktopTitlebarCover = /* @__PURE__ */ function(DesktopTitlebarCover) {
	DesktopTitlebarCover[DesktopTitlebarCover["None"] = 0] = "None";
	DesktopTitlebarCover[DesktopTitlebarCover["Dialog"] = 1] = "Dialog";
	DesktopTitlebarCover[DesktopTitlebarCover["SignIn"] = 2] = "SignIn";
	DesktopTitlebarCover[DesktopTitlebarCover["Hidden"] = 3] = "Hidden";
	return DesktopTitlebarCover;
}({});
//#endregion
//#region src/document.ts
const SAVE_FAILURE_COPY = {
	[3]: {
		cause: "The disk is full.",
		advice: "Free up space and try again."
	},
	[4]: {
		cause: "You don't have permission to save here.",
		advice: "Use File > Save As to pick another location."
	},
	[5]: {
		cause: "This disk is read only.",
		advice: "Use File > Save As to pick another location."
	},
	[6]: {
		cause: "This folder no longer exists.",
		advice: "Use File > Save As to pick another location."
	},
	[7]: {
		cause: "Another program is using this file.",
		advice: "Close that program and try again."
	},
	[8]: {
		cause: "Something went wrong while preparing your document.",
		advice: "Try saving again."
	},
	[9]: {
		cause: "Something went wrong while writing the file.",
		advice: "Try saving again."
	},
	[0]: {
		cause: "Something went wrong while writing the file.",
		advice: "Try saving again."
	},
	[2]: {
		cause: "Something went wrong while writing the file.",
		advice: "Try saving again."
	},
	[1]: {
		cause: "Something went wrong while writing the file.",
		advice: "Try saving again."
	}
};
function describeSaveFailure(failure) {
	return SAVE_FAILURE_COPY[failure].cause;
}
const CHAT_URI_PREFIX = "pen-session:";
/** The resource URI of a chat that has no document yet, by its conversation. */
function chatDocumentURI(id) {
	return `${CHAT_URI_PREFIX}${id}`;
}
function chatDocumentId(documentURI) {
	return documentURI.startsWith(CHAT_URI_PREFIX) ? documentURI.slice(12) : void 0;
}
function getDocumentFileName(documentURI) {
	const bundledFileName = bundledDocumentFileName(documentURI);
	if (bundledFileName != null && !bundledFileName.includes("/")) return bundledFileName;
	const uri = URI.from(documentURI);
	if (uri == null) return documentURI;
	return uriBasename(uri);
}
function getDocumentDisplayName(fileName, kind) {
	switch (kind) {
		case 2: {
			const bundled = findBundledDocument(fileName);
			if (bundled != null) return bundled.title;
			return fileName;
		}
		case 1:
		case 0: return fileName;
		default: throw new Error(`Unhandled document kind: ${kind}`);
	}
}
function isValidDocumentFileName(name, isWindows) {
	if (name.includes("/") || name.includes("\\") || !name.toLowerCase().endsWith(".pen") || name.length === 4 || name.length > 255) return false;
	if (isWindows) {
		if (/[:*?"<>|]/.test(name)) return false;
		if (/^(con|prn|aux|clock\$|nul|lpt[0-9]|com[0-9])(\..*)?$/i.test(name)) return false;
		if (name.length !== name.trim().length) return false;
	}
	return true;
}
//#endregion
//#region src/document-link.ts
function linkToNode(link, nodePath) {
	const url = new URL(link);
	url.searchParams.set("node", nodePath);
	return url.href;
}
function linkedNodePath(link) {
	return new URL(link).searchParams.get("node") ?? void 0;
}
//#endregion
//#region src/document-tools.ts
const OPEN_DOCUMENT_REQUEST = "open-document";
const CLOSE_DOCUMENT_REQUEST = "close-document";
function penFileName(name) {
	if (name == null) return;
	const slug = name.normalize("NFC").toLowerCase().replace(/\.pen$/, "").replace(/[^\p{L}\p{N}]+/gu, "-").replace(/^-+|-+$/g, "");
	const short = Array.from(slug).slice(0, 60).join("").replace(/-+$/, "");
	return short ? `${short}.pen` : void 0;
}
function openedDocumentText({ uri, name, created }) {
	return `${created ? "Created" : "Opened"} ${name}. Pass its uri to the other tools: \`${uri}\``;
}
function documentTools(host) {
	const findOpen = (uri) => {
		const cloudId = cloudDocumentIdFromLink(uri);
		return host.documents().find((document) => cloudId === void 0 ? document.uri === uri : cloudDocumentIdFromLink(document.uri) === cloudId);
	};
	const resolve = async ({ uri, name }) => {
		if (!uri) return {
			uri: await host.createDocument(penFileName(name)),
			created: true
		};
		const cloudURI = await host.cloudDocumentURI?.(uri);
		if (cloudURI !== void 0) return {
			uri: cloudURI,
			created: false
		};
		const file = await host.ensureFile(uri);
		if (file !== void 0) return file;
		throw new Error(host.cloudDocumentURI === void 0 ? `${uri} isn't the file:// uri of a .pen file. Cloud documents open in the pen.dev desktop app or the web editor.` : `${uri} is neither the file:// uri of a .pen file nor the link of a pen.dev cloud document.`);
	};
	return {
		async openDocument(request) {
			const target = await resolve(request);
			if (!await host.open(target.uri)) throw new Error(`pen.dev couldn't open ${target.uri}.`);
			const uri = findOpen(target.uri)?.uri ?? target.uri;
			await host.waitForDocumentReady(uri);
			const document = findOpen(uri);
			if (document === void 0) throw new Error(`pen.dev couldn't open ${target.uri}.`);
			return openedDocumentText({
				...document,
				created: target.created
			});
		},
		async closeDocument(uri) {
			const document = findOpen(uri);
			if (document === void 0) throw new Error(`${uri} isn't open, so there is nothing to close. get_app_state lists the open documents.`);
			if (host.isDirty(document.uri)) throw new Error(`${document.name} has unsaved changes, so it stays open. Call save, then close_document again.`);
			if (!await host.close(document.uri)) throw new Error(`${document.name} stayed open.`);
			return `Closed ${document.name}.`;
		}
	};
}
//#endregion
//#region src/email.ts
/** Same rule used by web-pencil login/signup and share-viewer OTP. */
function isValidEmailAddress(email) {
	return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
}
//#endregion
//#region src/file-path-key.ts
/**
* Canonical file path key for comparisons and storage maps.
* Normalizes `\` vs `/` and (on Windows) case-only differences for the same file.
*/
function normalizeFilePathKey(filePath) {
	const trimmed = filePath.trim();
	if (!trimmed) return;
	let normalized = trimmed.replace(/\\/g, "/");
	if (/^[a-zA-Z]:\//.test(normalized) || normalized.startsWith("//") || typeof navigator !== "undefined" && navigator.userAgent.includes("Windows")) normalized = normalized.toLowerCase();
	return normalized;
}
//#endregion
//#region src/file-reference.ts
let ReferenceKind = /* @__PURE__ */ function(ReferenceKind) {
	ReferenceKind[ReferenceKind["Chat"] = 0] = "Chat";
	ReferenceKind[ReferenceKind["Document"] = 1] = "Document";
	return ReferenceKind;
}({});
function escapeAttribute(text) {
	return text.replace(/[&<>"\u0080-￿]/g, (char) => `&#${char.charCodeAt(0)};`);
}
function fileReferenceClipboard(reference) {
	const chip = JSON.stringify({
		type: "file",
		path: reference.path,
		label: reference.label
	});
	return {
		text: reference.path,
		html: `<span data-type="selectionChip" data-reference="${escapeAttribute(chip)}">${escapeAttribute(reference.label)}</span>`
	};
}
//#endregion
//#region src/format-relative-time.ts
/**
* Formats a timestamp as a short relative string (e.g. "5 mins ago").
* Dates older than 30 days fall back to a locale date.
*/
function formatRelativeTime(date) {
	if (!date) return "—";
	const isDateOnlyString = typeof date === "string" && date.match(/^\d{1,2}\/\d{1,2}\/\d{4}$/);
	const now = /* @__PURE__ */ new Date();
	let dateObj;
	if (isDateOnlyString) {
		const [month, day, year] = date.split("/").map(Number);
		dateObj = new Date(year, month - 1, day, now.getHours(), now.getMinutes(), now.getSeconds());
	} else dateObj = date instanceof Date ? date : new Date(date);
	if (Number.isNaN(dateObj.getTime())) return "—";
	const diff = now.getTime() - dateObj.getTime();
	const diffInSeconds = Math.floor(diff / 1e3);
	const diffInMinutes = Math.floor(diffInSeconds / 60);
	const diffInHours = Math.floor(diffInMinutes / 60);
	const diffInDays = Math.floor(diffInHours / 24);
	if (diffInDays > 30) return dateObj.toLocaleDateString("en-US", {
		year: "numeric",
		month: "short",
		day: "numeric"
	});
	if (diffInSeconds < 60) return "now";
	if (diffInMinutes < 60) return `${diffInMinutes} min${diffInMinutes !== 1 ? "s" : ""} ago`;
	if (diffInHours < 24) return `${diffInHours} hour${diffInHours !== 1 ? "s" : ""} ago`;
	return `${diffInDays} day${diffInDays !== 1 ? "s" : ""} ago`;
}
//#endregion
//#region src/goodies.ts
const GOODIES_AUTHORITIES = /* @__PURE__ */ new Map([["//shaders", {
	folder: "shader-library/assets",
	extension: ".glsl"
}], ["//scripts", {
	folder: "scripts",
	extension: ".js"
}]]);
const FILE_NAME_PATTERN = /^[a-z0-9-]+\.[a-z]+$/;
/**
* The file of a Goodies url, like `pencil://shaders/paper.glsl` or
* `pencil://scripts/clock.js`, relative to the Goodies folder that ships with
* the editor (`lib/editor/public/goodies`). A host's `read-file` reads it
* from there.
*/
function goodiesFilePath(url) {
	const uri = URI.from(url);
	const location = uri?.scheme === "pencil:" && uri.authority !== void 0 ? GOODIES_AUTHORITIES.get(uri.authority) : void 0;
	if (!uri || !location || uri.query !== void 0 || uri.fragment !== void 0) return;
	const name = uri.path.substring(1);
	return FILE_NAME_PATTERN.test(name) && name.endsWith(location.extension) ? `${location.folder}/${name}` : void 0;
}
//#endregion
//#region src/host-settings.ts
const HOST_SETTING_DEFAULTS = { autoSaveFiles: true };
function isHostSettingKey(key) {
	for (const known in HOST_SETTING_DEFAULTS) if (known === key) return true;
	return false;
}
function isHostSettingValue(key, value) {
	if (!isHostSettingKey(key)) return false;
	return typeof value === typeof HOST_SETTING_DEFAULTS[key];
}
function parseHostSettingsUpdate(value) {
	if (typeof value !== "object" || value == null || Array.isArray(value)) throw new Error("Host settings update must be an object");
	const update = {};
	for (const [key, field] of Object.entries(value)) {
		if (!isHostSettingValue(key, field)) throw new Error(`Invalid host setting: ${key}`);
		update[key] = field;
	}
	return update;
}
//#endregion
//#region src/http-error-diagnostics.ts
function summarizeHttpErrorBody(bodyText) {
	try {
		const body = JSON.parse(bodyText);
		if (body.error) {
			const summary = {};
			if (body.error.code !== void 0) summary.errorCode = String(body.error.code);
			if (body.error.status) summary.errorStatus = body.error.status;
			if (body.error.type) summary.errorType = body.error.type;
			if (body.error.message) summary.errorMessage = body.error.message;
			if (Object.keys(summary).length > 0) return summary;
		}
		if (body.message !== void 0 || body.status !== void 0) return {
			errorStatus: String(body.status ?? "unknown"),
			errorMessage: body.message ?? "unknown"
		};
		if (Array.isArray(body.errors)) return { errorCount: body.errors.length };
	} catch {}
	return { errorBodyFormat: "non_json" };
}
//#endregion
//#region src/image-generator-provider.ts
const IMAGE_GENERATOR_PROVIDERS = [
	"nano_banana",
	"nano_banana_lite",
	"nano_banana_3",
	"openai_gpt_image_2_6_flare",
	"openai_gpt_image_2_6_sunburst"
];
const DEFAULT_IMAGE_GENERATOR_PROVIDER = "nano_banana_lite";
const DEFAULT_PREMIUM_IMAGE_GENERATOR_PROVIDER = "nano_banana_3";
const FREE_IMAGE_GENERATOR_PROVIDERS = ["nano_banana_lite"];
function isPremiumImageGeneratorProvider(provider) {
	return !FREE_IMAGE_GENERATOR_PROVIDERS.includes(provider);
}
const IMAGE_GENERATOR_PROVIDER_INPUTS = [
	...IMAGE_GENERATOR_PROVIDERS,
	"openai",
	"openai_gpt_image_2",
	"openai_gpt_image_flare",
	"openai_gpt_image_sunburst"
];
function normalizeImageGeneratorProvider(provider) {
	switch (provider) {
		case "openai":
		case "openai_gpt_image_2":
		case "openai_gpt_image_sunburst": return "openai_gpt_image_2_6_sunburst";
		case "openai_gpt_image_flare": return "openai_gpt_image_2_6_flare";
		default: return provider;
	}
}
//#endregion
//#region src/image-transform-provider.ts
const IMAGE_TRANSFORM_PROVIDERS = ["recraft"];
const DEFAULT_IMAGE_TRANSFORM_PROVIDER = "recraft";
const IMAGE_GENERATION_TYPES = [
	"ai",
	"svg",
	"stock"
];
const UNPROMPTED_IMAGE_TRANSFORM_OPERATIONS = ["remove-background", "vectorize-image"];
const PROMPTED_IMAGE_TRANSFORM_OPERATIONS = ["replace-background"];
const IMAGE_TRANSFORM_OPERATIONS = [...UNPROMPTED_IMAGE_TRANSFORM_OPERATIONS, ...PROMPTED_IMAGE_TRANSFORM_OPERATIONS];
const IMAGE_TRANSFORM_ALLOWED_MIME_TYPES = [
	"image/jpeg",
	"image/png",
	"image/webp"
];
const IMAGE_TRANSFORM_LIMITS = { recraft: {
	"remove-background": {
		maxByteSize: 16e6,
		minDimension: 256,
		maxDimension: 4096,
		allowedMimeTypes: IMAGE_TRANSFORM_ALLOWED_MIME_TYPES
	},
	"vectorize-image": {
		maxByteSize: 16e6,
		minDimension: 256,
		maxDimension: 4096,
		allowedMimeTypes: IMAGE_TRANSFORM_ALLOWED_MIME_TYPES
	},
	"replace-background": {
		maxByteSize: 16e6,
		minDimension: 256,
		maxDimension: 4096,
		allowedMimeTypes: IMAGE_TRANSFORM_ALLOWED_MIME_TYPES
	}
} };
function getImageTransformLimits(provider, operation) {
	return IMAGE_TRANSFORM_LIMITS[provider][operation];
}
function isImageWithinTransformByteSizeLimit(provider, operation, byteSize) {
	return byteSize <= getImageTransformLimits(provider, operation).maxByteSize;
}
function isImageWithinTransformDimensionLimits(provider, operation, { width, height }) {
	const { minDimension, maxDimension } = getImageTransformLimits(provider, operation);
	return width <= maxDimension && height <= maxDimension && width >= minDimension && height >= minDimension;
}
//#endregion
//#region src/ipc-types.ts
let IPCSendResult = /* @__PURE__ */ function(IPCSendResult) {
	IPCSendResult[IPCSendResult["Sent"] = 0] = "Sent";
	IPCSendResult[IPCSendResult["Unreachable"] = 1] = "Unreachable";
	return IPCSendResult;
}({});
let IPCDisconnectReason = /* @__PURE__ */ function(IPCDisconnectReason) {
	IPCDisconnectReason[IPCDisconnectReason["Disposed"] = 0] = "Disposed";
	IPCDisconnectReason[IPCDisconnectReason["ConnectionLost"] = 1] = "ConnectionLost";
	return IPCDisconnectReason;
}({});
var IPCError = class extends Error {
	code;
	constructor(code, message, stack) {
		super(message);
		this.code = code;
		this.name = "IPCError";
		if (stack) this.stack = stack;
	}
};
//#endregion
//#region src/ipc-host.ts
const logger$2 = new Logger("ipc-host");
var IPCHost = class {
	requestHandlers = /* @__PURE__ */ new Map();
	notificationHandlers = /* @__PURE__ */ new Map();
	pendingRequests = /* @__PURE__ */ new Map();
	messageIdCounter = 0;
	disposed = false;
	onMessageReceivedHandler;
	sendMessageHandler;
	removeMessageListener = void 0;
	constructor(onMessageReceivedHandler, sendMessageHandler) {
		this.onMessageReceivedHandler = onMessageReceivedHandler;
		this.sendMessageHandler = sendMessageHandler;
		this.setupMessageListener();
	}
	setupMessageListener() {
		const teardown = this.onMessageReceivedHandler((message) => {
			this.handleMessage(message).catch((error) => {
				logger$2.error("Error handling IPC message:", error);
			});
		});
		if (teardown) this.removeMessageListener = teardown;
	}
	async handleMessage(message) {
		switch (message.type) {
			case "notification":
				this.handleNotification(message);
				break;
			case "request": return this.handleRequest(message);
			case "response": this.handleResponse(message);
		}
	}
	handleNotification(message) {
		(this.notificationHandlers.get(message.method) || []).forEach((handler) => {
			try {
				handler(message.payload);
			} catch (error) {
				logger$2.error(`Error in notification handler for '${message.method}':`, error);
			}
		});
	}
	async handleRequest(message) {
		const handler = this.requestHandlers.get(message.method);
		if (!handler) {
			logger$2.warn(`[IPC] received request '${message.method}' but nothing handles it`);
			this.sendResponse(message.id, message.method, void 0, {
				code: "METHOD_NOT_FOUND",
				message: `No handler found for method '${message.method}'`
			});
			return;
		}
		const startedAt = Date.now();
		try {
			const result = await handler(message.payload);
			logger$2.debug(`[IPC] handled request '${message.method}' in ${Date.now() - startedAt}ms`);
			this.sendResponse(message.id, message.method, result);
		} catch (error) {
			logger$2.warn(`[IPC] request '${message.method}' failed after ${Date.now() - startedAt}ms:`, error);
			const ipcError = error instanceof IPCError ? error : new IPCError("HANDLER_ERROR", error instanceof Error ? error.message : "Unknown error", error instanceof Error ? error.stack : "Unknown stack trace");
			this.sendResponse(message.id, message.method, void 0, {
				code: ipcError.code,
				message: ipcError.message,
				stack: ipcError.stack
			});
		}
	}
	handleResponse(message) {
		const pending = this.pendingRequests.get(message.id);
		if (!pending) {
			logger$2.warn(`Received response for unknown request ID: ${message.id}`);
			return;
		}
		this.pendingRequests.delete(message.id);
		clearTimeout(pending.timeout);
		const elapsedMs = Date.now() - pending.sentAt;
		if (message.error) {
			logger$2.warn(`[IPC] sent request '${pending.method}' was rejected after ${elapsedMs}ms: ${message.error.code} ${message.error.message}`);
			const error = new IPCError(message.error.code, message.error.message, message.error.stack);
			pending.reject(error);
		} else {
			logger$2.debug(`[IPC] sent request '${pending.method}' was answered in ${elapsedMs}ms`);
			pending.resolve(message.payload);
		}
	}
	generateMessageId() {
		return `ext-${++this.messageIdCounter}-${Date.now()}`;
	}
	sendMessage(message) {
		if (this.disposed) return 1;
		return this.sendMessageHandler(message);
	}
	sendResponse(id, method, payload, error) {
		this.sendMessage({
			id,
			type: "response",
			method,
			payload,
			error
		});
	}
	notify(method, payload) {
		const message = {
			id: this.generateMessageId(),
			type: "notification",
			method,
			payload
		};
		this.sendMessage(message);
	}
	async request(method, payload, timeoutMs = 6e4) {
		return new Promise((resolve, reject) => {
			if (this.disposed) {
				const failure = `Request '${method}' was not sent, the connection was closed`;
				logger$2.warn(failure);
				reject(new IPCError("DISPOSED", failure));
			} else {
				const id = this.generateMessageId();
				const sendResult = this.sendMessage({
					id,
					type: "request",
					method,
					payload
				});
				switch (sendResult) {
					case 0: {
						const timeout = timeoutMs >= 0 ? setTimeout(() => {
							this.pendingRequests.delete(id);
							logger$2.warn(`Request '${method}' timed out after ${timeoutMs}ms`);
							reject(new IPCError("TIMEOUT", `Request '${method}' timed out after ${timeoutMs}ms`));
						}, timeoutMs) : void 0;
						this.pendingRequests.set(id, {
							method,
							sentAt: Date.now(),
							resolve,
							reject,
							timeout
						});
						break;
					}
					case 1: {
						const failure = `Request '${method}' was not sent, the connection is gone`;
						logger$2.warn(failure);
						reject(new IPCError("UNREACHABLE", failure));
						break;
					}
					default: {
						const missing = sendResult;
						logger$2.error(`Unhandled IPC send result: ${missing}`);
						reject(new IPCError("UNREACHABLE", `Request '${method}' was not sent, the connection is gone`));
						break;
					}
				}
			}
		});
	}
	on(method, handler, options) {
		const signal = options?.signal;
		if (signal?.aborted) return;
		let handlers = this.notificationHandlers.get(method);
		if (handlers == null) {
			handlers = [];
			this.notificationHandlers.set(method, handlers);
		}
		handlers.push(handler);
		signal?.addEventListener("abort", () => {
			this.off(method, handler);
		}, { once: true });
	}
	off(method, handler) {
		const handlers = this.notificationHandlers.get(method);
		if (handlers) {
			const index = handlers.indexOf(handler);
			if (index >= 0) handlers.splice(index, 1);
			if (handlers.length === 0) this.notificationHandlers.delete(method);
		}
	}
	handle(method, handler, options) {
		const signal = options?.signal;
		if (signal?.aborted) return;
		this.requestHandlers.set(method, handler);
		signal?.addEventListener("abort", () => {
			if (this.requestHandlers.get(method) === handler) this.requestHandlers.delete(method);
		}, { once: true });
	}
	unhandle(method) {
		this.requestHandlers.delete(method);
	}
	rejectPendingRequests(reason) {
		if (this.pendingRequests.size > 0) {
			let code;
			let cause;
			switch (reason) {
				case 0:
					code = "DISPOSED";
					cause = "the connection was closed";
					break;
				case 1:
					code = "UNREACHABLE";
					cause = "the connection is gone";
					break;
				default: {
					const missing = reason;
					logger$2.error(`Unhandled IPC disconnect reason: ${missing}`);
					code = "UNREACHABLE";
					cause = "the connection is gone";
					break;
				}
			}
			logger$2.warn(`Failing ${this.pendingRequests.size} pending request(s), ${cause}`);
			for (const { method, reject, timeout } of this.pendingRequests.values()) {
				clearTimeout(timeout);
				reject(new IPCError(code, `Request '${method}' will not be answered, ${cause}`));
			}
			this.pendingRequests.clear();
		}
	}
	clearHandlers() {
		this.requestHandlers.clear();
		this.notificationHandlers.clear();
	}
	dispose() {
		if (!this.disposed) {
			this.disposed = true;
			if (this.removeMessageListener) {
				this.removeMessageListener();
				this.removeMessageListener = void 0;
			}
			this.rejectPendingRequests(0);
			this.clearHandlers();
		}
	}
};
//#endregion
//#region src/open-document.ts
const AUTO_SAVE_THROTTLE_MS = 5e3;
let AutoSaveTarget = /* @__PURE__ */ function(AutoSaveTarget) {
	AutoSaveTarget[AutoSaveTarget["DocumentFile"] = 0] = "DocumentFile";
	AutoSaveTarget[AutoSaveTarget["BackupFile"] = 1] = "BackupFile";
	AutoSaveTarget[AutoSaveTarget["None"] = 2] = "None";
	return AutoSaveTarget;
}({});
function autoSaveTargetFor(kind, fileAutoSaveTarget) {
	switch (kind) {
		case 1: return 0;
		case 0: return fileAutoSaveTarget;
		case 2: return 2;
		default: throw new Error(`Unknown document kind: ${kind}`);
	}
}
let BackupOnClose = /* @__PURE__ */ function(BackupOnClose) {
	BackupOnClose[BackupOnClose["KeepBackup"] = 0] = "KeepBackup";
	BackupOnClose[BackupOnClose["DiscardBackup"] = 1] = "DiscardBackup";
	return BackupOnClose;
}({});
let DocumentChangeState = /* @__PURE__ */ function(DocumentChangeState) {
	DocumentChangeState[DocumentChangeState["Saved"] = 0] = "Saved";
	DocumentChangeState[DocumentChangeState["Serialized"] = 1] = "Serialized";
	DocumentChangeState[DocumentChangeState["Unserialized"] = 2] = "Unserialized";
	return DocumentChangeState;
}({});
var OpenDocument = class extends EventEmitter$1 {
	kind;
	source;
	logger;
	storage;
	fileURI;
	serialize;
	serializeQueue = new TaskQueue();
	writeQueue = new TaskQueue();
	recoveredContent = void 0;
	revision = 0;
	snapshot;
	autoSavedRevision = 0;
	savedRevision = 0;
	lifecycle = 0;
	throttleTimeout = void 0;
	saveCycle = void 0;
	fileAutoSaveTarget;
	constructor(logger, storage, loaded, serialize, fileAutoSaveTarget) {
		super();
		this.logger = logger;
		this.storage = storage;
		this.fileURI = loaded.fileURI;
		this.kind = loaded.kind;
		this.source = loaded.source;
		this.snapshot = {
			content: loaded.content,
			revision: 0
		};
		this.serialize = serialize;
		this.fileAutoSaveTarget = fileAutoSaveTarget;
		if (loaded.source === 1) {
			this.savedRevision = -1;
			this.recoveredContent = loaded.content;
		}
	}
	get autoSaveTarget() {
		switch (this.source) {
			case 0: return autoSaveTargetFor(this.kind, this.fileAutoSaveTarget);
			case 1: return autoSaveTargetFor(this.kind, 1);
			default: {
				const missing = this.source;
				throw new Error(`Unknown document source: ${missing}`);
			}
		}
	}
	setFileAutoSaveTarget(target) {
		const previous = this.autoSaveTarget;
		this.fileAutoSaveTarget = target;
		if (previous === this.autoSaveTarget) return;
		this.autoSavedRevision = this.savedRevision;
		clearTimeout(this.throttleTimeout);
		this.throttleTimeout = void 0;
		this.notifyStateChanged();
		this.startAutoSaveIfIdle();
	}
	get content() {
		return this.snapshot.content;
	}
	get displayName() {
		return getDocumentDisplayName(getDocumentFileName(this.fileURI), this.kind);
	}
	get changeState() {
		if (this.revision !== this.snapshot.revision) return 2;
		if (this.revision !== this.savedRevision) return 1;
		return 0;
	}
	get isDirty() {
		return this.changeState !== 0;
	}
	updateSnapshot(content) {
		if (this.lifecycle === 2 || this.isDirty) return false;
		this.snapshot = {
			content,
			revision: this.revision
		};
		return true;
	}
	/**
	* Takes `content` as the saved document and forgets unsaved changes, which
	* can't be saved anymore: another window now edits the cloud document.
	*/
	discardChanges(content) {
		const wasDirty = this.isDirty;
		clearTimeout(this.throttleTimeout);
		this.throttleTimeout = void 0;
		this.snapshot = {
			content,
			revision: this.revision
		};
		this.autoSavedRevision = this.revision;
		this.savedRevision = this.revision;
		if (wasDirty) this.notifyStateChanged();
	}
	markChanged() {
		const wasDirty = this.isDirty;
		this.revision++;
		if (!wasDirty) this.notifyStateChanged();
		this.startAutoSaveIfIdle();
	}
	async flush() {
		clearTimeout(this.throttleTimeout);
		this.throttleTimeout = void 0;
		if (!this.isDirty) return 1;
		switch (this.lifecycle) {
			case 0: return this.runSaveCycle();
			case 1: return this.writeLastSnapshot();
			case 2: return 1;
			default: {
				const missing = this.lifecycle;
				this.logger.warn(`Unhandled document lifecycle: ${missing}`);
				return 9;
			}
		}
	}
	async writesSettled() {
		while (this.saveCycle != null) await this.saveCycle;
		await this.writeQueue.waitUntilIdle();
	}
	async writeLastSnapshot() {
		if (this.lifecycle === 2) return 1;
		return this.writeQueue.add(0, async () => {
			if (!this.isDirty) return 1;
			const target = this.autoSaveTarget;
			const serialized = this.snapshot;
			switch (target) {
				case 0: {
					const failure = await this.storage.write(this.fileURI, serialized.content);
					if (failure !== 0) {
						this.logger.warn(`Failed to auto-save ${this.fileURI}`, failure);
						return failure;
					}
					this.autoSavedRevision = serialized.revision;
					this.markSaved(serialized.revision, 0);
					await this.storage.deleteBackup();
					return 0;
				}
				case 1: {
					const result = await this.storage.writeBackup(serialized.content);
					if (result === 0 && this.autoSaveTarget === target) this.autoSavedRevision = serialized.revision;
					return result;
				}
				case 2: return 4;
				default: {
					const missing = target;
					this.logger.warn(`Unhandled auto-save target: ${missing}`);
					return 4;
				}
			}
		});
	}
	async saveTo(fileURI) {
		if (this.lifecycle === 2) return 1;
		let snapshot;
		try {
			snapshot = await this.takeSnapshot({
				fileURI,
				userInitiated: true,
				newFileToken: false
			});
		} catch (e) {
			this.logger.warn("Failed to serialize the document for a save", e);
			return 8;
		}
		this.snapshot = snapshot;
		return this.writeQueue.add(0, async () => {
			const failure = await this.storage.write(fileURI, snapshot.content);
			if (failure !== 0) {
				this.logger.warn(`Failed to save ${fileURI}`, failure);
				return failure;
			}
			this.markSaved(snapshot.revision, 0);
			this.autoSavedRevision = snapshot.revision;
			await this.storage.deleteBackup();
			return 0;
		});
	}
	async writeBackupSnapshot() {
		if (this.lifecycle === 2) return 1;
		return this.writeQueue.add(0, async () => {
			if (!this.isDirty) return 1;
			const target = this.autoSaveTarget;
			const serialized = this.snapshot;
			switch (target) {
				case 0:
				case 1: {
					const result = await this.storage.writeBackup(serialized.content);
					if (result === 0 && this.autoSaveTarget === target) this.autoSavedRevision = serialized.revision;
					return result;
				}
				case 2: return 4;
				default: {
					const missing = target;
					this.logger.warn(`Unhandled auto-save target: ${missing}`);
					return 4;
				}
			}
		});
	}
	async writeLastSnapshotOrBackup() {
		const result = await this.writeLastSnapshot();
		switch (result) {
			case 0:
			case 1: return result;
			default: return this.writeBackupSnapshot();
		}
	}
	suspendSerialization() {
		if (this.lifecycle === 0) {
			this.lifecycle = 1;
			clearTimeout(this.throttleTimeout);
			this.throttleTimeout = void 0;
		}
	}
	resumeSerialization() {
		if (this.lifecycle === 1) {
			this.lifecycle = 0;
			this.startAutoSaveIfIdle();
		}
	}
	async close() {
		this.lifecycle = 2;
		clearTimeout(this.throttleTimeout);
		this.throttleTimeout = void 0;
		this.removeAllListeners();
		await this.writeQueue.waitUntilIdle();
	}
	async closeDiscardingChanges(backup) {
		await this.close();
		switch (backup) {
			case 0:
				if (this.source === 1 && this.recoveredContent != null) await this.storage.writeBackup(this.recoveredContent);
				else await this.storage.deleteBackup();
				break;
			case 1:
				await this.storage.deleteBackup();
				break;
			default: {
				const missing = backup;
				this.logger.warn(`Unhandled backup disposition: ${missing}`);
				break;
			}
		}
	}
	startAutoSaveIfIdle() {
		if (this.lifecycle !== 0 || this.revision === this.autoSavedRevision || !this.isDirty || this.autoSaveTarget === 2 || this.throttleTimeout != null || this.saveCycle != null) return;
		this.throttleTimeout = setTimeout(() => {
			this.throttleTimeout = void 0;
			this.startAutoSaveIfIdle();
		}, AUTO_SAVE_THROTTLE_MS);
		this.runSaveCycle().then((result) => {
			switch (result) {
				case 0:
				case 1: break;
				default: try {
					this.emit("auto-save-failed", result);
				} catch (e) {
					this.logger.error("The auto-save failure listener failed", e);
					this.emit("error", e);
				}
			}
		}).catch((e) => {
			this.logger.error("The background auto-save failed", e);
			this.emit("error", e);
		});
	}
	async runSaveCycle() {
		const running = this.saveCycle;
		if (running != null) {
			const result = await running;
			if (this.changeState === 2) return this.runSaveCycle();
			return result;
		}
		const pending = this.serializeAndWrite().finally(() => {
			if (this.saveCycle === pending) {
				this.saveCycle = void 0;
				this.startAutoSaveIfIdle();
			}
		});
		this.saveCycle = pending;
		return pending;
	}
	async serializeAndWrite() {
		if (this.lifecycle !== 0) return 1;
		let snapshot;
		try {
			snapshot = await this.takeSnapshot({
				fileURI: this.fileURI,
				userInitiated: false,
				newFileToken: false
			});
			this.snapshot = snapshot;
		} catch (e) {
			this.logger.warn("Failed to serialize the document for an auto-save", e);
		}
		const writeResult = await this.writeLastSnapshot();
		switch (writeResult) {
			case 0:
			case 1: break;
			default: {
				const backupResult = await this.writeBackupSnapshot();
				if (backupResult !== 0) this.logger.warn(`Failed to back up ${this.fileURI} after a failed auto-save`, backupResult);
				break;
			}
		}
		if (snapshot != null) return writeResult;
		if (this.lifecycle !== 0) return writeResult;
		switch (writeResult) {
			case 0:
			case 1: return 8;
			default: return writeResult;
		}
	}
	takeSnapshot(request) {
		return this.serializeQueue.add(0, async () => {
			const revision = this.revision;
			return {
				content: (await this.serialize(request)).content,
				revision
			};
		});
	}
	markSaved(revision, source) {
		const wasDirty = this.isDirty;
		const previousSource = this.source;
		this.savedRevision = revision;
		this.source = source;
		if (wasDirty !== this.isDirty || previousSource !== source) this.notifyStateChanged();
	}
	notifyStateChanged() {
		try {
			this.emit("state-changed");
		} catch (e) {
			this.logger.error("The document state listener failed", e);
			this.emit("error", e);
		}
	}
};
//#endregion
//#region src/resource-device.ts
let FileReadErrorCode = /* @__PURE__ */ function(FileReadErrorCode) {
	FileReadErrorCode["NotFound"] = "FILE_NOT_FOUND";
	FileReadErrorCode["NotPermitted"] = "FILE_NOT_PERMITTED";
	FileReadErrorCode["IsFolder"] = "FILE_IS_FOLDER";
	return FileReadErrorCode;
}({});
function getInitParamsForDevice(device, connectedAgents) {
	return {
		documentState: device.getDocumentState(),
		theme: device.getActiveThemeKind(),
		connectedAgents,
		browserUrl: device.getBrowserUrl?.(),
		hostVersion: device.getHostVersion(),
		agentWorkspace: device.getAgentWorkspace()
	};
}
//#endregion
//#region src/share-live-update.ts
const logger$1 = new Logger("share-live-update");
const SHARE_LIVE_UPDATE_POLL_MS = 5e3;
function manifestFingerprint(manifest) {
	const entries = Object.entries(manifest.files).sort(([a], [b]) => a < b ? -1 : a > b ? 1 : 0);
	const hashed = entries.every(([, file]) => file.sha256 !== void 0);
	const files = entries.map(([path, file]) => `${path}=${hashed ? file.sha256 : file.id}`).join("\n");
	return `${hashed ? "" : manifest.version}|${manifest.rootPath}|${files}`;
}
/**
* Polls the share manifest while the page is visible and hands every newly
* published manifest to `onChange`. The manifest counts as handled only once
* `onChange` has resolved; a failed check or `onChange` keeps the previous
* fingerprint so the next poll retries.
*/
var ShareLiveUpdateWatcher = class {
	source;
	onChange;
	fingerprint;
	timer;
	checking = false;
	disposed = false;
	onVisibilityChange = () => {
		if (this.isVisible()) this.check();
	};
	constructor(source, onChange) {
		this.source = source;
		this.onChange = onChange;
		this.start();
	}
	dispose() {
		this.disposed = true;
		if (this.timer !== void 0) {
			clearInterval(this.timer);
			this.timer = void 0;
		}
		if (typeof document !== "undefined") document.removeEventListener("visibilitychange", this.onVisibilityChange);
	}
	async start() {
		try {
			this.fingerprint = manifestFingerprint(await this.source.getManifest());
		} catch {
			return;
		}
		if (this.disposed) return;
		if (typeof document !== "undefined") document.addEventListener("visibilitychange", this.onVisibilityChange);
		this.timer = setInterval(() => {
			this.check();
		}, SHARE_LIVE_UPDATE_POLL_MS);
	}
	isVisible() {
		return typeof document === "undefined" || document.visibilityState === "visible";
	}
	async check() {
		if (this.checking || this.disposed || !this.isVisible()) return;
		this.checking = true;
		try {
			const manifest = await this.source.refreshManifest();
			const fingerprint = manifestFingerprint(manifest);
			if (this.disposed || fingerprint === this.fingerprint) return;
			try {
				await this.onChange(manifest);
			} catch (err) {
				logger$1.warn("check() applying the new publish failed; retrying on the next poll", err instanceof Error ? err.message : String(err));
				return;
			}
			if (!this.disposed) this.fingerprint = fingerprint;
		} catch (err) {
			logger$1.debug("check() check skipped", err instanceof Error ? err.message : String(err));
		} finally {
			this.checking = false;
		}
	}
};
//#endregion
//#region src/shared-document-provider.ts
const logger = new Logger("shared-document-provider");
var SharedDocumentProvider = class {
	shareToken;
	manifestPromise;
	cachedManifest;
	manifestEtag;
	version;
	webHost;
	getAuthToken;
	constructor(shareToken, options) {
		if (!shareToken) throw new Error("SharedDocumentProvider requires a share token.");
		if (!options.webHost) throw new Error("SharedDocumentProvider requires a webHost.");
		this.shareToken = shareToken;
		this.version = options.version;
		this.webHost = options.webHost;
		this.getAuthToken = options.getAuthToken;
		this.manifestPromise = this.fetchManifest();
	}
	getManifest() {
		return this.manifestPromise;
	}
	async refreshManifest() {
		const manifest = await this.fetchManifest();
		this.manifestPromise = Promise.resolve(manifest);
		return manifest;
	}
	async read(filePath) {
		if (filePath.startsWith("/")) filePath = filePath.slice(1);
		const file = (await this.manifestPromise).files[filePath];
		if (!file) throw new Error(`Shared document file not found: ${filePath}`);
		const downloadUrl = await this.fetchObjectDownloadUrl(file.id);
		const response = await fetch(downloadUrl);
		if (!response.ok) throw new Error(`Failed to read shared document file "${filePath}" (${response.status}).`);
		const rawBytes = new Uint8Array(await response.arrayBuffer());
		let bytes;
		try {
			bytes = decompressSharePenBytes(rawBytes, file.contentType);
		} catch (error) {
			if (error instanceof SharePenDecompressLimitError) logger.warn("read() Share pen decompression limit exceeded", error);
			throw error;
		}
		return {
			bytes,
			contentType: file.contentType
		};
	}
	async fetchObjectDownloadUrl(objectId) {
		const url = this.buildObjectUrl(objectId);
		url.searchParams.set("format", "url");
		const response = await fetch(url, {
			cache: "no-store",
			credentials: "include",
			headers: this.authHeaders()
		});
		if (!response.ok) throw new Error(`Failed to resolve shared object download URL (${response.status}).`);
		return (await response.json()).url;
	}
	async fetchManifest() {
		const response = await fetch(this.buildManifestUrl(), {
			cache: "no-store",
			credentials: "include",
			headers: this.authHeaders()
		});
		if (response.status === 204) {
			if (!this.cachedManifest) throw new Error("Shared document manifest returned 204 without a cached body.");
			return this.cachedManifest;
		}
		if (!response.ok) throw new Error(`Failed to load shared document manifest (${response.status}).`);
		const manifest = await response.json();
		this.cachedManifest = manifest;
		if (manifest.etag) this.manifestEtag = manifest.etag;
		return manifest;
	}
	/** Only for the share API; the signed storage URL must not receive the token. */
	authHeaders() {
		const token = this.getAuthToken?.();
		return token ? { Authorization: `Bearer ${token}` } : void 0;
	}
	buildManifestUrl() {
		const url = new URL(`/s/${encodeURIComponent(this.shareToken)}/manifest`, this.webHost);
		if (this.version !== void 0) url.searchParams.set("v", String(this.version));
		else if (this.manifestEtag) url.searchParams.set("etag", this.manifestEtag);
		return url;
	}
	buildObjectUrl(objectId) {
		const url = new URL(`/s/${encodeURIComponent(this.shareToken)}/objects/${encodeURIComponent(objectId)}`, this.webHost);
		if (this.version !== void 0) url.searchParams.set("v", String(this.version));
		return url;
	}
};
//#endregion
//#region src/sse.ts
function parseFrame(raw) {
	let event;
	const dataLines = [];
	for (const line of raw.split("\n")) {
		if (!line || line.startsWith(":")) continue;
		const fieldValueSeparator = line.indexOf(":");
		const field = fieldValueSeparator === -1 ? line : line.slice(0, fieldValueSeparator);
		let value = fieldValueSeparator === -1 ? "" : line.slice(fieldValueSeparator + 1);
		if (value.startsWith(" ")) value = value.slice(1);
		if (field === "data") dataLines.push(value);
		else if (field === "event") event = value;
	}
	if (dataLines.length === 0) return;
	return {
		event,
		data: dataLines.join("\n")
	};
}
async function* parseSSEStream(body) {
	const reader = body.getReader();
	const decoder = new TextDecoder();
	let buffer = "";
	try {
		while (true) {
			const { done, value } = await reader.read();
			if (done) break;
			buffer += decoder.decode(value, { stream: true }).replace(/\r\n/g, "\n");
			let frameBoundary = buffer.indexOf("\n\n");
			while (frameBoundary !== -1) {
				const message = parseFrame(buffer.slice(0, frameBoundary));
				if (message) yield message;
				buffer = buffer.slice(frameBoundary + 2);
				frameBoundary = buffer.indexOf("\n\n");
			}
		}
		const message = parseFrame(buffer);
		if (message) yield message;
	} finally {
		await reader.cancel().catch(() => {});
	}
}
//#endregion
//#region src/subq.ts
const SUBQ_PROVIDER_ID = "subq";
const SUBQ_BASE_URL = "https://api.subq.ai/v1";
const SUBQ_SAVANT = {
	id: "subq-savant-1.4",
	name: "SubQ Savant 1.4",
	pricing: {
		input: .1,
		output: .5,
		cacheRead: .01
	},
	contextWindow: 4e6,
	maxTokens: 131072,
	effortLevels: [
		"low",
		"high",
		"max"
	]
};
const SUBQ_PROVIDER = {
	name: "SubQ",
	baseUrl: SUBQ_BASE_URL,
	api: "openai-completions",
	models: [{
		id: SUBQ_SAVANT.id,
		name: SUBQ_SAVANT.name,
		reasoning: true,
		input: ["text", "image"],
		cost: {
			...SUBQ_SAVANT.pricing,
			cacheWrite: 0
		},
		contextWindow: SUBQ_SAVANT.contextWindow,
		maxTokens: SUBQ_SAVANT.maxTokens,
		thinkingLevelMap: toThinkingLevelMap(SUBQ_SAVANT.effortLevels),
		compat: {
			supportsDeveloperRole: false,
			supportsStore: true,
			supportsReasoningEffort: true,
			supportsUsageInStreaming: false,
			supportsStrictMode: true,
			maxTokensField: "max_tokens",
			thinkingFormat: "openai"
		}
	}]
};
//#endregion
//#region src/svg-generator-provider.ts
const SVG_GENERATOR_PROVIDERS = [
	"pen",
	"pen_pro",
	"quiver",
	"quiver_telos",
	"recraft"
];
const DEFAULT_SVG_GENERATOR_PROVIDER = "pen";
function defaultSvgGeneratorProvider(premiumModelsEnabled) {
	return premiumModelsEnabled ? "pen_pro" : "pen";
}
const FREE_SVG_GENERATOR_PROVIDERS = ["pen"];
function isSvgGeneratorProvider(value) {
	return SVG_GENERATOR_PROVIDERS.includes(value);
}
function isPremiumSvgGeneratorProvider(provider) {
	return !FREE_SVG_GENERATOR_PROVIDERS.includes(provider);
}
const MAX_ICON_SET_SIZE = 9;
//#endregion
//#region src/unique-id.ts
const { randomUUID } = new ShortUniqueId({ length: 5 });
const { randomUUID: randomLetter } = new ShortUniqueId({
	length: 1,
	dictionary: "alpha"
});
/**
* Generates a unique ID for nodes in .pen documents.
*
* IDs always start with a letter so they're valid JS identifiers —
* `execute` parses operations like `U(abc12, ...)` as JS, which breaks if
* an ID starts with a digit.
*/
function createUniqueId() {
	const id = randomUUID();
	return /^[0-9]/.test(id) ? randomLetter() + id : id;
}
//#endregion
//#region src/uri-segment.ts
const ALLOWED_URI_SEGMENT_CHARS = /^[a-zA-Z0-9_-]+$/;
const ALLOWED_URI_SEGMENT_CHARS_WITH_DOTS = /^[a-zA-Z0-9._-]+$/;
const WINDOWS_RESERVED_NAMES = /^(CON|PRN|AUX|NUL|COM[0-9]|LPT[0-9])(\..+)?$/i;
const RESERVED_ITEM_NAMES = /* @__PURE__ */ new Set(["settings"]);
/**
* Sanitize a string into a valid URI segment.
* Strips forbidden characters, collapses runs of hyphens, trims edges.
*
* With `allowDots: true`, dots are preserved (for filenames).
*/
function sanitizeURISegment(value, options) {
	const { allowDots = false, trimEdges = true, maxLength = 255 } = options ?? {};
	const trimmed = value.trim();
	if (trimmed.length === 0) return "";
	const forbiddenPattern = allowDots ? /[^a-zA-Z0-9._-]/g : /[^a-zA-Z0-9_-]/g;
	let result = trimmed.replace(forbiddenPattern, "-");
	result = result.replace(/-{2,}/g, "-");
	if (allowDots) result = result.replace(/\.{2,}/g, ".");
	if (trimEdges) {
		const edgeChars = allowDots ? /^[._-]+|[._-]+$/g : /^[_-]+|[_-]+$/g;
		result = result.replace(edgeChars, "");
	}
	if (result.length > maxLength) result = result.slice(0, maxLength);
	return result;
}
/**
* Validate a URI segment (slug, username, filename base) for safe use in URLs.
* Returns an error message string if invalid, or null if valid.
*
* With `allowDots: true`, dots are permitted (for filenames).
* Must start and end with a letter or digit.
*/
function validateURISegment(value, options) {
	const { allowDots = false, minLength = 1, maxLength = 255 } = options ?? {};
	const trimmed = value.trim();
	if (trimmed.length < minLength || trimmed.length > maxLength) return `Must be between ${minLength} and ${maxLength} characters`;
	if (!(allowDots ? ALLOWED_URI_SEGMENT_CHARS_WITH_DOTS : ALLOWED_URI_SEGMENT_CHARS).test(trimmed)) return `Can only contain ${allowDots ? "letters, numbers, hyphens, underscores, and dots" : "letters, numbers, hyphens, and underscores"}`;
	if (!/^[a-zA-Z0-9]/.test(trimmed) || !/[a-zA-Z0-9]$/.test(trimmed)) return "Must start and end with a letter or number";
	if (allowDots && (trimmed.startsWith(".") || trimmed.endsWith("."))) return "Cannot start or end with a dot";
	if (WINDOWS_RESERVED_NAMES.test(trimmed)) return `"${trimmed}" is a reserved name`;
	if (RESERVED_ITEM_NAMES.has(trimmed.toLowerCase())) return `"${trimmed}" is a reserved name`;
	return null;
}
//#endregion
//#region src/usage.ts
/**
* Feature key for the per-organization MCP active-days meter. Rather than
* counting individual tool calls, this meters the number of distinct calendar
* days (in the user's local timezone) on which any MCP tool was used during the
* current billing period. Single source of truth shared by the host gate
* (lib/ipc) and the editor usage UI (lib/editor).
*/
const MCP_USAGE_DAYS_FEATURE_KEY = "mcp_usage_days";
/**
* Feature key for pen.dev Pro inference access. Binary access: a configured
* limit of 0 disables it, unlimited (or unset) enables it. Gates the inference
* proxy and the editor's pen.dev model dropdown; the spend cap is a separate
* metered feature, PEN_INFERENCE_BUDGET_FEATURE_KEY.
*/
const PEN_INFERENCE_FEATURE_KEY = "pen_inference";
/**
* Feature key for the pen.dev Pro inference budget. Metered per organization:
* the limit is whole USD per billing period and usage is the spend recorded
* by the inference proxy, stored in $0.0001 units. An org needs both this
* budget and PEN_INFERENCE_FEATURE_KEY access to run pen.dev models.
*/
const PEN_INFERENCE_BUDGET_FEATURE_KEY = "pen_inference_budget_usd";
/**
* Feature key for the per-organization parallel-agents cap. Its limit value is
* the maximum number of parallel agents a user may select in the prompt
* toolbar.
*/
const PARALLEL_AGENTS_FEATURE_KEY = "parallel_agents";
/**
* Feature key for the per-seat image/SVG generation meter. Each member of an
* organization gets the configured limit for their own seat.
*/
const IMAGE_GENERATIONS_FEATURE_KEY = "image_generations";
/**
* Feature key for premium image models, every image generator provider except
* Nano Banana Lite. Binary access: a configured limit of 0 disables it,
* unlimited (or unset) enables it.
*/
const PREMIUM_IMAGE_MODELS_FEATURE_KEY = "premium_image_models";
let _billingEnabled = false;
function setBillingEnabled(enabled) {
	_billingEnabled = enabled;
}
function isBillingEnabled() {
	return _billingEnabled;
}
//#endregion
//#region src/workspace.ts
const SHARED_WORKSPACE_NAME = "Shared";
/** The user's own personal org: personal and created by them. */
function isOwnPersonalOrganization(org, userId) {
	return org.isPersonal && org.createdBy === userId;
}
function findOwnPersonalOrganization(organizations, userId) {
	return organizations.find((org) => isOwnPersonalOrganization(org, userId));
}
//#endregion
//#region src/workspace-types.ts
const WORKSPACE_MEMBER_ROLES = [
	"owner",
	"admin",
	"contributor",
	"viewer"
];
//#endregion
export { AGENT_CURSOR_DETAIL_WEIGHT, AGENT_CURSOR_FONT_FAMILY, AGENT_CURSOR_NAME_WEIGHT, AGENT_CURSOR_OUTLINE_COLOR, AGENT_CURSOR_SHADOW_COLOR, AGENT_CURSOR_SIZES, AGENT_CURSOR_SVG_PATH, AGENT_CURSOR_TEXT_COLOR, AGENT_CURSOR_TIP_X, AGENT_CURSOR_TIP_Y, AGENT_CURSOR_VIEWBOX, AGENT_IMAGE_ATTACHMENT_MAX_HEIGHT, AGENT_IMAGE_ATTACHMENT_MAX_WIDTH, AGENT_PRESENCE_COLOR, AGENT_SKILL_FOLDERS, AUTO_SAVE_THROTTLE_MS, AgentCursorMotion, AgentCursorMotionStyle, AgentCursorMoveResult, AttachDocumentKind, AttachmentError, AutoSaveTarget, BROWSER_IMPORT_CHUNK_LENGTH, BROWSER_IMPORT_CLIPBOARD_MIME_TYPE, BROWSER_IMPORT_CLIPBOARD_VERSION, BROWSER_IMPORT_FONT_FORMATS, BROWSER_IMPORT_IMAGE_FORMATS, BROWSER_IMPORT_MAX_LENGTH, BROWSER_IMPORT_TIMEOUT_MS, BROWSER_VIEW_DEVICE_PRESETS, BROWSER_VIEW_DEVICE_ZOOM_MIN, BROWSER_VIEW_ZOOM_DEFAULT, BROWSER_VIEW_ZOOM_MAX, BROWSER_VIEW_ZOOM_MIN, BUNDLED_DOCUMENTS, BUNDLED_URI_SCHEME, BackupOnClose, BundledDocumentCategory, CHAT_TITLE_MAX_LENGTH, CLOSE_DOCUMENT_REQUEST, CLOUD_DOCUMENT_HEARTBEAT_INTERVAL_MS, CLOUD_DOCUMENT_MAX_BLOB_SIZE, CLOUD_DOCUMENT_PATH_MAX_LENGTH, CLOUD_DOCUMENT_POLL_INTERVAL_MS, CLOUD_DOCUMENT_RECENTS_LIMIT, CLOUD_DOCUMENT_ROOT_PATH, COLORS, CSS_COLOR_FILTER_NAMES, CURSOR_MODEL_PREFIX, CUSTOM_PROVIDER_API_TYPES, CanvasLocation, ChatMessageDataKind, ChatMessageUnavailable, CloudCopyFailure, CloudCopyStatus, CloudDocumentClient, CloudDocumentEditLock, CloudDocumentHttpError, CloudDocumentStorage, CloudDocumentWatcher, CompletionStreamScanner, DEFAULT_CUSTOM_PROVIDER_CONTEXT_WINDOW, DEFAULT_EFFORT_LEVELS, DEFAULT_IMAGE_GENERATOR_PROVIDER, DEFAULT_IMAGE_TRANSFORM_PROVIDER, DEFAULT_PREMIUM_IMAGE_GENERATOR_PROVIDER, DEFAULT_SVG_GENERATOR_PROVIDER, DESKTOP_BROWSER_SIDEBAR_TRANSITION_MS, DESKTOP_TAB_BAR_HEIGHT, DESKTOP_TAB_BAR_ISLAND_HEIGHT, DESKTOP_TAB_BAR_ISLAND_INSET, DESKTOP_TAB_BAR_TABS_HEIGHT, DEVICE_AUTH_LOCAL_CALLBACK_PATH, DEVICE_AUTH_OOB_REDIRECT_URI, DashboardOpenKind, DashboardPreviewKind, DashboardRemoval, DesktopShareStatus, DesktopTitlebarAction, DesktopTitlebarCover, DocumentChangeState, DocumentContentKind, DocumentKind, DocumentSaveResult, DocumentSource, EFFORT_LEVELS, ESTIMATED_CHARS_PER_TOKEN, ESTIMATED_TOKENS_PER_IMAGE, FREE_IMAGE_GENERATOR_PROVIDERS, FREE_SVG_GENERATOR_PROVIDERS, FileReadErrorCode, GitRefKind, HOST_SETTING_DEFAULTS, IMAGE_GENERATIONS_FEATURE_KEY, IMAGE_GENERATION_TYPES, IMAGE_GENERATOR_PROVIDERS, IMAGE_GENERATOR_PROVIDER_INPUTS, IMAGE_TRANSFORM_ALLOWED_MIME_TYPES, IMAGE_TRANSFORM_LIMITS, IMAGE_TRANSFORM_OPERATIONS, IMAGE_TRANSFORM_PROVIDERS, IPCDisconnectReason, IPCError, IPCHost, IPCSendResult, ITERATION_MODES, LOG_LEVELS, Logger, MAX_ATTACHMENT_BYTES, MAX_COPIED_ATTACHMENT_BYTES, MAX_ICON_SET_SIZE, MAX_IMAGE_ATTACHMENT_BASE64_BYTES, MAX_LOADED_MESSAGE_CHARS, MAX_OFFLINE_MS, MAX_PAGE_CHARS, MAX_PAGE_MESSAGES, MCP_USAGE_DAYS_FEATURE_KEY, NEW_DOCUMENT_FILE_NAME, OG_PREVIEW_IMAGE_HEIGHT, OG_PREVIEW_IMAGE_WIDTH, OPEN_CANVAS_TOOL, OPEN_DOCUMENT_REQUEST, OpenDocument, PARALLEL_AGENTS_FEATURE_KEY, PEN_CURSOR_LABEL_OFFSET, PEN_CURSOR_SVG_PATH, PEN_INFERENCE_BUDGET_EXCEEDED_CODE, PEN_INFERENCE_BUDGET_FEATURE_KEY, PEN_INFERENCE_FEATURE_KEY, PEN_INFERENCE_REQUEST_TOO_LARGE_ERROR, PEN_PROVIDER_ID, PREMIUM_IMAGE_MODELS_FEATURE_KEY, PROMPTED_IMAGE_TRANSFORM_OPERATIONS, PenFeedbackError, PenFeedbackRating, RESERVED_OUTPUT_TOKENS, ReferenceKind, SHARED_SKILL_FOLDER, SHARED_WORKSPACE_NAME, SHARE_EXTENSION, SHARE_LIVE_UPDATE_POLL_MS, SHARE_MAX_FILES, SHARE_PEN_MAX_DECODED_BYTES, SHARE_PEN_ZSTD_CONTENT_TYPE, SKIA_IMAGE_FORMATS, START_TASK_TOOL, SUBQ_BASE_URL, SUBQ_PROVIDER, SUBQ_PROVIDER_ID, SUBQ_SAVANT, SVG_GENERATOR_PROVIDERS, ShareLiveUpdateWatcher, SharePenDecompressLimitError, SharedDocumentProvider, TOOL_TIMEOUTS_MS, TaskQueue, UNPROMPTED_IMAGE_TRANSFORM_OPERATIONS, URI, WEB_AUTH_DEVICE_CODE_TIMEOUT_MS, WEB_AUTH_TIMEOUT_MS, WORKSPACE_ALLOWED_EXTENSIONS, WORKSPACE_MEMBER_ROLES, WorkspaceFolderChangeKind, addConversationUsage, agentSupportsSteering, autoSaveTargetFor, backgroundUrlLayerStyle, browserImportAssetFileName, browserImportAssetMime, browserPreviewNodePath, browserPreviewURI, bundledDocumentFileName, bundledLibraryFileName, bytesFromBase64, bytesToBase64, canCopyToCloud, chatDocumentId, chatDocumentURI, checkResizedImageSize, clampBrowserViewZoom, clampEffortLevel, cloudDocumentFileURI, cloudDocumentIdFromLink, cloudDocumentIdentity, cloudDocumentPageURL, cloudDocumentPath, cloudDocumentURI, collectToolOutputImages, computeInferenceCostMicroUsd, createCloudDocument, createConversationUsage, createInlineAttachment, createUniqueId, cropSvgSpriteMarkup, cssBackgroundBounds, cssColorFilterFragment, decodeDataUri, decodeDataUriText, decompressSharePenBytes, defaultSvgGeneratorProvider, deleteCloudDocument, describeSaveFailure, detectFileType, documentTools, estimateBilledTokensFromChars, estimateChatSessionFileTokens, estimatePromptTokens, estimateReservationMicroUsd, estimateTokensFromChars, fetchPenModelCatalog, fileAttachmentTempPath, fileReferenceClipboard, fileTypeForExtension, fileTypeForMime, findBundledDocument, findOwnPersonalOrganization, fitImageAttachmentSize, fontFormatFromCssFormat, fontFormatFromMime, fontSourceFormat, formatAppState, formatRelativeTime, getAgentCursorFill, getAgentCursorGeometry, getAgentFlashTiming, getAgentTypeFromModelID, getBrowserViewDevicePreset, getBrowserViewMinZoom, getDefaultAgentConfig, getDefaultModel, getDocumentDisplayName, getDocumentFileName, getFirstCSSURL, getImageTransformLimits, getInitParamsForDevice, getSupportedModels, goodiesFilePath, handleChatSessions, hasBrowserViewDeviceViewport, hasEffortChoice, hasStoredDataReferences, hexToRgba, imageAttachmentFitsAsIs, imageFormatFromMime, isAgentImageMime, isBillingEnabled, isBundledDocumentURI, isCloudCopyActive, isCloudDocumentId, isDomSnapshot, isDomSnapshotNode, isEffortLevel, isHostSettingKey, isHostSettingValue, isImageWithinTransformByteSizeLimit, isImageWithinTransformDimensionLimits, isModelNameSupported, isOwnPersonalOrganization, isPenInferenceBudgetError, isPenInferenceRequestTooLargeError, isPremiumImageGeneratorProvider, isPremiumSvgGeneratorProvider, isSvgGeneratorProvider, isSvgUrl, isText, isValidCloudDocumentPath, isValidDocumentFileName, isValidEmailAddress, isWorkspaceAllowedExtension, isWorkspaceChatAttachableExtension, isWorkspaceImageExtension, keepEditLockWhileLoading, linkToNode, linkedNodePath, listCloudDocuments, mapCanvasModelsToThirdParty, maskApiKey, noPathAttachmentError, nonBrowserPiProviders, normalizeChatTitle, normalizeFileExtension, normalizeFilePathKey, normalizeImageGeneratorProvider, normalizeModelID, oauthPiProviders, omitChatSessionFile, openedDocumentText, parseBrowserImportClipboardData, parseCloudDocumentURI, parseCompletionUsage, parseCssFilterFunctions, parseHostSettingsUpdate, parseSSEStream, parseToolName, penFileName, pickBestFontSource, prepareStoredMessage, readStoredMessageData, receiveBrowserImport, removeCloudDocumentRecents, renameCloudDocument, resizedImageMime, resolveCssPositionToken, resolveModelEffort, resolvePenModelId, restoreStoredData, retractPenFeedback, rewriteSvgImageHrefs, sanitizeURISegment, sendPenFeedback, serializeBrowserImportClipboardData, setBillingEnabled, shouldShowProviderStatus, splitCSSArguments, splitCssBackgroundTokens, summarizeHttpErrorBody, supportedPiProviders, svgImageHrefs, svgRootIntrinsicSize, templateFileName, toPenSupportedModel, toThinkingLevelMap, tooLargeToCopyError, unavailableChatMessage, undecodableImageError, uriBasename, uriDisplayString, uriStringDisplayString, uriWithFilePath, validateURISegment, withPenModelCatalog, wrapPencilModelId };

//# sourceMappingURL=index.mjs.map