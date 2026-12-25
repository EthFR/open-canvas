import { EventEmitter, once } from "events";
//#region src/multiplayer/enhancedEvents.ts
var EnhancedEventEmitter = class extends EventEmitter {
	constructor() {
		super();
		this.setMaxListeners(Infinity);
	}
	emit(eventName, ...args) {
		return super.emit(eventName, ...args);
	}
	/**
	* Special addition to the EventEmitter API.
	*/
	safeEmit(eventName, ...args) {
		try {
			return super.emit(eventName, ...args);
		} catch (error) {
			try {
				super.emit("listenererror", eventName, error);
			} catch {}
			return Boolean(super.listenerCount(eventName));
		}
	}
	on(eventName, listener) {
		super.on(eventName, listener);
		return this;
	}
	off(eventName, listener) {
		super.off(eventName, listener);
		return this;
	}
	addListener(eventName, listener) {
		super.on(eventName, listener);
		return this;
	}
	prependListener(eventName, listener) {
		super.prependListener(eventName, listener);
		return this;
	}
	once(eventName, listener) {
		super.once(eventName, listener);
		return this;
	}
	prependOnceListener(eventName, listener) {
		super.prependOnceListener(eventName, listener);
		return this;
	}
	removeListener(eventName, listener) {
		super.off(eventName, listener);
		return this;
	}
	removeAllListeners(eventName) {
		if (eventName === void 0) super.removeAllListeners();
		else super.removeAllListeners(eventName);
		return this;
	}
	listenerCount(eventName) {
		return super.listenerCount(eventName);
	}
	listeners(eventName) {
		return super.listeners(eventName);
	}
	rawListeners(eventName) {
		return super.rawListeners(eventName);
	}
};
/**
* TypeScript version of events.once():
*   https://nodejs.org/api/events.html#eventsonceemitter-name-options
*
* Usage example:
* ```ts
* await enhancedOnce<ConsumerEvents>(videoConsumer, 'producerpause');
* ```
*
* @remarks
* - For future use.
*/
async function enhancedOnce(emmiter, eventName, options) {
	return once(emmiter, eventName, options);
}
//#endregion
export { EnhancedEventEmitter, enhancedOnce };

//# sourceMappingURL=enhancedEvents.mjs.map