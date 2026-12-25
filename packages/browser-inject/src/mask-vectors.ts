import type { DomSnapshot, DomSnapshotNode } from "@ha/shared";
import { forEachSnapshotNode } from "./snapshot-nodes.js";
import { looksLikeSvgText } from "./svg-detector.js";

/**
 * Fetch `mask-image` URLs the crawler could not read in-page (CORS/CSP) and
 * inline vector masks as `svgSource`. Prefer vector masks; raster or failed
 * masks keep their screenshot fallback. Fetching is the host's: it must
 * bypass the page's CORS/CSP.
 */
export async function resolveMaskVectors(
  snapshot: DomSnapshot,
  fetchSvgMarkup: (url: string) => Promise<string | undefined>,
  concurrency = 6,
): Promise<void> {
  const byUrl = new Map<string, DomSnapshotNode[]>();
  forEachSnapshotNode(snapshot.root, (node) => {
    if (node.maskSrc && !node.svgSource) {
      const nodes = byUrl.get(node.maskSrc);
      if (nodes) {
        nodes.push(node);
      } else {
        byUrl.set(node.maskSrc, [node]);
      }
    }
  });

  const entries = [...byUrl];
  let next = 0;
  const worker = async () => {
    while (next < entries.length) {
      const [url, nodes] = entries[next++];
      const markup = await fetchSvgMarkup(url);
      if (!markup || !looksLikeSvgText(markup)) {
        continue;
      }
      for (const node of nodes) {
        node.svgSource = markup;
        delete node.captureRect;
        delete node.rasterize;
      }
    }
  };
  await Promise.all(
    Array.from({ length: Math.min(concurrency, entries.length) }, worker),
  );
}
