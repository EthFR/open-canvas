import {
  type AgentProbeResult,
  type AgentType,
  type AppHost,
  AttachDocumentKind,
  type AttachDocumentRequest,
  DocumentSaveResult,
  type DocumentState,
  type EffortLevel,
  estimateTokensFromChars,
  type FileAttachment,
  getAgentTypeFromModelID,
  type HostSettings,
  type ImportedFile,
  type InProcessToolHandler,
  IPCDisconnectReason,
  type IPCHost,
  Logger,
  type LoginType,
  type MCPTransportInterface,
  OPEN_CANVAS_TOOL,
  type OpenExternalUrlOptions,
  type PenAgent,
  type PenAgentConfig,
  type PenInferenceConfig,
  type PickedFile,
  type PickFilesOptions,
  parseHostSettingsUpdate,
  type RenameFileRequest,
  type ResourceDevice,
  type SavePathOptions,
  type SignInViaWebAccount,
  type SignInViaWebOptions,
  type SignInViaWebProgress,
  START_TASK_TOOL,
  type StatFileResult,
  TOOL_TIMEOUTS_MS,
  type ToolDocument,
  type UserCurrentWorkspace,
} from "@ha/shared";
import { EventEmitter } from "eventemitter3";

const logger = new Logger("ipc:ipc-device-manager");

const unique = (arr: string[]): string[] => [...new Set(arr)];

function moveKey<T>(map: Map<string, T>, from: string, to: string): void {
  const value = map.get(from);
  if (value !== undefined) {
    map.delete(from);
    map.set(to, value);
  }
}

interface PendingDocument {
  resolve: () => void;
  reject: (err: Error) => void;
  timeout: ReturnType<typeof setTimeout>;
}

interface IPCDeviceManagerEvents {
  "mcp-transport-ready": () => void;
  "open-temporary-document": (name: string) => void;
}

export class IPCDeviceManager extends EventEmitter<IPCDeviceManagerEvents> {
  private ipcMap: Map<string, IPCHost> = new Map();
  // Aborting removes exactly the handlers addResource registered, leaving any
  // that other code added to the same IPC host.
  private resourceRegistrations = new Map<string, AbortController>();
  private appPages = new Set<IPCHost>();
  private deviceMap: Map<string, ResourceDevice> = new Map();
  private initializedDocuments: Set<string> = new Set();
  private lastFocusedResource: string | undefined;
  private pendingDocuments: Map<string, PendingDocument[]> = new Map();
  private pencilAgents = new Map<string, PenAgent>();
  private agentStarts = new Map<string, Promise<PenAgent>>();
  private deviceConversations = new Map<string, string[]>();
  private attachingDevices = new WeakSet<ResourceDevice>();
  private inFlightProbes = new Map<
    AgentType,
    { promise: Promise<AgentProbeResult>; abortController: AbortController }
  >();
  private connectedAgents = new Set<string>();

  constructor(
    private readonly mcpTransport?: MCPTransportInterface,
    private readonly appFolderPath?: string,
    private readonly mcpAppName?: string,
    private readonly createAgent?: (
      type: AgentType,
      config: PenAgentConfig,
    ) => PenAgent,
    // Answers the in-app agents' get_app_state from all of the host's open
    // documents, not only the agent's own.
    private readonly getAppState?: () => string,
    private readonly openFile?: (uri: string) => Promise<string | undefined>,
    private readonly releaseDocument?: (uri: string) => Promise<boolean>,
  ) {
    super();
  }

  waitForDocumentReady(uri: string, timeoutMs = 15000): Promise<void> {
    if (this.initializedDocuments.has(uri)) {
      return Promise.resolve();
    }

    return new Promise((resolve, reject) => {
      const pending: PendingDocument = {
        resolve,
        reject,
        timeout: setTimeout(() => {
          this.removePendingDocument(uri, pending);
          reject(new Error(`Timeout waiting for document: ${uri}`));
        }, timeoutMs),
      };

      const list = this.pendingDocuments.get(uri);
      if (list) {
        list.push(pending);
      } else {
        this.pendingDocuments.set(uri, [pending]);
      }
    });
  }

  private removePendingDocument(uri: string, pending: PendingDocument): void {
    const list = this.pendingDocuments.get(uri);
    if (!list) {
      return;
    }

    const index = list.indexOf(pending);
    if (index !== -1) {
      list.splice(index, 1);
    }
    if (list.length === 0) {
      this.pendingDocuments.delete(uri);
    }
  }

  private settlePendingDocuments(uri: string, error?: Error): void {
    const list = this.pendingDocuments.get(uri);
    if (!list) {
      return;
    }

    this.pendingDocuments.delete(uri);
    for (const pending of list) {
      clearTimeout(pending.timeout);
      if (error) {
        pending.reject(error);
      } else {
        pending.resolve();
      }
    }
  }

  // Pages without a document, like the desktop app's Home, answer the same
  // session and agent requests and receive the same broadcasts.
  addAppPage(ipc: IPCHost, host: AppHost): () => void {
    this.registerAppHandlers(ipc, host);
    this.appPages.add(ipc);
    return () => {
      this.appPages.delete(ipc);
    };
  }

  private registerAppHandlers(
    ipc: IPCHost,
    host: AppHost,
    signal?: AbortSignal,
  ): void {
    ipc.handle(
      "get-session",
      async () => {
        return host.getSession();
      },
      { signal },
    );

    ipc.on(
      "set-session",
      ({ email, token }: { email: string; token: string }) => {
        logger.debug("set-session");

        host.setSession(email, token);

        this.notifyAll("did-sign-in", undefined);
      },
      { signal },
    );

    ipc.handle<undefined, { supported: boolean }>(
      "supports-web-auth-loopback",
      async () => {
        return { supported: host.supportsWebAuthLoopback() };
      },
      { signal },
    );

    ipc.handle<undefined, SignInViaWebAccount | undefined>(
      "prepare-sign-in-via-web",
      async () => host.prepareSignInViaWeb?.(),
      { signal },
    );

    ipc.handle<
      SignInViaWebOptions,
      {
        email: string;
        token: string;
        slug?: string;
        profileUrl?: string;
      }
    >(
      "sign-in-via-web",
      async (options) => {
        logger.debug("sign-in-via-web", options.mode);
        return host.signInViaWeb(options, (progress: SignInViaWebProgress) => {
          ipc.notify<SignInViaWebProgress>(
            "sign-in-via-web-progress",
            progress,
          );
        });
      },
      { signal },
    );

    ipc.on(
      "cancel-sign-in-via-web",
      () => {
        logger.debug("cancel-sign-in-via-web");
        host.cancelSignInViaWeb();
      },
      { signal },
    );

    ipc.handle<any, { timestamp?: number }>(
      "get-last-online-at",
      async () => {
        return { timestamp: host.getLastOnlineAt() };
      },
      { signal },
    );

    ipc.on<{ timestamp: number }>(
      "set-last-online-at",
      ({ timestamp }) => {
        host.setLastOnlineAt(timestamp);
      },
      { signal },
    );

    ipc.handle(
      "get-current-workspace",
      async () => {
        return host.getCurrentWorkspace();
      },
      { signal },
    );

    ipc.on<UserCurrentWorkspace>(
      "set-current-workspace",
      (selection) => {
        logger.debug("set-current-workspace", selection?.slug);

        host.setCurrentWorkspace(selection);
        this.notifyAll("current-workspace-changed", selection);
      },
      { signal },
    );

    // Provide hashed machine id for session identification
    ipc.handle<any, { deviceId?: string }>(
      "get-device-id",
      async () => {
        return {
          deviceId: host.getDeviceId(),
        };
      },
      { signal },
    );
    ipc.handle(
      "agent-probe",
      async ({
        agentType,
      }: {
        agentType: AgentType;
      }): Promise<AgentProbeResult> => {
        logger.debug("agent-probe", { agentType });
        return this.probeAgent(host, agentType);
      },
      { signal },
    );
    ipc.on(
      "sign-out",
      () => {
        host.signOut();

        this.notifyAll("did-sign-out", undefined);
      },
      { signal },
    );

    ipc.on<{ url: string; options?: OpenExternalUrlOptions }>(
      "open-external-url",
      ({ url, options }) => {
        host.openExternalUrl(url, options);
      },
      { signal },
    );

    ipc.handle<void, HostSettings>(
      "get-host-settings",
      async () => {
        return host.getHostSettings?.() ?? {};
      },
      { signal },
    );

    ipc.handle<unknown, void>(
      "set-host-settings",
      async (payload) => {
        if (host.setHostSettings == null || host.getHostSettings == null) {
          throw new Error("This host keeps no settings");
        }

        host.setHostSettings(parseHostSettingsUpdate(payload));
        this.notifyAll("host-settings", host.getHostSettings());
      },
      { signal },
    );
  }

  addResource(ipc: IPCHost, device: ResourceDevice): void {
    logger.debug("addResource:", device.getResourceURI());

    // NOTE: Not kept. Attaching a document changes the device's URI.
    const addedURI = device.getResourceURI();
    this.ipcMap.set(addedURI, ipc);
    this.deviceMap.set(addedURI, device);

    const registrations = new AbortController();
    this.resourceRegistrations.set(addedURI, registrations);
    const { signal } = registrations;

    device.onDocumentStateChanged?.(() => {
      const state = device.getDocumentState();
      if (state) {
        ipc.notify("document-state", state);
      }
    });

    this.registerAppHandlers(ipc, device, signal);

    ipc.handle<string, ArrayBufferLike>(
      "read-file",
      async (fileURI: string): Promise<ArrayBufferLike> => {
        logger.debug("read-file", fileURI);

        const data = await device.readFile(fileURI);

        if (data.length === data.buffer.byteLength) {
          return data.buffer;
        } else {
          return data.buffer.slice(
            data.byteOffset,
            data.byteOffset + data.byteLength,
          );
        }
      },
      { signal },
    );

    ipc.handle<string, string>(
      "read-skill-file",
      async (relativePath: string): Promise<string> => {
        logger.debug("read-skill-file", relativePath);

        return device.readSkillFile(relativePath);
      },
      { signal },
    );

    ipc.handle<string, StatFileResult>(
      "stat-file",
      async (fileURI: string) => {
        logger.debug("stat-file", fileURI);

        return device.statFile(fileURI);
      },
      { signal },
    );

    ipc.handle<RenameFileRequest, void>(
      "rename-file",
      async ({ uri, name }) => {
        logger.debug("rename-file", uri, name);

        return device.rename(uri, name);
      },
      { signal },
    );

    ipc.handle<SavePathOptions, string | undefined>(
      "pick-save-path",
      async (options) => {
        return device.pickSavePath(options);
      },
      { signal },
    );

    ipc.handle<string, string>(
      "get-file-uri-for-path",
      async (filePath: string) => {
        return device.getFileURIForPath(filePath);
      },
      { signal },
    );

    ipc.handle<string, void>(
      "watch-file",
      async (fileURI: string) => {
        logger.debug("watch-file", fileURI);
        device.watchFile(fileURI);
      },
      { signal },
    );

    ipc.handle<string, void>(
      "unwatch-file",
      async (fileURI: string) => {
        logger.debug("unwatch-file", fileURI);
        device.unwatchFile(fileURI);
      },
      { signal },
    );

    ipc.handle<{ uri: string; data: ArrayBufferLike }, void>(
      "write-file",
      async ({ uri, data }) => {
        logger.debug("write-file", uri);

        await device.writeFile(uri, new Uint8Array(data));
      },
      { signal },
    );

    ipc.handle<
      { bytes: ArrayBufferLike; ext: string; name?: string },
      { path: string }
    >(
      "save-temp-file",
      async ({ bytes, ext, name }) => {
        const filePath = await device.saveTempFile(
          new Uint8Array(bytes),
          ext,
          name,
        );
        return { path: filePath };
      },
      { signal },
    );

    ipc.on<{ paths: string[] }>(
      "cleanup-temp-files",
      async ({ paths }) => {
        await device.cleanupTempFiles(paths);
      },
      { signal },
    );

    ipc.on(
      "initialized",
      async () => {
        const resourceURI = device.getResourceURI();
        logger.debug("initialized:", resourceURI);

        if (this.initializedDocuments.has(resourceURI)) {
          ipc.rejectPendingRequests(IPCDisconnectReason.ConnectionLost);
        }

        this.initializedDocuments.add(resourceURI);
        device.editorInitialized?.();

        const state = device.getDocumentState();
        if (state) {
          try {
            ipc.notify("load-document-content", {
              ...device.getLoadDocumentContent(),
              state,
            });
          } catch (err) {
            logger.error("failed to load document content:", err);
          }

          ipc.notify("document-state", state);
        }

        this.settlePendingDocuments(resourceURI);
      },
      { signal },
    );

    ipc.handle<AttachDocumentRequest, DocumentState>(
      "attach-document",
      (request) => this.attachDocument(ipc, device, request),
      { signal },
    );

    ipc.on(
      "file-changed",
      () => {
        device.fileChanged();
      },
      { signal },
    );

    ipc.handle<void, DocumentSaveResult>(
      "save-resource",
      () => {
        return device.saveResource();
      },
      { signal },
    );

    ipc.handle<void, DocumentSaveResult>(
      "editor-crashed",
      async () => {
        if (device.editorCrashed) {
          return device.editorCrashed();
        }

        return DocumentSaveResult.WriteFailed;
      },
      { signal },
    );

    ipc.handle<ImportedFile[], { fileURI: string }[]>(
      "import-files",
      async (files) => {
        logger.debug("import-files", files.map((f) => f.fileName).join(", "));

        return device.importFiles(files);
      },
      { signal },
    );

    ipc.handle<
      { uri: string; kind: ImportedFile["kind"] },
      { fileURI: string; fileContents: ArrayBufferLike }
    >(
      "import-uri",
      async ({ uri, kind }) => {
        logger.debug("import-uri", uri);

        return device.importFileByUri(uri, kind);
      },
      { signal },
    );

    ipc.on<{
      prompt: string;
      modelID: string;
      conversationId: string;
      penInference?: PenInferenceConfig;
      sessionId?: string;
      agentMultiplier?: number;
      parallelMode?: "split" | "side-by-side";
      userMessageExtension?: string;
      permissionMode?: "auto" | "default";
      computerUse?: boolean;
      files?: FileAttachment[];
      subagent?: boolean;
      effort?: EffortLevel;
      fullEffortFromStart?: boolean;
      skillNames?: string[];
    }>(
      "send-prompt",
      async ({
        prompt,
        modelID,
        conversationId,
        penInference,
        sessionId,
        files,
        subagent,
        agentMultiplier,
        parallelMode,
        userMessageExtension,
        permissionMode,
        computerUse,
        effort,
        fullEffortFromStart,
        skillNames,
      }) => {
        logger.debug(
          "send-prompt",
          prompt,
          modelID,
          conversationId,
          sessionId,
          files ? `(${files.length} files)` : "(no files)",
          skillNames,
        );

        const { agentType } = getAgentTypeFromModelID(modelID);

        const starting = this.invokeAgent({
          prompt,
          device,
          modelID,
          agentType,
          conversationId,
          penInference,
          sessionId,
          files,
          subagent,
          agentMultiplier,
          parallelMode,
          userMessageExtension,
          permissionMode,
          computerUse,
          effort,
          fullEffortFromStart,
          skillNames,
        });
        this.agentStarts.set(conversationId, starting);

        const resourceURI = device.getResourceURI();
        this.deviceConversations.set(resourceURI, [
          ...(this.deviceConversations.get(resourceURI) || []),
          conversationId,
        ]);

        try {
          const agent = await starting;
          this.pencilAgents.set(conversationId, agent);
        } catch (error) {
          logger.error(
            `agent failed to start [conversationId:${conversationId}]:`,
            error,
          );

          throw error;
        } finally {
          if (this.agentStarts.get(conversationId) === starting) {
            this.agentStarts.delete(conversationId);
          }
        }
      },
      { signal },
    );

    ipc.handle(
      "agent-stop",
      async ({ conversationId }: { conversationId: string }) => {
        logger.debug("agent-stop", { conversationId });

        const starting = this.agentStarts.get(conversationId);
        const agent = starting
          ? await starting.catch(() => undefined)
          : this.pencilAgents.get(conversationId);
        if (agent) {
          await agent.stop();
          if (this.pencilAgents.get(conversationId) === agent) {
            this.pencilAgents.delete(conversationId);
          }
        }
      },
      { signal },
    );

    ipc.handle(
      "agent-steer",
      async ({
        conversationId,
        prompt,
        files,
        userMessageExtension,
      }: {
        conversationId: string;
        prompt: string;
        files?: FileAttachment[];
        userMessageExtension?: string;
      }): Promise<void> => {
        logger.debug("agent-steer", { conversationId });

        const agent = this.pencilAgents.get(conversationId);
        if (!agent?.steer) {
          throw new Error(`Steering is not supported for this agent`);
        }

        return agent.steer(
          userMessageExtension
            ? `${prompt}\n\n${userMessageExtension}`
            : prompt,
          files,
        );
      },
      { signal },
    );

    ipc.on(
      "open-temporary-document",
      async (type: string) => {
        logger.debug("open-temporary-document", type);

        this.emit("open-temporary-document", type);
      },
      { signal },
    );

    ipc.on<{
      prompt: string;
      model: string | undefined;
      files?: FileAttachment[];
    }>(
      "submit-prompt",
      async ({ prompt, model, files }) => {
        logger.debug("submit-prompt", prompt, model);

        await device.submitPrompt(prompt, model, undefined, files);
      },
      { signal },
    );

    ipc.on(
      "toggle-design-mode",
      () => {
        logger.debug("toggle-design-mode");

        device.toggleDesignMode();
      },
      { signal },
    );

    ipc.on<{ visible: boolean }>(
      "set-left-sidebar-visible",
      ({ visible }) => {
        logger.debug("set-left-sidebar-visible");

        device.setLeftSidebarVisible(visible);
      },
      { signal },
    );

    ipc.on<{ fileURI: string }>(
      "load-file",
      async ({ fileURI }: { fileURI: string }) => {
        const [uri, fragment] = fileURI.split("#", 2);
        device.loadFile(uri);
        if (fragment) {
          try {
            await this.waitForDocumentReady(uri);
            this.ipcMap
              .get(uri)
              ?.notify("reveal-node", decodeURIComponent(fragment));
          } catch (error) {
            logger.warn(`Couldn't reveal ${fragment} in ${uri}`, error);
          }
        }
      },
      { signal },
    );

    ipc.handle<void, string[]>("find-libraries", () => device.findLibraries(), {
      signal,
    });

    ipc.on(
      "turn-into-library",
      async () => {
        logger.debug("turn-into-library");
        await device.turnIntoLibrary();
      },
      { signal },
    );

    ipc.handle<{ multiple: boolean }, string[] | undefined>(
      "browse-libraries",
      async ({ multiple }) => {
        return device.browseLibraries(multiple);
      },
      { signal },
    );

    ipc.handle<PickFilesOptions, PickedFile[]>(
      "pick-files",
      async (options) => {
        return device.pickFiles(options);
      },
      { signal },
    );

    ipc.handle<
      void,
      | { supported: false }
      | { supported: true; cancelled: boolean; directoryPath?: string }
    >(
      "pick-snapshot-extract-directory",
      async () => {
        const result = await device.pickSnapshotExtractDirectory();

        return { supported: true, ...result };
      },
      { signal },
    );

    ipc.handle<
      {
        destinationDir: string;
        entries: { relativePath: string; data: Uint8Array<ArrayBufferLike> }[];
        rootPenRelativePath: string;
      },
      { supported: false } | { supported: true; rootFilePath: string }
    >(
      "write-snapshot-import",
      async (payload) => {
        const result = await device.writeSnapshotImport(
          payload.destinationDir,
          payload.entries,
          payload.rootPenRelativePath,
        );

        return { supported: true, ...result };
      },
      { signal },
    );
  }

  async stopAllAgents(): Promise<void> {
    logger.debug("stopAllAgents()");

    for (const [, agent] of this.pencilAgents) {
      await agent.stop();
    }
  }

  probeAgent(device: AppHost, agentType: AgentType): Promise<AgentProbeResult> {
    const existing = this.inFlightProbes.get(agentType);

    if (existing) {
      existing.abortController.abort();
      this.inFlightProbes.delete(agentType);
    }

    const abortController = new AbortController();
    const probe = this.runAgentProbe(
      device,
      agentType,
      abortController,
    ).finally(() => {
      this.inFlightProbes.delete(agentType);
    });

    this.inFlightProbes.set(agentType, { promise: probe, abortController });
    return probe;
  }

  private async runAgentProbe(
    device: AppHost,
    agentType: AgentType,
    abortController: AbortController,
  ): Promise<AgentProbeResult> {
    if (!this.createAgent) {
      throw new Error("Agents are not supported by this host");
    }

    if (agentType === "claude") {
      const externalClaudeLogins: readonly LoginType[] = [
        "aws-bedrock",
        "google-vertex",
        "microsoft-foundry",
        "custom",
      ];

      if (
        externalClaudeLogins.includes(
          device.getAgentLoginType?.("claude") ?? "subscription",
        )
      ) {
        // Bedrock/Vertex/Foundry/Custom each need a user-supplied model id and
        // external SDK auth we can't exercise blindly; skip the live probe.
        return { status: "external-config" };
      }
    }

    const agent = this.createAgent(agentType, {
      packagePath: device.getAgentPackagePath(agentType),
      executablePath: device.getAgentExecutablePath?.(agentType),
      apiKey: device.getAgentApiKey(agentType),
      useHttp1: device.getAgentUseHttp1?.(agentType),
      env: device.getAgentEnv(agentType),
      inProcessToolHandler: async () => ({
        isError: false,
        content: [
          {
            type: "text",
            text: "OK",
          },
        ],
      }),
    });

    return agent.probe(abortController);
  }

  async invokeAgent(obj: {
    prompt: string;
    device: ResourceDevice;
    agentType: AgentType;
    conversationId: string;
    penInference?: PenInferenceConfig;
    modelID?: string;
    sessionId?: string;
    files?: FileAttachment[];
    disallowedTools?: string[];
    subagent?: boolean;
    agentMultiplier?: number;
    parallelMode?: "split" | "side-by-side";
    userMessageExtension?: string;
    permissionMode?: "auto" | "default";
    computerUse?: boolean;
    effort?: EffortLevel;
    fullEffortFromStart?: boolean;
    skillNames?: string[];
  }): Promise<PenAgent> {
    const {
      prompt,
      device,
      modelID,
      agentType,
      conversationId,
      penInference,
      sessionId,
      files,
      disallowedTools,
      subagent,
      agentMultiplier,
      parallelMode,
      userMessageExtension,
      permissionMode,
      computerUse,
      effort,
      fullEffortFromStart,
      skillNames,
    } = obj;

    if (
      !this.createAgent ||
      this.appFolderPath === undefined ||
      this.mcpAppName === undefined ||
      this.getAppState == null
    ) {
      throw new Error("Agents are not supported by this host");
    }

    const getAppState = this.getAppState;

    const ipc = this.ipcMap.get(device.getResourceURI());
    if (!ipc) {
      throw new Error(`IPC not found for resource: ${device.getResourceURI()}`);
    }

    logger.debug(
      `invokeAgent with conversationId: ${conversationId}, sessionId: ${sessionId}`,
    );

    const enableSpawnAgents =
      agentMultiplier !== undefined && agentMultiplier > 1;
    const disallowedToolsBySubagent = subagent
      ? ["get_app_state", "spawn_agents"]
      : [];
    const disabledBrowserTool = device.supportsWebsiteImport?.()
      ? "browser"
      : "import_website";
    const disabledCommentsTools =
      device.supportsComments?.() === false ? ["comments"] : [];

    const finalPrompt = await getUserPrompt(
      ipc,
      prompt,
      conversationId,
      sessionId == null,
      getAppState,
      agentMultiplier,
      userMessageExtension,
      parallelMode,
    );

    // Only a new session loads its context, where start_task also opens the
    // canvas. Later turns of a chat without a canvas can still open one.
    const enableStartTask = !sessionId;
    const enableOpenCanvas =
      !enableStartTask && device.getDocumentState() === undefined;
    const finalDisallowedTools = [
      ...(!enableStartTask ? [START_TASK_TOOL] : []),
      ...(!enableOpenCanvas ? [OPEN_CANVAS_TOOL] : []),
      ...(disallowedTools || []),
      ...disallowedToolsBySubagent,
      ...(!enableSpawnAgents ? ["spawn_agents"] : []),
      disabledBrowserTool,
      ...disabledCommentsTools,
    ];

    let finalFiles = files ?? [];
    let externalSkillChars = 0;
    if (skillNames && skillNames.length > 0) {
      const skillFiles = await device.getSkills(skillNames, agentType);
      finalFiles = [...finalFiles, ...skillFiles];
      externalSkillChars = skillFiles.reduce(
        (sum, f) => (f.type === "text" ? sum + f.content.length : sum),
        0,
      );
    }

    const systemPrompt = await getSystemPrompt(device);
    const skillDocsChars = systemPrompt.length + externalSkillChars;
    const injectedPromptChars = finalPrompt.length - prompt.length;

    const inProcessToolHandler: InProcessToolHandler = async (
      toolName,
      input,
      toolUseID,
    ) => {
      logger.debug("in-process MCP tool call", {
        conversationId,
        toolName,
        input,
        toolUseID,
      });

      try {
        if (toolName === "get_app_state") {
          return {
            isError: false,
            content: [{ type: "text", text: getAppState() }],
          };
        }

        const uri = toolDocumentURI(device, input as ToolDocument);
        const toolCallIPC = uri ? await this.resolveToolIPC(uri) : ipc;
        if (!toolCallIPC) {
          return {
            isError: true,
            content: [
              {
                type: "text",
                text: `Could not open ${JSON.stringify(uri)}. Pass the URI of an existing .pen document, or ${JSON.stringify(device.getResourceURI())} for the current document.`,
              },
            ],
          };
        }

        const resp: { success: boolean; result: any; error: any } =
          await toolCallIPC.request(
            toolName.replaceAll("_", "-"),
            {
              conversationId,
              id: toolUseID,
              ...input,
            },
            TOOL_TIMEOUTS_MS[toolName],
          );

        // TODO(gellert): better tool response handling.
        if (!resp.success) {
          logger.warn(
            `agent tool ${toolName} (${toolUseID}) returned an error [conversationId:${conversationId}]:`,
            resp.error,
          );

          return {
            isError: true,
            content: [
              {
                type: "text",
                text: resp.error,
              },
            ],
          };
        }

        if (resp.result.image) {
          return {
            isError: false,
            content: [
              {
                type: "image",
                data: resp.result.image,
                mimeType: resp.result.mimeType,
              },
            ],
          };
        }

        if (
          Array.isArray(resp.result.images) &&
          resp.result.images.length > 0
        ) {
          const content: Array<
            | { type: "text"; text: string }
            | { type: "image"; data: string; mimeType: string }
          > = [];
          if (resp.result.message) {
            content.push({ type: "text", text: resp.result.message });
          }
          for (const img of resp.result.images) {
            if (img?.image && img?.mimeType) {
              content.push({
                type: "image",
                data: img.image,
                mimeType: img.mimeType,
              });
            }
          }
          if (content.length > 0) {
            return { isError: false, content };
          }
        }

        return {
          isError: false,
          content: [
            {
              type: "text",
              text: resp.result.message ?? JSON.stringify(resp.result),
            },
          ],
        };
      } catch (err: any) {
        return {
          isError: true,
          content: [
            {
              type: "text",
              text: err.toString(),
            },
          ],
        };
      }
    };

    const agentConfig: PenAgentConfig = {
      filePath: device.getResourceURI(),
      model: modelID,
      sessionId: sessionId,
      packagePath: device.getAgentPackagePath(agentType),
      executablePath: device.getAgentExecutablePath?.(agentType),
      env: device.getAgentEnv(agentType),
      includePartialMessages: device.agentIncludePartialMessages(),
      penInference,
      apiKey: device.getAgentApiKey(agentType),
      useHttp1: device.getAgentUseHttp1?.(agentType),
      cwd: device.getAgentWorkspace().cwd,
      disallowedTools: unique(finalDisallowedTools),
      inProcessToolHandler,
      permissionMode,
      computerUsePath: computerUse ? device.getComputerUsePath?.() : undefined,
      systemPrompt,
      effort,
      fullEffortFromStart,
      penMCPParams: {
        folderPath: this.appFolderPath,
        appName: this.mcpAppName,
        conversationId,
        enableSpawnAgents,
        enableStartTask,
        enableOpenCanvas,
      },
    };

    const agent = this.createAgent(agentType, agentConfig);

    agent.on("session-event", (event) => {
      const usageToStamp =
        event.type === "usage-update"
          ? event.usage
          : event.type === "end" && event.content.reason !== "stopped"
            ? event.content.usage
            : undefined;
      if (usageToStamp) {
        usageToStamp.skillDocsTokensEstimate =
          estimateTokensFromChars(skillDocsChars);
        usageToStamp.injectedPromptTokensEstimate =
          estimateTokensFromChars(injectedPromptChars);
      }

      // Forward all session events to editor as notification except permission
      // requests since their resolution are handled here.
      if (event.type !== "permission-request") {
        ipc.notify("agent-session-event", { conversationId, event });
      }

      switch (event.type) {
        case "tool-use":
          if (!event.streaming) {
            logger.info(
              `agent called tool ${event.name} (${event.id}) [conversationId:${conversationId}]`,
            );
          }

          if (event.name === "mcp__pencil__execute" && event.streaming) {
            if (!event.input?.input) {
              break;
            }
            ipc.notify("execute-streaming", {
              conversationId,
              uri: event.input?.uri,
              input: event.input?.input,
              id: event.id,
              partial: true,
            });
          } else if (
            event.name === "mcp__pencil__spawn_agents" &&
            event.streaming
          ) {
            ipc.notify("spawn-agents-streaming", {
              conversationId,
              uri: event.input?.uri,
              config: event.input?.config,
              id: event.id,
              partial: true,
            });
          }
          break;

        case "permission-request":
          (async () => {
            try {
              const { result } = await ipc.request<
                {
                  conversationId: string;
                  toolName: string;
                  input: Record<string, unknown>;
                },
                { result: "allow" | "switch-to-auto" | "deny" }
              >(
                "permission-request",
                {
                  conversationId,
                  toolName: event.name,
                  input: event.input,
                },
                -1,
              );
              event.resolve(result);
            } catch {
              event.resolve("deny");
            }
          })();
          break;

        case "tool-result":
          if (event.success) {
            logger.debug(
              `agent tool ${event.id} succeeded [conversationId:${conversationId}]`,
            );
          } else {
            logger.warn(
              `agent tool ${event.id} failed [conversationId:${conversationId}]`,
            );
          }
          break;

        case "end":
          switch (event.content.reason) {
            case "finished":
              logger.info(
                `agent finished [conversationId:${conversationId}]`,
                event.content.usage,
              );
              break;
            case "stopped":
              logger.info(
                `agent was stopped [conversationId:${conversationId}]`,
              );
              break;
            case "failed":
              logger.warn(
                `agent failed [conversationId:${conversationId}]: ${event.content.message}`,
                event.content.usage,
              );
              break;
          }

          if (this.pencilAgents.get(conversationId) === agent) {
            this.pencilAgents.delete(conversationId);
          }
          break;
      }
    });

    agent.execute(finalPrompt, finalFiles);

    return agent;
  }

  async removeResource(
    resourceURI: string,
    options?: { skipIPCDispose?: boolean },
  ): Promise<void> {
    logger.debug("removeResource:", resourceURI);

    const ipc = this.ipcMap.get(resourceURI);

    this.resourceRegistrations.get(resourceURI)?.abort();
    this.resourceRegistrations.delete(resourceURI);

    if (ipc) {
      this.ipcMap.delete(resourceURI);

      if (!options?.skipIPCDispose) {
        ipc.dispose();
      }
    }

    const conversationIds = this.deviceConversations.get(resourceURI) || [];
    for (const conversationId of conversationIds) {
      const agent = this.pencilAgents.get(conversationId);
      if (agent) {
        await agent.stop();
        this.pencilAgents.delete(conversationId);
      }
    }

    this.deviceConversations.delete(resourceURI);
    await this.deviceMap.get(resourceURI)?.dispose();
    this.deviceMap.delete(resourceURI);
    this.initializedDocuments.delete(resourceURI);
    this.settlePendingDocuments(
      resourceURI,
      new Error(`Document closed: ${resourceURI}`),
    );
  }

  private async attachDocument(
    ipc: IPCHost,
    device: ResourceDevice,
    request: AttachDocumentRequest,
  ): Promise<DocumentState> {
    const fromURI = device.getResourceURI();
    logger.debug("attach-document", fromURI, request);

    if (!device.attachDocument) {
      throw new Error("This host can't attach a document");
    }
    if (
      device.getDocumentState() !== undefined ||
      this.attachingDevices.has(device)
    ) {
      throw new Error(`${fromURI} already has a document`);
    }
    this.attachingDevices.add(device);
    try {
      if (
        request.kind === AttachDocumentKind.Existing &&
        this.deviceMap.has(request.uri)
      ) {
        if (this.hasRunningAgent(request.uri)) {
          throw new Error(
            `${request.uri} is open in another editor where an agent is working, so it can't be opened in this chat. Don't work on it from here. Stop this conversation and tell the user to continue in the editor that has the document open.`,
          );
        }

        const released = await this.releaseDocument?.(request.uri);
        if (!released || this.deviceMap.has(request.uri)) {
          throw new Error(
            `${request.uri} is open in another editor and stays there. Ask the user how to continue.`,
          );
        }
      }

      await device.attachDocument(request);
    } finally {
      this.attachingDevices.delete(device);
    }

    // The editor was closed while its document loaded.
    if (this.deviceMap.get(fromURI) !== device) {
      throw new Error(`Document closed: ${fromURI}`);
    }

    const toURI = device.getResourceURI();
    this.moveResource(fromURI, toURI);

    const state = device.getDocumentState();
    if (!state) {
      throw new Error(`${toURI} has no document`);
    }
    ipc.notify("load-document-content", {
      ...device.getLoadDocumentContent(),
      state,
    });
    if (this.initializedDocuments.has(toURI)) {
      this.settlePendingDocuments(toURI);
    }

    return state;
  }

  private hasRunningAgent(resourceURI: string): boolean {
    const conversationIds = this.deviceConversations.get(resourceURI) ?? [];
    return conversationIds.some(
      (id) => this.pencilAgents.has(id) || this.agentStarts.has(id),
    );
  }

  private moveResource(fromURI: string, toURI: string): void {
    if (fromURI === toURI) {
      return;
    }
    if (this.deviceMap.has(toURI)) {
      throw new Error(`${toURI} is already open`);
    }

    moveKey(this.ipcMap, fromURI, toURI);
    moveKey(this.deviceMap, fromURI, toURI);
    moveKey(this.resourceRegistrations, fromURI, toURI);
    moveKey(this.deviceConversations, fromURI, toURI);

    if (this.initializedDocuments.delete(fromURI)) {
      this.initializedDocuments.add(toURI);
    }
    if (this.lastFocusedResource === fromURI) {
      this.lastFocusedResource = toURI;
    }
  }

  notifyAll(event: string, payload: any): void {
    for (const [_name, ipc] of this.ipcMap) {
      ipc.notify(event, payload);
    }
    for (const ipc of this.appPages) {
      ipc.notify(event, payload);
    }
  }

  startMCPTransport() {
    if (!this.mcpTransport) {
      throw new Error("MCP transport is not supported by this host");
    }

    this.mcpTransport.setHandlerForGetIPC((document) =>
      this.getMCPToolIPC(document),
    );

    this.mcpTransport.on("mcp-transport-ready", () => {
      this.emit("mcp-transport-ready");
    });

    this.mcpTransport.on("agent-connected", (event) => {
      logger.debug("event: agent-connected", event.agent);

      this.connectedAgents.add(event.agent);
      this.notifyConnectedAgents();
    });

    this.mcpTransport.on("agent-disconnected", (event) => {
      logger.debug("event: agent-disconnected", event.agent);

      this.connectedAgents.delete(event.agent);
      this.notifyConnectedAgents();
    });

    this.mcpTransport.start();
  }

  stopMCPTransport(): void {
    this.mcpTransport?.stop();
  }

  private notifyConnectedAgents(targetIPC?: IPCHost): void {
    if (targetIPC) {
      targetIPC.notify(
        "connected-agents-changed",
        Array.from(this.connectedAgents),
      );
    } else {
      this.notifyAll(
        "connected-agents-changed",
        Array.from(this.connectedAgents),
      );
    }
  }

  updateLastResource(lastFocusedResource: string) {
    this.lastFocusedResource = lastFocusedResource;
  }

  getResourceDevice(resourceURI: string): ResourceDevice | undefined {
    return this.deviceMap.get(resourceURI);
  }

  getFocusedResource(): ResourceDevice | undefined {
    if (this.lastFocusedResource) {
      return this.deviceMap.get(this.lastFocusedResource);
    }
    return undefined;
  }

  getFocusedResourceAndIPC(): {
    device: ResourceDevice | undefined;
    ipc: IPCHost | undefined;
  } {
    if (this.lastFocusedResource) {
      const device = this.deviceMap.get(this.lastFocusedResource);
      const ipc = this.ipcMap.get(this.lastFocusedResource);
      return { device, ipc };
    }
    return { device: undefined, ipc: undefined };
  }

  private async resolveToolIPC(uri: string): Promise<IPCHost | undefined> {
    const resourceURI = this.ipcMap.has(uri) ? uri : await this.openFile?.(uri);
    if (!resourceURI) {
      return undefined;
    }

    await this.waitForDocumentReady(resourceURI);
    return this.ipcMap.get(resourceURI);
  }

  private async getMCPToolIPC(
    document: ToolDocument,
  ): Promise<IPCHost | undefined> {
    const uri = toolDocumentURI(this.getFocusedResource(), document);
    const ipc = uri ? await this.resolveToolIPC(uri) : undefined;
    if (ipc) {
      return ipc;
    }

    // Without a usable document, send the call to the last focused resource.
    if (this.lastFocusedResource) {
      return this.ipcMap.get(this.lastFocusedResource);
    }
  }

  getConnectedAgents(): string[] {
    return Array.from(this.connectedAgents);
  }
}

function toolDocumentURI(
  device: ResourceDevice | undefined,
  { uri, filePath }: ToolDocument,
): string | undefined {
  if (typeof uri === "string" && uri) {
    return uri;
  }

  // Fallback for legacy MCPs.
  if (typeof filePath === "string" && filePath) {
    return device?.getFileURIForPath(filePath);
  }
}

async function getUserPrompt(
  ipc: IPCHost,
  prompt: string,
  conversationId: string,
  isFirstTurn: boolean,
  getAppState: () => string,
  agentMultiplier?: number,
  userMessageExtension?: string,
  parallelMode?: "split" | "side-by-side",
): Promise<string> {
  let finalPrompt = prompt;

  const enableSpawnAgents =
    agentMultiplier !== undefined && agentMultiplier > 1;

  if (enableSpawnAgents && parallelMode !== "side-by-side") {
    finalPrompt = getPromptWithMultiplier(finalPrompt, agentMultiplier);
  }

  if (userMessageExtension) {
    finalPrompt += `\n\n${userMessageExtension}`;
  }

  // Later turns call get_app_state when they need the open documents again.
  if (isFirstTurn) {
    finalPrompt += `\n\n<app_state>\n${getAppState()}\n</app_state>\n\nThis is the result of \`get_app_state\` from the start of this conversation, so you don't need to call it now. Call \`get_app_state\` again when you need the current list of open documents.`;
  }

  const editorState = await ipc.request<
    { conversationId: string; isFirstTurn: boolean },
    string
  >("get-turn-context", { conversationId, isFirstTurn });
  if (editorState === "") {
    return finalPrompt;
  }

  const editorStateNote = isFirstTurn
    ? "This editor state was read immediately before your turn and is valid starting context for the current document. Do not treat it as stale or unsafe by default."
    : "These values were read immediately before your turn and replace the same values from earlier turns. For anything else that may have changed, read the current state through `execute`.";
  finalPrompt += `\n\n<editor_state>\n${editorState}\n</editor_state>\n\n${editorStateNote}`;

  return finalPrompt;
}

function getPromptWithMultiplier(
  prompt: string,
  agentMultiplier: number,
): string {
  return `Do the following task by splitting the work in parallel if needed to MAXIMUM ${agentMultiplier - 1} extra designer agents using the \`spawn_agents\` tool besides the currently running agent. This session should be dedicated and continue to design the last part of the split work:

${prompt}

After you called \`spawn_agents\` tool, continue with the last part of the split work.`;
}

const FINAL_MESSAGE_RULE = `<final_message>
The user sees the canvas live, so don't recap your canvas work. End with one short sentence or nothing, mentioning only what they must know: something you couldn't do, a decision for them, or a link to an output file. Answers and text the user asked for are given in full.
</final_message>`;

async function getSystemPrompt(device: ResourceDevice): Promise<string> {
  const skill = await device.readSkillFile("SKILL.md");
  return `<path>SKILL.md</path>\n<content>${skill}</content>\n\n${FINAL_MESSAGE_RULE}`;
}
