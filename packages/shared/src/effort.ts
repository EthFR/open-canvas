export const EFFORT_LEVELS = [
  "off",
  "minimal",
  "low",
  "medium",
  "high",
  "xhigh",
  "max",
] as const;

export type EffortLevel = (typeof EFFORT_LEVELS)[number];
export type EffortByModel = { [modelId: string]: EffortLevel | undefined };

/**
 * Pi's map from its thinking levels to what a model takes. A string is sent
 * as the level, `null` marks the level as unsupported.
 */
export type ThinkingLevelMap = { [level in EffortLevel]?: string | null };

export interface ModelEffortSupport {
  /** The effort levels the model accepts, weakest first. */
  effortLevels?: readonly EffortLevel[];
  defaultEffort?: EffortLevel;
}

const FALLBACK_EFFORT: EffortLevel = "medium";

export function isEffortLevel(value: unknown): value is EffortLevel {
  return (EFFORT_LEVELS as readonly unknown[]).includes(value);
}

/** What a reasoning model offers when its provider says nothing more. */
export const DEFAULT_EFFORT_LEVELS: readonly EffortLevel[] = [
  "off",
  "minimal",
  "low",
  "medium",
  "high",
];

/** Tells Pi exactly which levels a model accepts. */
export function toThinkingLevelMap(
  levels: readonly EffortLevel[],
): ThinkingLevelMap {
  const map: ThinkingLevelMap = {};
  for (const level of EFFORT_LEVELS) {
    map[level] = levels.includes(level) ? level : null;
  }
  return map;
}

/** The supported level closest to `level`, preferring more effort. */
export function clampEffortLevel(
  levels: readonly EffortLevel[],
  level: EffortLevel,
): EffortLevel | undefined {
  if (levels.includes(level)) return level;
  const index = EFFORT_LEVELS.indexOf(level);
  return (
    EFFORT_LEVELS.slice(index + 1).find((other) => levels.includes(other)) ??
    EFFORT_LEVELS.slice(0, index)
      .reverse()
      .find((other) => levels.includes(other))
  );
}

export function hasEffortChoice(model: ModelEffortSupport | undefined) {
  return (model?.effortLevels?.length ?? 0) > 1;
}

/**
 * The effort a run on the model uses: the user's choice when the model
 * accepts it, otherwise the model's default. Undefined when the model has no
 * effort setting.
 */
export function resolveModelEffort(
  model: ModelEffortSupport | undefined,
  preferred: EffortLevel | undefined,
): EffortLevel | undefined {
  const levels = model?.effortLevels;
  if (!levels || levels.length === 0) return undefined;
  if (preferred && levels.includes(preferred)) return preferred;
  return clampEffortLevel(levels, model.defaultEffort ?? FALLBACK_EFFORT);
}
