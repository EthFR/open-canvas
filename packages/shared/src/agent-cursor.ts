/**
 * Glyph, geometry, palette and motion for the agent cursor. Hosts add only a
 * draw step: Skia on canvas, DOM nodes in the injected browser overlay.
 */

import {
  clamp,
  easeOutCubic,
  isSpringAtRest,
  minimumJerk,
  minimumJerkDerivative,
  quarticBump,
  quarticBumpDerivative,
  type Spring,
  stepCriticallyDampedSpring,
} from "./math.js";

export const AGENT_CURSOR_SVG_PATH =
  "M4.037 4.688a.495.495 0 0 1 .651-.651l16 6.5a.5.5 0 0 1-.063.947l-6.124 1.58a2 2 0 0 0-1.438 1.435l-1.579 6.126a.5.5 0 0 1-.947.063z";

export const PEN_CURSOR_SVG_PATH =
  "M4.42 4.58C8.14 6.48 12.08 7.54 16.03 9.06C19.71 10.69 20.47 14.49 16.98 17.98C13.49 21.47 9.69 20.71 8.06 17.03C6.54 13.08 5.48 9.14 3.58 5.42L10.55 12.39L11.39 11.55ZM13.94 11.91C13.11 11.07 11.75 11.07 10.91 11.91C10.07 12.75 10.07 14.11 10.91 14.94C11.75 15.78 13.11 15.78 13.94 14.94C14.78 14.11 14.78 12.75 13.94 11.91Z";

export const PEN_CURSOR_LABEL_OFFSET = 22;

export const AGENT_CURSOR_VIEWBOX = 24;

// Tip of the cursor path is near (4, 4.7) in the 24×24 viewBox.
export const AGENT_CURSOR_TIP_X = 4;
export const AGENT_CURSOR_TIP_Y = 5;

/** Fallback when the caller has no agent profile to colour with. */
export const AGENT_PRESENCE_COLOR = "#607dff";

export const AGENT_CURSOR_TEXT_COLOR = "#ffffff";
export const AGENT_CURSOR_OUTLINE_COLOR = "#ffffff";
export const AGENT_CURSOR_SHADOW_COLOR = "#00000047";
export const AGENT_CURSOR_FONT_FAMILY = "Inter";
export const AGENT_CURSOR_NAME_WEIGHT = "600";
export const AGENT_CURSOR_DETAIL_WEIGHT = "500";

const AGENT_CURSOR_FILL_LUMINANCE = 0.25;

export function getAgentCursorFill(color: string): string {
  const r = Number.parseInt(color.slice(1, 3), 16) / 255;
  const g = Number.parseInt(color.slice(3, 5), 16) / 255;
  const b = Number.parseInt(color.slice(5, 7), 16) / 255;
  if (luminance(r, g, b) <= AGENT_CURSOR_FILL_LUMINANCE) {
    return color;
  }

  const max = Math.max(r, g, b);
  const min = Math.min(r, g, b);
  const chroma = max - min;
  let hue = 0;
  if (chroma > 0 && max === r) {
    hue = 60 * (((g - b) / chroma + 6) % 6);
  } else if (chroma > 0 && max === g) {
    hue = 60 * ((b - r) / chroma + 2);
  } else if (chroma > 0) {
    hue = 60 * ((r - g) / chroma + 4);
  }
  const lightness = (max + min) / 2;
  const saturation =
    chroma === 0 ? 0 : chroma / (1 - Math.abs(2 * lightness - 1));

  let low = 0;
  let high = lightness;
  for (let step = 0; step < 16; step++) {
    const mid = (low + high) / 2;
    if (
      luminance(
        hslChannel(0, hue, saturation, mid),
        hslChannel(8, hue, saturation, mid),
        hslChannel(4, hue, saturation, mid),
      ) > AGENT_CURSOR_FILL_LUMINANCE
    ) {
      high = mid;
    } else {
      low = mid;
    }
  }

  return `#${toHexByte(hslChannel(0, hue, saturation, low))}${toHexByte(hslChannel(8, hue, saturation, low))}${toHexByte(hslChannel(4, hue, saturation, low))}`;
}

function hslChannel(
  n: number,
  hue: number,
  saturation: number,
  lightness: number,
): number {
  const k = (n + hue / 30) % 12;
  const a = saturation * Math.min(lightness, 1 - lightness);
  return lightness - a * Math.max(-1, Math.min(k - 3, 9 - k, 1));
}

function luminance(r: number, g: number, b: number): number {
  return 0.2126 * linear(r) + 0.7152 * linear(g) + 0.0722 * linear(b);
}

function linear(channel: number): number {
  if (channel <= 0.04045) {
    return channel / 12.92;
  }
  return ((channel + 0.055) / 1.055) ** 2.4;
}

function toHexByte(channel: number): string {
  return Math.round(clamp(0, channel, 1) * 255)
    .toString(16)
    .padStart(2, "0");
}

export enum AgentCursorMoveResult {
  None,
  Kept,
  Spawned,
}

/** Screen pixels, independent of canvas or page zoom. */
export interface AgentCursorGeometry {
  size: number;
  tipOffsetX: number;
  tipOffsetY: number;
  outlineWidth: number;
  shadowOffset: number;
  shadowBlur: number;
  labelOffsetX: number;
  labelOffsetY: number;
  labelPadding: [number, number, number, number];
  labelGap: number;
  fontSize: number;
}

export function getAgentCursorGeometry(sizePx: number): AgentCursorGeometry {
  const scale = sizePx / AGENT_CURSOR_VIEWBOX;
  return {
    size: sizePx,
    tipOffsetX: AGENT_CURSOR_TIP_X * scale,
    tipOffsetY: AGENT_CURSOR_TIP_Y * scale,
    outlineWidth: 1.5 * scale,
    shadowOffset: 1 * scale,
    shadowBlur: 3 * scale,
    labelOffsetX: 17 * scale,
    labelOffsetY: 19.5 * scale,
    labelPadding: [2.875 * scale, 8 * scale, 4.125 * scale, 8 * scale],
    labelGap: 4 * scale,
    fontSize: 11 * scale,
  };
}

const FADE_IN_DURATION = 200;
const FADE_DELAY = 5000;
const FADE_DURATION = 1500;
const FADE_TOTAL = FADE_DELAY + FADE_DURATION;
/** Guards against a stalled tab resolving into one enormous motion step. */
const MAX_STEP_SECONDS = 0.1;

const GLIDE_BASE_SECONDS = 0.24;
const GLIDE_SECONDS_PER_BIT = 0.08;
const GLIDE_MAX_SECONDS = 0.85;
const GLIDE_JITTER = 0.15;
const GLIDE_ARC = 0.07;
const GLIDE_AIM_SHORT = 0.06;
const GLIDE_AIM_ACROSS = 0.025;
const GLIDE_AIM_MAX_ERROR_PX = 28;
const FITTS_TARGET_PX = 24;

const CORRECTION_MIN_DISTANCE_PX = 60;
const CORRECTION_START = 0.78;
const CORRECTION_BASE_SECONDS = 0.13;
const CORRECTION_SECONDS_PER_BIT = 0.05;

const WANDER_DELAY_MS = 800;
const WANDER_STEP_MS = 2500;
const WANDER_STEP_PX = 7;
const WANDER_RADIUS_PX = 10;
const WANDER_STIFFNESS = 5;
const WANDER_REST_PX = 0.25;

const TRACE_STIFFNESS = 30;

const REST_PX = 0.05;
const REST_SPEED_PX = 0.5;

const TARGET_SMALL_PX = 120;
const TARGET_SMALL_SPREAD = 0.15;
const TARGET_LARGE_INSET_PX = 28;
const TARGET_LARGE_SPREAD_PX = 6;

export enum AgentCursorMotionStyle {
  Glide,
  Trace,
}

export class AgentCursorMotion implements Spring {
  x = 0;
  y = 0;
  velocityX = 0;
  velocityY = 0;
  targetX = 0;
  targetY = 0;
  appearTime: number | undefined;
  lastActivityTime: number;

  private startX = 0;
  private startY = 0;
  private startVelocityX = 0;
  private startVelocityY = 0;
  private endX = 0;
  private endY = 0;
  private arcX = 0;
  private arcY = 0;
  private elapsed = 0;
  private duration = 0;
  private correctionPending = false;
  private screenScale = 1;
  private wanderStepAt = 0;
  private wanderGoalX = 0;
  private wanderGoalY = 0;
  private readonly wander: Spring = { x: 0, y: 0, velocityX: 0, velocityY: 0 };
  private readonly handedness = Math.random() < 0.5 ? -1 : 1;

  constructor(
    now: number,
    readonly style: AgentCursorMotionStyle,
  ) {
    this.lastActivityTime = now;
  }

  isFadedOut(now: number): boolean {
    return this.appearTime == null || now - this.lastActivityTime > FADE_TOTAL;
  }

  isRetired(now: number, active: boolean): boolean {
    // Retire on the idle window, not on zero opacity: a frame timestamp can
    // predate appearTime, which would drop a cursor that just spawned.
    return (
      !active &&
      this.appearTime != null &&
      now - this.lastActivityTime > FADE_TOTAL
    );
  }

  isGliding(): boolean {
    return this.elapsed < this.duration;
  }

  needsFrame(now: number, active: boolean): boolean {
    let moving = false;
    switch (this.style) {
      case AgentCursorMotionStyle.Glide: {
        const spring = this.wander;
        moving =
          this.isGliding() ||
          spring.x !== this.wanderGoalX ||
          spring.y !== this.wanderGoalY ||
          spring.velocityX !== 0 ||
          spring.velocityY !== 0;
        break;
      }

      case AgentCursorMotionStyle.Trace: {
        moving = !isSpringAtRest(
          this,
          this.targetX,
          this.targetY,
          REST_PX / this.screenScale,
          REST_SPEED_PX / this.screenScale,
        );
        break;
      }
    }

    const sinceActivity = now - this.lastActivityTime;
    const fading =
      !active && sinceActivity > FADE_DELAY && sinceActivity < FADE_TOTAL;
    const appearing =
      this.appearTime != null && now - this.appearTime < FADE_IN_DURATION;

    return moving || fading || appearing;
  }

  nextWakeTime(active: boolean): number {
    if (!active) {
      return this.lastActivityTime + FADE_DELAY;
    }
    if (this.wanderStepAt !== 0) {
      return this.wanderStepAt;
    }
    return Number.POSITIVE_INFINITY;
  }

  activate(
    targetX: number,
    targetY: number,
    now: number,
    screenScale: number,
  ): boolean {
    const wasFadedOut = this.isFadedOut(now);
    this.targetX = targetX;
    this.targetY = targetY;
    this.lastActivityTime = now;
    this.screenScale = screenScale > 0 ? screenScale : 1;

    if (wasFadedOut) {
      this.appearTime = now;
      this.settle();
    } else {
      switch (this.style) {
        case AgentCursorMotionStyle.Glide: {
          this.planGlide();
          break;
        }

        case AgentCursorMotionStyle.Trace: {
          break;
        }
      }
    }

    return wasFadedOut;
  }

  settle(): void {
    this.x = this.targetX;
    this.y = this.targetY;
    this.velocityX = 0;
    this.velocityY = 0;
    this.elapsed = 0;
    this.duration = 0;
    this.correctionPending = false;
    this.restWander();
  }

  opacity(now: number, active: boolean): number {
    const sinceAppear = now - (this.appearTime ?? now);
    const sinceActivity = active ? 0 : now - this.lastActivityTime;

    if (sinceAppear < FADE_IN_DURATION) {
      return easeOutCubic(clamp(0, sinceAppear / FADE_IN_DURATION, 1));
    }
    if (sinceActivity > FADE_DELAY) {
      return (
        1 -
        easeOutCubic(clamp(0, (sinceActivity - FADE_DELAY) / FADE_DURATION, 1))
      );
    }
    return 1;
  }

  advance(
    deltaSeconds: number,
    wander: boolean,
    now: number,
    screenScale: number,
  ): void {
    const dt = Math.min(MAX_STEP_SECONDS, Math.max(0, deltaSeconds));
    this.screenScale = screenScale > 0 ? screenScale : 1;

    switch (this.style) {
      case AgentCursorMotionStyle.Glide: {
        if (this.isGliding()) {
          this.advanceGlide(dt);
          if (!this.isGliding()) {
            this.advanceWander(0, wander, now);
          }
        } else {
          this.advanceWander(dt, wander, now);
        }
        break;
      }

      case AgentCursorMotionStyle.Trace: {
        stepCriticallyDampedSpring(
          this,
          this.targetX,
          this.targetY,
          TRACE_STIFFNESS,
          dt,
        );
        if (
          isSpringAtRest(
            this,
            this.targetX,
            this.targetY,
            REST_PX / this.screenScale,
            REST_SPEED_PX / this.screenScale,
          )
        ) {
          this.settle();
        }
        break;
      }
    }
  }

  private planGlide(): void {
    const dx = this.targetX - this.x;
    const dy = this.targetY - this.y;
    const screenDistance = Math.hypot(dx, dy) * this.screenScale;

    let endX = this.targetX;
    let endY = this.targetY;
    this.correctionPending = false;

    if (screenDistance > CORRECTION_MIN_DISTANCE_PX) {
      const along = -GLIDE_AIM_SHORT * Math.random();
      const across = GLIDE_AIM_ACROSS * (2 * Math.random() - 1);
      const maxError = GLIDE_AIM_MAX_ERROR_PX / this.screenScale;
      endX += clamp(-maxError, dx * along - dy * across, maxError);
      endY += clamp(-maxError, dy * along + dx * across, maxError);
      this.correctionPending = true;
    }

    this.planSegment(
      endX,
      endY,
      GLIDE_BASE_SECONDS,
      GLIDE_SECONDS_PER_BIT,
      1 + GLIDE_JITTER * (2 * Math.random() - 1),
      GLIDE_ARC * Math.random(),
    );
  }

  private planSegment(
    endX: number,
    endY: number,
    baseSeconds: number,
    secondsPerBit: number,
    durationScale: number,
    arcRatio: number,
  ): void {
    const dx = endX - this.x;
    const dy = endY - this.y;

    const bits = Math.log2(
      1 + (Math.hypot(dx, dy) * this.screenScale) / FITTS_TARGET_PX,
    );
    this.duration =
      Math.min(GLIDE_MAX_SECONDS, baseSeconds + secondsPerBit * bits) *
      durationScale;
    this.elapsed = 0;
    this.restWander();

    this.startX = this.x;
    this.startY = this.y;
    this.startVelocityX = this.velocityX;
    this.startVelocityY = this.velocityY;
    this.endX = endX;
    this.endY = endY;

    const bend = this.handedness * arcRatio;
    this.arcX = -dy * bend;
    this.arcY = dx * bend;
  }

  private advanceGlide(dt: number): void {
    if (
      this.correctionPending &&
      this.elapsed + dt >= this.duration * CORRECTION_START
    ) {
      this.correctionPending = false;
      this.planSegment(
        this.targetX,
        this.targetY,
        CORRECTION_BASE_SECONDS,
        CORRECTION_SECONDS_PER_BIT,
        1,
        0,
      );
    }

    this.elapsed += dt;
    if (this.elapsed >= this.duration) {
      this.settle();
      return;
    }

    const T = this.duration;
    const t = this.elapsed / T;
    const arc = quarticBump(t);
    const arcRate = quarticBumpDerivative(t);

    this.x =
      minimumJerk(this.startX, this.startVelocityX * T, this.endX, t) +
      arc * this.arcX;
    this.y =
      minimumJerk(this.startY, this.startVelocityY * T, this.endY, t) +
      arc * this.arcY;

    this.velocityX =
      (minimumJerkDerivative(
        this.startX,
        this.startVelocityX * T,
        this.endX,
        t,
      ) +
        arcRate * this.arcX) /
      T;
    this.velocityY =
      (minimumJerkDerivative(
        this.startY,
        this.startVelocityY * T,
        this.endY,
        t,
      ) +
        arcRate * this.arcY) /
      T;
  }

  private restWander(): void {
    this.wanderStepAt = 0;
    this.wanderGoalX = 0;
    this.wanderGoalY = 0;
    this.wander.x = 0;
    this.wander.y = 0;
    this.wander.velocityX = 0;
    this.wander.velocityY = 0;
  }

  private advanceWander(dt: number, wander: boolean, now: number): void {
    if (!wander) {
      this.wanderStepAt = 0;
      this.wanderGoalX = 0;
      this.wanderGoalY = 0;
    } else if (this.wanderStepAt === 0) {
      this.wanderStepAt = now + WANDER_DELAY_MS;
    } else if (now >= this.wanderStepAt) {
      this.wanderStepAt = now + WANDER_STEP_MS * (0.6 + 0.8 * Math.random());

      const angle = Math.random() * Math.PI * 2;
      const step = WANDER_STEP_PX * Math.random();
      let goalX = this.wanderGoalX + Math.cos(angle) * step;
      let goalY = this.wanderGoalY + Math.sin(angle) * step;

      const reach = Math.hypot(goalX, goalY);
      if (reach > WANDER_RADIUS_PX) {
        goalX *= WANDER_RADIUS_PX / reach;
        goalY *= WANDER_RADIUS_PX / reach;
      }

      this.wanderGoalX = goalX;
      this.wanderGoalY = goalY;
    }

    const spring = this.wander;
    stepCriticallyDampedSpring(
      spring,
      this.wanderGoalX,
      this.wanderGoalY,
      WANDER_STIFFNESS,
      dt,
    );
    if (
      isSpringAtRest(
        spring,
        this.wanderGoalX,
        this.wanderGoalY,
        WANDER_REST_PX,
        REST_SPEED_PX,
      )
    ) {
      spring.x = this.wanderGoalX;
      spring.y = this.wanderGoalY;
      spring.velocityX = 0;
      spring.velocityY = 0;
    }

    this.x = this.targetX + spring.x / this.screenScale;
    this.y = this.targetY + spring.y / this.screenScale;
    this.velocityX = spring.velocityX / this.screenScale;
    this.velocityY = spring.velocityY / this.screenScale;
  }

  static pickTarget(
    bounds: { x: number; y: number; width: number; height: number },
    screenScale: number,
  ): { x: number; y: number } {
    if (
      bounds.width * screenScale < TARGET_SMALL_PX &&
      bounds.height * screenScale < TARGET_SMALL_PX
    ) {
      return {
        x:
          bounds.x +
          bounds.width * (0.5 + TARGET_SMALL_SPREAD * (2 * Math.random() - 1)),
        y:
          bounds.y +
          bounds.height * (0.5 + TARGET_SMALL_SPREAD * (2 * Math.random() - 1)),
      };
    }

    const inset = TARGET_LARGE_INSET_PX / screenScale;
    const spread = TARGET_LARGE_SPREAD_PX / screenScale;
    const x =
      bounds.x +
      Math.min(inset, bounds.width * 0.5) +
      spread * (2 * Math.random() - 1);
    const y =
      bounds.y +
      Math.min(inset, bounds.height * 0.5) +
      spread * (2 * Math.random() - 1);
    return {
      x: clamp(bounds.x, x, bounds.x + bounds.width),
      y: clamp(bounds.y, y, bounds.y + bounds.height),
    };
  }
}
