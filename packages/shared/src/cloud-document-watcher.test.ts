import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { CloudDocumentClient } from "./cloud-document-client.js";
import { CloudDocumentEditLock } from "./cloud-document-edit-lock.js";
import {
  FakeCloudDocumentServer,
  fakeCompress,
  fakeDecompress,
  utf8,
} from "./cloud-document-fake-server.test-support.js";
import {
  CloudDocumentWatcher,
  keepEditLockWhileLoading,
} from "./cloud-document-watcher.js";
import type { ILogger } from "./logger.js";

const logger = {
  debug: vi.fn(),
  info: vi.fn(),
  warn: vi.fn(),
  error: vi.fn(),
} as unknown as ILogger;

let server: FakeCloudDocumentServer;
let client: CloudDocumentClient;
let onAssetsChanged: ReturnType<typeof vi.fn<(paths: string[]) => void>>;
let onDocumentChanged: ReturnType<typeof vi.fn<(content: string) => void>>;

function watcher(): CloudDocumentWatcher {
  return new CloudDocumentWatcher({
    client,
    logger,
    onAssetsChanged,
    onDocumentChanged,
    intervalMs: 60_000,
  });
}

describe("CloudDocumentWatcher", () => {
  beforeEach(async () => {
    server = new FakeCloudDocumentServer();
    client = new CloudDocumentClient({
      origin: server.origin,
      shareId: server.shareId,
      getAuthToken: () => "t",
      compressPen: fakeCompress,
      decompressPen: fakeDecompress,
      fetch: server.fetch,
    });
    await client.load();
    await client.commit("mine");
    onAssetsChanged = vi.fn<(paths: string[]) => void>();
    onDocumentChanged = vi.fn<(content: string) => void>();
  });

  it("reports nothing when nothing changed", async () => {
    await watcher().pollOnce();

    expect(onAssetsChanged).not.toHaveBeenCalled();
    expect(onDocumentChanged).not.toHaveBeenCalled();
  });

  it("reports changed assets and the new document", async () => {
    server.writeVersion({
      "design.pen": utf8("theirs"),
      "shaders/glow.glsl": utf8("void main() {}"),
    });

    await watcher().pollOnce();

    expect(onAssetsChanged).toHaveBeenCalledWith(["shaders/glow.glsl"]);
    expect(onDocumentChanged).toHaveBeenCalledWith("theirs");
    expect(client.head).toBe(2);
  });

  it("leaves out assets staged locally", async () => {
    client.stage("shaders/glow.glsl", utf8("local"));
    server.writeVersion({
      "shaders/glow.glsl": utf8("theirs"),
      "images/a.png": utf8("png"),
    });

    await watcher().pollOnce();

    expect(onAssetsChanged).toHaveBeenCalledWith(["images/a.png"]);
    expect(onDocumentChanged).not.toHaveBeenCalled();
  });

  it("takes no changes while a commit is in flight", async () => {
    client.stage("images/b.png", utf8("b"));

    const commit = client.commit("mine, edited");
    await watcher().pollOnce();
    await commit;

    expect(onAssetsChanged).not.toHaveBeenCalled();
    expect(onDocumentChanged).not.toHaveBeenCalled();
  });

  it("does not poll while paused, and catches up when resumed", async () => {
    vi.useFakeTimers();

    try {
      const w = watcher();
      w.start();
      w.pause();
      server.writeVersion({ "design.pen": utf8("theirs") });

      await vi.advanceTimersByTimeAsync(120_000);
      expect(onDocumentChanged).not.toHaveBeenCalled();

      w.resume();
      await vi.waitFor(() =>
        expect(onDocumentChanged).toHaveBeenCalledWith("theirs"),
      );

      server.writeVersion({ "design.pen": utf8("theirs, again") });
      await vi.advanceTimersByTimeAsync(60_000);
      await vi.waitFor(() =>
        expect(onDocumentChanged).toHaveBeenLastCalledWith("theirs, again"),
      );
      w.stop();
    } finally {
      vi.useRealTimers();
    }
  });

  it("reports what a commit's catch-up found and didn't overwrite", () => {
    const w = watcher();

    client.emit("remote-changes", ["images/a.png"]);
    expect(onAssetsChanged).toHaveBeenCalledWith(["images/a.png"]);

    w.stop();
    client.emit("remote-changes", ["images/b.png"]);
    expect(onAssetsChanged).toHaveBeenCalledTimes(1);
  });

  it("stays stopped: a later start or poll sends nothing", async () => {
    vi.useFakeTimers();

    try {
      const w = watcher();
      w.start();
      w.stop();
      const before = server.requests.length;

      w.start();
      await w.pollOnce();
      await vi.advanceTimersByTimeAsync(120_000);

      expect(server.requests).toHaveLength(before);
    } finally {
      vi.useRealTimers();
    }
  });
});

describe("CloudDocumentWatcher with the edit lock", () => {
  const SESSION = "mine-0123456789abcdef";
  let editLock: CloudDocumentEditLock;

  function lockWatcher(): CloudDocumentWatcher {
    return new CloudDocumentWatcher({
      client,
      logger,
      onAssetsChanged,
      onDocumentChanged,
      editLock,
      intervalMs: 5_000,
      heartbeatMs: 20_000,
    });
  }

  beforeEach(async () => {
    vi.useFakeTimers();
    server = new FakeCloudDocumentServer();
    client = new CloudDocumentClient({
      origin: server.origin,
      shareId: server.shareId,
      getAuthToken: () => "t",
      compressPen: fakeCompress,
      decompressPen: fakeDecompress,
      fetch: server.fetch,
      editSessionId: SESSION,
    });
    editLock = new CloudDocumentEditLock({ client, logger });
    await client.load();
    onAssetsChanged = vi.fn<(paths: string[]) => void>();
    onDocumentChanged = vi.fn<(content: string) => void>();
  });

  afterEach(() => {
    vi.useRealTimers();
  });

  it("checks in every 20 s while holding the lock, with its token", async () => {
    await editLock.claim();
    const w = lockWatcher();
    w.start();

    await vi.advanceTimersByTimeAsync(19_000);
    expect(server.syncBodies).toEqual([]);

    await vi.advanceTimersByTimeAsync(1_000);
    expect(server.syncBodies).toEqual([
      { since: 0, sessionId: SESSION, token: 1 },
    ]);
    expect(editLock.held).toBe(true);
    w.stop();
  });

  const syncs = () =>
    server.requests.filter((request) => request.url.endsWith("/sync")).length;

  it("checks in 20 s after the last check-in started, even a slow one", async () => {
    await editLock.claim();
    const w = lockWatcher();
    w.start();
    server.syncDelayMs = 8_000;

    await vi.advanceTimersByTimeAsync(20_000);
    expect(syncs()).toBe(1);

    await vi.advanceTimersByTimeAsync(19_999);
    expect(syncs()).toBe(1);
    await vi.advanceTimersByTimeAsync(1);
    expect(syncs()).toBe(2);
    w.stop();
  });

  it("tries a failed check-in again after 5 s", async () => {
    await editLock.claim();
    const w = lockWatcher();
    w.start();
    server.failNext.set("sync", 500);

    await vi.advanceTimersByTimeAsync(20_000);
    expect(syncs()).toBe(1);

    await vi.advanceTimersByTimeAsync(5_000);
    expect(syncs()).toBe(2);
    expect(editLock.held).toBe(true);

    // NOTE: Once a check-in works again, back to every 20 s.
    await vi.advanceTimersByTimeAsync(19_000);
    expect(syncs()).toBe(2);
    await vi.advanceTimersByTimeAsync(1_000);
    expect(syncs()).toBe(3);
    w.stop();
  });

  it("keeps a lock it just claimed while the document loads, until stopped", async () => {
    await editLock.claim();
    const stop = keepEditLockWhileLoading({ client, logger, editLock });

    await vi.advanceTimersByTimeAsync(60_000);
    expect(syncs()).toBe(3);

    stop();
    await vi.advanceTimersByTimeAsync(60_000);
    expect(syncs()).toBe(3);
  });

  it("keeps nothing while loading without the lock", async () => {
    server.takeLock("theirs-0123456789abcdef");
    await editLock.claim();
    keepEditLockWhileLoading({ client, logger, editLock });

    await vi.advanceTimersByTimeAsync(60_000);
    expect(syncs()).toBe(0);
  });

  it("keeps checking in while hidden, and reports the lock taken", async () => {
    await editLock.claim();
    const lost = vi.fn();
    editLock.on("lost", lost);
    const w = lockWatcher();
    w.start();
    w.pause();

    await vi.advanceTimersByTimeAsync(20_000);
    expect(server.syncBodies).toHaveLength(1);

    server.takeLock("theirs-0123456789abcdef");
    await vi.advanceTimersByTimeAsync(20_000);
    expect(lost).toHaveBeenCalledTimes(1);
    expect(editLock.status).toMatchObject({ holder: { name: "Bob" } });

    // NOTE: Hidden and no longer holding, it stops asking.
    await vi.advanceTimersByTimeAsync(60_000);
    expect(server.syncBodies).toHaveLength(2);
    w.stop();
  });

  it("tells a waiting window when the lock comes free, every 5 s", async () => {
    server.takeLock("theirs-0123456789abcdef");
    await editLock.claim();
    const change = vi.fn();
    editLock.on("change", change);
    const w = lockWatcher();
    w.start();

    server.lock = undefined;
    await vi.advanceTimersByTimeAsync(5_000);

    expect(server.syncBodies).toEqual([{ since: 0, sessionId: SESSION }]);
    expect(change).toHaveBeenLastCalledWith({
      held: false,
      claimable: true,
      canTakeOver: false,
    });
    w.stop();
  });
});
