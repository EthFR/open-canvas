import type { IntlShape } from "@formatjs/intl";

const MINUTE_MS = 60_000;
const HOUR_MS = 60 * MINUTE_MS;
const DAY_MS = 24 * HOUR_MS;

export function formatTimeAgo(
  intl: Pick<IntlShape, "formatRelativeTime" | "formatDate">,
  date: Date | string | number,
  style: "long" | "narrow" = "long",
): string {
  const timestamp = new Date(date).getTime();
  if (Number.isNaN(timestamp)) {
    return "—";
  }

  const diffMs = Date.now() - timestamp;
  if (diffMs < MINUTE_MS) {
    return intl.formatRelativeTime(0, "second", { numeric: "auto", style });
  }
  if (diffMs < HOUR_MS) {
    return intl.formatRelativeTime(-Math.floor(diffMs / MINUTE_MS), "minute", {
      style,
    });
  }
  if (diffMs < DAY_MS) {
    return intl.formatRelativeTime(-Math.floor(diffMs / HOUR_MS), "hour", {
      style,
    });
  }
  if (diffMs < 7 * DAY_MS) {
    return intl.formatRelativeTime(-Math.floor(diffMs / DAY_MS), "day", {
      numeric: "auto",
      style,
    });
  }
  return intl.formatDate(timestamp, { dateStyle: "medium" });
}
