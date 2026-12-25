import * as path$1 from "node:path";
import * as os$1 from "node:os";
import * as fs from "node:fs";
import { EventEmitter } from "eventemitter3";
import IPCModule from "@node-ipc/node-ipc";
import * as crypto from "node:crypto";
function getSocketPath(appName) {
  if (process.platform === "win32") return `pencil-${appName}`;
  const socketDir = path$1.join(os$1.homedir(), ".pencil", "socket");
  fs.mkdirSync(socketDir, { recursive: true });
  return path$1.join(socketDir, `pencil-${appName}.sock`);
}
var MCPSocketServer = class extends EventEmitter {
  constructor(logger, appName) {
    super();
    this.logger = logger;
    this.clientIdToSocket = /* @__PURE__ */ new Map();
    this.socketToClientId = /* @__PURE__ */ new Map();
    this.socketPath = getSocketPath(appName);
  }
  start() {
    if (this.socket) {
      this.logger.warn("Transport server already running");
      return;
    }
    const socket = new IPCModule.IPC();
    socket.config.silent = true;
    socket.config.unlink = true;
    socket.serve(this.socketPath, () => {
      this.logger.debug(`Transport server listening on ${this.socketPath}`);
      this.emit("ready", this.socketPath);
    });
    socket.server.on("connect", (socket) => {
      this.handleNewConnection(socket);
    });
    socket.server.on("agent_connected", (data) => {
      const connection = this.clientIdToSocket.get(data.client_id);
      if (connection) {
        connection.agent = data.agent;
        this.clientIdToSocket.set(data.client_id, connection);
      }
      this.emit("agent-connected", {
        agent: data.agent,
        clientId: data.client_id,
      });
    });
    socket.server.on("tool_request", (data) => {
      this.emit("tool-request", data);
    });
    socket.server.on("socket.disconnected", (socket, _destroyedId) => {
      const clientId = this.socketToClientId.get(socket);
      if (clientId) {
        const connection = this.clientIdToSocket.get(clientId);
        if (connection?.agent)
          this.emit("agent-disconnected", {
            agent: connection.agent,
            clientId,
          });
        this.logger.debug(`MCP client disconnected: ${clientId}`);
        this.clientIdToSocket.delete(clientId);
      }
      this.socketToClientId.delete(socket);
    });
    socket.server.on("error", (error) => {
      this.logger.error("Transport server error:", error);
    });
    socket.server.start();
    this.socket = socket;
  }
  handleNewConnection(socket) {
    const clientId = crypto.randomUUID();
    this.logger.debug(`New MCP client connected with ID: ${clientId}`);
    this.clientIdToSocket.set(clientId, { socket });
    this.socketToClientId.set(socket, clientId);
    const customResponse = {
      request_id: "client-id-assignment",
      success: true,
      client_id: clientId,
    };
    this.socket.server.emit(socket, "tool_response", customResponse);
  }
  sendResponse(response) {
    const clientId = response.client_id;
    const client = this.clientIdToSocket.get(clientId);
    if (client?.socket && !client.socket.destroyed)
      this.socket.server.emit(client.socket, "tool_response", response);
    else this.logger.warn(`Cannot send message to client ${clientId}: not connected`);
  }
  stop() {
    this.logger.debug("Transport server stopping");
    if (this.socket) {
      this.socket.server.stop();
      this.socket = void 0;
    }
    this.clientIdToSocket.clear();
    this.socketToClientId.clear();
    if (process.platform !== "win32")
      try {
        fs.unlinkSync(this.socketPath);
      } catch {}
    this.logger.debug("Transport server stopped");
  }
};

export { getSocketPath, MCPSocketServer };
