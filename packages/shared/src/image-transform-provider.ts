export const IMAGE_TRANSFORM_PROVIDERS = ["recraft"] as const;

export type ImageTransformProvider = (typeof IMAGE_TRANSFORM_PROVIDERS)[number];

export const DEFAULT_IMAGE_TRANSFORM_PROVIDER: ImageTransformProvider =
  "recraft";

export const IMAGE_GENERATION_TYPES = ["ai", "svg", "stock"] as const;

export type ImageGenerationTypes = (typeof IMAGE_GENERATION_TYPES)[number];

export const UNPROMPTED_IMAGE_TRANSFORM_OPERATIONS = [
  "remove-background",
  "vectorize-image",
] as const;

export type UnpromptedImageTransformOperations =
  (typeof UNPROMPTED_IMAGE_TRANSFORM_OPERATIONS)[number];

export const PROMPTED_IMAGE_TRANSFORM_OPERATIONS = [
  "replace-background",
] as const;

export type PromptedImageTransformOperations =
  (typeof PROMPTED_IMAGE_TRANSFORM_OPERATIONS)[number];

export const IMAGE_TRANSFORM_OPERATIONS = [
  ...UNPROMPTED_IMAGE_TRANSFORM_OPERATIONS,
  ...PROMPTED_IMAGE_TRANSFORM_OPERATIONS,
] as const;

export type ImageTransformOperations =
  (typeof IMAGE_TRANSFORM_OPERATIONS)[number];

export const IMAGE_TRANSFORM_ALLOWED_MIME_TYPES = [
  "image/jpeg",
  "image/png",
  "image/webp",
] as const;

export type ImageTransformAllowedMimeTypes =
  (typeof IMAGE_TRANSFORM_ALLOWED_MIME_TYPES)[number];

export interface ImageTransformLimits {
  maxByteSize: number;
  minDimension: number;
  maxDimension: number;
  allowedMimeTypes: readonly ImageTransformAllowedMimeTypes[];
}

export const IMAGE_TRANSFORM_LIMITS: Record<
  ImageTransformProvider,
  Record<ImageTransformOperations, ImageTransformLimits>
> = {
  recraft: {
    "remove-background": {
      maxByteSize: 16_000_000,
      minDimension: 256,
      maxDimension: 4096,
      allowedMimeTypes: IMAGE_TRANSFORM_ALLOWED_MIME_TYPES,
    },
    "vectorize-image": {
      maxByteSize: 16_000_000,
      minDimension: 256,
      maxDimension: 4096,
      allowedMimeTypes: IMAGE_TRANSFORM_ALLOWED_MIME_TYPES,
    },
    "replace-background": {
      maxByteSize: 16_000_000,
      minDimension: 256,
      maxDimension: 4096,
      allowedMimeTypes: IMAGE_TRANSFORM_ALLOWED_MIME_TYPES,
    },
  },
};

export function getImageTransformLimits(
  provider: ImageTransformProvider,
  operation: ImageTransformOperations,
): ImageTransformLimits {
  return IMAGE_TRANSFORM_LIMITS[provider][operation];
}

export function isImageWithinTransformByteSizeLimit(
  provider: ImageTransformProvider,
  operation: ImageTransformOperations,
  byteSize: number,
): boolean {
  return byteSize <= getImageTransformLimits(provider, operation).maxByteSize;
}

export function isImageWithinTransformDimensionLimits(
  provider: ImageTransformProvider,
  operation: ImageTransformOperations,
  { width, height }: { width: number; height: number },
): boolean {
  const { minDimension, maxDimension } = getImageTransformLimits(
    provider,
    operation,
  );

  return (
    width <= maxDimension &&
    height <= maxDimension &&
    width >= minDimension &&
    height >= minDimension
  );
}
