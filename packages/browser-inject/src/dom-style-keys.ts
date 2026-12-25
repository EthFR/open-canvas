/**
 * Computed-style property whitelist shared by DOM crawl (canvas import) and
 * agent export. Both run as serialized IIFEs in the page, so callers inject
 * these arrays as arguments rather than importing them at runtime.
 */
export const DOM_STYLE_KEYS = [
  "display",
  "flexDirection",
  "flexWrap",
  "gap",
  "justifyContent",
  "alignItems",
  "position",
  "zIndex",
  "flexGrow",
  "alignSelf",
  "gridTemplateColumns",
  "gridTemplateRows",
  "backgroundColor",
  "backgroundImage",
  "backgroundSize",
  "backgroundPosition",
  "backgroundRepeat",
  "backgroundClip",
  "webkitBackgroundClip",
  "borderTopWidth",
  "borderRightWidth",
  "borderBottomWidth",
  "borderLeftWidth",
  "borderTopColor",
  "borderRightColor",
  "borderBottomColor",
  "borderLeftColor",
  "borderTopStyle",
  "borderRightStyle",
  "borderBottomStyle",
  "borderLeftStyle",
  "borderTopLeftRadius",
  "borderTopRightRadius",
  "borderBottomRightRadius",
  "borderBottomLeftRadius",
  "outlineWidth",
  "outlineStyle",
  "outlineColor",
  "boxShadow",
  "opacity",
  "transform",
  // Individual transform properties. They apply before `transform` and never
  // show up in it, and Tailwind v4 emits them instead of a matrix
  // (`scale-75` → `scale: 75%`), so a capture that reads only `transform`
  // measures a transformed rect while calling the element untransformed.
  "translate",
  "rotate",
  "scale",
  "filter",
  "backdropFilter",
  "mixBlendMode",
  "color",
  "webkitTextFillColor",
  "textShadow",
  "fontFamily",
  "fontSize",
  "fontWeight",
  "fontStyle",
  "letterSpacing",
  "lineHeight",
  "textAlign",
  "textIndent",
  "whiteSpace",
  "writingMode",
  "textOrientation",
  "textDecoration",
  "textTransform",
  "overflowX",
  "overflowY",
  "objectFit",
  "clipPath",
  "width",
  "height",
  "minWidth",
  "maxWidth",
  "paddingTop",
  "paddingRight",
  "paddingBottom",
  "paddingLeft",
  "marginTop",
  "marginRight",
  "marginBottom",
  "marginLeft",
] as const;

/** Text-run subset — box styles omitted so runs don't inherit container chrome. */
export const DOM_TEXT_STYLE_KEYS = [
  "color",
  "webkitTextFillColor",
  "textShadow",
  "fontFamily",
  "fontSize",
  "fontWeight",
  "fontStyle",
  "letterSpacing",
  "lineHeight",
  "textAlign",
  "whiteSpace",
  "writingMode",
  "textOrientation",
  "textDecoration",
  "textTransform",
] as const;

export type DomStyleKey = (typeof DOM_STYLE_KEYS)[number];
export type DomTextStyleKey = (typeof DOM_TEXT_STYLE_KEYS)[number];

export interface DomStyleKeyConfig {
  styleKeys: readonly string[];
  textStyleKeys: readonly string[];
}

export const DOM_STYLE_KEY_CONFIG: DomStyleKeyConfig = {
  styleKeys: DOM_STYLE_KEYS,
  textStyleKeys: DOM_TEXT_STYLE_KEYS,
};
