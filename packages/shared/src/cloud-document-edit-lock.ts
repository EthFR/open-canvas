import EventEmitter from "eventemitter3";
import type { CloudDocumentClient } from "./cloud-document-client.js";
import type { CloudDocumentEditLockStatus } from "./cloud-document-types.js";
import type { ILogger } from "./logger.js";

export type CloudDocumentEditLockOptions = {
  client: CloudDocumentClient;
  logger: ILogger;
};

type CloudDocumentEditLockEvents = {
  change: (status: CloudDocumentEditLockStatus) => void;
  lost: () => void;
  /**
   * Nobody holds the lock: this window takes it without asking, as it does
   * when the document opens. Sent with every answer that says so, so a claim
   * that failed is tried again.
   */
  free: () => void;
};

const UNKNOWN: CloudDocumentEditLockStatus = {
  held: false,
  claimable: false,
  canTakeOver: false,
};

/** Nobody holds the lock, and this window may claim it. */
function isFree(status: CloudDocumentEditLockStatus): boolean {
  return !status.held && status.claimable && status.holder === undefined;
}

/**
 * One window's side of a cloud document's edit lock: who holds it, as this
 * window last heard. The window's `CloudDocumentWatcher` keeps it current;
 * its sync is the heartbeat while the window holds the lock. Losing the
 * lock is final for that token: only an explicit `claim` gets it back.
 */
export class CloudDocumentEditLock extends EventEmitter<CloudDocumentEditLockEvents> {
  private readonly client: CloudDocumentClient;
  private readonly logger: ILogger;
  private current: CloudDocumentEditLockStatus = UNKNOWN;
  private failed = false;

  private readonly handleEditLocked = () => {
    void this.drop();
  };

  constructor(options: CloudDocumentEditLockOptions) {
    super();
    this.client = options.client;
    this.logger = options.logger;
    this.client.on("edit-locked", this.handleEditLocked);
  }

  get status(): CloudDocumentEditLockStatus {
    return this.current;
  }

  get held(): boolean {
    return this.current.held;
  }

  /** The last claim failed; the next successful one clears it. */
  get claimFailed(): boolean {
    return this.failed;
  }

  /**
   * Claims the lock for this window. `takeOver` takes it from a holder who is
   * still editing; only the owner, and the holder elsewhere, may.
   */
  async claim(takeOver = false): Promise<CloudDocumentEditLockStatus> {
    let status: CloudDocumentEditLockStatus;

    try {
      status = await this.client.claimEditLock(takeOver);
    } catch (e) {
      this.update(this.current, true);
      throw e;
    }

    this.update(status, false);
    return status;
  }

  observe(status: CloudDocumentEditLockStatus): void {
    this.update(status, this.failed);

    if (isFree(status)) {
      this.emit("free");
    }
  }

  /**
   * Gives the lock up, so someone else can edit at once: the window is
   * closing. Giving the lock up isn't losing it, so nothing is reported
   * lost, now or when a later sync says this window doesn't hold it.
   */
  async release(options: { keepalive?: boolean } = {}): Promise<void> {
    if (!this.client.holdsEditLock) {
      return;
    }

    // NOTE: The client drops its token before it sends the request; from
    // then on this window doesn't hold the lock.
    const released = this.client.releaseEditLock(options);
    this.update(UNKNOWN, this.failed, false);

    try {
      await released;
    } catch (e) {
      this.logger.warn("Failed to release the edit lock", e);
    }
  }

  /**
   * Stops following the client's commits, for a window that is going away: a
   * commit refused while it closes no longer reports a loss.
   */
  dispose(): void {
    this.client.off("edit-locked", this.handleEditLocked);
  }

  /**
   * A commit was refused, so this window's token is no good. It gives the
   * lock up in case the server still lists it, and reports the loss; the
   * next sync says who holds it now.
   */
  private async drop(): Promise<void> {
    if (!this.current.held) {
      return;
    }

    try {
      await this.client.releaseEditLock();
    } catch (e) {
      this.logger.warn("Failed to release the edit lock", e);
    }

    this.update(UNKNOWN, this.failed);
  }

  private update(
    status: CloudDocumentEditLockStatus,
    failed: boolean,
    reportLoss = true,
  ): void {
    const previous = this.current;
    const wasFailed = this.failed;
    this.current = status;
    this.failed = failed;

    if (!sameStatus(previous, status) || wasFailed !== failed) {
      this.emit("change", status);
    }

    if (reportLoss && previous.held && !status.held) {
      this.emit("lost");
    }
  }
}

function sameStatus(
  a: CloudDocumentEditLockStatus,
  b: CloudDocumentEditLockStatus,
): boolean {
  return (
    a.held === b.held &&
    a.claimable === b.claimable &&
    a.canTakeOver === b.canTakeOver &&
    a.holder?.name === b.holder?.name &&
    a.holder?.sameUser === b.holder?.sameUser &&
    a.holder?.idle === b.holder?.idle
  );
}
