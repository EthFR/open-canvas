import { EventEmitter } from "eventemitter3";
import { MCPSocketServer } from "./mcp-socket-server.mjs";
import { CLOSE_DOCUMENT_REQUEST, OPEN_DOCUMENT_REQUEST } from "@ha/shared";
var MCPTransport = class extends EventEmitter {
  constructor(logger, appName, host) {
    super();
    this.logger = logger;
    this.host = host;
    this.mcpSocketServer = new MCPSocketServer(logger, appName);
    this.mcpSocketServer.on("ready", (socketPath) => {
      logger.debug(`Transport server ready on ${socketPath}`);
      this.emit("mcp-transport-ready");
    });
    this.mcpSocketServer.on("tool-request", async (req) => {
      try {
        if (!req.request_id || !req.client_id) {
          this.logger.error("Invalid request: missing request_id or client_id");
          return;
        }
        const result = await this.handleIPCRequest(req);
        this.sendResponse(req, result);
      } catch (error) {
        this.sendErrorResponse(req, error instanceof Error ? error.message : "Unknown error");
        this.logger.error(`Error handling request ${req.name}:`, error);
      }
    });
    this.mcpSocketServer.on("agent-connected", async (ev) => {
      this.emit("agent-connected", {
        agent: ev.agent,
        clientId: ev.clientId,
      });
    });
    this.mcpSocketServer.on("agent-disconnected", async (ev) => {
      this.emit("agent-disconnected", {
        agent: ev.agent,
        clientId: ev.clientId,
      });
    });
  }
  start() {
    this.mcpSocketServer.start();
  }
  stop() {
    this.mcpSocketServer.stop();
  }
  setHandlerForGetIPC(handler) {
    this.getIPC = handler;
  }
  async handleIPCRequest(request) {
    const appMessage = await this.handleAppRequest(request);
    if (appMessage !== void 0) return appMessage;
    const { uri, filePath, ...params } = request.payload;
    const ipc = await this.getIPC?.({
      uri,
      filePath,
    });
    if (!ipc)
      return {
        success: false,
        error: `Failed to access document "${uri ?? filePath}". A document needs to be open in the editor to perform this action.`,
      };
    try {
      const result = await ipc.request(request.name, params, request.timeout_ms);
      return {
        success: result.success ?? true,
        result: result.success ? result.result : void 0,
        error: result.error,
      };
    } catch (error) {
      return {
        success: false,
        error: `IPC request "${request.name}" failed. Error: ${error}`,
      };
    }
  }
  async handleAppRequest(request) {
    const host = this.host;
    if (host == null) return;
    const payload = request.payload;
    let message;
    try {
      switch (request.name) {
        case "get-app-state":
          message = host.getAppState();
          break;
        case OPEN_DOCUMENT_REQUEST:
          message = await host.openDocument({
            uri: payload.uri,
            name: payload.name,
          });
          break;
        case CLOSE_DOCUMENT_REQUEST:
          message = await host.closeDocument(payload.uri ?? "");
          break;
        default:
          return;
      }
    } catch (error) {
      return {
        success: false,
        error: error instanceof Error ? error.message : String(error),
      };
    }
    return {
      success: true,
      result: { message },
      error: "",
    };
  }
  sendResponse(req, result) {
    this.mcpSocketServer.sendResponse({
      client_id: req.client_id,
      request_id: req.request_id,
      success: result.success,
      result: result.result,
      error: result.error,
    });
  }
  sendErrorResponse(req, error) {
    this.mcpSocketServer.sendResponse({
      client_id: req.client_id,
      request_id: req.request_id,
      success: false,
      error,
    });
  }
};

export { MCPTransport };
