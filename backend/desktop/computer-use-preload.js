"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const electron_1 = require("electron");
electron_1.contextBridge.exposeInMainWorld("computerUse", {
    onState: (callback) => {
        electron_1.ipcRenderer.on("computer-use:state", (_event, state) => callback(state));
    },
    openSettings: (permission) => {
        electron_1.ipcRenderer.send("computer-use:open-settings", permission);
    },
    startDrag: () => {
        electron_1.ipcRenderer.send("computer-use:start-drag");
    },
});
