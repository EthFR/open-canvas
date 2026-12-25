import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import {
  SHARE_LIVE_UPDATE_POLL_MS,
  ShareLiveUpdateWatcher,
  type ShareManifestSource,
} from "./share-live-update.js";
import type { SharedDocumentManifest } from "./shared-document-provider.js";

const ROOT_ID = "11111111-1111-4111-8111-111111111111";
const IMAGE_ID = "22222222-2222-4222-8222-222222222222";

function manifest(
  overrides: Partial<SharedDocumentManifest> = {},
): SharedDocumentManifest {
  return {
    version: 1,
    rootPath: "design.pen",
    files: {
      "design.pen": {
        id: ROOT_ID,
        contentType: "application/octet-stream",
        sha256: "root-a",
      },
      "images/logo.png": {
        id: IMAGE_ID,
        contentType: "image/png",
        sha256: "logo-a",
      },
    },
    ...overrides,
  };
}

describe("ShareLiveUpdateWatcher", () => {
  const initial = manifest();
  let current: SharedDocumentManifest;
  let source: {
    [K in keyof ShareManifestSource]: ReturnType<
      typeof vi.fn<ShareManifestSource[K]>
    >;
  };
  let onChange: ReturnType<
    typeof vi.fn<(manifest: SharedDocumentManifest) => Promise<void>>
  >;
  let watcher: ShareLiveUpdateWatcher | undefined;

  async function tick(): Promise<void> {
    await vi.advanceTimersByTimeAsync(SHARE_LIVE_UPDATE_POLL_MS);
  }

  beforeEach(() => {
    vi.useFakeTimers();
    current = initial;
    source = {
      getManifest: vi.fn(async () => initial),
      refreshManifest: vi.fn(async () => current),
    };
    onChange = vi.fn(async () => {});
  });

  afterEach(() => {
    watcher?.dispose();
    watcher = undefined;
    vi.useRealTimers();
  });

  it("does nothing while the manifest fingerprint is unchanged", async () => {
    watcher = new ShareLiveUpdateWatcher(source, onChange);
    await tick();
    await tick();

    expect(source.refreshManifest).toHaveBeenCalledTimes(2);
    expect(onChange).not.toHaveBeenCalled();
  });

  it("reports a new publish once", async () => {
    watcher = new ShareLiveUpdateWatcher(source, onChange);
    await tick();

    current = manifest({
      version: 2,
      files: {
        ...initial.files,
        "design.pen": { ...initial.files["design.pen"]!, sha256: "root-b" },
      },
    });
    await tick();
    await tick();

    expect(onChange).toHaveBeenCalledTimes(1);
    expect(onChange).toHaveBeenCalledWith(current);
  });

  it("retries on the next poll when applying the change fails", async () => {
    onChange.mockRejectedValueOnce(new Error("offline"));
    watcher = new ShareLiveUpdateWatcher(source, onChange);

    current = manifest({ version: 2, rootPath: "renamed.pen" });
    await tick();
    await tick();
    await tick();

    expect(onChange).toHaveBeenCalledTimes(2);
  });

  it("does not poll again while a change is still being applied", async () => {
    let finish: (() => void) | undefined;
    onChange.mockImplementationOnce(
      () =>
        new Promise<void>((resolve) => {
          finish = resolve;
        }),
    );
    watcher = new ShareLiveUpdateWatcher(source, onChange);

    current = manifest({ version: 2, rootPath: "renamed.pen" });
    await tick();
    await tick();
    expect(source.refreshManifest).toHaveBeenCalledTimes(1);

    finish?.();
    await tick();
    expect(source.refreshManifest).toHaveBeenCalledTimes(2);
    expect(onChange).toHaveBeenCalledTimes(1);
  });

  it("keeps polling after a failed manifest fetch", async () => {
    source.refreshManifest.mockRejectedValueOnce(new Error("503"));
    watcher = new ShareLiveUpdateWatcher(source, onChange);

    await tick();
    current = manifest({ version: 2, rootPath: "renamed.pen" });
    await tick();

    expect(onChange).toHaveBeenCalledTimes(1);
  });

  it("stops polling once disposed", async () => {
    watcher = new ShareLiveUpdateWatcher(source, onChange);
    await tick();
    watcher.dispose();
    await tick();

    expect(source.refreshManifest).toHaveBeenCalledTimes(1);
  });
});
