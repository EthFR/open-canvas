//#region src/agent-flash.d.ts
/**
 * Envelope and scan line for the flash marking what an agent read or wrote,
 * shared so the Skia canvas and the injected browser overlay stay in step.
 */
export interface AgentFlashTiming {
  attackMs: number;
  holdMs: number;
  releaseMs: number;
  totalMs: number;
  /** Head start before the scan line enters, so the ring lands first. */
  scanDelayMs: number;
  scanMs: number;
  /** Sweeps per cycle; the browser overlay sweeps once. */
  scanRepeat: number;
}
/** Self-contained: the overlay serializes this and runs it in the page. */
export declare function getAgentFlashTiming(options: {
  longHold?: boolean;
  heightPx?: number;
}): AgentFlashTiming;
//#endregion
//# sourceMappingURL=agent-flash.d.mts.map