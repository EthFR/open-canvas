// Chrome ports use JSON serialization, so chunks are strings, not ArrayBuffers.
export const BROWSER_IMPORT_CHUNK_LENGTH = 256 * 1024;
export const BROWSER_IMPORT_MAX_LENGTH = 256 * 1024 * 1024;
export const BROWSER_IMPORT_TIMEOUT_MS = 30_000;

export interface BrowserImportPort {
  name: string;
  postMessage(message: unknown): void;
  disconnect(): void;
  onMessage: {
    addListener(listener: (message: unknown) => void): void;
    removeListener(listener: (message: unknown) => void): void;
  };
  onDisconnect: {
    addListener(listener: () => void): void;
    removeListener(listener: () => void): void;
  };
}

export function receiveBrowserImport(
  port: BrowserImportPort,
  importPayload: (serialized: string) => Promise<boolean>,
  onFinished: (success: boolean) => void,
): () => void {
  const chunks: string[] = [];
  let length = 0;
  let importing = false;
  let disposed = false;
  let keepAlive: ReturnType<typeof setInterval> | undefined;
  let timer = setTimeout(fail, BROWSER_IMPORT_TIMEOUT_MS);

  function dispose() {
    disposed = true;
    clearTimeout(timer);
    clearInterval(keepAlive);
    chunks.length = 0;
    port.onMessage.removeListener(onMessage);
    port.onDisconnect.removeListener(fail);
    port.disconnect();
  }

  function fail() {
    if (disposed) return;
    dispose();
    onFinished(false);
  }

  function requestChunk() {
    port.postMessage({ type: "next", offset: length });
  }

  async function complete() {
    importing = true;
    // Port traffic keeps the extension worker alive during long imports.
    keepAlive = setInterval(() => {
      try {
        port.postMessage({ type: "importing" });
      } catch {
        fail();
      }
    }, BROWSER_IMPORT_TIMEOUT_MS / 3);
    const serialized = chunks.join("");
    chunks.length = 0;
    const success = await importPayload(serialized).catch(() => false);
    if (disposed) return;
    try {
      port.postMessage({ type: "result", success });
    } finally {
      dispose();
      onFinished(success);
    }
  }

  function onMessage(message: unknown) {
    if (disposed) return;
    if (
      importing ||
      !message ||
      typeof message !== "object" ||
      !("type" in message)
    ) {
      fail();
      return;
    }
    clearTimeout(timer);
    timer = setTimeout(fail, BROWSER_IMPORT_TIMEOUT_MS);
    try {
      if (
        message.type === "chunk" &&
        "offset" in message &&
        message.offset === length &&
        "data" in message &&
        typeof message.data === "string" &&
        message.data.length > 0 &&
        message.data.length <= BROWSER_IMPORT_CHUNK_LENGTH &&
        length + message.data.length <= BROWSER_IMPORT_MAX_LENGTH
      ) {
        chunks.push(message.data);
        length += message.data.length;
        requestChunk();
      } else if (message.type === "end") {
        clearTimeout(timer);
        void complete().catch(fail);
      } else {
        fail();
      }
    } catch {
      fail();
    }
  }

  port.onMessage.addListener(onMessage);
  port.onDisconnect.addListener(fail);
  try {
    requestChunk();
  } catch {
    fail();
  }
  return dispose;
}
