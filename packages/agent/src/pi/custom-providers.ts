import * as fs from "node:fs/promises";
import * as os from "node:os";
import * as path from "node:path";
import type { OpenAICompletionsCompat } from "@earendil-works/pi-ai";
import type {
  ProviderConfig,
  ProviderModelConfig,
} from "@earendil-works/pi-coding-agent";
import {
  type CustomProviderApiType,
  type CustomProviderConfig,
  type CustomProviderInput,
  DEFAULT_CUSTOM_PROVIDER_CONTEXT_WINDOW,
  supportedPiProviders,
} from "@ha/shared";

export const PEN_MODELS_JSON_PATH = path.join(
  os.homedir(),
  ".pencil",
  "models.json",
);

type ChatModelConfig = Extract<ProviderModelConfig, { type?: "chat" }>;

type ModelsJson = {
  providers: Record<
    string,
    Omit<ProviderConfig, "models"> & {
      compat?: OpenAICompletionsCompat;
      models?: ChatModelConfig[];
    }
  >;
  [key: string]: unknown;
};

async function readModelsJson(): Promise<ModelsJson> {
  let raw: string;
  try {
    raw = await fs.readFile(PEN_MODELS_JSON_PATH, "utf8");
  } catch {
    return { providers: {} };
  }

  try {
    const parsed = JSON.parse(raw) as ProviderConfig;

    if (parsed === null || (parsed as ModelsJson).providers === null) {
      throw new Error("missing providers object");
    }

    return parsed as ModelsJson;
  } catch (error) {
    throw new Error(
      `Cannot update ${PEN_MODELS_JSON_PATH}: ${
        error instanceof Error ? error.message : String(error)
      }`,
    );
  }
}

async function writeModelsJson(config: ModelsJson): Promise<void> {
  await fs.mkdir(path.dirname(PEN_MODELS_JSON_PATH), { recursive: true });
  await fs.writeFile(
    PEN_MODELS_JSON_PATH,
    JSON.stringify(config, null, 2),
    "utf8",
  );
}

function toCustomProviderConfig(
  id: string,
  provider: ModelsJson["providers"][string],
): CustomProviderConfig | undefined {
  const model = provider.models?.[0];
  if (!provider.baseUrl || !provider.api || !model?.id || !provider.models) {
    return undefined;
  }

  return {
    id,
    name: provider.name ?? id,
    baseUrl: provider.baseUrl,
    api: provider.api as CustomProviderApiType,
    models: provider.models.map((model) => ({
      modelId: model.id,
      contextWindow: model.contextWindow,
      maxTokens: model.maxTokens,
    })),
    compat:
      provider.api === "openai-completions"
        ? { ...provider.compat, ...model.compat }
        : undefined,
  };
}

export async function loadCustomProviders(): Promise<CustomProviderConfig[]> {
  const config = await readModelsJson();
  return Object.entries(config.providers)
    .map(([id, provider]) => toCustomProviderConfig(id, provider))
    .filter((provider): provider is CustomProviderConfig => Boolean(provider));
}

function slugify(name: string): string {
  return name
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .slice(0, 32);
}

function generateCustomProviderId(name: string, config: ModelsJson): string {
  const reserved = new Set<string>([
    "anthropic",
    "openai-codex",
    ...supportedPiProviders,
    ...Object.keys(config.providers),
  ]);

  const base = slugify(name) || "custom";
  let id = base;
  let suffix = 2;
  while (reserved.has(id)) {
    id = `${base}-${suffix++}`;
  }
  return id;
}

export async function upsertCustomProvider(
  input: CustomProviderInput,
): Promise<CustomProviderConfig> {
  if (!input.models.length) {
    throw new Error("Add at least one model.");
  }
  const modelIds = new Set<string>();
  for (const model of input.models) {
    const modelId = model.modelId.trim();

    if (!modelId) {
      throw new Error("Model ID is required.");
    }

    if (modelIds.has(modelId)) {
      throw new Error(`Duplicate model ID: ${modelId}`);
    }

    modelIds.add(modelId);

    for (const [label, value] of [
      ["Context window", model.contextWindow],
      ["Max tokens", model.maxTokens],
    ] as const) {
      if (value !== undefined && (!Number.isInteger(value) || value <= 0)) {
        throw new Error(`${label} must be a positive integer.`);
      }
    }
  }
  const config = await readModelsJson();
  const existing = input.id ? config.providers[input.id] : undefined;

  if (input.id && !existing) {
    throw new Error(`Custom provider not found: ${input.id}`);
  }

  const id = input.id ?? generateCustomProviderId(input.name, config);

  config.providers[id] = {
    ...existing,
    name: input.name.trim(),
    baseUrl: input.baseUrl.trim(),
    api: input.api,
    compat:
      input.api === "openai-completions" && input.compat !== undefined
        ? undefined
        : existing?.compat,
    models: input.models.map((model) => {
      const modelId = model.modelId.trim();
      const existingModel = existing?.models?.find(
        (entry) => entry.id === modelId,
      );
      const contextWindow =
        model.contextWindow ?? DEFAULT_CUSTOM_PROVIDER_CONTEXT_WINDOW;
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
          cacheWrite: 0,
        },
        contextWindow,
        maxTokens: model.maxTokens ?? existingModel?.maxTokens ?? contextWindow,
        compat:
          input.api === "openai-completions"
            ? (input.compat ?? existingModel?.compat)
            : existingModel?.compat,
      };
    }),
  };

  await writeModelsJson(config);

  return toCustomProviderConfig(id, config.providers[id])!;
}

export async function removeCustomProvider(id: string): Promise<void> {
  const config = await readModelsJson();
  if (!(id in config.providers)) {
    return;
  }
  delete config.providers[id];
  await writeModelsJson(config);
}
