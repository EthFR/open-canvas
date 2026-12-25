import type { Bounds } from "./css-background-sprite.js";

/**
 * Extract the nested SVG tile that best overlaps a sprite crop.
 * Returns `undefined` for flat atlases so callers can raster-crop them.
 */
export function cropSvgSpriteMarkup(
  markup: string,
  crop: Bounds,
): string | undefined {
  if (crop.width < 1 || crop.height < 1) return undefined;

  const tiles = listNestedSvgTiles(markup);
  if (tiles.length === 0) return undefined;

  let best: { tile: NestedSvgTile; area: number } | undefined;
  for (const tile of tiles) {
    const area = intersectionArea(tile, crop);
    if (area <= 0) continue;
    if (!best || area > best.area) best = { tile, area };
  }
  if (!best) return undefined;

  const cropArea = crop.width * crop.height;
  if (
    best.area < cropArea * 0.5 &&
    best.area < best.tile.w * best.tile.h * 0.5
  ) {
    return undefined;
  }

  return standaloneNestedSvg(best.tile.markup);
}

interface NestedSvgTile {
  x: number;
  y: number;
  w: number;
  h: number;
  markup: string;
}

function intersectionArea(
  tile: { x: number; y: number; w: number; h: number },
  crop: Bounds,
): number {
  const left = Math.max(tile.x, crop.x);
  const top = Math.max(tile.y, crop.y);
  const right = Math.min(tile.x + tile.w, crop.x + crop.width);
  const bottom = Math.min(tile.y + tile.h, crop.y + crop.height);
  return Math.max(0, right - left) * Math.max(0, bottom - top);
}

function listNestedSvgTiles(markup: string): NestedSvgTile[] {
  const rootOpen = markup.match(/<svg\b[^>]*>/i);
  if (!rootOpen || rootOpen.index == null) return [];

  const bodyStart = rootOpen.index + rootOpen[0].length;
  const rootClose = markup.lastIndexOf("</svg>");
  if (rootClose <= bodyStart) return [];

  const body = markup.slice(bodyStart, rootClose);
  const tiles: NestedSvgTile[] = [];
  let i = 0;
  while (i < body.length) {
    const openRel = body.slice(i).search(/<svg\b/i);
    if (openRel < 0) break;
    const openStart = i + openRel;
    const openEnd = body.indexOf(">", openStart);
    if (openEnd < 0) break;
    const openTag = body.slice(openStart, openEnd + 1);
    const closeEnd = findMatchingSvgClose(body, openEnd + 1);
    if (closeEnd < 0) break;
    const tileMarkup = body.slice(openStart, closeEnd);
    const attrs = parseSvgOpenAttrs(openTag);
    const w = attrs.width;
    const h = attrs.height;
    if (w != null && h != null && w > 0 && h > 0) {
      tiles.push({
        x: attrs.x ?? 0,
        y: attrs.y ?? 0,
        w,
        h,
        markup: tileMarkup,
      });
    }
    i = closeEnd;
  }
  return tiles;
}

function findMatchingSvgClose(body: string, from: number): number {
  let depth = 1;
  let i = from;
  while (i < body.length && depth > 0) {
    const nextOpen = body.slice(i).search(/<svg\b/i);
    const nextClose = body.slice(i).search(/<\/svg>/i);
    if (nextClose < 0) return -1;
    if (nextOpen >= 0 && nextOpen < nextClose) {
      depth++;
      i += nextOpen + 4;
      continue;
    }
    depth--;
    i += nextClose + 6;
    if (depth === 0) return i;
  }
  return -1;
}

function parseSvgOpenAttrs(openTag: string): {
  x?: number;
  y?: number;
  width?: number;
  height?: number;
} {
  const num = (name: string): number | undefined => {
    const m = openTag.match(
      new RegExp(`\\b${name}\\s*=\\s*["']([^"']+)["']`, "i"),
    );
    if (!m) return undefined;
    const n = Number.parseFloat(m[1]);
    return Number.isFinite(n) ? n : undefined;
  };
  return {
    x: num("x"),
    y: num("y"),
    width: num("width"),
    height: num("height"),
  };
}

function standaloneNestedSvg(tileMarkup: string): string {
  let out = tileMarkup.trim();
  out = out.replace(/\s\bx\s*=\s*["'][^"']*["']/i, "");
  out = out.replace(/\s\by\s*=\s*["'][^"']*["']/i, "");
  out = out.replace(/\bxlink:href\s*=/gi, "href=");
  out = out.replace(/\sxmlns:xlink\s*=\s*["'][^"']*["']/i, "");
  if (!/\sxmlns\s*=/i.test(out)) {
    out = out.replace(/<svg\b/i, '<svg xmlns="http://www.w3.org/2000/svg"');
  }
  if (!out.startsWith("<?xml")) {
    out = `<?xml version="1.0" encoding="UTF-8"?>${out}`;
  }
  return out;
}

/** Intrinsic size from the root `<svg>` width/height or viewBox. */
export function svgRootIntrinsicSize(
  markup: string,
): { width: number; height: number } | undefined {
  const open = markup.match(/<svg\b[^>]*>/i)?.[0];
  if (!open) return undefined;
  const attrs = parseSvgOpenAttrs(open);
  if (
    attrs.width != null &&
    attrs.height != null &&
    attrs.width > 0 &&
    attrs.height > 0
  ) {
    return { width: attrs.width, height: attrs.height };
  }
  const vb = open.match(/\bviewBox\s*=\s*["']([^"']+)["']/i)?.[1];
  if (!vb) return undefined;
  const parts = vb
    .trim()
    .split(/[\s,]+/)
    .map(Number.parseFloat);
  if (
    parts.length >= 4 &&
    Number.isFinite(parts[2]) &&
    Number.isFinite(parts[3]) &&
    parts[2] > 0 &&
    parts[3] > 0
  ) {
    return { width: parts[2], height: parts[3] };
  }
  return undefined;
}

const SVG_IMAGE_HREF =
  /(<image\b[^>]*?\s(?:xlink:)?href\s*=\s*)(["'])(.*?)\2/gi;

/**
 * Rewrite the `href` of every `<image>` in SVG markup. `resolve` gets the
 * decoded URL and returns its replacement, or undefined to keep it.
 */
export function rewriteSvgImageHrefs(
  markup: string,
  resolve: (url: string) => string | undefined,
): string {
  return markup.replace(
    SVG_IMAGE_HREF,
    (match, head: string, quote: string, raw: string) => {
      const resolved = resolve(raw.replace(/&amp;/g, "&"));
      return resolved === undefined
        ? match
        : `${head}${quote}${resolved.replace(/&/g, "&amp;")}${quote}`;
    },
  );
}

/** The decoded `href` of every `<image>` in SVG markup. */
export function svgImageHrefs(markup: string): string[] {
  const urls: string[] = [];
  rewriteSvgImageHrefs(markup, (url) => {
    urls.push(url);
    return undefined;
  });
  return urls;
}
