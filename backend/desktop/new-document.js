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
exports.emptyDocumentContent = emptyDocumentContent;
exports.createDocumentInFolder = createDocumentInFolder;
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const node_url_1 = require("node:url");
const schema_1 = require("@ha/schema");
const shared_1 = require("@ha/shared");
function emptyDocumentContent() {
    const document = {
        version: schema_1.CURRENT_SCHEMA_VERSION,
        children: [],
    };
    return JSON.stringify(document, null, 2);
}
async function createDocumentInFolder(folderPath, fileName = shared_1.NEW_DOCUMENT_FILE_NAME) {
    const ext = path.extname(fileName);
    const base = path.basename(fileName, ext);
    const content = emptyDocumentContent();
    for (let counter = 0;; counter++) {
        const candidate = path.join(folderPath, counter === 0 ? fileName : `${base}-${counter + 1}${ext}`);
        // An exclusive create fails when the name is taken, so two chats never
        // get the same file.
        try {
            await fs.promises.writeFile(candidate, content, { flag: "wx" });
            return (0, node_url_1.pathToFileURL)(candidate).href;
        }
        catch (e) {
            if (e.code !== "EEXIST") {
                throw e;
            }
        }
    }
}
