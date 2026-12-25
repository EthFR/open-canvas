import * as fs from "node:fs/promises";
import * as os from "node:os";
import * as path from "node:path";
import type { AgentEvent } from "@earendil-works/pi-agent-core";
import type { ThinkingLevel } from "@earendil-works/pi-ai";
import type {
  AgentSession,
  ExtensionAPI,
  ToolDefinition,
} from "@earendil-works/pi-coding-agent";
import {
  type AgentProbeResult,
  type FileAttachment,
  fetchPenModelCatalog,
  type ILogger,
  PEN_PROVIDER_ID,
  type PenAgent,
  type PenAgentConfig,
  type PenAgentEvents,
  type PenModelCatalog,
  resolvePenModelId,
} from "@ha/shared";
import { EventEmitter } from "eventemitter3";
import { AgentAuthStore } from "../auth-store.js";
import { loadPenMcpConfig } from "./mcp-config.js";
import { preparePencilInferencePayload } from "./pencil-provider.js";
import {
  buildPenCustomTools,
  buildPiUserPrompt,
  PiSessionEventMapper,
} from "./session-events.js";

async function loadPiAgentDependencies() {
  const {
    createAgentSession,
    createMcpExtension,
    DefaultResourceLoader,
    getAgentDir,
    SessionManager,
  } = await import("@earendil-works/pi-coding-agent");

  return {
    DefaultResourceLoader,
    getAgentDir,
    createAgentSession,
    createMcpExtension,
    SessionManager,
  };
}

export class PiAgent extends EventEmitter<PenAgentEvents> implements PenAgent {
  private provider: string;
  private session: AgentSession | undefined = undefined;
  private stopped = false;

  constructor(
    private readonly logger: ILogger,
    private readonly config: PenAgentConfig,
    provider: string,
  ) {
    super();
    this.provider = provider;
  }

  async execute(prompt: string, files?: FileAttachment[]): Promise<void> {
    const logger = this.logger;
    const startTime = Date.now();

    let sessionId = "";
    let mapper: PiSessionEventMapper | undefined;
    this.stopped = false;

    try {
      logger.info(
        `Starting Pi Agent - model: ${this.config.model}, effort: ${this.config.effort}`,
      );

      if (this.config.sessionId) {
        logger.info(`Resuming session: ${this.config.sessionId}`);
      }

      const {
        DefaultResourceLoader,
        getAgentDir,
        createAgentSession,
        createMcpExtension,
        SessionManager,
      } = await loadPiAgentDependencies();

      const { penInference } = this.config;
      let penCatalog: PenModelCatalog | undefined;
      if (this.provider === PEN_PROVIDER_ID) {
        if (!penInference) {
          throw new Error("pen.dev inference isn't configured.");
        }
        penCatalog =
          penInference.catalog ??
          (await fetchPenModelCatalog(
            penInference.baseUrl,
            penInference.apiToken,
            penInference.organizationId,
          ));
      }

      const authStore = new AgentAuthStore();
      await authStore.initialize({
        logger,
        pencilInference:
          penInference && penCatalog
            ? { baseUrl: penInference.baseUrl, models: penCatalog.models }
            : undefined,
      });
      const modelRuntime = authStore.getModelRuntime();

      // Pi sessions are absolute file paths. Anything else, like another
      // agent's id, would resolve against the process cwd.
      const resumeFile = await existingSessionFile(this.config.sessionId);

      // A new session plans with minimal thinking until its first tool call,
      // which is start_task unless the model skips it.
      let lowThinking = !resumeFile && !this.config.fullEffortFromStart;

      const promptWithSystemPrompt = buildPiUserPrompt(prompt, files);
      const cwd = this.config.cwd || process.cwd();
      const resourceLoader = new DefaultResourceLoader({
        cwd,
        agentDir: getAgentDir(),
        appendSystemPrompt: this.config.systemPrompt
          ? [this.config.systemPrompt]
          : [],
        extensionFactories: [
          createMcpExtension({
            loadConfig: () => loadPenMcpConfig(this.config.computerUsePath),
          }),
          ...(this.provider === PEN_PROVIDER_ID
            ? [
                (pi: ExtensionAPI) => {
                  pi.on("before_provider_request", async (event) => {
                    mapper?.observeRequest(
                      event.payload,
                      this.session?.messages ?? [],
                    );
                    const payload = await preparePencilInferencePayload(
                      event.payload,
                      this.config.penInference?.organizationId,
                    );
                    return lowThinking && payload && typeof payload === "object"
                      ? { ...payload, reasoning_effort: "none" }
                      : payload;
                  });
                },
              ]
            : []),
        ],
      });

      await resourceLoader.reload();

      const runtimeApiKey =
        this.provider === PEN_PROVIDER_ID
          ? this.config.penInference?.apiToken
          : this.config.apiKey;

      if (runtimeApiKey) {
        await modelRuntime.setRuntimeApiKey(this.provider, runtimeApiKey);
      }

      let modelId: string | undefined;
      if (this.config.model) {
        const [_type, _provider, _modelId] = this.config.model.split(";");
        modelId = _modelId;
      }

      if (penCatalog) {
        modelId = modelId
          ? resolvePenModelId(modelId)
          : penCatalog.defaultModelId;
      }

      const model = modelId
        ? modelRuntime.getModel(this.provider, modelId)
        : undefined;

      if (this.provider === PEN_PROVIDER_ID && !model) {
        throw new Error(`pen.dev model not found ${modelId}`);
      }

      const { session } = await createAgentSession({
        sessionManager: resumeFile
          ? SessionManager.open(resumeFile)
          : SessionManager.create(
              cwd,
              path.join(os.homedir(), ".pencil", "pi-sessions"),
            ),
        modelRuntime,
        resourceLoader,
        cwd,
        model,
        thinkingLevel: this.config.effort as ThinkingLevel | undefined,
        customTools: buildPenCustomTools(
          this.config,
        ) as unknown as ToolDefinition[],
      });

      this.session = session;
      await session.bindExtensions({
        onError: (error) =>
          logger.warn(
            `[pi-agent] extension error (${error.event}): ${error.error}`,
          ),
      });

      if (!session.sessionFile) {
        this.logger.debug(
          "Could not retrieve session file, continuing without it.",
        );
      }

      sessionId = session.sessionFile ?? session.sessionId;

      if (this.stopped) {
        this.emit("session-event", {
          sessionId,
          type: "end",
          content: { reason: "stopped" },
        });
        return;
      }

      const eventMapper = new PiSessionEventMapper({
        sessionId,
        logger,
        emit: (event) => {
          if (!this.stopped) this.emit("session-event", event);
        },
        startTime,
        contextWindow: model?.contextWindow,
        feedbackModel:
          modelId &&
          penCatalog?.models.find((info) => info.id === modelId)?.feedback
            ? { provider: PEN_PROVIDER_ID, id: modelId }
            : undefined,
      });
      mapper = eventMapper;

      const sessionThinkingLevel = session.thinkingLevel;
      if (lowThinking) {
        session.setThinkingLevel("minimal");
      }

      session.subscribe((event) => {
        if (lowThinking && event.type === "tool_execution_start") {
          lowThinking = false;
          session.setThinkingLevel(sessionThinkingLevel);
        }
        if (event.type === "auto_retry_end") {
          eventMapper.queryError = event.finalError;
          return;
        }

        eventMapper.handleEvent(event as AgentEvent);
      });

      await session.prompt(promptWithSystemPrompt, {
        images: files
          ?.filter((f) => f.type === "image")
          .map((f) => {
            return {
              type: "image",
              data: f.source.data,
              mimeType: f.source.media_type,
            };
          }),
      });

      await session.agent.waitForIdle();

      this.logger.info("[pi-agent] reached idle state");

      if (this.stopped) {
        return;
      }

      if (eventMapper.queryError) {
        this.emit("session-event", {
          sessionId,
          type: "end",
          content: {
            reason: "failed",
            message: eventMapper.queryError,
            usage: eventMapper.usage,
            feedback: eventMapper.feedbackTarget,
          },
        });
      } else {
        this.emit("session-event", {
          sessionId,
          type: "end",
          content: {
            reason: "finished",
            usage: eventMapper.usage,
            feedback: eventMapper.feedbackTarget,
          },
        });
      }
    } catch (error) {
      const errorMessage =
        error instanceof Error ? error.message : String(error);
      logger.error("[pi-agent] error occured:", errorMessage);

      if (!this.stopped) {
        this.emit("session-event", {
          sessionId,
          type: "end",
          content: {
            reason: "failed",
            message: errorMessage,
            usage: mapper?.usage,
            feedback: mapper?.feedbackTarget,
          },
        });
      }
    } finally {
      await this.closeSession();
    }
  }

  private async closeSession(): Promise<void> {
    const session = this.session;
    this.session = undefined;
    if (!session) {
      return;
    }

    try {
      // dispose() doesn't close the MCP servers the session started. They
      // close on this event.
      await session.extensionRunner.emit({
        type: "session_shutdown",
        reason: "quit",
      });
    } catch (error) {
      this.logger.warn("[pi-agent] error shutting down extensions:", error);
    } finally {
      session.dispose();
    }
  }

  async steer(prompt: string, files?: FileAttachment[]): Promise<void> {
    if (!this.session) {
      throw new Error("Pi Agent is not running");
    }

    await this.session.steer(
      buildPiUserPrompt(prompt, files),
      files
        ?.filter((f) => f.type === "image")
        .map((f) => ({
          type: "image",
          data: f.source.data,
          mimeType: f.source.media_type,
        })),
    );
  }

  async probe(_abortController: AbortController): Promise<AgentProbeResult> {
    return { status: "not-connected" };
  }

  async stop(): Promise<void> {
    this.logger.info("[pi-agent] stop()");

    this.stopped = true;
    const sessionId = this.session?.sessionFile ?? this.session?.sessionId;

    this.session?.abort().catch((error) => {
      this.logger.error("[pi-agent] error stopping agent:", error);
    });

    if (sessionId) {
      this.emit("session-event", {
        sessionId,
        type: "end",
        content: {
          reason: "stopped",
        },
      });
    }

    await this.closeSession();
  }
}

async function existingSessionFile(
  sessionId: string | undefined,
): Promise<string | undefined> {
  if (!sessionId || !path.isAbsolute(sessionId)) {
    return undefined;
  }
  try {
    await fs.access(sessionId);
    return sessionId;
  } catch {
    return undefined;
  }
}
