import { AgentProbeResult, AgentType, AppHost, EffortLevel, FileAttachment, IPCHost, MCPTransportInterface, PenAgent, PenAgentConfig, PenInferenceConfig, ResourceDevice } from "@ha/shared";
import { EventEmitter } from "eventemitter3";
//#region src/browser-previews.d.ts
export declare function browserPreviewsDocumentDir(root: string, documentURI: string): string;
export declare function browserPreviewFileName(nodePath: string): string;
export declare function browserPreviewFilePath(root: string, documentURI: string, nodePath: string): string;
//#endregion
//#region src/ipc-device-manager.d.ts
interface IPCDeviceManagerEvents {
  "mcp-transport-ready": () => void;
  "open-temporary-document": (name: string) => void;
}
export declare class IPCDeviceManager extends EventEmitter<IPCDeviceManagerEvents> {
  private readonly mcpTransport?;
  private readonly appFolderPath?;
  private readonly mcpAppName?;
  private readonly createAgent?;
  private readonly getAppState?;
  private readonly openFile?;
  private readonly releaseDocument?;
  private ipcMap;
  private resourceRegistrations;
  private appPages;
  private deviceMap;
  private initializedDocuments;
  private lastFocusedResource;
  private pendingDocuments;
  private pencilAgents;
  private agentStarts;
  private deviceConversations;
  private attachingDevices;
  private inFlightProbes;
  private connectedAgents;
  constructor(mcpTransport?: MCPTransportInterface | undefined, appFolderPath?: string | undefined, mcpAppName?: string | undefined, createAgent?: ((type: AgentType, config: PenAgentConfig) => PenAgent) | undefined, getAppState?: (() => string) | undefined, openFile?: ((uri: string) => Promise<string | undefined>) | undefined, releaseDocument?: ((uri: string) => Promise<boolean>) | undefined);
  waitForDocumentReady(uri: string, timeoutMs?: number): Promise<void>;
  private removePendingDocument;
  private settlePendingDocuments;
  addAppPage(ipc: IPCHost, host: AppHost): () => void;
  private registerAppHandlers;
  addResource(ipc: IPCHost, device: ResourceDevice): void;
  stopAllAgents(): Promise<void>;
  probeAgent(device: AppHost, agentType: AgentType): Promise<AgentProbeResult>;
  private runAgentProbe;
  invokeAgent(obj: {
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
  }): Promise<PenAgent>;
  removeResource(resourceURI: string, options?: {
    skipIPCDispose?: boolean;
  }): Promise<void>;
  private attachDocument;
  private hasRunningAgent;
  private moveResource;
  notifyAll(event: string, payload: any): void;
  startMCPTransport(): void;
  stopMCPTransport(): void;
  private notifyConnectedAgents;
  updateLastResource(lastFocusedResource: string): void;
  getResourceDevice(resourceURI: string): ResourceDevice | undefined;
  getFocusedResource(): ResourceDevice | undefined;
  getFocusedResourceAndIPC(): {
    device: ResourceDevice | undefined;
    ipc: IPCHost | undefined;
  };
  private resolveToolIPC;
  private getMCPToolIPC;
  getConnectedAgents(): string[];
}
//#endregion
//# sourceMappingURL=index.d.mts.map