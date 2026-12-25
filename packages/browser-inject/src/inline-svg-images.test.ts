import type { DomSnapshot, DomSnapshotNode } from "@ha/shared";
import { describe, expect, it } from "vitest";
import { inlineSvgDataUriImages } from "./inline-svg-images.js";

function makeNode(overrides: Partial<DomSnapshotNode>): DomSnapshotNode {
  return {
    tag: "video",
    rect: { x: 0, y: 0, w: 640, h: 360 },
    style: {},
    children: [],
    ...overrides,
  };
}

function makeSnapshot(children: DomSnapshotNode[]): DomSnapshot {
  return {
    url: "https://example.com/",
    viewport: { w: 1280, h: 720 },
    dpr: 1,
    root: {
      tag: "body",
      rect: { x: 0, y: 0, w: 1280, h: 720 },
      style: {},
      children,
    },
  };
}

describe("inlineSvgDataUriImages", () => {
  it("inlines a url-encoded svg poster as svgSource, keeping imageSrc", () => {
    const poster =
      "data:image/svg+xml,%3Csvg%20xmlns='http://www.w3.org/2000/svg'%20viewBox='0%200%20640%20360'%3E%3Crect%20width='640'%20height='360'/%3E%3C/svg%3E";
    const video = makeNode({ imageSrc: poster });
    inlineSvgDataUriImages(makeSnapshot([video]));

    expect(video.svgSource).toContain("<rect");
    expect(video.imageSrc).toBe(poster);
  });

  it("inlines base64 svg data uris", () => {
    const markup =
      '<svg xmlns="http://www.w3.org/2000/svg"><circle r="5"/></svg>';
    const node = makeNode({
      imageSrc: `data:image/svg+xml;base64,${btoa(markup)}`,
    });
    inlineSvgDataUriImages(makeSnapshot([node]));

    expect(node.svgSource).toBe(markup);
  });

  it("leaves raster data uris, remote urls, and existing svgSource alone", () => {
    const jpeg = makeNode({ imageSrc: "data:image/jpeg;base64,/9j/AAA=" });
    const remote = makeNode({ imageSrc: "https://example.com/icon.svg" });
    const inlined = makeNode({
      imageSrc: "data:image/svg+xml,%3Csvg/%3E",
      svgSource: "<svg>existing</svg>",
    });
    inlineSvgDataUriImages(makeSnapshot([jpeg, remote, inlined]));

    expect(jpeg.svgSource).toBeUndefined();
    expect(remote.svgSource).toBeUndefined();
    expect(inlined.svgSource).toBe("<svg>existing</svg>");
  });
});
