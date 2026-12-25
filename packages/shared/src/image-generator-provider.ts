export const IMAGE_GENERATOR_PROVIDERS = [
  "nano_banana",
  "nano_banana_lite",
  "nano_banana_3",
  "openai_gpt_image_2_6_flare",
  "openai_gpt_image_2_6_sunburst",
] as const;

export type ImageGeneratorProvider = (typeof IMAGE_GENERATOR_PROVIDERS)[number];

export const DEFAULT_IMAGE_GENERATOR_PROVIDER: ImageGeneratorProvider =
  "nano_banana_lite";

export const DEFAULT_PREMIUM_IMAGE_GENERATOR_PROVIDER: ImageGeneratorProvider =
  "nano_banana_3";

export const FREE_IMAGE_GENERATOR_PROVIDERS: Array<ImageGeneratorProvider> = [
  "nano_banana_lite",
];

export function isPremiumImageGeneratorProvider(
  provider: ImageGeneratorProvider,
): boolean {
  return !FREE_IMAGE_GENERATOR_PROVIDERS.includes(provider);
}

// Older clients and stored configs still send removed providers.
export const IMAGE_GENERATOR_PROVIDER_INPUTS = [
  ...IMAGE_GENERATOR_PROVIDERS,
  "openai",
  "openai_gpt_image_2",
  "openai_gpt_image_flare",
  "openai_gpt_image_sunburst",
] as const;

export function normalizeImageGeneratorProvider(
  provider: (typeof IMAGE_GENERATOR_PROVIDER_INPUTS)[number],
): ImageGeneratorProvider {
  switch (provider) {
    case "openai":
    case "openai_gpt_image_2":
    case "openai_gpt_image_sunburst":
      return "openai_gpt_image_2_6_sunburst";
    case "openai_gpt_image_flare":
      return "openai_gpt_image_2_6_flare";
    default:
      return provider;
  }
}
