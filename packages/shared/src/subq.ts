import { type EffortLevel, toThinkingLevelMap } from "./effort.js";
import type { PenModelPricing } from "./inference.js";

export const SUBQ_PROVIDER_ID = "subq";

export const SUBQ_BASE_URL = "https://api.subq.ai/v1";

export const SUBQ_SAVANT = {
  id: "subq-savant-1.4",
  name: "SubQ Savant 1.4",
  pricing: { input: 0.1, output: 0.5, cacheRead: 0.01 } as PenModelPricing,
  contextWindow: 4_000_000,
  // SubQ publishes no output limit; output shares the context window.
  maxTokens: 131_072,
  // Savant always reasons, and only at these levels.
  effortLevels: ["low", "high", "max"] satisfies EffortLevel[],
};

// SubQ isn't in Pi's built-in catalog, so every host registers it from this.
export const SUBQ_PROVIDER = {
  name: "SubQ",
  baseUrl: SUBQ_BASE_URL,
  api: "openai-completions" as const,
  models: [
    {
      id: SUBQ_SAVANT.id,
      name: SUBQ_SAVANT.name,
      reasoning: true,
      input: ["text", "image"] as ("text" | "image")[],
      cost: { ...SUBQ_SAVANT.pricing, cacheWrite: 0 },
      contextWindow: SUBQ_SAVANT.contextWindow,
      maxTokens: SUBQ_SAVANT.maxTokens,
      thinkingLevelMap: toThinkingLevelMap(SUBQ_SAVANT.effortLevels),
      compat: {
        supportsDeveloperRole: false,
        // SubQ stores requests unless `store: false` is sent.
        supportsStore: true,
        supportsReasoningEffort: true,
        // `stream_options` isn't a documented request field.
        supportsUsageInStreaming: false,
        supportsStrictMode: true,
        maxTokensField: "max_tokens" as const,
        thinkingFormat: "openai" as const,
      },
    },
  ],
};
