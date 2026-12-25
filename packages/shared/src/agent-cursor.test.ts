import { describe, expect, it } from "vitest";
import {
  AgentCursorMotion,
  AgentCursorMotionStyle,
  getAgentCursorFill,
} from "./agent-cursor";

const FRAME = 1 / 120;
let clock = 1;

function run(motion: AgentCursorMotion, seconds: number, wander: boolean) {
  let maxSpeedJump = 0;
  let peakSpeed = 0;
  let lastSpeed = Math.hypot(motion.velocityX, motion.velocityY);
  for (let t = 0; t < seconds; t += FRAME) {
    clock += FRAME * 1000;
    motion.advance(FRAME, wander, clock, 1);
    const speed = Math.hypot(motion.velocityX, motion.velocityY);
    maxSpeedJump = Math.max(maxSpeedJump, Math.abs(speed - lastSpeed));
    peakSpeed = Math.max(peakSpeed, speed);
    lastSpeed = speed;
  }
  return { maxSpeedJump, peakSpeed };
}

function spawnAt(style: AgentCursorMotionStyle, x: number, y: number) {
  const motion = new AgentCursorMotion(clock, style);
  motion.activate(x, y, clock, 1);
  return motion;
}

describe("AgentCursorMotion", () => {
  it("glides onto the target smoothly and stops", () => {
    const motion = spawnAt(AgentCursorMotionStyle.Glide, 0, 0);
    motion.activate(900, 400, clock, 1);

    const { maxSpeedJump, peakSpeed } = run(motion, 1, false);

    expect(maxSpeedJump / peakSpeed).toBeLessThan(0.1);
    expect(motion.isGliding()).toBe(false);
    expect(motion.x).toBe(900);
    expect(motion.y).toBe(400);
  });

  it("keeps its velocity when a new target interrupts a glide", () => {
    const motion = spawnAt(AgentCursorMotionStyle.Glide, 0, 0);
    motion.activate(900, 0, clock, 1);
    run(motion, 0.2, false);
    const speedBefore = Math.hypot(motion.velocityX, motion.velocityY);

    motion.activate(0, 600, clock, 1);

    expect(Math.hypot(motion.velocityX, motion.velocityY)).toBe(speedBefore);
    run(motion, 1, false);
    expect(motion.x).toBe(0);
    expect(motion.y).toBe(600);
  });

  it("traces a streamed path closely and settles at its end", () => {
    const motion = spawnAt(AgentCursorMotionStyle.Trace, 0, 0);
    let worstLag = 0;
    for (let i = 1; i <= 60; i++) {
      motion.activate(i * 5, 0, clock, 1);
      run(motion, 1 / 60, false);
      worstLag = Math.max(worstLag, i * 5 - motion.x);
    }
    run(motion, 0.5, false);

    expect(worstLag).toBeLessThan(20);
    expect(motion.x).toBe(300);
    expect(motion.velocityX).toBe(0);
  });

  it("wanders near its target while its agent runs and rests after", () => {
    const motion = spawnAt(AgentCursorMotionStyle.Glide, 400, 300);
    let farthest = 0;
    for (let t = 0; t < 10; t += FRAME) {
      clock += FRAME * 1000;
      motion.advance(FRAME, true, clock, 1);
      farthest = Math.max(farthest, Math.hypot(motion.x - 400, motion.y - 300));
    }
    run(motion, 5, false);

    expect(farthest).toBeGreaterThan(1);
    expect(farthest).toBeLessThan(12);
    expect(motion.x).toBe(400);
    expect(motion.y).toBe(300);
    expect(motion.needsFrame(motion.nextWakeTime(false) - 1, false)).toBe(
      false,
    );
  });

  it("asks to wake for its first wander move as soon as a glide lands", () => {
    const motion = spawnAt(AgentCursorMotionStyle.Glide, 0, 0);
    motion.activate(400, 300, clock, 1);
    while (motion.isGliding()) {
      clock += FRAME * 1000;
      motion.advance(FRAME, true, clock, 1);
    }

    expect(motion.needsFrame(clock, true)).toBe(false);
    expect(motion.nextWakeTime(true)).toBeGreaterThan(clock);
    expect(motion.nextWakeTime(true)).toBeLessThan(Number.POSITIVE_INFINITY);
  });

  it("rests between wander moves and asks to wake for the next one", () => {
    const motion = spawnAt(AgentCursorMotionStyle.Glide, 400, 300);
    let restingFrames = 0;
    let frames = 0;
    for (let t = 0; t < 10; t += FRAME) {
      clock += FRAME * 1000;
      motion.advance(FRAME, true, clock, 1);
      frames++;
      if (!motion.needsFrame(clock, true)) {
        restingFrames++;
        expect(motion.nextWakeTime(true)).toBeGreaterThan(clock);
      }
    }

    expect(restingFrames / frames).toBeGreaterThan(0.4);
  });
});

function contrastWithWhite(color: string): number {
  let luminance = 0;
  const weights = [0.2126, 0.7152, 0.0722];
  for (let i = 0; i < 3; i++) {
    const channel =
      Number.parseInt(color.slice(1 + i * 2, 3 + i * 2), 16) / 255;
    let linear = channel / 12.92;
    if (channel > 0.04045) {
      linear = ((channel + 0.055) / 1.055) ** 2.4;
    }
    luminance += weights[i] * linear;
  }
  return 1.05 / (luminance + 0.05);
}

describe("getAgentCursorFill", () => {
  it("keeps colors that white text already reads on", () => {
    expect(getAgentCursorFill("#2f6fed")).toBe("#2f6fed");
    expect(getAgentCursorFill("#d96400")).toBe("#d96400");
  });

  it("darkens light custom colors until white text reads on them", () => {
    for (const color of [
      "#ffffff",
      "#ffd76e",
      "#aab9e1",
      "#a1dece",
      "#ffff00",
    ]) {
      const fill = getAgentCursorFill(color);
      expect(fill).not.toBe(color);
      expect(contrastWithWhite(fill)).toBeGreaterThan(3.45);
    }
  });
});
