"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const electron_1 = require("electron");
electron_1.contextBridge.exposeInMainWorld("desktopHost", {
    close: () => {
        void electron_1.ipcRenderer.invoke("dev-web-import:close");
    },
});
