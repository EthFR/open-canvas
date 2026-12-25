"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const electron_1 = require("electron");
const constants_1 = require("./constants");
// Must run before any module reads userData, which defaults to appData/<name>.
// The single-instance lock and the Chromium profile live there, so a separate
// name lets a dev build run next to the packaged app.
if (constants_1.IS_DEV) {
    electron_1.app.setName(`${electron_1.app.getName()} Dev`);
}
