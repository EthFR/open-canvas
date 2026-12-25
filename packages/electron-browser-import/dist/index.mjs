import { EventEmitter } from "node:events";
import * as browserInject from "@ha/browser-inject";
import { SpacingLabelKind, extractRasterSprites, extractSvgSprites, looksLikeSvgBytes, resolveBrowserImportAssets, urlPathExtension } from "@ha/browser-inject";
import { BROWSER_IMPORT_IMAGE_FORMATS, Logger, SKIA_IMAGE_FORMATS, browserImportAssetMime, bytesFromBase64, bytesToBase64, decodeDataUri, decodeDataUriText, detectFileType, imageFormatFromMime, isSvgUrl, serializeBrowserImportClipboardData } from "@ha/shared";
//#region src/spacing-labels.ts
const MAX_CANDIDATES = 128;
function quad(path) {
	if (path.length !== 13 || path[0] !== "M" || path[3] !== "L" || path[6] !== "L" || path[9] !== "L" || path[12] !== "Z") return void 0;
	const points = [];
	for (let i = 1; i < 12; i += 3) {
		const x = path[i], y = path[i + 1];
		if (typeof x !== "number" || typeof y !== "number" || !Number.isFinite(x + y)) return void 0;
		points.push({
			x,
			y
		});
	}
	return points;
}
function midpoint(a, b) {
	return {
		x: (a.x + b.x) / 2,
		y: (a.y + b.y) / 2
	};
}
function side(points, index) {
	return midpoint(points[index], points[(index + 1) % 4]);
}
function sides(value) {
	const [top = 0, right = top, bottom = top, left = right] = value?.split(/\s+/).map((part) => Number.parseFloat(part)) ?? [];
	return [
		top,
		right,
		bottom,
		left
	];
}
function trackScale(lines, tracks) {
	for (let i = 0; i < tracks.length; i++) {
		if (tracks[i].computedSize <= 0) continue;
		const start = i * 12;
		const points = [0, 6].map((offset) => ({
			x: (Number(lines[start + offset + 1]) + Number(lines[start + offset + 4])) / 2,
			y: (Number(lines[start + offset + 2]) + Number(lines[start + offset + 5])) / 2
		}));
		const scale = Math.hypot(points[1].x - points[0].x, points[1].y - points[0].y) / tracks[i].computedSize;
		if (Number.isFinite(scale) && scale > 0) return scale;
	}
}
function spacingLabels(highlight, zoom, scroll) {
	const labels = [];
	const paths = new Map(highlight.paths?.map((path) => [path.name, quad(path.path)]));
	const border = paths.get("border");
	const offset = {
		x: 0,
		y: 0
	};
	if (border && scroll) {
		const x = scroll.x / (scroll.width || 1);
		const y = scroll.y / (scroll.height || 1);
		offset.x = (border[1].x - border[0].x) * x + (border[3].x - border[0].x) * y;
		offset.y = (border[1].y - border[0].y) * x + (border[3].y - border[0].y) * y;
	}
	const push = (point, value, kind) => {
		if (labels.length < MAX_CANDIDATES && Number.isFinite(value) && Math.abs(value) >= .005) {
			const gap = kind === SpacingLabelKind.Gap;
			labels.push({
				x: (point.x - (gap ? offset.x : 0)) / zoom,
				y: (point.y - (gap ? offset.y : 0)) / zoom,
				value,
				kind
			});
		}
	};
	for (const [outerName, innerName, values, kind] of [[
		"padding",
		"content",
		sides(highlight.elementInfo?.style?.padding),
		SpacingLabelKind.Padding
	], [
		"margin",
		"border",
		sides(highlight.elementInfo?.style?.margin),
		SpacingLabelKind.Margin
	]]) {
		const outer = paths.get(outerName), inner = paths.get(innerName);
		if (!outer || !inner) continue;
		for (let i = 0; i < 4; i++) push(midpoint(side(outer, i), side(inner, i)), values[i], kind);
	}
	for (const grid of highlight.gridInfo ?? []) for (const [path, edge, scale] of [[
		grid.rowGaps,
		3,
		trackScale(grid.rows, grid.rowTrackSizes)
	], [
		grid.columnGaps,
		0,
		trackScale(grid.columns, grid.columnTrackSizes)
	]]) for (let i = 0; i < path.length && i < 4096 && labels.length < MAX_CANDIDATES; i += 13) {
		const points = quad(path.slice(i, i + 13));
		if (!points) break;
		const a = points[edge], b = points[(edge + 1) % 4];
		push(midpoint(points[0], points[2]), Math.hypot(b.x - a.x, b.y - a.y) / (scale ?? zoom), SpacingLabelKind.Gap);
	}
	for (const flex of highlight.flexInfo ?? []) {
		const lineBounds = [];
		let visited = 0;
		for (const line of flex.lines) {
			let previous;
			let bounds;
			for (const item of line) {
				if (++visited > 256 || labels.length === MAX_CANDIDATES) break;
				const points = quad(item.itemBorder);
				if (!points) continue;
				for (const p of points) if (!bounds) bounds = {
					left: p.x,
					top: p.y,
					right: p.x,
					bottom: p.y
				};
				else {
					bounds.left = Math.min(bounds.left, p.x);
					bounds.right = Math.max(bounds.right, p.x);
					bounds.top = Math.min(bounds.top, p.y);
					bounds.bottom = Math.max(bounds.bottom, p.y);
				}
				if (previous && flex.mainGap > 0) {
					const end = flex.isHorizontalFlow ? flex.isReverse ? 3 : 1 : flex.isReverse ? 0 : 2;
					push(midpoint(side(previous, end), side(points, (end + 2) % 4)), flex.mainGap, SpacingLabelKind.Gap);
				}
				previous = points;
			}
			if (bounds) lineBounds.push(bounds);
			if (visited > 256 || labels.length === MAX_CANDIDATES) break;
		}
		if (flex.crossGap > 0) {
			lineBounds.sort((a, b) => flex.isHorizontalFlow ? a.top - b.top : a.left - b.left);
			for (let i = 1; i < lineBounds.length; i++) {
				const a = lineBounds[i - 1], b = lineBounds[i];
				push(flex.isHorizontalFlow ? {
					x: (Math.max(a.left, b.left) + Math.min(a.right, b.right)) / 2,
					y: (a.bottom + b.top) / 2
				} : {
					x: (a.right + b.left) / 2,
					y: (Math.max(a.top, b.top) + Math.min(a.bottom, b.bottom)) / 2
				}, flex.crossGap, SpacingLabelKind.Gap);
			}
		}
	}
	return labels;
}
//#endregion
//#region src/web-contents.ts
const MAX_CAPTURE_DIMENSION = 16384;
/**
* Attaches the CDP debugger to `wc` on first use and keeps it attached for
* the page's lifetime: DOM node ids and remote object ids the agent holds are
* scoped to the session, and an idle session costs nothing. Electron drops it
* with the webContents. Throws if DevTools is open on the page.
*/
function ensureDebugger(wc) {
	if (!wc.debugger.isAttached()) wc.debugger.attach("1.3");
}
/** Installs the page API unless the page already has it. */
async function ensurePageApi(wc) {
	if (!await wc.mainFrame.executeJavaScript("!!window.__pencil", true).catch(() => false)) await wc.mainFrame.executeJavaScript(browserInject.PAGE_API_SOURCE, true);
}
async function waitForPageRepaint(wc) {
	await wc.mainFrame.executeJavaScript(browserInject.pageApiCall("waitForRepaint"), true).catch(() => {});
}
/**
* Largest CSS-pixel edge a capture can request. The device pixel ratio
* folds in both the display scale factor and the page zoom.
*/
async function maxCaptureCssSize(wc) {
	const dpr = await wc.mainFrame.executeJavaScript(browserInject.pageApiCall("devicePixelRatio"), true).catch(() => void 0);
	return Math.floor(MAX_CAPTURE_DIMENSION / (dpr && dpr > 0 ? dpr : 2));
}
/** Requires an attached debugger — call `ensureDebugger` first. */
async function captureRegion(wc, rect, options = { format: "png" }) {
	const zoom = wc.getZoomFactor();
	const { data } = await wc.debugger.sendCommand("Page.captureScreenshot", {
		...options,
		optimizeForSpeed: true,
		captureBeyondViewport: true,
		clip: {
			x: rect.x * zoom,
			y: rect.y * zoom,
			width: rect.width * zoom,
			height: rect.height * zoom,
			scale: 1 / zoom
		}
	});
	return Buffer.from(bytesFromBase64(data));
}
/** Copy a Buffer into a standalone ArrayBuffer (Buffers share pooled memory). */
function toArrayBuffer(buffer) {
	return buffer.buffer.slice(buffer.byteOffset, buffer.byteOffset + buffer.byteLength);
}
//#endregion
//#region src/native-picker-overlay.ts
const gapColor = {
	r: 127,
	g: 80,
	b: 204,
	a: .3
};
const gapHatch = {
	r: 127,
	g: 80,
	b: 204,
	a: .8
};
const highlightConfig = {
	showInfo: true,
	showAccessibilityInfo: false,
	contentColor: {
		r: 111,
		g: 168,
		b: 220,
		a: .3
	},
	paddingColor: {
		r: 147,
		g: 196,
		b: 125,
		a: .45
	},
	borderColor: {
		r: 255,
		g: 229,
		b: 153,
		a: .6
	},
	marginColor: {
		r: 246,
		g: 178,
		b: 107,
		a: .45
	},
	gridHighlightConfig: {
		rowGapColor: gapColor,
		rowHatchColor: gapHatch,
		columnGapColor: gapColor,
		columnHatchColor: gapHatch
	},
	flexContainerHighlightConfig: {
		rowGapSpace: {
			fillColor: gapColor,
			hatchColor: gapHatch
		},
		columnGapSpace: {
			fillColor: gapColor,
			hatchColor: gapHatch
		},
		mainDistributedSpace: { fillColor: gapColor },
		crossDistributedSpace: { fillColor: gapColor }
	}
};
var NativePickerOverlay = class {
	wc;
	warn;
	onSpacingLabels;
	debuggerEvents;
	ready = false;
	disposed = false;
	suspended = 0;
	presentationScale = 1;
	dirty = false;
	inspecting = false;
	hoverRevision = 0;
	spacingRevision = 0;
	initializing;
	updating;
	constructor(wc, warn, onSpacingLabels) {
		this.wc = wc;
		this.warn = warn;
		this.onSpacingLabels = onSpacingLabels;
	}
	async start() {
		if (this.disposed || this.wc.isDestroyed()) return;
		if (!this.initializing) this.initializing = this.initialize();
		await this.initializing;
		await this.refresh();
	}
	async setPageZoom(zoom) {
		if (this.disposed || this.wc.isDestroyed()) return;
		const scale = Number.isFinite(zoom) && zoom > 0 ? zoom : 1;
		this.presentationScale = scale / this.wc.getZoomFactor();
		await this.wc.mainFrame.executeJavaScript(browserInject.pickerNotify("setPageZoom", scale), true).catch(() => {});
		await this.refresh();
	}
	async initialize() {
		try {
			ensureDebugger(this.wc);
			this.debuggerEvents = this.wc.debugger;
			this.debuggerEvents.on("message", this.onMessage);
			this.debuggerEvents.on("detach", this.onDetach);
			await this.wc.debugger.sendCommand("Runtime.enable");
			await this.wc.debugger.sendCommand("DOM.enable");
			await this.wc.debugger.sendCommand("DOM.getDocument", { depth: 0 });
			await this.wc.debugger.sendCommand("Overlay.enable");
			await this.wc.debugger.sendCommand("Runtime.addBinding", { name: browserInject.DOM_PICKER_OVERLAY_BINDING });
			this.ready = !this.disposed && !this.wc.isDestroyed();
		} catch (error) {
			this.initializing = void 0;
			this.removeListeners();
			if (!this.disposed && !this.wc.isDestroyed()) this.warn(`Could not enable browser inspection overlays: ${error}`);
		}
	}
	onMessage = (_event, method, params) => {
		if (this.disposed || this.wc.isDestroyed()) return;
		if (method === "Runtime.bindingCalled" && params.name === browserInject.DOM_PICKER_OVERLAY_BINDING) this.refresh();
		else if (method === "DOM.documentUpdated" && this.ready) this.wc.debugger.sendCommand("DOM.getDocument", { depth: 0 }).then(() => this.refresh()).catch(() => {});
		else if (method === "Overlay.inspectModeCanceled" && this.inspecting) this.wc.mainFrame.executeJavaScript(browserInject.pickerNotify("cancel"), true).then(() => this.refresh()).catch(() => {});
		else if (method === "Overlay.nodeHighlightRequested" && this.inspecting) this.forwardNode({ nodeId: params.nodeId }, false);
		else if (method === "Overlay.inspectNodeRequested" && this.inspecting) this.forwardNode({ backendNodeId: params.backendNodeId }, true);
	};
	async forwardNode(node, select) {
		const revision = ++this.hoverRevision;
		this.spacingRevision++;
		this.onSpacingLabels?.([]);
		let objectId;
		try {
			const { object } = await this.wc.debugger.sendCommand("DOM.resolveNode", node);
			objectId = object.objectId;
			while (objectId && this.inspecting && !this.disposed && (select || revision === this.hoverRevision)) {
				const { result } = await this.wc.debugger.sendCommand("Runtime.callFunctionOn", {
					objectId,
					functionDeclaration: `function() {
            let element = this;
            let view = element.ownerDocument.defaultView;
            while (view && !view.__pencil?.picker && view.frameElement) {
              element = view.frameElement;
              view = element.ownerDocument.defaultView;
            }
            const picker = view?.__pencil?.picker;
            if (!picker) return false;
            return { revision: picker.${select ? "selectNativeElement" : "hoverNativeElement"}(element) };
          }`,
					returnByValue: true
				});
				if (result.value) {
					if (!select && revision === this.hoverRevision) await this.updateSpacingLabels(objectId, result.value.revision);
					return;
				}
				const document = await this.wc.debugger.sendCommand("Runtime.callFunctionOn", {
					objectId,
					functionDeclaration: "function() { return this.ownerDocument; }"
				});
				let frameId;
				try {
					const { node: ownerDocument } = await this.wc.debugger.sendCommand("DOM.describeNode", { objectId: document.result.objectId });
					frameId = ownerDocument.frameId;
				} finally {
					await this.wc.debugger.sendCommand("Runtime.releaseObject", { objectId: document.result.objectId });
				}
				if (!frameId) return;
				const owner = await this.wc.debugger.sendCommand("DOM.getFrameOwner", { frameId });
				await this.wc.debugger.sendCommand("Runtime.releaseObject", { objectId });
				objectId = void 0;
				objectId = (await this.wc.debugger.sendCommand("DOM.resolveNode", { backendNodeId: owner.backendNodeId })).object.objectId;
			}
		} catch (error) {
			if (!this.disposed && !this.wc.isDestroyed()) this.warn(`Could not inspect browser element: ${error}`);
		} finally {
			if (objectId && !this.wc.isDestroyed() && this.ready) await this.wc.debugger.sendCommand("Runtime.releaseObject", { objectId }).catch(() => {});
		}
	}
	onDetach = () => {
		this.onSpacingLabels?.([]);
		this.ready = false;
		this.inspecting = false;
		this.spacingRevision++;
		this.initializing = void 0;
		this.removeListeners();
		if (!this.wc.isDestroyed()) this.clearSpacingLabels().catch(() => {});
	};
	refresh() {
		if (!this.ready || this.disposed || this.wc.isDestroyed()) return Promise.resolve();
		this.spacingRevision++;
		this.onSpacingLabels?.([]);
		this.hoverRevision++;
		this.dirty = true;
		if (!this.updating) this.updating = this.update().finally(() => {
			this.updating = void 0;
		});
		return this.updating;
	}
	async update() {
		try {
			while (this.dirty && this.ready && !this.disposed && !this.wc.isDestroyed()) {
				this.dirty = false;
				const state = this.suspended ? void 0 : await this.wc.debugger.sendCommand("Runtime.evaluate", {
					expression: `(${browserInject.pickerNotify("setPageZoom", this.wc.getZoomFactor() * this.presentationScale)}, ${browserInject.pickerQuery("getNativeOverlayState")})`,
					returnByValue: true
				});
				const inspect = !!state?.result?.value?.inspect;
				if (this.disposed || !this.ready) return;
				if (inspect !== this.inspecting) {
					await this.wc.debugger.sendCommand("Overlay.setInspectMode", {
						mode: inspect ? "searchForNode" : "none",
						highlightConfig
					});
					this.inspecting = inspect;
				}
				let objectId;
				if (!this.suspended) {
					const { result } = await this.wc.debugger.sendCommand("Runtime.evaluate", { expression: browserInject.pickerQuery("getHighlightElement") });
					objectId = result?.objectId;
				}
				try {
					if (this.disposed || !this.ready) return;
					if (this.dirty) continue;
					if (objectId) {
						await this.wc.debugger.sendCommand("Overlay.highlightNode", {
							objectId,
							highlightConfig
						});
						await this.updateSpacingLabels(objectId, state.result.value.revision);
					} else {
						await this.clearSpacingLabels();
						await this.wc.debugger.sendCommand("Overlay.hideHighlight");
					}
				} finally {
					if (objectId && !this.wc.isDestroyed()) await this.wc.debugger.sendCommand("Runtime.releaseObject", { objectId });
				}
			}
		} catch (error) {
			if (!this.disposed && !this.wc.isDestroyed()) this.warn(`Could not update browser inspection overlays: ${error}`);
		}
	}
	async clearSpacingLabels() {
		this.spacingRevision++;
		this.onSpacingLabels?.([]);
		await this.wc.mainFrame.executeJavaScript(browserInject.pickerNotify("setSpacingLabels", []), true);
	}
	isSpacingCurrent(revision) {
		return revision === this.spacingRevision && this.inspecting && !this.suspended && !this.disposed;
	}
	async updateSpacingLabels(objectId, pageRevision) {
		const revision = ++this.spacingRevision;
		if (this.suspended || !this.inspecting) return;
		const { result } = await this.wc.debugger.sendCommand("Runtime.callFunctionOn", {
			objectId,
			functionDeclaration: `function() {
        const style = this.ownerDocument.defaultView.getComputedStyle(this);
        const layout = style.display.includes("flex") || style.display.includes("grid");
        return { padding: style.padding, margin: style.margin,
          scroll: this.scrollLeft || this.scrollTop ? {
            x: this.scrollLeft, y: this.scrollTop,
            width: this.offsetWidth, height: this.offsetHeight,
          } : undefined,
          layout: layout && this.childElementCount <= 256 &&
            style.gridTemplateColumns.length + style.gridTemplateRows.length < 4096 };
      }`,
			returnByValue: true
		});
		const info = result?.value;
		if (!info || !this.isSpacingCurrent(revision)) return;
		let highlight;
		const zoom = this.wc.getZoomFactor();
		if (info.layout) {
			const { nodeId } = await this.wc.debugger.sendCommand("DOM.requestNode", { objectId });
			({highlight} = await this.wc.debugger.sendCommand("Overlay.getHighlightObjectForTest", {
				nodeId,
				includeStyle: true,
				showAccessibilityInfo: false
			}));
		} else {
			const { model } = await this.wc.debugger.sendCommand("DOM.getBoxModel", { objectId });
			highlight = {
				elementInfo: { style: info },
				paths: [
					"content",
					"padding",
					"border",
					"margin"
				].map((name) => ({
					name,
					path: [
						"M",
						...model[name].slice(0, 2),
						"L",
						...model[name].slice(2, 4),
						"L",
						...model[name].slice(4, 6),
						"L",
						...model[name].slice(6, 8),
						"Z"
					]
				}))
			};
		}
		if (!this.isSpacingCurrent(revision)) return;
		const labels = spacingLabels(highlight, info.layout ? zoom : 1, info.scroll);
		const visible = await this.wc.mainFrame.executeJavaScript(browserInject.pickerQuery("setSpacingLabels", labels, pageRevision, !!this.onSpacingLabels), true);
		if (this.isSpacingCurrent(revision)) this.onSpacingLabels?.((visible ?? []).map((label) => ({
			...label,
			x: label.x * zoom,
			y: label.y * zoom
		})));
	}
	async suspend() {
		this.suspended++;
		await this.refresh();
	}
	async resume() {
		this.suspended = Math.max(0, this.suspended - 1);
		await this.refresh();
	}
	removeListeners() {
		this.debuggerEvents?.off("message", this.onMessage);
		this.debuggerEvents?.off("detach", this.onDetach);
		this.debuggerEvents = void 0;
	}
	dispose() {
		if (this.disposed) return;
		this.onSpacingLabels?.([]);
		this.disposed = true;
		this.ready = false;
		this.inspecting = false;
		this.dirty = false;
		this.spacingRevision++;
		this.removeListeners();
		if (!this.wc.isDestroyed()) this.clearSpacingLabels().catch(() => {});
		this.initializing?.then(async () => {
			await this.updating;
			if (this.wc.isDestroyed() || !this.wc.debugger.isAttached()) return;
			await this.wc.debugger.sendCommand("Overlay.setInspectMode", { mode: "none" });
			await this.wc.debugger.sendCommand("Overlay.hideHighlight");
			await this.wc.debugger.sendCommand("Runtime.removeBinding", { name: browserInject.DOM_PICKER_OVERLAY_BINDING });
		}).catch(() => {});
	}
};
//#endregion
//#region src/web-contents-capture.ts
const FETCH_TIMEOUT_MS = 15e3;
async function runWithConcurrency(tasks, limit = 6) {
	let next = 0;
	const worker = async () => {
		while (next < tasks.length) await tasks[next++]();
	};
	await Promise.all(Array.from({ length: Math.min(limit, tasks.length) }, worker));
}
function absoluteUrl(rawUrl, pageUrl) {
	return /^[a-z]+:\/\//i.test(rawUrl) ? rawUrl : new URL(rawUrl, pageUrl).href;
}
async function fetchEmbedThumbnail(embedSrc, pageUrl, wc, log) {
	const oembed = browserInject.vimeoOEmbedUrl(embedSrc);
	if (!oembed) return;
	try {
		const response = await wc.session.fetch(oembed, {
			signal: AbortSignal.timeout(FETCH_TIMEOUT_MS),
			referrer: pageUrl
		});
		if (!response.ok) return;
		return (await response.json()).thumbnail_url;
	} catch (error) {
		log.warn(`Browser View embed thumbnail fetch failed: ${error}`);
		return;
	}
}
/**
* Fetch a URL's bytes through the page's session (so it inherits the page's
* cookies and bypasses CORS/CSP). Returns undefined for a failed or empty
* response; the `Response` is returned so callers can read `content-type`.
*/
async function fetchBytes(absolute, wc) {
	const response = await wc.session.fetch(absolute, { signal: AbortSignal.timeout(FETCH_TIMEOUT_MS) });
	if (!response.ok) return void 0;
	const bytes = Buffer.from(await response.arrayBuffer());
	if (bytes.length === 0) return void 0;
	return {
		bytes,
		response
	};
}
async function fetchSvgText(rawUrl, pageUrl, wc) {
	if (rawUrl.startsWith("data:")) return decodeDataUriText(rawUrl);
	const response = await wc.session.fetch(absoluteUrl(rawUrl, pageUrl), { signal: AbortSignal.timeout(FETCH_TIMEOUT_MS) });
	if (!response.ok) return void 0;
	return await response.text();
}
/**
* Load image bytes for a URL via the page's session (no CORS / CSP), or a
* data: URL. Formats the editor's Skia build can't decode (AVIF, HEIC, ICO…)
* are re-encoded as PNG by the page's Chromium renderer.
*/
async function loadImageBytes(rawUrl, pageUrl, wc, log) {
	let bytes;
	let ext;
	if (rawUrl.startsWith("data:")) {
		const decoded = decodeDataUri(rawUrl);
		if (!decoded) return void 0;
		bytes = Buffer.from(decoded.bytes);
		ext = imageFormatFromMime(decoded.mime) || "png";
	} else {
		const absolute = absoluteUrl(rawUrl, pageUrl);
		const fetched = await fetchBytes(absolute, wc);
		if (!fetched) return void 0;
		bytes = fetched.bytes;
		ext = imageFormatFromMime(fetched.response.headers.get("content-type") ?? "") || urlPathExtension(absolute) || "";
	}
	const detected = detectFileType(bytes);
	let finalExt = detected?.ext ?? ext;
	if ((!finalExt || finalExt === "png") && looksLikeSvgBytes(bytes)) finalExt = "svg";
	if (!finalExt) finalExt = "png";
	if (finalExt === "jpeg") finalExt = "jpg";
	if (SKIA_IMAGE_FORMATS.has(finalExt)) return {
		bytes,
		ext: finalExt
	};
	const decoded = await decodeImageViaChromium(bytes, detected?.mime ?? `image/${finalExt}`, wc, log);
	if (decoded) return {
		bytes: decoded.png,
		ext: "png"
	};
	log.warn(`Browser View could not convert ${finalExt} image to PNG for ${rawUrl}`);
	return {
		bytes,
		ext: finalExt
	};
}
/** Whether a URL is expected to return SVG despite lacking a `.svg` path. */
function urlLikelyServesSvg(url) {
	if (isSvgUrl(url)) return true;
	try {
		const parsed = new URL(url);
		if (parsed.pathname.toLowerCase().endsWith("/load.php")) return parsed.searchParams.has("image");
	} catch {}
	return /(?:\?|&)image=/i.test(url);
}
/**
* Decode image bytes with the live page's Chromium renderer (which handles
* AVIF/HEIC/ICO and anything else Blink decodes) and re-encode as PNG.
*/
async function decodeImageViaChromium(bytes, mime, wc, log) {
	if (wc.isDestroyed()) return void 0;
	try {
		const result = await wc.mainFrame.executeJavaScript(browserInject.pageApiCall("decodeImage", {
			bytes: bytesToBase64(bytes),
			mime
		}), true);
		if ("error" in result) {
			log.warn(`Browser View image decode failed: ${result.error}`);
			return;
		}
		if (!result.png || !(result.width > 0) || !(result.height > 0)) return;
		return {
			width: result.width,
			height: result.height,
			png: Buffer.from(bytesFromBase64(result.png))
		};
	} catch (error) {
		log.warn(`Browser View image decode failed: ${error}`);
		return;
	}
}
/**
* Inline same-document and external-sprite `<use>` references. Pencil's SVG
* converter only resolves same-document symbols, so `<g id>` tiles and sprite
* icons would otherwise import empty. Sheets are fetched through the page's
* session, so CORS and CSP `connect-src` — which would block an in-page
* `fetch` — don't apply.
*/
async function expandSvgUsesInMarkup(markup, wc, log, pageUrl) {
	if (wc.isDestroyed() || !browserInject.markupHasSvgUse(markup)) return markup;
	const sheets = await browserInject.fetchSvgSpriteSheets(markup, pageUrl, async (url) => {
		try {
			return await fetchSvgText(url, pageUrl ?? "", wc);
		} catch (error) {
			log.warn(`Browser View SVG sprite fetch failed for ${url}: ${error}`);
			return;
		}
	});
	try {
		const result = await wc.mainFrame.executeJavaScript(browserInject.pageApiCall("expandSvgUses", markup, sheets, pageUrl ?? ""), true);
		return typeof result === "string" && result.length > 0 ? result : markup;
	} catch (error) {
		log.warn(`Browser View SVG <use> expand failed: ${error}`);
		return markup;
	}
}
function mimeFromExt(ext) {
	const format = ext.toLowerCase() === "jpeg" ? "jpg" : ext.toLowerCase();
	return BROWSER_IMPORT_IMAGE_FORMATS.has(format) ? browserImportAssetMime(format) : `image/${format}`;
}
async function resolveExternalSvgUses(snapshot, wc, log) {
	if (wc.isDestroyed()) return;
	await browserInject.resolveExternalSvgUses(snapshot, (markup) => expandSvgUsesInMarkup(markup, wc, log, snapshot.url));
}
async function resolveMaskVectors(snapshot, wc, log) {
	await browserInject.resolveMaskVectors(snapshot, async (url) => {
		try {
			if (urlLikelyServesSvg(url)) return await fetchSvgText(url, snapshot.url, wc);
			const data = await loadImageBytes(url, snapshot.url, wc, log);
			if (data && (data.ext === "svg" || looksLikeSvgBytes(data.bytes))) return data.bytes.toString("utf8");
		} catch (error) {
			log.warn(`Browser View mask fetch failed for ${url}: ${error}`);
		}
	});
}
/**
* Resolve cross-origin `<iframe>` embed posters (Vimeo oEmbed, etc.) into
* `imageSrc`. Iframes are not compositor-screenshotted — stacked overlays (sticky
* headers, hero text) would paint into the capture region.
*/
async function resolveEmbedThumbnails(snapshot, wc, log) {
	await browserInject.resolveEmbedThumbnails(snapshot, (embedSrc) => fetchEmbedThumbnail(embedSrc, snapshot.url, wc, log));
}
/**
* Capture elements that the in-page crawl could not read because of CORS.
* Failed captures retain `rasterize` and import as placeholders.
*/
async function captureElementScreenshots(snapshot, wc, host, log, onProgress) {
	const targets = [];
	browserInject.forEachSnapshotNode(snapshot.root, (node) => {
		if (node.captureRect && !node.imageSrc) targets.push(node);
	});
	if (targets.length === 0) return;
	ensureDebugger(wc);
	const maxCss = await host.maxCaptureCssSize();
	let done = 0;
	for (const node of targets) {
		const clip = node.captureRect;
		done++;
		if (!clip || clip.w < 1 || clip.h < 1) {
			onProgress?.(done, targets.length);
			continue;
		}
		const isolated = await wc.mainFrame.executeJavaScript(browserInject.pageApiCall("isolateForCapture", node.tag, clip), true).catch(() => false);
		try {
			if (isolated) await waitForPageRepaint(wc);
			const bytes = await host.captureRegion({
				x: clip.x,
				y: clip.y,
				width: Math.min(Math.ceil(clip.w), maxCss),
				height: Math.min(Math.ceil(clip.h), maxCss)
			}, {
				format: "jpeg",
				quality: 90
			});
			node.imageSrc = `data:image/jpeg;base64,${bytesToBase64(bytes)}`;
		} catch (error) {
			log.warn(`Browser View element screenshot failed: ${error}`);
		} finally {
			if (isolated) await wc.mainFrame.executeJavaScript(browserInject.pageApiCall("restoreAfterCapture"), true).catch(() => {});
		}
		onProgress?.(done, targets.length);
	}
}
/**
* Downloads the snapshot's fonts and images through the page's session and
* returns them in memory. Sprite atlases are cut into tiles keyed
* `sprite:<n>.png`; the atlas itself is kept only when a node still needs it.
* Formats Skia can't decode are re-encoded as PNG by the page renderer.
*/
async function collectAssets(snapshot, wc, log, onProgress) {
	browserInject.inlineSvgDataUriImages(snapshot);
	const fonts = [];
	const images = [];
	let tileCount = 0;
	const allocateTileKey = () => `sprite:${tileCount++}.png`;
	const createRasterizer = createBrowserImageRasterizerFactory(wc, log);
	const references = browserInject.collectBrowserImportAssetReferences(snapshot);
	const fetchTotal = references.fonts.filter((font) => !font.url.startsWith("data:")).length + references.images.length;
	let fetched = 0;
	const resolution = await resolveBrowserImportAssets(snapshot, async (input, init) => {
		try {
			return await wc.session.fetch(input instanceof URL ? input.href : input, init);
		} finally {
			fetched++;
			onProgress?.(fetched, fetchTotal);
		}
	});
	for (const font of resolution.fonts) {
		if (!font.success) {
			log.warn(`Browser View font download failed for ${font.url}: ${font.error}`);
			continue;
		}
		fonts.push(font);
	}
	await runWithConcurrency(resolution.images.map((image) => async () => {
		if (!image.success) {
			log.warn(`Browser View image download failed for ${image.url}: ${image.error}`);
			return;
		}
		let bytes = Buffer.from(new Uint8Array(image.fileContents));
		let format = image.format;
		if (!SKIA_IMAGE_FORMATS.has(format)) {
			const decoded = await decodeImageViaChromium(bytes, browserImportAssetMime(image.format), wc, log);
			if (decoded) {
				bytes = decoded.png;
				format = "png";
			} else log.warn(`Browser View could not convert ${format} image to PNG for ${image.url}`);
		}
		const pushTiles = (tiles) => {
			for (const tile of tiles) images.push({
				fileContents: tile.bytes,
				format: "png",
				success: true,
				url: tile.key
			});
		};
		if (format === "svg") {
			const markup = await expandSvgUsesInMarkup(bytes.toString("utf8"), wc, log, snapshot.url);
			pushTiles(await extractSvgSprites(image, toArrayBuffer(Buffer.from(markup, "utf8")), createRasterizer, allocateTileKey));
			return;
		}
		const { needsFullAsset, tiles } = await extractRasterSprites(image, toArrayBuffer(bytes), mimeFromExt(format), createRasterizer, allocateTileKey);
		pushTiles(tiles);
		if (needsFullAsset) images.push({
			fileContents: toArrayBuffer(bytes),
			format,
			success: true,
			url: image.url
		});
	}));
	if (resolution.unsupportedImages > 0 || resolution.unsupportedFonts > 0) log.warn(`Browser View skipped ${resolution.unsupportedImages} image and ${resolution.unsupportedFonts} font asset URLs that could not be resolved.`);
	return {
		fonts,
		images
	};
}
/**
* Sprite atlas renting the page renderer: `openImage` ships the bytes once
* and keeps the decoded `<img>` alive in the page; each tile render sends
* only a crop + filter, and `closeImage` releases the image.
*/
function createBrowserImageRasterizerFactory(wc, log) {
	return async (bytes, mime) => {
		if (wc.isDestroyed()) return void 0;
		let opened;
		try {
			opened = await wc.mainFrame.executeJavaScript(browserInject.pageApiCall("openImage", {
				bytes: bytesToBase64(new Uint8Array(bytes)),
				mime
			}), true);
		} catch (error) {
			log.warn(`Browser View atlas decode failed: ${error}`);
			return;
		}
		if ("error" in opened) {
			log.warn(`Browser View atlas decode failed: ${opened.error}`);
			return;
		}
		const { id, width, height } = opened;
		return {
			intrinsic: {
				width,
				height
			},
			rasterizeTile: async (crop, filter) => {
				if (wc.isDestroyed()) return void 0;
				try {
					const tile = await wc.mainFrame.executeJavaScript(browserInject.pageApiCall("renderImageTile", {
						id,
						crop,
						filter
					}), true);
					if ("error" in tile) {
						log.warn(`Browser View tile render failed: ${tile.error}`);
						return;
					}
					return toArrayBuffer(Buffer.from(bytesFromBase64(tile.png)));
				} catch (error) {
					log.warn(`Browser View tile render failed: ${error}`);
					return;
				}
			},
			destroy: () => {
				if (!wc.isDestroyed()) wc.mainFrame.executeJavaScript(browserInject.pageApiCall("closeImage", { id }), true).catch(() => {});
			}
		};
	};
}
//#endregion
//#region src/pen-capturer.ts
const logger = new Logger("electron-browser-import:pen-capturer");
var PenCapturer = class extends EventEmitter {
	webContents;
	log;
	screenshots;
	nativeOverlay;
	session;
	pendingRepaint = false;
	busy = false;
	constructor(webContents, options = {}) {
		super();
		this.webContents = webContents;
		const warn = options.onWarning ?? ((message) => logger.warn(message));
		this.log = { warn };
		this.nativeOverlay = new NativePickerOverlay(webContents, warn, options.onSpacingLabels);
		this.screenshots = options.screenshots ?? false;
	}
	get picker() {
		return this.session ? { pick: this.session.pick } : void 0;
	}
	/**
	* Shows the crosshair and keeps the selection live after the pick: the page
	* keeps reporting re-selections and Enter / Cmd+Enter until `endPicking`,
	* the page navigates, or the user presses Escape.
	*/
	startPicking(options = {}) {
		if (this.session) return;
		const session = { pick: void 0 };
		this.session = session;
		this.notifyState();
		this.runPicker(session, options.pageZoom);
	}
	async endPicking() {
		if (!this.session) return;
		this.session = void 0;
		this.notifyState();
		if (this.webContents.isDestroyed()) return;
		await this.webContents.mainFrame.executeJavaScript(browserInject.pickerNotify("cancel"), true).catch(() => {});
		await this.nativeOverlay.refresh();
		this.pendingRepaint = true;
	}
	/** Selects the first element matching `selector` without a crosshair phase. */
	async select(selector) {
		await this.nativeOverlay.start();
		await ensurePageApi(this.webContents).catch(() => {});
		const pick = await this.webContents.mainFrame.executeJavaScript(browserInject.buildSelectBySelectorCall(selector), true).catch(() => null);
		if (!pick) return;
		const session = { pick };
		this.session = session;
		this.notifyState();
		await this.nativeOverlay.refresh();
		this.watch(session);
		return pick;
	}
	async hover(selector) {
		await this.nativeOverlay.start();
		await ensurePageApi(this.webContents).catch(() => {});
		await this.webContents.mainFrame.executeJavaScript(browserInject.buildHoverBySelectorCall(selector ?? null), true).catch(() => {});
		await this.nativeOverlay.refresh();
	}
	/** Re-targets the selection to an ancestor/descendant from the picked element's path. */
	async selectPathEntry(index) {
		await this.webContents.mainFrame.executeJavaScript(browserInject.pickerNotify("selectPathEntry", index), true).catch(() => {});
	}
	async setPickerZoom(pageZoom) {
		if (!this.session) return;
		await this.nativeOverlay.setPageZoom(pageZoom);
	}
	async refreshPickerOverlay() {
		await this.nativeOverlay.refresh();
	}
	/** Waits for a frame without the just-torn-down picker chrome; call before capturing the presented frame. */
	async settlePickerTeardown() {
		if (!this.pendingRepaint) return;
		this.pendingRepaint = false;
		await waitForPageRepaint(this.webContents);
	}
	/** Captures the picked element, or the full page when nothing is picked. */
	async capture(options = {}) {
		if (this.busy) throw new Error("A capture is already running.");
		this.busy = true;
		await this.nativeOverlay.suspend();
		try {
			const wc = this.webContents;
			await this.settlePickerTeardown();
			await ensurePageApi(wc);
			const snapshot = await wc.mainFrame.executeJavaScript(browserInject.pageApiCall("crawl"), true);
			await resolveMaskVectors(snapshot, wc, this.log);
			await resolveExternalSvgUses(snapshot, wc, this.log);
			await resolveEmbedThumbnails(snapshot, wc, this.log);
			const references = browserInject.collectBrowserImportAssetReferences(snapshot);
			let shotsDone = 0;
			let shotsTotal = 0;
			let assetsDone = 0;
			let assetsTotal = references.fonts.length + references.images.length;
			const report = () => options.onProgress?.(Math.min(1, (shotsDone + assetsDone) / (shotsTotal + assetsTotal + 1)));
			report();
			if (this.screenshots) await captureElementScreenshots(snapshot, wc, {
				maxCaptureCssSize: () => maxCaptureCssSize(wc),
				captureRegion: (rect, captureOptions) => captureRegion(wc, rect, captureOptions)
			}, this.log, (done, total) => {
				shotsDone = done;
				shotsTotal = total;
				report();
			});
			const assets = await collectAssets(snapshot, wc, this.log, (done, total) => {
				assetsDone = done;
				assetsTotal = total;
				report();
			});
			options.onProgress?.(1);
			return {
				snapshot,
				assets,
				serialize: () => serializeBrowserImportClipboardData(snapshot, assets)
			};
		} finally {
			this.busy = false;
			await this.nativeOverlay.resume();
		}
	}
	/** Drops the picker state without touching the page; use when the WebContents is gone. */
	dispose() {
		this.nativeOverlay.dispose();
		const session = this.session;
		this.session = void 0;
		this.pendingRepaint = false;
		if (session) this.notifyState();
		this.removeAllListeners();
	}
	notifyState() {
		this.emit("picker", this.picker);
	}
	endSession(session) {
		if (this.session !== session) return;
		this.session = void 0;
		this.notifyState();
	}
	async runPicker(session, pageZoom) {
		const wc = this.webContents;
		wc.focus();
		let pick;
		try {
			await this.nativeOverlay.start();
			if (this.session !== session) return;
			await ensurePageApi(wc);
			await wc.mainFrame.executeJavaScript(browserInject.pageApiNotify("resetPicker"), true);
			await this.nativeOverlay.setPageZoom(pageZoom ?? wc.getZoomFactor());
			pick = await wc.mainFrame.executeJavaScript(browserInject.pickerCall("enable"), true);
		} catch (error) {
			this.log.warn(`Browser node picker failed to start: ${error}`);
			this.endSession(session);
			return;
		}
		if (this.session !== session) return;
		session.pick = pick ?? void 0;
		if (!pick) {
			this.endSession(session);
			return;
		}
		this.notifyState();
		await this.watch(session);
	}
	async watch(session) {
		const wc = this.webContents;
		try {
			for (;;) {
				const event = await wc.mainFrame.executeJavaScript(browserInject.pageApiQuery("waitForPickerEvent"), true) ?? {
					type: "update",
					value: null
				};
				if (this.session !== session) return;
				if (event.type === "import" || event.type === "screenshot") {
					this.emit("action", event.type);
					continue;
				}
				if (!event.value) break;
				session.pick = event.value;
				this.notifyState();
			}
		} catch (error) {
			this.log.warn(`Browser node picker watch failed: ${error}`);
		}
		this.endSession(session);
	}
};
//#endregion
export { PenCapturer, captureRegion, ensureDebugger, ensurePageApi, maxCaptureCssSize, toArrayBuffer, waitForPageRepaint };

//# sourceMappingURL=index.mjs.map