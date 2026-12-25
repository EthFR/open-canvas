import EventEmitter from "eventemitter3";
import { beforeEach, describe, expect, it, vi } from "vitest";
import type { CloudDocumentClient } from "./cloud-document-client.js";
import { CloudDocumentEditLock } from "./cloud-document-edit-lock.js";
import type { CloudDocumentEditLockStatus } from "./cloud-document-types.js";
import type { ILogger } from "./logger.js";

const logger = {
  debug: vi.fn(),
  info: vi.fn(),
  warn: vi.fn(),
  error: vi.fn(),
} as unknown as ILogger;

const HELD: CloudDocumentEditLockStatus = {
  held: true,
  token: 3,
  claimable: true,
  canTakeOver: false,
};
const BOB: CloudDocumentEditLockStatus = {
  held: false,
  holder: { name: "Bob", sameUser: false, idle: false },
  claimable: false,
  canTakeOver: true,
};
const FREE: CloudDocumentEditLockStatus = {
  held: false,
  claimable: true,
  canTakeOver: false,
};

class FakeClient extends EventEmitter<{ "edit-locked": () => void }> {
  holdsEditLock = false;
  claimEditLock = vi.fn(async (_takeOver?: boolean) => {
    const status = this.next;
    this.holdsEditLock = status.held;
    return status;
  });
  releaseEditLock = vi.fn(async (_options?: { keepalive?: boolean }) => {
    this.holdsEditLock = false;
  });
  next: CloudDocumentEditLockStatus = HELD;
}

let client: FakeClient;

function lock() {
  return new CloudDocumentEditLock({
    client: client as unknown as CloudDocumentClient,
    logger,
  });
}

describe("CloudDocumentEditLock", () => {
  beforeEach(() => {
    client = new FakeClient();
  });

  it("follows what the watcher hears, and reports losing the lock", async () => {
    const l = lock();
    const lost = vi.fn();
    const change = vi.fn();
    l.on("lost", lost);
    l.on("change", change);

    await l.claim();
    expect(l.held).toBe(true);

    l.observe(HELD);
    expect(change).toHaveBeenCalledTimes(1);

    l.observe(BOB);
    expect(lost).toHaveBeenCalledTimes(1);
    expect(change).toHaveBeenLastCalledWith(BOB);
    expect(l.status).toEqual(BOB);

    l.observe(FREE);
    expect(lost).toHaveBeenCalledTimes(1);
    expect(change).toHaveBeenLastCalledWith(FREE);
  });

  it("says when nobody holds the lock, every time it hears so", async () => {
    client.next = BOB;
    const l = lock();
    const free = vi.fn();
    l.on("free", free);
    await l.claim();

    l.observe(BOB);
    expect(free).not.toHaveBeenCalled();

    l.observe(FREE);
    l.observe(FREE);
    expect(free).toHaveBeenCalledTimes(2);

    // NOTE: An idle holder still holds it; taking it over stays a choice.
    l.observe({
      ...BOB,
      holder: { ...BOB.holder!, idle: true },
      claimable: true,
    });
    expect(free).toHaveBeenCalledTimes(2);
  });

  it("remembers a failed claim until one succeeds", async () => {
    const l = lock();
    const change = vi.fn();
    l.on("change", change);
    client.claimEditLock.mockRejectedValueOnce(new Error("offline"));

    await expect(l.claim()).rejects.toThrow("offline");
    expect(l.claimFailed).toBe(true);
    expect(change).toHaveBeenCalledTimes(1);

    l.observe(FREE);
    expect(l.claimFailed).toBe(true);

    await l.claim();
    expect(l.claimFailed).toBe(false);
    expect(l.held).toBe(true);
  });

  it("gives the lock up when a commit is refused", async () => {
    const l = lock();
    const lost = vi.fn();
    l.on("lost", lost);

    await l.claim();
    client.emit("edit-locked");
    await vi.waitFor(() => expect(lost).toHaveBeenCalledTimes(1));

    expect(client.releaseEditLock).toHaveBeenCalled();
    expect(l.held).toBe(false);
  });

  it("stops following refused commits once disposed", async () => {
    const l = lock();
    const lost = vi.fn();
    l.on("lost", lost);

    await l.claim();
    l.dispose();
    client.emit("edit-locked");
    await Promise.resolve();

    expect(client.releaseEditLock).not.toHaveBeenCalled();
    expect(lost).not.toHaveBeenCalled();
    expect(l.held).toBe(true);
  });

  it("doesn't report a lock it gave up as lost", async () => {
    const l = lock();
    const lost = vi.fn();
    const change = vi.fn();
    l.on("lost", lost);
    l.on("change", change);
    await l.claim();

    const released = l.release({ keepalive: true });
    expect(l.held).toBe(false);

    // NOTE: The page came back: its next sync says nobody holds the lock.
    l.observe(FREE);
    await released;

    expect(lost).not.toHaveBeenCalled();
    expect(change).toHaveBeenLastCalledWith(FREE);
  });

  it("releases only a lock it holds", async () => {
    client.next = BOB;
    const waiting = lock();
    await waiting.claim();
    await waiting.release();
    expect(client.releaseEditLock).not.toHaveBeenCalled();

    client.next = HELD;
    const holding = lock();
    await holding.claim();
    await holding.release({ keepalive: true });
    expect(client.releaseEditLock).toHaveBeenCalledWith({ keepalive: true });
  });
});
