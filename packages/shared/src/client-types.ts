export type ClientType = "desktop" | "extension" | "cli" | "web";

export type DeviceLoginMethod = "otp" | "password" | "migrate";

export type DeviceLoginStatus =
  | "user_with_password"
  | "user_no_password"
  | "migrated_new";

/** Options for native web sign-in (URLs come from the editor build env). */
export interface SignInViaWebOptions {
  apiBaseUrl: string;
  webBaseUrl: string;
  /**
   * Defaults to loopback when the host supports it; otherwise device_code.
   * `oob` is for CLI: browser shows a code to paste (no loopback, no poll).
   */
  mode?: "loopback" | "device_code" | "oob";
  /** Sign in with another account than the one prepareSignInViaWeb found. */
  switchAccount?: boolean;
}

/** The pen.dev account a host would sign in with, for "Continue as …". */
export interface SignInViaWebAccount {
  email: string;
}

/** Progress events while web sign-in is waiting on the user. */
export type SignInViaWebProgress =
  | {
      mode: "device_code";
      userCode: string;
      verificationUri: string;
      verificationUriComplete: string;
      expiresIn: number;
    }
  | {
      mode: "oob";
      verificationUri: string;
      verificationUriComplete: string;
    };

// Where the agents of a tab work. Every host resolves it for its documents
// and chats. It is not the team workspace a cloud document belongs to.
export interface AgentWorkspace {
  // The folder the user works in. A draft, a cloud document or a chat has
  // none until the user picks one.
  folder?: string;
  // The user picked the folder. Otherwise it is the one a file on disk is in.
  chosen: boolean;
  // Where agents run: the folder, or the document's own scratch folder.
  cwd?: string;
  // Chats with the same key are listed together. It is the folder, or the
  // identity of the document when there is no folder.
  key: string;
}

export interface NewChatWorkspace {
  folder?: string;
}

export interface DocumentInitParams {
  documentState?: DocumentState;
  theme: "light" | "dark";
  connectedAgents: string[];
  browserUrl?: string;
  hostVersion: string;
  agentWorkspace: AgentWorkspace;
  /**
   * Open the document read-only whatever its URI: someone else edits this
   * cloud document.
   */
  readonly?: boolean;
}

export interface OpenDocumentInitParams extends DocumentInitParams {
  documentState: DocumentState;
}

export enum DocumentSource {
  File,
  RecoveredBackup,
}

export enum DocumentSaveResult {
  Saved,
  NothingToSave,
  Cancelled,
  DiskFull,
  NotPermitted,
  ReadOnlyDisk,
  FolderMissing,
  FileInUse,
  DocumentUnreadable,
  WriteFailed,
}

export enum DocumentKind {
  File,
  Managed,
  Bundled,
}

export enum AttachDocumentKind {
  New,
  Existing,
}

export enum CanvasLocation {
  Local = 0,
  Cloud = 1,
}

export type AttachDocumentRequest =
  | {
      kind: AttachDocumentKind.New;
      fileName?: string;
      location?: CanvasLocation;
    }
  | { kind: AttachDocumentKind.Existing; uri: string };

export enum WorkspaceFolderChangeKind {
  // Back to no folder. A file on disk goes back to the folder it is in.
  Clear,
  Recent,
  Choose,
}

export type WorkspaceFolderChange =
  | { kind: WorkspaceFolderChangeKind.Choose }
  | { kind: WorkspaceFolderChangeKind.Recent; path: string }
  | { kind: WorkspaceFolderChangeKind.Clear };

export enum GitRefKind {
  Branch,
  RemoteBranch,
  Tag,
}

export interface GitRef {
  kind: GitRefKind;
  // Without the "refs/…/" prefix: "main", "origin/main", "v1.0".
  name: string;
  // The branch that is checked out.
  current?: boolean;
  // The branch a remote's HEAD points at.
  isDefault?: boolean;
}

export interface GitHead {
  // The branch, or the short commit hash when no branch is checked out.
  name: string;
  detached: boolean;
}

export interface GitRefSearchRequest {
  query: string;
  // How many matching refs to skip.
  cursor: number;
  // Reads the refs from git again instead of searching the last list.
  refresh: boolean;
}

export interface GitRefSearchResult {
  refs: GitRef[];
  // How many refs match the query.
  totalCount: number;
  // The branch the query would create. Undefined when it exists or the query
  // can't name one.
  newBranchName?: string;
}

export interface GitSwitchResult {
  head?: GitHead;
  // What git printed when the switch failed.
  error?: string;
}

export interface DocumentState {
  fileURI: string;
  isDirty: boolean;
  kind: DocumentKind;
  source: DocumentSource;
}

export interface DocumentContent {
  content: string;
  source: DocumentSource;
}

export enum DocumentContentKind {
  Text,
  URL,
}

export interface LoadDocumentContent {
  content:
    | { kind: DocumentContentKind.Text; text: string }
    | { kind: DocumentContentKind.URL; url: string };
  source: DocumentSource;
  state?: DocumentState;
}

export interface PenSkill {
  name: string;
  path: string;
  description: string;
  custom: boolean;
  author?: string;
  // Set on a skill found in one of the user's skill folders: where it is,
  // like "~/.claude/skills".
  location?: string;
}

export type PenSkillWithContent = PenSkill & {
  content: string;
};

export interface ToolResponse {
  success: boolean;
  result?: {
    message: string;
    images?: { image: string; mimeType: string; nodeId?: string }[];
  };
  error: string;
}

export const AGENT_CURSOR_SIZES = [
  "hidden",
  "small",
  "medium",
  "large",
] as const;

export type AgentCursorSize = (typeof AGENT_CURSOR_SIZES)[number];

export interface AgentCursorParams {
  color: [number, number, number];
  label: string;
  detail?: string;
  size: AgentCursorSize;
}
