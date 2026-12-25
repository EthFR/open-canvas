import { EnhancedEventEmitter } from "./enhancedEvents.mjs";
import { SignalEndpointRequestError, SignalEndpointSentRequestAbortedError, SignalEndpointSentRequestTimeoutError } from "./errors.mjs";
//#region src/multiplayer/SignalEndpoint.ts
const REQUEST_DEFAULT_TIMEOUT_MS = 2e4;
var SignalEndpoint = class extends EnhancedEventEmitter {
	#logger;
	#nextSentRequestId = 0;
	#pendingSentRequests = /* @__PURE__ */ new Map();
	constructor({ logger }) {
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
	abortSentRequests(cause) {
		for (const sentRequest of this.#pendingSentRequests.values()) sentRequest.reject(new SignalEndpointSentRequestAbortedError("request aborted", {
			data: {
				name: sentRequest.name,
				id: sentRequest.id
			},
			cause
		}));
	}
	/**
	* Sends a notification to the remote endpoint.
	*/
	notify(notification, options) {
		const wireNotification = {
			type: "Notification",
			name: notification.name,
			data: notification.data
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
	async request(request, options) {
		const wireRequest = {
			type: "Request",
			name: request.name,
			data: request.data,
			timeoutMs: request.timeoutMs ?? REQUEST_DEFAULT_TIMEOUT_MS,
			id: ++this.#nextSentRequestId
		};
		this.#logger.debug(`==> request [name:${wireRequest.name}, id:${wireRequest.id}]`);
		return new Promise((pResolve, pReject) => {
			const sentRequest = {
				name: request.name,
				id: wireRequest.id,
				resolve: (data) => {
					if (!this.#pendingSentRequests.delete(sentRequest.id)) return;
					clearTimeout(sentRequest.timer);
					pResolve(data);
				},
				reject: (error) => {
					if (!this.#pendingSentRequests.delete(sentRequest.id)) return;
					clearTimeout(sentRequest.timer);
					pReject(error);
				},
				timer: setTimeout(() => {
					if (!this.#pendingSentRequests.delete(sentRequest.id)) return;
					const message = `${wireRequest.name} request timed out`;
					const data = {
						name: wireRequest.name,
						id: wireRequest.id,
						timeoutMs: wireRequest.timeoutMs
					};
					this.#logger.warn(`request() ${message}`, data);
					pReject(new SignalEndpointSentRequestTimeoutError(message, { data }));
				}, wireRequest.timeoutMs)
			};
			this.#pendingSentRequests.set(sentRequest.id, sentRequest);
			this.sendMessage(wireRequest, options).catch((error) => {
				sentRequest.reject(error);
			});
		});
	}
	/**
	* Classes implementing SignalEndpoint must invoke this method when they
	* receive a message from the remote endpoint.
	*/
	receiveTextMessage(textMessage) {
		const rawMessage = JSON.parse(textMessage);
		if (typeof rawMessage !== "object" || rawMessage === null || Array.isArray(rawMessage) || typeof rawMessage.type !== "string") {
			this.#logger.warn("receiveTextMessage() ignoring invalid received text message (not an object)");
			return;
		}
		const wireMessage = rawMessage;
		switch (wireMessage.type) {
			case "Notification":
				this.processIncomingNotification(wireMessage);
				break;
			case "Request":
				this.processIncomingRequest(wireMessage);
				break;
			case "Ok":
				this.processIncomingSuccessResponse(wireMessage);
				break;
			case "Error":
				this.processIncomingErrorResponse(wireMessage);
				break;
			default: this.#logger.warn(`receiveTextMessage() ignoring message with unknown type '${wireMessage.type}'`);
		}
	}
	processIncomingNotification(wireNotification) {
		this.#logger.debug(`<-- notification [name:${wireNotification.name}]`);
		const notification = wireNotification;
		this.emit("notification", notification);
	}
	processIncomingRequest(wireRequest) {
		this.#logger.debug(`<== request [name:${wireRequest.name}, id:${wireRequest.id}]`);
		let replied = false;
		const request = {
			name: wireRequest.name,
			data: wireRequest.data,
			timeoutMs: wireRequest.timeoutMs,
			ok: (data) => {
				if (replied) return;
				replied = true;
				const wireSuccessResponse = {
					type: "Ok",
					id: wireRequest.id,
					data
				};
				this.#logger.debug(`··> success response [name:${wireRequest.name}, id:${wireSuccessResponse.id}]`);
				this.sendMessage(wireSuccessResponse, { closeOnFailure: true }).catch((error) => {
					this.#logger.warn(`processIncomingRequest() failed to send success response: ${error}`);
				});
			},
			error: (error, data) => {
				if (replied) return;
				replied = true;
				const wireErrorResponse = {
					type: "Error",
					id: wireRequest.id,
					error: error.name,
					message: error.message,
					data: data ?? {}
				};
				this.#logger.debug(`··> error response [name:${wireRequest.name}, id:${wireErrorResponse.id}]`);
				this.sendMessage(wireErrorResponse, { closeOnFailure: true }).catch((error2) => {
					this.#logger.warn(`processIncomingRequest() failed to send error response: ${error2}`);
				});
			}
		};
		this.emit("request", request);
	}
	processIncomingSuccessResponse(wireSuccessResponse) {
		const sentRequest = this.#pendingSentRequests.get(wireSuccessResponse.id);
		if (!sentRequest) {
			this.#logger.warn(`processIncomingSuccessResponse() received success response does not match any pending sent request [id:${wireSuccessResponse.id}]`);
			return;
		}
		this.#logger.debug(`<·· success response [name:${sentRequest.name}, id:${wireSuccessResponse.id}]`);
		sentRequest.resolve(wireSuccessResponse.data);
	}
	processIncomingErrorResponse(wireErrorResponse) {
		const sentRequest = this.#pendingSentRequests.get(wireErrorResponse.id);
		if (!sentRequest) {
			this.#logger.warn(`processIncomingErrorResponse() received error response does not match any pending sent request [id:${wireErrorResponse.id}]`);
			return;
		}
		const causeError = new Error(wireErrorResponse.message);
		causeError.name = wireErrorResponse.error;
		const error = new SignalEndpointRequestError(wireErrorResponse.message, {
			data: wireErrorResponse.data,
			cause: causeError
		});
		this.#logger.warn(`<·· error response [name:${sentRequest.name}, id:${wireErrorResponse.id}]: ${error}`);
		sentRequest.reject(error);
	}
	async sendMessage(wireMessage, options) {
		const textMessage = JSON.stringify(wireMessage);
		await this.sendImpl(textMessage, options);
	}
};
//#endregion
export { SignalEndpoint };

//# sourceMappingURL=SignalEndpoint.mjs.map