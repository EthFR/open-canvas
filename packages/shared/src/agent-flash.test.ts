import { describe, expect, it } from "vitest";
import { getAgentFlashTiming } from "./agent-flash";

describe("getAgentFlashTiming", () => {
  it("keeps the default speed on the timings the canvas shipped with", () => {
    const read = getAgentFlashTiming({ longHold: true, heightPx: 700 });
    expect(read.attackMs).toBe(200);
    expect(read.holdMs).toBe(1500);
    expect(read.releaseMs).toBe(300);
    expect(read.scanMs).toBe(2000);

    const write = getAgentFlashTiming({ heightPx: 700 });
    expect(write.holdMs).toBe(400);
    expect(write.scanMs).toBe(300);
  });

  it("stretches the sweep for taller targets, up to a ceiling", () => {
    const short = getAgentFlashTiming({ longHold: true, heightPx: 100 });
    const tall = getAgentFlashTiming({ longHold: true, heightPx: 5000 });
    expect(short.scanMs).toBe(300);
    expect(tall.scanMs).toBe(2000);
  });

  it("stays serializable for the injected browser overlay", () => {
    const source = getAgentFlashTiming.toString();
    expect(source).not.toContain("__awaiter");
    // The page cannot import, so the function must close over nothing.
    expect(source).not.toContain("agent_flash_1.");
  });
});
