"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.runCdpCommand = runCdpCommand;
const electron_browser_import_1 = require("@ha/electron-browser-import");
const ALLOWED_DOMAINS = new Set([
    "DOM",
    "Input",
    "Page",
    "Runtime",
    "Emulation",
    "CSS",
    "Accessibility",
]);
const BLOCKED_METHODS = new Set([
    "Page.getCookies",
    "Page.deleteCookie",
    "Page.setDownloadBehavior",
    "Page.close",
    "Page.crash",
]);
const MAX_RESULT_CHARS = 64000;
const LOAD_SETTLE_TIMEOUT_MS = 15000;
async function runCdpCommand(wc, method, params) {
    const trimmed = method.trim();
    if (!trimmed) {
        return { success: false, error: "action 'cdp' requires a 'method'." };
    }
    const domain = trimmed.split(".")[0];
    if (!ALLOWED_DOMAINS.has(domain)) {
        return {
            success: false,
            error: `The ${domain} CDP domain is not available to the browser tool. Available: ${[...ALLOWED_DOMAINS].join(", ")}.`,
        };
    }
    if (BLOCKED_METHODS.has(trimmed)) {
        return {
            success: false,
            error: `${trimmed} is not available to the browser tool.`,
        };
    }
    let result;
    try {
        if (trimmed === "Page.reload") {
            // Page.reload through the debugger of a <webview> also drops the
            // editor's connection, so it reloads through the WebContents instead.
            if ((params === null || params === void 0 ? void 0 : params.ignoreCache) === true) {
                wc.reloadIgnoringCache();
            }
            else {
                wc.reload();
            }
        }
        else {
            (0, electron_browser_import_1.ensureDebugger)(wc);
            result = await wc.debugger.sendCommand(trimmed, params !== null && params !== void 0 ? params : {});
        }
    }
    catch (error) {
        const sent = params && Object.keys(params).length > 0 ? "" : " (no params were sent)";
        return {
            success: false,
            error: `${trimmed} failed: ${error instanceof Error ? error.message : String(error)}${sent}. Send the method's parameters in "params" as the protocol defines them.`,
        };
    }
    // A command that started a navigation returns once the page has loaded.
    await waitForPageLoad(wc);
    const page = `Page: ${wc.getURL()}${wc.getTitle() ? ` ("${wc.getTitle()}")` : ""}`;
    if (trimmed === "Page.captureScreenshot") {
        const screenshot = parseCaptureScreenshotResult(params, result);
        if (screenshot) {
            return {
                success: true,
                images: [screenshot],
                message: `${trimmed} returned a screenshot. ${page}`,
            };
        }
        else {
            return {
                success: false,
                message: `${trimmed} failed. It returned no screenshot. ${page}`,
            };
        }
    }
    return { success: true, message: `${formatResult(result)}\n${page}` };
}
function parseCaptureScreenshotResult(params, result) {
    const data = result.data;
    const format = params === null || params === void 0 ? void 0 : params.format;
    const mimeType = format === "jpeg"
        ? "image/jpeg"
        : format === "webp"
            ? "image/webp"
            : "image/png";
    return { image: data, mimeType };
}
function formatResult(result) {
    const text = result === undefined ? "{}" : JSON.stringify(result);
    if (text.length <= MAX_RESULT_CHARS) {
        return text;
    }
    return `${text.slice(0, MAX_RESULT_CHARS)}\n… (result truncated at ${MAX_RESULT_CHARS} characters)`;
}
function waitForPageLoad(wc) {
    if (wc.isDestroyed() || !wc.isLoading()) {
        return Promise.resolve();
    }
    return new Promise((resolve) => {
        const done = () => {
            clearTimeout(timer);
            wc.off("did-stop-loading", done);
            wc.off("did-fail-load", done);
            wc.off("destroyed", done);
            resolve();
        };
        const timer = setTimeout(done, LOAD_SETTLE_TIMEOUT_MS);
        wc.on("did-stop-loading", done);
        wc.on("did-fail-load", done);
        wc.on("destroyed", done);
    });
}
