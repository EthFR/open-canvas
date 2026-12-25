import type { DomSnapshot } from "@ha/shared";
import { ComponentNameResolver } from "./component-name-source.js";
import {
  type DomAgentExportKind,
  exportDomForAgent,
} from "./dom-agent-export.js";
import { AgentOverlay } from "./dom-agent-overlay.js";
import { crawlDom } from "./dom-crawl.js";
import {
  DOM_PICKER_CONFIG,
  DomPicker,
  type DomPickerEvent,
} from "./dom-picker.js";
import { DOM_STYLE_KEY_CONFIG, DOM_STYLE_KEYS } from "./dom-style-keys.js";
import * as pageCapture from "./page-capture.js";
import { preScrollPage } from "./page-pre-scroll.js";
import * as pageUtils from "./page-utils.js";

export type PencilWindow = Window & { __pencil?: PencilPageApi };

export class PencilPageApi {
  readonly agent = new AgentOverlay();
  picker: DomPicker | undefined;

  resetPicker(): DomPicker {
    this.picker?.dispose();
    this.picker = new DomPicker(DOM_PICKER_CONFIG, new ComponentNameResolver());
    return this.picker;
  }

  crawl(): Promise<DomSnapshot> {
    return crawlDom(
      DOM_STYLE_KEY_CONFIG,
      new ComponentNameResolver(),
      this.picker,
    );
  }

  /** Reports a cleared selection when navigation left no picker session. */
  waitForPickerEvent(): Promise<DomPickerEvent> {
    return this.picker
      ? this.picker.waitForEvent()
      : Promise.resolve({ type: "update", value: null });
  }

  exportDom(kind: DomAgentExportKind): string | null {
    return exportDomForAgent(
      { kind, styleKeys: DOM_STYLE_KEYS },
      new ComponentNameResolver(),
      this.picker?.selected ?? null,
    );
  }

  fontsReady(): Promise<boolean> {
    return pageUtils.fontsReady();
  }

  waitForRepaint(): Promise<void> {
    return pageUtils.waitForRepaint();
  }

  isolateForCapture(
    tag: string,
    rect: { x: number; y: number; w: number; h: number },
  ): boolean {
    return pageUtils.isolateForCapture(tag, rect);
  }

  restoreAfterCapture(): void {
    pageUtils.restoreAfterCapture();
  }

  async preScrollPage(maxHeight?: number): Promise<void> {
    await preScrollPage(maxHeight);
  }

  allowsVerticalScrolling(): boolean {
    return pageUtils.pageAllowsVerticalScrolling();
  }

  scrollPosition(): { x: number; y: number } {
    return pageUtils.scrollPosition();
  }

  scrollTo(x: number, y: number): void {
    pageUtils.scrollPage(x, y);
  }

  settleScroll(x: number, y: number): Promise<unknown> {
    return pageUtils.settleScroll(x, y);
  }

  devicePixelRatio(): number {
    return pageUtils.pageDevicePixelRatio();
  }

  measureContentEdges(): pageUtils.PageContentEdges | null {
    return pageUtils.measureContentEdges();
  }

  decodeImage(
    options: pageCapture.PageImageDecodeOptions,
  ): Promise<pageCapture.PageImageDecodeResult> {
    return pageCapture.decodeImage(options);
  }

  openImage(
    options: pageCapture.PageImageOpenOptions,
  ): Promise<pageCapture.PageImageOpenResult> {
    return pageCapture.openImage(options);
  }

  renderImageTile(
    options: pageCapture.PageImageTileOptions,
  ): Promise<pageCapture.PageImageTileResult> {
    return pageCapture.renderImageTile(options);
  }

  closeImage(options: { id: number }): void {
    pageCapture.closeImage(options);
  }

  expandSvgUses(
    markup: string,
    sprites: [url: string, text: string][],
    baseUrl: string,
  ): string {
    return pageCapture.expandSvgUsesInMarkup(markup, sprites, baseUrl);
  }
}
