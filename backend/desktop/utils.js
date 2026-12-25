"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.getBundledDocumentPath = getBundledDocumentPath;
exports.getFilePathForURI = getFilePathForURI;
exports.isPathInside = isPathInside;
exports.isManagedDocumentURI = isManagedDocumentURI;
exports.chatTabName = chatTabName;
exports.documentKindForURI = documentKindForURI;
const node_path_1 = __importDefault(require("node:path"));
const node_url_1 = require("node:url");
const i18n_1 = require("@ha/i18n");
const shared_1 = require("@ha/shared");
const constants_1 = require("./constants");
function getBundledDocumentPath(uri) {
    const fileName = (0, shared_1.bundledDocumentFileName)(uri);
    if (fileName == null || fileName !== node_path_1.default.basename(fileName)) {
        throw new Error(`${uri} is not a bundled document`);
    }
    return node_path_1.default.join(constants_1.BUNDLED_DOCUMENTS_FOLDER, fileName);
}
function getFilePathForURI(uri) {
    if ((0, shared_1.isBundledDocumentURI)(uri)) {
        return getBundledDocumentPath(uri);
    }
    return (0, node_url_1.fileURLToPath)(uri);
}
function isPathInside(filePath, folderPath) {
    const relativePath = node_path_1.default.relative(folderPath, filePath);
    return (relativePath !== "" &&
        relativePath !== ".." &&
        !relativePath.startsWith(`..${node_path_1.default.sep}`) &&
        !node_path_1.default.isAbsolute(relativePath));
}
const MANAGED_URI_PREFIX = `${(0, node_url_1.pathToFileURL)(constants_1.DOCUMENTS_FOLDER).href}/`;
function isManagedDocumentURI(fileURI) {
    return fileURI.startsWith(MANAGED_URI_PREFIX);
}
function chatTabName() {
    return (0, i18n_1.getIntl)().formatMessage({
        id: "desktop.tab.newChat",
        defaultMessage: "New chat",
    });
}
function documentKindForURI(fileURI) {
    if ((0, shared_1.isBundledDocumentURI)(fileURI)) {
        return shared_1.DocumentKind.Bundled;
    }
    // NOTE: The only documents the desktop app opens over http(s) are cloud
    // documents, which save on their own like drafts.
    if (/^https?:\/\//i.test(fileURI)) {
        return shared_1.DocumentKind.Managed;
    }
    if (isManagedDocumentURI(fileURI)) {
        return shared_1.DocumentKind.Managed;
    }
    return shared_1.DocumentKind.File;
}
