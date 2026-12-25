"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.streamText = streamText;
function streamText(text, chunkBytes) {
    if (chunkBytes < 4) {
        throw new Error(`A chunk of ${chunkBytes} bytes can't hold every character`);
    }
    const encoder = new TextEncoder();
    let offset = 0;
    return new ReadableStream({
        pull(controller) {
            const bytes = new Uint8Array(chunkBytes);
            const { read, written } = encoder.encodeInto(text.substring(offset), bytes);
            offset += read;
            controller.enqueue(bytes.subarray(0, written));
            if (offset >= text.length) {
                controller.close();
            }
        },
    });
}
