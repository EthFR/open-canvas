import { describe, expect, it } from "vitest";
import { decodeDataUri, pickBestFontSource } from "./data-uri";

describe("decodeDataUri", () => {
  it("decodes base64 payloads into an exactly-sized buffer", () => {
    const decoded = decodeDataUri("data:image/png;base64,AAEC/w==");
    expect(decoded?.mime).toBe("image/png");
    expect([...(decoded?.bytes ?? [])]).toEqual([0, 1, 2, 255]);
    expect(decoded?.bytes.buffer.byteLength).toBe(4);
  });

  it("decodes unpadded and whitespace-wrapped base64", () => {
    expect([...(decodeDataUri("data:;base64,AAEC")?.bytes ?? [])]).toEqual([
      0, 1, 2,
    ]);
    expect([
      ...(decodeDataUri("data:;base64,AA EC\n/w==")?.bytes ?? []),
    ]).toEqual([0, 1, 2, 255]);
  });

  it("decodes percent-encoded payloads", () => {
    const decoded = decodeDataUri("data:image/svg+xml,%3Csvg%3E%3C/svg%3E");
    expect(new TextDecoder().decode(decoded?.bytes)).toBe("<svg></svg>");
  });
});

describe("parseFontSources via pickBestFontSource", () => {
  it("decodes CSSOM-escaped urls and honors format hints", () => {
    const best = pickBestFontSource(
      'url("f\\"1.woff") format("woff"), url("f\\"2.woff2") format("woff2")',
    );
    expect(best).toEqual({ url: 'f"2.woff2', format: "woff2" });
  });

  it("skips local() sources and bad urls", () => {
    expect(
      pickBestFontSource('local("Inter"), url(a b), url("real.woff2")'),
    ).toEqual({ url: "real.woff2", format: undefined });
  });

  it("drops unsupported sources and keeps unknown ones for byte sniffing", () => {
    expect(
      pickBestFontSource(
        'url("f.eot?#iefix") format("embedded-opentype"), url("f.svg#f") format("svg"), url("f.woff") format("woff")',
      ),
    ).toEqual({ url: "f.woff", format: "woff" });
    expect(pickBestFontSource('url("f.eot")')).toBeUndefined();
    expect(
      pickBestFontSource('url("f.eot?#iefix") format("embedded-opentype")'),
    ).toBeUndefined();
    expect(pickBestFontSource('url("f.php?id=1")')).toBeUndefined();
    expect(
      pickBestFontSource('url("/fonts/brand") format("foo")'),
    ).toBeUndefined();
    expect(
      pickBestFontSource("url(data:application/vnd.ms-fontobject;base64,AAAA)"),
    ).toBeUndefined();
    expect(
      pickBestFontSource("url(data:image/svg+xml;base64,AAAA)"),
    ).toBeUndefined();

    expect(pickBestFontSource('url("/fonts/v1.2/brand")')).toEqual({
      url: "/fonts/v1.2/brand",
      format: undefined,
    });
    expect(
      pickBestFontSource("url(data:application/octet-stream;base64,AAAA)"),
    ).toEqual({
      url: "data:application/octet-stream;base64,AAAA",
      format: undefined,
    });
    expect(
      pickBestFontSource('url("/fonts/brand"), url("f.woff2") format("woff2")'),
    ).toEqual({ url: "f.woff2", format: "woff2" });
    expect(
      pickBestFontSource('url("f.woff2") format("woff2-variations")'),
    ).toEqual({ url: "f.woff2", format: "woff2-variations" });
    expect(
      pickBestFontSource('url(data:font/opentype;base64,AAAA) format("foo")'),
    ).toEqual({ url: "data:font/opentype;base64,AAAA", format: "foo" });
    expect(
      pickBestFontSource("url(data:application/x-font-truetype;base64,AAAA)"),
    ).toEqual({
      url: "data:application/x-font-truetype;base64,AAAA",
      format: undefined,
    });
    expect(pickBestFontSource("url(data:;base64,AAAA)")).toEqual({
      url: "data:;base64,AAAA",
      format: undefined,
    });
    expect(
      pickBestFontSource("url(data:application/x-font-woff2;base64,AAAA)"),
    ).toEqual({
      url: "data:application/x-font-woff2;base64,AAAA",
      format: undefined,
    });
    expect(
      pickBestFontSource('url("/fonts/brand") format("constructor")'),
    ).toBeUndefined();
    expect(
      pickBestFontSource('url("/fonts/brand") format("toString")'),
    ).toBeUndefined();
  });
});
