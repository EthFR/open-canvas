import {
  COUNTRY_COOKIE,
  parseCountry,
  readCountryFromDocument,
  VERCEL_COUNTRY_HEADER,
} from "./country";

/** Same key as the web editor banner (`WebCookieConsent`). */
export const COOKIE_CONSENT_STORAGE_KEY = "pencil-cookie-consent";

/** Cross-host consent cookie (Domain=pen.dev); localStorage is a host-local cache. */
export const COOKIE_CONSENT_COOKIE = COOKIE_CONSENT_STORAGE_KEY;

export const COOKIE_CONSENT_CHANGE_EVENT = "pen-cookie-consent-change";

export const COOKIE_CONSENT_MAX_AGE_SECS = 365 * 24 * 60 * 60;

const COUNTRY_MAX_AGE_SECS = 24 * 60 * 60;

export type CookieConsent = "accepted" | "declined";

/** UI/hook status: loading until consent is resolved, then pending or a choice. */
export type CookieConsentStatus = "loading" | "pending" | CookieConsent;

// The US and its territories, which geo-IP reports under their own codes.
const CONSENT_IMPLIED_COUNTRIES: ReadonlySet<string> = new Set([
  "US", // United States
  "AS", // American Samoa
  "GU", // Guam
  "MP", // Northern Mariana Islands
  "PR", // Puerto Rico
  "UM", // U.S. Minor Outlying Islands
  "VI", // U.S. Virgin Islands
]);

/**
 * In these countries, marketing cookies are on until the visitor declines and
 * we don't ask. Everywhere else, including an unknown country, we ask first.
 */
function isConsentImpliedInCountry(value: string | null | undefined): boolean {
  const country = parseCountry(value);
  return country != null && CONSENT_IMPLIED_COUNTRIES.has(country);
}

/** True when the visitor's country, from the proxy, implies consent. */
export function isMarketingConsentImplied(): boolean {
  return isConsentImpliedInCountry(readCountryFromDocument());
}

function hostnameWithoutPort(hostname: string): string {
  return hostname.replace(/:\d+$/, "");
}

function isLocalhostHost(hostname: string): boolean {
  const host = hostnameWithoutPort(hostname);
  return host === "localhost" || host.endsWith(".localhost");
}

/**
 * Parent `Domain=` value so one Accept on pen.dev (or docs.pen.dev) applies to
 * both. Returns undefined for host-only cookies: Chromium rejects
 * `Domain=localhost`, and preview / unknown hosts should not span siblings.
 */
export function marketingConsentCookieDomain(
  hostname: string,
  options?: { fallbackRootDomain?: string },
): string | undefined {
  const host = hostnameWithoutPort(hostname);
  // Browsers reject Domain=localhost; omit Domain (host-only). Cookies are not
  // port-scoped, so Accept on :3001 still reaches other localhost ports.
  if (isLocalhostHost(host)) {
    return;
  }
  if (host === "pen.dev" || host.endsWith(".pen.dev")) {
    return "pen.dev";
  }
  if (host === "pencil.dev" || host.endsWith(".pencil.dev")) {
    return "pencil.dev";
  }
  const fallback = options?.fallbackRootDomain?.split(":")[0];
  if (
    fallback &&
    !isLocalhostHost(fallback) &&
    (host === fallback || host.endsWith(`.${fallback}`))
  ) {
    return fallback;
  }
  return;
}

/**
 * Copies the request's country into a cookie the banner can read; clears it
 * when the country is unknown.
 */
export function setCountryCookie(
  request: {
    headers: { get: (name: string) => string | null };
    nextUrl: { hostname: string; protocol: string };
  },
  response: {
    cookies: {
      set: (cookie: {
        name: string;
        value: string;
        path: string;
        maxAge: number;
        sameSite: "lax";
        secure: boolean;
        domain: string | undefined;
      }) => unknown;
    };
  },
): void {
  const country = parseCountry(request.headers.get(VERCEL_COUNTRY_HEADER));
  response.cookies.set({
    name: COUNTRY_COOKIE,
    value: country ?? "",
    path: "/",
    maxAge: country != null ? COUNTRY_MAX_AGE_SECS : 0,
    sameSite: "lax",
    secure: request.nextUrl.protocol === "https:",
    domain: marketingConsentCookieDomain(request.nextUrl.hostname),
  });
}

/** True when we may set marketing / Evangelist cookies on this host. */
export function isMarketingCookieHost(
  hostname: string,
  options?: { fallbackRootDomain?: string },
): boolean {
  if (isLocalhostHost(hostname)) {
    return true;
  }
  return marketingConsentCookieDomain(hostname, options) !== undefined;
}

/**
 * Server-side gate for Evangelist / marketing trackers. An explicit choice
 * wins; without one, the request's country decides.
 */
export function hasAcceptedMarketingConsent(request: {
  cookies: { get: (name: string) => { value: string } | undefined };
  headers: { get: (name: string) => string | null };
}): boolean {
  const consent = request.cookies.get(COOKIE_CONSENT_COOKIE)?.value;
  if (isCookieConsent(consent)) {
    return consent === "accepted";
  }
  return isConsentImpliedInCountry(request.headers.get(VERCEL_COUNTRY_HEADER));
}

/**
 * True only when the visitor explicitly accepted via the consent cookie.
 * Country-implied consent alone is not enough — used so OTP attribution
 * snapshots still win on cross-browser handoff in implied-consent countries.
 */
export function hasExplicitAcceptedMarketingConsent(request: {
  cookies: { get: (name: string) => { value: string } | undefined };
}): boolean {
  return request.cookies.get(COOKIE_CONSENT_COOKIE)?.value === "accepted";
}

/**
 * True only when the visitor explicitly declined. An absent cookie is not a
 * decline (e.g. magic-link handoff into Safari with no consent banner yet).
 */
export function hasDeclinedMarketingConsent(request: {
  cookies: { get: (name: string) => { value: string } | undefined };
}): boolean {
  return request.cookies.get(COOKIE_CONSENT_COOKIE)?.value === "declined";
}

function isCookieConsent(
  value: string | null | undefined,
): value is CookieConsent {
  return value === "accepted" || value === "declined";
}

/** Parse consent from a Cookie header / `document.cookie` string. */
export function parseCookieConsentValue(
  cookieHeader: string | undefined,
): CookieConsent | null {
  if (!cookieHeader) return null;
  for (const part of cookieHeader.split(";")) {
    const eq = part.indexOf("=");
    if (eq < 0) continue;
    const name = part.slice(0, eq).trim();
    if (name !== COOKIE_CONSENT_COOKIE) continue;
    const value = part.slice(eq + 1).trim();
    if (isCookieConsent(value)) return value;
  }
  return null;
}

export function readCookieConsentFromDocument(): CookieConsent | null {
  if (typeof document === "undefined") {
    return null;
  }
  return parseCookieConsentValue(document.cookie);
}

export function readCookieConsentFromStorage(): CookieConsent | null {
  if (typeof window === "undefined") {
    return null;
  }
  try {
    const value = localStorage.getItem(COOKIE_CONSENT_STORAGE_KEY);
    if (isCookieConsent(value)) {
      return value;
    }
  } catch {
    // private mode / blocked storage
  }
  return null;
}

/**
 * Prefer the shared Domain cookie over host-local storage so Decline on
 * docs.pen.dev is not overwritten by a stale Accept in www localStorage.
 * Migrates storage-only legacy choices into the cookie when none exists.
 */
export function chooseCookieConsent(
  fromCookie: CookieConsent | null,
  fromStorage: CookieConsent | null,
): {
  consent: CookieConsent | null;
  /** Write Domain cookie from host-only legacy storage. */
  migrateToCookie?: CookieConsent;
  /** Overwrite host localStorage to match the shared cookie. */
  alignStorage?: CookieConsent;
} {
  if (fromCookie) {
    return {
      consent: fromCookie,
      ...(fromStorage !== fromCookie ? { alignStorage: fromCookie } : {}),
    };
  }
  if (fromStorage) {
    return { consent: fromStorage, migrateToCookie: fromStorage };
  }
  return { consent: null };
}

function writeStorageConsent(value: CookieConsent): void {
  try {
    localStorage.setItem(COOKIE_CONSENT_STORAGE_KEY, value);
  } catch {
    // private mode / blocked storage
  }
}

function writeConsentCookieClient(value: CookieConsent): void {
  if (typeof document === "undefined") {
    return;
  }
  const secure = window.location.protocol === "https:" ? "; Secure" : "";
  const domain = marketingConsentCookieDomain(window.location.hostname);
  const domainAttr = domain ? `; Domain=${domain}` : "";
  // Cookie Store API is not available in all browsers we support.
  // biome-ignore lint/suspicious/noDocumentCookie: intentional consent cookie mirror
  document.cookie = `${COOKIE_CONSENT_COOKIE}=${value}; Path=/; Max-Age=${COOKIE_CONSENT_MAX_AGE_SECS}; SameSite=Lax${secure}${domainAttr}`;
  // Drop a legacy host-only cookie so it cannot shadow the shared Domain cookie.
  if (domain) {
    // biome-ignore lint/suspicious/noDocumentCookie: clear host-only consent cookie
    document.cookie = `${COOKIE_CONSENT_COOKIE}=; Path=/; Max-Age=0; SameSite=Lax${secure}`;
  }
}

/**
 * Resolve consent with the shared cookie as source of truth, aligning
 * host-local storage (and migrating legacy storage-only values).
 */
export function resolveCookieConsent(): CookieConsent | null {
  const decision = chooseCookieConsent(
    readCookieConsentFromDocument(),
    readCookieConsentFromStorage(),
  );
  if (decision.migrateToCookie) {
    writeConsentCookieClient(decision.migrateToCookie);
  }
  if (decision.alignStorage) {
    writeStorageConsent(decision.alignStorage);
  }
  return decision.consent;
}

/** UI status after resolving cookie vs storage, then the visitor's region. */
export function cookieConsentStatusFromStorage(): CookieConsentStatus {
  const consent = resolveCookieConsent();
  if (consent != null) {
    return consent;
  }
  return isMarketingConsentImplied() ? "accepted" : "pending";
}

export function writeCookieConsent(value: CookieConsent): void {
  writeStorageConsent(value);
  writeConsentCookieClient(value);
  window.dispatchEvent(new Event(COOKIE_CONSENT_CHANGE_EVENT));
}
