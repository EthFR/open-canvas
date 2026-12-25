import * as fs from "node:fs";
import * as path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { browserPreviewFilePath } from "@ha/ipc";
import { CURRENT_SCHEMA_VERSION } from "@ha/schema";
import { DocumentContentKind, DocumentKind, DocumentSaveResult, DocumentSource, FileReadErrorCode, IPCError, IPCHost, IPCSendResult, browserPreviewNodePath, goodiesFilePath } from "@ha/shared";
import EventEmitter from "eventemitter3";
//#region src/headless-resource-device.ts
var HeadlessResourceDevice = class extends EventEmitter {
	constructor(options) {
		super();
		this.isDirty = false;
		this.account = void 0;
		this.agents = void 0;
		this.inputPath = options.inputPath;
		this.outputPath = options.outputPath;
		const documentPath = options.inputPath || options.outputPath;
		if (!documentPath) throw new Error("A headless device needs an input or an output path");
		this.documentPath = documentPath;
		this.ipc = options.ipc;
		this.hostVersion = options.hostVersion;
		this.appFolderPath = options.appFolderPath;
		this.browserPreviewsFolder = options.browserPreviewsFolder;
		this.account = options.account;
		this.agents = options.agents;
		if (options.inputContent !== void 0) this.fileContent = options.inputContent;
		else if (this.inputPath && fs.existsSync(this.inputPath)) this.fileContent = fs.readFileSync(this.inputPath, "utf8");
		else this.fileContent = JSON.stringify({
			version: CURRENT_SCHEMA_VERSION,
			children: []
		}, null, 2);
	}
	getResourceURI() {
		return pathToFileURL(this.documentPath).href;
	}
	getDocumentState() {
		return {
			fileURI: this.getResourceURI(),
			isDirty: this.isDirty,
			kind: this.getDocumentKind(),
			source: DocumentSource.File
		};
	}
	getLoadDocumentContent() {
		return {
			content: {
				kind: DocumentContentKind.Text,
				text: this.fileContent
			},
			source: DocumentSource.File
		};
	}
	getDeviceId() {
		return this.account?.getDeviceId() ?? "";
	}
	getHostVersion() {
		return this.hostVersion;
	}
	getSession() {
		return this.account?.getSession();
	}
	setSession(email, token) {
		this.requireAccount().setSession(email, token);
	}
	async readFile(uri) {
		const resolvedPath = this.resolveFilePath(uri);
		let data;
		try {
			data = await fs.promises.readFile(resolvedPath);
		} catch (error) {
			const code = error?.code;
			const message = error instanceof Error ? error.message : String(error);
			switch (code) {
				case "ENOENT": throw new IPCError(FileReadErrorCode.NotFound, message);
				case "EACCES":
				case "EPERM": throw new IPCError(FileReadErrorCode.NotPermitted, message);
				case "EISDIR": throw new IPCError(FileReadErrorCode.IsFolder, message);
				default: throw error;
			}
		}
		return new Uint8Array(data);
	}
	async rename(_uri, _name) {
		throw new Error("rename is not implemented yet");
	}
	async statFile(uri) {
		const resolvedPath = this.resolveFilePath(uri);
		try {
			const stats = await fs.promises.stat(resolvedPath);
			return {
				exists: true,
				isFile: stats.isFile(),
				mtimeMs: stats.mtimeMs
			};
		} catch (error) {
			if (error && typeof error === "object" && "code" in error && error.code === "ENOENT") return {
				exists: false,
				isFile: false
			};
			throw error;
		}
	}
	watchFile(_uri) {}
	unwatchFile(_uri) {}
	async writeFile(uri, contents) {
		this.requireOutputPath();
		const resolvedPath = this.resolveFilePath(uri);
		await fs.promises.mkdir(path.dirname(resolvedPath), { recursive: true });
		await fs.promises.writeFile(resolvedPath, contents);
	}
	async pickSavePath(options) {
		let defaultPath = options.defaultPath;
		if (!path.isAbsolute(defaultPath)) defaultPath = path.join(this.getResourceFolderPath(), defaultPath);
		return pathToFileURL(defaultPath).toString();
	}
	async saveResource(params) {
		const outputPath = this.requireOutputPath();
		const targetPath = params?.destinationPath || outputPath;
		const dir = path.dirname(targetPath);
		if (!fs.existsSync(dir)) await fs.promises.mkdir(dir, { recursive: true });
		const serialized = await this.ipc.request("serialize", {
			fileURI: this.getResourceURI(),
			userInitiated: true,
			newFileToken: false
		});
		this.fileContent = serialized.content;
		await fs.promises.writeFile(targetPath, this.fileContent, "utf8");
		this.isDirty = false;
		return DocumentSaveResult.Saved;
	}
	async submitPrompt(prompt, model, _selectedIDs, files) {
		this.emit("prompt-agent", prompt, model, files);
	}
	fileChanged() {
		this.isDirty = true;
		this.emit("file-changed");
	}
	async importFiles(files) {
		this.requireOutputPath();
		const baseDirectory = this.getResourceFolderPath();
		const result = new Array(files.length).fill(void 0);
		for (let i = 0; i < files.length; i++) {
			const { kind, fileName, fileContents } = files[i];
			let directory = baseDirectory;
			if (this.getDocumentKind() === DocumentKind.Managed) {
				directory = path.join(baseDirectory, `${kind}s`);
				await fs.promises.mkdir(directory, { recursive: true });
			}
			const ext = path.extname(fileName);
			const base = path.basename(fileName, ext);
			const buffer = Buffer.from(fileContents);
			let candidate = path.join(directory, `${base}${ext}`);
			let counter = 0;
			for (;;) {
				try {
					await fs.promises.writeFile(candidate, buffer, { flag: "wx" });
					result[i] = { fileURI: pathToFileURL(candidate).href };
					break;
				} catch (e) {
					if (e.code !== "EEXIST") throw e;
				}
				try {
					if ((await fs.promises.readFile(candidate)).equals(buffer)) {
						result[i] = { fileURI: pathToFileURL(candidate).href };
						break;
					}
				} catch (e) {
					if (e.code === "ENOENT" || e.code === "EISDIR") continue;
					throw e;
				}
				counter++;
				candidate = path.join(directory, `${base}-${counter}${ext}`);
			}
		}
		return result;
	}
	async importFileByUri(fileUriString, kind) {
		const sourceFile = fileURLToPath(fileUriString);
		const fileName = path.basename(sourceFile);
		const fileContents = fs.readFileSync(sourceFile);
		const [imported] = await this.importFiles([{
			kind,
			fileName,
			fileContents: fileContents.buffer
		}]);
		if (!imported) throw new Error("Failed to import file");
		return {
			fileURI: imported.fileURI,
			fileContents: fileContents.buffer
		};
	}
	getActiveThemeKind() {
		return "dark";
	}
	toggleDesignMode() {}
	setLeftSidebarVisible(_visible) {}
	getLastOnlineAt() {}
	setLastOnlineAt(_timestamp) {}
	getCurrentWorkspace() {
		return this.account?.getCurrentWorkspace();
	}
	setCurrentWorkspace(selection) {
		this.requireAccount().setCurrentWorkspace(selection);
	}
	signOut() {
		this.account?.signOut();
	}
	supportsWebAuthLoopback() {
		return false;
	}
	signInViaWeb(options) {
		return this.requireAccount().signInViaWeb(options);
	}
	cancelSignInViaWeb() {}
	openExternalUrl(url, _options) {
		this.account?.openExternalUrl(url);
	}
	getAgentPackagePath(_type) {}
	getAgentApiKey(type) {
		return this.agents?.getApiKey(type);
	}
	getAgentUseHttp1(type) {
		return this.agents?.getUseHttp1(type) ?? false;
	}
	getAgentEnv(type) {
		return this.agents?.getEnv(type);
	}
	agentIncludePartialMessages() {
		return false;
	}
	getResourceFolderPath() {
		if (this.inputPath) return path.dirname(path.resolve(this.inputPath));
		return path.dirname(path.resolve(this.documentPath));
	}
	getDocumentKind() {
		if (!this.inputPath) return DocumentKind.Managed;
		return DocumentKind.File;
	}
	async dispose() {
		this.removeAllListeners();
	}
	getAgentWorkspace() {
		const folder = this.workspaceFolder ?? this.getResourceFolderPath();
		return {
			folder,
			chosen: this.workspaceFolder != null,
			cwd: folder,
			key: folder
		};
	}
	setWorkspaceFolder(folder) {
		this.workspaceFolder = path.resolve(folder);
	}
	getFileURIForPath(filePath) {
		if (!path.isAbsolute(filePath)) filePath = path.join(this.getAgentWorkspace().cwd ?? this.getResourceFolderPath(), filePath);
		return pathToFileURL(filePath).toString();
	}
	async saveTempFile(_bytes, _ext, _name) {
		return "";
	}
	async cleanupTempFiles(_paths) {}
	loadFile(_filePath) {}
	async findLibraries() {
		return [];
	}
	async turnIntoLibrary() {}
	async browseLibraries(_multiple) {
		return [];
	}
	async pickFiles(_options) {
		return [];
	}
	async pickSnapshotExtractDirectory() {
		throw new Error("Not implemented");
	}
	async writeSnapshotImport(_destinationDir, _entries, _rootPenRelativePath) {
		throw new Error("Not implemented");
	}
	async readSkillFile(relativePath) {
		const skillRoot = path.join(this.appFolderPath, "out", "skills", "pen-dev");
		const filePath = path.resolve(skillRoot, relativePath);
		if (!filePath.startsWith(skillRoot + path.sep)) throw new Error(`Invalid skill path: "${relativePath}"`);
		return fs.promises.readFile(filePath, "utf8");
	}
	async getSkills() {
		return [];
	}
	requireOutputPath() {
		if (this.outputPath == null) throw new Error("This document is read only");
		return this.outputPath;
	}
	requireAccount() {
		if (this.account == null) throw new Error("This host has no account to sign in to");
		return this.account;
	}
	resolveFilePath(uri) {
		const previewNodePath = browserPreviewNodePath(uri);
		const goodie = goodiesFilePath(uri);
		let filePath;
		if (previewNodePath != null) filePath = browserPreviewFilePath(this.browserPreviewsFolder, this.getResourceURI(), previewNodePath);
		else if (uri.startsWith("file:")) filePath = fileURLToPath(uri);
		else if (goodie !== void 0) filePath = path.join(this.appFolderPath, "out", "goodies", goodie);
		else if (uri.startsWith("pencil:")) filePath = path.join(this.appFolderPath, "out", "data", decodeURIComponent(uri.substring(7)));
		else filePath = decodeURIComponent(uri);
		return path.isAbsolute(filePath) ? filePath : path.join(this.getResourceFolderPath(), filePath);
	}
};
//#endregion
//#region src/loopback-ipc.ts
function createLoopbackIPC() {
	const events = new EventEmitter();
	return new IPCHost((callback) => {
		events.on("message", callback);
		return () => {
			events.off("message", callback);
		};
	}, (message) => {
		events.emit("message", message);
		return IPCSendResult.Sent;
	});
}
//#endregion
//#region src/preview-request.ts
function toPreviewStamp(modifiedMs) {
	return Math.floor(modifiedMs / 1e3);
}
const EMPTY_PREVIEW_PNG = Buffer.from("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAAC0lEQVR42mNgAAIAAAUAAen63NgAAAAASUVORK5CYII=", "base64");
//#endregion
export { EMPTY_PREVIEW_PNG, HeadlessResourceDevice, createLoopbackIPC, toPreviewStamp };

//# sourceMappingURL=index.mjs.map