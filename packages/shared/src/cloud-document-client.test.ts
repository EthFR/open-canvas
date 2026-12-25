import { beforeEach, describe, expect, it, vi } from "vitest";
import {
  CloudDocumentClient,
  CloudDocumentHttpError,
  createCloudDocument,
  listCloudDocuments,
} from "./cloud-document-client.js";
import {
  FakeCloudDocumentServer,
  fakeCompress,
  fakeDecompress,
  text,
  utf8,
} from "./cloud-document-fake-server.test-support.js";

let server: FakeCloudDocumentServer;

function client(token = "device-token"): CloudDocumentClient {
  return new CloudDocumentClient({
    origin: `${server.origin}/`,
    shareId: server.shareId,
    getAuthToken: () => token,
    compressPen: fakeCompress,
    decompressPen: fakeDecompress,
    fetch: server.fetch,
  });
}

function changedPaths(version: number): string[] {
  return [
    ...(server.versions.find((v) => v.version === version)?.files.keys() ?? []),
  ];
}

describe("CloudDocumentClient", () => {
  beforeEach(() => {
    server = new FakeCloudDocumentServer();
  });

  it("loads the head and sends the token", async () => {
    server.writeVersion({ "design.pen": utf8("{}") });
    const c = client();

    await expect(c.load()).resolves.toMatchObject({
      shareId: server.shareId,
      fileName: "untitled.pen",
      version: 1,
      isOwner: true,
    });
    expect(c.head).toBe(1);
    expect(server.requests[0].authorization).toBe("Bearer device-token");
  });

  it("reports an explicit open once across subsequent syncs", async () => {
    const c = client();
    await c.load();
    await c.reportOpened();
    await c.sync();

    expect(
      server.requests.filter(
        (r) => r.url === `${server.origin}/api/cloud-docs/recents`,
      ),
    ).toEqual([
      expect.objectContaining({
        method: "POST",
        authorization: "Bearer device-token",
      }),
    ]);
  });

  it("retries a failed open report after the next successful sync", async () => {
    server.failNext.set("recents", 503);
    const c = client();
    const settled = vi.fn();

    await expect(c.reportOpened(settled)).rejects.toMatchObject({
      status: 503,
    });
    server.failNext.set("sync", 500);
    await expect(c.sync()).rejects.toMatchObject({ status: 500 });
    const reports = () =>
      server.requests.filter(
        (r) => r.url === `${server.origin}/api/cloud-docs/recents`,
      );
    expect(reports()).toHaveLength(1);
    expect(settled).not.toHaveBeenCalled();

    await c.sync();
    await c.sync();
    expect(reports()).toHaveLength(2);
    expect(settled).toHaveBeenCalledTimes(1);
  });

  it("drops an open report after an access denial", async () => {
    server.failNext.set("recents", 403);
    const c = client();
    const settled = vi.fn();

    await expect(c.reportOpened(settled)).rejects.toMatchObject({
      status: 403,
    });
    await c.sync();
    expect(settled).toHaveBeenCalledTimes(1);
    expect(
      server.requests.filter(
        (r) => r.url === `${server.origin}/api/cloud-docs/recents`,
      ),
    ).toHaveLength(1);
  });

  it("decompresses a .pen it committed and reads plain ones as they are", async () => {
    const a = client();
    await a.load();
    await a.commit('{"a":1}');

    expect(text(await a.read("design.pen"))).toBe('{"a":1}');

    server.writeVersion({ "design.pen": utf8('{"b":2}') });
    await a.sync();

    expect(text(await a.read("design.pen"))).toBe('{"b":2}');
  });

  it("commits only what changed", async () => {
    const c = client();
    await c.load();

    expect(await c.commit("v1")).toBe(1);
    expect(changedPaths(1)).toEqual(["design.pen"]);

    expect(await c.commit("v1")).toBe(1);
    expect(server.head).toBe(1);

    c.stage("shaders/glow.glsl", utf8("void main() {}"));
    expect(await c.commit("v1")).toBe(2);
    expect(changedPaths(2)).toEqual(["shaders/glow.glsl"]);

    c.stage("shaders/glow.glsl", utf8("void main() {}"));
    expect(await c.commit("v1")).toBe(2);
    expect(c.isStaged("shaders/glow.glsl")).toBe(false);
  });

  it("uploads a blob once and reuses it", async () => {
    const c = client();
    await c.load();
    c.stage("images/a.png", utf8("png"));
    c.stage("images/b.png", utf8("png"));
    await c.commit("doc");

    const puts = server.requests.filter((r) => r.method === "PUT");
    expect(puts).toHaveLength(2);
    expect(server.resolve("images/a.png")).toBe(server.resolve("images/b.png"));
  });

  it("keeps what was staged while an unchanged entry was being hashed", async () => {
    const c = client();
    await c.load();
    c.stage("glow.glsl", utf8("same"));
    await c.commit("doc");

    c.stage("glow.glsl", utf8("same"));
    const digest = crypto.subtle.digest.bind(crypto.subtle);
    const spy = vi
      .spyOn(crypto.subtle, "digest")
      .mockImplementationOnce(async (algorithm, data) => {
        // NOTE: An agent writes the file while its old text is hashed.
        c.stage("glow.glsl", utf8("new"));
        return digest(algorithm, data);
      });
    await c.commit();
    spy.mockRestore();

    expect(c.isStaged("glow.glsl")).toBe(true);
    await c.commit();
    expect(text(await c.read("glow.glsl"))).toBe("new");
  });

  it("refuses to stage the document itself", async () => {
    const c = client();
    await c.load();

    expect(() => c.stage("design.pen", utf8("hello"))).toThrow();
    expect(c.isStaged("design.pen")).toBe(false);
  });

  it("commits a staged delete", async () => {
    const c = client();
    await c.load();
    c.stage("images/a.png", utf8("png"));
    await c.commit("doc");

    c.stage("images/a.png", null);
    await expect(c.read("images/a.png")).resolves.toBeUndefined();
    await expect(c.has("images/a.png")).resolves.toBe(false);
    await c.commit("doc");

    expect(server.resolve("images/a.png")).toBeUndefined();
    await expect(c.has("images/a.png")).resolves.toBe(false);
  });

  it("serves staged bytes before they are committed", async () => {
    const c = client();
    await c.load();
    c.stage("scripts/grid.js", utf8("return [];"));

    expect(text(await c.read("scripts/grid.js"))).toBe("return [];");
    await expect(c.has("scripts/grid.js")).resolves.toBe(true);
    expect(server.requests).toHaveLength(1);
  });

  it("recommits the local .pen after a sync saw someone else's", async () => {
    const a = client();
    await a.load();
    await a.commit("mine");

    server.writeVersion({ "design.pen": utf8("theirs") });
    const { changes } = await a.sync();

    expect(changes).toEqual({ version: 2, paths: ["design.pen"] });
    expect(a.head).toBe(2);
    expect(await a.commit("mine")).toBe(3);
    expect(text(await a.read("design.pen"))).toBe("mine");
  });

  it("uploads again when the server reports missing blobs", async () => {
    const c = client();
    await c.load();
    c.stage("images/a.png", utf8("png"));
    const pngSha = await sha("png");
    server.dropNextUpload.add(pngSha);

    expect(await c.commit("doc")).toBe(1);
    expect(server.resolve("images/a.png")).toBe(pngSha);
  });

  it("keeps an entry staged again while its commit ran", async () => {
    const serverFetch = server.fetch;
    let restaged = false;
    const c: CloudDocumentClient = new CloudDocumentClient({
      origin: server.origin,
      shareId: server.shareId,
      getAuthToken: () => "t",
      compressPen: fakeCompress,
      decompressPen: fakeDecompress,
      fetch: async (input, init) => {
        if (!restaged && String(input).endsWith("/commit")) {
          restaged = true;
          c.stage("shaders/a.glsl", utf8("two"));
        }
        return serverFetch(input, init);
      },
    });
    await c.load();
    c.stage("shaders/a.glsl", utf8("one"));

    await c.commit("doc");

    expect(c.isStaged("shaders/a.glsl")).toBe(true);
    expect(await c.commit("doc")).toBe(2);
    expect(c.isStaged("shaders/a.glsl")).toBe(false);
  });

  it("throws the HTTP status when access is denied", async () => {
    const c = client();
    await c.load();
    server.failNext.set("commit", 404);

    const error = await c.commit("doc").catch((e: unknown) => e);

    expect(error).toBeInstanceOf(CloudDocumentHttpError);
    expect((error as CloudDocumentHttpError).status).toBe(404);
    expect((error as CloudDocumentHttpError).body).toEqual({ message: "fail" });
  });

  it("reports a deleted document on a 410, and only then", async () => {
    const c = client();
    await c.load();
    const onDeleted = vi.fn();
    c.on("deleted", onDeleted);

    server.failNext.set("sync", 404);
    await expect(c.sync()).rejects.toBeInstanceOf(CloudDocumentHttpError);
    expect(onDeleted).not.toHaveBeenCalled();

    server.failNext.set("sync", 410);
    await expect(c.sync()).rejects.toBeInstanceOf(CloudDocumentHttpError);
    expect(onDeleted).toHaveBeenCalledOnce();
  });

  it("syncs nothing when the head has not moved", async () => {
    const c = client();
    await c.load();

    await expect(c.sync()).resolves.toEqual({});
    expect(server.syncBodies).toEqual([{ since: 0 }]);
  });

  it("leaves changes to a running commit, which catches up itself", async () => {
    const c = client();
    await c.load();
    server.writeVersion({ "design.pen": utf8("theirs") });

    const commit = c.commit("mine");
    await expect(c.sync()).resolves.toEqual({});
    await expect(commit).resolves.toBe(2);

    expect(c.head).toBe(2);
    await expect(c.sync()).resolves.toEqual({});
  });
});

describe("an import", () => {
  beforeEach(() => {
    server = new FakeCloudDocumentServer();
  });

  it("uploads the files first and writes them as one version, with no lock", async () => {
    const c = client();

    const files = await c.uploadImportFiles([
      { path: "design.pen", bytes: utf8("{}") },
      { path: "images/photo.png", bytes: utf8("image") },
    ]);
    expect(server.head).toBe(0);
    expect(files.map((file) => file.path)).toEqual([
      "design.pen",
      "images/photo.png",
    ]);

    await expect(c.finishImport(files)).resolves.toBe(1);
    expect(c.head).toBe(1);
    expect(changedPaths(1)).toEqual(["design.pen", "images/photo.png"]);
    expect(server.commitBodies).toEqual([]);
    // The document went up compressed, and reads back as it was.
    expect(text(await c.read("design.pen"))).toBe("{}");
    expect(text(await c.read("images/photo.png"))).toBe("image");

    // Asked again, as after a lost answer.
    await expect(c.finishImport(files)).resolves.toBe(1);
    expect(server.versions).toHaveLength(1);
  });

  it("reports a file pen.dev doesn't have", async () => {
    const c = client();
    const files = await c.uploadImportFiles([
      { path: "design.pen", bytes: utf8("{}") },
    ]);

    await expect(
      c.finishImport([
        ...files,
        { path: "images/a.png", sha256: "f".repeat(64) },
      ]),
    ).rejects.toMatchObject({
      status: 400,
      body: { code: "MISSING_BLOBS" },
    });
    expect(server.head).toBe(0);
  });
});

describe("setPreview", () => {
  it("uploads the image and stores it on the head version", async () => {
    server = new FakeCloudDocumentServer();
    const c = client();
    await c.load();
    await c.commit('{"v":1}');
    const png = utf8("png-bytes");

    await c.setPreview(png);

    const sha = await sha256OfBytes(png);
    expect(server.previews.get(1)).toBe(sha);
    expect(server.blobs.get(sha)).toEqual(png);
  });

  it("waits for queued commits so the preview pictures them", async () => {
    server = new FakeCloudDocumentServer();
    const c = client();
    await c.load();

    const committing = c.commit('{"v":1}');
    const previewing = c.setPreview(utf8("png"));
    await Promise.all([committing, previewing]);

    expect([...server.previews.keys()]).toEqual([1]);
  });

  it("skips a document with no version yet", async () => {
    server = new FakeCloudDocumentServer();
    const c = client();
    await c.load();

    await c.setPreview(utf8("png"));

    expect(server.previews.size).toBe(0);
    expect(server.requests.some((r) => r.url.includes("/preview"))).toBe(false);
  });

  it("uploads again once when the first upload went missing", async () => {
    server = new FakeCloudDocumentServer();
    const c = client();
    await c.load();
    await c.commit('{"v":1}');
    const png = utf8("png");
    const sha = await sha256OfBytes(png);
    server.dropNextUpload.add(sha);

    await c.setPreview(png);

    expect(server.previews.get(1)).toBe(sha);
  });
});

describe("createCloudDocument", () => {
  it("posts the name with the token", async () => {
    const fetchMock = vi.fn(
      async (_url: RequestInfo | URL, _init?: RequestInit) =>
        new Response(
          JSON.stringify({ shareId: "id", fileName: "Plan.pen", version: 0 }),
          { status: 200 },
        ),
    );

    const info = await createCloudDocument({
      origin: "https://pen.test",
      getAuthToken: () => "t",
      request: { name: "Plan" },
      fetch: fetchMock as unknown as typeof fetch,
    });

    expect(info.fileName).toBe("Plan.pen");
    const [url, init] = fetchMock.mock.calls[0];
    expect(String(url)).toBe("https://pen.test/api/cloud-docs");
    expect(init?.body).toBe(JSON.stringify({ name: "Plan" }));
    expect(new Headers(init?.headers).get("Authorization")).toBe("Bearer t");
  });
});

describe("listCloudDocuments", () => {
  it("sends the scope and workspace", async () => {
    const fetchMock = vi.fn(
      async (_url: RequestInfo | URL, _init?: RequestInit) =>
        new Response(JSON.stringify({ workspaceId: "ws", items: [] }), {
          status: 200,
        }),
    );

    const list = await listCloudDocuments({
      origin: "https://pen.test/",
      getAuthToken: () => "t",
      request: { scope: "workspace", workspaceId: "ws" },
      fetch: fetchMock as unknown as typeof fetch,
    });

    expect(list).toEqual({ workspaceId: "ws", items: [] });
    const [url, init] = fetchMock.mock.calls[0];
    expect(String(url)).toBe(
      "https://pen.test/api/cloud-docs?scope=workspace&workspaceId=ws",
    );
    expect(new Headers(init?.headers).get("Authorization")).toBe("Bearer t");
  });

  it("throws the status of a failed list", async () => {
    const fetchMock = vi.fn(
      async () =>
        new Response(JSON.stringify({ message: "no" }), { status: 404 }),
    );

    await expect(
      listCloudDocuments({
        origin: "https://pen.test",
        getAuthToken: () => "t",
        request: { scope: "shared" },
        fetch: fetchMock as unknown as typeof fetch,
      }),
    ).rejects.toMatchObject({ status: 404 });
  });
});

describe("edit lock", () => {
  const SESSION = "mine-0123456789abcdef";

  function lockingClient(): CloudDocumentClient {
    return new CloudDocumentClient({
      origin: server.origin,
      shareId: server.shareId,
      getAuthToken: () => "t",
      compressPen: fakeCompress,
      decompressPen: fakeDecompress,
      fetch: server.fetch,
      editSessionId: SESSION,
    });
  }

  beforeEach(() => {
    server = new FakeCloudDocumentServer();
  });

  it("commits under the token it claimed", async () => {
    const c = lockingClient();
    await c.load();

    await expect(c.claimEditLock()).resolves.toMatchObject({
      held: true,
      token: 1,
    });
    expect(c.holdsEditLock).toBe(true);
    await c.commit("mine");

    expect(server.commitBodies[server.commitBodies.length - 1]).toMatchObject({
      editSessionId: SESSION,
      editToken: 1,
    });
  });

  it("sends its token with each sync, which keeps the lock", async () => {
    const c = lockingClient();
    await c.load();
    await c.claimEditLock();

    await expect(c.sync()).resolves.toEqual({
      lock: { held: true, token: 1, claimable: true, canTakeOver: false },
    });
    expect(server.syncBodies).toEqual([
      { since: 0, sessionId: SESSION, token: 1 },
    ]);
  });

  it("catches up with a version it missed and writes on top, keeping the lock", async () => {
    const c = lockingClient();
    await c.load();
    await c.claimEditLock();
    const locked = vi.fn();
    const remote = vi.fn();
    c.on("edit-locked", locked);
    c.on("remote-changes", remote);

    // NOTE: Its own save whose answer was lost, or the last one before it
    // took the lock.
    server.writeVersion({
      "design.pen": utf8("theirs"),
      "glow.glsl": utf8("glsl"),
    });

    await expect(c.commit("mine")).resolves.toBe(2);
    expect(locked).not.toHaveBeenCalled();
    expect(c.holdsEditLock).toBe(true);
    expect(text(await c.read("design.pen"))).toBe("mine");
    expect(remote).toHaveBeenCalledWith(["glow.glsl"]);
    expect(text(await c.read("glow.glsl"))).toBe("glsl");
  });

  it("loses the lock for good once someone takes it", async () => {
    const c = lockingClient();
    await c.load();
    await c.claimEditLock();
    const locked = vi.fn();
    c.on("edit-locked", locked);

    server.takeLock("theirs-0123456789abcdef");

    await expect(c.commit("mine")).rejects.toMatchObject({ status: 423 });
    expect(locked).toHaveBeenCalled();
    await expect(c.sync()).resolves.toMatchObject({
      lock: { held: false, holder: { name: "Bob" } },
    });
    expect(c.holdsEditLock).toBe(false);

    // NOTE: The lock comes free again, but a sync never takes it.
    server.lock = undefined;
    await expect(c.sync()).resolves.toMatchObject({
      lock: { held: false, claimable: true },
    });
    expect(server.lock).toBeUndefined();
  });

  it("doesn't count an older claim by this window as held", async () => {
    const c = lockingClient();
    await c.load();
    await c.claimEditLock();
    server.takeLock(SESSION);

    await expect(c.sync()).resolves.toMatchObject({
      lock: { held: false, claimable: true },
    });
    expect(c.holdsEditLock).toBe(false);
  });

  it("ignores what a sync says about the lock when a claim landed meanwhile", async () => {
    const serverFetch = server.fetch;
    let claimDuringSync = true;
    const c: CloudDocumentClient = new CloudDocumentClient({
      origin: server.origin,
      shareId: server.shareId,
      getAuthToken: () => "t",
      compressPen: fakeCompress,
      decompressPen: fakeDecompress,
      editSessionId: SESSION,
      fetch: async (input, init) => {
        const response = await serverFetch(input, init);
        if (claimDuringSync && String(input).endsWith("/sync")) {
          claimDuringSync = false;
          await c.claimEditLock();
        }
        return response;
      },
    });
    await c.load();

    await expect(c.sync()).resolves.toEqual({});
    expect(c.holdsEditLock).toBe(true);
  });

  it("releases under its token", async () => {
    const c = lockingClient();
    await c.load();
    await c.claimEditLock();

    await c.releaseEditLock();

    expect(server.lock).toBeUndefined();
    expect(c.holdsEditLock).toBe(false);
  });
});

async function sha256OfBytes(bytes: Uint8Array): Promise<string> {
  const digest = await crypto.subtle.digest("SHA-256", bytes.slice());

  return [...new Uint8Array(digest)]
    .map((byte) => byte.toString(16).padStart(2, "0"))
    .join("");
}

function sha(value: string): Promise<string> {
  return sha256OfBytes(utf8(value));
}
