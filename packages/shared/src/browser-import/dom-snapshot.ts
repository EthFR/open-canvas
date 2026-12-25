/**
 * A rectangle in absolute page coordinates (CSS pixels).
 * `getBoundingClientRect` values are converted by adding `window.scrollX/Y`
 * (except `position: fixed`, which stays viewport-pinned). Sticky elements are
 * measured in their natural in-flow position, not while stuck to the viewport.
 */
export interface DomRect {
  x: number;
  y: number;
  w: number;
  h: number;
}

export interface DomSnapshotNode {
  tag: string;
  componentName?: string;
  rect: DomRect;
  /**
   * Untransformed border-box size (`offsetWidth`/`offsetHeight`), captured only
   * when the element has a CSS `transform`. `rect` is the rotated element's
   * axis-aligned bounding box, so it is larger than the element; `box` is the
   * true size used for rotated nodes.
   */
  box?: { w: number; h: number };
  style: Record<string, string>;
  /**
   * Uniform scale between this node's `style` lengths and its measured `rect`,
   * accumulated from its own and its ancestors' CSS `transform` (a design mock
   * shrunk into a card with `transform: scale(0.4)`). Rects are measured after
   * those transforms while computed lengths stay authored, so the importer
   * multiplies the style lengths by this factor. Omitted when 1.
   */
  styleScale?: number;
  dataset?: Record<string, string>;
  htmlId?: string;
  href?: string;
  /**
   * An `<input>` element's `type` attribute (lowercased; defaults to `"text"`
   * when omitted). Used so empty checkboxes/radios/etc. aren't imported as
   * text-field frames.
   */
  inputType?: string;
  text?: string;
  isTextLeaf?: boolean;
  /**
   * Tight bounds of a text leaf's rendered text (union of its line boxes,
   * measured with a Range). Distinguishes a single line centered in a tall box
   * from soft-wrapped lines that fill it — `rect` alone can't tell them apart.
   */
  textRect?: DomRect;
  imageSrc?: string;
  svgSource?: string;
  /**
   * `mask-image` URL of an icon painted via mask + `background-color`. The
   * capture host fetches it; when it's an SVG the markup goes to `svgSource`
   * and the importer vectorizes it recolored to the element's background
   * (dropping the `captureRect` screenshot fallback).
   */
  maskSrc?: string;
  /**
   * Element should be reproduced as a single image — canvas/video/etc. No
   * capture is available, so the importer emits a placeholder frame.
   */
  rasterize?: boolean;
  /**
   * `src` of a cross-origin `<iframe>` embed. The capture host may resolve a
   * poster thumbnail into `imageSrc`; otherwise `rasterize` applies.
   * Iframes are not compositor-screenshotted — stacked overlays (sticky
   * headers, hero text) would paint into the capture. Same-origin iframes are
   * crawled instead: their document is the node's child subtree.
   */
  embedSrc?: string;
  /**
   * Page-coordinate region (CSS px) of an element whose pixels couldn't be
   * captured in the page (video without a grabbable frame, tainted canvas,
   * object, embed). The capture host may screenshot this region and set
   * `imageSrc`; otherwise `rasterize` applies.
   */
  captureRect?: DomRect;
  /**
   * Scroll offset of a scrolled clipping container (`overflow` ≠ visible with
   * `scrollTop`/`scrollLeft` > 0). Its children's rects are shifted by this
   * offset relative to its own box, so the importer positions them absolutely
   * instead of reconstructing a flow layout from the geometry.
   */
  scroll?: { x: number; y: number };
  /**
   * When `false`, the element is in the DOM tree with a measurable box but not
   * shown (e.g. content inside a closed `<details>`). The importer keeps the
   * node and sets Pencil `enabled: false` so it appears hidden in the layer
   * list. Omitted/`true` means visible.
   */
  enabled?: boolean;
  children: DomSnapshotNode[];
}

/**
 * A captured `@font-face` rule. `src` is the raw CSS `src` value with relative
 * `url(...)`s resolved to absolute (data: URIs are left inline). Weight/style
 * are raw CSS strings (e.g. `"700"`, `"100 900"`, `"italic"`).
 */
export interface CapturedFontFace {
  family: string;
  src: string;
  weight?: string;
  style?: string;
}

export interface DomSnapshot {
  url: string;
  viewport: { w: number; h: number };
  documentHeight?: number;
  dpr: number;
  root: DomSnapshotNode;
  /**
   * Effective page canvas color for whole-page imports (not element picks).
   * Resolved as body → html → CSS `Canvas` system color, because both
   * `<body>` and `<html>` often compute to transparent while the browser
   * still paints a solid viewport background.
   */
  pageBackground?: string;
  /** Captured `@font-face` rules. */
  fontFaces?: CapturedFontFace[];
  truncated?: boolean;
}
