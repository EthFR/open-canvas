import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { preScrollPage } from "./page-pre-scroll";

function createStyle() {
  const properties = new Map<string, { value: string; priority: string }>();
  return {
    getPropertyValue: (property: string) =>
      properties.get(property)?.value ?? "",
    getPropertyPriority: (property: string) =>
      properties.get(property)?.priority ?? "",
    setProperty: (property: string, value: string, priority = "") => {
      properties.set(property, { value, priority });
    },
    removeProperty: (property: string) => properties.delete(property),
  };
}

function createPage(height = 2600) {
  const root = { scrollHeight: height, style: createStyle() };
  const body = { style: createStyle() };
  const page = {
    innerHeight: 1000,
    scrollX: 24,
    scrollY: 350,
    scrollTo: vi.fn(({ left, top }: ScrollToOptions) => {
      page.scrollX = left ?? page.scrollX;
      page.scrollY = Math.min(top ?? page.scrollY, root.scrollHeight - 1000);
    }),
  };
  const doc = {
    scrollingElement: root,
    documentElement: root,
    body,
    images: [] as { complete: boolean; currentSrc: string; src: string }[],
    fonts: { status: "loaded" },
    getAnimations: vi.fn((): Partial<Animation>[] => []),
  };
  vi.stubGlobal("window", page);
  vi.stubGlobal("document", doc);
  return { root, body, page, doc };
}

describe("full-page pre-scroll", () => {
  beforeEach(() => vi.useFakeTimers());
  afterEach(() => {
    vi.useRealTimers();
    vi.unstubAllGlobals();
  });

  it("visits overlapping viewports and restores both scroll coordinates and styles", async () => {
    const { root, body, page } = createPage();
    root.style.setProperty("scroll-behavior", "smooth", "important");
    body.style.setProperty("scroll-snap-type", "y mandatory");
    const pending = preScrollPage();

    expect(root.style.getPropertyValue("scroll-behavior")).toBe("auto");
    expect(body.style.getPropertyValue("scroll-snap-type")).toBe("none");
    await vi.runAllTimersAsync();
    await pending;

    expect(page.scrollTo.mock.calls.map(([position]) => position.top)).toEqual([
      0, 800, 1600, 350,
    ]);
    expect(page.scrollX).toBe(24);
    expect(page.scrollY).toBe(350);
    expect(root.style.getPropertyValue("scroll-behavior")).toBe("smooth");
    expect(root.style.getPropertyPriority("scroll-behavior")).toBe("important");
    expect(body.style.getPropertyValue("scroll-snap-type")).toBe("y mandatory");
    expect(body.style.getPropertyPriority("scroll-snap-type")).toBe("");
    expect(root.style.getPropertyValue("overflow-anchor")).toBe("");
    expect(vi.getTimerCount()).toBe(0);
  });

  it("continues when content is appended after reaching the bottom", async () => {
    const { root, page } = createPage();
    const pending = preScrollPage();
    await vi.advanceTimersByTimeAsync(650);
    root.scrollHeight = 4200;
    await vi.runAllTimersAsync();
    await pending;

    expect(page.scrollTo.mock.calls.map(([position]) => position.top)).toEqual([
      0, 800, 1600, 2400, 3200, 350,
    ]);
  });

  it("limits screenshot preparation to the captured height even if the page grows", async () => {
    const { root, page } = createPage(4200);
    const pending = preScrollPage(2600);
    await vi.advanceTimersByTimeAsync(650);
    root.scrollHeight = 8400;
    await vi.runAllTimersAsync();
    await pending;

    expect(page.scrollTo.mock.calls.map(([position]) => position.top)).toEqual([
      0, 800, 1600, 350,
    ]);
  });

  it("waits for lazy images and fonts, and finishes finite entrance animations", async () => {
    const { doc } = createPage();
    doc.images.push({
      complete: false,
      currentSrc: "image.png",
      src: "image.png",
    });
    doc.fonts.status = "loading";
    const animation = {
      playState: "running" as AnimationPlayState,
      effect: { getComputedTiming: () => ({ endTime: 1000 }) },
      finish: vi.fn(() => {
        animation.playState = "finished";
      }),
    };
    doc.getAnimations.mockReturnValue([animation as unknown as Animation]);
    const completed = vi.fn();
    const pending = preScrollPage().then(completed);
    await vi.advanceTimersByTimeAsync(1300);
    expect(completed).not.toHaveBeenCalled();
    doc.images[0].complete = true;
    await vi.advanceTimersByTimeAsync(100);
    expect(completed).not.toHaveBeenCalled();
    doc.fonts.status = "loaded";
    await vi.runAllTimersAsync();
    await pending;
    expect(animation.finish).toHaveBeenCalled();
    expect(completed).toHaveBeenCalledOnce();
  });

  it("leaves looping and paused animations alone", async () => {
    const { doc } = createPage();
    const looping = {
      playState: "running",
      effect: { getComputedTiming: () => ({ endTime: Infinity }) },
      finish: vi.fn(),
    };
    const paused = {
      playState: "paused",
      effect: { getComputedTiming: () => ({ endTime: 1000 }) },
      finish: vi.fn(),
    };
    doc.getAnimations.mockReturnValue([
      looping as unknown as Animation,
      paused as unknown as Animation,
    ]);
    const start = Date.now();
    const pending = preScrollPage();
    await vi.runAllTimersAsync();
    await pending;
    expect(Date.now() - start).toBeLessThan(2000);
    expect(looping.finish).not.toHaveBeenCalled();
    expect(paused.finish).not.toHaveBeenCalled();
  });

  it("bounds infinite scroll and assets that never finish loading", async () => {
    const { root, page, doc } = createPage();
    doc.images.push({
      complete: false,
      currentSrc: "stuck.png",
      src: "stuck.png",
    });
    page.scrollTo.mockImplementation(({ left, top }) => {
      page.scrollX = left ?? 0;
      page.scrollY = top ?? 0;
      root.scrollHeight += 1000;
    });
    const start = Date.now();
    const pending = preScrollPage();
    await vi.runAllTimersAsync();
    await pending;
    expect(Date.now() - start).toBeLessThanOrEqual(15000);
    expect(page.scrollY).toBe(350);
    expect(vi.getTimerCount()).toBe(0);
  });

  it("stops if the page cannot scroll forward", async () => {
    const { page } = createPage();
    page.scrollTo.mockImplementation(() => {});
    const pending = preScrollPage();
    await vi.runAllTimersAsync();
    await pending;
    expect(page.scrollTo).toHaveBeenCalledTimes(3);
  });

  it("restores the page even when preparation fails", async () => {
    const { root, page, doc } = createPage();
    root.style.setProperty("scroll-behavior", "smooth");
    doc.getAnimations.mockImplementationOnce(() => {
      throw new Error("Page changed");
    });
    const pending = expect(preScrollPage()).rejects.toThrow("Page changed");
    await vi.runAllTimersAsync();
    await pending;
    expect(page.scrollY).toBe(350);
    expect(root.style.getPropertyValue("scroll-behavior")).toBe("smooth");
  });
});
