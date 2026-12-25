import { isKnownFontFamily } from "@ha/fonts";
import { describe, expect, it, vi } from "vitest";
import {
  collectBrowserImportAssetReferences,
  fetchBrowserImportAssets,
  resolveBrowserImportAssets,
} from "./remote-assets.js";

describe("browser import font families", () => {
  it("matches catalog families independently of casing", () => {
    expect(isKnownFontFamily("DM Sans")).toBe(true);
    expect(isKnownFontFamily(" Rubik ")).toBe(true);
    expect(isKnownFontFamily("Brand Sans")).toBe(false);
  });
});

describe("browser import asset references", () => {
  it("collects and deduplicates absolute image and font URLs", () => {
    const imageUrl = "https://example.com/assets/hero.png";
    const result = collectBrowserImportAssetReferences({
      dpr: 1,
      fontFaces: [
        {
          family: "Example Sans",
          src: 'url("/assets/example.woff2") format("woff2")',
        },
      ],
      root: {
        children: [
          {
            children: [],
            imageSrc: imageUrl,
            rect: { h: 100, w: 100, x: 0, y: 0 },
            style: {},
            tag: "img",
          },
          {
            children: [],
            rect: { h: 100, w: 100, x: 0, y: 0 },
            style: { backgroundImage: `url("${imageUrl}")` },
            tag: "div",
          },
        ],
        rect: { h: 100, w: 100, x: 0, y: 0 },
        style: {},
        tag: "main",
      },
      url: "https://example.com/page",
      viewport: { h: 720, w: 1280 },
    });

    expect(result.images.map(({ url }) => url)).toEqual([imageUrl]);
    expect(result.fonts.map(({ url }) => url)).toEqual([
      "https://example.com/assets/example.woff2",
    ]);
    expect(result.images[0].imageNodes.size).toBe(1);
    expect(result.images[0].backgroundNodes.size).toBe(1);
  });

  it("verifies data URI fonts through the download pipeline", async () => {
    const woff2 = "data:application/octet-stream;base64,d09GMgABAAAA";
    const garbage = "data:application/octet-stream;base64,AAAAAAAAAAAA";
    const references = collectBrowserImportAssetReferences({
      dpr: 1,
      fontFaces: [
        { family: "Embedded Sans", src: `url("${woff2}")` },
        { family: "Broken Sans", src: `url("${garbage}")` },
      ],
      root: {
        children: [],
        rect: { h: 1, w: 1, x: 0, y: 0 },
        style: {},
        tag: "main",
      },
      url: "https://example.com/page",
      viewport: { h: 720, w: 1280 },
    });
    expect(references.fonts.map(({ url }) => url)).toEqual([woff2, garbage]);
    expect(references.fonts.map(({ name }) => name)).toEqual([
      "embedded-sans-400-normal",
      "broken-sans-400-normal",
    ]);

    const fetchImpl = vi.fn<typeof fetch>();
    const results = await fetchBrowserImportAssets(
      { fonts: references.fonts, images: [] },
      fetchImpl,
    );
    expect(fetchImpl).not.toHaveBeenCalled();
    expect(results.fonts[0]).toMatchObject({
      format: "woff2",
      name: "embedded-sans-400-normal",
      success: true,
      url: woff2,
    });
    expect(results.fonts[1]).toMatchObject({ success: false, url: garbage });
  });

  it("downloads and validates browser import assets", async () => {
    const bytes = new Uint8Array([137, 80, 78, 71, 13, 10, 26, 10]);
    const fetchImpl = async () =>
      new Response(bytes, { headers: { "content-type": "image/png" } });

    const results = await fetchBrowserImportAssets(
      { fonts: [], images: [{ url: "https://example.com/hero" }] },
      fetchImpl,
    );

    expect(results.images[0]).toMatchObject({
      format: "png",
      success: true,
    });
    const result = results.images[0];
    expect(result.success).toBe(true);
    if (!result.success) throw new Error(result.error);
    expect(new Uint8Array(result.fileContents)).toEqual(bytes);
  });

  it("resolves references and downloaded assets together", async () => {
    const bytes = new Uint8Array([137, 80, 78, 71, 13, 10, 26, 10]);
    const snapshot = {
      dpr: 1,
      fontFaces: [
        {
          family: "Roboto",
          src: 'url("/assets/bundled.woff2") format("woff2")',
        },
      ],
      root: {
        children: [],
        imageSrc: "../assets/hero.png",
        rect: { h: 100, w: 100, x: 0, y: 0 },
        style: {},
        tag: "img",
      },
      url: "https://example.com/pages/home/",
      viewport: { h: 720, w: 1280 },
    };

    const resolution = await resolveBrowserImportAssets(
      snapshot,
      async () =>
        new Response(bytes, { headers: { "content-type": "image/png" } }),
    );

    expect(resolution).toMatchObject({
      unsupportedFonts: 0,
      unsupportedImages: 0,
    });
    expect(resolution.fonts).toHaveLength(0);
    expect(resolution.images).toHaveLength(1);
    expect(resolution.images[0]).toMatchObject({
      url: "https://example.com/pages/assets/hero.png",
      format: "png",
      success: true,
    });
  });
});
