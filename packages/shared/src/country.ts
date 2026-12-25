/** The visitor's country, set by each site's proxy from the request IP. */
export const COUNTRY_COOKIE = "pen-country";

/** Vercel's ISO 3166-1 alpha-2 country of the request IP. */
export const VERCEL_COUNTRY_HEADER = "x-vercel-ip-country";

/** An ISO 3166-1 alpha-2 code, or undefined when missing or malformed. */
export function parseCountry(
  value: string | null | undefined,
): string | undefined {
  if (value == null || !/^[A-Z]{2}$/.test(value)) {
    return;
  }
  return value;
}

export function readCountryFromDocument(): string | undefined {
  if (typeof document === "undefined") {
    return;
  }
  for (const part of document.cookie.split(";")) {
    const [name, value] = part.trim().split("=");
    if (name === COUNTRY_COOKIE) {
      return parseCountry(value);
    }
  }
  return;
}
