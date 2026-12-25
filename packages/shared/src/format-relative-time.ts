/**
 * Formats a timestamp as a short relative string (e.g. "5 mins ago").
 * Dates older than 30 days fall back to a locale date.
 */
export function formatRelativeTime(date: Date | string | undefined): string {
  if (!date) {
    return "—";
  }

  // If it's a string that looks like a date without time (e.g. "10/16/2025"), append the current time
  const isDateOnlyString =
    typeof date === "string" && date.match(/^\d{1,2}\/\d{1,2}\/\d{4}$/);
  const now = new Date();

  let dateObj: Date;
  if (isDateOnlyString) {
    const [month, day, year] = date.split("/").map(Number);
    dateObj = new Date(
      year,
      month - 1,
      day,
      now.getHours(),
      now.getMinutes(),
      now.getSeconds(),
    );
  } else {
    dateObj = date instanceof Date ? date : new Date(date);
  }

  if (Number.isNaN(dateObj.getTime())) {
    return "—";
  }

  const diff = now.getTime() - dateObj.getTime();
  const diffInSeconds = Math.floor(diff / 1000);
  const diffInMinutes = Math.floor(diffInSeconds / 60);
  const diffInHours = Math.floor(diffInMinutes / 60);
  const diffInDays = Math.floor(diffInHours / 24);

  // If more than 30 days old, return the actual date
  if (diffInDays > 30) {
    return dateObj.toLocaleDateString("en-US", {
      year: "numeric",
      month: "short",
      day: "numeric",
    });
  }

  // Less than a minute
  if (diffInSeconds < 60) {
    return "now";
  }

  // Less than an hour
  if (diffInMinutes < 60) {
    return `${diffInMinutes} min${diffInMinutes !== 1 ? "s" : ""} ago`;
  }

  // Less than a day
  if (diffInHours < 24) {
    return `${diffInHours} hour${diffInHours !== 1 ? "s" : ""} ago`;
  }

  // Less than 30 days
  return `${diffInDays} day${diffInDays !== 1 ? "s" : ""} ago`;
}
