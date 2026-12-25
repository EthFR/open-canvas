import { EventEmitter } from "node:events";
import * as browserInject from "@ha/browser-inject";
import { BrowserImportRemoteAssetSuccess, BrowserViewPick, DomSnapshot } from "@ha/shared";
import { Rectangle, WebContents } from "electron";
//#region src/web-contents-capture.d.ts
interface CapturedAssets {
  fonts: BrowserImportRemoteAssetSuccess[];
  images: BrowserImportRemoteAssetSuccess[];
}
//#endregion
//#region src/pen-capturer.d.ts
export interface PenCapturerOptions {
  onWarning?: (message: string) => void;
  /** Render numeric spacing labels above the inspected WebContents. */
  onSpacingLabels?: (labels: browserInject.SpacingLabel[]) => void;
  /**
   * Screenshot canvases, videos and cross-origin media the crawl cannot read.
   * Needs the CDP debugger, attached on first use; without it those nodes
   * import as placeholders.
   */
  screenshots?: boolean;
}
export interface PenCapturerPickerState {
  pick: BrowserViewPick | undefined;
}
/** Enter imports the selection, Cmd/Ctrl+Enter asks for a screenshot of it. */
export type PenCapturerAction = "import" | "screenshot";
export interface PenCapturerEvents {
  picker: [state: PenCapturerPickerState | undefined];
  action: [action: PenCapturerAction];
}
export interface PenCaptureOptions {
  /** Called with a fraction in [0, 1] as screenshots and downloads complete. */
  onProgress?: (progress: number) => void;
}
export interface PenCapture {
  snapshot: DomSnapshot;
  assets: CapturedAssets;
  /** The self-contained payload pen.dev accepts as a browser import. */
  serialize(): string;
}
export interface StartPickingOptions {
  /** Counter-scales the picker chrome when the page is presented zoomed. */
  pageZoom?: number;
}
export declare class PenCapturer extends EventEmitter<PenCapturerEvents> {
  readonly webContents: WebContents;
  private readonly log;
  private readonly screenshots;
  private readonly nativeOverlay;
  private session;
  private pendingRepaint;
  private busy;
  constructor(webContents: WebContents, options?: PenCapturerOptions);
  get picker(): PenCapturerPickerState | undefined;
  /**
   * Shows the crosshair and keeps the selection live after the pick: the page
   * keeps reporting re-selections and Enter / Cmd+Enter until `endPicking`,
   * the page navigates, or the user presses Escape.
   */
  startPicking(options?: StartPickingOptions): void;
  endPicking(): Promise<void>;
  /** Selects the first element matching `selector` without a crosshair phase. */
  select(selector: string): Promise<BrowserViewPick | undefined>;
  hover(selector: string | undefined): Promise<void>;
  /** Re-targets the selection to an ancestor/descendant from the picked element's path. */
  selectPathEntry(index: number): Promise<void>;
  setPickerZoom(pageZoom: number): Promise<void>;
  refreshPickerOverlay(): Promise<void>;
  /** Waits for a frame without the just-torn-down picker chrome; call before capturing the presented frame. */
  settlePickerTeardown(): Promise<void>;
  /** Captures the picked element, or the full page when nothing is picked. */
  capture(options?: PenCaptureOptions): Promise<PenCapture>;
  /** Drops the picker state without touching the page; use when the WebContents is gone. */
  dispose(): void;
  private notifyState;
  private endSession;
  private runPicker;
  private watch;
}
//#endregion
//#region src/web-contents.d.ts
/**
 * Attaches the CDP debugger to `wc` on first use and keeps it attached for
 * the page's lifetime: DOM node ids and remote object ids the agent holds are
 * scoped to the session, and an idle session costs nothing. Electron drops it
 * with the webContents. Throws if DevTools is open on the page.
 */
export declare function ensureDebugger(wc: WebContents): void;
/** Installs the page API unless the page already has it. */
export declare function ensurePageApi(wc: WebContents): Promise<void>;
export declare function waitForPageRepaint(wc: WebContents): Promise<void>;
/**
 * Largest CSS-pixel edge a capture can request. The device pixel ratio
 * folds in both the display scale factor and the page zoom.
 */
export declare function maxCaptureCssSize(wc: WebContents): Promise<number>;
/** Requires an attached debugger — call `ensureDebugger` first. */
export declare function captureRegion(wc: WebContents, rect: Rectangle, options?: {
  format: "png";
} | {
  format: "jpeg";
  quality: number;
}): Promise<Buffer>;
/** Copy a Buffer into a standalone ArrayBuffer (Buffers share pooled memory). */
export declare function toArrayBuffer(buffer: Buffer): ArrayBuffer;
//#endregion
export type { CapturedAssets };
//# sourceMappingURL=index.d.mts.map