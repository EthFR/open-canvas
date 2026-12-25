//#region src/math.d.ts
interface Spring {
  x: number;
  y: number;
  velocityX: number;
  velocityY: number;
}
//#endregion
//#region src/agent-cursor.d.ts
declare const AGENT_CURSOR_SVG_PATH = "M4.037 4.688a.495.495 0 0 1 .651-.651l16 6.5a.5.5 0 0 1-.063.947l-6.124 1.58a2 2 0 0 0-1.438 1.435l-1.579 6.126a.5.5 0 0 1-.947.063z";
declare const PEN_CURSOR_SVG_PATH = "M4.42 4.58C8.14 6.48 12.08 7.54 16.03 9.06C19.71 10.69 20.47 14.49 16.98 17.98C13.49 21.47 9.69 20.71 8.06 17.03C6.54 13.08 5.48 9.14 3.58 5.42L10.55 12.39L11.39 11.55ZM13.94 11.91C13.11 11.07 11.75 11.07 10.91 11.91C10.07 12.75 10.07 14.11 10.91 14.94C11.75 15.78 13.11 15.78 13.94 14.94C14.78 14.11 14.78 12.75 13.94 11.91Z";
declare const PEN_CURSOR_LABEL_OFFSET = 22;
declare const AGENT_CURSOR_VIEWBOX = 24;
declare const AGENT_CURSOR_TIP_X = 4;
declare const AGENT_CURSOR_TIP_Y = 5;
/** Fallback when the caller has no agent profile to colour with. */
declare const AGENT_PRESENCE_COLOR = "#607dff";
declare const AGENT_CURSOR_TEXT_COLOR = "#ffffff";
declare const AGENT_CURSOR_OUTLINE_COLOR = "#ffffff";
declare const AGENT_CURSOR_SHADOW_COLOR = "#00000047";
declare const AGENT_CURSOR_FONT_FAMILY = "Inter";
declare const AGENT_CURSOR_NAME_WEIGHT = "600";
declare const AGENT_CURSOR_DETAIL_WEIGHT = "500";
declare function getAgentCursorFill(color: string): string;
declare enum AgentCursorMoveResult {
  None = 0,
  Kept = 1,
  Spawned = 2
}
/** Screen pixels, independent of canvas or page zoom. */
interface AgentCursorGeometry {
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
declare function getAgentCursorGeometry(sizePx: number): AgentCursorGeometry;
declare enum AgentCursorMotionStyle {
  Glide = 0,
  Trace = 1
}
declare class AgentCursorMotion implements Spring {
  readonly style: AgentCursorMotionStyle;
  x: number;
  y: number;
  velocityX: number;
  velocityY: number;
  targetX: number;
  targetY: number;
  appearTime: number | undefined;
  lastActivityTime: number;
  private startX;
  private startY;
  private startVelocityX;
  private startVelocityY;
  private endX;
  private endY;
  private arcX;
  private arcY;
  private elapsed;
  private duration;
  private correctionPending;
  private screenScale;
  private wanderStepAt;
  private wanderGoalX;
  private wanderGoalY;
  private readonly wander;
  private readonly handedness;
  constructor(now: number, style: AgentCursorMotionStyle);
  isFadedOut(now: number): boolean;
  isRetired(now: number, active: boolean): boolean;
  isGliding(): boolean;
  needsFrame(now: number, active: boolean): boolean;
  nextWakeTime(active: boolean): number;
  activate(targetX: number, targetY: number, now: number, screenScale: number): boolean;
  settle(): void;
  opacity(now: number, active: boolean): number;
  advance(deltaSeconds: number, wander: boolean, now: number, screenScale: number): void;
  private planGlide;
  private planSegment;
  private advanceGlide;
  private restWander;
  private advanceWander;
  static pickTarget(bounds: {
    x: number;
    y: number;
    width: number;
    height: number;
  }, screenScale: number): {
    x: number;
    y: number;
  };
}
//#endregion
export { PEN_CURSOR_SVG_PATH as _, AGENT_CURSOR_SHADOW_COLOR as a, AGENT_CURSOR_TIP_X as c, AGENT_PRESENCE_COLOR as d, AgentCursorGeometry as f, PEN_CURSOR_LABEL_OFFSET as g, AgentCursorMoveResult as h, AGENT_CURSOR_OUTLINE_COLOR as i, AGENT_CURSOR_TIP_Y as l, AgentCursorMotionStyle as m, AGENT_CURSOR_FONT_FAMILY as n, AGENT_CURSOR_SVG_PATH as o, AgentCursorMotion as p, AGENT_CURSOR_NAME_WEIGHT as r, AGENT_CURSOR_TEXT_COLOR as s, AGENT_CURSOR_DETAIL_WEIGHT as t, AGENT_CURSOR_VIEWBOX as u, getAgentCursorFill as v, getAgentCursorGeometry as y };
//# sourceMappingURL=agent-cursor-B5HMvz8Q.d.mts.map