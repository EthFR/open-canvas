import type { AgentEvent, AgentMessage } from "@earendil-works/pi-agent-core";
import { toolSchemas } from "@ha/mcp/schemas";
import type {
  AgentSessionEvent,
  AgentSessionUsage,
  FileAttachment,
  ILogger,
  InProcessToolResult,
  PenAgentConfig,
  PenFeedbackTarget,
} from "@ha/shared";
import { getTurnIndex } from "@woov/rl-sdk";
import { stringifyAttachment, toolOutputFromContent } from "../util.js";

const MIN_TIME_BETWEEN_BATCH_DESIGN_MS = 500;

function toPencilToolEventName(toolName: string): string {
  return toolName.startsWith("mcp__pencil__")
    ? toolName
    : `mcp__pencil__${toolName}`;
}

function getToolResultText(result: InProcessToolResult): string {
  return result.content
    .filter((content) => content.type === "text")
    .map((content) => content.text)
    .join("\n");
}

export function buildPiUserPrompt(
  prompt: string,
  files?: FileAttachment[],
): string {
  const fs = files
    ?.filter((f) => f.type === "text" || f.type === "pdf" || f.type === "path")
    .map((f) => stringifyAttachment(f));
  return `${fs && fs.length > 0 ? `${fs.join("\n\n")}\n\n` : ""}${prompt}`;
}

export interface PencilCustomTool {
  name: string;
  label: string;
  description: string;
  parameters: unknown;
  execute: (
    toolCallId: string,
    params: unknown,
  ) => Promise<{
    content: InProcessToolResult["content"];
    details: Record<string, unknown>;
  }>;
}

export function buildPenCustomTools(
  config: PenAgentConfig,
): PencilCustomTool[] {
  return Object.values(toolSchemas)
    .filter((schema) => !config.disallowedTools?.includes(schema.name))
    .map((schema) => ({
      name: schema.name,
      label:
        (schema as { annotations?: { title?: string } }).annotations?.title ??
        schema.name,
      description: schema.description,
      parameters: schema.inputSchema,
      execute: async (toolCallId: string, params: unknown) => {
        const result = await config.inProcessToolHandler(
          schema.name,
          (params ?? {}) as Record<string, unknown>,
          toolCallId,
        );

        if (result.isError) {
          throw new Error(getToolResultText(result) || "Tool call failed");
        }

        return {
          content: result.content,
          details: result.structuredContent ?? {},
        };
      },
    }));
}

export interface FeedbackModel {
  provider: string;
  id: string;
}

// Pi leaves failed replies out of the requests it sends, so the provider
// never stored them.
function isServedReply(message: AgentMessage, model: FeedbackModel): boolean {
  return (
    message.role === "assistant" &&
    message.provider === model.provider &&
    message.model === model.id &&
    message.stopReason !== "error" &&
    message.stopReason !== "aborted" &&
    message.responseId !== undefined
  );
}

export class PiSessionEventMapper {
  usage: AgentSessionUsage | undefined;
  queryError: string | undefined;

  private feedbackConversationId: string | undefined;
  private readonly feedbackTurnIndexes: number[] = [];
  private nextTurnIndex: number | undefined;

  private readonly batchDesignCalls = new Map<
    number,
    { input: string; id: string }
  >();
  private accText = "";
  private accThinking = "";
  private lastBatchDesignSent = Date.now();

  constructor(
    private readonly options: {
      sessionId: string;
      logger: ILogger;
      emit: (event: AgentSessionEvent) => void;
      startTime: number;
      contextWindow?: number;
      /** Set when the run's replies can be rated. */
      feedbackModel?: FeedbackModel;
    },
  ) {}

  /** The run's rateable replies, once one has been served. */
  get feedbackTarget(): PenFeedbackTarget | undefined {
    if (!this.feedbackConversationId || this.feedbackTurnIndexes.length === 0) {
      return undefined;
    }
    return {
      conversationId: this.feedbackConversationId,
      turnIndexes: [...this.feedbackTurnIndexes],
    };
  }

  /**
   * Called with each request body before it is sent, and the session's
   * messages so far. The body is what the provider stores, so turns are
   * counted from it rather than from the transcript.
   */
  observeRequest(payload: unknown, messages: readonly AgentMessage[]): void {
    const model = this.options.feedbackModel;
    if (!model || !payload || typeof payload !== "object") {
      return;
    }
    const requestMessages = (payload as { messages?: unknown }).messages;
    if (!Array.isArray(requestMessages)) {
      return;
    }
    // The turn the reply to this request will be.
    this.nextTurnIndex = getTurnIndex(
      [...requestMessages, { role: "assistant", content: "" }],
      requestMessages.length,
    );
    if (!this.feedbackConversationId) {
      const first = messages.find((message) => isServedReply(message, model));
      if (first?.role === "assistant") {
        this.feedbackConversationId = first.responseId;
      }
    }
  }

  handleEvent(event: AgentEvent): void {
    const { sessionId, logger, emit, startTime, contextWindow } = this.options;

    switch (event.type) {
      case "agent_start":
        emit({ sessionId, type: "start" });
        break;
      case "agent_end":
        // TBD
        break;
      case "turn_start":
      case "turn_end":
        break;
      case "message_start":
        this.accText = "";
        this.accThinking = "";
        break;
      case "message_update":
        switch (event.assistantMessageEvent.type) {
          case "text_start":
            this.accText = "";
            emit({
              sessionId,
              type: "message-start",
              source: "assistant",
              text: "",
            });
            break;
          case "text_delta":
            this.accText += event.assistantMessageEvent.delta;
            emit({
              sessionId,
              type: "message",
              source: "assistant",
              text: this.accText,
            });
            break;
          case "text_end":
            emit({
              sessionId,
              type: "message",
              source: "assistant",
              text: event.assistantMessageEvent.content,
            });
            break;
          case "thinking_start":
            this.accThinking = "";
            emit({
              sessionId,
              type: "thinking-start",
              text: this.accThinking,
            });
            break;
          case "thinking_delta":
            this.accThinking += event.assistantMessageEvent.delta;
            emit({
              sessionId,
              type: "thinking",
              text: this.accThinking,
            });
            break;
          case "thinking_end":
            emit({
              sessionId,
              type: "thinking",
              text: event.assistantMessageEvent.content,
            });
            break;
          case "toolcall_start": {
            const message = event.assistantMessageEvent;
            const content = message.partial.content[message.contentIndex];

            if (content && content.type === "toolCall") {
              emit({
                sessionId,
                type: "tool-use-start",
                id: content.id,
                name: toPencilToolEventName(content.name),
              });

              if (content.name === "execute") {
                this.batchDesignCalls.set(message.contentIndex, {
                  input: "",
                  id: content.id,
                });
              }
            }

            break;
          }
          case "toolcall_delta": {
            const message = event.assistantMessageEvent;
            const content = message.partial.content[message.contentIndex];

            if (
              content &&
              content.type === "toolCall" &&
              content.name === "execute"
            ) {
              const call = this.batchDesignCalls.get(message.contentIndex);
              const now = Date.now();
              const partialInput = content.arguments.input;

              if (
                call &&
                typeof partialInput === "string" &&
                partialInput.length > call.input.length &&
                now - this.lastBatchDesignSent >
                  MIN_TIME_BETWEEN_BATCH_DESIGN_MS
              ) {
                const newInput = partialInput.slice(call.input.length);

                call.input = partialInput;

                emit({
                  sessionId,
                  type: "tool-use",
                  id: content.id,
                  name: toPencilToolEventName(content.name),
                  input: {
                    uri: content.arguments.uri,
                    description: content.arguments.description,
                    input: newInput,
                  },
                  streaming: true,
                });

                this.lastBatchDesignSent = now;
              }
            }
            break;
          }
          case "toolcall_end": {
            const message = event.assistantMessageEvent;
            const content = message.partial.content[message.contentIndex];

            if (
              content &&
              content.type === "toolCall" &&
              content.name === "execute"
            ) {
              const call = this.batchDesignCalls.get(message.contentIndex);

              if (!call) {
                break;
              }

              const fullInput =
                typeof content.arguments.input === "string"
                  ? content.arguments.input
                  : "";
              const newInput = fullInput.slice(call.input.length);

              call.input = fullInput;

              emit({
                sessionId,
                type: "tool-use",
                id: content.id,
                name: toPencilToolEventName(content.name),
                input: {
                  uri: content.arguments.uri,
                  description: content.arguments.description,
                  input: newInput,
                },
                streaming: true,
              });

              this.batchDesignCalls.delete(message.contentIndex);
            }
            break;
          }
        }
        break;
      case "message_end":
        if (event.message.role === "assistant") {
          this.queryError = event.message.errorMessage;

          const model = this.options.feedbackModel;
          if (
            model &&
            this.nextTurnIndex !== undefined &&
            isServedReply(event.message, model)
          ) {
            this.feedbackConversationId ??= event.message.responseId;
            this.feedbackTurnIndexes.push(this.nextTurnIndex);
          }
          this.nextTurnIndex = undefined;

          const u = event.message.usage;
          if (u) {
            const acc = (this.usage ??= {
              inputTokens: 0,
              outputTokens: 0,
              cacheCreationInputTokens: 0,
              cacheReadInputTokens: 0,
              numTurns: 0,
              totalCostUsd: 0,
              durationMs: 0,
            });

            acc.inputTokens += u.input;
            acc.outputTokens += u.output;
            acc.cacheCreationInputTokens += u.cacheWrite;
            acc.cacheReadInputTokens += u.cacheRead;
            acc.numTurns += 1;
            acc.totalCostUsd += u.cost.total;
            acc.durationMs = Date.now() - startTime;
            acc.contextTokens = u.input + u.cacheRead + u.cacheWrite + u.output;
            acc.contextWindow = contextWindow;

            emit({ sessionId, type: "usage-update", usage: { ...acc } });
          }
        }
        break;
      case "tool_execution_start":
        emit({
          sessionId,
          type: "tool-use",
          id: event.toolCallId,
          name: toPencilToolEventName(event.toolName),
          input: event.args,
          streaming: false,
        });
        break;
      case "tool_execution_end": {
        let output = event.result;

        if (Array.isArray(event.result?.content)) {
          output = toolOutputFromContent(event.result.content);
        }

        emit({
          sessionId,
          type: "tool-result",
          id: event.toolCallId,
          output,
          success: !event.isError,
        });
        break;
      }
      default:
        logger.debug("[pi-agent] unhandled event:", event.type);
        break;
    }
  }
}
