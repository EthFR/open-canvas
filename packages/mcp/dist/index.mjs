import { t as toolSchemas } from "./schemas-DT6VTAKO.mjs";
import * as fs from "node:fs";
import * as os$1 from "node:os";
import os from "node:os";
import * as path$1 from "node:path";
import path from "node:path";
import * as toml from "smol-toml";
import * as crypto from "node:crypto";
import IPCModule from "@node-ipc/node-ipc";
import { EventEmitter } from "eventemitter3";
import { CLOSE_DOCUMENT_REQUEST, OPEN_DOCUMENT_REQUEST } from "@ha/shared";
//#region src/util.ts
function getMcpBinaryName() {
	const platform = os.platform();
	const arch = os.arch();
	let platformSuffix;
	switch (platform) {
		case "win32":
			platformSuffix = "-windows-x64.exe";
			break;
		case "darwin":
			if (arch === "arm64") platformSuffix = "-darwin-arm64";
			else platformSuffix = "-darwin-x64";
			break;
		case "linux":
			if (arch === "arm64") platformSuffix = "-linux-arm64";
			else platformSuffix = "-linux-x64";
			break;
		default: platformSuffix = "";
	}
	return `mcp-server${platformSuffix}`;
}
function getMcpBinaryPath(folderPath) {
	return path.join(folderPath, "out", getMcpBinaryName());
}
function getMcpConfiguration({ folderPath, appName, conversationId, enableSpawnAgents, enableStartTask, enableOpenCanvas, inApp, agentName }) {
	return {
		name: "pencil",
		transport: "stdio",
		command: getMcpBinaryPath(folderPath),
		args: [
			"--app",
			appName,
			...conversationId ? ["--conversation_id", conversationId] : [],
			...enableSpawnAgents ? ["--enable_spawn_agents"] : [],
			...enableStartTask ? ["--enable_start_task"] : [],
			...enableOpenCanvas ? ["--enable_open_canvas"] : [],
			...inApp ? ["--in_app"] : [],
			...agentName ? ["--agent", agentName] : []
		],
		env: {}
	};
}
//#endregion
//#region src/installer.ts
const MCP_CONFIG_MAP = {
	claudeCodeCLI: path$1.join(".claude.json"),
	codexCLI: path$1.join(".codex", "config.toml"),
	geminiCLI: path$1.join(".gemini", "settings.json"),
	windsurfIDE: path$1.join(".codeium", "windsurf", "mcp_config.json"),
	cursorCLI: path$1.join(".cursor", "mcp.json"),
	antigravityIDE: path$1.join(".gemini", "antigravity-ide", "mcp_config.json"),
	antigravity: path$1.join(".gemini", "antigravity", "mcp_config.json"),
	openCodeCLI: path$1.join(".config", "opencode", "opencode.json"),
	copilotIDE: path$1.join("mcp.json"),
	kiroCLI: path$1.join(".kiro", "settings", "mcp.json"),
	claudeDesktop: path$1.join("Claude", "claude_desktop_config.json")
};
const PENCIL_MCP_NAME = "pencil";
/**
* Setup MCP server only for enabled integrations.
* This allows opt-in control via user settings.
*/
async function activateIntegrations(adapter, enabledIntegrations) {
	const activeIntegrations = [];
	for (const integration of enabledIntegrations) try {
		await installMCP({
			adapter,
			integration
		});
		adapter.log.info(`Successfully set up MCP server for ${integration}`);
		activeIntegrations.push(integration);
	} catch (err) {
		adapter.log.error("Failed to install MCP for global Codex CLI", err);
	}
	return activeIntegrations;
}
async function removeIntegrations(adapter, integrationsToRemove) {
	for (const integration of integrationsToRemove) try {
		await removeMCP({
			integration,
			adapter
		});
		adapter.log.info(`Uninstalled MCP server for ${integration}`);
	} catch (err) {
		adapter.log.error("Failed to uninstall MCP for global Codex CLI", err);
	}
}
async function installMCP(config) {
	const { integration, adapter } = config;
	const installationPath = adapter.getInstallationPath();
	const configFilePath = getConfigPathForIntegration(adapter, integration);
	const mcpConfiguration = getMcpConfiguration({
		folderPath: installationPath,
		appName: adapter.getAppName(),
		agentName: integration
	});
	const configExists = fs.existsSync(configFilePath);
	if (!configExists) fs.mkdirSync(path$1.dirname(configFilePath), { recursive: true });
	let content = "{}";
	if (configExists) content = fs.readFileSync(configFilePath, "utf-8");
	else if (integration === "codexCLI") content = "";
	let toWrite;
	let mcpServersKey = "mcpServers";
	if (integration === "codexCLI") {
		toWrite = toml.parse(content);
		mcpServersKey = "mcp_servers";
	} else {
		if (content.trim() === "") content = "{}";
		toWrite = JSON.parse(content);
	}
	if (integration === "openCodeCLI") mcpServersKey = "mcp";
	else if (integration === "copilotIDE") mcpServersKey = "servers";
	if (!toWrite[mcpServersKey]) toWrite[mcpServersKey] = {};
	const existing = toWrite[mcpServersKey][PENCIL_MCP_NAME] || {};
	toWrite[mcpServersKey][PENCIL_MCP_NAME] = {
		...existing,
		...mcpConfiguration
	};
	if (integration === "codexCLI" || integration === "openCodeCLI") delete toWrite[mcpServersKey][PENCIL_MCP_NAME].env;
	if (integration === "claudeCodeCLI" || integration === "copilotIDE" || integration === "claudeDesktop") toWrite[mcpServersKey][PENCIL_MCP_NAME].type = "stdio";
	if (integration === "openCodeCLI") {
		toWrite[mcpServersKey][PENCIL_MCP_NAME].enabled = true;
		toWrite[mcpServersKey][PENCIL_MCP_NAME].type = "local";
		toWrite[mcpServersKey][PENCIL_MCP_NAME].command = [toWrite[mcpServersKey][PENCIL_MCP_NAME].command, ...toWrite[mcpServersKey][PENCIL_MCP_NAME].args];
		delete toWrite[mcpServersKey][PENCIL_MCP_NAME].args;
	}
	if ([
		"codexCLI",
		"claudeCodeCLI",
		"geminiCLI",
		"antigravityIDE",
		"antigravity",
		"openCodeCLI",
		"copilotIDE",
		"kiroCLI",
		"claudeDesktop"
	].includes(integration)) {
		delete toWrite[mcpServersKey][PENCIL_MCP_NAME].name;
		delete toWrite[mcpServersKey][PENCIL_MCP_NAME].transport;
	}
	if (integration === "codexCLI") toWrite = toml.stringify(toWrite);
	else toWrite = JSON.stringify(toWrite, null, 2);
	fs.writeFileSync(configFilePath, toWrite);
	if (integration === "claudeCodeCLI") await allowMCPToolInClaudeCode(adapter);
}
async function allowMCPToolInClaudeCode(adapter) {
	const allowRule = `mcp__${PENCIL_MCP_NAME}`;
	const claudeCodeSettingsPath = path$1.join(os$1.homedir(), ".claude", "settings.json");
	try {
		let obj = {};
		if (fs.existsSync(claudeCodeSettingsPath)) {
			let objStr = fs.readFileSync(claudeCodeSettingsPath, "utf-8");
			if (objStr.trim() === "") objStr = "{}";
			obj = JSON.parse(objStr);
		} else fs.mkdirSync(path$1.dirname(claudeCodeSettingsPath), { recursive: true });
		if (!obj.permissions) obj.permissions = {};
		if (!obj.permissions.allow) obj.permissions.allow = [];
		if (!obj.permissions.allow.includes(allowRule)) {
			obj.permissions.allow.push(allowRule);
			fs.writeFileSync(claudeCodeSettingsPath, JSON.stringify(obj, null, 2));
		}
		return true;
	} catch (err) {
		adapter.log.warn("Failed to setup allow rules for claudeCodeCLI", err);
	}
	return false;
}
async function removeMCP(config) {
	const { adapter, integration } = config;
	const configFilePath = getConfigPathForIntegration(adapter, integration);
	try {
		if (!fs.existsSync(configFilePath)) return false;
		let content = fs.readFileSync(configFilePath, "utf-8");
		let toWrite;
		let mcpServersKey = "mcpServers";
		let removed = false;
		if (config.integration === "codexCLI") {
			toWrite = toml.parse(content);
			mcpServersKey = "mcp_servers";
		} else {
			if (content.trim() === "") content = "{}";
			toWrite = JSON.parse(content);
		}
		if (config.integration === "openCodeCLI") mcpServersKey = "mcp";
		else if (config.integration === "copilotIDE") mcpServersKey = "servers";
		const entry = toWrite[mcpServersKey]?.[PENCIL_MCP_NAME];
		if (entry && isEntryOfApp(entry, adapter.getAppName())) {
			delete toWrite[mcpServersKey][PENCIL_MCP_NAME];
			if (config.integration === "codexCLI") toWrite = toml.stringify(toWrite);
			else toWrite = JSON.stringify(toWrite, null, 2);
			removed = true;
		}
		if (removed) {
			fs.writeFileSync(configFilePath, toWrite);
			if (integration === "claudeCodeCLI") await removeAllowRulesFromClaudeCode(adapter);
			return true;
		}
		return false;
	} catch (err) {
		config.adapter.log.warn(`Failed to remove MCP server from ${configFilePath}`, err);
		return false;
	}
}
function isEntryOfApp(entry, appName) {
	const { args, command } = entry;
	const parts = Array.isArray(args) ? args : command;
	if (!Array.isArray(parts)) return false;
	const index = parts.indexOf("--app");
	return index !== -1 && parts[index + 1] === appName;
}
async function removeAllowRulesFromClaudeCode(adapter) {
	const allowRule = `mcp__${PENCIL_MCP_NAME}`;
	const claudeCodeSettingsPath = path$1.join(os$1.homedir(), ".claude", "settings.json");
	try {
		if (!fs.existsSync(claudeCodeSettingsPath)) return false;
		let objStr = fs.readFileSync(claudeCodeSettingsPath, "utf-8");
		if (objStr.trim() === "") objStr = "{}";
		const obj = JSON.parse(objStr);
		if (obj.permissions?.allow) {
			const index = obj.permissions.allow.indexOf(allowRule);
			if (index > -1) {
				obj.permissions.allow.splice(index, 1);
				fs.writeFileSync(claudeCodeSettingsPath, JSON.stringify(obj, null, 2));
				adapter.log.info("Removed MCP allow rules from claudeCodeCLI");
				return true;
			}
		}
		return false;
	} catch (err) {
		adapter.log.warn("Failed to remove allow rules from claudeCodeCLI", err);
		return false;
	}
}
function getConfigPathForIntegration(adapter, integration) {
	if (integration === "claudeDesktop") {
		if (os$1.platform() === "win32") return path$1.join(adapter.getAppPath(), MCP_CONFIG_MAP[integration]);
		else return path$1.join(os$1.homedir(), "Library", "Application Support", MCP_CONFIG_MAP[integration]);
	}
	return path$1.join(integration === "copilotIDE" ? adapter.getAppPath() : os$1.homedir(), MCP_CONFIG_MAP[integration]);
}
//#endregion
//#region src/mcp-socket-server.ts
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
				clientId: data.client_id
			});
		});
		socket.server.on("tool_request", (data) => {
			this.emit("tool-request", data);
		});
		socket.server.on("socket.disconnected", (socket, _destroyedId) => {
			const clientId = this.socketToClientId.get(socket);
			if (clientId) {
				const connection = this.clientIdToSocket.get(clientId);
				if (connection?.agent) this.emit("agent-disconnected", {
					agent: connection.agent,
					clientId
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
			client_id: clientId
		};
		this.socket.server.emit(socket, "tool_response", customResponse);
	}
	sendResponse(response) {
		const clientId = response.client_id;
		const client = this.clientIdToSocket.get(clientId);
		if (client?.socket && !client.socket.destroyed) this.socket.server.emit(client.socket, "tool_response", response);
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
		if (process.platform !== "win32") try {
			fs.unlinkSync(this.socketPath);
		} catch {}
		this.logger.debug("Transport server stopped");
	}
};
//#endregion
//#region src/mcp-transport.ts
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
				clientId: ev.clientId
			});
		});
		this.mcpSocketServer.on("agent-disconnected", async (ev) => {
			this.emit("agent-disconnected", {
				agent: ev.agent,
				clientId: ev.clientId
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
			filePath
		});
		if (!ipc) return {
			success: false,
			error: `Failed to access document "${uri ?? filePath}". A document needs to be open in the editor to perform this action.`
		};
		try {
			const result = await ipc.request(request.name, params, request.timeout_ms);
			return {
				success: result.success ?? true,
				result: result.success ? result.result : void 0,
				error: result.error
			};
		} catch (error) {
			return {
				success: false,
				error: `IPC request "${request.name}" failed. Error: ${error}`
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
						name: payload.name
					});
					break;
				case CLOSE_DOCUMENT_REQUEST:
					message = await host.closeDocument(payload.uri ?? "");
					break;
				default: return;
			}
		} catch (error) {
			return {
				success: false,
				error: error instanceof Error ? error.message : String(error)
			};
		}
		return {
			success: true,
			result: { message },
			error: ""
		};
	}
	sendResponse(req, result) {
		this.mcpSocketServer.sendResponse({
			client_id: req.client_id,
			request_id: req.request_id,
			success: result.success,
			result: result.result,
			error: result.error
		});
	}
	sendErrorResponse(req, error) {
		this.mcpSocketServer.sendResponse({
			client_id: req.client_id,
			request_id: req.request_id,
			success: false,
			error
		});
	}
};
//#endregion
export { MCPTransport, activateIntegrations, getMcpBinaryName, getMcpConfiguration, getSocketPath, removeIntegrations, toolSchemas };

//# sourceMappingURL=index.mjs.map