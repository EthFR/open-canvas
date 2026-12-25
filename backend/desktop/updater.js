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
exports.isUpdateDownloaded = isUpdateDownloaded;
exports.setupUpdater = setupUpdater;
exports.checkForUpdates = checkForUpdates;
exports.handleUpdaterNotifications = handleUpdaterNotifications;
exports.requestUpdateInstall = requestUpdateInstall;
exports.installUpdateIfPending = installUpdateIfPending;
const Sentry = __importStar(require("@sentry/electron/main"));
const electron_1 = require("electron");
const electron_updater_1 = require("electron-updater");
const config_1 = require("./config");
const constants_1 = require("./constants");
const logger_1 = require("./logger");
const menu_1 = require("./menu");
let _isUpdateDownloaded = false;
function isUpdateDownloaded() {
    return _isUpdateDownloaded;
}
async function setupUpdater(ipcDeviceManager) {
    electron_updater_1.autoUpdater.logger = logger_1.logger;
    electron_updater_1.autoUpdater.autoInstallOnAppQuit = false;
    electron_updater_1.autoUpdater.on("checking-for-update", () => {
        logger_1.logger.info("[updater] Checking for update…");
    });
    electron_updater_1.autoUpdater.on("update-available", (info) => {
        logger_1.logger.info(`[updater] Update available: ${info.version}`);
    });
    electron_updater_1.autoUpdater.on("update-not-available", (info) => {
        logger_1.logger.info(`[updater] No update available (current: ${info.version})`);
    });
    electron_updater_1.autoUpdater.on("update-downloaded", (info) => {
        logger_1.logger.info(`[updater] Update downloaded: ${info.version}`);
        _isUpdateDownloaded = true;
        (0, menu_1.refreshApplicationMenu)();
        // If user already choose "install on app quit" we do not show dialog anymore.
        if (!config_1.desktopConfig.get("installOnAppQuit")) {
            ipcDeviceManager.notifyAll("desktop-update-ready", {});
        }
    });
    electron_updater_1.autoUpdater.on("error", (error) => {
        logger_1.logger.error("[updater] Auto-updater error:", error.message);
    });
    // Check for updates every 30 minutes.
    setInterval(async () => {
        try {
            await checkForUpdates();
        }
        catch (error) {
            logger_1.logger.error("Error checking for updates during periodic check:", error);
            Sentry.captureException(error);
        }
    }, 30 * 60 * 1000);
    try {
        await checkForUpdates();
    }
    catch (error) {
        logger_1.logger.error("Error checking for updates during setup:", error);
        Sentry.captureException(error);
    }
}
async function checkForUpdates() {
    if (constants_1.IS_RECOVERED_BUILD) {
        return false;
    }
    let updateCheckResult;
    if (electron_1.net.isOnline()) {
        try {
            updateCheckResult = await electron_updater_1.autoUpdater.checkForUpdates();
            if (updateCheckResult === null || updateCheckResult === void 0 ? void 0 : updateCheckResult.downloadPromise) {
                updateCheckResult.downloadPromise.catch((error) => {
                    var _a;
                    // Let's ignore all network errors.
                    if ((_a = error === null || error === void 0 ? void 0 : error.message) === null || _a === void 0 ? void 0 : _a.toUpperCase().includes("NET::ERR")) {
                        return;
                    }
                    // Rethrow only if user was online so it will be different
                    // error than getting offline while downloading.
                    if (electron_1.net.isOnline()) {
                        throw error;
                    }
                });
            }
        }
        catch (error) {
            const errorMessage = error instanceof Error ? error.message : String(error);
            // Let's ignore all network errors.
            if (errorMessage.toUpperCase().includes("NET::ERR")) {
                return false;
            }
            // Rethrow only if user was online so it will be different
            // error than getting offline while downloading.
            if (electron_1.net.isOnline()) {
                throw error;
            }
        }
    }
    return updateCheckResult ? updateCheckResult.isUpdateAvailable : false;
}
function handleUpdaterNotifications(ipc) {
    ipc.on("desktop-update-install", () => {
        requestUpdateInstall();
    });
    ipc.on("set-install-on-app-quit", () => {
        logger_1.logger.info("[updater] User chose install on app quit");
        config_1.desktopConfig.set("installOnAppQuit", true);
    });
    ipc.handle("desktop-is-update-downloaded", async () => {
        return isUpdateDownloaded();
    });
}
function requestUpdateInstall() {
    logger_1.logger.info("[updater] User requested install, quitting to install");
    config_1.desktopConfig.set("installOnAppQuit", true);
    electron_1.app.quit();
}
function installUpdateIfPending(onInstalling) {
    const shouldInstall = _isUpdateDownloaded && config_1.desktopConfig.get("installOnAppQuit") === true;
    logger_1.logger.info(`[updater] installUpdateIfPending: updateDownloaded=${_isUpdateDownloaded}, installOnAppQuit=${config_1.desktopConfig.get("installOnAppQuit")}`);
    config_1.desktopConfig.set("installOnAppQuit", false);
    _isUpdateDownloaded = false;
    if (shouldInstall) {
        logger_1.logger.info("[updater] Installing update via quitAndInstall");
        onInstalling();
        electron_updater_1.autoUpdater.quitAndInstall(false, false);
    }
}
