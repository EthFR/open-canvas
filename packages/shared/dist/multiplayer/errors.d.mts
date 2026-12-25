//#region src/multiplayer/errors.d.ts
export type CustomErrorOptions = {
  cause?: unknown;
  data?: unknown;
};
/**
 * Generic error.
 */
declare class CustomError extends Error {
  readonly data?: unknown;
  constructor(message: string, options?: CustomErrorOptions);
}
/**
 * Error representing an HTTP error.
 */
export declare class HttpError extends CustomError {
  readonly statusCode: number;
  readonly reason: string;
  constructor(statusCode: number, reason: string, message: string, options?: CustomErrorOptions);
}
/**
 * Error representing timeout error.
 */
export declare class TimeoutError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions);
}
/**
 * Error representing an operation aborted by an AbortSignal.
 */
export declare class AbortError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions);
}
/**
 * Invalid state error error.
 */
export declare class InvalidStateError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions);
}
/**
 * Thrown by SignalEndpoint::request() method when an error response is received
 * for a sent request.
 */
export declare class SignalEndpointRequestError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions);
}
/**
 * thrown by SignalEndpoint::request() method when the sent request didn't
 * receive a success or error response in the given request.timeoutMs.
 */
export declare class SignalEndpointSentRequestTimeoutError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions);
}
/**
 * Thrown by SignalEndpoint::request() method when SignalEndpoint::abortSentRequests()
 * is called, which should happen when the underlying socket connection is
 * closed/disconnected.
 */
export declare class SignalEndpointSentRequestAbortedError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions);
}
/**
 * Thrown when calling some methods in DataMessageClient after it's been closed.
 */
export declare class DataMessageClientClosedError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions);
}
/**
 * Thrown when the sending of a message through the DataProducer fails.
 */
export declare class DataMessageClientSendError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions);
}
/**
 * Thrown when a message doesn't fit in a single SCTP message, so it is never
 * handed to the DataProducer.
 */
export declare class DataMessageClientMessageTooLargeError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions);
}
//#endregion
//# sourceMappingURL=errors.d.mts.map