"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.buildDeviceUserAgent = buildDeviceUserAgent;
function buildDeviceUserAgent(device, defaultUserAgent) {
    switch (device.platform) {
        case "desktop": {
            return defaultUserAgent;
        }
        case "ios": {
            const model = device.model === "iPad" ? "iPad" : "iPhone";
            const cpu = model === "iPad" ? "CPU OS 26_0" : "CPU iPhone OS 26_0";
            return `Mozilla/5.0 (${model}; ${cpu} like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0 Mobile/15E148 Safari/604.1`;
        }
        case "android": {
            const model = device.model ? `; ${device.model}` : "";
            const mobile = device.mobile ? " Mobile" : "";
            return `Mozilla/5.0 (Linux; Android 16${model}) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/${process.versions.chrome}${mobile} Safari/537.36`;
        }
        default: {
            const missing = device.platform;
            throw new Error(`Unhandled device platform: ${missing}`);
        }
    }
}
