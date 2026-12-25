import type { DocumentKind, DocumentSource } from "./client-types.js";
import type { AutoSaveTarget } from "./open-document.js";

export const DESKTOP_TAB_BAR_ISLAND_INSET = 8;
export const DESKTOP_TAB_BAR_ISLAND_HEIGHT = 40;
export const DESKTOP_TAB_BAR_TABS_HEIGHT = 38;
export const DESKTOP_TAB_BAR_HEIGHT =
  DESKTOP_TAB_BAR_ISLAND_INSET +
  Math.max(DESKTOP_TAB_BAR_ISLAND_HEIGHT, DESKTOP_TAB_BAR_TABS_HEIGHT);

export const DESKTOP_BROWSER_SIDEBAR_TRANSITION_MS = 250;

// How much of the window's right edge the browser sidebar takes.
export interface DesktopBrowserInset {
  width: number;
  animate: boolean;
}

// `width` undefined lets the tab bar fill its view.
export interface DesktopTabBarWidth {
  width?: number;
  animate: boolean;
}

export interface DesktopTabDocument {
  kind: DocumentKind;
  source: DocumentSource;
  isDirty: boolean;
  isReadonly: boolean;
  autoSaveTarget: AutoSaveTarget;
}

export interface DesktopTab {
  id: string;
  name: string;
  canRename?: boolean;
  document?: DesktopTabDocument;
  browserUrl?: string;
  workspaceFolder?: string;
  isLoading?: boolean;
  isSaving?: boolean;
}

export interface DesktopTabsState {
  tabs: DesktopTab[];
  // NOTE: Home, the dashboard, is active when this is undefined.
  activeTabId?: string;
  isFullscreen: boolean;
  isPopout: boolean;
  titlebar?: DesktopTitlebarState;
}

export enum DesktopTitlebarAction {
  Share,
  Goodies,
  Settings,
  Account,
  Present,
  BrowserView,
  SignIn,
  WorkspaceMenu,
  Rename,
  AddToIDE,
  ToggleSidebar,
}

export interface DesktopTitlebarAccount {
  initial: string;
  planName?: string;
  planLoading: boolean;
  limitReached: boolean;
}

export enum DesktopShareStatus {
  Hidden,
  Idle,
  Uploading,
  Failed,
}

// What the page shows above everything, tab bar included.
export enum DesktopTitlebarCover {
  None,
  // A dialog: the tab bar is dimmed, and a press on it closes the dialog.
  Dialog,
  // Sign-in: the tab bar is dimmed and ignores presses.
  SignIn,
  // A screen that covers the whole window: the tab bar is hidden.
  Hidden,
}

// What the active editor shows in the right side of the tab bar.
export interface DesktopTitlebarState {
  disabled: boolean;
  isChatEntry?: boolean;
  isSignedIn: boolean;
  isOffline: boolean;
  share: DesktopShareStatus;
  shareProgress: number;
  needsProfileCompletion: boolean;
  account?: DesktopTitlebarAccount;
  browserViewOpen: boolean;
  browserViewUrl?: string;
  sidebarOpen?: boolean;
  sidebarHasBrokenImports?: boolean;
  ideName?: string;
  openAction?: DesktopTitlebarAction;
  cover: DesktopTitlebarCover;
}

export interface DesktopTitlebarRect {
  x: number;
  y: number;
  width: number;
  height: number;
}

// `anchor` is the tab bar control that was clicked, in the coordinates of the
// page that receives the request.
//
// `open` is decided by the tab bar from the state it had when the press
// started. Clicking the tab bar takes focus from the editor, and a popup that
// closes on blur would otherwise reopen on the second click.
export interface DesktopTitlebarActionRequest {
  action: DesktopTitlebarAction;
  anchor: DesktopTitlebarRect;
  open: boolean;
  tabId?: string;
}
