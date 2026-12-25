"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.showSaveDialog = exports.showOpenDialog = void 0;
const node_path_1 = __importDefault(require("node:path"));
const electron_1 = require("electron");
const config_1 = require("./config");
// NOTE(zaza): see https://github.com/electron/electron/blob/main/docs/breaking-changes.md#behavior-changed-dialog-methods-default-to-downloads-directory
exports.showOpenDialog = (async (...args) => {
    var _a;
    const options = args[args.length - 1];
    args[args.length - 1] = Object.assign(Object.assign({}, options), { defaultPath: (_a = options.defaultPath) !== null && _a !== void 0 ? _a : config_1.desktopConfig.get("lastDialogDirectory") });
    const result = await electron_1.dialog.showOpenDialog(...args);
    if (!result.canceled && result.filePaths.length > 0) {
        config_1.desktopConfig.set("lastDialogDirectory", node_path_1.default.dirname(result.filePaths[0]));
    }
    return result;
});
exports.showSaveDialog = (async (...args) => {
    var _a;
    const options = args[args.length - 1];
    args[args.length - 1] = Object.assign(Object.assign({}, options), { defaultPath: (_a = options.defaultPath) !== null && _a !== void 0 ? _a : config_1.desktopConfig.get("lastDialogDirectory") });
    const result = await electron_1.dialog.showSaveDialog(...args);
    if (!result.canceled) {
        config_1.desktopConfig.set("lastDialogDirectory", node_path_1.default.dirname(result.filePath));
    }
    return result;
});
