import { createRequire } from "node:module";
import * as os from "node:os";
import * as path from "node:path";
import { AGENT_SKILL_FOLDERS, CURSOR_MODEL_PREFIX, DEFAULT_CUSTOM_PROVIDER_CONTEXT_WINDOW, DEFAULT_EFFORT_LEVELS, PEN_PROVIDER_ID, SHARED_SKILL_FOLDER, START_TASK_TOOL, SUBQ_PROVIDER, SUBQ_PROVIDER_ID, bytesToBase64, fetchPenModelCatalog, isModelNameSupported, resolvePenModelId, supportedPiProviders, toThinkingLevelMap } from "@ha/shared";
import * as fs from "node:fs/promises";
import * as fsSync from "node:fs";
import { existsSync } from "node:fs";
import { createSdkMcpServer, importSessionToStore, listSessions, query } from "@anthropic-ai/claude-agent-sdk";
import { getMcpConfiguration, toolSchemas } from "@ha/mcp";
import { EventEmitter } from "eventemitter3";
import { jsonrepair } from "jsonrepair";
import { fromJSONSchema } from "zod/v4";
import { Agent, Cursor, configureCursorSdk } from "@cursor/sdk";
import { toolSchemas as toolSchemas$1 } from "@ha/mcp/schemas";
import { getTurnIndex } from "@woov/rl-sdk";
//#region src/pi/custom-providers.ts
const PEN_MODELS_JSON_PATH = path.join(os.homedir(), ".pencil", "models.json");
async function readModelsJson() {
	let raw;
	try {
		raw = await fs.readFile(PEN_MODELS_JSON_PATH, "utf8");
	} catch {
		return { providers: {} };
	}
	try {
		const parsed = JSON.parse(raw);
		if (parsed === null || parsed.providers === null) throw new Error("missing providers object");
		return parsed;
	} catch (error) {
		throw new Error(`Cannot update ${PEN_MODELS_JSON_PATH}: ${error instanceof Error ? error.message : String(error)}`);
	}
}
async function writeModelsJson(config) {
	await fs.mkdir(path.dirname(PEN_MODELS_JSON_PATH), { recursive: true });
	await fs.writeFile(PEN_MODELS_JSON_PATH, JSON.stringify(config, null, 2), "utf8");
}
function toCustomProviderConfig(id, provider) {
	const model = provider.models?.[0];
	if (!provider.baseUrl || !provider.api || !model?.id || !provider.models) return;
	return {
		id,
		name: provider.name ?? id,
		baseUrl: provider.baseUrl,
		api: provider.api,
		models: provider.models.map((model) => ({
			modelId: model.id,
			contextWindow: model.contextWindow,
			maxTokens: model.maxTokens
		})),
		compat: provider.api === "openai-completions" ? {
			...provider.compat,
			...model.compat
		} : void 0
	};
}
async function loadCustomProviders() {
	const config = await readModelsJson();
	return Object.entries(config.providers).map(([id, provider]) => toCustomProviderConfig(id, provider)).filter((provider) => Boolean(provider));
}
function slugify(name) {
	return name.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "").slice(0, 32);
}
function generateCustomProviderId(name, config) {
	const reserved = /* @__PURE__ */ new Set([
		"anthropic",
		"openai-codex",
		...supportedPiProviders,
		...Object.keys(config.providers)
	]);
	const base = slugify(name) || "custom";
	let id = base;
	let suffix = 2;
	while (reserved.has(id)) id = `${base}-${suffix++}`;
	return id;
}
async function upsertCustomProvider(input) {
	if (!input.models.length) throw new Error("Add at least one model.");
	const modelIds = /* @__PURE__ */ new Set();
	for (const model of input.models) {
		const modelId = model.modelId.trim();
		if (!modelId) throw new Error("Model ID is required.");
		if (modelIds.has(modelId)) throw new Error(`Duplicate model ID: ${modelId}`);
		modelIds.add(modelId);
		for (const [label, value] of [["Context window", model.contextWindow], ["Max tokens", model.maxTokens]]) if (value !== void 0 && (!Number.isInteger(value) || value <= 0)) throw new Error(`${label} must be a positive integer.`);
	}
	const config = await readModelsJson();
	const existing = input.id ? config.providers[input.id] : void 0;
	if (input.id && !existing) throw new Error(`Custom provider not found: ${input.id}`);
	const id = input.id ?? generateCustomProviderId(input.name, config);
	config.providers[id] = {
		...existing,
		name: input.name.trim(),
		baseUrl: input.baseUrl.trim(),
		api: input.api,
		compat: input.api === "openai-completions" && input.compat !== void 0 ? void 0 : existing?.compat,
		models: input.models.map((model) => {
			const modelId = model.modelId.trim();
			const existingModel = existing?.models?.find((entry) => entry.id === modelId);
			const contextWindow = model.contextWindow ?? DEFAULT_CUSTOM_PROVIDER_CONTEXT_WINDOW;
			return {
				...existingModel,
				id: modelId,
				name: modelId,
				reasoning: existingModel?.reasoning ?? true,
				input: existingModel?.input ?? ["text", "image"],
				cost: existingModel?.cost ?? {
					input: 0,
					output: 0,
					cacheRead: 0,
					cacheWrite: 0
				},
				contextWindow,
				maxTokens: model.maxTokens ?? existingModel?.maxTokens ?? contextWindow,
				compat: input.api === "openai-completions" ? input.compat ?? existingModel?.compat : existingModel?.compat
			};
		})
	};
	await writeModelsJson(config);
	return toCustomProviderConfig(id, config.providers[id]);
}
async function removeCustomProvider(id) {
	const config = await readModelsJson();
	if (!(id in config.providers)) return;
	delete config.providers[id];
	await writeModelsJson(config);
}
//#endregion
//#region src/pi/pencil-provider.ts
const PENCIL_PROVIDER_COMPAT = {
	supportsDeveloperRole: false,
	supportsStore: false,
	maxTokensField: "max_tokens"
};
function buildPencilProviderConfig(baseUrl, models) {
	return {
		name: "pen.dev Pro",
		baseUrl,
		api: "openai-completions",
		models: models.map((model) => ({
			id: model.id,
			name: model.displayName,
			reasoning: true,
			thinkingLevelMap: toThinkingLevelMap(model.effortLevels ?? DEFAULT_EFFORT_LEVELS),
			input: ["text", "image"],
			cost: {
				input: model.pricing.input,
				output: model.pricing.output,
				cacheRead: model.pricing.cacheRead,
				cacheWrite: 0
			},
			contextWindow: model.contextWindow,
			maxTokens: model.maxTokens,
			compat: PENCIL_PROVIDER_COMPAT
		}))
	};
}
const PAYLOAD_LIMIT_BYTES = 42e5;
const PAYLOAD_TRIM_TARGET_BYTES = 32e5;
const GZIP_IMAGE_RATIO = .76;
const OMITTED_IMAGE_TEXT = "[Image omitted to keep the request within the size limit.]";
/**
* A `fetch` that gzips string request bodies. The proxy decompresses bodies
* sent with `Content-Encoding: gzip`, so far more context fits under the
* 4.5 MB request limit.
*/
function createGzipRequestFetch(baseFetch = globalThis.fetch) {
	return async (input, init) => {
		if (typeof init?.body !== "string") return baseFetch(input, init);
		const body = await new Response(new Blob([init.body]).stream().pipeThrough(new CompressionStream("gzip"))).arrayBuffer();
		const headers = new Headers(init.headers);
		headers.set("Content-Encoding", "gzip");
		return baseFetch(input, {
			...init,
			body,
			headers
		});
	};
}
/**
* Adds the organization that pays for the request and drops the oldest images
* when the gzipped body would exceed the proxy's size limit.
*/
async function preparePencilInferencePayload(payload, organizationId) {
	if (!payload || typeof payload !== "object") return payload;
	const trimmed = await omitOldImages(payload);
	return organizationId ? {
		...trimmed,
		organizationId
	} : trimmed;
}
async function omitOldImages(payload) {
	const { messages } = payload;
	if (!Array.isArray(messages)) return payload;
	const images = [];
	let imageChars = 0;
	for (let m = 0; m < messages.length; m++) {
		const content = messages[m]?.content;
		if (!Array.isArray(content)) continue;
		for (let p = 0; p < content.length; p++) {
			const part = content[p];
			if (part?.type === "image_url" && typeof part.image_url?.url === "string") {
				const chars = part.image_url.url.length;
				images.push({
					message: m,
					part: p,
					chars
				});
				imageChars += chars;
			}
		}
	}
	if (images.length === 0) return payload;
	const imageBytes = imageChars * GZIP_IMAGE_RATIO;
	const text = textJson(payload, messages, images);
	if (imageBytes + utf8Length(text) <= PAYLOAD_LIMIT_BYTES) return payload;
	let bytes = imageBytes + await gzipLength(text);
	if (bytes <= PAYLOAD_LIMIT_BYTES) return payload;
	const nextMessages = [...messages];
	for (const image of images) {
		if (bytes <= PAYLOAD_TRIM_TARGET_BYTES) break;
		const message = nextMessages[image.message];
		const content = message === messages[image.message] ? [...message.content] : message.content;
		content[image.part] = {
			type: "text",
			text: OMITTED_IMAGE_TEXT
		};
		nextMessages[image.message] = {
			...message,
			content
		};
		bytes -= image.chars * GZIP_IMAGE_RATIO - 58;
	}
	return {
		...payload,
		messages: nextMessages
	};
}
/** The payload's JSON without its image URLs. */
function textJson(payload, messages, images) {
	const withoutImages = [...messages];
	for (const image of images) {
		const message = withoutImages[image.message];
		const content = message === messages[image.message] ? [...message.content] : message.content;
		content[image.part] = {
			type: "image_url",
			image_url: { url: "" }
		};
		withoutImages[image.message] = {
			...message,
			content
		};
	}
	return JSON.stringify({
		...payload,
		messages: withoutImages
	});
}
function utf8Length(text) {
	let bytes = text.length;
	for (let i = 0; i < text.length; i++) {
		const code = text.charCodeAt(i);
		if (code < 128) continue;
		bytes += code < 2048 || code >= 55296 && code <= 57343 ? 1 : 2;
	}
	return bytes;
}
async function gzipLength(text) {
	return (await new Response(new Blob([text]).stream().pipeThrough(new CompressionStream("gzip"))).arrayBuffer()).byteLength;
}
//#endregion
//#region src/auth-store.ts
const AUTH_STORAGE_PATH = path.join(os.homedir(), ".pencil", "agent-auth");
const MODELS_STORE_PATH = path.join(os.homedir(), ".pencil", "models-store.json");
const CATALOG_REFRESH_TIMEOUT_MS = 15e3;
async function loadPiAgentDependencies$1() {
	const [{ ModelRuntime, readStoredCredential }, openAICompletions, piAi] = await Promise.all([
		import("@earendil-works/pi-coding-agent"),
		import("@earendil-works/pi-ai/api/openai-completions"),
		import("@earendil-works/pi-ai")
	]);
	return {
		ModelRuntime,
		readStoredCredential,
		streamOpenAICompletions: openAICompletions.streamSimple,
		getSupportedThinkingLevels: piAi.getSupportedThinkingLevels
	};
}
var AgentAuthStore = class {
	logger;
	modelRuntime;
	readStoredCredential;
	getSupportedThinkingLevels;
	async migrateApiKeys(legacy) {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		this.logger?.info("[AuthStore.migrateApiKeys]");
		if (legacy.anthropicApiKey) await this.setApiKey("anthropic", legacy.anthropicApiKey);
		if (legacy.codexApiKey) await this.setApiKey("openai-codex", legacy.codexApiKey);
		if (legacy.googleApiKey) await this.setApiKey("google", legacy.googleApiKey);
	}
	async initialize(options) {
		const { ModelRuntime, readStoredCredential, streamOpenAICompletions, getSupportedThinkingLevels } = await loadPiAgentDependencies$1();
		this.readStoredCredential = readStoredCredential;
		this.getSupportedThinkingLevels = getSupportedThinkingLevels;
		this.logger = options?.logger;
		this.logger?.debug("[AuthStore.initialize]");
		this.modelRuntime = await ModelRuntime.create({
			authPath: AUTH_STORAGE_PATH,
			modelsPath: PEN_MODELS_JSON_PATH,
			modelsStorePath: MODELS_STORE_PATH
		});
		this.modelRuntime.registerProvider(SUBQ_PROVIDER_ID, SUBQ_PROVIDER);
		if (options?.pencilInference) {
			const gzipFetch = createGzipRequestFetch();
			this.modelRuntime.registerProvider(PEN_PROVIDER_ID, {
				...buildPencilProviderConfig(options.pencilInference.baseUrl, options.pencilInference.models),
				streamSimple: (model, context, streamOptions) => streamOpenAICompletions(model, context, {
					...streamOptions,
					fetch: gzipFetch
				})
			});
		}
	}
	has(provider) {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		return this.modelRuntime.hasConfiguredAuth(provider);
	}
	hasOAuth(provider) {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		return this.modelRuntime.isUsingOAuth(provider);
	}
	async remove(provider) {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		this.logger?.info("[AuthStore.remove] provider:", provider);
		await this.modelRuntime.logout(provider);
	}
	getApiKey(provider) {
		if (!this.modelRuntime || !this.readStoredCredential) throw new Error("AuthStore not initialized");
		const credential = this.readStoredCredential(provider, AUTH_STORAGE_PATH);
		if (credential?.type === "api_key" && credential.key) return credential.key;
		const config = this.modelRuntime.getRegisteredProviderConfig(provider);
		if (config?.apiKey) return config.apiKey;
	}
	async setApiKey(provider, apiKey) {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		this.logger?.info("[AuthStore.setApiKey] provider:", provider);
		await this.modelRuntime.login(provider, "api_key", {
			prompt: async (prompt) => {
				this.logger?.info("[AuthStore.login] onPrompt", prompt.type);
				return apiKey;
			},
			notify: (event) => {
				this.logger?.info("[AuthStore.login] notify", event.type);
			}
		});
	}
	async login(provider, onProgress, options) {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		await this.modelRuntime.login(provider, "oauth", {
			signal: options?.signal,
			prompt: async (prompt) => {
				this.logger?.info("[AuthStore.login] onPrompt", prompt.type);
				if (prompt.type === "select") return options?.loginMethod ?? "browser";
				if (prompt.type === "text") return options?.textPromptResponse ?? "";
				if (prompt.type === "manual_code" && options?.promptManualCode) return options.promptManualCode(prompt);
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
					const timeout = setTimeout(finish, 12e4);
					options?.signal?.addEventListener("abort", finish, { once: true });
				});
			},
			notify: (event) => {
				switch (event.type) {
					case "auth_url":
						this.logger?.info("[AuthStore.login] onAuth");
						onProgress({
							url: event.url,
							instructions: event.instructions
						});
						break;
					case "device_code":
						this.logger?.info("[AuthStore.login] onDeviceCode");
						onProgress({
							url: event.verificationUri,
							userCode: event.userCode
						});
				}
			}
		});
		return this.modelRuntime.getProviderAuthStatus(provider).configured;
	}
	async logout(provider) {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		this.logger?.info("[AuthStore.logout] provider:", provider);
		await this.modelRuntime.logout(provider);
	}
	async getModels(provider) {
		if (provider === PEN_PROVIDER_ID) return [];
		const { modelRuntime, getSupportedThinkingLevels } = this;
		if (!modelRuntime || !getSupportedThinkingLevels) throw new Error("AuthStore not initialized");
		const isCustom = (await loadCustomProviders()).some((p) => p.id === provider);
		return (await modelRuntime.getAvailable(provider)).map((model) => ({
			id: `pi;${provider};${model.id}`,
			displayName: model.name,
			effortLevels: getSupportedThinkingLevels(model)
		})).filter((o) => isCustom || isModelNameSupported(o.displayName));
	}
	async refreshModelCatalogs(providers, options) {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		if (providers.length === 0) return false;
		this.logger?.info("[AuthStore.refreshModelCatalogs] providers:", providers.join(", "));
		const startTime = Date.now();
		const controller = new AbortController();
		const timer = setTimeout(() => controller.abort(), CATALOG_REFRESH_TIMEOUT_MS);
		try {
			const result = await this.modelRuntime.refresh({
				providers,
				force: options?.force,
				signal: controller.signal
			});
			for (const [provider, error] of result.errors) this.logger?.warn(`[AuthStore.refreshModelCatalogs] ${provider} failed:`, error.message);
			this.logger?.info(`[AuthStore.refreshModelCatalogs] finished in ${Date.now() - startTime}ms${result.aborted ? " (timed out)" : ""}`);
		} catch (error) {
			this.logger?.warn("[AuthStore.refreshModelCatalogs] failed:", error);
		} finally {
			clearTimeout(timer);
		}
		return true;
	}
	listCustomProviders() {
		return loadCustomProviders();
	}
	async setCustomProvider(input) {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		const apiKey = input.apiKey?.trim();
		const stored = await upsertCustomProvider(input);
		this.logger?.info("[AuthStore.setCustomProvider] provider:", stored.id);
		await this.modelRuntime.refresh({ allowNetwork: false });
		if (apiKey) await this.setApiKey(stored.id, apiKey);
		return stored;
	}
	async deleteCustomProvider(id) {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		this.logger?.info("[AuthStore.deleteCustomProvider] provider:", id);
		try {
			await this.modelRuntime.logout(id);
		} catch (error) {
			this.logger?.warn("[AuthStore.deleteCustomProvider] logout failed:", error);
		}
		await removeCustomProvider(id);
		await this.modelRuntime.refresh({ allowNetwork: false });
	}
	getModelRuntime() {
		if (!this.modelRuntime) throw new Error("AuthStore not initialized");
		this.logger?.info("[AuthStore.getModelRuntime]");
		return this.modelRuntime;
	}
};
//#endregion
//#region src/pi/mcp-config.ts
const PEN_MCP_JSON_PATH = path.join(os.homedir(), ".pencil", "mcp.json");
const EMPTY_MCP_CONFIG = `{\n  "mcpServers": {}\n}\n`;
const SERVER_NAME_PATTERN = /^[A-Za-z0-9_-]+$/;
const RESERVED_SERVER_NAMES = /* @__PURE__ */ new Set(["pencil"]);
function parseMcpJson(text) {
	let parsed;
	try {
		parsed = JSON.parse(text);
	} catch (error) {
		throw new Error(`Invalid JSON: ${error instanceof Error ? error.message : String(error)}`);
	}
	if (!isRecord$2(parsed) || !isRecord$2(parsed.mcpServers)) throw new Error("Expected an object with an \"mcpServers\" object");
	for (const [name, server] of Object.entries(parsed.mcpServers)) {
		if (!SERVER_NAME_PATTERN.test(name)) throw new Error(`Server name "${name}" may contain only letters, digits, "_" and "-"`);
		if (RESERVED_SERVER_NAMES.has(name)) throw new Error(`Server name "${name}" is reserved for pen.dev`);
		if (!isRecord$2(server)) throw new Error(`Server "${name}" must be an object`);
		if (typeof server.command !== "string" && typeof server.url !== "string") throw new Error(`Server "${name}" needs a "command" or a "url"`);
	}
	return parsed;
}
function isRecord$2(value) {
	return typeof value === "object" && value !== null && !Array.isArray(value);
}
async function readMcpConfigText() {
	try {
		return await fs.readFile(PEN_MCP_JSON_PATH, "utf8");
	} catch {
		return EMPTY_MCP_CONFIG;
	}
}
async function writeMcpConfigText(text) {
	const config = parseMcpJson(text);
	await fs.mkdir(path.dirname(PEN_MCP_JSON_PATH), { recursive: true });
	await fs.writeFile(PEN_MCP_JSON_PATH, `${JSON.stringify(config, null, 2)}\n`, "utf8");
}
function readMcpServersSync(computerUsePath) {
	const bundled = computerUsePath ? { "open-computer-use": {
		command: computerUsePath,
		args: ["mcp"]
	} } : {};
	let text;
	try {
		text = fsSync.readFileSync(PEN_MCP_JSON_PATH, "utf8");
	} catch {
		return bundled;
	}
	return {
		...bundled,
		...parseMcpJson(text).mcpServers
	};
}
function expandEnvVars(values) {
	if (!values) return void 0;
	return Object.fromEntries(Object.entries(values).map(([key, value]) => [key, value.replace(/\$\{([A-Za-z_][A-Za-z0-9_]*)\}/g, (_, name) => {
		return process.env[name] ?? "";
	})]));
}
function hasAuthorizationHeader(headers) {
	return Object.keys(headers ?? {}).some((name) => name.toLowerCase() === "authorization");
}
function oauthBridge(url, headers) {
	const proxyPath = createRequire(import.meta.url).resolve("mcp-remote/dist/proxy.js");
	return {
		command: process.execPath,
		args: [
			proxyPath,
			url,
			...Object.entries(headers ?? {}).flatMap(([name, value]) => ["--header", `${name}:${value}`])
		],
		env: { ELECTRON_RUN_AS_NODE: "1" }
	};
}
/**
* The enabled servers from `mcp.json` for agents other than Pi, with `${VAR}`
* references resolved. Pi reads the file itself through `loadPenMcpConfig`.
*/
function loadPenMcpServers(logger, computerUsePath) {
	let mcpServers;
	try {
		mcpServers = readMcpServersSync(computerUsePath);
	} catch (error) {
		logger?.warn(`Ignoring ${PEN_MCP_JSON_PATH}:`, error);
		return [];
	}
	const servers = [];
	for (const [name, server] of Object.entries(mcpServers)) {
		if (server.enabled === false || server.exposure === "hidden") continue;
		if ("command" in server) servers.push({
			name,
			type: "stdio",
			command: server.command,
			args: server.args ?? [],
			env: expandEnvVars(server.env),
			cwd: server.cwd
		});
		else {
			const headers = expandEnvVars(server.headers);
			servers.push(hasAuthorizationHeader(headers) ? {
				name,
				type: "http",
				url: server.url,
				headers
			} : {
				name,
				type: "stdio",
				...oauthBridge(server.url, headers)
			});
		}
	}
	return servers;
}
function toPiServerConfig(server) {
	const exposure = server.exposure ?? "direct";
	if ("command" in server || hasAuthorizationHeader(server.headers)) return {
		...server,
		exposure
	};
	const { url, headers, oauth: _oauth, type: _type, ...rest } = server;
	return {
		...rest,
		exposure,
		...oauthBridge(url, expandEnvVars(headers))
	};
}
function loadPenMcpConfig(computerUsePath) {
	try {
		return {
			servers: Object.entries(readMcpServersSync(computerUsePath)).map(([name, server]) => ({
				name,
				config: toPiServerConfig(server),
				source: PEN_MCP_JSON_PATH,
				scope: "global"
			})),
			autoEnableCodemode: false,
			errors: []
		};
	} catch (error) {
		return {
			servers: [],
			autoEnableCodemode: false,
			errors: [`${PEN_MCP_JSON_PATH}: ${error instanceof Error ? error.message : String(error)}`]
		};
	}
}
//#endregion
//#region src/types.ts
const AGENT_PROBE_SETTINGS = {
	claude: {
		prompt: "What is 2+2? Reply with just the number.",
		model: "claude-haiku-5-5",
		timeoutMs: 45e3
	},
	codex: {
		prompt: "What is 2+2? Reply with just the number.",
		model: "gpt-5.6-luna",
		timeoutMs: 45e3
	},
	cursor: {
		prompt: "What is 2+2? Reply with just the number.",
		model: "composer-2.5",
		timeoutMs: 45e3
	}
};
//#endregion
//#region src/util.ts
function createEmptyUsage() {
	return {
		inputTokens: 0,
		outputTokens: 0,
		cacheCreationInputTokens: 0,
		cacheReadInputTokens: 0,
		numTurns: 0,
		totalCostUsd: 0,
		durationMs: 0
	};
}
function addUsage(a, b) {
	if (!a) return b;
	return {
		inputTokens: a.inputTokens + b.inputTokens,
		outputTokens: a.outputTokens + b.outputTokens,
		cacheCreationInputTokens: a.cacheCreationInputTokens + b.cacheCreationInputTokens,
		cacheReadInputTokens: a.cacheReadInputTokens + b.cacheReadInputTokens,
		numTurns: a.numTurns + b.numTurns,
		totalCostUsd: a.totalCostUsd + b.totalCostUsd,
		durationMs: a.durationMs + b.durationMs,
		contextTokens: b.contextTokens ?? a.contextTokens,
		contextWindow: b.contextWindow ?? a.contextWindow
	};
}
function isRecord$1(value) {
	return typeof value === "object" && value !== null;
}
function toolOutputFromContent(content) {
	const items = content.filter(isRecord$1);
	return items.some((item) => item.type === "image") ? content : items.filter((item) => item.type === "text").map((item) => String(item.text ?? "")).join("\n");
}
/**
* Base Pencil tool names (without prefix) mapped to user-friendly labels
*/
const PENCIL_TOOLS = {
	execute: "Crafting design...",
	get_style: "Loading style...",
	read_skill: "Reading skill...",
	open_canvas: "Opening canvas...",
	get_app_state: "Checking current state...",
	comments: "Working on comments...",
	update_properties: "Updating properties...",
	spawn_agents: "Splitting work...",
	import_website: "Importing website..."
};
/**
* Add prefix to all tool names
*/
function addPrefix(tools, prefix) {
	const result = {};
	for (const [key, value] of Object.entries(tools)) result[`${prefix}${key}`] = value;
	return result;
}
addPrefix(PENCIL_TOOLS, "mcp__pencil__");
addPrefix(PENCIL_TOOLS, "pencil__");
function stringifyAttachment(f) {
	switch (f.type) {
		case "image": return f.path ? `${f.name} - ${f.path}` : f.name;
		case "text": return f.name !== "" ? `<name>${f.name}</name>\n<content>${f.content}</content>` : f.content;
		case "pdf": return `ERROR: Cannot read "${f.name}" (this agent does not support PDF input). Inform the user.`;
		case "path": return `Attached file: \`${f.path}\``;
		default: throw new Error(`Unknown attachment ${f}`);
	}
}
//#endregion
//#region src/claude/session-store.ts
const DEFAULT_SESSIONS_DIR = path.join(os.homedir(), ".pencil", "claude-sessions");
function claudeSessionFilePath(sessionId) {
	return path.join(DEFAULT_SESSIONS_DIR, `${sessionId}.jsonl`);
}
var PencilSessionStore = class {
	root;
	logger;
	seenCache = /* @__PURE__ */ new Map();
	queues = /* @__PURE__ */ new Map();
	constructor(logger, root = DEFAULT_SESSIONS_DIR) {
		this.logger = logger;
		this.root = root;
	}
	async append(key, entries) {
		await this.enqueue(key, async () => {
			const file = this.fileForKey(key);
			await fs.mkdir(path.dirname(file), { recursive: true });
			const seen = await this.seenUuids(key, file);
			const lines = [];
			for (const entry of entries) {
				const uuid = typeof entry.uuid === "string" ? entry.uuid : void 0;
				if (uuid) {
					if (seen.has(uuid)) continue;
					seen.add(uuid);
				}
				lines.push(JSON.stringify(entry));
			}
			if (lines.length === 0) return;
			await fs.appendFile(file, `${lines.join("\n")}\n`, "utf8");
		});
	}
	async load(key) {
		const file = this.fileForKey(key);
		let content;
		try {
			content = await fs.readFile(file, "utf8");
		} catch {
			return null;
		}
		const entries = [];
		for (const line of content.split("\n")) {
			if (!line.trim()) continue;
			try {
				entries.push(JSON.parse(line));
			} catch (err) {
				this.logger.warn(`Skipping malformed session entry in ${file}:`, err instanceof Error ? err.message : String(err));
			}
		}
		return entries;
	}
	async listSessions(_projectKey) {
		let names;
		try {
			names = await fs.readdir(this.root);
		} catch {
			return [];
		}
		const sessions = [];
		for (const name of names) {
			if (!name.endsWith(".jsonl")) continue;
			try {
				const stat = await fs.stat(path.join(this.root, name));
				sessions.push({
					sessionId: name.slice(0, -6),
					mtime: stat.mtimeMs
				});
			} catch {}
		}
		return sessions;
	}
	async listSubkeys(key) {
		const dir = path.join(this.root, key.sessionId);
		const subpaths = [];
		const walk = async (rel) => {
			let dirents;
			try {
				dirents = await fs.readdir(path.join(dir, rel), { withFileTypes: true });
			} catch {
				return;
			}
			for (const dirent of dirents) {
				const childRel = rel ? path.join(rel, dirent.name) : dirent.name;
				if (dirent.isDirectory()) await walk(childRel);
				else subpaths.push(childRel.split(path.sep).join("/"));
			}
		};
		await walk("");
		return subpaths;
	}
	async delete(key) {
		const file = this.fileForKey(key);
		try {
			await fs.rm(file, { force: true });
		} catch {}
		this.seenCache.delete(this.keyString(key));
		if (!key.subpath) try {
			await fs.rm(path.join(this.root, key.sessionId), {
				recursive: true,
				force: true
			});
		} catch {}
	}
	async has(sessionId) {
		if (!sessionId || sessionId !== path.basename(sessionId)) return false;
		try {
			await fs.access(this.mainFile(sessionId));
			return true;
		} catch {
			return false;
		}
	}
	async lastCostUsd(sessionId) {
		let content;
		try {
			content = await fs.readFile(this.mainFile(sessionId), "utf8");
		} catch {
			return 0;
		}
		let end = content.length;
		while (end > 0) {
			const at = content.lastIndexOf("\"cost-state\"", end - 1);
			if (at < 0) break;
			const lineStart = content.lastIndexOf("\n", at) + 1;
			const lineEnd = content.indexOf("\n", at);
			try {
				const entry = JSON.parse(content.slice(lineStart, lineEnd < 0 ? content.length : lineEnd));
				if (entry.type === "cost-state" && typeof entry.totalCostUSD === "number") return entry.totalCostUSD;
			} catch {}
			end = lineStart;
		}
		return 0;
	}
	mainFile(sessionId) {
		return path.join(this.root, `${sessionId}.jsonl`);
	}
	fileForKey(key) {
		if (!key.subpath) return this.mainFile(key.sessionId);
		const base = path.join(this.root, key.sessionId);
		const resolved = path.resolve(base, key.subpath);
		if (resolved !== base && !resolved.startsWith(base + path.sep)) throw new Error(`Invalid session subpath: ${key.subpath}`);
		return resolved;
	}
	keyString(key) {
		return key.subpath ? `${key.sessionId}\0${key.subpath}` : key.sessionId;
	}
	async seenUuids(key, file) {
		const cacheKey = this.keyString(key);
		const cached = this.seenCache.get(cacheKey);
		if (cached) return cached;
		const set = /* @__PURE__ */ new Set();
		try {
			const content = await fs.readFile(file, "utf8");
			for (const line of content.split("\n")) {
				if (!line.trim()) continue;
				try {
					const entry = JSON.parse(line);
					if (typeof entry.uuid === "string") set.add(entry.uuid);
				} catch {}
			}
		} catch {}
		this.seenCache.set(cacheKey, set);
		return set;
	}
	enqueue(key, fn) {
		const cacheKey = this.keyString(key);
		const next = (this.queues.get(cacheKey) ?? Promise.resolve()).then(fn, fn);
		this.queues.set(cacheKey, next.catch(() => void 0));
		return next;
	}
};
//#endregion
//#region src/claude/index.ts
const GUIDE_TOOLS = /* @__PURE__ */ new Set([START_TASK_TOOL, "read_skill"]);
const GUIDE_RESULT_MAX_CHARS = 2e5;
var UserMessageChannel = class {
	buffered = [];
	waiting;
	closed = false;
	push(message) {
		if (this.closed) return;
		if (this.waiting) {
			const resolve = this.waiting;
			this.waiting = void 0;
			resolve(message);
		} else this.buffered.push(message);
	}
	close() {
		this.closed = true;
		const resolve = this.waiting;
		this.waiting = void 0;
		resolve?.(void 0);
	}
	async *[Symbol.asyncIterator]() {
		while (true) {
			const next = this.buffered.shift();
			if (next) {
				yield next;
				continue;
			}
			if (this.closed) return;
			const message = await new Promise((resolve) => {
				this.waiting = resolve;
			});
			if (!message) return;
			yield message;
		}
	}
};
var ClaudeAgent = class extends EventEmitter {
	logger;
	config;
	agentQuery;
	sessionId;
	abortController;
	sessionStore;
	input;
	lowEffortUntilFirstTool = false;
	pendingSteerUuids = /* @__PURE__ */ new Set();
	constructor(logger, config) {
		super();
		this.logger = logger;
		this.config = config;
		this.sessionStore = new PencilSessionStore(logger);
	}
	async execute(prompt, files) {
		const sessionId = this.config.sessionId?.replace(/^\/+/, "") || void 0;
		await this.run(prompt, files, sessionId, true, void 0);
	}
	async run(prompt, files, sessionId, retryAuthFailure, priorUsage) {
		const { systemPrompt } = this.config;
		this.sessionId = sessionId;
		const abortController = new AbortController();
		this.abortController = abortController;
		let queryError;
		let retryAfterAuthFailure = false;
		let resultError;
		let finalUsage;
		let runningUsage;
		const totalUsage = () => {
			const usage = finalUsage ?? runningUsage;
			return usage ? addUsage(priorUsage, usage) : priorUsage;
		};
		const shouldRetryAuth = () => retryAuthFailure && queryError === "authentication_failed" && this.sessionId != null;
		try {
			this.logger.info(`Starting Claude Agent session: ${sessionId}`);
			if (files && files.length > 0) this.logger.info(`Processing ${files.length} file attachment(s)`);
			const resumed = sessionId ? await this.resolveResume(sessionId) : void 0;
			const priorSessionCostUsd = resumed && sessionId ? await this.sessionStore.lastCostUsd(sessionId) : 0;
			const newSession = !resumed;
			this.lowEffortUntilFirstTool = newSession && !this.config.fullEffortFromStart;
			const disallowedTools = newSession ? this.config.disallowedTools?.filter((name) => name !== START_TASK_TOOL) : this.config.disallowedTools;
			const allowedToolNames = Object.keys(toolSchemas).filter((name) => !disallowedTools?.includes(name)).map((name) => `mcp__pencil__${name}`);
			const userMcpServers = loadPenMcpServers(this.logger, this.config.computerUsePath);
			const options = {
				model: this.config.model === "custom-model" ? void 0 : this.config.model,
				pathToClaudeCodeExecutable: this.getExecutablePath(),
				env: this.config.env,
				cwd: resumed?.cwd ?? this.config.cwd,
				sessionStore: resumed?.legacyStorage ? void 0 : this.sessionStore,
				resume: resumed ? sessionId : void 0,
				stderr: (data) => {
					this.logger.debug("Agent stderr:", data);
				},
				settingSources: [
					"local",
					"project",
					"user"
				],
				mcpServers: {
					...Object.fromEntries(userMcpServers.map((server) => [server.name, toClaudeMcpServer(server)])),
					pencil: this.getMcpServer(disallowedTools)
				},
				maxTurns: this.config.maxTurns || 500,
				allowedTools: [
					"AskUserQuestion",
					"WebSearch",
					"WebFetch",
					...allowedToolNames,
					...userMcpServers.map((server) => `mcp__${server.name}`)
				],
				disallowedTools: ["Agent"],
				skills: "all",
				strictMcpConfig: true,
				systemPrompt: {
					type: "preset",
					preset: "claude_code",
					append: systemPrompt
				},
				abortController: this.abortController,
				thinking: {
					type: "adaptive",
					display: "summarized"
				},
				permissionMode: this.config.permissionMode,
				includePartialMessages: this.config.includePartialMessages,
				...!this.lowEffortUntilFirstTool ? { effort: this.config.effort } : {
					settings: { effortLevel: "low" },
					hooks: { PreToolUse: [{ hooks: [async () => {
						await this.restoreEffort();
						return {};
					}] }] }
				},
				canUseTool: async (toolName, input, options) => {
					this.logger.info("Claude permission request", toolName);
					if (toolName === "AskUserQuestion") return {
						behavior: "allow",
						updatedInput: input
					};
					if (input.file_path && this.isAllowedPath(toolName, input.file_path)) return {
						behavior: "allow",
						updatedInput: input
					};
					if (options.blockedPath && this.isAllowedPath(toolName, options.blockedPath)) return {
						behavior: "allow",
						updatedInput: input
					};
					const result = await new Promise((resolve) => {
						if (this.sessionId) this.emit("session-event", {
							type: "permission-request",
							sessionId: this.sessionId,
							name: toolName,
							input,
							resolve
						});
					});
					if (result === "allow") return {
						behavior: "allow",
						updatedInput: input
					};
					if (result === "switch-to-auto") {
						await this.agentQuery?.setPermissionMode("auto");
						return {
							behavior: "allow",
							updatedInput: input
						};
					}
					return {
						behavior: "deny",
						message: "User denied permission"
					};
				}
			};
			const input = new UserMessageChannel();
			this.input = input;
			this.pendingSteerUuids.clear();
			input.push(this.buildUserMessage(prompt, files));
			this.agentQuery = query({
				prompt: input,
				options
			});
			const batchDesignCalls = /* @__PURE__ */ new Map();
			const spawnAgentCalls = /* @__PURE__ */ new Map();
			/** Assistant reply text blocks (streamed via text_delta). */
			const assistantTextByIndex = /* @__PURE__ */ new Map();
			/** Extended thinking blocks (streamed via thinking_delta). */
			const extendedThinkingByIndex = /* @__PURE__ */ new Map();
			let finalResponse = "";
			let lastRequestTokens;
			let lastRequestId;
			let lastRequestUsage;
			const runStartTime = Date.now();
			let finished = false;
			for await (const message of this.agentQuery) {
				if (abortController.signal.aborted) break;
				if (message.type === "user" && message.message?.content) {
					if (typeof message.message.content !== "string") {
						for (const content of message.message.content) if (content.type === "tool_result" && content.tool_use_id) {
							if (this.sessionId) this.emit("session-event", {
								type: "tool-result",
								sessionId: this.sessionId,
								id: content.tool_use_id,
								output: content.content,
								success: !(content.is_error || false)
							});
						}
					}
				}
				const fromSubagent = "parent_tool_use_id" in message && message.parent_tool_use_id != null;
				if (message.type === "assistant" && message.message?.usage && !fromSubagent) {
					const request = toRequestUsage(message.message.usage);
					lastRequestTokens = request.inputTokens + request.cacheReadInputTokens + request.cacheCreationInputTokens + request.outputTokens;
					const acc = runningUsage ??= createEmptyUsage();
					if (message.message.id === lastRequestId && lastRequestUsage) addRequestUsage(acc, lastRequestUsage, -1);
					else acc.numTurns += 1;
					addRequestUsage(acc, request, 1);
					lastRequestId = message.message.id;
					lastRequestUsage = request;
					acc.durationMs = Date.now() - runStartTime;
					acc.contextTokens = lastRequestTokens;
					if (this.sessionId) this.emit("session-event", {
						type: "usage-update",
						sessionId: this.sessionId,
						usage: addUsage(priorUsage, { ...acc })
					});
				}
				if (message.type === "assistant" && message.message?.content) {
					for (const content of message.message.content) if (this.sessionId) {
						if (content.type === "tool_use" && content.name) this.emit("session-event", {
							type: "tool-use",
							sessionId: this.sessionId,
							id: content.id,
							name: content.name,
							input: content.input,
							streaming: false
						});
						else if (fromSubagent) {} else if (content.type === "text") this.emit("session-event", {
							type: "message",
							sessionId: this.sessionId,
							source: "assistant",
							text: content.text
						});
						else if (content.type === "thinking" && content.thinking !== "") this.emit("session-event", {
							type: "thinking",
							sessionId: this.sessionId,
							text: content.thinking
						});
					}
				}
				if (message.type === "system" && message.subtype === "init") {
					this.logger.debug("Session initialized:", message.session_id);
					this.sessionId = message.session_id;
					this.emit("session-event", {
						type: "start",
						sessionId: message.session_id
					});
				}
				if (message.type === "stream_event" && !fromSubagent) {
					if (message.event.type === "content_block_start" && message.event.content_block.type === "tool_use" && message.event.content_block.name === "mcp__pencil__execute") batchDesignCalls.set(message.event.index, {
						description: "",
						input: "",
						acc: "",
						id: message.event.content_block.id
					});
					if (message.event.type === "content_block_start" && message.event.content_block.type === "tool_use") {
						if (this.sessionId) this.emit("session-event", {
							type: "tool-use-start",
							sessionId: this.sessionId,
							id: message.event.content_block.id,
							name: message.event.content_block.name
						});
					}
					if (message.event.type === "content_block_start" && message.event.content_block.type === "tool_use" && message.event.content_block.name === "mcp__pencil__spawn_agents") spawnAgentCalls.set(message.event.index, {
						config: [],
						acc: "",
						id: message.event.content_block.id,
						index: 0
					});
					if (message.event.type === "content_block_start" && message.event.content_block.type === "text") {
						assistantTextByIndex.set(message.event.index, { acc: message.event.content_block.text });
						if (this.sessionId) this.emit("session-event", {
							type: "message-start",
							sessionId: this.sessionId,
							source: "assistant",
							text: message.event.content_block.text
						});
					}
					if (message.event.type === "content_block_start" && message.event.content_block.type === "thinking") {
						extendedThinkingByIndex.set(message.event.index, { acc: message.event.content_block.thinking ?? "" });
						if (this.sessionId) this.emit("session-event", {
							type: "thinking-start",
							sessionId: this.sessionId,
							text: message.event.content_block.thinking
						});
					}
					if (message.event.type === "content_block_stop") {
						const call = spawnAgentCalls.get(message.event.index);
						if (call) {
							const newConfigs = call.config.slice(call.index, call.config.length);
							if (this.sessionId) this.emit("session-event", {
								type: "tool-use",
								sessionId: this.sessionId,
								id: call.id,
								name: "mcp__pencil__spawn_agents",
								input: {
									uri: call.uri,
									config: newConfigs
								},
								streaming: true
							});
							spawnAgentCalls.delete(message.event.index);
						}
					}
					if (message.event.type === "content_block_stop") {
						batchDesignCalls.delete(message.event.index);
						assistantTextByIndex.delete(message.event.index);
						extendedThinkingByIndex.delete(message.event.index);
					}
					if (message.event.type === "content_block_delta" && message.event.delta.type === "input_json_delta" && batchDesignCalls.has(message.event.index)) {
						const call = batchDesignCalls.get(message.event.index);
						if (!call) continue;
						call.acc += message.event.delta.partial_json;
						const parsed = completePartialBatchDesign(call.acc);
						const inputGrew = !!parsed?.input && parsed.input.length > call.input.length;
						const descriptionGrew = !!parsed?.description && parsed.description.length > call.description.length;
						if (parsed && (inputGrew || descriptionGrew)) {
							const newInput = inputGrew ? parsed.input.slice(call.input.length) : "";
							call.uri = parsed.uri;
							call.input = parsed.input ?? call.input;
							call.description = parsed.description ?? call.description;
							if (this.sessionId) this.emit("session-event", {
								type: "tool-use",
								sessionId: this.sessionId,
								id: call.id,
								name: "mcp__pencil__execute",
								input: {
									uri: parsed.uri,
									description: call.description,
									input: newInput
								},
								streaming: true
							});
						}
					}
					if (message.event.type === "content_block_delta" && message.event.delta.type === "input_json_delta" && spawnAgentCalls.has(message.event.index)) {
						const call = spawnAgentCalls.get(message.event.index);
						if (!call) continue;
						call.acc += message.event.delta.partial_json;
						const parsed = completePartialSpawnAgents(call.acc);
						if (parsed?.config) {
							const newConfigs = [];
							for (let i = call.config.length; i < parsed.config.length; ++i) newConfigs.push(parsed.config[i]);
							call.uri = parsed.uri;
							call.config = parsed?.config;
							if (call.config.length > call.index + 1) {
								const newConfigs = call.config.slice(call.index, call.config.length - 1);
								call.index += newConfigs.length;
								if (this.sessionId) this.emit("session-event", {
									type: "tool-use",
									sessionId: this.sessionId,
									id: call.id,
									name: "mcp__pencil__spawn_agents",
									input: {
										uri: parsed.uri,
										config: newConfigs
									},
									streaming: true
								});
							}
						}
					}
					if (message.event.type === "content_block_delta" && message.event.delta.type === "text_delta") {
						const textBlock = assistantTextByIndex.get(message.event.index);
						if (!textBlock) continue;
						textBlock.acc += message.event.delta.text;
						const mainText = Array.from(assistantTextByIndex.values()).map((m) => m.acc).join("\n\n");
						if (this.sessionId) this.emit("session-event", {
							type: "message",
							source: "assistant",
							sessionId: this.sessionId,
							text: mainText
						});
					}
					if (message.event.type === "content_block_delta" && message.event.delta.type === "thinking_delta") {
						const piece = message.event.delta.thinking ?? "";
						let block = extendedThinkingByIndex.get(message.event.index);
						if (!block) {
							block = { acc: "" };
							extendedThinkingByIndex.set(message.event.index, block);
						}
						block.acc += piece;
						const fullThinking = Array.from(extendedThinkingByIndex.values()).map((m) => m.acc).join("\n\n");
						if (fullThinking !== "") {
							if (this.sessionId) this.emit("session-event", {
								type: "thinking",
								sessionId: this.sessionId,
								text: fullThinking
							});
						}
					}
				}
				if (message.type === "assistant" && message.message.type === "message" && !fromSubagent) {
					this.logger.debug("Agent message:", message.message.content);
					queryError = message.error;
					for (const content of message.message.content) if (content.type === "text") finalResponse = content.text;
				}
				if ((message.type === "assistant" || message.type === "stream_event") && message.user_message_uuid) this.pendingSteerUuids.delete(message.user_message_uuid);
				if (message.type === "result") {
					for (const uuid of message.user_message_uuids ?? []) this.pendingSteerUuids.delete(uuid);
					if (!message.queued_turn_count && (this.pendingSteerUuids.size === 0 || !message.user_message_uuids)) {
						this.pendingSteerUuids.clear();
						input.close();
						finished = true;
					}
					resultError = message.subtype === "success" || !message.is_error ? void 0 : message.subtype === "error_max_turns" ? message.subtype : message.errors.join("\n") || message.subtype;
					const mainModelUsage = Object.values(message.modelUsage ?? {}).sort((a, b) => b.inputTokens + b.cacheReadInputTokens - (a.inputTokens + a.cacheReadInputTokens))[0];
					const done = finalUsage ??= createEmptyUsage();
					if (message.usage) addRequestUsage(done, toRequestUsage(message.usage), 1);
					done.numTurns += message.num_turns ?? 0;
					done.durationMs += message.duration_ms ?? 0;
					const sessionCostUsd = message.total_cost_usd ?? 0;
					done.totalCostUsd = sessionCostUsd >= priorSessionCostUsd ? sessionCostUsd - priorSessionCostUsd : sessionCostUsd;
					done.contextTokens = lastRequestTokens;
					done.contextWindow = mainModelUsage?.contextWindow;
					if (finished) break;
				}
			}
			if (abortController.signal.aborted) return;
			const usage = totalUsage();
			const failure = queryError ?? resultError;
			if (queryError && shouldRetryAuth()) retryAfterAuthFailure = true;
			else if (failure) this.emit("session-event", {
				type: "end",
				sessionId: this.sessionId ?? "",
				content: {
					reason: "failed",
					message: failure,
					usage
				}
			});
			else this.emit("session-event", {
				type: "end",
				sessionId: this.sessionId ?? "",
				content: {
					reason: "finished",
					response: finalResponse,
					usage
				}
			});
		} catch (error) {
			if (abortController.signal.aborted) this.logger.info("Claude Agent execution aborted by user");
			else if (shouldRetryAuth()) retryAfterAuthFailure = true;
			else {
				const errorMessage = error instanceof Error ? error.message : String(error);
				this.logger.error("Error executing Claude Agent:", errorMessage);
				this.emit("session-event", {
					type: "end",
					sessionId: this.sessionId ?? "",
					content: {
						reason: "failed",
						message: queryError || errorMessage,
						usage: totalUsage()
					}
				});
			}
		} finally {
			this.input?.close();
			this.input = void 0;
			this.pendingSteerUuids.clear();
			this.agentQuery?.close();
			this.agentQuery = void 0;
			this.abortController = void 0;
		}
		if (retryAfterAuthFailure) {
			this.logger.warn(`Claude authentication failed mid-run, resuming session ${this.sessionId}`);
			await this.run("Your previous turn was interrupted by an authentication error that is now resolved. Continue where you left off.", void 0, this.sessionId, false, totalUsage());
		}
	}
	async steer(prompt, files) {
		if (!this.input || this.input.closed || !this.agentQuery) throw new Error("Claude Agent is not running");
		const message = this.buildUserMessage(prompt, files);
		if (message.uuid) this.pendingSteerUuids.add(message.uuid);
		this.input.push(message);
	}
	async stop() {
		if (!this.abortController) return;
		this.logger.info("Stopping Claude Agent");
		try {
			this.input?.close();
			this.abortController.abort();
		} catch (error) {
			this.logger.error("Error stopping agent:", error);
		}
		this.emit("session-event", {
			type: "end",
			sessionId: this.sessionId ?? "",
			content: { reason: "stopped" }
		});
		this.input = void 0;
		this.agentQuery = void 0;
		this.abortController = void 0;
	}
	/**
	* How to resume a stored session, or undefined when it no longer exists and
	* the run starts a new one.
	*/
	async resolveResume(sessionId) {
		if (await this.sessionStore.has(sessionId)) return {};
		const legacy = (await listSessions()).find((s) => s.sessionId === sessionId);
		if (!legacy) {
			this.logger.info(`Session id (${sessionId}) not found, starting new session.`);
			return;
		}
		try {
			await importSessionToStore(sessionId, this.sessionStore);
			return {};
		} catch (err) {
			this.logger.warn("Failed to migrate session into store, resuming from legacy storage:", err instanceof Error ? err.message : String(err));
			if (legacy.cwd && !existsSync(legacy.cwd)) throw new Error("Cannot resume session, try again or start a new one.");
			return {
				cwd: legacy.cwd,
				legacyStorage: true
			};
		}
	}
	async restoreEffort() {
		if (!this.lowEffortUntilFirstTool) return;
		this.lowEffortUntilFirstTool = false;
		await this.agentQuery?.applyFlagSettings({ effortLevel: this.config.effort ?? null }).catch((error) => this.logger.warn("Failed to restore Claude effort:", error));
	}
	isAllowedPath(toolName, filePath) {
		if (this.config.cwd && isPathInside(filePath, this.config.cwd)) return true;
		if (toolName !== "Read") return false;
		return [
			".pencil/skills",
			SHARED_SKILL_FOLDER,
			...Object.values(AGENT_SKILL_FOLDERS).map((folders) => folders.home)
		].some((folder) => isPathInside(filePath, path.join(os.homedir(), folder)));
	}
	getMcpServer(disallowedTools) {
		const tools = Object.values(toolSchemas).filter((schema) => !disallowedTools?.includes(schema.name)).map((schema) => ({
			name: schema.name,
			description: schema.description,
			inputSchema: fromJSONSchema(schema.inputSchema),
			annotations: schema.annotations,
			_meta: GUIDE_TOOLS.has(schema.name) ? { "anthropic/maxResultSizeChars": GUIDE_RESULT_MAX_CHARS } : void 0,
			handler: async (args, extra) => {
				const name = schema.name;
				const toolCallId = extra._meta["claudecode/toolUseId"];
				return this.config.inProcessToolHandler(name, args, toolCallId);
			}
		}));
		return createSdkMcpServer({
			name: "pencil",
			tools,
			alwaysLoad: true
		});
	}
	buildUserMessage(prompt, files) {
		const params = [];
		for (const f of files ?? []) switch (f.type) {
			case "image":
				params.push({
					type: "image",
					source: f.source
				});
				break;
			case "text":
			case "path":
				params.push({
					type: "text",
					text: stringifyAttachment(f)
				});
				break;
			case "pdf":
				params.push({
					type: "document",
					title: f.name,
					source: {
						type: "base64",
						media_type: "application/pdf",
						data: f.data
					}
				});
				break;
			default: throw new Error(`Unknown attachment ${f}`);
		}
		return {
			type: "user",
			uuid: crypto.randomUUID(),
			message: {
				role: "user",
				content: [...params, {
					text: prompt,
					type: "text"
				}]
			},
			session_id: this.sessionId ?? "",
			parent_tool_use_id: null
		};
	}
	getExecutablePath() {
		if (this.config.executablePath) return this.config.executablePath;
		return this.config.packagePath ? path.join(this.config.packagePath, `claude-agent-sdk-${process.platform}-${process.arch}`, "claude") : void 0;
	}
	async probe(abortController) {
		const timer = setTimeout(() => abortController.abort(), AGENT_PROBE_SETTINGS.claude.timeoutMs);
		try {
			const q = query({
				prompt: AGENT_PROBE_SETTINGS.claude.prompt,
				options: {
					model: AGENT_PROBE_SETTINGS.claude.model,
					pathToClaudeCodeExecutable: this.getExecutablePath(),
					env: this.config.env,
					settingSources: [
						"local",
						"project",
						"user"
					],
					mcpServers: {},
					strictMcpConfig: true,
					tools: [],
					persistSession: false,
					maxTurns: 1,
					systemPrompt: "Reply briefly.",
					abortController
				}
			});
			for await (const message of q) if (message.type === "result") return message.subtype === "success" && !message.is_error ? { status: "connected" } : { status: "not-connected" };
			return { status: "not-connected" };
		} catch (e) {
			this.logger.warn("Claude probe failed:", e instanceof Error ? e.message : String(e));
			return { status: "not-connected" };
		} finally {
			clearTimeout(timer);
		}
	}
};
function toRequestUsage(usage) {
	return {
		inputTokens: usage.input_tokens ?? 0,
		outputTokens: usage.output_tokens ?? 0,
		cacheCreationInputTokens: usage.cache_creation_input_tokens ?? 0,
		cacheReadInputTokens: usage.cache_read_input_tokens ?? 0
	};
}
function addRequestUsage(total, usage, sign) {
	total.inputTokens += sign * usage.inputTokens;
	total.outputTokens += sign * usage.outputTokens;
	total.cacheCreationInputTokens += sign * usage.cacheCreationInputTokens;
	total.cacheReadInputTokens += sign * usage.cacheReadInputTokens;
}
function completePartialBatchDesign(str) {
	const uri = extractJsonStringFieldPrefix(str, "uri");
	const description = extractJsonStringFieldPrefix(str, "description");
	const input = extractJsonStringFieldPrefix(str, "input");
	if (!uri && !description && !input) return;
	return {
		uri: uri?.value,
		description: description?.value,
		input: input?.value
	};
}
function completePartialSpawnAgents(str) {
	try {
		let res = str.slice(0);
		res = jsonrepair(res);
		const parsed = JSON.parse(res);
		if (parsed.config && !Array.isArray(parsed.config)) return;
		return parsed;
	} catch (_err) {
		return;
	}
}
function extractJsonStringFieldPrefix(source, key) {
	const match = new RegExp(`"${escapeRegExp(key)}"\\s*:\\s*"`).exec(source);
	if (!match) return;
	let index = match.index + match[0].length;
	let rawValue = "";
	while (index < source.length) {
		const char = source[index++];
		if (char === "\"") return {
			value: JSON.parse(`"${rawValue}"`),
			complete: true
		};
		if (char !== "\\") {
			rawValue += char;
			continue;
		}
		if (index >= source.length) break;
		const escapeStart = index - 1;
		if (source[index++] === "u") {
			const hex = source.slice(index, index + 4);
			if (!/^[0-9A-Fa-f]{4}$/.test(hex)) break;
			index += 4;
		}
		rawValue += source.slice(escapeStart, index);
	}
	return {
		value: JSON.parse(`"${rawValue}"`),
		complete: false
	};
}
function escapeRegExp(value) {
	return value.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}
function isPathInside(childPath, parentPath) {
	const relative = path.relative(parentPath, childPath);
	return !relative.startsWith("..") && !path.isAbsolute(relative);
}
function toClaudeMcpServer(server) {
	switch (server.type) {
		case "stdio": return {
			type: "stdio",
			command: server.command,
			args: server.args,
			env: server.env
		};
		case "http": return {
			type: "http",
			url: server.url,
			headers: server.headers
		};
	}
}
//#endregion
//#region src/codex/index.ts
var CodexAgent = class extends EventEmitter {
	logger;
	config;
	thread = void 0;
	abortController = void 0;
	sessionId;
	constructor(logger, config) {
		super();
		this.logger = logger;
		this.config = config;
		this.config = config;
	}
	async execute(prompt, files) {
		const { sessionId } = this.config;
		const startTime = Date.now();
		const abortController = new AbortController();
		this.abortController = abortController;
		let queryError;
		let usage;
		try {
			this.logger.info("Starting Codex Agent");
			if (sessionId) this.logger.info(`Resuming session: ${sessionId}`);
			const { Codex } = await import("@openai/codex-sdk");
			const mcpTransport = this.getMcpConfig();
			const codex = new Codex({
				codexPathOverride: this.getExecutablePath(),
				apiKey: this.config.apiKey,
				env: toCodexEnv(this.config.env),
				config: {
					mcp_oauth_credentials_store: "file",
					features: { plugins: false },
					mcp_servers: {
						...Object.fromEntries(loadPenMcpServers(this.logger, this.config.computerUsePath).map((server) => [server.name, toCodexMcpServer(server)])),
						pencil: {
							...mcpTransport,
							default_tools_approval_mode: "approve",
							disabled_tools: this.config.disallowedTools ?? [],
							startup_timeout_sec: 30,
							tool_timeout_sec: 300
						}
					}
				}
			});
			const threadOptions = {
				model: this.config.model,
				skipGitRepoCheck: true,
				workingDirectory: this.config.cwd,
				webSearchEnabled: true,
				sandboxMode: "workspace-write",
				modelReasoningEffort: this.config.effort,
				approvalPolicy: "never"
			};
			this.thread = sessionId ? codex.resumeThread(sessionId, threadOptions) : codex.startThread(threadOptions);
			const usageBefore = sessionId ? threadUsageTotals.get(sessionId) : EMPTY_CODEX_USAGE;
			const promptContent = await this.buildPromptWithFiles(prompt, files);
			const { events } = await this.thread.runStreamed(promptContent, { signal: this.abortController.signal });
			const runId = crypto.randomUUID();
			const openedItems = /* @__PURE__ */ new Set();
			let finalResponse = "";
			for await (const event of events) switch (event.type) {
				case "thread.started":
					this.sessionId = event.thread_id;
					this.emit("session-event", {
						type: "start",
						sessionId: event.thread_id
					});
					break;
				case "turn.failed":
					queryError = toErrorMessage(event.error.message);
					this.logger.error("Codex agent turn failed:", queryError);
					break;
				case "error":
					queryError = toErrorMessage(event.message);
					this.logger.error("Codex agent error:", queryError);
					break;
				case "turn.completed": {
					queryError = void 0;
					this.logger.info("Codex agent usage:", event.usage);
					const u = event.usage;
					if (this.sessionId) threadUsageTotals.set(this.sessionId, u);
					if (usageBefore) {
						usage = createEmptyUsage();
						const cached = u.cached_input_tokens - usageBefore.cached_input_tokens;
						usage.inputTokens = Math.max(0, u.input_tokens - usageBefore.input_tokens - cached);
						usage.cacheReadInputTokens = cached;
						usage.outputTokens = u.output_tokens - usageBefore.output_tokens;
						usage.numTurns = 1;
						usage.durationMs = Date.now() - startTime;
						if (this.sessionId) this.emit("session-event", {
							type: "usage-update",
							sessionId: this.sessionId,
							usage: { ...usage }
						});
					}
					break;
				}
				case "item.started": {
					const item = event.item;
					const itemId = `${runId}:${item.id}`;
					if (this.sessionId) switch (item.type) {
						case "mcp_tool_call":
							this.emit("session-event", {
								type: "tool-use-start",
								sessionId: this.sessionId,
								id: itemId,
								name: toEventToolName$1(item.server, item.tool)
							});
							break;
						case "agent_message":
							openedItems.add(item.id);
							this.emit("session-event", {
								type: "message-start",
								sessionId: this.sessionId,
								text: item.text,
								source: "assistant"
							});
							break;
						case "reasoning":
							openedItems.add(item.id);
							this.emit("session-event", {
								type: "thinking-start",
								sessionId: this.sessionId,
								text: item.text ?? ""
							});
							break;
						case "file_change":
							this.emit("session-event", {
								type: "tool-use-start",
								sessionId: this.sessionId,
								id: itemId,
								name: "Update"
							});
							break;
						case "todo_list":
							this.emit("session-event", {
								type: "tool-use-start",
								sessionId: this.sessionId,
								id: itemId,
								name: "todo_write"
							});
							break;
						case "command_execution":
							this.emit("session-event", {
								type: "tool-use-start",
								sessionId: this.sessionId,
								id: itemId,
								name: "Bash"
							});
							break;
						case "web_search": this.emit("session-event", {
							type: "tool-use-start",
							sessionId: this.sessionId,
							id: itemId,
							name: "WebSearch"
						});
					}
					break;
				}
				case "item.updated": {
					const item = event.item;
					const itemId = `${runId}:${item.id}`;
					if (item.type === "todo_list" && this.sessionId) this.emit("session-event", {
						type: "tool-use",
						sessionId: this.sessionId,
						id: itemId,
						name: "todo_write",
						input: { todos: item.items.map((i, ix) => ({
							id: `${item.id}-${ix}`,
							content: i.text,
							status: i.completed ? "completed" : "pending"
						})) },
						streaming: false
					});
					if (item.type === "reasoning" && this.sessionId) this.emit("session-event", {
						type: "thinking",
						sessionId: this.sessionId,
						text: item.text ?? ""
					});
					break;
				}
				case "item.completed": {
					const item = event.item;
					const itemId = `${runId}:${item.id}`;
					if (item.type === "agent_message") finalResponse = item.text;
					if (this.sessionId) switch (item.type) {
						case "agent_message":
							if (!openedItems.has(item.id)) this.emit("session-event", {
								type: "message-start",
								sessionId: this.sessionId,
								source: "assistant",
								text: ""
							});
							this.emit("session-event", {
								type: "message",
								sessionId: this.sessionId,
								source: "assistant",
								text: item.text
							});
							break;
						case "reasoning":
							if (!openedItems.has(item.id)) this.emit("session-event", {
								type: "thinking-start",
								sessionId: this.sessionId,
								text: ""
							});
							this.emit("session-event", {
								type: "thinking",
								sessionId: this.sessionId,
								text: item.text
							});
							break;
						case "mcp_tool_call":
							this.emit("session-event", {
								type: "tool-use",
								sessionId: this.sessionId,
								id: itemId,
								name: toEventToolName$1(item.server, item.tool),
								input: item.arguments,
								streaming: false
							});
							this.emit("session-event", {
								type: "tool-result",
								sessionId: this.sessionId,
								id: itemId,
								output: item.error?.message ?? item.result?.content,
								success: item.status !== "failed"
							});
							break;
						case "todo_list":
							this.emit("session-event", {
								type: "tool-use",
								sessionId: this.sessionId,
								id: itemId,
								name: "todo_write",
								input: { todos: item.items.map((i, ix) => ({
									id: `${item.id}-${ix}`,
									content: i.text,
									status: i.completed ? "completed" : "pending"
								})) },
								streaming: false
							});
							this.emit("session-event", {
								type: "tool-result",
								sessionId: this.sessionId,
								id: itemId,
								output: item.items.map((i) => `- [${i.completed ? "x" : " "}] ${i.text}`).join("\n"),
								success: true
							});
							break;
						case "command_execution":
							this.emit("session-event", {
								type: "tool-use",
								sessionId: this.sessionId,
								id: itemId,
								name: "Bash",
								input: { command: item.command },
								streaming: false
							});
							this.emit("session-event", {
								type: "tool-result",
								sessionId: this.sessionId,
								id: itemId,
								output: item.aggregated_output,
								success: item.status !== "failed"
							});
							break;
						case "file_change":
							this.emit("session-event", {
								type: "tool-use",
								sessionId: this.sessionId,
								id: itemId,
								name: "Update",
								input: {
									changes: item.changes,
									status: item.status
								},
								streaming: false
							});
							this.emit("session-event", {
								type: "tool-result",
								sessionId: this.sessionId,
								id: itemId,
								output: item.status,
								success: item.status !== "failed"
							});
							break;
						case "web_search":
							this.emit("session-event", {
								type: "tool-use",
								sessionId: this.sessionId,
								id: itemId,
								name: "WebSearch",
								input: { query: item.query },
								streaming: false
							});
							this.emit("session-event", {
								type: "tool-result",
								sessionId: this.sessionId,
								id: itemId,
								output: "results" in item ? item.results : item.query,
								success: true
							});
					}
					break;
				}
			}
			if (abortController.signal.aborted) return;
			if (queryError) this.emit("session-event", {
				type: "end",
				sessionId: this.sessionId ?? sessionId ?? "",
				content: {
					reason: "failed",
					message: queryError,
					usage
				}
			});
			else this.emit("session-event", {
				type: "end",
				sessionId: this.sessionId ?? sessionId ?? "",
				content: {
					reason: "finished",
					response: finalResponse,
					usage
				}
			});
		} catch (error) {
			if (abortController.signal.aborted) this.logger.info("Codex Agent execution aborted by user");
			else {
				const errorMessage = error instanceof Error ? error.message : String(error);
				this.logger.error("Error executing Codex Agent:", errorMessage);
				this.emit("session-event", {
					type: "end",
					sessionId: this.sessionId ?? sessionId ?? "",
					content: {
						reason: "failed",
						message: queryError || errorMessage,
						usage
					}
				});
			}
		} finally {
			this.thread = void 0;
			this.abortController = void 0;
			this.sessionId = void 0;
		}
	}
	async stop() {
		if (this.thread) {
			this.logger.info("Stopping Codex Agent");
			try {
				this.abortController?.abort();
			} catch (error) {
				this.logger.error("Error stopping agent:", error);
			}
			this.emit("session-event", {
				type: "end",
				sessionId: this.sessionId ?? this.config.sessionId ?? "",
				content: { reason: "stopped" }
			});
			this.thread = void 0;
			this.abortController = void 0;
			this.sessionId = void 0;
		}
	}
	getMcpConfig() {
		if (!this.config.penMCPParams) return;
		const mcpConfig = getMcpConfiguration({
			...this.config.penMCPParams,
			inApp: true
		});
		if (mcpConfig.transport === "stdio") return {
			command: mcpConfig.command,
			args: mcpConfig.args,
			env: mcpConfig.env
		};
	}
	async buildPromptWithFiles(prompt, files) {
		const { systemPrompt, sessionId } = this.config;
		const effectivePrompt = !sessionId && systemPrompt ? `${systemPrompt}\n\n${prompt}` : prompt;
		if (!files || files.length === 0) return effectivePrompt;
		const inputs = [{
			type: "text",
			text: effectivePrompt
		}];
		for (const file of files) switch (file.type) {
			case "text":
			case "pdf":
			case "path":
				inputs.push({
					type: "text",
					text: stringifyAttachment(file)
				});
				break;
			case "image":
				if (file.path) inputs.push({
					type: "local_image",
					path: file.path
				});
				break;
			default: throw new Error(`Unknown attachment ${file}`);
		}
		return inputs;
	}
	getExecutablePath() {
		if (!this.config.packagePath) return;
		const arch = os.arch() === "arm64" ? "aarch64" : "x86_64";
		const codexBinaryName = process.platform === "win32" ? "codex.exe" : "codex";
		const plat = os.platform() === "darwin" ? "apple-darwin" : os.platform() === "win32" ? "pc-windows-msvc" : "unknown-linux-musl";
		return path.join(this.config.packagePath, `codex-${process.platform}-${process.arch}`, "vendor", `${arch}-${plat}`, "bin", codexBinaryName);
	}
	async probe(abortController) {
		const timer = setTimeout(() => abortController.abort(), AGENT_PROBE_SETTINGS.codex.timeoutMs);
		try {
			const { Codex } = await import("@openai/codex-sdk");
			return (await new Codex({
				codexPathOverride: this.getExecutablePath(),
				apiKey: this.config.apiKey,
				config: { mcp_oauth_credentials_store: "file" }
			}).startThread({
				model: AGENT_PROBE_SETTINGS.codex.model,
				modelReasoningEffort: "low",
				skipGitRepoCheck: true,
				workingDirectory: this.config.cwd ?? os.tmpdir(),
				sandboxMode: "read-only",
				approvalPolicy: "never"
			}).run(AGENT_PROBE_SETTINGS.codex.prompt, { signal: abortController.signal })).finalResponse ? { status: "connected" } : { status: "not-connected" };
		} catch (e) {
			this.logger.warn("Codex probe failed:", e instanceof Error ? e.message : String(e));
			return { status: "not-connected" };
		} finally {
			clearTimeout(timer);
		}
	}
};
const EMPTY_CODEX_USAGE = {
	input_tokens: 0,
	cached_input_tokens: 0,
	cache_write_input_tokens: 0,
	output_tokens: 0,
	reasoning_output_tokens: 0
};
const threadUsageTotals = /* @__PURE__ */ new Map();
function toCodexEnv(env) {
	if (!env) return;
	const result = {};
	for (const [key, value] of Object.entries(env)) if (value !== void 0) result[key] = value;
	return result;
}
function toErrorMessage(message) {
	try {
		const inner = JSON.parse(message)?.error?.message;
		return typeof inner === "string" ? inner : message;
	} catch {
		return message;
	}
}
function toEventToolName$1(server, tool) {
	return server === "pencil" ? tool : `mcp__${server}__${tool}`;
}
function toCodexMcpServer(server) {
	const config = server.type === "stdio" ? {
		command: server.command,
		args: server.args
	} : { url: server.url };
	if (server.type === "stdio" && server.env) config.env = server.env;
	if (server.type === "stdio" && server.cwd) config.cwd = server.cwd;
	if (server.type === "http" && server.headers) config.http_headers = server.headers;
	config.default_tools_approval_mode = "approve";
	config.startup_timeout_sec = 120;
	return config;
}
//#endregion
//#region src/cursor/index.ts
const PENCIL_TOOL_NAMES = new Set(Object.keys(toolSchemas));
var CursorAgent = class extends EventEmitter {
	logger;
	config;
	agent = void 0;
	run = void 0;
	sessionId;
	streamedBatchDesignLen = /* @__PURE__ */ new Map();
	constructor(logger, config) {
		super();
		this.logger = logger;
		this.config = config;
	}
	streamBatchDesignDelta(id, fullInput, uri, description) {
		if (!this.sessionId) return false;
		const sent = this.streamedBatchDesignLen.get(id) ?? 0;
		if (fullInput.length <= sent) return false;
		this.streamedBatchDesignLen.set(id, fullInput.length);
		this.emit("session-event", {
			type: "tool-use",
			sessionId: this.sessionId,
			id,
			name: "mcp__pencil__execute",
			input: {
				uri,
				description,
				input: fullInput.slice(sent)
			},
			streaming: true
		});
		return true;
	}
	async execute(prompt, files) {
		const { sessionId } = this.config;
		let queryError;
		try {
			this.logger.info("Starting Cursor Agent");
			if (sessionId) this.logger.info(`Resuming session: ${sessionId}`);
			const options = {
				apiKey: this.config.apiKey,
				model: { id: this.getModelId() },
				local: {
					cwd: this.config.cwd,
					customTools: this.getCustomTools(),
					settingSources: ["all"]
				},
				mcpServers: Object.fromEntries(loadPenMcpServers(this.logger, this.config.computerUsePath).map((server) => [server.name, toCursorMcpServer(server)]))
			};
			configureCursorSdk({ local: { useHttp1ForAgent: this.config.useHttp1 ?? null } });
			this.agent = sessionId ? await Agent.resume(sessionId, options) : await Agent.create(options);
			this.sessionId = this.agent.agentId;
			this.emit("session-event", {
				type: "start",
				sessionId: this.sessionId
			});
			let currentBlock = "none";
			let accText = "";
			let accThinking = "";
			let finalResponse = "";
			const message = this.buildMessage(prompt, files);
			const startedToolCalls = /* @__PURE__ */ new Set();
			const closeBlock = () => {
				if (currentBlock === "text" && accText) finalResponse = accText;
				currentBlock = "none";
			};
			this.streamedBatchDesignLen.clear();
			const ensureToolStart = (id, name) => {
				if (startedToolCalls.has(id)) return;
				startedToolCalls.add(id);
				closeBlock();
				this.emit("session-event", {
					type: "tool-use-start",
					sessionId: this.sessionId,
					id,
					name
				});
			};
			this.run = await this.agent.send(message, { onDelta: ({ update }) => {
				if (!this.sessionId) return;
				switch (update.type) {
					case "text-delta":
						if (currentBlock !== "text") {
							accText = "";
							currentBlock = "text";
							this.emit("session-event", {
								type: "message-start",
								sessionId: this.sessionId,
								source: "assistant",
								text: ""
							});
						}
						accText += update.text;
						this.emit("session-event", {
							type: "message",
							sessionId: this.sessionId,
							source: "assistant",
							text: accText
						});
						break;
					case "thinking-delta":
						if (currentBlock !== "thinking") {
							accThinking = "";
							currentBlock = "thinking";
							this.emit("session-event", {
								type: "thinking-start",
								sessionId: this.sessionId,
								text: ""
							});
						}
						accThinking += update.text;
						this.emit("session-event", {
							type: "thinking",
							sessionId: this.sessionId,
							text: accThinking
						});
						break;
					case "tool-call-started":
						closeBlock();
						break;
					case "partial-tool-call": {
						const tc = update.toolCall;
						if (tc.type !== "mcp" || tc.args.toolName !== "execute") break;
						const id = update.callId;
						const name = toEventToolName(tc.args.toolName);
						ensureToolStart(id, name);
						const args = tc.args.args;
						const full = typeof args?.input === "string" ? args.input : "";
						this.streamBatchDesignDelta(id, full, args?.uri, args?.description);
						break;
					}
				}
			} });
			for await (const event of this.run.stream()) {
				if (!this.sessionId) this.sessionId = event.agent_id;
				switch (event.type) {
					case "assistant":
						for (const block of event.message.content) if (block.type === "text") finalResponse = block.text;
						break;
					case "tool_call": {
						const { rawName, input } = unwrapToolCall(event);
						const name = toEventToolName(rawName);
						if (event.status === "running") {
							ensureToolStart(event.call_id, name);
							this.emit("session-event", {
								type: "tool-use",
								sessionId: this.sessionId,
								id: event.call_id,
								name,
								input,
								streaming: false
							});
						} else {
							const { output, success } = unwrapToolResult(event.result);
							this.emit("session-event", {
								type: "tool-use",
								sessionId: this.sessionId,
								id: event.call_id,
								name,
								input,
								streaming: false
							});
							this.emit("session-event", {
								type: "tool-result",
								sessionId: this.sessionId,
								id: event.call_id,
								output,
								success: event.status !== "error" && success
							});
						}
						break;
					}
					case "status": if (event.status === "ERROR") {
						queryError = event.message ?? "Cursor agent error";
						this.logger.error("[cursor-agent] error status:", queryError);
					}
				}
			}
			closeBlock();
			if (this.run?.status === "error") queryError = queryError ?? "Cursor agent run failed";
			const usage = this.toUsage();
			if (queryError) this.emit("session-event", {
				type: "end",
				sessionId: this.sessionId,
				content: {
					reason: "failed",
					message: queryError,
					usage
				}
			});
			else this.emit("session-event", {
				type: "end",
				sessionId: this.sessionId,
				content: {
					reason: "finished",
					response: finalResponse,
					usage
				}
			});
		} catch (error) {
			const errorMessage = error instanceof Error ? error.message : String(error);
			this.logger.error("Error executing Cursor Agent:", errorMessage);
			if (this.sessionId) this.emit("session-event", {
				type: "end",
				sessionId: this.sessionId,
				content: {
					reason: "failed",
					message: queryError || errorMessage
				}
			});
		} finally {
			this.agent?.close();
			this.run = void 0;
			this.agent = void 0;
			this.sessionId = void 0;
		}
	}
	async stop() {
		if (!this.run && !this.agent) return;
		this.logger.info("Stopping Cursor Agent");
		try {
			await this.run?.cancel();
		} catch (error) {
			this.logger.error("Error stopping Cursor agent:", error);
		}
		if (this.sessionId) this.emit("session-event", {
			type: "end",
			sessionId: this.sessionId,
			content: { reason: "stopped" }
		});
		this.agent?.close();
		this.run = void 0;
		this.agent = void 0;
		this.sessionId = void 0;
	}
	async probe(abortController) {
		const timer = setTimeout(() => abortController.abort(), AGENT_PROBE_SETTINGS.cursor.timeoutMs);
		try {
			const { Agent, configureCursorSdk } = await import("@cursor/sdk");
			configureCursorSdk({ local: { useHttp1ForAgent: this.config.useHttp1 ?? null } });
			return (await Agent.prompt(AGENT_PROBE_SETTINGS.cursor.prompt, {
				apiKey: this.config.apiKey,
				model: { id: AGENT_PROBE_SETTINGS.cursor.model },
				local: { cwd: this.config.cwd ?? os.tmpdir() }
			})).status === "finished" ? { status: "connected" } : { status: "not-connected" };
		} catch (e) {
			this.logger.warn("Cursor probe failed:", e instanceof Error ? e.message : String(e));
			return { status: "not-connected" };
		} finally {
			clearTimeout(timer);
		}
	}
	getModelId() {
		const model = this.config.model;
		if (!model) return;
		return model.startsWith(CURSOR_MODEL_PREFIX) ? model.slice(CURSOR_MODEL_PREFIX.length) : model;
	}
	buildMessage(prompt, files) {
		const { systemPrompt, sessionId } = this.config;
		const isFirstTurn = !sessionId;
		const textParts = [];
		if (isFirstTurn && systemPrompt) textParts.push(systemPrompt);
		const images = [];
		for (const file of files ?? []) switch (file.type) {
			case "text":
			case "pdf":
			case "path":
				textParts.push(stringifyAttachment(file));
				break;
			case "image":
				images.push({
					data: file.source.data,
					mimeType: file.source.media_type
				});
				break;
			default: throw new Error(`Unknown attachment ${file}`);
		}
		textParts.push(prompt);
		const text = textParts.join("\n\n");
		return images.length > 0 ? {
			text,
			images
		} : text;
	}
	getCustomTools() {
		const tools = {};
		for (const schema of Object.values(toolSchemas)) {
			if (this.config.disallowedTools?.includes(schema.name)) continue;
			tools[schema.name] = {
				description: schema.description,
				inputSchema: schema.inputSchema,
				execute: async (args, context) => {
					if (schema.name === "execute" && context.toolCallId) {
						const input = args;
						if (typeof input.input === "string") this.streamBatchDesignDelta(context.toolCallId, input.input, input.uri, input.description);
						else if (input.edits === void 0) return {
							content: [{
								type: "text",
								text: "either `input` or `edits` is required for `execute`"
							}],
							isError: true
						};
					}
					const result = await this.config.inProcessToolHandler(schema.name, args, context.toolCallId);
					return {
						content: result.content,
						isError: result.isError,
						structuredContent: result.structuredContent
					};
				}
			};
		}
		return tools;
	}
	toUsage() {
		const usage = this.run?.usage;
		if (!usage) return;
		return {
			inputTokens: usage.inputTokens,
			outputTokens: usage.outputTokens,
			cacheCreationInputTokens: usage.cacheWriteTokens,
			cacheReadInputTokens: usage.cacheReadTokens,
			numTurns: 0,
			totalCostUsd: 0,
			durationMs: this.run?.durationMs ?? 0
		};
	}
};
async function listCursorModels(apiKey) {
	return (await Cursor.models.list({ apiKey })).filter((model) => isModelNameSupported(model.displayName)).map((model) => ({
		id: `${CURSOR_MODEL_PREFIX}${model.id}`,
		displayName: model.displayName,
		description: model.description
	})).sort((a, b) => a.displayName.localeCompare(b.displayName));
}
function toEventToolName(name) {
	const base = name.split("/").pop()?.split("__").pop() ?? name;
	return PENCIL_TOOL_NAMES.has(base) ? `mcp__pencil__${base}` : name;
}
function isRecord(value) {
	return typeof value === "object" && value !== null;
}
function cursorImageDataToBase64(data) {
	if (typeof data === "string") return data;
	let bytes;
	if (data instanceof Uint8Array) bytes = data;
	else if (data instanceof ArrayBuffer) bytes = new Uint8Array(data);
	else if (isRecord(data)) {
		const values = Object.values(data);
		if (Object.keys(data).every((key, index) => key === String(index)) && values.every((value) => typeof value === "number")) bytes = Uint8Array.from(values);
	}
	return bytes && bytes.length > 0 ? bytesToBase64(bytes) : void 0;
}
function normalizeCursorToolContent(content) {
	const normalized = [];
	for (const item of content) {
		if (!isRecord(item)) continue;
		if (isRecord(item.text) && typeof item.text.text === "string") normalized.push({
			type: "text",
			text: item.text.text
		});
		if (isRecord(item.image)) {
			const data = cursorImageDataToBase64(item.image.data);
			if (data) normalized.push({
				type: "image",
				data,
				mimeType: typeof item.image.mimeType === "string" ? item.image.mimeType : "image/png"
			});
		}
	}
	return normalized;
}
function unwrapToolCall(event) {
	const args = event.args;
	if (isRecord(args) && typeof args.toolName === "string") return {
		rawName: args.toolName,
		input: args.args ?? {}
	};
	return {
		rawName: event.name,
		input: args ?? {}
	};
}
function unwrapToolResult(result) {
	if (isRecord(result) && typeof result.status === "string") {
		if (result.status === "error") return {
			output: result.error,
			success: false
		};
		if (result.status === "success" && isRecord(result.value)) {
			const value = result.value;
			if (Array.isArray(value.content)) return {
				output: toolOutputFromContent(normalizeCursorToolContent(value.content)) || value,
				success: value.isError !== true
			};
			return {
				output: value,
				success: value.isError !== true
			};
		}
	}
	return {
		output: result,
		success: true
	};
}
function toCursorMcpServer(server) {
	switch (server.type) {
		case "stdio": return {
			type: "stdio",
			command: server.command,
			args: server.args,
			env: server.env,
			cwd: server.cwd
		};
		case "http": return {
			type: "http",
			url: server.url,
			headers: server.headers
		};
	}
}
//#endregion
//#region src/pi/session-events.ts
const MIN_TIME_BETWEEN_BATCH_DESIGN_MS = 500;
function toPencilToolEventName(toolName) {
	return toolName.startsWith("mcp__pencil__") ? toolName : `mcp__pencil__${toolName}`;
}
function getToolResultText(result) {
	return result.content.filter((content) => content.type === "text").map((content) => content.text).join("\n");
}
function buildPiUserPrompt(prompt, files) {
	const fs = files?.filter((f) => f.type === "text" || f.type === "pdf" || f.type === "path").map((f) => stringifyAttachment(f));
	return `${fs && fs.length > 0 ? `${fs.join("\n\n")}\n\n` : ""}${prompt}`;
}
function buildPenCustomTools(config) {
	return Object.values(toolSchemas$1).filter((schema) => !config.disallowedTools?.includes(schema.name)).map((schema) => ({
		name: schema.name,
		label: schema.annotations?.title ?? schema.name,
		description: schema.description,
		parameters: schema.inputSchema,
		execute: async (toolCallId, params) => {
			const result = await config.inProcessToolHandler(schema.name, params ?? {}, toolCallId);
			if (result.isError) throw new Error(getToolResultText(result) || "Tool call failed");
			return {
				content: result.content,
				details: result.structuredContent ?? {}
			};
		}
	}));
}
function isServedReply(message, model) {
	return message.role === "assistant" && message.provider === model.provider && message.model === model.id && message.stopReason !== "error" && message.stopReason !== "aborted" && message.responseId !== void 0;
}
var PiSessionEventMapper = class {
	options;
	usage;
	queryError;
	feedbackConversationId;
	feedbackTurnIndexes = [];
	nextTurnIndex;
	batchDesignCalls = /* @__PURE__ */ new Map();
	accText = "";
	accThinking = "";
	lastBatchDesignSent = Date.now();
	constructor(options) {
		this.options = options;
	}
	/** The run's rateable replies, once one has been served. */
	get feedbackTarget() {
		if (!this.feedbackConversationId || this.feedbackTurnIndexes.length === 0) return;
		return {
			conversationId: this.feedbackConversationId,
			turnIndexes: [...this.feedbackTurnIndexes]
		};
	}
	/**
	* Called with each request body before it is sent, and the session's
	* messages so far. The body is what the provider stores, so turns are
	* counted from it rather than from the transcript.
	*/
	observeRequest(payload, messages) {
		const model = this.options.feedbackModel;
		if (!model || !payload || typeof payload !== "object") return;
		const requestMessages = payload.messages;
		if (!Array.isArray(requestMessages)) return;
		this.nextTurnIndex = getTurnIndex([...requestMessages, {
			role: "assistant",
			content: ""
		}], requestMessages.length);
		if (!this.feedbackConversationId) {
			const first = messages.find((message) => isServedReply(message, model));
			if (first?.role === "assistant") this.feedbackConversationId = first.responseId;
		}
	}
	handleEvent(event) {
		const { sessionId, logger, emit, startTime, contextWindow } = this.options;
		switch (event.type) {
			case "agent_start":
				emit({
					sessionId,
					type: "start"
				});
				break;
			case "agent_end": break;
			case "turn_start":
			case "turn_end": break;
			case "message_start":
				this.accText = "";
				this.accThinking = "";
				break;
			case "message_update":
				switch (event.assistantMessageEvent.type) {
					case "text_start":
						this.accText = "";
						emit({
							sessionId,
							type: "message-start",
							source: "assistant",
							text: ""
						});
						break;
					case "text_delta":
						this.accText += event.assistantMessageEvent.delta;
						emit({
							sessionId,
							type: "message",
							source: "assistant",
							text: this.accText
						});
						break;
					case "text_end":
						emit({
							sessionId,
							type: "message",
							source: "assistant",
							text: event.assistantMessageEvent.content
						});
						break;
					case "thinking_start":
						this.accThinking = "";
						emit({
							sessionId,
							type: "thinking-start",
							text: this.accThinking
						});
						break;
					case "thinking_delta":
						this.accThinking += event.assistantMessageEvent.delta;
						emit({
							sessionId,
							type: "thinking",
							text: this.accThinking
						});
						break;
					case "thinking_end":
						emit({
							sessionId,
							type: "thinking",
							text: event.assistantMessageEvent.content
						});
						break;
					case "toolcall_start": {
						const message = event.assistantMessageEvent;
						const content = message.partial.content[message.contentIndex];
						if (content && content.type === "toolCall") {
							emit({
								sessionId,
								type: "tool-use-start",
								id: content.id,
								name: toPencilToolEventName(content.name)
							});
							if (content.name === "execute") this.batchDesignCalls.set(message.contentIndex, {
								input: "",
								id: content.id
							});
						}
						break;
					}
					case "toolcall_delta": {
						const message = event.assistantMessageEvent;
						const content = message.partial.content[message.contentIndex];
						if (content && content.type === "toolCall" && content.name === "execute") {
							const call = this.batchDesignCalls.get(message.contentIndex);
							const now = Date.now();
							const partialInput = content.arguments.input;
							if (call && typeof partialInput === "string" && partialInput.length > call.input.length && now - this.lastBatchDesignSent > MIN_TIME_BETWEEN_BATCH_DESIGN_MS) {
								const newInput = partialInput.slice(call.input.length);
								call.input = partialInput;
								emit({
									sessionId,
									type: "tool-use",
									id: content.id,
									name: toPencilToolEventName(content.name),
									input: {
										uri: content.arguments.uri,
										description: content.arguments.description,
										input: newInput
									},
									streaming: true
								});
								this.lastBatchDesignSent = now;
							}
						}
						break;
					}
					case "toolcall_end": {
						const message = event.assistantMessageEvent;
						const content = message.partial.content[message.contentIndex];
						if (content && content.type === "toolCall" && content.name === "execute") {
							const call = this.batchDesignCalls.get(message.contentIndex);
							if (!call) break;
							const fullInput = typeof content.arguments.input === "string" ? content.arguments.input : "";
							const newInput = fullInput.slice(call.input.length);
							call.input = fullInput;
							emit({
								sessionId,
								type: "tool-use",
								id: content.id,
								name: toPencilToolEventName(content.name),
								input: {
									uri: content.arguments.uri,
									description: content.arguments.description,
									input: newInput
								},
								streaming: true
							});
							this.batchDesignCalls.delete(message.contentIndex);
						}
						break;
					}
				}
				break;
			case "message_end":
				if (event.message.role === "assistant") {
					this.queryError = event.message.errorMessage;
					const model = this.options.feedbackModel;
					if (model && this.nextTurnIndex !== void 0 && isServedReply(event.message, model)) {
						this.feedbackConversationId ??= event.message.responseId;
						this.feedbackTurnIndexes.push(this.nextTurnIndex);
					}
					this.nextTurnIndex = void 0;
					const u = event.message.usage;
					if (u) {
						const acc = this.usage ??= {
							inputTokens: 0,
							outputTokens: 0,
							cacheCreationInputTokens: 0,
							cacheReadInputTokens: 0,
							numTurns: 0,
							totalCostUsd: 0,
							durationMs: 0
						};
						acc.inputTokens += u.input;
						acc.outputTokens += u.output;
						acc.cacheCreationInputTokens += u.cacheWrite;
						acc.cacheReadInputTokens += u.cacheRead;
						acc.numTurns += 1;
						acc.totalCostUsd += u.cost.total;
						acc.durationMs = Date.now() - startTime;
						acc.contextTokens = u.input + u.cacheRead + u.cacheWrite + u.output;
						acc.contextWindow = contextWindow;
						emit({
							sessionId,
							type: "usage-update",
							usage: { ...acc }
						});
					}
				}
				break;
			case "tool_execution_start":
				emit({
					sessionId,
					type: "tool-use",
					id: event.toolCallId,
					name: toPencilToolEventName(event.toolName),
					input: event.args,
					streaming: false
				});
				break;
			case "tool_execution_end": {
				let output = event.result;
				if (Array.isArray(event.result?.content)) output = toolOutputFromContent(event.result.content);
				emit({
					sessionId,
					type: "tool-result",
					id: event.toolCallId,
					output,
					success: !event.isError
				});
				break;
			}
			default: logger.debug("[pi-agent] unhandled event:", event.type);
		}
	}
};
//#endregion
//#region src/pi/index.ts
async function loadPiAgentDependencies() {
	const { createAgentSession, createMcpExtension, DefaultResourceLoader, getAgentDir, SessionManager } = await import("@earendil-works/pi-coding-agent");
	return {
		DefaultResourceLoader,
		getAgentDir,
		createAgentSession,
		createMcpExtension,
		SessionManager
	};
}
var PiAgent = class extends EventEmitter {
	logger;
	config;
	provider;
	session = void 0;
	stopped = false;
	constructor(logger, config, provider) {
		super();
		this.logger = logger;
		this.config = config;
		this.provider = provider;
	}
	async execute(prompt, files) {
		const logger = this.logger;
		const startTime = Date.now();
		let sessionId = "";
		let mapper;
		this.stopped = false;
		try {
			logger.info(`Starting Pi Agent - model: ${this.config.model}, effort: ${this.config.effort}`);
			if (this.config.sessionId) logger.info(`Resuming session: ${this.config.sessionId}`);
			const { DefaultResourceLoader, getAgentDir, createAgentSession, createMcpExtension, SessionManager } = await loadPiAgentDependencies();
			const { penInference } = this.config;
			let penCatalog;
			if (this.provider === PEN_PROVIDER_ID) {
				if (!penInference) throw new Error("pen.dev inference isn't configured.");
				penCatalog = penInference.catalog ?? await fetchPenModelCatalog(penInference.baseUrl, penInference.apiToken, penInference.organizationId);
			}
			const authStore = new AgentAuthStore();
			await authStore.initialize({
				logger,
				pencilInference: penInference && penCatalog ? {
					baseUrl: penInference.baseUrl,
					models: penCatalog.models
				} : void 0
			});
			const modelRuntime = authStore.getModelRuntime();
			const resumeFile = await existingSessionFile(this.config.sessionId);
			let lowThinking = !resumeFile && !this.config.fullEffortFromStart;
			const promptWithSystemPrompt = buildPiUserPrompt(prompt, files);
			const cwd = this.config.cwd || process.cwd();
			const resourceLoader = new DefaultResourceLoader({
				cwd,
				agentDir: getAgentDir(),
				appendSystemPrompt: this.config.systemPrompt ? [this.config.systemPrompt] : [],
				extensionFactories: [createMcpExtension({ loadConfig: () => loadPenMcpConfig(this.config.computerUsePath) }), ...this.provider === PEN_PROVIDER_ID ? [(pi) => {
					pi.on("before_provider_request", async (event) => {
						mapper?.observeRequest(event.payload, this.session?.messages ?? []);
						const payload = await preparePencilInferencePayload(event.payload, this.config.penInference?.organizationId);
						return lowThinking && payload && typeof payload === "object" ? {
							...payload,
							reasoning_effort: "none"
						} : payload;
					});
				}] : []]
			});
			await resourceLoader.reload();
			const runtimeApiKey = this.provider === PEN_PROVIDER_ID ? this.config.penInference?.apiToken : this.config.apiKey;
			if (runtimeApiKey) await modelRuntime.setRuntimeApiKey(this.provider, runtimeApiKey);
			let modelId;
			if (this.config.model) {
				const [_type, _provider, _modelId] = this.config.model.split(";");
				modelId = _modelId;
			}
			if (penCatalog) modelId = modelId ? resolvePenModelId(modelId) : penCatalog.defaultModelId;
			const model = modelId ? modelRuntime.getModel(this.provider, modelId) : void 0;
			if (this.provider === PEN_PROVIDER_ID && !model) throw new Error(`pen.dev model not found ${modelId}`);
			const { session } = await createAgentSession({
				sessionManager: resumeFile ? SessionManager.open(resumeFile) : SessionManager.create(cwd, path.join(os.homedir(), ".pencil", "pi-sessions")),
				modelRuntime,
				resourceLoader,
				cwd,
				model,
				thinkingLevel: this.config.effort,
				customTools: buildPenCustomTools(this.config)
			});
			this.session = session;
			await session.bindExtensions({ onError: (error) => logger.warn(`[pi-agent] extension error (${error.event}): ${error.error}`) });
			if (!session.sessionFile) this.logger.debug("Could not retrieve session file, continuing without it.");
			sessionId = session.sessionFile ?? session.sessionId;
			if (this.stopped) {
				this.emit("session-event", {
					sessionId,
					type: "end",
					content: { reason: "stopped" }
				});
				return;
			}
			const eventMapper = new PiSessionEventMapper({
				sessionId,
				logger,
				emit: (event) => {
					if (!this.stopped) this.emit("session-event", event);
				},
				startTime,
				contextWindow: model?.contextWindow,
				feedbackModel: modelId && penCatalog?.models.find((info) => info.id === modelId)?.feedback ? {
					provider: PEN_PROVIDER_ID,
					id: modelId
				} : void 0
			});
			mapper = eventMapper;
			const sessionThinkingLevel = session.thinkingLevel;
			if (lowThinking) session.setThinkingLevel("minimal");
			session.subscribe((event) => {
				if (lowThinking && event.type === "tool_execution_start") {
					lowThinking = false;
					session.setThinkingLevel(sessionThinkingLevel);
				}
				if (event.type === "auto_retry_end") {
					eventMapper.queryError = event.finalError;
					return;
				}
				eventMapper.handleEvent(event);
			});
			await session.prompt(promptWithSystemPrompt, { images: files?.filter((f) => f.type === "image").map((f) => {
				return {
					type: "image",
					data: f.source.data,
					mimeType: f.source.media_type
				};
			}) });
			await session.agent.waitForIdle();
			this.logger.info("[pi-agent] reached idle state");
			if (this.stopped) return;
			if (eventMapper.queryError) this.emit("session-event", {
				sessionId,
				type: "end",
				content: {
					reason: "failed",
					message: eventMapper.queryError,
					usage: eventMapper.usage,
					feedback: eventMapper.feedbackTarget
				}
			});
			else this.emit("session-event", {
				sessionId,
				type: "end",
				content: {
					reason: "finished",
					usage: eventMapper.usage,
					feedback: eventMapper.feedbackTarget
				}
			});
		} catch (error) {
			const errorMessage = error instanceof Error ? error.message : String(error);
			logger.error("[pi-agent] error occured:", errorMessage);
			if (!this.stopped) this.emit("session-event", {
				sessionId,
				type: "end",
				content: {
					reason: "failed",
					message: errorMessage,
					usage: mapper?.usage,
					feedback: mapper?.feedbackTarget
				}
			});
		} finally {
			await this.closeSession();
		}
	}
	async closeSession() {
		const session = this.session;
		this.session = void 0;
		if (!session) return;
		try {
			await session.extensionRunner.emit({
				type: "session_shutdown",
				reason: "quit"
			});
		} catch (error) {
			this.logger.warn("[pi-agent] error shutting down extensions:", error);
		} finally {
			session.dispose();
		}
	}
	async steer(prompt, files) {
		if (!this.session) throw new Error("Pi Agent is not running");
		await this.session.steer(buildPiUserPrompt(prompt, files), files?.filter((f) => f.type === "image").map((f) => ({
			type: "image",
			data: f.source.data,
			mimeType: f.source.media_type
		})));
	}
	async probe(_abortController) {
		return { status: "not-connected" };
	}
	async stop() {
		this.logger.info("[pi-agent] stop()");
		this.stopped = true;
		const sessionId = this.session?.sessionFile ?? this.session?.sessionId;
		this.session?.abort().catch((error) => {
			this.logger.error("[pi-agent] error stopping agent:", error);
		});
		if (sessionId) this.emit("session-event", {
			sessionId,
			type: "end",
			content: { reason: "stopped" }
		});
		await this.closeSession();
	}
};
async function existingSessionFile(sessionId) {
	if (!sessionId || !path.isAbsolute(sessionId)) return;
	try {
		await fs.access(sessionId);
		return sessionId;
	} catch {
		return;
	}
}
//#endregion
//#region src/create-agent.ts
function createAgent(logger, type, config) {
	switch (type) {
		case "claude": return new ClaudeAgent(logger, config);
		case "codex": return new CodexAgent(logger, config);
		case "cursor": return new CursorAgent(logger, config);
		case "pi":
			if (config.model) {
				const [_type, provider, _id] = config.model.split(";");
				return new PiAgent(logger, config, provider);
			}
			throw new Error(`Model ID not defined for Pi Agent`);
		default: throw new Error(`Unknown agent type: ${type}`);
	}
}
//#endregion
//#region src/session-file.ts
async function exists(file) {
	try {
		await fs.access(file);
		return true;
	} catch {
		return false;
	}
}
async function agentSessionFilePath(agentType, sessionId) {
	switch (agentType) {
		case "claude": {
			const file = claudeSessionFilePath(sessionId);
			return await exists(file) ? file : void 0;
		}
		case "pi": return path.isAbsolute(sessionId) && await exists(sessionId) ? sessionId : void 0;
		case "codex": {
			const root = path.join(process.env.CODEX_HOME ?? path.join(os.homedir(), ".codex"), "sessions");
			let names;
			try {
				names = await fs.readdir(root, { recursive: true });
			} catch {
				return;
			}
			const name = names.find((name) => name.endsWith(`-${sessionId}.jsonl`));
			return name == null ? void 0 : path.join(root, name);
		}
		case "cursor": return;
		default: throw new Error(`Unknown agent ${agentType}`);
	}
}
//#endregion
export { AGENT_PROBE_SETTINGS, AgentAuthStore, ClaudeAgent, CodexAgent, CursorAgent, PEN_MCP_JSON_PATH, PEN_MODELS_JSON_PATH, PiAgent, agentSessionFilePath, createAgent, listCursorModels, loadCustomProviders, loadPenMcpConfig, loadPenMcpServers, readMcpConfigText, removeCustomProvider, upsertCustomProvider, writeMcpConfigText };

//# sourceMappingURL=index.mjs.map