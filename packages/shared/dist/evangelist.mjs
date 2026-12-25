//#region src/evangelist.ts
/** Cookie names shared by web-pencil and docs (Domain=pen.dev). */
const EVANGELIST_CLICK_COOKIE = "evangelist_click";
const EVANGELIST_REF_COOKIE = "evangelist_ref";
const EVANGELIST_VISITOR_COOKIE = "evangelist_vid";
const EVANGELIST_LANDING_CLICKS_COOKIE = "evangelist_landing_clicks";
const EVANGELIST_UTM_COOKIE = "evangelist_utm";
const EVANGELIST_REFERRER_COOKIE = "evangelist_referrer";
const EVANGELIST_COOKIE_NAMES = [
	EVANGELIST_CLICK_COOKIE,
	EVANGELIST_REF_COOKIE,
	EVANGELIST_VISITOR_COOKIE,
	EVANGELIST_LANDING_CLICKS_COOKIE,
	EVANGELIST_UTM_COOKIE,
	EVANGELIST_REFERRER_COOKIE
];
const EVANGELIST_COOKIE_MAX_AGE_SECS = 2592e3;
/** Next/http cookie options for Evangelist httpOnly cookies. */
function evangelistHttpCookieOptions(params) {
	return {
		path: "/",
		...params.domain ? { domain: params.domain } : {},
		httpOnly: true,
		secure: params.secure,
		sameSite: "lax",
		maxAge: params.maxAge ?? 2592e3
	};
}
const EVANGELIST_REFERRER_URL_MAX_LENGTH = 2048;
const ATTR_TOKEN_PATTERN = /^[A-Za-z0-9_-]{1,199}$/;
/** Ad-platform click IDs on the landing URL (Evangelist landing_click_ids). */
const LANDING_CLICK_ID_PATTERN = /^[A-Za-z0-9._~-]{1,512}$/;
const LANDING_CLICK_ID_KEYS = [
	"fbclid",
	"gclid",
	"gbraid",
	"wbraid",
	"msclkid",
	"li_fat_id",
	"ttclid"
];
const UTM_KEYS = [
	"utm_source",
	"utm_medium",
	"utm_campaign",
	"utm_term",
	"utm_content"
];
function isValidEvangelistToken(value) {
	return !!value && ATTR_TOKEN_PATTERN.test(value);
}
function isValidLandingClickId(value) {
	return !!value && LANDING_CLICK_ID_PATTERN.test(value);
}
function isValidUtmValue(value) {
	return !!value && value.length >= 1 && value.length <= 512 && !/\p{Cc}/u.test(value);
}
/**
* Return `url` when it is a usable Evangelist/Meta referrer; otherwise undefined.
* Query and fragment are kept. Length is measured in UTF-16 code units (JS string length).
* Pass `isFirstPartyHost` to drop internal navigations (app-owned domains).
*/
function validateEvangelistReferrerUrl(url, options) {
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
function parseKeyedRecord(value, keys, isValid) {
	if (!value) return;
	try {
		const parsed = JSON.parse(value);
		if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) return;
		const result = {};
		for (const key of keys) {
			const entry = parsed[key];
			if (typeof entry === "string" && isValid(entry)) result[key] = entry;
		}
		return Object.keys(result).length > 0 ? result : void 0;
	} catch {
		return;
	}
}
function keyedRecordFromSearchParams(searchParams, keys, isValid) {
	const result = {};
	for (const key of keys) {
		const entry = searchParams.get(key)?.trim();
		if (entry && isValid(entry)) result[key] = entry;
	}
	return Object.keys(result).length > 0 ? result : void 0;
}
function recordsEqual(a, b) {
	const left = a ?? {};
	const right = b ?? {};
	const keys = /* @__PURE__ */ new Set([...Object.keys(left), ...Object.keys(right)]);
	for (const key of keys) if (left[key] !== right[key]) return false;
	return true;
}
function parseLandingClickIds(value) {
	return parseKeyedRecord(value, LANDING_CLICK_ID_KEYS, isValidLandingClickId);
}
function landingClickIdsFromSearchParams(searchParams) {
	return keyedRecordFromSearchParams(searchParams, LANDING_CLICK_ID_KEYS, isValidLandingClickId);
}
function parseUtmParams(value) {
	return parseKeyedRecord(value, UTM_KEYS, isValidUtmValue);
}
function utmParamsFromSearchParams(searchParams) {
	return keyedRecordFromSearchParams(searchParams, UTM_KEYS, isValidUtmValue);
}
function parseTimedToken(value, eventTime) {
	const match = /^(\d+)\.(.+)$/.exec(value ?? "");
	if (!match || !ATTR_TOKEN_PATTERN.test(match[2])) return;
	const time = Number(match[1]);
	if (!Number.isSafeInteger(time) || time > eventTime || eventTime - time > 2592e3) return;
	return {
		token: match[2],
		time
	};
}
function parseEvangelistValue(value, eventTime = Math.floor(Date.now() / 1e3)) {
	const parsed = parseTimedToken(value, eventTime);
	if (!parsed) return;
	return {
		ev_click_id: parsed.token,
		ev_click_time: parsed.time
	};
}
function parseEvangelistReferralValue(value, eventTime = Math.floor(Date.now() / 1e3)) {
	const parsed = parseTimedToken(value, eventTime);
	if (!parsed) return;
	return {
		referral_code: parsed.token,
		referral_time: parsed.time
	};
}
function formatEvangelistTimedCookie(token) {
	return `${Math.floor(Date.now() / 1e3)}.${token}`;
}
/**
* Capture ref / landing-click / utm / referrer cookies.
* Framework-agnostic: apps supply cookie get/set (and apply Domain/Secure themselves).
*/
function captureEvangelistLandingParams(input) {
	if (input.method !== "GET") return;
	const referralCode = input.searchParams.get("ref");
	if (referralCode && isValidEvangelistToken(referralCode)) {
		if (parseEvangelistReferralValue(input.getCookie("evangelist_ref"))?.referral_code !== referralCode) input.setCookie(EVANGELIST_REF_COOKIE, formatEvangelistTimedCookie(referralCode));
	}
	const incomingLandingClicks = landingClickIdsFromSearchParams(input.searchParams);
	if (incomingLandingClicks) {
		const existingLandingClicks = parseLandingClickIds(input.getCookie(EVANGELIST_LANDING_CLICKS_COOKIE));
		const merged = {
			...existingLandingClicks,
			...incomingLandingClicks
		};
		if (!recordsEqual(merged, existingLandingClicks)) input.setCookie(EVANGELIST_LANDING_CLICKS_COOKIE, JSON.stringify(merged));
	}
	const incomingUtm = utmParamsFromSearchParams(input.searchParams);
	if (incomingUtm) {
		if (!recordsEqual(incomingUtm, parseUtmParams(input.getCookie("evangelist_utm")))) input.setCookie(EVANGELIST_UTM_COOKIE, JSON.stringify(incomingUtm));
	}
	if (!input.getCookie("evangelist_referrer")) {
		const referrerUrl = validateEvangelistReferrerUrl(input.referer, { isFirstPartyHost: input.isFirstPartyHost });
		if (referrerUrl) input.setCookie(EVANGELIST_REFERRER_COOKIE, referrerUrl);
	}
}
/**
* Click id + landing params + sticky visitor id.
* Caller gates on consent / feature flags and supplies Domain-aware setCookie.
*/
function applyEvangelistAttribution(input) {
	const clickId = input.searchParams.get("ev_click_id");
	if (clickId && isValidEvangelistToken(clickId)) {
		if (parseEvangelistValue(input.getCookie("evangelist_click"))?.ev_click_id !== clickId) input.setCookie(EVANGELIST_CLICK_COOKIE, formatEvangelistTimedCookie(clickId));
	}
	captureEvangelistLandingParams({
		method: "GET",
		searchParams: input.searchParams,
		referer: input.referer,
		getCookie: input.getCookie,
		setCookie: input.setCookie,
		isFirstPartyHost: input.isFirstPartyHost
	});
	const fromCookie = input.getCookie(EVANGELIST_VISITOR_COOKIE)?.trim();
	const resolvedVisitorId = (isValidEvangelistToken(input.visitorId) ? input.visitorId : void 0) ?? (isValidEvangelistToken(fromCookie) ? fromCookie : void 0) ?? crypto.randomUUID();
	input.setCookie(EVANGELIST_VISITOR_COOKIE, resolvedVisitorId);
	return resolvedVisitorId;
}
const PENDING_ATTRIBUTION_KEY = "pen-evangelist-pending";
/** Stash first-touch URL/referrer until marketing cookies may be set. */
function stashPendingEvangelistAttribution() {
	if (typeof window === "undefined") return;
	const search = window.location.search;
	const referrer = document.referrer;
	if (!search && !referrer) return;
	try {
		if (sessionStorage.getItem(PENDING_ATTRIBUTION_KEY)) return;
		const pending = {
			search,
			referrer
		};
		sessionStorage.setItem(PENDING_ATTRIBUTION_KEY, JSON.stringify(pending));
	} catch {}
}
/** Read stashed first-touch params without clearing them. */
function readPendingEvangelistAttribution() {
	if (typeof window === "undefined") return;
	try {
		const raw = sessionStorage.getItem(PENDING_ATTRIBUTION_KEY);
		if (!raw) return;
		const parsed = JSON.parse(raw);
		if (parsed && typeof parsed.search === "string" && typeof parsed.referrer === "string") return parsed;
	} catch {}
}
/** Read and clear stashed first-touch params (falls back to the current page). */
function takePendingEvangelistAttribution() {
	if (typeof window === "undefined") return {
		search: "",
		referrer: ""
	};
	try {
		const raw = sessionStorage.getItem(PENDING_ATTRIBUTION_KEY);
		if (raw) {
			const parsed = JSON.parse(raw);
			if (parsed && typeof parsed.search === "string" && typeof parsed.referrer === "string") {
				sessionStorage.removeItem(PENDING_ATTRIBUTION_KEY);
				return parsed;
			}
			sessionStorage.removeItem(PENDING_ATTRIBUTION_KEY);
		}
	} catch {
		try {
			sessionStorage.removeItem(PENDING_ATTRIBUTION_KEY);
		} catch {}
	}
	return {
		search: window.location.search,
		referrer: document.referrer
	};
}
/** Normalize capture POST body into search params + optional referrer. */
function pendingAttributionFromUnknown(body) {
	let search = "";
	let referrer;
	if (body && typeof body === "object") {
		const record = body;
		if (typeof record.search === "string") search = record.search;
		if (typeof record.referrer === "string" && record.referrer.trim()) referrer = record.referrer.trim();
	}
	const normalizedSearch = search === "" || search.startsWith("?") ? search : `?${search}`;
	return {
		searchParams: new URLSearchParams(normalizedSearch.startsWith("?") ? normalizedSearch.slice(1) : normalizedSearch),
		referrer
	};
}
//#endregion
export { EVANGELIST_CLICK_COOKIE, EVANGELIST_COOKIE_MAX_AGE_SECS, EVANGELIST_COOKIE_NAMES, EVANGELIST_LANDING_CLICKS_COOKIE, EVANGELIST_REFERRER_COOKIE, EVANGELIST_REF_COOKIE, EVANGELIST_UTM_COOKIE, EVANGELIST_VISITOR_COOKIE, LANDING_CLICK_ID_KEYS, UTM_KEYS, applyEvangelistAttribution, captureEvangelistLandingParams, evangelistHttpCookieOptions, formatEvangelistTimedCookie, isValidEvangelistToken, isValidLandingClickId, isValidUtmValue, landingClickIdsFromSearchParams, parseEvangelistReferralValue, parseEvangelistValue, parseLandingClickIds, parseUtmParams, pendingAttributionFromUnknown, readPendingEvangelistAttribution, stashPendingEvangelistAttribution, takePendingEvangelistAttribution, utmParamsFromSearchParams, validateEvangelistReferrerUrl };

//# sourceMappingURL=evangelist.mjs.map