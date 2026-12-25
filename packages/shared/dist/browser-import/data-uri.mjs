import { bytesFromBase64 } from "../base64.mjs";
import { getFirstCSSURL, splitCSSArguments } from "./css-url.mjs";
//#region src/browser-import/data-uri.ts
/**
* Decode a `data:` URI (base64 or percent-encoded) into its bytes + MIME type.
* Returns undefined for anything that isn't a decodable `data:` URI.
*
* For non-base64 payloads a literal `%` that isn't a valid escape (e.g.
* `width='100%'` in an un-encoded `data:image/svg+xml`) falls back to the raw
* payload rather than failing.
*/
function decodeDataUri(url) {
	if (!url.startsWith("data:")) return;
	const comma = url.indexOf(",");
	if (comma < 0) return;
	const meta = url.slice(0, comma);
	const payload = url.slice(comma + 1);
	const mime = meta.slice(5).split(";")[0];
	if (/;base64/i.test(meta)) try {
		return {
			bytes: bytesFromBase64(payload),
			mime
		};
	} catch {
		return;
	}
	let text;
	try {
		text = decodeURIComponent(payload);
	} catch {
		text = payload;
	}
	return {
		bytes: new TextEncoder().encode(text),
		mime
	};
}
function decodeDataUriText(url) {
	const decoded = decodeDataUri(url);
	return decoded ? new TextDecoder().decode(decoded.bytes) : void 0;
}
function isSvgUrl(url) {
	if (url.startsWith("data:")) return url.startsWith("data:image/svg+xml");
	return url.split(/[?#]/)[0].toLowerCase().endsWith(".svg");
}
/** Image format for a MIME type (undefined if unrecognized). */
function imageFormatFromMime(mime) {
	switch (mime.split(";")[0].trim().toLowerCase()) {
		case "image/png": return "png";
		case "image/jpeg":
		case "image/jpg": return "jpg";
		case "image/gif": return "gif";
		case "image/webp": return "webp";
		case "image/svg+xml": return "svg";
		case "image/avif": return "avif";
		case "image/bmp": return "bmp";
		case "image/x-icon":
		case "image/vnd.microsoft.icon": return "ico";
		default: return;
	}
}
/** Font format for a MIME type (undefined if unrecognized). */
function fontFormatFromMime(mime) {
	switch (mime.split(";")[0].trim().toLowerCase()) {
		case "font/woff2":
		case "application/font-woff2": return "woff2";
		case "font/woff":
		case "application/font-woff":
		case "application/x-font-woff": return "woff";
		case "font/ttf":
		case "font/truetype":
		case "application/x-font-ttf":
		case "application/x-font-truetype":
		case "application/font-sfnt": return "ttf";
		case "font/otf":
		case "font/opentype":
		case "application/x-font-otf":
		case "application/x-font-opentype":
		case "application/vnd.ms-opentype": return "otf";
		default: return;
	}
}
function parseFontSources(src) {
	const sources = [];
	for (const part of splitCSSArguments(src)) {
		if (!part.includes("url(")) continue;
		const url = getFirstCSSURL(part);
		if (!url) continue;
		const format = part.match(/format\(\s*(['"]?)([^'")]+)\1\s*\)/i)?.[2]?.toLowerCase().trim();
		sources.push({
			url,
			format
		});
	}
	return sources;
}
const FONT_FORMAT_RANK = {
	woff2: 0,
	woff: 1,
	ttf: 2,
	otf: 3
};
const FONT_EXT_BY_FORMAT = /* @__PURE__ */ new Map([
	["woff2", "woff2"],
	["woff2-variations", "woff2"],
	["woff", "woff"],
	["woff-variations", "woff"],
	["truetype", "ttf"],
	["truetype-variations", "ttf"],
	["ttf", "ttf"],
	["opentype", "otf"],
	["opentype-variations", "otf"],
	["otf", "otf"]
]);
/** Font format for a CSS `format()` hint (undefined if unrecognized). */
function fontFormatFromCssFormat(format) {
	return format === void 0 ? void 0 : FONT_EXT_BY_FORMAT.get(format.toLowerCase().trim());
}
const UNSUPPORTED_FONT_MIMES = /* @__PURE__ */ new Set(["application/vnd.ms-fontobject", "image/svg+xml"]);
function canUseFontSource(source) {
	if (fontSourceFormat(source) !== void 0) return true;
	if (source.format !== void 0) return false;
	if (source.url.startsWith("data:")) {
		const mime = source.url.slice(5).split(/[;,]/)[0].toLowerCase();
		return !UNSUPPORTED_FONT_MIMES.has(mime);
	}
	const path = source.url.split(/[?#]/)[0];
	return !path.slice(path.lastIndexOf("/") + 1).includes(".");
}
/** Detect a font file extension from a source. */
function fontSourceFormat(source) {
	const hinted = source.format && FONT_EXT_BY_FORMAT.get(source.format);
	if (hinted) return hinted;
	if (source.url.startsWith("data:")) {
		const ext = fontFormatFromMime(source.url.slice(5).split(/[;,]/)[0].toLowerCase());
		if (ext) return ext;
	}
	const ext = source.url.split(/[?#]/)[0].toLowerCase().match(/\.(woff2|woff|ttf|otf)$/);
	return ext ? FONT_EXT_BY_FORMAT.get(ext[1]) : void 0;
}
function fontSourceRank(source) {
	const ext = fontSourceFormat(source);
	return ext !== void 0 ? FONT_FORMAT_RANK[ext] : Number.POSITIVE_INFINITY;
}
/**
* Pick the single most broadly useful source from a CSS `@font-face` `src`
* value (woff2 > woff > ttf > otf). Downloaders and the DOM importer must
* agree on this choice so pre-downloaded font URLs match up.
*/
function pickBestFontSource(src) {
	const sources = parseFontSources(src).filter(canUseFontSource);
	if (sources.length === 0) return void 0;
	return sources.reduce((a, b) => fontSourceRank(b) < fontSourceRank(a) ? b : a);
}
//#endregion
export { decodeDataUri, decodeDataUriText, fontFormatFromCssFormat, fontFormatFromMime, fontSourceFormat, imageFormatFromMime, isSvgUrl, pickBestFontSource };

//# sourceMappingURL=data-uri.mjs.map