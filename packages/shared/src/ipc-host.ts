import type {
  IPCHandler,
  IPCMessage,
  IPCNotificationHandler,
  IPCServer,
  MessageId,
} from "./ipc-types.js";
import { IPCDisconnectReason, IPCError, IPCSendResult } from "./ipc-types.js";
import { Logger } from "./logger.js";

const logger = new Logger("ipc-host");

export class IPCHost implements IPCServer {
  private requestHandlers = new Map<string, IPCHandler<any, any>>();
  private notificationHandlers = new Map<
    string,
    IPCNotificationHandler<any>[]
  >();
  private pendingRequests = new Map<
    MessageId,
    {
      method: string;
      sentAt: number;
      resolve: (value: any) => void;
      reject: (reason?: any) => void;
      timeout?: ReturnType<typeof setTimeout>;
    }
  >();
  private messageIdCounter = 0;
  private disposed = false;
  private onMessageReceivedHandler: (
    callback: (message: IPCMessage) => void,
  ) => (() => void) | undefined;
  private sendMessageHandler: (message: IPCMessage) => IPCSendResult;
  private removeMessageListener?: () => void = undefined;

  constructor(
    onMessageReceivedHandler: (
      callback: (message: IPCMessage) => void,
    ) => (() => void) | undefined,
    sendMessageHandler: (message: IPCMessage) => IPCSendResult,
  ) {
    this.onMessageReceivedHandler = onMessageReceivedHandler;
    this.sendMessageHandler = sendMessageHandler;
    this.setupMessageListener();
  }

  private setupMessageListener(): void {
    const teardown = this.onMessageReceivedHandler((message: IPCMessage) => {
      this.handleMessage(message).catch((error) => {
        logger.error("Error handling IPC message:", error);
      });
    });
    if (teardown) {
      this.removeMessageListener = teardown;
    }
  }

  private async handleMessage(message: IPCMessage): Promise<void> {
    switch (message.type) {
      case "notification":
        this.handleNotification(message);
        break;
      case "request":
        return this.handleRequest(message);
      case "response":
        this.handleResponse(message);
        break;
    }
  }

  private handleNotification(message: IPCMessage): void {
    const handlers = this.notificationHandlers.get(message.method) || [];
    handlers.forEach((handler) => {
      try {
        handler(message.payload);
      } catch (error) {
        logger.error(
          `Error in notification handler for '${message.method}':`,
          error,
        );
      }
    });
  }

  private async handleRequest(message: IPCMessage): Promise<void> {
    const handler = this.requestHandlers.get(message.method);

    if (!handler) {
      logger.warn(
        `[IPC] received request '${message.method}' but nothing handles it`,
      );
      this.sendResponse(message.id, message.method, undefined, {
        code: "METHOD_NOT_FOUND",
        message: `No handler found for method '${message.method}'`,
      });
      return;
    }

    const startedAt = Date.now();

    try {
      const result = await handler(message.payload);
      logger.debug(
        `[IPC] handled request '${message.method}' in ${Date.now() - startedAt}ms`,
      );
      this.sendResponse(message.id, message.method, result);
    } catch (error) {
      logger.warn(
        `[IPC] request '${message.method}' failed after ${Date.now() - startedAt}ms:`,
        error,
      );

      const ipcError =
        error instanceof IPCError
          ? error
          : new IPCError(
              "HANDLER_ERROR",
              error instanceof Error ? error.message : "Unknown error",
              error instanceof Error ? error.stack : "Unknown stack trace",
            );

      this.sendResponse(message.id, message.method, undefined, {
        code: ipcError.code,
        message: ipcError.message,
        stack: ipcError.stack,
      });
    }
  }

  private handleResponse(message: IPCMessage): void {
    const pending = this.pendingRequests.get(message.id);
    if (!pending) {
      logger.warn(`Received response for unknown request ID: ${message.id}`);
      return;
    }

    this.pendingRequests.delete(message.id);
    clearTimeout(pending.timeout);

    const elapsedMs = Date.now() - pending.sentAt;

    if (message.error) {
      logger.warn(
        `[IPC] sent request '${pending.method}' was rejected after ${elapsedMs}ms: ${message.error.code} ${message.error.message}`,
      );
      const error = new IPCError(
        message.error.code,
        message.error.message,
        message.error.stack,
      );
      pending.reject(error);
    } else {
      logger.debug(
        `[IPC] sent request '${pending.method}' was answered in ${elapsedMs}ms`,
      );
      pending.resolve(message.payload);
    }
  }

  private generateMessageId(): MessageId {
    return `ext-${++this.messageIdCounter}-${Date.now()}`;
  }

  private sendMessage(message: IPCMessage): IPCSendResult {
    if (this.disposed) {
      return IPCSendResult.Unreachable;
    }

    return this.sendMessageHandler(message);
  }

  private sendResponse(
    id: MessageId,
    method: string,
    payload?: unknown,
    error?: { code: string; message: string; stack?: string },
  ): void {
    this.sendMessage({
      id,
      type: "response",
      method,
      payload,
      error,
    });
  }

  // IPCServer interface implementation
  notify<T = unknown>(method: string, payload?: T): void {
    const message: IPCMessage = {
      id: this.generateMessageId(),
      type: "notification",
      method,
      payload,
    };
    this.sendMessage(message);
  }

  async request<TRequest = unknown, TResponse = unknown>(
    method: string,
    payload?: TRequest,
    timeoutMs = 60000,
  ): Promise<TResponse> {
    return new Promise((resolve, reject) => {
      if (this.disposed) {
        const failure = `Request '${method}' was not sent, the connection was closed`;
        logger.warn(failure);
        reject(new IPCError("DISPOSED", failure));
      } else {
        const id = this.generateMessageId();

        const sendResult = this.sendMessage({
          id,
          type: "request",
          method,
          payload,
        });

        switch (sendResult) {
          case IPCSendResult.Sent: {
            const timeout =
              timeoutMs >= 0
                ? setTimeout(() => {
                    this.pendingRequests.delete(id);
                    logger.warn(
                      `Request '${method}' timed out after ${timeoutMs}ms`,
                    );
                    reject(
                      new IPCError(
                        "TIMEOUT",
                        `Request '${method}' timed out after ${timeoutMs}ms`,
                      ),
                    );
                  }, timeoutMs)
                : undefined;

            this.pendingRequests.set(id, {
              method,
              sentAt: Date.now(),
              resolve,
              reject,
              timeout,
            });
            break;
          }

          case IPCSendResult.Unreachable: {
            const failure = `Request '${method}' was not sent, the connection is gone`;
            logger.warn(failure);
            reject(new IPCError("UNREACHABLE", failure));
            break;
          }

          default: {
            const missing: never = sendResult;
            logger.error(`Unhandled IPC send result: ${missing}`);
            reject(
              new IPCError(
                "UNREACHABLE",
                `Request '${method}' was not sent, the connection is gone`,
              ),
            );
            break;
          }
        }
      }
    });
  }

  on<T = unknown>(
    method: string,
    handler: IPCNotificationHandler<T>,
    options?: { signal?: AbortSignal },
  ): void {
    const signal = options?.signal;
    if (signal?.aborted) {
      return;
    }

    let handlers = this.notificationHandlers.get(method);
    if (handlers == null) {
      handlers = [];
      this.notificationHandlers.set(method, handlers);
    }
    handlers.push(handler as IPCNotificationHandler<any>);

    signal?.addEventListener(
      "abort",
      () => {
        this.off(method, handler);
      },
      { once: true },
    );
  }

  off<T = unknown>(method: string, handler: IPCNotificationHandler<T>): void {
    const handlers = this.notificationHandlers.get(method);
    if (handlers) {
      const index = handlers.indexOf(handler as IPCNotificationHandler<any>);
      if (index >= 0) {
        handlers.splice(index, 1);
      }
      if (handlers.length === 0) {
        this.notificationHandlers.delete(method);
      }
    }
  }

  handle<TRequest = unknown, TResponse = unknown>(
    method: string,
    handler: IPCHandler<TRequest, TResponse>,
    options?: { signal?: AbortSignal },
  ): void {
    const signal = options?.signal;
    if (signal?.aborted) {
      return;
    }

    this.requestHandlers.set(method, handler as IPCHandler<any, any>);

    signal?.addEventListener(
      "abort",
      () => {
        if (this.requestHandlers.get(method) === handler) {
          this.requestHandlers.delete(method);
        }
      },
      { once: true },
    );
  }

  unhandle(method: string): void {
    this.requestHandlers.delete(method);
  }

  rejectPendingRequests(reason: IPCDisconnectReason): void {
    if (this.pendingRequests.size > 0) {
      let code: string;
      let cause: string;

      switch (reason) {
        case IPCDisconnectReason.Disposed: {
          code = "DISPOSED";
          cause = "the connection was closed";
          break;
        }

        case IPCDisconnectReason.ConnectionLost: {
          code = "UNREACHABLE";
          cause = "the connection is gone";
          break;
        }

        default: {
          const missing: never = reason;
          logger.error(`Unhandled IPC disconnect reason: ${missing}`);
          code = "UNREACHABLE";
          cause = "the connection is gone";
          break;
        }
      }

      logger.warn(
        `Failing ${this.pendingRequests.size} pending request(s), ${cause}`,
      );

      for (const { method, reject, timeout } of this.pendingRequests.values()) {
        clearTimeout(timeout);
        reject(
          new IPCError(
            code,
            `Request '${method}' will not be answered, ${cause}`,
          ),
        );
      }

      this.pendingRequests.clear();
    }
  }

  clearHandlers(): void {
    this.requestHandlers.clear();
    this.notificationHandlers.clear();
  }

  dispose(): void {
    if (!this.disposed) {
      this.disposed = true;

      if (this.removeMessageListener) {
        this.removeMessageListener();
        this.removeMessageListener = undefined;
      }
      this.rejectPendingRequests(IPCDisconnectReason.Disposed);
      this.clearHandlers();
    }
  }
}
