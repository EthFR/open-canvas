import {
  DEFAULT_EFFORT_LEVELS,
  type PenModelInfo,
  type ThinkingLevelMap,
  toThinkingLevelMap,
} from "@ha/shared";

// Structural subset of pi-coding-agent's ProviderConfig. Declared locally so
// browser hosts (web-editor) can compile this file without pi-coding-agent
// installed; registerProvider accepts it structurally.
export interface PencilProviderModelConfig {
  id: string;
  name: string;
  reasoning: boolean;
  thinkingLevelMap?: ThinkingLevelMap;
  input: ("text" | "image")[];
  cost: {
    input: number;
    output: number;
    cacheRead: number;
    cacheWrite: number;
  };
  contextWindow: number;
  maxTokens: number;
  compat: PencilProviderCompat;
}

export interface PencilProviderCompat {
  supportsDeveloperRole: boolean;
  supportsStore: boolean;
  maxTokensField: "max_tokens" | "max_completion_tokens";
}

export const PENCIL_PROVIDER_COMPAT: PencilProviderCompat = {
  supportsDeveloperRole: false,
  supportsStore: false,
  maxTokensField: "max_tokens",
};

export interface PencilProviderConfig {
  name: string;
  baseUrl: string;
  api: "openai-completions";
  models: PencilProviderModelConfig[];
}

// The pi runtime resolves auth and the stream implementation through its
// provider registry, so the pencil provider must be registered before a
// session can use a model with `provider: "pencil"`. The cost figures only
// drive pi's local usage display; the proxy meters server-side.
export function buildPencilProviderConfig(
  baseUrl: string,
  models: readonly PenModelInfo[],
): PencilProviderConfig {
  return {
    name: "pen.dev Pro",
    baseUrl,
    api: "openai-completions",
    models: models.map((model) => ({
      id: model.id,
      name: model.displayName,
      reasoning: true,
      thinkingLevelMap: toThinkingLevelMap(
        model.effortLevels ?? DEFAULT_EFFORT_LEVELS,
      ),
      input: ["text", "image"],
      cost: {
        input: model.pricing.input,
        output: model.pricing.output,
        cacheRead: model.pricing.cacheRead,
        cacheWrite: 0,
      },
      contextWindow: model.contextWindow,
      maxTokens: model.maxTokens,
      compat: PENCIL_PROVIDER_COMPAT,
    })),
  };
}

// The proxy runs on Vercel, which rejects request bodies over about 4.49 MB
// on the wire with a 413. Every request resends the whole conversation,
// screenshots included, gzipped by `createGzipRequestFetch`.
const PAYLOAD_LIMIT_BYTES = 4_200_000;
// Trimming goes below the limit so the next few requests drop the same
// images and keep the provider's prompt cache.
const PAYLOAD_TRIM_TARGET_BYTES = 3_200_000;
// Gzipped size per base64 character. Base64 carries 6 bits per character, so
// gzip can't shrink it much below this.
const GZIP_IMAGE_RATIO = 0.76;

export const OMITTED_IMAGE_TEXT =
  "[Image omitted to keep the request within the size limit.]";

interface ImagePart {
  message: number;
  part: number;
  chars: number;
}

/**
 * A `fetch` that gzips string request bodies. The proxy decompresses bodies
 * sent with `Content-Encoding: gzip`, so far more context fits under the
 * 4.5 MB request limit.
 */
export function createGzipRequestFetch(
  baseFetch: typeof fetch = globalThis.fetch,
): typeof fetch {
  return async (input, init) => {
    if (typeof init?.body !== "string") {
      return baseFetch(input, init);
    }
    const body = await new Response(
      new Blob([init.body]).stream().pipeThrough(new CompressionStream("gzip")),
    ).arrayBuffer();
    const headers = new Headers(init.headers);
    headers.set("Content-Encoding", "gzip");
    return baseFetch(input, { ...init, body, headers });
  };
}

/**
 * Adds the organization that pays for the request and drops the oldest images
 * when the gzipped body would exceed the proxy's size limit.
 */
export async function preparePencilInferencePayload(
  payload: unknown,
  organizationId: string | undefined,
): Promise<unknown> {
  if (!payload || typeof payload !== "object") {
    return payload;
  }
  const trimmed = await omitOldImages(payload as Record<string, unknown>);
  return organizationId ? { ...trimmed, organizationId } : trimmed;
}

async function omitOldImages(
  payload: Record<string, unknown>,
): Promise<Record<string, unknown>> {
  const { messages } = payload;
  if (!Array.isArray(messages)) {
    return payload;
  }

  const images: ImagePart[] = [];
  let imageChars = 0;
  for (let m = 0; m < messages.length; m++) {
    const content = (messages[m] as { content?: unknown } | undefined)?.content;
    if (!Array.isArray(content)) continue;
    for (let p = 0; p < content.length; p++) {
      const part = content[p] as
        | { type?: unknown; image_url?: { url?: unknown } }
        | undefined;
      if (
        part?.type === "image_url" &&
        typeof part.image_url?.url === "string"
      ) {
        const chars = part.image_url.url.length;
        images.push({ message: m, part: p, chars });
        imageChars += chars;
      }
    }
  }
  if (images.length === 0) {
    return payload;
  }

  const imageBytes = imageChars * GZIP_IMAGE_RATIO;
  const text = textJson(payload, messages, images);

  if (imageBytes + utf8Length(text) <= PAYLOAD_LIMIT_BYTES) {
    return payload;
  }
  let bytes = imageBytes + (await gzipLength(text));
  if (bytes <= PAYLOAD_LIMIT_BYTES) {
    return payload;
  }

  const nextMessages = [...messages];
  for (const image of images) {
    if (bytes <= PAYLOAD_TRIM_TARGET_BYTES) break;
    const message = nextMessages[image.message] as { content: unknown[] };
    const content =
      message === messages[image.message]
        ? [...message.content]
        : message.content;
    content[image.part] = { type: "text", text: OMITTED_IMAGE_TEXT };
    nextMessages[image.message] = { ...message, content };
    bytes -= image.chars * GZIP_IMAGE_RATIO - OMITTED_IMAGE_TEXT.length;
  }

  return { ...payload, messages: nextMessages };
}

/** The payload's JSON without its image URLs. */
function textJson(
  payload: Record<string, unknown>,
  messages: unknown[],
  images: ImagePart[],
): string {
  const withoutImages = [...messages];
  for (const image of images) {
    const message = withoutImages[image.message] as { content: unknown[] };
    const content =
      message === messages[image.message]
        ? [...message.content]
        : message.content;
    content[image.part] = { type: "image_url", image_url: { url: "" } };
    withoutImages[image.message] = { ...message, content };
  }
  return JSON.stringify({ ...payload, messages: withoutImages });
}

function utf8Length(text: string): number {
  let bytes = text.length;
  for (let i = 0; i < text.length; i++) {
    const code = text.charCodeAt(i);
    if (code < 0x80) continue;
    // A surrogate pair is two UTF-16 units and four UTF-8 bytes.
    bytes += code < 0x800 || (code >= 0xd800 && code <= 0xdfff) ? 1 : 2;
  }
  return bytes;
}

async function gzipLength(text: string): Promise<number> {
  const compressed = await new Response(
    new Blob([text]).stream().pipeThrough(new CompressionStream("gzip")),
  ).arrayBuffer();
  return compressed.byteLength;
}
