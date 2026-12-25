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
export function getAgentFlashTiming(options: {
  longHold?: boolean;
  heightPx?: number;
}): AgentFlashTiming {
  const longHold = options.longHold === true;

  const attackMs = 200;
  const releaseMs = 300;
  const holdMs = longHold ? 1500 : 400;

  // Longer sweep on taller boxes keeps the line's apparent speed constant.
  const heightMs = ((options.heightPx ?? 0) / 350) * 1000;
  const scanMs = longHold ? Math.min(2000, Math.max(300, heightMs)) : 300;

  return {
    attackMs,
    holdMs,
    releaseMs,
    totalMs: attackMs + holdMs + releaseMs,
    scanDelayMs: 40,
    scanMs,
    scanRepeat: longHold ? 1.5 : 3,
  };
}
