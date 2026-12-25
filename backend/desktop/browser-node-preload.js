"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const electron_1 = require("electron");
let zoomCaptured = true;
let canvasZoomGesture = false;
electron_1.ipcRenderer.on("browser-node:capture-zoom", () => {
    zoomCaptured = true;
});
electron_1.ipcRenderer.on("browser-node:release-zoom", () => {
    zoomCaptured = false;
    canvasZoomGesture = false;
});
const onWheel = (event) => {
    if (!zoomCaptured) {
        return;
    }
    const zoom = event.ctrlKey || event.metaKey;
    // Momentum belongs to the last physical wheel input, even if Cmd changes.
    if (!event.momentum) {
        canvasZoomGesture = zoom && event.cancelable;
    }
    if (!event.cancelable || (!zoom && !canvasZoomGesture)) {
        return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    if (!canvasZoomGesture || !zoom) {
        return;
    }
    electron_1.ipcRenderer.sendToHost("browser-node:zoom-wheel", {
        deltaX: event.deltaX,
        deltaY: event.deltaY,
        screenX: event.screenX,
        screenY: event.screenY,
        ctrlKey: event.ctrlKey,
        metaKey: event.metaKey,
    });
};
const onContextMenu = (event) => {
    event.preventDefault();
    event.stopImmediatePropagation();
    electron_1.ipcRenderer.sendToHost("browser-node:context-menu", {
        screenX: event.screenX,
        screenY: event.screenY,
    });
};
// NOTE(zaza): Cmd+Left/Right can be handled by input fields (go to line start/end),
// or the page itself via preventDefault. Otherwise we pass the event up to the editor
// to handle it as back/forward navigation.
const onKeyDown = (event) => {
    const direction = event.key === "ArrowLeft"
        ? "back"
        : event.key === "ArrowRight"
            ? "forward"
            : undefined;
    const target = event.target;
    if (direction === undefined ||
        event.shiftKey ||
        event.altKey ||
        !(process.platform === "darwin" ? event.metaKey : event.ctrlKey) ||
        (target === null || target === void 0 ? void 0 : target.isContentEditable) ||
        (target === null || target === void 0 ? void 0 : target.tagName) === "INPUT" ||
        (target === null || target === void 0 ? void 0 : target.tagName) === "TEXTAREA" ||
        (target === null || target === void 0 ? void 0 : target.tagName) === "SELECT") {
        return;
    }
    setTimeout(() => {
        if (!event.defaultPrevented) {
            electron_1.ipcRenderer.sendToHost("browser-node:navigate", direction);
        }
    });
};
// NOTE(zaza): even with `nodeIntegrationInSubFrames`, Electron does NOT run the preload script if
// a same-origin iframe is accessed while it still holds "about:blank":
// https://github.com/electron/electron/blob/v44.2.0/shell/renderer/electron_render_frame_observer.cc#L185-L193
// https://github.com/electron/electron/blob/v44.2.0/shell/browser/api/electron_api_web_contents.cc#L2379-L2425
// As a workaround, we add our listeners on mouseOver to such iframes.
const onMouseOver = (event) => {
    const frame = event.composedPath()[0];
    if ((frame === null || frame === void 0 ? void 0 : frame.contentDocument) && frame.contentWindow) {
        addListeners(frame.contentWindow);
    }
};
const LOGIN_NAME_HINT = /user|login|e-?mail|account|identifier|phone/i;
const TEXT_INPUT_TYPES = new Set(["", "text", "email", "tel"]);
function isLoginField(element) {
    var _a, _b, _c;
    if ((element === null || element === void 0 ? void 0 : element.tagName) !== "INPUT" ||
        element.disabled === true ||
        element.readOnly === true) {
        return false;
    }
    const autocomplete = ((_a = element.getAttribute("autocomplete")) !== null && _a !== void 0 ? _a : "").toLowerCase();
    if (autocomplete.includes("new-password")) {
        return false;
    }
    const type = ((_b = element.type) !== null && _b !== void 0 ? _b : "").toLowerCase();
    if (type === "password") {
        return true;
    }
    if (!TEXT_INPUT_TYPES.has(type)) {
        return false;
    }
    if (autocomplete.includes("username") ||
        autocomplete.includes("current-password") ||
        autocomplete.includes("webauthn")) {
        return true;
    }
    const hint = ["name", "id", "placeholder", "aria-label"]
        .map((name) => { var _a; return (_a = element.getAttribute(name)) !== null && _a !== void 0 ? _a : ""; })
        .join(" ");
    if (!autocomplete.includes("email") && !LOGIN_NAME_HINT.test(hint)) {
        return false;
    }
    const scope = (_c = element.form) !== null && _c !== void 0 ? _c : element.getRootNode();
    return scope.querySelector('input[type="password"]') != null;
}
const AUTOFILL_BUTTON_SIZE = 26;
const AUTOFILL_BUTTON_GAP = 4;
const SVG_NAMESPACE = "http://www.w3.org/2000/svg";
const KEY_ICON_PATH = "M2.586 17.414A2 2 0 0 0 2 18.828V21a1 1 0 0 0 1 1h3a1 1 0 0 0 1-1v-1a1 1 0 0 1 1-1h1a1 1 0 0 0 1-1v-1a1 1 0 0 1 1-1h.172a2 2 0 0 0 1.414-.586l.814-.814a6.5 6.5 0 1 0-4-4z";
// Built node by node and styled through the CSSOM, because a page's content
// security policy can refuse parsed markup and inline style sheets.
function createAutofillButton(page) {
    var _a;
    const dark = ((_a = page.defaultView) === null || _a === void 0 ? void 0 : _a.matchMedia("(prefers-color-scheme: dark)").matches) ===
        true;
    const button = page.createElement("div");
    button.style.cssText = `all: initial; box-sizing: border-box; display: flex; align-items: center; justify-content: center; width: ${AUTOFILL_BUTTON_SIZE}px; height: ${AUTOFILL_BUTTON_SIZE}px; border-radius: 7px; cursor: pointer; box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15); ${dark
        ? "background: #2c2c2e; color: #eee; border: 1px solid rgba(255, 255, 255, 0.18);"
        : "background: #fff; color: #333; border: 1px solid rgba(0, 0, 0, 0.15);"}`;
    const icon = page.createElementNS(SVG_NAMESPACE, "svg");
    for (const [name, value] of [
        ["width", "14"],
        ["height", "14"],
        ["viewBox", "0 0 24 24"],
        ["fill", "none"],
        ["stroke", "currentColor"],
        ["stroke-width", "2"],
        ["stroke-linecap", "round"],
        ["stroke-linejoin", "round"],
    ]) {
        icon.setAttribute(name, value);
    }
    const path = page.createElementNS(SVG_NAMESPACE, "path");
    path.setAttribute("d", KEY_ICON_PATH);
    icon.appendChild(path);
    const dot = page.createElementNS(SVG_NAMESPACE, "circle");
    dot.setAttribute("cx", "16.5");
    dot.setAttribute("cy", "7.5");
    dot.setAttribute("r", "1");
    dot.setAttribute("fill", "currentColor");
    icon.appendChild(dot);
    button.appendChild(icon);
    return button;
}
let autofillButton;
const LAYOUT_EVENTS = [
    "scroll",
    "resize",
    "transitionend",
    "animationend",
];
const positionAutofillButton = () => {
    var _a, _b;
    if (!autofillButton) {
        return;
    }
    // Removing a focused field fires no focusout.
    if (!autofillButton.field.isConnected) {
        hideAutofillButton();
        return;
    }
    const { field, host } = autofillButton;
    const rect = field.getBoundingClientRect();
    const view = field.ownerDocument.defaultView;
    const right = Math.min(rect.right, (_a = view === null || view === void 0 ? void 0 : view.innerWidth) !== null && _a !== void 0 ? _a : Infinity);
    host.style.left = `${Math.max(0, right - AUTOFILL_BUTTON_SIZE)}px`;
    // Above the field when there is no room below it.
    const below = rect.bottom + AUTOFILL_BUTTON_GAP;
    const fitsBelow = below + AUTOFILL_BUTTON_SIZE <= ((_b = view === null || view === void 0 ? void 0 : view.innerHeight) !== null && _b !== void 0 ? _b : Infinity);
    host.style.top = `${fitsBelow
        ? below
        : Math.max(0, rect.top - AUTOFILL_BUTTON_SIZE - AUTOFILL_BUTTON_GAP)}px`;
};
const hideAutofillButton = () => {
    if (!autofillButton) {
        return;
    }
    const view = autofillButton.field.ownerDocument.defaultView;
    for (const type of LAYOUT_EVENTS) {
        view === null || view === void 0 ? void 0 : view.removeEventListener(type, positionAutofillButton, { capture: true });
    }
    autofillButton.host.remove();
    autofillButton = undefined;
};
const showAutofillButton = (field) => {
    var _a;
    if ((autofillButton === null || autofillButton === void 0 ? void 0 : autofillButton.field) === field) {
        return;
    }
    hideAutofillButton();
    const page = field.ownerDocument;
    const host = page.createElement("div");
    host.style.cssText =
        "all: initial; position: fixed; z-index: 2147483647; display: block;";
    const button = createAutofillButton(page);
    host.attachShadow({ mode: "closed" }).appendChild(button);
    page.documentElement.appendChild(host);
    autofillButton = { host, field };
    positionAutofillButton();
    for (const type of LAYOUT_EVENTS) {
        (_a = page.defaultView) === null || _a === void 0 ? void 0 : _a.addEventListener(type, positionAutofillButton, {
            capture: true,
            passive: true,
        });
    }
};
const syncAutofillButton = (event) => {
    var _a;
    // Not event.target: when the input is inside a web component, a window
    // listener gets the component element as the target, not the input while
    // event.composedPath()[0] returns the underlying input element.
    const field = (_a = event.composedPath()[0]) !== null && _a !== void 0 ? _a : null;
    if (!(field === null || field === void 0 ? void 0 : field.value) && isLoginField(field)) {
        showAutofillButton(field);
    }
    else {
        hideAutofillButton();
    }
};
const onFocusOut = (event) => {
    if ((autofillButton === null || autofillButton === void 0 ? void 0 : autofillButton.field) === event.composedPath()[0]) {
        hideAutofillButton();
    }
};
const AUTOFILL_BUTTON_EVENTS = [
    "pointerdown",
    "mousedown",
    "pointerup",
    "mouseup",
    "click",
];
// Registered before any page script, so the page never sees these events and
// can't close the login form in response to them.
const onAutofillButtonEvent = (event) => {
    if (!autofillButton || event.composedPath()[0] !== autofillButton.host) {
        return;
    }
    event.stopImmediatePropagation();
    if (!event.isTrusted) {
        return;
    }
    if (event.type === "mousedown") {
        // Keeps the field focused, which is where the panel puts the password.
        event.preventDefault();
    }
    else if (event.type === "click") {
        electron_1.ipcRenderer.send("browser:autofill-password");
    }
};
// A popup window loads this preload too, with BROWSER_POPUP_ARGUMENT from
// browser-popups.ts. It has no canvas around it to forward gestures to.
const IS_POPUP = process.argv.includes("--pen-browser-popup");
const addListeners = (target) => {
    if (process.platform === "darwin") {
        for (const type of AUTOFILL_BUTTON_EVENTS) {
            target.addEventListener(type, onAutofillButtonEvent, {
                capture: true,
                passive: false,
            });
        }
        target.addEventListener("focusin", syncAutofillButton, {
            capture: true,
            passive: true,
        });
        target.addEventListener("input", syncAutofillButton, {
            capture: true,
            passive: true,
        });
        target.addEventListener("focusout", onFocusOut, {
            capture: true,
            passive: true,
        });
    }
    target.addEventListener("mouseover", onMouseOver, {
        capture: true,
        passive: true,
    });
    if (IS_POPUP) {
        return;
    }
    target.addEventListener("wheel", onWheel, { capture: true, passive: false });
    target.addEventListener("contextmenu", onContextMenu, {
        capture: true,
        passive: false,
    });
    target.addEventListener("keydown", onKeyDown, {
        capture: false,
        passive: true,
    });
};
addListeners(globalThis);
