//#region src/country.ts
/** The visitor's country, set by each site's proxy from the request IP. */
const COUNTRY_COOKIE = "pen-country";
/** Vercel's ISO 3166-1 alpha-2 country of the request IP. */
const VERCEL_COUNTRY_HEADER = "x-vercel-ip-country";
/** An ISO 3166-1 alpha-2 code, or undefined when missing or malformed. */
function parseCountry(value) {
	if (value == null || !/^[A-Z]{2}$/.test(value)) return;
	return value;
}
function readCountryFromDocument() {
	if (typeof document === "undefined") return;
	for (const part of document.cookie.split(";")) {
		const [name, value] = part.trim().split("=");
		if (name === "pen-country") return parseCountry(value);
	}
}
//#endregion
//#region src/cookie-consent.ts
/** Same key as the web editor banner (`WebCookieConsent`). */
const COOKIE_CONSENT_STORAGE_KEY = "pencil-cookie-consent";
/** Cross-host consent cookie (Domain=pen.dev); localStorage is a host-local cache. */
const COOKIE_CONSENT_COOKIE = COOKIE_CONSENT_STORAGE_KEY;
const COOKIE_CONSENT_CHANGE_EVENT = "pen-cookie-consent-change";
const COOKIE_CONSENT_MAX_AGE_SECS = 31536e3;
const COUNTRY_MAX_AGE_SECS = 86400;
const CONSENT_IMPLIED_COUNTRIES = /* @__PURE__ */ new Set([
	"US",
	"AS",
	"GU",
	"MP",
	"PR",
	"UM",
	"VI"
]);
/**
* In these countries, marketing cookies are on until the visitor declines and
* we don't ask. Everywhere else, including an unknown country, we ask first.
*/
function isConsentImpliedInCountry(value) {
	const country = parseCountry(value);
	return country != null && CONSENT_IMPLIED_COUNTRIES.has(country);
}
/** True when the visitor's country, from the proxy, implies consent. */
function isMarketingConsentImplied() {
	return isConsentImpliedInCountry(readCountryFromDocument());
}
function hostnameWithoutPort(hostname) {
	return hostname.replace(/:\d+$/, "");
}
function isLocalhostHost(hostname) {
	const host = hostnameWithoutPort(hostname);
	return host === "localhost" || host.endsWith(".localhost");
}
/**
* Parent `Domain=` value so one Accept on pen.dev (or docs.pen.dev) applies to
* both. Returns undefined for host-only cookies: Chromium rejects
* `Domain=localhost`, and preview / unknown hosts should not span siblings.
*/
function marketingConsentCookieDomain(hostname, options) {
	const host = hostnameWithoutPort(hostname);
	if (isLocalhostHost(host)) return;
	if (host === "pen.dev" || host.endsWith(".pen.dev")) return "pen.dev";
	if (host === "pencil.dev" || host.endsWith(".pencil.dev")) return "pencil.dev";
	const fallback = options?.fallbackRootDomain?.split(":")[0];
	if (fallback && !isLocalhostHost(fallback) && (host === fallback || host.endsWith(`.${fallback}`))) return fallback;
}
/**
* Copies the request's country into a cookie the banner can read; clears it
* when the country is unknown.
*/
function setCountryCookie(request, response) {
	const country = parseCountry(request.headers.get(VERCEL_COUNTRY_HEADER));
	response.cookies.set({
		name: COUNTRY_COOKIE,
		value: country ?? "",
		path: "/",
		maxAge: country != null ? COUNTRY_MAX_AGE_SECS : 0,
		sameSite: "lax",
		secure: request.nextUrl.protocol === "https:",
		domain: marketingConsentCookieDomain(request.nextUrl.hostname)
	});
}
/** True when we may set marketing / Evangelist cookies on this host. */
function isMarketingCookieHost(hostname, options) {
	if (isLocalhostHost(hostname)) return true;
	return marketingConsentCookieDomain(hostname, options) !== void 0;
}
/**
* Server-side gate for Evangelist / marketing trackers. An explicit choice
* wins; without one, the request's country decides.
*/
function hasAcceptedMarketingConsent(request) {
	const consent = request.cookies.get(COOKIE_CONSENT_COOKIE)?.value;
	if (isCookieConsent(consent)) return consent === "accepted";
	return isConsentImpliedInCountry(request.headers.get(VERCEL_COUNTRY_HEADER));
}
/**
* True only when the visitor explicitly accepted via the consent cookie.
* Country-implied consent alone is not enough — used so OTP attribution
* snapshots still win on cross-browser handoff in implied-consent countries.
*/
function hasExplicitAcceptedMarketingConsent(request) {
	return request.cookies.get(COOKIE_CONSENT_COOKIE)?.value === "accepted";
}
/**
* True only when the visitor explicitly declined. An absent cookie is not a
* decline (e.g. magic-link handoff into Safari with no consent banner yet).
*/
function hasDeclinedMarketingConsent(request) {
	return request.cookies.get(COOKIE_CONSENT_COOKIE)?.value === "declined";
}
function isCookieConsent(value) {
	return value === "accepted" || value === "declined";
}
/** Parse consent from a Cookie header / `document.cookie` string. */
function parseCookieConsentValue(cookieHeader) {
	if (!cookieHeader) return null;
	for (const part of cookieHeader.split(";")) {
		const eq = part.indexOf("=");
		if (eq < 0) continue;
		if (part.slice(0, eq).trim() !== "pencil-cookie-consent") continue;
		const value = part.slice(eq + 1).trim();
		if (isCookieConsent(value)) return value;
	}
	return null;
}
function readCookieConsentFromDocument() {
	if (typeof document === "undefined") return null;
	return parseCookieConsentValue(document.cookie);
}
function readCookieConsentFromStorage() {
	if (typeof window === "undefined") return null;
	try {
		const value = localStorage.getItem(COOKIE_CONSENT_STORAGE_KEY);
		if (isCookieConsent(value)) return value;
	} catch {}
	return null;
}
/**
* Prefer the shared Domain cookie over host-local storage so Decline on
* docs.pen.dev is not overwritten by a stale Accept in www localStorage.
* Migrates storage-only legacy choices into the cookie when none exists.
*/
function chooseCookieConsent(fromCookie, fromStorage) {
	if (fromCookie) return {
		consent: fromCookie,
		...fromStorage !== fromCookie ? { alignStorage: fromCookie } : {}
	};
	if (fromStorage) return {
		consent: fromStorage,
		migrateToCookie: fromStorage
	};
	return { consent: null };
}
function writeStorageConsent(value) {
	try {
		localStorage.setItem(COOKIE_CONSENT_STORAGE_KEY, value);
	} catch {}
}
function writeConsentCookieClient(value) {
	if (typeof document === "undefined") return;
	const secure = window.location.protocol === "https:" ? "; Secure" : "";
	const domain = marketingConsentCookieDomain(window.location.hostname);
	const domainAttr = domain ? `; Domain=${domain}` : "";
	document.cookie = `${COOKIE_CONSENT_COOKIE}=${value}; Path=/; Max-Age=${COOKIE_CONSENT_MAX_AGE_SECS}; SameSite=Lax${secure}${domainAttr}`;
	if (domain) document.cookie = `${COOKIE_CONSENT_COOKIE}=; Path=/; Max-Age=0; SameSite=Lax${secure}`;
}
/**
* Resolve consent with the shared cookie as source of truth, aligning
* host-local storage (and migrating legacy storage-only values).
*/
function resolveCookieConsent() {
	const decision = chooseCookieConsent(readCookieConsentFromDocument(), readCookieConsentFromStorage());
	if (decision.migrateToCookie) writeConsentCookieClient(decision.migrateToCookie);
	if (decision.alignStorage) writeStorageConsent(decision.alignStorage);
	return decision.consent;
}
/** UI status after resolving cookie vs storage, then the visitor's region. */
function cookieConsentStatusFromStorage() {
	const consent = resolveCookieConsent();
	if (consent != null) return consent;
	return isMarketingConsentImplied() ? "accepted" : "pending";
}
function writeCookieConsent(value) {
	writeStorageConsent(value);
	writeConsentCookieClient(value);
	window.dispatchEvent(new Event(COOKIE_CONSENT_CHANGE_EVENT));
}
//#endregion
export { COOKIE_CONSENT_CHANGE_EVENT, COOKIE_CONSENT_COOKIE, COOKIE_CONSENT_MAX_AGE_SECS, COOKIE_CONSENT_STORAGE_KEY, chooseCookieConsent, cookieConsentStatusFromStorage, hasAcceptedMarketingConsent, hasDeclinedMarketingConsent, hasExplicitAcceptedMarketingConsent, isMarketingConsentImplied, isMarketingCookieHost, marketingConsentCookieDomain, parseCookieConsentValue, readCookieConsentFromDocument, readCookieConsentFromStorage, resolveCookieConsent, setCountryCookie, writeCookieConsent };

//# sourceMappingURL=cookie-consent.mjs.map