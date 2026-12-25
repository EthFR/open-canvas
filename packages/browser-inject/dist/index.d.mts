import { t as page_api_iife_default } from "./page-api.iife-0uNALMMw.mjs";
import { Bounds, BrowserAgentPresence, BrowserImportRemoteAssetResult, BrowserImportRemoteAssetResults, BrowserViewPick, DomSnapshot, DomSnapshotNode, Size } from "@ha/shared";
import { AgentCursorGeometry, AgentCursorMoveResult } from "@ha/shared/agent-cursor";
//#endregion
//#region src/embed-thumbnails.d.ts
export declare function vimeoOEmbedUrl(embedSrc: string): string | undefined;
/**
 * Resolve cross-origin `<iframe>` embed posters (Vimeo oEmbed, etc.) into
 * `imageSrc`. Iframes are not compositor-screenshotted — stacked overlays (sticky
 * headers, hero text) would paint into the capture region.
 */
export declare function resolveEmbedThumbnails(snapshot: DomSnapshot, fetchThumbnailUrl: (embedSrc: string) => Promise<string | undefined>, concurrency?: number): Promise<void>;
//#endregion
//#region src/inline-svg-images.d.ts
/**
 * Inline `data:` SVG `imageSrc` values (e.g. `<video poster>` data URIs) as
 * `svgSource` so the importer vectorizes them — Skia cannot render SVG image
 * fills, and asset collection deliberately skips `data:` URIs. `imageSrc` is
 * kept as the fallback when vectorization fails.
 */
export declare function inlineSvgDataUriImages(snapshot: DomSnapshot): void;
//#endregion
//#region src/mask-vectors.d.ts
/**
 * Fetch `mask-image` URLs the crawler could not read in-page (CORS/CSP) and
 * inline vector masks as `svgSource`. Prefer vector masks; raster or failed
 * masks keep their screenshot fallback. Fetching is the host's: it must
 * bypass the page's CORS/CSP.
 */
export declare function resolveMaskVectors(snapshot: DomSnapshot, fetchSvgMarkup: (url: string) => Promise<string | undefined>, concurrency?: number): Promise<void>;
//#endregion
//#region src/dom-agent-overlay.d.ts
/** Marks every overlay root so captures can hide the whole set at once. */
export declare const DOM_AGENT_ATTRIBUTE = "data-pencil-agent";
interface DomAgentFlashOptions {
  /** Element to ring. The viewport is ringed when absent or unmatched. */
  selector?: string;
  color?: string;
  longHold?: boolean;
}
interface DomAgentCursorOptions {
  selector?: string;
  color?: string;
  label?: string;
  detail?: string;
  /** Resolved host-side; absent when the agentCursorSize setting is "hidden". */
  geometry?: AgentCursorGeometry;
}
interface DomAgentPresencePayload {
  zoom: number;
  cursor: DomAgentCursorOptions | null;
  flash: DomAgentFlashOptions;
}
declare class AgentOverlay {
  private pageZoom;
  private chromeVisible;
  private ring;
  private cursor;
  constructor();
  private chrome;
  private createRoot;
  private removeRing;
  flash(options: DomAgentFlashOptions): void;
  private removeCursor;
  private buildCursorView;
  private readonly tickCursor;
  private readonly onCursorWake;
  private wakeCursor;
  moveCursor(options?: DomAgentCursorOptions): AgentCursorMoveResult;
  setPageZoom(factor: number): void;
  applyPresence(payload: DomAgentPresencePayload): void;
  setChromeVisible(visible: boolean): void;
}
//#endregion
//#region src/component-name-source.d.ts
/**
 * Best-effort detection of the framework component that renders an element,
 * read from dev-mode internals (React fiber, Vue instance, Svelte meta).
 * These hooks exist only in unminified dev builds, so production yields null.
 *
 * One instance per picker/crawl/export session: the cache stores negative
 * results too, and a fresh instance lets a later session see fibers that were
 * not yet attached when an earlier one looked.
 */
declare class ComponentNameResolver {
  private readonly cache;
  resolve(element: Element): string | null;
}
//#endregion
//#region src/spacing-label.d.ts
export declare enum SpacingLabelKind {
  Padding = 0,
  Margin = 1,
  Gap = 2
}
interface SpacingLabel {
  x: number;
  y: number;
  value: number;
  kind: SpacingLabelKind;
}
export declare const SPACING_LABEL_ATTRIBUTE = "data-pencil-spacing-label";
export declare const MAX_SPACING_LABELS = 16;
export declare function spacingLabelBackground(kind: SpacingLabelKind): string;
//#endregion
//#region src/dom-picker.d.ts
type DomPickerEvent = {
  type: "update";
  value: BrowserViewPick | null;
} | {
  type: "import";
} | {
  type: "screenshot";
};
export declare const DOM_PICKER_OVERLAY_BINDING = "__penPickerOverlayChanged";
interface DomPickerConfig {
  measureColor: string;
}
interface DomPickerRect {
  x: number;
  y: number;
  width: number;
  height: number;
}
declare class DomPicker {
  private readonly config;
  private readonly resolver?;
  private picking;
  private hovered;
  private resolvePick;
  private resolveEvent;
  private pendingUpdate;
  private pendingAction;
  private pathElements;
  private overlayHidden;
  private pageZoom;
  private altHeld;
  private readonly measurements;
  private readonly measureGuides;
  private highlightElement;
  private highlightRect;
  private nativeInspect;
  private spacingRevision;
  private spacingLayer;
  private readonly spacingElements;
  private selectedElement;
  private readonly layer;
  private readonly overlay;
  private readonly hoverOverlay;
  private readonly containerOverlay;
  private readonly cursorStyle;
  private readonly pickHandlers;
  private readonly pickEvents;
  constructor(config: DomPickerConfig, resolver?: ComponentNameResolver | undefined);
  private pageZoomFactor;
  private zoomCssPx;
  private zoomCss;
  private createMeasureGuide;
  private styleMeasureLabel;
  private styleBoxes;
  private placeMeasurements;
  private spacingClips;
  setSpacingLabels(labels: SpacingLabel[], revision?: number, external?: boolean): SpacingLabel[];
  getSpacingOverlayRoot(): Element | undefined;
  getHighlightElement(): Element | undefined;
  getNativeOverlayState(): {
    inspect: boolean;
    revision: number;
  };
  hoverNativeElement(element: Element): number | undefined;
  selectNativeElement(element: Element): void;
  private setHighlightElement;
  private notifyNativeOverlay;
  private hasNativeOverlay;
  private placePickerOutlines;
  private showLayer;
  private readonly onResize;
  private readonly onScroll;
  private readonly refreshOverlay;
  /**
   * Keep the breadcrumb chain in sync with a selection move. Moves along the
   * existing chain (arrows, crumb clicks) preserve its deeper entries; moves
   * to an element off the chain rebuild it. Returns the selection's index.
   */
  private updatePath;
  private componentNameFor;
  private summarize;
  private notifyUpdate;
  private notifyImport;
  private notifyScreenshot;
  private deliverEvent;
  private selectElement;
  private onMouseMove;
  private setAltHeld;
  private readonly onKeyUp;
  private readonly onWindowBlur;
  private readonly onDocumentMouseLeave;
  private onMouseDown;
  private removePickListeners;
  private finishPick;
  private clearSelection;
  private readonly onKeyDown;
  adjustSelection(direction: "up" | "down" | "previous" | "next"): void;
  dispose(): void;
  get selected(): Element | null;
  enable(): Promise<BrowserViewPick | null>;
  cancel(): void;
  waitForEvent(): Promise<DomPickerEvent>;
  selectPathEntry(index: number): void;
  selectBySelector(selector: string): BrowserViewPick | null;
  hoverBySelector(selector: string | null): void;
  getSelectedRect(): DomPickerRect | null;
  hideOverlay(): void;
  showOverlay(): void;
  setPageZoom(factor: number): void;
}
//#endregion
//#region src/dom-agent-export.d.ts
type DomAgentExportKind = "element" | "styled-tree";
declare namespace page_capture_d_exports {
  export { PageImageDecodeOptions, PageImageDecodeResult, PageImageOpenOptions, PageImageOpenResult, PageImageTileOptions, PageImageTileResult, closeImage, decodeImage, expandSvgUsesInMarkup, openImage, renderImageTile };
}
export interface PageImageDecodeOptions {
  /** Base64-encoded source bytes. */
  bytes: string;
  mime: string;
}
export type PageImageDecodeResult = {
  width: number;
  height: number;
  png: string;
} | {
  error: string;
};
/**
 * Decode image bytes with the page's Chromium renderer (which handles
 * AVIF/HEIC/ICO and anything else Blink decodes) and re-encode as PNG.
 */
export declare function decodeImage(options: PageImageDecodeOptions): Promise<PageImageDecodeResult>;
export interface PageImageOpenOptions {
  /** Base64-encoded source bytes. */
  bytes: string;
  mime: string;
}
export type PageImageOpenResult = {
  id: number;
  width: number;
  height: number;
} | {
  error: string;
};
export interface PageImageTileOptions {
  id: number;
  /** Decoded-pixel crop. */
  crop: Bounds;
  filter?: string;
}
export type PageImageTileResult = {
  png: string;
} | {
  error: string;
};
/**
 * Decode image bytes into an `<img>` (unlike `createImageBitmap` this handles
 * SVG) and keep it alive for `renderImageTile` until `closeImage`. The bytes
 * cross into this context once; tile renders reference the image by id.
 */
export declare function openImage(options: PageImageOpenOptions): Promise<PageImageOpenResult>;
export declare function renderImageTile(options: PageImageTileOptions, targetDocument?: Document): Promise<PageImageTileResult>;
export declare function closeImage(options: {
  id: number;
}): void;
/**
 * Inline `<use>` references in standalone SVG markup, resolving external
 * sprite-sheet hrefs against the fetched `sprites` texts. Returns the input
 * markup unchanged when expansion fails.
 */
export declare function expandSvgUsesInMarkup(markup: string, sprites: [url: string, text: string][], baseUrl: string): string;
declare namespace page_utils_d_exports {
  export { PageContentEdges, fontsReady, isolateForCapture, measureContentEdges, pageAllowsVerticalScrolling, pageDevicePixelRatio, restoreAfterCapture, scrollPage, scrollPosition, settleScroll, waitForRepaint };
}
declare function fontsReady(): Promise<boolean>;
/** Resolves once a frame has been presented. */
declare function waitForRepaint(): Promise<void>;
/**
 * Hides everything painted over or beside the element at `rect` (page
 * coordinates) so a compositor screenshot holds only its own pixels.
 */
declare function isolateForCapture(tag: string, rect: {
  x: number;
  y: number;
  w: number;
  h: number;
}): boolean;
declare function restoreAfterCapture(): void;
declare function pageAllowsVerticalScrolling(): boolean;
declare function scrollPosition(): {
  x: number;
  y: number;
};
declare function scrollPage(x: number, y: number): void;
/** Scroll, then give lazy content a frame (or 250ms) to react. */
declare function settleScroll(x: number, y: number): Promise<unknown>;
declare function pageDevicePixelRatio(): number;
interface PageContentEdges {
  left: number;
  top: number;
  right: number;
  bottom: number;
}
declare function measureContentEdges(): PageContentEdges | null;
//#endregion
//#region src/page-api.d.ts
declare class PencilPageApi {
  readonly agent: AgentOverlay;
  picker: DomPicker | undefined;
  resetPicker(): DomPicker;
  crawl(): Promise<DomSnapshot>;
  /** Reports a cleared selection when navigation left no picker session. */
  waitForPickerEvent(): Promise<DomPickerEvent>;
  exportDom(kind: DomAgentExportKind): string | null;
  fontsReady(): Promise<boolean>;
  waitForRepaint(): Promise<void>;
  isolateForCapture(tag: string, rect: {
    x: number;
    y: number;
    w: number;
    h: number;
  }): boolean;
  restoreAfterCapture(): void;
  preScrollPage(maxHeight?: number): Promise<void>;
  allowsVerticalScrolling(): boolean;
  scrollPosition(): {
    x: number;
    y: number;
  };
  scrollTo(x: number, y: number): void;
  settleScroll(x: number, y: number): Promise<unknown>;
  devicePixelRatio(): number;
  measureContentEdges(): PageContentEdges | null;
  decodeImage(options: PageImageDecodeOptions): Promise<PageImageDecodeResult>;
  openImage(options: PageImageOpenOptions): Promise<PageImageOpenResult>;
  renderImageTile(options: PageImageTileOptions): Promise<PageImageTileResult>;
  closeImage(options: {
    id: number;
  }): void;
  expandSvgUses(markup: string, sprites: [url: string, text: string][], baseUrl: string): string;
}
//#endregion
//#region src/page-api-source.d.ts
type MethodArgs<T, K extends keyof T> = T[K] extends ((...args: infer A) => unknown) ? A : never;
export declare function pageApiCall<K extends keyof PencilPageApi & string>(method: K, ...args: MethodArgs<PencilPageApi, K>): string;
export declare function pageApiNotify<K extends keyof PencilPageApi & string>(method: K, ...args: MethodArgs<PencilPageApi, K>): string;
export declare function pageApiQuery<K extends keyof PencilPageApi & string>(method: K, ...args: MethodArgs<PencilPageApi, K>): string;
export declare function pickerCall<K extends keyof DomPicker & string>(method: K, ...args: MethodArgs<DomPicker, K>): string;
export declare function pickerNotify<K extends keyof DomPicker & string>(method: K, ...args: MethodArgs<DomPicker, K>): string;
export declare function pickerQuery<K extends keyof DomPicker & string>(method: K, ...args: MethodArgs<DomPicker, K>): string;
export declare function agentNotify<K extends keyof AgentOverlay & string>(method: K, ...args: MethodArgs<AgentOverlay, K>): string;
export declare function buildSelectBySelectorCall(selector: string): string;
export declare function buildHoverBySelectorCall(selector: string | null): string;
export interface DomAgentPresenceOptions extends BrowserAgentPresence {
  selector?: string;
  pageZoom?: number;
  longHold?: boolean;
}
export declare function buildAgentPresenceCall(options: DomAgentPresenceOptions): string;
//#endregion
//#region src/remote-assets.d.ts
export interface BrowserImportRemoteAssetRequest {
  fonts: {
    cssFormat?: string;
    name: string;
    url: string;
  }[];
  images: {
    url: string;
  }[];
}
export interface BrowserImportFontReference {
  cssFormat?: string;
  name: string;
  url: string;
}
export interface BrowserImportImageReference {
  backgroundNodes: Set<DomSnapshotNode>;
  imageNodes: Set<DomSnapshotNode>;
  url: string;
}
export interface BrowserImportAssetReferences {
  fonts: BrowserImportFontReference[];
  images: BrowserImportImageReference[];
  unsupportedFonts: number;
  unsupportedImages: number;
}
export interface BrowserImportAssetFetchOptions {
  maxBytes?: number;
}
export type BrowserImportResolvedAsset<Reference> = Reference & BrowserImportRemoteAssetResult;
export interface BrowserImportAssetResolution {
  fonts: BrowserImportResolvedAsset<BrowserImportFontReference>[];
  images: BrowserImportResolvedAsset<BrowserImportImageReference>[];
  unsupportedFonts: number;
  unsupportedImages: number;
}
export declare function absoluteHttpUrl(rawUrl: string, baseUrl: string): string | undefined;
export declare function collectBrowserImportAssetReferences(snapshot: DomSnapshot): BrowserImportAssetReferences;
export declare function urlPathExtension(url: string): string | undefined;
export declare function fetchBrowserImportAssets(request: BrowserImportRemoteAssetRequest, fetchImpl?: typeof fetch, options?: BrowserImportAssetFetchOptions): Promise<BrowserImportRemoteAssetResults>;
export declare function resolveBrowserImportAssets(snapshot: DomSnapshot, fetchImpl?: typeof fetch, options?: BrowserImportAssetFetchOptions): Promise<BrowserImportAssetResolution>;
//#endregion
//#region src/snapshot-nodes.d.ts
export declare function forEachSnapshotNode(root: DomSnapshotNode, fn: (node: DomSnapshotNode) => void): void;
//#endregion
//#region src/sprite-extraction.d.ts
/** An atlas image the host decoded once and keeps alive to cut tiles from. */
export interface BrowserImageRasterizer {
  /** Decoded pixel size. */
  intrinsic: Size;
  /** Cut one PNG tile; `crop` is in decoded pixels. */
  rasterizeTile(crop: Bounds, filter?: string): Promise<ArrayBufferLike | undefined>;
  /** Release the held image. */
  destroy(): void;
}
/** A cut tile for the host to persist alongside its regular image assets. */
export interface SpriteTile {
  bytes: ArrayBufferLike;
  key: string;
}
/**
 * Host-provided atlas opener (desktop holds an `<img>` in the page renderer,
 * the extension an ImageBitmap in the worker or an `<img>` in the offscreen
 * document). The atlas bytes cross into the decoding context once; each tile
 * render ships only a crop and filter. Extraction destroys what it opens.
 */
export type BrowserImageRasterizerFactory = (bytes: ArrayBufferLike, mime: string) => Promise<BrowserImageRasterizer | undefined>;
/**
 * Inline an SVG asset into the snapshot: sprite-windowed background nodes get
 * cropped vector tiles with baked raster fallbacks, content images and the
 * remaining childless backgrounds get the whole (or per-node cropped) markup.
 * Returns the raster tiles to persist; the SVG itself never ships as a file.
 *
 * Callers must expand `<use>` references in `bytes` first (the host's
 * `expandSvgUses` pass): cropping severs the atlas `<defs>` that same-document
 * uses point at, and rasterization cannot load external sheets.
 */
export declare function extractSvgSprites(reference: BrowserImportImageReference, bytes: ArrayBufferLike, createRasterizer: BrowserImageRasterizerFactory, allocateTileKey: () => string): Promise<SpriteTile[]>;
export interface ExtractedRasterSprites {
  needsFullAsset: boolean;
  tiles: SpriteTile[];
}
/**
 * Cut per-node tiles out of a raster sprite atlas (baking color filters into
 * the pixels) and rewrite the nodes to reference them. The full asset only
 * needs shipping when a content image or an uncropped background still uses
 * it.
 */
export declare function extractRasterSprites(reference: BrowserImportImageReference, bytes: ArrayBufferLike, mime: string, createRasterizer: BrowserImageRasterizerFactory, allocateTileKey: () => string): Promise<ExtractedRasterSprites>;
//#endregion
//#region src/svg-detector.d.ts
export declare function looksLikeSvgText(text: string): boolean;
export declare function looksLikeSvgBytes(bytes: Uint8Array): boolean;
//#endregion
//#region src/svg-use-expansion.d.ts
export declare function markupHasSvgUse(markup: string): boolean;
/** Absolute URLs of the sheets referenced by `<use href="sheet.svg#id">`. */
export declare function collectSvgUseSheetUrls(markup: string, baseUrl: string | undefined): string[];
/**
 * Fetch the sprite sheets a markup's `<use>`s reference, keyed by absolute
 * URL. Fetching is the host's: it must bypass the page's CORS/CSP (desktop
 * uses the page session, the extension its host permissions).
 */
export declare function fetchSvgSpriteSheets(markup: string, baseUrl: string | undefined, fetchText: (url: string) => Promise<string | undefined>): Promise<[url: string, text: string][]>;
/**
 * Inline external sprite `<use href="sprite.svg#id">` references in captured
 * `svgSource`. The crawler resolves same-document uses itself but cannot fetch
 * other documents from the page (CORS/CSP), so those are left for this pass.
 */
export declare function resolveExternalSvgUses(snapshot: DomSnapshot, expand: (markup: string) => Promise<string>, concurrency?: number): Promise<void>;
//#endregion
export { type AgentOverlay, type DomAgentCursorOptions, type DomAgentExportKind, type DomAgentFlashOptions, type DomAgentPresencePayload, type DomPicker, type DomPickerConfig, type DomPickerEvent, page_api_iife_default as PAGE_API_SOURCE, type PageContentEdges, type PencilPageApi, type SpacingLabel };
//# sourceMappingURL=index.d.mts.map