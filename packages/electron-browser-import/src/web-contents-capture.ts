import * as browserInject from "@ha/browser-inject";
import {
  type BrowserImageRasterizerFactory,
  extractRasterSprites,
  extractSvgSprites,
  looksLikeSvgBytes,
  resolveBrowserImportAssets,
  type SpriteTile,
  urlPathExtension,
} from "@ha/browser-inject";
import {
  BROWSER_IMPORT_IMAGE_FORMATS,
  type BrowserImportImageFormat,
  type BrowserImportRemoteAssetSuccess,
  browserImportAssetMime,
  bytesFromBase64,
  bytesToBase64,
  type DomSnapshot,
  type DomSnapshotNode,
  decodeDataUri,
  decodeDataUriText,
  detectFileType,
  imageFormatFromMime,
  isSvgUrl,
  SKIA_IMAGE_FORMATS,
} from "@ha/shared";
import type { Rectangle, WebContents } from "electron";
import {
  ensureDebugger,
  toArrayBuffer,
  waitForPageRepaint,
} from "./web-contents";

const FETCH_TIMEOUT_MS = 15000;

export interface RegionCaptureHost {
  maxCaptureCssSize(): Promise<number>;
  captureRegion(
    rect: Rectangle,
    options: { format: "jpeg"; quality: number },
  ): Promise<Buffer>;
}

export interface CaptureLog {
  warn(message: string): void;
}

export interface CapturedAssets {
  fonts: BrowserImportRemoteAssetSuccess[];
  images: BrowserImportRemoteAssetSuccess[];
}

// Callers must deduplicate tasks that write to shared maps.
async function runWithConcurrency(
  tasks: (() => Promise<void>)[],
  limit = 6,
): Promise<void> {
  let next = 0;
  const worker = async (): Promise<void> => {
    while (next < tasks.length) {
      await tasks[next++]();
    }
  };
  await Promise.all(
    Array.from({ length: Math.min(limit, tasks.length) }, worker),
  );
}

function absoluteUrl(rawUrl: string, pageUrl: string): string {
  return /^[a-z]+:\/\//i.test(rawUrl) ? rawUrl : new URL(rawUrl, pageUrl).href;
}

async function fetchEmbedThumbnail(
  embedSrc: string,
  pageUrl: string,
  wc: WebContents,
  log: CaptureLog,
): Promise<string | undefined> {
  const oembed = browserInject.vimeoOEmbedUrl(embedSrc);
  if (!oembed) {
    return undefined;
  }
  try {
    const response = await wc.session.fetch(oembed, {
      signal: AbortSignal.timeout(FETCH_TIMEOUT_MS),
      referrer: pageUrl,
    });
    if (!response.ok) {
      return undefined;
    }
    const json = (await response.json()) as { thumbnail_url?: string };
    return json.thumbnail_url;
  } catch (error) {
    log.warn(`Browser View embed thumbnail fetch failed: ${error}`);
    return undefined;
  }
}

/**
 * Fetch a URL's bytes through the page's session (so it inherits the page's
 * cookies and bypasses CORS/CSP). Returns undefined for a failed or empty
 * response; the `Response` is returned so callers can read `content-type`.
 */
async function fetchBytes(
  absolute: string,
  wc: WebContents,
): Promise<{ bytes: Buffer; response: Response } | undefined> {
  const response = await wc.session.fetch(absolute, {
    signal: AbortSignal.timeout(FETCH_TIMEOUT_MS),
  });
  if (!response.ok) return undefined;
  const bytes = Buffer.from(await response.arrayBuffer());
  if (bytes.length === 0) return undefined;
  return { bytes, response };
}

async function fetchSvgText(
  rawUrl: string,
  pageUrl: string,
  wc: WebContents,
): Promise<string | undefined> {
  if (rawUrl.startsWith("data:")) {
    return decodeDataUriText(rawUrl);
  }
  const response = await wc.session.fetch(absoluteUrl(rawUrl, pageUrl), {
    signal: AbortSignal.timeout(FETCH_TIMEOUT_MS),
  });
  if (!response.ok) return undefined;
  return await response.text();
}

/**
 * Load image bytes for a URL via the page's session (no CORS / CSP), or a
 * data: URL. Formats the editor's Skia build can't decode (AVIF, HEIC, ICO…)
 * are re-encoded as PNG by the page's Chromium renderer.
 */
async function loadImageBytes(
  rawUrl: string,
  pageUrl: string,
  wc: WebContents,
  log: CaptureLog,
): Promise<{ bytes: Buffer; ext: string } | undefined> {
  let bytes: Buffer;
  let ext: string;
  if (rawUrl.startsWith("data:")) {
    const decoded = decodeDataUri(rawUrl);
    if (!decoded) return undefined;
    bytes = Buffer.from(decoded.bytes);
    ext = imageFormatFromMime(decoded.mime) || "png";
  } else {
    const absolute = absoluteUrl(rawUrl, pageUrl);
    const fetched = await fetchBytes(absolute, wc);
    if (!fetched) return undefined;
    bytes = fetched.bytes;
    ext =
      imageFormatFromMime(fetched.response.headers.get("content-type") ?? "") ||
      urlPathExtension(absolute) ||
      "";
  }

  // The content-type/URL ext is often missing or wrong; magic bytes decide
  // whether the editor can decode the file. Sniff SVG markup when headers and
  // extensions are unavailable.
  const detected = detectFileType(bytes);
  let finalExt = detected?.ext ?? ext;
  if ((!finalExt || finalExt === "png") && looksLikeSvgBytes(bytes)) {
    finalExt = "svg";
  }
  if (!finalExt) {
    finalExt = "png";
  }
  if (finalExt === "jpeg") {
    finalExt = "jpg";
  }
  if (SKIA_IMAGE_FORMATS.has(finalExt)) {
    return { bytes, ext: finalExt };
  }
  const decoded = await decodeImageViaChromium(
    bytes,
    detected?.mime ?? `image/${finalExt}`,
    wc,
    log,
  );
  if (decoded) return { bytes: decoded.png, ext: "png" };
  log.warn(
    `Browser View could not convert ${finalExt} image to PNG for ${rawUrl}`,
  );
  return { bytes, ext: finalExt };
}

/** Whether a URL is expected to return SVG despite lacking a `.svg` path. */
function urlLikelyServesSvg(url: string): boolean {
  if (isSvgUrl(url)) {
    return true;
  }
  try {
    const parsed = new URL(url);
    if (parsed.pathname.toLowerCase().endsWith("/load.php")) {
      return parsed.searchParams.has("image");
    }
  } catch {}
  return /(?:\?|&)image=/i.test(url);
}

/**
 * Decode image bytes with the live page's Chromium renderer (which handles
 * AVIF/HEIC/ICO and anything else Blink decodes) and re-encode as PNG.
 */
async function decodeImageViaChromium(
  bytes: Buffer,
  mime: string,
  wc: WebContents,
  log: CaptureLog,
): Promise<{ width: number; height: number; png: Buffer } | undefined> {
  if (wc.isDestroyed()) return undefined;
  try {
    const result = (await wc.mainFrame.executeJavaScript(
      browserInject.pageApiCall("decodeImage", {
        bytes: bytesToBase64(bytes),
        mime,
      }),
      true,
    )) as browserInject.PageImageDecodeResult;
    if ("error" in result) {
      log.warn(`Browser View image decode failed: ${result.error}`);
      return undefined;
    }
    if (!result.png || !(result.width > 0) || !(result.height > 0)) {
      return undefined;
    }
    return {
      width: result.width,
      height: result.height,
      png: Buffer.from(bytesFromBase64(result.png)),
    };
  } catch (error) {
    log.warn(`Browser View image decode failed: ${error}`);
    return undefined;
  }
}

/**
 * Inline same-document and external-sprite `<use>` references. Pencil's SVG
 * converter only resolves same-document symbols, so `<g id>` tiles and sprite
 * icons would otherwise import empty. Sheets are fetched through the page's
 * session, so CORS and CSP `connect-src` — which would block an in-page
 * `fetch` — don't apply.
 */
async function expandSvgUsesInMarkup(
  markup: string,
  wc: WebContents,
  log: CaptureLog,
  pageUrl?: string,
): Promise<string> {
  if (wc.isDestroyed() || !browserInject.markupHasSvgUse(markup)) {
    return markup;
  }

  const sheets = await browserInject.fetchSvgSpriteSheets(
    markup,
    pageUrl,
    async (url) => {
      try {
        return await fetchSvgText(url, pageUrl ?? "", wc);
      } catch (error) {
        log.warn(`Browser View SVG sprite fetch failed for ${url}: ${error}`);
        return undefined;
      }
    },
  );
  try {
    const result = (await wc.mainFrame.executeJavaScript(
      browserInject.pageApiCall("expandSvgUses", markup, sheets, pageUrl ?? ""),
      true,
    )) as string;
    return typeof result === "string" && result.length > 0 ? result : markup;
  } catch (error) {
    log.warn(`Browser View SVG <use> expand failed: ${error}`);
    return markup;
  }
}

function mimeFromExt(ext: string): string {
  const format = ext.toLowerCase() === "jpeg" ? "jpg" : ext.toLowerCase();
  return BROWSER_IMPORT_IMAGE_FORMATS.has(format)
    ? browserImportAssetMime(format as BrowserImportImageFormat)
    : `image/${format}`;
}

export async function resolveExternalSvgUses(
  snapshot: DomSnapshot,
  wc: WebContents,
  log: CaptureLog,
): Promise<void> {
  if (wc.isDestroyed()) {
    return;
  }
  await browserInject.resolveExternalSvgUses(snapshot, (markup) =>
    expandSvgUsesInMarkup(markup, wc, log, snapshot.url),
  );
}

export async function resolveMaskVectors(
  snapshot: DomSnapshot,
  wc: WebContents,
  log: CaptureLog,
): Promise<void> {
  await browserInject.resolveMaskVectors(snapshot, async (url) => {
    try {
      // Prefer text fetch for endpoints known to return SVG.
      if (urlLikelyServesSvg(url)) {
        return await fetchSvgText(url, snapshot.url, wc);
      }
      // The URL may not advertise `.svg` (hashed CDN paths) — detect by
      // response type or byte sniff.
      const data = await loadImageBytes(url, snapshot.url, wc, log);
      if (data && (data.ext === "svg" || looksLikeSvgBytes(data.bytes))) {
        return data.bytes.toString("utf8");
      }
    } catch (error) {
      log.warn(`Browser View mask fetch failed for ${url}: ${error}`);
    }
    return undefined;
  });
}

/**
 * Resolve cross-origin `<iframe>` embed posters (Vimeo oEmbed, etc.) into
 * `imageSrc`. Iframes are not compositor-screenshotted — stacked overlays (sticky
 * headers, hero text) would paint into the capture region.
 */
export async function resolveEmbedThumbnails(
  snapshot: DomSnapshot,
  wc: WebContents,
  log: CaptureLog,
): Promise<void> {
  await browserInject.resolveEmbedThumbnails(snapshot, (embedSrc) =>
    fetchEmbedThumbnail(embedSrc, snapshot.url, wc, log),
  );
}

/**
 * Capture elements that the in-page crawl could not read because of CORS.
 * Failed captures retain `rasterize` and import as placeholders.
 */
export async function captureElementScreenshots(
  snapshot: DomSnapshot,
  wc: WebContents,
  host: RegionCaptureHost,
  log: CaptureLog,
  onProgress?: (done: number, total: number) => void,
): Promise<void> {
  const targets: DomSnapshotNode[] = [];
  browserInject.forEachSnapshotNode(snapshot.root, (node) => {
    if (node.captureRect && !node.imageSrc) {
      targets.push(node);
    }
  });
  if (targets.length === 0) {
    return;
  }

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
    const isolated = await wc.mainFrame
      .executeJavaScript(
        browserInject.pageApiCall("isolateForCapture", node.tag, clip),
        true,
      )
      .catch(() => false);
    try {
      if (isolated) {
        await waitForPageRepaint(wc);
      }
      const bytes = await host.captureRegion(
        {
          x: clip.x,
          y: clip.y,
          width: Math.min(Math.ceil(clip.w), maxCss),
          height: Math.min(Math.ceil(clip.h), maxCss),
        },
        { format: "jpeg", quality: 90 },
      );
      node.imageSrc = `data:image/jpeg;base64,${bytesToBase64(bytes)}`;
    } catch (error) {
      log.warn(`Browser View element screenshot failed: ${error}`);
    } finally {
      if (isolated) {
        await wc.mainFrame
          .executeJavaScript(
            browserInject.pageApiCall("restoreAfterCapture"),
            true,
          )
          .catch(() => {});
      }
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
export async function collectAssets(
  snapshot: DomSnapshot,
  wc: WebContents,
  log: CaptureLog,
  onProgress?: (done: number, total: number) => void,
): Promise<CapturedAssets> {
  browserInject.inlineSvgDataUriImages(snapshot);

  const fonts: BrowserImportRemoteAssetSuccess[] = [];
  const images: BrowserImportRemoteAssetSuccess[] = [];
  let tileCount = 0;
  const allocateTileKey = () => `sprite:${tileCount++}.png`;
  const createRasterizer = createBrowserImageRasterizerFactory(wc, log);
  // The fetches are the slow part; count their completions for progress.
  const references =
    browserInject.collectBrowserImportAssetReferences(snapshot);
  const fetchTotal =
    references.fonts.filter((font) => !font.url.startsWith("data:")).length +
    references.images.length;
  let fetched = 0;
  const resolution = await resolveBrowserImportAssets(
    snapshot,
    async (input, init) => {
      try {
        return await wc.session.fetch(
          input instanceof URL ? input.href : (input as string),
          init,
        );
      } finally {
        fetched++;
        onProgress?.(fetched, fetchTotal);
      }
    },
  );

  for (const font of resolution.fonts) {
    if (!font.success) {
      log.warn(
        `Browser View font download failed for ${font.url}: ${font.error}`,
      );
      continue;
    }
    fonts.push(font);
  }

  await runWithConcurrency(
    resolution.images.map((image) => async () => {
      if (!image.success) {
        log.warn(
          `Browser View image download failed for ${image.url}: ${image.error}`,
        );
        return;
      }

      let bytes: Buffer<ArrayBufferLike> = Buffer.from(
        new Uint8Array(image.fileContents),
      );
      let format = image.format as BrowserImportImageFormat;

      if (!SKIA_IMAGE_FORMATS.has(format)) {
        const decoded = await decodeImageViaChromium(
          bytes,
          browserImportAssetMime(image.format),
          wc,
          log,
        );
        if (decoded) {
          bytes = decoded.png;
          format = "png";
        } else {
          log.warn(
            `Browser View could not convert ${format} image to PNG for ${image.url}`,
          );
        }
      }

      const pushTiles = (tiles: SpriteTile[]) => {
        for (const tile of tiles) {
          images.push({
            fileContents: tile.bytes,
            format: "png",
            success: true,
            url: tile.key,
          });
        }
      };
      if (format === "svg") {
        // Expand <use> refs before extraction: cropping severs the atlas
        // <defs>, and rasterization cannot load external sheets.
        const markup = await expandSvgUsesInMarkup(
          bytes.toString("utf8"),
          wc,
          log,
          snapshot.url,
        );
        pushTiles(
          await extractSvgSprites(
            image,
            toArrayBuffer(Buffer.from(markup, "utf8")),
            createRasterizer,
            allocateTileKey,
          ),
        );
        return;
      }

      const { needsFullAsset, tiles } = await extractRasterSprites(
        image,
        toArrayBuffer(bytes),
        mimeFromExt(format),
        createRasterizer,
        allocateTileKey,
      );
      pushTiles(tiles);
      if (needsFullAsset) {
        images.push({
          fileContents: toArrayBuffer(bytes),
          format,
          success: true,
          url: image.url,
        });
      }
    }),
  );

  if (resolution.unsupportedImages > 0 || resolution.unsupportedFonts > 0) {
    log.warn(
      `Browser View skipped ${resolution.unsupportedImages} image and ${resolution.unsupportedFonts} font asset URLs that could not be resolved.`,
    );
  }

  return { fonts, images };
}

/**
 * Sprite atlas renting the page renderer: `openImage` ships the bytes once
 * and keeps the decoded `<img>` alive in the page; each tile render sends
 * only a crop + filter, and `closeImage` releases the image.
 */
function createBrowserImageRasterizerFactory(
  wc: WebContents,
  log: CaptureLog,
): BrowserImageRasterizerFactory {
  return async (bytes, mime) => {
    if (wc.isDestroyed()) return undefined;
    let opened: browserInject.PageImageOpenResult;
    try {
      opened = (await wc.mainFrame.executeJavaScript(
        browserInject.pageApiCall("openImage", {
          bytes: bytesToBase64(new Uint8Array(bytes)),
          mime,
        }),
        true,
      )) as browserInject.PageImageOpenResult;
    } catch (error) {
      log.warn(`Browser View atlas decode failed: ${error}`);
      return undefined;
    }
    if ("error" in opened) {
      log.warn(`Browser View atlas decode failed: ${opened.error}`);
      return undefined;
    }
    const { id, width, height } = opened;
    return {
      intrinsic: { width, height },
      rasterizeTile: async (crop, filter) => {
        if (wc.isDestroyed()) return undefined;
        try {
          const tile = (await wc.mainFrame.executeJavaScript(
            browserInject.pageApiCall("renderImageTile", { id, crop, filter }),
            true,
          )) as browserInject.PageImageTileResult;
          if ("error" in tile) {
            log.warn(`Browser View tile render failed: ${tile.error}`);
            return undefined;
          }
          return toArrayBuffer(Buffer.from(bytesFromBase64(tile.png)));
        } catch (error) {
          log.warn(`Browser View tile render failed: ${error}`);
          return undefined;
        }
      },
      destroy: () => {
        if (!wc.isDestroyed()) {
          wc.mainFrame
            .executeJavaScript(
              browserInject.pageApiCall("closeImage", { id }),
              true,
            )
            .catch(() => {});
        }
      },
    };
  };
}
