"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.prepareCloudCopy = prepareCloudCopy;
const promises_1 = require("node:fs/promises");
const node_path_1 = __importDefault(require("node:path"));
const electron_1 = require("electron");
const constants_1 = require("./constants");
const logger_1 = require("./logger");
async function prepareCloudCopy(input, signal) {
    signal.throwIfAborted();
    const request = Object.assign(Object.assign({}, input), { appFolderPath: electron_1.app.getAppPath(), browserPreviewsFolder: constants_1.BROWSER_PREVIEWS_FOLDER, hostVersion: electron_1.app.getVersion() });
    await new Promise((resolve, reject) => {
        var _a;
        const child = electron_1.utilityProcess.fork(node_path_1.default.join(__dirname, "cloud-export-process.js"), [JSON.stringify(request)], {
            serviceName: "OpenCanvas cloud export",
            stdio: ["ignore", "ignore", "pipe"],
        });
        let timedOut = false;
        const abort = () => child.kill();
        const timeout = setTimeout(() => {
            timedOut = true;
            child.kill();
        }, 120000);
        let stderr = "";
        (_a = child.stderr) === null || _a === void 0 ? void 0 : _a.on("data", (chunk) => {
            stderr = (stderr + chunk.toString()).slice(-4000);
        });
        signal.addEventListener("abort", abort, { once: true });
        child.once("exit", (code) => {
            clearTimeout(timeout);
            signal.removeEventListener("abort", abort);
            if (signal.aborted) {
                reject(signal.reason);
            }
            else if (timedOut) {
                reject(new Error("Cloud export timed out"));
            }
            else if (code !== 0) {
                logger_1.logger.warn("Cloud export process failed", code, stderr);
                reject(new Error("Cloud export failed"));
            }
            else {
                resolve();
            }
        });
    });
    return JSON.parse(await (0, promises_1.readFile)(node_path_1.default.join(input.jobFolder, "manifest.json"), "utf8"));
}
