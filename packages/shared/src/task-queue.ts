interface PendingTask {
  run: () => Promise<void>;
}

export class TaskQueue {
  private readonly buckets: PendingTask[][] = [];
  private readonly concurrency: number;
  private running: number = 0;
  private pendingCount: number = 0;
  private idleWaiters: (() => void)[] = [];

  constructor(concurrency: number = 1) {
    this.concurrency = concurrency;
  }

  public add<T>(priority: number, task: () => Promise<T>): Promise<T> {
    if (!Number.isInteger(priority) || priority < 0) {
      throw new Error("Task priority must be a non-negative integer");
    }

    let bucket = this.buckets[priority];
    if (bucket == null) {
      bucket = [];
      this.buckets[priority] = bucket;
    }

    return new Promise<T>((resolve, reject) => {
      bucket.push({
        run: async () => {
          try {
            resolve(await task());
          } catch (e) {
            reject(e);
          }
        },
      });
      this.pendingCount++;

      queueMicrotask(() => {
        this.drain();
      });
    });
  }

  public waitUntilIdle(): Promise<void> {
    if (this.running === 0 && this.pendingCount === 0) {
      return Promise.resolve();
    }

    return new Promise<void>((resolve) => {
      this.idleWaiters.push(resolve);
    });
  }

  private drain(): void {
    while (this.running < this.concurrency) {
      let next: PendingTask | undefined;

      for (let priority = 0; priority < this.buckets.length; priority++) {
        const bucket = this.buckets[priority];
        if (bucket != null && bucket.length > 0) {
          next = bucket.shift();
          break;
        }
      }

      if (next == null) {
        break;
      }

      this.pendingCount--;
      this.running++;

      void next.run().then(() => {
        this.running--;
        this.drain();
      });
    }

    if (this.running === 0 && this.pendingCount === 0) {
      const waiters = this.idleWaiters;
      this.idleWaiters = [];
      for (const resolve of waiters) {
        resolve();
      }
    }
  }
}
