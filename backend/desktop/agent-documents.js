"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.penFilePath = penFilePath;
exports.ensurePenFile = ensurePenFile;
const node_fs_1 = __importDefault(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const node_url_1 = require("node:url");
const new_document_1 = require("./new-document");
// The path of the .pen file a file:// uri names. Undefined for any other uri.
function penFilePath(uri) {
    let filePath;
    try {
        filePath = (0, node_url_1.fileURLToPath)(uri);
    }
    catch (_a) {
        return undefined;
    }
    return node_path_1.default.extname(filePath).toLowerCase() === ".pen" ? filePath : undefined;
}
// The .pen file a file:// uri names, created empty when it's missing.
// Undefined for any other uri.
async function ensurePenFile(uri) {
    const filePath = penFilePath(uri);
    if (filePath === undefined) {
        return undefined;
    }
    let created = false;
    try {
        await node_fs_1.default.promises.writeFile(filePath, (0, new_document_1.emptyDocumentContent)(), {
            flag: "wx",
        });
        created = true;
    }
    catch (error) {
        if (error.code !== "EEXIST") {
            throw new Error(`OpenCanvas couldn't create ${filePath}: ${error}`);
        }
    }
    return { uri: (0, node_url_1.pathToFileURL)(filePath).href, created };
}
