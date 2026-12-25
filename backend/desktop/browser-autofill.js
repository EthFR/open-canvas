"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.registerBrowserAutofill = registerBrowserAutofill;
const electron_1 = __importDefault(require("electron"));
const constants_1 = require("./constants");
/**
 * Opens the system's saved passwords for the focused field of a browser page.
 * browser-node-preload.ts sends this from browser nodes and their popups.
 */
function registerBrowserAutofill() {
    if (!constants_1.IS_MAC) {
        return;
    }
    electron_1.default.ipcMain.on("browser:autofill-password", () => {
        // What AppKit's own Edit > AutoFill > Passwords… item sends.
        electron_1.default.Menu.sendActionToFirstResponder("_handleInsertFromPasswordsCommand:");
    });
}
