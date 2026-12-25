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
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.handleBrowserPopups = handleBrowserPopups;
const path = __importStar(require("node:path"));
const i18n_1 = require("@ha/i18n");
const electron_1 = __importDefault(require("electron"));
const browser_window_open_1 = require("./browser-import/browser-window-open");
const constants_1 = require("./constants");
const dialog_messages_1 = require("./dialog-messages");
const logger_1 = require("./logger");
// browser-node-preload.ts is sandboxed and can't import this, so it repeats it.
const BROWSER_POPUP_ARGUMENT = "--pen-browser-popup";
var PopupAction;
(function (PopupAction) {
    PopupAction[PopupAction["OpenPopup"] = 0] = "OpenPopup";
    PopupAction[PopupAction["Cancel"] = 1] = "Cancel";
    PopupAction[PopupAction["OpenHere"] = 2] = "OpenHere";
    PopupAction[PopupAction["OpenOnCanvas"] = 3] = "OpenOnCanvas";
})(PopupAction || (PopupAction = {}));
let isPopupPromptOpen = false;
function getOrigin(url) {
    try {
        const parsed = new URL(url);
        return parsed.protocol === "http:" || parsed.protocol === "https:"
            ? parsed.origin
            : url;
    }
    catch (_a) {
        return url;
    }
}
async function promptOpenPopup(parentWindow, targetUrl, canOpenOnCanvas) {
    if (isPopupPromptOpen) {
        return PopupAction.Cancel;
    }
    const origin = getOrigin(targetUrl);
    try {
        isPopupPromptOpen = true;
        const intl = (0, i18n_1.getIntl)();
        const buttons = [
            intl.formatMessage({
                id: "desktop.browserPopup.open",
                defaultMessage: "Open Popup",
            }),
            intl.formatMessage(dialog_messages_1.dialogMessages.cancel),
            intl.formatMessage({
                id: "desktop.browserPopup.openHere",
                defaultMessage: "Open Here",
                description: "Navigate the same browser that requested the pop-up",
            }),
        ];
        if (canOpenOnCanvas) {
            buttons.push(intl.formatMessage({
                id: "desktop.browserPopup.openOnCanvas",
                defaultMessage: "Open on Canvas",
            }));
        }
        const { response } = await electron_1.default.dialog.showMessageBox(parentWindow, {
            type: "none",
            buttons,
            defaultId: PopupAction.OpenPopup,
            cancelId: PopupAction.Cancel,
            noLink: true,
            message: intl.formatMessage({
                id: "desktop.browserPopup.title",
                defaultMessage: "Open browser pop-up window?",
            }),
            detail: intl.formatMessage({
                id: "desktop.browserPopup.detail",
                defaultMessage: "Requested destination:\n{origin}",
            }, { origin }),
        });
        if (response === PopupAction.OpenPopup ||
            response === PopupAction.OpenHere ||
            (response === PopupAction.OpenOnCanvas && canOpenOnCanvas)) {
            return response;
        }
        return PopupAction.Cancel;
    }
    catch (error) {
        logger_1.logger.warn(`Browser popup confirmation for ${origin} failed: ${error}`);
        return PopupAction.Cancel;
    }
    finally {
        isPopupPromptOpen = false;
    }
}
function handleBrowserPopups(contents, openOnCanvas) {
    var _a;
    const parentWindow = electron_1.default.BrowserWindow.fromWebContents((_a = contents.hostWebContents) !== null && _a !== void 0 ? _a : contents);
    let suppressPopupPrompts = false; // NOTE(zaza): declined popups suppress them until the next UI interaction.
    contents.on("before-mouse-event", (_event, mouse) => {
        if (mouse.type === "mouseDown") {
            suppressPopupPrompts = false;
        }
    });
    contents.on("before-input-event", (_event, input) => {
        if (input.type === "keyDown" && !input.isAutoRepeat) {
            suppressPopupPrompts = false;
        }
    });
    contents.setWindowOpenHandler((details) => {
        if (openOnCanvas && details.disposition === "background-tab") {
            openOnCanvas(details.url);
            return { action: "deny" };
        }
        if (suppressPopupPrompts || isPopupPromptOpen) {
            return { action: "deny" };
        }
        const options = (0, browser_window_open_1.getBrowserPopupWindowOptions)(constants_1.BROWSER_PARTITION, "#ffffff");
        return {
            action: "allow",
            overrideBrowserWindowOptions: Object.assign(Object.assign({}, options), { webPreferences: Object.assign(Object.assign({}, options.webPreferences), { preload: path.join(__dirname, "browser-node-preload.js"), additionalArguments: [BROWSER_POPUP_ARGUMENT], 
                    // Runs the preload in subframes; node integration stays off.
                    nodeIntegrationInSubFrames: true }) }),
        };
    });
    contents.on("did-create-window", (window, details) => {
        const popupContents = window.webContents;
        popupContents.setUserAgent(contents.getUserAgent());
        popupContents.setZoomMode("isolated");
        popupContents.setZoomFactor(1);
        handleBrowserPopups(popupContents);
        void promptOpenPopup(parentWindow, details.url, openOnCanvas !== undefined).then((action) => {
            switch (action) {
                case PopupAction.OpenPopup:
                    if (!window.isDestroyed()) {
                        window.show();
                    }
                    return;
                case PopupAction.Cancel:
                    suppressPopupPrompts = true;
                    break;
                case PopupAction.OpenHere:
                    if (!contents.isDestroyed()) {
                        void contents
                            .loadURL(details.url, { httpReferrer: details.referrer })
                            .catch((error) => {
                            logger_1.logger.warn("Failed to open pop-up destination here:", error);
                        });
                    }
                    break;
                case PopupAction.OpenOnCanvas:
                    if (!contents.isDestroyed()) {
                        openOnCanvas === null || openOnCanvas === void 0 ? void 0 : openOnCanvas(details.url);
                    }
                    break;
            }
            if (!window.isDestroyed()) {
                window.destroy();
            }
        });
    });
}
