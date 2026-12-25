import type { Bounds } from "@ha/shared";
import { bytesFromBase64, bytesToBase64 } from "@ha/shared/base64";

export interface PageImageDecodeOptions {
  /** Base64-encoded source bytes. */
  bytes: string;
  mime: string;
}

export type PageImageDecodeResult =
  | { width: number; height: number; png: string }
  | { error: string };

/**
 * Decode image bytes with the page's Chromium renderer (which handles
 * AVIF/HEIC/ICO and anything else Blink decodes) and re-encode as PNG.
 */
export async function decodeImage(
  options: PageImageDecodeOptions,
): Promise<PageImageDecodeResult> {
  try {
    const array = bytesFromBase64(options.bytes);
    const blob = new Blob([array], { type: options.mime });
    const bitmap = await createImageBitmap(blob);
    const canvas = new OffscreenCanvas(bitmap.width, bitmap.height);
    const ctx = canvas.getContext("2d");
    if (!ctx) throw new Error("2d context unavailable");
    ctx.drawImage(bitmap, 0, 0);
    const encoded = await canvas.convertToBlob({ type: "image/png" });
    const out = new Uint8Array(await encoded.arrayBuffer());
    return {
      width: bitmap.width,
      height: bitmap.height,
      png: bytesToBase64(out),
    };
  } catch (error) {
    return { error: String(error) };
  }
}

export interface PageImageOpenOptions {
  /** Base64-encoded source bytes. */
  bytes: string;
  mime: string;
}

export type PageImageOpenResult =
  | { id: number; width: number; height: number }
  | { error: string };

export interface PageImageTileOptions {
  id: number;
  /** Decoded-pixel crop. */
  crop: Bounds;
  filter?: string;
}

export type PageImageTileResult = { png: string } | { error: string };

const openImages = new Map<number, { image: HTMLImageElement; url: string }>();
let nextImageId = 1;

// decode() never settles in a document that is never rendered, which is what
// the extension's offscreen document is; the load event fires there normally.
function imageLoaded(image: HTMLImageElement): Promise<void> {
  if (image.complete) {
    return Promise.resolve();
  }
  return new Promise((resolve, reject) => {
    image.addEventListener("load", () => resolve(), { once: true });
    image.addEventListener(
      "error",
      () => reject(new Error("The image failed to load.")),
      { once: true },
    );
  });
}

/**
 * Decode image bytes into an `<img>` (unlike `createImageBitmap` this handles
 * SVG) and keep it alive for `renderImageTile` until `closeImage`. The bytes
 * cross into this context once; tile renders reference the image by id.
 */
export async function openImage(
  options: PageImageOpenOptions,
): Promise<PageImageOpenResult> {
  const blob = new Blob([bytesFromBase64(options.bytes)], {
    type: options.mime,
  });
  const url = URL.createObjectURL(blob);
  try {
    const image = new Image();
    image.src = url;
    await imageLoaded(image);
    const width = image.naturalWidth;
    const height = image.naturalHeight;
    if (!(width > 0) || !(height > 0)) {
      throw new Error("The image has no intrinsic size.");
    }
    const id = nextImageId++;
    openImages.set(id, { image, url });
    return { id, width, height };
  } catch (error) {
    URL.revokeObjectURL(url);
    return { error: String(error) };
  }
}

export async function renderImageTile(
  options: PageImageTileOptions,
  targetDocument: Document = document,
): Promise<PageImageTileResult> {
  try {
    const entry = openImages.get(options.id);
    if (!entry) {
      throw new Error("The image handle is not open.");
    }
    const crop = options.crop;
    const width = Math.max(1, Math.round(crop.width));
    const height = Math.max(1, Math.round(crop.height));
    const canvas = targetDocument.createElement("canvas");
    canvas.width = width;
    canvas.height = height;
    const context = canvas.getContext("2d");
    if (!context) {
      throw new Error("Canvas 2D is unavailable.");
    }
    if (options.filter) {
      context.filter = options.filter;
    }
    context.drawImage(
      entry.image,
      crop.x,
      crop.y,
      crop.width,
      crop.height,
      0,
      0,
      width,
      height,
    );
    const png = await new Promise<Blob>((resolve, reject) => {
      canvas.toBlob(
        (encoded) =>
          encoded
            ? resolve(encoded)
            : reject(new Error("PNG encoding failed.")),
        "image/png",
      );
    });
    return { png: bytesToBase64(new Uint8Array(await png.arrayBuffer())) };
  } catch (error) {
    return { error: String(error) };
  }
}

export function closeImage(options: { id: number }): void {
  const entry = openImages.get(options.id);
  if (entry) {
    openImages.delete(options.id);
    URL.revokeObjectURL(entry.url);
  }
}

/**
 * Inline `<use>` references in standalone SVG markup, resolving external
 * sprite-sheet hrefs against the fetched `sprites` texts. Returns the input
 * markup unchanged when expansion fails.
 */
export function expandSvgUsesInMarkup(
  markup: string,
  sprites: [url: string, text: string][],
  baseUrl: string,
): string {
  try {
    const spriteDocs = new Map<string, Document>();
    for (const [url, text] of sprites) {
      try {
        const parsed = new DOMParser().parseFromString(text, "image/svg+xml");
        if (parsed.documentElement) spriteDocs.set(url, parsed);
      } catch {}
    }
    const doc = new DOMParser().parseFromString(markup, "image/svg+xml");
    const root = doc.documentElement;
    if (!root || String(root.nodeName).toLowerCase() !== "svg") return markup;
    const resolveTarget = (href: string): Element | null => {
      if (href.startsWith("#")) {
        return root.querySelector(href) || doc.getElementById(href.slice(1));
      }
      const hash = href.indexOf("#");
      if (hash < 0 || !baseUrl) return null;
      try {
        const url = new URL(href.slice(0, hash), baseUrl).href;
        const id = decodeURIComponent(href.slice(hash + 1));
        const sprite = spriteDocs.get(url);
        return sprite ? sprite.getElementById(id) : null;
      } catch {
        return null;
      }
    };
    const copyUseAttributes = (use: Element, el: Element) => {
      for (const attr of [...use.attributes]) {
        if (attr.name === "href" || attr.name.endsWith(":href")) continue;
        el.setAttribute(attr.name, attr.value);
      }
    };
    // Repeat until stable — nested <use> inside previously expanded targets.
    for (let pass = 0; pass < 8; pass++) {
      const uses = [...root.querySelectorAll("use")];
      if (uses.length === 0) break;
      let expanded = 0;
      for (const use of uses) {
        const href =
          use.getAttribute("href") ||
          use.getAttributeNS("http://www.w3.org/1999/xlink", "href") ||
          "";
        if (!href) continue;
        const target = resolveTarget(href);
        if (!target || target === use || target.contains(use)) continue;
        const tag = target.localName.toLowerCase();
        const viewBox = target.getAttribute("viewBox");
        if ((tag === "symbol" || tag === "svg") && viewBox) {
          // The symbol's viewBox maps it into the <use> viewport; a bare <g>
          // would keep the symbol's intrinsic coordinates.
          const nested = doc.createElementNS(
            "http://www.w3.org/2000/svg",
            "svg",
          );
          nested.setAttribute("viewBox", viewBox);
          copyUseAttributes(use, nested);
          const aspect = target.getAttribute("preserveAspectRatio");
          if (aspect) nested.setAttribute("preserveAspectRatio", aspect);
          for (const child of target.childNodes) {
            nested.appendChild(child.cloneNode(true));
          }
          use.replaceWith(nested);
        } else if (
          tag === "g" ||
          tag === "svg" ||
          tag === "symbol" ||
          tag === "a" ||
          tag === "defs"
        ) {
          const group = doc.createElementNS("http://www.w3.org/2000/svg", "g");
          copyUseAttributes(use, group);
          for (const child of target.childNodes) {
            group.appendChild(child.cloneNode(true));
          }
          use.replaceWith(group);
        } else {
          // Leaf geometry has no children to clone. Paint/clip go on the
          // clone itself: a wrapping <g> would hide clip-path from the
          // converter, since clip-path does not inherit.
          const leaf = target.cloneNode(true);
          if (leaf instanceof Element) {
            leaf.removeAttribute("id");
            copyUseAttributes(use, leaf);
          }
          use.replaceWith(leaf);
        }
        expanded++;
      }
      if (expanded === 0) break;
    }
    // Drop any <use> we still couldn't resolve so converters don't choke.
    for (const use of [...root.querySelectorAll("use")]) use.remove();
    if (!root.getAttribute("xmlns")) {
      root.setAttribute("xmlns", "http://www.w3.org/2000/svg");
    }
    return new XMLSerializer().serializeToString(root);
  } catch {
    return markup;
  }
}
