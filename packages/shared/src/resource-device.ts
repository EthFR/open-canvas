import type { AgentType, FileAttachment, LoginType } from "./agent";
import type {
  AgentWorkspace,
  AttachDocumentRequest,
  DocumentInitParams,
  DocumentSaveResult,
  DocumentState,
  LoadDocumentContent,
  SignInViaWebAccount,
  SignInViaWebOptions,
  SignInViaWebProgress,
} from "./client-types";
import type { HostSettings } from "./host-settings";
import type { UserCurrentWorkspace } from "./workspace-types";

export enum FileReadErrorCode {
  NotFound = "FILE_NOT_FOUND",
  NotPermitted = "FILE_NOT_PERMITTED",
  IsFolder = "FILE_IS_FOLDER",
}

export interface FileFilter {
  name: string;
  extensions: string[];
}

export interface ImportedFile {
  kind: "image" | "font" | "shader" | "script";
  fileName: string;
  fileContents: ArrayBufferLike;
}

export interface PickFilesOptions {
  title: string;
  filters: FileFilter[];
  multiple: boolean;
}

export interface PickedFile {
  name: string;
  contents: ArrayBuffer;
}

export interface OpenExternalUrlOptions {
  showInFolder?: boolean;
}

export interface StatFileResult {
  exists: boolean;
  isFile: boolean;
  /** Present when `exists && isFile`. */
  mtimeMs?: number;
}

export interface RenameFileRequest {
  uri: string;
  name: string;
}

export interface SavePathOptions {
  title: string;
  defaultPath: string;
  askUser: boolean;
  buttonLabel?: string;
  filters?: { name: string; extensions: string[] }[];
}

export interface AppHost {
  getDeviceId(): string;
  getHostVersion(): string;
  getSession():
    | {
        email: string;
        token: string;
      }
    | undefined;
  setSession(email: string, token: string): void;
  getLastOnlineAt(): number | undefined;
  setLastOnlineAt(timestamp: number): void;
  getCurrentWorkspace(): UserCurrentWorkspace | undefined;
  setCurrentWorkspace(selection: UserCurrentWorkspace): void;
  signOut(): void;
  /** False for VS Code Remote / environments where localhost loopback cannot reach the browser. */
  supportsWebAuthLoopback(): boolean;
  /**
   * The sign-in screen opened: a host can get ready for signInViaWeb, and
   * name the account it would sign in with.
   */
  prepareSignInViaWeb?(): Promise<SignInViaWebAccount | undefined>;
  signInViaWeb(
    options: SignInViaWebOptions,
    onProgress?: (progress: SignInViaWebProgress) => void,
  ): Promise<{
    email: string;
    token: string;
    slug?: string;
    profileUrl?: string;
  }>;
  cancelSignInViaWeb(): void;
  openExternalUrl(url: string, options?: OpenExternalUrlOptions): void;
  getAgentPackagePath(type: AgentType): string | undefined;
  getAgentExecutablePath?(type: AgentType): string | undefined;
  getComputerUsePath?(): string | undefined;
  getAgentLoginType?(type: AgentType): LoginType | undefined;
  getAgentUseHttp1?(type: AgentType): boolean | undefined;
  getAgentEnv(
    type: AgentType,
  ): { [envVar: string]: string | undefined } | undefined;
  agentIncludePartialMessages(): boolean | undefined;
  getAgentApiKey(type: AgentType): string | undefined;
  /** Whether agents get the import_website tool instead of browser. */
  supportsWebsiteImport?(): boolean;
  /**
   * Whether the editor can reach this document's comments, so agents get the
   * comments tool. Defaults to true.
   */
  supportsComments?(): boolean;
  getHostSettings?(): HostSettings;
  setHostSettings?(update: HostSettings): void;
}

export interface ResourceDevice extends AppHost {
  getResourceURI(): string;
  getDocumentState(): DocumentState | undefined;
  getLoadDocumentContent(): LoadDocumentContent;
  onDocumentStateChanged?(listener: () => void): void;
  attachDocument?(request: AttachDocumentRequest): Promise<void>;
  readFile(uri: string): Promise<Uint8Array<ArrayBufferLike>>;
  statFile(uri: string): Promise<StatFileResult>;
  rename(uri: string, name: string): Promise<void>;
  watchFile(uri: string): void;
  unwatchFile(uri: string): void;
  writeFile(uri: string, contents: Uint8Array<ArrayBufferLike>): Promise<void>;
  pickSavePath(options: SavePathOptions): Promise<string | undefined>;
  saveResource(params?: {
    saveAs?: boolean;
    destinationPath?: string;
  }): Promise<DocumentSaveResult>;
  editorCrashed?(): Promise<DocumentSaveResult>;
  editorInitialized?(): void;
  submitPrompt(
    prompt: string,
    model: string | undefined,
    selectedIDs?: string[],
    files?: FileAttachment[],
  ): Promise<void>;
  fileChanged(): void;
  importFiles(files: ImportedFile[]): Promise<{ fileURI: string }[]>;
  importFileByUri(
    fileUriString: string,
    kind: ImportedFile["kind"],
  ): Promise<{ fileURI: string; fileContents: ArrayBufferLike }>;
  getActiveThemeKind(): "dark" | "light";
  toggleDesignMode(): void;
  setLeftSidebarVisible(visible: boolean): void;
  getBrowserUrl?(): string | undefined;
  getResourceFolderPath(): string;
  dispose(): Promise<void>;
  saveTempFile(bytes: Uint8Array, ext: string, name?: string): Promise<string>;
  cleanupTempFiles(paths: string[]): Promise<void>;
  getAgentWorkspace(): AgentWorkspace;
  getFileURIForPath(filePath: string): string;
  loadFile(fileURI: string): void;
  findLibraries(): Promise<string[]>;
  turnIntoLibrary(): Promise<void>;
  browseLibraries(multiple: boolean): Promise<string[] | undefined>;
  pickFiles(options: PickFilesOptions): Promise<PickedFile[]>;
  pickSnapshotExtractDirectory(): Promise<{
    cancelled: boolean;
    directoryPath?: string;
  }>;
  writeSnapshotImport(
    destinationDir: string,
    entries: {
      relativePath: string;
      data: Uint8Array<ArrayBufferLike>;
    }[],
    rootPenRelativePath: string,
  ): Promise<{ rootFilePath: string }>;
  getSkills(names: string[], agentType: AgentType): Promise<FileAttachment[]>;
  readSkillFile(relativePath: string): Promise<string>;
}

export function getInitParamsForDevice(
  device: ResourceDevice,
  connectedAgents: string[],
): DocumentInitParams {
  return {
    documentState: device.getDocumentState(),
    theme: device.getActiveThemeKind(),
    connectedAgents,
    browserUrl: device.getBrowserUrl?.(),
    hostVersion: device.getHostVersion(),
    agentWorkspace: device.getAgentWorkspace(),
  };
}
