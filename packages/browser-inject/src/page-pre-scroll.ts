const SCROLL_TIMEOUT_MS = 12000;
const SETTLE_TIMEOUT_MS = 2000;
const SCROLL_STEP_DELAY_MS = 200;
const BOTTOM_SETTLE_DELAY_MS = 500;
const CONTENT_POLL_MS = 100;
const QUIET_STYLES_MS = 150;
// Cap the sweep so a very tall page still reaches the bottom before the
// deadline; below that the step stays a viewport with overlap.
const MAX_SCROLL_STEPS = 32;
// An endless feed appends a batch every time the bottom comes near. The sweep
// follows growth only this far past the height it started with; a page that
// outgrows it is imported at its starting height.
const MAX_GROWTH = 2;

let lastSweep: { url: string; start: number; end: number } | undefined;

const SCROLL_OVERRIDES: [property: string, value: string][] = [
  ["scroll-behavior", "auto"],
  ["scroll-snap-type", "none"],
  ["overflow-anchor", "none"],
];

const delay = (ms: number): Promise<void> =>
  new Promise((resolve) => setTimeout(resolve, ms));

const delayUntil = (deadline: number, ms: number): Promise<void> =>
  delay(Math.max(0, Math.min(ms, deadline - Date.now())));

async function waitForContent(deadline: number): Promise<void> {
  while (Date.now() < deadline) {
    finishEntranceAnimations();
    if (isSettled()) return;
    await delayUntil(deadline, CONTENT_POLL_MS);
  }
  finishEntranceAnimations();
}

// Entrance transitions jump to their end state instead of being waited on:
// the capture host may hold the page's animation clock, and under it they
// would never get there on their own. finish() throws for an animation whose
// own playback rate is zero. getAnimations() flushes style and allocates every
// running animation; this runs on the settle poll only, during one import.
function finishEntranceAnimations(): void {
  for (const animation of document.getAnimations()) {
    const endTime = animation.effect?.getComputedTiming().endTime;
    if (
      animation.playState === "running" &&
      animation.playbackRate !== 0 &&
      Number.isFinite(endTime)
    ) {
      animation.finish();
    }
  }
}

// A header that a script animates back into place when the page returns to
// the top writes inline styles every frame, which no animation API reports.
function waitForQuietStyles(deadline: number): Promise<void> {
  if (typeof MutationObserver === "undefined") return Promise.resolve();
  return new Promise((resolve) => {
    const finish = () => {
      observer.disconnect();
      clearTimeout(quiet);
      clearTimeout(limit);
      resolve();
    };
    const observer = new MutationObserver(() => {
      clearTimeout(quiet);
      quiet = setTimeout(finish, QUIET_STYLES_MS);
    });
    observer.observe(document.documentElement, {
      subtree: true,
      attributes: true,
      attributeFilter: ["style", "class"],
    });
    let quiet = setTimeout(finish, QUIET_STYLES_MS);
    const limit = setTimeout(finish, Math.max(0, deadline - Date.now()));
  });
}

function isSettled(): boolean {
  if (document.fonts.status === "loading") return false;
  return !Array.from(document.images).some(
    (image) => !image.complete && (image.currentSrc || image.src),
  );
}

/** Resolves to the height to import when the page turned out to be endless. */
export async function preScrollPage(
  maxHeight?: number,
): Promise<number | undefined> {
  const root = document.scrollingElement || document.documentElement;
  if (!root || !document.body || window.innerHeight <= 0) return undefined;

  const { scrollX, scrollY } = window;
  const deadline = Date.now() + SCROLL_TIMEOUT_MS;
  // A second sweep of an unchanged page keeps the first one's starting height.
  const startHeight =
    lastSweep &&
    lastSweep.url === document.URL &&
    lastSweep.end === root.scrollHeight
      ? lastSweep.start
      : root.scrollHeight;
  const growthLimit = startHeight * MAX_GROWTH;
  const heightLimit = Math.min(maxHeight ?? Infinity, growthLimit);
  const maxScrollY = () =>
    Math.max(0, Math.min(root.scrollHeight, heightLimit) - window.innerHeight);
  // Scroll offsets can be fractional; treat the last pixel as the bottom.
  const atBottom = () => window.scrollY >= maxScrollY() - 1;
  if (maxScrollY() <= 0) return undefined;

  const overrides = [document.documentElement, document.body].flatMap(
    (element) =>
      SCROLL_OVERRIDES.map(([property, value]) => {
        const { style } = element;
        const previous = style.getPropertyValue(property);
        const priority = style.getPropertyPriority(property);
        style.setProperty(property, value, "important");
        return { style, property, previous, priority };
      }),
  );

  try {
    window.scrollTo({ left: scrollX, top: 0, behavior: "instant" });
    let previousY = -1;
    while (Date.now() < deadline) {
      await delayUntil(deadline, SCROLL_STEP_DELAY_MS);
      if (atBottom()) {
        // Bottom-of-page observers can append content after the scroll event.
        await delayUntil(deadline, BOTTOM_SETTLE_DELAY_MS);
        await waitForContent(
          Math.min(deadline, Date.now() + SETTLE_TIMEOUT_MS),
        );
        if (atBottom()) break;
      }
      const currentY = window.scrollY;
      if (currentY <= previousY) break;
      previousY = currentY;
      const step = Math.max(
        window.innerHeight * 0.8,
        maxScrollY() / MAX_SCROLL_STEPS,
      );
      window.scrollTo({
        left: scrollX,
        top: Math.min(maxScrollY(), currentY + step),
        behavior: "instant",
      });
    }
  } finally {
    try {
      window.scrollTo({ left: scrollX, top: scrollY, behavior: "instant" });
      await delay(SCROLL_STEP_DELAY_MS);
      await waitForContent(Date.now() + SETTLE_TIMEOUT_MS);
      await waitForQuietStyles(Date.now() + SETTLE_TIMEOUT_MS);
      finishEntranceAnimations();
    } finally {
      for (const { style, property, previous, priority } of overrides) {
        if (previous) {
          style.setProperty(property, previous, priority);
        } else {
          style.removeProperty(property);
        }
      }
    }
  }
  lastSweep = { url: document.URL, start: startHeight, end: root.scrollHeight };
  return root.scrollHeight > growthLimit ? startHeight : undefined;
}
