import type {
  CapturedFontFace,
  DomRect,
  DomSnapshot,
  DomSnapshotNode,
} from "@ha/shared";
import {
  getFirstCSSURL,
  splitCSSArguments,
} from "@ha/shared/browser-import/css-url";
import { decodeDataUriText } from "@ha/shared/browser-import/data-uri";
import type { ComponentNameResolver } from "./component-name-source.js";
import type { DomPicker } from "./dom-picker.js";
import type { DomStyleKeyConfig } from "./dom-style-keys.js";
import { preScrollPage } from "./page-pre-scroll.js";

const CRAWL_FETCH_TIMEOUT_MS = 15_000;

type CapturedStyle = Record<string, string>;
type StyleLike = CSSStyleDeclaration | CapturedStyle;
type CrawlNode = DomSnapshotNode & { inFlow?: boolean };
type PseudoElement = "::before" | "::after";
type CrawlCssRule = CSSRule &
  Partial<
    Pick<CSSGroupingRule, "cssRules"> &
      Pick<CSSImportRule, "styleSheet"> &
      Pick<CSSFontFaceRule, "style">
  >;

export async function crawlDom(
  config: DomStyleKeyConfig,
  resolver?: ComponentNameResolver,
  picker?: DomPicker,
): Promise<DomSnapshot> {
  const STYLE_KEYS = config.styleKeys;
  const TEXT_STYLE_KEYS = config.textStyleKeys;

  const componentNameFor = (el: Element): string | null =>
    resolver?.resolve(el) ?? null;

  // Nearest-component lookups repeat the parent's name on every child, so
  // record a name only on the element where the component's DOM starts.
  function componentBoundaryName(el: Element): string | null {
    const name = componentNameFor(el);
    if (!name) return null;
    const parent = el.parentElement;
    if (parent && componentNameFor(parent) === name) return null;
    return name;
  }

  const SKIP_TAGS = new Set([
    "script",
    "style",
    "link",
    "meta",
    "head",
    "noscript",
    "template",
    "title",
  ]);
  const RASTER_TAGS = new Set([
    "canvas",
    "svg",
    "video",
    "iframe",
    "object",
    "embed",
  ]);

  let contentLimit: number | undefined;
  let nodeCount = 0;
  const MAX_NODES = 10_000;
  let truncated = false;
  const atNodeCap = () => {
    if (nodeCount < MAX_NODES) return false;
    truncated = true;
    return true;
  };

  const round2 = (n: number) => Math.round(n * 100) / 100;
  const px = (v: string | undefined) => parseFloat(v || "") || 0;

  // Same-origin iframes are walked in place. Their client rects are relative
  // to the frame's own viewport, so while inside one the walk keeps the
  // frame's content-box origin in top-viewport coordinates and adds it to
  // every rect. `position: fixed` inside a frame pins to that frame's box,
  // not the top viewport, so nested frames capture it as `absolute`.
  let frameOrigin = { x: 0, y: 0 };
  let frameDepth = 0;
  const frameDocuments: Document[] = [];

  // Paint/geometry properties that SVG styling drives through CSS (including
  // `var()`, `currentColor`, and stylesheet rules). Inlined as presentation
  // attributes so the captured markup is self-contained once detached.
  const SVG_PAINT_PROPS = [
    "fill",
    "fill-opacity",
    "fill-rule",
    "stroke",
    "stroke-opacity",
    "stroke-width",
    "stroke-linecap",
    "stroke-linejoin",
    "stroke-dasharray",
    "stroke-dashoffset",
    "stop-color",
    "stop-opacity",
    "color",
    "opacity",
  ];

  function inlineSvgPaint(src: Element, dst: Element) {
    if (!dst?.setAttribute) return;
    const cs = getComputedStyle(src);
    for (const prop of SVG_PAINT_PROPS) {
      const value = cs.getPropertyValue(prop);
      if (!value) continue;
      // Keep gradient/pattern references (fill/stroke = url(#id)) as authored;
      // the computed value resolves them to an absolute URL the importer can't
      // match back to the inline def.
      if (
        (prop === "fill" || prop === "stroke") &&
        value.indexOf("url(") !== -1
      ) {
        continue;
      }
      dst.setAttribute(prop, value);
    }
  }

  // Relative <image> hrefs stop resolving once the markup leaves the page, so
  // rewrite them against the document URL.
  function absolutizeSvgImageHrefs(clone: SVGSVGElement) {
    for (const image of clone.querySelectorAll("image")) {
      for (const name of ["href", "xlink:href"]) {
        const value = image.getAttribute(name);
        if (!value || value.startsWith("data:")) continue;
        try {
          image.setAttribute(
            name,
            new URL(value, clone.ownerDocument.baseURI).href,
          );
        } catch (_e) {}
      }
    }
  }

  // User-space viewport of an <svg> for resolving <use> percentage sizes.
  // Prefer viewBox (Lucide-style icons) so nested content stays in user units;
  // fall back to width/height attrs, then the CSS box (Minuta-style sprites
  // with no viewBox on the referencing <svg>).
  function svgUserViewport(svgEl: SVGSVGElement) {
    try {
      const vb = svgEl.viewBox?.baseVal;
      if (vb && vb.width > 0 && vb.height > 0) {
        return { width: vb.width, height: vb.height };
      }
    } catch (_e) {}
    try {
      const w = svgEl.width?.baseVal?.value;
      const h = svgEl.height?.baseVal?.value;
      if (w > 0 && h > 0) return { width: w, height: h };
    } catch (_e) {}
    return {
      width: svgEl.clientWidth || 0,
      height: svgEl.clientHeight || 0,
    };
  }

  function resolveUseLength(attr: string | null, parentSize: number) {
    if (attr == null || attr === "") return parentSize;
    const raw = String(attr).trim();
    if (raw.endsWith("%")) {
      const pct = parseFloat(raw);
      return Number.isFinite(pct) ? (parentSize * pct) / 100 : parentSize;
    }
    const n = parseFloat(raw);
    return Number.isFinite(n) ? n : parentSize;
  }

  // SVG icon libraries commonly keep paths in a document-level <symbol> and
  // render each instance with <use href="#icon">. The referenced symbol is
  // outside the serialized SVG, and our vector converter cannot resolve that
  // detached reference. Replace same-document uses with self-contained markup
  // while the source document (and its symbol table) is still available.
  // External sprite sheets (`<use href="icons.svg#icon">`) are left alone here
  // and resolved by the capture host, which can fetch them past CORS/CSP.
  //
  // A <symbol>/<svg> with a viewBox must become a nested <svg> that carries
  // that viewBox — browsers map the symbol into the <use> viewport (default
  // 100% of the parent). Expanding to a bare <g> keeps path coords at the
  // symbol's intrinsic size (e.g. 710×128 inside a 110×40 logo).
  function expandSvgUses(svgEl: SVGSVGElement, clone: SVGSVGElement) {
    const originalUses = svgEl.querySelectorAll("use");
    const clonedUses = clone.querySelectorAll("use");
    const count = Math.min(originalUses.length, clonedUses.length);
    const parentViewport = svgUserViewport(svgEl);
    for (let i = 0; i < count; i++) {
      const originalUse = originalUses[i];
      const clonedUse = clonedUses[i];
      const href =
        originalUse.getAttribute("href") ||
        originalUse.getAttribute("xlink:href") ||
        "";
      if (!href.startsWith("#")) continue;
      const target = svgEl.ownerDocument.getElementById(
        href.slice(1),
      ) as Element | null;
      if (!target || target === originalUse) continue;

      const tag = (target.localName || "").toLowerCase();
      const viewBox = target.getAttribute("viewBox");
      const hasSymbolViewport =
        (tag === "symbol" || tag === "svg") && !!viewBox;

      if (hasSymbolViewport) {
        const nested = document.createElementNS(
          "http://www.w3.org/2000/svg",
          "svg",
        );
        const width = resolveUseLength(
          originalUse.getAttribute("width"),
          parentViewport.width,
        );
        const height = resolveUseLength(
          originalUse.getAttribute("height"),
          parentViewport.height,
        );
        if (width > 0) nested.setAttribute("width", String(width));
        if (height > 0) nested.setAttribute("height", String(height));
        nested.setAttribute("viewBox", viewBox);
        const aspect = target.getAttribute("preserveAspectRatio");
        if (aspect) nested.setAttribute("preserveAspectRatio", aspect);
        const x = originalUse.getAttribute("x");
        const y = originalUse.getAttribute("y");
        if (x) nested.setAttribute("x", x);
        if (y) nested.setAttribute("y", y);
        const authoredTransform = originalUse.getAttribute("transform");
        if (authoredTransform) {
          nested.setAttribute("transform", authoredTransform);
        }
        inlineSvgPaint(originalUse, nested);
        for (const child of target.childNodes) {
          nested.appendChild(child.cloneNode(true));
        }
        clonedUse.replaceWith(nested);
        continue;
      }

      // Containers clone their children into a <g> carrying the <use> attrs.
      // Leaf geometry (a <path id> referenced directly, as Framer's align icons
      // do) has no children, so cloning children would produce an empty group.
      if (
        tag === "g" ||
        tag === "svg" ||
        tag === "symbol" ||
        tag === "a" ||
        tag === "defs"
      ) {
        const group = document.createElementNS(
          "http://www.w3.org/2000/svg",
          "g",
        );
        for (const attr of clonedUse.attributes) {
          if (attr.name === "href" || attr.name === "xlink:href") continue;
          group.setAttribute(attr.name, attr.value);
        }
        const x = originalUse.getAttribute("x") || "0";
        const y = originalUse.getAttribute("y") || "0";
        const authoredTransform = originalUse.getAttribute("transform") || "";
        if (x !== "0" || y !== "0") {
          group.setAttribute(
            "transform",
            "translate(" +
              x +
              " " +
              y +
              ")" +
              (authoredTransform ? ` ${authoredTransform}` : ""),
          );
        }
        inlineSvgPaint(originalUse, group);
        for (const child of target.childNodes) {
          group.appendChild(child.cloneNode(true));
        }
        clonedUse.replaceWith(group);
        continue;
      }

      // Leaf: clone the element itself and move the <use> paint/clip onto it.
      // Wrapping in a <g> would hide clip-path from the converter, which needs
      // it on the path to detect a self-clipped stroke.
      const leaf = target.cloneNode(true) as Element;
      leaf.removeAttribute("id");
      for (const attr of clonedUse.attributes) {
        if (attr.name === "href" || attr.name === "xlink:href") continue;
        leaf.setAttribute(attr.name, attr.value);
      }
      const x = originalUse.getAttribute("x") || "0";
      const y = originalUse.getAttribute("y") || "0";
      const authoredTransform = originalUse.getAttribute("transform") || "";
      if (x !== "0" || y !== "0" || authoredTransform) {
        const existing = leaf.getAttribute("transform") || "";
        const translate = x !== "0" || y !== "0" ? `translate(${x} ${y})` : "";
        leaf.setAttribute(
          "transform",
          [translate, authoredTransform, existing].filter(Boolean).join(" "),
        );
      }
      inlineSvgPaint(originalUse, leaf);
      clonedUse.replaceWith(leaf);
    }
  }

  // Serialize an inline <svg> with its *computed* paint inlined onto every
  // element, so CSS-driven styling — var()-based fills, currentColor, and
  // stylesheet rules — survives into the vectorized import (the markup no longer
  // depends on ancestor styles once it leaves the page).
  function serializeInlineSvg(svgEl: SVGSVGElement) {
    const clone = svgEl.cloneNode(true) as SVGSVGElement;
    absolutizeSvgImageHrefs(clone);
    inlineSvgPaint(svgEl, clone);
    const originals = svgEl.querySelectorAll("*");
    const clones = clone.querySelectorAll("*");
    const count = Math.min(originals.length, clones.length);
    for (let i = 0; i < count; i++) inlineSvgPaint(originals[i], clones[i]);
    expandSvgUses(svgEl, clone);
    return clone.outerHTML;
  }

  // Grab the current frame of a <video> as a JPEG data URL. Returns "" when no
  // frame is decoded yet (not playing, preload="none") or the video is
  // cross-origin without CORS headers — drawing it taints the canvas and
  // toDataURL throws. Callers fall back to a host-side display screenshot.
  // A WebGL canvas without `preserveDrawingBuffer` reads back as one flat
  // color once its frame has been composited (transparent, or black with
  // `alpha: false`); the host screenshot still has the pixels. Sample a
  // downscaled copy so the readback stays cheap.
  function isBlankCanvas(canvas: HTMLCanvasElement) {
    const probe = document.createElement("canvas");
    probe.width = 10;
    probe.height = 10;
    const ctx = probe.getContext("2d");
    if (!ctx) return false;
    ctx.drawImage(canvas, 0, 0, 10, 10);
    const { data } = ctx.getImageData(0, 0, 10, 10);
    for (let i = 0; i < data.length; i++) {
      if (data[i] !== data[i % 4]) return false;
    }
    return true;
  }

  function captureVideoFrame(video: HTMLVideoElement) {
    try {
      if (video.readyState < 2 || !video.videoWidth || !video.videoHeight) {
        return "";
      }
      const MAX_FRAME_DIMENSION = 2048;
      const scale = Math.min(
        1,
        MAX_FRAME_DIMENSION / Math.max(video.videoWidth, video.videoHeight),
      );
      const canvas = document.createElement("canvas");
      canvas.width = Math.max(1, Math.round(video.videoWidth * scale));
      canvas.height = Math.max(1, Math.round(video.videoHeight * scale));
      const context = canvas.getContext("2d");
      if (!context) return "";
      context.drawImage(video, 0, 0, canvas.width, canvas.height);
      return canvas.toDataURL("image/jpeg", 0.9);
    } catch (_e) {
      return "";
    }
  }

  function isViewportFixed(position: string) {
    return position === "fixed" && frameDepth === 0;
  }

  // Convert a viewport-space DOMRect (getBoundingClientRect / getClientRects)
  // into document coordinates. `position: fixed` stays viewport-pinned in the
  // design (artboard top-left), so it does not add the scroll offset.
  function toPageRect(r: DOMRectReadOnly, position: string): DomRect {
    const addScroll = !isViewportFixed(position);
    return {
      x: round2(r.left + frameOrigin.x + (addScroll ? window.scrollX : 0)),
      y: round2(r.top + frameOrigin.y + (addScroll ? window.scrollY : 0)),
      w: round2(r.width),
      h: round2(r.height),
    };
  }

  // Descendants of a fixed element use ordinary computed positions, but their
  // client rects still live in the fixed ancestor's viewport coordinate space.
  // The normal element path adds window scroll to those descendants, so remove
  // it once the fixed subtree has been captured. Nested fixed descendants have
  // already normalized themselves and must not be shifted twice.
  function normalizeFixedDescendants(node: CrawlNode) {
    const dx = window.scrollX;
    const dy = window.scrollY;
    if (!dx && !dy) return;

    const shiftRect = (rect: DomRect | undefined) => {
      if (!rect) return;
      rect.x = round2(rect.x - dx);
      rect.y = round2(rect.y - dy);
    };
    const shiftSubtree = (child: CrawlNode) => {
      if (child.style && child.style.position === "fixed") return;
      shiftRect(child.rect);
      shiftRect(child.textRect);
      shiftRect(child.captureRect);
      for (const descendant of child.children || []) {
        shiftSubtree(descendant);
      }
    };

    // A fixed text leaf's own box was already captured in viewport space, but
    // its Range-derived text bounds still followed the document-coordinate path.
    shiftRect(node.textRect);
    for (const child of node.children || []) {
      shiftSubtree(child);
    }
  }

  // Mark an element whose pixels this document can't reach (tainted canvas,
  // undecoded video, object/embed): record its page-coordinate region so the
  // host can screenshot it off the compositor into `imageSrc`; `rasterize`
  // keeps the placeholder frame as the last resort. Cross-origin iframes are
  // excluded — compositor captures include anything stacked on top (sticky
  // headers, hero overlays); those use `embedSrc` + a poster thumbnail
  // instead. Same-origin iframes are walked like any other subtree.
  function markForCapture(
    node: CrawlNode,
    _el: Element,
    r: DOMRectReadOnly,
    position: string,
  ) {
    node.rasterize = true;
    node.captureRect = toPageRect(r, position);
  }

  // Keep in sync with the importer's color-filter list.
  const COLOR_FILTER_NAMES = new Set([
    "invert",
    "grayscale",
    "brightness",
    "contrast",
    "saturate",
    "sepia",
    "hue-rotate",
    "opacity",
  ]);

  function parseFilterFunctions(filter: string) {
    const out: { name: string; raw: string }[] = [];
    let i = 0;
    while (i < filter.length) {
      while (i < filter.length && /\s/.test(filter[i]!)) i++;
      if (i >= filter.length) break;
      const nameStart = i;
      while (i < filter.length && /[a-zA-Z0-9_-]/.test(filter[i]!)) i++;
      const name = filter.slice(nameStart, i);
      if (!name || filter[i] !== "(") {
        while (i < filter.length && !/\s/.test(filter[i]!)) i++;
        continue;
      }
      let depth = 0;
      for (; i < filter.length; i++) {
        if (filter[i] === "(") depth++;
        else if (filter[i] === ")" && --depth === 0) {
          out.push({ name, raw: filter.slice(nameStart, i + 1) });
          i++;
          break;
        }
      }
    }
    return out;
  }

  function colorFilterCss(filter: string | undefined) {
    if (!filter || filter === "none") return "";
    const parts: string[] = [];
    for (const fn of parseFilterFunctions(filter)) {
      if (COLOR_FILTER_NAMES.has(fn.name)) parts.push(fn.raw);
    }
    return parts.join(" ");
  }

  function stripColorFilters(filter: string | undefined) {
    if (!filter || filter === "none") return "none";
    const parts: string[] = [];
    for (const fn of parseFilterFunctions(filter)) {
      if (!COLOR_FILTER_NAMES.has(fn.name)) parts.push(fn.raw);
    }
    return parts.length > 0 ? parts.join(" ") : "none";
  }

  function bakeImageColorFilter(img: HTMLImageElement, filterCss: string) {
    try {
      const w = img.naturalWidth;
      const h = img.naturalHeight;
      if (!w || !h) return "";
      const canvas = document.createElement("canvas");
      canvas.width = w;
      canvas.height = h;
      const context = canvas.getContext("2d");
      if (!context) return "";
      context.filter = filterCss;
      context.drawImage(img, 0, 0, w, h);
      const dataUrl = canvas.toDataURL("image/png");
      return dataUrl.indexOf("data:image/") === 0 ? dataUrl : "";
    } catch (_e) {
      return "";
    }
  }

  // Do not flatten containers that use page-wide color filters.
  function applyColorFilters(
    node: CrawlNode,
    el: Element,
    r: DOMRectReadOnly,
    position: string,
  ) {
    const colorCss = colorFilterCss(node.style.filter);
    if (!colorCss) return;

    if (el.localName === "img") {
      const baked = bakeImageColorFilter(el as HTMLImageElement, colorCss);
      if (baked) {
        node.imageSrc = baked;
        node.style.filter = stripColorFilters(node.style.filter);
        delete node.rasterize;
        delete node.captureRect;
        return;
      }
      // Baking needs a decoded, same-origin bitmap: a `loading="lazy"` icon
      // that hasn't finished loading has no intrinsic size yet. Keep its URL —
      // the host downloads that, and an unfiltered icon beats a screenshot of
      // an area the image has not painted into (which imports as a blank tile).
      if (node.imageSrc) {
        return;
      }
    }

    if (
      el.localName === "img" ||
      el.localName === "svg" ||
      el.localName === "canvas" ||
      el.localName === "video" ||
      node.tag === "object" ||
      node.tag === "embed"
    ) {
      markForCapture(node, el, r, position);
      delete node.imageSrc;
      delete node.svgSource;
      node.style.filter = "none";
    }
  }

  // Derive a video-embed poster URL from `src` when the provider id is obvious.
  // Other providers are resolved by the capture host via oEmbed.
  function embedThumbnailUrl(src: string, base: string) {
    if (!src) return "";
    try {
      const u = new URL(src, base);
      let id = "";
      const embed = u.pathname.match(/\/embed\/([\w-]{11})/);
      if (embed) id = embed[1];
      else if (u.hostname.indexOf("youtu.be") !== -1) {
        const m = u.pathname.match(/^\/([\w-]{11})\/?$/);
        if (m) id = m[1];
      } else {
        const v = u.searchParams.get("v");
        if (v && /^[\w-]{11}$/.test(v)) id = v;
      }
      if (id) return `https://img.youtube.com/vi/${id}/hqdefault.jpg`;
    } catch (_e) {}
    return "";
  }

  // Icons painted via `mask-image` + `background-color` (MDN filter icon,
  // chevrons, browser badges) have no `background-image` for the importer to
  // vectorize. Record the mask URL (computed values are absolute) so the
  // capture host can fetch it — an SVG mask imports as a vector recolored to
  // the background. The host screenshot stays the fallback for raster masks,
  // failed fetches, and gradient-painted masks.
  function readMaskImage(cs: StyleLike) {
    const style = cs as CSSStyleDeclaration;
    if (typeof style.getPropertyValue === "function") {
      return (
        style.getPropertyValue("mask-image") ||
        style.getPropertyValue("-webkit-mask-image") ||
        style.maskImage ||
        style.webkitMaskImage ||
        ""
      );
    }
    return cs.maskImage || cs.webkitMaskImage || "";
  }

  function maskPaintUrl(cs: StyleLike) {
    const mask = readMaskImage(cs);
    if (!mask || mask === "none") return "";
    let fallback = "";
    for (const layer of splitCSSArguments(mask)) {
      const url = layer.includes("url(") ? getFirstCSSURL(layer) : undefined;
      if (!url) continue;
      if (
        /data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAAB/i.test(url)
      ) {
        continue;
      }
      if (
        url.startsWith("data:image/svg+xml") ||
        /\.svg(\?|#|$)/i.test(url) ||
        /(?:\?|&)image=/i.test(url)
      ) {
        return url;
      }
      if (!fallback) fallback = url;
    }
    return fallback;
  }

  // Vector masks require a solid background paint.
  function maskVectorSrc(cs: StyleLike) {
    const url = maskPaintUrl(cs);
    if (!url) return "";
    const bg = cs.backgroundColor;
    const solidBg = bg && bg !== "rgba(0, 0, 0, 0)" && bg !== "transparent";
    if (!solidBg) return "";
    const bgImage = cs.backgroundImage || "";
    if (!bgImage || bgImage === "none") return url;
    if (bgImage.includes("gradient(")) return "";
    const bgUrl = getFirstCSSURL(bgImage) ?? "";
    if (
      bgUrl.startsWith("data:image/svg+xml") ||
      /\.svg(\?|#|$)/i.test(bgUrl) ||
      /(?:\?|&)image=/i.test(bgUrl)
    ) {
      return url;
    }
    return "";
  }

  // `maskImage` is intentionally absent from CapturedStyle, so read it live.
  function maybeMarkMaskPaint(
    node: CrawlNode,
    el: Element,
    captured: CapturedStyle,
    r: DOMRectReadOnly,
  ) {
    if (r.width <= 0 || r.height <= 0) return;
    const cs = getComputedStyle(el);
    if (!maskPaintUrl(cs)) return;
    const url = maskVectorSrc(cs);
    if (url) {
      node.maskSrc = url;
      if (url.startsWith("data:image/svg+xml")) {
        try {
          const text = decodeDataUriText(url) ?? "";
          if (text.indexOf("<svg") >= 0 || text.indexOf("<SVG") >= 0) {
            node.svgSource = text;
            return;
          }
        } catch (_e) {}
      }
    }
    markForCapture(node, el, r, captured.position);
  }

  function captureStyle(cs: StyleLike): CapturedStyle {
    const out: CapturedStyle = {};
    for (const key of STYLE_KEYS) {
      const value = Reflect.get(cs, key) as unknown;
      if (value != null && value !== "") out[key] = String(value);
    }
    if (frameDepth > 0 && out.position === "fixed") {
      out.position = "absolute";
    }
    maskRingToBorder(cs, out);
    return out;
  }

  // A border drawn as a background masked down to the padding ring
  // (`mask-composite: exclude` between a content-box and a border-box layer).
  function maskRingToBorder(cs: StyleLike, out: CapturedStyle) {
    const style = cs as CSSStyleDeclaration;
    if (typeof style.getPropertyValue !== "function") return;
    const composite =
      style.getPropertyValue("mask-composite") ||
      style.getPropertyValue("-webkit-mask-composite");
    if (!/exclude|xor/.test(composite)) return;
    const layers = splitCSSArguments(readMaskImage(cs));
    const clips = style.getPropertyValue("mask-clip");
    if (
      layers.length !== 2 ||
      !layers.every(
        (layer) => layer.includes("gradient(") && !layer.includes("url("),
      ) ||
      !clips.includes("content-box") ||
      !/border-box|padding-box/.test(clips)
    ) {
      return;
    }
    const color = out.backgroundColor;
    if (
      !color ||
      color === "rgba(0, 0, 0, 0)" ||
      color === "transparent" ||
      (out.backgroundImage && out.backgroundImage !== "none")
    ) {
      return;
    }
    const sides = ["Top", "Right", "Bottom", "Left"] as const;
    if (
      sides.some((side) => px(out[`border${side}Width`]) > 0) ||
      sides.every((side) => px(out[`padding${side}`]) <= 0)
    ) {
      return;
    }
    for (const side of sides) {
      out[`border${side}Width`] = out[`padding${side}`] ?? "0px";
      out[`border${side}Style`] = "solid";
      out[`border${side}Color`] = color;
      out[`padding${side}`] = "0px";
    }
    out.backgroundColor = "rgba(0, 0, 0, 0)";
  }

  // Text-only style for synthetic text-run children — no box styles, so a text
  // run inside a styled container doesn't inherit its background/border (which
  // would otherwise wrap the run in its own frame on import).
  function captureTextStyle(cs: StyleLike): CapturedStyle {
    const out: CapturedStyle = {};
    for (const key of TEXT_STYLE_KEYS) {
      const value = Reflect.get(cs, key) as unknown;
      if (value != null && value !== "") out[key] = String(value);
    }
    return out;
  }

  const VISUAL_SELECTOR = "img,picture,svg,canvas,video,iframe,object,embed";
  const VISUAL_TAGS = new Set([
    "img",
    "picture",
    "svg",
    "canvas",
    "video",
    "iframe",
    "object",
    "embed",
  ]);

  // Whether an element (or any descendant) is a replaced/visual element — an
  // inline icon/image sitting next to a label. Such a child must not be
  // flattened away into the parent's text.
  function containsVisual(el: Element) {
    const t = el.tagName ? el.tagName.toLowerCase() : "";
    if (VISUAL_TAGS.has(t)) return true;
    return !!el.querySelector?.(VISUAL_SELECTOR);
  }

  // Collapse a text node's raw content the way CSS does for the default
  // `white-space`, so markup indentation (e.g. the newline + spaces between an
  // icon and its label) isn't rendered literally as a leading line break.
  // `pre`/`pre-wrap`/`break-spaces` preserve it.
  function normalizeTextContent(raw: string | null, cs: StyleLike) {
    const text = raw ? raw.replace(/\u00a0/g, " ") : "";
    const ws = cs.whiteSpace || "normal";
    const preserve = ws === "pre" || ws === "pre-wrap" || ws === "break-spaces";
    return preserve ? text : text.replace(/\s+/g, " ").trim();
  }

  function measureTextNode(textNode: Node) {
    const range = (textNode.ownerDocument || document).createRange();
    range.selectNodeContents(textNode);
    let left = Infinity,
      top = Infinity,
      right = -Infinity,
      bottom = -Infinity;
    for (const rc of Array.from(range.getClientRects())) {
      if (rc.width <= 0 || rc.height <= 0) continue;
      if (rc.left < left) left = rc.left;
      if (rc.top < top) top = rc.top;
      if (rc.right > right) right = rc.right;
      if (rc.bottom > bottom) bottom = rc.bottom;
    }
    if (!(right > left) || !(bottom > top)) return null;
    const dx = frameOrigin.x + window.scrollX;
    const dy = frameOrigin.y + window.scrollY;
    return {
      left: left + dx,
      top: top + dy,
      right: right + dx,
      bottom: bottom + dy,
    };
  }

  // Preserve direct text beside visual children; merge runs joined by <br>.
  function buildTextRun(
    textNode: Node,
    cs: StyleLike,
    consumed?: Set<Node>,
  ): CrawlNode | null {
    const parts: string[] = [];
    let left = Infinity,
      top = Infinity,
      right = -Infinity,
      bottom = -Infinity;
    let measured = false;
    for (let n: Node | null = textNode; n; n = n.nextSibling) {
      if (n.nodeType === 3) {
        if (consumed) consumed.add(n);
        const content = normalizeTextContent(n.textContent, cs);
        if (content) {
          parts.push(content);
          const box = measureTextNode(n);
          if (box) {
            measured = true;
            if (box.left < left) left = box.left;
            if (box.top < top) top = box.top;
            if (box.right > right) right = box.right;
            if (box.bottom > bottom) bottom = box.bottom;
          }
        }
        continue;
      }
      if (n.nodeType === 1 && (n as Element).tagName === "BR") {
        parts.push("\n");
        continue;
      }
      break;
    }
    while (parts.length && parts[0] === "\n") parts.shift();
    while (parts.length && parts[parts.length - 1] === "\n") parts.pop();
    let content = "";
    for (let i = 0; i < parts.length; i++) {
      const part = parts[i];
      if (part === "\n") {
        content += "\n";
        continue;
      }
      if (
        content.length > 0 &&
        !content.endsWith("\n") &&
        parts[i - 1] !== "\n"
      ) {
        content += " ";
      }
      content += part;
    }
    if (!content || !measured) return null;
    nodeCount++;
    const run: CrawlNode = {
      tag: "#text",
      rect: {
        x: round2(left),
        y: round2(top),
        w: round2(right - left),
        h: round2(bottom - top),
      },
      style: captureTextStyle(cs),
      styleScale: capturedStyleScale(textNode.parentElement),
      isTextLeaf: true,
      text: content,
      children: [],
    };
    if (
      textNode.parentElement &&
      isClosedDetailsContent(textNode.parentElement)
    ) {
      run.enabled = false;
    }
    return run;
  }

  // A quoted `content` value (e.g. `"\f101"` for an icon-font ligature) decodes
  // to its literal text; `none`/`normal`/attr()/counter() are not text content.
  // Alternative text after a top-level slash (`"\f08c" / ""`) is not rendered.
  function decodePseudoContent(content: string) {
    const m = withoutAltText(content ?? "").match(/^["'](.*)["']$/);
    return m ? m[1] : "";
  }

  function withoutAltText(content: string) {
    let quote = "";
    for (let i = 0; i < content.length; i++) {
      const char = content[i];
      if (quote) {
        if (char === "\\") i++;
        else if (char === quote) quote = "";
      } else if (char === '"' || char === "'") {
        quote = char;
      } else if (char === "/") {
        return content.slice(0, i).trimEnd();
      }
    }
    return content;
  }

  function hostContentBox(el: Element) {
    const host = el.getBoundingClientRect();
    const hs = getComputedStyle(el);
    const sx = frameOrigin.x + window.scrollX;
    const sy = frameOrigin.y + window.scrollY;
    return {
      left: host.left + sx + px(hs.borderLeftWidth) + px(hs.paddingLeft),
      right: host.right + sx - px(hs.borderRightWidth) - px(hs.paddingRight),
      top: host.top + sy + px(hs.borderTopWidth) + px(hs.paddingTop),
      bottom:
        host.bottom + sy - px(hs.borderBottomWidth) - px(hs.paddingBottom),
      textAlign: hs.textAlign,
    };
  }

  // True when a pseudo paints a box of its own (fill or border) even with empty
  // `content` — e.g. MDN's search button `::before` is a 15×18 box whose only
  // paint is a blue bottom border (a CSS "icon" with no glyph / background-image).
  function pseudoHasBoxVisual(cs: CSSStyleDeclaration) {
    const bg = cs.backgroundColor;
    if (bg && bg !== "rgba(0, 0, 0, 0)" && bg !== "transparent") {
      return true;
    }
    for (const side of ["Top", "Right", "Bottom", "Left"]) {
      const style = Reflect.get(cs, `border${side}Style`) as string;
      const width = parseFloat(Reflect.get(cs, `border${side}Width`) as string);
      if (style && style !== "none" && width > 0) {
        return true;
      }
    }
    return false;
  }

  // Pseudos expose no rect; infer one from their host's content box.
  function placePseudoInFlow(
    el: Element,
    which: PseudoElement,
    cs: CSSStyleDeclaration,
    boxW: number,
    boxH: number,
    visualW: number = boxW,
    visualH: number = boxH,
  ): DomRect {
    const content = hostContentBox(el);
    const pf = (v: string) => parseFloat(v) || 0;
    const marginLeft = pf(cs.marginLeft);
    const marginTop = pf(cs.marginTop);
    const marginRight = pf(cs.marginRight);
    const marginBottom = pf(cs.marginBottom);
    const insetX = (boxW - visualW) / 2;
    const insetY = (boxH - visualH) / 2;
    let x: number;
    let y: number;
    if (cs.display === "block") {
      // A block ::before precedes the anonymous text block; a block ::after
      // follows it. Centering either in the whole host overlaps the label.
      x = content.left + marginLeft + insetX;
      y =
        which === "::after"
          ? content.bottom - marginBottom - boxH + insetY
          : content.top + marginTop + insetY;
    } else {
      y = (content.top + content.bottom) / 2 - visualH / 2;
      const boxX =
        which === "::after"
          ? content.right - boxW - marginRight
          : content.left + marginLeft;
      x = boxX + insetX;
    }
    return {
      x: round2(x),
      y: round2(y),
      w: round2(visualW),
      h: round2(visualH),
    };
  }

  // Capture normal-flow pseudos as inferred children beside the host text.
  function capturePseudoInFlow(
    el: Element,
    which: PseudoElement,
    cs: CSSStyleDeclaration,
  ): CrawlNode | null {
    const hasBg = cs.backgroundImage && cs.backgroundImage !== "none";
    const boxW = parseFloat(cs.width);
    const boxH = parseFloat(cs.height);

    if (hasBg && boxW > 0 && boxH > 0) {
      // The pseudo's box is often taller than the icon (it stretches to the line
      // box), and its background is scaled by `background-size`, not stretched to
      // the box. Size the node to the icon's rendered size so it doesn't inflate a
      // flex row's height; the icon then keeps its aspect ratio (fill mode "fit").
      const icon = pseudoIconSize(cs.backgroundSize, boxW, boxH);
      nodeCount++;
      return {
        tag: which,
        rect: placePseudoInFlow(el, which, cs, boxW, boxH, icon.w, icon.h),
        style: captureStyle(cs),
        inFlow: true,
        children: [],
      };
    }

    // Empty `content: ""` with an explicit size + border/fill — treat the box
    // itself as the icon (no glyph to capture). When the fill only shows
    // through a `mask-image` (breadcrumb chevrons, badge icons), record the
    // mask URL so the import vectorizes the shape instead of a solid box.
    if (boxW > 0 && boxH > 0 && pseudoHasBoxVisual(cs)) {
      nodeCount++;
      const box: CrawlNode = {
        tag: which,
        rect: placePseudoInFlow(el, which, cs, boxW, boxH),
        style: captureStyle(cs),
        inFlow: true,
        children: [],
      };
      const maskUrl = maskVectorSrc(cs);
      if (maskUrl) box.maskSrc = maskUrl;
      return box;
    }

    return capturePseudoGlyph(el, which, cs);
  }

  let glyphMeasureContext: CanvasRenderingContext2D | null = null;
  function measureGlyphWidth(text: string, cs: CSSStyleDeclaration) {
    try {
      if (!glyphMeasureContext) {
        glyphMeasureContext = document.createElement("canvas").getContext("2d");
      }
      if (!glyphMeasureContext) return 0;
      glyphMeasureContext.font =
        (cs.fontStyle || "normal") +
        " " +
        (cs.fontWeight || "400") +
        " " +
        cs.fontSize +
        " " +
        cs.fontFamily;
      return glyphMeasureContext.measureText(text).width;
    } catch (_e) {
      return 0;
    }
  }

  // Preserve icon-font pseudos as text in their original font.
  function capturePseudoGlyph(
    el: Element,
    which: PseudoElement,
    cs: CSSStyleDeclaration,
  ): CrawlNode | null {
    const text = decodePseudoContent(cs.content);
    if (!text.trim()) return null;

    const fontSize = parseFloat(cs.fontSize) || 16;
    let w = parseFloat(cs.width);
    let h = parseFloat(cs.height);
    // Icon glyphs are designed on the em square; fall back to it when the
    // pseudo has no explicit size and the canvas can't measure the advance.
    if (!(w > 0)) w = measureGlyphWidth(text, cs) || fontSize;
    if (!(h > 0)) h = fontSize;

    const content = hostContentBox(el);
    const pf = (v: string) => parseFloat(v) || 0;
    const y = (content.top + content.bottom) / 2 - h / 2;
    let x: number;
    if (content.textAlign === "center") {
      x = (content.left + content.right) / 2 - w / 2;
    } else if (which === "::after") {
      x = content.right - w - pf(cs.marginRight);
    } else {
      x = content.left + pf(cs.marginLeft);
    }

    nodeCount++;
    return {
      tag: which,
      rect: { x: round2(x), y: round2(y), w: round2(w), h: round2(h) },
      style: captureStyle(cs),
      isTextLeaf: true,
      text,
      inFlow: true,
      children: [],
    };
  }

  // The rendered size of a pseudo icon's background within its box. Explicit
  // `background-size` px values win (clamped to the box); `contain`/`cover`/
  // `auto`/percentages have no script-visible intrinsic size, so assume a square
  // icon filling the shorter box side (icons are near-square).
  function pseudoIconSize(backgroundSize: string, boxW: number, boxH: number) {
    const square = Math.min(boxW, boxH);
    if (
      !backgroundSize ||
      backgroundSize === "auto" ||
      backgroundSize === "contain" ||
      backgroundSize === "cover"
    ) {
      return { w: square, h: square };
    }
    const parts = backgroundSize.split(" ");
    let w = parseFloat(parts[0]);
    let h = parts.length > 1 ? parseFloat(parts[1]) : w;
    if (!(w > 0)) w = h;
    if (!(h > 0)) h = w;
    if (!(w > 0) || !(h > 0)) return { w: square, h: square };
    return { w: Math.min(w, boxW), h: Math.min(h, boxH) };
  }

  // Like `pseudoIconSize`, but only when `background-size` is an explicit
  // length (e.g. `20px` or `20px 16px`). Returns null for `contain`/`cover`/
  // `auto`/percentages so absolute pseudos keep their authored hit-target box
  // and the importer sizes the glyph via `background-size` instead.
  function pseudoIconSizeExplicit(
    backgroundSize: string,
    boxW: number,
    boxH: number,
  ) {
    if (
      !backgroundSize ||
      backgroundSize === "auto" ||
      backgroundSize === "contain" ||
      backgroundSize === "cover"
    ) {
      return null;
    }
    const parts = backgroundSize.trim().split(/\s+/);
    let w = parseFloat(parts[0]);
    let h = parts.length > 1 ? parseFloat(parts[1]) : w;
    // Percentages resolve against the box — not a shrink-to-glyph case.
    if (parts[0]?.endsWith("%")) return null;
    if (parts[1]?.endsWith("%")) return null;
    if (!(w > 0)) w = h;
    if (!(h > 0)) h = w;
    if (!(w > 0) || !(h > 0)) return null;
    return { w: Math.min(w, boxW), h: Math.min(h, boxH) };
  }

  // Axis-aligned bounds of a box after its computed 2D `transform`, or
  // undefined when there is none.
  function transformedBounds(
    cs: CSSStyleDeclaration,
    x: number,
    y: number,
    width: number,
    height: number,
  ): { x: number; y: number; w: number; h: number } | undefined {
    const match = cs.transform.match(/^matrix\(([^)]+)\)$/);
    if (!match && !isNoneTransform(cs.transform)) return undefined;
    let [a, b, c, d, e, f] = match
      ? match[1].split(",").map(Number)
      : [1, 0, 0, 1, 0, 0];
    if (![a, b, c, d, e, f].every(Number.isFinite)) return undefined;
    // The individual properties apply outside `transform`: translate, then
    // rotate, then scale.
    const scale = scalePropertyXY(cs.scale);
    const degrees = rotatePropertyDeg(cs.rotate);
    const shift = translatePropertyXY(cs.translate, width, height);
    if (!scale || degrees === null || !shift) return undefined;
    const cos = Math.cos((degrees * Math.PI) / 180);
    const sin = Math.sin((degrees * Math.PI) / 180);
    const compose = (px: number, py: number) => [
      cos * scale[0] * px - sin * scale[1] * py,
      sin * scale[0] * px + cos * scale[1] * py,
    ];
    [a, b] = compose(a, b);
    [c, d] = compose(c, d);
    [e, f] = compose(e, f);
    e += shift[0];
    f += shift[1];
    const near = (value: number, target: number) =>
      Math.abs(value - target) < MATRIX_EPS;
    if (
      near(a, 1) &&
      near(b, 0) &&
      near(c, 0) &&
      near(d, 1) &&
      near(e, 0) &&
      near(f, 0)
    ) {
      return undefined;
    }
    const origin = cs.transformOrigin.split(" ").map(parseFloat);
    const ox = Number.isFinite(origin[0]) ? origin[0] : width / 2;
    const oy = Number.isFinite(origin[1]) ? origin[1] : height / 2;
    let minX = Infinity;
    let minY = Infinity;
    let maxX = -Infinity;
    let maxY = -Infinity;
    for (const [cornerX, cornerY] of [
      [0, 0],
      [width, 0],
      [0, height],
      [width, height],
    ]) {
      const px = cornerX - ox;
      const py = cornerY - oy;
      const tx = a * px + c * py + e + ox;
      const ty = b * px + d * py + f + oy;
      minX = Math.min(minX, tx);
      minY = Math.min(minY, ty);
      maxX = Math.max(maxX, tx);
      maxY = Math.max(maxY, ty);
    }
    return { x: x + minX, y: y + minY, w: maxX - minX, h: maxY - minY };
  }

  // A text node has one style, so flattening inline children drops theirs. That
  // is the right trade for a bold word mid-sentence, but not for a heading
  // whose second line is a muted `<span>` after a `<br>`: when every inline
  // child sits on lines of its own and one is styled differently, keep the
  // lines as separate text nodes.
  function hasRestyledWholeLines(
    cs: CapturedStyle,
    childNodes: Node[],
    elementChildren: Element[],
  ) {
    const significant = childNodes.filter(
      (n) => n.nodeType === 1 || (n.textContent || "").trim(),
    );
    const isBreak = (n: Node | undefined) =>
      !n || (n.nodeType === 1 && (n as Element).tagName === "BR");
    let restyled = false;
    for (const child of elementChildren) {
      const index = significant.indexOf(child);
      if (
        !isBreak(significant[index - 1]) ||
        !isBreak(significant[index + 1])
      ) {
        return false;
      }
      const childStyle = getComputedStyle(child);
      if (
        childStyle.color !== cs.color ||
        childStyle.fontWeight !== cs.fontWeight ||
        childStyle.fontSize !== cs.fontSize ||
        childStyle.fontFamily !== cs.fontFamily ||
        childStyle.fontStyle !== cs.fontStyle ||
        childStyle.opacity !== "1"
      ) {
        restyled = true;
      }
    }
    return restyled;
  }

  // Capture pseudos as synthetic children; normal-flow geometry is inferred.
  function capturePseudo(el: Element, which: PseudoElement): CrawlNode | null {
    const cs = getComputedStyle(el, which);
    if (
      cs.content === "none" ||
      cs.content === "normal" ||
      cs.display === "none" ||
      cs.visibility === "hidden" ||
      cs.opacity === "0"
    ) {
      return null;
    }
    if (cs.position !== "absolute" && cs.position !== "fixed") {
      return capturePseudoInFlow(el, which, cs);
    }

    // Resolve offsets against the nearest positioned containing block.
    let containingEl = el;
    while (
      containingEl.parentElement &&
      getComputedStyle(containingEl).position === "static"
    ) {
      containingEl = containingEl.parentElement;
    }
    const cb = containingEl.getBoundingClientRect();
    const cbStyle = getComputedStyle(containingEl);
    // Absolute/fixed pseudos are placed in the same coordinate space as their
    // containing block's captured rect (document coords, except `fixed`).
    const addScroll = !isViewportFixed(cs.position);
    const sx = frameOrigin.x + (addScroll ? window.scrollX : 0);
    const sy = frameOrigin.y + (addScroll ? window.scrollY : 0);
    const cbLeft = cb.left + sx + (parseFloat(cbStyle.borderLeftWidth) || 0);
    const cbTop = cb.top + sy + (parseFloat(cbStyle.borderTopWidth) || 0);
    const cbRight = cb.right + sx - (parseFloat(cbStyle.borderRightWidth) || 0);
    const cbBottom =
      cb.bottom + sy - (parseFloat(cbStyle.borderBottomWidth) || 0);

    const num = (v: string | null) =>
      v == null || v === "auto" ? undefined : parseFloat(v);
    const left = num(cs.left);
    const top = num(cs.top);
    const right = num(cs.right);
    const bottom = num(cs.bottom);
    let width = num(cs.width);
    let height = num(cs.height);
    if (cs.boxSizing !== "border-box") {
      if (width != null) {
        width +=
          px(cs.paddingLeft) +
          px(cs.paddingRight) +
          px(cs.borderLeftWidth) +
          px(cs.borderRightWidth);
      }
      if (height != null) {
        height +=
          px(cs.paddingTop) +
          px(cs.paddingBottom) +
          px(cs.borderTopWidth) +
          px(cs.borderBottomWidth);
      }
    }
    const marginLeft = parseFloat(cs.marginLeft) || 0;
    const marginTop = parseFloat(cs.marginTop) || 0;
    const marginRight = parseFloat(cs.marginRight) || 0;
    const marginBottom = parseFloat(cs.marginBottom) || 0;

    if (width == null && left != null && right != null) {
      width = cbRight - cbLeft - left - right - marginLeft - marginRight;
    }
    if (height == null && top != null && bottom != null) {
      height = cbBottom - cbTop - top - bottom - marginTop - marginBottom;
    }
    if (width == null || height == null || !(width > 0) || !(height > 0)) {
      return null;
    }

    let x: number;
    if (left != null) x = cbLeft + left + marginLeft;
    else if (right != null) x = cbRight - right - width - marginRight;
    else return null;

    let y: number;
    if (top != null) y = cbTop + top + marginTop;
    else if (bottom != null) y = cbBottom - bottom - height - marginBottom;
    else return null;

    // Icon `::before`/`::after` often stretch to the hit target (a 60×60
    // button) while `background-size` paints a much smaller glyph (20px)
    // centered inside. Shrink the captured rect to the rendered icon size and
    // re-center within the pseudo box so the layer bounds match the glyph.
    // Only when `background-size` is an explicit length — `contain`/`cover`/
    // `auto` keep the authored box (the importer still honors those via
    // `background-size` when vectorizing).
    // A repeating background tiles across the whole box, so it isn't a glyph.
    const hasBg =
      cs.backgroundImage &&
      cs.backgroundImage !== "none" &&
      cs.backgroundRepeat === "no-repeat";
    const icon = hasBg
      ? pseudoIconSizeExplicit(cs.backgroundSize, width, height)
      : null;
    if (icon && (icon.w < width - 0.5 || icon.h < height - 0.5)) {
      x += (width - icon.w) / 2;
      y += (height - icon.h) / 2;
      width = icon.w;
      height = icon.h;
    }

    // A pseudo can't be measured, so its `transform` has to be applied to the
    // computed box by hand, as `getBoundingClientRect` does for elements. A
    // box scaled to nothing (a hover underline at `scaleX(0)`) isn't painted.
    const transformed = transformedBounds(cs, x, y, width, height);
    if (transformed) {
      if (transformed.w < 0.5 || transformed.h < 0.5) {
        return null;
      }
    }

    nodeCount++;
    const node: CrawlNode = {
      tag: which,
      rect: transformed
        ? {
            x: round2(transformed.x),
            y: round2(transformed.y),
            w: round2(transformed.w),
            h: round2(transformed.h),
          }
        : { x: round2(x), y: round2(y), w: round2(width), h: round2(height) },
      style: captureStyle(cs),
      children: [],
    };
    if (transformed) {
      node.box = { w: round2(width), h: round2(height) };
    }
    const maskUrl = maskVectorSrc(cs);
    if (maskUrl) node.maskSrc = maskUrl;
    const contentText = decodePseudoContent(cs.content);
    if (contentText) {
      node.isTextLeaf = true;
      node.text = contentText;
    }
    return node;
  }

  function isInline(el: Element) {
    const d = getComputedStyle(el).display;
    return d.startsWith("inline") || d === "contents";
  }

  // True when an in-flow pseudo is a glyph/image that sits *beside* the host
  // label (must keep container mode). False for decorative bars with empty
  // `content` (heading underlines) that sit above/below the text.
  function isInFlowIconPseudo(pseudo: CrawlNode | null | undefined) {
    if (!pseudo?.inFlow) return false;
    if (pseudo.isTextLeaf) return true;
    if (pseudo.text?.trim()) return true;
    if (pseudo.maskSrc || pseudo.imageSrc) return true;
    const bg = pseudo.style.backgroundImage;
    return !!bg && bg !== "none";
  }

  // Child nodes to walk for `el`. Open shadow roots hide the real UI (buttons,
  // icons, …) from `el.childNodes` — walk the shadow tree instead. Slotted
  // light-DOM nodes are reached via `<slot>.assignedNodes` so we don't also
  // walk the host's light children (that would double-count them). Closed
  // shadows aren't script-accessible and fall through to light DOM.
  function childNodesOf(el: Element): Node[] {
    const shadow = el.shadowRoot;
    if (shadow) {
      return Array.from(shadow.childNodes);
    }
    if (el.localName === "slot") {
      return Array.from(
        (el as HTMLSlotElement).assignedNodes({ flatten: true }),
      );
    }
    return Array.from(el.childNodes);
  }

  // Body's overflow is really the viewport's (unless <html> has its own), so
  // body never clips: https://www.w3.org/TR/css-overflow-3/#overflow-propagation
  function clipsOverflow(el: Element, style: StyleLike): boolean {
    if (style.overflowX === "visible" && style.overflowY === "visible") {
      return false;
    }
    const doc = el.ownerDocument;
    if (el !== doc.body) {
      return true;
    }
    const html = getComputedStyle(doc.documentElement);
    return html.overflowX !== "visible" || html.overflowY !== "visible";
  }

  // Untransformed border-box size of `el`. `offsetWidth`/`offsetHeight` are
  // HTMLElement-only per spec — SVGElement (including the root <svg>) doesn't
  // implement them, so they read as `undefined` even in Chromium. Without this
  // fallback, an SVG under a rotated/scaled ancestor (or with its own
  // transform) never gets a `box` recorded, and the importer falls back to the
  // transform-inflated `getBoundingClientRect()` box — importing it too big.
  // `cs.width`/`cs.height` are unaffected by transforms and, under the
  // `box-sizing: border-box` reset essentially every captured page uses,
  // already resolve to the border-box size (matching `offsetWidth`).
  function elementBoxSize(el: Element, cs: StyleLike) {
    if ("offsetWidth" in el) {
      const box = el as HTMLElement;
      return { w: box.offsetWidth, h: box.offsetHeight };
    }
    return { w: parseFloat(cs.width) || 0, h: parseFloat(cs.height) || 0 };
  }

  const MATRIX_EPS = 1e-4;

  // Linear part [a, b, c, d] of a computed transform, or null when the value
  // isn't a matrix that stays in the XY plane (3D rotation, perspective).
  function matrixLinearParts(transform: string) {
    const m2 = transform.match(/^matrix\(\s*([^)]+)\)/);
    if (m2) {
      const p = m2[1].split(",").map((v: string) => parseFloat(v.trim()));
      return p.length < 6 ? null : [p[0], p[1], p[2], p[3]];
    }
    const m3 = transform.match(/^matrix3d\(\s*([^)]+)\)/);
    if (m3) {
      const p = m3[1].split(",").map((v: string) => parseFloat(v.trim()));
      if (p.length < 16) return null;
      const outOfPlane = [
        p[2],
        p[3],
        p[6],
        p[7],
        p[8],
        p[9],
        p[11],
        p[10] - 1,
        p[15] - 1,
      ];
      if (outOfPlane.some((v: number) => Math.abs(v) > MATRIX_EPS)) return null;
      return [p[0], p[1], p[4], p[5]];
    }
    return null;
  }

  function isNoneTransform(value: string | undefined) {
    return !value || value === "none";
  }

  // Whether the element is painted through any CSS transform. The individual
  // `translate`/`rotate`/`scale` properties apply before `transform` and never
  // appear in its computed value — Tailwind v4 compiles `scale-75` to
  // `scale: 75%` — so reading only `transform` calls a shrunk element
  // untransformed and keeps its authored (too large) style lengths.
  function hasCssTransform(style: StyleLike) {
    return !(
      isNoneTransform(style.transform) &&
      isNoneTransform(style.translate) &&
      isNoneTransform(style.rotate) &&
      isNoneTransform(style.scale)
    );
  }

  // Whether `fixed` descendants are positioned relative to this element
  // instead of the viewport. Such an element is also the containing block for
  // its `absolute` descendants regardless of its own `position`. Beyond
  // transforms, Chrome applies this to perspective, `transform-style:
  // preserve-3d`, filters, layout containment and `will-change` for any of
  // those.
  //
  // https://www.w3.org/TR/css-transforms-2/#transform-rendering
  // https://www.w3.org/TR/filter-effects-1/#FilterProperty
  // https://www.w3.org/TR/css-contain-2/#containment-layout
  // https://www.w3.org/TR/css-will-change-1/#will-change
  function positionsFixedOrAbsoluteDescendants(cs: CSSStyleDeclaration) {
    return (
      hasCssTransform(cs) ||
      cs.perspective !== "none" ||
      cs.transformStyle === "preserve-3d" ||
      cs.filter !== "none" ||
      cs.backdropFilter !== "none" ||
      cs.contentVisibility !== "visible" ||
      /\b(?:layout|paint|strict|content)\b/.test(cs.contain) ||
      /\b(?:transform|perspective|filter|contain)\b/.test(cs.willChange)
    );
  }

  function clipsSubtree(cs: CSSStyleDeclaration) {
    const mask = readMaskImage(cs);
    return cs.clipPath !== "none" || (mask !== "" && mask !== "none");
  }

  // One component of the computed `scale`. Computed values serialize as
  // numbers; percentages are tolerated in case an authored value is read.
  function scaleComponent(token: string) {
    const percent = token.endsWith("%");
    const value = parseFloat(percent ? token.slice(0, -1) : token);
    if (!Number.isFinite(value)) return null;
    return percent ? value / 100 : value;
  }

  // [sx, sy] of the standalone `scale` property, or null when it doesn't stay
  // in the XY plane (a z scale) or can't be parsed.
  function scalePropertyXY(scale: string | undefined) {
    if (isNoneTransform(scale)) return [1, 1];
    const tokens = (scale as string).trim().split(/\s+/);
    const sx = scaleComponent(tokens[0]);
    const sy = tokens.length > 1 ? scaleComponent(tokens[1]) : sx;
    const sz = tokens.length > 2 ? scaleComponent(tokens[2]) : 1;
    if (sx === null || sy === null || sz === null) return null;
    if (Math.abs(sz - 1) > MATRIX_EPS) return null;
    return [sx, sy];
  }

  // [x, y] of the standalone `translate` property in px, or null when it
  // leaves the XY plane or can't be parsed. Percentages are of the box.
  function translatePropertyXY(
    translate: string | undefined,
    width: number,
    height: number,
  ) {
    if (isNoneTransform(translate)) return [0, 0];
    const tokens = (translate as string).trim().split(/\s+/);
    const component = (token: string | undefined, size: number) => {
      if (token === undefined) return 0;
      const value = parseFloat(token);
      if (!Number.isFinite(value)) return null;
      return token.endsWith("%") ? (value / 100) * size : value;
    };
    const x = component(tokens[0], width);
    const y = component(tokens[1], height);
    const z = component(tokens[2], 0);
    if (x === null || y === null || z === null || Math.abs(z) > MATRIX_EPS) {
      return null;
    }
    return [x, y];
  }

  // Z rotation of the standalone `rotate` property in degrees, or null when it
  // isn't a plain in-plane rotation.
  function rotatePropertyDeg(rotate: string | undefined) {
    if (isNoneTransform(rotate)) return 0;
    const tokens = (rotate as string).trim().split(/\s+/);
    const angle = tokens[tokens.length - 1];
    const deg = /deg$/.test(angle) ? parseFloat(angle) : NaN;
    if (!Number.isFinite(deg)) return null;
    if (tokens.length === 1) return deg;
    if (tokens.length === 2) return tokens[0] === "z" ? deg : null;
    if (tokens.length === 4) {
      const x = parseFloat(tokens[0]);
      const y = parseFloat(tokens[1]);
      const z = parseFloat(tokens[2]);
      if (Math.abs(x) > MATRIX_EPS || Math.abs(y) > MATRIX_EPS) return null;
      return z < 0 ? -deg : deg;
    }
    return null;
  }

  // Range getClientRects under translation-only ancestors keep exact text
  // sizes — only rotation/scale/skew distort them.
  function isTranslationOnly(style: StyleLike) {
    const scale = scalePropertyXY(style.scale);
    if (
      !scale ||
      Math.abs(scale[0] - 1) > MATRIX_EPS ||
      Math.abs(scale[1] - 1) > MATRIX_EPS
    ) {
      return false;
    }
    const rotate = rotatePropertyDeg(style.rotate);
    if (rotate === null || Math.abs(rotate) > MATRIX_EPS) return false;
    const transform = style.transform;
    if (isNoneTransform(transform)) return true;
    const linear = matrixLinearParts(transform as string);
    if (!linear) return false;
    return (
      Math.abs(linear[0] - 1) < MATRIX_EPS &&
      Math.abs(linear[1]) < MATRIX_EPS &&
      Math.abs(linear[2]) < MATRIX_EPS &&
      Math.abs(linear[3] - 1) < MATRIX_EPS
    );
  }

  // Scale factor of a plain uniform scale, whether it came from `transform` or
  // the standalone `scale`. Anything else — skew, mirroring, non-uniform scale
  // — reports 1 and is left to `box` and the importer's rotation path
  // (rotation preserves lengths anyway).
  function ownUniformScale(style: StyleLike) {
    const scale = scalePropertyXY(style.scale);
    const own =
      scale && scale[0] > 0 && Math.abs(scale[0] - scale[1]) < MATRIX_EPS
        ? scale[0]
        : 1;
    return own * matrixUniformScale(style.transform);
  }

  function matrixUniformScale(transform: string | undefined) {
    if (isNoneTransform(transform)) return 1;
    const linear = matrixLinearParts(transform as string);
    if (!linear) return 1;
    const [a, b, c, d] = linear;
    if (Math.abs(b) > MATRIX_EPS || Math.abs(c) > MATRIX_EPS) return 1;
    if (!(a > 0) || Math.abs(a - d) > MATRIX_EPS) return 1;
    return a;
  }

  // Product of an element's own and its ancestors' transform scales. Memoized
  // because the walk asks for every node and the scaled wrapper is often deep
  // inside the picked subtree. See `styleScale` on DomSnapshotNode.
  const elementScaleCache = new Map<Element, number>();
  function elementScale(el: Element): number {
    const cached = elementScaleCache.get(el);
    if (cached !== undefined) return cached;
    const parent = el.parentElement;
    const inherited = parent ? elementScale(parent) : 1;
    const scale = inherited * ownUniformScale(getComputedStyle(el));
    const resolved = Number.isFinite(scale) && scale > 0 ? scale : 1;
    elementScaleCache.set(el, resolved);
    return resolved;
  }

  // Omit the factor entirely when the element is drawn at its authored size.
  function capturedStyleScale(el: Element | null): number | undefined {
    if (!el) return undefined;
    const scale = elementScale(el);
    return Math.abs(scale - 1) > 1e-3 ? scale : undefined;
  }

  // Screen-reader-only labels (CSS `clip: rect(1px, …)` / tiny clip boxes).
  // Sites like apple.com duplicate nav labels as visible SVGs plus a clipped
  // text span for accessibility — importing the text would add 1 px-wide frames.
  function isScreenReaderOnly(cs: CSSStyleDeclaration) {
    const clip = cs.clip;
    if (clip && clip !== "auto" && clip !== "none") {
      const m = clip.match(/rect\(([^)]+)\)/);
      if (m) {
        const parts = m[1].split(",").map((v: string) => parseFloat(v.trim()));
        if (parts.length >= 4 && parts[2] <= 1 && parts[3] <= 1) return true;
      }
    }
    return false;
  }

  // Temporarily force sticky elements back into their natural document
  // position for the crawl. A stuck sticky's getBoundingClientRect tracks the
  // viewport, so without this a scrolled page imports the header mid-artboard.
  // Descendants are walked while still unstuck so their rects stay consistent.
  // `getComputedStyle` is live — always snapshot authored styles before any
  // override so the node carries a JSON-serializable style object.
  function withUnstuckSticky<T>(
    el: Element,
    cs: CSSStyleDeclaration,
    fn: (style: CapturedStyle) => T,
  ): T {
    const styleSnapshot = captureStyle(cs);
    if (cs.position !== "sticky") {
      return fn(styleSnapshot);
    }
    // Relative without offsets sits where static would, and stays the
    // containing block of the absolute descendants the sticky element held.
    const { style } = el as HTMLElement | SVGElement;
    // Longhands, because an inline `top` alone reads back as an empty `inset`.
    const overrides = [
      ["position", "relative"],
      ["top", "auto"],
      ["right", "auto"],
      ["bottom", "auto"],
      ["left", "auto"],
    ].map(([property, value]) => {
      const previous = style.getPropertyValue(property);
      const priority = style.getPropertyPriority(property);
      style.setProperty(property, value, "important");
      return { property, previous, priority };
    });
    try {
      return fn(styleSnapshot);
    } finally {
      for (const { property, previous, priority } of overrides) {
        if (previous) {
          style.setProperty(property, previous, priority);
        } else {
          style.removeProperty(property);
        }
      }
    }
  }

  // Content inside a closed `<details>` (everything except the `<summary>`) is
  // hidden via the UA `::details-content` rule (`content-visibility: hidden`)
  // rather than `display: none`, so it still has a layout box and would
  // otherwise import as a visible layer. Mark it so the importer can set
  // Pencil `enabled: false`.
  function isClosedDetailsContent(el: Element) {
    let node: Element | null = el;
    while (node && node.nodeType === 1) {
      if (node.localName === "details" && !(node as HTMLDetailsElement).open) {
        if (el === node) return false;
        const summary = node.querySelector(":scope > summary");
        if (summary && (el === summary || summary.contains(el))) {
          return false;
        }
        return true;
      }
      node = node.parentElement;
    }
    return false;
  }

  function walk(
    el: Element,
    underTransform: boolean,
    underDistortion: boolean,
  ): CrawlNode | null {
    if (atNodeCap()) return null;
    if (el.hasAttribute("data-pencil-picker")) return null;
    const tag = el.tagName ? el.tagName.toLowerCase() : "";
    if (SKIP_TAGS.has(tag)) return null;
    if (
      contentLimit !== undefined &&
      el.ownerDocument === document &&
      el.getBoundingClientRect().top + window.scrollY >= contentLimit
    ) {
      return null;
    }

    const cs = getComputedStyle(el);
    if (
      cs.display === "none" ||
      cs.visibility === "hidden" ||
      cs.opacity === "0"
    ) {
      return null;
    }
    if (isScreenReaderOnly(cs)) return null;

    // Hoist visible descendants out of a wrapper whose own box shouldn't be
    // imported (collapsed size, or a transformed track parked off-screen).
    // Direct text still renders when it overflows the collapsed box — e.g. a
    // `display: contents` <slot> holding a slotted button label — so capture
    // it as measured runs. One pass over childNodes keeps DOM order, which is
    // the paint order for equal-z siblings downstream.
    const promoteVisibleDescendants = (
      host: Element,
      hostStyle: CapturedStyle,
      nestedTransform: boolean,
      nestedDistortion: boolean,
    ): CrawlNode | null => {
      const hasTransform = hasCssTransform(hostStyle);
      const childUnderTransform = nestedTransform || hasTransform;
      const childUnderDistortion =
        nestedDistortion || (hasTransform && !isTranslationOnly(hostStyle));
      const promoted: CrawlNode[] = [];
      const consumed = new Set<Node>();
      for (const child of childNodesOf(host)) {
        if (
          child.nodeType === 3 &&
          (child.textContent || "").trim() &&
          !consumed.has(child)
        ) {
          const run = buildTextRun(child, hostStyle, consumed);
          if (run) promoted.push(run);
        } else if (
          child.nodeType === 1 &&
          (child as Element).tagName !== "BR"
        ) {
          const built = walk(
            child as Element,
            childUnderTransform,
            childUnderDistortion,
          );
          if (built) promoted.push(built);
        }
      }
      return wrapPromoted(promoted);
    };

    const wrapPromoted = (promoted: CrawlNode[]): CrawlNode | null => {
      if (promoted.length === 0) return null;
      if (promoted.length === 1) return promoted[0];
      nodeCount++;
      let l = Infinity,
        t = Infinity,
        rr = -Infinity,
        b = -Infinity;
      for (const c of promoted) {
        const cr = c.rect;
        if (cr.x < l) l = cr.x;
        if (cr.y < t) t = cr.y;
        if (cr.x + cr.w > rr) rr = cr.x + cr.w;
        if (cr.y + cr.h > b) b = cr.y + cr.h;
      }
      return {
        tag: "div",
        rect: {
          x: round2(l),
          y: round2(t),
          w: round2(rr - l),
          h: round2(b - t),
        },
        style: {},
        children: promoted,
      };
    };

    // A 0px `overflow: hidden` element can still show content: `overflow`
    // only clips descendants that are positioned relative to it (or to
    // something inside it). `position: fixed` children are positioned
    // relative to the viewport, and `position: absolute` children relative to
    // the nearest positioned ancestor, so when the clipper is not that
    // ancestor they stay visible. Typical case: `body { overflow: hidden }`
    // collapsed to 0px around a `position: fixed` app shell. A transform or
    // filter on the clipper (or on a wrapper between it and the child) breaks
    // the escape, because that element becomes the containing block for both
    // fixed and absolute descendants.
    //
    // https://www.w3.org/TR/CSS2/visufx.html#overflow
    // https://www.w3.org/TR/css-position-3/#def-cb
    // https://www.w3.org/TR/css-transforms-1/#transform-rendering
    const promoteEscapingDescendants = (
      host: Element,
      hostPosition: string,
      hostStyle: CSSStyleDeclaration,
      nestedTransform: boolean,
      nestedDistortion: boolean,
    ): CrawlNode | null => {
      if (clipsSubtree(hostStyle)) return null;
      const promoted: CrawlNode[] = [];
      const collect = (
        parent: Element,
        absEscapes: boolean,
        fixedEscapes: boolean,
      ) => {
        if (!absEscapes && !fixedEscapes) return;
        for (const child of childNodesOf(parent)) {
          if (child.nodeType !== 1) continue;
          if (atNodeCap()) return;
          const childEl = child as Element;
          const cs = getComputedStyle(childEl);
          if (cs.display === "none") continue;
          if (cs.display === "contents") {
            collect(childEl, absEscapes, fixedEscapes);
            continue;
          }
          if (cs.opacity === "0" || clipsSubtree(cs)) continue;
          const escapes =
            cs.position === "fixed"
              ? fixedEscapes
              : cs.position === "absolute"
                ? absEscapes
                : false;
          if (escapes) {
            const built = walk(childEl, nestedTransform, nestedDistortion);
            if (built) promoted.push(built);
            continue;
          }
          nodeCount++;
          const positionsFixedOrAbsolute =
            positionsFixedOrAbsoluteDescendants(cs);
          collect(
            childEl,
            absEscapes && cs.position === "static" && !positionsFixedOrAbsolute,
            fixedEscapes && !positionsFixedOrAbsolute,
          );
        }
      };
      const hostPositionsFixedOrAbsolute =
        positionsFixedOrAbsoluteDescendants(hostStyle);
      collect(
        host,
        hostPosition === "static" && !hostPositionsFixedOrAbsolute,
        !hostPositionsFixedOrAbsolute,
      );
      return wrapPromoted(promoted);
    };

    return withUnstuckSticky(el, cs, (style): CrawlNode | null => {
      const r = el.getBoundingClientRect();
      // display:contents generates no box, so its computed overflow cannot
      // clip descendants. Box-generating tiny wrappers still respect it.
      if (r.width <= 0 || r.height <= 0 || (r.width <= 1 && r.height <= 1)) {
        if (style.display !== "contents" && clipsOverflow(el, style)) {
          return promoteEscapingDescendants(
            el,
            style.position,
            cs,
            underTransform,
            underDistortion,
          );
        }
        return promoteVisibleDescendants(
          el,
          style,
          underTransform,
          underDistortion,
        );
      }

      // Transformed boxes can be off-screen while overflowing children remain
      // visible, so promote those children when overflow is not clipped.
      const pageRect = toPageRect(r, style.position);
      if (pageRect.x + pageRect.w <= 0 || pageRect.y + pageRect.h <= 0) {
        if (!hasCssTransform(style) || clipsOverflow(el, style)) {
          return null;
        }
        return promoteVisibleDescendants(
          el,
          style,
          underTransform,
          underDistortion,
        );
      }

      nodeCount++;

      const node: CrawlNode = {
        tag,
        rect: pageRect,
        style,
        children: [],
      };
      const componentName = componentBoundaryName(el);
      if (componentName) {
        node.componentName = componentName;
      }
      if (isClosedDetailsContent(el)) {
        node.enabled = false;
      }
      const finished = finishWalk(
        el,
        node,
        style,
        r,
        underTransform,
        underDistortion,
      );
      if (style.position === "fixed") {
        normalizeFixedDescendants(finished);
      }
      return finished;
    });
  }

  function sameOriginFrameDocument(el: HTMLIFrameElement): Document | null {
    const doc = el.contentDocument;
    return doc?.body ? doc : null;
  }

  // The frame's document is walked from its body. A scrolled frame freezes
  // its scrolled state the same way a scrolled container does.
  function finishFrame(
    node: CrawlNode,
    frameDoc: Document,
    r: DOMRectReadOnly,
    cs: CapturedStyle,
    underTransform: boolean,
    underDistortion: boolean,
  ): CrawlNode {
    const parentOrigin = frameOrigin;
    frameOrigin = {
      x: parentOrigin.x + r.left + px(cs.borderLeftWidth) + px(cs.paddingLeft),
      y: parentOrigin.y + r.top + px(cs.borderTopWidth) + px(cs.paddingTop),
    };
    frameDepth++;
    try {
      const body = walk(frameDoc.body, underTransform, underDistortion);
      if (body) node.children.push(body);
    } finally {
      frameOrigin = parentOrigin;
      frameDepth--;
    }
    frameDocuments.push(frameDoc);
    const scroller = frameDoc.scrollingElement;
    if (scroller && (scroller.scrollTop > 0 || scroller.scrollLeft > 0)) {
      node.scroll = {
        x: round2(scroller.scrollLeft),
        y: round2(scroller.scrollTop),
      };
    }
    return node;
  }

  function finishWalk(
    el: Element,
    node: CrawlNode,
    cs: CapturedStyle,
    r: DOMRectReadOnly,
    underTransform: boolean,
    underDistortion: boolean,
  ): CrawlNode {
    const tag = node.tag;

    // A scrolled clipping container (auto-scrolled sidebars, chat logs, ...)
    // shifts its children's rects by the scroll offset — flow layout can't be
    // reconstructed from that geometry, so the importer positions the children
    // absolutely inside the (clipping) frame instead.
    const scrollEl = el as HTMLElement;
    if (scrollEl.scrollTop > 0 || scrollEl.scrollLeft > 0) {
      node.scroll = {
        x: round2(scrollEl.scrollLeft),
        y: round2(scrollEl.scrollTop),
      };
    }

    // Rotations inflate client rects; retain the untransformed layout box.
    // Vertical text also needs it because the importer swaps its axes.
    const hasTransform = hasCssTransform(cs);
    const verticalWriting =
      cs.writingMode === "vertical-rl" ||
      cs.writingMode === "vertical-lr" ||
      cs.writingMode === "sideways-rl" ||
      cs.writingMode === "sideways-lr" ||
      cs.writingMode === "tb-rl" ||
      cs.writingMode === "tb";
    if (hasTransform || underTransform || verticalWriting) {
      const box = elementBoxSize(el, cs);
      if (box.w > 0 && box.h > 0) {
        node.box = { w: round2(box.w), h: round2(box.h) };
      }
    }
    node.styleScale = capturedStyleScale(el);
    const childUnderTransform = underTransform || hasTransform;
    const childUnderDistortion =
      underDistortion || (hasTransform && !isTranslationOnly(cs));

    const dataset = (el as HTMLElement | SVGElement).dataset;
    if (dataset && Object.keys(dataset).length > 0) {
      node.dataset = Object.assign({}, dataset) as Record<string, string>;
    }
    if (el.id) node.htmlId = el.id;
    if (tag === "a") {
      const href = el.getAttribute("href");
      if (href) node.href = href;
    }

    if (tag === "iframe" && !childUnderTransform) {
      const frameDoc = sameOriginFrameDocument(el as HTMLIFrameElement);
      if (frameDoc) {
        return finishFrame(
          node,
          frameDoc,
          r,
          cs,
          childUnderTransform,
          childUnderDistortion,
        );
      }
    }

    // Prefer a poster/frame; CORS failures fall back to host capture.
    if (tag === "video") {
      const video = el as HTMLVideoElement;
      const poster = video.poster || "";
      const frameSrc = poster ? "" : captureVideoFrame(video);
      if (poster || frameSrc) {
        node.imageSrc = poster || frameSrc;
      } else {
        markForCapture(node, el, r, cs.position);
      }
      applyColorFilters(node, el, r, cs.position);
      return node;
    }

    // Rasterized elements (and broken images) can't be reconstructed as nodes;
    // they import as an image capture where possible, else a placeholder frame.
    const img = el as HTMLImageElement;
    const imgSrc =
      tag === "img" ? img.currentSrc || el.getAttribute("src") || "" : "";
    if (RASTER_TAGS.has(tag) || (tag === "img" && !imgSrc)) {
      node.rasterize = true;
      if (tag === "svg") {
        try {
          const markup = serializeInlineSvg(el as SVGSVGElement);
          if (
            /<(path|rect|circle|ellipse|line|polyline|polygon|text|image|use)\b/i.test(
              markup,
            )
          ) {
            node.svgSource = markup;
          }
        } catch (_e) {
          try {
            const markup = el.outerHTML;
            if (
              /<(path|rect|circle|ellipse|line|polyline|polygon|text|image|use)\b/i.test(
                markup,
              )
            ) {
              node.svgSource = markup;
            }
          } catch (_e2) {}
        }
      } else if (tag === "canvas") {
        // Same-origin canvases export their own crisp pixels; a tainted
        // canvas throws (and a zero-size or blank one yields no image) —
        // fall back to the host screenshot of the region.
        try {
          const canvas = el as HTMLCanvasElement;
          const dataUrl =
            canvas.width > 0 && canvas.height > 0 && !isBlankCanvas(canvas)
              ? canvas.toDataURL("image/png")
              : "";
          if (dataUrl.indexOf("data:image/") === 0) {
            node.imageSrc = dataUrl;
          } else {
            markForCapture(node, el, r, cs.position);
          }
        } catch (_e) {
          markForCapture(node, el, r, cs.position);
        }
      } else if (tag === "iframe") {
        const src = el.getAttribute("src") || "";
        if (src) node.embedSrc = src;
        const thumb = embedThumbnailUrl(src, el.ownerDocument.baseURI);
        if (thumb) node.imageSrc = thumb;
      } else if (tag !== "img") {
        markForCapture(node, el, r, cs.position);
      }
      applyColorFilters(node, el, r, cs.position);
      return node;
    }
    if (tag === "img") {
      node.imageSrc = imgSrc;
      applyColorFilters(node, el, r, cs.position);
      return node;
    }

    // Form-control text comes from value/placeholder, not child nodes.
    if (tag === "input" || tag === "textarea") {
      const control = el as HTMLInputElement | HTMLTextAreaElement;
      const type = (el.getAttribute("type") || "text").toLowerCase();
      if (tag === "input") {
        node.inputType = type;
      }
      const NON_TEXT_INPUTS = new Set([
        "checkbox",
        "radio",
        "hidden",
        "range",
        "color",
        "file",
        "image",
      ]);
      let controlText = "";
      if (tag === "textarea") {
        controlText = control.value || control.placeholder || "";
      } else if (!NON_TEXT_INPUTS.has(type)) {
        controlText = control.value || control.placeholder || "";
      }
      if (controlText.trim().length > 0) {
        node.isTextLeaf = true;
        node.text = controlText;
      }
      if (
        tag === "input" &&
        !control.value &&
        control.placeholder &&
        controlText === control.placeholder
      ) {
        try {
          const phColor = getComputedStyle(el, "::placeholder").color;
          if (phColor) node.style.color = phColor;
        } catch (_e) {}
      }
      maybeMarkMaskPaint(node, el, cs, r);
      return node;
    }

    // `::before`/`::after` icons/badges (see `capturePseudo`). `::before` is
    // pushed now so it lands first regardless of which return path below is
    // taken; `::after` is pushed at each return so it stays last.
    const pseudoBefore = capturePseudo(el, "::before");
    const pseudoAfter = capturePseudo(el, "::after");
    if (pseudoBefore) node.children.push(pseudoBefore);

    // A normal-flow pseudo *icon* shifts the label (reflow beside the glyph),
    // so the element can't be a text leaf whose label fills the whole box —
    // that would overlap the icon. Decorative block bars (heading underlines
    // with empty `content`) sit below/above the text and must not block
    // flattening, or `9 thoughts on "<span>Title</span>"` splits into three
    // overlapping text runs.
    const hasInFlowIconPseudo =
      isInFlowIconPseudo(pseudoBefore) || isInFlowIconPseudo(pseudoAfter);
    if (pseudoBefore) delete pseudoBefore.inFlow;
    if (pseudoAfter) delete pseudoAfter.inFlow;

    const childNodes = childNodesOf(el);
    const elementChildren = childNodes.filter(
      (n): n is Element => n.nodeType === 1 && (n as Element).tagName !== "BR",
    );
    const directText = childNodes.some(
      (n) => n.nodeType === 3 && (n.textContent || "").trim(),
    );
    // `innerText` doesn't pierce shadow roots — for shadow hosts, fall back to
    // concatenating text from the nodes we're actually walking.
    const innerText = (el as HTMLElement).innerText;
    let text = innerText ? innerText.replace(/\u00a0/g, " ") : "";
    if (!text.trim() && el.shadowRoot) {
      text = childNodes
        .map((n) =>
          n.nodeType === 3
            ? n.textContent
            : n.nodeType === 1 && (n as HTMLElement).innerText
              ? (n as HTMLElement).innerText
              : "",
        )
        .join("")
        .replace(/\u00a0/g, " ");
    }

    // Flatten inline children into the parent's text only when they are purely
    // textual — an inline icon/image (e.g. an SVG next to a label) carries
    // visual content and must be kept as its own child instead.
    const isTextLeaf =
      !hasInFlowIconPseudo &&
      text.trim().length > 0 &&
      (elementChildren.length === 0 ||
        (directText &&
          elementChildren.every((c) => isInline(c) && !containsVisual(c)) &&
          !hasRestyledWholeLines(cs, childNodes, elementChildren)));

    if (isTextLeaf) {
      node.isTextLeaf = true;
      node.text = text;
      // Text bounds distinguish centering from wrapping. Ignore them under
      // rotation/scale/skew because Range returns only the transformed AABB.
      if (!childUnderDistortion) {
        try {
          const range = el.ownerDocument.createRange();
          range.selectNodeContents(el);
          let l = Infinity,
            t2 = Infinity,
            rr = -Infinity,
            b = -Infinity;
          for (const rc of Array.from(range.getClientRects())) {
            if (rc.width <= 0 || rc.height <= 0) continue;
            if (rc.left < l) l = rc.left;
            if (rc.top < t2) t2 = rc.top;
            if (rc.right > rr) rr = rc.right;
            if (rc.bottom > b) b = rc.bottom;
          }
          if (rr > l && b > t2) {
            node.textRect = {
              x: round2(l + frameOrigin.x + window.scrollX),
              y: round2(t2 + frameOrigin.y + window.scrollY),
              w: round2(rr - l),
              h: round2(b - t2),
            };
          }
        } catch (_e) {}
      }
      if (pseudoAfter) node.children.push(pseudoAfter);
      maybeMarkMaskPaint(node, el, cs, r);
      return node;
    }

    // Preserve direct text alongside visual children, in DOM paint order.
    const consumed = new Set<Node>();
    for (const child of childNodes) {
      if (
        child.nodeType === 3 &&
        (child.textContent || "").trim() &&
        !consumed.has(child)
      ) {
        const run = buildTextRun(child, cs, consumed);
        if (run) node.children.push(run);
      } else if (child.nodeType === 1 && (child as Element).tagName !== "BR") {
        const built = walk(
          child as Element,
          childUnderTransform,
          childUnderDistortion,
        );
        if (built) node.children.push(built);
      }
    }
    if (pseudoAfter) node.children.push(pseudoAfter);
    maybeMarkMaskPaint(node, el, cs, r);
    return node;
  }

  // Solid page canvas color when body/html are transparent. Browsers still
  // paint the viewport with the CSS `Canvas` system color (white in light
  // mode, dark when `color-scheme: dark`). Only needed for whole-page
  // imports — element picks keep their own transparent backgrounds.
  function isTransparentBg(value: string) {
    return (
      !value ||
      value === "transparent" ||
      value === "rgba(0, 0, 0, 0)" ||
      value === "rgba(0,0,0,0)"
    );
  }
  function pageCanvasColor() {
    const bodyBg = getComputedStyle(document.body).backgroundColor;
    if (!isTransparentBg(bodyBg)) return bodyBg;
    const htmlBg = getComputedStyle(document.documentElement).backgroundColor;
    if (!isTransparentBg(htmlBg)) return htmlBg;
    const probe = document.createElement("div");
    probe.style.cssText =
      "position:absolute;left:0;top:0;width:1px;height:1px;pointer-events:none;background-color:Canvas";
    document.documentElement.appendChild(probe);
    const canvas = getComputedStyle(probe).backgroundColor;
    probe.remove();
    return isTransparentBg(canvas) ? "rgb(255, 255, 255)" : canvas;
  }

  const picked = picker?.selected;
  const wholePage = !picked?.isConnected || picked === document.body;
  // Best-effort preparation; a failure here must not fail the crawl.
  if (wholePage) contentLimit = await preScrollPage().catch(() => undefined);
  if (picker) picker.hideOverlay();
  const rootElement =
    picked?.isConnected && picked !== document.body ? picked : document.body;
  const viewportRect = {
    x: 0,
    y: 0,
    w: window.innerWidth,
    h: window.innerHeight,
  };
  const built = walk(rootElement, false, false);
  const root: CrawlNode =
    wholePage && built && built.tag !== "body"
      ? { tag: "body", rect: viewportRect, style: {}, children: [built] }
      : built || { tag: "body", rect: viewportRect, style: {}, children: [] };
  if (picker) picker.showOverlay();
  const pageBackground = wholePage ? pageCanvasColor() : undefined;
  const limit = contentLimit;
  const cropToLimit = (node: CrawlNode, bottom: number) => {
    if (!node.children?.length) return;
    if (node.rect.y + node.rect.h > bottom) {
      node.rect.h = round2(Math.max(0, bottom - node.rect.y));
    }
    for (const child of node.children) cropToLimit(child, bottom);
  };
  if (limit !== undefined) cropToLimit(root, limit);
  const documentHeight = wholePage
    ? Math.min(
        limit ?? Infinity,
        Math.max(
          document.documentElement.scrollHeight,
          document.documentElement.offsetHeight,
          document.documentElement.clientHeight,
          document.body.scrollHeight,
          document.body.offsetHeight,
          document.body.clientHeight,
        ),
      )
    : 0;

  const fontFaces: CapturedFontFace[] = [];
  const seenFontFaces = new Set<string>();
  // Relative url()s in @font-face resolve against the declaring stylesheet,
  // not the page (a theme CSS at /themes/x/dist/styles/ referencing
  // ../../assets/fonts/ must not resolve from the page root).
  const resolveSrcUrls = (src: string, base: string) =>
    src.replace(
      /url\(\s*(['"]?)([^'")]+)\1\s*\)/g,
      (whole: string, _q: string, url: string) => {
        if (/^(data|https?):/i.test(url)) return whole;
        try {
          return `url("${new URL(url, base).href}")`;
        } catch (_e) {
          return whole;
        }
      },
    );
  const blockedStyleSheetUrls: string[] = [];
  const collectFontFaces = (
    rules: CSSRuleList,
    styleSheetUrl: string,
  ): void => {
    for (const rule of Array.from(rules) as CrawlCssRule[]) {
      if (rule.cssRules) {
        try {
          collectFontFaces(rule.cssRules, styleSheetUrl);
        } catch (_e) {}
      }
      if (rule.styleSheet) {
        try {
          collectFontFaces(
            rule.styleSheet.cssRules,
            rule.styleSheet.href || styleSheetUrl,
          );
        } catch (_e) {
          if (rule.styleSheet.href) {
            blockedStyleSheetUrls.push(rule.styleSheet.href);
          }
        }
      }
      // CSSFontFaceRule has type 5 (CSSRule.FONT_FACE_RULE).
      if (rule.type !== 5 || !rule.style) continue;
      const family = (rule.style.getPropertyValue("font-family") || "")
        .trim()
        .replace(/^['"]|['"]$/g, "");
      const src = (rule.style.getPropertyValue("src") || "").trim();
      if (!family || !src) continue;
      const weight =
        (rule.style.getPropertyValue("font-weight") || "").trim() || undefined;
      const style =
        (rule.style.getPropertyValue("font-style") || "").trim() || undefined;
      const key = `${family}|${weight || ""}|${style || ""}`;
      if (seenFontFaces.has(key)) continue;
      seenFontFaces.add(key);
      const base =
        rule.parentStyleSheet?.href || styleSheetUrl || location.href;
      fontFaces.push({ family, src: resolveSrcUrls(src, base), weight, style });
    }
  };
  for (const doc of [document, ...frameDocuments]) {
    try {
      for (const sheet of Array.from(doc.styleSheets)) {
        let rules;
        try {
          rules = sheet.cssRules;
        } catch (_e) {
          if (sheet.href) blockedStyleSheetUrls.push(sheet.href);
          continue;
        }
        if (rules) collectFontFaces(rules, sheet.href || doc.URL);
      }
    } catch (_e) {}
  }

  // Cross-origin stylesheets render without exposing cssRules. Fetch the
  // blocked sheets, parse them with Chromium's CSS parser, and collect their
  // font faces with strict download bounds.
  const MAX_EXTERNAL_STYLE_SHEETS = 128;
  const MAX_EXTERNAL_STYLE_SHEET_BYTES = 2 * 1024 * 1024;
  const MAX_TOTAL_EXTERNAL_STYLE_BYTES = 16 * 1024 * 1024;
  let externalStyleSheetBytes = 0;
  const readBoundedStyleSheet = async (
    response: Response,
  ): Promise<string | null> => {
    const declaredLength = Number(response.headers.get("content-length"));
    if (
      Number.isFinite(declaredLength) &&
      declaredLength > MAX_EXTERNAL_STYLE_SHEET_BYTES
    ) {
      return null;
    }
    if (!response.body) return null;

    const reader = response.body.getReader();
    const decoder = new TextDecoder();
    let bytes = 0;
    let text = "";
    while (true) {
      const chunk = await reader.read();
      if (chunk.done) break;
      bytes += chunk.value.byteLength;
      externalStyleSheetBytes += chunk.value.byteLength;
      if (
        bytes > MAX_EXTERNAL_STYLE_SHEET_BYTES ||
        externalStyleSheetBytes > MAX_TOTAL_EXTERNAL_STYLE_BYTES
      ) {
        await reader.cancel();
        return null;
      }
      text += decoder.decode(chunk.value, { stream: true });
    }
    return text + decoder.decode();
  };

  const importedStyleSheetUrls = (text: string, base: string): string[] => {
    const urls: string[] = [];
    const pattern =
      /@import\s+(?:url\(\s*(['"]?)([^'")]+)\1\s*\)|(['"])([^'"]+)\3)/gi;
    let match: RegExpExecArray | null = pattern.exec(text);
    while (match) {
      try {
        const url = new URL(match[2] ?? match[4], base);
        if (url.protocol === "http:" || url.protocol === "https:") {
          urls.push(url.href);
        }
      } catch (_e) {}
      match = pattern.exec(text);
    }
    return urls;
  };

  const queuedStyleSheetUrls = new Set<string>();
  let pendingStyleSheetUrls: string[] = [];
  const enqueueStyleSheet = (url: string) => {
    if (
      queuedStyleSheetUrls.size >= MAX_EXTERNAL_STYLE_SHEETS ||
      queuedStyleSheetUrls.has(url)
    ) {
      return;
    }
    queuedStyleSheetUrls.add(url);
    pendingStyleSheetUrls.push(url);
  };
  for (const url of blockedStyleSheetUrls) enqueueStyleSheet(url);

  while (pendingStyleSheetUrls.length > 0) {
    const batch = pendingStyleSheetUrls;
    pendingStyleSheetUrls = [];
    const externalStyleSheets = await Promise.all(
      batch.map(async (url): Promise<{ url: string; text: string } | null> => {
        try {
          const response = await fetch(url, {
            signal: AbortSignal.timeout(CRAWL_FETCH_TIMEOUT_MS),
          });
          if (!response.ok) return null;
          const text = await readBoundedStyleSheet(response);
          return text ? { url: response.url || url, text } : null;
        } catch (_e) {
          return null;
        }
      }),
    );
    for (const external of externalStyleSheets) {
      if (!external) continue;
      for (const url of importedStyleSheetUrls(external.text, external.url)) {
        enqueueStyleSheet(url);
      }
      if (!/@font-face/i.test(external.text)) continue;
      try {
        const sheet = new CSSStyleSheet();
        sheet.replaceSync(external.text);
        collectFontFaces(sheet.cssRules, external.url);
      } catch (_e) {}
    }
  }

  // Resolve same-origin mask SVGs before returning the serialized snapshot.
  const maskNodes: CrawlNode[] = [];
  const collectMaskNodes = (node: CrawlNode) => {
    if (node.maskSrc && !node.svgSource) maskNodes.push(node);
    for (const child of node.children) collectMaskNodes(child as CrawlNode);
  };
  collectMaskNodes(root as CrawlNode);
  const uniqueMaskUrls = new Map<string, CrawlNode[]>();
  for (const node of maskNodes) {
    const url = node.maskSrc as string;
    const list = uniqueMaskUrls.get(url);
    if (list) list.push(node);
    else uniqueMaskUrls.set(url, [node]);
  }
  await Promise.all(
    [...uniqueMaskUrls].map(async ([url, nodes]) => {
      try {
        let text = "";
        if (url.startsWith("data:image/svg+xml")) {
          text = decodeDataUriText(url) ?? "";
          if (!text) return;
        } else {
          const response = await fetch(url, {
            credentials: "same-origin",
            signal: AbortSignal.timeout(CRAWL_FETCH_TIMEOUT_MS),
          });
          if (!response.ok) return;
          text = await response.text();
        }
        const trimmed = text.trim();
        if (
          trimmed.indexOf("<svg") < 0 &&
          trimmed.indexOf("<SVG") < 0 &&
          trimmed.indexOf("<?xml") !== 0
        ) {
          return;
        }
        for (const node of nodes) {
          node.svgSource = text;
          delete node.rasterize;
          delete node.captureRect;
        }
      } catch (_e) {}
    }),
  );

  return {
    url: location.href,
    viewport: { w: window.innerWidth, h: window.innerHeight },
    documentHeight:
      documentHeight > window.innerHeight ? round2(documentHeight) : undefined,
    dpr: window.devicePixelRatio || 1,
    root,
    pageBackground,
    fontFaces,
    truncated: truncated || undefined,
  };
}
