import type { AgentType } from "@ha/shared";

type AgentProbeSettings = {
  prompt: string;
  model: string;
  timeoutMs: number;
};

export const AGENT_PROBE_SETTINGS: Record<
  Exclude<AgentType, "pi">,
  AgentProbeSettings
> = {
  claude: {
    prompt: "What is 2+2? Reply with just the number.",
    model: "claude-haiku-5-5",
    timeoutMs: 45_000,
  },
  codex: {
    prompt: "What is 2+2? Reply with just the number.",
    model: "gpt-5.6-luna",
    timeoutMs: 45_000,
  },
  cursor: {
    prompt: "What is 2+2? Reply with just the number.",
    model: "composer-2.5",
    timeoutMs: 45_000,
  },
};
