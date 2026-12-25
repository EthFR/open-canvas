"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.registerBrowserImportTestsIpc = registerBrowserImportTestsIpc;
const node_fs_1 = __importDefault(require("node:fs"));
const node_path_1 = __importDefault(require("node:path"));
const node_url_1 = require("node:url");
const constants_1 = require("../constants");
/**
 * Recursively collect the committed import-test HTML fixtures as `file://`
 * URLs. These live in the source tree (`lib/pencil-editor/import-tests/`) so
 * this only returns entries in a dev checkout; packaged builds get an empty
 * list. Used by the Browser sidebar's dev-only import-test actions.
 */
function listImportTestFixtures() {
    const root = node_path_1.default.resolve(constants_1.APP_FOLDER_PATH, "../../lib/pencil-editor/import-tests");
    if (!node_fs_1.default.existsSync(root)) {
        return [];
    }
    const out = [];
    const walk = (dir) => {
        for (const entry of node_fs_1.default.readdirSync(dir, { withFileTypes: true })) {
            if (entry.name.startsWith("."))
                continue;
            const full = node_path_1.default.join(dir, entry.name);
            if (entry.isDirectory()) {
                walk(full);
            }
            else if (entry.name.endsWith(".html")) {
                out.push({
                    name: node_path_1.default.relative(root, full).replace(/\\/g, "/"),
                    url: (0, node_url_1.pathToFileURL)(full).toString(),
                });
            }
        }
    };
    walk(root);
    out.sort((a, b) => a.name.localeCompare(b.name));
    return out;
}
function registerBrowserImportTestsIpc(viewIpc) {
    viewIpc.handle("browser-view:list-import-tests", () => listImportTestFixtures());
}
