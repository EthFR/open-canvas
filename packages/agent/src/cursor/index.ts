import * as os from "node:os";
import {
  Agent,
  Cursor,
  configureCursorSdk,
  type McpServerConfig,
  type Run,
  type SDKAgent,
} from "@cursor/sdk";
import { toolSchemas } from "@ha/mcp";
import {
  type AgentProbeResult,
  type AgentSessionUsage,
  bytesToBase64,
  CURSOR_MODEL_PREFIX,
  type FileAttachment,
  type ILogger,
  type InProcessToolResult,
  isModelNameSupported,
  type PenAgent,
  type PenAgentConfig,
  type PenAgentEvents,
  type SupportedModel,
} from "@ha/shared";
import { EventEmitter } from "eventemitter3";
import { loadPenMcpServers, type PenMcpServer } from "../pi/mcp-config.js";
import { AGENT_PROBE_SETTINGS } from "../types.js";
import { stringifyAttachment, toolOutputFromContent } from "../util.js";

type SDKImage = { data: string; mimeType: string };

const PENCIL_TOOL_NAMES = new Set(Object.keys(toolSchemas));

export class CursorAgent
  extends EventEmitter<PenAgentEvents>
  implements PenAgent
{
  private agent: SDKAgent | undefined = undefined;
  private run: Run | undefined = undefined;
  private sessionId: string | undefined;
  private streamedBatchDesignLen = new Map<string, number>();

  constructor(
    private readonly logger: ILogger,
    private readonly config: PenAgentConfig,
  ) {
    super();
  }

  private streamBatchDesignDelta(
    id: string,
    fullInput: string,
    uri: string | undefined,
    description?: string,
  ): boolean {
    if (!this.sessionId) return false;
    const sent = this.streamedBatchDesignLen.get(id) ?? 0;
    if (fullInput.length <= sent) return false;

    this.streamedBatchDesignLen.set(id, fullInput.length);
    this.emit("session-event", {
      type: "tool-use",
      sessionId: this.sessionId,
      id,
      name: "mcp__pencil__execute",
      input: { uri, description, input: fullInput.slice(sent) },
      streaming: true,
    });
    return true;
  }

  async execute(prompt: string, files?: FileAttachment[]): Promise<void> {
    const { sessionId } = this.config;

    let queryError: string | undefined;

    try {
      this.logger.info("Starting Cursor Agent");

      if (sessionId) {
        this.logger.info(`Resuming session: ${sessionId}`);
      }

      const options = {
        apiKey: this.config.apiKey,
        model: { id: this.getModelId() },
        local: {
          cwd: this.config.cwd,
          customTools: this.getCustomTools(),
          settingSources: ["all"],
        },
        mcpServers: Object.fromEntries(
          loadPenMcpServers(this.logger, this.config.computerUsePath).map(
            (server) => [server.name, toCursorMcpServer(server)],
          ),
        ),
      } as Parameters<typeof Agent.create>[0];

      configureCursorSdk({
        local: { useHttp1ForAgent: this.config.useHttp1 ?? null },
      });

      this.agent = sessionId
        ? await Agent.resume(sessionId, options)
        : await Agent.create(options);

      this.sessionId = this.agent.agentId;

      this.emit("session-event", {
        type: "start",
        sessionId: this.sessionId,
      });

      let currentBlock: "none" | "text" | "thinking" = "none";
      let accText = "";
      let accThinking = "";
      let finalResponse = "";

      const message = this.buildMessage(prompt, files);
      const startedToolCalls = new Set<string>();
      const closeBlock = () => {
        if (currentBlock === "text" && accText) {
          finalResponse = accText;
        }
        currentBlock = "none";
      };

      this.streamedBatchDesignLen.clear();

      const ensureToolStart = (id: string, name: string) => {
        if (startedToolCalls.has(id)) return;
        startedToolCalls.add(id);

        // A tool call interrupts the text/thinking stream.
        closeBlock();

        this.emit("session-event", {
          type: "tool-use-start",
          sessionId: this.sessionId!,
          id,
          name,
        });
      };

      this.run = await this.agent.send(message, {
        onDelta: ({ update }) => {
          if (!this.sessionId) return;

          switch (update.type) {
            case "text-delta": {
              if (currentBlock !== "text") {
                accText = "";
                currentBlock = "text";
                this.emit("session-event", {
                  type: "message-start",
                  sessionId: this.sessionId,
                  source: "assistant",
                  text: "",
                });
              }
              accText += update.text;
              this.emit("session-event", {
                type: "message",
                sessionId: this.sessionId,
                source: "assistant",
                text: accText,
              });
              break;
            }
            case "thinking-delta": {
              if (currentBlock !== "thinking") {
                accThinking = "";
                currentBlock = "thinking";
                this.emit("session-event", {
                  type: "thinking-start",
                  sessionId: this.sessionId,
                  text: "",
                });
              }
              accThinking += update.text;
              this.emit("session-event", {
                type: "thinking",
                sessionId: this.sessionId,
                text: accThinking,
              });
              break;
            }
            case "tool-call-started":
              closeBlock();
              break;
            case "partial-tool-call": {
              const tc = update.toolCall;
              if (tc.type !== "mcp" || tc.args.toolName !== "execute") {
                break;
              }
              const id = update.callId;
              const name = toEventToolName(tc.args.toolName);
              ensureToolStart(id, name);

              const args = tc.args.args as
                | { uri?: string; description?: string; input?: string }
                | undefined;
              const full = typeof args?.input === "string" ? args.input : "";
              this.streamBatchDesignDelta(
                id,
                full,
                args?.uri,
                args?.description,
              );
              break;
            }
            default:
              break;
          }
        },
      });

      for await (const event of this.run.stream()) {
        if (!this.sessionId) {
          this.sessionId = event.agent_id;
        }

        switch (event.type) {
          case "assistant": {
            for (const block of event.message.content) {
              if (block.type === "text") {
                finalResponse = block.text;
              }
            }
            break;
          }
          case "tool_call": {
            // Cursor wraps MCP / custom-tool calls: `event.name` is "mcp" and
            // the real tool + input live in `event.args` ({ toolName, args }).
            const { rawName, input } = unwrapToolCall(event);
            const name = toEventToolName(rawName);

            if (event.status === "running") {
              // Emits tool-use-start once (a no-op if streaming already did).
              ensureToolStart(event.call_id, name);

              // The settled, non-streaming tool-use carries the full input; the
              // batch-design processor dedupes against what streaming sent.
              this.emit("session-event", {
                type: "tool-use",
                sessionId: this.sessionId,
                id: event.call_id,
                name,
                input,
                streaming: false,
              });
            } else {
              const { output, success } = unwrapToolResult(event.result);

              this.emit("session-event", {
                type: "tool-use",
                sessionId: this.sessionId,
                id: event.call_id,
                name,
                input,
                streaming: false,
              });

              this.emit("session-event", {
                type: "tool-result",
                sessionId: this.sessionId,
                id: event.call_id,
                output,
                success: event.status !== "error" && success,
              });
            }
            break;
          }
          case "status": {
            if (event.status === "ERROR") {
              queryError = event.message ?? "Cursor agent error";
              this.logger.error("[cursor-agent] error status:", queryError);
            }
            break;
          }
          default:
            break;
        }
      }

      closeBlock();

      if (this.run?.status === "error") {
        queryError = queryError ?? "Cursor agent run failed";
      }

      const usage = this.toUsage();

      if (queryError) {
        this.emit("session-event", {
          type: "end",
          sessionId: this.sessionId,
          content: { reason: "failed", message: queryError, usage },
        });
      } else {
        this.emit("session-event", {
          type: "end",
          sessionId: this.sessionId,
          content: { reason: "finished", response: finalResponse, usage },
        });
      }
    } catch (error) {
      const errorMessage =
        error instanceof Error ? error.message : String(error);
      this.logger.error("Error executing Cursor Agent:", errorMessage);

      if (this.sessionId) {
        this.emit("session-event", {
          type: "end",
          sessionId: this.sessionId,
          content: { reason: "failed", message: queryError || errorMessage },
        });
      }
    } finally {
      void this.agent?.close();

      this.run = undefined;
      this.agent = undefined;
      this.sessionId = undefined;
    }
  }

  async stop(): Promise<void> {
    if (!this.run && !this.agent) {
      return;
    }

    this.logger.info("Stopping Cursor Agent");

    try {
      await this.run?.cancel();
    } catch (error) {
      this.logger.error("Error stopping Cursor agent:", error);
    }

    if (this.sessionId) {
      this.emit("session-event", {
        type: "end",
        sessionId: this.sessionId,
        content: { reason: "stopped" },
      });
    }

    void this.agent?.close();

    this.run = undefined;
    this.agent = undefined;
    this.sessionId = undefined;
  }

  async probe(abortController: AbortController): Promise<AgentProbeResult> {
    const timer = setTimeout(
      () => abortController.abort(),
      AGENT_PROBE_SETTINGS.cursor.timeoutMs,
    );

    try {
      const { Agent, configureCursorSdk } = await import("@cursor/sdk");

      configureCursorSdk({
        local: { useHttp1ForAgent: this.config.useHttp1 ?? null },
      });

      const result = await Agent.prompt(AGENT_PROBE_SETTINGS.cursor.prompt, {
        apiKey: this.config.apiKey,
        model: { id: AGENT_PROBE_SETTINGS.cursor.model },
        local: { cwd: this.config.cwd ?? os.tmpdir() },
      });

      return result.status === "finished"
        ? { status: "connected" }
        : { status: "not-connected" };
    } catch (e) {
      this.logger.warn(
        "Cursor probe failed:",
        e instanceof Error ? e.message : String(e),
      );
      return { status: "not-connected" };
    } finally {
      clearTimeout(timer);
    }
  }

  private getModelId(): string | undefined {
    const model = this.config.model;

    if (!model) {
      return undefined;
    }

    return model.startsWith(CURSOR_MODEL_PREFIX)
      ? model.slice(CURSOR_MODEL_PREFIX.length)
      : model;
  }

  private buildMessage(
    prompt: string,
    files?: FileAttachment[],
  ): string | { text: string; images?: SDKImage[] } {
    const { systemPrompt, sessionId } = this.config;
    const isFirstTurn = !sessionId;

    const textParts: string[] = [];
    if (isFirstTurn && systemPrompt) {
      textParts.push(systemPrompt);
    }
    const images: SDKImage[] = [];
    for (const file of files ?? []) {
      switch (file.type) {
        case "text":
        case "pdf":
        case "path":
          textParts.push(stringifyAttachment(file));
          break;
        case "image":
          images.push({
            data: file.source.data,
            mimeType: file.source.media_type,
          });
          break;
        default: {
          const missing: never = file;
          throw new Error(`Unknown attachment ${missing}`);
        }
      }
    }
    textParts.push(prompt);

    const text = textParts.join("\n\n");

    return images.length > 0 ? { text, images } : text;
  }

  private getCustomTools(): Record<string, unknown> {
    const tools: Record<string, unknown> = {};

    for (const schema of Object.values(toolSchemas)) {
      if (this.config.disallowedTools?.includes(schema.name)) {
        continue;
      }

      tools[schema.name] = {
        description: schema.description,
        inputSchema: schema.inputSchema,
        execute: async (
          args: Record<string, unknown>,
          context: { toolCallId?: string },
        ) => {
          if (schema.name === "execute" && context.toolCallId) {
            const input = args as {
              uri?: string;
              description?: string;
              input?: string;
              edits?: unknown;
            };
            if (typeof input.input === "string") {
              this.streamBatchDesignDelta(
                context.toolCallId,
                input.input,
                input.uri,
                input.description,
              );
            } else if (input.edits === undefined) {
              return {
                content: [
                  {
                    type: "text",
                    text: "either `input` or `edits` is required for `execute`",
                  },
                ],
                isError: true,
              };
            }
          }

          const result = await this.config.inProcessToolHandler(
            schema.name,
            args,
            context.toolCallId,
          );

          return {
            content: result.content,
            isError: result.isError,
            structuredContent: result.structuredContent,
          };
        },
      };
    }

    return tools;
  }

  private toUsage(): AgentSessionUsage | undefined {
    const usage = this.run?.usage;
    if (!usage) {
      return undefined;
    }

    return {
      inputTokens: usage.inputTokens,
      outputTokens: usage.outputTokens,
      cacheCreationInputTokens: usage.cacheWriteTokens,
      cacheReadInputTokens: usage.cacheReadTokens,
      numTurns: 0,
      totalCostUsd: 0,
      durationMs: this.run?.durationMs ?? 0,
    };
  }
}

export async function listCursorModels(
  apiKey: string,
): Promise<SupportedModel[]> {
  const models = await Cursor.models.list({ apiKey });

  return models
    .filter((model) => isModelNameSupported(model.displayName))
    .map((model) => ({
      id: `${CURSOR_MODEL_PREFIX}${model.id}`,
      displayName: model.displayName,
      description: model.description,
    }))
    .sort((a, b) => a.displayName.localeCompare(b.displayName));
}

function toEventToolName(name: string): string {
  const base = name.split("/").pop()?.split("__").pop() ?? name;
  return PENCIL_TOOL_NAMES.has(base) ? `mcp__pencil__${base}` : name;
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null;
}

function cursorImageDataToBase64(data: unknown): string | undefined {
  if (typeof data === "string") return data;

  let bytes: Uint8Array | undefined;
  if (data instanceof Uint8Array) {
    bytes = data;
  } else if (data instanceof ArrayBuffer) {
    bytes = new Uint8Array(data);
  } else if (isRecord(data)) {
    // A Uint8Array that survived JSON serialization: keys are exactly 0..n-1.
    const values = Object.values(data);
    if (
      Object.keys(data).every((key, index) => key === String(index)) &&
      values.every((value) => typeof value === "number")
    ) {
      bytes = Uint8Array.from(values as number[]);
    }
  }

  return bytes && bytes.length > 0 ? bytesToBase64(bytes) : undefined;
}

function normalizeCursorToolContent(
  content: unknown[],
): InProcessToolResult["content"] {
  const normalized: InProcessToolResult["content"] = [];

  for (const item of content) {
    if (!isRecord(item)) continue;

    if (isRecord(item.text) && typeof item.text.text === "string") {
      normalized.push({ type: "text", text: item.text.text });
    }

    if (isRecord(item.image)) {
      const data = cursorImageDataToBase64(item.image.data);
      if (data) {
        normalized.push({
          type: "image",
          data,
          mimeType:
            typeof item.image.mimeType === "string"
              ? item.image.mimeType
              : "image/png",
        });
      }
    }
  }

  return normalized;
}

function unwrapToolCall(event: { name: string; args?: unknown }): {
  rawName: string;
  input: unknown;
} {
  const args = event.args;
  if (isRecord(args) && typeof args.toolName === "string") {
    return { rawName: args.toolName, input: args.args ?? {} };
  }
  return { rawName: event.name, input: args ?? {} };
}

function unwrapToolResult(result: unknown): {
  output: unknown;
  success: boolean;
} {
  if (isRecord(result) && typeof result.status === "string") {
    if (result.status === "error") {
      return { output: result.error, success: false };
    }
    if (result.status === "success" && isRecord(result.value)) {
      const value = result.value;
      if (Array.isArray(value.content)) {
        const content = normalizeCursorToolContent(value.content);
        const output = toolOutputFromContent(content) || value;
        return { output, success: value.isError !== true };
      }
      return { output: value, success: value.isError !== true };
    }
  }
  return { output: result, success: true };
}

function toCursorMcpServer(server: PenMcpServer): McpServerConfig {
  switch (server.type) {
    case "stdio":
      return {
        type: "stdio",
        command: server.command,
        args: server.args,
        env: server.env,
        cwd: server.cwd,
      };
    case "http":
      return { type: "http", url: server.url, headers: server.headers };
  }
}
