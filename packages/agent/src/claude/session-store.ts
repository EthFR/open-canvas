import * as fs from "node:fs/promises";
import * as os from "node:os";
import * as path from "node:path";
import type {
  SessionKey,
  SessionStore,
  SessionStoreEntry,
} from "@anthropic-ai/claude-agent-sdk";
import type { ILogger } from "@ha/shared";

const DEFAULT_SESSIONS_DIR = path.join(
  os.homedir(),
  ".pencil",
  "claude-sessions",
);

export function claudeSessionFilePath(sessionId: string): string {
  return path.join(DEFAULT_SESSIONS_DIR, `${sessionId}.jsonl`);
}

// Filesystem-backed {@link SessionStore} that keys transcripts purely by
// `sessionId`, ignoring the SDK's cwd-derived `projectKey`.
export class PencilSessionStore implements SessionStore {
  private readonly root: string;
  private readonly logger: ILogger;

  private readonly seenCache = new Map<string, Set<string>>();
  private readonly queues = new Map<string, Promise<unknown>>();

  constructor(logger: ILogger, root: string = DEFAULT_SESSIONS_DIR) {
    this.logger = logger;
    this.root = root;
  }

  async append(key: SessionKey, entries: SessionStoreEntry[]): Promise<void> {
    await this.enqueue(key, async () => {
      const file = this.fileForKey(key);
      await fs.mkdir(path.dirname(file), { recursive: true });

      const seen = await this.seenUuids(key, file);
      const lines: string[] = [];
      for (const entry of entries) {
        const uuid = typeof entry.uuid === "string" ? entry.uuid : undefined;

        if (uuid) {
          if (seen.has(uuid)) {
            continue;
          }
          seen.add(uuid);
        }

        lines.push(JSON.stringify(entry));
      }

      if (lines.length === 0) {
        return;
      }

      await fs.appendFile(file, `${lines.join("\n")}\n`, "utf8");
    });
  }

  async load(key: SessionKey): Promise<SessionStoreEntry[] | null> {
    const file = this.fileForKey(key);

    let content: string;
    try {
      content = await fs.readFile(file, "utf8");
    } catch {
      return null;
    }

    const entries: SessionStoreEntry[] = [];
    for (const line of content.split("\n")) {
      if (!line.trim()) {
        continue;
      }
      try {
        entries.push(JSON.parse(line) as SessionStoreEntry);
      } catch (err) {
        this.logger.warn(
          `Skipping malformed session entry in ${file}:`,
          err instanceof Error ? err.message : String(err),
        );
      }
    }
    return entries;
  }

  // projectKey is intentionally ignored — sessions are global to this store.
  async listSessions(
    _projectKey: string,
  ): Promise<Array<{ sessionId: string; mtime: number }>> {
    let names: string[];
    try {
      names = await fs.readdir(this.root);
    } catch {
      return [];
    }

    const sessions: Array<{ sessionId: string; mtime: number }> = [];
    for (const name of names) {
      if (!name.endsWith(".jsonl")) {
        continue;
      }
      try {
        const stat = await fs.stat(path.join(this.root, name));
        sessions.push({
          sessionId: name.slice(0, -".jsonl".length),
          mtime: stat.mtimeMs,
        });
      } catch {
        // Ignore files that got lost between readdir and stat.
      }
    }
    return sessions;
  }

  async listSubkeys(key: {
    projectKey: string;
    sessionId: string;
  }): Promise<string[]> {
    const dir = path.join(this.root, key.sessionId);
    const subpaths: string[] = [];

    const walk = async (rel: string): Promise<void> => {
      let dirents: import("node:fs").Dirent[];
      try {
        dirents = await fs.readdir(path.join(dir, rel), {
          withFileTypes: true,
        });
      } catch {
        return;
      }
      for (const dirent of dirents) {
        const childRel = rel ? path.join(rel, dirent.name) : dirent.name;
        if (dirent.isDirectory()) {
          await walk(childRel);
        } else {
          // Normalize to forward slashes — subpath is an opaque storage key.
          subpaths.push(childRel.split(path.sep).join("/"));
        }
      }
    };

    await walk("");
    return subpaths;
  }

  async delete(key: SessionKey): Promise<void> {
    const file = this.fileForKey(key);
    try {
      await fs.rm(file, { force: true });
    } catch {
      // Already gone.
    }
    this.seenCache.delete(this.keyString(key));

    // Deleting a main transcript also removes its subagent transcripts.
    if (!key.subpath) {
      try {
        await fs.rm(path.join(this.root, key.sessionId), {
          recursive: true,
          force: true,
        });
      } catch {
        // Already gone.
      }
    }
  }

  async has(sessionId: string): Promise<boolean> {
    // path.join drops a leading slash, so "/<uuid>" would find the file of
    // "<uuid>" and be resumed with an id `claude --resume` rejects.
    if (!sessionId || sessionId !== path.basename(sessionId)) {
      return false;
    }
    try {
      await fs.access(this.mainFile(sessionId));
      return true;
    } catch {
      return false;
    }
  }

  // Claude Code restores its running cost from the last `cost-state` entry
  // when it resumes, so a resumed session reports the cost of earlier turns
  // again.
  async lastCostUsd(sessionId: string): Promise<number> {
    let content: string;
    try {
      content = await fs.readFile(this.mainFile(sessionId), "utf8");
    } catch {
      return 0;
    }

    let end = content.length;
    while (end > 0) {
      const at = content.lastIndexOf('"cost-state"', end - 1);
      if (at < 0) {
        break;
      }
      const lineStart = content.lastIndexOf("\n", at) + 1;
      const lineEnd = content.indexOf("\n", at);
      try {
        const entry = JSON.parse(
          content.slice(lineStart, lineEnd < 0 ? content.length : lineEnd),
        ) as SessionStoreEntry;
        if (
          entry.type === "cost-state" &&
          typeof entry.totalCostUSD === "number"
        ) {
          return entry.totalCostUSD;
        }
      } catch {
        // Not an entry of its own, keep looking.
      }
      end = lineStart;
    }
    return 0;
  }

  private mainFile(sessionId: string): string {
    return path.join(this.root, `${sessionId}.jsonl`);
  }

  private fileForKey(key: SessionKey): string {
    if (!key.subpath) {
      return this.mainFile(key.sessionId);
    }
    const base = path.join(this.root, key.sessionId);
    const resolved = path.resolve(base, key.subpath);
    if (resolved !== base && !resolved.startsWith(base + path.sep)) {
      throw new Error(`Invalid session subpath: ${key.subpath}`);
    }
    return resolved;
  }

  private keyString(key: SessionKey): string {
    return key.subpath ? `${key.sessionId}\0${key.subpath}` : key.sessionId;
  }

  private async seenUuids(key: SessionKey, file: string): Promise<Set<string>> {
    const cacheKey = this.keyString(key);
    const cached = this.seenCache.get(cacheKey);
    if (cached) {
      return cached;
    }

    const set = new Set<string>();
    try {
      const content = await fs.readFile(file, "utf8");
      for (const line of content.split("\n")) {
        if (!line.trim()) {
          continue;
        }
        try {
          const entry = JSON.parse(line) as SessionStoreEntry;
          if (typeof entry.uuid === "string") {
            set.add(entry.uuid);
          }
        } catch {
          // Skip malformed lines when seeding the dedup set.
        }
      }
    } catch {
      // No existing file — start with an empty set.
    }

    this.seenCache.set(cacheKey, set);
    return set;
  }

  private enqueue<T>(key: SessionKey, fn: () => Promise<T>): Promise<T> {
    const cacheKey = this.keyString(key);
    const prev = this.queues.get(cacheKey) ?? Promise.resolve();
    const next = prev.then(fn, fn);
    // Swallow rejection on the chain so one failed append doesn't corrupt the
    // queue for subsequent appends.
    this.queues.set(
      cacheKey,
      next.catch(() => undefined),
    );
    return next;
  }
}
