import { existsSync } from "node:fs";
import * as os from "node:os";
import * as path from "node:path";
import {
  type EffortLevel as ClaudeSdkEffortLevel,
  createSdkMcpServer,
  importSessionToStore,
  listSessions,
  type McpSdkServerConfigWithInstance,
  type McpServerConfig,
  type Options,
  type PermissionResult,
  type Query,
  query,
  type SDKUserMessage,
  type SdkMcpToolDefinition,
} from "@anthropic-ai/claude-agent-sdk";
import type { ContentBlockParam } from "@anthropic-ai/sdk/resources/messages";
import { toolSchemas } from "@ha/mcp";
import {
  AGENT_SKILL_FOLDERS,
  type AgentProbeResult,
  type AgentSessionUsage,
  type FileAttachment,
  type ILogger,
  type PenAgent,
  type PenAgentConfig,
  type PenAgentEvents,
  SHARED_SKILL_FOLDER,
  START_TASK_TOOL,
} from "@ha/shared";
import type { CallToolResult } from "@modelcontextprotocol/sdk/types";
import { EventEmitter } from "eventemitter3";
import { jsonrepair } from "jsonrepair";
import { fromJSONSchema } from "zod/v4";
import { loadPenMcpServers, type PenMcpServer } from "../pi/mcp-config.js";
import { AGENT_PROBE_SETTINGS } from "../types.js";
import { addUsage, createEmptyUsage, stringifyAttachment } from "../util.js";
import { PencilSessionStore } from "./session-store.js";

// Claude writes a larger tool result to a file and returns only its path, so
// the model never reads the guides.
const GUIDE_TOOLS = new Set<string>([START_TASK_TOOL, "read_skill"]);
const GUIDE_RESULT_MAX_CHARS = 200_000;

class UserMessageChannel implements AsyncIterable<SDKUserMessage> {
  private buffered: SDKUserMessage[] = [];
  private waiting: ((message: SDKUserMessage | undefined) => void) | undefined;
  closed = false;

  push(message: SDKUserMessage): void {
    if (this.closed) return;
    if (this.waiting) {
      const resolve = this.waiting;
      this.waiting = undefined;
      resolve(message);
    } else {
      this.buffered.push(message);
    }
  }

  close(): void {
    this.closed = true;
    const resolve = this.waiting;
    this.waiting = undefined;
    resolve?.(undefined);
  }

  async *[Symbol.asyncIterator](): AsyncIterator<SDKUserMessage> {
    while (true) {
      const next = this.buffered.shift();
      if (next) {
        yield next;
        continue;
      }
      if (this.closed) return;
      const message = await new Promise<SDKUserMessage | undefined>(
        (resolve) => {
          this.waiting = resolve;
        },
      );
      if (!message) return;
      yield message;
    }
  }
}

export class ClaudeAgent
  extends EventEmitter<PenAgentEvents>
  implements PenAgent
{
  private agentQuery: Query | undefined;
  private sessionId: string | undefined;
  private abortController: AbortController | undefined;
  private sessionStore: PencilSessionStore;
  private input: UserMessageChannel | undefined;
  private lowEffortUntilFirstTool = false;
  private pendingSteerUuids = new Set<string>();

  constructor(
    private readonly logger: ILogger,
    private readonly config: PenAgentConfig,
  ) {
    super();

    this.sessionStore = new PencilSessionStore(logger);
  }

  async execute(prompt: string, files?: FileAttachment[]): Promise<void> {
    // Some stored conversations have the id with a leading slash, which
    // `claude --resume` rejects.
    const sessionId = this.config.sessionId?.replace(/^\/+/, "") || undefined;
    await this.run(prompt, files, sessionId, true, undefined);
  }

  private async run(
    prompt: string,
    files: FileAttachment[] | undefined,
    sessionId: string | undefined,
    retryAuthFailure: boolean,
    priorUsage: AgentSessionUsage | undefined,
  ): Promise<void> {
    const { systemPrompt } = this.config;

    this.sessionId = sessionId;
    const abortController = new AbortController();
    this.abortController = abortController;

    let queryError: string | undefined;
    // Another Claude Code process refreshing the shared login revokes the
    // token this process holds. A new process reads the current one.
    let retryAfterAuthFailure = false;
    let resultError: string | undefined;
    let finalUsage: AgentSessionUsage | undefined;
    let runningUsage: AgentSessionUsage | undefined;

    const totalUsage = () => {
      const usage = finalUsage ?? runningUsage;
      return usage ? addUsage(priorUsage, usage) : priorUsage;
    };

    const shouldRetryAuth = () =>
      retryAuthFailure &&
      queryError === "authentication_failed" &&
      this.sessionId != null;

    try {
      this.logger.info(`Starting Claude Agent session: ${sessionId}`);

      if (files && files.length > 0) {
        this.logger.info(`Processing ${files.length} file attachment(s)`);
      }

      const resumed = sessionId
        ? await this.resolveResume(sessionId)
        : undefined;

      const priorSessionCostUsd =
        resumed && sessionId
          ? await this.sessionStore.lastCostUsd(sessionId)
          : 0;

      const newSession = !resumed;
      this.lowEffortUntilFirstTool =
        newSession && !this.config.fullEffortFromStart;
      const disallowedTools = newSession
        ? this.config.disallowedTools?.filter(
            (name) => name !== START_TASK_TOOL,
          )
        : this.config.disallowedTools;

      const allowedToolNames = Object.keys(toolSchemas)
        .filter((name) => !disallowedTools?.includes(name))
        .map((name) => `mcp__pencil__${name}`);
      const userMcpServers = loadPenMcpServers(
        this.logger,
        this.config.computerUsePath,
      );

      const options: Options = {
        model:
          this.config.model === "custom-model" ? undefined : this.config.model,
        pathToClaudeCodeExecutable: this.getExecutablePath(),
        env: this.config.env,
        cwd: resumed?.cwd ?? this.config.cwd,
        sessionStore: resumed?.legacyStorage ? undefined : this.sessionStore,
        resume: resumed ? sessionId : undefined,
        stderr: (data: string) => {
          this.logger.debug("Agent stderr:", data);
        },
        settingSources: ["local", "project", "user"],
        mcpServers: {
          ...Object.fromEntries(
            userMcpServers.map((server) => [
              server.name,
              toClaudeMcpServer(server),
            ]),
          ),
          pencil: this.getMcpServer(disallowedTools),
        },
        maxTurns: this.config.maxTurns || 500,
        allowedTools: [
          "AskUserQuestion",
          "WebSearch",
          "WebFetch",
          ...allowedToolNames,
          ...userMcpServers.map((server) => `mcp__${server.name}`),
        ],
        disallowedTools: ["Agent"],
        skills: "all",
        strictMcpConfig: true,
        systemPrompt: {
          type: "preset",
          preset: "claude_code",
          append: systemPrompt,
        },
        abortController: this.abortController,
        thinking: { type: "adaptive", display: "summarized" },
        permissionMode: this.config.permissionMode,
        includePartialMessages: this.config.includePartialMessages,
        // A new session plans at low effort until its first tool call, which
        // is start_task unless the model skips it.
        ...(!this.lowEffortUntilFirstTool
          ? { effort: this.config.effort as ClaudeSdkEffortLevel | undefined }
          : {
              settings: { effortLevel: "low" },
              hooks: {
                PreToolUse: [
                  {
                    hooks: [
                      async () => {
                        await this.restoreEffort();
                        return {};
                      },
                    ],
                  },
                ],
              },
            }),
        canUseTool: async (
          toolName,
          input,
          options,
        ): Promise<PermissionResult> => {
          this.logger.info("Claude permission request", toolName);

          if (toolName === "AskUserQuestion") {
            return {
              behavior: "allow",
              updatedInput: input,
            };
          }

          // Auto-allow file access inside the current working directory, skill
          // directories.
          if (
            input.file_path &&
            this.isAllowedPath(toolName, input.file_path as string)
          ) {
            return {
              behavior: "allow",
              updatedInput: input,
            };
          }

          if (
            options.blockedPath &&
            this.isAllowedPath(toolName, options.blockedPath)
          ) {
            return {
              behavior: "allow",
              updatedInput: input,
            };
          }

          const result = await new Promise<"allow" | "switch-to-auto" | "deny">(
            (resolve) => {
              if (this.sessionId) {
                this.emit("session-event", {
                  type: "permission-request",
                  sessionId: this.sessionId,
                  name: toolName,
                  input: input as Record<string, unknown>,
                  resolve: resolve,
                });
              }
            },
          );

          if (result === "allow") {
            return {
              behavior: "allow",
              updatedInput: input,
            };
          }

          if (result === "switch-to-auto") {
            await this.agentQuery?.setPermissionMode("auto");
            return {
              behavior: "allow",
              updatedInput: input,
            };
          }

          return {
            behavior: "deny",
            message: "User denied permission",
          };
        },
      };

      const input = new UserMessageChannel();
      this.input = input;
      this.pendingSteerUuids.clear();
      input.push(this.buildUserMessage(prompt, files));

      this.agentQuery = query({
        prompt: input,
        options,
      });

      const batchDesignCalls = new Map<
        number,
        {
          uri?: string;
          description: string;
          input: string;
          acc: string;
          id: string;
        }
      >();

      const spawnAgentCalls = new Map<
        number,
        {
          uri?: string;
          config: object[];
          acc: string;
          id: string;
          index: number;
        }
      >();

      /** Assistant reply text blocks (streamed via text_delta). */
      const assistantTextByIndex = new Map<number, { acc: string }>();
      /** Extended thinking blocks (streamed via thinking_delta). */
      const extendedThinkingByIndex = new Map<number, { acc: string }>();

      let finalResponse: string = "";
      let lastRequestTokens: number | undefined;
      let lastRequestId: string | undefined;
      let lastRequestUsage: RequestUsage | undefined;
      const runStartTime = Date.now();
      let finished = false;

      for await (const message of this.agentQuery) {
        if (abortController.signal.aborted) break;

        // Handle user messages that contain tool_result content blocks
        if (message.type === "user" && message.message?.content) {
          if (typeof message.message.content !== "string") {
            for (const content of message.message.content) {
              if (content.type === "tool_result" && content.tool_use_id) {
                if (this.sessionId) {
                  this.emit("session-event", {
                    type: "tool-result",
                    sessionId: this.sessionId,
                    id: content.tool_use_id,
                    output: content.content,
                    success: !(content.is_error || false),
                  });
                }
              }
            }
          }
        }

        const fromSubagent =
          "parent_tool_use_id" in message && message.parent_tool_use_id != null;

        if (
          message.type === "assistant" &&
          message.message?.usage &&
          !fromSubagent
        ) {
          const request = toRequestUsage(message.message.usage);
          lastRequestTokens =
            request.inputTokens +
            request.cacheReadInputTokens +
            request.cacheCreationInputTokens +
            request.outputTokens;

          const acc = (runningUsage ??= createEmptyUsage());
          // One request arrives as a message per content block, and each
          // repeats the usage of the request.
          if (message.message.id === lastRequestId && lastRequestUsage) {
            addRequestUsage(acc, lastRequestUsage, -1);
          } else {
            acc.numTurns += 1;
          }
          addRequestUsage(acc, request, 1);
          lastRequestId = message.message.id;
          lastRequestUsage = request;
          acc.durationMs = Date.now() - runStartTime;
          acc.contextTokens = lastRequestTokens;
          if (this.sessionId) {
            this.emit("session-event", {
              type: "usage-update",
              sessionId: this.sessionId,
              usage: addUsage(priorUsage, { ...acc }),
            });
          }
        }

        // Handle assistant text streaming and tool use
        if (message.type === "assistant" && message.message?.content) {
          for (const content of message.message.content) {
            if (this.sessionId) {
              if (content.type === "tool_use" && content.name) {
                this.emit("session-event", {
                  type: "tool-use",
                  sessionId: this.sessionId,
                  id: content.id,
                  name: content.name,
                  input: content.input,
                  streaming: false,
                });
              } else if (fromSubagent) {
                // Of a subagent only the tool calls belong to this chat.
              } else if (content.type === "text") {
                this.emit("session-event", {
                  type: "message",
                  sessionId: this.sessionId,
                  source: "assistant",
                  text: content.text,
                });
              } else if (
                content.type === "thinking" &&
                content.thinking !== ""
              ) {
                this.emit("session-event", {
                  type: "thinking",
                  sessionId: this.sessionId,
                  text: content.thinking,
                });
              }
            }
          }
        }

        if (message.type === "system" && message.subtype === "init") {
          this.logger.debug("Session initialized:", message.session_id);

          this.sessionId = message.session_id;

          this.emit("session-event", {
            type: "start",
            sessionId: message.session_id,
          });
        }

        if (message.type === "stream_event" && !fromSubagent) {
          if (
            message.event.type === "content_block_start" &&
            message.event.content_block.type === "tool_use" &&
            message.event.content_block.name === "mcp__pencil__execute"
          ) {
            batchDesignCalls.set(message.event.index, {
              description: "",
              input: "",
              acc: "",
              id: message.event.content_block.id,
            });
          }

          if (
            message.event.type === "content_block_start" &&
            message.event.content_block.type === "tool_use"
          ) {
            if (this.sessionId) {
              this.emit("session-event", {
                type: "tool-use-start",
                sessionId: this.sessionId,
                id: message.event.content_block.id,
                name: message.event.content_block.name,
              });
            }
          }

          if (
            message.event.type === "content_block_start" &&
            message.event.content_block.type === "tool_use" &&
            message.event.content_block.name === "mcp__pencil__spawn_agents"
          ) {
            spawnAgentCalls.set(message.event.index, {
              config: [],
              acc: "",
              id: message.event.content_block.id,
              index: 0,
            });
          }

          if (
            message.event.type === "content_block_start" &&
            message.event.content_block.type === "text"
          ) {
            assistantTextByIndex.set(message.event.index, {
              acc: message.event.content_block.text,
            });

            if (this.sessionId) {
              this.emit("session-event", {
                type: "message-start",
                sessionId: this.sessionId,
                source: "assistant",
                text: message.event.content_block.text,
              });
            }
          }

          if (
            message.event.type === "content_block_start" &&
            message.event.content_block.type === "thinking"
          ) {
            extendedThinkingByIndex.set(message.event.index, {
              acc:
                (message.event.content_block as { thinking?: string })
                  .thinking ?? "",
            });

            if (this.sessionId) {
              this.emit("session-event", {
                type: "thinking-start",
                sessionId: this.sessionId,
                text: message.event.content_block.thinking,
              });
            }
          }

          if (message.event.type === "content_block_stop") {
            const call = spawnAgentCalls.get(message.event.index);

            if (call) {
              const newConfigs = call.config.slice(
                call.index,
                call.config.length,
              );

              if (this.sessionId) {
                this.emit("session-event", {
                  type: "tool-use",
                  sessionId: this.sessionId,
                  id: call.id,
                  name: "mcp__pencil__spawn_agents",
                  input: {
                    uri: call.uri!,
                    config: newConfigs,
                  },
                  streaming: true,
                });
              }

              spawnAgentCalls.delete(message.event.index);
            }
          }

          if (message.event.type === "content_block_stop") {
            batchDesignCalls.delete(message.event.index);
            assistantTextByIndex.delete(message.event.index);
            extendedThinkingByIndex.delete(message.event.index);
          }

          if (
            message.event.type === "content_block_delta" &&
            message.event.delta.type === "input_json_delta" &&
            batchDesignCalls.has(message.event.index)
          ) {
            const call = batchDesignCalls.get(message.event.index);

            if (!call) {
              continue;
            }

            call.acc += message.event.delta.partial_json;

            const parsed = completePartialBatchDesign(call.acc);
            const inputGrew =
              !!parsed?.input && parsed.input.length > call.input.length;
            const descriptionGrew =
              !!parsed?.description &&
              parsed.description.length > call.description.length;

            if (parsed && (inputGrew || descriptionGrew)) {
              const newInput = inputGrew
                ? parsed.input!.slice(call.input.length)
                : "";

              call.uri = parsed.uri;
              call.input = parsed.input ?? call.input;
              call.description = parsed.description ?? call.description;

              if (this.sessionId) {
                this.emit("session-event", {
                  type: "tool-use",
                  sessionId: this.sessionId,
                  id: call.id,
                  name: "mcp__pencil__execute",
                  input: {
                    uri: parsed.uri,
                    description: call.description,
                    input: newInput,
                  },
                  streaming: true,
                });
              }
            }
          }

          if (
            message.event.type === "content_block_delta" &&
            message.event.delta.type === "input_json_delta" &&
            spawnAgentCalls.has(message.event.index)
          ) {
            const call = spawnAgentCalls.get(message.event.index);

            if (!call) {
              continue;
            }

            call.acc += message.event.delta.partial_json;

            const parsed = completePartialSpawnAgents(call.acc);

            if (parsed?.config) {
              const newConfigs = [];
              for (let i = call.config.length; i < parsed.config.length; ++i) {
                newConfigs.push(parsed.config[i]);
              }

              call.uri = parsed.uri;
              call.config = parsed?.config;

              if (call.config.length > call.index + 1) {
                const newConfigs = call.config.slice(
                  call.index,
                  call.config.length - 1,
                );

                call.index += newConfigs.length;

                if (this.sessionId) {
                  this.emit("session-event", {
                    type: "tool-use",
                    sessionId: this.sessionId,
                    id: call.id,
                    name: "mcp__pencil__spawn_agents",
                    input: {
                      uri: parsed.uri,
                      config: newConfigs,
                    },
                    streaming: true,
                  });
                }
              }
            }
          }

          if (
            message.event.type === "content_block_delta" &&
            message.event.delta.type === "text_delta"
          ) {
            const textBlock = assistantTextByIndex.get(message.event.index);

            if (!textBlock) {
              continue;
            }

            textBlock.acc += message.event.delta.text;

            const mainText = Array.from(assistantTextByIndex.values())
              .map((m) => m.acc)
              .join("\n\n");

            if (this.sessionId) {
              this.emit("session-event", {
                type: "message",
                source: "assistant",
                sessionId: this.sessionId,
                text: mainText,
              });
            }
          }

          if (
            message.event.type === "content_block_delta" &&
            message.event.delta.type === "thinking_delta"
          ) {
            const delta = message.event.delta as { thinking?: string };
            const piece = delta.thinking ?? "";
            let block = extendedThinkingByIndex.get(message.event.index);
            if (!block) {
              block = { acc: "" };
              extendedThinkingByIndex.set(message.event.index, block);
            }

            block.acc += piece;

            const fullThinking = Array.from(extendedThinkingByIndex.values())
              .map((m) => m.acc)
              .join("\n\n");

            if (fullThinking !== "") {
              if (this.sessionId) {
                this.emit("session-event", {
                  type: "thinking",
                  sessionId: this.sessionId,
                  text: fullThinking,
                });
              }
            }
          }
        }

        if (
          message.type === "assistant" &&
          message.message.type === "message" &&
          !fromSubagent
        ) {
          this.logger.debug("Agent message:", message.message.content);

          queryError = message.error;

          for (const content of message.message.content) {
            if (content.type === "text") {
              finalResponse = content.text;
            }
          }
        }

        if (
          (message.type === "assistant" || message.type === "stream_event") &&
          message.user_message_uuid
        ) {
          this.pendingSteerUuids.delete(message.user_message_uuid);
        }

        if (message.type === "result") {
          for (const uuid of message.user_message_uuids ?? []) {
            this.pendingSteerUuids.delete(uuid);
          }
          if (
            !message.queued_turn_count &&
            (this.pendingSteerUuids.size === 0 || !message.user_message_uuids)
          ) {
            this.pendingSteerUuids.clear();
            input.close();
            finished = true;
          }

          resultError =
            message.subtype === "success" || !message.is_error
              ? undefined
              : message.subtype === "error_max_turns"
                ? message.subtype
                : message.errors.join("\n") || message.subtype;

          const mainModelUsage = Object.values(message.modelUsage ?? {}).sort(
            (a, b) =>
              b.inputTokens +
              b.cacheReadInputTokens -
              (a.inputTokens + a.cacheReadInputTokens),
          )[0];

          // A run has a result per turn. Their tokens are those of the turn,
          // their cost is the total of the session.
          const done = (finalUsage ??= createEmptyUsage());
          if (message.usage) {
            addRequestUsage(done, toRequestUsage(message.usage), 1);
          }
          done.numTurns += message.num_turns ?? 0;
          done.durationMs += message.duration_ms ?? 0;
          const sessionCostUsd = message.total_cost_usd ?? 0;
          done.totalCostUsd =
            sessionCostUsd >= priorSessionCostUsd
              ? sessionCostUsd - priorSessionCostUsd
              : sessionCostUsd;
          done.contextTokens = lastRequestTokens;
          done.contextWindow = mainModelUsage?.contextWindow;

          // The CLI stays alive for as long as a background shell such as a
          // dev server runs, so the run ends here and not with the process.
          if (finished) break;
        }
      }

      if (abortController.signal.aborted) {
        return;
      }

      const usage = totalUsage();
      const failure = queryError ?? resultError;
      if (queryError && shouldRetryAuth()) {
        retryAfterAuthFailure = true;
      } else if (failure) {
        this.emit("session-event", {
          type: "end",
          sessionId: this.sessionId ?? "",
          content: {
            reason: "failed",
            message: failure,
            usage,
          },
        });
      } else {
        this.emit("session-event", {
          type: "end",
          sessionId: this.sessionId ?? "",
          content: {
            reason: "finished",
            response: finalResponse,
            usage,
          },
        });
      }
    } catch (error) {
      if (abortController.signal.aborted) {
        this.logger.info("Claude Agent execution aborted by user");
      } else if (shouldRetryAuth()) {
        retryAfterAuthFailure = true;
      } else {
        const errorMessage =
          error instanceof Error ? error.message : String(error);
        this.logger.error("Error executing Claude Agent:", errorMessage);

        this.emit("session-event", {
          type: "end",
          sessionId: this.sessionId ?? "",
          content: {
            reason: "failed",
            message: queryError || errorMessage,
            usage: totalUsage(),
          },
        });
      }
    } finally {
      this.input?.close();
      this.input = undefined;
      this.pendingSteerUuids.clear();
      this.agentQuery?.close();
      this.agentQuery = undefined;
      this.abortController = undefined;
    }

    if (retryAfterAuthFailure) {
      this.logger.warn(
        `Claude authentication failed mid-run, resuming session ${this.sessionId}`,
      );
      await this.run(
        "Your previous turn was interrupted by an authentication error that is now resolved. Continue where you left off.",
        undefined,
        this.sessionId,
        false,
        totalUsage(),
      );
    }
  }

  async steer(prompt: string, files?: FileAttachment[]): Promise<void> {
    if (!this.input || this.input.closed || !this.agentQuery) {
      throw new Error("Claude Agent is not running");
    }

    const message = this.buildUserMessage(prompt, files);
    if (message.uuid) {
      this.pendingSteerUuids.add(message.uuid);
    }
    this.input.push(message);
  }

  async stop(): Promise<void> {
    if (!this.abortController) {
      return;
    }

    this.logger.info("Stopping Claude Agent");

    try {
      this.input?.close();
      this.abortController.abort();
    } catch (error) {
      this.logger.error("Error stopping agent:", error);
    }

    this.emit("session-event", {
      type: "end",
      sessionId: this.sessionId ?? "",
      content: {
        reason: "stopped",
      },
    });

    this.input = undefined;
    this.agentQuery = undefined;
    this.abortController = undefined;
  }

  /**
   * How to resume a stored session, or undefined when it no longer exists and
   * the run starts a new one.
   */
  private async resolveResume(
    sessionId: string,
  ): Promise<{ cwd?: string; legacyStorage?: boolean } | undefined> {
    if (await this.sessionStore.has(sessionId)) {
      return {};
    }

    // Backward compatibility: this session predates the custom store and
    // still lives in the SDK's cwd-keyed `~/.claude/projects` storage.
    // `listSessions()` searches every project dir regardless of cwd, so
    // we can find it and migrate it into our store before resuming.
    const legacy = (await listSessions()).find(
      (s) => s.sessionId === sessionId,
    );
    if (!legacy) {
      this.logger.info(
        `Session id (${sessionId}) not found, starting new session.`,
      );
      return undefined;
    }

    try {
      await importSessionToStore(sessionId, this.sessionStore);
      return {};
    } catch (err) {
      this.logger.warn(
        "Failed to migrate session into store, resuming from legacy storage:",
        err instanceof Error ? err.message : String(err),
      );
      if (legacy.cwd && !existsSync(legacy.cwd)) {
        throw new Error("Cannot resume session, try again or start a new one.");
      }
      return { cwd: legacy.cwd, legacyStorage: true };
    }
  }

  private async restoreEffort(): Promise<void> {
    if (!this.lowEffortUntilFirstTool) {
      return;
    }
    this.lowEffortUntilFirstTool = false;
    await this.agentQuery
      ?.applyFlagSettings({
        effortLevel:
          (this.config.effort as ClaudeSdkEffortLevel | undefined) ?? null,
      })
      .catch((error) =>
        this.logger.warn("Failed to restore Claude effort:", error),
      );
  }

  private isAllowedPath(toolName: string, filePath: string): boolean {
    if (this.config.cwd && isPathInside(filePath, this.config.cwd)) {
      return true;
    }

    if (toolName !== "Read") {
      return false;
    }

    return [
      ".pencil/skills",
      SHARED_SKILL_FOLDER,
      ...Object.values(AGENT_SKILL_FOLDERS).map((folders) => folders.home),
    ].some((folder) => isPathInside(filePath, path.join(os.homedir(), folder)));
  }

  private getMcpServer(
    disallowedTools: string[] | undefined,
  ): McpSdkServerConfigWithInstance {
    const tools: SdkMcpToolDefinition[] = Object.values(toolSchemas)
      .filter((schema) => !disallowedTools?.includes(schema.name))
      .map((schema) => ({
        name: schema.name,
        description: schema.description,
        inputSchema: fromJSONSchema(
          schema.inputSchema as Parameters<typeof fromJSONSchema>[0],
        ) as any,
        annotations: schema.annotations,
        _meta: GUIDE_TOOLS.has(schema.name)
          ? { "anthropic/maxResultSizeChars": GUIDE_RESULT_MAX_CHARS }
          : undefined,
        handler: async (
          args: Record<string, unknown>,
          extra: any,
        ): Promise<CallToolResult> => {
          const name = schema.name;
          const toolCallId = extra._meta["claudecode/toolUseId"];
          return this.config.inProcessToolHandler(name, args, toolCallId);
        },
      }));

    return createSdkMcpServer({
      name: "pencil",
      tools,
      alwaysLoad: true,
    });
  }

  private buildUserMessage(
    prompt: string,
    files?: FileAttachment[],
  ): SDKUserMessage {
    const params: ContentBlockParam[] = [];
    for (const f of files ?? []) {
      switch (f.type) {
        case "image":
          params.push({ type: "image", source: f.source });
          break;
        case "text":
        case "path":
          params.push({ type: "text", text: stringifyAttachment(f) });
          break;
        case "pdf":
          params.push({
            type: "document",
            title: f.name,
            source: {
              type: "base64",
              media_type: "application/pdf",
              data: f.data,
            },
          });
          break;
        default: {
          const missing: never = f;
          throw new Error(`Unknown attachment ${missing}`);
        }
      }
    }

    return {
      type: "user",
      uuid: crypto.randomUUID(),
      message: {
        role: "user",
        content: [...params, { text: prompt, type: "text" }],
      },
      session_id: this.sessionId ?? "",
      parent_tool_use_id: null,
    };
  }

  private getExecutablePath(): string | undefined {
    if (this.config.executablePath) {
      return this.config.executablePath;
    }

    return this.config.packagePath
      ? path.join(
          this.config.packagePath,
          `claude-agent-sdk-${process.platform}-${process.arch}`,
          "claude",
        )
      : undefined;
  }

  async probe(abortController: AbortController): Promise<AgentProbeResult> {
    const timer = setTimeout(
      () => abortController.abort(),
      AGENT_PROBE_SETTINGS.claude.timeoutMs,
    );

    try {
      const q = query({
        prompt: AGENT_PROBE_SETTINGS.claude.prompt,
        options: {
          model: AGENT_PROBE_SETTINGS.claude.model,
          pathToClaudeCodeExecutable: this.getExecutablePath(),
          env: this.config.env,
          settingSources: ["local", "project", "user"],
          mcpServers: {},
          strictMcpConfig: true,
          tools: [],
          persistSession: false,
          maxTurns: 1,
          systemPrompt: "Reply briefly.",
          abortController,
        },
      });

      for await (const message of q) {
        if (message.type === "result") {
          return message.subtype === "success" && !message.is_error
            ? { status: "connected" }
            : { status: "not-connected" };
        }
      }
      return { status: "not-connected" };
    } catch (e) {
      this.logger.warn(
        "Claude probe failed:",
        e instanceof Error ? e.message : String(e),
      );
      return { status: "not-connected" };
    } finally {
      clearTimeout(timer);
    }
  }
}

type RequestUsage = Pick<
  AgentSessionUsage,
  | "inputTokens"
  | "outputTokens"
  | "cacheCreationInputTokens"
  | "cacheReadInputTokens"
>;

function toRequestUsage(usage: {
  input_tokens?: number | null;
  output_tokens?: number | null;
  cache_creation_input_tokens?: number | null;
  cache_read_input_tokens?: number | null;
}): RequestUsage {
  return {
    inputTokens: usage.input_tokens ?? 0,
    outputTokens: usage.output_tokens ?? 0,
    cacheCreationInputTokens: usage.cache_creation_input_tokens ?? 0,
    cacheReadInputTokens: usage.cache_read_input_tokens ?? 0,
  };
}

function addRequestUsage(
  total: AgentSessionUsage,
  usage: RequestUsage,
  sign: 1 | -1,
): void {
  total.inputTokens += sign * usage.inputTokens;
  total.outputTokens += sign * usage.outputTokens;
  total.cacheCreationInputTokens += sign * usage.cacheCreationInputTokens;
  total.cacheReadInputTokens += sign * usage.cacheReadInputTokens;
}

function completePartialBatchDesign(
  str: string,
): { uri?: string; description?: string; input?: string } | undefined {
  const uri = extractJsonStringFieldPrefix(str, "uri");
  const description = extractJsonStringFieldPrefix(str, "description");
  const input = extractJsonStringFieldPrefix(str, "input");

  if (!uri && !description && !input) {
    return undefined;
  }

  return {
    uri: uri?.value,
    description: description?.value,
    input: input?.value,
  };
}

function completePartialSpawnAgents(
  str: string,
): { uri: string; config?: object[] } | undefined {
  try {
    let res = str.slice(0);
    res = jsonrepair(res);
    const parsed = JSON.parse(res);

    // Validate parsed input to avoid returning data with incorrect type.
    if (parsed.config && !Array.isArray(parsed.config)) {
      return undefined;
    }

    return parsed;
  } catch (_err: any) {
    return undefined;
  }
}

// Reads the stable decoded prefix of a JSON string field from Claude's partial
// tool-call JSON. It scans the raw string and stops before incomplete escapes,
// then uses JSON.parse for normal JSON string decoding.
function extractJsonStringFieldPrefix(
  source: string,
  key: string,
): { value: string; complete: boolean } | undefined {
  const match = new RegExp(`"${escapeRegExp(key)}"\\s*:\\s*"`).exec(source);
  if (!match) {
    return undefined;
  }

  let index = match.index + match[0].length;
  let rawValue = "";

  while (index < source.length) {
    const char = source[index++];

    if (char === '"') {
      return { value: JSON.parse(`"${rawValue}"`), complete: true };
    }

    if (char !== "\\") {
      rawValue += char;
      continue;
    }

    if (index >= source.length) {
      break;
    }

    const escapeStart = index - 1;
    const escaped = source[index++];
    if (escaped === "u") {
      const hex = source.slice(index, index + 4);
      if (!/^[0-9A-Fa-f]{4}$/.test(hex)) {
        break;
      }
      index += 4;
    }
    rawValue += source.slice(escapeStart, index);
  }

  return { value: JSON.parse(`"${rawValue}"`), complete: false };
}

function escapeRegExp(value: string): string {
  return value.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}

function isPathInside(childPath: string, parentPath: string): boolean {
  const relative = path.relative(parentPath, childPath);
  return !relative.startsWith("..") && !path.isAbsolute(relative);
}

function toClaudeMcpServer(server: PenMcpServer): McpServerConfig {
  switch (server.type) {
    case "stdio":
      return {
        type: "stdio",
        command: server.command,
        args: server.args,
        env: server.env,
      };
    case "http":
      return { type: "http", url: server.url, headers: server.headers };
  }
}
