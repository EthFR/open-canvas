import { t as ILogger } from "../logger-BMn-GJO0.mjs";
import { EnhancedEventEmitter } from "./enhancedEvents.mjs";
import { IncomingRequest, Notification, NotificationTypeMap, OutgoingRequestByName, RequestName, RequestReturnType, RequestTypeMap, t as protocol_d_exports } from "./protocol.mjs";
//#region src/multiplayer/SignalEndpoint.d.ts
export type SendMessageOptions = {
  /**
   * Whether the connection with the remote endpoint should be closed if
   * sending of the message fails due to message length or other unexpected
   * socket related failures.
   */
  closeOnFailure: boolean;
};
type SignalEndpointConstructorOptions = {
  readonly logger: ILogger;
};
export type SignalEndpointEvents<IncomingNotification extends NotificationTypeMap, IncomingRequest$1 extends RequestTypeMap> = {
  notification: [notification: Notification<IncomingNotification>];
  request: [request: IncomingRequest<IncomingRequest$1>];
  /**
   * Emitted by the class implementing SignalEndpoint when the underlying
   * connection is closed (not by calling its close() method), so the endpoint
   * is unusable.
   */
  "connection-closed": [reason: string];
};
export declare abstract class SignalEndpoint<OutgoingNotification extends NotificationTypeMap, OutgoingRequest extends RequestTypeMap, IncomingNotification extends NotificationTypeMap, IncomingRequest extends RequestTypeMap> extends EnhancedEventEmitter<SignalEndpointEvents<IncomingNotification, IncomingRequest>> {
  #private;
  protected constructor({ logger }: SignalEndpointConstructorOptions);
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
  abortSentRequests(cause?: Error): void;
  /**
   * Sends a notification to the remote endpoint.
   */
  notify(notification: OutgoingNotification, options: SendMessageOptions): void;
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
  request<N extends RequestName<OutgoingRequest>>(request: OutgoingRequestByName<OutgoingRequest, N>, options: SendMessageOptions): Promise<RequestReturnType<OutgoingRequest, N>>;
  /**
   * Classes implementing SignalEndpoint must invoke this method when they
   * receive a message from the remote endpoint.
   */
  protected receiveTextMessage(textMessage: string): void;
  private processIncomingNotification;
  private processIncomingRequest;
  private processIncomingSuccessResponse;
  private processIncomingErrorResponse;
  /**
   * Classes implementing SignalEndpoint must define their own sendImpl()
   * method. Such a method receives a string as argument that must be sent to
   * the remote endpoint.
   */
  protected abstract sendImpl(textMessage: string, options: SendMessageOptions): Promise<void>;
  private sendMessage;
}
//#endregion
//# sourceMappingURL=SignalEndpoint.d.mts.map