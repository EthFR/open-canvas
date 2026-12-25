import {
  IMAGE_GENERATOR_PROVIDER_INPUTS,
  MAX_ICON_SET_SIZE,
  normalizeImageGeneratorProvider,
  SVG_GENERATOR_PROVIDERS,
} from "@ha/shared";
import { z } from "zod";

export const imageGenerationResponseSchema = z.object({
  success: z.boolean(),
  image: z.string().optional(),
  error: z.string().optional(),
  content_violation: z.boolean().optional(),
  request_id: z.string().optional(),
  version: z.string().optional(),
  credits_used: z.number().optional(),
  credits_remaining: z.number().optional(),
});

export const imageGeneratorGenerateBodySchema = z.object({
  prompt: z.string().min(1),
  imageGeneratorProvider: z
    .enum(IMAGE_GENERATOR_PROVIDER_INPUTS)
    .transform(normalizeImageGeneratorProvider)
    .optional(),
});

export const svgGeneratorGenerateBodySchema = z.discriminatedUnion("type", [
  z.object({
    // Callers from before icon sets send no `type`.
    type: z.literal("single-image").default("single-image"),
    prompt: z.string().min(1),
    svgGeneratorProvider: z.enum(SVG_GENERATOR_PROVIDERS).optional(),
  }),
  z.object({
    type: z.literal("icon-set"),
    style: z.string().min(1),
    subjects: z.array(z.string().min(1)).min(1).max(MAX_ICON_SET_SIZE),
  }),
]);

/** POST /generate-image — raster image generation via upstream providers. */
export const imageGeneratorGenerateApi = {
  method: "POST" as const,
  path: "/generate-image",
  bodySchema: imageGeneratorGenerateBodySchema,
  responseSchema: imageGenerationResponseSchema,
} as const;

/** POST /generate-svg — SVG generation streamed as SSE. */
export const svgGeneratorGenerateApi = {
  method: "POST" as const,
  path: "/generate-svg",
  bodySchema: svgGeneratorGenerateBodySchema,
  headers: {
    Accept: "text/event-stream",
  },
} as const;

export const stockImageAttributionSchema = z.object({
  name: z.string(),
  username: z.string(),
  link: z.string(),
  service: z.string(),
});

export const stockImageSchema = z.object({
  id: z.string(),
  url: z.string(),
  thumb_url: z.string(),
  width: z.number(),
  height: z.number(),
  description: z.string().nullable(),
  attribution: stockImageAttributionSchema,
});

export const getStockImageBodySchema = z.object({
  prompt: z.string().min(1),
});

export const getStockImageResponseSchema = z.object({
  success: z.boolean(),
  image: stockImageSchema.optional(),
  error: z.string().optional(),
});

/** POST /get-stock-image — Unsplash stock image lookup. */
export const getStockImageApi = {
  method: "POST" as const,
  path: "/get-stock-image",
  bodySchema: getStockImageBodySchema,
  responseSchema: getStockImageResponseSchema,
} as const;
