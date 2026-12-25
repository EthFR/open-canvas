//#region src/cookie-consent.d.ts
/** Same key as the web editor banner (`WebCookieConsent`). */
export declare const COOKIE_CONSENT_STORAGE_KEY = "pencil-cookie-consent";
/** Cross-host consent cookie (Domain=pen.dev); localStorage is a host-local cache. */
export declare const COOKIE_CONSENT_COOKIE = "pencil-cookie-consent";
export declare const COOKIE_CONSENT_CHANGE_EVENT = "pen-cookie-consent-change";
export declare const COOKIE_CONSENT_MAX_AGE_SECS: number;
export type CookieConsent = "accepted" | "declined";
/** UI/hook status: loading until consent is resolved, then pending or a choice. */
export type CookieConsentStatus = "loading" | "pending" | CookieConsent;
/** True when the visitor's country, from the proxy, implies consent. */
export declare function isMarketingConsentImplied(): boolean;
/**
 * Parent `Domain=` value so one Accept on pen.dev (or docs.pen.dev) applies to
 * both. Returns undefined for host-only cookies: Chromium rejects
 * `Domain=localhost`, and preview / unknown hosts should not span siblings.
 */
export declare function marketingConsentCookieDomain(hostname: string, options?: {
  fallbackRootDomain?: string;
}): string | undefined;
/**
 * Copies the request's country into a cookie the banner can read; clears it
 * when the country is unknown.
 */
export declare function setCountryCookie(request: {
  headers: {
    get: (name: string) => string | null;
  };
  nextUrl: {
    hostname: string;
    protocol: string;
  };
}, response: {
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
}): void;
/** True when we may set marketing / Evangelist cookies on this host. */
export declare function isMarketingCookieHost(hostname: string, options?: {
  fallbackRootDomain?: string;
}): boolean;
/**
 * Server-side gate for Evangelist / marketing trackers. An explicit choice
 * wins; without one, the request's country decides.
 */
export declare function hasAcceptedMarketingConsent(request: {
  cookies: {
    get: (name: string) => {
      value: string;
    } | undefined;
  };
  headers: {
    get: (name: string) => string | null;
  };
}): boolean;
/**
 * True only when the visitor explicitly accepted via the consent cookie.
 * Country-implied consent alone is not enough — used so OTP attribution
 * snapshots still win on cross-browser handoff in implied-consent countries.
 */
export declare function hasExplicitAcceptedMarketingConsent(request: {
  cookies: {
    get: (name: string) => {
      value: string;
    } | undefined;
  };
}): boolean;
/**
 * True only when the visitor explicitly declined. An absent cookie is not a
 * decline (e.g. magic-link handoff into Safari with no consent banner yet).
 */
export declare function hasDeclinedMarketingConsent(request: {
  cookies: {
    get: (name: string) => {
      value: string;
    } | undefined;
  };
}): boolean;
/** Parse consent from a Cookie header / `document.cookie` string. */
export declare function parseCookieConsentValue(cookieHeader: string | undefined): CookieConsent | null;
export declare function readCookieConsentFromDocument(): CookieConsent | null;
export declare function readCookieConsentFromStorage(): CookieConsent | null;
/**
 * Prefer the shared Domain cookie over host-local storage so Decline on
 * docs.pen.dev is not overwritten by a stale Accept in www localStorage.
 * Migrates storage-only legacy choices into the cookie when none exists.
 */
export declare function chooseCookieConsent(fromCookie: CookieConsent | null, fromStorage: CookieConsent | null): {
  consent: CookieConsent | null;
  /** Write Domain cookie from host-only legacy storage. */
  migrateToCookie?: CookieConsent;
  /** Overwrite host localStorage to match the shared cookie. */
  alignStorage?: CookieConsent;
};
/**
 * Resolve consent with the shared cookie as source of truth, aligning
 * host-local storage (and migrating legacy storage-only values).
 */
export declare function resolveCookieConsent(): CookieConsent | null;
/** UI status after resolving cookie vs storage, then the visitor's region. */
export declare function cookieConsentStatusFromStorage(): CookieConsentStatus;
export declare function writeCookieConsent(value: CookieConsent): void;
//#endregion
//# sourceMappingURL=cookie-consent.d.mts.map