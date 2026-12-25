import { createHash } from "node:crypto";
import * as path from "node:path";
import { AttachDocumentKind, DocumentSaveResult, IPCDisconnectReason, Logger, OPEN_CANVAS_TOOL, START_TASK_TOOL, TOOL_TIMEOUTS_MS, estimateTokensFromChars, getAgentTypeFromModelID, parseHostSettingsUpdate } from "@ha/shared";
import { EventEmitter } from "eventemitter3";
//#region src/browser-previews.ts
const key = (input) => createHash("sha256").update(input).digest("hex");
function browserPreviewsDocumentDir(root, documentURI) {
	return path.join(root, key(documentURI));
}
function browserPreviewFileName(nodePath) {
	return `${key(nodePath)}.jpg`;
}
function browserPreviewFilePath(root, documentURI, nodePath) {
	return path.join(browserPreviewsDocumentDir(root, documentURI), browserPreviewFileName(nodePath));
}
//#endregion
//#region src/ipc-device-manager.ts
const logger = new Logger("ipc:ipc-device-manager");
const unique = (arr) => [...new Set(arr)];
function moveKey(map, from, to) {
	const value = map.get(from);
	if (value !== void 0) {
		map.delete(from);
		map.set(to, value);
	}
}
var IPCDeviceManager = class extends EventEmitter {
	constructor(mcpTransport, appFolderPath, mcpAppName, createAgent, getAppState, openFile, releaseDocument) {
		super();
		this.mcpTransport = mcpTransport;
		this.appFolderPath = appFolderPath;
		this.mcpAppName = mcpAppName;
		this.createAgent = createAgent;
		this.getAppState = getAppState;
		this.openFile = openFile;
		this.releaseDocument = releaseDocument;
		this.ipcMap = /* @__PURE__ */ new Map();
		this.resourceRegistrations = /* @__PURE__ */ new Map();
		this.appPages = /* @__PURE__ */ new Set();
		this.deviceMap = /* @__PURE__ */ new Map();
		this.initializedDocuments = /* @__PURE__ */ new Set();
		this.pendingDocuments = /* @__PURE__ */ new Map();
		this.pencilAgents = /* @__PURE__ */ new Map();
		this.agentStarts = /* @__PURE__ */ new Map();
		this.deviceConversations = /* @__PURE__ */ new Map();
		this.attachingDevices = /* @__PURE__ */ new WeakSet();
		this.inFlightProbes = /* @__PURE__ */ new Map();
		this.connectedAgents = /* @__PURE__ */ new Set();
	}
	waitForDocumentReady(uri, timeoutMs = 15e3) {
		if (this.initializedDocuments.has(uri)) return Promise.resolve();
		return new Promise((resolve, reject) => {
			const pending = {
				resolve,
				reject,
				timeout: setTimeout(() => {
					this.removePendingDocument(uri, pending);
					reject(/* @__PURE__ */ new Error(`Timeout waiting for document: ${uri}`));
				}, timeoutMs)
			};
			const list = this.pendingDocuments.get(uri);
			if (list) list.push(pending);
			else this.pendingDocuments.set(uri, [pending]);
		});
	}
	removePendingDocument(uri, pending) {
		const list = this.pendingDocuments.get(uri);
		if (!list) return;
		const index = list.indexOf(pending);
		if (index !== -1) list.splice(index, 1);
		if (list.length === 0) this.pendingDocuments.delete(uri);
	}
	settlePendingDocuments(uri, error) {
		const list = this.pendingDocuments.get(uri);
		if (!list) return;
		this.pendingDocuments.delete(uri);
		for (const pending of list) {
			clearTimeout(pending.timeout);
			if (error) pending.reject(error);
			else pending.resolve();
		}
	}
	addAppPage(ipc, host) {
		this.registerAppHandlers(ipc, host);
		this.appPages.add(ipc);
		return () => {
			this.appPages.delete(ipc);
		};
	}
	registerAppHandlers(ipc, host, signal) {
		ipc.handle("get-session", async () => {
			return host.getSession();
		}, { signal });
		ipc.on("set-session", ({ email, token }) => {
			logger.debug("set-session");
			host.setSession(email, token);
			this.notifyAll("did-sign-in", void 0);
		}, { signal });
		ipc.handle("supports-web-auth-loopback", async () => {
			return { supported: host.supportsWebAuthLoopback() };
		}, { signal });
		ipc.handle("prepare-sign-in-via-web", async () => host.prepareSignInViaWeb?.(), { signal });
		ipc.handle("sign-in-via-web", async (options) => {
			logger.debug("sign-in-via-web", options.mode);
			return host.signInViaWeb(options, (progress) => {
				ipc.notify("sign-in-via-web-progress", progress);
			});
		}, { signal });
		ipc.on("cancel-sign-in-via-web", () => {
			logger.debug("cancel-sign-in-via-web");
			host.cancelSignInViaWeb();
		}, { signal });
		ipc.handle("get-last-online-at", async () => {
			return { timestamp: host.getLastOnlineAt() };
		}, { signal });
		ipc.on("set-last-online-at", ({ timestamp }) => {
			host.setLastOnlineAt(timestamp);
		}, { signal });
		ipc.handle("get-current-workspace", async () => {
			return host.getCurrentWorkspace();
		}, { signal });
		ipc.on("set-current-workspace", (selection) => {
			logger.debug("set-current-workspace", selection?.slug);
			host.setCurrentWorkspace(selection);
			this.notifyAll("current-workspace-changed", selection);
		}, { signal });
		ipc.handle("get-device-id", async () => {
			return { deviceId: host.getDeviceId() };
		}, { signal });
		ipc.handle("agent-probe", async ({ agentType }) => {
			logger.debug("agent-probe", { agentType });
			return this.probeAgent(host, agentType);
		}, { signal });
		ipc.on("sign-out", () => {
			host.signOut();
			this.notifyAll("did-sign-out", void 0);
		}, { signal });
		ipc.on("open-external-url", ({ url, options }) => {
			host.openExternalUrl(url, options);
		}, { signal });
		ipc.handle("get-host-settings", async () => {
			return host.getHostSettings?.() ?? {};
		}, { signal });
		ipc.handle("set-host-settings", async (payload) => {
			if (host.setHostSettings == null || host.getHostSettings == null) throw new Error("This host keeps no settings");
			host.setHostSettings(parseHostSettingsUpdate(payload));
			this.notifyAll("host-settings", host.getHostSettings());
		}, { signal });
	}
	addResource(ipc, device) {
		logger.debug("addResource:", device.getResourceURI());
		const addedURI = device.getResourceURI();
		this.ipcMap.set(addedURI, ipc);
		this.deviceMap.set(addedURI, device);
		const registrations = new AbortController();
		this.resourceRegistrations.set(addedURI, registrations);
		const { signal } = registrations;
		device.onDocumentStateChanged?.(() => {
			const state = device.getDocumentState();
			if (state) ipc.notify("document-state", state);
		});
		this.registerAppHandlers(ipc, device, signal);
		ipc.handle("read-file", async (fileURI) => {
			logger.debug("read-file", fileURI);
			const data = await device.readFile(fileURI);
			if (data.length === data.buffer.byteLength) return data.buffer;
			else return data.buffer.slice(data.byteOffset, data.byteOffset + data.byteLength);
		}, { signal });
		ipc.handle("read-skill-file", async (relativePath) => {
			logger.debug("read-skill-file", relativePath);
			return device.readSkillFile(relativePath);
		}, { signal });
		ipc.handle("stat-file", async (fileURI) => {
			logger.debug("stat-file", fileURI);
			return device.statFile(fileURI);
		}, { signal });
		ipc.handle("rename-file", async ({ uri, name }) => {
			logger.debug("rename-file", uri, name);
			return device.rename(uri, name);
		}, { signal });
		ipc.handle("pick-save-path", async (options) => {
			return device.pickSavePath(options);
		}, { signal });
		ipc.handle("get-file-uri-for-path", async (filePath) => {
			return device.getFileURIForPath(filePath);
		}, { signal });
		ipc.handle("watch-file", async (fileURI) => {
			logger.debug("watch-file", fileURI);
			device.watchFile(fileURI);
		}, { signal });
		ipc.handle("unwatch-file", async (fileURI) => {
			logger.debug("unwatch-file", fileURI);
			device.unwatchFile(fileURI);
		}, { signal });
		ipc.handle("write-file", async ({ uri, data }) => {
			logger.debug("write-file", uri);
			await device.writeFile(uri, new Uint8Array(data));
		}, { signal });
		ipc.handle("save-temp-file", async ({ bytes, ext, name }) => {
			return { path: await device.saveTempFile(new Uint8Array(bytes), ext, name) };
		}, { signal });
		ipc.on("cleanup-temp-files", async ({ paths }) => {
			await device.cleanupTempFiles(paths);
		}, { signal });
		ipc.on("initialized", async () => {
			const resourceURI = device.getResourceURI();
			logger.debug("initialized:", resourceURI);
			if (this.initializedDocuments.has(resourceURI)) ipc.rejectPendingRequests(IPCDisconnectReason.ConnectionLost);
			this.initializedDocuments.add(resourceURI);
			device.editorInitialized?.();
			const state = device.getDocumentState();
			if (state) {
				try {
					ipc.notify("load-document-content", {
						...device.getLoadDocumentContent(),
						state
					});
				} catch (err) {
					logger.error("failed to load document content:", err);
				}
				ipc.notify("document-state", state);
			}
			this.settlePendingDocuments(resourceURI);
		}, { signal });
		ipc.handle("attach-document", (request) => this.attachDocument(ipc, device, request), { signal });
		ipc.on("file-changed", () => {
			device.fileChanged();
		}, { signal });
		ipc.handle("save-resource", () => {
			return device.saveResource();
		}, { signal });
		ipc.handle("editor-crashed", async () => {
			if (device.editorCrashed) return device.editorCrashed();
			return DocumentSaveResult.WriteFailed;
		}, { signal });
		ipc.handle("import-files", async (files) => {
			logger.debug("import-files", files.map((f) => f.fileName).join(", "));
			return device.importFiles(files);
		}, { signal });
		ipc.handle("import-uri", async ({ uri, kind }) => {
			logger.debug("import-uri", uri);
			return device.importFileByUri(uri, kind);
		}, { signal });
		ipc.on("send-prompt", async ({ prompt, modelID, conversationId, penInference, sessionId, files, subagent, agentMultiplier, parallelMode, userMessageExtension, permissionMode, computerUse, effort, fullEffortFromStart, skillNames }) => {
			logger.debug("send-prompt", prompt, modelID, conversationId, sessionId, files ? `(${files.length} files)` : "(no files)", skillNames);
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
				skillNames
			});
			this.agentStarts.set(conversationId, starting);
			const resourceURI = device.getResourceURI();
			this.deviceConversations.set(resourceURI, [...this.deviceConversations.get(resourceURI) || [], conversationId]);
			try {
				const agent = await starting;
				this.pencilAgents.set(conversationId, agent);
			} catch (error) {
				logger.error(`agent failed to start [conversationId:${conversationId}]:`, error);
				throw error;
			} finally {
				if (this.agentStarts.get(conversationId) === starting) this.agentStarts.delete(conversationId);
			}
		}, { signal });
		ipc.handle("agent-stop", async ({ conversationId }) => {
			logger.debug("agent-stop", { conversationId });
			const starting = this.agentStarts.get(conversationId);
			const agent = starting ? await starting.catch(() => void 0) : this.pencilAgents.get(conversationId);
			if (agent) {
				await agent.stop();
				if (this.pencilAgents.get(conversationId) === agent) this.pencilAgents.delete(conversationId);
			}
		}, { signal });
		ipc.handle("agent-steer", async ({ conversationId, prompt, files, userMessageExtension }) => {
			logger.debug("agent-steer", { conversationId });
			const agent = this.pencilAgents.get(conversationId);
			if (!agent?.steer) throw new Error(`Steering is not supported for this agent`);
			return agent.steer(userMessageExtension ? `${prompt}\n\n${userMessageExtension}` : prompt, files);
		}, { signal });
		ipc.on("open-temporary-document", async (type) => {
			logger.debug("open-temporary-document", type);
			this.emit("open-temporary-document", type);
		}, { signal });
		ipc.on("submit-prompt", async ({ prompt, model, files }) => {
			logger.debug("submit-prompt", prompt, model);
			await device.submitPrompt(prompt, model, void 0, files);
		}, { signal });
		ipc.on("toggle-design-mode", () => {
			logger.debug("toggle-design-mode");
			device.toggleDesignMode();
		}, { signal });
		ipc.on("set-left-sidebar-visible", ({ visible }) => {
			logger.debug("set-left-sidebar-visible");
			device.setLeftSidebarVisible(visible);
		}, { signal });
		ipc.on("load-file", async ({ fileURI }) => {
			const [uri, fragment] = fileURI.split("#", 2);
			device.loadFile(uri);
			if (fragment) try {
				await this.waitForDocumentReady(uri);
				this.ipcMap.get(uri)?.notify("reveal-node", decodeURIComponent(fragment));
			} catch (error) {
				logger.warn(`Couldn't reveal ${fragment} in ${uri}`, error);
			}
		}, { signal });
		ipc.handle("find-libraries", () => device.findLibraries(), { signal });
		ipc.on("turn-into-library", async () => {
			logger.debug("turn-into-library");
			await device.turnIntoLibrary();
		}, { signal });
		ipc.handle("browse-libraries", async ({ multiple }) => {
			return device.browseLibraries(multiple);
		}, { signal });
		ipc.handle("pick-files", async (options) => {
			return device.pickFiles(options);
		}, { signal });
		ipc.handle("pick-snapshot-extract-directory", async () => {
			return {
				supported: true,
				...await device.pickSnapshotExtractDirectory()
			};
		}, { signal });
		ipc.handle("write-snapshot-import", async (payload) => {
			return {
				supported: true,
				...await device.writeSnapshotImport(payload.destinationDir, payload.entries, payload.rootPenRelativePath)
			};
		}, { signal });
	}
	async stopAllAgents() {
		logger.debug("stopAllAgents()");
		for (const [, agent] of this.pencilAgents) await agent.stop();
	}
	probeAgent(device, agentType) {
		const existing = this.inFlightProbes.get(agentType);
		if (existing) {
			existing.abortController.abort();
			this.inFlightProbes.delete(agentType);
		}
		const abortController = new AbortController();
		const probe = this.runAgentProbe(device, agentType, abortController).finally(() => {
			this.inFlightProbes.delete(agentType);
		});
		this.inFlightProbes.set(agentType, {
			promise: probe,
			abortController
		});
		return probe;
	}
	async runAgentProbe(device, agentType, abortController) {
		if (!this.createAgent) throw new Error("Agents are not supported by this host");
		if (agentType === "claude") {
			if ([
				"aws-bedrock",
				"google-vertex",
				"microsoft-foundry",
				"custom"
			].includes(device.getAgentLoginType?.("claude") ?? "subscription")) return { status: "external-config" };
		}
		return this.createAgent(agentType, {
			packagePath: device.getAgentPackagePath(agentType),
			executablePath: device.getAgentExecutablePath?.(agentType),
			apiKey: device.getAgentApiKey(agentType),
			useHttp1: device.getAgentUseHttp1?.(agentType),
			env: device.getAgentEnv(agentType),
			inProcessToolHandler: async () => ({
				isError: false,
				content: [{
					type: "text",
					text: "OK"
				}]
			})
		}).probe(abortController);
	}
	async invokeAgent(obj) {
		const { prompt, device, modelID, agentType, conversationId, penInference, sessionId, files, disallowedTools, subagent, agentMultiplier, parallelMode, userMessageExtension, permissionMode, computerUse, effort, fullEffortFromStart, skillNames } = obj;
		if (!this.createAgent || this.appFolderPath === void 0 || this.mcpAppName === void 0 || this.getAppState == null) throw new Error("Agents are not supported by this host");
		const getAppState = this.getAppState;
		const ipc = this.ipcMap.get(device.getResourceURI());
		if (!ipc) throw new Error(`IPC not found for resource: ${device.getResourceURI()}`);
		logger.debug(`invokeAgent with conversationId: ${conversationId}, sessionId: ${sessionId}`);
		const enableSpawnAgents = agentMultiplier !== void 0 && agentMultiplier > 1;
		const disallowedToolsBySubagent = subagent ? ["get_app_state", "spawn_agents"] : [];
		const disabledBrowserTool = device.supportsWebsiteImport?.() ? "browser" : "import_website";
		const disabledCommentsTools = device.supportsComments?.() === false ? ["comments"] : [];
		const finalPrompt = await getUserPrompt(ipc, prompt, conversationId, sessionId == null, getAppState, agentMultiplier, userMessageExtension, parallelMode);
		const enableStartTask = !sessionId;
		const enableOpenCanvas = !enableStartTask && device.getDocumentState() === void 0;
		const finalDisallowedTools = [
			...!enableStartTask ? [START_TASK_TOOL] : [],
			...!enableOpenCanvas ? [OPEN_CANVAS_TOOL] : [],
			...disallowedTools || [],
			...disallowedToolsBySubagent,
			...!enableSpawnAgents ? ["spawn_agents"] : [],
			disabledBrowserTool,
			...disabledCommentsTools
		];
		let finalFiles = files ?? [];
		let externalSkillChars = 0;
		if (skillNames && skillNames.length > 0) {
			const skillFiles = await device.getSkills(skillNames, agentType);
			finalFiles = [...finalFiles, ...skillFiles];
			externalSkillChars = skillFiles.reduce((sum, f) => f.type === "text" ? sum + f.content.length : sum, 0);
		}
		const systemPrompt = await getSystemPrompt(device);
		const skillDocsChars = systemPrompt.length + externalSkillChars;
		const injectedPromptChars = finalPrompt.length - prompt.length;
		const inProcessToolHandler = async (toolName, input, toolUseID) => {
			logger.debug("in-process MCP tool call", {
				conversationId,
				toolName,
				input,
				toolUseID
			});
			try {
				if (toolName === "get_app_state") return {
					isError: false,
					content: [{
						type: "text",
						text: getAppState()
					}]
				};
				const uri = toolDocumentURI(device, input);
				const toolCallIPC = uri ? await this.resolveToolIPC(uri) : ipc;
				if (!toolCallIPC) return {
					isError: true,
					content: [{
						type: "text",
						text: `Could not open ${JSON.stringify(uri)}. Pass the URI of an existing .pen document, or ${JSON.stringify(device.getResourceURI())} for the current document.`
					}]
				};
				const resp = await toolCallIPC.request(toolName.replaceAll("_", "-"), {
					conversationId,
					id: toolUseID,
					...input
				}, TOOL_TIMEOUTS_MS[toolName]);
				if (!resp.success) {
					logger.warn(`agent tool ${toolName} (${toolUseID}) returned an error [conversationId:${conversationId}]:`, resp.error);
					return {
						isError: true,
						content: [{
							type: "text",
							text: resp.error
						}]
					};
				}
				if (resp.result.image) return {
					isError: false,
					content: [{
						type: "image",
						data: resp.result.image,
						mimeType: resp.result.mimeType
					}]
				};
				if (Array.isArray(resp.result.images) && resp.result.images.length > 0) {
					const content = [];
					if (resp.result.message) content.push({
						type: "text",
						text: resp.result.message
					});
					for (const img of resp.result.images) if (img?.image && img?.mimeType) content.push({
						type: "image",
						data: img.image,
						mimeType: img.mimeType
					});
					if (content.length > 0) return {
						isError: false,
						content
					};
				}
				return {
					isError: false,
					content: [{
						type: "text",
						text: resp.result.message ?? JSON.stringify(resp.result)
					}]
				};
			} catch (err) {
				return {
					isError: true,
					content: [{
						type: "text",
						text: err.toString()
					}]
				};
			}
		};
		const agentConfig = {
			filePath: device.getResourceURI(),
			model: modelID,
			sessionId,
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
			computerUsePath: computerUse ? device.getComputerUsePath?.() : void 0,
			systemPrompt,
			effort,
			fullEffortFromStart,
			penMCPParams: {
				folderPath: this.appFolderPath,
				appName: this.mcpAppName,
				conversationId,
				enableSpawnAgents,
				enableStartTask,
				enableOpenCanvas
			}
		};
		const agent = this.createAgent(agentType, agentConfig);
		agent.on("session-event", (event) => {
			const usageToStamp = event.type === "usage-update" ? event.usage : event.type === "end" && event.content.reason !== "stopped" ? event.content.usage : void 0;
			if (usageToStamp) {
				usageToStamp.skillDocsTokensEstimate = estimateTokensFromChars(skillDocsChars);
				usageToStamp.injectedPromptTokensEstimate = estimateTokensFromChars(injectedPromptChars);
			}
			if (event.type !== "permission-request") ipc.notify("agent-session-event", {
				conversationId,
				event
			});
			switch (event.type) {
				case "tool-use":
					if (!event.streaming) logger.info(`agent called tool ${event.name} (${event.id}) [conversationId:${conversationId}]`);
					if (event.name === "mcp__pencil__execute" && event.streaming) {
						if (!event.input?.input) break;
						ipc.notify("execute-streaming", {
							conversationId,
							uri: event.input?.uri,
							input: event.input?.input,
							id: event.id,
							partial: true
						});
					} else if (event.name === "mcp__pencil__spawn_agents" && event.streaming) ipc.notify("spawn-agents-streaming", {
						conversationId,
						uri: event.input?.uri,
						config: event.input?.config,
						id: event.id,
						partial: true
					});
					break;
				case "permission-request":
					(async () => {
						try {
							const { result } = await ipc.request("permission-request", {
								conversationId,
								toolName: event.name,
								input: event.input
							}, -1);
							event.resolve(result);
						} catch {
							event.resolve("deny");
						}
					})();
					break;
				case "tool-result":
					if (event.success) logger.debug(`agent tool ${event.id} succeeded [conversationId:${conversationId}]`);
					else logger.warn(`agent tool ${event.id} failed [conversationId:${conversationId}]`);
					break;
				case "end":
					switch (event.content.reason) {
						case "finished":
							logger.info(`agent finished [conversationId:${conversationId}]`, event.content.usage);
							break;
						case "stopped":
							logger.info(`agent was stopped [conversationId:${conversationId}]`);
							break;
						case "failed": logger.warn(`agent failed [conversationId:${conversationId}]: ${event.content.message}`, event.content.usage);
					}
					if (this.pencilAgents.get(conversationId) === agent) this.pencilAgents.delete(conversationId);
			}
		});
		agent.execute(finalPrompt, finalFiles);
		return agent;
	}
	async removeResource(resourceURI, options) {
		logger.debug("removeResource:", resourceURI);
		const ipc = this.ipcMap.get(resourceURI);
		this.resourceRegistrations.get(resourceURI)?.abort();
		this.resourceRegistrations.delete(resourceURI);
		if (ipc) {
			this.ipcMap.delete(resourceURI);
			if (!options?.skipIPCDispose) ipc.dispose();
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
		this.settlePendingDocuments(resourceURI, /* @__PURE__ */ new Error(`Document closed: ${resourceURI}`));
	}
	async attachDocument(ipc, device, request) {
		const fromURI = device.getResourceURI();
		logger.debug("attach-document", fromURI, request);
		if (!device.attachDocument) throw new Error("This host can't attach a document");
		if (device.getDocumentState() !== void 0 || this.attachingDevices.has(device)) throw new Error(`${fromURI} already has a document`);
		this.attachingDevices.add(device);
		try {
			if (request.kind === AttachDocumentKind.Existing && this.deviceMap.has(request.uri)) {
				if (this.hasRunningAgent(request.uri)) throw new Error(`${request.uri} is open in another editor where an agent is working, so it can't be opened in this chat. Don't work on it from here. Stop this conversation and tell the user to continue in the editor that has the document open.`);
				if (!await this.releaseDocument?.(request.uri) || this.deviceMap.has(request.uri)) throw new Error(`${request.uri} is open in another editor and stays there. Ask the user how to continue.`);
			}
			await device.attachDocument(request);
		} finally {
			this.attachingDevices.delete(device);
		}
		if (this.deviceMap.get(fromURI) !== device) throw new Error(`Document closed: ${fromURI}`);
		const toURI = device.getResourceURI();
		this.moveResource(fromURI, toURI);
		const state = device.getDocumentState();
		if (!state) throw new Error(`${toURI} has no document`);
		ipc.notify("load-document-content", {
			...device.getLoadDocumentContent(),
			state
		});
		if (this.initializedDocuments.has(toURI)) this.settlePendingDocuments(toURI);
		return state;
	}
	hasRunningAgent(resourceURI) {
		return (this.deviceConversations.get(resourceURI) ?? []).some((id) => this.pencilAgents.has(id) || this.agentStarts.has(id));
	}
	moveResource(fromURI, toURI) {
		if (fromURI === toURI) return;
		if (this.deviceMap.has(toURI)) throw new Error(`${toURI} is already open`);
		moveKey(this.ipcMap, fromURI, toURI);
		moveKey(this.deviceMap, fromURI, toURI);
		moveKey(this.resourceRegistrations, fromURI, toURI);
		moveKey(this.deviceConversations, fromURI, toURI);
		if (this.initializedDocuments.delete(fromURI)) this.initializedDocuments.add(toURI);
		if (this.lastFocusedResource === fromURI) this.lastFocusedResource = toURI;
	}
	notifyAll(event, payload) {
		for (const [_name, ipc] of this.ipcMap) ipc.notify(event, payload);
		for (const ipc of this.appPages) ipc.notify(event, payload);
	}
	startMCPTransport() {
		if (!this.mcpTransport) throw new Error("MCP transport is not supported by this host");
		this.mcpTransport.setHandlerForGetIPC((document) => this.getMCPToolIPC(document));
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
	stopMCPTransport() {
		this.mcpTransport?.stop();
	}
	notifyConnectedAgents(targetIPC) {
		if (targetIPC) targetIPC.notify("connected-agents-changed", Array.from(this.connectedAgents));
		else this.notifyAll("connected-agents-changed", Array.from(this.connectedAgents));
	}
	updateLastResource(lastFocusedResource) {
		this.lastFocusedResource = lastFocusedResource;
	}
	getResourceDevice(resourceURI) {
		return this.deviceMap.get(resourceURI);
	}
	getFocusedResource() {
		if (this.lastFocusedResource) return this.deviceMap.get(this.lastFocusedResource);
	}
	getFocusedResourceAndIPC() {
		if (this.lastFocusedResource) return {
			device: this.deviceMap.get(this.lastFocusedResource),
			ipc: this.ipcMap.get(this.lastFocusedResource)
		};
		return {
			device: void 0,
			ipc: void 0
		};
	}
	async resolveToolIPC(uri) {
		const resourceURI = this.ipcMap.has(uri) ? uri : await this.openFile?.(uri);
		if (!resourceURI) return;
		await this.waitForDocumentReady(resourceURI);
		return this.ipcMap.get(resourceURI);
	}
	async getMCPToolIPC(document) {
		const uri = toolDocumentURI(this.getFocusedResource(), document);
		const ipc = uri ? await this.resolveToolIPC(uri) : void 0;
		if (ipc) return ipc;
		if (this.lastFocusedResource) return this.ipcMap.get(this.lastFocusedResource);
	}
	getConnectedAgents() {
		return Array.from(this.connectedAgents);
	}
};
function toolDocumentURI(device, { uri, filePath }) {
	if (typeof uri === "string" && uri) return uri;
	if (typeof filePath === "string" && filePath) return device?.getFileURIForPath(filePath);
}
async function getUserPrompt(ipc, prompt, conversationId, isFirstTurn, getAppState, agentMultiplier, userMessageExtension, parallelMode) {
	let finalPrompt = prompt;
	if (agentMultiplier !== void 0 && agentMultiplier > 1 && parallelMode !== "side-by-side") finalPrompt = getPromptWithMultiplier(finalPrompt, agentMultiplier);
	if (userMessageExtension) finalPrompt += `\n\n${userMessageExtension}`;
	if (isFirstTurn) finalPrompt += `\n\n<app_state>\n${getAppState()}\n</app_state>\n\nThis is the result of \`get_app_state\` from the start of this conversation, so you don't need to call it now. Call \`get_app_state\` again when you need the current list of open documents.`;
	const editorState = await ipc.request("get-turn-context", {
		conversationId,
		isFirstTurn
	});
	if (editorState === "") return finalPrompt;
	finalPrompt += `\n\n<editor_state>\n${editorState}\n</editor_state>\n\n${isFirstTurn ? "This editor state was read immediately before your turn and is valid starting context for the current document. Do not treat it as stale or unsafe by default." : "These values were read immediately before your turn and replace the same values from earlier turns. For anything else that may have changed, read the current state through `execute`."}`;
	return finalPrompt;
}
function getPromptWithMultiplier(prompt, agentMultiplier) {
	return `Do the following task by splitting the work in parallel if needed to MAXIMUM ${agentMultiplier - 1} extra designer agents using the \`spawn_agents\` tool besides the currently running agent. This session should be dedicated and continue to design the last part of the split work:

${prompt}

After you called \`spawn_agents\` tool, continue with the last part of the split work.`;
}
const FINAL_MESSAGE_RULE = `<final_message>
The user sees the canvas live, so don't recap your canvas work. End with one short sentence or nothing, mentioning only what they must know: something you couldn't do, a decision for them, or a link to an output file. Answers and text the user asked for are given in full.
</final_message>`;
async function getSystemPrompt(device) {
	return `<path>SKILL.md</path>\n<content>${await device.readSkillFile("SKILL.md")}</content>\n\n${FINAL_MESSAGE_RULE}`;
}
//#endregion
export { IPCDeviceManager, browserPreviewFileName, browserPreviewFilePath, browserPreviewsDocumentDir };

//# sourceMappingURL=index.mjs.map