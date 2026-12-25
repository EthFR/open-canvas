import {
  AGENT_CURSOR_DETAIL_WEIGHT,
  AGENT_CURSOR_FONT_FAMILY,
  AGENT_CURSOR_NAME_WEIGHT,
  AGENT_CURSOR_OUTLINE_COLOR,
  AGENT_CURSOR_SHADOW_COLOR,
  AGENT_CURSOR_SVG_PATH,
  AGENT_CURSOR_TEXT_COLOR,
  AGENT_CURSOR_VIEWBOX,
  AGENT_PRESENCE_COLOR,
  type AgentCursorGeometry,
  AgentCursorMotion,
  AgentCursorMotionStyle,
  AgentCursorMoveResult,
  getAgentCursorFill,
} from "@ha/shared/agent-cursor";
import { getAgentFlashTiming } from "@ha/shared/agent-flash";

/** Marks every overlay root so captures can hide the whole set at once. */
export const DOM_AGENT_ATTRIBUTE = "data-pencil-agent";

export interface DomAgentFlashOptions {
  /** Element to ring. The viewport is ringed when absent or unmatched. */
  selector?: string;
  color?: string;
  longHold?: boolean;
}

export interface DomAgentCursorOptions {
  selector?: string;
  color?: string;
  label?: string;
  detail?: string;
  /** Resolved host-side; absent when the agentCursorSize setting is "hidden". */
  geometry?: AgentCursorGeometry;
}

export interface DomAgentPresencePayload {
  zoom: number;
  cursor: DomAgentCursorOptions | null;
  flash: DomAgentFlashOptions;
}

interface Rect {
  x: number;
  y: number;
  width: number;
  height: number;
}

function resolve(selector: string | undefined): Element | undefined {
  if (!selector) {
    return undefined;
  }
  try {
    return document.querySelector(selector) ?? undefined;
  } catch {
    return undefined;
  }
}

// Page-wide reads ring the viewport: a <body> box on a long page puts both
// horizontal edges off screen.
function viewportRect(): Rect {
  return {
    x: 0,
    y: 0,
    width: window.innerWidth,
    height: window.innerHeight,
  };
}

function measure(element: Element | undefined): Rect {
  if (element?.isConnected) {
    const box = element.getBoundingClientRect();
    if (box.width >= 1 && box.height >= 1) {
      return {
        x: box.left,
        y: box.top,
        width: box.width,
        height: box.height,
      };
    }
  }
  return viewportRect();
}

function host(): Element {
  return document.body || document.documentElement;
}

interface Ring {
  root: HTMLDivElement;
  animation: Animation;
  frame: number;
}

interface Cursor {
  root: HTMLDivElement;
  key: string;
  motion: AgentCursorMotion;
  lastFrame: number;
  frame: number;
  wakeTimer: ReturnType<typeof setTimeout> | undefined;
  pendingFlash: DomAgentFlashOptions | undefined;
}

export class AgentOverlay {
  private pageZoom = 1;
  private chromeVisible = true;
  private ring: Ring | undefined;
  private cursor: Cursor | undefined;

  constructor() {
    // Sweep chrome a previous document state may have orphaned.
    document.querySelectorAll(`[${DOM_AGENT_ATTRIBUTE}]`).forEach((el) => {
      el.remove();
    });
  }

  private chrome(screenPx: number): number {
    return screenPx / (this.pageZoom > 0 ? this.pageZoom : 1);
  }

  private createRoot(zIndex: number): HTMLDivElement {
    const root = document.createElement("div");
    root.setAttribute(DOM_AGENT_ATTRIBUTE, "");
    root.setAttribute("aria-hidden", "true");
    root.style.cssText = `position:fixed;left:0;top:0;pointer-events:none;box-sizing:border-box;z-index:${zIndex};`;
    if (!this.chromeVisible) {
      root.style.display = "none";
    }
    return root;
  }

  private removeRing(): void {
    if (!this.ring) {
      return;
    }
    const current = this.ring;
    this.ring = undefined;
    cancelAnimationFrame(current.frame);
    current.animation.onfinish = null;
    current.animation.oncancel = null;
    current.animation.cancel();
    current.root.remove();
  }

  flash(options: DomAgentFlashOptions): void {
    this.removeRing();

    const element = resolve(options.selector);
    const start = measure(element);
    if (start.width < 1 || start.height < 1) {
      return;
    }

    const color = options.color || AGENT_PRESENCE_COLOR;
    const timing = getAgentFlashTiming({
      longHold: options.longHold,
      heightPx: start.height,
    });

    const root = this.createRoot(2147483647);
    root.style.width = `${start.width}px`;
    root.style.height = `${start.height}px`;

    const box = document.createElement("div");
    // Border (not outline): outline sits outside the box and reads as padding.
    box.style.cssText =
      "position:absolute;top:0;right:0;bottom:0;left:0;box-sizing:border-box;overflow:hidden;opacity:0;";
    box.style.border = `${this.chrome(2)}px solid ${color}`;

    const band = document.createElement("div");
    band.style.cssText =
      "position:absolute;left:0;right:0;top:0;height:100%;transform:translateY(-100%);";
    band.style.background = `linear-gradient(to bottom, transparent, ${color})`;
    band.style.opacity = "0.4";

    box.appendChild(band);
    root.appendChild(box);
    host().appendChild(root);

    const animation = box.animate(
      [
        {
          opacity: 0,
          easing: "cubic-bezier(0.34, 1.65, 0.64, 1)",
        },
        {
          opacity: 1,
          offset: timing.attackMs / timing.totalMs,
        },
        {
          opacity: 1,
          offset: (timing.attackMs + timing.holdMs) / timing.totalMs,
          easing: "cubic-bezier(0.215, 0.61, 0.355, 1)",
        },
        { opacity: 0 },
      ],
      { duration: timing.totalMs, fill: "none" },
    );

    // One sweep, not the canvas's repeat: a looping band over live content
    // reads as a glitch.
    band.animate(
      [{ transform: "translateY(-100%)" }, { transform: "translateY(100%)" }],
      {
        duration: timing.scanMs,
        delay: timing.scanDelayMs,
        easing: "linear",
        fill: "none",
      },
    );

    const track = () => {
      if (!this.ring || !root.isConnected) {
        return;
      }
      if (element && !element.isConnected) {
        this.removeRing();
        return;
      }
      const rect = measure(element);
      root.style.transform = `translate3d(${rect.x}px, ${rect.y}px, 0)`;
      root.style.width = `${rect.width}px`;
      root.style.height = `${rect.height}px`;
      this.ring.frame = requestAnimationFrame(track);
    };

    this.ring = { root, animation, frame: 0 };
    root.style.transform = `translate3d(${start.x}px, ${start.y}px, 0)`;
    this.ring.frame = requestAnimationFrame(track);

    animation.onfinish = () => this.removeRing();
    animation.oncancel = () => this.removeRing();
  }

  private removeCursor(): void {
    if (!this.cursor) {
      return;
    }
    const pending = this.cursor.pendingFlash;
    cancelAnimationFrame(this.cursor.frame);
    clearTimeout(this.cursor.wakeTimer);
    this.cursor.root.remove();
    this.cursor = undefined;
    if (pending != null) {
      this.flash(pending);
    }
  }

  private buildCursorView(
    options: DomAgentCursorOptions,
    geometry: AgentCursorGeometry,
  ): HTMLDivElement {
    const fill = getAgentCursorFill(options.color || AGENT_PRESENCE_COLOR);

    const root = this.createRoot(2147483646);
    root.style.opacity = "0";

    const wrap = document.createElement("div");
    wrap.style.cssText = "position:absolute;";
    wrap.style.left = `${-this.chrome(geometry.tipOffsetX)}px`;
    wrap.style.top = `${-this.chrome(geometry.tipOffsetY)}px`;

    const svgNS = "http://www.w3.org/2000/svg";
    const svg = document.createElementNS(svgNS, "svg");
    svg.setAttribute(
      "viewBox",
      `0 0 ${AGENT_CURSOR_VIEWBOX} ${AGENT_CURSOR_VIEWBOX}`,
    );
    svg.style.cssText = "position:absolute;left:0;top:0;overflow:visible;";
    svg.style.width = `${this.chrome(geometry.size)}px`;
    svg.style.height = `${this.chrome(geometry.size)}px`;
    svg.style.filter = `drop-shadow(0 ${this.chrome(geometry.shadowOffset)}px ${this.chrome(geometry.shadowBlur)}px ${AGENT_CURSOR_SHADOW_COLOR})`;

    const path = document.createElementNS(svgNS, "path");
    path.setAttribute("d", AGENT_CURSOR_SVG_PATH);
    path.setAttribute("fill", fill);
    path.setAttribute("stroke", AGENT_CURSOR_OUTLINE_COLOR);
    // SVG strokes are centered, so half hides behind the fill: double the
    // width, in viewBox units, to match the canvas outline.
    path.setAttribute(
      "stroke-width",
      `${(2 * geometry.outlineWidth * AGENT_CURSOR_VIEWBOX) / geometry.size}`,
    );
    path.setAttribute("stroke-linejoin", "round");
    path.setAttribute("paint-order", "stroke");
    svg.appendChild(path);

    if (options.label) {
      const [top, right, bottom, left] = geometry.labelPadding;

      const chip = document.createElement("div");
      chip.style.cssText =
        "position:absolute;display:flex;align-items:center;white-space:nowrap;line-height:normal;border-radius:999px;";
      chip.style.left = `${this.chrome(geometry.labelOffsetX)}px`;
      chip.style.top = `${this.chrome(geometry.labelOffsetY)}px`;
      chip.style.gap = `${this.chrome(geometry.labelGap)}px`;
      chip.style.padding = `${this.chrome(top)}px ${this.chrome(right)}px ${this.chrome(bottom)}px ${this.chrome(left)}px`;
      chip.style.background = fill;
      chip.style.boxShadow = `0 ${this.chrome(geometry.shadowOffset)}px ${this.chrome(geometry.shadowBlur)}px ${AGENT_CURSOR_SHADOW_COLOR}`;
      chip.style.fontFamily = `${AGENT_CURSOR_FONT_FAMILY},-apple-system,BlinkMacSystemFont,system-ui,sans-serif`;
      chip.style.fontSize = `${this.chrome(geometry.fontSize)}px`;

      const name = document.createElement("span");
      name.style.color = AGENT_CURSOR_TEXT_COLOR;
      name.style.fontWeight = AGENT_CURSOR_NAME_WEIGHT;
      name.textContent = options.label;
      chip.appendChild(name);

      if (options.detail) {
        const detail = document.createElement("span");
        detail.style.color = AGENT_CURSOR_TEXT_COLOR;
        detail.style.fontWeight = AGENT_CURSOR_DETAIL_WEIGHT;
        detail.textContent = options.detail;
        chip.appendChild(detail);
      }

      wrap.appendChild(chip);
    }

    wrap.appendChild(svg);

    root.appendChild(wrap);
    return root;
  }

  private readonly tickCursor = (now: number): void => {
    if (!this.cursor) {
      return;
    }
    this.cursor.frame = 0;
    // The page cannot know an agent is running, so it never holds the cursor
    // awake the way the canvas does while a conversation streams.
    if (this.cursor.motion.isRetired(now, false)) {
      this.removeCursor();
      return;
    }

    this.cursor.motion.advance(
      (now - this.cursor.lastFrame) / 1000,
      false,
      now,
      this.pageZoom,
    );
    this.cursor.lastFrame = now;

    const pending = this.cursor.pendingFlash;
    if (pending != null && !this.cursor.motion.isGliding()) {
      this.cursor.pendingFlash = undefined;
      this.flash(pending);
    }

    const x = this.cursor.motion.x;
    const y = this.cursor.motion.y;

    this.cursor.root.style.transform = `translate3d(${x}px, ${y}px, 0)`;
    this.cursor.root.style.opacity = `${this.cursor.motion.opacity(now, false)}`;

    if (this.cursor.motion.needsFrame(now, false)) {
      this.cursor.frame = requestAnimationFrame(this.tickCursor);
    } else {
      const delay = Math.max(0, this.cursor.motion.nextWakeTime(false) - now);
      this.cursor.wakeTimer = setTimeout(this.onCursorWake, delay);
    }
  };

  private readonly onCursorWake = (): void => {
    if (!this.cursor) {
      return;
    }
    this.cursor.wakeTimer = undefined;
    this.wakeCursor();
  };

  private wakeCursor(): void {
    if (!this.cursor || this.cursor.frame !== 0) {
      return;
    }
    clearTimeout(this.cursor.wakeTimer);
    this.cursor.wakeTimer = undefined;
    this.cursor.lastFrame = performance.now();
    this.cursor.frame = requestAnimationFrame(this.tickCursor);
  }

  moveCursor(options?: DomAgentCursorOptions): AgentCursorMoveResult {
    const geometry = options?.geometry;
    if (!geometry) {
      this.removeCursor();
      return AgentCursorMoveResult.None;
    }

    const rect = measure(resolve(options.selector));
    if (rect.width < 1 || rect.height < 1) {
      return AgentCursorMoveResult.None;
    }

    const target = AgentCursorMotion.pickTarget(rect, this.pageZoom);
    const key = `${options.label ?? ""}|${options.detail ?? ""}|${options.color ?? ""}|${geometry.size}`;
    const now = performance.now();

    if (this.cursor && this.cursor.key !== key) {
      this.removeCursor();
    }

    if (!this.cursor) {
      this.cursor = {
        root: this.buildCursorView(options, geometry),
        key,
        motion: new AgentCursorMotion(now, AgentCursorMotionStyle.Glide),
        lastFrame: now,
        frame: 0,
        wakeTimer: undefined,
        pendingFlash: undefined,
      };
      host().appendChild(this.cursor.root);
      this.cursor.motion.activate(target.x, target.y, now, this.pageZoom);
      this.cursor.frame = requestAnimationFrame(this.tickCursor);
      return AgentCursorMoveResult.Spawned;
    }

    const spawned = this.cursor.motion.activate(
      target.x,
      target.y,
      now,
      this.pageZoom,
    );
    this.wakeCursor();
    if (spawned) {
      return AgentCursorMoveResult.Spawned;
    }
    return AgentCursorMoveResult.Kept;
  }

  setPageZoom(factor: number): void {
    this.pageZoom = typeof factor === "number" && factor > 0 ? factor : 1;
  }

  // One round trip, so a capture cannot start between the cursor and the ring.
  applyPresence(payload: DomAgentPresencePayload): void {
    this.setPageZoom(payload.zoom);
    const moved = this.moveCursor(payload.cursor ?? undefined);
    if (moved === AgentCursorMoveResult.Kept && this.cursor != null) {
      const replaced = this.cursor.pendingFlash;
      this.cursor.pendingFlash = payload.flash;
      if (replaced != null) {
        this.flash(replaced);
      }
    } else {
      this.flash(payload.flash);
    }
  }

  setChromeVisible(visible: boolean): void {
    this.chromeVisible = visible;
    // A ring is transient, so drop it rather than restoring it afterwards.
    if (!visible) {
      this.removeRing();
    }
    if (this.cursor) {
      this.cursor.root.style.display = visible ? "" : "none";
    }
  }
}
