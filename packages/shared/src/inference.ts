/**
 * pen.dev Pro inference: the model catalog clients fetch from the proxy, and
 * the pure helpers the proxy uses to meter a request. Which upstream serves a
 * model, and at what price, lives only in web-pencil.
 */

import type { EffortLevel } from "./effort.js";

export interface PenModelPricing {
  /** USD per million uncached input tokens. */
  input: number;
  /** USD per million output tokens. */
  output: number;
  /** USD per million cached input tokens. */
  cacheRead: number;
}

// A pen.dev Pro model as the catalog sent to clients.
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

const PEN_LEGACY_MODEL_IDS: Readonly<Record<string, string>> = {
  "accounts/fireworks/models/minimax-m3p1-flash": "minimax-m3.1-flash",
  "accounts/fireworks/models/minimax-m3": "deepseek-v4.1-flash",
  "accounts/fireworks/models/glm-5p3-flash": "deepseek-v4.1-flash",
  "glm-5.3-flash": "deepseek-v4.1-flash",
  "accounts/fireworks/models/qwen3p8-max": "deepseek-v4.1-flash",
  "accounts/fireworks/models/deepseek-v4p1-flash": "deepseek-v4.1-flash",
  "accounts/fireworks/models/deepseek-v4p1-flash-1017": "deepseek-v4.1-flash",
  "accounts/fireworks/models/deepseek-v4p1-flash-1214": "deepseek-v4.1-flash",
};

export function resolvePenModelId(modelId: string): string {
  return PEN_LEGACY_MODEL_IDS[modelId] ?? modelId;
}

export async function fetchPenModelCatalog(
  baseUrl: string,
  token: string,
  organizationId: string | undefined,
  signal?: AbortSignal,
): Promise<PenModelCatalog> {
  const query = organizationId
    ? `?${new URLSearchParams({ organizationId })}`
    : "";
  const res = await fetch(`${baseUrl}/models${query}`, {
    headers: { Authorization: `Bearer ${token}` },
    signal,
  });
  if (!res.ok) {
    throw new Error(`Failed to load pen.dev models: ${res.status}`);
  }
  const catalog = (await res.json()) as PenModelCatalog | undefined;
  if (!catalog) {
    throw new Error("Invalid pen.dev model catalog.");
  }
  return catalog;
}

export enum PenFeedbackRating {
  Bad = 0,
  Good = 1,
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

export class PenFeedbackError extends Error {
  constructor(
    readonly status: number,
    readonly annotationIds: string[],
  ) {
    super(`pen.dev feedback failed: ${status}`);
  }
}

async function sendPenFeedbackRequest(
  method: "POST" | "DELETE",
  baseUrl: string,
  token: string,
  body: PenFeedbackRequest | PenFeedbackRetractRequest,
): Promise<Response> {
  const res = await fetch(`${baseUrl}/feedback`, {
    method,
    headers: {
      Authorization: `Bearer ${token}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify(body),
  });
  if (!res.ok) {
    const body = (await res.json().catch(() => undefined)) as
      | { error?: { annotationIds?: unknown } }
      | undefined;
    const annotationIds = body?.error?.annotationIds;
    throw new PenFeedbackError(
      res.status,
      Array.isArray(annotationIds)
        ? annotationIds.filter((id): id is string => typeof id === "string")
        : [],
    );
  }
  return res;
}

export async function sendPenFeedback(
  baseUrl: string,
  token: string,
  request: PenFeedbackRequest,
): Promise<PenFeedbackResponse> {
  const res = await sendPenFeedbackRequest("POST", baseUrl, token, request);
  return (await res.json()) as PenFeedbackResponse;
}

export async function retractPenFeedback(
  baseUrl: string,
  token: string,
  request: PenFeedbackRetractRequest,
): Promise<void> {
  await sendPenFeedbackRequest("DELETE", baseUrl, token, request);
}

export const PEN_INFERENCE_BUDGET_EXCEEDED_CODE = "budget_exceeded";

export function isPenInferenceBudgetError(
  message: string | undefined,
): boolean {
  return message?.includes(PEN_INFERENCE_BUDGET_EXCEEDED_CODE) ?? false;
}

export const PEN_INFERENCE_REQUEST_TOO_LARGE_ERROR = "request_too_large";

export function isPenInferenceRequestTooLargeError(
  message: string | undefined,
): boolean {
  if (!message) return false;
  return (
    message.startsWith("413 ") || message.includes("FUNCTION_PAYLOAD_TOO_LARGE")
  );
}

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
export function computeInferenceCostMicroUsd(
  pricing: PenModelPricing,
  usage: InferenceTokenUsage,
): number {
  const cached = Math.min(usage.cachedTokens, usage.promptTokens);
  const uncached = usage.promptTokens - cached;
  return Math.round(
    uncached * pricing.input +
      cached * pricing.cacheRead +
      usage.completionTokens * pricing.output,
  );
}

function toCount(value: unknown): number | undefined {
  return typeof value === "number" && Number.isFinite(value) && value >= 0
    ? Math.floor(value)
    : undefined;
}

/**
 * Read the `usage` object of an OpenAI-compatible completion response or
 * stream chunk. Returns undefined when it carries no token counts.
 */
export function parseCompletionUsage(
  value: unknown,
): InferenceTokenUsage | undefined {
  if (!value || typeof value !== "object") return undefined;
  const usage = value as Record<string, unknown>;
  const promptTokens = toCount(usage.prompt_tokens);
  const completionTokens = toCount(usage.completion_tokens);
  if (promptTokens === undefined && completionTokens === undefined) {
    return undefined;
  }
  const details = usage.prompt_tokens_details;
  const cachedTokens =
    (details && typeof details === "object"
      ? toCount((details as Record<string, unknown>).cached_tokens)
      : undefined) ??
    toCount(usage.cached_prompt_tokens) ??
    0;
  return {
    promptTokens: promptTokens ?? 0,
    completionTokens: completionTokens ?? 0,
    cachedTokens,
  };
}

// Deliberately conservative: a request whose usage never arrived (the client
// aborted mid-stream) is charged from these, so aborting can never be cheaper
// than letting the response finish.
export const ESTIMATED_CHARS_PER_TOKEN = 3;
export const ESTIMATED_TOKENS_PER_IMAGE = 1600;

export function estimateBilledTokensFromChars(chars: number): number {
  return Math.ceil(Math.max(0, chars) / ESTIMATED_CHARS_PER_TOKEN);
}

/** Output tokens a request is assumed to produce when its cost is reserved up front. */
export const RESERVED_OUTPUT_TOKENS = 16_000;

/**
 * Conservative up-front cost of a request in micro-dollars. The proxy reserves
 * this against the budget before forwarding, so concurrent or oversized
 * requests cannot all pass the same balance check, and reconciles it with the
 * provider's usage afterwards. Output is assumed at the request's own cap or
 * RESERVED_OUTPUT_TOKENS, whichever is lower.
 */
export function estimateReservationMicroUsd(
  pricing: PenModelPricing,
  promptTokens: number,
  maxOutputTokens?: number,
): number {
  const completionTokens = Math.min(
    maxOutputTokens ?? RESERVED_OUTPUT_TOKENS,
    RESERVED_OUTPUT_TOKENS,
  );
  return computeInferenceCostMicroUsd(pricing, {
    promptTokens,
    completionTokens,
    cachedTokens: 0,
  });
}

/**
 * Estimate the prompt tokens of an OpenAI-compatible `messages` array from
 * its text length, counting each image as a fixed block instead of its
 * base64 payload.
 */
export function estimatePromptTokens(messages: unknown): number {
  if (!Array.isArray(messages)) return 0;
  let chars = 0;
  let images = 0;
  for (const message of messages) {
    if (!message || typeof message !== "object") continue;
    const { content, tool_calls: toolCalls } = message as Record<
      string,
      unknown
    >;
    if (typeof content === "string") {
      chars += content.length;
    } else if (Array.isArray(content)) {
      for (const part of content) {
        if (!part || typeof part !== "object") continue;
        const { type, text } = part as Record<string, unknown>;
        if (type === "image_url") {
          images += 1;
        } else if (typeof text === "string") {
          chars += text.length;
        }
      }
    }
    if (Array.isArray(toolCalls)) {
      for (const call of toolCalls) {
        const args = (call as { function?: { arguments?: unknown } })?.function
          ?.arguments;
        if (typeof args === "string") chars += args.length;
      }
    }
  }
  return (
    estimateBilledTokensFromChars(chars) + images * ESTIMATED_TOKENS_PER_IMAGE
  );
}

/**
 * Scans an OpenAI-compatible SSE completion stream as it passes through the
 * proxy, capturing the final `usage` chunk and counting the streamed output
 * so an aborted stream can still be charged.
 */
export class CompletionStreamScanner {
  usage: InferenceTokenUsage | undefined;
  outputChars = 0;
  private buffer = "";

  feed(text: string): void {
    this.buffer += text;
    let newline = this.buffer.indexOf("\n");
    while (newline !== -1) {
      this.handleLine(this.buffer.slice(0, newline));
      this.buffer = this.buffer.slice(newline + 1);
      newline = this.buffer.indexOf("\n");
    }
  }

  end(): void {
    if (this.buffer.length > 0) {
      this.handleLine(this.buffer);
      this.buffer = "";
    }
  }

  private handleLine(rawLine: string): void {
    const line = rawLine.trimEnd();
    if (!line.startsWith("data:")) return;
    const data = line.slice("data:".length).trim();
    if (!data || data === "[DONE]") return;

    let chunk: unknown;
    try {
      chunk = JSON.parse(data);
    } catch {
      return;
    }
    if (!chunk || typeof chunk !== "object") return;

    const { usage, choices } = chunk as Record<string, unknown>;
    const parsedUsage = parseCompletionUsage(usage);
    if (parsedUsage) this.usage = parsedUsage;

    if (!Array.isArray(choices)) return;
    for (const choice of choices) {
      const delta = (choice as { delta?: Record<string, unknown> })?.delta;
      if (!delta) continue;
      if (typeof delta.content === "string") {
        this.outputChars += delta.content.length;
      }
      if (typeof delta.reasoning_content === "string") {
        this.outputChars += delta.reasoning_content.length;
      }
      if (typeof delta.reasoning === "string") {
        this.outputChars += delta.reasoning.length;
      }
      if (Array.isArray(delta.tool_calls)) {
        for (const call of delta.tool_calls) {
          const args = (call as { function?: { arguments?: unknown } })
            ?.function?.arguments;
          if (typeof args === "string") this.outputChars += args.length;
        }
      }
    }
  }
}
