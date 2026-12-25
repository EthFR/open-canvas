/**
 * An in-memory cloud document API for tests: the routes the client calls,
 * with the server's version rules, behind a `fetch` function.
 */
export class FakeCloudDocumentServer {
  readonly shareId = "2f1c8a4e-7b6d-4c1a-9e3f-5a8b7c6d5e4f";
  readonly origin = "https://pen.test";
  fileName = "untitled.pen";
  versions: { version: number; files: Map<string, string | null> }[] = [];
  blobs = new Map<string, Uint8Array | undefined>();
  requests: { method: string; url: string; authorization?: string }[] = [];
  /** Hashes whose next PUT is accepted but not stored. */
  dropNextUpload = new Set<string>();
  failNext = new Map<string, number>();
  /** How long a sync takes to answer. */
  syncDelayMs = 0;
  previews = new Map<number, string>();
  lock: { sessionId: string; token: number } | undefined = undefined;
  private lastToken = 0;
  commitBodies: { editSessionId?: string; editToken?: number }[] = [];
  syncBodies: { since: number; sessionId?: string; token?: number }[] = [];

  get head(): number {
    return this.versions[this.versions.length - 1]?.version ?? 0;
  }

  resolve(path: string, version = this.head): string | undefined {
    for (let i = this.versions.length - 1; i >= 0; i--) {
      const v = this.versions[i];
      if (v.version <= version && v.files.has(path)) {
        return v.files.get(path) ?? undefined;
      }
    }
    return undefined;
  }

  writeVersion(files: Record<string, Uint8Array | null>): number {
    const entries = new Map<string, string | null>();
    for (const [path, bytes] of Object.entries(files)) {
      if (bytes === null) {
        entries.set(path, null);
      } else {
        const sha = `blob-${this.blobs.size}-${path}`;
        this.blobs.set(sha, bytes);
        entries.set(path, sha);
      }
    }
    const version = this.head + 1;
    this.versions.push({ version, files: entries });
    return version;
  }

  readonly fetch = async (
    input: Parameters<typeof fetch>[0],
    init: RequestInit = {},
  ): Promise<Response> => {
    const url = new URL(String(input));
    const method = init.method ?? "GET";
    const headers = new Headers(init.headers);
    this.requests.push({
      method,
      url: url.toString(),
      authorization: headers.get("Authorization") ?? undefined,
    });

    if (url.host === "storage.test") {
      return this.storage(method, url, init);
    }

    const parts = url.pathname.split("/").slice(1);

    if (parts[0] === "api" && parts[1] === "cloud-docs") {
      const route = parts[2] === "recents" ? "recents" : (parts[3] ?? "info");
      const status = this.failNext.get(route);
      if (status !== undefined) {
        this.failNext.delete(route);
        return json({ message: "fail" }, status);
      }
      const body = init.body ? JSON.parse(String(init.body)) : undefined;
      if (route === "sync" && this.syncDelayMs > 0) {
        await new Promise((resolve) => setTimeout(resolve, this.syncDelayMs));
      }
      switch (route) {
        case "recents":
          return new Response(null, { status: 204 });
        case "info":
          return json({
            shareId: this.shareId,
            fileName: this.fileName,
            version: this.head,
            isOwner: true,
            capabilities: {
              view: true,
              comment: true,
              download: true,
              edit: true,
              editAuthRequired: false,
            },
          });
        case "uploads":
          return this.uploads(body);
        case "commit":
          return this.commit(body);
        case "import":
          return this.finishImport(body);
        case "preview":
          return this.preview(body);
        case "lock":
          return this.editLock(method, body);
        case "sync":
          return this.sync(body);
      }
    }

    if (parts[0] === "d" && parts[1] === this.shareId) {
      const path = parts.slice(2).map(decodeURIComponent).join("/");
      const v = Number(url.searchParams.get("v") ?? this.head);
      const sha = v >= 1 && v <= this.head ? this.resolve(path, v) : undefined;
      if (!sha) {
        return json({ message: "Not found" }, 404);
      }
      return json({ url: `https://storage.test/get/${sha}` });
    }

    return json({ message: "no route" }, 500);
  };

  private uploads(body: {
    files: { sha256: string; size: number; contentType: string }[];
  }): Response {
    const uploads = [];
    for (const file of body.files) {
      if (this.blobs.get(file.sha256) !== undefined) continue;
      this.blobs.set(file.sha256, undefined);
      uploads.push({
        sha256: file.sha256,
        signedUploadUrl: `https://storage.test/put/${file.sha256}`,
        headers: { "Content-Type": file.contentType },
      });
    }
    return json({ uploads });
  }

  takeLock(sessionId: string): number {
    this.lock = { sessionId, token: ++this.lastToken };
    return this.lock.token;
  }

  private editLock(
    method: string,
    body: { sessionId: string; token?: number; takeOver?: boolean },
  ): Response {
    if (method === "DELETE") {
      const mine =
        this.lock?.sessionId === body.sessionId &&
        this.lock.token === body.token;
      if (mine) this.lock = undefined;
      return json({ released: mine });
    }

    if (
      this.lock === undefined ||
      this.lock.sessionId === body.sessionId ||
      body.takeOver
    ) {
      const token = this.takeLock(body.sessionId);
      return json({
        held: true,
        token,
        version: this.head,
        claimable: true,
        canTakeOver: false,
      });
    }

    return json(this.lockStatus(body.sessionId));
  }

  private lockStatus(sessionId: string, token?: number) {
    if (
      this.lock !== undefined &&
      this.lock.sessionId === sessionId &&
      this.lock.token === token
    ) {
      return { held: true, token, claimable: true, canTakeOver: false };
    }

    if (this.lock === undefined || this.lock.sessionId === sessionId) {
      return { held: false, claimable: true, canTakeOver: false };
    }

    return {
      held: false,
      holder: { name: "Bob", sameUser: false, idle: false },
      claimable: false,
      canTakeOver: true,
    };
  }

  private sync(body: {
    since: number;
    sessionId?: string;
    token?: number;
  }): Response {
    this.syncBodies.push(body);
    const paths = new Set<string>();
    for (const v of this.versions) {
      if (v.version > body.since) {
        for (const path of v.files.keys()) paths.add(path);
      }
    }
    return json({
      version: this.head,
      paths: [...paths].sort(),
      ...(body.sessionId
        ? { lock: this.lockStatus(body.sessionId, body.token) }
        : {}),
    });
  }

  private commit(body: {
    baseVersion: number;
    changes: { path: string; sha256: string | null }[];
    editSessionId?: string;
    editToken?: number;
  }): Response {
    this.commitBodies.push(body);
    if (
      this.lock !== undefined &&
      (body.editSessionId !== this.lock.sessionId ||
        body.editToken !== this.lock.token)
    ) {
      return json({ code: "EDIT_LOCKED" }, 423);
    }
    const missing = body.changes
      .map((c) => c.sha256)
      .filter((sha): sha is string => sha !== null)
      .filter((sha) => this.blobs.get(sha) === undefined);
    if (missing.length > 0) {
      return json({ code: "MISSING_BLOBS", sha256: missing }, 400);
    }
    if (body.baseVersion !== this.head) {
      return json({ code: "STALE_BASE", version: this.head }, 409);
    }
    const version = this.head + 1;
    this.versions.push({
      version,
      files: new Map(body.changes.map((c) => [c.path, c.sha256])),
    });
    return json({ version });
  }

  private finishImport(body: {
    files: { path: string; sha256: string }[];
  }): Response {
    if (this.head > 0) {
      return json({ version: this.head });
    }
    const missing = body.files
      .map((file) => file.sha256)
      .filter((sha) => this.blobs.get(sha) === undefined);
    if (missing.length > 0) {
      return json({ code: "MISSING_BLOBS", sha256: missing }, 400);
    }
    this.versions.push({
      version: 1,
      files: new Map(body.files.map((file) => [file.path, file.sha256])),
    });
    return json({ version: 1 });
  }

  private preview(body: { version: number; sha256: string }): Response {
    if (this.blobs.get(body.sha256) === undefined) {
      return json({ code: "MISSING_BLOBS", sha256: [body.sha256] }, 400);
    }
    if (body.version < 1 || body.version > this.head) {
      return json({ message: "Unknown version" }, 400);
    }
    this.previews.set(body.version, body.sha256);
    return json({ version: body.version });
  }

  private async storage(
    method: string,
    url: URL,
    init: RequestInit,
  ): Promise<Response> {
    const [, action, sha] = url.pathname.split("/");
    if (method === "PUT" && action === "put") {
      if (this.dropNextUpload.delete(sha)) {
        return new Response(null, { status: 200 });
      }
      this.blobs.set(sha, new Uint8Array(init.body as Uint8Array));
      return new Response(null, { status: 200 });
    }
    const bytes = this.blobs.get(sha);
    if (method === "GET" && action === "get" && bytes) {
      return new Response(bytes.slice().buffer, { status: 200 });
    }
    return new Response(null, { status: 404 });
  }
}

function json(body: unknown, status = 200): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });
}

const ZSTD_MAGIC = [0x28, 0xb5, 0x2f, 0xfd];

/** Stands in for zstd: the magic number, then the bytes as they are. */
export async function fakeCompress(bytes: Uint8Array): Promise<Uint8Array> {
  return new Uint8Array([...ZSTD_MAGIC, ...bytes]);
}

export async function fakeDecompress(bytes: Uint8Array): Promise<Uint8Array> {
  return bytes.slice(ZSTD_MAGIC.length);
}

export function utf8(text: string): Uint8Array {
  return new TextEncoder().encode(text);
}

export function text(bytes: Uint8Array | undefined): string | undefined {
  return bytes ? new TextDecoder().decode(bytes) : undefined;
}
