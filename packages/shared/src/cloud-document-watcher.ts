import type { CloudDocumentClient } from "./cloud-document-client.js";
import type { CloudDocumentEditLock } from "./cloud-document-edit-lock.js";
import { CLOUD_DOCUMENT_ROOT_PATH } from "./cloud-document-uri.js";
import type { ILogger } from "./logger.js";

/** How often a window that doesn't edit checks for changes. */
export const CLOUD_DOCUMENT_POLL_INTERVAL_MS = 5000;

/**
 * How often the window holding the edit lock checks in. Nobody else writes
 * then, so it's only the heartbeat; the server frees the lock after a
 * minute without one.
 */
export const CLOUD_DOCUMENT_HEARTBEAT_INTERVAL_MS = 20_000;

/** The least time between two checks, for a check slower than its interval. */
const MIN_POLL_GAP_MS = 1000;

export type CloudDocumentWatcherOptions = {
  client: CloudDocumentClient;
  logger: ILogger;
  /** Assets someone else changed. Paths staged locally are left out. */
  onAssetsChanged: (paths: string[]) => void;
  /**
   * Someone else changed `design.pen`. The host offers the content to the
   * open document, which refuses it while it has unsaved changes.
   */
  onDocumentChanged: (content: string) => void;
  /**
   * For someone who can edit: each check also says who holds the lock, and
   * keeps it while this window holds it.
   */
  editLock?: CloudDocumentEditLock;
  intervalMs?: number;
  heartbeatMs?: number;
};

/**
 * A window's one poller for a cloud document: versions written elsewhere,
 * and the edit lock, in one request. The holder checks in every 20 s, others
 * every 5 s, counted from when the last check started. A failed check is
 * tried again after 5 s, so the holder gets three tries in before the server
 * frees the lock a minute after its last heartbeat.
 */
export class CloudDocumentWatcher {
  private readonly options: CloudDocumentWatcherOptions;
  private timer?: ReturnType<typeof setTimeout> = undefined;
  private running = false;
  private stopped = false;
  private paused = false;
  private polling?: Promise<void> = undefined;
  private lastPollFailed = false;

  private readonly handleRemoteChanges = (paths: string[]) => {
    void this.report(paths).catch((e) => {
      this.options.logger.warn("Failed to read a cloud document change", e);
    });
  };

  constructor(options: CloudDocumentWatcherOptions) {
    this.options = options;
    options.client.on("remote-changes", this.handleRemoteChanges);
  }

  /** Starts polling. Does nothing once stopped. */
  start(): void {
    if (this.running || this.stopped) {
      return;
    }

    this.running = true;
    this.schedule();
  }

  /** Stops for good: the window is going away. */
  stop(): void {
    this.running = false;
    this.stopped = true;
    clearTimeout(this.timer);
    this.timer = undefined;
    this.options.client.off("remote-changes", this.handleRemoteChanges);
  }

  /**
   * Stops polling until `resume`, for a document nobody can see. Commits go
   * on, and so do the holder's heartbeats, or it would lose the lock.
   */
  pause(): void {
    this.paused = true;

    if (!this.holdsLock) {
      clearTimeout(this.timer);
      this.timer = undefined;
    }
  }

  /** Polls at once to catch up, then on the usual interval. */
  resume(): void {
    if (!this.paused) {
      return;
    }

    this.paused = false;

    if (this.running) {
      clearTimeout(this.timer);
      this.timer = undefined;
      void this.pollOnce().finally(() => this.schedule(Date.now()));
    }
  }

  /** One poll, or the one already in flight. Nothing once stopped. */
  pollOnce(): Promise<void> {
    if (this.stopped) {
      return Promise.resolve();
    }

    this.polling ??= this.poll().finally(() => {
      this.polling = undefined;
    });

    return this.polling;
  }

  private get holdsLock(): boolean {
    return this.options.editLock?.held ?? false;
  }

  /** Plans the next check after the one that started at `startedAt`. */
  private schedule(startedAt?: number): void {
    if (
      !this.running ||
      (this.paused && !this.holdsLock) ||
      this.timer !== undefined
    ) {
      return;
    }

    const pollMs = this.options.intervalMs ?? CLOUD_DOCUMENT_POLL_INTERVAL_MS;
    const intervalMs = this.holdsLock
      ? (this.options.heartbeatMs ?? CLOUD_DOCUMENT_HEARTBEAT_INTERVAL_MS)
      : pollMs;
    let delayMs = intervalMs;

    if (startedAt !== undefined) {
      delayMs = this.lastPollFailed
        ? Math.min(intervalMs, pollMs)
        : Math.max(MIN_POLL_GAP_MS, intervalMs - (Date.now() - startedAt));
    }

    this.timer = setTimeout(() => {
      this.timer = undefined;
      const nextStartedAt = Date.now();
      void this.pollOnce().finally(() => this.schedule(nextStartedAt));
    }, delayMs);
  }

  private async poll(): Promise<void> {
    const { client, logger, editLock } = this.options;
    this.lastPollFailed = false;

    try {
      const { changes, lock } = await client.sync();

      if (lock && !this.stopped) {
        editLock?.observe(lock);
      }

      if (changes) {
        await this.report(changes.paths);
      }
    } catch (e) {
      this.lastPollFailed = true;
      logger.warn("Failed to check the cloud document for changes", e);
    }
  }

  /** Tells the host about paths someone else changed. */
  private async report(paths: string[]): Promise<void> {
    this.reportAssets(paths);

    if (paths.includes(CLOUD_DOCUMENT_ROOT_PATH)) {
      const bytes = await this.options.client.read(CLOUD_DOCUMENT_ROOT_PATH);

      if (bytes && !this.stopped) {
        this.options.onDocumentChanged(new TextDecoder().decode(bytes));
      }
    }
  }

  private reportAssets(paths: string[]): void {
    const assets = paths.filter(
      (path) =>
        path !== CLOUD_DOCUMENT_ROOT_PATH &&
        !this.options.client.isStaged(path),
    );

    if (assets.length > 0 && !this.stopped) {
      this.options.onAssetsChanged(assets);
    }
  }
}

/**
 * Keeps an edit lock this window just claimed while its document loads,
 * before the watcher of the tab that shows it starts: the same check-ins,
 * so a slow download doesn't outlast the server's one-minute lapse. There
 * is nothing to report meanwhile, since nobody else writes while this
 * window holds the lock. Returns what stops it, once the document is open.
 */
export function keepEditLockWhileLoading(options: {
  client: CloudDocumentClient;
  logger: ILogger;
  editLock: CloudDocumentEditLock | undefined;
}): () => void {
  if (!options.editLock?.held) {
    return () => {};
  }

  const watcher = new CloudDocumentWatcher({
    client: options.client,
    logger: options.logger,
    editLock: options.editLock,
    onAssetsChanged: () => {},
    onDocumentChanged: () => {},
  });
  watcher.start();

  return () => watcher.stop();
}
