export interface BrowserViewFlexSizing {
  grow: string;
  shrink: string;
  basis: string;
}

export interface BrowserViewPickedStyles {
  backgroundColor?: string;
  /** Only present if contains at least one gradient. */
  backgroundImage?: string;
  color?: string;
  border?: string;
  borderColor?: string;
  borderRadius?: string;
  padding?: string;
  margin?: string;
  fontFamily?: string;
  fontSize?: string;
  fontWeight?: string;
  lineHeight?: string;
  display?: string;
  flexDirection?: string;
  justifyContent?: string;
  alignItems?: string;
  gap?: string;
  flex?: BrowserViewFlexSizing;
  position?: string;
  top?: string;
  right?: string;
  bottom?: string;
  left?: string;
  zIndex?: string;
  opacity?: string;
  boxShadow?: string;
}

export interface BrowserViewPathEntry {
  label: string;
  componentName?: string;
}

export interface BrowserViewPickedElement {
  tag: string;
  width: number;
  height: number;
  x?: number;
  y?: number;
  /** DevTools-style descriptor, e.g. `div#hero.container.flex`. */
  label?: string;
  // Exact selector for the picked element.
  selector?: string;
  componentName?: string;
  className?: string;
  styles?: BrowserViewPickedStyles;
}

export interface BrowserViewPick {
  element: BrowserViewPickedElement;
  // Breadcrumb chain of descriptors from `<body>` down to the element.
  path: BrowserViewPathEntry[];
  pathIndex: number;
}

export interface BrowserViewState {
  url: string;
  title: string;
  canGoBack: boolean;
  canGoForward: boolean;
  loading: boolean;
  zoom: number;
  pickerActive?: boolean;
  pick?: BrowserViewPick;
  loadError?: string;
}

export type BrowserToolTarget = "full-page" | "selection" | "query";

/** The editor's picker requests to a webview's page. */
export type BrowserPickerRequest =
  | { action: "start"; zoom: number }
  | { action: "stop" }
  | { action: "select-path"; index: number };

export type BrowserScreenshotTarget = "viewport" | "full-page" | "element";

export type BrowserToolAction =
  | "load-page"
  | "import-to-canvas"
  | "screenshot-to-canvas"
  | "return-element"
  | "return-screenshot"
  | "cdp";

/**
 * Resolved in the editor renderer: ChatManager and the editor config are not
 * reachable from the Electron main process.
 */
export interface BrowserAgentPresence {
  /** #rrggbb. Absent when there is no agent profile to colour with. */
  color?: string;
  label?: string;
  detail?: string;
  /** Omitted when the agentCursorSize setting is "hidden". */
  cursorSizePx?: number;
}

/** Actions that read or capture the page from the main process. */
export type BrowserNodeCaptureAction = Exclude<
  BrowserToolAction,
  "load-page" | "cdp"
>;

export interface BrowserNodeCaptureRequest {
  webContentsId: number;
  action: BrowserNodeCaptureAction;
  target: BrowserToolTarget;
  querySelector?: string;
  /** The page an import-to-canvas or screenshot-to-canvas result is added to. */
  pageId?: string;
  /** Factor page-space overlay chrome counter-scales by, as presented. */
  overlayZoom: number;
  /** Largest single screenshot clip, in page CSS px; larger areas are tiled. */
  clipLimit: { width: number; height: number };
  agentPresence?: BrowserAgentPresence;
}

export interface BrowserNodeCdpRequest {
  webContentsId: number;
  action: "cdp";
  method: string;
  params?: Record<string, unknown>;
}

/** The main-process half of a browser tool action, for one webview. */
export type BrowserNodeAgentToolRequest =
  | BrowserNodeCaptureRequest
  | BrowserNodeCdpRequest;

export interface BrowserToolResponseImage {
  image: string;
  mimeType: string;
}

export interface BrowserToolResponse {
  success: boolean;
  error?: string;
  message?: string;
  images?: BrowserToolResponseImage[];
}

/** Bounds of the native view within the host window, in CSS pixels. */
export interface BrowserViewBounds {
  x: number;
  y: number;
  width: number;
  height: number;
  /** Visible portion of an oversized device preview. */
  clip?: {
    x: number;
    y: number;
    width: number;
    height: number;
  };
}

type BrowserViewDevicePlatform = "desktop" | "ios" | "android";

export type BrowserViewDeviceId = "responsive" | "phone" | "tablet-landscape";

export interface BrowserViewDevicePreset {
  id: BrowserViewDeviceId;
  label: string;
  /** CSS viewport size. Responsive mode intentionally leaves both undefined. */
  width?: number;
  height?: number;
  platform: BrowserViewDevicePlatform;
  mobile: boolean;
  /** Model token used in the emulated User-Agent header. */
  model?: string;
}

/** The viewports the Browser sidebar cycles through. */
export const BROWSER_VIEW_DEVICE_PRESETS: readonly BrowserViewDevicePreset[] = [
  {
    id: "responsive",
    label: "Desktop (Responsive)",
    platform: "desktop",
    mobile: false,
  },
  {
    id: "phone",
    label: "Phone",
    width: 390,
    height: 844,
    platform: "ios",
    mobile: true,
    model: "iPhone",
  },
  {
    id: "tablet-landscape",
    label: "Tablet",
    width: 1180,
    height: 820,
    platform: "ios",
    mobile: true,
    model: "iPad",
  },
];

export function getBrowserViewDevicePreset(
  id: string,
): BrowserViewDevicePreset {
  return (
    BROWSER_VIEW_DEVICE_PRESETS.find((preset) => preset.id === id) ??
    BROWSER_VIEW_DEVICE_PRESETS[0]
  );
}

export function hasBrowserViewDeviceViewport(
  device: BrowserViewDevicePreset,
): device is BrowserViewDevicePreset & { width: number; height: number } {
  return device.width !== undefined && device.height !== undefined;
}

export const BROWSER_VIEW_ZOOM_DEFAULT = 0.5;
/** Lower fit-to-panel scale used by named device previews. */
export const BROWSER_VIEW_DEVICE_ZOOM_MIN = 0.1;
export const BROWSER_VIEW_ZOOM_MIN = 0.25;
export const BROWSER_VIEW_ZOOM_MAX = 1.5;

export function getBrowserViewMinZoom(deviceId: string): number {
  return hasBrowserViewDeviceViewport(getBrowserViewDevicePreset(deviceId))
    ? BROWSER_VIEW_DEVICE_ZOOM_MIN
    : BROWSER_VIEW_ZOOM_MIN;
}

export function clampBrowserViewZoom(deviceId: string, zoom: number): number {
  return Math.min(
    BROWSER_VIEW_ZOOM_MAX,
    Math.max(getBrowserViewMinZoom(deviceId), zoom),
  );
}

/**
 * A press on a webview in selection mode moved far enough to drag the picked
 * element out of the page. `x` and `y` are the pressed point in CSS px of the
 * page's viewport.
 */
export interface BrowserElementDragStart {
  webContentsId: number;
  x: number;
  y: number;
}

/**
 * Imports the picked element of a page into the node at path `parentId`, the
 * page when left out, with its top-left at world `x`, `y`. A parent with a
 * layout places it at child `index` instead.
 */
export interface BrowserElementImportRequest {
  webContentsId: number;
  pageId: string;
  parentId?: string;
  x: number;
  y: number;
  index?: number;
}
