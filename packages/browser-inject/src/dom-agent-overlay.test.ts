import { AGENT_PRESENCE_COLOR, getAgentCursorGeometry } from "@ha/shared";
import { describe, expect, it } from "vitest";
import {
  agentNotify,
  buildAgentPresenceCall,
  DOM_AGENT_ATTRIBUTE,
  PAGE_API_SOURCE,
} from "./page-api-source";

describe("page API overlay", () => {
  it("is runnable source", () => {
    expect(() => new Function(PAGE_API_SOURCE)).not.toThrow();
  });

  it("keeps a live install rather than replacing the API", () => {
    expect(PAGE_API_SOURCE).toContain("if (!pencilWindow.__pencil)");
  });

  it("carries the shared cursor state machine into the page", () => {
    expect(PAGE_API_SOURCE).toContain("AgentCursorMotion = class");
    expect(PAGE_API_SOURCE).toContain("getAgentFlashTiming");
  });

  it("tags every overlay root so captures can hide the whole set", () => {
    expect(PAGE_API_SOURCE).toContain(DOM_AGENT_ATTRIBUTE);
    expect(agentNotify("setChromeVisible", false)).toContain(
      "setChromeVisible(false)",
    );
  });

  it("inlines the cursor glyph so the page needs no host helpers", () => {
    expect(PAGE_API_SOURCE).toContain("AGENT_CURSOR_SVG_PATH");
    expect(PAGE_API_SOURCE).toContain(JSON.stringify(AGENT_PRESENCE_COLOR));
  });
});

describe("buildAgentPresenceCall", () => {
  it("omits the cursor when the agent cursor setting is off", () => {
    expect(buildAgentPresenceCall({})).toContain('"cursor":null');
  });

  it("resolves the shared cursor geometry host-side", () => {
    const call = buildAgentPresenceCall({ cursorSizePx: 40 });
    const geometry = getAgentCursorGeometry(40);
    expect(call).toContain(`"geometry":${JSON.stringify(geometry)}`);
    // The page divides these by page zoom; nothing derives them a second time.
    expect(geometry.labelOffsetX).toBeCloseTo(28.33, 2);
  });

  it("guards the call so it is a no-op before the API installs", () => {
    expect(buildAgentPresenceCall({})).toMatch(
      /^window\.__pencil && window\.__pencil\.agent\.applyPresence\(/,
    );
  });

  it("serializes to runnable source", () => {
    expect(
      () =>
        new Function(
          buildAgentPresenceCall({
            selector: '[data-x="1"]',
            cursorSizePx: 24,
          }),
        ),
    ).not.toThrow();
  });
});
