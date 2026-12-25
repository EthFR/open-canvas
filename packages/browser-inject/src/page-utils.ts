export function fontsReady(): Promise<boolean> {
  return document.fonts.ready.then(() => true);
}

/** Resolves once a frame has been presented. */
export function waitForRepaint(): Promise<void> {
  return new Promise((resolve) => {
    requestAnimationFrame(() => requestAnimationFrame(() => resolve()));
    setTimeout(resolve, 500);
  });
}

const CAPTURE_TARGET = "data-pencil-capture";

/**
 * Hides everything painted over or beside the element at `rect` (page
 * coordinates) so a compositor screenshot holds only its own pixels.
 */
export function isolateForCapture(
  tag: string,
  rect: { x: number; y: number; w: number; h: number },
): boolean {
  restoreAfterCapture();
  const near = (a: number, b: number) => Math.abs(a - b) <= 1;
  for (const el of document.querySelectorAll(tag)) {
    const r = el.getBoundingClientRect();
    if (!near(r.width, rect.w) || !near(r.height, rect.h)) continue;
    const inPage =
      near(r.left + window.scrollX, rect.x) &&
      near(r.top + window.scrollY, rect.y);
    const inViewport = near(r.left, rect.x) && near(r.top, rect.y);
    if (!inPage && !inViewport) continue;
    el.setAttribute(CAPTURE_TARGET, "");
    const style = document.createElement("style");
    style.setAttribute(CAPTURE_TARGET, "style");
    style.textContent = `:not([${CAPTURE_TARGET}], [${CAPTURE_TARGET}] *, :has([${CAPTURE_TARGET}])) { visibility: hidden !important; transition: none !important; }`;
    document.documentElement.appendChild(style);
    return true;
  }
  return false;
}

export function restoreAfterCapture(): void {
  for (const el of document.querySelectorAll(`[${CAPTURE_TARGET}]`)) {
    if (el.getAttribute(CAPTURE_TARGET) === "style") {
      el.remove();
    } else {
      el.removeAttribute(CAPTURE_TARGET);
    }
  }
}

export function pageAllowsVerticalScrolling(): boolean {
  const root = document.scrollingElement || document.documentElement;
  if (!root) return true;
  const html = document.documentElement;
  const body = document.body;
  let overflowY = getComputedStyle(root).overflowY;
  // When the root's overflow is visible, browsers propagate the body's
  // overflow to the viewport.
  if (root === html && overflowY === "visible" && body) {
    overflowY = getComputedStyle(body).overflowY;
  }
  return overflowY !== "hidden" && overflowY !== "clip";
}

export function scrollPosition(): { x: number; y: number } {
  return { x: window.scrollX, y: window.scrollY };
}

export function scrollPage(x: number, y: number): void {
  window.scrollTo(x, y);
}

/** Scroll, then give lazy content a frame (or 250ms) to react. */
export function settleScroll(x: number, y: number): Promise<unknown> {
  window.scrollTo(x, y);
  return new Promise((resolve) => {
    requestAnimationFrame(resolve);
    setTimeout(resolve, 250);
  });
}

export function pageDevicePixelRatio(): number {
  return window.devicePixelRatio;
}

export interface PageContentEdges {
  left: number;
  top: number;
  right: number;
  bottom: number;
}

// Layout metrics are viewport-clamped when zoomed out; use the body's
// visible children to avoid capturing padded empty space.
export function measureContentEdges(): PageContentEdges | null {
  const body = document.body;
  if (!body) return null;
  let left = Number.POSITIVE_INFINITY;
  let top = Number.POSITIVE_INFINITY;
  let right = Number.NEGATIVE_INFINITY;
  let bottom = Number.NEGATIVE_INFINITY;
  for (const el of body.children) {
    if (el.hasAttribute("data-pencil-picker")) continue;
    const rect = el.getBoundingClientRect();
    if (rect.width < 1 || rect.height < 1) continue;
    left = Math.min(left, rect.left);
    top = Math.min(top, rect.top);
    right = Math.max(right, rect.right);
    bottom = Math.max(bottom, rect.bottom);
  }
  if (right <= left || bottom <= top) {
    const rect = body.getBoundingClientRect();
    left = rect.left;
    top = rect.top;
    right = rect.right;
    bottom = rect.bottom;
  }
  const root = document.scrollingElement || document.documentElement;
  // Out-of-flow page layouts can leave the body only as tall as the header
  // even though the document has a real scroll range. Preserve that range,
  // while still trimming viewport padding when zooming out makes the
  // viewport taller or wider than the content.
  if (root.scrollWidth > root.clientWidth) {
    left = Math.min(left, -window.scrollX);
    right = Math.max(right, root.scrollWidth - window.scrollX);
  }
  if (root.scrollHeight > root.clientHeight) {
    top = Math.min(top, -window.scrollY);
    bottom = Math.max(bottom, root.scrollHeight - window.scrollY);
  }
  return {
    left: left + window.scrollX,
    top: top + window.scrollY,
    right: right + window.scrollX,
    bottom: bottom + window.scrollY,
  };
}
