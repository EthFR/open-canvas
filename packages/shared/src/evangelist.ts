/** Cookie names shared by web-pencil and docs (Domain=pen.dev). */
export const EVANGELIST_CLICK_COOKIE = "evangelist_click";
export const EVANGELIST_REF_COOKIE = "evangelist_ref";
export const EVANGELIST_VISITOR_COOKIE = "evangelist_vid";
export const EVANGELIST_LANDING_CLICKS_COOKIE = "evangelist_landing_clicks";
export const EVANGELIST_UTM_COOKIE = "evangelist_utm";
export const EVANGELIST_REFERRER_COOKIE = "evangelist_referrer";

export const EVANGELIST_COOKIE_NAMES = [
  EVANGELIST_CLICK_COOKIE,
  EVANGELIST_REF_COOKIE,
  EVANGELIST_VISITOR_COOKIE,
  EVANGELIST_LANDING_CLICKS_COOKIE,
  EVANGELIST_UTM_COOKIE,
  EVANGELIST_REFERRER_COOKIE,
] as const;

export const EVANGELIST_COOKIE_MAX_AGE_SECS = 30 * 24 * 60 * 60;

/** Next/http cookie options for Evangelist httpOnly cookies. */
export function evangelistHttpCookieOptions(params: {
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
} {
  return {
    path: "/",
    ...(params.domain ? { domain: params.domain } : {}),
    httpOnly: true,
    secure: params.secure,
    sameSite: "lax",
    maxAge: params.maxAge ?? EVANGELIST_COOKIE_MAX_AGE_SECS,
  };
}

const EVANGELIST_REFERRER_URL_MAX_LENGTH = 2048;

// Evangelist requires URL-safe ASCII click IDs / referral codes shorter than 200 characters.
const ATTR_TOKEN_PATTERN = /^[A-Za-z0-9_-]{1,199}$/;
/** Ad-platform click IDs on the landing URL (Evangelist landing_click_ids). */
const LANDING_CLICK_ID_PATTERN = /^[A-Za-z0-9._~-]{1,512}$/;

export const LANDING_CLICK_ID_KEYS = [
  "fbclid",
  "gclid",
  "gbraid",
  "wbraid",
  "msclkid",
  "li_fat_id",
  "ttclid",
] as const;

export const UTM_KEYS = [
  "utm_source",
  "utm_medium",
  "utm_campaign",
  "utm_term",
  "utm_content",
] as const;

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

export function isValidEvangelistToken(
  value: string | undefined,
): value is string {
  return !!value && ATTR_TOKEN_PATTERN.test(value);
}

export function isValidLandingClickId(value: string | undefined): boolean {
  return !!value && LANDING_CLICK_ID_PATTERN.test(value);
}

export function isValidUtmValue(value: string | undefined): boolean {
  return (
    !!value &&
    value.length >= 1 &&
    value.length <= 512 &&
    !/\p{Cc}/u.test(value)
  );
}

/**
 * Return `url` when it is a usable Evangelist/Meta referrer; otherwise undefined.
 * Query and fragment are kept. Length is measured in UTF-16 code units (JS string length).
 * Pass `isFirstPartyHost` to drop internal navigations (app-owned domains).
 */
export function validateEvangelistReferrerUrl(
  url: string | undefined,
  options?: { isFirstPartyHost?: (hostname: string) => boolean },
): string | undefined {
  if (!url) return;

  try {
    const parsed = new URL(url);
    if (parsed.protocol !== "https:") return;
    if (parsed.username || parsed.password) return;
    if (url.length > EVANGELIST_REFERRER_URL_MAX_LENGTH) return;
    if (/\p{Cc}/u.test(url)) return;
    if (options?.isFirstPartyHost?.(parsed.hostname)) return;
    return url;
  } catch {
    return;
  }
}

function parseKeyedRecord<K extends string>(
  value: string | undefined,
  keys: readonly K[],
  isValid: (value: string) => boolean,
): Partial<Record<K, string>> | undefined {
  if (!value) return;

  try {
    const parsed: unknown = JSON.parse(value);
    if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) {
      return;
    }

    const result: Partial<Record<K, string>> = {};
    for (const key of keys) {
      const entry = (parsed as Record<string, unknown>)[key];
      if (typeof entry === "string" && isValid(entry)) {
        result[key] = entry;
      }
    }
    return Object.keys(result).length > 0 ? result : undefined;
  } catch {
    return;
  }
}

function keyedRecordFromSearchParams<K extends string>(
  searchParams: URLSearchParams,
  keys: readonly K[],
  isValid: (value: string) => boolean,
): Partial<Record<K, string>> | undefined {
  const result: Partial<Record<K, string>> = {};
  for (const key of keys) {
    const entry = searchParams.get(key)?.trim();
    if (entry && isValid(entry)) {
      result[key] = entry;
    }
  }
  return Object.keys(result).length > 0 ? result : undefined;
}

function recordsEqual(
  a: Record<string, string> | undefined,
  b: Record<string, string> | undefined,
): boolean {
  const left = a ?? {};
  const right = b ?? {};
  const keys = new Set([...Object.keys(left), ...Object.keys(right)]);
  for (const key of keys) {
    if (left[key] !== right[key]) return false;
  }
  return true;
}

export function parseLandingClickIds(
  value: string | undefined,
): LandingClickIds | undefined {
  return parseKeyedRecord(value, LANDING_CLICK_ID_KEYS, isValidLandingClickId);
}

export function landingClickIdsFromSearchParams(
  searchParams: URLSearchParams,
): LandingClickIds | undefined {
  return keyedRecordFromSearchParams(
    searchParams,
    LANDING_CLICK_ID_KEYS,
    isValidLandingClickId,
  );
}

export function parseUtmParams(
  value: string | undefined,
): EvangelistUtmParams | undefined {
  return parseKeyedRecord(value, UTM_KEYS, isValidUtmValue);
}

export function utmParamsFromSearchParams(
  searchParams: URLSearchParams,
): EvangelistUtmParams | undefined {
  return keyedRecordFromSearchParams(searchParams, UTM_KEYS, isValidUtmValue);
}

function parseTimedToken(
  value: string | undefined,
  eventTime: number,
): { token: string; time: number } | undefined {
  // Cookies and Stripe metadata use "<Unix seconds>.<token>".
  const match = /^(\d+)\.(.+)$/.exec(value ?? "");
  if (!match || !ATTR_TOKEN_PATTERN.test(match[2])) return;

  const time = Number(match[1]);
  if (
    !Number.isSafeInteger(time) ||
    time > eventTime ||
    eventTime - time > EVANGELIST_COOKIE_MAX_AGE_SECS
  ) {
    return;
  }

  return { token: match[2], time };
}

export function parseEvangelistValue(
  value: string | undefined,
  eventTime = Math.floor(Date.now() / 1000),
): EvangelistClickAttribution | undefined {
  const parsed = parseTimedToken(value, eventTime);
  if (!parsed) return;
  return { ev_click_id: parsed.token, ev_click_time: parsed.time };
}

export function parseEvangelistReferralValue(
  value: string | undefined,
  eventTime = Math.floor(Date.now() / 1000),
): EvangelistReferralAttribution | undefined {
  const parsed = parseTimedToken(value, eventTime);
  if (!parsed) return;
  return { referral_code: parsed.token, referral_time: parsed.time };
}

export function formatEvangelistTimedCookie(token: string): string {
  return `${Math.floor(Date.now() / 1000)}.${token}`;
}

/**
 * Capture ref / landing-click / utm / referrer cookies.
 * Framework-agnostic: apps supply cookie get/set (and apply Domain/Secure themselves).
 */
export function captureEvangelistLandingParams(input: {
  method: string;
  searchParams: URLSearchParams;
  referer?: string;
  getCookie: (name: string) => string | undefined;
  setCookie: (name: string, value: string) => void;
  /** When true for a referrer hostname, the Referer is not stored. */
  isFirstPartyHost?: (hostname: string) => boolean;
}): void {
  if (input.method !== "GET") return;

  const referralCode = input.searchParams.get("ref");
  if (referralCode && isValidEvangelistToken(referralCode)) {
    const existing = parseEvangelistReferralValue(
      input.getCookie(EVANGELIST_REF_COOKIE),
    )?.referral_code;
    if (existing !== referralCode) {
      input.setCookie(
        EVANGELIST_REF_COOKIE,
        formatEvangelistTimedCookie(referralCode),
      );
    }
  }

  const incomingLandingClicks = landingClickIdsFromSearchParams(
    input.searchParams,
  );
  if (incomingLandingClicks) {
    const existingLandingClicks = parseLandingClickIds(
      input.getCookie(EVANGELIST_LANDING_CLICKS_COOKIE),
    );
    const merged = {
      ...existingLandingClicks,
      ...incomingLandingClicks,
    };
    if (!recordsEqual(merged, existingLandingClicks)) {
      input.setCookie(EVANGELIST_LANDING_CLICKS_COOKIE, JSON.stringify(merged));
    }
  }

  // Last-touch: any UTM on the URL replaces the stored campaign set.
  const incomingUtm = utmParamsFromSearchParams(input.searchParams);
  if (incomingUtm) {
    const existingUtm = parseUtmParams(input.getCookie(EVANGELIST_UTM_COOKIE));
    if (!recordsEqual(incomingUtm, existingUtm)) {
      input.setCookie(EVANGELIST_UTM_COOKIE, JSON.stringify(incomingUtm));
    }
  }

  // First-touch: keep the landing Referer for the visit window.
  if (!input.getCookie(EVANGELIST_REFERRER_COOKIE)) {
    const referrerUrl = validateEvangelistReferrerUrl(input.referer, {
      isFirstPartyHost: input.isFirstPartyHost,
    });
    if (referrerUrl) {
      input.setCookie(EVANGELIST_REFERRER_COOKIE, referrerUrl);
    }
  }
}

/**
 * Click id + landing params + sticky visitor id.
 * Caller gates on consent / feature flags and supplies Domain-aware setCookie.
 */
export function applyEvangelistAttribution(input: {
  searchParams: URLSearchParams;
  referer?: string;
  getCookie: (name: string) => string | undefined;
  setCookie: (name: string, value: string) => void;
  isFirstPartyHost?: (hostname: string) => boolean;
  /** Prefer this visitor id (e.g. middleware-minted) when valid. */
  visitorId?: string;
}): string {
  const clickId = input.searchParams.get("ev_click_id");
  if (clickId && isValidEvangelistToken(clickId)) {
    const existing = parseEvangelistValue(
      input.getCookie(EVANGELIST_CLICK_COOKIE),
    )?.ev_click_id;
    if (existing !== clickId) {
      input.setCookie(
        EVANGELIST_CLICK_COOKIE,
        formatEvangelistTimedCookie(clickId),
      );
    }
  }

  captureEvangelistLandingParams({
    method: "GET",
    searchParams: input.searchParams,
    referer: input.referer,
    getCookie: input.getCookie,
    setCookie: input.setCookie,
    isFirstPartyHost: input.isFirstPartyHost,
  });

  const fromCookie = input.getCookie(EVANGELIST_VISITOR_COOKIE)?.trim();
  const resolvedVisitorId =
    (isValidEvangelistToken(input.visitorId) ? input.visitorId : undefined) ??
    (isValidEvangelistToken(fromCookie) ? fromCookie : undefined) ??
    crypto.randomUUID();

  input.setCookie(EVANGELIST_VISITOR_COOKIE, resolvedVisitorId);
  return resolvedVisitorId;
}

const PENDING_ATTRIBUTION_KEY = "pen-evangelist-pending";

export type PendingEvangelistAttribution = {
  search: string;
  referrer: string;
};

/** Stash first-touch URL/referrer until marketing cookies may be set. */
export function stashPendingEvangelistAttribution(): void {
  if (typeof window === "undefined") return;

  const search = window.location.search;
  const referrer = document.referrer;
  if (!search && !referrer) return;

  try {
    if (sessionStorage.getItem(PENDING_ATTRIBUTION_KEY)) return;
    const pending: PendingEvangelistAttribution = { search, referrer };
    sessionStorage.setItem(PENDING_ATTRIBUTION_KEY, JSON.stringify(pending));
  } catch {
    // private mode / blocked storage
  }
}

/** Read stashed first-touch params without clearing them. */
export function readPendingEvangelistAttribution():
  | PendingEvangelistAttribution
  | undefined {
  if (typeof window === "undefined") return;

  try {
    const raw = sessionStorage.getItem(PENDING_ATTRIBUTION_KEY);
    if (!raw) return;
    const parsed = JSON.parse(raw) as PendingEvangelistAttribution;
    if (
      parsed &&
      typeof parsed.search === "string" &&
      typeof parsed.referrer === "string"
    ) {
      return parsed;
    }
  } catch {
    // private mode / blocked storage
  }
  return;
}

/** Read and clear stashed first-touch params (falls back to the current page). */
export function takePendingEvangelistAttribution(): PendingEvangelistAttribution {
  if (typeof window === "undefined") {
    return { search: "", referrer: "" };
  }

  try {
    const raw = sessionStorage.getItem(PENDING_ATTRIBUTION_KEY);
    if (raw) {
      const parsed = JSON.parse(raw) as PendingEvangelistAttribution;
      if (
        parsed &&
        typeof parsed.search === "string" &&
        typeof parsed.referrer === "string"
      ) {
        sessionStorage.removeItem(PENDING_ATTRIBUTION_KEY);
        return parsed;
      }

      sessionStorage.removeItem(PENDING_ATTRIBUTION_KEY);
    }
  } catch {
    try {
      sessionStorage.removeItem(PENDING_ATTRIBUTION_KEY);
    } catch {
      // private mode / blocked storage
    }
  }

  return {
    search: window.location.search,
    referrer: document.referrer,
  };
}

/** Normalize capture POST body into search params + optional referrer. */
export function pendingAttributionFromUnknown(body: unknown): {
  searchParams: URLSearchParams;
  referrer?: string;
} {
  let search = "";
  let referrer: string | undefined;
  if (body && typeof body === "object") {
    const record = body as { search?: unknown; referrer?: unknown };
    if (typeof record.search === "string") search = record.search;
    if (typeof record.referrer === "string" && record.referrer.trim()) {
      referrer = record.referrer.trim();
    }
  }

  const normalizedSearch =
    search === "" || search.startsWith("?") ? search : `?${search}`;
  const searchParams = new URLSearchParams(
    normalizedSearch.startsWith("?")
      ? normalizedSearch.slice(1)
      : normalizedSearch,
  );
  return { searchParams, referrer };
}
