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
exports.PREVIEW_URL_HOST = exports.PREVIEWS_FOLDER = void 0;
exports.getPreviewPathForURI = getPreviewPathForURI;
exports.movePreview = movePreview;
exports.deletePreview = deletePreview;
exports.getPreviewPathForRequest = getPreviewPathForRequest;
const node_crypto_1 = require("node:crypto");
const fs = __importStar(require("node:fs"));
const path = __importStar(require("node:path"));
const shared_1 = require("@ha/shared");
const constants_1 = require("./constants");
const logger_1 = require("./logger");
const utils_1 = require("./utils");
exports.PREVIEWS_FOLDER = path.join(constants_1.CONFIG_FOLDER, "previews");
exports.PREVIEW_URL_HOST = "preview";
const PREVIEW_FILE_NAME = /^[a-zA-Z0-9._-]+\.png$/;
function getPreviewPathForURI(fileURI) {
    const filePath = (0, utils_1.getFilePathForURI)(fileURI);
    let id;
    if ((0, utils_1.documentKindForURI)(fileURI) === shared_1.DocumentKind.Managed) {
        id = path.basename(path.dirname(filePath));
    }
    else {
        id = (0, node_crypto_1.createHash)("sha256").update(filePath).digest("hex").slice(0, 32);
    }
    return path.join(exports.PREVIEWS_FOLDER, `${id}.png`);
}
async function movePreview(fromURI, toURI) {
    try {
        await fs.promises.rename(getPreviewPathForURI(fromURI), getPreviewPathForURI(toURI));
    }
    catch (e) {
        if (e.code !== "ENOENT") {
            logger_1.logger.warn("Failed to move preview", e);
        }
    }
}
async function deletePreview(fileURI) {
    try {
        await fs.promises.rm(getPreviewPathForURI(fileURI), { force: true });
    }
    catch (e) {
        logger_1.logger.warn("Failed to delete preview", e);
    }
}
function getPreviewPathForRequest(requestPath) {
    const fileName = path.basename(requestPath);
    if (!PREVIEW_FILE_NAME.test(fileName)) {
        logger_1.logger.error(`Rejected preview request for ${requestPath}`);
        return;
    }
    return path.join(exports.PREVIEWS_FOLDER, fileName);
}
