import { ToolName, ToolSchema, toolSchemas } from "./schemas.mjs";
import { EventEmitter } from "eventemitter3";
import { ILogger, IPCHost, MCPAppHost, MCPIntegration, MCPTransportEvents, MCPTransportInterface, ToolDocument } from "@ha/shared";
//#region src/types.d.ts
/**
 * MCP server configuration for STDIO transport (local process)
 */
interface MCPStdioServerConfig {
  /** Server name/identifier */
  name: string;
  /** Transport type */
  transport: "stdio";
  /**
   * Command to run the MCP server.
   * Example: "node", "python", "/path/to/binary"
   */
  command: string;
  /**
   * Arguments for the command.
   * Example: ["server.js", "--port", "8080"]
   */
  args: string[];
  /**
   * Environment variables for the server process.
   */
  env: Record<string, string>;
}
/**
 * MCP server configuration for remote transport (HTTP/SSE)
 */
interface MCPRemoteServerConfig {
  /** Server name/identifier */
  name: string;
  /**
   * Transport type.
   * - "sse": Server-Sent Events over HTTP
   * - "streamable_http": Streamable HTTP transport
   */
  transport: "sse" | "streamable_http";
  /**
   * Server URL.
   * Example: "https://mcp.example.com/server"
   */
  url: string;
  /**
   * Optional HTTP headers.
   */
  headers?: Record<string, string>;
}
/**
 * MCP server configuration
 * Can be used with Claude
 */
type MCPServerConfig = MCPStdioServerConfig | MCPRemoteServerConfig;
/**
 * Platform adapter interface for MCP setup.
 * This allows the MCP setup logic to be platform-independent by abstracting
 * platform-specific operations (e.g., vscode APIs vs Electron APIs).
 */
interface MCPSetupPlatformAdapter {
  /**
   * Get the installation path for the current platform.
   * In VSCode: Returns the VSCode extension installation path
   * In Desktop: Returns the desktop app installation directory
   */
  getInstallationPath(): string;
  /**
   * Get the extension path for a specific external extension by ID.
   * In VSCode: Uses vscode.extensions.getExtension(extensionId)
   * In Desktop: Returns undefined (external extensions not applicable)
   */
  getExternalExtensionPath(extensionId: string): string | undefined;
  getAppPath(): string;
  log: {
    info(message: string): void;
    warn(message: string, error?: any): void;
    error(message: string, error?: any): void;
  };
  setupIntegrations(enabledIntegrations?: MCPIntegration[]): Promise<void>;
  getAppName(): string;
  toggleIntegration(integration: MCPIntegration, state: boolean): Promise<void>;
}
//#endregion
//#region src/installer.d.ts
/**
 * Setup MCP server only for enabled integrations.
 * This allows opt-in control via user settings.
 */
export declare function activateIntegrations(adapter: MCPSetupPlatformAdapter, enabledIntegrations: MCPIntegration[]): Promise<MCPIntegration[]>;
export declare function removeIntegrations(adapter: MCPSetupPlatformAdapter, integrationsToRemove: MCPIntegration[]): Promise<void>;
//#endregion
//#region src/mcp-socket-server.d.ts
export declare function getSocketPath(appName: string): string;
//#endregion
//#region src/mcp-transport.d.ts
export declare class MCPTransport extends EventEmitter<MCPTransportEvents> implements MCPTransportInterface {
  private readonly logger;
  private readonly host?;
  private readonly mcpSocketServer;
  private getIPC;
  constructor(logger: ILogger, appName: string, host?: MCPAppHost | undefined);
  start(): void;
  stop(): void;
  setHandlerForGetIPC(handler: (document: ToolDocument) => Promise<IPCHost | undefined>): void;
  private handleIPCRequest;
  private handleAppRequest;
  private sendResponse;
  private sendErrorResponse;
}
//#endregion
//#region src/util.d.ts
export declare function getMcpBinaryName(): string;
export declare function getMcpConfiguration({ folderPath, appName, conversationId, enableSpawnAgents, enableStartTask, enableOpenCanvas, inApp, agentName }: {
  folderPath: string;
  appName: string;
  conversationId?: string;
  enableSpawnAgents?: boolean;
  enableStartTask?: boolean;
  enableOpenCanvas?: boolean;
  inApp?: boolean;
  agentName?: string;
}): MCPServerConfig;
//#endregion
export { type MCPRemoteServerConfig, type MCPServerConfig, type MCPSetupPlatformAdapter, type MCPStdioServerConfig, ToolName, ToolSchema, toolSchemas };
//# sourceMappingURL=index.d.mts.map