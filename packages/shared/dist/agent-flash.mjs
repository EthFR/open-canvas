//#region src/agent-flash.ts
/** Self-contained: the overlay serializes this and runs it in the page. */
function getAgentFlashTiming(options) {
	const longHold = options.longHold === true;
	const attackMs = 200;
	const releaseMs = 300;
	const holdMs = longHold ? 1500 : 400;
	const heightMs = (options.heightPx ?? 0) / 350 * 1e3;
	const scanMs = longHold ? Math.min(2e3, Math.max(300, heightMs)) : 300;
	return {
		attackMs,
		holdMs,
		releaseMs,
		totalMs: attackMs + holdMs + releaseMs,
		scanDelayMs: 40,
		scanMs,
		scanRepeat: longHold ? 1.5 : 3
	};
}
//#endregion
export { getAgentFlashTiming };

//# sourceMappingURL=agent-flash.mjs.map