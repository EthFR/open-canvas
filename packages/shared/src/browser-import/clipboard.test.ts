import { describe, expect, it } from "vitest";
import {
  BROWSER_IMPORT_CLIPBOARD_VERSION,
  isDomSnapshot,
  parseBrowserImportClipboardData,
  serializeBrowserImportClipboardData,
} from "./clipboard.js";
import type { DomSnapshot } from "./dom-snapshot.js";

const snapshot: DomSnapshot = {
  url: "https://example.com/card",
  viewport: { w: 1280, h: 720 },
  dpr: 2,
  root: {
    tag: "article",
    rect: { x: 20, y: 30, w: 320, h: 180 },
    style: { display: "flex" },
    children: [
      {
        tag: "#text",
        rect: { x: 40, y: 50, w: 100, h: 24 },
        style: { color: "rgb(0, 0, 0)" },
        text: "Hello",
        isTextLeaf: true,
        children: [],
      },
    ],
  },
};

describe("browser import clipboard", () => {
  it("round-trips a DOM snapshot", () => {
    const text = serializeBrowserImportClipboardData(snapshot);

    expect(JSON.parse(text)).toMatchObject({
      version: BROWSER_IMPORT_CLIPBOARD_VERSION,
    });
    expect(parseBrowserImportClipboardData(text)).toEqual({
      fonts: [],
      images: [],
      snapshot,
    });
  });

  it("ships downloaded fonts with their family name but not data URI fonts", () => {
    const font = (url: string) => ({
      fileContents: new Uint8Array([119, 79, 70, 50]).buffer,
      format: "woff2" as const,
      name: "brand-sans-700-italic",
      success: true as const,
      url,
    });
    const text = serializeBrowserImportClipboardData(snapshot, {
      fonts: [
        font("data:font/woff2;base64,d09GMg=="),
        font("https://example.com/brand.woff2"),
      ],
      images: [],
    });
    expect(JSON.parse(text).fonts).toEqual([
      {
        base64: "d09GMg==",
        contentType: "font/woff2",
        name: "brand-sans-700-italic",
        url: "https://example.com/brand.woff2",
      },
    ]);
    expect(parseBrowserImportClipboardData(text).fonts[0]).toMatchObject({
      format: "woff2",
      name: "brand-sans-700-italic",
      url: "https://example.com/brand.woff2",
    });
  });

  it("round-trips embedded assets", () => {
    const bytes = new Uint8Array([137, 80, 78, 71]);
    const text = serializeBrowserImportClipboardData(snapshot, {
      fonts: [],
      images: [
        {
          fileContents: bytes.buffer,
          format: "png",
          success: true,
          url: "https://example.com/hero.png",
        },
      ],
    });

    expect(JSON.parse(text).images).toEqual([
      {
        base64: "iVBORw==",
        contentType: "image/png",
        url: "https://example.com/hero.png",
      },
    ]);

    const parsed = parseBrowserImportClipboardData(text);
    expect(parsed?.images).toHaveLength(1);
    expect(parsed?.images[0]).toMatchObject({
      format: "png",
      success: true,
      url: "https://example.com/hero.png",
    });
    expect(
      new Uint8Array(parsed?.images[0].fileContents ?? new ArrayBuffer(0)),
    ).toEqual(bytes);
  });

  it("round-trips sprite-tile assets", () => {
    const bytes = new Uint8Array([137, 80, 78, 71]);
    const text = serializeBrowserImportClipboardData(snapshot, {
      fonts: [],
      images: [
        {
          fileContents: bytes.buffer,
          format: "png",
          success: true,
          url: "sprite:0.png",
        },
      ],
    });

    const parsed = parseBrowserImportClipboardData(text);
    expect(parsed?.images[0]).toMatchObject({
      format: "png",
      success: true,
      url: "sprite:0.png",
    });
  });

  it("parses a 45 MiB payload containing a large embedded asset", () => {
    const base64 = "AQID".repeat((45 * 1024 * 1024) / 4);
    const text = JSON.stringify({
      version: BROWSER_IMPORT_CLIPBOARD_VERSION,
      snapshot,
      fonts: [],
      images: [
        {
          base64,
          contentType: "image/png",
          url: "https://example.com/large.png",
        },
      ],
    });

    const parsed = parseBrowserImportClipboardData(text);
    const bytes = new Uint8Array(parsed.images[0].fileContents);
    expect(bytes.byteLength).toBe((base64.length / 4) * 3);
    expect(bytes.subarray(0, 3)).toEqual(new Uint8Array([1, 2, 3]));
    expect(bytes.subarray(-3)).toEqual(new Uint8Array([1, 2, 3]));
  });

  it("rejects non-JSON text and unversioned JSON", () => {
    expect(() => parseBrowserImportClipboardData("plain text")).toThrow(
      "not valid JSON",
    );
    expect(() => parseBrowserImportClipboardData('{"hello":"world"}')).toThrow(
      "unsupported version",
    );
  });

  it("rejects unsupported versions", () => {
    expect(() =>
      parseBrowserImportClipboardData(
        JSON.stringify({
          version: 3,
          snapshot,
        }),
      ),
    ).toThrow("unsupported version");
  });

  it("rejects malformed snapshots", () => {
    expect(isDomSnapshot({ ...snapshot, root: { tag: "div" } })).toBe(false);
    expect(isDomSnapshot({ ...snapshot, documentHeight: -1 })).toBe(false);
    expect(() =>
      parseBrowserImportClipboardData(
        JSON.stringify({
          version: BROWSER_IMPORT_CLIPBOARD_VERSION,
          snapshot: { ...snapshot, root: { tag: "div" } },
        }),
      ),
    ).toThrow("snapshot is invalid");
  });

  it("rejects malformed assets", () => {
    expect(() =>
      parseBrowserImportClipboardData(
        JSON.stringify({
          fonts: [],
          images: [
            {
              base64: 123,
              contentType: "image/png",
              url: "https://example.com/hero.png",
            },
          ],
          version: BROWSER_IMPORT_CLIPBOARD_VERSION,
          snapshot,
        }),
      ),
    ).toThrow("assets are invalid");

    expect(() =>
      parseBrowserImportClipboardData(
        JSON.stringify({
          fonts: [],
          images: [
            {
              base64: "AAAA",
              contentType: "text/html",
              url: "https://example.com/hero.png",
            },
          ],
          version: BROWSER_IMPORT_CLIPBOARD_VERSION,
          snapshot,
        }),
      ),
    ).toThrow("assets are invalid");
  });
});
