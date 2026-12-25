import EventEmitter from "eventemitter3";
import {
  DocumentKind,
  DocumentSaveResult,
  DocumentSource,
} from "./client-types.js";
import { getDocumentDisplayName, getDocumentFileName } from "./document.js";
import type { ILogger } from "./logger.js";
import { TaskQueue } from "./task-queue.js";

export const AUTO_SAVE_THROTTLE_MS = 5000;

enum DocumentLifecycle {
  Active,
  Suspended,
  Closed,
}

export enum AutoSaveTarget {
  DocumentFile,
  BackupFile,
  None,
}

export function autoSaveTargetFor(
  kind: DocumentKind,
  fileAutoSaveTarget: AutoSaveTarget,
): AutoSaveTarget {
  switch (kind) {
    case DocumentKind.Managed: {
      return AutoSaveTarget.DocumentFile;
    }

    case DocumentKind.File: {
      return fileAutoSaveTarget;
    }

    case DocumentKind.Bundled: {
      return AutoSaveTarget.None;
    }

    default: {
      const missing: never = kind;
      throw new Error(`Unknown document kind: ${missing}`);
    }
  }
}

export enum BackupOnClose {
  KeepBackup,
  DiscardBackup,
}

export enum DocumentChangeState {
  Saved,
  Serialized,
  Unserialized,
}

export interface DependencyMove {
  assetFolderURI: string;
  sourceWorkspaceURI: string;
  targetWorkspaceURI: string;
}

export interface SerializeRequest {
  fileURI: string;
  userInitiated: boolean;
  newFileToken: boolean;
  dependencyMove?: DependencyMove;
}

export interface MovedDependency {
  fromURI: string;
  toURI: string;
}

export interface SerializedDocument {
  content: string;
  libraries: { fileURI: string; content: string }[];
  movedDependencies: MovedDependency[];
}

export type SerializeDocument = (
  request: SerializeRequest,
) => Promise<SerializedDocument>;

export interface LoadedDocument {
  fileURI: string;
  kind: DocumentKind;
  source: DocumentSource;
  content: string;
}

interface DocumentSnapshot {
  content: string;
  revision: number;
}

export interface DocumentStorageRecord {
  filePath: string;
  content: string;
  updatedAt: number;
}

export interface DocumentStorage {
  load: () => Promise<DocumentStorageRecord>;
  write: (fileURI: string, content: string) => Promise<DocumentSaveResult>;
  writeBackup: (content: string) => Promise<DocumentSaveResult>;
  deleteBackup: () => Promise<void>;
  readAsset: (path: string) => Promise<Uint8Array | undefined>;
  writeAsset: (path: string, data: Uint8Array) => Promise<void>;
  hasAsset: (path: string) => Promise<boolean>;
}

type OpenDocumentEvents = {
  error: (err: unknown) => void;
  "state-changed": () => void;
  "auto-save-failed": (failure: DocumentSaveResult) => void;
};

export class OpenDocument extends EventEmitter<OpenDocumentEvents> {
  public readonly kind: DocumentKind;
  public source: DocumentSource;

  private readonly logger: ILogger;
  private readonly storage: DocumentStorage;
  private readonly fileURI: string;
  private readonly serialize: SerializeDocument;
  private readonly serializeQueue = new TaskQueue();
  private readonly writeQueue = new TaskQueue();
  private readonly recoveredContent?: string = undefined;
  private revision = 0;
  private snapshot: DocumentSnapshot;
  private autoSavedRevision = 0;
  private savedRevision = 0;
  private lifecycle: DocumentLifecycle = DocumentLifecycle.Active;
  private throttleTimeout?: ReturnType<typeof setTimeout> = undefined;
  private saveCycle?: Promise<DocumentSaveResult> = undefined;
  private fileAutoSaveTarget: AutoSaveTarget;

  constructor(
    logger: ILogger,
    storage: DocumentStorage,
    loaded: LoadedDocument,
    serialize: SerializeDocument,
    fileAutoSaveTarget: AutoSaveTarget,
  ) {
    super();

    this.logger = logger;
    this.storage = storage;
    this.fileURI = loaded.fileURI;
    this.kind = loaded.kind;
    this.source = loaded.source;
    this.snapshot = { content: loaded.content, revision: 0 };
    this.serialize = serialize;
    this.fileAutoSaveTarget = fileAutoSaveTarget;

    if (loaded.source === DocumentSource.RecoveredBackup) {
      // NOTE(sedivy): Mark the recovered backup as dirty so the user is prompted to save it on close.
      this.savedRevision = -1;
      this.recoveredContent = loaded.content;
    }
  }

  public get autoSaveTarget(): AutoSaveTarget {
    switch (this.source) {
      case DocumentSource.File: {
        return autoSaveTargetFor(this.kind, this.fileAutoSaveTarget);
      }

      case DocumentSource.RecoveredBackup: {
        // NOTE(sedivy): Recovered changes reach the file only when the user
        // saves them.
        return autoSaveTargetFor(this.kind, AutoSaveTarget.BackupFile);
      }

      default: {
        const missing: never = this.source;
        throw new Error(`Unknown document source: ${missing}`);
      }
    }
  }

  public setFileAutoSaveTarget(target: AutoSaveTarget): void {
    const previous = this.autoSaveTarget;
    this.fileAutoSaveTarget = target;

    if (previous === this.autoSaveTarget) {
      return;
    }

    this.autoSavedRevision = this.savedRevision;
    clearTimeout(this.throttleTimeout);
    this.throttleTimeout = undefined;
    this.notifyStateChanged();
    this.startAutoSaveIfIdle();
  }

  public get content(): string {
    return this.snapshot.content;
  }

  public get displayName(): string {
    return getDocumentDisplayName(getDocumentFileName(this.fileURI), this.kind);
  }

  public get changeState(): DocumentChangeState {
    // NOTE(sedivy): Editor has newer changes.
    if (this.revision !== this.snapshot.revision) {
      return DocumentChangeState.Unserialized;
    }

    // NOTE(sedivy): Desktop has serialized content that hasn't reached the disk yet.
    if (this.revision !== this.savedRevision) {
      return DocumentChangeState.Serialized;
    }

    // NOTE(sedivy): The disk has the latest content.
    return DocumentChangeState.Saved;
  }

  public get isDirty(): boolean {
    return this.changeState !== DocumentChangeState.Saved;
  }

  public updateSnapshot(content: string): boolean {
    if (this.lifecycle === DocumentLifecycle.Closed || this.isDirty) {
      return false;
    }

    this.snapshot = { content, revision: this.revision };
    return true;
  }

  /**
   * Takes `content` as the saved document and forgets unsaved changes, which
   * can't be saved anymore: another window now edits the cloud document.
   */
  public discardChanges(content: string): void {
    const wasDirty = this.isDirty;

    clearTimeout(this.throttleTimeout);
    this.throttleTimeout = undefined;

    this.snapshot = { content, revision: this.revision };
    this.autoSavedRevision = this.revision;
    this.savedRevision = this.revision;

    if (wasDirty) {
      this.notifyStateChanged();
    }
  }

  public markChanged(): void {
    const wasDirty = this.isDirty;

    this.revision++;

    if (!wasDirty) {
      this.notifyStateChanged();
    }

    this.startAutoSaveIfIdle();
  }

  public async flush(): Promise<DocumentSaveResult> {
    clearTimeout(this.throttleTimeout);
    this.throttleTimeout = undefined;

    if (!this.isDirty) {
      return DocumentSaveResult.NothingToSave;
    }

    switch (this.lifecycle) {
      case DocumentLifecycle.Active: {
        return this.runSaveCycle();
      }

      case DocumentLifecycle.Suspended: {
        return this.writeLastSnapshot();
      }

      case DocumentLifecycle.Closed: {
        return DocumentSaveResult.NothingToSave;
      }

      default: {
        const missing: never = this.lifecycle;
        this.logger.warn(`Unhandled document lifecycle: ${missing}`);
        return DocumentSaveResult.WriteFailed;
      }
    }
  }

  public async writesSettled(): Promise<void> {
    while (this.saveCycle != null) {
      await this.saveCycle;
    }

    await this.writeQueue.waitUntilIdle();
  }

  public async writeLastSnapshot(): Promise<DocumentSaveResult> {
    if (this.lifecycle === DocumentLifecycle.Closed) {
      return DocumentSaveResult.NothingToSave;
    }

    return this.writeQueue.add(0, async () => {
      if (!this.isDirty) {
        return DocumentSaveResult.NothingToSave;
      }

      const target = this.autoSaveTarget;
      const serialized = this.snapshot;

      switch (target) {
        case AutoSaveTarget.DocumentFile: {
          const failure = await this.storage.write(
            this.fileURI,
            serialized.content,
          );

          if (failure !== DocumentSaveResult.Saved) {
            this.logger.warn(`Failed to auto-save ${this.fileURI}`, failure);
            return failure;
          }

          this.autoSavedRevision = serialized.revision;
          this.markSaved(serialized.revision, DocumentSource.File);
          await this.storage.deleteBackup();

          return DocumentSaveResult.Saved;
        }

        case AutoSaveTarget.BackupFile: {
          const result = await this.storage.writeBackup(serialized.content);

          // NOTE(sedivy): The file the user owns is still behind, so this
          // document stays dirty even when the backup lands. A switch to the
          // file during the write still needs its own save.
          if (
            result === DocumentSaveResult.Saved &&
            this.autoSaveTarget === target
          ) {
            this.autoSavedRevision = serialized.revision;
          }

          return result;
        }

        case AutoSaveTarget.None: {
          return DocumentSaveResult.NotPermitted;
        }

        default: {
          const missing: never = target;
          this.logger.warn(`Unhandled auto-save target: ${missing}`);
          return DocumentSaveResult.NotPermitted;
        }
      }
    });
  }

  public async saveTo(fileURI: string): Promise<DocumentSaveResult> {
    if (this.lifecycle === DocumentLifecycle.Closed) {
      return DocumentSaveResult.NothingToSave;
    }

    let snapshot: DocumentSnapshot;
    try {
      snapshot = await this.takeSnapshot({
        fileURI,
        userInitiated: true,
        newFileToken: false,
      });
    } catch (e) {
      this.logger.warn("Failed to serialize the document for a save", e);
      return DocumentSaveResult.DocumentUnreadable;
    }

    this.snapshot = snapshot;

    return this.writeQueue.add(0, async () => {
      const failure = await this.storage.write(fileURI, snapshot.content);

      if (failure !== DocumentSaveResult.Saved) {
        this.logger.warn(`Failed to save ${fileURI}`, failure);
        return failure;
      }

      this.markSaved(snapshot.revision, DocumentSource.File);

      // NOTE(sedivy): The main file has everything saved so we don't
      // need to trigger an auto-save for this revision.
      this.autoSavedRevision = snapshot.revision;

      await this.storage.deleteBackup();

      return DocumentSaveResult.Saved;
    });
  }

  public async writeBackupSnapshot(): Promise<DocumentSaveResult> {
    if (this.lifecycle === DocumentLifecycle.Closed) {
      return DocumentSaveResult.NothingToSave;
    }

    return this.writeQueue.add(0, async () => {
      if (!this.isDirty) {
        return DocumentSaveResult.NothingToSave;
      }

      const target = this.autoSaveTarget;
      const serialized = this.snapshot;

      switch (target) {
        case AutoSaveTarget.DocumentFile:
        case AutoSaveTarget.BackupFile: {
          const result = await this.storage.writeBackup(serialized.content);

          // NOTE(sedivy): The next attempt waits for a new edit once the
          // backup holds this revision.
          if (
            result === DocumentSaveResult.Saved &&
            this.autoSaveTarget === target
          ) {
            this.autoSavedRevision = serialized.revision;
          }

          return result;
        }

        case AutoSaveTarget.None: {
          return DocumentSaveResult.NotPermitted;
        }

        default: {
          const missing: never = target;
          this.logger.warn(`Unhandled auto-save target: ${missing}`);
          return DocumentSaveResult.NotPermitted;
        }
      }
    });
  }

  public async writeLastSnapshotOrBackup(): Promise<DocumentSaveResult> {
    const result = await this.writeLastSnapshot();

    switch (result) {
      case DocumentSaveResult.Saved:
      case DocumentSaveResult.NothingToSave: {
        return result;
      }

      default: {
        return this.writeBackupSnapshot();
      }
    }
  }

  public suspendSerialization(): void {
    if (this.lifecycle === DocumentLifecycle.Active) {
      this.lifecycle = DocumentLifecycle.Suspended;

      clearTimeout(this.throttleTimeout);
      this.throttleTimeout = undefined;
    }
  }

  public resumeSerialization(): void {
    if (this.lifecycle === DocumentLifecycle.Suspended) {
      this.lifecycle = DocumentLifecycle.Active;
      this.startAutoSaveIfIdle();
    }
  }

  public async close(): Promise<void> {
    this.lifecycle = DocumentLifecycle.Closed;

    clearTimeout(this.throttleTimeout);
    this.throttleTimeout = undefined;
    this.removeAllListeners();

    await this.writeQueue.waitUntilIdle();
  }

  public async closeDiscardingChanges(backup: BackupOnClose): Promise<void> {
    await this.close();

    switch (backup) {
      case BackupOnClose.KeepBackup: {
        if (
          this.source === DocumentSource.RecoveredBackup &&
          this.recoveredContent != null
        ) {
          await this.storage.writeBackup(this.recoveredContent);
        } else {
          await this.storage.deleteBackup();
        }
        break;
      }

      case BackupOnClose.DiscardBackup: {
        await this.storage.deleteBackup();
        break;
      }

      default: {
        const missing: never = backup;
        this.logger.warn(`Unhandled backup disposition: ${missing}`);
        break;
      }
    }
  }

  private startAutoSaveIfIdle(): void {
    if (
      this.lifecycle !== DocumentLifecycle.Active ||
      this.revision === this.autoSavedRevision ||
      !this.isDirty ||
      this.autoSaveTarget === AutoSaveTarget.None ||
      this.throttleTimeout != null ||
      this.saveCycle != null
    ) {
      return;
    }

    this.throttleTimeout = setTimeout(() => {
      this.throttleTimeout = undefined;
      this.startAutoSaveIfIdle();
    }, AUTO_SAVE_THROTTLE_MS);

    void this.runSaveCycle()
      .then((result) => {
        switch (result) {
          case DocumentSaveResult.Saved:
          case DocumentSaveResult.NothingToSave: {
            break;
          }

          default: {
            try {
              this.emit("auto-save-failed", result);
            } catch (e) {
              this.logger.error("The auto-save failure listener failed", e);
              this.emit("error", e);
            }
            break;
          }
        }
      })
      .catch((e) => {
        this.logger.error("The background auto-save failed", e);
        this.emit("error", e);
      });
  }

  private async runSaveCycle(): Promise<DocumentSaveResult> {
    const running = this.saveCycle;
    if (running != null) {
      const result = await running;

      if (this.changeState === DocumentChangeState.Unserialized) {
        return this.runSaveCycle();
      }

      return result;
    }

    const pending = this.serializeAndWrite().finally(() => {
      if (this.saveCycle === pending) {
        this.saveCycle = undefined;
        this.startAutoSaveIfIdle();
      }
    });

    this.saveCycle = pending;

    return pending;
  }

  private async serializeAndWrite(): Promise<DocumentSaveResult> {
    if (this.lifecycle !== DocumentLifecycle.Active) {
      return DocumentSaveResult.NothingToSave;
    }

    let snapshot: DocumentSnapshot | undefined;
    try {
      snapshot = await this.takeSnapshot({
        fileURI: this.fileURI,
        userInitiated: false,
        newFileToken: false,
      });
      this.snapshot = snapshot;
    } catch (e) {
      this.logger.warn("Failed to serialize the document for an auto-save", e);
    }

    const writeResult = await this.writeLastSnapshot();

    switch (writeResult) {
      case DocumentSaveResult.Saved:
      case DocumentSaveResult.NothingToSave: {
        break;
      }

      default: {
        // NOTE(sedivy): The backup holds the edits the save couldn't take, so a
        // crash before the next save loses nothing.
        const backupResult = await this.writeBackupSnapshot();
        if (backupResult !== DocumentSaveResult.Saved) {
          this.logger.warn(
            `Failed to back up ${this.fileURI} after a failed auto-save`,
            backupResult,
          );
        }
        break;
      }
    }

    if (snapshot != null) {
      return writeResult;
    }

    if (this.lifecycle !== DocumentLifecycle.Active) {
      // NOTE(sedivy): The editor went away while it was serializing, so the
      // stale write is the best this document can do. The crash and the reload
      // paths already tell the user where their content ended up.
      return writeResult;
    }

    // NOTE(sedivy): Stale content is still worth putting on the disk, but the
    // newest edits are not in it, so a write that landed isn't a success.
    switch (writeResult) {
      case DocumentSaveResult.Saved:
      case DocumentSaveResult.NothingToSave: {
        return DocumentSaveResult.DocumentUnreadable;
      }

      default: {
        // NOTE(sedivy): The write recorded why the disk rejected it, which is
        // a more useful cause to show than the failed serialization.
        return writeResult;
      }
    }
  }

  private takeSnapshot(request: SerializeRequest): Promise<DocumentSnapshot> {
    return this.serializeQueue.add(0, async () => {
      const revision = this.revision;
      const serialized = await this.serialize(request);

      return { content: serialized.content, revision };
    });
  }

  private markSaved(revision: number, source: DocumentSource): void {
    const wasDirty = this.isDirty;
    const previousSource = this.source;

    this.savedRevision = revision;
    this.source = source;

    // NOTE(sedivy): A save that lands while the editor already has newer edits
    // leaves the document dirty, so the source is the only part that moved.
    if (wasDirty !== this.isDirty || previousSource !== source) {
      this.notifyStateChanged();
    }
  }

  private notifyStateChanged(): void {
    try {
      this.emit("state-changed");
    } catch (e) {
      this.logger.error("The document state listener failed", e);
      this.emit("error", e);
    }
  }
}
