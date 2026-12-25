import EventEmitter from "eventemitter3";
import type {
  CloudDocumentBlobInfo,
  CloudDocumentChange,
  CloudDocumentChanges,
  CloudDocumentCommitRequest,
  CloudDocumentCommitResponse,
  CloudDocumentCreateRequest,
  CloudDocumentDetails,
  CloudDocumentEditLockRequest,
  CloudDocumentEditLockStatus,
  CloudDocumentFileUrl,
  CloudDocumentImportRequest,
  CloudDocumentImportResponse,
  CloudDocumentInfo,
  CloudDocumentList,
  CloudDocumentListRequest,
  CloudDocumentMissingBlobs,
  CloudDocumentPreviewRequest,
  CloudDocumentRenameRequest,
  CloudDocumentRenameResponse,
  CloudDocumentSync,
  CloudDocumentSyncRequest,
  CloudDocumentUploadsResponse,
  RemoveCloudDocumentRecentsRequest,
} from "./cloud-document-types.js";
import { CLOUD_DOCUMENT_ROOT_PATH } from "./cloud-document-uri.js";
import { fileTypeForExtension } from "./file-type.js";
import { SHARE_PEN_ZSTD_CONTENT_TYPE } from "./share-pen-bytes.js";
import { TaskQueue } from "./task-queue.js";

const API_TIMEOUT_MS = 30_000;
/**
 * A sync is the edit lock holder's heartbeat: one that hangs gives up in
 * time for the watcher to try again before the server frees the lock.
 */
const SYNC_TIMEOUT_MS = 10_000;
const TRANSFER_TIMEOUT_MS = 5 * 60_000;
const UPLOAD_CONCURRENCY = 4;

const TEXT_CONTENT_TYPES: Record<string, string> = {
  glsl: "text/plain",
  frag: "text/plain",
  js: "text/javascript",
  mjs: "text/javascript",
  json: "application/json",
  svg: "image/svg+xml",
  txt: "text/plain",
};

type Fetch = typeof fetch;

export type CloudDocumentClientOptions = {
  origin: string;
  shareId: string;
  getAuthToken: () => string | undefined;
  compressPen: (bytes: Uint8Array) => Promise<Uint8Array>;
  decompressPen: (bytes: Uint8Array) => Promise<Uint8Array>;
  fetch?: Fetch;
  /**
   * Credentials for API requests. A browser on another origin sends
   * `include`, so a share-viewer identity cookie can authorize a viewer.
   */
  credentials?: RequestCredentials;
  /**
   * Names this window for the edit lock. Commits carry it, and the server
   * refuses them while another window holds the lock.
   */
  editSessionId?: string;
};

export type CloudDocumentSyncResult = {
  /**
   * Paths written elsewhere, now part of `head`. Left out when nothing
   * changed, and while a commit runs: the next sync brings them.
   */
  changes?: CloudDocumentChanges;
  /**
   * Who edits, for a client naming its window. Left out when a claim or a
   * release changed this window's token while the request was out.
   */
  lock?: CloudDocumentEditLockStatus;
};

type CloudDocumentClientEvents = {
  /**
   * A commit was refused: this window doesn't hold the edit lock under its
   * token anymore, or the head moved under it.
   */
  "edit-locked": () => void;
  /**
   * Paths someone else changed, found while catching up before a commit and
   * not overwritten by it. The next sync won't report them.
   */
  "remote-changes": (paths: string[]) => void;
  deleted: () => void;
};

export class CloudDocumentHttpError extends Error {
  readonly status: number;
  readonly body: unknown;

  constructor(status: number, message: string, body?: unknown) {
    super(message);
    this.name = "CloudDocumentHttpError";
    this.status = status;
    this.body = body;
  }
}

type StagedEntry = { bytes: Uint8Array | null };

type PreparedChange = {
  change: CloudDocumentChange;
  logicalHash: string | null;
  blob?: { bytes: Uint8Array; info: CloudDocumentBlobInfo };
  staged?: StagedEntry;
};

export async function createCloudDocument(options: {
  origin: string;
  getAuthToken: () => string | undefined;
  request?: CloudDocumentCreateRequest;
  fetch?: Fetch;
}): Promise<CloudDocumentInfo> {
  const doFetch = options.fetch ?? globalThis.fetch.bind(globalThis);
  const response = await doFetch(
    `${trimOrigin(options.origin)}/api/cloud-docs`,
    {
      method: "POST",
      headers: jsonHeaders(options.getAuthToken()),
      body: JSON.stringify(options.request ?? {}),
      signal: AbortSignal.timeout(API_TIMEOUT_MS),
    },
  );

  if (!response.ok) {
    const error = await httpError(response, "create the cloud document");
    throw error;
  }

  return (await response.json()) as CloudDocumentInfo;
}

export async function listCloudDocuments(options: {
  origin: string;
  getAuthToken: () => string | undefined;
  request: CloudDocumentListRequest;
  fetch?: Fetch;
}): Promise<CloudDocumentList> {
  const doFetch = options.fetch ?? globalThis.fetch.bind(globalThis);
  const query = new URLSearchParams({ scope: options.request.scope });

  if (options.request.workspaceId) {
    query.set("workspaceId", options.request.workspaceId);
  }

  const response = await doFetch(
    `${trimOrigin(options.origin)}/api/cloud-docs?${query}`,
    {
      headers: jsonHeaders(options.getAuthToken()),
      signal: AbortSignal.timeout(API_TIMEOUT_MS),
    },
  );

  if (!response.ok) {
    const error = await httpError(response, "list cloud documents");
    throw error;
  }

  return (await response.json()) as CloudDocumentList;
}

export async function removeCloudDocumentRecents(options: {
  origin: string;
  getAuthToken: () => string | undefined;
  request: RemoveCloudDocumentRecentsRequest;
  fetch?: Fetch;
}): Promise<void> {
  const doFetch = options.fetch ?? globalThis.fetch.bind(globalThis);
  const response = await doFetch(
    `${trimOrigin(options.origin)}/api/cloud-docs/recents`,
    {
      method: "DELETE",
      headers: jsonHeaders(options.getAuthToken()),
      body: JSON.stringify(options.request),
      signal: AbortSignal.timeout(API_TIMEOUT_MS),
    },
  );

  if (!response.ok) {
    const error = await httpError(response, "remove recent cloud documents");
    throw error;
  }
}

export async function renameCloudDocument(options: {
  origin: string;
  shareId: string;
  getAuthToken: () => string | undefined;
  request: CloudDocumentRenameRequest;
  fetch?: Fetch;
}): Promise<CloudDocumentRenameResponse> {
  const doFetch = options.fetch ?? globalThis.fetch.bind(globalThis);
  const response = await doFetch(
    `${trimOrigin(options.origin)}/api/cloud-docs/${options.shareId}`,
    {
      method: "PATCH",
      headers: jsonHeaders(options.getAuthToken()),
      body: JSON.stringify(options.request),
      signal: AbortSignal.timeout(API_TIMEOUT_MS),
    },
  );

  if (!response.ok) {
    const error = await httpError(response, "rename the cloud document");
    throw error;
  }

  return (await response.json()) as CloudDocumentRenameResponse;
}

export async function deleteCloudDocument(options: {
  origin: string;
  shareId: string;
  getAuthToken: () => string | undefined;
  fetch?: Fetch;
}): Promise<void> {
  const doFetch = options.fetch ?? globalThis.fetch.bind(globalThis);
  const response = await doFetch(
    `${trimOrigin(options.origin)}/api/cloud-docs/${options.shareId}`,
    {
      method: "DELETE",
      headers: jsonHeaders(options.getAuthToken()),
      signal: AbortSignal.timeout(API_TIMEOUT_MS),
    },
  );

  if (!response.ok) {
    const error = await httpError(response, "delete the cloud document");
    throw error;
  }
}

/**
 * Reads and writes one cloud document. Asset changes are staged in memory
 * and go up with the next commit. Commits run one at a time.
 */
export class CloudDocumentClient extends EventEmitter<CloudDocumentClientEvents> {
  readonly shareId: string;
  readonly editSessionId?: string;
  private editToken?: number = undefined;

  private readonly origin: string;
  private readonly getAuthToken: () => string | undefined;
  private readonly compressPen: (bytes: Uint8Array) => Promise<Uint8Array>;
  private readonly decompressPen: (bytes: Uint8Array) => Promise<Uint8Array>;
  private readonly doFetch: Fetch;
  private readonly credentials?: RequestCredentials;
  private readonly commitQueue = new TaskQueue();
  private readonly staged = new Map<string, StagedEntry>();
  /** sha256 of each path's bytes (uncompressed for `.pen`) as last read or committed. */
  private readonly knownHashes = new Map<string, string>();
  private commitsInFlight = 0;
  private headVersion = 0;
  private openedReport?: {
    token: string | undefined;
    onSettled?: () => void;
    inFlight?: Promise<void>;
  };

  constructor(options: CloudDocumentClientOptions) {
    super();
    this.origin = trimOrigin(options.origin);
    this.shareId = options.shareId;
    this.getAuthToken = options.getAuthToken;
    this.compressPen = options.compressPen;
    this.decompressPen = options.decompressPen;
    this.doFetch = options.fetch ?? globalThis.fetch.bind(globalThis);
    this.credentials = options.credentials;
    this.editSessionId = options.editSessionId;
  }

  get head(): number {
    return this.headVersion;
  }

  get isCommitting(): boolean {
    return this.commitsInFlight > 0;
  }

  async load(): Promise<CloudDocumentDetails> {
    const response = await this.request(`/api/cloud-docs/${this.shareId}`);

    if (!response.ok) {
      const error = await httpError(response, "load the cloud document");
      throw error;
    }

    const details = (await response.json()) as CloudDocumentDetails;
    this.headVersion = details.version;

    return details;
  }

  reportOpened(onSettled?: () => void): Promise<void> {
    this.openedReport ??= { token: this.getAuthToken(), onSettled };
    return this.sendOpenedReport();
  }

  private async sendOpenedReport(): Promise<void> {
    const report = this.openedReport;
    if (!report || report.token !== this.getAuthToken()) {
      this.openedReport = undefined;
      report?.onSettled?.();
      return;
    }

    report.inFlight ??= this.request("/api/cloud-docs/recents", {
      method: "POST",
      body: JSON.stringify({ shareId: this.shareId }),
    })
      .then(async (response) => {
        if (response.status < 500 && this.openedReport === report) {
          this.openedReport = undefined;
          report.onSettled?.();
        }
        if (!response.ok) {
          const error = await httpError(
            response,
            "record the recent cloud document",
          );
          throw error;
        }
      })
      .finally(() => {
        report.inFlight = undefined;
      });

    return report.inFlight;
  }

  async read(path: string): Promise<Uint8Array | undefined> {
    const staged = this.staged.get(path);

    if (staged) {
      return staged.bytes ? staged.bytes.slice() : undefined;
    }

    const url = await this.signedUrl(path);

    if (!url) {
      return undefined;
    }

    const response = await this.doFetch(url, {
      signal: AbortSignal.timeout(TRANSFER_TIMEOUT_MS),
    });

    if (!response.ok) {
      const error = await httpError(response, `download ${path}`);
      throw error;
    }

    let bytes = new Uint8Array(await response.arrayBuffer());

    if (isPenPath(path) && isZstd(bytes)) {
      bytes = new Uint8Array(await this.decompressPen(bytes));
    }

    if (!this.staged.has(path)) {
      this.knownHashes.set(path, await sha256Hex(bytes));
    }

    return bytes;
  }

  async has(path: string): Promise<boolean> {
    const staged = this.staged.get(path);

    if (staged) {
      return staged.bytes !== null;
    }

    return (await this.signedUrl(path)) !== undefined;
  }

  /** Holds an asset change until the next commit. `null` deletes the path. */
  stage(path: string, bytes: Uint8Array | null): void {
    // NOTE: The document itself goes up with `commit`; staged as well, the
    // commit would name it twice and be refused every time.
    if (path === CLOUD_DOCUMENT_ROOT_PATH) {
      throw new Error(`${path} is saved with the document, not staged`);
    }

    this.staged.set(path, { bytes: bytes ? bytes.slice() : null });
  }

  isStaged(path: string): boolean {
    return this.staged.has(path);
  }

  /**
   * Uploads what changed since the last commit and writes a new version.
   * Returns the head afterwards. Only the window holding the edit lock
   * commits; a refusal emits `edit-locked`.
   */
  commit(penContent?: string): Promise<number> {
    this.commitsInFlight++;

    return this.commitQueue
      .add(0, () => this.commitNow(penContent))
      .finally(() => {
        this.commitsInFlight--;
      });
  }

  /**
   * Stores `bytes` as the preview image of the head version. Runs after the
   * commits already queued, so it pictures what they wrote. Does nothing
   * before the first commit.
   */
  setPreview(bytes: Uint8Array, contentType = "image/png"): Promise<void> {
    return this.commitQueue.add(0, () =>
      this.uploadPreview(bytes.slice(), contentType),
    );
  }

  /**
   * Uploads files of an import without writing a version, and answers what
   * `finishImport` names them by. The document goes up compressed, as a
   * commit sends it.
   */
  async uploadImportFiles(
    files: { path: string; bytes: Uint8Array }[],
  ): Promise<CloudDocumentImportRequest["files"]> {
    const blobs = await Promise.all(
      files.map(async ({ path, bytes }) => {
        const isRoot = path === CLOUD_DOCUMENT_ROOT_PATH;
        const body = isRoot
          ? new Uint8Array(await this.compressPen(bytes))
          : bytes;

        return {
          path,
          bytes: body,
          info: {
            sha256: await sha256Hex(body),
            size: body.byteLength,
            contentType: isRoot
              ? SHARE_PEN_ZSTD_CONTENT_TYPE
              : contentTypeForPath(path),
          },
        };
      }),
    );

    await this.uploadBlobList(blobs);

    return blobs.map(({ path, info }) => ({ path, sha256: info.sha256 }));
  }

  /**
   * Finishes an import: the server writes the uploaded files as version 1
   * and shows the document. Asked again after a lost answer, it answers the
   * document's head.
   */
  async finishImport(
    files: CloudDocumentImportRequest["files"],
  ): Promise<number> {
    const response = await this.request(
      `/api/cloud-docs/${this.shareId}/import`,
      {
        method: "POST",
        body: JSON.stringify({ files } satisfies CloudDocumentImportRequest),
      },
    );

    if (!response.ok) {
      const error = await httpError(response, "finish the cloud document");
      throw error;
    }

    const { version } = (await response.json()) as CloudDocumentImportResponse;
    this.headVersion = version;

    return version;
  }

  discardStaged(): void {
    this.staged.clear();
  }

  get holdsEditLock(): boolean {
    return this.editToken !== undefined;
  }

  /**
   * Claims the edit lock for this window under a new token. `takeOver` takes
   * it from a holder who is still editing; only the owner, and the holder in
   * another window, may.
   */
  async claimEditLock(takeOver = false): Promise<CloudDocumentEditLockStatus> {
    const body: CloudDocumentEditLockRequest = {
      sessionId: this.requireEditSessionId(),
      ...(takeOver ? { takeOver } : {}),
    };
    const response = await this.request(
      `/api/cloud-docs/${this.shareId}/lock`,
      { method: "POST", body: JSON.stringify(body) },
    );

    if (!response.ok) {
      const error = await httpError(response, "claim the edit lock");
      throw error;
    }

    const status = (await response.json()) as CloudDocumentEditLockStatus;
    this.editToken = status.held ? status.token : undefined;

    return status;
  }

  /**
   * Gives this window's edit lock up, and its token with it. `keepalive`
   * lets the request finish while a page unloads.
   */
  async releaseEditLock(options: { keepalive?: boolean } = {}): Promise<void> {
    const token = this.editToken;

    if (token === undefined) {
      return;
    }

    this.editToken = undefined;

    const response = await this.request(
      `/api/cloud-docs/${this.shareId}/lock`,
      {
        method: "DELETE",
        body: JSON.stringify({
          sessionId: this.requireEditSessionId(),
          token,
        }),
        ...(options.keepalive ? { keepalive: true } : {}),
      },
    );

    if (!response.ok) {
      const error = await httpError(response, "release the edit lock");
      throw error;
    }
  }

  /**
   * The one request an open window repeats: what changed after `head`,
   * moving `head` along, and, for a client naming its window, who holds the
   * edit lock. Holding it, this is the heartbeat that keeps it; it never
   * claims the lock.
   */
  async sync(): Promise<CloudDocumentSyncResult> {
    const since = this.headVersion;
    const token = this.editToken;
    const { lock, ...changes } = await this.requestSync(since, token);
    if (this.openedReport && !this.openedReport.inFlight) {
      // Recents retries must not delay the edit-lock heartbeat or remote updates.
      void this.sendOpenedReport().catch(() => {});
    }
    const result: CloudDocumentSyncResult = {};

    // NOTE: A claim or a release while the request was out decides the
    // token, not this answer.
    if (lock && this.editToken === token) {
      result.lock = lock;

      if (!lock.held) {
        this.editToken = undefined;
      }
    }

    // NOTE: A commit moves the head itself; changes wait for the next sync.
    if (
      changes.version > since &&
      this.headVersion === since &&
      !this.isCommitting
    ) {
      this.adoptRemoteChanges(changes);
      result.changes = changes;
    }

    return result;
  }

  private async requestSync(
    since: number,
    token: number | undefined,
  ): Promise<CloudDocumentSync> {
    const body: CloudDocumentSyncRequest = {
      since,
      ...(this.editSessionId ? { sessionId: this.editSessionId } : {}),
      ...(token !== undefined ? { token } : {}),
    };
    const response = await this.request(
      `/api/cloud-docs/${this.shareId}/sync`,
      { method: "POST", body: JSON.stringify(body) },
      SYNC_TIMEOUT_MS,
    );

    if (!response.ok) {
      const error = await httpError(response, "check for changes");
      throw error;
    }

    return (await response.json()) as CloudDocumentSync;
  }

  private async commitNow(penContent: string | undefined): Promise<number> {
    const prepared = await this.prepareChanges(penContent);

    if (prepared.length === 0) {
      return this.headVersion;
    }

    let uploadedMissing = false;
    let caughtUp = false;

    for (;;) {
      await this.uploadBlobs(prepared);

      const body: CloudDocumentCommitRequest = {
        baseVersion: this.headVersion,
        changes: prepared.map((p) => p.change),
        ...(this.editSessionId ? { editSessionId: this.editSessionId } : {}),
        ...(this.editToken !== undefined ? { editToken: this.editToken } : {}),
      };

      const response = await this.request(
        `/api/cloud-docs/${this.shareId}/commit`,
        { method: "POST", body: JSON.stringify(body) },
      );

      if (response.ok) {
        const { version } =
          (await response.json()) as CloudDocumentCommitResponse;
        this.headVersion = version;
        this.markCommitted(prepared);
        return version;
      }

      // NOTE: The server checks the token before the base, so a head that
      // moved means this window still holds the lock but missed a version:
      // its own commit whose answer was lost, or the last one before it took
      // the lock. It catches up and writes on top, once; the version it
      // replaces stays in the history.
      if (response.status === 409 && !caughtUp) {
        caughtUp = true;
        await this.catchUp(prepared);
        continue;
      }

      // NOTE: Another window holds the lock (after catching up, only it could
      // have moved the head again). Nothing is written over its work; the
      // host goes back to what the cloud has.
      if (response.status === 423 || response.status === 409) {
        this.emit("edit-locked");
        const error = await httpError(response, "save the cloud document");
        throw error;
      }

      if (response.status === 400 && !uploadedMissing) {
        const error = await httpError(response, "save the cloud document");

        if (
          (error.body as Partial<CloudDocumentMissingBlobs> | undefined)
            ?.code === "MISSING_BLOBS"
        ) {
          uploadedMissing = true;
          continue;
        }

        throw error;
      }

      const error = await httpError(response, "save the cloud document");
      throw error;
    }
  }

  /**
   * Moves the head to the latest version before writing on top of it. Paths
   * changed there that this commit doesn't overwrite are reported, since
   * the next sync starts after them.
   */
  private async catchUp(prepared: PreparedChange[]): Promise<void> {
    const { lock: _lock, ...changes } = await this.requestSync(
      this.headVersion,
      this.editToken,
    );
    this.adoptRemoteChanges(changes);

    const written = new Set(prepared.map((p) => p.change.path));
    const others = changes.paths.filter((path) => !written.has(path));

    if (others.length > 0) {
      this.emit("remote-changes", others);
    }
  }

  private adoptRemoteChanges(changes: CloudDocumentChanges): void {
    this.headVersion = changes.version;

    for (const path of changes.paths) {
      this.knownHashes.delete(path);
    }
  }

  private async prepareChanges(
    penContent: string | undefined,
  ): Promise<PreparedChange[]> {
    const prepared: PreparedChange[] = [];

    if (penContent !== undefined) {
      const bytes = new TextEncoder().encode(penContent);
      const logicalHash = await sha256Hex(bytes);

      if (this.knownHashes.get(CLOUD_DOCUMENT_ROOT_PATH) !== logicalHash) {
        const compressed = new Uint8Array(await this.compressPen(bytes));
        const sha256 = await sha256Hex(compressed);
        prepared.push({
          change: { path: CLOUD_DOCUMENT_ROOT_PATH, sha256 },
          logicalHash,
          blob: {
            bytes: compressed,
            info: {
              sha256,
              size: compressed.byteLength,
              contentType: SHARE_PEN_ZSTD_CONTENT_TYPE,
            },
          },
        });
      }
    }

    for (const [path, entry] of this.staged) {
      if (entry.bytes === null) {
        prepared.push({
          change: { path, sha256: null },
          logicalHash: null,
          staged: entry,
        });
        continue;
      }

      const sha256 = await sha256Hex(entry.bytes);

      if (this.knownHashes.get(path) === sha256) {
        if (this.staged.get(path) === entry) {
          this.staged.delete(path);
        }
        continue;
      }

      prepared.push({
        change: { path, sha256 },
        logicalHash: sha256,
        staged: entry,
        blob: {
          bytes: entry.bytes,
          info: {
            sha256,
            size: entry.bytes.byteLength,
            contentType: contentTypeForPath(path),
          },
        },
      });
    }

    return prepared;
  }

  private async uploadPreview(
    bytes: Uint8Array,
    contentType: string,
  ): Promise<void> {
    const version = this.headVersion;

    if (version === 0) {
      return;
    }

    const blob = {
      bytes,
      info: {
        sha256: await sha256Hex(bytes),
        size: bytes.byteLength,
        contentType,
      },
    };

    for (let attempt = 0; ; attempt++) {
      await this.uploadBlobList([blob]);

      const response = await this.request(
        `/api/cloud-docs/${this.shareId}/preview`,
        {
          method: "POST",
          body: JSON.stringify({
            version,
            sha256: blob.info.sha256,
          } satisfies CloudDocumentPreviewRequest),
        },
      );

      if (response.ok) {
        return;
      }

      const error = await httpError(response, "store the preview");

      // NOTE: The upload can expire before it is confirmed; upload again once.
      if (
        response.status === 400 &&
        attempt === 0 &&
        (error.body as Partial<CloudDocumentMissingBlobs> | undefined)?.code ===
          "MISSING_BLOBS"
      ) {
        continue;
      }

      throw error;
    }
  }

  private uploadBlobs(prepared: PreparedChange[]): Promise<void> {
    const blobs: { bytes: Uint8Array; info: CloudDocumentBlobInfo }[] = [];

    for (const p of prepared) {
      if (p.blob) {
        blobs.push(p.blob);
      }
    }

    return this.uploadBlobList(blobs);
  }

  private async uploadBlobList(
    list: { bytes: Uint8Array; info: CloudDocumentBlobInfo }[],
  ): Promise<void> {
    const blobs = new Map<
      string,
      { bytes: Uint8Array; info: CloudDocumentBlobInfo }
    >();

    for (const blob of list) {
      blobs.set(blob.info.sha256, blob);
    }

    if (blobs.size === 0) {
      return;
    }

    const response = await this.request(
      `/api/cloud-docs/${this.shareId}/uploads`,
      {
        method: "POST",
        body: JSON.stringify({
          files: [...blobs.values()].map((b) => b.info),
        }),
      },
    );

    if (!response.ok) {
      const error = await httpError(response, "prepare the upload");
      throw error;
    }

    const { uploads } = (await response.json()) as CloudDocumentUploadsResponse;
    const queue = new TaskQueue(UPLOAD_CONCURRENCY);

    await Promise.all(
      uploads.map((upload) =>
        queue.add(0, async () => {
          const blob = blobs.get(upload.sha256);

          if (!blob) {
            return;
          }

          const put = await this.doFetch(upload.signedUploadUrl, {
            method: "PUT",
            headers: upload.headers,
            body: blob.bytes as BodyInit,
            signal: AbortSignal.timeout(TRANSFER_TIMEOUT_MS),
          });

          if (!put.ok) {
            const error = await httpError(put, "upload a file");
            throw error;
          }
        }),
      ),
    );
  }

  private markCommitted(prepared: PreparedChange[]): void {
    for (const p of prepared) {
      if (p.logicalHash === null) {
        this.knownHashes.delete(p.change.path);
      } else {
        this.knownHashes.set(p.change.path, p.logicalHash);
      }

      if (p.staged && this.staged.get(p.change.path) === p.staged) {
        this.staged.delete(p.change.path);
      }
    }
  }

  private async signedUrl(path: string): Promise<string | undefined> {
    if (this.headVersion === 0) {
      return undefined;
    }

    const response = await this.request(
      `/d/${this.shareId}/${encodePath(path)}?format=url&v=${this.headVersion}`,
    );

    if (response.status === 404) {
      return undefined;
    }

    if (!response.ok) {
      const error = await httpError(response, `find ${path}`);
      throw error;
    }

    return ((await response.json()) as CloudDocumentFileUrl).url;
  }

  private requireEditSessionId(): string {
    if (!this.editSessionId) {
      throw new Error("This client has no edit session");
    }

    return this.editSessionId;
  }

  private async request(
    path: string,
    init: RequestInit = {},
    timeoutMs = API_TIMEOUT_MS,
  ): Promise<Response> {
    const response = await this.doFetch(`${this.origin}${path}`, {
      ...init,
      headers: jsonHeaders(this.getAuthToken()),
      ...(this.credentials ? { credentials: this.credentials } : {}),
      signal: AbortSignal.timeout(timeoutMs),
    });

    if (response.status === 410) {
      this.emit("deleted");
    }

    return response;
  }
}

function jsonHeaders(token: string | undefined): Record<string, string> {
  const headers: Record<string, string> = {
    "Content-Type": "application/json",
  };

  if (token) {
    headers.Authorization = `Bearer ${token}`;
  }

  return headers;
}

async function httpError(
  response: Response,
  action: string,
): Promise<CloudDocumentHttpError> {
  let body: unknown;
  let detail = "";

  try {
    body = await response.json();
    const message = (body as { message?: unknown } | null)?.message;
    if (typeof message === "string") {
      detail = `: ${message}`;
    }
  } catch {}

  return new CloudDocumentHttpError(
    response.status,
    `Failed to ${action} (HTTP ${response.status})${detail}`,
    body,
  );
}

function trimOrigin(origin: string): string {
  return origin.replace(/\/+$/, "");
}

function encodePath(path: string): string {
  return path.split("/").map(encodeURIComponent).join("/");
}

function isPenPath(path: string): boolean {
  return path.toLowerCase().endsWith(".pen");
}

function isZstd(bytes: Uint8Array): boolean {
  return (
    bytes.length >= 4 &&
    bytes[0] === 0x28 &&
    bytes[1] === 0xb5 &&
    bytes[2] === 0x2f &&
    bytes[3] === 0xfd
  );
}

function contentTypeForPath(path: string): string {
  const dot = path.lastIndexOf(".");
  const extension = dot < 0 ? "" : path.substring(dot + 1).toLowerCase();

  return (
    TEXT_CONTENT_TYPES[extension] ??
    fileTypeForExtension(extension)?.mime ??
    "application/octet-stream"
  );
}

async function sha256Hex(bytes: Uint8Array): Promise<string> {
  const digest = await globalThis.crypto.subtle.digest(
    "SHA-256",
    bytes as BufferSource,
  );

  return Array.from(new Uint8Array(digest), (b) =>
    b.toString(16).padStart(2, "0"),
  ).join("");
}
