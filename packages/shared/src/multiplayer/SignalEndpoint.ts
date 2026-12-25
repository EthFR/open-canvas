import type { ILogger } from "../logger";
import { EnhancedEventEmitter } from "./enhancedEvents";
import {
  SignalEndpointRequestError,
  SignalEndpointSentRequestAbortedError,
  SignalEndpointSentRequestTimeoutError,
} from "./errors";
import type * as protocol from "./protocol";

const REQUEST_DEFAULT_TIMEOUT_MS = 20000;

export type SendMessageOptions = {
  /**
   * Whether the connection with the remote endpoint should be closed if
   * sending of the message fails due to message length or other unexpected
   * socket related failures.
   */
  closeOnFailure: boolean;
};

interface SentRequest<
  T extends protocol.RequestTypeMap,
  N extends protocol.RequestName<T>,
> {
  name: N;
  id: number;
  resolve: (data: protocol.RequestReturnType<T, N>) => void;
  reject: (error: Error) => void;
  timer: ReturnType<typeof setTimeout>;
}

type SignalEndpointConstructorOptions = {
  readonly logger: ILogger;
};

export type SignalEndpointEvents<
  IncomingNotification extends protocol.NotificationTypeMap,
  IncomingRequest extends protocol.RequestTypeMap,
> = {
  notification: [notification: protocol.Notification<IncomingNotification>];
  request: [request: protocol.IncomingRequest<IncomingRequest>];
  /**
   * Emitted by the class implementing SignalEndpoint when the underlying
   * connection is closed (not by calling its close() method), so the endpoint
   * is unusable.
   */
  "connection-closed": [reason: string];
};

export abstract class SignalEndpoint<
  OutgoingNotification extends protocol.NotificationTypeMap,
  OutgoingRequest extends protocol.RequestTypeMap,
  IncomingNotification extends protocol.NotificationTypeMap,
  IncomingRequest extends protocol.RequestTypeMap,
> extends EnhancedEventEmitter<
  SignalEndpointEvents<IncomingNotification, IncomingRequest>
> {
  #logger: ILogger;
  #nextSentRequestId: number = 0;
  #pendingSentRequests: Map<
    number,
    SentRequest<OutgoingRequest, protocol.RequestName<OutgoingRequest>>
  > = new Map();

  protected constructor({ logger }: SignalEndpointConstructorOptions) {
    super();

    this.#logger = logger;

    this.#logger.debug("constructor()");
  }

  /**
   * Aborts all pending sent requests fow which no success or error response
   * has been received yet. Classes implementing SignalEndpoint should invoke
   * this method when the underlying socket connection is closed/disconnected.
   *
   * The still not resolved call to SignalEndpoint::request() will reject with
   * SignalEndpointSentRequestAbortedError.
   *
   * @param cause - Error that caused the closure, if any, which becomes the
   *   cause of every SignalEndpointSentRequestAbortedError.
   */
  abortSentRequests(cause?: Error): void {
    for (const sentRequest of this.#pendingSentRequests.values()) {
      sentRequest.reject(
        new SignalEndpointSentRequestAbortedError("request aborted", {
          data: { name: sentRequest.name, id: sentRequest.id },
          cause,
        }),
      );
    }
  }

  /**
   * Sends a notification to the remote endpoint.
   */
  notify(
    notification: OutgoingNotification,
    options: SendMessageOptions,
  ): void {
    const wireNotification: protocol.WireNotification<OutgoingNotification> = {
      type: "Notification",
      name: notification.name,
      data: notification.data,
    };

    this.#logger.debug(`--> notification [name:${wireNotification.name}]`);

    this.sendMessage(wireNotification, options).catch((error) => {
      this.#logger.warn(`notify() failed to send notification: ${error}`);
    });
  }

  /**
   * Sends a request to the remote endpoint and awaits for receipt of a success
   * response or error response (or sending timeout or sending abort).
   *
   * If a success response is received this method resolves with the data in
   * the response.
   *
   * If an error response is received this method rejects with
   * SignalEndpointRequestError.
   *
   * It can also time out if no response is received before the given
   * `request.timeoutMs` (which defaults to REQUEST_DEFAULT_TIMEOUT_MS). In that
   * the method rejects with SignalEndpointSentRequestTimeoutError.
   */
  async request<N extends protocol.RequestName<OutgoingRequest>>(
    request: protocol.OutgoingRequestByName<OutgoingRequest, N>,
    options: SendMessageOptions,
  ): Promise<protocol.RequestReturnType<OutgoingRequest, N>> {
    const wireRequest: protocol.WireRequest<OutgoingRequest> = {
      type: "Request",
      name: request.name,
      data: request.data,
      timeoutMs: request.timeoutMs ?? REQUEST_DEFAULT_TIMEOUT_MS,
      id: ++this.#nextSentRequestId,
    };

    this.#logger.debug(
      `==> request [name:${wireRequest.name}, id:${wireRequest.id}]`,
    );

    return new Promise((pResolve, pReject) => {
      const sentRequest: SentRequest<OutgoingRequest, N> = {
        name: request.name,
        id: wireRequest.id,
        resolve: (data: protocol.RequestReturnType<OutgoingRequest, N>) => {
          if (!this.#pendingSentRequests.delete(sentRequest.id)) {
            return;
          }

          clearTimeout(sentRequest.timer);
          pResolve(data);
        },
        reject: (error: Error) => {
          if (!this.#pendingSentRequests.delete(sentRequest.id)) {
            return;
          }

          clearTimeout(sentRequest.timer);
          pReject(error);
        },
        timer: setTimeout(() => {
          if (!this.#pendingSentRequests.delete(sentRequest.id)) {
            return;
          }

          const message = `${wireRequest.name} request timed out`;
          const data = {
            name: wireRequest.name,
            id: wireRequest.id,
            timeoutMs: wireRequest.timeoutMs,
          };

          this.#logger.warn(`request() ${message}`, data);

          pReject(new SignalEndpointSentRequestTimeoutError(message, { data }));
        }, wireRequest.timeoutMs),
      };

      this.#pendingSentRequests.set(sentRequest.id, sentRequest);

      // Reject the pending request if the send implementation fails.
      this.sendMessage(wireRequest, options).catch((error) => {
        sentRequest.reject(error as Error);
      });
    });
  }

  /**
   * Classes implementing SignalEndpoint must invoke this method when they
   * receive a message from the remote endpoint.
   */
  protected receiveTextMessage(textMessage: string): void {
    type IncomingWireMessage =
      | protocol.WireNotification<IncomingNotification>
      | protocol.WireRequest<IncomingRequest>
      | protocol.WireSuccessResponse<
          OutgoingRequest,
          protocol.RequestName<OutgoingRequest>
        >
      | protocol.WireErrorResponse;

    const rawMessage: unknown = JSON.parse(textMessage);

    if (
      typeof rawMessage !== "object" ||
      rawMessage === null ||
      Array.isArray(rawMessage) ||
      typeof (rawMessage as any).type !== "string"
    ) {
      this.#logger.warn(
        "receiveTextMessage() ignoring invalid received text message (not an object)",
      );

      return;
    }

    const wireMessage = rawMessage as IncomingWireMessage;

    switch (wireMessage.type) {
      case "Notification": {
        this.processIncomingNotification(wireMessage);

        break;
      }

      case "Request": {
        this.processIncomingRequest(wireMessage);

        break;
      }

      case "Ok": {
        this.processIncomingSuccessResponse(wireMessage);

        break;
      }

      case "Error": {
        this.processIncomingErrorResponse(wireMessage);

        break;
      }

      default: {
        this.#logger.warn(
          `receiveTextMessage() ignoring message with unknown type '${(wireMessage as any).type}'`,
        );
      }
    }
  }

  private processIncomingNotification(
    wireNotification: protocol.WireNotification<IncomingNotification>,
  ): void {
    this.#logger.debug(`<-- notification [name:${wireNotification.name}]`);

    const notification: protocol.Notification<IncomingNotification> =
      wireNotification;

    this.emit("notification", notification);
  }

  private processIncomingRequest<
    N extends protocol.RequestName<IncomingRequest>,
  >(
    wireRequest: Extract<protocol.WireRequest<IncomingRequest>, { name: N }>,
  ): void {
    this.#logger.debug(
      `<== request [name:${wireRequest.name}, id:${wireRequest.id}]`,
    );

    let replied: boolean = false;

    const request: protocol.IncomingRequest<IncomingRequest> = {
      name: wireRequest.name,
      data: wireRequest.data,
      timeoutMs: wireRequest.timeoutMs,
      // NOTE: The user of the class implementing SignalEndpoint must ensure
      // that, in case its 'request' hander throws, it ends invoking this `ok`
      // callback with an Error as argument.
      ok: (data: protocol.RequestReturnType<IncomingRequest, N>) => {
        if (replied) {
          return;
        }

        replied = true;

        const wireSuccessResponse: protocol.WireSuccessResponse<
          IncomingRequest,
          N
        > = {
          type: "Ok",
          id: wireRequest.id,
          data,
        };

        this.#logger.debug(
          `··> success response [name:${wireRequest.name}, id:${wireSuccessResponse.id}]`,
        );

        this.sendMessage(wireSuccessResponse, { closeOnFailure: true }).catch(
          (error) => {
            this.#logger.warn(
              `processIncomingRequest() failed to send success response: ${error}`,
            );
          },
        );
      },
      // NOTE: The user of the class implementing SignalEndpoint must ensure
      // that, in case its 'request' hander throws, it ends invoking this `error`
      // callback with an Error as argument.
      error: (error: Error, data?: protocol.MessageDataType) => {
        if (replied) {
          return;
        }

        replied = true;

        const wireErrorResponse: protocol.WireErrorResponse = {
          type: "Error",
          id: wireRequest.id,
          error: error.name,
          message: error.message,
          data: data ?? {},
        };

        this.#logger.debug(
          `··> error response [name:${wireRequest.name}, id:${wireErrorResponse.id}]`,
        );

        this.sendMessage(wireErrorResponse, { closeOnFailure: true }).catch(
          (error2) => {
            this.#logger.warn(
              `processIncomingRequest() failed to send error response: ${error2}`,
            );
          },
        );
      },
    };

    this.emit("request", request);
  }

  private processIncomingSuccessResponse<
    N extends protocol.RequestName<OutgoingRequest>,
  >(
    wireSuccessResponse: protocol.WireSuccessResponse<OutgoingRequest, N>,
  ): void {
    const sentRequest = this.#pendingSentRequests.get(wireSuccessResponse.id);

    if (!sentRequest) {
      this.#logger.warn(
        `processIncomingSuccessResponse() received success response does not match any pending sent request [id:${wireSuccessResponse.id}]`,
      );

      return;
    }

    this.#logger.debug(
      `<·· success response [name:${sentRequest.name}, id:${wireSuccessResponse.id}]`,
    );

    sentRequest.resolve(wireSuccessResponse.data);
  }

  private processIncomingErrorResponse(
    wireErrorResponse: protocol.WireErrorResponse,
  ): void {
    const sentRequest = this.#pendingSentRequests.get(wireErrorResponse.id);

    if (!sentRequest) {
      this.#logger.warn(
        `processIncomingErrorResponse() received error response does not match any pending sent request [id:${wireErrorResponse.id}]`,
      );

      return;
    }

    const causeError = new Error(wireErrorResponse.message);

    causeError.name = wireErrorResponse.error;

    const error = new SignalEndpointRequestError(wireErrorResponse.message, {
      data: wireErrorResponse.data,
      cause: causeError,
    });

    this.#logger.warn(
      `<·· error response [name:${sentRequest.name}, id:${wireErrorResponse.id}]: ${error}`,
    );

    sentRequest.reject(error);
  }

  /**
   * Classes implementing SignalEndpoint must define their own sendImpl()
   * method. Such a method receives a string as argument that must be sent to
   * the remote endpoint.
   */
  protected abstract sendImpl(
    textMessage: string,
    options: SendMessageOptions,
  ): Promise<void>;

  private async sendMessage(
    wireMessage:
      | protocol.WireNotification<OutgoingNotification>
      | protocol.WireRequest<OutgoingRequest>
      | protocol.WireSuccessResponse<
          IncomingRequest,
          protocol.RequestName<IncomingRequest>
        >
      | protocol.WireErrorResponse,
    options: SendMessageOptions,
  ): Promise<void> {
    const textMessage: string = JSON.stringify(wireMessage);

    // Invoke the send implementation of the subclass.
    await this.sendImpl(textMessage, options);
  }
}
