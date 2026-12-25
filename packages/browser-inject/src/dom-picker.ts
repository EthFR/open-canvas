import type {
  BrowserViewFlexSizing,
  BrowserViewPathEntry,
  BrowserViewPick,
  BrowserViewPickedElement,
} from "@ha/shared";
import { COLORS } from "@ha/shared/browser-import/colors";
import type { ComponentNameResolver } from "./component-name-source.js";
import {
  MAX_SPACING_LABELS,
  SPACING_LABEL_ATTRIBUTE,
  type SpacingLabel,
  SpacingLabelKind,
  spacingLabelBackground,
} from "./spacing-label.js";

export type DomPickerEvent =
  | { type: "update"; value: BrowserViewPick | null }
  | { type: "import" }
  | { type: "screenshot" };

export const DOM_PICKER_OVERLAY_BINDING = "__penPickerOverlayChanged";

export interface DomPickerConfig {
  measureColor: string;
}

export const DOM_PICKER_CONFIG: DomPickerConfig = {
  measureColor: "#F24518",
};

const MAX_MEASUREMENTS = 4;
const MEASURE_LABEL_GAP = 4;

interface MeasureGuide {
  line: HTMLDivElement;
  extension: HTMLDivElement;
  label: HTMLDivElement;
}

export interface DomPickerRect {
  x: number;
  y: number;
  width: number;
  height: number;
}

type DomPickerAction = "import" | "screenshot";

function describe(element: Element) {
  let label = element.tagName.toLowerCase();
  if (element.id) label += `#${element.id}`;
  const classAttr = element.getAttribute?.("class");
  if (classAttr) {
    const classes = classAttr.trim().split(/\s+/);
    for (let i = 0; i < classes.length && i < 2; i++) {
      if (classes[i]) label += `.${classes[i]}`;
    }
  }
  return label.length > 48 ? `${label.slice(0, 48)}…` : label;
}

function placeBox(
  box: HTMLElement,
  rect: DOMRectReadOnly,
  origin: DOMRectReadOnly,
) {
  box.style.display = "block";
  box.style.left = `${rect.left - origin.left}px`;
  box.style.top = `${rect.top - origin.top}px`;
  box.style.width = `${rect.width}px`;
  box.style.height = `${rect.height}px`;
}

enum MeasurementAxis {
  Horizontal = 0,
  Vertical = 1,
}

interface Measurement {
  axis: MeasurementAxis;
  start: [number, number];
  end: [number, number];
  extensionEnd: [number, number];
}

const MIN_MEASURED_DISTANCE = 0.005;

function formatMeasurement(length: number): string {
  return String(Math.round(length * 100) / 100);
}

// The canvas measurement tool's geometry: per axis, the gap between the two
// rects, or both edge insets when one sits inside the other.
function measureBetweenRects(
  source: DOMRectReadOnly,
  target: DOMRectReadOnly,
  out: Measurement[],
): void {
  out.length = 0;
  const sourceMin: [number, number] = [source.left, source.top];
  const sourceMax: [number, number] = [source.right, source.bottom];
  const targetMin: [number, number] = [target.left, target.top];
  const targetMax: [number, number] = [target.right, target.bottom];

  for (let axis = 0; axis < 2; axis++) {
    const crossAxis = axis === 0 ? 1 : 0;
    const crossOverlaps =
      Math.max(sourceMin[crossAxis], targetMin[crossAxis]) <=
      Math.min(sourceMax[crossAxis], targetMax[crossAxis]);
    const sourceCenter = (sourceMin[crossAxis] + sourceMax[crossAxis]) / 2;
    const targetReach = Math.min(
      Math.max(sourceCenter, targetMin[crossAxis]),
      targetMax[crossAxis],
    );

    if (sourceMax[axis] <= targetMin[axis]) {
      pushMeasurement(
        out,
        axis,
        sourceMax[axis],
        targetMin[axis],
        sourceCenter,
        targetReach,
      );
    } else if (targetMax[axis] <= sourceMin[axis]) {
      pushMeasurement(
        out,
        axis,
        sourceMin[axis],
        targetMax[axis],
        sourceCenter,
        targetReach,
      );
    } else if (crossOverlaps) {
      pushMeasurement(
        out,
        axis,
        sourceMin[axis],
        targetMin[axis],
        sourceCenter,
        targetReach,
      );
      pushMeasurement(
        out,
        axis,
        sourceMax[axis],
        targetMax[axis],
        sourceCenter,
        targetReach,
      );
    }
  }
}

function pushMeasurement(
  out: Measurement[],
  axis: MeasurementAxis,
  from: number,
  to: number,
  sourceCenter: number,
  targetReach: number,
): void {
  if (Math.abs(from - to) < MIN_MEASURED_DISTANCE) return;
  const crossAxis = axis === 0 ? 1 : 0;
  const start: [number, number] = [0, 0];
  const end: [number, number] = [0, 0];
  const extensionEnd: [number, number] = [0, 0];
  start[axis] = from;
  start[crossAxis] = sourceCenter;
  end[axis] = to;
  end[crossAxis] = sourceCenter;
  extensionEnd[axis] = to;
  extensionEnd[crossAxis] = targetReach;
  out.push({ axis, start, end, extensionEnd });
}

function snapToDevicePixel(value: number) {
  const ratio = window.devicePixelRatio || 1;
  return Math.round(value * ratio) / ratio;
}

/** Places an axis-aligned segment; `cross` is its centerline on the other axis. */
function placeSegment(
  el: HTMLElement,
  axis: MeasurementAxis,
  from: number,
  to: number,
  cross: number,
  thickness: number,
) {
  const min = snapToDevicePixel(Math.min(from, to));
  const length = snapToDevicePixel(Math.max(from, to)) - min;
  const crossStart = snapToDevicePixel(cross - thickness / 2);
  el.style.display = "block";
  switch (axis) {
    case MeasurementAxis.Horizontal:
      el.style.left = `${min}px`;
      el.style.top = `${crossStart}px`;
      el.style.width = `${length}px`;
      el.style.height = `${thickness}px`;
      break;
    case MeasurementAxis.Vertical:
      el.style.left = `${crossStart}px`;
      el.style.top = `${min}px`;
      el.style.width = `${thickness}px`;
      el.style.height = `${length}px`;
      break;
  }
}

function sameBox(a: DOMRectReadOnly, b: DOMRectReadOnly) {
  return (
    Math.abs(a.left - b.left) < 0.5 &&
    Math.abs(a.top - b.top) < 0.5 &&
    Math.abs(a.right - b.right) < 0.5 &&
    Math.abs(a.bottom - b.bottom) < 0.5
  );
}

/** The nearest ancestor with a box of its own; same-size wrappers are skipped. */
function closestContainer(element: Element): Element | null {
  const rect = element.getBoundingClientRect();
  for (let el = element.parentElement; el; el = el.parentElement) {
    const r = el.getBoundingClientRect();
    if (r.width === 0 && r.height === 0) continue;
    if (!sameBox(r, rect)) return el;
  }
  return null;
}

function buildChain(element: Element) {
  const chain: Element[] = [];
  let el: Element | null = element;
  while (el && el !== document.documentElement) {
    chain.unshift(el);
    el = el.parentElement;
  }
  return chain;
}

function ensurePickSelector(element: Element): string {
  let id = element.getAttribute("data-pencil-pick-id");
  if (!id) {
    id = `p${Math.random().toString(36).slice(2, 8)}`;
    element.setAttribute("data-pencil-pick-id", id);
  }
  return `[data-pencil-pick-id="${id}"]`;
}

function isZeroLength(value: string): boolean {
  return value === "0px" || value === "0" || value === "0%";
}

function collapseBox(
  top: string,
  right: string,
  bottom: string,
  left: string,
): string | undefined {
  if (
    isZeroLength(top) &&
    isZeroLength(right) &&
    isZeroLength(bottom) &&
    isZeroLength(left)
  ) {
    return undefined;
  }
  if (top === right && right === bottom && bottom === left) return top;
  if (top === bottom && right === left) return `${top} ${right}`;
  if (right === left) return `${top} ${right} ${bottom}`;
  return `${top} ${right} ${bottom} ${left}`;
}

function firstFontFamily(value: string): string {
  const first = (value.split(",")[0] ?? value).trim();
  return first.replace(/^["']|["']$/g, "");
}

const TYPOGRAPHIC_TAGS = new Set([
  "a",
  "abbr",
  "b",
  "blockquote",
  "button",
  "caption",
  "cite",
  "code",
  "dd",
  "dfn",
  "dt",
  "em",
  "figcaption",
  "h1",
  "h2",
  "h3",
  "h4",
  "h5",
  "h6",
  "i",
  "input",
  "label",
  "legend",
  "li",
  "mark",
  "option",
  "p",
  "pre",
  "q",
  "s",
  "small",
  "span",
  "strong",
  "sub",
  "summary",
  "sup",
  "td",
  "textarea",
  "th",
  "time",
  "u",
  "var",
]);

/** Font/color chips only for elements that actually render text. */
function isTypographicElement(element: Element): boolean {
  const tag = element.tagName.toLowerCase();
  if (element.namespaceURI === "http://www.w3.org/2000/svg") {
    return tag === "text" || tag === "tspan" || tag === "textpath";
  }
  if (TYPOGRAPHIC_TAGS.has(tag)) return true;
  for (let i = 0; i < element.childNodes.length; i++) {
    const node = element.childNodes[i];
    if (
      node.nodeType === Node.TEXT_NODE &&
      (node.textContent?.trim().length ?? 0) > 0
    ) {
      return true;
    }
  }
  return false;
}

// The flex longhands compute on every element, so `0 1 auto` only means
// anything when the parent actually lays this element out as a flex item.
function isFlexItem(element: Element, cs: CSSStyleDeclaration): boolean {
  if (cs.position === "absolute" || cs.position === "fixed") return false;
  const parent = element.parentElement;
  if (!parent) return false;
  const parentDisplay = getComputedStyle(parent).display;
  return parentDisplay === "flex" || parentDisplay === "inline-flex";
}

// Prefer the `flex` shorthand when present (`1 1 0%` for Tailwind flex-1);
// some engines resolve flex-basis to a used px length on the longhands.
function flexItemSizing(
  element: Element,
  cs: CSSStyleDeclaration,
): BrowserViewFlexSizing | undefined {
  if (!isFlexItem(element, cs)) return undefined;
  const flex = (cs.flex || "").trim();
  const parts = flex && flex !== "none" ? flex.split(/\s+/) : null;
  return {
    grow: parts?.[0] || cs.flexGrow,
    shrink: parts?.[1] || cs.flexShrink,
    basis: parts?.[2] || cs.flexBasis,
  };
}

function summarizeStyles(element: Element) {
  const cs = getComputedStyle(element);
  const styles: NonNullable<BrowserViewPickedElement["styles"]> = {};

  // Colors are forwarded exactly as the page computed them; the host
  // normalizes them (hex conversion, dropping fully transparent values).
  if (cs.backgroundColor) styles.backgroundColor = cs.backgroundColor;
  const bgImage = cs.backgroundImage;
  if (bgImage && bgImage !== "none" && /gradient\(/i.test(bgImage)) {
    styles.backgroundImage = bgImage;
  }

  const borderWidths = [
    cs.borderTopWidth,
    cs.borderRightWidth,
    cs.borderBottomWidth,
    cs.borderLeftWidth,
  ];
  const borderStyles = [
    cs.borderTopStyle,
    cs.borderRightStyle,
    cs.borderBottomStyle,
    cs.borderLeftStyle,
  ];
  const borderColors = [
    cs.borderTopColor,
    cs.borderRightColor,
    cs.borderBottomColor,
    cs.borderLeftColor,
  ];
  const borderIndex = borderWidths.findIndex(
    (width, i) => !isZeroLength(width) && borderStyles[i] !== "none",
  );
  if (borderIndex !== -1) {
    const uniform =
      borderWidths.every((w) => w === borderWidths[0]) &&
      borderStyles.every((s) => s === borderStyles[0]) &&
      borderColors.every((c) => c === borderColors[0]);
    const i = uniform ? 0 : borderIndex;
    styles.border = `${borderWidths[i]} ${borderStyles[i]}`;
    if (borderColors[i]) styles.borderColor = borderColors[i];
  }

  const radius = collapseBox(
    cs.borderTopLeftRadius,
    cs.borderTopRightRadius,
    cs.borderBottomRightRadius,
    cs.borderBottomLeftRadius,
  );
  if (radius) styles.borderRadius = radius;

  const padding = collapseBox(
    cs.paddingTop,
    cs.paddingRight,
    cs.paddingBottom,
    cs.paddingLeft,
  );
  if (padding) styles.padding = padding;

  const margin = collapseBox(
    cs.marginTop,
    cs.marginRight,
    cs.marginBottom,
    cs.marginLeft,
  );
  if (margin) styles.margin = margin;

  if (isTypographicElement(element)) {
    if (cs.color) styles.color = cs.color;
    if (cs.fontFamily) styles.fontFamily = firstFontFamily(cs.fontFamily);
    if (cs.fontSize) styles.fontSize = cs.fontSize;
    if (
      cs.fontWeight &&
      cs.fontWeight !== "400" &&
      cs.fontWeight !== "normal"
    ) {
      styles.fontWeight = cs.fontWeight;
    }
    if (cs.lineHeight && cs.lineHeight !== "normal") {
      styles.lineHeight = cs.lineHeight;
    }
  }

  const display = cs.display;
  if (
    display === "flex" ||
    display === "inline-flex" ||
    display === "grid" ||
    display === "inline-grid" ||
    display === "none"
  ) {
    styles.display = display;
    if (
      (display === "flex" || display === "inline-flex") &&
      cs.flexDirection &&
      cs.flexDirection !== "row"
    ) {
      styles.flexDirection = cs.flexDirection;
    }
    if (
      cs.justifyContent &&
      cs.justifyContent !== "normal" &&
      cs.justifyContent !== "flex-start" &&
      cs.justifyContent !== "start"
    ) {
      styles.justifyContent = cs.justifyContent;
    }
    if (
      cs.alignItems &&
      cs.alignItems !== "normal" &&
      cs.alignItems !== "stretch"
    ) {
      styles.alignItems = cs.alignItems;
    }
    if (cs.gap && !isZeroLength(cs.gap)) styles.gap = cs.gap;
  }

  const flex = flexItemSizing(element, cs);
  if (flex) styles.flex = flex;

  if (cs.position && cs.position !== "static") {
    styles.position = cs.position;
    if (cs.top !== "auto") styles.top = cs.top;
    if (cs.right !== "auto") styles.right = cs.right;
    if (cs.bottom !== "auto") styles.bottom = cs.bottom;
    if (cs.left !== "auto") styles.left = cs.left;
  }
  if (cs.zIndex && cs.zIndex !== "auto") styles.zIndex = cs.zIndex;

  if (cs.opacity && cs.opacity !== "1") styles.opacity = cs.opacity;
  if (cs.boxShadow && cs.boxShadow !== "none") {
    styles.boxShadow = cs.boxShadow;
  }

  return Object.keys(styles).length > 0 ? styles : undefined;
}

function selectableChild(parent: Element): Element | null {
  for (const child of parent.children) {
    if (child.hasAttribute("data-pencil-picker")) continue;
    const rect = child.getBoundingClientRect();
    if (rect.width > 0 && rect.height > 0) return child;
  }
  return null;
}

function selectableSibling(
  element: Element,
  direction: number,
): Element | null {
  let el =
    direction > 0 ? element.nextElementSibling : element.previousElementSibling;
  while (el) {
    if (!el.hasAttribute("data-pencil-picker")) {
      const rect = el.getBoundingClientRect();
      if (rect.width > 0 && rect.height > 0) return el;
    }
    el = direction > 0 ? el.nextElementSibling : el.previousElementSibling;
  }
  return null;
}

function pickTarget(event: Event): Element | null {
  const element = event.target;
  return element instanceof Element &&
    !element.hasAttribute("data-pencil-picker")
    ? element
    : null;
}

function swallow(event: Event) {
  event.preventDefault();
  event.stopImmediatePropagation();
}

export class DomPicker {
  private picking = false;
  private hovered: Element | null = null;
  private resolvePick: ((value: BrowserViewPick | null) => void) | null = null;
  private resolveEvent: ((event: DomPickerEvent) => void) | null = null;
  // undefined = nothing queued; null = selection cleared.
  private pendingUpdate: BrowserViewPick | null | undefined = undefined;
  private pendingAction: DomPickerAction | null = null;
  // Breadcrumb chain: elements from <body> down to the deepest element
  // visited on the current branch. The selection is always on this chain;
  // entries below it are drill-down memory for ArrowDown/crumb clicks.
  private pathElements: Element[] = [];
  // Latched by hideOverlay() during captures — refreshOverlay() honors it,
  // so scroll/resize events can't re-show the highlight mid-screenshot.
  private overlayHidden = false;
  // Browser View page zoom (Electron setZoomFactor). Overlay chrome scales
  // inversely so outlines/fonts stay a constant screen size.
  private pageZoom = 1;
  // Alt shows distances like the canvas measurement tool.
  private altHeld = false;
  private readonly measurements: Measurement[] = [];
  private readonly measureGuides: MeasureGuide[] = [];
  private highlightElement: Element | undefined;
  private highlightRect: DomPickerRect | undefined;
  private nativeInspect = false;

  private spacingRevision = 0;
  private spacingLayer: HTMLDivElement | undefined;
  private readonly spacingElements: HTMLDivElement[] = [];

  private selectedElement: Element | null = null;

  private readonly layer: HTMLDivElement;
  private readonly overlay: HTMLDivElement;
  private readonly hoverOverlay: HTMLDivElement;
  private readonly containerOverlay: HTMLDivElement;
  private readonly cursorStyle: HTMLStyleElement;
  private readonly pickHandlers: Record<string, EventListener>;
  private readonly pickEvents: string[];

  constructor(
    private readonly config: DomPickerConfig,
    private readonly resolver?: ComponentNameResolver,
  ) {
    // Sweep chrome a disposed instance may have orphaned.
    document.querySelectorAll("[data-pencil-picker]").forEach((el) => {
      el.remove();
    });

    this.layer = document.createElement("div");
    this.layer.setAttribute("data-pencil-picker", "");
    this.layer.style.cssText =
      "position:absolute;left:0;top:0;width:0;height:0;overflow:clip;" +
      "z-index:2147483647;pointer-events:none;";

    // Highlight box. pointer-events:none keeps hit-testing on the page;
    // data-pencil-picker marks it as editor chrome, and captures hide it.
    this.overlay = document.createElement("div");
    this.overlay.setAttribute("data-pencil-picker", "");
    this.overlay.style.cssText =
      "position:absolute;pointer-events:none;display:none;box-sizing:border-box;";

    this.hoverOverlay = document.createElement("div");
    this.hoverOverlay.setAttribute("data-pencil-picker", "");
    this.hoverOverlay.style.cssText = this.overlay.style.cssText;

    this.containerOverlay = document.createElement("div");
    this.containerOverlay.setAttribute("data-pencil-picker", "");
    this.containerOverlay.style.cssText = this.overlay.style.cssText;

    this.cursorStyle = document.createElement("style");
    this.cursorStyle.setAttribute("data-pencil-picker", "");
    this.cursorStyle.textContent =
      "*, *::before, *::after { cursor: crosshair !important; }" +
      (this.hasNativeOverlay()
        ? "canvas, iframe { pointer-events: auto !important; }"
        : "");

    this.layer.append(this.overlay, this.hoverOverlay, this.containerOverlay);
    for (let i = 0; i < MAX_MEASUREMENTS; i++) {
      const guide = this.createMeasureGuide();
      this.measureGuides.push(guide);
      this.layer.append(guide.line, guide.extension, guide.label);
    }

    this.pickHandlers = {
      mousemove: (event: Event) => this.onMouseMove(event),
      click: swallow,
      mousedown: (event: Event) => this.onMouseDown(event),
      mouseup: swallow,
      pointerdown: swallow,
      pointerup: swallow,
    };
    this.pickEvents = Object.keys(this.pickHandlers);

    window.addEventListener("keydown", this.onKeyDown, true);
    window.addEventListener("keyup", this.onKeyUp, true);
    window.addEventListener("blur", this.onWindowBlur);
    document.documentElement.addEventListener(
      "mouseleave",
      this.onDocumentMouseLeave,
      true,
    );
    window.addEventListener("scroll", this.onScroll, {
      capture: true,
      passive: true,
    });
    window.addEventListener("resize", this.onResize);
  }

  private pageZoomFactor() {
    return this.pageZoom > 0 ? this.pageZoom : 1;
  }

  private zoomCssPx(cssPx: number) {
    return cssPx / this.pageZoomFactor();
  }

  private zoomCss(cssPx: number) {
    return `${this.zoomCssPx(cssPx)}px`;
  }

  private createMeasureGuide(): MeasureGuide {
    const create = (cssText: string) => {
      const el = document.createElement("div");
      el.setAttribute("data-pencil-picker", "");
      el.style.cssText = `position:absolute;pointer-events:none;display:none;${cssText}`;
      return el;
    };
    const color = this.config.measureColor;
    return {
      line: create(`background:${color};`),
      extension: create("box-sizing:border-box;"),
      label: create(`background:${color};color:#ffffff;white-space:nowrap;`),
    };
  }

  private styleMeasureLabel(label: HTMLElement) {
    label.style.fontSize = this.zoomCss(11);
    label.style.lineHeight = this.zoomCss(12);
    label.style.fontWeight = "500";
    label.style.fontFamily =
      "Inter,-apple-system,BlinkMacSystemFont,system-ui,sans-serif";
    label.style.padding = `${this.zoomCss(1)} ${this.zoomCss(4)}`;
    label.style.borderRadius = this.zoomCss(3);
    label.style.fontVariantNumeric = "tabular-nums";
  }

  private styleBoxes() {
    for (const box of [
      this.overlay,
      this.hoverOverlay,
      this.containerOverlay,
    ]) {
      box.style.outline = `${this.zoomCss(1)} solid ${this.config.measureColor}`;
      box.style.outlineOffset = this.zoomCss(-1);
    }
  }

  private placeMeasurements(
    source: DOMRectReadOnly,
    target: DOMRectReadOnly,
    origin: DOMRectReadOnly,
  ) {
    measureBetweenRects(source, target, this.measurements);
    const thickness = this.zoomCssPx(1);
    const dashed = `${this.zoomCss(1)} dashed ${this.config.measureColor}`;
    const gap = this.zoomCssPx(MEASURE_LABEL_GAP);
    const originOffset = [origin.left, origin.top];

    for (let i = 0; i < this.measureGuides.length; i++) {
      const guide = this.measureGuides[i];
      const measurement = this.measurements[i];
      if (!measurement) {
        for (const el of [guide.line, guide.extension, guide.label])
          el.style.display = "none";
        continue;
      }

      const axis = measurement.axis;
      const crossAxis =
        axis === MeasurementAxis.Horizontal
          ? MeasurementAxis.Vertical
          : MeasurementAxis.Horizontal;
      const start = measurement.start[axis] - originOffset[axis];
      const end = measurement.end[axis] - originOffset[axis];
      const cross = measurement.start[crossAxis] - originOffset[crossAxis];
      const reach =
        measurement.extensionEnd[crossAxis] - originOffset[crossAxis];

      placeSegment(guide.line, axis, start, end, cross, thickness);

      if (reach !== cross) {
        placeSegment(guide.extension, crossAxis, cross, reach, end, thickness);
        guide.extension.style.borderLeft =
          crossAxis === MeasurementAxis.Vertical ? dashed : "none";
        guide.extension.style.borderTop =
          crossAxis === MeasurementAxis.Horizontal ? dashed : "none";
      } else {
        guide.extension.style.display = "none";
      }

      const label = guide.label;
      label.textContent = formatMeasurement(Math.abs(end - start));
      label.style.display = "block";
      this.styleMeasureLabel(label);
      const middle = `${(start + end) / 2}px`;
      const beside = `${cross + gap}px`;
      switch (axis) {
        case MeasurementAxis.Horizontal:
          label.style.left = middle;
          label.style.top = beside;
          label.style.transform = "translateX(-50%)";
          break;
        case MeasurementAxis.Vertical:
          label.style.left = beside;
          label.style.top = middle;
          label.style.transform = "translateY(-50%)";
          break;
      }
    }
  }

  private spacingClips() {
    const clip = {
      left: 0,
      top: 0,
      right: window.innerWidth,
      bottom: window.innerHeight,
    };
    const gap = { ...clip };
    let element = this.highlightElement;
    while (element) {
      const style = getComputedStyle(element);
      const clipX = style.overflowX !== "" && style.overflowX !== "visible";
      const clipY = style.overflowY !== "" && style.overflowY !== "visible";
      if (clipX || clipY) {
        const rect = element.getBoundingClientRect();
        const scaleX =
          element instanceof HTMLElement && element.offsetWidth
            ? rect.width / element.offsetWidth
            : 1;
        const scaleY =
          element instanceof HTMLElement && element.offsetHeight
            ? rect.height / element.offsetHeight
            : 1;
        const left = rect.left + element.clientLeft * scaleX;
        const top = rect.top + element.clientTop * scaleY;
        if (clipX) {
          const right = left + element.clientWidth * scaleX;
          gap.left = Math.max(gap.left, left);
          gap.right = Math.min(gap.right, right);
          if (element !== this.highlightElement) {
            clip.left = Math.max(clip.left, left);
            clip.right = Math.min(clip.right, right);
          }
        }
        if (clipY) {
          const bottom = top + element.clientHeight * scaleY;
          gap.top = Math.max(gap.top, top);
          gap.bottom = Math.min(gap.bottom, bottom);
          if (element !== this.highlightElement) {
            clip.top = Math.max(clip.top, top);
            clip.bottom = Math.min(clip.bottom, bottom);
          }
        }
      }
      element =
        element.parentElement ??
        (element.getRootNode() instanceof ShadowRoot
          ? (element.getRootNode() as ShadowRoot).host
          : undefined);
    }
    return { outer: clip, gap };
  }

  setSpacingLabels(
    labels: SpacingLabel[],
    revision = this.spacingRevision,
    external = false,
  ): SpacingLabel[] {
    if (revision !== this.spacingRevision) return [];
    if (
      !labels.length ||
      !this.nativeInspect ||
      this.overlayHidden ||
      this.altHeld
    ) {
      for (const element of this.spacingElements)
        element.style.display = "none";
      return [];
    }
    if (external) {
      for (const element of this.spacingElements)
        element.style.display = "none";
    }
    if (!external && !this.spacingLayer) {
      this.spacingLayer = document.createElement("div");
      this.spacingLayer.setAttribute("data-pencil-picker", "");
      this.spacingLayer.style.cssText =
        "all:initial;position:fixed;left:0;top:0;width:0;height:0;z-index:2147483647;pointer-events:none;";
      document.documentElement.appendChild(this.spacingLayer);
    }
    const zoom = this.pageZoomFactor();
    const clips = this.spacingClips();
    const visible: DomPickerRect[] = [];
    const visibleLabels: SpacingLabel[] = [];
    for (const label of labels.slice(0, 128)) {
      const text = formatMeasurement(label.value);
      const width = (text.length * 7 + 8) / zoom;
      const height = 14 / zoom;
      const rect = {
        x: label.x - width / 2,
        y: label.y - height / 2,
        width,
        height,
      };
      const clip =
        label.kind === SpacingLabelKind.Gap ? clips.gap : clips.outer;
      if (
        rect.x < clip.left ||
        rect.y < clip.top ||
        rect.x + width > clip.right ||
        rect.y + height > clip.bottom
      )
        continue;
      if (
        visible.some(
          (other) =>
            rect.x < other.x + other.width &&
            rect.x + width > other.x &&
            rect.y < other.y + other.height &&
            rect.y + height > other.y,
        )
      )
        continue;
      const index = visible.length;
      visible.push(rect);
      visibleLabels.push(label);
      if (external) {
        if (visible.length === MAX_SPACING_LABELS) break;
        continue;
      }
      let element = this.spacingElements[index];
      if (!element) {
        element = document.createElement("div");
        element.setAttribute("data-pencil-picker", "");
        element.setAttribute(SPACING_LABEL_ATTRIBUTE, "");
        element.style.cssText =
          "all:initial;position:absolute;box-sizing:border-box;pointer-events:none;white-space:nowrap;color:#fff;transform:translate(-50%,-50%);";
        this.spacingLayer!.appendChild(element);
        this.spacingElements.push(element);
      }
      this.styleMeasureLabel(element);
      element.style.backgroundColor = spacingLabelBackground(label.kind);
      if (element.textContent !== text) element.textContent = text;
      element.style.left = `${label.x}px`;
      element.style.top = `${label.y}px`;
      element.style.display = "block";
      if (visible.length === MAX_SPACING_LABELS) break;
    }
    for (let i = visible.length; i < this.spacingElements.length; i++) {
      this.spacingElements[i].style.display = "none";
    }
    return visibleLabels;
  }

  getSpacingOverlayRoot(): Element | undefined {
    return this.spacingLayer;
  }

  getHighlightElement(): Element | undefined {
    return this.highlightElement;
  }

  getNativeOverlayState() {
    return {
      inspect: this.nativeInspect,
      revision: this.spacingRevision,
    };
  }

  hoverNativeElement(element: Element) {
    if (!this.altHeld && !this.overlayHidden) {
      this.hovered = element;
      this.setHighlightElement(element, false);
      this.showLayer();
      this.placePickerOutlines(
        this.selectedElement?.isConnected ? this.selectedElement : undefined,
        element === this.selectedElement ? undefined : element,
      );
      return this.spacingRevision;
    }
  }

  selectNativeElement(element: Element) {
    if (!this.picking && !this.selectedElement) return;
    if (this.picking) this.finishPick(element);
    else this.selectElement(element);
  }

  private setHighlightElement(element: Element | undefined, notifyHost = true) {
    if (!this.hasNativeOverlay()) return;
    const inspect =
      !this.altHeld &&
      !this.overlayHidden &&
      (this.picking || !!this.selectedElement);
    const target = element?.getBoundingClientRect();
    const previousTarget = this.highlightRect;
    if (
      element === this.highlightElement &&
      target?.x === previousTarget?.x &&
      target?.y === previousTarget?.y &&
      target?.width === previousTarget?.width &&
      target?.height === previousTarget?.height &&
      inspect === this.nativeInspect
    )
      return;
    this.spacingRevision++;
    this.setSpacingLabels([]);
    this.highlightElement = element;
    this.highlightRect = target;
    this.nativeInspect = inspect;
    if (notifyHost) this.notifyNativeOverlay();
  }

  private notifyNativeOverlay() {
    const notify = (window as unknown as Record<string, unknown>)[
      DOM_PICKER_OVERLAY_BINDING
    ];
    if (typeof notify === "function") notify("");
  }

  private hasNativeOverlay(): boolean {
    return (
      typeof (window as unknown as Record<string, unknown>)[
        DOM_PICKER_OVERLAY_BINDING
      ] === "function"
    );
  }

  private placePickerOutlines(
    selected: Element | undefined,
    hovered: Element | undefined,
  ) {
    const origin = document.documentElement.getBoundingClientRect();
    const elements = [selected, hovered];
    const boxes = [this.overlay, this.hoverOverlay];
    for (let i = 0; i < elements.length; i++) {
      const element = elements[i];
      const box = boxes[i];
      if (!element) {
        box.style.display = "none";
        continue;
      }
      box.style.visibility = "";
      box.style.outline = `${this.zoomCss(i === 0 ? 1 : 2)} solid ${COLORS.LIGHT_BLUE}`;
      box.style.outlineOffset = this.zoomCss(i === 0 ? -1 : -2);
      box.style.background = "none";
      placeBox(box, element.getBoundingClientRect(), origin);
    }
  }

  private showLayer() {
    const root = document.documentElement;
    if (!this.layer.isConnected) root.appendChild(this.layer);
    this.layer.style.display = "";
    this.layer.style.width = `${root.scrollWidth}px`;
    this.layer.style.height = `${root.scrollHeight}px`;
  }

  private readonly onResize = () => {
    this.refreshOverlay();
    this.notifyNativeOverlay();
  };

  private readonly onScroll = () => {
    this.highlightRect = undefined;
    this.refreshOverlay();
  };

  private readonly refreshOverlay = () => {
    const selected = this.selectedElement?.isConnected
      ? this.selectedElement
      : undefined;
    const hovered =
      this.hovered?.isConnected && this.hovered !== selected
        ? this.hovered
        : undefined;
    if (this.overlayHidden || (!selected && !hovered)) {
      this.setHighlightElement(undefined);
      this.setSpacingLabels([]);
      this.layer.style.display = "none";
      return;
    }

    let sourceRect: DOMRectReadOnly | undefined;
    let targetRect: DOMRectReadOnly | undefined;
    let containerRect: DOMRectReadOnly | undefined;
    if (this.altHeld) {
      if (selected && hovered) {
        sourceRect = selected.getBoundingClientRect();
        targetRect = hovered.getBoundingClientRect();
      } else {
        const base = hovered ?? selected;
        sourceRect = base?.getBoundingClientRect();
        containerRect = base
          ? closestContainer(base)?.getBoundingClientRect()
          : undefined;
        targetRect = containerRect;
      }
    }
    if (!sourceRect || !targetRect) {
      this.setHighlightElement(hovered ?? selected);
      for (const guide of this.measureGuides) {
        for (const el of [guide.line, guide.extension, guide.label])
          el.style.display = "none";
      }
      this.containerOverlay.style.display = "none";
      this.showLayer();
      this.placePickerOutlines(selected, hovered);
      return;
    }

    this.setHighlightElement(undefined);
    this.setSpacingLabels([]);
    this.showLayer();
    this.overlay.style.background = "none";
    this.overlay.style.visibility = "";
    this.hoverOverlay.style.background = "none";
    const origin = document.documentElement.getBoundingClientRect();
    this.styleBoxes();
    this.placeMeasurements(sourceRect, targetRect, origin);
    placeBox(this.overlay, sourceRect, origin);
    placeBox(this.hoverOverlay, targetRect, origin);
    if (containerRect) {
      placeBox(this.containerOverlay, containerRect, origin);
    } else {
      this.containerOverlay.style.display = "none";
    }
  };

  /**
   * Keep the breadcrumb chain in sync with a selection move. Moves along the
   * existing chain (arrows, crumb clicks) preserve its deeper entries; moves
   * to an element off the chain rebuild it. Returns the selection's index.
   */
  private updatePath(element: Element) {
    // The chain is only valid while it is still a contiguous parent chain —
    // SPAs disconnect AND reparent nodes, either of which breaks it.
    const intact =
      this.pathElements.indexOf(element) !== -1 &&
      this.pathElements.every(
        (el, i) =>
          el.isConnected &&
          (i === 0 || el.parentElement === this.pathElements[i - 1]),
      );
    if (!intact) {
      this.pathElements = buildChain(element);
    }
    return this.pathElements.indexOf(element);
  }

  private componentNameFor(element: Element): string | null {
    return this.resolver?.resolve(element) ?? null;
  }

  private summarize(element: Element): BrowserViewPick {
    const rect = element.getBoundingClientRect();
    const pathIndex = this.updatePath(element);
    const componentName = this.componentNameFor(element);
    const styles = summarizeStyles(element);
    const className = (element.getAttribute("class") || "").trim() || undefined;

    // componentNameFor reports the nearest component at or above an element,
    // so children inside a component repeat its name — keep each name only
    // on the shallowest chain element, where the component's DOM starts.
    const componentNames = this.pathElements.map((el) =>
      this.componentNameFor(el),
    );
    for (let i = componentNames.length - 1; i > 0; i--) {
      if (componentNames[i] && componentNames[i] === componentNames[i - 1]) {
        componentNames[i] = null;
      }
    }
    const path: BrowserViewPathEntry[] = this.pathElements.map((el, i) => {
      const name = componentNames[i];
      return name
        ? { label: describe(el), componentName: name }
        : { label: describe(el) };
    });

    return {
      element: {
        tag: element.tagName.toLowerCase(),
        width: Math.round(rect.width),
        height: Math.round(rect.height),
        x: Math.round(rect.left),
        y: Math.round(rect.top),
        label: describe(element),
        selector: ensurePickSelector(element),
        ...(componentName ? { componentName } : {}),
        ...(className ? { className } : {}),
        ...(styles ? { styles } : {}),
      },
      path,
      pathIndex,
    };
  }

  private notifyUpdate(value: BrowserViewPick | null) {
    this.deliverEvent({ type: "update", value: value });
  }

  private notifyImport() {
    this.deliverEvent({ type: "import" });
  }

  private notifyScreenshot() {
    this.deliverEvent({ type: "screenshot" });
  }

  private deliverEvent(event: DomPickerEvent) {
    const resolve = this.resolveEvent;
    if (resolve) {
      this.resolveEvent = null;
      resolve(event);
    } else if (event.type === "update") {
      this.pendingUpdate = event.value;
    } else if (event.type === "import" || event.type === "screenshot") {
      this.pendingAction = event.type;
    }
  }

  private selectElement(element: Element, reveal = true) {
    this.selectedElement = element;
    // Keyboard walks can leave the viewport (long sibling lists) — keep the
    // selection visible; the scroll listener re-anchors the overlay.
    if (reveal && element.scrollIntoView) {
      element.scrollIntoView({ block: "nearest", inline: "nearest" });
    }
    this.refreshOverlay();
    this.notifyUpdate(this.summarize(element));
  }

  private onMouseMove(event: Event) {
    const hovered = pickTarget(event);
    // The page misses Alt presses made while it wasn't focused.
    const altHeld = event instanceof MouseEvent ? event.altKey : this.altHeld;
    // The overlay depends only on these; scroll and resize refresh it on their
    // own, so moving within one element costs nothing.
    if (hovered === this.hovered && altHeld === this.altHeld) return;
    this.hovered = hovered;
    this.altHeld = altHeld;
    this.refreshOverlay();
  }

  private setAltHeld(held: boolean) {
    if (held === this.altHeld) return;
    this.altHeld = held;
    if (this.selectedElement || this.hovered) this.refreshOverlay();
  }

  private readonly onKeyUp = (event: KeyboardEvent) => {
    this.setAltHeld(event.altKey);
  };

  private readonly onWindowBlur = () => {
    this.hovered = null;
    this.altHeld = false;
    this.refreshOverlay();
  };

  // Leaving the page (or BrowserView) does not emit a mousemove with a null
  // target — clear the hover highlight so it doesn't stay stale.
  private readonly onDocumentMouseLeave = () => {
    if (!this.hovered) return;
    this.hovered = null;
    this.refreshOverlay();
  };

  // Selecting on press lets the same press drag the element out of the page.
  // The pressed element is on screen, and scrolling would move it under the
  // pointer.
  private onMouseDown(event: Event) {
    swallow(event);
    if (event instanceof MouseEvent && event.button !== 0) return;
    const target = pickTarget(event);
    if (this.picking) {
      this.finishPick(target);
    } else if (target && target !== this.selectedElement) {
      this.selectElement(target, false);
    }
  }

  private removePickListeners() {
    this.cursorStyle.remove();
    for (const type of this.pickEvents) {
      window.removeEventListener(type, this.pickHandlers[type], true);
    }
  }

  private finishPick(element: Element | null) {
    this.picking = false;
    this.hovered = null;
    // A kept selection stays live — hover keeps highlighting and a click
    // moves the selection — so the pick listeners stay installed until the
    // selection is cleared.
    if (!element) {
      this.pathElements = [];
      this.removePickListeners();
    }
    this.selectedElement = element;
    this.refreshOverlay();
    const resolve = this.resolvePick;
    this.resolvePick = null;
    if (resolve) resolve(element ? this.summarize(element) : null);
  }

  private clearSelection() {
    this.selectedElement = null;
    this.hovered = null;
    this.pathElements = [];
    this.removePickListeners();
    this.refreshOverlay();
    this.notifyUpdate(null);
  }

  private readonly onKeyDown = (event: KeyboardEvent) => {
    this.setAltHeld(event.altKey);
    if (event.key === "Escape") {
      if (this.picking) {
        event.preventDefault();
        event.stopImmediatePropagation();
        this.finishPick(null);
      } else if (this.selectedElement) {
        event.preventDefault();
        event.stopImmediatePropagation();
        this.clearSelection();
      }
      return;
    }

    // Up/Down traverse the remembered branch; Left/Right select siblings.
    if (
      this.picking ||
      !this.selectedElement ||
      !this.selectedElement.isConnected
    ) {
      return;
    }
    if (event.key === "Enter") {
      event.preventDefault();
      event.stopImmediatePropagation();
      if (event.metaKey || event.ctrlKey) {
        this.notifyScreenshot();
      } else {
        this.notifyImport();
      }
      return;
    }
    if (
      event.key !== "ArrowUp" &&
      event.key !== "ArrowDown" &&
      event.key !== "ArrowLeft" &&
      event.key !== "ArrowRight"
    ) {
      return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    if (event.key === "ArrowUp") {
      this.adjustSelection("up");
    } else if (event.key === "ArrowDown") {
      this.adjustSelection("down");
    } else if (event.key === "ArrowLeft") {
      this.adjustSelection("previous");
    } else {
      this.adjustSelection("next");
    }
  };

  adjustSelection(direction: "up" | "down" | "previous" | "next") {
    if (
      this.picking ||
      !this.selectedElement ||
      !this.selectedElement.isConnected
    ) {
      return;
    }
    const index = this.updatePath(this.selectedElement);
    if (direction === "up") {
      const parent = this.selectedElement.parentElement;
      if (index > 0 && parent && parent !== document.documentElement) {
        this.selectElement(parent);
      }
    } else if (direction === "down") {
      const remembered = this.pathElements[index + 1];
      const next =
        remembered?.isConnected &&
        remembered.parentElement === this.selectedElement
          ? remembered
          : selectableChild(this.selectedElement);
      if (next) this.selectElement(next);
    } else {
      const sibling = selectableSibling(
        this.selectedElement,
        direction === "next" ? 1 : -1,
      );
      if (sibling) this.selectElement(sibling);
    }
  }

  dispose() {
    if (this.picking) this.finishPick(null);
    else if (this.selectedElement) this.clearSelection();
    this.hovered = null;
    this.setHighlightElement(undefined);
    window.removeEventListener("keydown", this.onKeyDown, true);
    window.removeEventListener("keyup", this.onKeyUp, true);
    window.removeEventListener("blur", this.onWindowBlur);
    document.documentElement.removeEventListener(
      "mouseleave",
      this.onDocumentMouseLeave,
      true,
    );
    window.removeEventListener("scroll", this.onScroll, true);
    window.removeEventListener("resize", this.onResize);
    this.layer.remove();
    this.spacingLayer?.remove();
    this.cursorStyle.remove();
  }

  get selected(): Element | null {
    return this.selectedElement;
  }

  enable(): Promise<BrowserViewPick | null> {
    if (this.picking) this.finishPick(null);
    if (this.selectedElement) this.clearSelection();
    this.pendingUpdate = undefined;
    this.pendingAction = null;
    this.picking = true;
    (document.head || document.documentElement).appendChild(this.cursorStyle);
    for (const type of this.pickEvents) {
      window.addEventListener(type, this.pickHandlers[type], true);
    }
    this.refreshOverlay();
    return new Promise<BrowserViewPick | null>((resolve) => {
      this.resolvePick = resolve;
    });
  }

  cancel() {
    if (this.picking) this.finishPick(null);
    else if (this.selectedElement) this.clearSelection();
  }

  waitForEvent(): Promise<DomPickerEvent> {
    if (this.pendingAction) {
      const type = this.pendingAction;
      this.pendingAction = null;
      return Promise.resolve({ type: type });
    }
    if (this.pendingUpdate !== undefined) {
      const value = this.pendingUpdate;
      this.pendingUpdate = undefined;
      return Promise.resolve({ type: "update", value: value });
    }
    if (!this.selectedElement) {
      return Promise.resolve({ type: "update", value: null });
    }
    return new Promise<DomPickerEvent>((resolve) => {
      this.resolveEvent = resolve;
    });
  }

  selectPathEntry(index: number) {
    if (this.picking || !this.selectedElement) return;
    const target = this.pathElements[index];
    if (!target?.isConnected || target === this.selectedElement) return;
    this.selectElement(target);
  }

  selectBySelector(selector: string): BrowserViewPick | null {
    if (this.picking) return null;
    let target: Element | null = null;
    try {
      target = document.querySelector(selector);
    } catch {
      // Invalid selector syntax.
      return null;
    }
    if (!target || target.hasAttribute("data-pencil-picker")) {
      return null;
    }
    this.selectElement(target);
    return this.summarize(target);
  }

  hoverBySelector(selector: string | null) {
    let target: Element | null = null;
    if (selector !== null) {
      try {
        target = document.querySelector(selector);
      } catch {
        target = null;
      }
    }
    this.hovered = target?.hasAttribute("data-pencil-picker") ? null : target;
    this.refreshOverlay();
  }

  getSelectedRect(): DomPickerRect | null {
    const element = this.selectedElement;
    if (!element?.isConnected) return null;
    const rect = element.getBoundingClientRect();
    return {
      x: rect.left + window.scrollX,
      y: rect.top + window.scrollY,
      width: rect.width,
      height: rect.height,
    };
  }

  hideOverlay() {
    this.overlayHidden = true;
    this.setSpacingLabels([]);
    this.setHighlightElement(undefined);
    this.layer.style.display = "none";
  }

  showOverlay() {
    this.overlayHidden = false;
    this.refreshOverlay();
  }

  setPageZoom(factor: number) {
    const zoom = Number.isFinite(factor) && factor > 0 ? factor : 1;
    if (zoom === this.pageZoom) return;
    this.pageZoom = zoom;
    for (const label of this.spacingElements) this.styleMeasureLabel(label);
    this.refreshOverlay();
  }
}
