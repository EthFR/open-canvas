"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.BrowserElementDrag = void 0;
const DRAG_THRESHOLD_PX = 4;
/**
 * Tells the editor when a press on a webview in selection mode becomes a
 * drag. The press reaches the page, whose picker selects the pressed element.
 * Once the pointer is over the editor, the editor gets the mouse itself; over
 * a page, the rest of the drag is only held back from it.
 */
class BrowserElementDrag {
    constructor(ipc, capture) {
        this.ipc = ipc;
        this.capture = capture;
        this.dragging = false;
    }
    /** Takes a `before-mouse-event` of a webview; returns whether to prevent it. */
    handlePageMouse(webContentsId, mouse) {
        var _a;
        switch (mouse.type) {
            case "mouseDown": {
                this.cancel();
                if (mouse.button === "left") {
                    this.press = { webContentsId, x: mouse.x, y: mouse.y };
                }
                return false;
            }
            case "mouseMove": {
                // A release outside every window never reaches us. Electron leaves
                // `modifiers` out of this event; a move reports the held button.
                if (mouse.button !== "left") {
                    this.cancel();
                    return false;
                }
                if (this.dragging) {
                    return true;
                }
                const press = this.press;
                return ((press === null || press === void 0 ? void 0 : press.webContentsId) === webContentsId &&
                    Math.hypot(mouse.x - press.x, mouse.y - press.y) >
                        DRAG_THRESHOLD_PX &&
                    this.start());
            }
            case "mouseLeave": {
                if (((_a = this.press) === null || _a === void 0 ? void 0 : _a.webContentsId) === webContentsId && !this.dragging) {
                    this.start();
                }
                return false;
            }
            case "mouseUp": {
                // A drop on a page is no drop.
                return this.cancel();
            }
            default: {
                return this.dragging;
            }
        }
    }
    /**
     * Takes a mouse move over the editor. A pointer that leaves the page within
     * the threshold sends the page nothing more, so the drag starts here.
     */
    handleEditorMouseMove(mouse) {
        if (mouse.button !== "left") {
            this.cancel();
        }
        else if (!this.dragging) {
            this.start();
        }
    }
    /** The editor took the release. */
    release() {
        this.press = undefined;
        this.dragging = false;
    }
    /**
     * Abandons the press, only that of `webContentsId` when given. Returns
     * whether a drag was under way.
     */
    cancel(webContentsId) {
        const press = this.press;
        if (!press ||
            (webContentsId !== undefined && press.webContentsId !== webContentsId)) {
            return false;
        }
        const dragging = this.dragging;
        this.release();
        if (dragging) {
            this.ipc.notify("browser-node:element-drag-cancel", {
                webContentsId: press.webContentsId,
            });
        }
        return dragging;
    }
    /**
     * Starts the drag once the page has a picked element. The pick a press
     * makes can arrive after the first moves, so later moves try again.
     */
    start() {
        const press = this.press;
        if (!press || !this.capture.canDragElement(press.webContentsId)) {
            return false;
        }
        this.dragging = true;
        this.ipc.notify("browser-node:element-drag-start", press);
        return true;
    }
}
exports.BrowserElementDrag = BrowserElementDrag;
