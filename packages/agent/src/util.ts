import type { AgentSessionUsage, FileAttachment } from "@ha/shared";

export function createEmptyUsage(): AgentSessionUsage {
  return {
    inputTokens: 0,
    outputTokens: 0,
    cacheCreationInputTokens: 0,
    cacheReadInputTokens: 0,
    numTurns: 0,
    totalCostUsd: 0,
    durationMs: 0,
  };
}

export function addUsage(
  a: AgentSessionUsage | undefined,
  b: AgentSessionUsage,
): AgentSessionUsage {
  if (!a) {
    return b;
  }
  return {
    inputTokens: a.inputTokens + b.inputTokens,
    outputTokens: a.outputTokens + b.outputTokens,
    cacheCreationInputTokens:
      a.cacheCreationInputTokens + b.cacheCreationInputTokens,
    cacheReadInputTokens: a.cacheReadInputTokens + b.cacheReadInputTokens,
    numTurns: a.numTurns + b.numTurns,
    totalCostUsd: a.totalCostUsd + b.totalCostUsd,
    durationMs: a.durationMs + b.durationMs,
    contextTokens: b.contextTokens ?? a.contextTokens,
    contextWindow: b.contextWindow ?? a.contextWindow,
  };
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null;
}

export function toolOutputFromContent(content: unknown[]): unknown {
  const items = content.filter(isRecord);

  return items.some((item) => item.type === "image")
    ? content
    : items
        .filter((item) => item.type === "text")
        .map((item) => String(item.text ?? ""))
        .join("\n");
}

/**
 * Base Pencil tool names (without prefix) mapped to user-friendly labels
 */
const PENCIL_TOOLS: Record<string, string> = {
  execute: "Crafting design...",
  get_style: "Loading style...",
  read_skill: "Reading skill...",
  open_canvas: "Opening canvas...",
  get_app_state: "Checking current state...",
  comments: "Working on comments...",
  update_properties: "Updating properties...",
  spawn_agents: "Splitting work...",
  import_website: "Importing website...",
};

/**
 * Add prefix to all tool names
 */
function addPrefix(
  tools: Record<string, string>,
  prefix: string,
): Record<string, string> {
  const result: Record<string, string> = {};
  for (const [key, value] of Object.entries(tools)) {
    result[`${prefix}${key}`] = value;
  }
  return result;
}

/**
 * Cached tool labels for Pencil MCP tools (Claude format: mcp__pencil__)
 */
const PENCIL_TOOL_LABELS_CLAUDE: Readonly<Record<string, string>> = addPrefix(
  PENCIL_TOOLS,
  "mcp__pencil__",
);

/**
 * Cached tool labels for Pencil MCP tools (Codex format: pencil__)
 */
const PENCIL_TOOL_LABELS_CODEX: Readonly<Record<string, string>> = addPrefix(
  PENCIL_TOOLS,
  "pencil__",
);

/**
 * Get tool name to user-friendly label mapping for Pencil MCP tools.
 * Returns a cached object - do not modify!
 *
 * @param format - Tool name format: 'claude' (mcp__pencil__) or 'codex' (pencil__)
 */
export function getPencilToolLabels(
  format: "claude" | "codex" = "claude",
): Readonly<Record<string, string>> {
  return format === "codex"
    ? PENCIL_TOOL_LABELS_CODEX
    : PENCIL_TOOL_LABELS_CLAUDE;
}

// NOTE(sedivy): Attachments an agent can't take natively go in as text. One
// it can't read at all tells the agent, so it can tell the user.
export function stringifyAttachment(f: FileAttachment) {
  switch (f.type) {
    case "image":
      return f.path ? `${f.name} - ${f.path}` : f.name;
    case "text":
      return f.name !== ""
        ? `<name>${f.name}</name>\n<content>${f.content}</content>`
        : f.content;
    case "pdf":
      return `ERROR: Cannot read "${f.name}" (this agent does not support PDF input). Inform the user.`;
    case "path":
      return `Attached file: \`${f.path}\``;
    default: {
      const missing: never = f;
      throw new Error(`Unknown attachment ${missing}`);
    }
  }
}
