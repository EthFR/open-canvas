//#region src/browser-import/css-url.d.ts
/** Split a CSS list on top-level commas (function arguments stay intact). */
declare function splitCSSArguments(input: string): string[];
/** First `url(...)` in a CSS value, decoded; undefined when absent, empty or bad. */
declare function getFirstCSSURL(value: string): string | undefined;
//#endregion
export { splitCSSArguments as n, getFirstCSSURL as t };
//# sourceMappingURL=css-url-ClHcKs9Q.d.mts.map