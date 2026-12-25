export type CustomErrorOptions = {
  cause?: unknown;
  data?: unknown;
};

/**
 * Generic error.
 */
class CustomError extends Error {
  public readonly data?: unknown;

  constructor(message: string, options?: CustomErrorOptions) {
    const cause = options?.cause;

    // Append the cause to the message so it shows up when the error is
    // stringified (logs, `${error}`).
    super(
      cause === undefined ? message : `${message} (${stringifyCause(cause)})`,
      { cause },
    );

    this.name = this.constructor.name;
    this.data = options?.data;
  }
}

/**
 * Error representing an HTTP error.
 */
export class HttpError extends CustomError {
  public readonly statusCode: number;
  public readonly reason: string;

  constructor(
    statusCode: number,
    reason: string,
    message: string,
    options?: CustomErrorOptions,
  ) {
    super(message, options);

    this.statusCode = statusCode;
    this.reason = reason;
  }
}

/**
 * Error representing timeout error.
 */
export class TimeoutError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions) {
    super(message, options);
  }
}

/**
 * Error representing an operation aborted by an AbortSignal.
 */
export class AbortError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions) {
    super(message, options);
  }
}

/**
 * Invalid state error error.
 */
export class InvalidStateError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions) {
    super(message, options);
  }
}

/**
 * Thrown by SignalEndpoint::request() method when an error response is received
 * for a sent request.
 */
export class SignalEndpointRequestError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions) {
    super(message, options);
  }
}

/**
 * thrown by SignalEndpoint::request() method when the sent request didn't
 * receive a success or error response in the given request.timeoutMs.
 */
export class SignalEndpointSentRequestTimeoutError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions) {
    super(message, options);
  }
}

/**
 * Thrown by SignalEndpoint::request() method when SignalEndpoint::abortSentRequests()
 * is called, which should happen when the underlying socket connection is
 * closed/disconnected.
 */
export class SignalEndpointSentRequestAbortedError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions) {
    super(message, options);
  }
}

/**
 * Thrown when calling some methods in DataMessageClient after it's been closed.
 */
export class DataMessageClientClosedError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions) {
    super(message, options);
  }
}

/**
 * Thrown when the sending of a message through the DataProducer fails.
 */
export class DataMessageClientSendError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions) {
    super(message, options);
  }
}

/**
 * Thrown when a message doesn't fit in a single SCTP message, so it is never
 * handed to the DataProducer.
 */
export class DataMessageClientMessageTooLargeError extends CustomError {
  constructor(message: string, options?: CustomErrorOptions) {
    super(message, options);
  }
}

/**
 * Readable representation of an error cause, which can be anything (and not
 * just an Error instance).
 */
function stringifyCause(cause: unknown): string {
  if (cause instanceof Error) {
    return `${cause.name}: ${cause.message}`;
  }

  if (typeof cause === "object" && cause !== null) {
    try {
      return JSON.stringify(cause);
    } catch {
      // Circular references, BigInt values, etc.
      return Object.prototype.toString.call(cause);
    }
  }

  return String(cause);
}
