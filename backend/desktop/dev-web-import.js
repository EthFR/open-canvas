"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.closeDevWebImport = closeDevWebImport;
exports.showDevWebImport = showDevWebImport;
const promises_1 = require("node:fs/promises");
const node_path_1 = __importDefault(require("node:path"));
const electron_1 = require("electron");
const constants_1 = require("./constants");
const file_dialog_1 = require("./file-dialog");
const extensionName = "OpenCanvas web import";
const extensions = new WeakMap();
const sessions = new Map();
const opening = new WeakMap();
const revisions = new WeakMap();
async function loadExtension(session) {
    const loaded = session.extensions
        .getAllExtensions()
        .find((extension) => extension.name === extensionName);
    if (loaded)
        return loaded;
    const { canceled, filePaths } = await (0, file_dialog_1.showOpenDialog)({
        title: "Select the built OpenCanvas web import extension",
        buttonLabel: "Load extension",
        properties: ["openDirectory"],
    });
    if (canceled || !filePaths[0])
        return;
    const manifest = JSON.parse(await (0, promises_1.readFile)(node_path_1.default.join(filePaths[0], "manifest.json"), "utf8"));
    if (manifest.name !== extensionName) {
        throw new Error("Select the built OpenCanvas web import extension folder containing manifest.json.");
    }
    return session.extensions.loadExtension(filePaths[0]);
}
function closeDevWebImport(host) {
    var _a;
    var _b;
    revisions.set(host, ((_b = revisions.get(host)) !== null && _b !== void 0 ? _b : 0) + 1);
    void ((_a = sessions.get(host)) === null || _a === void 0 ? void 0 : _a.close());
}
function showDevWebImport(host, titlebar) {
    var _a, _b;
    if (!constants_1.IS_DEV)
        return Promise.resolve();
    const owner = titlebar !== null && titlebar !== void 0 ? titlebar : host;
    const revision = (_a = revisions.get(host)) !== null && _a !== void 0 ? _a : 0;
    const previous = (_b = opening.get(owner)) !== null && _b !== void 0 ? _b : Promise.resolve();
    let cancelled = false;
    host.once("did-start-navigation", cancelOpening);
    function cancelOpening() {
        cancelled = true;
    }
    const next = previous
        .catch(() => { })
        .then(async () => {
        var _a;
        var _b;
        await ((_a = sessions.get(owner)) === null || _a === void 0 ? void 0 : _a.close());
        let extension = extensions.get(host.session);
        if (!extension) {
            extension = loadExtension(host.session);
            extensions.set(host.session, extension);
            void extension.catch(() => extensions.delete(host.session));
        }
        const loaded = await extension;
        if (!loaded) {
            extensions.delete(host.session);
            return;
        }
        if (cancelled ||
            ((_b = revisions.get(host)) !== null && _b !== void 0 ? _b : 0) !== revision ||
            host.isDestroyed() ||
            (titlebar === null || titlebar === void 0 ? void 0 : titlebar.isDestroyed()))
            return;
        const controllerView = new electron_1.WebContentsView({
            webPreferences: {
                session: host.session,
                preload: node_path_1.default.join(__dirname, "dev-web-import-preload.js"),
            },
        });
        const controller = controllerView.webContents;
        const targets = titlebar ? [host, titlebar] : [host];
        let closing;
        const run = (operation) => controller.executeJavaScript(`window.desktopImport.call(${JSON.stringify(operation)})`, true);
        const close = () => (closing !== null && closing !== void 0 ? closing : (closing = (async () => {
            targets.forEach((target) => {
                var _a;
                target.off("did-start-navigation", onNavigate);
                target.off("destroyed", onClose);
                target.off("render-process-gone", onClose);
                if (((_a = sessions.get(target)) === null || _a === void 0 ? void 0 : _a.close) === close)
                    sessions.delete(target);
            });
            await run({ method: "close" }).catch(() => { });
            if (!controller.isDestroyed())
                controllerView.webContents.close();
        })()));
        const onClose = () => {
            void close();
        };
        const onNavigate = (event) => {
            if (event.isMainFrame && !event.isSameDocument)
                onClose();
        };
        for (const target of targets) {
            sessions.set(target, { close });
            target.on("did-start-navigation", onNavigate);
            target.once("destroyed", onClose);
            target.once("render-process-gone", onClose);
        }
        controller.ipc.handle("dev-web-import:close", onClose);
        try {
            const source = await (0, promises_1.readFile)(node_path_1.default.join(loaded.path, "desktop-import.js"), "utf8");
            // The extension origin gives the injected controller access to chrome.* APIs.
            await controller.loadURL("data:text/html,<html></html>", {
                baseURLForDataURL: `chrome-extension://${loaded.id}/`,
            });
            if (closing)
                return;
            await controller.executeJavaScript(source);
            if (closing)
                return;
            await controller.executeJavaScript(`window.desktopImport.open(${host.id}, ${JSON.stringify(targets.map((target) => target.id))})`, true);
        }
        catch (error) {
            await close();
            throw error;
        }
    })
        .finally(() => host.off("did-start-navigation", cancelOpening));
    opening.set(owner, next);
    return next;
}
