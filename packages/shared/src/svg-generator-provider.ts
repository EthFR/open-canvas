export const SVG_GENERATOR_PROVIDERS = [
  "pen",
  "pen_pro",
  "quiver",
  "quiver_telos",
  "recraft",
] as const;

export type SvgGeneratorProvider = (typeof SVG_GENERATOR_PROVIDERS)[number];

export const DEFAULT_SVG_GENERATOR_PROVIDER: SvgGeneratorProvider = "pen";

export function defaultSvgGeneratorProvider(
  premiumModelsEnabled: boolean,
): SvgGeneratorProvider {
  return premiumModelsEnabled ? "pen_pro" : DEFAULT_SVG_GENERATOR_PROVIDER;
}

export const FREE_SVG_GENERATOR_PROVIDERS: Array<SvgGeneratorProvider> = [
  "pen",
];

export function isSvgGeneratorProvider(
  value: string,
): value is SvgGeneratorProvider {
  return (SVG_GENERATOR_PROVIDERS as ReadonlyArray<string>).includes(value);
}

export function isPremiumSvgGeneratorProvider(
  provider: SvgGeneratorProvider,
): boolean {
  return !FREE_SVG_GENERATOR_PROVIDERS.includes(provider);
}

// The most icons Quiver makes in one set.
export const MAX_ICON_SET_SIZE = 9;

// A "single-image" is one SVG. An "icon-set" is one icon per subject, all in
// one style, from Quiver's icon model.
export type SvgGenerationRequest =
  | {
      type: "single-image";
      prompt: string;
      svgGeneratorProvider?: SvgGeneratorProvider;
    }
  | { type: "icon-set"; style: string; subjects: readonly string[] };

// In an icon set, `index` is the position of the icon's subject in the
// request. A single SVG has none.
export type SvgGenerationStreamEvent =
  | { type: "draft"; svg: string; index?: number }
  | { type: "content"; svg: string; index?: number }
  | { type: "error"; message: string };
