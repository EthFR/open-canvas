import { t as page_api_iife_default } from "./page-api.iife-0uNALMMw.mjs";
import { BROWSER_IMPORT_FONT_FORMATS, BROWSER_IMPORT_IMAGE_FORMATS, CSS_COLOR_FILTER_NAMES, backgroundUrlLayerStyle, cropSvgSpriteMarkup, cssBackgroundBounds, decodeDataUri, decodeDataUriText, detectFileType, fontFormatFromCssFormat, fontFormatFromMime, getAgentCursorGeometry, getFirstCSSURL, imageFormatFromMime, isSvgUrl, parseCssFilterFunctions, pickBestFontSource, splitCSSArguments, svgImageHrefs, svgRootIntrinsicSize } from "@ha/shared";
import "@ha/shared/agent-cursor";
import "@ha/shared/agent-flash";
import "@ha/shared/browser-import/colors";
import { bytesFromBase64, bytesToBase64 } from "@ha/shared/base64";
import { isKnownFontFamily } from "@ha/fonts";
//#region src/snapshot-nodes.ts
function forEachSnapshotNode(root, fn) {
	fn(root);
	for (const child of root.children ?? []) forEachSnapshotNode(child, fn);
}
//#endregion
//#region src/embed-thumbnails.ts
function vimeoOEmbedUrl(embedSrc) {
	try {
		const id = new URL(embedSrc).pathname.match(/\/video\/(\d+)/)?.[1];
		return id ? `https://vimeo.com/api/oembed.json?url=${encodeURIComponent(`https://vimeo.com/${id}`)}` : void 0;
	} catch {
		return;
	}
}
/**
* Resolve cross-origin `<iframe>` embed posters (Vimeo oEmbed, etc.) into
* `imageSrc`. Iframes are not compositor-screenshotted — stacked overlays (sticky
* headers, hero text) would paint into the capture region.
*/
async function resolveEmbedThumbnails(snapshot, fetchThumbnailUrl, concurrency = 6) {
	const targets = [];
	forEachSnapshotNode(snapshot.root, (node) => {
		if (node.embedSrc && !node.imageSrc) targets.push(node);
	});
	let next = 0;
	const worker = async () => {
		while (next < targets.length) {
			const node = targets[next++];
			const thumb = await fetchThumbnailUrl(node.embedSrc);
			if (thumb) node.imageSrc = thumb;
		}
	};
	await Promise.all(Array.from({ length: Math.min(concurrency, targets.length) }, worker));
}
//#endregion
//#region src/svg-detector.ts
const DETECT_HEAD = 2048;
function looksLikeSvgText(text) {
	let head = text.slice(0, DETECT_HEAD).replace(/^\uFEFF/, "").trimStart();
	for (;;) if (head.startsWith("<?")) {
		const end = head.indexOf("?>");
		if (end < 0) return false;
		head = head.slice(end + 2).trimStart();
	} else if (head.startsWith("<!--")) {
		const end = head.indexOf("-->");
		if (end < 0) return false;
		head = head.slice(end + 3).trimStart();
	} else if (/^<!doctype/i.test(head)) {
		const end = head.indexOf(">");
		if (end < 0) return false;
		head = head.slice(end + 1).trimStart();
	} else break;
	return /^<svg[\s/>]/i.test(head);
}
function looksLikeSvgBytes(bytes) {
	return looksLikeSvgText(new TextDecoder().decode(bytes.subarray(0, Math.min(bytes.length, DETECT_HEAD))));
}
//#endregion
//#region src/inline-svg-images.ts
/**
* Inline `data:` SVG `imageSrc` values (e.g. `<video poster>` data URIs) as
* `svgSource` so the importer vectorizes them — Skia cannot render SVG image
* fills, and asset collection deliberately skips `data:` URIs. `imageSrc` is
* kept as the fallback when vectorization fails.
*/
function inlineSvgDataUriImages(snapshot) {
	forEachSnapshotNode(snapshot.root, (node) => {
		if (!node.imageSrc?.startsWith("data:") || node.svgSource || !isSvgUrl(node.imageSrc)) return;
		const markup = decodeDataUriText(node.imageSrc);
		if (markup && looksLikeSvgText(markup)) node.svgSource = markup;
	});
}
//#endregion
//#region src/mask-vectors.ts
/**
* Fetch `mask-image` URLs the crawler could not read in-page (CORS/CSP) and
* inline vector masks as `svgSource`. Prefer vector masks; raster or failed
* masks keep their screenshot fallback. Fetching is the host's: it must
* bypass the page's CORS/CSP.
*/
async function resolveMaskVectors(snapshot, fetchSvgMarkup, concurrency = 6) {
	const byUrl = /* @__PURE__ */ new Map();
	forEachSnapshotNode(snapshot.root, (node) => {
		if (node.maskSrc && !node.svgSource) {
			const nodes = byUrl.get(node.maskSrc);
			if (nodes) nodes.push(node);
			else byUrl.set(node.maskSrc, [node]);
		}
	});
	const entries = [...byUrl];
	let next = 0;
	const worker = async () => {
		while (next < entries.length) {
			const [url, nodes] = entries[next++];
			const markup = await fetchSvgMarkup(url);
			if (!markup || !looksLikeSvgText(markup)) continue;
			for (const node of nodes) {
				node.svgSource = markup;
				delete node.captureRect;
				delete node.rasterize;
			}
		}
	};
	await Promise.all(Array.from({ length: Math.min(concurrency, entries.length) }, worker));
}
//#endregion
//#region src/dom-agent-overlay.ts
/** Marks every overlay root so captures can hide the whole set at once. */
const DOM_AGENT_ATTRIBUTE = "data-pencil-agent";
//#endregion
//#region src/spacing-label.ts
let SpacingLabelKind = /* @__PURE__ */ function(SpacingLabelKind) {
	SpacingLabelKind[SpacingLabelKind["Padding"] = 0] = "Padding";
	SpacingLabelKind[SpacingLabelKind["Margin"] = 1] = "Margin";
	SpacingLabelKind[SpacingLabelKind["Gap"] = 2] = "Gap";
	return SpacingLabelKind;
}({});
const SPACING_LABEL_ATTRIBUTE = "data-pencil-spacing-label";
const MAX_SPACING_LABELS = 16;
function spacingLabelBackground(kind) {
	switch (kind) {
		case 0: return "#45a327";
		case 1: return "#e78918";
		case 2: return "#b03ddb";
		default: throw new Error(`Unknown spacing label kind ${kind}`);
	}
}
//#endregion
//#region src/dom-picker.ts
const DOM_PICKER_OVERLAY_BINDING = "__penPickerOverlayChanged";
//#endregion
//#region src/page-api-source.ts
const argList = (args) => args.map((value) => JSON.stringify(value) ?? "null").join(", ");
function pageApiCall(method, ...args) {
	return `window.__pencil.${method}(${argList(args)})`;
}
function pageApiNotify(method, ...args) {
	return `window.__pencil && void window.__pencil.${method}(${argList(args)})`;
}
function pageApiQuery(method, ...args) {
	return `window.__pencil ? window.__pencil.${method}(${argList(args)}) : null`;
}
function pickerCall(method, ...args) {
	return `window.__pencil.picker.${method}(${argList(args)})`;
}
function pickerNotify(method, ...args) {
	return `window.__pencil && window.__pencil.picker && ${pickerCall(method, ...args)}`;
}
function pickerQuery(method, ...args) {
	return `window.__pencil && window.__pencil.picker ? ${pickerCall(method, ...args)} : null`;
}
function agentNotify(method, ...args) {
	return `window.__pencil && window.__pencil.agent.${method}(${argList(args)})`;
}
function buildSelectBySelectorCall(selector) {
	return `window.__pencil ? window.__pencil.resetPicker().selectBySelector(${JSON.stringify(selector)}) : null`;
}
function buildHoverBySelectorCall(selector) {
	return `window.__pencil && void (window.__pencil.picker || window.__pencil.resetPicker()).hoverBySelector(${JSON.stringify(selector)})`;
}
function buildAgentPresenceCall(options) {
	return agentNotify("applyPresence", {
		zoom: options.pageZoom && options.pageZoom > 0 ? options.pageZoom : 1,
		cursor: options.cursorSizePx ? {
			selector: options.selector,
			color: options.color,
			label: options.label,
			detail: options.detail,
			geometry: getAgentCursorGeometry(options.cursorSizePx)
		} : null,
		flash: {
			selector: options.selector,
			color: options.color,
			longHold: options.longHold
		}
	});
}
//#endregion
//#region src/page-capture.ts
/**
* Decode image bytes with the page's Chromium renderer (which handles
* AVIF/HEIC/ICO and anything else Blink decodes) and re-encode as PNG.
*/
async function decodeImage(options) {
	try {
		const array = bytesFromBase64(options.bytes);
		const blob = new Blob([array], { type: options.mime });
		const bitmap = await createImageBitmap(blob);
		const canvas = new OffscreenCanvas(bitmap.width, bitmap.height);
		const ctx = canvas.getContext("2d");
		if (!ctx) throw new Error("2d context unavailable");
		ctx.drawImage(bitmap, 0, 0);
		const encoded = await canvas.convertToBlob({ type: "image/png" });
		const out = new Uint8Array(await encoded.arrayBuffer());
		return {
			width: bitmap.width,
			height: bitmap.height,
			png: bytesToBase64(out)
		};
	} catch (error) {
		return { error: String(error) };
	}
}
const openImages = /* @__PURE__ */ new Map();
let nextImageId = 1;
function imageLoaded(image) {
	if (image.complete) return Promise.resolve();
	return new Promise((resolve, reject) => {
		image.addEventListener("load", () => resolve(), { once: true });
		image.addEventListener("error", () => reject(/* @__PURE__ */ new Error("The image failed to load.")), { once: true });
	});
}
/**
* Decode image bytes into an `<img>` (unlike `createImageBitmap` this handles
* SVG) and keep it alive for `renderImageTile` until `closeImage`. The bytes
* cross into this context once; tile renders reference the image by id.
*/
async function openImage(options) {
	const blob = new Blob([bytesFromBase64(options.bytes)], { type: options.mime });
	const url = URL.createObjectURL(blob);
	try {
		const image = new Image();
		image.src = url;
		await imageLoaded(image);
		const width = image.naturalWidth;
		const height = image.naturalHeight;
		if (!(width > 0) || !(height > 0)) throw new Error("The image has no intrinsic size.");
		const id = nextImageId++;
		openImages.set(id, {
			image,
			url
		});
		return {
			id,
			width,
			height
		};
	} catch (error) {
		URL.revokeObjectURL(url);
		return { error: String(error) };
	}
}
async function renderImageTile(options, targetDocument = document) {
	try {
		const entry = openImages.get(options.id);
		if (!entry) throw new Error("The image handle is not open.");
		const crop = options.crop;
		const width = Math.max(1, Math.round(crop.width));
		const height = Math.max(1, Math.round(crop.height));
		const canvas = targetDocument.createElement("canvas");
		canvas.width = width;
		canvas.height = height;
		const context = canvas.getContext("2d");
		if (!context) throw new Error("Canvas 2D is unavailable.");
		if (options.filter) context.filter = options.filter;
		context.drawImage(entry.image, crop.x, crop.y, crop.width, crop.height, 0, 0, width, height);
		const png = await new Promise((resolve, reject) => {
			canvas.toBlob((encoded) => encoded ? resolve(encoded) : reject(/* @__PURE__ */ new Error("PNG encoding failed.")), "image/png");
		});
		return { png: bytesToBase64(new Uint8Array(await png.arrayBuffer())) };
	} catch (error) {
		return { error: String(error) };
	}
}
function closeImage(options) {
	const entry = openImages.get(options.id);
	if (entry) {
		openImages.delete(options.id);
		URL.revokeObjectURL(entry.url);
	}
}
/**
* Inline `<use>` references in standalone SVG markup, resolving external
* sprite-sheet hrefs against the fetched `sprites` texts. Returns the input
* markup unchanged when expansion fails.
*/
function expandSvgUsesInMarkup(markup, sprites, baseUrl) {
	try {
		const spriteDocs = /* @__PURE__ */ new Map();
		for (const [url, text] of sprites) try {
			const parsed = new DOMParser().parseFromString(text, "image/svg+xml");
			if (parsed.documentElement) spriteDocs.set(url, parsed);
		} catch {}
		const doc = new DOMParser().parseFromString(markup, "image/svg+xml");
		const root = doc.documentElement;
		if (!root || String(root.nodeName).toLowerCase() !== "svg") return markup;
		const resolveTarget = (href) => {
			if (href.startsWith("#")) return root.querySelector(href) || doc.getElementById(href.slice(1));
			const hash = href.indexOf("#");
			if (hash < 0 || !baseUrl) return null;
			try {
				const url = new URL(href.slice(0, hash), baseUrl).href;
				const id = decodeURIComponent(href.slice(hash + 1));
				const sprite = spriteDocs.get(url);
				return sprite ? sprite.getElementById(id) : null;
			} catch {
				return null;
			}
		};
		const copyUseAttributes = (use, el) => {
			for (const attr of [...use.attributes]) {
				if (attr.name === "href" || attr.name.endsWith(":href")) continue;
				el.setAttribute(attr.name, attr.value);
			}
		};
		for (let pass = 0; pass < 8; pass++) {
			const uses = [...root.querySelectorAll("use")];
			if (uses.length === 0) break;
			let expanded = 0;
			for (const use of uses) {
				const href = use.getAttribute("href") || use.getAttributeNS("http://www.w3.org/1999/xlink", "href") || "";
				if (!href) continue;
				const target = resolveTarget(href);
				if (!target || target === use || target.contains(use)) continue;
				const tag = target.localName.toLowerCase();
				const viewBox = target.getAttribute("viewBox");
				if ((tag === "symbol" || tag === "svg") && viewBox) {
					const nested = doc.createElementNS("http://www.w3.org/2000/svg", "svg");
					nested.setAttribute("viewBox", viewBox);
					copyUseAttributes(use, nested);
					const aspect = target.getAttribute("preserveAspectRatio");
					if (aspect) nested.setAttribute("preserveAspectRatio", aspect);
					for (const child of target.childNodes) nested.appendChild(child.cloneNode(true));
					use.replaceWith(nested);
				} else if (tag === "g" || tag === "svg" || tag === "symbol" || tag === "a" || tag === "defs") {
					const group = doc.createElementNS("http://www.w3.org/2000/svg", "g");
					copyUseAttributes(use, group);
					for (const child of target.childNodes) group.appendChild(child.cloneNode(true));
					use.replaceWith(group);
				} else {
					const leaf = target.cloneNode(true);
					if (leaf instanceof Element) {
						leaf.removeAttribute("id");
						copyUseAttributes(use, leaf);
					}
					use.replaceWith(leaf);
				}
				expanded++;
			}
			if (expanded === 0) break;
		}
		for (const use of [...root.querySelectorAll("use")]) use.remove();
		if (!root.getAttribute("xmlns")) root.setAttribute("xmlns", "http://www.w3.org/2000/svg");
		return new XMLSerializer().serializeToString(root);
	} catch {
		return markup;
	}
}
//#endregion
//#region src/remote-assets.ts
const FETCH_TIMEOUT_MS = 15e3;
const FETCH_CONCURRENCY = 6;
function fontAssetName(face) {
	const slug = (value, fallback) => value?.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "") || fallback;
	return [
		slug(face.family, "font"),
		slug(face.weight, "400"),
		slug(face.style, "normal")
	].join("-");
}
function absoluteHttpUrl(rawUrl, baseUrl) {
	try {
		const url = new URL(rawUrl, baseUrl);
		return url.protocol === "http:" || url.protocol === "https:" ? url.href : void 0;
	} catch {
		return;
	}
}
function collectBrowserImportAssetReferences(snapshot) {
	const imagesByUrl = /* @__PURE__ */ new Map();
	const fontsByUrl = /* @__PURE__ */ new Map();
	let unsupportedFonts = 0;
	let unsupportedImages = 0;
	const addImage = (rawUrl, node, background = false) => {
		if (rawUrl.startsWith("data:")) return;
		const url = absoluteHttpUrl(rawUrl, snapshot.url);
		if (!url) {
			unsupportedImages++;
			return;
		}
		let reference = imagesByUrl.get(url);
		if (!reference) {
			reference = {
				backgroundNodes: /* @__PURE__ */ new Set(),
				imageNodes: /* @__PURE__ */ new Set(),
				url
			};
			imagesByUrl.set(url, reference);
		}
		if (background) reference.backgroundNodes.add(node);
		else reference.imageNodes.add(node);
	};
	const visit = (node) => {
		if (node.imageSrc) addImage(node.imageSrc, node);
		if (node.svgSource?.includes("<image")) {
			for (const url of svgImageHrefs(node.svgSource)) if (!isSvgUrl(url)) addImage(url, node);
		}
		const image = node.style.backgroundImage;
		if (image && image !== "none") for (const layer of splitCSSArguments(image)) {
			if (layer === "none" || layer.includes("gradient(")) continue;
			const url = layer.includes("url(") ? getFirstCSSURL(layer) : void 0;
			if (url) addImage(url, node, true);
		}
		for (const child of node.children) visit(child);
	};
	visit(snapshot.root);
	for (const face of snapshot.fontFaces ?? []) {
		const best = pickBestFontSource(face.src);
		if (!best || isKnownFontFamily(face.family)) continue;
		const url = best.url.startsWith("data:") ? best.url : absoluteHttpUrl(best.url, snapshot.url);
		if (!url) {
			unsupportedFonts++;
			continue;
		}
		if (!fontsByUrl.has(url)) fontsByUrl.set(url, {
			cssFormat: best.format,
			name: fontAssetName(face),
			url
		});
	}
	return {
		fonts: [...fontsByUrl.values()],
		images: [...imagesByUrl.values()],
		unsupportedFonts,
		unsupportedImages
	};
}
function urlPathExtension(url) {
	try {
		return new URL(url).pathname.match(/\.([a-z0-9]+)$/i)?.[1].toLowerCase();
	} catch {
		return;
	}
}
function asImageFormat(value) {
	const canonical = value === "jpeg" ? "jpg" : value;
	return canonical !== void 0 && BROWSER_IMPORT_IMAGE_FORMATS.has(canonical) ? canonical : void 0;
}
function fontFormatFromUrl(url) {
	const extension = urlPathExtension(url);
	return extension !== void 0 && BROWSER_IMPORT_FONT_FORMATS.has(extension) ? extension : void 0;
}
function fontFormatFromBytes(bytes) {
	if (bytes.length < 4) return;
	const signature = String.fromCharCode(...bytes.subarray(0, 4));
	if (signature === "wOF2") return "woff2";
	if (signature === "wOFF") return "woff";
	if (signature === "OTTO") return "otf";
	if (signature === "true" || bytes[0] === 0 && bytes[1] === 1 && bytes[2] === 0 && bytes[3] === 0) return "ttf";
}
async function downloadAsset(url, fetchImpl, maxBytes) {
	const failed = (error) => ({
		error,
		success: false,
		url
	});
	if (url.startsWith("data:")) {
		const decoded = decodeDataUri(url);
		if (!decoded) return failed("Invalid data URI.");
		if (decoded.bytes.byteLength > maxBytes) return failed("Asset is too large.");
		if (decoded.bytes.byteLength === 0) return failed("Asset response is empty.");
		return {
			bytes: decoded.bytes,
			contentType: decoded.mime,
			href: url,
			success: true
		};
	}
	let parsed;
	try {
		parsed = new URL(url);
	} catch {
		return failed("Invalid URL.");
	}
	if (parsed.protocol !== "http:" && parsed.protocol !== "https:") return failed("Only HTTP(S) assets can be downloaded.");
	let response;
	try {
		response = await fetchImpl(parsed.href, {
			redirect: "follow",
			signal: AbortSignal.timeout(FETCH_TIMEOUT_MS)
		});
	} catch (error) {
		return failed(error instanceof Error ? error.message : "Download failed.");
	}
	if (!response.ok) return failed(`HTTP ${response.status}.`);
	if (Number(response.headers.get("content-length")) > maxBytes) return failed("Asset is too large.");
	let fileContents;
	try {
		fileContents = await response.arrayBuffer();
	} catch (error) {
		return failed(error instanceof Error ? error.message : "Could not read response.");
	}
	if (fileContents.byteLength > maxBytes) return failed("Asset is too large.");
	if (fileContents.byteLength === 0) return failed("Asset response is empty.");
	return {
		bytes: new Uint8Array(fileContents),
		contentType: response.headers.get("content-type") ?? "",
		href: parsed.href,
		success: true
	};
}
async function fetchImageAsset(asset, fetchImpl, maxBytes) {
	const downloaded = await downloadAsset(asset.url, fetchImpl, maxBytes);
	if (!downloaded.success) return downloaded;
	const { bytes, contentType, href } = downloaded;
	let format = asImageFormat(detectFileType(bytes)?.ext) || imageFormatFromMime(contentType) || asImageFormat(urlPathExtension(href));
	if ((!format || format === "png") && looksLikeSvgBytes(bytes)) format = "svg";
	if (!format) return {
		error: "Response is not a supported image.",
		success: false,
		url: asset.url
	};
	return {
		fileContents: bytes.buffer,
		format,
		success: true,
		url: asset.url
	};
}
async function fetchFontAsset(asset, fetchImpl, maxBytes) {
	const downloaded = await downloadAsset(asset.url, fetchImpl, maxBytes);
	if (!downloaded.success) return downloaded;
	const { bytes, contentType, href } = downloaded;
	const format = fontFormatFromBytes(bytes) ?? fontFormatFromMime(contentType) ?? fontFormatFromUrl(href) ?? fontFormatFromCssFormat(asset.cssFormat);
	if (!format || contentType.toLowerCase().startsWith("text/html")) return {
		error: "Response is not a supported font.",
		success: false,
		url: asset.url
	};
	return {
		fileContents: bytes.buffer,
		format,
		name: asset.name,
		success: true,
		url: asset.url
	};
}
async function fetchBrowserImportAssets(request, fetchImpl = fetch, options = {}) {
	const maxBytes = options.maxBytes ?? Number.POSITIVE_INFINITY;
	const images = request.images;
	const fonts = request.fonts;
	const results = {
		fonts: new Array(fonts.length),
		images: new Array(images.length)
	};
	const tasks = [...images.map((asset, index) => ({
		index,
		out: results.images,
		run: () => fetchImageAsset(asset, fetchImpl, maxBytes)
	})), ...fonts.map((asset, index) => ({
		index,
		out: results.fonts,
		run: () => fetchFontAsset(asset, fetchImpl, maxBytes)
	}))];
	let next = 0;
	let totalBytes = 0;
	const worker = async () => {
		while (next < tasks.length) {
			const task = tasks[next++];
			const result = await task.run();
			const byteLength = result.success ? result.fileContents.byteLength : 0;
			if (result.success && totalBytes + byteLength > maxBytes) task.out[task.index] = {
				error: "Combined browser import assets are too large.",
				success: false,
				url: result.url
			};
			else {
				totalBytes += byteLength;
				task.out[task.index] = result;
			}
		}
	};
	await Promise.all(Array.from({ length: Math.min(FETCH_CONCURRENCY, tasks.length) }, worker));
	return results;
}
async function resolveBrowserImportAssets(snapshot, fetchImpl = fetch, options = {}) {
	const references = collectBrowserImportAssetReferences(snapshot);
	const results = await fetchBrowserImportAssets({
		fonts: references.fonts.map(({ cssFormat, name, url }) => ({
			cssFormat,
			name,
			url
		})),
		images: references.images.map(({ url }) => ({ url }))
	}, fetchImpl, options);
	return {
		fonts: references.fonts.map((reference, i) => ({
			...reference,
			...results.fonts[i]
		})),
		images: references.images.map((reference, i) => ({
			...reference,
			...results.images[i]
		})),
		unsupportedFonts: references.unsupportedFonts,
		unsupportedImages: references.unsupportedImages
	};
}
//#endregion
//#region src/sprite-extraction.ts
function hasSvgTableInvert(filter) {
	return !!(filter && /tableValues\s*=\s*(['"])1(?:\s+|,)0\1/i.test(filter) && /feFunc[RGB]/i.test(filter));
}
function bakedColorFilterFragment(filter) {
	const functions = parseCssFilterFunctions(filter).filter((fn) => CSS_COLOR_FILTER_NAMES.has(fn.name)).map((fn) => fn.raw);
	if (functions.length > 0) return functions.join(" ");
	return hasSvgTableInvert(filter) ? "invert(100%)" : "";
}
function stripCssColorFilters(filter) {
	const parts = parseCssFilterFunctions(filter).filter((fn) => !CSS_COLOR_FILTER_NAMES.has(fn.name) && !(fn.name === "url" && hasSvgTableInvert(fn.raw))).map((fn) => fn.raw);
	return parts.length > 0 ? parts.join(" ") : "none";
}
/**
* CSS box size in the page's authored space. Rects are measured after
* `transform: scale(...)` while `background-size`/`background-position` stay
* authored, so a sprite window resolved against the raw rect picks the wrong
* tile. Runs before the import rescales styles into the measured space.
*/
function authoredBoxSize(node) {
	const scale = node.styleScale && node.styleScale > 0 ? node.styleScale : 1;
	return {
		width: node.rect.w / scale,
		height: node.rect.h / scale
	};
}
function applySvgSpriteTile(node, tileMarkup, rasterFallbackKey) {
	node.svgSource = tileMarkup;
	if (rasterFallbackKey) node.imageSrc = rasterFallbackKey;
	if (node.style) node.style.backgroundImage = "none";
	if (rasterFallbackKey && !node.children?.length && node.isTextLeaf) {
		delete node.text;
		delete node.isTextLeaf;
	}
}
function applyRasterSpriteTile(node, key) {
	if (!node.children?.length) {
		node.imageSrc = key;
		delete node.svgSource;
		if (node.style) node.style.backgroundImage = "none";
		if (node.isTextLeaf) {
			delete node.text;
			delete node.isTextLeaf;
		}
	} else if (node.style) {
		node.style.backgroundImage = `url("${key}")`;
		node.style.backgroundSize = "100% 100%";
		node.style.backgroundPosition = "0% 0%";
		node.style.backgroundRepeat = "no-repeat";
		delete node.svgSource;
	}
}
function groupBounds(nodes, intrinsic) {
	const byCropKey = /* @__PURE__ */ new Map();
	for (const node of nodes) {
		const crop = cssBackgroundBounds(authoredBoxSize(node), node.style ?? {}, intrinsic);
		if (!crop) continue;
		const key = `${crop.x},${crop.y},${crop.width},${crop.height}`;
		const group = byCropKey.get(key);
		if (group) group.nodes.push(node);
		else byCropKey.set(key, {
			crop,
			nodes: [node]
		});
	}
	return [...byCropKey.values()];
}
function groupByFilter(nodes) {
	const byFilter = /* @__PURE__ */ new Map();
	for (const node of nodes) {
		const fragment = bakedColorFilterFragment(node.style?.filter) || "";
		const group = byFilter.get(fragment);
		if (group) group.push(node);
		else byFilter.set(fragment, [node]);
	}
	return byFilter;
}
function scaleCrop(crop, from, to) {
	const scaleX = from.width > 0 ? to.width / from.width : 1;
	const scaleY = from.height > 0 ? to.height / from.height : 1;
	return {
		x: crop.x * scaleX,
		y: crop.y * scaleY,
		width: crop.width * scaleX,
		height: crop.height * scaleY
	};
}
const SVG_MIME = "image/svg+xml";
/**
* Inline an SVG asset into the snapshot: sprite-windowed background nodes get
* cropped vector tiles with baked raster fallbacks, content images and the
* remaining childless backgrounds get the whole (or per-node cropped) markup.
* Returns the raster tiles to persist; the SVG itself never ships as a file.
*
* Callers must expand `<use>` references in `bytes` first (the host's
* `expandSvgUses` pass): cropping severs the atlas `<defs>` that same-document
* uses point at, and rasterization cannot load external sheets.
*/
async function extractSvgSprites(reference, bytes, createRasterizer, allocateTileKey) {
	const markup = new TextDecoder().decode(bytes);
	const tiles = [];
	const spriteNodes = /* @__PURE__ */ new Set();
	const candidates = [...reference.backgroundNodes].filter((node) => !node.imageSrc && (!node.svgSource || node.svgSource === markup));
	let rasterizer;
	let rasterizerCreated = false;
	const ensureRasterizer = async () => {
		if (!rasterizerCreated) {
			rasterizerCreated = true;
			rasterizer = await createRasterizer(bytes, SVG_MIME);
		}
		return rasterizer;
	};
	try {
		let intrinsic;
		if (candidates.length > 0) intrinsic = svgRootIntrinsicSize(markup) ?? (await ensureRasterizer())?.intrinsic;
		if (intrinsic) for (const group of groupBounds(candidates, intrinsic)) {
			const tileMarkup = cropSvgSpriteMarkup(markup, group.crop);
			for (const [fragment, nodes] of groupByFilter(group.nodes)) {
				const opened = await ensureRasterizer();
				const tileBytes = opened ? await opened.rasterizeTile(scaleCrop(group.crop, intrinsic, opened.intrinsic), fragment || void 0) : void 0;
				let rasterKey;
				if (tileBytes) {
					rasterKey = allocateTileKey();
					tiles.push({
						bytes: tileBytes,
						key: rasterKey
					});
				}
				for (const node of nodes) if (fragment) {
					if (rasterKey) {
						applyRasterSpriteTile(node, rasterKey);
						if (node.style) node.style.filter = stripCssColorFilters(node.style.filter);
						spriteNodes.add(node);
					} else if (tileMarkup) {
						applySvgSpriteTile(node, tileMarkup);
						spriteNodes.add(node);
					}
				} else if (tileMarkup) {
					applySvgSpriteTile(node, tileMarkup, rasterKey);
					spriteNodes.add(node);
				} else if (rasterKey) {
					applyRasterSpriteTile(node, rasterKey);
					spriteNodes.add(node);
				}
			}
		}
		for (const node of reference.imageNodes) node.svgSource = markup;
		for (const node of reference.backgroundNodes) {
			if (spriteNodes.has(node) || node.imageSrc || node.children?.length) continue;
			if (intrinsic) {
				const crop = cssBackgroundBounds(authoredBoxSize(node), node.style ?? {}, intrinsic);
				const tile = crop ? cropSvgSpriteMarkup(markup, crop) : void 0;
				if (tile) {
					applySvgSpriteTile(node, tile);
					continue;
				}
			}
			node.svgSource = markup;
		}
	} finally {
		rasterizer?.destroy();
	}
	return tiles;
}
/**
* Cut per-node tiles out of a raster sprite atlas (baking color filters into
* the pixels) and rewrite the nodes to reference them. The full asset only
* needs shipping when a content image or an uncropped background still uses
* it.
*/
async function extractRasterSprites(reference, bytes, mime, createRasterizer, allocateTileKey) {
	const tiles = [];
	const spriteNodes = /* @__PURE__ */ new Set();
	const candidates = [...reference.backgroundNodes].filter((node) => !node.imageSrc && !node.svgSource);
	if (candidates.length > 0) {
		const rasterizer = await createRasterizer(bytes, mime);
		if (rasterizer) try {
			const intrinsic = rasterizer.intrinsic;
			for (const group of groupBounds(candidates, intrinsic)) for (const [fragment, nodes] of groupByFilter(group.nodes)) {
				const tileBytes = await rasterizer.rasterizeTile(group.crop, fragment || void 0);
				if (!tileBytes) continue;
				const key = allocateTileKey();
				tiles.push({
					bytes: tileBytes,
					key
				});
				for (const node of nodes) {
					applyRasterSpriteTile(node, key);
					if (fragment && node.style) node.style.filter = stripCssColorFilters(node.style.filter);
					spriteNodes.add(node);
				}
			}
			materializeAutoBackgroundSize([...reference.backgroundNodes], spriteNodes, intrinsic);
		} finally {
			rasterizer.destroy();
		}
	}
	return {
		needsFullAsset: reference.imageNodes.size > 0 || [...reference.backgroundNodes].some((node) => !spriteNodes.has(node)),
		tiles
	};
}
/**
* Rewrite `background-size: auto` to the image's natural pixel size for
* non-sprite, non-repeated backgrounds. The importer needs explicit px to place
* an icon/bullet as a sized child; without it a 5×5 bullet on a wide `li` maps
* to a `fit` image fill and gets scaled up to the whole row.
*/
function materializeAutoBackgroundSize(nodes, spriteNodes, intrinsic) {
	if (!(intrinsic.width > 0) || !(intrinsic.height > 0)) return;
	for (const node of nodes) {
		if (spriteNodes.has(node) || !node.style) continue;
		if (node.imageSrc || node.svgSource) continue;
		if (backgroundUrlLayerStyle(node.style).backgroundRepeat?.toLowerCase() !== "no-repeat") continue;
		const size = (node.style.backgroundSize ?? "auto").trim().toLowerCase();
		if (size === "" || size === "auto" || size === "auto auto") node.style.backgroundSize = `${intrinsic.width}px ${intrinsic.height}px`;
	}
}
//#endregion
//#region src/svg-use-expansion.ts
const SVG_USE_HREF = /<use\b[^>]*\b(?:xlink:)?href\s*=\s*["']([^"']+)["']/gi;
const EXTERNAL_SVG_USE = /(?:xlink:)?href\s*=\s*["'][^"'#\s]+#/i;
function markupHasSvgUse(markup) {
	return /<use\b/i.test(markup);
}
/** Absolute URLs of the sheets referenced by `<use href="sheet.svg#id">`. */
function collectSvgUseSheetUrls(markup, baseUrl) {
	if (!baseUrl) return [];
	const urls = /* @__PURE__ */ new Set();
	for (const [, href] of markup.matchAll(SVG_USE_HREF)) {
		const hash = href.indexOf("#");
		if (hash <= 0 || href.startsWith("data:")) continue;
		try {
			urls.add(new URL(href.slice(0, hash), baseUrl).href);
		} catch {}
	}
	return [...urls];
}
/**
* Fetch the sprite sheets a markup's `<use>`s reference, keyed by absolute
* URL. Fetching is the host's: it must bypass the page's CORS/CSP (desktop
* uses the page session, the extension its host permissions).
*/
async function fetchSvgSpriteSheets(markup, baseUrl, fetchText) {
	const sheets = [];
	await Promise.all(collectSvgUseSheetUrls(markup, baseUrl).map(async (url) => {
		try {
			const text = await fetchText(url);
			if (text) sheets.push([url, text]);
		} catch {}
	}));
	return sheets;
}
/**
* Inline external sprite `<use href="sprite.svg#id">` references in captured
* `svgSource`. The crawler resolves same-document uses itself but cannot fetch
* other documents from the page (CORS/CSP), so those are left for this pass.
*/
async function resolveExternalSvgUses(snapshot, expand, concurrency = 6) {
	const nodes = [];
	forEachSnapshotNode(snapshot.root, (node) => {
		if (node.svgSource && markupHasSvgUse(node.svgSource) && EXTERNAL_SVG_USE.test(node.svgSource)) nodes.push(node);
	});
	let next = 0;
	const worker = async () => {
		while (next < nodes.length) {
			const node = nodes[next++];
			if (node.svgSource) node.svgSource = await expand(node.svgSource);
		}
	};
	await Promise.all(Array.from({ length: Math.min(concurrency, nodes.length) }, worker));
}
//#endregion
export { DOM_AGENT_ATTRIBUTE, DOM_PICKER_OVERLAY_BINDING, MAX_SPACING_LABELS, page_api_iife_default as PAGE_API_SOURCE, SPACING_LABEL_ATTRIBUTE, SpacingLabelKind, absoluteHttpUrl, agentNotify, buildAgentPresenceCall, buildHoverBySelectorCall, buildSelectBySelectorCall, closeImage, collectBrowserImportAssetReferences, collectSvgUseSheetUrls, decodeImage, expandSvgUsesInMarkup, extractRasterSprites, extractSvgSprites, fetchBrowserImportAssets, fetchSvgSpriteSheets, forEachSnapshotNode, inlineSvgDataUriImages, looksLikeSvgBytes, looksLikeSvgText, markupHasSvgUse, openImage, pageApiCall, pageApiNotify, pageApiQuery, pickerCall, pickerNotify, pickerQuery, renderImageTile, resolveBrowserImportAssets, resolveEmbedThumbnails, resolveExternalSvgUses, resolveMaskVectors, spacingLabelBackground, urlPathExtension, vimeoOEmbedUrl };

//# sourceMappingURL=index.mjs.map