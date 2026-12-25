import { AgentType, AgentWorkspace, DocumentKind, DocumentSaveResult, DocumentState, FileAttachment, IPCHost, ImportedFile, LoadDocumentContent, OpenExternalUrlOptions, PickFilesOptions, PickedFile, ResourceDevice, SavePathOptions, SignInViaWebOptions, UserCurrentWorkspace } from "@ha/shared";
import EventEmitter from "eventemitter3";
//#region src/cloud-export-request.d.ts
export interface CloudExportRequest {
  documentPath: string;
  jobFolder: string;
  appFolderPath: string;
  browserPreviewsFolder: string;
  hostVersion: string;
}
/** A file of the copy: its path in the cloud document, and its bytes on disk. */
export interface CloudCopyFile {
  path: string;
  source: string;
}
export interface PreparedCloudCopy {
  files: CloudCopyFile[];
  skippedFiles: string[];
}
//#endregion
//#region src/headless-resource-device.d.ts
export interface HeadlessAccount {
  getDeviceId(): string;
  getSession(): {
    email: string;
    token: string;
  } | undefined;
  setSession(email: string, token: string): void;
  getCurrentWorkspace(): UserCurrentWorkspace | undefined;
  setCurrentWorkspace(selection: UserCurrentWorkspace): void;
  signOut(): void;
  signInViaWeb(options: SignInViaWebOptions): Promise<{
    email: string;
    token: string;
    slug?: string;
    profileUrl?: string;
  }>;
  openExternalUrl(url: string): void;
}
export interface HeadlessAgents {
  getApiKey(type: AgentType): string | undefined;
  getUseHttp1(type: AgentType): boolean;
  getEnv(type: AgentType): {
    [envVar: string]: string | undefined;
  } | undefined;
}
export interface HeadlessResourceDeviceOptions {
  inputPath?: string;
  inputContent?: string;
  outputPath?: string;
  ipc: IPCHost;
  hostVersion: string;
  appFolderPath: string;
  browserPreviewsFolder: string;
  account?: HeadlessAccount;
  agents?: HeadlessAgents;
}
export type HeadlessResourceDeviceEvents = {
  "file-changed": () => void;
  "prompt-agent": (prompt: string, model?: string, files?: FileAttachment[]) => void;
};
export declare class HeadlessResourceDevice extends EventEmitter<HeadlessResourceDeviceEvents> implements ResourceDevice {
  private inputPath;
  private outputPath;
  private documentPath;
  private fileContent;
  private isDirty;
  private workspaceFolder;
  private ipc;
  private hostVersion;
  private appFolderPath;
  private browserPreviewsFolder;
  private account?;
  private agents?;
  constructor(options: HeadlessResourceDeviceOptions);
  getResourceURI(): string;
  getDocumentState(): DocumentState;
  getLoadDocumentContent(): LoadDocumentContent;
  getDeviceId(): string;
  getHostVersion(): string;
  getSession(): {
    email: string;
    token: string;
  } | undefined;
  setSession(email: string, token: string): void;
  readFile(uri: string): Promise<Uint8Array<ArrayBufferLike>>;
  rename(_uri: string, _name: string): Promise<void>;
  statFile(uri: string): Promise<{
    exists: boolean;
    isFile: boolean;
    mtimeMs?: number;
  }>;
  watchFile(_uri: string): void;
  unwatchFile(_uri: string): void;
  writeFile(uri: string, contents: Uint8Array<ArrayBufferLike>): Promise<void>;
  pickSavePath(options: SavePathOptions): Promise<string>;
  saveResource(params?: {
    saveAs?: boolean;
    destinationPath?: string;
  }): Promise<DocumentSaveResult>;
  submitPrompt(prompt: string, model: string | undefined, _selectedIDs?: string[], files?: FileAttachment[]): Promise<void>;
  fileChanged(): void;
  importFiles(files: ImportedFile[]): Promise<{
    fileURI: string;
  }[]>;
  importFileByUri(fileUriString: string, kind: ImportedFile["kind"]): Promise<{
    fileURI: string;
    fileContents: ArrayBufferLike;
  }>;
  getActiveThemeKind(): "dark" | "light";
  toggleDesignMode(): void;
  setLeftSidebarVisible(_visible: boolean): void;
  getLastOnlineAt(): number | undefined;
  setLastOnlineAt(_timestamp: number): void;
  getCurrentWorkspace(): UserCurrentWorkspace | undefined;
  setCurrentWorkspace(selection: UserCurrentWorkspace): void;
  signOut(): void;
  supportsWebAuthLoopback(): boolean;
  signInViaWeb(options: SignInViaWebOptions): Promise<{
    email: string;
    token: string;
    slug?: string;
    profileUrl?: string;
  }>;
  cancelSignInViaWeb(): void;
  openExternalUrl(url: string, _options?: OpenExternalUrlOptions): void;
  getAgentPackagePath(_type: AgentType): string | undefined;
  getAgentApiKey(type: AgentType): string | undefined;
  getAgentUseHttp1(type: AgentType): boolean;
  getAgentEnv(type: AgentType): {
    [envVar: string]: string | undefined;
  } | undefined;
  agentIncludePartialMessages(): boolean | undefined;
  getResourceFolderPath(): string;
  getDocumentKind(): DocumentKind;
  dispose(): Promise<void>;
  getAgentWorkspace(): AgentWorkspace;
  setWorkspaceFolder(folder: string): void;
  getFileURIForPath(filePath: string): string;
  saveTempFile(_bytes: Uint8Array, _ext: string, _name?: string): Promise<string>;
  cleanupTempFiles(_paths: string[]): Promise<void>;
  loadFile(_filePath: string): void;
  findLibraries(): Promise<string[]>;
  turnIntoLibrary(): Promise<void>;
  browseLibraries(_multiple: boolean): Promise<string[]>;
  pickFiles(_options: PickFilesOptions): Promise<PickedFile[]>;
  pickSnapshotExtractDirectory(): Promise<{
    cancelled: boolean;
    directoryPath?: string;
  }>;
  writeSnapshotImport(_destinationDir: string, _entries: {
    relativePath: string;
    data: Uint8Array<ArrayBufferLike>;
  }[], _rootPenRelativePath: string): Promise<{
    rootFilePath: string;
  }>;
  readSkillFile(relativePath: string): Promise<string>;
  getSkills(): Promise<FileAttachment[]>;
  private requireOutputPath;
  private requireAccount;
  private resolveFilePath;
}
//#endregion
//#region src/loopback-ipc.d.ts
export declare function createLoopbackIPC(): IPCHost;
//#endregion
//#region src/preview-request.d.ts
export interface PreviewRenderRequest {
  documentPath: string;
  previewPath: string;
  appFolderPath: string;
  browserPreviewsFolder: string;
  hostVersion: string;
}
export declare function toPreviewStamp(modifiedMs: number): number;
export declare const EMPTY_PREVIEW_PNG: Uint8Array;
//#endregion
//# sourceMappingURL=index.d.mts.map