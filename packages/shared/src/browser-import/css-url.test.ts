import { describe, expect, it } from "vitest";
import { getFirstCSSURL } from "./css-url.js";

describe("escape decoding through getFirstCSSURL", () => {
  it("undoes CSSOM escapes inside mask data URIs", () => {
    const escaped =
      'data:image/svg+xml;utf8,<svg xmlns=\\"http://www.w3.org/2000/svg\\" width=\\"20\\" height=\\"20\\" viewBox=\\"0 0 20 20\\" fill=\\"%23000\\"><path d=\\"M8 1\\"/></svg>';
    const cleaned = getFirstCSSURL(`url('${escaped}')`);
    expect(cleaned).toContain('xmlns="http://www.w3.org/2000/svg"');
    expect(cleaned).not.toContain('\\"');
    expect(cleaned).toContain('<path d="M8 1"/>');
  });

  it("consumes only CSS whitespace as hex escape terminators", () => {
    expect(getFirstCSSURL('url("\\3c svg")')).toBe("<svg");
    expect(getFirstCSSURL('url("\\3c\r\nsvg")')).toBe("<svg");
    expect(getFirstCSSURL('url("\\3c\u00a0svg")')).toBe("<\u00a0svg");
  });
});

describe("getFirstCSSURL", () => {
  it("parses quoted urls with escapes", () => {
    expect(getFirstCSSURL('url("foo.png")')).toBe("foo.png");
    expect(getFirstCSSURL("url('foo.png')")).toBe("foo.png");
    expect(getFirstCSSURL('url( "a\\")b" )')).toBe('a")b');
    expect(getFirstCSSURL('background: url("x.png"), none')).toBe("x.png");
  });

  it("parses unquoted url tokens per css-syntax 4.3.6", () => {
    expect(getFirstCSSURL("url(foo.png)")).toBe("foo.png");
    expect(getFirstCSSURL("url( foo.png )")).toBe("foo.png");
    expect(getFirstCSSURL("url(a\\)b)")).toBe("a)b");
    expect(getFirstCSSURL("url(\\3c svg)")).toBe("<svg");
  });

  it("rejects bad urls and empty values", () => {
    expect(getFirstCSSURL("url(a b)")).toBeUndefined();
    expect(getFirstCSSURL('url(a"b)')).toBeUndefined();
    expect(getFirstCSSURL("url(a(b)")).toBeUndefined();
    expect(getFirstCSSURL('url("unterminated)')).toBeUndefined();
    expect(getFirstCSSURL("url()")).toBeUndefined();
    expect(getFirstCSSURL("none")).toBeUndefined();
  });

  it("skips string tokens and requires an ident boundary", () => {
    expect(
      getFirstCSSURL(
        '"this string contains url(...)" url("http://example.com/test.png")',
      ),
    ).toBe("http://example.com/test.png");
    expect(getFirstCSSURL("image-url(fake.png)")).toBeUndefined();
    expect(getFirstCSSURL('image-set(url("a.png") 1x)')).toBe("a.png");
    expect(getFirstCSSURL('"unterminated url(x)')).toBeUndefined();
  });
});
