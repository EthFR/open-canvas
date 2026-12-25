import * as fs from "node:fs";
import * as path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { browserPreviewFilePath } from "@ha/ipc";
import { CURRENT_SCHEMA_VERSION } from "@ha/schema";
import {
  type AgentType,
  type AgentWorkspace,
  browserPreviewNodePath,
  DocumentContentKind,
  DocumentKind,
  DocumentSaveResult,
  DocumentSource,
  type DocumentState,
  type FileAttachment,
  FileReadErrorCode,
  goodiesFilePath,
  type ImportedFile,
  IPCError,
  type IPCHost,
  type LoadDocumentContent,
  type OpenExternalUrlOptions,
  type PickedFile,
  type PickFilesOptions,
  type ResourceDevice,
  type SavePathOptions,
  type SerializedDocument,
  type SerializeRequest,
  type SignInViaWebOptions,
  type UserCurrentWorkspace,
} from "@ha/shared";
import EventEmitter from "eventemitter3";

export interface HeadlessAccount {
  getDeviceId(): string;
  getSession(): { email: string; token: string } | undefined;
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
  getEnv(type: AgentType): { [envVar: string]: string | undefined } | undefined;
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
  "prompt-agent": (
    prompt: string,
    model?: string,
    files?: FileAttachment[],
  ) => void;
};

export class HeadlessResourceDevice
  extends EventEmitter<HeadlessResourceDeviceEvents>
  implements ResourceDevice
{
  private inputPath: string | undefined;
  private outputPath: string | undefined;
  private documentPath: string;
  private fileContent: string;
  private isDirty: boolean = false;
  private workspaceFolder: string | undefined;
  private ipc: IPCHost;
  private hostVersion: string;
  private appFolderPath: string;
  private browserPreviewsFolder: string;
  private account?: HeadlessAccount = undefined;
  private agents?: HeadlessAgents = undefined;

  constructor(options: HeadlessResourceDeviceOptions) {
    super();
    this.inputPath = options.inputPath;
    this.outputPath = options.outputPath;

    const documentPath = options.inputPath || options.outputPath;
    if (!documentPath) {
      throw new Error("A headless device needs an input or an output path");
    }
    this.documentPath = documentPath;
    this.ipc = options.ipc;
    this.hostVersion = options.hostVersion;
    this.appFolderPath = options.appFolderPath;
    this.browserPreviewsFolder = options.browserPreviewsFolder;
    this.account = options.account;
    this.agents = options.agents;

    // Load initial content if input file exists
    if (options.inputContent !== undefined) {
      this.fileContent = options.inputContent;
    } else if (this.inputPath && fs.existsSync(this.inputPath)) {
      this.fileContent = fs.readFileSync(this.inputPath, "utf8");
    } else {
      // Empty document
      this.fileContent = JSON.stringify(
        {
          version: CURRENT_SCHEMA_VERSION,
          children: [],
        },
        null,
        2,
      );
    }
  }

  getResourceURI(): string {
    return pathToFileURL(this.documentPath).href;
  }

  getDocumentState(): DocumentState {
    return {
      fileURI: this.getResourceURI(),
      isDirty: this.isDirty,
      kind: this.getDocumentKind(),
      source: DocumentSource.File,
    };
  }

  getLoadDocumentContent(): LoadDocumentContent {
    return {
      content: { kind: DocumentContentKind.Text, text: this.fileContent },
      source: DocumentSource.File,
    };
  }

  getDeviceId(): string {
    return this.account?.getDeviceId() ?? "";
  }

  getHostVersion(): string {
    return this.hostVersion;
  }

  getSession(): { email: string; token: string } | undefined {
    return this.account?.getSession();
  }

  setSession(email: string, token: string): void {
    this.requireAccount().setSession(email, token);
  }

  async readFile(uri: string): Promise<Uint8Array<ArrayBufferLike>> {
    const resolvedPath = this.resolveFilePath(uri);

    let data: Buffer;
    try {
      data = await fs.promises.readFile(resolvedPath);
    } catch (error) {
      const code = (error as NodeJS.ErrnoException | undefined)?.code;
      const message = error instanceof Error ? error.message : String(error);

      switch (code) {
        case "ENOENT": {
          throw new IPCError(FileReadErrorCode.NotFound, message);
        }

        case "EACCES":
        case "EPERM": {
          throw new IPCError(FileReadErrorCode.NotPermitted, message);
        }

        case "EISDIR": {
          throw new IPCError(FileReadErrorCode.IsFolder, message);
        }

        default: {
          throw error;
        }
      }
    }

    return new Uint8Array(data);
  }

  async rename(_uri: string, _name: string): Promise<void> {
    throw new Error("rename is not implemented yet");
  }

  async statFile(
    uri: string,
  ): Promise<{ exists: boolean; isFile: boolean; mtimeMs?: number }> {
    const resolvedPath = this.resolveFilePath(uri);

    try {
      const stats = await fs.promises.stat(resolvedPath);

      return {
        exists: true,
        isFile: stats.isFile(),
        mtimeMs: stats.mtimeMs,
      };
    } catch (error) {
      if (
        error &&
        typeof error === "object" &&
        "code" in error &&
        error.code === "ENOENT"
      ) {
        return { exists: false, isFile: false };
      }

      throw error;
    }
  }

  watchFile(_uri: string): void {}
  unwatchFile(_uri: string): void {}

  async writeFile(
    uri: string,
    contents: Uint8Array<ArrayBufferLike>,
  ): Promise<void> {
    this.requireOutputPath();

    const resolvedPath = this.resolveFilePath(uri);

    await fs.promises.mkdir(path.dirname(resolvedPath), { recursive: true });
    await fs.promises.writeFile(resolvedPath, contents);
  }

  async pickSavePath(options: SavePathOptions): Promise<string> {
    let defaultPath = options.defaultPath;
    if (!path.isAbsolute(defaultPath)) {
      defaultPath = path.join(this.getResourceFolderPath(), defaultPath);
    }

    return pathToFileURL(defaultPath).toString();
  }

  async saveResource(params?: {
    saveAs?: boolean;
    destinationPath?: string;
  }): Promise<DocumentSaveResult> {
    const outputPath = this.requireOutputPath();
    const targetPath = params?.destinationPath || outputPath;

    // Ensure the directory exists
    const dir = path.dirname(targetPath);
    if (!fs.existsSync(dir)) {
      await fs.promises.mkdir(dir, { recursive: true });
    }

    const serialized = await this.ipc.request<
      SerializeRequest,
      SerializedDocument
    >("serialize", {
      fileURI: this.getResourceURI(),
      userInitiated: true,
      newFileToken: false,
    });
    this.fileContent = serialized.content;
    await fs.promises.writeFile(targetPath, this.fileContent, "utf8");
    this.isDirty = false;

    return DocumentSaveResult.Saved;
  }

  async submitPrompt(
    prompt: string,
    model: string | undefined,
    _selectedIDs?: string[],
    files?: FileAttachment[],
  ): Promise<void> {
    this.emit("prompt-agent", prompt, model, files);
  }

  fileChanged(): void {
    this.isDirty = true;
    this.emit("file-changed");
  }

  public async importFiles(
    files: ImportedFile[],
  ): Promise<{ fileURI: string }[]> {
    this.requireOutputPath();

    const baseDirectory = this.getResourceFolderPath();
    const result = new Array(files.length).fill(undefined);

    for (let i = 0; i < files.length; i++) {
      const { kind, fileName, fileContents } = files[i];

      let directory = baseDirectory;
      if (this.getDocumentKind() === DocumentKind.Managed) {
        directory = path.join(baseDirectory, `${kind}s`);
        await fs.promises.mkdir(directory, { recursive: true });
      }

      const ext = path.extname(fileName);
      const base = path.basename(fileName, ext);
      const buffer = Buffer.from(fileContents);

      let candidate = path.join(directory, `${base}${ext}`);
      let counter = 0;

      // NOTE(sedivy): Loop to find a non-colliding destination file name we
      // can use to store the imported file.
      for (;;) {
        // NOTE(sedivy): Try to claim the file name. If we fail to do an exclusive
        // create, it means the file name is taken.
        try {
          await fs.promises.writeFile(candidate, buffer, { flag: "wx" });
          result[i] = { fileURI: pathToFileURL(candidate).href };
          break;
        } catch (e: any) {
          if (e.code !== "EEXIST") {
            throw e;
          }
        }

        // NOTE(sedivy): File name is taken, see if the existing file is
        // identical to what we want to import.
        try {
          const existing = await fs.promises.readFile(candidate);
          if (existing.equals(buffer)) {
            result[i] = { fileURI: pathToFileURL(candidate).href };
            break;
          }
        } catch (e: any) {
          if (e.code === "ENOENT" || e.code === "EISDIR") {
            continue;
          }

          throw e;
        }

        // NOTE(sedivy): File name is taken with a different content, try next candidate.
        counter++;
        candidate = path.join(directory, `${base}-${counter}${ext}`);
      }
    }

    return result;
  }

  public async importFileByUri(
    fileUriString: string,
    kind: ImportedFile["kind"],
  ): Promise<{ fileURI: string; fileContents: ArrayBufferLike }> {
    // Simple implementation - copy file to pen directory
    const sourceFile = fileURLToPath(fileUriString);
    const fileName = path.basename(sourceFile);
    const fileContents = fs.readFileSync(sourceFile);

    const [imported] = await this.importFiles([
      { kind, fileName, fileContents: fileContents.buffer },
    ]);
    if (!imported) {
      throw new Error("Failed to import file");
    }
    return {
      fileURI: imported.fileURI,
      fileContents: fileContents.buffer,
    };
  }

  getActiveThemeKind(): "dark" | "light" {
    return "dark";
  }

  toggleDesignMode(): void {}

  setLeftSidebarVisible(_visible: boolean): void {}

  getLastOnlineAt(): number | undefined {
    return undefined;
  }

  setLastOnlineAt(_timestamp: number): void {}

  getCurrentWorkspace(): UserCurrentWorkspace | undefined {
    return this.account?.getCurrentWorkspace();
  }

  setCurrentWorkspace(selection: UserCurrentWorkspace): void {
    this.requireAccount().setCurrentWorkspace(selection);
  }

  signOut(): void {
    this.account?.signOut();
  }

  supportsWebAuthLoopback(): boolean {
    return false;
  }

  signInViaWeb(options: SignInViaWebOptions): Promise<{
    email: string;
    token: string;
    slug?: string;
    profileUrl?: string;
  }> {
    return this.requireAccount().signInViaWeb(options);
  }

  cancelSignInViaWeb(): void {}

  openExternalUrl(url: string, _options?: OpenExternalUrlOptions): void {
    this.account?.openExternalUrl(url);
  }

  getAgentPackagePath(_type: AgentType): string | undefined {
    return;
  }

  getAgentApiKey(type: AgentType): string | undefined {
    return this.agents?.getApiKey(type);
  }

  getAgentUseHttp1(type: AgentType): boolean {
    return this.agents?.getUseHttp1(type) ?? false;
  }

  getAgentEnv(
    type: AgentType,
  ): { [envVar: string]: string | undefined } | undefined {
    return this.agents?.getEnv(type);
  }

  agentIncludePartialMessages(): boolean | undefined {
    return false;
  }

  getResourceFolderPath(): string {
    if (this.inputPath) {
      return path.dirname(path.resolve(this.inputPath));
    }

    // For new files, use the output file's directory so generated images
    // end up alongside the .pen file (not in a temp dir that gets deleted).
    return path.dirname(path.resolve(this.documentPath));
  }

  getDocumentKind(): DocumentKind {
    if (!this.inputPath) {
      return DocumentKind.Managed;
    }

    return DocumentKind.File;
  }

  async dispose(): Promise<void> {
    this.removeAllListeners();
  }

  getAgentWorkspace(): AgentWorkspace {
    const folder = this.workspaceFolder ?? this.getResourceFolderPath();
    return {
      folder,
      chosen: this.workspaceFolder != null,
      cwd: folder,
      key: folder,
    };
  }

  setWorkspaceFolder(folder: string): void {
    this.workspaceFolder = path.resolve(folder);
  }

  getFileURIForPath(filePath: string): string {
    if (!path.isAbsolute(filePath)) {
      filePath = path.join(
        this.getAgentWorkspace().cwd ?? this.getResourceFolderPath(),
        filePath,
      );
    }

    return pathToFileURL(filePath).toString();
  }

  async saveTempFile(
    _bytes: Uint8Array,
    _ext: string,
    _name?: string,
  ): Promise<string> {
    return "";
  }

  async cleanupTempFiles(_paths: string[]): Promise<void> {}

  loadFile(_filePath: string): void {}

  async findLibraries(): Promise<string[]> {
    return [];
  }

  async turnIntoLibrary(): Promise<void> {}

  async browseLibraries(_multiple: boolean): Promise<string[]> {
    return [];
  }

  async pickFiles(_options: PickFilesOptions): Promise<PickedFile[]> {
    return [];
  }
  async pickSnapshotExtractDirectory(): Promise<{
    cancelled: boolean;
    directoryPath?: string;
  }> {
    throw new Error("Not implemented");
  }

  async writeSnapshotImport(
    _destinationDir: string,
    _entries: {
      relativePath: string;
      data: Uint8Array<ArrayBufferLike>;
    }[],
    _rootPenRelativePath: string,
  ): Promise<{ rootFilePath: string }> {
    throw new Error("Not implemented");
  }

  public async readSkillFile(relativePath: string): Promise<string> {
    const skillRoot = path.join(this.appFolderPath, "out", "skills", "pen-dev");
    const filePath = path.resolve(skillRoot, relativePath);

    if (!filePath.startsWith(skillRoot + path.sep)) {
      throw new Error(`Invalid skill path: "${relativePath}"`);
    }

    return fs.promises.readFile(filePath, "utf8");
  }

  public async getSkills(): Promise<FileAttachment[]> {
    return [];
  }

  // NOTE(sedivy): A device without an output path is read only.
  private requireOutputPath(): string {
    if (this.outputPath == null) {
      throw new Error("This document is read only");
    }

    return this.outputPath;
  }

  private requireAccount(): HeadlessAccount {
    if (this.account == null) {
      throw new Error("This host has no account to sign in to");
    }

    return this.account;
  }

  private resolveFilePath(uri: string): string {
    const previewNodePath = browserPreviewNodePath(uri);
    const goodie = goodiesFilePath(uri);
    let filePath: string;

    if (previewNodePath != null) {
      filePath = browserPreviewFilePath(
        this.browserPreviewsFolder,
        this.getResourceURI(),
        previewNodePath,
      );
    } else if (uri.startsWith("file:")) {
      filePath = fileURLToPath(uri);
    } else if (goodie !== undefined) {
      filePath = path.join(this.appFolderPath, "out", "goodies", goodie);
    } else if (uri.startsWith("pencil:")) {
      filePath = path.join(
        this.appFolderPath,
        "out",
        "data",
        decodeURIComponent(uri.substring("pencil:".length)),
      );
    } else {
      filePath = decodeURIComponent(uri);
    }

    return path.isAbsolute(filePath)
      ? filePath
      : path.join(this.getResourceFolderPath(), filePath);
  }
}
