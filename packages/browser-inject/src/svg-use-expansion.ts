import type { DomSnapshot, DomSnapshotNode } from "@ha/shared";
import { forEachSnapshotNode } from "./snapshot-nodes.js";

const SVG_USE_HREF = /<use\b[^>]*\b(?:xlink:)?href\s*=\s*["']([^"']+)["']/gi;
const EXTERNAL_SVG_USE = /(?:xlink:)?href\s*=\s*["'][^"'#\s]+#/i;

export function markupHasSvgUse(markup: string): boolean {
  return /<use\b/i.test(markup);
}

/** Absolute URLs of the sheets referenced by `<use href="sheet.svg#id">`. */
export function collectSvgUseSheetUrls(
  markup: string,
  baseUrl: string | undefined,
): string[] {
  if (!baseUrl) {
    return [];
  }
  const urls = new Set<string>();
  for (const [, href] of markup.matchAll(SVG_USE_HREF)) {
    const hash = href.indexOf("#");
    if (hash <= 0 || href.startsWith("data:")) {
      continue;
    }
    try {
      urls.add(new URL(href.slice(0, hash), baseUrl).href);
    } catch {
      // Not a resolvable reference; the <use> stays unexpanded.
    }
  }
  return [...urls];
}

/**
 * Fetch the sprite sheets a markup's `<use>`s reference, keyed by absolute
 * URL. Fetching is the host's: it must bypass the page's CORS/CSP (desktop
 * uses the page session, the extension its host permissions).
 */
export async function fetchSvgSpriteSheets(
  markup: string,
  baseUrl: string | undefined,
  fetchText: (url: string) => Promise<string | undefined>,
): Promise<[url: string, text: string][]> {
  const sheets: [string, string][] = [];
  await Promise.all(
    collectSvgUseSheetUrls(markup, baseUrl).map(async (url) => {
      try {
        const text = await fetchText(url);
        if (text) {
          sheets.push([url, text]);
        }
      } catch {
        // The <use> stays unexpanded.
      }
    }),
  );
  return sheets;
}

/**
 * Inline external sprite `<use href="sprite.svg#id">` references in captured
 * `svgSource`. The crawler resolves same-document uses itself but cannot fetch
 * other documents from the page (CORS/CSP), so those are left for this pass.
 */
export async function resolveExternalSvgUses(
  snapshot: DomSnapshot,
  expand: (markup: string) => Promise<string>,
  concurrency = 6,
): Promise<void> {
  const nodes: DomSnapshotNode[] = [];
  forEachSnapshotNode(snapshot.root, (node) => {
    if (
      node.svgSource &&
      markupHasSvgUse(node.svgSource) &&
      EXTERNAL_SVG_USE.test(node.svgSource)
    ) {
      nodes.push(node);
    }
  });

  let next = 0;
  const worker = async () => {
    while (next < nodes.length) {
      const node = nodes[next++];
      if (node.svgSource) {
        node.svgSource = await expand(node.svgSource);
      }
    }
  };
  await Promise.all(
    Array.from({ length: Math.min(concurrency, nodes.length) }, worker),
  );
}
