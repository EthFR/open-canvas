import type { DomSnapshot, DomSnapshotNode } from "@ha/shared";
import { describe, expect, it, vi } from "vitest";
import { resolveEmbedThumbnails, vimeoOEmbedUrl } from "./embed-thumbnails.js";
import { resolveMaskVectors } from "./mask-vectors.js";
import { looksLikeSvgText } from "./svg-detector.js";

function makeSnapshot(children: DomSnapshotNode[]): DomSnapshot {
  return {
    url: "https://example.com/",
    viewport: { w: 100, h: 100 },
    dpr: 1,
    root: {
      tag: "div",
      rect: { x: 0, y: 0, w: 100, h: 100 },
      style: {},
      children,
    },
  };
}

function makeNode(overrides: Partial<DomSnapshotNode>): DomSnapshotNode {
  return {
    tag: "span",
    rect: { x: 0, y: 0, w: 16, h: 16 },
    style: {},
    children: [],
    ...overrides,
  };
}

describe("looksLikeSvgText", () => {
  it("accepts svg documents and rejects other content", () => {
    expect(looksLikeSvgText("<svg/>")).toBe(true);
    expect(looksLikeSvgText('﻿  <?xml version="1.0"?><svg/>')).toBe(true);
    expect(looksLikeSvgText("<!DOCTYPE svg><svg/>")).toBe(true);
    expect(looksLikeSvgText("<html><body/></html>")).toBe(false);
    expect(looksLikeSvgText('<?xml version="1.0"?><root/>')).toBe(false);
    expect(looksLikeSvgText("\x89PNG\r\n")).toBe(false);
  });
});

describe("resolveMaskVectors", () => {
  it("inlines vector masks once per URL and drops screenshot fallbacks", async () => {
    const maskUrl = "https://cdn.example.com/icon.svg";
    const first = makeNode({
      maskSrc: maskUrl,
      captureRect: { x: 0, y: 0, w: 16, h: 16 },
      rasterize: true,
    });
    const second = makeNode({ maskSrc: maskUrl });
    const alreadyInlined = makeNode({ maskSrc: maskUrl, svgSource: "<svg/>" });
    const snapshot = makeSnapshot([first, second, alreadyInlined]);
    const fetchSvgMarkup = vi.fn(async () => "<svg><path/></svg>");

    await resolveMaskVectors(snapshot, fetchSvgMarkup);

    expect(fetchSvgMarkup).toHaveBeenCalledTimes(1);
    expect(first.svgSource).toBe("<svg><path/></svg>");
    expect(first.captureRect).toBeUndefined();
    expect(first.rasterize).toBeUndefined();
    expect(second.svgSource).toBe("<svg><path/></svg>");
    expect(alreadyInlined.svgSource).toBe("<svg/>");
  });

  it("leaves nodes untouched when the mask is not svg", async () => {
    const node = makeNode({
      maskSrc: "https://cdn.example.com/icon.png",
      captureRect: { x: 0, y: 0, w: 16, h: 16 },
    });
    const snapshot = makeSnapshot([node]);

    await resolveMaskVectors(snapshot, async () => "\x89PNG binary");

    expect(node.svgSource).toBeUndefined();
    expect(node.captureRect).toBeDefined();
  });
});

describe("embed thumbnails", () => {
  it("builds the Vimeo oEmbed URL only for video embeds", () => {
    expect(
      vimeoOEmbedUrl("https://player.vimeo.com/video/12345?h=abc"),
    ).toContain("oembed.json");
    expect(vimeoOEmbedUrl("https://www.youtube.com/embed/xyz")).toBe(undefined);
    expect(vimeoOEmbedUrl("not a url")).toBe(undefined);
  });

  it("fills imageSrc from resolved thumbnails, skipping resolved nodes", async () => {
    const embed = makeNode({
      embedSrc: "https://player.vimeo.com/video/12345",
    });
    const resolved = makeNode({
      embedSrc: "https://player.vimeo.com/video/6789",
      imageSrc: "https://example.com/poster.jpg",
    });
    const snapshot = makeSnapshot([embed, resolved]);
    const fetchThumbnailUrl = vi.fn(async () => "https://i.vimeocdn.com/t.jpg");

    await resolveEmbedThumbnails(snapshot, fetchThumbnailUrl);

    expect(fetchThumbnailUrl).toHaveBeenCalledTimes(1);
    expect(embed.imageSrc).toBe("https://i.vimeocdn.com/t.jpg");
    expect(resolved.imageSrc).toBe("https://example.com/poster.jpg");
  });
});
