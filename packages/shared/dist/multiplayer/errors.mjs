//#region src/multiplayer/errors.ts
/**
* Generic error.
*/
var CustomError = class extends Error {
	data;
	constructor(message, options) {
		const cause = options?.cause;
		super(cause === void 0 ? message : `${message} (${stringifyCause(cause)})`, { cause });
		this.name = this.constructor.name;
		this.data = options?.data;
	}
};
/**
* Error representing an HTTP error.
*/
var HttpError = class extends CustomError {
	statusCode;
	reason;
	constructor(statusCode, reason, message, options) {
		super(message, options);
		this.statusCode = statusCode;
		this.reason = reason;
	}
};
/**
* Error representing timeout error.
*/
var TimeoutError = class extends CustomError {
	constructor(message, options) {
		super(message, options);
	}
};
/**
* Error representing an operation aborted by an AbortSignal.
*/
var AbortError = class extends CustomError {
	constructor(message, options) {
		super(message, options);
	}
};
/**
* Invalid state error error.
*/
var InvalidStateError = class extends CustomError {
	constructor(message, options) {
		super(message, options);
	}
};
/**
* Thrown by SignalEndpoint::request() method when an error response is received
* for a sent request.
*/
var SignalEndpointRequestError = class extends CustomError {
	constructor(message, options) {
		super(message, options);
	}
};
/**
* thrown by SignalEndpoint::request() method when the sent request didn't
* receive a success or error response in the given request.timeoutMs.
*/
var SignalEndpointSentRequestTimeoutError = class extends CustomError {
	constructor(message, options) {
		super(message, options);
	}
};
/**
* Thrown by SignalEndpoint::request() method when SignalEndpoint::abortSentRequests()
* is called, which should happen when the underlying socket connection is
* closed/disconnected.
*/
var SignalEndpointSentRequestAbortedError = class extends CustomError {
	constructor(message, options) {
		super(message, options);
	}
};
/**
* Thrown when calling some methods in DataMessageClient after it's been closed.
*/
var DataMessageClientClosedError = class extends CustomError {
	constructor(message, options) {
		super(message, options);
	}
};
/**
* Thrown when the sending of a message through the DataProducer fails.
*/
var DataMessageClientSendError = class extends CustomError {
	constructor(message, options) {
		super(message, options);
	}
};
/**
* Thrown when a message doesn't fit in a single SCTP message, so it is never
* handed to the DataProducer.
*/
var DataMessageClientMessageTooLargeError = class extends CustomError {
	constructor(message, options) {
		super(message, options);
	}
};
/**
* Readable representation of an error cause, which can be anything (and not
* just an Error instance).
*/
function stringifyCause(cause) {
	if (cause instanceof Error) return `${cause.name}: ${cause.message}`;
	if (typeof cause === "object" && cause !== null) try {
		return JSON.stringify(cause);
	} catch {
		return Object.prototype.toString.call(cause);
	}
	return String(cause);
}
//#endregion
export { AbortError, DataMessageClientClosedError, DataMessageClientMessageTooLargeError, DataMessageClientSendError, HttpError, InvalidStateError, SignalEndpointRequestError, SignalEndpointSentRequestAbortedError, SignalEndpointSentRequestTimeoutError, TimeoutError };

//# sourceMappingURL=errors.mjs.map