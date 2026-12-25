//#region src/evangelist.d.ts
/** Cookie names shared by web-pencil and docs (Domain=pen.dev). */
export declare const EVANGELIST_CLICK_COOKIE = "evangelist_click";
export declare const EVANGELIST_REF_COOKIE = "evangelist_ref";
export declare const EVANGELIST_VISITOR_COOKIE = "evangelist_vid";
export declare const EVANGELIST_LANDING_CLICKS_COOKIE = "evangelist_landing_clicks";
export declare const EVANGELIST_UTM_COOKIE = "evangelist_utm";
export declare const EVANGELIST_REFERRER_COOKIE = "evangelist_referrer";
export declare const EVANGELIST_COOKIE_NAMES: readonly ["evangelist_click", "evangelist_ref", "evangelist_vid", "evangelist_landing_clicks", "evangelist_utm", "evangelist_referrer"];
export declare const EVANGELIST_COOKIE_MAX_AGE_SECS: number;
/** Next/http cookie options for Evangelist httpOnly cookies. */
export declare function evangelistHttpCookieOptions(params: {
  /** Omit on localhost — browsers reject Domain=localhost. */
  domain?: string;
  secure: boolean;
  /** Pass 0 to clear. Defaults to EVANGELIST_COOKIE_MAX_AGE_SECS. */
  maxAge?: number;
}): {
  path: "/";
  domain?: string;
  httpOnly: true;
  secure: boolean;
  sameSite: "lax";
  maxAge: number;
};
export declare const LANDING_CLICK_ID_KEYS: readonly ["fbclid", "gclid", "gbraid", "wbraid", "msclkid", "li_fat_id", "ttclid"];
export declare const UTM_KEYS: readonly ["utm_source", "utm_medium", "utm_campaign", "utm_term", "utm_content"];
type LandingClickIdKey = (typeof LANDING_CLICK_ID_KEYS)[number];
export type LandingClickIds = Partial<Record<LandingClickIdKey, string>>;
type UtmKey = (typeof UTM_KEYS)[number];
export type EvangelistUtmParams = Partial<Record<UtmKey, string>>;
interface EvangelistClickAttribution {
  ev_click_id: string;
  ev_click_time: number;
}
interface EvangelistReferralAttribution {
  referral_code: string;
  referral_time: number;
}
export declare function isValidEvangelistToken(value: string | undefined): value is string;
export declare function isValidLandingClickId(value: string | undefined): boolean;
export declare function isValidUtmValue(value: string | undefined): boolean;
/**
 * Return `url` when it is a usable Evangelist/Meta referrer; otherwise undefined.
 * Query and fragment are kept. Length is measured in UTF-16 code units (JS string length).
 * Pass `isFirstPartyHost` to drop internal navigations (app-owned domains).
 */
export declare function validateEvangelistReferrerUrl(url: string | undefined, options?: {
  isFirstPartyHost?: (hostname: string) => boolean;
}): string | undefined;
export declare function parseLandingClickIds(value: string | undefined): LandingClickIds | undefined;
export declare function landingClickIdsFromSearchParams(searchParams: URLSearchParams): LandingClickIds | undefined;
export declare function parseUtmParams(value: string | undefined): EvangelistUtmParams | undefined;
export declare function utmParamsFromSearchParams(searchParams: URLSearchParams): EvangelistUtmParams | undefined;
export declare function parseEvangelistValue(value: string | undefined, eventTime?: number): EvangelistClickAttribution | undefined;
export declare function parseEvangelistReferralValue(value: string | undefined, eventTime?: number): EvangelistReferralAttribution | undefined;
export declare function formatEvangelistTimedCookie(token: string): string;
/**
 * Capture ref / landing-click / utm / referrer cookies.
 * Framework-agnostic: apps supply cookie get/set (and apply Domain/Secure themselves).
 */
export declare function captureEvangelistLandingParams(input: {
  method: string;
  searchParams: URLSearchParams;
  referer?: string;
  getCookie: (name: string) => string | undefined;
  setCookie: (name: string, value: string) => void;
  /** When true for a referrer hostname, the Referer is not stored. */
  isFirstPartyHost?: (hostname: string) => boolean;
}): void;
/**
 * Click id + landing params + sticky visitor id.
 * Caller gates on consent / feature flags and supplies Domain-aware setCookie.
 */
export declare function applyEvangelistAttribution(input: {
  searchParams: URLSearchParams;
  referer?: string;
  getCookie: (name: string) => string | undefined;
  setCookie: (name: string, value: string) => void;
  isFirstPartyHost?: (hostname: string) => boolean;
  /** Prefer this visitor id (e.g. middleware-minted) when valid. */
  visitorId?: string;
}): string;
export type PendingEvangelistAttribution = {
  search: string;
  referrer: string;
};
/** Stash first-touch URL/referrer until marketing cookies may be set. */
export declare function stashPendingEvangelistAttribution(): void;
/** Read stashed first-touch params without clearing them. */
export declare function readPendingEvangelistAttribution(): PendingEvangelistAttribution | undefined;
/** Read and clear stashed first-touch params (falls back to the current page). */
export declare function takePendingEvangelistAttribution(): PendingEvangelistAttribution;
/** Normalize capture POST body into search params + optional referrer. */
export declare function pendingAttributionFromUnknown(body: unknown): {
  searchParams: URLSearchParams;
  referrer?: string;
};
//#endregion
//# sourceMappingURL=evangelist.d.mts.map