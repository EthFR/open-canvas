"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.stageTransferBuffer = stageTransferBuffer;
exports.takeTransferBuffer = takeTransferBuffer;
const DEFAULT_TRANSFER_BUFFER_EXPIRY_MS = 60000;
const pending = new Map();
let sequence = 0;
function stageTransferBuffer(buffer, options) {
    var _a;
    sequence += 1;
    const id = String(sequence);
    const expiry = setTimeout(() => {
        pending.delete(id);
    }, (_a = options === null || options === void 0 ? void 0 : options.expiresInMs) !== null && _a !== void 0 ? _a : DEFAULT_TRANSFER_BUFFER_EXPIRY_MS);
    pending.set(id, { buffer, expiry });
    return id;
}
function takeTransferBuffer(id) {
    const entry = pending.get(id);
    if (entry == null) {
        return undefined;
    }
    pending.delete(id);
    clearTimeout(entry.expiry);
    return entry.buffer;
}
