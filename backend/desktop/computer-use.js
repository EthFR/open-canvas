"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.getComputerUsePath = getComputerUsePath;
exports.showComputerUsePermissions = showComputerUsePermissions;
const node_child_process_1 = require("node:child_process");
const promises_1 = __importDefault(require("node:fs/promises"));
const node_path_1 = __importDefault(require("node:path"));
const node_util_1 = require("node:util");
const i18n_1 = require("@ha/i18n");
const electron_1 = require("electron");
const logger_1 = require("./logger");
const execFileAsync = (0, node_util_1.promisify)(node_child_process_1.execFile);
const messages = (0, i18n_1.defineMessages)({
    title: {
        id: "desktop.computerUse.title",
        defaultMessage: "Allow computer use",
    },
    accessibility: {
        id: "desktop.computerUse.accessibility",
        defaultMessage: "Accessibility",
        description: "Name of the macOS privacy permission",
    },
    screenRecording: {
        id: "desktop.computerUse.screenRecording",
        defaultMessage: "Screen & System Audio Recording",
        description: "Name of the macOS privacy permission",
    },
    openSettings: {
        id: "desktop.computerUse.openSettings",
        defaultMessage: "Open Settings",
    },
    allowed: {
        id: "desktop.computerUse.allowed",
        defaultMessage: "Allowed",
        description: "Status of a macOS permission that has been granted",
    },
});
const SETTINGS_URLS = {
    accessibility: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility",
    screenRecording: "x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture",
};
// The server asks for a new status every CHECK_INTERVAL_MS only while the
// permission window is open: macOS doesn't notify about permission changes.
const CHECK_INTERVAL_MS = 2000;
let permissionsWindow;
function getComputerUsePath() {
    const arch = process.arch === "x64" ? "amd64" : process.arch;
    const executable = process.platform === "darwin"
        ? ["Open Computer Use.app", "Contents", "MacOS", "OpenComputerUse"]
        : process.platform === "win32"
            ? ["windows", arch, "open-computer-use.exe"]
            : ["linux", arch, "open-computer-use"];
    return node_path_1.default
        .join(node_path_1.default.dirname(require.resolve("open-computer-use/package.json")), "dist", ...executable)
        .replace(/\.asar([\\/])/, ".asar.unpacked$1");
}
async function readPermissions() {
    const { stdout } = await execFileAsync(getComputerUsePath(), [
        "doctor",
        "--json",
    ]);
    const status = JSON.parse(stdout);
    return {
        accessibility: status.accessibilityTrusted,
        screenRecording: status.screenCaptureGranted,
    };
}
// The server does its work in a background process of its helper app, and a
// process only sees a Screen Recording grant made before it started.
async function stopHelperProcess() {
    const helperPath = getComputerUsePath().replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    await execFileAsync("pkill", [
        "-f",
        `^${helperPath} __open-computer-use-app-agent`,
    ]).catch(() => { });
}
/** Opens the permission window while the helper app lacks macOS access. */
async function showComputerUsePermissions() {
    if (process.platform !== "darwin" || permissionsWindow) {
        return;
    }
    try {
        const permissions = await readPermissions();
        if (!permissions.accessibility || !permissions.screenRecording) {
            await openPermissionsWindow(permissions);
        }
    }
    catch (error) {
        logger_1.logger.warn("Computer use permission check failed:", error);
    }
}
async function openPermissionsWindow(initial) {
    var _a;
    var _b;
    const helperAppPath = node_path_1.default.resolve(getComputerUsePath(), "../../..");
    const [info, icon] = await Promise.all([
        promises_1.default.readFile(node_path_1.default.join(helperAppPath, "Contents", "Info.plist"), "utf8"),
        electron_1.nativeImage.createThumbnailFromPath(node_path_1.default.join(helperAppPath, "Contents/Resources/OpenComputerUse.icns"), { width: 128, height: 128 }),
    ]);
    const helperName = (_b = (_a = /<key>CFBundleDisplayName<\/key>\s*<string>([^<]+)<\/string>/.exec(info)) === null || _a === void 0 ? void 0 : _a[1]) !== null && _b !== void 0 ? _b : "Open Computer Use";
    if (permissionsWindow) {
        return;
    }
    const width = 380;
    const height = 340;
    const { workArea } = electron_1.screen.getPrimaryDisplay();
    const window = new electron_1.BrowserWindow({
        width,
        height,
        x: workArea.x + workArea.width - width - 24,
        y: workArea.y + Math.round((workArea.height - height) / 2),
        useContentSize: true,
        resizable: false,
        minimizable: false,
        maximizable: false,
        fullscreenable: false,
        alwaysOnTop: true,
        show: false,
        title: (0, i18n_1.getIntl)().formatMessage(messages.title),
        webPreferences: {
            preload: node_path_1.default.join(__dirname, "computer-use-preload.js"),
        },
    });
    permissionsWindow = window;
    let permissions = initial;
    let checking = false;
    const sendState = () => {
        const intl = (0, i18n_1.getIntl)();
        window.webContents.send("computer-use:state", {
            permissions,
            helperName,
            icon: icon.toDataURL(),
            text: {
                title: intl.formatMessage(messages.title),
                description: intl.formatMessage({
                    id: "desktop.computerUse.description",
                    defaultMessage: "Agents see and control other apps through {helperName}. Give it access in System Settings.",
                }, { helperName }),
                accessibility: intl.formatMessage(messages.accessibility),
                screenRecording: intl.formatMessage(messages.screenRecording),
                openSettings: intl.formatMessage(messages.openSettings),
                allowed: intl.formatMessage(messages.allowed),
                dragHint: intl.formatMessage({
                    id: "desktop.computerUse.dragHint",
                    defaultMessage: "Drag {helperName} into the list in System Settings and turn it on.",
                }, { helperName }),
            },
        });
    };
    const check = async () => {
        if (checking) {
            return;
        }
        checking = true;
        try {
            if (!permissions.screenRecording) {
                await stopHelperProcess();
            }
            permissions = await readPermissions();
            if (window.isDestroyed()) {
                return;
            }
            if (permissions.accessibility && permissions.screenRecording) {
                window.close();
            }
            else {
                sendState();
            }
        }
        catch (error) {
            logger_1.logger.warn("Computer use permission check failed:", error);
        }
        finally {
            checking = false;
        }
    };
    const timer = setInterval(check, CHECK_INTERVAL_MS);
    window.on("closed", () => {
        clearInterval(timer);
        permissionsWindow = undefined;
    });
    window.webContents.ipc.on("computer-use:open-settings", (_event, permission) => {
        const url = SETTINGS_URLS[permission];
        if (url) {
            void electron_1.shell.openExternal(url);
        }
    });
    window.webContents.ipc.on("computer-use:start-drag", (event) => {
        event.sender.startDrag({
            file: helperAppPath,
            icon: icon.resize({ width: 48, height: 48 }),
        });
    });
    window.webContents.once("did-finish-load", () => {
        sendState();
        window.show();
    });
    await window.loadFile(node_path_1.default.join(__dirname, "assets", "computer-use-permissions.html"));
}
