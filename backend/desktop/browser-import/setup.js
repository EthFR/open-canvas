"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.setupBrowserImport = setupBrowserImport;
const electron_1 = __importDefault(require("electron"));
const constants_1 = require("../constants");
const logger_1 = require("../logger");
const browser_import_tests_1 = require("./browser-import-tests");
const remote_asset_1 = require("./remote-asset");
function setupBrowserImport(ipc) {
    (0, browser_import_tests_1.registerBrowserImportTestsIpc)(ipc);
    // The browsing session first, for assets behind its cookies.
    const fetchAsset = async (url) => {
        const session = electron_1.default.session.fromPartition(constants_1.BROWSER_PARTITION);
        try {
            const asset = await (0, remote_asset_1.fetchRemoteAsset)(url, (u, init) => session.fetch(u, init));
            if (asset) {
                return asset;
            }
        }
        catch (_a) {
            // Fall through to the default network stack.
        }
        return (0, remote_asset_1.fetchRemoteAsset)(url, (u, init) => electron_1.default.net.fetch(u, init));
    };
    ipc.handle("fetch-remote-asset", async ({ url }) => {
        logger_1.logger.debug("[IPC] fetch-remote-asset", url);
        try {
            const asset = await fetchAsset(url);
            if (!asset) {
                return { success: false, error: "URL is not an image" };
            }
            return Object.assign({ success: true }, asset);
        }
        catch (error) {
            return {
                success: false,
                error: error instanceof Error ? error.message : String(error),
            };
        }
    });
}
