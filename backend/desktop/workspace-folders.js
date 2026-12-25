"use strict";
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
Object.defineProperty(exports, "__esModule", { value: true });
exports.CHATS_WITHOUT_FOLDER_KEY = void 0;
exports.documentIdentity = documentIdentity;
exports.chosenWorkspaceFolder = chosenWorkspaceFolder;
exports.chooseWorkspaceFolder = chooseWorkspaceFolder;
exports.moveChosenWorkspaceFolder = moveChosenWorkspaceFolder;
exports.configuredChatWorkspaceFolders = configuredChatWorkspaceFolders;
exports.forgetChatWorkspaceFolders = forgetChatWorkspaceFolders;
exports.normalizeWorkspaceFolder = normalizeWorkspaceFolder;
exports.agentWorkspace = agentWorkspace;
exports.documentAgentWorkspace = documentAgentWorkspace;
exports.workspaceKeyForURI = workspaceKeyForURI;
exports.chatWorkspaceKey = chatWorkspaceKey;
exports.workspaceFolderOfKey = workspaceFolderOfKey;
exports.recentWorkspaceFolders = recentWorkspaceFolders;
exports.isWorkspaceFolder = isWorkspaceFolder;
exports.abbreviateHomeFolder = abbreviateHomeFolder;
const fs = __importStar(require("node:fs"));
const os = __importStar(require("node:os"));
const path = __importStar(require("node:path"));
const node_url_1 = require("node:url");
const shared_1 = require("@ha/shared");
const config_1 = require("./config");
const recent_files_1 = require("./recent-files");
const utils_1 = require("./utils");
const MAX_RECENT_WORKSPACE_FOLDERS = 10;
// The chats without a document or a folder are listed together.
exports.CHATS_WITHOUT_FOLDER_KEY = "chats-without-folder";
// What stays of a document's URI when it is renamed. A draft is alone in its
// own folder and a cloud document has an id. A file on disk has only its path.
function documentIdentity(uri) {
    const cloud = (0, shared_1.cloudDocumentIdentity)(uri);
    if (cloud != null) {
        return cloud;
    }
    if ((0, utils_1.isManagedDocumentURI)(uri)) {
        const folder = uri.slice(0, uri.lastIndexOf("/"));
        if ((0, utils_1.isManagedDocumentURI)(folder)) {
            return folder;
        }
    }
    return uri;
}
// The folder the user picked for the document. It stays on this machine, also
// for a cloud document.
function chosenWorkspaceFolder(uri) {
    return config_1.desktopConfig.get("workspaceFolders")[documentIdentity(uri)];
}
function chooseWorkspaceFolder(uri, folder) {
    const identity = documentIdentity(uri);
    const folders = Object.assign({}, config_1.desktopConfig.get("workspaceFolders"));
    if (folder != null) {
        folders[identity] = normalizeWorkspaceFolder(folder);
    }
    else if (identity in folders) {
        delete folders[identity];
    }
    else {
        return;
    }
    config_1.desktopConfig.set("workspaceFolders", folders);
}
function moveChosenWorkspaceFolder(fromURI, toURI) {
    const from = documentIdentity(fromURI);
    const to = documentIdentity(toURI);
    if (from === to) {
        return;
    }
    const folders = Object.assign({}, config_1.desktopConfig.get("workspaceFolders"));
    const folder = folders[from];
    delete folders[from];
    delete folders[to];
    if (folder != null) {
        folders[to] = folder;
    }
    config_1.desktopConfig.set("workspaceFolders", folders);
}
// NOTE: Chats without a document used to keep their folder here, by their
// URI. The chat store keeps it now.
function configuredChatWorkspaceFolders() {
    const folders = config_1.desktopConfig.get("workspaceFolders");
    const chats = [];
    for (const uri in folders) {
        const id = (0, shared_1.chatDocumentId)(uri);
        if (id != null) {
            chats.push({ id, folder: folders[uri] });
        }
    }
    return chats;
}
function forgetChatWorkspaceFolders() {
    const folders = config_1.desktopConfig.get("workspaceFolders");
    const kept = {};
    for (const uri in folders) {
        if ((0, shared_1.chatDocumentId)(uri) == null) {
            kept[uri] = folders[uri];
        }
    }
    config_1.desktopConfig.set("workspaceFolders", kept);
}
// One folder has one spelling, so the chats and documents in it share a key.
// The case is left alone: a file system can tell names apart by it.
function normalizeWorkspaceFolder(folder) {
    return path.resolve(folder);
}
function agentWorkspace(chosenFolder, scratchFolder, identity) {
    return {
        folder: chosenFolder,
        chosen: chosenFolder != null,
        cwd: chosenFolder !== null && chosenFolder !== void 0 ? chosenFolder : scratchFolder,
        key: chosenFolder !== null && chosenFolder !== void 0 ? chosenFolder : identity,
    };
}
// `resourceFolder` is where the document keeps its own files.
function documentAgentWorkspace(uri, kind, resourceFolder) {
    const identity = documentIdentity(uri);
    switch (kind) {
        case shared_1.DocumentKind.File: {
            const chosen = chosenWorkspaceFolder(uri);
            // NOTE: The folder a file is in is no pick, also when it is stored.
            if (chosen != null && chosen !== resourceFolder) {
                return agentWorkspace(chosen, resourceFolder, identity);
            }
            // A file on disk works in the folder it is in.
            return {
                folder: resourceFolder,
                chosen: false,
                cwd: resourceFolder,
                key: resourceFolder,
            };
        }
        case shared_1.DocumentKind.Managed: {
            return agentWorkspace(chosenWorkspaceFolder(uri), resourceFolder, identity);
        }
        case shared_1.DocumentKind.Bundled: {
            // NOTE(sedivy): A bundled file is read only, so it can't point anywhere.
            return agentWorkspace(undefined, resourceFolder, identity);
        }
        default: {
            const missing = kind;
            throw new Error(`Unhandled document kind: ${missing}`);
        }
    }
}
// The key of the workspace a document is in, without opening it. Pass the
// chosen folders when resolving many.
function workspaceKeyForURI(uri, chosenFolders = config_1.desktopConfig.get("workspaceFolders")) {
    if ((0, shared_1.isBundledDocumentURI)(uri)) {
        return uri;
    }
    const chosen = chosenFolders[documentIdentity(uri)];
    if (chosen != null) {
        return chosen;
    }
    if (uri.startsWith("file:") && !(0, utils_1.isManagedDocumentURI)(uri)) {
        try {
            return path.dirname((0, node_url_1.fileURLToPath)(uri));
        }
        catch (_a) {
            // A malformed stored URI only groups with itself.
        }
    }
    return documentIdentity(uri);
}
// A chat with a document is in the document's workspace. One without works
// in its own folder.
function chatWorkspaceKey(startingFile, folder, chosenFolders) {
    if (startingFile != null) {
        return workspaceKeyForURI(startingFile, chosenFolders);
    }
    return folder !== null && folder !== void 0 ? folder : exports.CHATS_WITHOUT_FOLDER_KEY;
}
// A chat or a document without a folder has a key that isn't a path.
function workspaceFolderOfKey(key) {
    return path.isAbsolute(key) ? key : undefined;
}
// `chatWorkspaces` are the workspace keys of the recent chats, newest first.
async function recentWorkspaceFolders(chatWorkspaces) {
    const opened = (0, recent_files_1.getOpenedDocuments)();
    const openedURIs = Object.keys(opened);
    openedURIs.sort((a, b) => opened[b] - opened[a]);
    const chosenFolders = config_1.desktopConfig.get("workspaceFolders");
    const candidates = new Set();
    for (const key of [
        ...chatWorkspaces,
        ...openedURIs.map((uri) => workspaceKeyForURI(uri, chosenFolders)),
    ]) {
        if (candidates.size >= MAX_RECENT_WORKSPACE_FOLDERS) {
            break;
        }
        // A chat or a document without a folder has a key that isn't a path.
        if (path.isAbsolute(key)) {
            candidates.add(key);
        }
    }
    const folders = [...candidates];
    const exists = await Promise.all(folders.map(isWorkspaceFolder));
    return folders.filter((_, i) => exists[i]);
}
async function isWorkspaceFolder(folderPath) {
    if (!path.isAbsolute(folderPath)) {
        return false;
    }
    try {
        return (await fs.promises.stat(folderPath)).isDirectory();
    }
    catch (_a) {
        return false;
    }
}
function abbreviateHomeFolder(folderPath) {
    const home = os.homedir();
    if (folderPath === home || folderPath.startsWith(home + path.sep)) {
        return `~${folderPath.slice(home.length)}`;
    }
    return folderPath;
}
