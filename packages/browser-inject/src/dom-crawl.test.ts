import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { crawlDom } from "./dom-crawl";
import type { DomPicker } from "./dom-picker";
import { DOM_STYLE_KEY_CONFIG } from "./dom-style-keys";
import { PAGE_API_SOURCE, pageApiCall } from "./page-api-source";
import { preScrollPage } from "./page-pre-scroll";

vi.mock("./page-pre-scroll", () => ({ preScrollPage: vi.fn() }));

describe("crawl preparation", () => {
  const body = {
    isConnected: true,
    tagName: "BODY",
    hasAttribute: () => false,
    scrollHeight: 2400,
    offsetHeight: 2400,
    clientHeight: 800,
  };

  beforeEach(() => {
    vi.mocked(preScrollPage).mockReset().mockResolvedValue(undefined);
    vi.stubGlobal("document", {
      body,
      documentElement: body,
      styleSheets: [],
    });
    vi.stubGlobal("window", { innerWidth: 1200, innerHeight: 800 });
    vi.stubGlobal("location", { href: "https://example.com" });
    vi.stubGlobal(
      "getComputedStyle",
      vi.fn(() => ({
        display: "none",
        backgroundColor: "rgb(255, 255, 255)",
      })),
    );
  });

  afterEach(() => vi.unstubAllGlobals());

  it("waits for pre-scrolling before reading the full-page layout", async () => {
    let finishPreparation: (() => void) | undefined;
    vi.mocked(preScrollPage).mockImplementation(
      () =>
        new Promise<undefined>((resolve) => {
          finishPreparation = () => resolve(undefined);
        }),
    );
    const pending = crawlDom(DOM_STYLE_KEY_CONFIG);
    expect(preScrollPage).toHaveBeenCalledOnce();
    expect(getComputedStyle).not.toHaveBeenCalled();

    finishPreparation?.();
    const snapshot = await pending;
    expect(getComputedStyle).toHaveBeenCalled();
    expect(snapshot.documentHeight).toBe(2400);
  });

  it("follows @import chains inside cross-origin stylesheets", async () => {
    const sheets: Record<string, string> = {
      "https://cdn.example.com/static/assets/css/common.css":
        "@import url(fonts.css);\nbody { margin: 0 }",
      "https://cdn.example.com/static/v2/css/fonts.css":
        '@import "more.css";\n@font-face { font-family: TVSansScreen; font-weight: 500; src: url(../fonts/tv.woff2) format("woff2"); }',
      "https://cdn.example.com/static/v2/css/more.css":
        "@import url(https://cdn.example.com/static/assets/css/common.css);\n@font-face { font-family: Deep; src: url(deep.woff2); }",
    };
    const redirects: Record<string, string> = {
      "https://cdn.example.com/static/assets/css/common.css":
        "https://cdn.example.com/static/v2/css/common.css",
    };
    const fetched: string[] = [];
    vi.stubGlobal(
      "fetch",
      vi.fn(async (url: string) => {
        fetched.push(url);
        const text = sheets[url];
        if (text === undefined) {
          return new Response(null, { status: 404 });
        }
        const response = new Response(text);
        Object.defineProperty(response, "url", {
          value: redirects[url] ?? url,
        });
        return response;
      }),
    );
    const fontFaceRule = (block: string) => {
      const declaration = (name: string) =>
        block.match(new RegExp(`${name}\\s*:\\s*([^;}]+)`))?.[1].trim() ?? "";
      return { type: 5, style: { getPropertyValue: declaration } };
    };
    vi.stubGlobal(
      "CSSStyleSheet",
      class {
        cssRules: unknown[] = [];
        replaceSync(text: string) {
          this.cssRules = [...text.matchAll(/@font-face\s*{([^}]*)}/g)].map(
            (match) => fontFaceRule(match[1]),
          );
        }
      },
    );
    vi.stubGlobal("document", {
      body,
      documentElement: body,
      styleSheets: [
        {
          href: "https://cdn.example.com/static/assets/css/common.css",
          get cssRules(): CSSRuleList {
            throw new DOMException("blocked", "SecurityError");
          },
        },
      ],
    });

    const snapshot = await crawlDom(DOM_STYLE_KEY_CONFIG);

    expect(fetched).toEqual([
      "https://cdn.example.com/static/assets/css/common.css",
      "https://cdn.example.com/static/v2/css/fonts.css",
      "https://cdn.example.com/static/v2/css/more.css",
    ]);
    expect(snapshot.fontFaces).toEqual([
      {
        family: "TVSansScreen",
        src: 'url("https://cdn.example.com/static/v2/fonts/tv.woff2") format("woff2")',
        weight: "500",
        style: undefined,
      },
      {
        family: "Deep",
        src: 'url("https://cdn.example.com/static/v2/css/deep.woff2")',
        weight: undefined,
        style: undefined,
      },
    ]);
  });

  it.each(["element", "body", "detached"])(
    "uses the existing full-page decision for a %s selection",
    async (kind) => {
      const selected =
        kind === "body"
          ? body
          : { ...body, tagName: "DIV", isConnected: kind !== "detached" };
      const picker = {
        selected,
        hideOverlay: vi.fn(),
        showOverlay: vi.fn(),
      } as unknown as DomPicker;
      await crawlDom(DOM_STYLE_KEY_CONFIG, undefined, picker);
      expect(preScrollPage).toHaveBeenCalledTimes(kind === "element" ? 0 : 1);
    },
  );
});

describe("page API crawl", () => {
  it("bundles the typed crawler behind the page API", () => {
    expect(PAGE_API_SOURCE).toContain("async function crawlDom");
    expect(pageApiCall("crawl")).toBe("window.__pencil.crawl()");
    expect(() => new Function(PAGE_API_SOURCE)).not.toThrow();
  });

  it("injects the shared style key whitelist", () => {
    expect(PAGE_API_SOURCE).toContain('"marginTop"');
    expect(PAGE_API_SOURCE).toContain('"textDecoration"');
    expect(PAGE_API_SOURCE).toContain("config.styleKeys");
    expect(PAGE_API_SOURCE).toContain("config.textStyleKeys");
  });

  it("reports when its node cap truncates a capture", () => {
    expect(PAGE_API_SOURCE).toContain("truncated = true");
    expect(PAGE_API_SOURCE).toContain("truncated: truncated || void 0");
  });

  it("captures the scroll height for long whole-page imports", () => {
    expect(PAGE_API_SOURCE).toContain("documentHeight");
    expect(PAGE_API_SOURCE).toContain("documentElement.scrollHeight");
    expect(PAGE_API_SOURCE).toContain("document.body.scrollHeight");
    expect(PAGE_API_SOURCE).toContain(
      "documentHeight > window.innerHeight ? round2(documentHeight) : void 0",
    );
  });

  it("omits picker chrome from the DOM snapshot", () => {
    expect(PAGE_API_SOURCE).toContain('el.hasAttribute("data-pencil-picker")');
  });

  it("recovers font faces from imported and cross-origin stylesheets", () => {
    expect(PAGE_API_SOURCE).toContain("rule.styleSheet.cssRules");
    expect(PAGE_API_SOURCE).toContain("blockedStyleSheetUrls");
    expect(PAGE_API_SOURCE).toContain("await fetch(url, {");
    expect(PAGE_API_SOURCE).toContain("collectFontFaces(sheet.cssRules");
    expect(PAGE_API_SOURCE).toContain(
      "importedStyleSheetUrls(external.text, external.url)",
    );
  });

  it("bounds every crawl-time fetch so a stalled response cannot hang", () => {
    const timedOut = PAGE_API_SOURCE.match(
      /AbortSignal\.timeout\(CRAWL_FETCH_TIMEOUT_MS\)/g,
    );
    expect(timedOut).toHaveLength(2);
  });

  it("stacks block pseudo icons outside their host label", () => {
    expect(PAGE_API_SOURCE).toContain('if (cs.display === "block")');
    expect(PAGE_API_SOURCE).toContain("content.top + marginTop + insetY");
    expect(PAGE_API_SOURCE).toContain(
      "content.bottom - marginBottom - boxH + insetY",
    );
  });

  it("does not let decorative in-flow pseudo bars block text flattening", () => {
    expect(PAGE_API_SOURCE).toContain("function isInFlowIconPseudo");
    expect(PAGE_API_SOURCE).toContain("hasInFlowIconPseudo");
    expect(PAGE_API_SOURCE).not.toContain("hasInFlowPseudo =");
  });

  it("keeps descendants of scrolled fixed elements in viewport coordinates", () => {
    expect(PAGE_API_SOURCE).toContain("function normalizeFixedDescendants");
    expect(PAGE_API_SOURCE).toContain("rect.x = round2(rect.x - dx)");
    expect(PAGE_API_SOURCE).toContain('style.position === "fixed"');
    expect(PAGE_API_SOURCE).toContain("normalizeFixedDescendants(finished)");
  });

  it("promotes children of transformed tracks parked off-screen", () => {
    expect(PAGE_API_SOURCE).toContain("promoteVisibleDescendants");
    expect(PAGE_API_SOURCE).toContain(
      "pageRect.x + pageRect.w <= 0 || pageRect.y + pageRect.h <= 0",
    );
    expect(PAGE_API_SOURCE).toContain("clipsOverflow(el, style)");
  });

  it("keeps out-of-flow descendants that escape a collapsed clipper", () => {
    expect(PAGE_API_SOURCE).toContain("const promoteEscapingDescendants = (");
    expect(PAGE_API_SOURCE).toContain('position === "fixed" ? fixedEscapes :');
    expect(PAGE_API_SOURCE).toContain(
      'position === "absolute" ? absEscapes : false',
    );
    expect(PAGE_API_SOURCE).toContain(
      'style.display !== "contents" && clipsOverflow(el, style)',
    );
  });

  it("keeps a body root when a collapsed body promotes its children", () => {
    expect(PAGE_API_SOURCE).toContain(
      'wholePage && built && built.tag !== "body"',
    );
    expect(PAGE_API_SOURCE).toContain("children: [built]");
  });

  it("promotes descendants through display:contents overflow wrappers", () => {
    expect(PAGE_API_SOURCE).toContain('style.display !== "contents"');
  });

  it("bakes CSS color filters like invert onto replaced elements", () => {
    expect(PAGE_API_SOURCE).toContain("function bakeImageColorFilter");
    expect(PAGE_API_SOURCE).toContain("function applyColorFilters");
    expect(PAGE_API_SOURCE).toContain("context.filter = filterCss");
    expect(PAGE_API_SOURCE).toContain('"invert"');
    expect(PAGE_API_SOURCE).toContain("stripColorFilters");
  });

  it("captures mask-image icons for vector import", () => {
    expect(PAGE_API_SOURCE).toContain("function readMaskImage");
    expect(PAGE_API_SOURCE).toContain('getPropertyValue("mask-image")');
    expect(PAGE_API_SOURCE).toContain("(?:\\?|&)image=");
    expect(PAGE_API_SOURCE).toContain("data:image/svg+xml");
    expect(PAGE_API_SOURCE).toContain("collectMaskNodes");
    expect(PAGE_API_SOURCE).toContain('credentials: "same-origin"');
    expect(PAGE_API_SOURCE).toContain(
      "path|rect|circle|ellipse|line|polyline|polygon|text|image|use",
    );
    expect(PAGE_API_SOURCE).toContain("function consumeEscapedCodePoint");
    expect(PAGE_API_SOURCE).toMatch(
      /maybeMarkMaskPaint\(\s*node,\s*el,\s*cs,\s*r\s*\)/,
    );
  });
});
