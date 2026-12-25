// Inputs are computed CSS values. The first URL layer supplies size/position.

export interface Size {
  width: number;
  height: number;
}

export interface Bounds {
  x: number;
  y: number;
  width: number;
  height: number;
}

/**
 * Returns the intrinsic-pixel crop of `intrinsic` that the element paints,
 * or `undefined` when the background isn't a clipped sprite (the whole
 * image fits in the box, or size/position don't clip).
 */
export function cssBackgroundBounds(
  box: Size,
  style: {
    backgroundImage?: string;
    backgroundSize?: string;
    backgroundPosition?: string;
  },
  intrinsic: Size,
): Bounds | undefined {
  if (
    box.width <= 0 ||
    box.height <= 0 ||
    intrinsic.width <= 0 ||
    intrinsic.height <= 0
  ) {
    return undefined;
  }

  const layer = spriteUrlLayer(style);
  let sized = resolveBackgroundSize(intrinsic, box, layer.backgroundSize);
  let pos = resolveBackgroundPosition(sized, box, layer.backgroundPosition);

  // Some engines resolve a one-value `100%` background size against both axes.
  // An offset into a larger atlas implies width-constrained scaling instead.
  if (
    (pos.x < -0.5 || pos.y < -0.5) &&
    sized.width <= box.width + 1 &&
    sized.height <= box.height + 1 &&
    (intrinsic.width > box.width + 1 || intrinsic.height > box.height + 1)
  ) {
    const s = intrinsic.width > 0 ? box.width / intrinsic.width : 1;
    sized = {
      width: box.width,
      height: round(intrinsic.height * s),
    };
    pos = resolveBackgroundPosition(sized, box, layer.backgroundPosition);
  }

  // Image fits entirely inside the box without clipping — not a sprite window.
  // Small no-repeat icons/bullets are placed as positioned decorations by the
  // importer (`buildBackgroundImageDecoration`); full-bleed cases stay fills.
  if (
    sized.width <= box.width + 1 &&
    sized.height <= box.height + 1 &&
    pos.x >= -0.5 &&
    pos.y >= -0.5
  ) {
    return undefined;
  }

  const crop = cropFromSizedPosition(intrinsic, box, sized, pos);
  if (!crop) {
    return undefined;
  }

  // Degenerate: crop is (almost) the whole sheet — keep the full image.
  if (
    crop.x <= 1 &&
    crop.y <= 1 &&
    crop.width >= intrinsic.width - 1 &&
    crop.height >= intrinsic.height - 1
  ) {
    return undefined;
  }

  return crop;
}

function cropFromSizedPosition(
  intrinsic: Size,
  box: Size,
  sized: Size,
  pos: { x: number; y: number },
): Bounds | undefined {
  if (sized.width < 1 || sized.height < 1) {
    return undefined;
  }
  const sx = intrinsic.width / sized.width;
  const sy = intrinsic.height / sized.height;
  const cropX = -pos.x * sx;
  const cropY = -pos.y * sy;
  const cropW = box.width * sx;
  const cropH = box.height * sy;

  const x = Math.max(0, cropX);
  const y = Math.max(0, cropY);
  const right = Math.min(intrinsic.width, cropX + cropW);
  const bottom = Math.min(intrinsic.height, cropY + cropH);
  const width = right - x;
  const height = bottom - y;
  if (width < 1 || height < 1) {
    return undefined;
  }
  return {
    x: round(x),
    y: round(y),
    width: round(width),
    height: round(height),
  };
}

interface BackgroundLayerStyle {
  backgroundSize?: string;
  backgroundPosition?: string;
  backgroundRepeat?: string;
}

/** Pick size/position/repeat for the first URL background layer. */
export function backgroundUrlLayerStyle(
  style: { backgroundImage?: string } & BackgroundLayerStyle,
): BackgroundLayerStyle {
  return spriteUrlLayer(style);
}

function spriteUrlLayer(
  style: { backgroundImage?: string } & BackgroundLayerStyle,
): BackgroundLayerStyle {
  const images = splitCssList(style.backgroundImage ?? "");
  let urlIndex = 0;
  for (let i = 0; i < images.length; i++) {
    if (images[i].includes("url(")) {
      urlIndex = i;
      break;
    }
  }
  const pick = (value: string | undefined, fallback: string) => {
    const layers = splitCssList(value ?? fallback);
    return layers.length > 0 ? layers[urlIndex % layers.length] : fallback;
  };
  return {
    backgroundSize: pick(style.backgroundSize, "auto"),
    backgroundPosition: pick(style.backgroundPosition, "0% 0%"),
    backgroundRepeat: pick(style.backgroundRepeat, "repeat"),
  };
}

function splitCssList(value: string): string[] {
  const raw = value.trim();
  if (!raw) return [];
  const parts: string[] = [];
  let depth = 0;
  let start = 0;
  for (let i = 0; i < raw.length; i++) {
    const ch = raw[i];
    if (ch === "(") depth++;
    else if (ch === ")") depth = Math.max(0, depth - 1);
    else if (ch === "," && depth === 0) {
      parts.push(raw.slice(start, i).trim());
      start = i + 1;
    }
  }
  parts.push(raw.slice(start).trim());
  return parts.filter((p) => p.length > 0);
}

function resolveBackgroundSize(
  intrinsic: Size,
  box: Size,
  backgroundSize: string | undefined,
): Size {
  const raw = (backgroundSize ?? "auto").trim().toLowerCase();
  if (raw === "cover") {
    const s = Math.max(
      box.width / intrinsic.width,
      box.height / intrinsic.height,
    );
    return {
      width: round(intrinsic.width * s),
      height: round(intrinsic.height * s),
    };
  }
  if (raw === "contain") {
    const s = Math.min(
      box.width / intrinsic.width,
      box.height / intrinsic.height,
    );
    return {
      width: round(intrinsic.width * s),
      height: round(intrinsic.height * s),
    };
  }

  const parts = splitCssBackgroundTokens(raw);
  const parseAxis = (
    token: string | undefined,
    boxAxis: number,
    intrinsicAxis: number,
  ): number => {
    if (!token || token === "auto") {
      return intrinsicAxis;
    }
    const resolved = resolveCssPositionToken(token, boxAxis);
    return resolved !== undefined ? round(resolved) : intrinsicAxis;
  };

  if (parts.length === 1) {
    if (parts[0] === "auto") {
      return { width: intrinsic.width, height: intrinsic.height };
    }
    const w = parseAxis(parts[0], box.width, intrinsic.width);
    const s = intrinsic.width > 0 ? w / intrinsic.width : 1;
    return { width: w, height: round(intrinsic.height * s) };
  }

  const wAuto = !parts[0] || parts[0] === "auto";
  const hAuto = !parts[1] || parts[1] === "auto";
  if (wAuto && hAuto) {
    return { width: intrinsic.width, height: intrinsic.height };
  }
  if (!wAuto && hAuto) {
    const w = parseAxis(parts[0], box.width, intrinsic.width);
    const s = intrinsic.width > 0 ? w / intrinsic.width : 1;
    return { width: w, height: round(intrinsic.height * s) };
  }
  if (wAuto && !hAuto) {
    const h = parseAxis(parts[1], box.height, intrinsic.height);
    const s = intrinsic.height > 0 ? h / intrinsic.height : 1;
    return { width: round(intrinsic.width * s), height: h };
  }
  return {
    width: parseAxis(parts[0], box.width, intrinsic.width),
    height: parseAxis(parts[1], box.height, intrinsic.height),
  };
}

function resolveBackgroundPosition(
  size: Size,
  box: Size,
  backgroundPosition: string | undefined,
): { x: number; y: number } {
  // Precondition: computed `background-position` values are always "x% y%"
  // or px pairs — position keywords (left/center/top/...) never appear in
  // them and are not handled here.
  const raw = (backgroundPosition ?? "0% 0%").trim().toLowerCase();
  const parts = splitCssBackgroundTokens(raw);

  const axis = (value: string, boxAxis: number, sizeAxis: number): number =>
    round(resolveCssPositionToken(value, boxAxis - sizeAxis) ?? 0);

  if (parts.length === 1) {
    return {
      x: axis(parts[0], box.width, size.width),
      y: round((box.height - size.height) / 2),
    };
  }
  return {
    x: axis(parts[0], box.width, size.width),
    y: axis(parts[1], box.height, size.height),
  };
}

/** Split a computed background value on spaces outside parentheses. */
export function splitCssBackgroundTokens(value: string): string[] {
  const tokens: string[] = [];
  let depth = 0;
  let current = "";
  for (const char of value.trim()) {
    if (char === "(") depth++;
    if (char === ")") depth--;
    if (depth === 0 && /\s/.test(char)) {
      if (current) tokens.push(current);
      current = "";
    } else {
      current += char;
    }
  }
  if (current) tokens.push(current);
  return tokens;
}

/**
 * Resolve one computed `background-position` token to px. `free` is the box
 * size minus the image size on that axis, which percentages resolve against.
 * Handles the `calc(50% + 2px)` form computed styles keep for mixed units.
 */
export function resolveCssPositionToken(
  token: string,
  free: number,
): number | undefined {
  const calc = token.match(/^calc\((.*)\)$/);
  const body = calc ? calc[1] : token;
  if (/[*/(]/.test(body)) {
    return undefined;
  }
  let total = 0;
  let matched = false;
  for (const term of body.matchAll(/([+-])?\s*(\d*\.?\d+)(px|%)?/g)) {
    const value = Number.parseFloat(term[2]) * (term[1] === "-" ? -1 : 1);
    total += term[3] === "%" ? (value / 100) * free : value;
    matched = true;
  }
  return matched && Number.isFinite(total) ? total : undefined;
}

function round(n: number): number {
  return Math.round(n * 100) / 100;
}
