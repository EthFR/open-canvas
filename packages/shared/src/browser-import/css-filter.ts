export const CSS_COLOR_FILTER_NAMES = new Set([
  "invert",
  "grayscale",
  "brightness",
  "contrast",
  "saturate",
  "sepia",
  "hue-rotate",
  "opacity",
]);

export interface CssFilterFunction {
  name: string;
  args: string;
  raw: string;
}

/** Parse top-level CSS filter functions, including nested argument functions. */
export function parseCssFilterFunctions(
  filter: string | undefined,
): CssFilterFunction[] {
  if (!filter || filter === "none") return [];

  const functions: CssFilterFunction[] = [];
  let i = 0;
  while (i < filter.length) {
    while (i < filter.length && /\s/.test(filter[i]!)) i++;
    if (i >= filter.length) break;

    const nameStart = i;
    while (i < filter.length && /[a-zA-Z0-9_-]/.test(filter[i]!)) i++;
    const name = filter.slice(nameStart, i);
    if (!name || filter[i] !== "(") {
      while (i < filter.length && !/\s/.test(filter[i]!)) i++;
      continue;
    }

    const argsStart = i + 1;
    let depth = 0;
    for (; i < filter.length; i++) {
      if (filter[i] === "(") depth++;
      else if (filter[i] === ")" && --depth === 0) {
        functions.push({
          name,
          args: filter.slice(argsStart, i),
          raw: filter.slice(nameStart, i + 1),
        });
        i++;
        break;
      }
    }
  }
  return functions;
}

export function cssColorFilterFragment(
  filter: string | undefined,
): string | undefined {
  const functions = parseCssFilterFunctions(filter)
    .filter((fn) => CSS_COLOR_FILTER_NAMES.has(fn.name))
    .map((fn) => fn.raw);
  return functions.length > 0 ? functions.join(" ") : undefined;
}
