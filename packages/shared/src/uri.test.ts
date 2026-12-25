import { describe, expect, it } from "vitest";
import { URI, uriBasename, uriDisplayString } from "./uri";

function parse(s: string): URI {
  const uri = URI.from(s);
  if (!uri) {
    throw new Error(`Failed to parse: ${s}`);
  }
  return uri;
}

describe("URI.from", () => {
  it("parses a full URI with all components", () => {
    const uri = parse("https://example.com/path?query=1#frag");
    expect(uri.scheme).toBe("https:");
    expect(uri.authority).toBe("//example.com");
    expect(uri.path).toBe("/path");
    expect(uri.query).toBe("?query=1");
    expect(uri.fragment).toBe("#frag");
  });

  it("parses a URI with no query or fragment", () => {
    const uri = parse("https://example.com/path");
    expect(uri.scheme).toBe("https:");
    expect(uri.authority).toBe("//example.com");
    expect(uri.path).toBe("/path");
    expect(uri.query).toBeUndefined();
    expect(uri.fragment).toBeUndefined();
  });

  it("parses a URI with only scheme and path", () => {
    const uri = parse("file:///Users/test/file.txt");
    expect(uri.scheme).toBe("file:");
    expect(uri.authority).toBe("//");
    expect(uri.path).toBe("/Users/test/file.txt");
    expect(uri.query).toBeUndefined();
    expect(uri.fragment).toBeUndefined();
  });

  it("parses a relative path (no scheme)", () => {
    const uri = parse("../foo/bar.txt");
    expect(uri.scheme).toBeUndefined();
    expect(uri.authority).toBeUndefined();
    expect(uri.path).toBe("../foo/bar.txt");
  });

  it("parses an absolute path with no scheme", () => {
    const uri = parse("/foo/bar");
    expect(uri.scheme).toBeUndefined();
    expect(uri.authority).toBeUndefined();
    expect(uri.path).toBe("/foo/bar");
  });

  it("parses a bare filename", () => {
    const uri = parse("file.txt");
    expect(uri.scheme).toBeUndefined();
    expect(uri.authority).toBeUndefined();
    expect(uri.path).toBe("file.txt");
  });

  it("parses an empty string", () => {
    const uri = parse("");
    expect(uri.scheme).toBeUndefined();
    expect(uri.authority).toBeUndefined();
    expect(uri.path).toBe("");
    expect(uri.query).toBeUndefined();
    expect(uri.fragment).toBeUndefined();
  });

  it("parses a URI with only a fragment", () => {
    const uri = parse("#section");
    expect(uri.scheme).toBeUndefined();
    expect(uri.path).toBe("");
    expect(uri.fragment).toBe("#section");
  });

  it("parses a URI with only a query", () => {
    const uri = parse("?key=val");
    expect(uri.scheme).toBeUndefined();
    expect(uri.path).toBe("");
    expect(uri.query).toBe("?key=val");
  });

  it("parses a URI with authority but no path", () => {
    const uri = parse("http://example.com");
    expect(uri.scheme).toBe("http:");
    expect(uri.authority).toBe("//example.com");
    expect(uri.path).toBe("");
  });

  it("parses a URI with port", () => {
    const uri = parse("http://localhost:3000/path");
    expect(uri.authority).toBe("//localhost:3000");
    expect(uri.path).toBe("/path");
  });

  it("parses a URI with userinfo", () => {
    const uri = parse("http://user:pass@host.com/path");
    expect(uri.authority).toBe("//user:pass@host.com");
  });

  it("parses data URIs", () => {
    const uri = parse("data:text/plain;base64,SGVsbG8=");
    expect(uri.scheme).toBe("data:");
    expect(uri.path).toBe("text/plain;base64,SGVsbG8=");
  });

  it("parses URI with multiple path segments", () => {
    const uri = parse("https://example.com/a/b/c/d");
    expect(uri.path).toBe("/a/b/c/d");
  });

  it("parses URI with encoded characters in path", () => {
    const uri = parse("https://example.com/path%20with%20spaces");
    expect(uri.path).toBe("/path%20with%20spaces");
  });

  it("parses a query with fragment", () => {
    const uri = parse("?q=1#f");
    expect(uri.query).toBe("?q=1");
    expect(uri.fragment).toBe("#f");
  });
});

describe("URI.isRelative", () => {
  it("returns true for relative URIs", () => {
    expect(parse("../foo").isRelative).toBeTruthy();
    expect(parse("/foo").isRelative).toBeTruthy();
    expect(parse("foo").isRelative).toBeTruthy();
    expect(parse("").isRelative).toBeTruthy();
  });

  it("returns false for absolute URIs", () => {
    expect(parse("http://example.com").isRelative).toBeFalsy();
    expect(parse("file:///foo").isRelative).toBeFalsy();
    expect(parse("custom-scheme:path").isRelative).toBeFalsy();
  });
});

describe("URI.toString()", () => {
  it("round-trips losslessly", () => {
    const cases = [
      "https://example.com/path?q=1#f",
      "../foo/bar",
      "file:///Users/test/file.txt",
      "",
      "#frag",
      "pencil:foo",
      "?q=1",
    ];

    for (const uriString of cases) {
      expect(parse(uriString).toString()).toBe(uriString);
    }
  });
});

describe("URI.withBase (RFC 3986 Section 5.2.2 reference resolution)", () => {
  // RFC 3986 Section 5.4 reference examples
  const base = parse("http://a/b/c/d;p?q");

  describe("RFC 3986 Section 5.4.1 — Normal cases", () => {
    it("g:h -> g:h", () => {
      expect(parse("g:h").withBase(base).toString()).toBe("g:h");
      expect(parse("g").withBase(base).toString()).toBe("http://a/b/c/g");
      expect(parse("./g").withBase(base).toString()).toBe("http://a/b/c/g");
      expect(parse("g/").withBase(base).toString()).toBe("http://a/b/c/g/");
      expect(parse("/g").withBase(base).toString()).toBe("http://a/g");
      expect(parse("//g").withBase(base).toString()).toBe("http://g");
      expect(parse("?y").withBase(base).toString()).toBe("http://a/b/c/d;p?y");
      expect(parse("g?y").withBase(base).toString()).toBe("http://a/b/c/g?y");
      expect(parse("#s").withBase(base).toString()).toBe(
        "http://a/b/c/d;p?q#s",
      );
      expect(parse("g#s").withBase(base).toString()).toBe("http://a/b/c/g#s");
      expect(parse("g?y#s").withBase(base).toString()).toBe(
        "http://a/b/c/g?y#s",
      );
      expect(parse(";x").withBase(base).toString()).toBe("http://a/b/c/;x");
      expect(parse("g;x").withBase(base).toString()).toBe("http://a/b/c/g;x");
      expect(parse("g;x?y#s").withBase(base).toString()).toBe(
        "http://a/b/c/g;x?y#s",
      );
      expect(parse("").withBase(base).toString()).toBe("http://a/b/c/d;p?q");
      expect(parse("../").withBase(base).toString()).toBe("http://a/b/");
      expect(parse("../g").withBase(base).toString()).toBe("http://a/b/g");
      expect(parse("../../").withBase(base).toString()).toBe("http://a/");
      expect(parse("../../g").withBase(base).toString()).toBe("http://a/g");
    });
  });

  describe("RFC 3986 Section 5.4.2 — Weird cases", () => {
    it("Too many '..'", () => {
      expect(parse("../../../g").withBase(base).toString()).toBe("http://a/g");
      expect(parse("../../../../g").withBase(base).toString()).toBe(
        "http://a/g",
      );
    });

    it("Path with leading slash", () => {
      expect(parse("/./g").withBase(base).toString()).toBe("http://a/g");
      expect(parse("/../g").withBase(base).toString()).toBe("http://a/g");
    });

    it("Dots in path component", () => {
      expect(parse("g.").withBase(base).toString()).toBe("http://a/b/c/g.");
      expect(parse(".g").withBase(base).toString()).toBe("http://a/b/c/.g");
      expect(parse("..g").withBase(base).toString()).toBe("http://a/b/c/..g");
    });
  });

  it("throws if base URI is relative", () => {
    const relative = parse("../foo");
    expect(() => parse("bar").withBase(relative)).toThrow(
      "Base URI must be absolute!",
    );
  });

  it("resolves with authority in reference", () => {
    const ref = parse("//other.com/path");
    const resolved = ref.withBase(base);
    expect(resolved.toString()).toBe("http://other.com/path");
  });

  it("preserves fragment from reference", () => {
    expect(parse("g#myfrag").withBase(base).toString()).toBe(
      "http://a/b/c/g#myfrag",
    );
  });

  it("absolute URI is not changed by resolving against base", () => {
    expect(parse("ftp://ftp.example.com/file").withBase(base).toString()).toBe(
      "ftp://ftp.example.com/file",
    );
  });

  it("resolves relative path against base with empty path and authority", () => {
    expect(parse("foo").withBase(parse("http://host")).toString()).toBe(
      "http://host/foo",
    );
  });
});

describe("URI.relativeTo", () => {
  it("returns same URI if schemes differ", () => {
    const a = parse("http://example.com/path");
    const b = parse("https://example.com/path");
    expect(a.relativeTo(b).toString()).toBe("http://example.com/path");
  });

  it("returns same URI if authorities differ", () => {
    expect(
      parse("http://a.com/path")
        .relativeTo(parse("http://b.com/path"))
        .toString(),
    ).toBe("http://a.com/path");
    expect(
      parse("file://h/foo").relativeTo(parse("file:///foo")).toString(),
    ).toBe("file://h/foo");
  });

  it("throws if either URI is relative", () => {
    const abs = parse("http://example.com/a");
    const rel = parse("/foo");
    expect(() => rel.relativeTo(abs)).toThrow("Both URIs must be absolute!");
    expect(() => abs.relativeTo(rel)).toThrow("Both URIs must be absolute!");
  });

  it("same path and same query => fragment only", () => {
    expect(
      parse("http://h/p?q#f").relativeTo(parse("http://h/p?q")).toString(),
    ).toBe("#f");
  });

  it("same path and same query, no fragment => empty", () => {
    expect(
      parse("http://h/p?q").relativeTo(parse("http://h/p?q")).toString(),
    ).toBe("");
  });

  it("same path, different query => query relative", () => {
    expect(
      parse("http://h/p?a=1").relativeTo(parse("http://h/p?b=2")).toString(),
    ).toBe("?a=1");
  });

  it("no query but base has query => must include path (or authority, if the path is empty)", () => {
    // To prevent inheriting the query from the base, the relative URI must contain the path or authority.
    expect(
      parse("http://h/p#frag").relativeTo(parse("http://h/p?q")).toString(),
    ).toBe("/p#frag");
    expect(
      parse("http://h#frag").relativeTo(parse("http://h?q")).toString(),
    ).toBe("//h#frag");
    expect(parse("http://h").relativeTo(parse("http://h/p")).toString()).toBe(
      "//h",
    );
    expect(parse("http://h/").relativeTo(parse("http://h/p")).toString()).toBe(
      "./",
    );
    expect(parse("http://h").relativeTo(parse("http://h/p?q")).toString()).toBe(
      "//h",
    );
    expect(
      parse("http://h//").relativeTo(parse("http://h//?q")).toString(),
    ).toBe("//h//");
  });

  it("sibling paths", () => {
    const a = parse("http://h/a/b/other.txt");
    const b = parse("http://h/a/b/file.txt");
    expect(a.relativeTo(b).toString()).toBe("other.txt");
  });

  it("child path", () => {
    const a = parse("http://h/a/b/c/d.txt");
    const b = parse("http://h/a/b/x.txt");
    expect(a.relativeTo(b).toString()).toBe("c/d.txt");
  });

  it("parent path (one level up)", () => {
    const a = parse("http://h/a/file.txt");
    const b = parse("http://h/a/b/file.txt");
    expect(a.relativeTo(b).toString()).toBe("../file.txt");
  });

  it("parent path (two levels up)", () => {
    const a = parse("http://h/a/file.txt");
    const b = parse("http://h/a/b/c/file.txt");
    expect(a.relativeTo(b).toString()).toBe("../../file.txt");
  });

  it("completely different paths", () => {
    const a = parse("http://h/x/y/z.txt");
    const b = parse("http://h/a/b/c.txt");
    expect(a.relativeTo(b).toString()).toBe("../../x/y/z.txt");
  });

  it("prefixes with ./ when first component contains colon", () => {
    // Both share root, so no ".." prefix — first component is "foo:bar" which contains ":"
    const a = parse("http://h/foo:bar/baz");
    const b = parse("http://h/file");
    const rel = a.relativeTo(b);
    expect(rel.toString()).toBe("./foo:bar/baz");
  });

  it("does not prefix ./ when .. segments come first even if later component has colon", () => {
    const a = parse("http://h/foo:bar/baz");
    const b = parse("http://h/other/file");
    const rel = a.relativeTo(b);
    // First component is ".." not "foo:bar", so no ./ prefix
    expect(rel.toString()).toBe("../foo:bar/baz");
  });

  it("prefixes with ./ when relative path starts with empty component", () => {
    // This happens when both paths share all segments except the last
    // and the result starts with an empty string (edge case with root paths)
    const a = parse("http://h/file.txt");
    const b = parse("http://h/other.txt");
    expect(a.relativeTo(b).toString()).toBe("file.txt");
  });

  it("preserves query in relative result", () => {
    const a = parse("http://h/a/other.txt?q=1");
    const b = parse("http://h/a/file.txt");
    expect(a.relativeTo(b).toString()).toBe("other.txt?q=1");
  });

  it("preserves fragment in relative result", () => {
    const a = parse("http://h/a/other.txt#sec");
    const b = parse("http://h/a/file.txt");
    expect(a.relativeTo(b).toString()).toBe("other.txt#sec");
  });

  it("preserves both query and fragment", () => {
    const a = parse("http://h/a/other.txt?q=1#sec");
    const b = parse("http://h/a/file.txt");
    expect(a.relativeTo(b).toString()).toBe("other.txt?q=1#sec");
  });
});

describe("withBase and relativeTo roundtrip", () => {
  const base = parse("http://example.com/a/b/c.txt");

  const cases = [
    "http://example.com/a/b/d.txt",
    "http://example.com/a/x/y.txt",
    "http://example.com/z.txt",
    "http://example.com/a/b/c/d/e.txt",
    "http://example.com/a/b/c.txt?q=1",
    "http://example.com/a/b/c.txt#frag",
    "http://example.com/a/b/c.txt?q=1#frag",
  ];

  for (const target of cases) {
    it(`roundtrips: ${target}`, () => {
      const t = parse(target);
      const rel = t.relativeTo(base);
      const resolved = rel.withBase(base);
      expect(resolved.toString()).toBe(target);
    });
  }
});

describe("uriBasename", () => {
  it("returns the last path component", () => {
    expect(uriBasename(parse("http://h/a/b/file.txt"))).toBe("file.txt");
  });

  it("returns the last component for trailing slash", () => {
    expect(uriBasename(parse("http://h/a/b/dir/"))).toBe("dir");
  });

  it("returns decoded component", () => {
    expect(uriBasename(parse("http://h/a/my%20file.txt"))).toBe("my file.txt");
  });

  it("returns empty string for root path", () => {
    expect(uriBasename(parse("http://h/"))).toBe("");
  });

  it("returns empty string for empty path", () => {
    expect(uriBasename(parse("http://h"))).toBe("");
  });

  it("returns basename for file URI", () => {
    expect(uriBasename(parse("file:///Users/test/doc.pen"))).toBe("doc.pen");
  });

  it("returns basename for relative path", () => {
    expect(uriBasename(parse("../foo/bar.txt"))).toBe("bar.txt");
  });

  it("returns single filename", () => {
    expect(uriBasename(parse("file.txt"))).toBe("file.txt");
  });

  it("handles multiple trailing slashes", () => {
    expect(uriBasename(parse("http://h/a/b//"))).toBe("b");
  });

  it("decodes complex percent-encoding", () => {
    expect(uriBasename(parse("http://h/%E4%B8%AD%E6%96%87.txt"))).toBe(
      "中文.txt",
    );
  });
});

describe("uriDisplayString", () => {
  it("returns decoded path for file: URIs", () => {
    expect(uriDisplayString(parse("file:///Users/test/my%20file.pen"))).toBe(
      "/Users/test/my file.pen",
    );
  });

  it("returns full URI string for non-file URIs", () => {
    expect(uriDisplayString(parse("https://example.com/path%20here"))).toBe(
      "https://example.com/path%20here",
    );
  });

  it("returns decoded path for file: URI without encoding", () => {
    expect(uriDisplayString(parse("file:///simple/path.txt"))).toBe(
      "/simple/path.txt",
    );
  });

  it("returns toString for http URIs", () => {
    const uri = parse("http://h/p?q#f");
    expect(uriDisplayString(uri)).toBe(uri.toString());
  });

  it("returns toString for relative URIs (no scheme)", () => {
    const uri = parse("../foo/bar");
    expect(uriDisplayString(uri)).toBe("../foo/bar");
  });
});
