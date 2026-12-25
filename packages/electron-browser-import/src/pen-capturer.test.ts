import * as browserInject from "@ha/browser-inject";
import type {
  BrowserViewPick,
  BrowserViewPickedElement,
  DomSnapshot,
} from "@ha/shared";
import type { WebContents } from "electron";
import { describe, expect, it, vi } from "vitest";
import { PenCapturer } from "./pen-capturer";

const picked: BrowserViewPickedElement = {
  tag: "div",
  selector: "[data-pencil-pick]",
} as BrowserViewPickedElement;
const pick: BrowserViewPick = {
  element: picked,
  path: [{ label: "body" }, { label: "h1" }],
  pathIndex: 1,
};

const snapshot: DomSnapshot = {
  url: "https://example.com/",
  viewport: { w: 100, h: 100 },
  dpr: 1,
  root: {
    tag: "body",
    rect: { x: 0, y: 0, w: 100, h: 100 },
    style: {},
    children: [],
  },
};

interface FakePage {
  wc: WebContents;
  scripts: string[];
  /** Settles the parked `waitForPickerEvent` call with an event. */
  emitPickerEvent(event: browserInject.DomPickerEvent): void;
  /** Settles the parked `enable` call. */
  finishPick(value: BrowserViewPick | null): void;
}

function fakePage(): FakePage {
  const scripts: string[] = [];
  let pendingEvent: ((event: browserInject.DomPickerEvent) => void) | undefined;
  let pendingPick: ((value: BrowserViewPick | null) => void) | undefined;
  const wc = {
    id: 1,
    session: { fetch: vi.fn(async () => new Response(null, { status: 404 })) },
    debugger: {
      on: vi.fn(),
      off: vi.fn(),
      attach: vi.fn(),
      detach: vi.fn(),
      isAttached: () => false,
      sendCommand: vi.fn(async () => ({})),
    },
    isDestroyed: () => false,
    focus: vi.fn(),
    getZoomFactor: () => 1,
    capturePage: vi.fn(async () => undefined),
    mainFrame: {
      executeJavaScript: async (code: string) => {
        scripts.push(code);
        if (code === "!!window.__pencil") {
          return true;
        }
        if (code === browserInject.buildSelectBySelectorCall("h1")) {
          return pick;
        }
        if (code === browserInject.pickerCall("enable")) {
          return new Promise((resolve) => {
            pendingPick = resolve;
          });
        }
        if (code === browserInject.pageApiQuery("waitForPickerEvent")) {
          return new Promise((resolve) => {
            pendingEvent = resolve;
          });
        }
        if (code === browserInject.pageApiCall("crawl")) {
          return structuredClone(snapshot);
        }
        return undefined;
      },
    },
  } as unknown as WebContents;
  return {
    wc,
    scripts,
    emitPickerEvent: (event) => {
      const resolve = pendingEvent;
      pendingEvent = undefined;
      resolve?.(event);
    },
    finishPick: (value) => {
      const resolve = pendingPick;
      pendingPick = undefined;
      resolve?.(value);
    },
  };
}

const tick = () => new Promise((resolve) => setTimeout(resolve, 0));

describe("PenCapturer", () => {
  it("reports picker state and actions while the selection is live", async () => {
    const page = fakePage();
    const capturer = new PenCapturer(page.wc);
    const states: unknown[] = [];
    const actions: string[] = [];
    capturer.on("picker", (state) => states.push(state));
    capturer.on("action", (action) => actions.push(action));

    capturer.startPicking();
    expect(capturer.picker).toEqual({ pick: undefined });
    await tick();
    page.finishPick(pick);
    await tick();
    expect(capturer.picker).toEqual({ pick });

    page.emitPickerEvent({ type: "import" });
    await tick();
    page.emitPickerEvent({ type: "screenshot" });
    await tick();
    expect(actions).toEqual(["import", "screenshot"]);

    const reselected = { ...pick, element: { ...picked, tag: "section" } };
    page.emitPickerEvent({ type: "update", value: reselected });
    await tick();
    expect(capturer.picker?.pick).toBe(reselected);

    await capturer.endPicking();
    expect(capturer.picker).toBeUndefined();
    expect(page.scripts).toContain(browserInject.pickerNotify("cancel"));
    expect(states.at(-1)).toBeUndefined();
  });

  it("keeps watching page events after a selector pick", async () => {
    const page = fakePage();
    const capturer = new PenCapturer(page.wc);
    const actions: string[] = [];
    capturer.on("action", (action) => actions.push(action));

    await expect(capturer.select("h1")).resolves.toBe(pick);
    expect(capturer.picker).toEqual({ pick });
    await tick();

    const retargeted = { ...pick, element: { ...picked, tag: "main" } };
    page.emitPickerEvent({ type: "update", value: retargeted });
    await tick();
    expect(capturer.picker?.pick).toBe(retargeted);

    page.emitPickerEvent({ type: "import" });
    await tick();
    expect(actions).toEqual(["import"]);

    await capturer.hover("main > h1");
    await capturer.hover(undefined);
    expect(page.scripts).toContain(
      browserInject.buildHoverBySelectorCall("main > h1"),
    );
    expect(page.scripts).toContain(
      browserInject.buildHoverBySelectorCall(null),
    );

    page.emitPickerEvent({ type: "update", value: null });
    await tick();
    expect(capturer.picker).toBeUndefined();
  });

  it("ends the session when the page clears the selection", async () => {
    const page = fakePage();
    const capturer = new PenCapturer(page.wc);
    capturer.startPicking();
    await tick();
    page.finishPick(pick);
    await tick();
    page.emitPickerEvent({ type: "update", value: null });
    await tick();
    expect(capturer.picker).toBeUndefined();
  });

  it("captures a serializable payload and rejects overlapping captures", async () => {
    const page = fakePage();
    const capturer = new PenCapturer(page.wc);
    const progress: number[] = [];
    const first = capturer.capture({
      onProgress: (value) => progress.push(value),
    });
    await expect(capturer.capture()).rejects.toThrow(
      "A capture is already running.",
    );
    const capture = await first;
    expect(capture.snapshot.url).toBe(snapshot.url);
    expect(capture.assets).toEqual({ fonts: [], images: [] });
    expect(JSON.parse(capture.serialize())).toMatchObject({
      version: 1,
      snapshot: { url: snapshot.url },
    });
    expect(progress.at(-1)).toBe(1);
    expect(page.wc.debugger.attach).not.toHaveBeenCalled();
  });
});
