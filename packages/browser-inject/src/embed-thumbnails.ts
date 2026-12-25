import type { DomSnapshot, DomSnapshotNode } from "@ha/shared";
import { forEachSnapshotNode } from "./snapshot-nodes.js";

// YouTube posters are resolved during the crawl; Vimeo requires oEmbed.
export function vimeoOEmbedUrl(embedSrc: string): string | undefined {
  try {
    const url = new URL(embedSrc);
    const id = url.pathname.match(/\/video\/(\d+)/)?.[1];
    return id
      ? `https://vimeo.com/api/oembed.json?url=${encodeURIComponent(`https://vimeo.com/${id}`)}`
      : undefined;
  } catch {
    return undefined;
  }
}

/**
 * Resolve cross-origin `<iframe>` embed posters (Vimeo oEmbed, etc.) into
 * `imageSrc`. Iframes are not compositor-screenshotted — stacked overlays (sticky
 * headers, hero text) would paint into the capture region.
 */
export async function resolveEmbedThumbnails(
  snapshot: DomSnapshot,
  fetchThumbnailUrl: (embedSrc: string) => Promise<string | undefined>,
  concurrency = 6,
): Promise<void> {
  const targets: DomSnapshotNode[] = [];
  forEachSnapshotNode(snapshot.root, (node) => {
    if (node.embedSrc && !node.imageSrc) {
      targets.push(node);
    }
  });

  let next = 0;
  const worker = async () => {
    while (next < targets.length) {
      const node = targets[next++];
      const thumb = await fetchThumbnailUrl(node.embedSrc as string);
      if (thumb) {
        node.imageSrc = thumb;
      }
    }
  };
  await Promise.all(
    Array.from({ length: Math.min(concurrency, targets.length) }, worker),
  );
}
