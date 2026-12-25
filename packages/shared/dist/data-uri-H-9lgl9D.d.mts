//#region src/browser-import/remote-assets.d.ts
type BrowserImportImageFormat = "avif" | "bmp" | "gif" | "ico" | "jpg" | "png" | "svg" | "webp";
type BrowserImportFontFormat = "otf" | "ttf" | "woff" | "woff2";
type BrowserImportAssetFormat = BrowserImportImageFormat | BrowserImportFontFormat;
declare const BROWSER_IMPORT_IMAGE_FORMATS: ReadonlySet<string>;
declare const BROWSER_IMPORT_FONT_FORMATS: ReadonlySet<string>;
declare const SKIA_IMAGE_FORMATS: ReadonlySet<string>;
declare function browserImportAssetMime(format: BrowserImportAssetFormat): string;
interface BrowserImportRemoteAssetSuccess {
  success: true;
  fileContents: ArrayBufferLike;
  format: BrowserImportAssetFormat;
  name?: string;
  url: string;
}
interface BrowserImportRemoteAssetFailure {
  success: false;
  error: string;
  url: string;
}
type BrowserImportRemoteAssetResult = BrowserImportRemoteAssetSuccess | BrowserImportRemoteAssetFailure;
interface BrowserImportRemoteAssetResults {
  fonts: BrowserImportRemoteAssetResult[];
  images: BrowserImportRemoteAssetResult[];
}
declare function browserImportAssetFileName(url: string, format: BrowserImportAssetFormat, name?: string): string;
//#endregion
//#region src/browser-import/data-uri.d.ts
interface DecodedDataUri {
  bytes: Uint8Array;
  /** MIME type from the URI header, e.g. `"image/png"` ("" if absent). */
  mime: string;
}
/**
 * Decode a `data:` URI (base64 or percent-encoded) into its bytes + MIME type.
 * Returns undefined for anything that isn't a decodable `data:` URI.
 *
 * For non-base64 payloads a literal `%` that isn't a valid escape (e.g.
 * `width='100%'` in an un-encoded `data:image/svg+xml`) falls back to the raw
 * payload rather than failing.
 */
declare function decodeDataUri(url: string): DecodedDataUri | undefined;
declare function decodeDataUriText(url: string): string | undefined;
declare function isSvgUrl(url: string): boolean;
/** Image format for a MIME type (undefined if unrecognized). */
declare function imageFormatFromMime(mime: string): BrowserImportImageFormat | undefined;
/** Font format for a MIME type (undefined if unrecognized). */
declare function fontFormatFromMime(mime: string): BrowserImportFontFormat | undefined;
interface FontFaceSource {
  url: string;
  format?: string;
}
/** Font format for a CSS `format()` hint (undefined if unrecognized). */
declare function fontFormatFromCssFormat(format: string | undefined): BrowserImportFontFormat | undefined;
/** Detect a font file extension from a source. */
declare function fontSourceFormat(source: FontFaceSource): BrowserImportFontFormat | undefined;
/**
 * Pick the single most broadly useful source from a CSS `@font-face` `src`
 * value (woff2 > woff > ttf > otf). Downloaders and the DOM importer must
 * agree on this choice so pre-downloaded font URLs match up.
 */
declare function pickBestFontSource(src: string): FontFaceSource | undefined;
//#endregion
export { browserImportAssetMime as S, BrowserImportRemoteAssetResult as _, fontFormatFromCssFormat as a, SKIA_IMAGE_FORMATS as b, imageFormatFromMime as c, BROWSER_IMPORT_FONT_FORMATS as d, BROWSER_IMPORT_IMAGE_FORMATS as f, BrowserImportRemoteAssetFailure as g, BrowserImportImageFormat as h, decodeDataUriText as i, isSvgUrl as l, BrowserImportFontFormat as m, FontFaceSource as n, fontFormatFromMime as o, BrowserImportAssetFormat as p, decodeDataUri as r, fontSourceFormat as s, DecodedDataUri as t, pickBestFontSource as u, BrowserImportRemoteAssetResults as v, browserImportAssetFileName as x, BrowserImportRemoteAssetSuccess as y };
//# sourceMappingURL=data-uri-H-9lgl9D.d.mts.map