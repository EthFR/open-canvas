import * as os from "node:os";
import * as path from "node:path";
import { getMcpConfiguration } from "@ha/mcp";
import type {
  AgentProbeResult,
  AgentSessionUsage,
  FileAttachment,
  ILogger,
  PenAgent,
  PenAgentConfig,
  PenAgentEvents,
} from "@ha/shared";
import type {
  CodexOptions,
  ModelReasoningEffort,
  ThreadOptions,
  Usage,
  UserInput,
} from "@openai/codex-sdk";
import { EventEmitter } from "eventemitter3";
import { loadPenMcpServers, type PenMcpServer } from "../pi/mcp-config.js";
import { AGENT_PROBE_SETTINGS } from "../types.js";
import { createEmptyUsage, stringifyAttachment } from "../util.js";

// Type imported dynamically to avoid CJS/ESM compatibility issues
type Thread = Awaited<
  ReturnType<import("@openai/codex-sdk").Codex["startThread"]>
>;

export class CodexAgent
  extends EventEmitter<PenAgentEvents>
  implements PenAgent
{
  private thread: Thread | undefined = undefined;
  private abortController: AbortController | undefined = undefined;
  private sessionId: string | undefined;

  constructor(
    private readonly logger: ILogger,
    private readonly config: PenAgentConfig,
  ) {
    super();

    this.config = config;
  }

  async execute(prompt: string, files?: FileAttachment[]): Promise<void> {
    const { sessionId } = this.config;

    const startTime = Date.now();
    const abortController = new AbortController();
    this.abortController = abortController;

    let queryError: string | undefined;
    let usage: AgentSessionUsage | undefined;

    try {
      this.logger.info("Starting Codex Agent");

      if (sessionId) {
        this.logger.info(`Resuming session: ${sessionId}`);
      }

      // Dynamic import to avoid CJS/ESM compatibility issues
      // @openai/codex-sdk is ESM-only and can't be statically imported in CJS
      const { Codex } = await import("@openai/codex-sdk");
      const mcpTransport = this.getMcpConfig();

      const codex = new Codex({
        codexPathOverride: this.getExecutablePath(),
        apiKey: this.config.apiKey,
        env: toCodexEnv(this.config.env),
        config: {
          // macOS keychain ACLs are tied to the binary's code signature. Pen
          // re-signs Codex with its own Developer ID, so reading the Codex MCP
          // Credentials item prompts on every read. Keep Codex's MCP OAuth
          // tokens in its file store instead of the keychain.
          mcp_oauth_credentials_store: "file",
          // NOTE: systemPrompt is prepended to the user input on the first turn
          // (see buildPromptWithFiles) instead of being passed as
          // developer_instructions. The Codex SDK serializes config overrides
          // as command-line --config args, which overflows the Windows ~32KB
          // cmdline limit and fails with spawn ENAMETOOLONG. Prior turns are
          // restored from the persisted thread on resume, so we only need it
          // on the first turn.
          // Disables access to the stdio MCP servers of user-installed Codex
          // plugins, like the pen.dev plugin.
          features: { plugins: false },
          mcp_servers: {
            ...Object.fromEntries(
              loadPenMcpServers(this.logger, this.config.computerUsePath).map(
                (server) => [server.name, toCodexMcpServer(server)],
              ),
            ),
            pencil: {
              ...mcpTransport,
              default_tools_approval_mode: "approve",
              disabled_tools: this.config.disallowedTools ?? [],
              startup_timeout_sec: 30,
              tool_timeout_sec: 5 * 60,
            },
          },
        },
      });

      const threadOptions: ThreadOptions = {
        model: this.config.model,
        skipGitRepoCheck: true,
        workingDirectory: this.config.cwd,
        webSearchEnabled: true,
        sandboxMode: "workspace-write",
        modelReasoningEffort: this.config.effort as
          | ModelReasoningEffort
          | undefined,
        // The SDK exposes no approval callback, so a requested approval can
        // never be answered; escalations must fail instead of hanging.
        approvalPolicy: "never",
      };

      this.thread = sessionId
        ? codex.resumeThread(sessionId, threadOptions)
        : codex.startThread(threadOptions);

      // NOTE: Codex reports usage as totals of the whole thread, so a resumed
      // turn needs the totals it started from. Without them, as after an app
      // restart, the turn reports no usage.
      const usageBefore = sessionId
        ? threadUsageTotals.get(sessionId)
        : EMPTY_CODEX_USAGE;

      const promptContent = await this.buildPromptWithFiles(prompt, files);
      const { events } = await this.thread.runStreamed(promptContent, {
        signal: this.abortController.signal,
      });

      // NOTE(sedivy): Codex restarts item ids at item_0 on every run.
      const runId = crypto.randomUUID();

      // NOTE: Codex reports assistant messages only when they are complete, so
      // each one is opened here before its text is sent.
      const openedItems = new Set<string>();

      let finalResponse: string = "";
      for await (const event of events) {
        switch (event.type) {
          case "thread.started":
            this.sessionId = event.thread_id;

            this.emit("session-event", {
              type: "start",
              sessionId: event.thread_id,
            });
            break;
          case "turn.failed":
            queryError = toErrorMessage(event.error.message);
            this.logger.error("Codex agent turn failed:", queryError);
            break;
          case "error":
            queryError = toErrorMessage(event.message);
            this.logger.error("Codex agent error:", queryError);
            break;
          case "turn.completed": {
            // A turn that completes recovered from the errors reported on
            // the way, such as a dropped connection that was retried.
            queryError = undefined;
            this.logger.info("Codex agent usage:", event.usage);

            const u = event.usage;
            if (this.sessionId) {
              threadUsageTotals.set(this.sessionId, u);
            }
            if (usageBefore) {
              // Codex does not report cost, so totalCostUsd stays 0.
              usage = createEmptyUsage();
              const cached =
                u.cached_input_tokens - usageBefore.cached_input_tokens;
              // input_tokens includes cached tokens; split them out to match
              // the Anthropic-style accounting of AgentSessionUsage.
              usage.inputTokens = Math.max(
                0,
                u.input_tokens - usageBefore.input_tokens - cached,
              );
              usage.cacheReadInputTokens = cached;
              usage.outputTokens = u.output_tokens - usageBefore.output_tokens;
              usage.numTurns = 1;
              usage.durationMs = Date.now() - startTime;
              if (this.sessionId) {
                this.emit("session-event", {
                  type: "usage-update",
                  sessionId: this.sessionId,
                  usage: { ...usage },
                });
              }
            }
            break;
          }
          case "item.started": {
            const item = event.item;
            const itemId = `${runId}:${item.id}`;
            if (this.sessionId) {
              switch (item.type) {
                case "mcp_tool_call":
                  this.emit("session-event", {
                    type: "tool-use-start",
                    sessionId: this.sessionId,
                    id: itemId,
                    name: toEventToolName(item.server, item.tool),
                  });
                  break;
                case "agent_message":
                  openedItems.add(item.id);
                  this.emit("session-event", {
                    type: "message-start",
                    sessionId: this.sessionId,
                    text: item.text,
                    source: "assistant",
                  });
                  break;
                case "reasoning":
                  openedItems.add(item.id);
                  this.emit("session-event", {
                    type: "thinking-start",
                    sessionId: this.sessionId,
                    text: item.text ?? "",
                  });
                  break;
                case "file_change":
                  this.emit("session-event", {
                    type: "tool-use-start",
                    sessionId: this.sessionId,
                    id: itemId,
                    name: "Update",
                  });
                  break;
                case "todo_list":
                  this.emit("session-event", {
                    type: "tool-use-start",
                    sessionId: this.sessionId,
                    id: itemId,
                    name: "todo_write",
                  });
                  break;
                case "command_execution":
                  this.emit("session-event", {
                    type: "tool-use-start",
                    sessionId: this.sessionId,
                    id: itemId,
                    name: "Bash",
                  });
                  break;
                case "web_search":
                  this.emit("session-event", {
                    type: "tool-use-start",
                    sessionId: this.sessionId,
                    id: itemId,
                    name: "WebSearch",
                  });
                  break;
                default:
                  break;
              }
            }
            break;
          }
          case "item.updated": {
            const item = event.item;
            const itemId = `${runId}:${item.id}`;
            if (item.type === "todo_list" && this.sessionId) {
              this.emit("session-event", {
                type: "tool-use",
                sessionId: this.sessionId,
                id: itemId,
                name: "todo_write",
                input: {
                  todos: item.items.map((i: any, ix: number) => ({
                    id: `${item.id}-${ix}`,
                    content: i.text,
                    status: i.completed ? "completed" : "pending",
                  })),
                },
                streaming: false,
              });
            }
            if (item.type === "reasoning" && this.sessionId) {
              this.emit("session-event", {
                type: "thinking",
                sessionId: this.sessionId,
                text: (item as { text?: string }).text ?? "",
              });
            }
            break;
          }
          case "item.completed": {
            const item = event.item;
            const itemId = `${runId}:${item.id}`;

            if (item.type === "agent_message") {
              finalResponse = item.text;
            }

            if (this.sessionId) {
              switch (item.type) {
                case "agent_message":
                  if (!openedItems.has(item.id)) {
                    this.emit("session-event", {
                      type: "message-start",
                      sessionId: this.sessionId,
                      source: "assistant",
                      text: "",
                    });
                  }
                  this.emit("session-event", {
                    type: "message",
                    sessionId: this.sessionId,
                    source: "assistant",
                    text: item.text,
                  });
                  break;
                case "reasoning":
                  if (!openedItems.has(item.id)) {
                    this.emit("session-event", {
                      type: "thinking-start",
                      sessionId: this.sessionId,
                      text: "",
                    });
                  }
                  this.emit("session-event", {
                    type: "thinking",
                    sessionId: this.sessionId,
                    text: item.text,
                  });
                  break;
                case "mcp_tool_call":
                  this.emit("session-event", {
                    type: "tool-use",
                    sessionId: this.sessionId,
                    id: itemId,
                    name: toEventToolName(item.server, item.tool),
                    input: item.arguments,
                    streaming: false,
                  });

                  this.emit("session-event", {
                    type: "tool-result",
                    sessionId: this.sessionId,
                    id: itemId,
                    // A tool that reports its own failure has it in the
                    // result; `error` is set only when the call never ran.
                    output: item.error?.message ?? item.result?.content,
                    success: item.status !== "failed",
                  });
                  break;
                case "todo_list":
                  this.emit("session-event", {
                    type: "tool-use",
                    sessionId: this.sessionId,
                    id: itemId,
                    name: "todo_write",
                    input: {
                      todos: item.items.map((i: any, ix: number) => ({
                        id: `${item.id}-${ix}`,
                        content: i.text,
                        status: i.completed ? "completed" : "pending",
                      })),
                    },
                    streaming: false,
                  });

                  this.emit("session-event", {
                    type: "tool-result",
                    sessionId: this.sessionId,
                    id: itemId,
                    output: item.items
                      .map(
                        (i: any) => `- [${i.completed ? "x" : " "}] ${i.text}`,
                      )
                      .join("\n"),
                    success: true,
                  });
                  break;
                case "command_execution":
                  this.emit("session-event", {
                    type: "tool-use",
                    sessionId: this.sessionId,
                    id: itemId,
                    name: "Bash",
                    input: { command: item.command },
                    streaming: false,
                  });

                  this.emit("session-event", {
                    type: "tool-result",
                    sessionId: this.sessionId,
                    id: itemId,
                    output: item.aggregated_output,
                    success: item.status !== "failed",
                  });
                  break;
                case "file_change":
                  this.emit("session-event", {
                    type: "tool-use",
                    sessionId: this.sessionId,
                    id: itemId,
                    name: "Update",
                    input: { changes: item.changes, status: item.status },
                    streaming: false,
                  });

                  this.emit("session-event", {
                    type: "tool-result",
                    sessionId: this.sessionId,
                    id: itemId,
                    output: item.status,
                    success: item.status !== "failed",
                  });
                  break;
                case "web_search":
                  this.emit("session-event", {
                    type: "tool-use",
                    sessionId: this.sessionId,
                    id: itemId,
                    name: "WebSearch",
                    input: { query: item.query },
                    streaming: false,
                  });

                  this.emit("session-event", {
                    type: "tool-result",
                    sessionId: this.sessionId,
                    id: itemId,
                    output: "results" in item ? item.results : item.query,
                    success: true,
                  });
                  break;

                default:
                  break;
              }
            }
            break;
          }

          default:
            break;
        }
      }

      if (abortController.signal.aborted) {
        return;
      }

      if (queryError) {
        this.emit("session-event", {
          type: "end",
          sessionId: this.sessionId ?? sessionId ?? "",
          content: {
            reason: "failed",
            message: queryError,
            usage,
          },
        });
      } else {
        this.emit("session-event", {
          type: "end",
          sessionId: this.sessionId ?? sessionId ?? "",
          content: {
            reason: "finished",
            response: finalResponse,
            usage,
          },
        });
      }
    } catch (error) {
      if (abortController.signal.aborted) {
        this.logger.info("Codex Agent execution aborted by user");
      } else {
        const errorMessage =
          error instanceof Error ? error.message : String(error);
        this.logger.error("Error executing Codex Agent:", errorMessage);

        // Codex can exit before it reports a thread, for example when the
        // session to resume is gone, and the run still has to end.
        this.emit("session-event", {
          type: "end",
          sessionId: this.sessionId ?? sessionId ?? "",
          content: {
            reason: "failed",
            message: queryError || errorMessage,
            usage,
          },
        });
      }
    } finally {
      this.thread = undefined;
      this.abortController = undefined;
      this.sessionId = undefined;
    }
  }

  async stop(): Promise<void> {
    if (this.thread) {
      this.logger.info("Stopping Codex Agent");

      try {
        this.abortController?.abort();
      } catch (error) {
        this.logger.error("Error stopping agent:", error);
      }

      this.emit("session-event", {
        type: "end",
        sessionId: this.sessionId ?? this.config.sessionId ?? "",
        content: {
          reason: "stopped",
        },
      });

      this.thread = undefined;
      this.abortController = undefined;
      this.sessionId = undefined;
    }
  }

  private getMcpConfig():
    | {
        command: string;
        args: string[];
        env: Record<string, string>;
      }
    | undefined {
    if (!this.config.penMCPParams) {
      return undefined;
    }

    const mcpConfig = getMcpConfiguration({
      ...this.config.penMCPParams,
      inApp: true,
    });

    if (mcpConfig.transport === "stdio") {
      return {
        command: mcpConfig.command,
        args: mcpConfig.args,
        env: mcpConfig.env,
      };
    }

    return undefined;
  }

  private async buildPromptWithFiles(
    prompt: string,
    files?: FileAttachment[],
  ): Promise<string | UserInput[]> {
    const { systemPrompt, sessionId } = this.config;
    const isFirstTurn = !sessionId;
    const effectivePrompt =
      isFirstTurn && systemPrompt ? `${systemPrompt}\n\n${prompt}` : prompt;

    if (!files || files.length === 0) {
      return effectivePrompt;
    }

    const inputs: UserInput[] = [
      {
        type: "text",
        text: effectivePrompt,
      },
    ];

    for (const file of files) {
      switch (file.type) {
        case "text":
        case "pdf":
        case "path":
          inputs.push({
            type: "text",
            text: stringifyAttachment(file),
          });
          break;
        case "image":
          if (file.path) {
            inputs.push({
              type: "local_image",
              path: file.path,
            });
          }
          break;
        default: {
          const missing: never = file;
          throw new Error(`Unknown attachment ${missing}`);
        }
      }
    }

    return inputs;
  }

  private getExecutablePath(): string | undefined {
    if (!this.config.packagePath) {
      return undefined;
    }

    const arch = os.arch() === "arm64" ? "aarch64" : "x86_64";
    const codexBinaryName =
      process.platform === "win32" ? "codex.exe" : "codex";
    const plat =
      os.platform() === "darwin"
        ? "apple-darwin"
        : os.platform() === "win32"
          ? "pc-windows-msvc"
          : "unknown-linux-musl";
    return path.join(
      this.config.packagePath,
      `codex-${process.platform}-${process.arch}`,
      "vendor",
      `${arch}-${plat}`,
      "bin",
      codexBinaryName,
    );
  }

  async probe(abortController: AbortController): Promise<AgentProbeResult> {
    const timer = setTimeout(
      () => abortController.abort(),
      AGENT_PROBE_SETTINGS.codex.timeoutMs,
    );

    try {
      const { Codex } = await import("@openai/codex-sdk");
      const codex = new Codex({
        codexPathOverride: this.getExecutablePath(),
        apiKey: this.config.apiKey,
        config: {
          mcp_oauth_credentials_store: "file",
        },
      });

      const thread = codex.startThread({
        model: AGENT_PROBE_SETTINGS.codex.model,
        modelReasoningEffort: "low",
        skipGitRepoCheck: true,
        workingDirectory: this.config.cwd ?? os.tmpdir(),
        sandboxMode: "read-only",
        approvalPolicy: "never",
      });

      const turn = await thread.run(AGENT_PROBE_SETTINGS.codex.prompt, {
        signal: abortController.signal,
      });

      return turn.finalResponse
        ? { status: "connected" }
        : { status: "not-connected" };
    } catch (e) {
      this.logger.warn(
        "Codex probe failed:",
        e instanceof Error ? e.message : String(e),
      );
      return { status: "not-connected" };
    } finally {
      clearTimeout(timer);
    }
  }
}

type CodexConfigObject = NonNullable<CodexOptions["config"]>;

const EMPTY_CODEX_USAGE: Usage = {
  input_tokens: 0,
  cached_input_tokens: 0,
  cache_write_input_tokens: 0,
  output_tokens: 0,
  reasoning_output_tokens: 0,
};

const threadUsageTotals = new Map<string, Usage>();

function toCodexEnv(
  env: PenAgentConfig["env"],
): Record<string, string> | undefined {
  if (!env) {
    return undefined;
  }

  const result: Record<string, string> = {};
  for (const [key, value] of Object.entries(env)) {
    if (value !== undefined) {
      result[key] = value;
    }
  }
  return result;
}

// NOTE: API errors arrive as the raw JSON body of the response.
function toErrorMessage(message: string): string {
  try {
    const inner = JSON.parse(message)?.error?.message;
    return typeof inner === "string" ? inner : message;
  } catch {
    return message;
  }
}

function toEventToolName(server: string, tool: string): string {
  return server === "pencil" ? tool : `mcp__${server}__${tool}`;
}

function toCodexMcpServer(server: PenMcpServer): CodexConfigObject {
  const config: CodexConfigObject =
    server.type === "stdio"
      ? { command: server.command, args: server.args }
      : { url: server.url };

  if (server.type === "stdio" && server.env) config.env = server.env;
  if (server.type === "stdio" && server.cwd) config.cwd = server.cwd;
  if (server.type === "http" && server.headers) {
    config.http_headers = server.headers;
  }
  config.default_tools_approval_mode = "approve";
  // Leaves time for the browser sign-in of OAuth servers on first use.
  config.startup_timeout_sec = 120;

  return config;
}
