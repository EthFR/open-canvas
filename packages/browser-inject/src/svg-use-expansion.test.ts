import type { DomSnapshot } from "@ha/shared";
import { describe, expect, it, vi } from "vitest";
import {
  collectSvgUseSheetUrls,
  fetchSvgSpriteSheets,
  resolveExternalSvgUses,
} from "./svg-use-expansion.js";

describe("svg use sheet collection", () => {
  it("resolves external hrefs against the page URL and skips local ones", () => {
    const markup =
      '<svg><use href="/icons.svg#a"/><use href="#local"/>' +
      '<use xlink:href="https://cdn.example.com/more.svg#b"/>' +
      '<use href="/icons.svg#c"/></svg>';

    expect(collectSvgUseSheetUrls(markup, "https://example.com/page")).toEqual([
      "https://example.com/icons.svg",
      "https://cdn.example.com/more.svg",
    ]);
    expect(collectSvgUseSheetUrls(markup, undefined)).toEqual([]);
  });

  it("fetches each sheet once and drops failures", async () => {
    const markup =
      '<svg><use href="/a.svg#x"/><use href="/a.svg#y"/><use href="/b.svg#z"/></svg>';
    const fetchText = vi.fn(async (url: string) =>
      url.endsWith("a.svg") ? "<svg id='sheet'/>" : undefined,
    );

    const sheets = await fetchSvgSpriteSheets(
      markup,
      "https://example.com/",
      fetchText,
    );

    expect(fetchText).toHaveBeenCalledTimes(2);
    expect(sheets).toEqual([
      ["https://example.com/a.svg", "<svg id='sheet'/>"],
    ]);
  });
});

describe("resolveExternalSvgUses", () => {
  it("expands only nodes whose markup references external sheets", async () => {
    const external = '<svg><use href="https://example.com/icons.svg#a"/></svg>';
    const local = '<svg><use href="#a"/></svg>';
    const snapshot: DomSnapshot = {
      url: "https://example.com/",
      viewport: { w: 100, h: 100 },
      dpr: 1,
      root: {
        tag: "div",
        rect: { x: 0, y: 0, w: 100, h: 100 },
        style: {},
        children: [
          {
            tag: "svg",
            rect: { x: 0, y: 0, w: 10, h: 10 },
            style: {},
            children: [],
            svgSource: external,
          },
          {
            tag: "svg",
            rect: { x: 0, y: 0, w: 10, h: 10 },
            style: {},
            children: [],
            svgSource: local,
          },
        ],
      },
    };
    const expand = vi.fn(async (markup: string) =>
      markup.replace("<use", "<expanded"),
    );

    await resolveExternalSvgUses(snapshot, expand);

    expect(expand).toHaveBeenCalledTimes(1);
    expect(snapshot.root.children[0].svgSource).toContain("<expanded");
    expect(snapshot.root.children[1].svgSource).toBe(local);
  });
});
