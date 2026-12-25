import * as fs from "node:fs/promises";
import * as os from "node:os";
import * as path from "node:path";
import type { AgentType } from "@ha/shared";
import { claudeSessionFilePath } from "./claude/session-store.js";

async function exists(file: string): Promise<boolean> {
  try {
    await fs.access(file);
    return true;
  } catch {
    return false;
  }
}

// The transcript an agent keeps of a session, for the agents that keep one in
// a file.
export async function agentSessionFilePath(
  agentType: AgentType,
  sessionId: string,
): Promise<string | undefined> {
  switch (agentType) {
    case "claude": {
      const file = claudeSessionFilePath(sessionId);
      return (await exists(file)) ? file : undefined;
    }

    // NOTE: Pi's session id is its session file.
    case "pi": {
      return path.isAbsolute(sessionId) && (await exists(sessionId))
        ? sessionId
        : undefined;
    }

    case "codex": {
      const root = path.join(
        process.env.CODEX_HOME ?? path.join(os.homedir(), ".codex"),
        "sessions",
      );
      let names: string[];
      try {
        names = await fs.readdir(root, { recursive: true });
      } catch {
        return undefined;
      }
      const name = names.find((name) => name.endsWith(`-${sessionId}.jsonl`));
      return name == null ? undefined : path.join(root, name);
    }

    case "cursor": {
      return undefined;
    }

    default: {
      const missing: never = agentType;
      throw new Error(`Unknown agent ${missing}`);
    }
  }
}
