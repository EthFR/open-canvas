import { EventEmitter } from "node:events";
import * as browserInject from "@ha/browser-inject";
import {
  type BrowserViewPick,
  type DomSnapshot,
  Logger,
  serializeBrowserImportClipboardData,
} from "@ha/shared";
import type { WebContents } from "electron";
import { NativePickerOverlay } from "./native-picker-overlay";
import {
  captureRegion,
  ensurePageApi,
  maxCaptureCssSize,
  waitForPageRepaint,
} from "./web-contents";
import {
  type CapturedAssets,
  type CaptureLog,
  captureElementScreenshots,
  collectAssets,
  resolveEmbedThumbnails,
  resolveExternalSvgUses,
  resolveMaskVectors,
} from "./web-contents-capture";

const logger = new Logger("electron-browser-import:pen-capturer");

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

interface PickerSession {
  pick: BrowserViewPick | undefined;
}

export class PenCapturer extends EventEmitter<PenCapturerEvents> {
  private readonly log: CaptureLog;
  private readonly screenshots: boolean;
  private readonly nativeOverlay: NativePickerOverlay;
  private session: PickerSession | undefined;
  // The picker chrome was just torn down; the next capture waits for a frame
  // without it.
  private pendingRepaint = false;
  private busy = false;

  constructor(
    readonly webContents: WebContents,
    options: PenCapturerOptions = {},
  ) {
    super();
    const warn = options.onWarning ?? ((message) => logger.warn(message));
    this.log = { warn };
    this.nativeOverlay = new NativePickerOverlay(
      webContents,
      warn,
      options.onSpacingLabels,
    );
    this.screenshots = options.screenshots ?? false;
  }

  get picker(): PenCapturerPickerState | undefined {
    return this.session ? { pick: this.session.pick } : undefined;
  }

  /**
   * Shows the crosshair and keeps the selection live after the pick: the page
   * keeps reporting re-selections and Enter / Cmd+Enter until `endPicking`,
   * the page navigates, or the user presses Escape.
   */
  startPicking(options: StartPickingOptions = {}): void {
    if (this.session) {
      return;
    }
    const session: PickerSession = { pick: undefined };
    this.session = session;
    this.notifyState();
    void this.runPicker(session, options.pageZoom);
  }

  async endPicking(): Promise<void> {
    const session = this.session;
    if (!session) {
      return;
    }
    this.session = undefined;
    this.notifyState();
    if (this.webContents.isDestroyed()) {
      return;
    }
    // Resolves the page promise the watch loop is parked on; it then sees the
    // dropped session and unwinds.
    await this.webContents.mainFrame
      .executeJavaScript(browserInject.pickerNotify("cancel"), true)
      .catch(() => {});
    await this.nativeOverlay.refresh();
    this.pendingRepaint = true;
  }

  /** Selects the first element matching `selector` without a crosshair phase. */
  async select(selector: string): Promise<BrowserViewPick | undefined> {
    await this.nativeOverlay.start();
    await ensurePageApi(this.webContents).catch(() => {});
    const pick = (await this.webContents.mainFrame
      .executeJavaScript(
        browserInject.buildSelectBySelectorCall(selector),
        true,
      )
      .catch(() => null)) as BrowserViewPick | null;
    if (!pick) {
      return undefined;
    }
    const session: PickerSession = { pick };
    this.session = session;
    this.notifyState();
    await this.nativeOverlay.refresh();
    void this.watch(session);
    return pick;
  }

  async hover(selector: string | undefined): Promise<void> {
    await this.nativeOverlay.start();
    await ensurePageApi(this.webContents).catch(() => {});
    await this.webContents.mainFrame
      .executeJavaScript(
        browserInject.buildHoverBySelectorCall(selector ?? null),
        true,
      )
      .catch(() => {});
    await this.nativeOverlay.refresh();
  }

  /** Re-targets the selection to an ancestor/descendant from the picked element's path. */
  async selectPathEntry(index: number): Promise<void> {
    await this.webContents.mainFrame
      .executeJavaScript(
        browserInject.pickerNotify("selectPathEntry", index),
        true,
      )
      .catch(() => {});
  }

  async setPickerZoom(pageZoom: number): Promise<void> {
    if (!this.session) {
      return;
    }
    await this.nativeOverlay.setPageZoom(pageZoom);
  }

  async refreshPickerOverlay(): Promise<void> {
    await this.nativeOverlay.refresh();
  }

  /** Waits for a frame without the just-torn-down picker chrome; call before capturing the presented frame. */
  async settlePickerTeardown(): Promise<void> {
    if (!this.pendingRepaint) {
      return;
    }
    this.pendingRepaint = false;
    await waitForPageRepaint(this.webContents);
  }

  /** Captures the picked element, or the full page when nothing is picked. */
  async capture(options: PenCaptureOptions = {}): Promise<PenCapture> {
    if (this.busy) {
      throw new Error("A capture is already running.");
    }
    this.busy = true;
    await this.nativeOverlay.suspend();
    try {
      const wc = this.webContents;
      await this.settlePickerTeardown();
      await ensurePageApi(wc);
      // The crawl scopes itself to the picked element and hides picker chrome.
      const snapshot = (await wc.mainFrame.executeJavaScript(
        browserInject.pageApiCall("crawl"),
        true,
      )) as DomSnapshot;

      await resolveMaskVectors(snapshot, wc, this.log);
      await resolveExternalSvgUses(snapshot, wc, this.log);
      await resolveEmbedThumbnails(snapshot, wc, this.log);

      // Element screenshots and asset fetches share the bar evenly by count;
      // the asset count is known up front, so the total never shrinks.
      const references =
        browserInject.collectBrowserImportAssetReferences(snapshot);
      let shotsDone = 0;
      let shotsTotal = 0;
      let assetsDone = 0;
      let assetsTotal = references.fonts.length + references.images.length;
      const report = () =>
        options.onProgress?.(
          Math.min(
            1,
            (shotsDone + assetsDone) / (shotsTotal + assetsTotal + 1),
          ),
        );
      report();

      if (this.screenshots) {
        await captureElementScreenshots(
          snapshot,
          wc,
          {
            maxCaptureCssSize: () => maxCaptureCssSize(wc),
            captureRegion: (rect, captureOptions) =>
              captureRegion(wc, rect, captureOptions),
          },
          this.log,
          (done, total) => {
            shotsDone = done;
            shotsTotal = total;
            report();
          },
        );
      }
      const assets = await collectAssets(
        snapshot,
        wc,
        this.log,
        (done, total) => {
          assetsDone = done;
          assetsTotal = total;
          report();
        },
      );
      options.onProgress?.(1);

      return {
        snapshot,
        assets,
        serialize: () => serializeBrowserImportClipboardData(snapshot, assets),
      };
    } finally {
      this.busy = false;
      await this.nativeOverlay.resume();
    }
  }

  /** Drops the picker state without touching the page; use when the WebContents is gone. */
  dispose(): void {
    this.nativeOverlay.dispose();
    const session = this.session;
    this.session = undefined;
    this.pendingRepaint = false;
    if (session) {
      this.notifyState();
    }
    this.removeAllListeners();
  }

  private notifyState() {
    this.emit("picker", this.picker);
  }

  private endSession(session: PickerSession) {
    if (this.session !== session) {
      return;
    }
    this.session = undefined;
    this.notifyState();
  }

  private async runPicker(session: PickerSession, pageZoom?: number) {
    const wc = this.webContents;
    // Escape and Enter are handled in the page.
    wc.focus();

    let pick: BrowserViewPick | null;
    try {
      await this.nativeOverlay.start();
      if (this.session !== session) return;
      await ensurePageApi(wc);
      await wc.mainFrame.executeJavaScript(
        browserInject.pageApiNotify("resetPicker"),
        true,
      );
      await this.nativeOverlay.setPageZoom(pageZoom ?? wc.getZoomFactor());
      pick = (await wc.mainFrame.executeJavaScript(
        browserInject.pickerCall("enable"),
        true,
      )) as BrowserViewPick | null;
    } catch (error) {
      this.log.warn(`Browser node picker failed to start: ${error}`);
      this.endSession(session);
      return;
    }

    if (this.session !== session) {
      return;
    }
    session.pick = pick ?? undefined;
    if (!pick) {
      this.endSession(session);
      return;
    }
    this.notifyState();
    await this.watch(session);
  }

  private async watch(session: PickerSession) {
    const wc = this.webContents;
    try {
      for (;;) {
        const event = ((await wc.mainFrame.executeJavaScript(
          browserInject.pageApiQuery("waitForPickerEvent"),
          true,
        )) ?? { type: "update", value: null }) as browserInject.DomPickerEvent;

        if (this.session !== session) {
          return;
        }
        if (event.type === "import" || event.type === "screenshot") {
          this.emit("action", event.type);
          continue;
        }
        if (!event.value) {
          break;
        }
        session.pick = event.value;
        this.notifyState();
      }
    } catch (error) {
      this.log.warn(`Browser node picker watch failed: ${error}`);
    }
    this.endSession(session);
  }
}
