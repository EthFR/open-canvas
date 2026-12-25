import type { AgentType, ILogger, PenAgent, PenAgentConfig } from "@ha/shared";
import { ClaudeAgent } from "./claude/index.js";
import { CodexAgent } from "./codex/index.js";
import { CursorAgent } from "./cursor/index.js";
import { PiAgent } from "./pi/index.js";

export function createAgent(
  logger: ILogger,
  type: AgentType,
  config: PenAgentConfig,
): PenAgent {
  switch (type) {
    case "claude": {
      return new ClaudeAgent(logger, config);
    }
    case "codex": {
      return new CodexAgent(logger, config);
    }
    case "cursor": {
      return new CursorAgent(logger, config);
    }
    case "pi": {
      if (config.model) {
        const [_type, provider, _id] = config.model.split(";");
        return new PiAgent(logger, config, provider);
      }

      throw new Error(`Model ID not defined for Pi Agent`);
    }

    default:
      throw new Error(`Unknown agent type: ${type}`);
  }
}
