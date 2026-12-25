import { type DomSnapshot, decodeDataUriText, isSvgUrl } from "@ha/shared";
import { forEachSnapshotNode } from "./snapshot-nodes.js";
import { looksLikeSvgText } from "./svg-detector.js";

/**
 * Inline `data:` SVG `imageSrc` values (e.g. `<video poster>` data URIs) as
 * `svgSource` so the importer vectorizes them — Skia cannot render SVG image
 * fills, and asset collection deliberately skips `data:` URIs. `imageSrc` is
 * kept as the fallback when vectorization fails.
 */
export function inlineSvgDataUriImages(snapshot: DomSnapshot): void {
  forEachSnapshotNode(snapshot.root, (node) => {
    if (
      !node.imageSrc?.startsWith("data:") ||
      node.svgSource ||
      !isSvgUrl(node.imageSrc)
    ) {
      return;
    }
    const markup = decodeDataUriText(node.imageSrc);
    if (markup && looksLikeSvgText(markup)) {
      node.svgSource = markup;
    }
  });
}
