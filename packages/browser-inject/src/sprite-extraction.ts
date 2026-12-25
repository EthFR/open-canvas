import {
  type Bounds,
  backgroundUrlLayerStyle,
  CSS_COLOR_FILTER_NAMES,
  cropSvgSpriteMarkup,
  cssBackgroundBounds,
  type DomSnapshotNode,
  parseCssFilterFunctions,
  type Size,
  svgRootIntrinsicSize,
} from "@ha/shared";
import type { BrowserImportImageReference } from "./remote-assets.js";

/** An atlas image the host decoded once and keeps alive to cut tiles from. */
export interface BrowserImageRasterizer {
  /** Decoded pixel size. */
  intrinsic: Size;
  /** Cut one PNG tile; `crop` is in decoded pixels. */
  rasterizeTile(
    crop: Bounds,
    filter?: string,
  ): Promise<ArrayBufferLike | undefined>;
  /** Release the held image. */
  destroy(): void;
}

/** A cut tile for the host to persist alongside its regular image assets. */
export interface SpriteTile {
  bytes: ArrayBufferLike;
  key: string;
}

/**
 * Host-provided atlas opener (desktop holds an `<img>` in the page renderer,
 * the extension an ImageBitmap in the worker or an `<img>` in the offscreen
 * document). The atlas bytes cross into the decoding context once; each tile
 * render ships only a crop and filter. Extraction destroys what it opens.
 */
export type BrowserImageRasterizerFactory = (
  bytes: ArrayBufferLike,
  mime: string,
) => Promise<BrowserImageRasterizer | undefined>;

function hasSvgTableInvert(filter: string | undefined): boolean {
  return !!(
    filter &&
    /tableValues\s*=\s*(['"])1(?:\s+|,)0\1/i.test(filter) &&
    /feFunc[RGB]/i.test(filter)
  );
}

function bakedColorFilterFragment(filter: string | undefined): string {
  const functions = parseCssFilterFunctions(filter)
    .filter((fn) => CSS_COLOR_FILTER_NAMES.has(fn.name))
    .map((fn) => fn.raw);
  if (functions.length > 0) {
    return functions.join(" ");
  }
  return hasSvgTableInvert(filter) ? "invert(100%)" : "";
}

function stripCssColorFilters(filter: string | undefined): string {
  const parts = parseCssFilterFunctions(filter)
    .filter(
      (fn) =>
        !CSS_COLOR_FILTER_NAMES.has(fn.name) &&
        !(fn.name === "url" && hasSvgTableInvert(fn.raw)),
    )
    .map((fn) => fn.raw);
  return parts.length > 0 ? parts.join(" ") : "none";
}

/**
 * CSS box size in the page's authored space. Rects are measured after
 * `transform: scale(...)` while `background-size`/`background-position` stay
 * authored, so a sprite window resolved against the raw rect picks the wrong
 * tile. Runs before the import rescales styles into the measured space.
 */
function authoredBoxSize(node: DomSnapshotNode): Size {
  const scale = node.styleScale && node.styleScale > 0 ? node.styleScale : 1;
  return { width: node.rect.w / scale, height: node.rect.h / scale };
}

function applySvgSpriteTile(
  node: DomSnapshotNode,
  tileMarkup: string,
  rasterFallbackKey?: string,
): void {
  node.svgSource = tileMarkup;
  if (rasterFallbackKey) {
    // Used when convertSvg fails (complex gradients, etc.) — classify tries
    // svg first, then falls through to imageSrc.
    node.imageSrc = rasterFallbackKey;
  }
  if (node.style) {
    node.style.backgroundImage = "none";
  }
  // Drop label text only when pixels (or a guaranteed raster fallback) already
  // draw the glyph. Without raster, keep text so a failed convertSvg still
  // leaves something visible instead of an empty frame.
  if (rasterFallbackKey && !node.children?.length && node.isTextLeaf) {
    delete node.text;
    delete node.isTextLeaf;
  }
}

function applyRasterSpriteTile(node: DomSnapshotNode, key: string): void {
  if (!node.children?.length) {
    node.imageSrc = key;
    delete node.svgSource;
    if (node.style) {
      node.style.backgroundImage = "none";
    }
    if (node.isTextLeaf) {
      delete node.text;
      delete node.isTextLeaf;
    }
  } else if (node.style) {
    node.style.backgroundImage = `url("${key}")`;
    node.style.backgroundSize = "100% 100%";
    node.style.backgroundPosition = "0% 0%";
    node.style.backgroundRepeat = "no-repeat";
    delete node.svgSource;
  }
}

interface SpriteGroup {
  crop: Bounds;
  nodes: DomSnapshotNode[];
}

function groupBounds(nodes: DomSnapshotNode[], intrinsic: Size): SpriteGroup[] {
  const byCropKey = new Map<string, SpriteGroup>();
  for (const node of nodes) {
    const crop = cssBackgroundBounds(
      authoredBoxSize(node),
      node.style ?? {},
      intrinsic,
    );
    if (!crop) {
      continue;
    }
    const key = `${crop.x},${crop.y},${crop.width},${crop.height}`;
    const group = byCropKey.get(key);
    if (group) {
      group.nodes.push(node);
    } else {
      byCropKey.set(key, { crop, nodes: [node] });
    }
  }
  return [...byCropKey.values()];
}

// Per-node color filters may differ; tiles are baked per filter fragment.
function groupByFilter(
  nodes: DomSnapshotNode[],
): Map<string, DomSnapshotNode[]> {
  const byFilter = new Map<string, DomSnapshotNode[]>();
  for (const node of nodes) {
    const fragment = bakedColorFilterFragment(node.style?.filter) || "";
    const group = byFilter.get(fragment);
    if (group) {
      group.push(node);
    } else {
      byFilter.set(fragment, [node]);
    }
  }
  return byFilter;
}

// The renderer may decode SVG at a different pixel size than the markup's
// declared intrinsic size — scale planned crops into decoded pixels.
function scaleCrop(crop: Bounds, from: Size, to: Size): Bounds {
  const scaleX = from.width > 0 ? to.width / from.width : 1;
  const scaleY = from.height > 0 ? to.height / from.height : 1;
  return {
    x: crop.x * scaleX,
    y: crop.y * scaleY,
    width: crop.width * scaleX,
    height: crop.height * scaleY,
  };
}

const SVG_MIME = "image/svg+xml";

/**
 * Inline an SVG asset into the snapshot: sprite-windowed background nodes get
 * cropped vector tiles with baked raster fallbacks, content images and the
 * remaining childless backgrounds get the whole (or per-node cropped) markup.
 * Returns the raster tiles to persist; the SVG itself never ships as a file.
 *
 * Callers must expand `<use>` references in `bytes` first (the host's
 * `expandSvgUses` pass): cropping severs the atlas `<defs>` that same-document
 * uses point at, and rasterization cannot load external sheets.
 */
export async function extractSvgSprites(
  reference: BrowserImportImageReference,
  bytes: ArrayBufferLike,
  createRasterizer: BrowserImageRasterizerFactory,
  allocateTileKey: () => string,
): Promise<SpriteTile[]> {
  const markup = new TextDecoder().decode(bytes);
  const tiles: SpriteTile[] = [];
  const spriteNodes = new Set<DomSnapshotNode>();

  const candidates = [...reference.backgroundNodes].filter(
    (node) => !node.imageSrc && (!node.svgSource || node.svgSource === markup),
  );

  let rasterizer: BrowserImageRasterizer | undefined;
  let rasterizerCreated = false;
  const ensureRasterizer = async () => {
    if (!rasterizerCreated) {
      rasterizerCreated = true;
      rasterizer = await createRasterizer(bytes, SVG_MIME);
    }
    return rasterizer;
  };

  try {
    let intrinsic: Size | undefined;
    if (candidates.length > 0) {
      intrinsic =
        svgRootIntrinsicSize(markup) ?? (await ensureRasterizer())?.intrinsic;
    }

    if (intrinsic) {
      for (const group of groupBounds(candidates, intrinsic)) {
        const tileMarkup = cropSvgSpriteMarkup(markup, group.crop);
        for (const [fragment, nodes] of groupByFilter(group.nodes)) {
          const opened = await ensureRasterizer();
          const tileBytes = opened
            ? await opened.rasterizeTile(
                scaleCrop(group.crop, intrinsic, opened.intrinsic),
                fragment || undefined,
              )
            : undefined;
          let rasterKey: string | undefined;
          if (tileBytes) {
            rasterKey = allocateTileKey();
            tiles.push({ bytes: tileBytes, key: rasterKey });
          }
          for (const node of nodes) {
            if (fragment) {
              if (rasterKey) {
                // The color filter is in the pixels; don't also vectorize
                // (would stay unfiltered) or leave the filter on the node.
                applyRasterSpriteTile(node, rasterKey);
                if (node.style) {
                  node.style.filter = stripCssColorFilters(node.style.filter);
                }
                spriteNodes.add(node);
              } else if (tileMarkup) {
                // Can't bake the filter — still try vector without it.
                applySvgSpriteTile(node, tileMarkup);
                spriteNodes.add(node);
              }
            } else if (tileMarkup) {
              applySvgSpriteTile(node, tileMarkup, rasterKey);
              spriteNodes.add(node);
            } else if (rasterKey) {
              applyRasterSpriteTile(node, rasterKey);
              spriteNodes.add(node);
            }
          }
        }
      }
    }

    for (const node of reference.imageNodes) {
      node.svgSource = markup;
    }
    for (const node of reference.backgroundNodes) {
      if (spriteNodes.has(node) || node.imageSrc || node.children?.length) {
        continue;
      }
      if (intrinsic) {
        const crop = cssBackgroundBounds(
          authoredBoxSize(node),
          node.style ?? {},
          intrinsic,
        );
        const tile = crop ? cropSvgSpriteMarkup(markup, crop) : undefined;
        if (tile) {
          applySvgSpriteTile(node, tile);
          continue;
        }
      }
      node.svgSource = markup;
    }
  } finally {
    rasterizer?.destroy();
  }

  return tiles;
}

export interface ExtractedRasterSprites {
  needsFullAsset: boolean;
  tiles: SpriteTile[];
}

/**
 * Cut per-node tiles out of a raster sprite atlas (baking color filters into
 * the pixels) and rewrite the nodes to reference them. The full asset only
 * needs shipping when a content image or an uncropped background still uses
 * it.
 */
export async function extractRasterSprites(
  reference: BrowserImportImageReference,
  bytes: ArrayBufferLike,
  mime: string,
  createRasterizer: BrowserImageRasterizerFactory,
  allocateTileKey: () => string,
): Promise<ExtractedRasterSprites> {
  const tiles: SpriteTile[] = [];
  const spriteNodes = new Set<DomSnapshotNode>();

  const candidates = [...reference.backgroundNodes].filter(
    (node) => !node.imageSrc && !node.svgSource,
  );
  if (candidates.length > 0) {
    const rasterizer = await createRasterizer(bytes, mime);
    if (rasterizer) {
      try {
        const intrinsic = rasterizer.intrinsic;
        for (const group of groupBounds(candidates, intrinsic)) {
          for (const [fragment, nodes] of groupByFilter(group.nodes)) {
            const tileBytes = await rasterizer.rasterizeTile(
              group.crop,
              fragment || undefined,
            );
            if (!tileBytes) {
              continue;
            }
            const key = allocateTileKey();
            tiles.push({ bytes: tileBytes, key });
            for (const node of nodes) {
              applyRasterSpriteTile(node, key);
              if (fragment && node.style) {
                node.style.filter = stripCssColorFilters(node.style.filter);
              }
              spriteNodes.add(node);
            }
          }
        }
        materializeAutoBackgroundSize(
          [...reference.backgroundNodes],
          spriteNodes,
          intrinsic,
        );
      } finally {
        rasterizer.destroy();
      }
    }
  }

  const needsFullAsset =
    reference.imageNodes.size > 0 ||
    [...reference.backgroundNodes].some((node) => !spriteNodes.has(node));
  return { needsFullAsset, tiles };
}

/**
 * Rewrite `background-size: auto` to the image's natural pixel size for
 * non-sprite, non-repeated backgrounds. The importer needs explicit px to place
 * an icon/bullet as a sized child; without it a 5×5 bullet on a wide `li` maps
 * to a `fit` image fill and gets scaled up to the whole row.
 */
function materializeAutoBackgroundSize(
  nodes: DomSnapshotNode[],
  spriteNodes: Set<DomSnapshotNode>,
  intrinsic: Size,
): void {
  if (!(intrinsic.width > 0) || !(intrinsic.height > 0)) {
    return;
  }
  for (const node of nodes) {
    if (spriteNodes.has(node) || !node.style) {
      continue;
    }
    if (node.imageSrc || node.svgSource) {
      continue;
    }
    const layer = backgroundUrlLayerStyle(node.style);
    if (layer.backgroundRepeat?.toLowerCase() !== "no-repeat") {
      continue;
    }
    // Rewriting the whole property is only safe for a single sizeless layer.
    const size = (node.style.backgroundSize ?? "auto").trim().toLowerCase();
    if (size === "" || size === "auto" || size === "auto auto") {
      node.style.backgroundSize = `${intrinsic.width}px ${intrinsic.height}px`;
    }
  }
}
