"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.getClaudeCodePackagePath = getClaudeCodePackagePath;
exports.getClaudeCodeEnv = getClaudeCodeEnv;
const node_path_1 = __importDefault(require("node:path"));
const electron_1 = require("electron");
const config_1 = require("./config");
function getClaudeCodePackagePath() {
    if (!electron_1.app.isPackaged) {
        return undefined;
    }
    const appPath = electron_1.app.getAppPath();
    const asarUnpackedPath = appPath.replace(/\.asar$/, ".asar.unpacked");
    return node_path_1.default.join(asarUnpackedPath, "node_modules", "@anthropic-ai");
}
function getClaudeCodeEnv(apiKey) {
    const loginType = config_1.desktopConfig.get("claudeLoginType");
    const baseEnv = Object.assign(Object.assign({}, process.env), { ANTHROPIC_BETAS: "fine-grained-tool-streaming-2025-05-14" });
    const customFlags = {};
    switch (loginType) {
        case "api-key":
            customFlags.ANTHROPIC_API_KEY = apiKey;
            break;
        case "aws-bedrock":
            customFlags.CLAUDE_CODE_USE_BEDROCK = "1";
            break;
        case "google-vertex":
            customFlags.CLAUDE_CODE_USE_VERTEX = "1";
            break;
        case "microsoft-foundry":
            customFlags.CLAUDE_CODE_USE_FOUNDRY = "1";
            break;
    }
    return Object.assign(Object.assign({}, baseEnv), customFlags);
}
