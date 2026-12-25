import { Logger } from "./logger.js";
import type { SharedDocumentManifest } from "./shared-document-provider.js";

const logger = new Logger("share-live-update");

export const SHARE_LIVE_UPDATE_POLL_MS = 5_000;

export type ShareManifestSource = {
  getManifest(): Promise<SharedDocumentManifest>;
  refreshManifest(): Promise<SharedDocumentManifest>;
};

function manifestFingerprint(manifest: SharedDocumentManifest): string {
  const entries = Object.entries(manifest.files).sort(([a], [b]) =>
    a < b ? -1 : a > b ? 1 : 0,
  );
  const hashed = entries.every(([, file]) => file.sha256 !== undefined);
  const files = entries
    .map(([path, file]) => `${path}=${hashed ? file.sha256 : file.id}`)
    .join("\n");

  return `${hashed ? "" : manifest.version}|${manifest.rootPath}|${files}`;
}

/**
 * Polls the share manifest while the page is visible and hands every newly
 * published manifest to `onChange`. The manifest counts as handled only once
 * `onChange` has resolved; a failed check or `onChange` keeps the previous
 * fingerprint so the next poll retries.
 */
export class ShareLiveUpdateWatcher {
  private fingerprint: string | undefined;
  private timer: ReturnType<typeof setInterval> | undefined;
  private checking = false;
  private disposed = false;
  private readonly onVisibilityChange = () => {
    if (this.isVisible()) {
      void this.check();
    }
  };

  constructor(
    private readonly source: ShareManifestSource,
    private readonly onChange: (
      manifest: SharedDocumentManifest,
    ) => Promise<void>,
  ) {
    void this.start();
  }

  dispose(): void {
    this.disposed = true;
    if (this.timer !== undefined) {
      clearInterval(this.timer);
      this.timer = undefined;
    }
    if (typeof document !== "undefined") {
      document.removeEventListener("visibilitychange", this.onVisibilityChange);
    }
  }

  private async start(): Promise<void> {
    try {
      this.fingerprint = manifestFingerprint(await this.source.getManifest());
    } catch {
      // The initial manifest already failed to load; the page shows not-found.
      return;
    }

    if (this.disposed) {
      return;
    }

    if (typeof document !== "undefined") {
      document.addEventListener("visibilitychange", this.onVisibilityChange);
    }
    this.timer = setInterval(() => {
      void this.check();
    }, SHARE_LIVE_UPDATE_POLL_MS);
  }

  private isVisible(): boolean {
    return (
      typeof document === "undefined" || document.visibilityState === "visible"
    );
  }

  private async check(): Promise<void> {
    if (this.checking || this.disposed || !this.isVisible()) {
      return;
    }

    this.checking = true;
    try {
      const manifest = await this.source.refreshManifest();
      const fingerprint = manifestFingerprint(manifest);
      if (this.disposed || fingerprint === this.fingerprint) {
        return;
      }

      try {
        await this.onChange(manifest);
      } catch (err) {
        logger.warn(
          "check() applying the new publish failed; retrying on the next poll",
          err instanceof Error ? err.message : String(err),
        );
        return;
      }

      if (!this.disposed) {
        this.fingerprint = fingerprint;
      }
    } catch (err) {
      logger.debug(
        "check() check skipped",
        err instanceof Error ? err.message : String(err),
      );
    } finally {
      this.checking = false;
    }
  }
}
