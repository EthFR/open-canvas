/**
 * Canonical file path key for comparisons and storage maps.
 * Normalizes `\` vs `/` and (on Windows) case-only differences for the same file.
 */
export function normalizeFilePathKey(filePath: string): string | undefined {
  const trimmed = filePath.trim();
  if (!trimmed) {
    return undefined;
  }

  let normalized = trimmed.replace(/\\/g, "/");

  const looksLikeWindowsPath =
    /^[a-zA-Z]:\//.test(normalized) || normalized.startsWith("//");

  if (
    looksLikeWindowsPath ||
    (typeof navigator !== "undefined" &&
      navigator.userAgent.includes("Windows"))
  ) {
    normalized = normalized.toLowerCase();
  }

  return normalized;
}
