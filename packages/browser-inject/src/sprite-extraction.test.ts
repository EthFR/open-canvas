import type { Bounds, DomSnapshotNode } from "@ha/shared";
import { describe, expect, it } from "vitest";
import type { BrowserImportImageReference } from "./remote-assets.js";
import {
  type BrowserImageRasterizerFactory,
  extractRasterSprites,
  extractSvgSprites,
} from "./sprite-extraction.js";

const ATLAS_URL = "https://cdn.example.com/sprites.png";
const PNG_MIME = "image/png";

function makeNode(overrides: Partial<DomSnapshotNode> = {}): DomSnapshotNode {
  return {
    tag: "span",
    rect: { x: 0, y: 0, w: 16, h: 16 },
    style: {
      backgroundImage: `url("${ATLAS_URL}")`,
      backgroundSize: "auto",
      backgroundPosition: "-16px 0px",
    },
    children: [],
    ...overrides,
  };
}

function makeReference(
  overrides: Partial<BrowserImportImageReference> = {},
): BrowserImportImageReference {
  return {
    backgroundNodes: new Set(),
    imageNodes: new Set(),
    url: ATLAS_URL,
    ...overrides,
  };
}

function fakeRasterizer(size = { width: 64, height: 64 }): {
  createRasterizer: BrowserImageRasterizerFactory;
  allocateTileKey: () => string;
  openCalls: string[];
  tileCalls: { crop: Bounds; filter?: string }[];
  destroys: () => number;
} {
  const openCalls: string[] = [];
  const tileCalls: { crop: Bounds; filter?: string }[] = [];
  let destroyCount = 0;
  let tileCount = 0;
  const createRasterizer: BrowserImageRasterizerFactory = async (
    _bytes,
    mime,
  ) => {
    openCalls.push(mime);
    return {
      intrinsic: { ...size },
      rasterizeTile: async (crop, filter) => {
        tileCalls.push({ crop, filter });
        return new Uint8Array([9, 9]).buffer;
      },
      destroy: () => {
        destroyCount++;
      },
    };
  };
  return {
    createRasterizer,
    allocateTileKey: () => `sprite:${tileCount++}.png`,
    openCalls,
    tileCalls,
    destroys: () => destroyCount,
  };
}

const bytes = () => new Uint8Array([1, 2, 3]).buffer;

describe("raster sprite extraction", () => {
  it("cuts tiles for sprite-windowed backgrounds and skips the full asset", async () => {
    const node = makeNode();
    const sibling = makeNode();
    const reference = makeReference({
      backgroundNodes: new Set([node, sibling]),
    });
    const rasterizer = fakeRasterizer();

    const extracted = await extractRasterSprites(
      reference,
      bytes(),
      PNG_MIME,
      rasterizer.createRasterizer,
      rasterizer.allocateTileKey,
    );

    expect(extracted.tiles).toHaveLength(1);
    expect(extracted.needsFullAsset).toBe(false);
    expect(node.imageSrc).toBe(extracted.tiles[0].key);
    expect(sibling.imageSrc).toBe(extracted.tiles[0].key);
    expect(node.style.backgroundImage).toBe("none");
    // the atlas is opened (and shipped) once; tiles reuse the held image
    expect(rasterizer.openCalls).toEqual([PNG_MIME]);
    expect(rasterizer.tileCalls).toHaveLength(1);
    expect(rasterizer.tileCalls[0].crop).toEqual({
      x: 16,
      y: 0,
      width: 16,
      height: 16,
    });
    expect(rasterizer.destroys()).toBe(1);
  });

  it("bakes color filters into per-filter tiles and strips them", async () => {
    const plain = makeNode();
    const inverted = makeNode({
      style: { ...makeNode().style, filter: "invert(100%)" },
    });
    const reference = makeReference({
      backgroundNodes: new Set([plain, inverted]),
    });
    const rasterizer = fakeRasterizer();

    const extracted = await extractRasterSprites(
      reference,
      bytes(),
      PNG_MIME,
      rasterizer.createRasterizer,
      rasterizer.allocateTileKey,
    );

    expect(extracted.tiles).toHaveLength(2);
    expect(plain.imageSrc).not.toBe(inverted.imageSrc);
    expect(inverted.style.filter).toBe("none");
    const filters = rasterizer.tileCalls
      .map((call) => call.filter)
      .filter(Boolean);
    expect(filters).toEqual(["invert(100%)"]);
  });

  it("ships the full asset when content images or uncropped backgrounds remain", async () => {
    const imageNode = makeNode({ style: {} });
    const fullBleed = makeNode({
      style: {
        backgroundImage: `url("${ATLAS_URL}")`,
        backgroundSize: "100% 100%",
      },
    });
    const reference = makeReference({
      backgroundNodes: new Set([fullBleed]),
      imageNodes: new Set([imageNode]),
    });
    const rasterizer = fakeRasterizer();

    const extracted = await extractRasterSprites(
      reference,
      bytes(),
      PNG_MIME,
      rasterizer.createRasterizer,
      rasterizer.allocateTileKey,
    );

    expect(extracted.tiles).toHaveLength(0);
    expect(extracted.needsFullAsset).toBe(true);
    expect(fullBleed.imageSrc).toBeUndefined();
    expect(rasterizer.destroys()).toBe(1);
  });

  it("materializes auto background-size for non-sprite no-repeat icons", async () => {
    const bullet = makeNode({
      rect: { x: 0, y: 0, w: 300, h: 20 },
      style: {
        backgroundImage: `url("${ATLAS_URL}")`,
        backgroundRepeat: "no-repeat",
        backgroundSize: "auto",
      },
    });
    const reference = makeReference({ backgroundNodes: new Set([bullet]) });
    const rasterizer = fakeRasterizer({ width: 5, height: 5 });

    await extractRasterSprites(
      reference,
      bytes(),
      PNG_MIME,
      rasterizer.createRasterizer,
      rasterizer.allocateTileKey,
    );

    expect(bullet.style.backgroundSize).toBe("5px 5px");
  });
});

describe("svg sprite extraction", () => {
  const markup =
    '<svg xmlns="http://www.w3.org/2000/svg" width="64" height="64">' +
    '<svg x="16" y="0" width="16" height="16"><rect width="16" height="16"/></svg>' +
    "</svg>";
  const svgBytes = () => new TextEncoder().encode(markup).buffer;

  it("applies cropped vector tiles with raster fallbacks", async () => {
    const node = makeNode();
    const reference = makeReference({ backgroundNodes: new Set([node]) });
    // decoded at 2x the markup's declared size — crops must scale to match
    const rasterizer = fakeRasterizer({ width: 128, height: 128 });

    const tiles = await extractSvgSprites(
      reference,
      svgBytes(),
      rasterizer.createRasterizer,
      rasterizer.allocateTileKey,
    );

    expect(tiles).toHaveLength(1);
    expect(node.svgSource).toContain("<rect");
    expect(node.imageSrc).toBe(tiles[0].key);
    expect(node.style.backgroundImage).toBe("none");
    expect(rasterizer.openCalls).toEqual(["image/svg+xml"]);
    expect(rasterizer.tileCalls[0].crop).toEqual({
      x: 32,
      y: 0,
      width: 32,
      height: 32,
    });
    expect(rasterizer.destroys()).toBe(1);
  });

  it("measures sizeless markup with the decoded atlas", async () => {
    const sizeless = markup.replace(' width="64" height="64"', "");
    const node = makeNode();
    const reference = makeReference({ backgroundNodes: new Set([node]) });
    const rasterizer = fakeRasterizer();

    const tiles = await extractSvgSprites(
      reference,
      new TextEncoder().encode(sizeless).buffer,
      rasterizer.createRasterizer,
      rasterizer.allocateTileKey,
    );

    expect(tiles).toHaveLength(1);
    expect(rasterizer.openCalls).toEqual(["image/svg+xml"]);
    expect(rasterizer.tileCalls[0].crop).toEqual({
      x: 16,
      y: 0,
      width: 16,
      height: 16,
    });
  });

  it("replaces filtered sprite nodes with baked raster tiles", async () => {
    const inverted = makeNode({
      style: { ...makeNode().style, filter: "invert(100%)" },
    });
    const reference = makeReference({ backgroundNodes: new Set([inverted]) });
    const rasterizer = fakeRasterizer();

    const tiles = await extractSvgSprites(
      reference,
      svgBytes(),
      rasterizer.createRasterizer,
      rasterizer.allocateTileKey,
    );

    expect(tiles).toHaveLength(1);
    expect(inverted.imageSrc).toBe(tiles[0].key);
    expect(inverted.svgSource).toBeUndefined();
    expect(inverted.style.filter).toBe("none");
  });

  it("crops pre-expanded markup as-is", async () => {
    const expanded = markup.replace("<rect", '<rect data-expanded="1"');
    const node = makeNode();
    const reference = makeReference({ backgroundNodes: new Set([node]) });
    const rasterizer = fakeRasterizer();

    const tiles = await extractSvgSprites(
      reference,
      new TextEncoder().encode(expanded).buffer,
      rasterizer.createRasterizer,
      rasterizer.allocateTileKey,
    );

    expect(tiles).toHaveLength(1);
    expect(node.svgSource).toContain('data-expanded="1"');
  });

  it("inlines whole markup into content images and plain childless backgrounds", async () => {
    const imageNode = makeNode({ style: {} });
    const plainBackground = makeNode({
      style: {
        backgroundImage: `url("${ATLAS_URL}")`,
        backgroundSize: "100% 100%",
      },
    });
    const withChildren = makeNode({
      style: {
        backgroundImage: `url("${ATLAS_URL}")`,
        backgroundSize: "100% 100%",
      },
      children: [makeNode({ style: {} })],
    });
    const reference = makeReference({
      backgroundNodes: new Set([plainBackground, withChildren]),
      imageNodes: new Set([imageNode]),
    });
    const rasterizer = fakeRasterizer();

    const tiles = await extractSvgSprites(
      reference,
      svgBytes(),
      rasterizer.createRasterizer,
      rasterizer.allocateTileKey,
    );

    expect(tiles).toHaveLength(0);
    expect(imageNode.svgSource).toBe(markup);
    expect(plainBackground.svgSource).toBe(markup);
    expect(withChildren.svgSource).toBeUndefined();
    // no tile jobs — the atlas is never opened, so nothing ships at all
    expect(rasterizer.openCalls).toHaveLength(0);
    expect(rasterizer.destroys()).toBe(0);
  });
});
