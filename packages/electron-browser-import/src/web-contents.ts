import * as browserInject from "@ha/browser-inject";
import { bytesFromBase64 } from "@ha/shared";
import type { Rectangle, WebContents } from "electron";

// A CDP screenshot larger than this in either device-pixel dimension comes
// back tiled rather than failing.
const MAX_CAPTURE_DIMENSION = 16384;

/**
 * Attaches the CDP debugger to `wc` on first use and keeps it attached for
 * the page's lifetime: DOM node ids and remote object ids the agent holds are
 * scoped to the session, and an idle session costs nothing. Electron drops it
 * with the webContents. Throws if DevTools is open on the page.
 */
export function ensureDebugger(wc: WebContents): void {
  if (!wc.debugger.isAttached()) {
    wc.debugger.attach("1.3");
  }
}

// WebContents.executeJavaScript parks until did-stop-loading, which a page
// with long-lived subframe requests never fires; the frame's does not.
/** Installs the page API unless the page already has it. */
export async function ensurePageApi(wc: WebContents): Promise<void> {
  const installed = await wc.mainFrame
    .executeJavaScript("!!window.__pencil", true)
    .catch(() => false);
  if (!installed) {
    await wc.mainFrame.executeJavaScript(browserInject.PAGE_API_SOURCE, true);
  }
}

export async function waitForPageRepaint(wc: WebContents): Promise<void> {
  await wc.mainFrame
    .executeJavaScript(browserInject.pageApiCall("waitForRepaint"), true)
    .catch(() => {});
}

/**
 * Largest CSS-pixel edge a capture can request. The device pixel ratio
 * folds in both the display scale factor and the page zoom.
 */
export async function maxCaptureCssSize(wc: WebContents): Promise<number> {
  const dpr = (await wc.mainFrame
    .executeJavaScript(browserInject.pageApiCall("devicePixelRatio"), true)
    .catch(() => undefined)) as number | undefined;
  return Math.floor(MAX_CAPTURE_DIMENSION / (dpr && dpr > 0 ? dpr : 2));
}

/** Requires an attached debugger — call `ensureDebugger` first. */
export async function captureRegion(
  wc: WebContents,
  rect: Rectangle,
  options: { format: "png" } | { format: "jpeg"; quality: number } = {
    format: "png",
  },
): Promise<Buffer> {
  const zoom = wc.getZoomFactor();
  // The rect is CSS px, the CDP clip is DIP, hence the zoom factor. 1/zoom is
  // the one clip scale without artifacts (measured): larger and the screenshot
  // comes back tiled, smaller and composited layers are sampled from the
  // stale on-screen raster instead of re-rendered.
  const { data } = await wc.debugger.sendCommand("Page.captureScreenshot", {
    ...options,
    optimizeForSpeed: true,
    captureBeyondViewport: true,
    clip: {
      x: rect.x * zoom,
      y: rect.y * zoom,
      width: rect.width * zoom,
      height: rect.height * zoom,
      scale: 1 / zoom,
    },
  });
  return Buffer.from(bytesFromBase64(data));
}

/** Copy a Buffer into a standalone ArrayBuffer (Buffers share pooled memory). */
export function toArrayBuffer(buffer: Buffer): ArrayBuffer {
  return buffer.buffer.slice(
    buffer.byteOffset,
    buffer.byteOffset + buffer.byteLength,
  ) as ArrayBuffer;
}
