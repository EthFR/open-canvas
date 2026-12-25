import { ownEngineEnabled } from "../app/engine-mode.js";
const ownScene = ownEngineEnabled() ? require("../../../engine/own/scene.mjs") : null;
import {
  $4,
  $e,
  Ant,
  B6,
  BHe,
  C3,
  C6,
  Cn,
  D3,
  E2,
  F6,
  FS,
  G6,
  GHe,
  H6,
  HBe,
  HHe,
  Hb,
  IHe,
  K6,
  KHe,
  Logger,
  Lw,
  M6,
  N6,
  O3,
  Oe,
  Ow,
  P6,
  Q4,
  Qb,
  R6,
  RHe,
  Rb,
  SUe,
  SXe,
  SceneNode,
  T3,
  T6,
  UBe,
  V3t,
  V6,
  VHe,
  Vb,
  W6,
  WBe,
  WKe,
  Ww,
  XBe,
  _3,
  _Ke,
  _x,
  a6t,
  aGe,
  aUe,
  b6,
  bXe,
  c3,
  d3,
  d6,
  d6t,
  eUe,
  f3,
  f6t,
  fb,
  fontCatalog,
  g3,
  g6,
  g6t,
  h3,
  h6,
  iGe,
  iUe,
  j4,
  kw,
  l3,
  l6,
  l6t,
  m3,
  m6,
  m6t,
  mx,
  n3,
  nGe,
  nUe,
  o3,
  p6,
  p6t,
  q,
  qBe,
  qHe,
  r3,
  rGe,
  rUe,
  s3,
  s4,
  sUe,
  t6,
  tUe,
  tue,
  u6,
  v2,
  v6,
  v6t,
  vUe,
  w3,
  w6,
  y6,
  z,
  z6,
  zHe,
  zb,
} from "../runtime.js";

var skiaFontManagerLogger = new Logger(`pencil-editor:skia-font-manager`);
var vx = (function (arg1) {
  arg1[(arg1.NotLoaded = 0)] = `NotLoaded`;
  arg1[(arg1.Loaded = 1)] = `Loaded`;
  arg1[(arg1.Loading = 2)] = `Loading`;
  arg1[(arg1.Failed = 3)] = `Failed`;
  return arg1;
})({});
var TXe = (function (arg1) {
  arg1[(arg1.BuiltIn = 0)] = `BuiltIn`;
  arg1[(arg1.Document = 1)] = `Document`;
  return arg1;
})({});
var EXe = class {
  constructor(arg1, arg2, arg3) {
    this.fontFamilyToFontRecord = new Map();
    this.processedFonts = new Map();
    this.destroyed = false;
    this.cssFontFaces = [];
    this.type = arg1;
    this.fontRecords = arg2;
    for (let value of arg2) this.fontFamilyToFontRecord.set(value.name.toLowerCase(), value);
    this.typefaceFontProvider = q.TypefaceFontProvider.Make();
    this.fontCollection = q.FontCollection.Make();
    this.fontCollection.setDynamicFontManager(this.typefaceFontProvider);
    arg3 != null &&
      (this.fontCollection.setDefaultFontManager(arg3.typefaceFontProvider),
      this.fontCollection.enableFontFallback());
  }
  destroy() {
    this.destroyed = true;
    this.typefaceFontProvider.delete();
    this.fontCollection.delete();
    for (let value of this.cssFontFaces) document.fonts.delete(value);
  }
  getFont(arg1) {
    return this.fontFamilyToFontRecord.get(arg1.toLowerCase());
  }
  matchFont(arg1, arg2, arg3) {
    let font = this.getFont(arg1);
    if (!font) return;
    let number = 0,
      MAX_VALUE = Number.MAX_VALUE,
      value = false;
    for (let number2 = 0; number2 < font.styles.length; number2++) {
      let value2 = font.styles[number2],
        value3 = value2.italic ?? false,
        value4 = value2.weight ?? 400;
      if (value3 !== arg3 && value) continue;
      let result = Math.abs(value4 - arg2);
      value3 === arg3
        ? (!value || result < MAX_VALUE) && ((value = true), (MAX_VALUE = result), (number = number2))
        : result < MAX_VALUE && ((MAX_VALUE = result), (number = number2));
    }
    return new DXe(this, font, number);
  }
  registerFont(arg1, arg2, arg3) {
    let key = arg1.key;
    if (!this.typefaceFontProvider.registerFont(arg2, key))
      throw Error(`Font data for '${key}' is not a supported font`);
    if ((this.fontCollection.clearCaches(), arg3 && !mx)) {
      let value = new FontFace(key, arg2, jXe(arg1.font.styles[arg1.styleIndex]));
      value.loaded.catch(v2);
      document.fonts.add(value);
      this.cssFontFaces.push(value);
    }
  }
};
var DXe = class {
  constructor(arg1, arg2, arg3) {
    this.library = arg1;
    this.font = arg2;
    this.styleIndex = arg3;
    this.key = `${arg2.name}-${arg3}`;
  }
  get isCustomFont() {
    return this.library.type === 1;
  }
};
var OXe = class {
  constructor(arg1, arg2) {
    this.blocks = [];
    this.matchedFont = arg1;
    let result = bXe(WKe.toByteArray(arg2)),
      value = result[0];
    for (let number = 0; number < value; number++) {
      let value2 = 1 + value + number * 1024;
      this.blocks[result[1 + number]] = result.subarray(value2, value2 + 1024);
    }
  }
  hasCodepoint(arg1) {
    let value = this.blocks[arg1 >> 13];
    if (value != null) {
      let value2 = arg1 & 8191;
      return !!(value[value2 >> 3] & (1 << (value2 & 7)));
    }
    return false;
  }
};
var kXe = class {
  constructor(arg1, arg2) {
    this.manager = arg1;
    this.events = new $e();
    this.libraryVersion = 0;
    this.activePromises = new Map();
    this.documentFontLibrary = void 0;
    this.registerCssFontFace = arg2;
    this.builtInFontLibrary = new EXe(0, fontCatalog, void 0);
    this.fallbackFonts = [];
    for (let value of tue) {
      let result = this.builtInFontLibrary.matchFont(value.name, 400, false);
      if (result == null) throw Error(`Fallback font ${value.name} is not present in the font index`);
      this.fallbackFonts.push(new OXe(result, value.data));
    }
  }
  setDocumentFontLibrary(arg1) {
    this.documentFontLibrary &&= (this.documentFontLibrary.destroy(), void 0);
    arg1?.length && (this.documentFontLibrary = new EXe(1, arg1, this.builtInFontLibrary));
    this.libraryVersion++;
    this.events.emit(`fontLibraryChanged`);
    this.events.emit(`fontsChanged`);
    this.manager.scenegraph.documentModified();
  }
  destroy() {
    this.builtInFontLibrary.destroy();
    this.documentFontLibrary?.destroy();
  }
  loadFont(arg1) {
    let key = arg1.key,
      result = this.activePromises.get(key);
    if (result) return result;
    if (this.getFontStatus(arg1) !== 0) return Promise.resolve();
    let result2 = this._load(arg1);
    this.activePromises.set(key, result2);
    return result2;
  }
  async _load(arg1) {
    let library = arg1.library,
      key = arg1.key,
      url = arg1.font.styles[arg1.styleIndex].url;
    try {
      skiaFontManagerLogger.debug(`Loading font family '${key}' from ${url}`);
      library.processedFonts.set(key, 2);
      let value = await this.manager.resourceLoader.fetch(url, fb.Font);
      if (library.destroyed) return;
      library.registerFont(arg1, value, this.registerCssFontFace);
      library.processedFonts.set(key, 1);
      library === this.builtInFontLibrary &&
        this.documentFontLibrary != null &&
        this.documentFontLibrary.fontCollection.clearCaches();
    } catch (error) {
      if (library.destroyed) return;
      skiaFontManagerLogger.error(`Failed to load font family '${key}'`, error);
      this.isFallbackFont(arg1) ||
        _x.error(
          j4().formatMessage(
            {
              id: `fonts.toast.loadFailed`,
              defaultMessage: `Failed to load font “{font}” from {url}`,
            },
            {
              font: arg1.font.name,
              url,
            },
          ),
        );
      library.processedFonts.set(key, 3);
    } finally {
      this.activePromises.delete(key);
    }
    library.destroyed || this.events.emit(`fontsChanged`);
  }
  isFallbackFont(arg1) {
    if (arg1.library === this.builtInFontLibrary) {
      let key = arg1.key;
      for (let value of this.fallbackFonts) if (value.matchedFont.key === key) return true;
    }
    return false;
  }
  loadStandInFont() {
    return this.loadFont(this.fallbackFonts[0].matchedFont);
  }
  get hasLoadingAssets() {
    return this.activePromises.size !== 0;
  }
  async waitForAllFontsLoaded() {
    await Promise.allSettled(this.activePromises.values());
  }
  getPrimaryFont(arg1) {
    if (arg1 != null && this.getFontStatus(arg1) !== 3) return arg1;
    let value = this.fallbackFonts[0];
    if (this.getFontStatus(value.matchedFont) !== 3) return value.matchedFont;
  }
  getCssFontFamily(arg1) {
    let text = ``;
    arg1 != null && (text = AXe(arg1.key));
    for (let value of this.fallbackFonts)
      this.getFontStatus(value.matchedFont) === 1 &&
        (text.length !== 0 && (text += `, `), (text += AXe(value.matchedFont.key)));
    return text;
  }
  getFontStatus(arg1) {
    return arg1.library.processedFonts.get(arg1.key) ?? 0;
  }
  getSupportedFontNames() {
    let items = [];
    items.push({
      type: this.builtInFontLibrary.type,
      fonts: this.builtInFontLibrary.fontRecords,
    });
    this.documentFontLibrary &&
      items.push({
        type: this.documentFontLibrary.type,
        fonts: this.documentFontLibrary.fontRecords,
      });
    return items;
  }
  getFontForFamily(arg1) {
    if (this.documentFontLibrary) {
      let font = this.documentFontLibrary.getFont(arg1);
      if (font) return font;
    }
    return this.builtInFontLibrary.getFont(arg1);
  }
  matchFont(arg1, arg2, arg3) {
    if (this.documentFontLibrary) {
      let result = this.documentFontLibrary.matchFont(arg1, arg2, arg3);
      if (result) return result;
    }
    return this.builtInFontLibrary.matchFont(arg1, arg2, arg3);
  }
};
function AXe(arg1) {
  return `"${arg1.replace(/["\\]/g, `\\$&`)}"`;
}

function jXe(arg1) {
  let result = String(arg1.weight ?? 400),
    text = `normal`,
    text2 = `normal`;
  if ((arg1.italic && (text2 = `italic`), arg1.axes != null)) {
    for (let value of arg1.axes)
      if (value.start != null && value.end != null)
        switch (value.tag) {
          case `wght`:
            result = `${value.start} ${value.end}`;
            break;
          case `wdth`:
            text = `${value.start}% ${value.end}%`;
            break;
          case `slnt`:
            arg1.italic || (text2 = `oblique ${-value.end}deg ${-value.start}deg`);
        }
  }
  return {
    weight: result,
    stretch: text,
    style: text2,
  };
}

var MXe = 999999999;
var yx = class {
  constructor(arg1) {
    this._paragraph = void 0;
    this._font = void 0;
    this.pendingFonts = [];
    this.libraryVersion = 0;
    this.missingCodepoints = [];
    this.missingCodepointsLibrary = void 0;
    this.missingCodepointsFont = void 0;
    this.missingCodepointsText = void 0;
    this.fontManager = arg1;
  }
  get paragraph() {
    return this._paragraph;
  }
  get font() {
    return this._font;
  }
  get cssFontFamily() {
    return this.fontManager.getCssFontFamily(this._font);
  }
  get isWaitingForFonts() {
    return this.pendingFonts.length !== 0;
  }
  async waitForFonts() {
    let items = [];
    for (let value of this.pendingFonts) items.push(this.fontManager.loadFont(value));
    await Promise.all(items);
  }
  requestFont(arg1, arg2, arg3) {
    let primaryFont = this.fontManager.getPrimaryFont(this.matchFont(arg1, arg2, arg3));
    primaryFont != null &&
      this.fontManager.getFontStatus(primaryFont) === vx.NotLoaded &&
      this.fontManager.loadFont(primaryFont);
  }
  build(arg1, arg2) {
    let result = this.matchFont(arg2.fontFamily, arg2.fontWeight, arg2.fontStyle);
    this._font = result;
    let result2 = FXe(arg2),
      fontCollection = (result?.library ?? this.fontManager.builtInFontLibrary).fontCollection,
      primaryFont = this.fontManager.getPrimaryFont(result);
    this.libraryVersion = this.fontManager.libraryVersion;
    this.pendingFonts.length = 0;
    let items = [];
    if (primaryFont != null)
      switch ((items.push(primaryFont), this.fontManager.getFontStatus(primaryFont))) {
        case vx.NotLoaded:
        case vx.Loading:
          items.push(this.fontManager.fallbackFonts[0].matchedFont);
          break;
        case vx.Loaded: {
          let key = primaryFont.key;
          if (
            this.missingCodepointsLibrary !== primaryFont.library ||
            this.missingCodepointsFont !== key ||
            this.missingCodepointsText !== arg1
          ) {
            let result3 = IXe(fontCollection, arg1, result2, [key]);
            if (
              (result3.layout(MXe),
              (this.missingCodepoints = result3.unresolvedCodepoints()),
              (this.missingCodepointsLibrary = primaryFont.library),
              (this.missingCodepointsFont = key),
              (this.missingCodepointsText = arg1),
              this.missingCodepoints.length === 0)
            )
              return this.replaceParagraph(result3);
            result3.delete();
          }
          let number = 0;
          for (let value of this.fontManager.fallbackFonts) {
            if (number === this.missingCodepoints.length) break;
            if (this.fontManager.getFontStatus(value.matchedFont) !== vx.Failed) {
              let value2 = number;
              for (let value3 = number; value3 < this.missingCodepoints.length; value3++) {
                let value4 = this.missingCodepoints[value3];
                value.hasCodepoint(value4) &&
                  ((this.missingCodepoints[value3] = this.missingCodepoints[number]),
                  (this.missingCodepoints[number] = value4),
                  number++);
              }
              number !== value2 && items.push(value.matchedFont);
            }
          }
          break;
        }
        case vx.Failed:
      }
    let items2 = [];
    for (let value of items)
      switch (this.fontManager.getFontStatus(value)) {
        case vx.NotLoaded:
        case vx.Loading:
          (this.fontManager.loadFont(value), this.pendingFonts.push(value));
          break;
        case vx.Loaded:
          items2.push(value.key);
          break;
        case vx.Failed:
      }
    return this.replaceParagraph(IXe(fontCollection, arg1, result2, items2));
  }
  layoutAutoWidth() {
    let _paragraph = this._paragraph;
    if (_paragraph == null) throw Error(`Paragraph laid out before it was built`);
    _paragraph.layout(MXe);
    _paragraph.layout(_paragraph.getMaxIntrinsicWidth());
  }
  isOutdated() {
    if (this._paragraph == null) return false;
    if (this.libraryVersion !== this.fontManager.libraryVersion) return true;
    for (let value of this.pendingFonts)
      switch (this.fontManager.getFontStatus(value)) {
        case vx.NotLoaded:
        case vx.Loading:
          break;
        case vx.Loaded:
        case vx.Failed:
          return true;
      }
    return false;
  }
  delete() {
    this._paragraph &&= (this._paragraph.delete(), void 0);
  }
  matchFont(arg1, arg2, arg3) {
    return this.fontManager.matchFont(arg1, d6(arg2), arg3 === `italic`);
  }
  replaceParagraph(arg1) {
    this._paragraph && this._paragraph.delete();
    this._paragraph = arg1;
    return arg1;
  }
};
function NXe(arg1) {
  return Math.round(arg1.getAlphabeticBaseline());
}

function PXe(arg1) {
  let lineMetricsAt = arg1.getLineMetricsAt(0);
  return lineMetricsAt == null ? arg1.getHeight() : lineMetricsAt.height;
}

function FXe(arg1) {
  let fontSize = arg1.fontSize,
    result = rUe(arg1.fontWeight),
    result2 = iUe(arg1.fontStyle),
    value = fontSize,
    lineHeight = arg1.lineHeight;
  arg1.strut != null && ((value = arg1.strut.fontSize), (lineHeight = arg1.strut.lineHeight));
  let value2;
  lineHeight != null && lineHeight > 0 && (value2 = o3(lineHeight, value));
  return {
    applyRoundingHack: false,
    textAlign: eUe(arg1.textAlign),
    ellipsis: arg1.ellipsis,
    maxLines: arg1.maxLines,
    strutStyle: {
      strutEnabled: true,
      forceStrutHeight: true,
      fontSize: value,
      heightMultiplier: value2,
      halfLeading: true,
      fontStyle: {
        weight: result,
        slant: result2,
      },
    },
    textStyle: {
      color: arg1.color ?? [0, 0, 0, 0],
      fontSize,
      heightMultiplier: arg1.lineHeight == null ? void 0 : o3(arg1.lineHeight, fontSize),
      halfLeading: true,
      letterSpacing: arg1.letterSpacing,
      fontStyle: {
        weight: result,
        slant: result2,
      },
      fontVariations: [
        {
          axis: `wght`,
          value: d6(arg1.fontWeight),
        },
        {
          axis: `slnt`,
          value: aUe(arg1.fontStyle),
        },
      ],
    },
  };
}

function IXe(arg1, arg2, arg3, arg4) {
  arg3.textStyle.fontFamilies = arg4;
  arg4.length === 0 ? (arg3.strutStyle.fontFamilies = []) : (arg3.strutStyle.fontFamilies = [arg4[0]]);
  let result = q.ParagraphBuilder.MakeFromFontCollection(arg3, arg1);
  result.addText(arg2);
  let result2 = result.build();
  result.delete();
  return result2;
}

var TextNode = class extends SceneNode {
  constructor(arg1, arg2) {
    super(arg1, `text`, arg2);
    this.dirtyParagraph = true;
    this.dirtyParagraphLayout = true;
    this.textParagraph = void 0;
    this._fillPath = null;
    this.lowDetailPath = null;
    this._fillPathBoundingBox = new Q4();
    this.fillPathDirty = true;
    this._textLayoutBounds = new Q4();
    this.isTextHidden = false;
  }
  computeLocalBounds(arg1) {
    arg1.copyFrom(this.textLayoutBounds());
    this.properties.textGrowth === `fixed-width-height` && (arg1.height = this.properties.height);
  }
  textLayoutBounds() {
    if (this.destroyed) return new Q4();
    if (!this.manager) throw Error(`Must be attached to a SceneGraph to layout text!`);
    let paragraph = this.getParagraph(this.manager.skiaRenderer),
      result = Math.ceil(paragraph.getHeight());
    switch ((Number.isFinite(result) || (result = 0), this.properties.textGrowth)) {
      case `fixed-width`:
      case `fixed-width-height`:
        this._textLayoutBounds.setXYWH(0, 0, this.properties.width, result);
        break;
      default:
        this._textLayoutBounds.setXYWH(0, 0, Math.ceil(paragraph.getMaxIntrinsicWidth()), result);
    }
    return this._textLayoutBounds;
  }
  onInsertToScene(arg1) {
    super.onInsertToScene(arg1);
    this.textParagraph ??= new yx(arg1.skiaRenderer.fontManager);
    this.textParagraph.requestFont(
      this.properties.resolved.fontFamily ?? `Inter`,
      this.properties.resolved.fontWeight,
      this.properties.resolved.fontStyle,
    );
  }
  onFontsChanged() {
    !this.dirtyParagraph &&
      this.textParagraph != null &&
      this.textParagraph.isOutdated() &&
      ((this.dirtyParagraph = true),
      (this.fillPathDirty = true),
      this.invalidateLayout(),
      this.invalidateVisual(Qb.Shape));
  }
  onPropertyChanged(arg1) {
    (arg1 === `fontFamily` ||
      arg1 === `textAlign` ||
      arg1 === `fontWeight` ||
      arg1 === `fontStyle` ||
      arg1 === `textContent` ||
      arg1 === `textGrowth` ||
      arg1 === `lineHeight` ||
      arg1 === `letterSpacing` ||
      arg1 === `fontSize`) &&
      ((this.dirtyParagraph = true), (this.fillPathDirty = true));
    arg1 === `textAlignVertical` && (this.fillPathDirty = true);
    arg1 === `width` &&
      (this.properties.textGrowth === `fixed-width` ||
        this.properties.textGrowth === `fixed-width-height`) &&
      ((this.dirtyParagraphLayout = true), (this.fillPathDirty = true));
    (arg1 === `fontFamily` ||
      arg1 === `fontWeight` ||
      arg1 === `fontStyle` ||
      arg1 === `textContent` ||
      arg1 === `lineHeight` ||
      arg1 === `letterSpacing` ||
      arg1 === `fontSize`) &&
      this.invalidateLayout();
    super.onPropertyChanged(arg1);
  }
  getTextAreaInfo(arg1) {
    let result = this.localBounds(),
      fontSize = this.properties.resolved.fontSize,
      paragraph = this.getParagraph(arg1),
      text = `start`;
    switch (this.properties.textAlignVertical) {
      case `middle`:
        text = `center`;
        break;
      case `bottom`:
        text = `end`;
    }
    return {
      bounds: result,
      lineBaseline: NXe(paragraph),
      style: {
        color: this.getFirstFillColor() ?? `black`,
        justifyContent: text,
        lineHeight: `${PXe(paragraph)}px`,
        fontSize: `${fontSize}px`,
        textAlign: this.properties.resolved.textAlign,
        fontWeight: this.properties.resolved.fontWeight,
        fontStyle: this.properties.resolved.fontStyle,
        letterSpacing: `${this.properties.resolved.letterSpacing / fontSize}em`,
        fontFamily: this.textParagraph?.cssFontFamily,
      },
    };
  }
  getParagraphPosition(arg1) {
    let paragraph = this.getParagraph(arg1),
      items = [(-1 * this.properties.resolved.letterSpacing) / 2, 0];
    if (this.properties.textGrowth != null && this.properties.textGrowth !== `auto`)
      switch (this.properties.textAlignVertical) {
        case `top`:
          break;
        case `middle`:
          items[1] = (this.localBounds().height - paragraph.getHeight()) / 2;
          break;
        case `bottom`:
          items[1] += this.localBounds().height - paragraph.getHeight();
      }
    return items;
  }
  classifyVisualChange(arg1) {
    switch (arg1) {
      case `fontFamily`:
      case `textAlign`:
      case `textAlignVertical`:
      case `fontWeight`:
      case `textContent`:
      case `textGrowth`:
      case `lineHeight`:
      case `letterSpacing`:
      case `fontSize`:
      case `fontStyle`:
        return Qb.Shape;
    }
    return super.classifyVisualChange(arg1);
  }
  computeSilhouetteLocalBounds(arg1) {
    if (this.manager == null) throw Error(`Must be attached to a SceneGraph to query visual bounds!`);
    arg1.copyFrom(this.getFillPath(this.manager.skiaRenderer).bounds);
  }
  getParagraph(arg1) {
    let textGrowth = this.properties.textGrowth,
      fontSize = this.properties.resolved.fontSize;
    this.textParagraph ??= new yx(arg1.fontManager);
    let textParagraph = this.textParagraph,
      paragraph = textParagraph.paragraph;
    if (
      ((this.dirtyParagraph || paragraph == null) &&
        ((paragraph = textParagraph.build(this.properties.textContent ?? ``, {
          fontFamily: this.properties.resolved.fontFamily ?? `Inter`,
          fontSize,
          fontWeight: this.properties.resolved.fontWeight,
          fontStyle: this.properties.resolved.fontStyle,
          lineHeight:
            this.properties.resolved.lineHeight === 0
              ? void 0
              : Math.round(this.properties.resolved.lineHeight * fontSize),
          letterSpacing: this.properties.resolved.letterSpacing,
          textAlign: this.properties.textAlign,
        })),
        (this.dirtyParagraph = false),
        (this.dirtyParagraphLayout = true),
        (this.fillPathDirty = true)),
      this.dirtyParagraphLayout)
    ) {
      switch (textGrowth) {
        case `auto`:
          textParagraph.layoutAutoWidth();
          break;
        case `fixed-width`:
        case `fixed-width-height`:
          paragraph.layout(Math.ceil(this.properties.width ?? 0));
      }
      this.dirtyParagraphLayout = false;
      this.fillPathDirty = true;
    }
    return paragraph;
  }
  getFillPath(arg1) {
    if (this.fillPathDirty || this._fillPath == null) {
      this._fillPath &&= (this._fillPath.delete(), null);
      this.lowDetailPath?.delete();
      this.lowDetailPath = null;
      let path = this.getParagraph(arg1).getPath(),
        paragraphPosition = this.getParagraphPosition(arg1);
      if (paragraphPosition[0] !== 0 || paragraphPosition[1] !== 0) {
        let result2 = path.makeTransformed([
          1,
          0,
          paragraphPosition[0],
          0,
          1,
          paragraphPosition[1],
          0,
          0,
          1,
        ]);
        path.delete();
        path = result2;
      }
      let result = path.computeTightBounds();
      this._fillPath = path;
      this._fillPathBoundingBox.set(result[0], result[1], result[2], result[3]);
      this.fillPathDirty = false;
      this.sdfPathsDirty = true;
    }
    return {
      path: this._fillPath,
      bounds: this._fillPathBoundingBox,
    };
  }
  shapePath() {
    if (this.manager) return this.getFillPath(this.manager.skiaRenderer).path;
  }
  registerSDFPaths() {
    if (this.needsSDF()) {
      let result = this.localBounds();
      this.manager?.sdfManager.updateSDFPathsForNode(this, [
        {
          width: result.width,
          height: result.height,
          path: this.getFillPath(this.manager.skiaRenderer).path,
        },
      ]);
    } else this.manager?.sdfManager.updateSDFPathsForNode(this);
  }
  getLowDetailPath(arg1) {
    if (this.lowDetailPath != null) return this.lowDetailPath;
    let paragraph = this.getParagraph(arg1),
      paragraphPosition = this.getParagraphPosition(arg1),
      fontSize = this.properties.resolved.fontSize,
      pathBuilder = new q.PathBuilder();
    for (let value of paragraph.getLineMetrics()) {
      if (value.width <= 0) continue;
      let value2 = paragraphPosition[0] + value.left,
        value3 = paragraphPosition[1] + value.baseline;
      pathBuilder.addRect([
        value2,
        value3 - fontSize * 0.45,
        value2 + value.width,
        value3 - fontSize * 0.2,
      ]);
    }
    this.lowDetailPath = pathBuilder.detachAndDelete();
    return this.lowDetailPath;
  }
  render(arg1, arg2, arg3, arg4, arg5, arg6) {
    return kw(arg5) && this.isTextHidden ? false : super.render(arg1, arg2, arg3, arg4, arg5, arg6);
  }
  hasOverlappingRendering() {
    let resolved = this.properties.resolved;
    return b6(resolved.effects) ? true : N6(resolved.fills) === M6.Overlapping;
  }
  renderContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    let result = this.localBounds(),
      path = this.getFillPath(arg1).path;
    kw(arg5) &&
      !this.hasSDFBasedShaders &&
      this.properties.resolved.fontSize * arg4 < 2 &&
      (path = this.getLowDetailPath(arg1));
    this.updateSDFPaths();
    let result2 = arg1.renderFills(
      arg2,
      path,
      this.properties.resolved.fills,
      result.width,
      result.height,
      arg4,
      arg5,
      this,
      arg6,
    );
    if ((result2 || arg1.shadowRenderer.drawInnerShadows(arg2, this, arg4, arg5), arg5 === Ow.PDF)) {
      let paragraphPosition = this.getParagraphPosition(arg1);
      arg2.drawParagraph(this.getParagraph(arg1), paragraphPosition[0], paragraphPosition[1]);
    }
    return result2;
  }
  describeSilhouette(arg1) {
    if (this.manager) {
      let fills = this.properties.resolved.fills;
      arg1.fillPath = this.getFillPath(this.manager.skiaRenderer).path;
      arg1.fillIncluded = P6(fills) || y6(this.properties.resolved.effects) != null;
      arg1.fillOpaque = F6(fills);
    }
  }
  supportsImageFill() {
    return true;
  }
  destroy() {
    super.destroy();
    this.isTextHidden = false;
    this._fillPath &&= (this._fillPath.delete(), null);
    this.lowDetailPath?.delete();
    this.lowDetailPath = null;
    this.fillPathDirty = true;
    this.textParagraph?.delete();
  }
  exportSvg(arg1) {
    arg1.beginEffects();
    this.manager && arg1.fills(this.getFillPath(this.manager.skiaRenderer).path);
    arg1.innerShadows();
    arg1.endEffects();
  }
  exportCode(arg1) {
    if (!arg1.canExportNode(this)) return;
    let options = {},
      result = Hb(arg1, this),
      result2 = tZe(this.properties.resolved.textContent ?? ``);
    Cx(options, result, Sx.Silhouette);
    wx(options, result);
    nZe(options, result);
    this.getParagraph(arg1.sceneManager.skiaRenderer);
    let font = this.textParagraph?.font;
    font && arg1.registerFontUsage(font);
    let resolved = this.properties.resolved,
      fontSize = resolved.fontSize,
      lineHeight = resolved.lineHeight;
    options.lineHeight = lineHeight === 0 ? `normal` : zb(Math.round(lineHeight * fontSize));
    (resolved.textGrowth === `auto` || resolved.textGrowth == null) && (options.whiteSpace = `nowrap`);
    options.backdropFilter
      ? ($Xe(options),
        arg1.emitMaskedWithShadow(options, () => {
          arg1.elementFor(this, `div`, {
            style: options,
            text: result2,
          });
        }))
      : arg1.elementFor(this, `div`, {
          style: options,
          text: result2,
        });
  }
  isEmpty() {
    return !this.properties.textContent;
  }
  getSnapPoints() {
    if (!this.manager) throw Error(`Must be attached to a SceneGraph to query snap points!`);
    let snapPoints = super.getSnapPoints();
    if (this.properties.resolved.rotation == null || f3(this.properties.resolved.rotation, 0)) {
      let paragraphPosition = this.getParagraphPosition(this.manager.skiaRenderer),
        paragraph = this.getParagraph(this.manager.skiaRenderer),
        worldBounds = this.getWorldBounds();
      paragraphPosition[0] += worldBounds.left;
      paragraphPosition[1] += worldBounds.top;
      let lineMetrics = paragraph.getLineMetrics();
      for (let value of lineMetrics)
        (snapPoints.push([
          paragraphPosition[0] + value.left,
          paragraphPosition[1] + Math.round(value.ascent),
        ]),
          snapPoints.push([
            paragraphPosition[0] + value.left + value.width,
            paragraphPosition[1] + Math.round(value.ascent),
          ]),
          (paragraphPosition[1] += value.height));
    }
    return snapPoints;
  }
  hideText() {
    this.isTextHidden = true;
    this.damage();
  }
  showText() {
    this.isTextHidden = false;
    this.damage();
  }
};
var LXe = class {
  constructor(arg1, arg2) {
    this.node = arg1;
    this.sceneManager = arg2;
  }
  onEnter(arg1) {
    arg1.snapshotProperties(this.node, [`textContent`]);
    this.node.hideText();
  }
  onExit(arg1) {
    this.node.showText();
    this.node.isEmpty() && arg1.deleteNode(this.node);
    this.sceneManager.selectionManager.selectNode(this.node, false, true);
  }
  allowsMultiline() {
    return true;
  }
  getText() {
    return this.node.properties.resolved.textContent ?? ``;
  }
  setText(arg1, arg2) {
    arg1.update(this.node, {
      textContent: arg2,
    });
  }
  getOverlayInfo() {
    let textAreaInfo = this.node.getTextAreaInfo(this.sceneManager.skiaRenderer);
    if (!textAreaInfo) return;
    let value = new w6();
    value.append(this.sceneManager.camera.worldTransform);
    value.append(this.node.getWorldMatrix());
    return {
      bounds: textAreaInfo.bounds,
      style: textAreaInfo.style,
      transform: value,
      lineBaseline: textAreaInfo.lineBaseline,
    };
  }
};
function RXe(arg1) {
  if (arg1 == null || arg1.length === 0) return false;
  let value = arg1.length % 2 == 1,
    number = 0;
  for (let number2 = 0; number2 < arg1.length; number2++) {
    let value2 = arg1[number2];
    if (!Number.isFinite(value2) || value2 < 0) return false;
    (value || number2 % 2 == 1) && (number += value2);
  }
  return number > 0;
}

function zXe(arg1) {
  if (RXe(arg1)) return xx(arg1);
}

function xx(arg1) {
  let items = [];
  if (arg1 == null) return items;
  for (let value of arg1) items.push(value);
  if (arg1.length % 2 == 1) for (let value of arg1) items.push(value);
  return items;
}

function BXe(arg1) {
  let number = 0;
  for (let value of arg1) number += value;
  return number;
}

var Sx = (function (arg1) {
  arg1[(arg1.Box = 0)] = `Box`;
  arg1[(arg1.BoxWithChildren = 1)] = `BoxWithChildren`;
  arg1[(arg1.Silhouette = 2)] = `Silhouette`;
  return arg1;
})({});
function Cx(arg1, arg2, arg3) {
  arg1.boxSizing = `border-box`;
  HXe(arg1, arg2);
  WXe(arg1, arg2);
  GXe(arg1, arg2);
  QXe(arg1, arg2, arg3);
  m6t(arg1, arg2);
}

function wx(arg1, arg2) {
  let { node, writer } = arg2,
    positionOverride = writer.getPositionOverride(node);
  positionOverride
    ? ((arg1.position = `absolute`),
      (arg1.left = zb(positionOverride.left)),
      (arg1.top = zb(positionOverride.top)))
    : writer.isExportRoot(node) ||
      !node.hasParent() ||
      node.isInLayout() ||
      ((arg1.position = `absolute`),
      (arg1.left = zb(arg2.properties.x)),
      (arg1.top = zb(arg2.properties.y)));
}

function VXe(arg1, arg2) {
  let { properties } = arg2;
  switch (properties.layoutMode) {
    case z6.Horizontal:
      ((arg1.display = `flex`), (arg1.flexDirection = `row`));
      break;
    case z6.Vertical:
      ((arg1.display = `flex`), (arg1.flexDirection = `column`));
      break;
    case z6.None:
      break;
    default: {
      let layoutMode = properties.layoutMode;
      throw Error(`Unhandled layout mode: ${layoutMode}`);
    }
  }
  if (properties.layoutMode !== z6.None) {
    properties.layoutChildSpacing != null && (arg1.gap = zb(properties.layoutChildSpacing));
    let result = sZe(properties.layoutPadding);
    result.some((item) => item !== 0) && (arg1.padding = cZe(result));
    arg1.justifyContent = aZe(properties.layoutJustifyContent);
    arg1.alignItems = oZe(properties.layoutAlignItems);
  }
}

function HXe(arg1, arg2) {
  let { node, properties } = arg2;
  if (node instanceof TextNode) {
    rZe(arg1, Hb(arg2.writer, node));
    return;
  }
  let result = UXe(arg2);
  Tx(arg1, `width`, `horizontalSizing`, properties.width, properties.horizontalSizing, node, result);
  Tx(arg1, `height`, `verticalSizing`, properties.height, properties.verticalSizing, node, result);
}

function UXe(arg1) {
  return arg1.node.isInLayout() && !arg1.writer.isDetachedFromLayout(arg1.node);
}

function WXe(arg1, arg2) {
  let { properties } = arg2,
    items = [];
  qBe(properties.rotation) && items.push(`rotate(${Rb(c3(properties.rotation))}deg)`);
  properties.flipX && items.push(`scaleX(-1)`);
  properties.flipY && items.push(`scaleY(-1)`);
  items.length && ((arg1.transform = items.join(` `)), (arg1.transformOrigin = `top left`));
}

function GXe(arg1, arg2) {
  let { properties } = arg2;
  properties.opacity !== 1 && (arg1.opacity = Rb(properties.opacity));
}

function KXe(arg1, arg2) {
  let { properties } = arg2,
    result = d6t(properties.strokeFills);
  if (!result || !properties.strokeWidth) return;
  let result2 = JXe(result, properties.width, properties.height);
  if (!result2) return;
  let result3 = qXe(properties.lineDash, properties.lineCap ?? K6.Butt);
  if (result3 == null) return;
  let result4 = properties.strokeWidth.map(Rb),
    [value, value2, value3, value4] = result4,
    value5 = value === value2 && value2 === value3 && value3 === value4,
    value6 = properties.strokeAlignment ?? W6.Center;
  if (value6 === W6.Center || value6 === W6.Outside) {
    if (value5 && !result2.borderImage) {
      value > 0 &&
        ((arg1.outline = `${zb(value)} ${result3} ${result2.color}`),
        value6 === W6.Center && (arg1.outlineOffset = zb(-value / 2)));
      return;
    }
    arg1.boxSizing = `content-box`;
    XXe(arg1, result4, result2, result3);
    value6 === W6.Outside
      ? (arg1.margin = `${zb(-value)} ${zb(-value2)} ${zb(-value3)} ${zb(-value4)}`)
      : ((arg1.margin = `${zb(-value / 2)} ${zb(-value2 / 2)} ${zb(-value3 / 2)} ${zb(-value4 / 2)}`),
        properties.width && (arg1.width = zb(properties.width - (value4 + value2) / 2)),
        properties.height && (arg1.height = zb(properties.height - (value + value3) / 2)));
  } else value5 ? value > 0 && YXe(arg1, value, result2, result3) : XXe(arg1, result4, result2, result3);
}

function qXe(arg1, arg2) {
  if (!RXe(arg1)) return `solid`;
  let result = xx(arg1);
  for (let number = 0; number < result.length; number += 2) if (result[number] > 0) return `dashed`;
  switch (arg2) {
    case K6.Butt:
      return;
    case K6.Round:
    case K6.Square:
      return `dotted`;
    default:
      throw Error(`Unhandled line cap: ${arg2}`);
  }
}

function JXe(arg1, arg2, arg3) {
  switch (arg1.type) {
    case T6.Color:
      return {
        color: arg1.color,
      };
    case T6.LinearGradient:
    case T6.RadialGradient:
    case T6.AngularGradient: {
      let result = f6t(arg1, arg2, arg3);
      return result
        ? {
            color: `transparent`,
            borderImage: result,
          }
        : void 0;
    }
    case T6.Image:
    case T6.MeshGradient:
    case T6.Shader:
      return;
    default:
      throw Error(`Unhandled stroke fill type: ${JSON.stringify(arg1)}`);
  }
}

function YXe(arg1, arg2, arg3, arg4) {
  arg3.borderImage
    ? ((arg1.borderWidth = zb(arg2)),
      (arg1.borderStyle = arg4),
      (arg1.borderColor = arg3.color),
      (arg1.borderImage = `${arg3.borderImage} 1`))
    : (arg1.border = `${zb(arg2)} ${arg4} ${arg3.color}`);
}

function XXe(arg1, arg2, arg3, arg4) {
  arg1.borderWidth = arg2.map(zb).join(` `);
  arg1.borderStyle = arg4;
  arg1.borderColor = arg3.color;
  arg3.borderImage && (arg1.borderImage = `${arg3.borderImage} 1`);
}

function ZXe(arg1, arg2) {
  let { cornerRadius } = arg2.properties;
  if (!cornerRadius) return;
  let result = cornerRadius.map(Rb);
  result.every((item) => item === 0) ||
    (arg1.borderRadius = result.every((item) => item === result[0])
      ? zb(result[0])
      : result.map(zb).join(` `));
}

function QXe(arg1, arg2, arg3) {
  let { properties } = arg2,
    items = [],
    items2 = [],
    items3 = [],
    items4 = [];
  for (let value of properties.effects ?? [])
    if (value.enabled)
      switch (value.type) {
        case v6.DropShadow:
          switch (arg3) {
            case 0:
              items.push(
                `${zb(value.offsetX)} ${zb(value.offsetY)} ${zb(g6(value.radius) * 2)} ${value.color}`,
              );
              break;
            case 1:
            case 2:
              items2.push(
                `drop-shadow(${zb(value.offsetX)} ${zb(value.offsetY)} ${zb(g6(value.radius))} ${value.color})`,
              );
              break;
            default:
              throw Error(`Unhandled shadow outline: ${arg3}`);
          }
          break;
        case v6.InnerShadow:
          switch (arg3) {
            case 0:
            case 1:
              items.push(
                `inset ${zb(value.offsetX)} ${zb(value.offsetY)} ${zb(g6(value.radius) * 2)} ${value.color}`,
              );
              break;
            case 2:
              break;
            default:
              throw Error(`Unhandled shadow outline: ${arg3}`);
          }
          break;
        case v6.LayerBlur:
          items3.push(`blur(${zb(g6(value.radius))})`);
          break;
        case v6.BackgroundBlur:
          items4.push(`blur(${zb(g6(value.radius))})`);
          break;
        case v6.Glass:
          (items4.push(`blur(${zb(g6(value.radius))})`),
            arg1.backgroundColor == null &&
              u6(value.tint)[3] > 0 &&
              (arg1.backgroundColor = value.tint));
          break;
        case v6.Shader:
          break;
        default:
          throw Error(`Unhandled effect type: ${JSON.stringify(value)}`);
      }
  for (let value of items3) items2.push(value);
  items.length && (arg1.boxShadow = items.join(`, `));
  items2.length && (arg1.filter = items2.join(` `));
  items4.length && (arg1.backdropFilter = items4.join(` `));
}

function $Xe(arg1) {
  let text = `linear-gradient(#000 0 0)`;
  arg1.maskImage = text;
  arg1.maskClip = `text`;
  arg1.WebkitMaskImage = text;
  arg1.WebkitMaskClip = `text`;
}

function eZe(arg1, arg2) {
  let { properties } = arg2;
  properties.clip && (arg1.overflow = `hidden`);
}

function tZe(arg1) {
  return arg1
    .replace(
      /\r\n/g,
      `
`,
    )
    .replace(/\n+$/, ``);
}

function nZe(arg1, arg2) {
  let { properties } = arg2,
    result = p6t(arg1, arg2);
  arg1.fontFamily = uZe(properties.fontFamily);
  arg1.fontSize = zb(properties.fontSize);
  arg1.fontWeight = d6(properties.fontWeight);
  arg1.fontStyle = properties.fontStyle;
  arg1.letterSpacing = zb(properties.letterSpacing);
  arg1.textAlign = properties.textAlign;
  properties.textGrowth === `fixed-width-height` && !result && lZe(arg1, properties.textAlignVertical);
}

function Tx(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  switch (arg5) {
    case B6.Fixed:
      ((arg1[arg2] = zb(arg4)), iZe(arg6, arg2, arg7) && (arg1.flexShrink = 0));
      break;
    case B6.FitContent:
      ((arg1[arg2] = arg6.hasFixedSize(arg2 === `width` ? R6.Horizontal : R6.Vertical)
        ? zb(arg4)
        : `fit-content`),
        iZe(arg6, arg2, arg7) && (arg1.flexShrink = 0));
      break;
    case B6.FillContainer:
      arg7
        ? iZe(arg6, arg2, arg7)
          ? (arg1.flex = `1 1 0`)
          : (arg1[arg2] = `100%`)
        : (arg1[arg2] = zb(arg4));
      break;
    default:
      throw Error(`Unknown ${arg3}: ${arg5}`);
  }
}

function rZe(arg1, arg2) {
  let { node, properties } = arg2,
    result = UXe(arg2);
  switch (properties.textGrowth) {
    case `fixed-width`:
      Tx(arg1, `width`, `horizontalSizing`, properties.width, properties.horizontalSizing, node, result);
      break;
    case `fixed-width-height`:
      (Tx(
        arg1,
        `width`,
        `horizontalSizing`,
        properties.width,
        properties.horizontalSizing,
        node,
        result,
      ),
        Tx(
          arg1,
          `height`,
          `verticalSizing`,
          properties.height,
          properties.verticalSizing,
          node,
          result,
        ));
      break;
    case `auto`:
      break;
    default: {
      let textGrowth = properties.textGrowth;
      throw Error(`Unhandled text growth: ${textGrowth}`);
    }
  }
}

function iZe(arg1, arg2, arg3) {
  if (!arg3) return false;
  let layoutMode = arg1.parent?.properties.resolved.layoutMode;
  return (
    (arg2 === `width` && layoutMode === z6.Horizontal) ||
    (arg2 === `height` && layoutMode === z6.Vertical)
  );
}

function aZe(arg1) {
  switch (arg1) {
    case V6.Start:
      return `flex-start`;
    case V6.Center:
      return `center`;
    case V6.SpaceBetween:
      return `space-between`;
    case V6.SpaceAround:
      return `space-around`;
    case V6.End:
      return `flex-end`;
    default:
      throw Error(`Unhandled justify content: ${arg1}`);
  }
}

function oZe(arg1) {
  switch (arg1) {
    case H6.Start:
      return `flex-start`;
    case H6.Center:
      return `center`;
    case H6.End:
      return `flex-end`;
    default:
      throw Error(`Unhandled align items: ${arg1}`);
  }
}

function sZe(arg1) {
  return Array.isArray(arg1)
    ? [arg1[0], arg1[1], arg1[2 % arg1.length], arg1[3 % arg1.length]]
    : typeof arg1 == `number`
      ? [arg1, arg1, arg1, arg1]
      : [0, 0, 0, 0];
}

function cZe([value, value2, value3, value4]) {
  return value === value2 && value2 === value3 && value3 === value4
    ? zb(value)
    : value === value3 && value2 === value4
      ? `${zb(value)} ${zb(value2)}`
      : `${zb(value)} ${zb(value2)} ${zb(value3)} ${zb(value4)}`;
}

function lZe(arg1, arg2) {
  arg2 !== `top` &&
    ((arg1.display = `flex`),
    (arg1.flexDirection = `column`),
    (arg1.justifyContent = arg2 === `middle` ? `center` : `flex-end`));
}

function uZe(arg1) {
  return arg1 ? `${_Ke(arg1)}, system-ui, sans-serif` : `system-ui, sans-serif`;
}

var Ex = (function (arg1) {
  arg1[(arg1.Full = 0)] = `Full`;
  arg1[(arg1.OwnPaint = 1)] = `OwnPaint`;
  arg1[(arg1.Interior = 2)] = `Interior`;
  return arg1;
})({});
var dZe = class {
  constructor() {
    this.matrixArrayScratch = new Float32Array(9);
    this.silhouetteScratch = {
      fillPath: void 0,
      fillIncluded: false,
      fillOpaque: false,
      strokePath: void 0,
      strokeClip: void 0,
      strokeOpaque: false,
      childrenIncluded: false,
      childrenClip: void 0,
    };
    this.layerPaint = new q.Paint();
    this.maskPaint = new q.Paint();
    this.silhouettePaint = new q.Paint();
    this.maskPaint.setBlendMode(q.BlendMode.DstIn);
    this.silhouettePaint.setAntiAlias(true);
    this.silhouettePaint.setColorComponents(0, 0, 0, 1);
  }
  draw(arg1, arg2, arg3, arg4) {
    let result = this.describe(arg2),
      fillPath = result.fillPath,
      strokePath = result.strokePath,
      strokeClip = result.strokeClip,
      childrenClip = result.childrenClip,
      value = false,
      value2 = false,
      value3 = false;
    switch (arg3) {
      case 0:
        ((value = result.fillIncluded), (value2 = true), (value3 = result.childrenIncluded));
        break;
      case 1:
        ((value = result.fillIncluded), (value2 = true), (value3 = false));
        break;
      case 2:
        ((value = true), (value2 = false), (value3 = result.childrenIncluded && fillPath == null));
        break;
      default:
        throw Error(`Unhandled silhouette kind: ${arg3}`);
    }
    if (
      (value && fillPath && arg1.drawPath(fillPath, arg4),
      value2 &&
        strokePath &&
        (strokeClip
          ? (arg1.save(),
            arg1.clipPath(strokeClip.path, strokeClip.op, true),
            arg1.drawPath(strokePath, arg4),
            arg1.restore())
          : arg1.drawPath(strokePath, arg4)),
      value3)
    ) {
      childrenClip && (arg1.save(), arg1.clipPath(childrenClip, q.ClipOp.Intersect, true));
      for (let value4 of arg2.children)
        value4.destroyed ||
          !value4.properties.resolved.enabled ||
          (value4.properties.resolved.opacity ?? 1) * value4.visualOpacity <= 0 ||
          !arg2.silhouetteIncludesChild(value4) ||
          (arg1.save(),
          arg1.concat(value4.getLocalMatrix().toArray(this.matrixArrayScratch)),
          this.draw(arg1, value4, 0, arg4),
          arg1.restore());
      childrenClip && arg1.restore();
    }
  }
  beginSilhouetteMask(arg1, arg2, arg3) {
    let silhouetteLocalBounds = arg2.getSilhouetteLocalBounds();
    this.layerPaint.setBlendMode(arg3);
    arg1.saveLayer(this.layerPaint, [
      silhouetteLocalBounds.minX,
      silhouetteLocalBounds.minY,
      silhouetteLocalBounds.maxX,
      silhouetteLocalBounds.maxY,
    ]);
  }
  endSilhouetteMask(arg1, arg2) {
    let silhouetteLocalBounds = arg2.getSilhouetteLocalBounds();
    arg1.saveLayer(this.maskPaint, [
      silhouetteLocalBounds.minX,
      silhouetteLocalBounds.minY,
      silhouetteLocalBounds.maxX,
      silhouetteLocalBounds.maxY,
    ]);
    this.draw(arg1, arg2, 0, this.silhouettePaint);
    arg1.restore();
    arg1.restore();
  }
  destroy() {
    this.layerPaint.delete();
    this.maskPaint.delete();
    this.silhouettePaint.delete();
  }
  silhouetteIsOpaque(arg1) {
    let result = this.describe(arg1);
    if ((result.fillIncluded && !result.fillOpaque) || (result.strokePath && !result.strokeOpaque))
      return false;
    let value = result.fillIncluded || result.strokePath != null;
    if (result.childrenIncluded)
      for (let value2 of arg1.children) {
        if (
          value2.destroyed ||
          !value2.properties.resolved.enabled ||
          (value2.properties.resolved.opacity ?? 1) * value2.visualOpacity <= 0 ||
          !arg1.silhouetteIncludesChild(value2)
        )
          continue;
        if (value2.rendersContentIntoLayer()) return false;
        let effects = value2.properties.resolved.effects;
        if (effects) {
          for (let value3 of effects)
            if (value3.enabled)
              switch (value3.type) {
                case v6.LayerBlur:
                case v6.Shader:
                  return false;
                case v6.DropShadow:
                case v6.InnerShadow:
                case v6.BackgroundBlur:
                case v6.Glass:
                  break;
                default:
                  throw Error(`Unhandled effect: ${value3}`);
              }
        }
        if (!this.silhouetteIsOpaque(value2)) return false;
        value = true;
      }
    return value;
  }
  describe(arg1) {
    let silhouetteScratch = this.silhouetteScratch;
    silhouetteScratch.fillPath = void 0;
    silhouetteScratch.fillIncluded = false;
    silhouetteScratch.fillOpaque = false;
    silhouetteScratch.strokePath = void 0;
    silhouetteScratch.strokeClip = void 0;
    silhouetteScratch.strokeOpaque = false;
    silhouetteScratch.childrenIncluded = false;
    silhouetteScratch.childrenClip = void 0;
    arg1.describeSilhouette(silhouetteScratch);
    return silhouetteScratch;
  }
};
function fZe(arg1) {
  return arg1.anchors.length - +!arg1.closed;
}

function Dx(arg1, arg2) {
  return arg1.out != null || arg2.in != null;
}

var Ox = class {
  constructor() {
    this.anchors = [];
    this.count = 0;
    this.index = 0;
  }
  reset(arg1) {
    this.anchors = arg1.anchors;
    this.count = fZe(arg1);
    this.index = 0;
  }
  get valid() {
    return this.index < this.count;
  }
  get from() {
    return this.anchors[this.index];
  }
  get to() {
    return this.anchors[(this.index + 1) % this.anchors.length];
  }
  next() {
    this.index++;
  }
};
var kx = 1e-6;
function pZe(arg1) {
  for (let value = arg1.length - 1; value >= 1; value--) {
    let value2 = arg1[value - 1],
      value3 = arg1[value];
    Math.abs(value3.x - value2.x) < kx &&
      Math.abs(value3.y - value2.y) < kx &&
      ((value2.in = value2.in ?? value3.in),
      (value2.out = value3.out ?? value2.out),
      arg1.splice(value, 1));
  }
  if (arg1.length > 1) {
    let value = arg1[0],
      value2 = arg1[arg1.length - 1];
    Math.abs(value.x - value2.x) < kx &&
      Math.abs(value.y - value2.y) < kx &&
      ((value.in = value.in ?? value2.in), (value.out = value.out ?? value2.out), arg1.pop());
  }
}

function mZe(arg1, arg2, arg3) {
  if (Dx(arg2, arg3)) {
    let value = arg2.out ?? arg2,
      value2 = arg3.in ?? arg3;
    arg1.cubicTo(value.x, value.y, value2.x, value2.y, arg3.x, arg3.y);
  } else arg1.lineTo(arg3.x, arg3.y);
}

function hZe(arg1, arg2) {
  let value = new Ox();
  for (let value2 of arg2) {
    let anchors = value2.anchors;
    if (anchors.length !== 0) {
      for (arg1.moveTo(anchors[0].x, anchors[0].y), value.reset(value2); value.valid; value.next())
        mZe(arg1, value.from, value.to);
      value2.closed && arg1.close();
    }
  }
}

function gZe(arg1, arg2, arg3) {
  let items = [];
  yZe(items, arg1, arg2, -Math.PI / 2, arg3);
  items[0].in = items[items.length - 1].in;
  items.pop();
  return {
    anchors: items,
    closed: true,
  };
}

function _Ze(arg1, arg2, arg3, arg4, arg5) {
  if (Math.abs(arg5) < 1e-9) {
    arg1.push({
      x: arg2.x + arg3.x * Math.cos(arg4),
      y: arg2.y + arg3.y * Math.sin(arg4),
    });
    return;
  }
  let result = Math.ceil(Math.abs(arg5) / (Math.PI / 2)),
    value = arg5 / result,
    value2 = (4 / 3) * Math.tan(value / 4);
  for (let number = 0; number <= result; number++) {
    let value3 = arg4 + number * value,
      result2 = Math.cos(value3),
      result3 = Math.sin(value3),
      options = {
        x: arg2.x + arg3.x * result2,
        y: arg2.y + arg3.y * result3,
      },
      value4 = -value2 * arg3.x * result3,
      value5 = value2 * arg3.y * result2;
    number > 0 &&
      (options.in = {
        x: options.x - value4,
        y: options.y - value5,
      });
    number < result &&
      (options.out = {
        x: options.x + value4,
        y: options.y + value5,
      });
    arg1.push(options);
  }
}

var vZe = 1e-9;
function yZe(arg1, arg2, arg3, arg4, arg5) {
  if (Math.abs(arg5) < vZe) {
    arg1.push({
      x: arg2.x + arg3.x * Math.cos(arg4),
      y: arg2.y + arg3.y * Math.sin(arg4),
    });
    return;
  }
  let value = arg4 + arg5,
    value2 = arg5 > 0 ? Math.PI / 2 : -Math.PI / 2,
    value3 = Math.floor(arg4 / value2 + vZe) + 1,
    value4 = Math.ceil(value / value2 - vZe) - 1,
    value5 = Math.max(0, value4 - value3 + 1) + 1,
    value6 = arg4,
    options = {
      x: arg2.x + arg3.x * Math.cos(value6),
      y: arg2.y + arg3.y * Math.sin(value6),
    };
  for (let number = 1; number <= value5; number++) {
    let value7 = number === value5 ? value : (value3 + number - 1) * value2,
      value8 = (4 / 3) * Math.tan((value7 - value6) / 4),
      result = Math.cos(value6),
      result2 = Math.sin(value6);
    options.out = {
      x: options.x - value8 * arg3.x * result2,
      y: options.y + value8 * arg3.y * result,
    };
    arg1.push(options);
    let result3 = Math.cos(value7),
      result4 = Math.sin(value7),
      options2 = {
        x: arg2.x + arg3.x * result3,
        y: arg2.y + arg3.y * result4,
      };
    options2.in = {
      x: options2.x + value8 * arg3.x * result4,
      y: options2.y - value8 * arg3.y * result3,
    };
    options = options2;
    value6 = value7;
  }
  arg1.push(options);
}

function bZe(arg1, arg2) {
  return (arg2 == null || Math.abs(arg2) >= 359.9999) && arg1 <= 1e-4;
}

function xZe(arg1, arg2, arg3, arg4, arg5) {
  arg3 = d3(0, arg3, 1);
  let value = arg5 == null || Math.abs(arg5) >= 359.9999,
    value2 = arg3 > 1e-4,
    value3 = arg1 / 2,
    value4 = arg2 / 2,
    value5 = value3,
    value6 = value4,
    value7 = arg3 * value5,
    value8 = arg3 * value6;
  if (value) {
    let items2 = [
      gZe(
        {
          x: value3,
          y: value4,
        },
        {
          x: value5,
          y: value6,
        },
        Math.PI * 2,
      ),
    ];
    value2 &&
      items2.push(
        gZe(
          {
            x: value3,
            y: value4,
          },
          {
            x: value7,
            y: value8,
          },
          -Math.PI * 2,
        ),
      );
    return items2;
  }
  let result = l3(-arg4),
    result2 = l3(-arg5),
    items = [];
  yZe(
    items,
    {
      x: value3,
      y: value4,
    },
    {
      x: value5,
      y: value6,
    },
    result,
    result2,
  );
  value2
    ? yZe(
        items,
        {
          x: value3,
          y: value4,
        },
        {
          x: value7,
          y: value8,
        },
        result + result2,
        -result2,
      )
    : items.push({
        x: value3,
        y: value4,
      });
  return [
    {
      anchors: items,
      closed: true,
    },
  ];
}

var Ax = 0.5522847498307936;
function jx(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  arg1.push({
    x: arg2,
    y: arg3,
    out: {
      x: arg2 + (arg4 - arg2) * Ax,
      y: arg3 + (arg5 - arg3) * Ax,
    },
  });
  arg1.push({
    x: arg6,
    y: arg7,
    in: {
      x: arg6 + (arg4 - arg6) * Ax,
      y: arg7 + (arg5 - arg7) * Ax,
    },
  });
}

function SZe(arg1, arg2, arg3) {
  let [value, value2, value3, value4] = p6(arg1, arg2, [
      Math.max(0, arg3?.[0] ?? 0),
      Math.max(0, arg3?.[1] ?? 0),
      Math.max(0, arg3?.[2] ?? 0),
      Math.max(0, arg3?.[3] ?? 0),
    ]),
    items = [];
  value > 0
    ? jx(items, 0, value, 0, 0, value, 0)
    : items.push({
        x: 0,
        y: 0,
      });
  value2 > 0
    ? jx(items, arg1 - value2, 0, arg1, 0, arg1, value2)
    : items.push({
        x: arg1,
        y: 0,
      });
  value3 > 0
    ? jx(items, arg1, arg2 - value3, arg1, arg2, arg1 - value3, arg2)
    : items.push({
        x: arg1,
        y: arg2,
      });
  value4 > 0
    ? jx(items, value4, arg2, 0, arg2, 0, arg2 - value4)
    : items.push({
        x: 0,
        y: arg2,
      });
  pZe(items);
  return [
    {
      anchors: items,
      closed: true,
    },
  ];
}

function CZe(arg1, arg2) {
  return [
    {
      closed: false,
      anchors: [
        {
          x: 0,
          y: 0,
        },
        {
          x: arg1,
          y: arg2,
        },
      ],
    },
  ];
}

function wZe(arg1, arg2, arg3, arg4) {
  if (arg3 < 3) return [];
  let value = arg1 / 2,
    value2 = arg2 / 2,
    value3 = arg1 / 2,
    value4 = arg2 / 2,
    value5 = (2 * Math.PI) / arg3,
    value6 = -Math.PI / 2,
    items = [];
  for (let number = 0; number < arg3; number++) {
    let value8 = value6 + number * value5;
    items.push({
      x: value + value3 * Math.cos(value8),
      y: value2 + value4 * Math.sin(value8),
    });
  }
  let value7 = 1 / 0;
  for (let number = 0; number < arg3; number++) {
    let value8 = items[(number + 1) % arg3];
    value7 = Math.min(value7, $4(items[number], value8));
  }
  if (arg4 <= 0 || value7 < 1e-9) {
    let items3 = [];
    for (let value8 of items)
      items3.push({
        x: value8.x,
        y: value8.y,
      });
    return [
      {
        anchors: items3,
        closed: true,
      },
    ];
  }
  let result = Math.min(arg4, value7 / 2),
    items2 = [];
  for (let number = 0; number < arg3; number++) {
    let value8 = items[(number - 1 + arg3) % arg3],
      value9 = items[number],
      value10 = items[(number + 1) % arg3],
      result2 = HBe(n3(value8, value9)),
      result3 = HBe(n3(value10, value9)),
      result4 = d3(-1, _3(result2.x, result2.y, result3.x, result3.y), 1),
      value11 = Math.acos(result4) / 2;
    if (value11 < 1e-6 || value11 > Math.PI / 2 - 1e-6) {
      items2.push({
        x: value9.x,
        y: value9.y,
      });
      continue;
    }
    let value12 = result / Math.tan(value11),
      options = {
        x: value9.x + result2.x * value12,
        y: value9.y + result2.y * value12,
      },
      options2 = {
        x: value9.x + result3.x * value12,
        y: value9.y + result3.y * value12,
      },
      result5 = HBe({
        x: result2.x + result3.x,
        y: result2.y + result3.y,
      }),
      value13 = result / Math.sin(value11),
      options3 = {
        x: value9.x + result5.x * value13,
        y: value9.y + result5.y * value13,
      },
      result6 = r3(options3, options),
      value14 = r3(options3, options2) - result6;
    value14 > Math.PI && (value14 -= 2 * Math.PI);
    value14 < -Math.PI && (value14 += 2 * Math.PI);
    _Ze(
      items2,
      options3,
      {
        x: result,
        y: result,
      },
      result6,
      value14,
    );
  }
  pZe(items2);
  return [
    {
      anchors: items2,
      closed: true,
    },
  ];
}

function TZe(arg1) {
  let result = q.Path.MakeFromSVGString(arg1);
  if (result == null) return;
  let result2 = result.readSegments();
  result.delete();
  let items = [],
    value,
    number = 0,
    number2 = 0,
    number3 = 0;
  for (; number3 < result2.length; ) {
    let value2 = result2[number3++];
    switch (value2) {
      case q.PathVerb.Move: {
        let value3 = result2[number3++],
          value4 = result2[number3++];
        value = {
          anchors: [
            {
              x: value3,
              y: value4,
            },
          ],
          closed: false,
        };
        items.push(value);
        number = value3;
        number2 = value4;
        break;
      }
      case q.PathVerb.Line: {
        let value3 = result2[number3++],
          value4 = result2[number3++];
        if (value == null) return;
        value.anchors.push({
          x: value3,
          y: value4,
        });
        number = value3;
        number2 = value4;
        break;
      }
      case q.PathVerb.Quad:
      case q.PathVerb.Cubic: {
        if (value == null) return;
        let value3, value4, value5, value6, value7, value8;
        if (value2 === q.PathVerb.Quad) {
          let value10 = result2[number3++],
            value11 = result2[number3++];
          value7 = result2[number3++];
          value8 = result2[number3++];
          value3 = number + (2 / 3) * (value10 - number);
          value4 = number2 + (2 / 3) * (value11 - number2);
          value5 = value7 + (2 / 3) * (value10 - value7);
          value6 = value8 + (2 / 3) * (value11 - value8);
        } else
          ((value3 = result2[number3++]),
            (value4 = result2[number3++]),
            (value5 = result2[number3++]),
            (value6 = result2[number3++]),
            (value7 = result2[number3++]),
            (value8 = result2[number3++]));
        let value9 = value.anchors[value.anchors.length - 1];
        (Math.abs(value3 - value9.x) > kx || Math.abs(value4 - value9.y) > kx) &&
          (value9.out = {
            x: value3,
            y: value4,
          });
        let options = {
          x: value7,
          y: value8,
        };
        (Math.abs(value5 - value7) > kx || Math.abs(value6 - value8) > kx) &&
          (options.in = {
            x: value5,
            y: value6,
          });
        value.anchors.push(options);
        number = value7;
        number2 = value8;
        break;
      }
      case q.PathVerb.Close:
        if (value == null) break;
        if (value.anchors.length > 1) {
          let value3 = value.anchors[0],
            value4 = value.anchors[value.anchors.length - 1];
          Math.abs(value3.x - value4.x) < kx &&
            Math.abs(value3.y - value4.y) < kx &&
            ((value3.in = value4.in), value.anchors.pop());
        }
        ((value.closed = true), (value = void 0));
        break;
      default:
        return;
    }
  }
  if (items.length !== 0) return items;
}

function Mx(arg1) {
  return String(Math.round(arg1 * 1e3) / 1e3);
}

function EZe(arg1, arg2, arg3) {
  if (Dx(arg2, arg3)) {
    let value = arg2.out ?? arg2,
      value2 = arg3.in ?? arg3;
    arg1.push(
      `C${Mx(value.x)} ${Mx(value.y)} ${Mx(value2.x)} ${Mx(value2.y)} ${Mx(arg3.x)} ${Mx(arg3.y)}`,
    );
  } else arg1.push(`L${Mx(arg3.x)} ${Mx(arg3.y)}`);
}

function Nx(arg1) {
  let items = [];
  for (let value of arg1) {
    let anchors = value.anchors;
    if (anchors.length !== 0) {
      items.push(`M${Mx(anchors[0].x)} ${Mx(anchors[0].y)}`);
      for (let number = 1; number < anchors.length; number++)
        EZe(items, anchors[number - 1], anchors[number]);
      value.closed &&
        (anchors.length > 1 || Dx(anchors[0], anchors[0])) &&
        (EZe(items, anchors[anchors.length - 1], anchors[0]), items.push(`Z`));
    }
  }
  return items.join(` `);
}

var DZe = [1, 0, -1, 0];
var OZe = [0, 1, 0, -1];
var kZe = [-1, 1, 1, -1];
var AZe = [-1, -1, 1, 1];
var jZe = 0.001;
function MZe(arg1) {
  return AZe[arg1] < 0 ? 0 : 2;
}

function NZe(arg1) {
  return kZe[arg1] < 0 ? 3 : 1;
}

function PZe(arg1, arg2, arg3, arg4, arg5, arg6) {
  let value = false;
  switch (arg2) {
    case W6.Center:
      break;
    case W6.Inside:
      ((value = arg6 && arg5 !== K6.Butt), (value ||= LZe(arg1, arg3, arg4, arg6)));
      break;
    case W6.Outside:
      value = arg6 && arg5 !== K6.Butt;
      break;
    default:
      throw Error(`Unhandled stroke alignment: ${arg2}`);
  }
  return value;
}

function FZe(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  let result = IZe(arg1, arg2, arg3, arg4, arg5);
  if (arg7 && !result.coversShape) {
    let result2 = zZe(result, arg7, arg6);
    if (result2) return result2;
  }
  return RZe(result);
}

function IZe(arg1, arg2, arg3, arg4, arg5) {
  let number = 0.5,
    number2 = 0.5,
    value = true;
  switch (arg2) {
    case W6.Center:
      break;
    case W6.Inside:
      ((number = 0), (number2 = 1), (value = false));
      break;
    case W6.Outside:
      ((number = 1), (number2 = 0), (value = false));
      break;
    default:
      throw Error(`Unhandled stroke alignment: ${arg2}`);
  }
  let items = [],
    items2 = [];
  for (let number4 = 0; number4 < 4; number4++) {
    let value12 = arg3[number4] * number2;
    value || (value12 = Math.min(value12, number4 % 2 == 0 ? arg1.height : arg1.width));
    items.push(arg3[number4] * number);
    items2.push(value12);
  }
  let value2 = arg1.left - items[3],
    value3 = arg1.top - items[0],
    value4 = arg1.right + items[1],
    value5 = arg1.bottom + items[2];
  value &&
    ((value2 = Math.min(value2, arg1.right - items2[1])),
    (value3 = Math.min(value3, arg1.bottom - items2[2])),
    (value4 = Math.max(value4, arg1.left + items2[3])),
    (value5 = Math.max(value5, arg1.top + items2[0])));
  let value6 = arg1.left + items2[3],
    value7 = arg1.top + items2[0],
    value8 = arg1.right - items2[1],
    value9 = arg1.bottom - items2[2],
    value10 = value6 < value8 && value7 < value9,
    value11 = value6 >= value8 && value7 >= value9,
    items3 = [],
    items4 = [],
    items5 = [];
  for (let number4 = 0; number4 < 4; number4++) {
    let result = MZe(number4),
      result2 = NZe(number4),
      value12 = arg4[number4];
    items3.push(value12 + Math.min(items[result], items[result2]));
    items4.push(Math.max(0, value12 - items2[result2]));
    items5.push(Math.max(0, value12 - items2[result]));
  }
  let items6 = [];
  for (let number4 = 0; number4 < 4; number4++) {
    let value12 = (number4 + 1) % 4,
      value13 = kZe[number4] < 0 ? arg1.left : arg1.right,
      value14 = AZe[number4] < 0 ? arg1.top : arg1.bottom,
      value15 = number4 % 2 == 0 ? arg1.width : arg1.height;
    items6.push({
      kind: 0,
      start: 0,
      length: value15 - arg4[number4] - arg4[value12],
      x: value13 + DZe[number4] * arg4[number4],
      y: value14 + OZe[number4] * arg4[number4],
      directionX: DZe[number4],
      directionY: OZe[number4],
      outerWidth: items[number4],
      innerWidth: items2[number4],
    });
  }
  let items7 = [];
  for (let number4 = 0; number4 < 4; number4++) {
    let value12 = kZe[number4],
      value13 = AZe[number4],
      value14 = arg4[number4],
      value15 = value14 > 0 ? G6.Round : arg5,
      value16 = items3[number4],
      result = GZe(
        qZe(value16, value15),
        value12 < 0 ? value2 : value4,
        value13 < 0 ? value3 : value5,
        value12,
        value13,
        value16,
        value16,
      ),
      value17 = items4[number4],
      value18 = items5[number4],
      result2 = GZe(
        qZe(Math.min(value17, value18), G6.Round),
        value12 < 0 ? value6 : value8,
        value13 < 0 ? value7 : value9,
        value12,
        value13,
        value17,
        value18,
      ),
      value19 = result2;
    (value10 && result2.shape !== 0) ||
      (value19 = KZe(
        (value12 < 0 ? arg1.left : arg1.right) - value12 * value14,
        (value13 < 0 ? arg1.top : arg1.bottom) - value13 * value14,
      ));
    items7.push({
      kind: 1,
      start: 0,
      length: (Math.PI / 2) * value14,
      outer: result,
      inner: result2,
      pieceInner: value19,
      previous: items6[(number4 + 3) % 4],
      next: items6[number4],
    });
  }
  let items8 = [],
    number3 = 0;
  for (let number4 = 0; number4 < 4; number4++) {
    let value12 = items7[(number4 + 1) % 4];
    items6[number4].start = number3;
    number3 += items6[number4].length;
    items8.push(items6[number4]);
    value12.start = number3;
    number3 += value12.length;
    items8.push(value12);
  }
  return {
    sides: items6,
    corners: items7,
    segments: items8,
    perimeter: number3,
    hasHole: value10,
    coversShape: value11,
  };
}

function LZe(arg1, arg2, arg3, arg4) {
  let result = Math.min(arg2[0], arg1.height),
    result2 = Math.min(arg2[1], arg1.width),
    result3 = Math.min(arg2[2], arg1.height),
    result4 = Math.min(arg2[3], arg1.width),
    value = arg1.width - result4 - result2,
    value2 = arg1.height - result - result3;
  if (value <= 0 || value2 <= 0) return arg4;
  let result5 = Math.max(0, arg3[0] - result4),
    result6 = Math.max(0, arg3[0] - result),
    result7 = Math.max(0, arg3[1] - result2),
    result8 = Math.max(0, arg3[1] - result),
    result9 = Math.max(0, arg3[2] - result2),
    result10 = Math.max(0, arg3[2] - result3),
    result11 = Math.max(0, arg3[3] - result4),
    result12 = Math.max(0, arg3[3] - result3),
    value3 = value + jZe,
    value4 = value2 + jZe;
  return (
    result5 + result7 > value3 ||
    result11 + result9 > value3 ||
    result6 + result12 > value4 ||
    result8 + result10 > value4
  );
}

function RZe(arg1) {
  let corners = arg1.corners,
    pathBuilder = new q.PathBuilder();
  pathBuilder.moveTo(corners[0].outer.endX, corners[0].outer.endY);
  for (let number = 1; number <= 4; number++) Ix(pathBuilder, corners[number % 4].outer, 0, 1, false);
  if ((pathBuilder.close(), arg1.hasHole)) {
    pathBuilder.moveTo(corners[0].inner.endX, corners[0].inner.endY);
    for (let number = 4; number >= 1; number--) Ix(pathBuilder, corners[number % 4].inner, 0, 1, true);
    pathBuilder.close();
  }
  return pathBuilder.detachAndDelete();
}

function zZe(arg1, arg2, arg3) {
  let perimeter = arg1.perimeter;
  if (perimeter <= 0) return;
  let result = BXe(arg2),
    value = arg2[0],
    value2 = arg3 !== K6.Butt,
    items = [];
  for (let number2 = 0; number2 < 4; number2++) {
    let value4 = arg1.corners[number2];
    items.push(value4.start + value4.length / 2);
  }
  items[0] -= perimeter;
  items.push(items[0] + perimeter);
  let number = 0;
  for (let number2 = 0; number2 < 4; number2++) {
    let value4 = items[number2 + 1] - items[number2],
      result2 = Math.max(1, Math.round(value4 / result));
    number += (result2 * arg2.length) / 2;
  }
  if (number > 5e3) return;
  let pathBuilder = new q.PathBuilder(),
    value3 = new Float64Array(4),
    items2 = [];
  for (let number2 = 0; number2 < 4; number2++) {
    let value4 = items[number2],
      value5 = items[number2 + 1] - value4,
      result2 = Math.max(1, Math.round(value5 / result)),
      value6 = value5 / (result2 * result),
      value7 = (value * value6) / 2;
    items2.push(value7);
    for (let number3 = 0; number3 < result2; number3++) {
      let value8 = number3 * result;
      for (let number4 = 0; number4 < arg2.length; number4 += 2) {
        let value9 = arg2[number4];
        if ((number3 > 0 || number4 > 0) && (value9 > 0 || value2)) {
          let value10 = value4 + value8 * value6 - value7;
          BZe(pathBuilder, arg1, value10, value10 + value9 * value6, arg3, value3);
        }
        value8 += value9 + arg2[number4 + 1];
      }
    }
  }
  if (value > 0 || value2)
    for (let number2 = 0; number2 < 4; number2++) {
      let value4 = items[number2];
      BZe(pathBuilder, arg1, value4 - items2[(number2 + 3) % 4], value4 + items2[number2], arg3, value3);
    }
  return pathBuilder.detachAndDelete();
}

function BZe(arg1, arg2, arg3, arg4, arg5, arg6) {
  let segments = arg2.segments,
    value = segments.length,
    perimeter = arg2.perimeter,
    value2 = arg3,
    value3 = arg4;
  value2 < 0 && ((value2 += perimeter), (value3 += perimeter));
  let result = VZe(segments, value2, true),
    value4 = result;
  value3 > perimeter
    ? (value4 = value + VZe(segments, value3 - perimeter, false))
    : value3 > value2 && (value4 = VZe(segments, value3, false));
  for (let value5 = result; value5 <= value4; value5++) {
    let value6 = segments[value5 % value],
      value7 = value5 < value ? 0 : perimeter,
      Butt = K6.Butt;
    value5 === result && (Butt = arg5);
    let Butt2 = K6.Butt;
    switch ((value5 === value4 && (Butt2 = arg5), value6.kind)) {
      case 0:
        UZe(
          arg1,
          value6,
          Math.max(value2 - value7, value6.start) - value6.start,
          Math.min(value3 - value7, value6.start + value6.length) - value6.start,
          Butt,
          Butt2,
        );
        break;
      case 1:
        WZe(
          arg1,
          value6,
          HZe(value6, value2 - value7),
          HZe(value6, value3 - value7),
          value5 === result,
          value5 === value4,
          Butt,
          Butt2,
          arg6,
        );
        break;
      default:
        throw Error(`Unhandled ring segment: ${value6}`);
    }
  }
}

function VZe(arg1, arg2, arg3) {
  let value = -1;
  for (let number = 0; number < arg1.length; number++) {
    let value2 = arg1[number];
    if (value2.length > 0) {
      value = number;
      let value3 = value2.start + value2.length;
      if (arg3 ? arg2 < value3 : arg2 <= value3) break;
    }
  }
  return value;
}

function HZe(arg1, arg2) {
  return arg1.length > 0 ? d3(0, (arg2 - arg1.start) / arg1.length, 1) : arg2 <= arg1.start ? 0 : 1;
}

function UZe(arg1, arg2, arg3, arg4, arg5, arg6) {
  let value = arg2.directionY * arg2.outerWidth,
    value2 = -arg2.directionX * arg2.outerWidth,
    value3 = -arg2.directionY * arg2.innerWidth,
    value4 = arg2.directionX * arg2.innerWidth,
    value5 = arg2.x + arg2.directionX * arg3,
    value6 = arg2.y + arg2.directionY * arg3,
    value7 = arg2.x + arg2.directionX * arg4,
    value8 = arg2.y + arg2.directionY * arg4;
  arg1.moveTo(value5 + value, value6 + value2);
  arg1.lineTo(value7 + value, value8 + value2);
  Lx(arg1, value7 + value, value8 + value2, value7 + value3, value8 + value4, arg6);
  arg1.lineTo(value5 + value3, value6 + value4);
  arg5 !== K6.Butt && Lx(arg1, value5 + value3, value6 + value4, value5 + value, value6 + value2, arg5);
  arg1.close();
}

function WZe(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9) {
  arg5 ? Fx(arg2.outer, arg3, arg9, 0) : Px(arg2.previous, arg2.previous.length, true, arg9, 0);
  arg1.moveTo(arg9[0], arg9[1]);
  Ix(arg1, arg2.outer, arg3, arg4, false);
  arg6
    ? (Fx(arg2.outer, arg4, arg9, 0),
      Fx(arg2.pieceInner, arg4, arg9, 2),
      Lx(arg1, arg9[0], arg9[1], arg9[2], arg9[3], arg8))
    : (Px(arg2.next, 0, true, arg9, 0),
      arg1.lineTo(arg9[0], arg9[1]),
      Px(arg2.next, 0, false, arg9, 0),
      arg1.lineTo(arg9[0], arg9[1]));
  Ix(arg1, arg2.pieceInner, arg3, arg4, true);
  arg5
    ? (Fx(arg2.pieceInner, arg3, arg9, 0),
      Fx(arg2.outer, arg3, arg9, 2),
      Lx(arg1, arg9[0], arg9[1], arg9[2], arg9[3], arg7))
    : (Px(arg2.previous, arg2.previous.length, false, arg9, 0), arg1.lineTo(arg9[0], arg9[1]));
  arg1.close();
}

function Px(arg1, arg2, arg3, arg4, arg5) {
  let value = arg1.x + arg1.directionX * arg2,
    value2 = arg1.y + arg1.directionY * arg2;
  arg3
    ? ((arg4[arg5] = value + arg1.directionY * arg1.outerWidth),
      (arg4[arg5 + 1] = value2 - arg1.directionX * arg1.outerWidth))
    : ((arg4[arg5] = value - arg1.directionY * arg1.innerWidth),
      (arg4[arg5 + 1] = value2 + arg1.directionX * arg1.innerWidth));
}

function GZe(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  let value = arg2 - arg4 * arg6,
    value2 = arg3 - arg5 * arg7;
  return arg4 === arg5
    ? {
        shape: arg1,
        startX: arg2,
        startY: value2,
        cornerX: arg2,
        cornerY: arg3,
        endX: value,
        endY: arg3,
      }
    : {
        shape: arg1,
        startX: value,
        startY: arg3,
        cornerX: arg2,
        cornerY: arg3,
        endX: arg2,
        endY: value2,
      };
}

function KZe(arg1, arg2) {
  return {
    shape: 0,
    startX: arg1,
    startY: arg2,
    cornerX: arg1,
    cornerY: arg2,
    endX: arg1,
    endY: arg2,
  };
}

function qZe(arg1, arg2) {
  if (arg1 === 0) return 0;
  switch (arg2) {
    case G6.Miter:
      return 1;
    case G6.Bevel:
      return 2;
    case G6.Round:
      return 3;
    default:
      throw Error(`Unhandled line join: ${arg2}`);
  }
}

function Fx(arg1, arg2, arg3, arg4) {
  switch (arg1.shape) {
    case 0:
      ((arg3[arg4] = arg1.cornerX), (arg3[arg4 + 1] = arg1.cornerY));
      break;
    case 1:
    case 2:
      throw Error(`A corner with a line join has no points along it`);
    case 3:
      ((arg3[arg4] = w3(
        arg1.startX,
        arg1.startX + (arg1.cornerX - arg1.startX) * Ax,
        arg1.endX + (arg1.cornerX - arg1.endX) * Ax,
        arg1.endX,
        arg2,
      )),
        (arg3[arg4 + 1] = w3(
          arg1.startY,
          arg1.startY + (arg1.cornerY - arg1.startY) * Ax,
          arg1.endY + (arg1.cornerY - arg1.endY) * Ax,
          arg1.endY,
          arg2,
        )));
      break;
    default: {
      let shape = arg1.shape;
      throw Error(`Unhandled corner curve shape: ${shape}`);
    }
  }
}

function Ix(arg1, arg2, arg3, arg4, arg5) {
  switch (arg2.shape) {
    case 0:
      arg1.lineTo(arg2.cornerX, arg2.cornerY);
      break;
    case 1:
      arg5
        ? (arg1.lineTo(arg2.endX, arg2.endY),
          arg1.lineTo(arg2.cornerX, arg2.cornerY),
          arg1.lineTo(arg2.startX, arg2.startY))
        : (arg1.lineTo(arg2.startX, arg2.startY),
          arg1.lineTo(arg2.cornerX, arg2.cornerY),
          arg1.lineTo(arg2.endX, arg2.endY));
      break;
    case 2:
      arg5
        ? (arg1.lineTo(arg2.endX, arg2.endY), arg1.lineTo(arg2.startX, arg2.startY))
        : (arg1.lineTo(arg2.startX, arg2.startY), arg1.lineTo(arg2.endX, arg2.endY));
      break;
    case 3: {
      let startX = arg2.startX,
        startY = arg2.startY,
        value = arg2.startX + (arg2.cornerX - arg2.startX) * Ax,
        value2 = arg2.startY + (arg2.cornerY - arg2.startY) * Ax,
        value3 = arg2.endX + (arg2.cornerX - arg2.endX) * Ax,
        value4 = arg2.endY + (arg2.cornerY - arg2.endY) * Ax,
        endX = arg2.endX,
        endY = arg2.endY,
        value5 = (arg4 - arg3) / 3,
        result = w3(startX, value, value3, endX, arg3),
        result2 = w3(startY, value2, value4, endY, arg3),
        result3 = w3(startX, value, value3, endX, arg4),
        result4 = w3(startY, value2, value4, endY, arg4),
        value6 = result + T3(startX, value, value3, endX, arg3) * value5,
        value7 = result2 + T3(startY, value2, value4, endY, arg3) * value5,
        value8 = result3 - T3(startX, value, value3, endX, arg4) * value5,
        value9 = result4 - T3(startY, value2, value4, endY, arg4) * value5;
      arg5
        ? (arg1.lineTo(result3, result4), arg1.cubicTo(value8, value9, value6, value7, result, result2))
        : (arg1.lineTo(result, result2), arg1.cubicTo(value6, value7, value8, value9, result3, result4));
      break;
    }
    default: {
      let shape = arg2.shape;
      throw Error(`Unhandled corner curve shape: ${shape}`);
    }
  }
}

function Lx(arg1, arg2, arg3, arg4, arg5, arg6) {
  let value = (arg5 - arg3) / 2,
    value2 = (arg2 - arg4) / 2;
  switch (arg6) {
    case K6.Butt:
      arg1.lineTo(arg4, arg5);
      break;
    case K6.Square:
      (arg1.lineTo(arg2 + value, arg3 + value2),
        arg1.lineTo(arg4 + value, arg5 + value2),
        arg1.lineTo(arg4, arg5));
      break;
    case K6.Round: {
      let value3 = (arg2 - arg4) / 2,
        value4 = (arg3 - arg5) / 2,
        value5 = (arg2 + arg4) / 2 + value,
        value6 = (arg3 + arg5) / 2 + value2;
      arg1.cubicTo(
        arg2 + value * Ax,
        arg3 + value2 * Ax,
        value5 + value3 * Ax,
        value6 + value4 * Ax,
        value5,
        value6,
      );
      arg1.cubicTo(
        value5 - value3 * Ax,
        value6 - value4 * Ax,
        arg4 + value * Ax,
        arg5 + value2 * Ax,
        arg4,
        arg5,
      );
      break;
    }
    default:
      throw Error(`Unhandled line cap: ${arg6}`);
  }
}

function JZe(arg1, arg2, arg3, arg4, arg5, arg6) {
  let value = arg2,
    value2 = arg6,
    number = 0,
    value3;
  switch (arg3) {
    case W6.Center:
      break;
    case W6.Inside:
    case W6.Outside:
      switch (((value = arg2 * 2), arg6)) {
        case K6.Butt:
          break;
        case K6.Square:
          ((value2 = K6.Butt), (number = arg2 / 2));
          break;
        case K6.Round:
          ((value2 = K6.Butt), arg4 != null && (value3 = new q.PathBuilder()));
          break;
        default:
          throw Error(`Unhandled line cap: ${arg6}`);
      }
      break;
    default:
      throw Error(`Unhandled stroke alignment: ${arg3}`);
  }
  let value4;
  if ((arg4 != null && (value4 = XZe(arg1, arg4, number, value3, arg2 / 2)), value4 == null))
    return (value3?.delete(), arg1.makeStroked(YZe(value, arg5, arg6)));
  let result = value4.makeStroked(YZe(value, arg5, value2));
  value4.delete();
  return value3 == null
    ? result
    : (result != null && (value3.addPath(result), result.delete()), value3.detachAndDelete());
}

function YZe(arg1, arg2, arg3) {
  return {
    width: arg1,
    precision: 100,
    miter_limit: void 0,
    join: tUe(arg2),
    cap: nUe(arg3),
  };
}

function XZe(arg1, arg2, arg3, arg4, arg5) {
  let pathBuilder = new q.PathBuilder(),
    number = 0,
    contourMeasureIter = new q.ContourMeasureIter(arg1, false, 1);
  for (let result = contourMeasureIter.next(); result != null; result = contourMeasureIter.next()) {
    let result2 = result.length(),
      result3 = result.isClosed(),
      number2 = 0,
      number3 = 0;
    for (; number2 < result2 && number <= 5e3; ) {
      let value = arg2[number3],
        value2 = number2 - arg3,
        value3 = number2 + value + arg3;
      result3 || ((value2 = Math.max(value2, 0)), (value3 = Math.min(value3, result2)));
      ZZe(pathBuilder, result, result2, value2, value3);
      arg4 != null &&
        (QZe(arg4, result, result2, result3, value2, arg5),
        QZe(arg4, result, result2, result3, value3, arg5));
      number += 1;
      number2 += value + arg2[number3 + 1];
      number3 += 2;
      number3 === arg2.length && (number3 = 0);
    }
    result.delete();
  }
  if ((contourMeasureIter.delete(), number > 5e3)) pathBuilder.delete();
  else return pathBuilder.detachAndDelete();
}

function ZZe(arg1, arg2, arg3, arg4, arg5) {
  arg5 - arg4 >= arg3
    ? Rx(arg1, arg2, 0, arg3, true)
    : arg4 < 0
      ? (Rx(arg1, arg2, arg3 + arg4, arg3, true), Rx(arg1, arg2, 0, arg5, false))
      : arg5 > arg3
        ? (Rx(arg1, arg2, arg4, arg3, true), Rx(arg1, arg2, 0, arg5 - arg3, false))
        : Rx(arg1, arg2, arg4, arg5, true);
}

function Rx(arg1, arg2, arg3, arg4, arg5) {
  let segment = arg2.getSegment(arg3, arg4, true);
  segment != null &&
    (arg1.addPath(segment, arg5 ? q.Path.AddMode.Append : q.Path.AddMode.Extend), segment.delete());
}

function QZe(arg1, arg2, arg3, arg4, arg5, arg6) {
  let value = arg5;
  arg4 && (value = ((arg5 % arg3) + arg3) % arg3);
  let posTan = arg2.getPosTan(value);
  if (posTan == null) return;
  let value2 = -posTan[3] * arg6,
    value3 = posTan[2] * arg6;
  arg1.addCircle(posTan[0] + value2, posTan[1] + value3, arg6, false);
  arg1.addCircle(posTan[0] - value2, posTan[1] - value3, arg6, false);
}

var $Ze = class {
  constructor(arg1) {
    this.stateDirty = true;
    this.pathDirty = true;
    this.alignment = W6.Center;
    this.strokeFills = void 0;
    this.strokeWidth = void 0;
    this.lineDash = void 0;
    this.clipped = true;
    this.path = null;
    this.bounds = new Q4();
    this.node = arg1;
  }
  markDirty() {
    this.stateDirty = true;
    this.pathDirty = true;
  }
  onPropertyChanged(arg1) {
    switch (arg1) {
      case `width`:
      case `height`:
      case `cornerRadius`:
      case `pathData`:
      case `pathViewBox`:
      case `polygonCount`:
      case `ellipseInnerRadius`:
      case `ellipseStartAngle`:
      case `ellipseSweep`:
      case `strokeFills`:
      case `strokeWidth`:
      case `strokeAlignment`:
      case `fillRule`:
      case `lineJoin`:
      case `lineCap`:
      case `lineDash`:
        this.markDirty();
    }
  }
  updateState() {
    if (this.stateDirty) {
      this.stateDirty = false;
      let resolved = this.node.properties.resolved,
        strokeFills = resolved.strokeFills,
        strokeWidth = resolved.strokeWidth;
      if (
        ((this.alignment = nQe(this.node)),
        strokeFills != null &&
          strokeFills.length > 0 &&
          strokeWidth != null &&
          (strokeWidth[0] !== 0 || strokeWidth[1] !== 0 || strokeWidth[2] !== 0 || strokeWidth[3] !== 0))
      ) {
        if (
          ((this.strokeFills = strokeFills),
          (this.strokeWidth = strokeWidth),
          (this.lineDash = zXe(resolved.lineDash)),
          (this.clipped = true),
          zx(this.node.type))
        ) {
          let result = this.node.localBounds(),
            items = [0, 0, 0, 0];
          resolved.cornerRadius && (items = p6(result.width, result.height, resolved.cornerRadius));
          this.clipped = PZe(
            result,
            this.alignment,
            strokeWidth,
            items,
            resolved.lineCap ?? K6.Butt,
            this.lineDash != null,
          );
        }
      } else
        ((this.strokeFills = void 0),
          (this.strokeWidth = void 0),
          (this.lineDash = void 0),
          this.destroy());
    }
  }
  getFillOverlap() {
    this.updateState();
    return N6(this.strokeFills);
  }
  getPath(arg1) {
    this.updateState();
    let strokeWidth = this.strokeWidth;
    if (strokeWidth != null) {
      if (this.path == null || this.pathDirty) {
        let result = eQe(this.node, arg1, this.alignment, strokeWidth, this.lineDash);
        result ||= new q.Path();
        let result2 = result.computeTightBounds();
        if ((this.bounds.set(result2[0], result2[1], result2[2], result2[3]), this.lineDash)) {
          let result3 = eQe(this.node, arg1, this.alignment, strokeWidth, void 0);
          if (result3) {
            let result4 = result3.computeTightBounds();
            this.bounds.unionRectangle(result4[0], result4[1], result4[2], result4[3]);
            result3.delete();
          }
        }
        this.pathDirty = false;
        this.path?.delete();
        this.path = result;
      }
      return this.path;
    }
  }
  getClip(arg1) {
    if ((this.updateState(), this.clipped))
      switch (this.alignment) {
        case W6.Center:
          return;
        case W6.Inside:
          return {
            path: arg1,
            op: q.ClipOp.Intersect,
          };
        case W6.Outside:
          return {
            path: arg1,
            op: q.ClipOp.Difference,
          };
        default: {
          let alignment = this.alignment;
          throw Error(`Unhandled stroke alignment: ${alignment}`);
        }
      }
  }
  describeSilhouette(arg1, arg2) {
    if (
      (this.updateState(), !P6(this.strokeFills) || (arg1.fillIncluded && this.alignment === W6.Inside))
    )
      return;
    let path = this.getPath(arg2);
    path &&
      ((arg1.strokePath = path),
      (arg1.strokeOpaque = F6(this.strokeFills)),
      arg1.fillIncluded || (arg1.strokeClip = this.getClip(arg2)));
  }
  unionBoundsInto(arg1, arg2) {
    switch ((this.updateState(), this.alignment)) {
      case W6.Inside:
        return;
      case W6.Center:
      case W6.Outside:
        this.getPath(arg1) && arg2.unionBounds(this.bounds);
        return;
      default: {
        let alignment = this.alignment;
        throw Error(`Unhandled stroke alignment: ${alignment}`);
      }
    }
  }
  render(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let path = this.getPath(arg2);
    if (!path) return false;
    arg1.save();
    let clip = this.getClip(arg2);
    clip && arg1.clipPath(clip.path, clip.op, true);
    let result = arg3.renderFills(
      arg1,
      path,
      this.strokeFills,
      arg4.width,
      arg4.height,
      arg5,
      arg6,
      this.node,
      arg7,
      clip,
      `strokeFills`,
    );
    arg1.restore();
    return result;
  }
  containsPoint(arg1, arg2, arg3) {
    let path = this.getPath(arg1);
    if (!path || !path.contains(arg2, arg3)) return false;
    switch (this.alignment) {
      case W6.Center:
        return true;
      case W6.Inside:
        return arg1.contains(arg2, arg3);
      case W6.Outside:
        return !arg1.contains(arg2, arg3);
      default: {
        let alignment = this.alignment;
        throw Error(`Unhandled stroke alignment: ${alignment}`);
      }
    }
  }
  destroy() {
    this.path &&= (this.path.delete(), null);
  }
};
function eQe(arg1, arg2, arg3, arg4, arg5) {
  let resolved = arg1.properties.resolved,
    value = resolved.lineJoin ?? G6.Miter,
    value2 = resolved.lineCap ?? K6.Butt;
  if (!zx(arg1.type)) return JZe(arg2, arg4[0], arg3, arg5, value, value2);
  let result = arg1.localBounds(),
    items = [0, 0, 0, 0];
  resolved.cornerRadius && (items = p6(result.width, result.height, resolved.cornerRadius));
  return FZe(result, arg3, arg4, items, value, value2, arg5);
}

var tQe = [`rectangle`, `frame`];
function zx(arg1) {
  return tQe.includes(arg1);
}

function nQe(arg1) {
  let value = arg1.properties.resolved.strokeAlignment ?? W6.Center;
  return value !== W6.Center && sQe(arg1) ? W6.Center : value;
}

function rQe(arg1, arg2, arg3, arg4) {
  let resolved = arg1.properties.resolved,
    width = resolved.width,
    height = resolved.height;
  if (width <= 0 || height <= 0) return false;
  let result = aQe(arg1, arg2, arg3);
  if (result == null) return false;
  let strokeWidth = resolved.strokeWidth,
    value = (strokeWidth?.[0] ?? 0) * result,
    value2 = (strokeWidth?.[1] ?? 0) * result,
    value3 = (strokeWidth?.[2] ?? 0) * result,
    value4 = (strokeWidth?.[3] ?? 0) * result;
  if (Math.abs(value2 - value4) > width || Math.abs(value3 - value) > height) return false;
  let items = [0, 0, 0, 0];
  resolved.cornerRadius && (items = p6(width, height, resolved.cornerRadius));
  let value5 = resolved.lineJoin ?? G6.Miter;
  for (let number = 0; number < 4; number++) {
    let value6 = items[number],
      value7 = Math.min(strokeWidth?.[MZe(number)] ?? 0, strokeWidth?.[NZe(number)] ?? 0) * result,
      value8 = value6 > 0;
    switch (value5) {
      case G6.Round:
        value8 = true;
        break;
      case G6.Miter:
        break;
      case G6.Bevel:
        if (!value8 && value7 > 0) return false;
        break;
      default:
        throw Error(`Unhandled line join: ${value5}`);
    }
    let value9 = value8 ? value6 + value7 : 0;
    arg4[4 + number * 2] = value9;
    arg4[5 + number * 2] = value9;
  }
  arg4[0] = -value4;
  arg4[1] = -value;
  arg4[2] = width + value2;
  arg4[3] = height + value3;
  return true;
}

function iQe(arg1, arg2, arg3, arg4) {
  let width = arg1.properties.resolved.width,
    height = arg1.properties.resolved.height;
  if (width <= 0 || height <= 0) return false;
  let result = aQe(arg1, arg2, arg3);
  if (result == null) return false;
  let value = (arg1.properties.resolved.strokeWidth?.[0] ?? 0) * result;
  if (value > 0 && width !== height) return false;
  let value2 = width / 2 + value,
    value3 = height / 2 + value;
  arg4[0] = -value;
  arg4[1] = -value;
  arg4[2] = width + value;
  arg4[3] = height + value;
  arg4[4] = value2;
  arg4[5] = value3;
  arg4[6] = value2;
  arg4[7] = value3;
  arg4[8] = value2;
  arg4[9] = value3;
  arg4[10] = value2;
  arg4[11] = value3;
  return true;
}

function aQe(arg1, arg2, arg3) {
  switch (arg2) {
    case Ex.Interior:
      return 0;
    case Ex.OwnPaint:
    case Ex.Full: {
      if (!arg3) return;
      let resolved = arg1.properties.resolved;
      if (!P6(resolved.strokeFills)) return 0;
      let result = oQe(nQe(arg1));
      return result > 0 && RXe(resolved.lineDash) ? void 0 : result;
    }
    default:
      throw Error(`Unhandled silhouette kind: ${arg2}`);
  }
}

function oQe(arg1) {
  switch (arg1) {
    case W6.Inside:
      return 0;
    case W6.Center:
      return 0.5;
    case W6.Outside:
      return 1;
    default:
      throw Error(`Unhandled stroke alignment: ${arg1}`);
  }
}

function sQe(arg1) {
  return arg1 instanceof Bx && arg1.isPathOpen();
}

var Bx = class extends SceneNode {
  constructor(...value) {
    super(...value);
    this._fillPath = null;
    this._fillPathBoundingBox = new Q4();
    this.fillPathDirty = true;
    this.strokePath = new $Ze(this);
    this._isPathOpenCache = void 0;
  }
  setShapeType(arg1, arg2) {
    if (this.type === arg2) return;
    let type = this.type;
    arg1?.push(new E2((arg12, arg22) => this.setShapeType(arg22, type), this));
    this.type = arg2;
    this.invalidateGeometry();
    for (let value of this.instances) value.setShapeType(null, arg2);
    this.manager?.scenegraph.notifyPropertyChange(this, `shapeType`);
  }
  invalidateGeometry() {
    this.fillPathDirty = true;
    this._isPathOpenCache = void 0;
    this.strokePath.markDirty();
    this.invalidateVisual(Qb.Shape);
  }
  onPropertyChanged(arg1) {
    (arg1 === `cornerRadius` ||
      arg1 === `pathData` ||
      arg1 === `pathViewBox` ||
      arg1 === `polygonCount` ||
      arg1 === `ellipseInnerRadius` ||
      arg1 === `ellipseStartAngle` ||
      arg1 === `ellipseSweep` ||
      arg1 === `fillRule` ||
      arg1 === `width` ||
      arg1 === `height`) &&
      (this.fillPathDirty = true);
    arg1 === `pathData` && (this._isPathOpenCache = void 0);
    this.strokePath.onPropertyChanged(arg1);
    super.onPropertyChanged(arg1);
  }
  classifyVisualChange(arg1) {
    switch (arg1) {
      case `shapeType`:
      case `cornerRadius`:
      case `pathData`:
      case `pathViewBox`:
      case `polygonCount`:
      case `ellipseInnerRadius`:
      case `ellipseStartAngle`:
      case `ellipseSweep`:
      case `strokeFills`:
      case `strokeWidth`:
      case `strokeAlignment`:
      case `fillRule`:
      case `lineJoin`:
      case `lineCap`:
      case `lineDash`:
        return Qb.Shape;
    }
    return super.classifyVisualChange(arg1);
  }
  unionStrokeBounds(arg1) {
    this.strokePath.unionBoundsInto(this.getFillPath().path, arg1);
  }
  computeSilhouetteLocalBounds(arg1) {
    let fillPath = this.getFillPath(),
      value = arg1;
    value.copyFrom(fillPath.bounds);
    P6(this.properties.resolved.strokeFills) && this.unionStrokeBounds(value);
  }
  isPlainEllipse() {
    return (
      this.type === `ellipse` &&
      bZe(this.properties.resolved.ellipseInnerRadius ?? 0, this.properties.resolved.ellipseSweep)
    );
  }
  geometryViewBox(arg1) {
    switch (this.type) {
      case `rectangle`:
      case `ellipse`:
      case `polygon`:
      case `line`:
        return this.localBounds().clone();
      case `path`: {
        let pathViewBox = this.properties.resolved.pathViewBox;
        if (pathViewBox != null)
          return Q4.MakeXYWH(pathViewBox[0], pathViewBox[1], pathViewBox[2], pathViewBox[3]);
        if (arg1 != null) {
          let result = arg1.computeTightBounds();
          return new Q4(result[0], result[1], result[2], result[3]);
        }
        let pathData = this.properties.resolved.pathData;
        if (typeof pathData == `string`) {
          let result = q.Path.MakeFromSVGString(pathData);
          if (result != null) {
            let result2 = result.computeTightBounds();
            result.delete();
            return new Q4(result2[0], result2[1], result2[2], result2[3]);
          }
        }
        return this.localBounds().clone();
      }
      default: {
        let type = this.type;
        throw Error(`Unhandled shape type: ${type}`);
      }
    }
  }
  geometryToLocalMatrix(arg1, arg2) {
    let value = arg2 ?? new w6();
    value.identity();
    value.translate(-arg1.minX, -arg1.minY);
    value.scale(
      s3(this.properties.resolved.width, arg1.width),
      s3(this.properties.resolved.height, arg1.height),
    );
    return value;
  }
  geometryToWorldMatrix(arg1, arg2) {
    let result = this.geometryToLocalMatrix(arg1, arg2);
    result.prepend(this.getWorldMatrix());
    return result;
  }
  getEditableContours() {
    switch (this.type) {
      case `path`:
        return TZe(this.properties.resolved.pathData ?? ``);
      case `rectangle`:
        return SZe(
          this.properties.resolved.width,
          this.properties.resolved.height,
          this.properties.resolved.cornerRadius,
        );
      case `ellipse`:
        return xZe(
          this.properties.resolved.width,
          this.properties.resolved.height,
          this.properties.resolved.ellipseInnerRadius ?? 0,
          this.properties.resolved.ellipseStartAngle ?? 0,
          this.properties.resolved.ellipseSweep,
        );
      case `polygon`:
        return wZe(
          this.properties.resolved.width,
          this.properties.resolved.height,
          this.properties.resolved.polygonCount ?? 0,
          this.properties.resolved.cornerRadius?.[0] ?? 0,
        );
      case `line`:
        return CZe(this.properties.resolved.width, this.properties.resolved.height);
      default: {
        let type = this.type;
        throw Error(`Unhandled shape type: ${type}`);
      }
    }
  }
  getFillPath() {
    if (this._fillPath && !this.fillPathDirty)
      return {
        path: this._fillPath,
        bounds: this._fillPathBoundingBox,
      };
    let width = this.properties.width,
      height = this.properties.height,
      value;
    switch (this.type) {
      case `rectangle`: {
        let cornerRadius = this.properties.resolved.cornerRadius;
        value =
          cornerRadius != null &&
          (cornerRadius[0] !== 0 ||
            cornerRadius[1] !== 0 ||
            cornerRadius[2] !== 0 ||
            cornerRadius[3] !== 0)
            ? q.Path.MakeRRect(m6(0, 0, width, height, cornerRadius))
            : q.Path.MakeRect([0, 0, width, height]);
        break;
      }
      case `ellipse`:
      case `line`:
      case `polygon`: {
        if (this.isPlainEllipse()) {
          value = q.Path.MakeOval([0, 0, width, height]);
          break;
        }
        let pathBuilder = new q.PathBuilder(),
          editableContours = this.getEditableContours();
        editableContours != null && hZe(pathBuilder, editableContours);
        value = pathBuilder.detachAndDelete();
        break;
      }
      case `path`: {
        let pathData = this.properties.resolved.pathData;
        if (typeof pathData == `string`) {
          let result2 = q.Path.MakeFromSVGString(pathData);
          if (result2) {
            let result3 = this.geometryToLocalMatrix(this.geometryViewBox(result2));
            value = result2.makeTransformed(result3.toArray(new Float32Array(9)));
            result2.delete();
          }
        }
        break;
      }
    }
    value ||= new q.Path();
    this.applyFillRuleToNewPath(value);
    let result = value.computeTightBounds();
    this._fillPath?.delete();
    this._fillPath = value;
    this.sdfPathsDirty = true;
    this._fillPathBoundingBox.set(result[0], result[1], result[2], result[3]);
    this.fillPathDirty = false;
    return {
      path: this._fillPath,
      bounds: this._fillPathBoundingBox,
    };
  }
  applyFillRuleToNewPath(arg1) {
    this.properties.resolved.fillRule === `evenodd`
      ? arg1.setFillType(q.FillType.EvenOdd)
      : arg1.setFillType(q.FillType.Winding);
  }
  isPathOpen() {
    switch (this.type) {
      case `line`:
        return true;
      case `rectangle`:
      case `ellipse`:
      case `polygon`:
        return false;
      case `path`: {
        if (this._isPathOpenCache != null) return this._isPathOpenCache;
        let path = this.getFillPath().path,
          contourMeasureIter = new q.ContourMeasureIter(path, false, 1),
          value = false;
        for (;;) {
          let result = contourMeasureIter.next();
          if (!result) break;
          let result2 = result.isClosed();
          if ((result.delete(), !result2)) {
            value = true;
            break;
          }
        }
        contourMeasureIter.delete();
        this._isPathOpenCache = value;
        return value;
      }
    }
    return false;
  }
  hasOverlappingRendering() {
    let resolved = this.properties.resolved;
    if (b6(resolved.effects)) return true;
    let result = N6(resolved.fills);
    if (result === M6.Overlapping) return true;
    let fillOverlap = this.strokePath.getFillOverlap();
    return fillOverlap === M6.Overlapping || (result === M6.Single && fillOverlap === M6.Single);
  }
  shapePath() {
    return this.getFillPath().path;
  }
  registerSDFPaths() {
    let path = this.getFillPath().path,
      result = this.localBounds();
    if (this.needsSDF()) {
      let items = [
          {
            path,
            width: result.width,
            height: result.height,
          },
        ],
        path2 = this.strokePath.getPath(path);
      path2 &&
        items.push({
          path: path2,
          width: result.width,
          height: result.height,
          clip: this.strokePath.getClip(path),
        });
      this.manager?.sdfManager.updateSDFPathsForNode(this, items);
    } else this.manager?.sdfManager.updateSDFPathsForNode(this);
  }
  renderContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    let path = this.getFillPath().path,
      result = this.localBounds();
    this.updateSDFPaths();
    let result2 = arg1.renderFills(
      arg2,
      path,
      this.properties.resolved.fills,
      result.width,
      result.height,
      arg4,
      arg5,
      this,
      arg6,
    );
    result2 ||=
      (arg1.shadowRenderer.drawInnerShadows(arg2, this, arg4, arg5),
      this.strokePath.render(arg2, path, arg1, result, arg4, arg5, arg6));
    return result2;
  }
  describeSilhouette(arg1) {
    let fills = this.properties.resolved.fills,
      path = this.getFillPath().path;
    arg1.fillPath = path;
    arg1.fillIncluded = P6(fills) || y6(this.properties.resolved.effects) != null;
    arg1.fillOpaque = F6(fills);
    this.strokePath.describeSilhouette(arg1, path);
  }
  silhouetteAsAnalyticShape(arg1, arg2) {
    return this.type === `rectangle`
      ? rQe(this, arg1, P6(this.properties.resolved.fills), arg2)
      : this.isPlainEllipse()
        ? iQe(this, arg1, P6(this.properties.resolved.fills), arg2)
        : false;
  }
  destroy() {
    super.destroy();
    this.strokePath.destroy();
    this._fillPath &&= (this._fillPath.delete(), null);
    this.fillPathDirty = true;
  }
  exportSvg(arg1) {
    let path = this.getFillPath().path;
    arg1.beginEffects();
    arg1.fills(path);
    arg1.innerShadows();
    arg1.strokes(this.strokePath, path);
    arg1.endEffects();
  }
  exportCode(arg1) {
    if (!arg1.canExportNode(this)) return;
    if (this.exportsAsSvg()) {
      let options2 = {},
        result4 = Hb(arg1, this);
      Cx(options2, result4, Sx.Silhouette);
      wx(options2, result4);
      arg1.svgElementFor(this, options2);
      return;
    }
    let { width, height } = this.localBounds(),
      value;
    switch (this.type) {
      case `ellipse`:
        if (!this.isPlainEllipse()) {
          let editableContours = this.getEditableContours();
          editableContours != null && (value = `path('${Nx(editableContours)}')`);
        }
        break;
      case `polygon`: {
        let editableContours = this.getEditableContours();
        editableContours != null && (value = `path('${Nx(editableContours)}')`);
        break;
      }
      case `rectangle`:
        break;
      case `path`:
      case `line`:
        throw Error(`A ${this.type} is exported as SVG`);
      default: {
        let type = this.type;
        throw Error(`Unhandled shape type: ${type}`);
      }
    }
    let options = {},
      result = Hb(arg1, this),
      result2 = g6t(this.properties.resolved.fills);
    Cx(options, result, Sx.Box);
    wx(options, result);
    result2 ||
      Ww(options, result, {
        fills: this.properties.resolved.fills,
        width,
        height,
        node: this,
      });
    KXe(options, result);
    ZXe(options, result);
    value ? (options.clipPath = value) : this.type === `ellipse` && (options.borderRadius = `50%`);
    result2 &&
      options.clipPath === void 0 &&
      options.borderRadius !== void 0 &&
      (options.overflow = `hidden`);
    let result3 = arg1.elementFor(this, `div`, {
      style: options,
      children: result2 ? () => v6t(arg1, this, result2, width, height) : void 0,
    });
    result2 && (arg1.preventNodeIsolation(result3), arg1.markRelativeStackingIfNeeded(result3));
  }
  exportsAsSvg() {
    switch (this.type) {
      case `path`:
      case `line`:
        return true;
      case `rectangle`:
        return false;
      case `ellipse`:
      case `polygon`: {
        if (this.type === `ellipse` && this.isPlainEllipse()) return false;
        let resolved = this.properties.resolved;
        if (!P6(resolved.strokeFills)) return false;
        for (let value of resolved.strokeWidth ?? []) if (value > 0) return true;
        return false;
      }
      default: {
        let type = this.type;
        throw Error(`Unhandled shape type: ${type}`);
      }
    }
  }
  pointerHitTest(arg1, arg2, arg3, arg4) {
    if (
      this.destroyed ||
      !this.properties.resolved.enabled ||
      !this.getVisualWorldBounds().containsPoint(arg3, arg4)
    )
      return null;
    let value = P6(this.properties.resolved.fills) || y6(this.properties.resolved.effects) != null,
      result = P6(this.properties.resolved.strokeFills);
    if (!value && !result) return null;
    let result2 = this.worldToLocal(arg3, arg4),
      path = this.getFillPath().path;
    return (result && this.strokePath.containsPoint(path, result2.x, result2.y)) ||
      (value && path.contains(result2.x, result2.y))
      ? this
      : null;
  }
  supportsImageFill() {
    return true;
  }
};
function cQe(arg1, arg2, arg3) {
  return 0.2126 * l6(arg1) + 0.7152 * l6(arg2) + 0.0722 * l6(arg3);
}

function Vx(arg1, arg2) {
  let result = Math.max(arg1, arg2),
    result2 = Math.min(arg1, arg2);
  return (result + 0.05) / (result2 + 0.05);
}

function lQe(arg1, arg2, arg3) {
  let result = cQe(arg1, arg2, arg3);
  return Vx(result, 0) > Vx(result, 1) ? `#000000` : `#ffffff`;
}

var uQe = new Map(
  Object.entries({
    aliceblue: `#f0f8ff`,
    antiquewhite: `#faebd7`,
    aqua: `#00ffff`,
    aquamarine: `#7fffd4`,
    azure: `#f0ffff`,
    beige: `#f5f5dc`,
    bisque: `#ffe4c4`,
    black: `#000000`,
    blanchedalmond: `#ffebcd`,
    blue: `#0000ff`,
    blueviolet: `#8a2be2`,
    brown: `#a52a2a`,
    burlywood: `#deb887`,
    cadetblue: `#5f9ea0`,
    chartreuse: `#7fff00`,
    chocolate: `#d2691e`,
    coral: `#ff7f50`,
    cornflowerblue: `#6495ed`,
    cornsilk: `#fff8dc`,
    crimson: `#dc143c`,
    cyan: `#00ffff`,
    darkblue: `#00008b`,
    darkcyan: `#008b8b`,
    darkgoldenrod: `#b8860b`,
    darkgray: `#a9a9a9`,
    darkgreen: `#006400`,
    darkgrey: `#a9a9a9`,
    darkkhaki: `#bdb76b`,
    darkmagenta: `#8b008b`,
    darkolivegreen: `#556b2f`,
    darkorange: `#ff8c00`,
    darkorchid: `#9932cc`,
    darkred: `#8b0000`,
    darksalmon: `#e9967a`,
    darkseagreen: `#8fbc8f`,
    darkslateblue: `#483d8b`,
    darkslategray: `#2f4f4f`,
    darkslategrey: `#2f4f4f`,
    darkturquoise: `#00ced1`,
    darkviolet: `#9400d3`,
    deeppink: `#ff1493`,
    deepskyblue: `#00bfff`,
    dimgray: `#696969`,
    dimgrey: `#696969`,
    dodgerblue: `#1e90ff`,
    firebrick: `#b22222`,
    floralwhite: `#fffaf0`,
    forestgreen: `#228b22`,
    fuchsia: `#ff00ff`,
    gainsboro: `#dcdcdc`,
    ghostwhite: `#f8f8ff`,
    gold: `#ffd700`,
    goldenrod: `#daa520`,
    gray: `#808080`,
    green: `#008000`,
    greenyellow: `#adff2f`,
    grey: `#808080`,
    honeydew: `#f0fff0`,
    hotpink: `#ff69b4`,
    indianred: `#cd5c5c`,
    indigo: `#4b0082`,
    ivory: `#fffff0`,
    khaki: `#f0e68c`,
    lavender: `#e6e6fa`,
    lavenderblush: `#fff0f5`,
    lawngreen: `#7cfc00`,
    lemonchiffon: `#fffacd`,
    lightblue: `#add8e6`,
    lightcoral: `#f08080`,
    lightcyan: `#e0ffff`,
    lightgoldenrodyellow: `#fafad2`,
    lightgray: `#d3d3d3`,
    lightgreen: `#90ee90`,
    lightgrey: `#d3d3d3`,
    lightpink: `#ffb6c1`,
    lightsalmon: `#ffa07a`,
    lightseagreen: `#20b2aa`,
    lightskyblue: `#87cefa`,
    lightslategray: `#778899`,
    lightslategrey: `#778899`,
    lightsteelblue: `#b0c4de`,
    lightyellow: `#ffffe0`,
    lime: `#00ff00`,
    limegreen: `#32cd32`,
    linen: `#faf0e6`,
    magenta: `#ff00ff`,
    maroon: `#800000`,
    mediumaquamarine: `#66cdaa`,
    mediumblue: `#0000cd`,
    mediumorchid: `#ba55d3`,
    mediumpurple: `#9370db`,
    mediumseagreen: `#3cb371`,
    mediumslateblue: `#7b68ee`,
    mediumspringgreen: `#00fa9a`,
    mediumturquoise: `#48d1cc`,
    mediumvioletred: `#c71585`,
    midnightblue: `#191970`,
    mintcream: `#f5fffa`,
    mistyrose: `#ffe4e1`,
    moccasin: `#ffe4b5`,
    navajowhite: `#ffdead`,
    navy: `#000080`,
    oldlace: `#fdf5e6`,
    olive: `#808000`,
    olivedrab: `#6b8e23`,
    orange: `#ffa500`,
    orangered: `#ff4500`,
    orchid: `#da70d6`,
    palegoldenrod: `#eee8aa`,
    palegreen: `#98fb98`,
    paleturquoise: `#afeeee`,
    palevioletred: `#db7093`,
    papayawhip: `#ffefd5`,
    peachpuff: `#ffdab9`,
    peru: `#cd853f`,
    pink: `#ffc0cb`,
    plum: `#dda0dd`,
    powderblue: `#b0e0e6`,
    purple: `#800080`,
    rebeccapurple: `#663399`,
    red: `#ff0000`,
    rosybrown: `#bc8f8f`,
    royalblue: `#4169e1`,
    saddlebrown: `#8b4513`,
    salmon: `#fa8072`,
    sandybrown: `#f4a460`,
    seagreen: `#2e8b57`,
    seashell: `#fff5ee`,
    sienna: `#a0522d`,
    silver: `#c0c0c0`,
    skyblue: `#87ceeb`,
    slateblue: `#6a5acd`,
    slategray: `#708090`,
    slategrey: `#708090`,
    snow: `#fffafa`,
    springgreen: `#00ff7f`,
    steelblue: `#4682b4`,
    tan: `#d2b48c`,
    teal: `#008080`,
    thistle: `#d8bfd8`,
    tomato: `#ff6347`,
    turquoise: `#40e0d0`,
    violet: `#ee82ee`,
    wheat: `#f5deb3`,
    white: `#ffffff`,
    whitesmoke: `#f5f5f5`,
    yellow: `#ffff00`,
    yellowgreen: `#9acd32`,
  }),
);
function Hx(arg1) {
  let value,
    result = uQe.get(arg1.toLowerCase());
  result == null
    ? /^#([0-9a-f]{3}|[0-9a-f]{6}|[0-9a-f]{8})$/i.test(arg1)
      ? (value = u6(arg1))
      : arg1.startsWith(`rgb`)
        ? (value = IHe(arg1))
        : arg1.startsWith(`hsl`)
          ? (value = qHe(arg1))
          : arg1.startsWith(`color(`)
            ? (value = RHe(arg1))
            : arg1.startsWith(`oklch`)
              ? (value = zHe(arg1))
              : arg1.startsWith(`oklab`)
                ? (value = BHe(arg1))
                : arg1.startsWith(`lch`)
                  ? (value = HHe(arg1))
                  : arg1.startsWith(`lab`) && (value = VHe(arg1))
    : (value = u6(result));
  return value;
}

function dQe(arg1, arg2) {
  let result = arg1.trim(),
    result2 = Hx(result);
  if (
    (result2 == null &&
      /^([0-9a-f]{3}|[0-9a-f]{6}|[0-9a-f]{8})$/i.test(result) &&
      (result2 = u6(result)),
    result2 != null)
  )
    return (result2[3] >= 1 && (result2[3] = u6(arg2)[3]), t6(result2));
}

var Ux = class {
  constructor(arg1) {
    if (
      ((this.parent = void 0),
      (this.children = []),
      (this.layout = new vUe()),
      (this.hovered = false),
      (this.hoveredTooltipView = void 0),
      (this.x = 0),
      (this.y = 0),
      (this.width = 0),
      (this.height = 0),
      (this.props = arg1),
      arg1.children)
    )
      for (let value of arg1.children) value && (this.children.push(value), (value.parent = this));
    switch (
      (this.props.ref && (this.props.ref.current = this),
      (this.x = this.props.x ?? 0),
      (this.y = this.props.y ?? 0),
      typeof this.props.width == `number`
        ? ((this.layout.sizingBehavior[0] = B6.Fixed), (this.width = this.props.width))
        : this.props.width == null
          ? (this.layout.sizingBehavior[0] = B6.FitContent)
          : (this.layout.sizingBehavior[0] =
              this.props.width === `fit` ? B6.FitContent : B6.FillContainer),
      typeof this.props.height == `number`
        ? ((this.layout.sizingBehavior[1] = B6.Fixed), (this.height = this.props.height))
        : this.props.height == null
          ? (this.layout.sizingBehavior[1] = B6.FitContent)
          : (this.layout.sizingBehavior[1] =
              this.props.height === `fit` ? B6.FitContent : B6.FillContainer),
      this.props.layout)
    ) {
      case z6.Horizontal:
        this.layout.direction = R6.Horizontal;
        break;
      case z6.Vertical:
        this.layout.direction = R6.Vertical;
        break;
      case z6.None:
        this.layout.direction = void 0;
        break;
      case void 0:
        this.layout.direction = R6.Vertical;
    }
    this.layout.childSpacing = this.props.childSpacing ?? 0;
    this.layout.padding = this.props.padding ?? [0, 0, 0, 0];
    this.layout.justifyContent = this.props.justifyContent ?? V6.Start;
    this.layout.alignItems = this.props.alignItems ?? H6.Start;
  }
  render(arg1, arg2, arg3) {}
  destroy() {
    for (let value of this.children) value.destroy();
  }
  onFontsChanged() {
    let value = false;
    for (let value2 of this.children) value2.onFontsChanged() && (value = true);
    return value;
  }
  getRelativeBounds() {
    return Q4.MakeXYWH(this.x, this.y, this.width, this.height);
  }
  getNodeBounds() {
    let result = this.getRelativeBounds().clone(),
      number = 0,
      number2 = 0;
    for (let parent = this.parent; parent != null; parent = parent.parent)
      ((number += parent.x ?? 0), (number2 += parent.y ?? 0));
    result.translate(number, number2);
    return result;
  }
  layoutCommitSize(arg1, arg2) {
    switch (arg1) {
      case R6.Horizontal:
        this.width = arg2;
        break;
      case R6.Vertical:
        this.height = arg2;
    }
  }
  layoutCommitPosition(arg1, arg2) {
    this.x = arg1;
    this.y = arg2;
  }
  layoutGetOuterBounds() {
    return this.getRelativeBounds();
  }
  layoutGetOuterSize(arg1) {
    let relativeBounds = this.getRelativeBounds();
    switch (arg1) {
      case R6.Horizontal:
        return relativeBounds.width;
      case R6.Vertical:
        return relativeBounds.height;
      default:
        throw Error(`Unhandled axis: ${arg1}`);
    }
  }
  layoutGetInnerSize(arg1) {
    let relativeBounds = this.getRelativeBounds(),
      padding = this.layout.padding;
    switch (arg1) {
      case R6.Horizontal:
        return relativeBounds.width - (padding[1] + padding[3]);
      case R6.Vertical:
        return relativeBounds.height - (padding[0] + padding[2]);
      default:
        throw Error(`Unhandled axis: ${arg1}`);
    }
  }
  performLayout() {
    this.markLayoutDirty();
    SUe(this);
  }
  markLayoutDirty() {
    this.layout.dirty = true;
    for (let value of this.children) value.markLayoutDirty();
  }
  getViewAtPoint(arg1, arg2) {
    let result = this.getNodeBounds().containsPoint(arg1, arg2);
    if ((!this.props.clip || result) && this.children)
      for (let value = this.children.length - 1; value >= 0; value--) {
        let viewAtPoint = this.children[value].getViewAtPoint(arg1, arg2);
        if (viewAtPoint) return viewAtPoint;
      }
    if (result) return this;
  }
  handleViewClick(arg1, arg2, arg3) {
    let viewAtPoint = this.getViewAtPoint(arg2, arg3);
    if (!viewAtPoint) return false;
    for (let value = viewAtPoint; value != null; value = value.parent)
      if (value.props.onClick) return (value.props.onClick(arg1), true);
    return false;
  }
  handleViewPointerDown(arg1, arg2, arg3) {
    let viewAtPoint = this.getViewAtPoint(arg2, arg3);
    if (!viewAtPoint) return false;
    for (let value = viewAtPoint; value != null; value = value.parent)
      if (value.props.onPointerDown) return (value.props.onPointerDown(arg1), true);
    return false;
  }
  handlePointerMove(arg1, arg2) {
    this.clearHover();
    let viewAtPoint = this.getViewAtPoint(arg1, arg2);
    if (!viewAtPoint) return;
    let value = viewAtPoint;
    for (; value && !value.handlesPointerEvents(); ) value = value.parent;
    value?.hoverPresentation();
    let value2;
    for (let value3 = viewAtPoint; value3 != null; value3 = value3.parent)
      if (
        ((value3.hovered = true),
        !this.hoveredTooltipView && value3.props.tooltip && (this.hoveredTooltipView = value3),
        !value2 && value3.props.cursor)
      ) {
        let cursor = value3.props.cursor;
        value2 = typeof cursor == `function` ? cursor() : cursor;
      }
    return value2;
  }
  handlesPointerEvents() {
    return this.props.onClick != null || this.props.onPointerDown != null;
  }
  hoverPresentation() {
    this.hovered = true;
    for (let value of this.children) value.handlesPointerEvents() || value.hoverPresentation();
  }
  clearHover() {
    this.hovered = false;
    this.hoveredTooltipView = void 0;
    for (let value of this.children) value.clearHover();
  }
  isInteractive() {
    for (let value = this; value != null; value = value.parent) if (value.props.onClick) return true;
    return false;
  }
};
var Wx = class extends Ux {
  render(arg1, arg2, arg3) {
    if (this.props.visible === false) return;
    let value = this.props.opacity ?? 1;
    if (value <= 0) return;
    let saveCount = arg2.getSaveCount();
    if (value < 1) {
      let paint = new q.Paint();
      paint.setAlphaf(value);
      arg2.saveLayer(paint);
      paint.delete();
    }
    let relativeBounds = this.getRelativeBounds(),
      result = q.RRectXY(
        q.XYWHRect(relativeBounds.left, relativeBounds.top, relativeBounds.width, relativeBounds.height),
        this.props.cornerRadius ?? 0,
        this.props.cornerRadius ?? 0,
      );
    if (this.props.shadow) {
      let shadow = this.props.shadow,
        result2 = g6(shadow.blur ?? 0),
        result3 = q.ImageFilter.MakeDropShadowOnly(
          shadow.offsetX ?? 0,
          shadow.offsetY ?? 0,
          result2,
          result2,
          new Float32Array(u6(shadow.color)),
          void 0,
        ),
        paint = new q.Paint();
      paint.setImageFilter(result3);
      arg2.drawRRect(result, paint);
      paint.delete();
      result3.delete();
    }
    let value2 =
      this.hovered && this.props.hoverBackgroundColor
        ? this.props.hoverBackgroundColor
        : this.props.backgroundColor;
    if (value2) {
      let paint = new q.Paint();
      paint.setAntiAlias(true);
      paint.setStyle(q.PaintStyle.Fill);
      paint.setColor(u6(value2));
      arg2.drawRRect(result, paint);
      paint.delete();
    }
    if (
      (arg2.save(),
      arg2.translate(relativeBounds.minX, relativeBounds.minY),
      this.props.clip &&
        arg2.clipRRect(
          q.RRectXY(
            q.XYWHRect(0, 0, relativeBounds.width, relativeBounds.height),
            this.props.cornerRadius ?? 0,
            this.props.cornerRadius ?? 0,
          ),
          q.ClipOp.Intersect,
          true,
        ),
      this.children)
    )
      for (let value3 of this.children) value3.render(arg1, arg2, arg3);
    if ((arg2.restore(), this.props.outlineColor && this.props.outlineWidth)) {
      let outlineWidth = this.props.outlineWidth,
        paint = new q.Paint();
      paint.setAntiAlias(true);
      paint.setColor(u6(this.props.outlineColor));
      paint.setStyle(q.PaintStyle.Stroke);
      paint.setStrokeWidth(outlineWidth);
      let value3 = this.props.outlineSide ?? `inside`,
        result2 = h6(
          result,
          -(value3 === `inside` ? outlineWidth : value3 === `center` ? outlineWidth / 2 : 0) / 2,
        );
      if (this.props.outlineDash) {
        let result3 = q.PathEffect.MakeDash(this.props.outlineDash, 0);
        paint.setPathEffect(result3);
        result3.delete();
      }
      arg2.drawRRect(result2, paint);
      paint.delete();
    }
    arg2.restoreToCount(saveCount);
  }
};
var Gx = class extends Ux {
  constructor(arg1, arg2) {
    super(arg2);
    this._fillPath = null;
    this.fillPathDirty = true;
    this.dirtyParagraph = true;
    this.dirtyParagraphLayout = true;
    this.paragraphColor = void 0;
    this.textParagraph = new yx(arg1.fontManager);
  }
  get cssFontFamily() {
    return this.textParagraph.cssFontFamily;
  }
  onFontsChanged() {
    return !this.dirtyParagraph && this.textParagraph.isOutdated()
      ? ((this.dirtyParagraph = true), true)
      : false;
  }
  layoutCommitSize(arg1, arg2) {
    arg1 === R6.Horizontal && this.width !== arg2 && (this.dirtyParagraphLayout = true);
    super.layoutCommitSize(arg1, arg2);
  }
  getRelativeBounds() {
    let paragraph = this.getParagraph(),
      height = paragraph.getHeight();
    this.props.minHeight !== void 0 && (height = Math.max(height, this.props.minHeight));
    return Q4.MakeXYWH(this.x ?? 0, this.y ?? 0, Math.ceil(paragraph.getMaxWidth()), Math.ceil(height));
  }
  getFillPath() {
    (this.fillPathDirty || this._fillPath == null) &&
      ((this._fillPath &&= (this._fillPath.delete(), null)),
      (this._fillPath = this.getParagraph().getPath()),
      (this.fillPathDirty = false));
    return this._fillPath;
  }
  get color() {
    return (this.hovered ? this.props.hoverColor : void 0) ?? this.props.color ?? `#000000`;
  }
  getParagraphWidth() {
    return Math.ceil(this.width);
  }
  getParagraph() {
    let paragraph = this.textParagraph.paragraph,
      color = this.color;
    if (this.dirtyParagraph || paragraph == null || color !== this.paragraphColor) {
      let value = this.props.content ?? ``,
        fontSize = this.props.fontSize,
        value2 = this.props.lineHeight ?? 0;
      paragraph = this.textParagraph.build(value, {
        fontFamily: this.props.fontFamily,
        fontSize,
        fontWeight: this.props.fontWeight ?? `normal`,
        lineHeight: value2,
        color: this.props.renderAsPath === false ? u6(color) : void 0,
        textAlign: this.props.textAlign ?? `left`,
        ellipsis: this.props.ellipsis,
        maxLines: this.props.maxLines,
        strut: this.props.strut,
      });
      this.dirtyParagraph = false;
      this.dirtyParagraphLayout = true;
      this.paragraphColor = color;
      this.fillPathDirty = true;
    }
    if (this.dirtyParagraphLayout) {
      switch (this.props.textGrowth ?? `auto`) {
        case `auto`: {
          this.textParagraph.layoutAutoWidth();
          let maxWidth = this.props.maxWidth;
          maxWidth != null && paragraph.getMaxWidth() > maxWidth && paragraph.layout(maxWidth);
          break;
        }
        case `fixed-width`:
        case `fixed-width-height`:
          paragraph.layout(this.getParagraphWidth());
      }
      this.dirtyParagraphLayout = false;
      this.fillPathDirty = true;
    }
    return paragraph;
  }
  render(arg1, arg2, arg3) {
    if (this.props.visible === false) return;
    let relativeBounds = this.getRelativeBounds();
    if (
      (arg2.save(),
      arg2.translate(relativeBounds.minX, relativeBounds.minY),
      this.props.renderAsPath === false)
    )
      arg2.drawParagraph(this.getParagraph(), 0, 0);
    else {
      let result = u6(this.color);
      result[3] *= arg1.inheritedOpacity;
      let paint = new q.Paint();
      paint.setAntiAlias(true);
      paint.setColor(result);
      arg2.drawPath(this.getFillPath(), paint);
      paint.delete();
      arg3 === Ow.PDF && arg2.drawParagraph(this.getParagraph(), 0, 0);
    }
    arg2.restore();
  }
  destroy() {
    super.destroy();
    this._fillPath &&= (this._fillPath.delete(), null);
    this.textParagraph.delete();
    this.fillPathDirty = true;
    this.dirtyParagraph = true;
    this.dirtyParagraphLayout = true;
  }
};
var fQe = `#FEE484`;
var Kx = 24;
var pQe = 4.6;
var qx = class extends SceneNode {
  constructor(...value) {
    super(...value);
    this.isTextHidden = false;
    this._view = null;
    this.viewDirty = true;
    this.textLayerRef = {
      current: null,
    };
  }
  get canBeReusable() {
    return false;
  }
  exportSvg(arg1) {
    arg1.beginEffects();
    arg1.raster();
    arg1.endEffects();
  }
  exportCode(arg1) {}
  getView() {
    if (!this.viewDirty && this._view) return this._view;
    if (
      ((this.textLayerRef.current = null), (this._view &&= (this._view.destroy(), null)), !this.manager)
    )
      throw Error(`StickyNode: No manager available`);
    let skiaRenderer = this.manager.skiaRenderer,
      result = u6(this.properties.resolved.noteColor ?? `#FEE484`);
    result[3] = 1;
    let result2 = t6(result),
      result3 = mQe(result2);
    this._view = new Wx({
      width: Math.max(250, this.properties.resolved.width),
      height: `fit`,
      padding: [Kx, Kx, Kx, Kx],
      backgroundColor: result2,
      cornerRadius: 24,
      children: [
        new Gx(skiaRenderer, {
          ref: this.textLayerRef,
          minHeight: 171,
          width: `fill`,
          textGrowth: `fixed-width`,
          fontSize: 15,
          lineHeight: 22,
          fontFamily: `Instrument Sans`,
          fontWeight: `500`,
          content: this.properties.resolved.textContent || ``,
          color: result3,
          visible: !this.isTextHidden,
        }),
      ],
    });
    this._view.performLayout();
    this.viewDirty = false;
    return this._view;
  }
  invalidateView() {
    this.viewDirty = true;
    this.invalidateVisual(Qb.Shape);
  }
  classifyVisualChange(arg1) {
    switch (arg1) {
      case `textContent`:
      case `noteColor`:
        return Qb.Shape;
    }
    return super.classifyVisualChange(arg1);
  }
  onFontsChanged() {
    this._view?.onFontsChanged() && this.invalidateView();
  }
  onPropertyChanged(arg1) {
    (arg1 === `textContent` || arg1 === `noteColor` || arg1 === `width` || arg1 === `height`) &&
      (this.viewDirty = true);
    super.onPropertyChanged(arg1);
  }
  getTextAreaInfo() {
    this.getView();
    let value = this.textLayerRef.current;
    if (!value) return null;
    let paragraph = value.getParagraph();
    return {
      bounds: value.getNodeBounds(),
      lineBaseline: NXe(paragraph),
      style: {
        fontFamily: value.cssFontFamily,
        fontSize: `${value.props.fontSize}px`,
        lineHeight: `${PXe(paragraph)}px`,
        fontWeight: String(d6(value.props.fontWeight ?? `normal`)),
        color: value.props.color || `#000000`,
      },
    };
  }
  computeLocalBounds(arg1) {
    let nodeBounds = this.getView().getNodeBounds();
    arg1.set(0, 0, nodeBounds.width, nodeBounds.height);
  }
  renderContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    this.getView().render(arg1, arg2, arg5);
    return false;
  }
  destroy() {
    super.destroy();
    this._view &&= (this._view.destroy(), null);
    this.textLayerRef.current = null;
    this.isTextHidden = false;
  }
  hideText() {
    this.isTextHidden = true;
    this.invalidateView();
  }
  showText() {
    this.isTextHidden = false;
    this.invalidateView();
  }
};
var Jx = class {
  constructor(arg1, arg2) {
    this.node = arg1;
    this.sceneManager = arg2;
  }
  onEnter(arg1) {
    arg1.snapshotProperties(this.node, [`textContent`]);
    this.node.hideText();
  }
  onExit(arg1) {
    this.node.showText();
    this.sceneManager.selectionManager.selectNode(this.node, false, true);
  }
  allowsMultiline() {
    return true;
  }
  getText() {
    return this.node.properties.resolved.textContent ?? ``;
  }
  setText(arg1, arg2) {
    arg1.update(this.node, {
      textContent: arg2,
    });
  }
  getOverlayInfo() {
    let textAreaInfo = this.node.getTextAreaInfo();
    if (!textAreaInfo) return;
    let value = new w6();
    value.append(this.sceneManager.camera.worldTransform);
    value.append(this.node.getWorldMatrix());
    return {
      bounds: textAreaInfo.bounds,
      style: textAreaInfo.style,
      transform: value,
      lineBaseline: textAreaInfo.lineBaseline,
    };
  }
};
function mQe(arg1) {
  let [value, value2, value3] = u6(arg1),
    result = cQe(value, value2, value3),
    [value4, value5] = KHe(value, value2, value3),
    number = 0.25,
    text = `#000000`;
  Vx(result, 1) > Vx(result, 0) && ((number = 0.92), (text = `#ffffff`));
  let [value6, value7, value8] = GHe(value4, value5 * 0.25, number);
  return Vx(result, cQe(value6, value7, value8)) < pQe ? text : t6([value6, value7, value8, 1]);
}

var hQe = (function (arg1) {
  arg1[(arg1.Mouse = 0)] = `Mouse`;
  arg1[(arg1.Touch = 1)] = `Touch`;
  return arg1;
})({});
var Yx = 32;
var gQe = 60;
var _Qe = 150;
var vQe = 0.1;
var yQe = 1;
var bQe = 5;
var xQe = 15;
var SQe = 0.05;
var CQe = (function (arg1) {
  arg1[(arg1.FitBounds = 0)] = `FitBounds`;
  arg1[(arg1.Fixed = 1)] = `Fixed`;
  return arg1;
})({});
var wQe = class extends $e {
  constructor(arg1) {
    super();
    this.constraint = void 0;
    this._zoom = 1;
    this._screenX = 0;
    this._screenY = 0;
    this._screenWidth = 0;
    this._screenHeight = 0;
    this._screenInsets = [0, 0, 0, 0];
    this.left = 0;
    this.top = 0;
    this.dirty = true;
    this._bounds = new Q4();
    this._renderBounds = new Q4();
    this._worldTransform = new w6();
    this._reachableBounds = new Q4();
    this.gestureTimes = new Float64Array(Yx);
    this.gesturePanX = new Float64Array(Yx);
    this.gesturePanY = new Float64Array(Yx);
    this.gestureLogZoom = new Float64Array(Yx);
    this.gestureCount = 0;
    this.gestureHead = 0;
    this.gestureZoomTime = 0;
    this.gestureAnchorX = 0;
    this.gestureAnchorY = 0;
    this._pixelRatio = arg1;
  }
  get zoom() {
    return this._zoom;
  }
  get screenWidth() {
    return this._screenWidth;
  }
  get screenHeight() {
    return this._screenHeight;
  }
  get screenInsets() {
    return this._screenInsets;
  }
  get pixelRatio() {
    return this._pixelRatio;
  }
  get bounds() {
    this.refresh();
    return this._bounds;
  }
  get centerX() {
    return this.left + this.centerOffsetX(this._zoom);
  }
  get centerY() {
    return this.top + this.centerOffsetY(this._zoom);
  }
  centerOffsetX(arg1) {
    return (this._screenInsets[3] + this.visibleScreenWidth / 2) / arg1;
  }
  centerOffsetY(arg1) {
    return (this._screenInsets[0] + this.visibleScreenHeight / 2) / arg1;
  }
  get renderBounds() {
    this.refresh();
    return this._renderBounds;
  }
  get worldTransform() {
    this.refresh();
    return this._worldTransform;
  }
  get visibleScreenWidth() {
    return this._screenWidth - this._screenInsets[1] - this._screenInsets[3];
  }
  get visibleScreenHeight() {
    return this._screenHeight - this._screenInsets[0] - this._screenInsets[2];
  }
  setScreenBounds(arg1, arg2, arg3, arg4, arg5) {
    this.left += (arg1 - this._screenX) / this._zoom;
    this.top += (arg2 - this._screenY) / this._zoom;
    this._screenX = arg1;
    this._screenY = arg2;
    this._screenWidth = arg3;
    this._screenHeight = arg4;
    this._pixelRatio = arg5;
    this.dirty = true;
    this.emit(`change`);
    this.constraint != null && this.animation == null && this.applyConstraints();
  }
  setScreenInsets(arg1, arg2, arg3, arg4) {
    let _screenInsets = this._screenInsets;
    (_screenInsets[0] !== arg1 ||
      _screenInsets[1] !== arg2 ||
      _screenInsets[2] !== arg3 ||
      _screenInsets[3] !== arg4) &&
      ((_screenInsets[0] = arg1),
      (_screenInsets[1] = arg2),
      (_screenInsets[2] = arg3),
      (_screenInsets[3] = arg4),
      (this.dirty = true),
      this.emit(`change`),
      this.constraint != null && this.animation == null && this.applyConstraints());
  }
  refresh() {
    if (this.dirty) {
      let _zoom = this._zoom,
        value = _zoom * this._pixelRatio,
        value2 = Math.round(this.left * value) / value,
        value3 = Math.round(this.top * value) / value,
        value4 = value2 + this._screenWidth / _zoom,
        value5 = value3 + this._screenHeight / _zoom;
      this._renderBounds.set(value2, value3, value4, value5);
      this._bounds.set(
        value2 + this._screenInsets[3] / _zoom,
        value3 + this._screenInsets[0] / _zoom,
        value4 - this._screenInsets[1] / _zoom,
        value5 - this._screenInsets[2] / _zoom,
      );
      this._worldTransform.set(_zoom, 0, 0, _zoom, -value2 * _zoom, -value3 * _zoom);
      this.dirty = false;
    }
  }
  toScreen(arg1, arg2) {
    let renderBounds = this.renderBounds;
    return {
      x: (arg1 - renderBounds.minX) * this._zoom,
      y: (arg2 - renderBounds.minY) * this._zoom,
    };
  }
  toWorld(arg1, arg2) {
    let renderBounds = this.renderBounds;
    return {
      x: renderBounds.minX + arg1 / this._zoom,
      y: renderBounds.minY + arg2 / this._zoom,
    };
  }
  constrainTo(arg1, arg2, arg3) {
    this.constraint = {
      bounds: arg1.bounds.clone(),
      padding: arg1.padding,
      zoom: arg1.zoom,
    };
    this.zoomToBounds(arg2, arg1.padding, arg3);
  }
  clearConstraint() {
    this.constraint = void 0;
  }
  reachableBounds(value = this._zoom) {
    let constraint = this.constraint;
    if (constraint != null) {
      let bounds = constraint.bounds,
        padding = constraint.padding,
        value2 = bounds.width * value - this.visibleScreenWidth,
        number = 0;
      value2 > 0 && (number = Math.min(padding, value2 / 2) / value);
      let value3 = bounds.height * value - this.visibleScreenHeight,
        number2 = 0;
      value3 > 0 && (number2 = Math.min(padding, value3 / 2) / value);
      this._reachableBounds.set(
        bounds.minX - number,
        bounds.minY - number2,
        bounds.maxX + number,
        bounds.maxY + number2,
      );
      return this._reachableBounds;
    }
  }
  constrainCenter(arg1, arg2, value = this._zoom) {
    let result = this.reachableBounds(value);
    if (result == null)
      return {
        x: arg1,
        y: arg2,
      };
    let value2 = this.visibleScreenWidth / 2 / value,
      centerX = result.centerX;
    result.width > value2 * 2 && (centerX = d3(result.minX + value2, arg1, result.maxX - value2));
    let value3 = this.visibleScreenHeight / 2 / value,
      centerY = result.centerY;
    result.height > value3 * 2 && (centerY = d3(result.minY + value3, arg2, result.maxY - value3));
    return {
      x: centerX,
      y: centerY,
    };
  }
  setCenter(arg1, arg2) {
    if (
      (({ x: arg1, y: arg2 } = this.constrainCenter(arg1, arg2)),
      !Number.isFinite(arg1) || !Number.isFinite(arg2))
    ) {
      v2(Error(`Camera received non-finite center: ${arg1}, ${arg2}`));
      return;
    }
    this.endAnimation();
    let value = arg1 - this.centerX,
      value2 = arg2 - this.centerY;
    (value !== 0 || value2 !== 0) &&
      ((this.left += value), (this.top += value2), (this.dirty = true), this.emit(`change`));
  }
  constrainZoom(arg1) {
    if (this.constraint) {
      let zoom = this.constraint.zoom;
      switch (zoom.kind) {
        case 0:
          arg1 = this.fitZoom(this.constraint.bounds, this.constraint.padding);
          break;
        case 1:
          arg1 = zoom.zoom;
          break;
        default:
          throw Error(`Unhandled camera zoom lock ${zoom}`);
      }
    }
    return d3(0.02, arg1, 256);
  }
  applyConstraints() {
    this.setZoom(this._zoom, true);
    this.setCenter(this.centerX, this.centerY);
  }
  setZoom(arg1, arg2) {
    if (((arg1 = this.constrainZoom(arg1)), !Number.isFinite(arg1))) {
      v2(Error(`Camera received non-finite zoom: ${arg1}`));
      return;
    }
    if ((this.endAnimation(), this._zoom === arg1)) return;
    let centerX = this.centerX,
      centerY = this.centerY;
    this._zoom = arg1;
    this.dirty = true;
    arg2 && this.setCenter(centerX, centerY);
    this.emit(`change`);
    this.emit(`zoom`);
  }
  fitZoom(arg1, arg2) {
    let result = s3(this.visibleScreenWidth - arg2 * 2, arg1.width),
      result2 = s3(this.visibleScreenHeight - arg2 * 2, arg1.height);
    return Math.min(result, result2);
  }
  zoomToBounds(arg1, arg2, arg3) {
    let value = arg3?.maxZoom ?? 1 / 0;
    arg3?.animate
      ? ((this.animation = {
          kind: 1,
          bounds: arg1.clone(),
          padding: arg2,
          elapsed: 0,
          duration: arg3.duration ?? 220,
          easing: arg3.easing ?? m3,
          time: 0,
          eased: 0,
          maxZoom: value,
        }),
        this.emit(`change`))
      : (this.setZoom(Math.min(this.fitZoom(arg1, arg2), value), false),
        this.setCenter(arg1.centerX, arg1.centerY));
  }
  zoomTowardsPoint(arg1, arg2, arg3) {
    let value = (arg1 - this.left) * this._zoom,
      value2 = (arg2 - this.top) * this._zoom;
    this.setZoom(arg3, false);
    this.translate(arg1 - value / this._zoom - this.left, arg2 - value2 / this._zoom - this.top);
  }
  translate(arg1, arg2) {
    this.setCenter(this.centerX + arg1, this.centerY + arg2);
  }
  beginGesture(arg1) {
    this.stopGlide();
    this.gestureCount = 0;
    this.gestureHead = 0;
    this.gestureZoomTime = arg1;
    this.recordGestureSample(arg1, 0, 0, 0);
  }
  moveGesture(arg1, arg2, arg3, arg4, arg5, arg6) {
    this.translate(arg2 / this._zoom, arg3 / this._zoom);
    arg4 !== 1 &&
      this.zoomTowardsPoint(
        this.left + arg5 / this._zoom,
        this.top + arg6 / this._zoom,
        this._zoom * arg4,
      );
    let value = (this.gestureHead + Yx - 1) % Yx,
      result = Math.log(arg4);
    result !== 0 && (this.gestureZoomTime = arg1);
    this.gestureAnchorX = arg5;
    this.gestureAnchorY = arg6;
    this.recordGestureSample(
      arg1,
      this.gesturePanX[value] + arg2,
      this.gesturePanY[value] + arg3,
      this.gestureLogZoom[value] + result,
    );
  }
  endGesture(arg1, arg2) {
    let value, value2, value3, value4;
    switch (arg2) {
      case 0:
        ((value = 0.3), (value2 = 400), (value3 = 6e3), (value4 = 40));
        break;
      case 1:
        ((value = 0.45), (value2 = 200), (value3 = 1e4), (value4 = 50));
        break;
      default:
        throw Error(`Unhandled camera gesture input ${arg2}`);
    }
    let number = 0,
      number2 = 0,
      number3 = 0,
      value5 = (this.gestureHead + Yx - 1) % Yx;
    if (this.gestureCount > 1 && arg1 - this.gestureTimes[value5] <= value4) {
      number = this.gestureVelocity(this.gesturePanX, this.gestureTimes[value5]);
      number2 = this.gestureVelocity(this.gesturePanY, this.gestureTimes[value5]);
      let result = Math.hypot(number, number2);
      result < value2
        ? ((number = 0), (number2 = 0))
        : result > value3 && ((number *= value3 / result), (number2 *= value3 / result));
    }
    this.gestureCount > 1 &&
      arg1 - this.gestureZoomTime <= _Qe &&
      ((number3 = this.gestureVelocity(this.gestureLogZoom, this.gestureZoomTime)),
      (number3 = Math.abs(number3) < yQe ? 0 : d3(-5, number3, bQe)));
    this.gestureCount = 0;
    number3 !== 0 && (value = vQe);
    (number !== 0 || number2 !== 0 || number3 !== 0) &&
      ((this.animation = {
        kind: 2,
        remainingX: number * value,
        remainingY: number2 * value,
        remainingLogZoom: number3 * value,
        anchorX: this.gestureAnchorX,
        anchorY: this.gestureAnchorY,
        timeConstant: value,
      }),
      this.emit(`change`));
  }
  stopGlide() {
    let animation = this.animation;
    return animation != null && animation.kind === 2 && (this.endAnimation(), true);
  }
  recordGestureSample(arg1, arg2, arg3, arg4) {
    let gestureHead = this.gestureHead;
    this.gestureTimes[gestureHead] = arg1;
    this.gesturePanX[gestureHead] = arg2;
    this.gesturePanY[gestureHead] = arg3;
    this.gestureLogZoom[gestureHead] = arg4;
    this.gestureHead = (gestureHead + 1) % Yx;
    this.gestureCount = Math.min(this.gestureCount + 1, Yx);
  }
  gestureVelocity(arg1, arg2) {
    let number = 0,
      number2 = 0,
      number3 = 0,
      number4 = 0,
      number5 = 0;
    for (let number6 = 1; number6 <= this.gestureCount; number6++) {
      let value2 = (this.gestureHead + Yx - number6) % Yx,
        value3 = arg2 - this.gestureTimes[value2];
      if (value3 < 0) continue;
      if (number >= 2 && value3 > gQe) break;
      let value4 = -value3 / 1e3,
        value5 = arg1[value2];
      number += 1;
      number2 += value4;
      number3 += value5;
      number4 += value4 * value4;
      number5 += value4 * value5;
    }
    if (number < 2) return 0;
    let value = number * number4 - number2 * number2;
    return value < 1e-9 ? 0 : (number * number5 - number2 * number3) / value;
  }
  get isAnimating() {
    return this.animation !== void 0;
  }
  getZoomToBoundsTime() {
    let animation = this.animation;
    if (animation != null && animation.kind === 1) return animation.time;
  }
  advanceAnimation(arg1) {
    let animation = this.animation;
    if (animation)
      switch (animation.kind) {
        case 0: {
          let bounds = animation.bounds,
            bounds2 = this.bounds,
            value = animation.padding / this._zoom,
            value2 = bounds2.left + value,
            value3 = bounds2.right - value,
            value4 = bounds2.top + value,
            value5 = bounds2.bottom - value,
            value6,
            value7;
          if (bounds.width <= value3 - value2 && bounds.height <= value5 - value4) {
            let number = 0,
              number2 = 0;
            bounds.left < value2
              ? (number = bounds.left - value2)
              : bounds.right > value3 && (number = bounds.right - value3);
            bounds.top < value4
              ? (number2 = bounds.top - value4)
              : bounds.bottom > value5 && (number2 = bounds.bottom - value5);
            value6 = this._zoom;
            value7 = this.constrainCenter(this.centerX + number, this.centerY + number2);
          } else
            ((value6 = this.constrainZoom(this.fitZoom(bounds, animation.padding))),
              (value7 = this.constrainCenter(bounds.centerX, bounds.centerY, value6)));
          let result = Math.exp(C3(Math.log(this._zoom), Math.log(value6), 15, arg1)),
            result2 = C3(this.centerX, value7.x, 15, arg1),
            result3 = C3(this.centerY, value7.y, 15, arg1);
          f3(result2, value7.x, 0.5 / result) &&
          f3(result3, value7.y, 0.5 / result) &&
          f3(result, value6, value6 * 0.001)
            ? (this.setView(value7.x, value7.y, value6), this.endAnimation())
            : this.setView(result2, result3, result);
          return;
        }
        case 1: {
          let bounds = animation.bounds,
            result = this.constrainZoom(
              Math.min(this.fitZoom(bounds, animation.padding), animation.maxZoom),
            ),
            result2 = this.constrainCenter(bounds.centerX, bounds.centerY, result);
          if (
            ((animation.elapsed += arg1 * 1e3),
            (animation.time = s3(animation.elapsed, animation.duration)),
            animation.time >= 1)
          ) {
            this.setView(result2.x, result2.y, result);
            this.endAnimation();
            return;
          }
          let result3 = animation.easing(animation.time),
            result4 = o3(result3 - animation.eased, 1 - animation.eased);
          animation.eased = result3;
          let result5 = XBe(this._zoom, result, result4),
            value;
          value = f3(this._zoom, result, result * 1e-4)
            ? result4
            : g3(1 / this._zoom, 1 / result, 1 / result5);
          this.setView(h3(this.centerX, result2.x, value), h3(this.centerY, result2.y, value), result5);
          return;
        }
        case 2: {
          let result = C3(1, 0, 1 / animation.timeConstant, arg1),
            value = animation.remainingX * (1 - result),
            value2 = animation.remainingY * (1 - result),
            value3 = animation.remainingLogZoom * (1 - result);
          animation.remainingX *= result;
          animation.remainingY *= result;
          animation.remainingLogZoom *= result;
          let result2 = this.constrainZoom(this._zoom * Math.exp(value3));
          value3 !== 0 && result2 === this._zoom && (animation.remainingLogZoom = 0);
          let value4 =
              this.left + animation.anchorX / this._zoom - animation.anchorX / result2 + value / result2,
            value5 =
              this.top + animation.anchorY / this._zoom - animation.anchorY / result2 + value2 / result2,
            value6 = value4 + this.centerOffsetX(result2),
            value7 = value5 + this.centerOffsetY(result2),
            result3 = this.constrainCenter(value6, value7, result2);
          result3.x !== value6 && (animation.remainingX = 0);
          result3.y !== value7 && (animation.remainingY = 0);
          this.setView(result3.x, result3.y, result2);
          let value8 = Math.hypot(animation.remainingX, animation.remainingY) / animation.timeConstant,
            value9 = Math.abs(animation.remainingLogZoom) / animation.timeConstant;
          value8 < xQe && value9 < SQe && this.endAnimation();
          return;
        }
        default:
          throw Error(`Unhandled camera animation ${animation}`);
      }
  }
  endAnimation() {
    this.animation != null && ((this.animation = void 0), this.emit(`animationEnd`));
  }
  setView(arg1, arg2, arg3) {
    if (!Number.isFinite(arg1) || !Number.isFinite(arg2) || !Number.isFinite(arg3)) {
      v2(Error(`Camera received non-finite view: ${arg1}, ${arg2}, ${arg3}`));
      this.endAnimation();
      return;
    }
    let value = this._zoom !== arg3;
    this._zoom = arg3;
    this.left = arg1 - this.centerOffsetX(arg3);
    this.top = arg2 - this.centerOffsetY(arg3);
    this.dirty = true;
    this.emit(`change`);
    value && this.emit(`zoom`);
  }
  ensureVisible(arg1, arg2) {
    this.animation = {
      kind: 0,
      bounds: arg1.clone(),
      padding: arg2?.padding ?? 40,
    };
    arg2?.animate ? this.emit(`change`) : this.advanceAnimation(1 / 0);
  }
};
var Xx = class extends SceneNode {
  get slot() {
    return this._slot;
  }
  setSlot(arg1, arg2) {
    let _slot = this._slot;
    arg1?.push(new E2((arg12, arg22) => this.setSlot(arg22, _slot), this));
    this._slot = structuredClone(arg2);
    this.invalidateVisual(Qb.Paint);
    this.invalidateSlotInstances();
    this.manager?.scenegraph.notifyPropertyChange(this, `slot`);
  }
  get variants() {
    return this._variants;
  }
  unsafeSetVariants(arg1) {
    this._variants = arg1;
  }
  invalidateSlotInstances() {
    for (let value of this.instances)
      (value.children.length === 0 && value.invalidateVisual(Qb.Paint), value.invalidateSlotInstances());
  }
  get isSlotInstance() {
    for (let node = this.prototype?.node; node; node = node.prototype?.node) if (node.slot) return true;
    return false;
  }
  get canBeReusable() {
    return !this._variants;
  }
  get schemaType() {
    return this._variants ? `variants` : `frame`;
  }
  get canBeSlot() {
    if (!this._variants && !this.prototype?.node && this.children.length === 0) {
      for (let value = this; value; value = value.parent)
        if (value.canBeReusable && value.reusable) return true;
    }
    return false;
  }
  constructor(arg1, arg2) {
    super(arg1, `frame`, arg2);
    this._fillPath = null;
    this._slotPath = null;
    this.slotPathDirty = true;
    this.strokePath = new $Ze(this);
    this.generatingEffect = void 0;
  }
  onInsertToScene(arg1) {
    super.onInsertToScene(arg1);
    this.schemaType === `variants` && arg1.scenegraph.components.markVariantsDirty(this);
    arg1.guidesGraph.frameNamesManager?.frameVisibilityChanged(this);
    this.updateGeneratingEffect();
  }
  onPropertyChanged(arg1) {
    (arg1 === `cornerRadius` || arg1 === `width` || arg1 === `height`) &&
      (this._fillPath?.delete(), (this._fillPath = null), (this.slotPathDirty = true));
    this.strokePath.onPropertyChanged(arg1);
    arg1 === `enabled` && this.manager?.guidesGraph.frameNamesManager?.frameVisibilityChanged(this);
    arg1 === `placeholder` && this.updateGeneratingEffect();
    super.onPropertyChanged(arg1);
  }
  classifyVisualChange(arg1) {
    switch (arg1) {
      case `strokeFills`:
      case `strokeWidth`:
      case `strokeAlignment`:
      case `lineCap`:
      case `lineDash`:
      case `clip`:
        return Qb.Shape;
    }
    return super.classifyVisualChange(arg1);
  }
  clipsChildren() {
    return this.properties.resolved.clip === true;
  }
  onChildrenChanged() {
    this.children.length <= 1 &&
      (this.slot != null || this.isSlotInstance) &&
      this.invalidateVisual(Qb.Paint);
  }
  onPrototypeChanged() {
    this.children.length === 0 && this.invalidateVisual(Qb.Paint);
  }
  unionStrokeBounds(arg1) {
    this.strokePath.unionBoundsInto(this.getFillPath(), arg1);
  }
  computeSilhouetteLocalBounds(arg1) {
    arg1.copyFrom(this.localBounds());
    P6(this.properties.resolved.strokeFills) && this.unionStrokeBounds(arg1);
    this.properties.resolved.clip || this.unionSilhouetteBoundsOfChildren(arg1);
  }
  expandVisualLocalBounds(arg1) {
    this.properties.resolved.clip || this.unionVisualBoundsOfChildren(arg1);
  }
  getFillPath() {
    if (this._fillPath) return this._fillPath;
    let pathBuilder = new q.PathBuilder();
    sUe(
      pathBuilder,
      0,
      0,
      this.properties.resolved.width,
      this.properties.resolved.height,
      this.properties.resolved.cornerRadius,
    );
    this._fillPath = pathBuilder.detachAndDelete();
    this.sdfPathsDirty = true;
    return this._fillPath;
  }
  getSlotPath() {
    if (this._slotPath && !this.slotPathDirty) return this._slotPath;
    let pathBuilder = new q.PathBuilder(),
      { width, height, cornerRadius } = this.properties.resolved;
    width > 20 && height > 20 && pathBuilder.addRRect(h6(m6(0, 0, width, height, cornerRadius), -10));
    this._slotPath?.delete();
    this._slotPath = pathBuilder.detachAndDelete();
    this.slotPathDirty = false;
    return this._slotPath;
  }
  updateGeneratingEffect() {
    this.properties.resolved.placeholder ? this.addGeneratingEffect() : this.fadeOutGeneratingEffect();
  }
  addGeneratingEffect() {
    this.manager &&
      ((this.generatingEffect != null &&
        this.manager.skiaRenderer.generatingEffects.resume(this.generatingEffect)) ||
        (this.generatingEffect = this.manager.skiaRenderer.generatingEffects.add(this)));
  }
  fadeOutGeneratingEffect() {
    this.manager &&
      this.generatingEffect &&
      this.manager.skiaRenderer.generatingEffects.fadeOut(this.generatingEffect);
  }
  removeGeneratingEffect() {
    this.manager &&
      this.generatingEffect &&
      (this.manager.skiaRenderer.generatingEffects.remove(this.generatingEffect),
      (this.generatingEffect = void 0));
  }
  drawsSlotHatch() {
    return (this.slot !== void 0 || this.isSlotInstance) && this.children.length === 0;
  }
  hasOverlappingRendering() {
    let resolved = this.properties.resolved;
    if (this.drawsSlotHatch() || b6(resolved.effects)) return true;
    let result = N6(resolved.fills);
    if (result === M6.Overlapping) return true;
    let fillOverlap = this.strokePath.getFillOverlap();
    if (fillOverlap === M6.Overlapping || (result === M6.Single && fillOverlap === M6.Single))
      return true;
    let value = result === M6.Single || fillOverlap === M6.Single;
    for (let value2 of this.children)
      if (!value2.destroyed && value2.properties.resolved.enabled) {
        if (value) return true;
        value = true;
      }
    return false;
  }
  shapePath() {
    return this.getFillPath();
  }
  registerSDFPaths() {
    let fillPath = this.getFillPath(),
      result = this.localBounds();
    if (this.needsSDF()) {
      let items = [
          {
            path: fillPath,
            width: result.width,
            height: result.height,
          },
        ],
        path = this.strokePath.getPath(fillPath);
      path &&
        items.push({
          path,
          width: result.width,
          height: result.height,
          clip: this.strokePath.getClip(fillPath),
        });
      this.manager?.sdfManager.updateSDFPathsForNode(this, items);
    } else this.manager?.sdfManager.updateSDFPathsForNode(this);
  }
  renderContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    let result = this.localBounds(),
      fillPath = this.getFillPath();
    if (
      (this.updateSDFPaths(),
      arg1.renderFills(
        arg2,
        fillPath,
        this.properties.resolved.fills,
        result.width,
        result.height,
        arg4,
        arg5,
        this,
        arg6,
      ))
    )
      return true;
    let result2 = P6(this.properties.resolved.fills);
    result2 && arg1.shadowRenderer.drawInnerShadows(arg2, this, arg4, arg5);
    arg2.save();
    let value = arg3;
    if (this.properties.resolved.clip) {
      arg2.clipPath(fillPath, q.ClipOp.Intersect, true);
      let result3 = this.getWorldBounds().clone();
      result3.clip(arg3);
      value = result3;
    } else if (this.strokePath.render(arg2, fillPath, arg1, result, arg4, arg5, arg6))
      return (arg2.restore(), true);
    let items = [],
      value2 = false;
    for (let value3 of ownEngineEnabled() && !arg6 && arg1.ownPainter ? ownScene.candidates(this, value) : this.children)
      if (value3.renderOnTop) items.push(value3);
      else if (value3.render(arg1, arg2, value, arg4, arg5, arg6)) {
        value2 = true;
        break;
      }
    if (!value2) {
      for (let value3 of items)
        if (value3.render(arg1, arg2, value, arg4, arg5, arg6)) {
          value2 = true;
          break;
        }
    }
    arg2.restore();
    !value2 && !result2 && arg1.shadowRenderer.drawInnerShadows(arg2, this, arg4, arg5);
    !value2 &&
      this.properties.resolved.clip &&
      (value2 = this.strokePath.render(arg2, fillPath, arg1, result, arg4, arg5, arg6));
    !value2 &&
      this.drawsSlotHatch() &&
      arg1.renderSlot(arg2, this.getSlotPath(), this.slot == null, arg4);
    return value2;
  }
  exportSvg(arg1) {
    let resolved = this.properties.resolved,
      result = P6(resolved.fills),
      fillPath = this.getFillPath();
    arg1.beginEffects();
    resolved.clip
      ? (arg1.clip(fillPath),
        arg1.fills(fillPath),
        result && arg1.innerShadows(),
        arg1.children(),
        arg1.endClip(),
        result || arg1.innerShadows(),
        arg1.strokes(this.strokePath, fillPath))
      : (arg1.fills(fillPath),
        result && arg1.innerShadows(),
        arg1.strokes(this.strokePath, fillPath),
        arg1.children(),
        result || arg1.innerShadows());
    arg1.endEffects();
  }
  exportCode(arg1) {
    if (!arg1.canExportNode(this)) return;
    let options = {},
      result = Hb(arg1, this),
      resolved = this.properties.resolved,
      result2 = g6t(resolved.fills),
      Box = Sx.Box;
    this.silhouetteIncludesChildren() && (Box = P6(resolved.fills) ? Sx.BoxWithChildren : Sx.Silhouette);
    Cx(options, result, Box);
    wx(options, result);
    VXe(options, result);
    result2 || Ww(options, result);
    KXe(options, result);
    ZXe(options, result);
    eZe(options, result);
    result2 && options.borderRadius !== void 0 && (options.overflow = `hidden`);
    let result3 = arg1.elementFor(this, `div`, {
      style: options,
      children: () => {
        result2 && v6t(arg1, this, result2, resolved.width, resolved.height);
        arg1.exportChildren(this);
      },
    });
    result2 && arg1.preventNodeIsolation(result3);
    arg1.markRelativeStackingIfNeeded(result3);
  }
  pointerHitTest(arg1, arg2, arg3, arg4, arg5) {
    if (
      this.destroyed ||
      !this.properties.resolved.enabled ||
      !this.getVisualWorldBounds().containsPoint(arg3, arg4)
    )
      return null;
    let result = this.worldToLocal(arg3, arg4),
      fillPath = this.getFillPath(),
      clip = this.properties.resolved.clip,
      value =
        P6(this.properties.resolved.strokeFills) &&
        this.strokePath.containsPoint(fillPath, result.x, result.y),
      result2 = this.containsPointInBoundingBox(arg3, arg4);
    if (!this.hasParent() && this.children.length === 0 && (result2 || value)) return this;
    if (arg1) {
      if (clip && value) return this;
      let result3 = this._pointerHitTestChildren(arg1, arg2, arg3, arg4, result.x, result.y, arg5);
      if (result3) return result3;
      if (
        value ||
        ((P6(this.properties.resolved.fills) || y6(this.properties.resolved.effects) != null) &&
          fillPath.contains(result.x, result.y))
      )
        return this;
    } else {
      let value2 =
        arg5?.selectBackground || this.hasParent() || this.children.length === 0 || this.hasLayout();
      if (clip && value) return value2 ? this : null;
      if (result2 && (this.hasParent() || this.children.length === 0) && !arg2?.has(this)) return this;
      let result3 = this._pointerHitTestChildren(arg1, arg2, arg3, arg4, result.x, result.y, arg5);
      if (result3) return result3;
      if (value2 && (result2 || value)) return this;
    }
    return null;
  }
  _pointerHitTestChildren(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    if (this.children.length === 0) return null;
    if (!this.properties.resolved.clip || this.getFillPath().contains(arg5, arg6)) {
      let value = arg2?.has(this);
      const candidates = ownEngineEnabled() ? ownScene.pick(this, arg3, arg4) : this.children;
      for (let value2 = candidates.length - 1; value2 >= 0; value2--) {
        let result = candidates[value2].pointerHitTest(arg1, arg2, arg3, arg4, arg7);
        if (result) return !value && !arg1 && result.includesNode(this) ? this : result;
      }
    }
    return null;
  }
  describeSilhouette(arg1) {
    let fills = this.properties.resolved.fills,
      fillPath = this.getFillPath();
    (P6(fills) || y6(this.properties.resolved.effects) != null) &&
      ((arg1.fillPath = fillPath), (arg1.fillIncluded = true), (arg1.fillOpaque = F6(fills)));
    this.strokePath.describeSilhouette(arg1, fillPath);
    this.silhouetteIncludesChildren() &&
      ((arg1.childrenIncluded = true), this.properties.resolved.clip && (arg1.childrenClip = fillPath));
  }
  silhouetteAsAnalyticShape(arg1, arg2) {
    return !P6(this.properties.resolved.fills) || (arg1 === Ex.Full && this.silhouetteIncludesChildren())
      ? false
      : rQe(this, arg1, true, arg2);
  }
  silhouetteIncludesChildren() {
    for (let value of this.children)
      if (
        !value.destroyed &&
        value.properties.resolved.enabled &&
        (value.properties.resolved.opacity ?? 1) * value.visualOpacity > 0 &&
        this.silhouetteIncludesChild(value)
      )
        return true;
    return false;
  }
  silhouetteIncludesBox(arg1, arg2) {
    if (!P6(this.properties.resolved.fills)) return true;
    if (this.properties.resolved.clip) return false;
    let result = this.localBounds(),
      cornerRadius = this.properties.resolved.cornerRadius,
      value = cornerRadius ? p6(result.width, result.height, cornerRadius) : void 0;
    return !(
      D3(
        arg2.a * arg1.minX + arg2.c * arg1.minY + arg2.tx,
        arg2.b * arg1.minX + arg2.d * arg1.minY + arg2.ty,
        result,
        value,
      ) &&
      D3(
        arg2.a * arg1.maxX + arg2.c * arg1.minY + arg2.tx,
        arg2.b * arg1.maxX + arg2.d * arg1.minY + arg2.ty,
        result,
        value,
      ) &&
      D3(
        arg2.a * arg1.maxX + arg2.c * arg1.maxY + arg2.tx,
        arg2.b * arg1.maxX + arg2.d * arg1.maxY + arg2.ty,
        result,
        value,
      ) &&
      D3(
        arg2.a * arg1.minX + arg2.c * arg1.maxY + arg2.tx,
        arg2.b * arg1.minX + arg2.d * arg1.maxY + arg2.ty,
        result,
        value,
      )
    );
  }
  supportsImageFill() {
    return true;
  }
  onParentChange(arg1, arg2) {
    super.onParentChange(arg1, arg2);
    arg2 && this.manager?.guidesGraph.frameNamesManager?.frameVisibilityChanged(this);
  }
  destroy() {
    super.destroy();
    this.schemaType === `variants` &&
      this.instances.size !== 0 &&
      this.manager?.scenegraph.components.markVariantsDirty(this);
    this._slotPath &&= (this._slotPath.delete(), null);
    this.strokePath.destroy();
    this._fillPath &&= (this._fillPath.delete(), null);
    this.slotPathDirty = true;
    this.manager?.guidesGraph.frameNamesManager?.frameVisibilityChanged(this);
    this.removeGeneratingEffect();
  }
};
var Zx = class extends Ux {
  constructor(arg1) {
    super(arg1);
    this.path = void 0;
    arg1.path && (this.path = q.Path.MakeFromSVGString(arg1.path));
  }
  render(arg1, arg2) {
    if (this.props.visible === false || !this.path) return;
    let relativeBounds = this.getRelativeBounds();
    if (
      (arg2.save(),
      arg2.translate(relativeBounds.minX, relativeBounds.minY),
      this.props.rotation &&
        arg2.rotate(this.props.rotation, relativeBounds.width / 2, relativeBounds.height / 2),
      this.props.pathBounds)
    ) {
      let result = Math.min(
        o3(relativeBounds.width, this.props.pathBounds.width),
        o3(relativeBounds.height, this.props.pathBounds.height),
      );
      arg2.scale(result, result);
      arg2.translate(-this.props.pathBounds.minX, -this.props.pathBounds.minY);
    }
    if (this.props.shadow) {
      let shadow = this.props.shadow,
        result = g6(shadow.blur ?? 0),
        result2 = q.ImageFilter.MakeDropShadowOnly(
          shadow.offsetX ?? 0,
          shadow.offsetY ?? 0,
          result,
          result,
          new Float32Array(u6(shadow.color)),
          void 0,
        ),
        paint = new q.Paint();
      paint.setImageFilter(result2);
      arg2.drawPath(this.path, paint);
      paint.delete();
      result2.delete();
    }
    let value =
      this.hovered && this.props.hoverBackgroundColor
        ? this.props.hoverBackgroundColor
        : this.props.backgroundColor;
    if (value) {
      let paint = new q.Paint();
      paint.setAntiAlias(true);
      paint.setStyle(q.PaintStyle.Fill);
      paint.setColor(u6(value));
      arg2.drawPath(this.path, paint);
      paint.delete();
    }
    let value2 =
      this.hovered && this.props.hoverOutlineColor
        ? this.props.hoverOutlineColor
        : this.props.outlineColor;
    if (value2 && this.props.outlineWidth) {
      let paint = new q.Paint();
      if (
        (paint.setAntiAlias(true),
        paint.setColor(u6(value2)),
        paint.setStyle(q.PaintStyle.Stroke),
        paint.setStrokeWidth(this.props.outlineWidth),
        paint.setStrokeCap(q.StrokeCap.Round),
        paint.setStrokeJoin(q.StrokeJoin.Round),
        this.props.outlineDash)
      ) {
        let result = q.PathEffect.MakeDash(this.props.outlineDash, 0);
        paint.setPathEffect(result);
        result.delete();
      }
      arg2.drawPath(this.path, paint);
      paint.delete();
    }
    arg2.restore();
  }
  destroy() {
    super.destroy();
    this.path &&= (this.path.delete(), void 0);
  }
};
var Qx = class extends SceneNode {
  constructor(arg1, arg2) {
    super(arg1, `script`, arg2);
    this.compiledScript = void 0;
    this.viewStatus = void 0;
    this._needsExecution = false;
    this._statusView = void 0;
    this._statusViewDirty = true;
    this._clipPath = void 0;
  }
  onInsertToScene(arg1) {
    super.onInsertToScene(arg1);
    arg1.scriptNodeRunner.load(this);
  }
  get childrenClipPath() {
    if (!this._clipPath) {
      let result = this.localBounds();
      this._clipPath = q.Path.MakeRect([0, 0, result.width, result.height]);
    }
    return this._clipPath;
  }
  get executionError() {
    return this.viewStatus?.kind === `error` ? this.viewStatus : void 0;
  }
  setViewStatus(arg1) {
    this.viewStatus !== arg1 &&
      ((this.viewStatus = arg1), (this._statusViewDirty = true), this.damage());
  }
  computeSilhouetteLocalBounds(arg1) {
    this.properties.resolved.clip
      ? arg1.copyFrom(this.localBounds())
      : (arg1.reset(), this.unionSilhouetteBoundsOfChildren(arg1));
  }
  expandVisualLocalBounds(arg1) {
    arg1.unionBounds(this.localBounds());
    this.properties.resolved.clip || this.unionVisualBoundsOfChildren(arg1);
  }
  classifyVisualChange(arg1) {
    return arg1 === `clip` ? Qb.Shape : super.classifyVisualChange(arg1);
  }
  clipsChildren() {
    return this.properties.resolved.clip === true;
  }
  onFontsChanged() {
    this._statusView?.onFontsChanged() &&
      ((this._statusViewDirty = true), this.invalidateVisual(Qb.Paint));
  }
  onPropertyChanged(arg1) {
    (arg1 === `width` || arg1 === `height`) && (this._clipPath?.delete(), (this._clipPath = void 0));
    arg1 === `fontFamily`
      ? (this._statusViewDirty = true)
      : arg1 === `scriptUri`
        ? this.manager?.scriptNodeRunner.load(this)
        : (arg1 === `scriptInputs` || arg1 === `width` || arg1 === `height`) &&
          (this._needsExecution = true);
    super.onPropertyChanged(arg1);
  }
  renderContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    let value = false;
    if (
      (this._needsExecution &&
        ((this._needsExecution = false), this.manager?.scriptNodeRunner.scheduleExecution(this)),
      this.viewStatus != null)
    )
      this.renderStatus(arg1, arg2, arg5);
    else {
      let value2 = arg3;
      if (this.properties.resolved.clip) {
        let result = this.localBounds();
        arg2.clipRect(q.XYWHRect(0, 0, result.width, result.height), q.ClipOp.Intersect, true);
        let result2 = this.getWorldBounds().clone();
        result2.clip(arg3);
        value2 = result2;
      }
      for (let value3 of ownEngineEnabled() && !arg6 && arg1.ownPainter ? ownScene.candidates(this, value2) : this.children)
        if (value3.render(arg1, arg2, value2, arg4, arg5, arg6)) {
          value = true;
          break;
        }
    }
    return value;
  }
  describeSilhouette(arg1) {
    arg1.childrenIncluded = true;
    this.properties.resolved.clip && (arg1.childrenClip = this.childrenClipPath);
  }
  pointerHitTest(arg1, arg2, arg3, arg4, arg5) {
    if (this.destroyed || !this.properties.resolved.enabled) return null;
    if (this.containsPointInBoundingBox(arg3, arg4)) return this;
    if (this.getVisualWorldBounds().containsPoint(arg3, arg4)) {
      const candidates = ownEngineEnabled() ? ownScene.pick(this, arg3, arg4) : this.children;
      for (let value = candidates.length - 1; value >= 0; value--)
        if (candidates[value].pointerHitTest(arg1, arg2, arg3, arg4, arg5)) return this;
    }
    return null;
  }
  renderStatus(arg1, arg2, arg3) {
    let viewStatus = this.viewStatus;
    if (viewStatus == null) return;
    let result = this.localBounds(),
      width = result.width,
      height = result.height,
      value = viewStatus.kind === `error` ? `#ff66661a` : `#36b25f1a`,
      value2 = viewStatus.kind === `error` ? `#ff6666` : `#36b25f`,
      paint = new q.Paint();
    paint.setAntiAlias(true);
    paint.setStyle(q.PaintStyle.Fill);
    paint.setColor(u6(value));
    arg2.drawRect(q.XYWHRect(0, 0, width, height), paint);
    paint.delete();
    let paint2 = new q.Paint();
    paint2.setAntiAlias(true);
    paint2.setStyle(q.PaintStyle.Stroke);
    paint2.setStrokeWidth(1);
    paint2.setColor(u6(value2));
    arg2.drawRect(q.XYWHRect(0.5, 0.5, width - 1, height - 1), paint2);
    paint2.delete();
    let statusView = this.getStatusView(arg1, viewStatus),
      nodeBounds = statusView.getNodeBounds(),
      width2 = nodeBounds.width,
      height2 = nodeBounds.height;
    if (width2 > 0 && height2 > 0) {
      let result2 = Math.max(0, width - 16),
        result3 = Math.max(0, height - 16),
        result4 = Math.min(1, result2 / width2, result3 / height2);
      arg2.save();
      arg2.translate((width - width2 * result4) * 0.5, (height - height2 * result4) * 0.5);
      arg2.scale(result4, result4);
      statusView.render(arg1, arg2, arg3);
      arg2.restore();
    }
  }
  getStatusView(arg1, arg2) {
    if (!this._statusViewDirty && this._statusView != null) return this._statusView;
    this._statusView?.destroy();
    let kind = arg2.kind;
    switch (kind) {
      case `error`:
        this._statusView = this.buildErrorStatusView(arg1, arg2);
        break;
      case `empty`:
        this._statusView = this.buildEmptyStatusView(arg1, arg2);
        break;
      default:
        throw Error(`Unknown status view kind: ${kind}`);
    }
    this._statusView.performLayout();
    this._statusViewDirty = false;
    return this._statusView;
  }
  buildErrorStatusView(arg1, arg2) {
    let text = `#e52e2e`,
      items = [
        new Zx({
          width: 16,
          height: 16,
          path: `M2.586 16.726A2 2 0 012 15.312V8.688a2 2 0 01.586-1.414l4.688-4.688A2 2 0 018.688 2h6.624a2 2 0 011.414.586l4.688 4.688A2 2 0 0122 8.688v6.624a2 2 0 01-.586 1.414l-4.688 4.688a2 2 0 01-1.414.586H8.688a2 2 0 01-1.414-.586z M15 9l-6 6 M9 9l6 6`,
          pathBounds: Q4.MakeXYWH(0, 0, 24, 24),
          outlineColor: text,
          outlineWidth: 1.5,
        }),
        new Gx(arg1, {
          width: 240,
          fontSize: 12,
          fontFamily: `Inter`,
          fontWeight: `500`,
          content: arg2.title,
          color: text,
          lineHeight: 16,
          textAlign: `center`,
          textGrowth: `fixed-width`,
          renderAsPath: true,
        }),
      ];
    arg2.description != null &&
      arg2.description.length > 0 &&
      items.push(
        new Gx(arg1, {
          width: 240,
          fontSize: 10,
          fontFamily: `Inter`,
          fontWeight: `500`,
          content: arg2.description,
          color: text,
          lineHeight: 14,
          textAlign: `center`,
          textGrowth: `fixed-width`,
          renderAsPath: true,
        }),
      );
    arg2.code != null &&
      arg2.code.length > 0 &&
      items.push(
        new Wx({
          width: 240,
          height: `fit`,
          backgroundColor: `#141414`,
          cornerRadius: 2,
          padding: [8, 8, 8, 8],
          layout: z6.Vertical,
          alignItems: H6.Center,
          childSpacing: 10,
          children: [
            new Gx(arg1, {
              width: 224,
              fontSize: 10,
              fontFamily: `JetBrains Mono`,
              fontWeight: `500`,
              content: arg2.code,
              color: `#adadb2`,
              lineHeight: 12,
              textGrowth: `fixed-width`,
              renderAsPath: true,
            }),
          ],
        }),
      );
    return new Wx({
      width: 240,
      height: `fit`,
      layout: z6.Vertical,
      alignItems: H6.Center,
      justifyContent: V6.Start,
      childSpacing: 4,
      children: items,
    });
  }
  buildEmptyStatusView(arg1, arg2) {
    let text = `#1f9947`,
      items = [
        new Wx({
          width: `fit`,
          height: `fit`,
          layout: z6.Vertical,
          alignItems: H6.Center,
          justifyContent: V6.Center,
          cornerRadius: 999,
          padding: [4, 4, 4, 4],
          childSpacing: 4,
          children: [
            new Zx({
              width: 16,
              height: 16,
              path: `m16 18 6-6-6-6 M8 6l-6 6 6 6`,
              pathBounds: Q4.MakeXYWH(0, 0, 24, 24),
              outlineColor: text,
              outlineWidth: 1.5,
            }),
            new Gx(arg1, {
              fontSize: 10,
              fontFamily: `Inter`,
              fontWeight: `500`,
              content: arg2.title,
              color: text,
              lineHeight: 10,
              textAlign: `center`,
              textGrowth: `auto`,
              renderAsPath: true,
            }),
          ],
        }),
      ];
    arg2.description != null &&
      arg2.description.length > 0 &&
      items.push(
        new Gx(arg1, {
          width: 200,
          fontSize: 10,
          fontFamily: `Inter`,
          fontWeight: `500`,
          content: arg2.description,
          color: text,
          lineHeight: 14,
          textAlign: `center`,
          textGrowth: `fixed-width`,
          renderAsPath: true,
        }),
      );
    return new Wx({
      width: 200,
      height: `fit`,
      layout: z6.Vertical,
      alignItems: H6.Center,
      justifyContent: V6.Start,
      childSpacing: 4,
      children: items,
    });
  }
  destroy() {
    super.destroy();
    this.manager?.scriptNodeRunner.unload(this);
    this._statusView?.destroy();
    this._statusView = void 0;
    this._clipPath?.delete();
    this._clipPath = void 0;
  }
  exportSvg(arg1) {
    arg1.beginEffects();
    arg1.clip(this.properties.resolved.clip ? this.childrenClipPath : void 0);
    arg1.children();
    arg1.endClip();
    arg1.endEffects();
  }
  exportCode(arg1) {
    if (!arg1.canExportNode(this)) return;
    let options = {},
      result = Hb(arg1, this);
    Cx(options, result, Sx.Box);
    wx(options, result);
    eZe(options, result);
    let result2 = arg1.elementFor(this, `div`, {
      style: options,
      children: () => arg1.exportChildren(this),
    });
    arg1.markRelativeStackingIfNeeded(result2);
  }
};
var $x = (function (arg1) {
  arg1[(arg1.SendToBack = 0)] = `SendToBack`;
  arg1[(arg1.BringToFront = 1)] = `BringToFront`;
  arg1[(arg1.SendBackward = 2)] = `SendBackward`;
  arg1[(arg1.BringForward = 3)] = `BringForward`;
  return arg1;
})({});
var e5 = (function (arg1) {
  arg1[(arg1.SplitTopLevelFrames = 0)] = `SplitTopLevelFrames`;
  arg1[(arg1.CombineTopLevelFrames = 1)] = `CombineTopLevelFrames`;
  return arg1;
})({});
var t5 = (function (arg1) {
  arg1[(arg1.Unordered = 0)] = `Unordered`;
  arg1[(arg1.DocumentOrder = 1)] = `DocumentOrder`;
  return arg1;
})({});
function n5(arg1, arg2, arg3) {
  let value = new Map();
  for (let value4 of arg1) {
    if (value4.destroyed || OQe(value4, arg1)) continue;
    let result = EQe(value4),
      result2 = value.get(result);
    result2 ? result2.push(value4) : value.set(result, [value4]);
  }
  let items = [],
    value2 = false;
  switch (arg2) {
    case 0:
      value2 = true;
      break;
    case 1:
      value2 = false;
      break;
    default:
      throw Error(`Unknown partition mode: ${arg2}`);
  }
  let value3 = false;
  switch (arg3) {
    case 0:
      value3 = false;
      break;
    case 1:
      value3 = true;
      break;
    default:
      throw Error(`Unknown partition order: ${arg3}`);
  }
  for (let [value4, value5] of value)
    if ((value3 && value5.sort(DQe), value2 && value5.every(TQe)))
      for (let value6 of value5)
        items.push({
          nodes: [value6],
          bounds: value6.getWorldBounds().clone(),
          screen: value4,
        });
    else {
      let value6 = new Q4();
      for (let value7 of value5) value6.unionBounds(value7.getWorldBounds());
      items.push({
        nodes: value5,
        bounds: value6,
        screen: value4,
      });
    }
  return items;
}

function TQe(arg1) {
  return arg1.type === `frame` && arg1.parent?.isPage === true;
}

function EQe(arg1) {
  for (let parent = arg1.parent; parent; parent = parent.parent) if (TQe(parent)) return parent;
}

function DQe(arg1, arg2) {
  if (arg1 === arg2) return 0;
  let number = 0;
  for (let parent = arg1.parent; parent; parent = parent.parent) number++;
  let number2 = 0;
  for (let parent = arg2.parent; parent; parent = parent.parent) number2++;
  let value = arg1;
  for (let value3 = number2; value3 < number; value3++) {
    let parent = value.parent;
    if (!parent) return 0;
    value = parent;
  }
  let value2 = arg2;
  for (let value3 = number; value3 < number2; value3++) {
    let parent = value2.parent;
    if (!parent) return 0;
    value2 = parent;
  }
  for (; value !== value2; ) {
    let parent = value.parent,
      parent2 = value2.parent;
    if (!parent || !parent2) return 0;
    if (parent === parent2) return parent.childIndex(value) - parent2.childIndex(value2);
    value = parent;
    value2 = parent2;
  }
  return number - number2;
}

function OQe(arg1, arg2) {
  for (let parent = arg1.parent; parent; parent = parent.parent) if (arg2.has(parent)) return true;
  return false;
}

var r5 = class {
  constructor() {
    this.parts = [];
    this.stack = [];
    this.startTagOpen = false;
    this.startTagAttributes = [];
  }
  get isEmpty() {
    return this.parts.length === 0;
  }
  open(arg1) {
    this.finishStartTag();
    this.parts.push(`<`, arg1);
    this.stack.push(arg1);
    this.startTagOpen = true;
    this.startTagAttributes.length = 0;
  }
  attr(arg1, arg2) {
    if (arg2 == null) return;
    let value;
    if (typeof arg2 == `number`) {
      if (!Number.isFinite(arg2)) throw Error(`Attribute ${arg1} has the number ${arg2}`);
      value = String(arg2);
    } else value = kQe(arg2);
    this.startAttribute(arg1);
    this.parts.push(` `, arg1, `="`, value, `"`);
  }
  raw(arg1) {
    this.finishStartTag();
    this.parts.push(arg1);
  }
  close() {
    let result = this.stack.pop();
    if (result == null) throw Error(`Closed an element that was never opened`);
    this.startTagOpen
      ? (this.parts.push(`/>`), (this.startTagOpen = false))
      : this.parts.push(`</`, result, `>`);
  }
  toString() {
    if (this.stack.length > 0) throw Error(`Unclosed element <${this.stack.at(-1)}>`);
    return this.parts.join(``);
  }
  startAttribute(arg1) {
    if (!this.startTagOpen) throw Error(`Attribute ${arg1} written outside a start tag`);
    if (this.startTagAttributes.includes(arg1))
      throw Error(`Attribute ${arg1} written twice on <${this.stack.at(-1)}>`);
    this.startTagAttributes.push(arg1);
  }
  finishStartTag() {
    this.startTagOpen &&= (this.parts.push(`>`), false);
  }
};
function kQe(arg1) {
  return arg1.replace(/[&<>"]/g, jQe);
}

function AQe(arg1) {
  return arg1.replace(/[&<>]/g, jQe);
}

function jQe(arg1) {
  switch (arg1) {
    case `&`:
      return `&amp;`;
    case `<`:
      return `&lt;`;
    case `>`:
      return `&gt;`;
    case `"`:
      return `&quot;`;
    default:
      throw Error(`No XML escape for ${arg1}`);
  }
}

var MQe = new Set([
  `apple-system`,
  `blinkmacsystemfont`,
  `sans-serif`,
  `serif`,
  `system-ui`,
  `monospace`,
  `cursive`,
  `fantasy`,
  `ui-monospace`,
  `ui-sans-serif`,
  `ui-serif`,
]);
function NQe() {
  return {
    fontUsages: new Map(),
  };
}

function PQe(arg1, arg2) {
  arg2 && (arg2.isCustomFont || YQe(arg2.font.name)) && arg1.fontUsages.set(arg2.key, arg2);
}

async function FQe(arg1, arg2, arg3, arg4) {
  if (arg1.fontUsages.size === 0) return;
  let value = new Map();
  for (let value2 of arg1.fontUsages.values()) {
    if (!value2.isCustomFont || !value2.font.styles[value2.styleIndex]?.url) continue;
    let text = `${value2.font.name.toLowerCase()}|${value2.styleIndex}`;
    value.has(text) ||
      value.set(text, {
        record: value2.font,
        styleIndex: value2.styleIndex,
      });
  }
  if (value.size === 0) return;
  let items = [],
    result = Array.from(value.values()).sort((left, right) => {
      let result2 = left.record.name.localeCompare(right.record.name);
      return result2 === 0 ? left.styleIndex - right.styleIndex : result2;
    });
  for (let { record, styleIndex } of result) {
    let value2 = record.styles[styleIndex];
    if (!value2?.url) continue;
    let value3 = await BQe(value2.url, arg2, arg3, arg4);
    value3 && items.push(RQe(record.name, value2, value3));
  }
  if (items.length !== 0)
    return items.join(`

`);
}

function IQe(arg1, arg2) {
  let items = [];
  arg2 && items.push(`<style>\n${arg2}\n</style>`);
  let result = LQe(arg1);
  result && items.push(result);
  return items.join(`

`);
}

function LQe(arg1) {
  if (arg1.fontUsages.size === 0) return ``;
  let value = new Map();
  for (let value3 of arg1.fontUsages.values()) {
    if (value3.isCustomFont) continue;
    let result2 = value3.font.name.toLowerCase(),
      result3 = value.get(result2);
    result3 ||
      ((result3 = {
        record: value3.font,
        styleIndices: new Set(),
      }),
      value.set(result2, result3));
    result3.styleIndices.add(value3.styleIndex);
  }
  if (value.size === 0) return ``;
  let value2 = new URLSearchParams(),
    result = Array.from(value.values()).sort((left, right) =>
      left.record.name.localeCompare(right.record.name),
    );
  for (let { record, styleIndices } of result) {
    let result2 = KQe(record, styleIndices);
    result2 && value2.append(`family`, result2);
  }
  value2.append(`display`, `swap`);
  return [
    `<link rel="preconnect" href="https://fonts.googleapis.com">`,
    `<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>`,
    `<link href="https://fonts.googleapis.com/css2?${value2.toString()}" rel="stylesheet">`,
  ].join(`
`);
}

function RQe(arg1, arg2, arg3) {
  let result = WQe(arg3),
    items = [
      `  font-family: ${_Ke(arg1)};`,
      `  src: url("${GQe(arg3)}") format("${result.format}");`,
      `  font-display: swap;`,
    ],
    result2 = zQe(arg2);
  result2 && items.push(`  font-weight: ${result2};`);
  arg2.italic && items.push(`  font-style: italic;`);
  return `@font-face {\n${items.join(`
`)}\n}`;
}

function zQe(arg1) {
  let value = arg1.axes?.find((arg12) => arg12.tag === `wght`);
  if (value && value.start != null && value.end != null) return `${value.start} ${value.end}`;
  if (arg1.weight != null) return String(arg1.weight);
}

async function BQe(arg1, arg2, arg3, arg4) {
  if (nGe(arg3))
    try {
      return VQe(await arg2.resourceLoader.fetch(arg1, fb.ExportAsset), arg1);
    } catch (error) {
      arg4.push({
        message: `Failed to embed font: ${error instanceof Error ? error.message : String(error)}`,
        url: arg1,
      });
      return;
    }
  return rGe(arg1, {
    sceneManager: arg2,
    options: arg3,
    warnings: arg4,
  });
}

function VQe(arg1, arg2) {
  let value = new Uint8Array(arg1);
  return `data:${WQe(arg2).mime};base64,${Oe(value)}`;
}

var HQe = {
  ".woff2": {
    format: `woff2`,
    mime: `font/woff2`,
  },
  ".woff": {
    format: `woff`,
    mime: `font/woff`,
  },
  ".ttf": {
    format: `truetype`,
    mime: `font/ttf`,
  },
  ".otf": {
    format: `opentype`,
    mime: `font/otf`,
  },
};
var UQe = HQe[`.woff2`];
function WQe(arg1) {
  let value = arg1.split(`?`)[0]?.toLowerCase() ?? ``,
    result = Object.keys(HQe).find((item) => value.endsWith(item));
  return result ? HQe[result] : UQe;
}

function GQe(arg1) {
  return arg1.replace(/\\/g, `\\\\`).replace(/"/g, `\\"`);
}

function KQe(arg1, arg2) {
  let result = Array.from(arg2)
    .map((item) => arg1.styles[item])
    .filter((item) => item != null);
  if (result.length === 0) return;
  let result2 = result.some((item) => item.italic),
    value = new Set();
  for (let value3 of result) {
    let result4 = qQe(value3);
    value.add(result2 ? `${+!!value3.italic},${result4}` : result4);
  }
  let value2 = result2 ? `ital,wght` : `wght`,
    result3 = Array.from(value).sort(JQe);
  return `${arg1.name}:${value2}@${result3.join(`;`)}`;
}

function qQe(arg1) {
  let value = arg1.axes?.find((arg12) => arg12.tag === `wght`);
  return value && value.start != null && value.end != null
    ? `${value.start}..${value.end}`
    : String(arg1.weight ?? 400);
}

function JQe(arg1, arg2) {
  let result = arg1.split(`,`),
    result2 = arg2.split(`,`);
  for (let number = 0; number < Math.max(result.length, result2.length); number++) {
    let value = Number.parseFloat(result[number] ?? `0`) - Number.parseFloat(result2[number] ?? `0`);
    if (value !== 0) return value;
  }
  return 0;
}

function YQe(arg1) {
  return !MQe.has(arg1.toLowerCase());
}

var XQe;
async function ZQe() {
  return (
    XQe ||
    ((XQe = Promise.all([
      O3(() => import(`./standalone.js`), [], import.meta.url),
      O3(() => import(`./html.js`), [], import.meta.url),
    ]).then(([value, value2]) => ({
      format: value.format,
      pluginHtml: `default` in value2 ? value2.default : value2,
    }))),
    XQe)
  );
}

async function QQe(arg1) {
  try {
    let { format, pluginHtml } = await ZQe();
    return await format(arg1, {
      parser: `html`,
      plugins: [pluginHtml],
      printWidth: 100,
    });
  } catch {
    return arg1;
  }
}

var $Qe = class {
  constructor(arg1) {
    this.node = arg1;
  }
};
var e$e = 2;
var t$e = class {
  constructor(arg1, arg2, arg3, arg4) {
    this.formatter = arg1;
    this.sceneManager = arg2;
    this.options = arg3;
    this.bodyBackgroundColor = arg4;
    this.rootNodes = [];
    this.stack = [];
    this.collectedImageUrls = new Set();
    this.collectedFillImageRequests = new Map();
    this.nonIsolatingNodes = new WeakSet();
    this.svgElements = [];
    this.formatterContext = arg1.createContext();
  }
  get fontFaceCss() {
    return this._fontFaceCss;
  }
  withExportRoot(arg1, arg2) {
    let exportRoot = this.exportRoot;
    this.exportRoot = arg1;
    try {
      arg2();
    } finally {
      this.exportRoot = exportRoot;
    }
  }
  withAbsolutePosition(arg1, arg2, arg3, arg4) {
    let positionOverride = this.positionOverride;
    this.positionOverride = {
      node: arg1,
      left: arg2,
      top: arg3,
    };
    try {
      arg4();
    } finally {
      this.positionOverride = positionOverride;
    }
  }
  getPositionOverride(arg1) {
    return this.positionOverride?.node === arg1
      ? {
          left: this.positionOverride.left,
          top: this.positionOverride.top,
        }
      : void 0;
  }
  isDetachedFromLayout(arg1) {
    return this.positionOverride?.node === arg1;
  }
  isExportRoot(arg1) {
    return arg1 === this.exportRoot;
  }
  canExportNode(arg1) {
    return arg1.properties.resolved.enabled;
  }
  resolveImageUrl(arg1) {
    this.collectedImageUrls.add(arg1);
    return arg1;
  }
  getCollectedImageUrls() {
    return this.collectedImageUrls;
  }
  getCollectedFillImageRequests() {
    return this.collectedFillImageRequests;
  }
  getFontExportContext() {
    return this.formatterContext;
  }
  registerFontUsage(arg1) {
    let fontExportContext = this.getFontExportContext();
    fontExportContext && PQe(fontExportContext, arg1);
  }
  renderFillsImage(arg1, arg2, arg3) {
    let result = i$e(arg3, e$e),
      result2 = this.collectedFillImageRequests.get(result);
    if (result2) return result2.url;
    let options = {
      value: ``,
    };
    this.collectedFillImageRequests.set(result, {
      key: result,
      width: arg1,
      height: arg2,
      rasterScale: e$e,
      node: arg3,
      url: options,
    });
    return options;
  }
  svgElementFor(arg1, arg2, arg3) {
    let value = new a6t(this.sceneManager, {
      idPrefix: `svg${this.svgElements.length + 1}-`,
      backgroundColor: [0, 0, 0, 0],
    });
    value.writeNodeContent(arg1);
    for (let value2 of value.imageUrls) this.resolveImageUrl(value2);
    let result = arg1.localBounds();
    result.width < 1 && (arg2.width = zb(1));
    result.height < 1 && (arg2.height = zb(1));
    arg2.overflow = `visible`;
    let options = {
      viewBox: `0 0 ${Rb(Math.max(1, result.width))} ${Rb(Math.max(1, result.height))}`,
      preserveAspectRatio: `none`,
      ...arg3,
      xmlns: `http://www.w3.org/2000/svg`,
    };
    if (arg2.backdropFilter == null) {
      this.emitSvgElement(arg1, arg2, options, value);
      return;
    }
    let fillPath = this.sceneManager.skiaRenderer.silhouetteRenderer.describe(arg1).fillPath;
    if (fillPath != null) {
      let result2 = l6t(fillPath, result.width, result.height),
        text = `url("data:image/svg+xml,${encodeURIComponent(result2)}")`;
      arg2.maskImage = text;
      arg2.maskSize = `100% 100%`;
      arg2.WebkitMaskImage = text;
      arg2.WebkitMaskSize = `100% 100%`;
    }
    this.emitMaskedWithShadow(arg2, () => {
      this.emitSvgElement(arg1, arg2, options, value);
    });
  }
  emitSvgElement(arg1, arg2, arg3, arg4) {
    let result = this.elementFor(arg1, `svg`, {
      attributes: arg3,
      style: arg2,
    });
    this.svgElements.push({
      node: result.node,
      exporter: arg4,
    });
  }
  async resolveSvgRasters() {
    for (let value of this.svgElements) await value.exporter.resolveRasters();
  }
  dispose() {
    for (let value of this.svgElements) value.exporter.dispose();
  }
  setResolvedAssets(arg1) {
    this._fontFaceCss = arg1.fontFaceCss;
    this.rewriteAssetUrls(arg1);
    let value = arg1.imageUrls ?? new Map();
    for (let value2 of this.svgElements) {
      value2.exporter.setImageUrls(value);
      let value3 = new r5();
      value2.exporter.writeContentTo(value3);
      value2.node.innerHtml = value3.toString();
    }
  }
  exportChildren(arg1) {
    this.exportChildrenWithOffset(arg1, 0, 0);
  }
  needsTransformWrapper(arg1) {
    let resolved = arg1.properties.resolved;
    if (!qBe(resolved.rotation) && !resolved.flipX && !resolved.flipY) return false;
    let result = arg1.localBounds();
    return result.width > 0 && result.height > 0;
  }
  exportChildrenWithOffset(arg1, arg2, arg3) {
    for (let value of arg1.children)
      this.canExportNode(value) && this.exportChildWithOffset(value, arg2, arg3);
  }
  exportChildWithOffset(arg1, arg2, arg3) {
    arg1.isInLayout()
      ? this.needsTransformWrapper(arg1)
        ? this.exportTransformWrapper(
            arg1,
            {
              flexItem: true,
            },
            () => arg1.exportCode(this),
          )
        : arg1.exportCode(this)
      : arg2 === 0 && arg3 === 0
        ? arg1.exportCode(this)
        : this.withAbsolutePosition(
            arg1,
            arg1.properties.resolved.x - arg2,
            arg1.properties.resolved.y - arg3,
            () => arg1.exportCode(this),
          );
  }
  exportTransformWrapper(arg1, arg2, arg3) {
    let parentSpaceBounds = arg1.getParentSpaceBounds(),
      result = arg1.getLocalMatrix().apply({
        x: 0,
        y: 0,
      }),
      minX = parentSpaceBounds.minX,
      minY = parentSpaceBounds.minY,
      x = result.x,
      y = result.y;
    if (arg2.exportRoot) {
      let x10 = arg1.properties.resolved.x,
        y10 = arg1.properties.resolved.y;
      minX -= x10;
      minY -= y10;
      x -= x10;
      y -= y10;
    }
    let value = minX - x,
      value2 = minY - y,
      options = {
        boxSizing: `border-box`,
        position: `relative`,
        width: zb(parentSpaceBounds.width),
        height: zb(parentSpaceBounds.height),
      };
    arg2.flexItem && (options.flexShrink = 0);
    this.element(`div`, {
      style: options,
      children: () => {
        this.withAbsolutePosition(arg1, -value, -value2, arg3);
      },
    });
  }
  elementFor(arg1, arg2, value = {}) {
    let options = {};
    if (
      (this.options.includeLayerIds && (options[`data-pencil-id`] = arg1.id),
      this.options.includeLayerNames)
    ) {
      let name = arg1.properties.resolved.name;
      name && (options[`data-pencil-name`] = name);
    }
    return this.element(arg2, {
      ...value,
      attributes: u$e(Object.keys(options).length > 0 ? options : void 0, value.attributes),
    });
  }
  emitMaskedWithShadow(arg1, arg2) {
    if (arg1.filter) {
      let options = {};
      for (let value of [`position`, `left`, `top`, `filter`])
        arg1[value] != null && ((options[value] = arg1[value]), delete arg1[value]);
      this.element(`div`, {
        style: options,
        children: arg2,
      });
    } else arg2();
  }
  element(arg1, value = {}) {
    let options = {
        tag: arg1,
        attributes: value.attributes,
        style: value.style,
        text: value.text,
      },
      result = this.stack.at(-1);
    result ? ((result.children ??= []), result.children.push(options)) : this.rootNodes.push(options);
    let value2 = new $Qe(options);
    if (value.children) {
      this.stack.push(options);
      try {
        value.children(this);
      } finally {
        this.stack.pop();
      }
    }
    return value2;
  }
  preventNodeIsolation(arg1) {
    this.nonIsolatingNodes.add(arg1.node);
  }
  markRelativeStackingIfNeeded(arg1) {
    let value = arg1.node.children ?? [];
    value.some((item) => item.style?.position === `absolute`) &&
      ((arg1.node.style ??= {}),
      (arg1.node.style.position ??= `relative`),
      value.forEach((item, index) => {
        item.style ??= {};
        item.style.position ??= `relative`;
        this.nonIsolatingNodes.has(item) || (item.style.zIndex = index);
      }));
  }
  async finalize() {
    let result = this.rootNodes.map((item) => this.emitNode(item, 0)).join(`
`);
    return QQe(this.formatter.finalize?.(result, this.formatterContext, this) ?? result);
  }
  rewriteAssetUrls(arg1) {
    let value = new Map(),
      value2 = new Map();
    for (let value3 of this.collectedImageUrls) {
      let value4 = arg1.imageUrls?.get(value3) ?? value3;
      value.set(value3, value4);
      value2.set(Vb(value3), Vb(value4));
    }
    if (value.size !== 0) for (let value3 of this.rootNodes) n$e(value3, value, value2);
  }
  emitNode(arg1, arg2) {
    let result = `  `.repeat(arg2),
      result2 = this.formatter.formatElement(arg1, this.formatterContext),
      result3 = c$e(result2.attributes),
      value = result3 ? `<${result2.tag} ${result3}` : `<${result2.tag}`,
      value2 = arg1.children ?? [],
      text = arg1.text;
    if (arg1.innerHtml != null) return `${result}${value}>${arg1.innerHtml}</${result2.tag}>`;
    if (value2.length === 0 && text)
      return text.includes(`
`)
        ? [`${result}${value}>`, ...o$e(text, arg2 + 1), `${result}</${result2.tag}>`].join(`
`)
        : `${result}${value}>${AQe(text)}</${result2.tag}>`;
    if (value2.length === 0 && !text)
      return a$e.has(result2.tag) ? `${result}${value}>` : `${result}${value}></${result2.tag}>`;
    let items = [`${result}${value}>`];
    text &&
      (text.includes(`
`)
        ? items.push(...o$e(text, arg2 + 1))
        : items.push(`${`  `.repeat(arg2 + 1)}${AQe(text)}`));
    for (let value3 of value2) items.push(this.emitNode(value3, arg2 + 1));
    items.push(`${result}</${result2.tag}>`);
    return items.join(`
`);
  }
};
function n$e(arg1, arg2, arg3) {
  if (arg1.style)
    for (let [value, value2] of Object.entries(arg1.style))
      typeof value2 == `string` && (arg1.style[value] = r$e(value2, arg3));
  if (arg1.attributes)
    for (let [value, value2] of Object.entries(arg1.attributes))
      typeof value2 == `string` && (arg1.attributes[value] = r$e(value2, arg2));
  for (let value of arg1.children ?? []) n$e(value, arg2, arg3);
}

function r$e(arg1, arg2) {
  let value = arg1;
  for (let [value2, value3] of arg2) value = value.replaceAll(value2, value3);
  return value;
}

function i$e(arg1, arg2) {
  return JSON.stringify({
    nodePath: arg1.getPath(),
    rasterScale: arg2,
  });
}

var a$e = new Set([
  `area`,
  `base`,
  `br`,
  `col`,
  `embed`,
  `hr`,
  `img`,
  `input`,
  `link`,
  `meta`,
  `param`,
  `source`,
  `track`,
  `wbr`,
]);
function o$e(arg1, arg2) {
  let result = `  `.repeat(arg2),
    result2 = arg1.split(`
`),
    items = [];
  for (let number = 0; number < result2.length; number++)
    (number > 0 && items.push(`${result}<br />`),
      result2[number].length > 0 && items.push(`${result}${s$e(result2[number])}`));
  return items;
}

function s$e(arg1) {
  return AQe(arg1).replace(/ {2,}/g, (arg12) => `&nbsp;`.repeat(arg12.length));
}

function c$e(arg1) {
  return Object.entries(arg1)
    .filter((item) => item[1] != null)
    .map(([value, value2]) => l$e(value, value2))
    .filter((item) => item.length > 0)
    .join(` `);
}

function l$e(arg1, arg2) {
  return arg2 === false ? `` : arg2 === true ? arg1 : `${arg1}="${kQe(String(arg2))}"`;
}

function u$e(arg1, arg2) {
  return arg1
    ? {
        ...arg1,
        ...arg2,
      }
    : arg2;
}

function d$e(arg1) {
  let options = {
      ...arg1,
    },
    options2 = {},
    backgroundImage = options.backgroundImage;
  if ((backgroundImage == null ? void 0 : String(backgroundImage))?.includes(`data:image`)) {
    i5(options, options2, `backgroundImage`, backgroundImage);
    for (let value of [`backgroundSize`, `backgroundRepeat`, `backgroundPosition`]) {
      let value2 = options[value];
      value2 != null && i5(options, options2, value, value2);
    }
  }
  let borderImage = options.borderImage;
  if (
    (borderImage != null &&
      String(borderImage).includes(`data:image`) &&
      i5(options, options2, `borderImage`, borderImage),
    options.backgroundClip === `text` || options.WebkitBackgroundClip === `text`)
  )
    for (let value of [
      `backgroundColor`,
      `backgroundImage`,
      `backgroundClip`,
      `WebkitBackgroundClip`,
      `WebkitTextFillColor`,
      `color`,
      `backgroundSize`,
      `backgroundRepeat`,
      `backgroundPosition`,
    ]) {
      let value2 = options[value];
      value2 != null && i5(options, options2, value, value2);
    }
  if (options.mixBlendMode != null)
    for (let value of [
      `mixBlendMode`,
      `backgroundImage`,
      `backgroundSize`,
      `backgroundRepeat`,
      `backgroundPosition`,
    ]) {
      let value2 = options[value];
      value2 != null && i5(options, options2, value, value2);
    }
  if (options.backgroundBlendMode != null)
    for (let value of [
      `backgroundBlendMode`,
      `backgroundColor`,
      `backgroundImage`,
      `backgroundSize`,
      `backgroundRepeat`,
      `backgroundPosition`,
    ]) {
      let value2 = options[value];
      value2 != null && i5(options, options2, value, value2);
    }
  return {
    classStyle: options,
    inlineStyle: options2,
  };
}

function i5(arg1, arg2, arg3, arg4) {
  arg2[arg3] = arg4;
  delete arg1[arg3];
}

function f$e(arg1) {
  let result = Object.entries(arg1)
    .filter((item) => item[1] != null)
    .map(([value, value2]) => `${p$e(value)}: ${value2}`)
    .sort();
  if (result.length !== 0) return result.join(`; `);
}

function p$e(arg1) {
  return arg1.replace(/[A-Z]/g, (arg12) => `-${arg12.toLowerCase()}`);
}

function m$e(arg1, arg2) {
  return typeof arg1 == `string` && arg1.length > 0 ? `${arg1}; ${arg2}` : arg2;
}

var h$e = `<style>
body {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
}
</style>`;
function g$e(arg1, arg2, arg3, arg4) {
  return [
    `<!doctype html>`,
    `<html lang="en">`,
    `  <head>`,
    `    <meta charset="UTF-8">`,
    `    <meta name="viewport" content="width=device-width, initial-scale=1.0">`,
    ...b$e(
      [arg2, arg3 ? h$e : ``].filter(Boolean).join(`

`),
      4,
    ),
    `  </head>`,
    arg4 ? `  <body style="background-color: ${arg4}">` : `  <body>`,
    ...b$e(arg1, 4),
    `  </body>`,
    `</html>`,
  ].join(`
`);
}

function _$e(arg1) {
  let result = v$e(arg1);
  for (; result; ) {
    if (result.type === `frame`) {
      let value = result.properties.resolved.fills?.find((arg12) => arg12.enabled);
      if (
        value?.type === T6.Color &&
        (value.blendMode === void 0 || value.blendMode === `normal`) &&
        u6(value.color)[3] >= 1
      )
        return value.color;
    }
    result = result.parent;
  }
}

function v$e(arg1) {
  let value = arg1[0];
  for (; value; ) {
    let value2 = value;
    if (arg1.every((item) => y$e(item, value2))) return value;
    value = value.parent ?? void 0;
  }
}

function y$e(arg1, arg2) {
  for (let value = arg1; value; value = value.parent) if (value === arg2) return true;
  return false;
}

function b$e(arg1, arg2) {
  if (!arg1) return [];
  let result = ` `.repeat(arg2);
  return arg1
    .split(
      `
`,
    )
    .map((item) => `${result}${item}`);
}

var x$e = `*, ::before, ::after {
  box-sizing: border-box;
}

body {
  margin: 0;
}`;
var S$e = {
  id: `html-css`,
  label: `HTML + CSS`,
  syntax: `html`,
  createContext() {
    return {
      ...NQe(),
    };
  },
  formatElement(arg1, arg2) {
    let options = {
        ...arg1.attributes,
      },
      result = f$e(arg1.style ?? {});
    result && (options.style = m$e(options.style, result));
    return {
      tag: arg1.tag,
      attributes: options,
    };
  },
  finalize(arg1, arg2, arg3) {
    let result = IQe(arg2, arg3.fontFaceCss),
      value = arg3.options.includeHtmlScaffold ? [x$e] : [],
      value2 =
        value.length === 0
          ? ``
          : `<style>\n${value.join(`

`)}\n</style>`;
    return arg3.options.includeHtmlScaffold
      ? g$e(
          arg1,
          [result, value2].filter(Boolean).join(`

`),
          arg3.options.centerHtmlBodyContents,
          arg3.bodyBackgroundColor,
        )
      : value2
        ? `${value2}\n\n${arg1}`
        : arg1;
  },
};
var C$e = {
  alignItems: (arg1) =>
    c5(arg1, {
      center: `items-center`,
      "flex-end": `items-end`,
      "flex-start": `items-start`,
    }),
  backgroundColor: (arg1) => j$e(`bg`, arg1),
  backgroundImage: (arg1) => {
    let result = String(arg1);
    return result.startsWith(`url(`) ? o5(`bg`, result) : s5(`background-image`, result);
  },
  backgroundPosition: (arg1) => (arg1 === `center` ? `bg-center` : s5(`background-position`, arg1)),
  backgroundRepeat: (arg1) =>
    c5(arg1, {
      "no-repeat": `bg-no-repeat`,
      repeat: `bg-repeat`,
    }) ?? s5(`background-repeat`, arg1),
  backgroundSize: (arg1) =>
    c5(arg1, {
      contain: `bg-contain`,
      cover: `bg-cover`,
      "100% 100%": `bg-[length:100%_100%]`,
    }) ?? s5(`background-size`, arg1),
  backgroundBlendMode: (arg1) => s5(`background-blend-mode`, arg1),
  borderRadius: (arg1) => o5(`rounded`, arg1),
  boxSizing: (arg1) => (arg1 === `border-box` ? `box-border` : s5(`box-sizing`, arg1)),
  color: (arg1) => j$e(`text`, arg1),
  display: (arg1) => (arg1 === `flex` ? `flex` : void 0),
  flex: (arg1) => s5(`flex`, arg1),
  flexShrink: (arg1) => (arg1 === 0 ? `shrink-0` : s5(`flex-shrink`, arg1)),
  flexDirection: (arg1) =>
    c5(arg1, {
      column: `flex-col`,
      row: `flex-row`,
    }),
  fontFamily: (arg1) => (arg1 === `system-ui, sans-serif` ? `font-sans` : o5(`font`, N$e(arg1))),
  fontSize: () => void 0,
  fontStyle: (arg1) => (arg1 === `italic` ? `italic` : void 0),
  fontWeight: (arg1) =>
    c5(arg1, {
      100: `font-thin`,
      200: `font-extralight`,
      300: `font-light`,
      400: `font-normal`,
      500: `font-medium`,
      600: `font-semibold`,
      700: `font-bold`,
      800: `font-extrabold`,
      900: `font-black`,
      bold: `font-bold`,
      normal: `font-normal`,
    }) ?? o5(`font`, arg1),
  gap: (arg1) => a5(`gap`, arg1),
  height: (arg1) => k$e(`h`, arg1),
  justifyContent: (arg1) =>
    c5(arg1, {
      center: `justify-center`,
      "flex-end": `justify-end`,
      "flex-start": `justify-start`,
      "space-around": `justify-around`,
      "space-between": `justify-between`,
    }),
  left: (arg1) => a5(`left`, arg1),
  letterSpacing: (arg1) => (arg1 === `0px` ? void 0 : o5(`tracking`, arg1)),
  lineHeight: () => void 0,
  opacity: (arg1) => o5(`opacity`, arg1),
  overflow: (arg1) =>
    c5(arg1, {
      hidden: `overflow-hidden`,
      visible: `overflow-visible`,
    }) ?? s5(`overflow`, arg1),
  padding: (arg1) => a5(`p`, arg1),
  position: (arg1) => String(arg1),
  textAlign: (arg1) =>
    c5(arg1, {
      center: `text-center`,
      justify: `text-justify`,
      left: `text-left`,
      right: `text-right`,
    }),
  top: (arg1) => a5(`top`, arg1),
  transform: (arg1) => s5(`transform`, arg1),
  transformOrigin: (arg1) => s5(`transform-origin`, arg1),
  whiteSpace: (arg1) =>
    c5(arg1, {
      "pre-line": `whitespace-pre-line`,
      "pre-wrap": `whitespace-pre-wrap`,
    }) ?? s5(`white-space`, arg1),
  width: (arg1) => k$e(`w`, arg1),
};
var w$e = `<script>
tailwind = { config: { corePlugins: { preflight: false } } };
<\/script>
<script src="https://cdn.tailwindcss.com"><\/script>`;
var T$e = `<style>
*, ::before, ::after {
  box-sizing: border-box;
}

body {
  margin: 0;
}
</style>`;
var E$e = {
  id: `html-tailwind`,
  label: `HTML + Tailwind`,
  syntax: `html`,
  createContext() {
    return NQe();
  },
  formatElement(arg1, arg2) {
    let options = {
        ...arg1.attributes,
      },
      { classStyle, inlineStyle } = d$e(arg1.style ?? {}),
      result = D$e(classStyle),
      result2 = f$e(inlineStyle);
    result && (options.class = result);
    result2 && (options.style = m$e(options.style, result2));
    return {
      tag: arg1.tag,
      attributes: options,
    };
  },
  finalize(arg1, arg2, arg3) {
    if (!arg3.options.includeHtmlScaffold) return arg1;
    let result = IQe(arg2, arg3.fontFaceCss);
    return g$e(
      arg1,
      [arg1.includes(`class=`) ? w$e : ``, result, T$e].filter(Boolean).join(`
`),
      arg3.options.centerHtmlBodyContents,
      arg3.bodyBackgroundColor,
    );
  },
};
function D$e(arg1) {
  let items = [],
    result = O$e(arg1.fontSize, arg1.lineHeight);
  result && items.push(result);
  for (let [value, value2] of Object.entries(arg1)) {
    if (value2 == null || value === `lineHeight`) continue;
    let value3 = C$e[value],
      value4 = value3?.(value2);
    value4 ? items.push(value4) : value3 || items.push(s5(M$e(value), value2));
  }
  return items.filter(Boolean).join(` `);
}

function O$e(arg1, arg2) {
  if (!arg1) return;
  let result = o5(`text`, arg1);
  return arg2
    ? arg2 === `normal`
      ? `${result}/[normal]`
      : typeof arg2 == `number`
        ? `${result}/[${arg2}]`
        : `${result}/${A$e(arg2)}`
    : result;
}

function k$e(arg1, arg2) {
  return arg2 === `fit-content` ? `${arg1}-fit` : arg2 === `100%` ? `${arg1}-full` : a5(arg1, arg2);
}

function a5(arg1, arg2) {
  return `${arg1}-${A$e(arg2)}`;
}

function A$e(arg1) {
  if (typeof arg1 == `number`) return arg1 === 0 ? `0` : `[${arg1}px]`;
  let result = String(arg1),
    result2 = result.match(/^(-?\d+(?:\.\d+)?)px$/);
  return result2 && Number(result2[1]) === 0 ? `0` : `[${P$e(result)}]`;
}

function j$e(arg1, arg2) {
  if (typeof arg2 == `string`)
    return arg2 === `black` ? `${arg1}-black` : arg2 === `white` ? `${arg1}-white` : o5(arg1, arg2);
}

function o5(arg1, arg2) {
  return `${arg1}-[${P$e(arg2)}]`;
}

function s5(arg1, arg2) {
  return `[${arg1}:${P$e(arg2)}]`;
}

function c5(arg1, arg2) {
  return arg2[String(arg1)];
}

function M$e(arg1) {
  return arg1.replace(/[A-Z]/g, (arg12) => `-${arg12.toLowerCase()}`);
}

function N$e(arg1) {
  return String(arg1)
    .split(`,`)
    .map((item) => item.trim().replace(/^["']|["']$/g, ``))
    .filter((item) => item.length > 0)
    .map((item) => (/\s/.test(item) ? `'${item.replace(/\s+/g, `_`)}'` : item))
    .join(`,`);
}

function P$e(arg1) {
  return String(arg1)
    .replace(/\\/g, `\\\\`)
    .replace(/\s+/g, `_`)
    .replace(/\[/g, `\\[`)
    .replace(/\]/g, `\\]`);
}

var l5 = [E$e, S$e];
function F$e(arg1) {
  return {
    includeHtmlScaffold: arg1.codeExportIncludeHtmlScaffold,
    centerHtmlBodyContents: arg1.codeExportCenterHtmlBodyContents,
    includeLayerNames: arg1.codeExportIncludeLayerNames,
    includeLayerIds: arg1.codeExportIncludeLayerIds,
    assetExportMode: arg1.codeExportAssetMode,
  };
}

async function u5(arg1, arg2, value = `html-tailwind`, arg4) {
  let result = z$e(value),
    assetManager = arg1.assetManager,
    result2 = assetManager.createConsumer(s4.RasterExport),
    value2;
  try {
    value2 = await Lw(
      arg1,
      result2,
      () => (
        value2?.dispose(),
        (value2 = new t$e(result, arg1, arg4, _$e(arg2))),
        R$e(value2, L$e(arg2)),
        value2
      ),
    );
  } catch (error) {
    throw (value2?.dispose(), error);
  } finally {
    assetManager.disposeConsumer(result2);
  }
  let fontExportContext = value2.getFontExportContext(),
    items = [],
    [value3, value4] = await Promise.all([
      aGe(value2.getCollectedImageUrls(), arg1, arg4, items),
      fontExportContext ? FQe(fontExportContext, arg1, arg4, items) : void 0,
      I$e(value2.getCollectedFillImageRequests(), arg1, arg4, items),
      value2.resolveSvgRasters(),
    ]);
  value2.setResolvedAssets({
    imageUrls: value3,
    fontFaceCss: value4,
  });
  return {
    code: await value2.finalize(),
    warnings: items,
  };
}

async function I$e(arg1, arg2, arg3, arg4) {
  if (arg1.size !== 0)
    for (let value of arg1.values()) {
      let value2 = await V3t(arg2, value.node, value.width, value.height, value.rasterScale);
      if (value2) {
        let result = iGe(value2, {
          sceneManager: arg2,
          options: arg3,
          warnings: arg4,
        });
        value.url.value = result;
      }
    }
}

function L$e(arg1) {
  if (arg1.length === 0) return arg1;
  let value = new Set(arg1),
    value2 = new Set();
  for (let value5 of arg1) {
    if (value5.type !== `frame`) continue;
    let parent = value5.parent;
    if (!parent) continue;
    let visualWorldBounds = value5.getVisualWorldBounds();
    for (let value6 of parent.children)
      value.has(value6) ||
        value2.has(value6) ||
        (value6.properties.resolved.enabled &&
          visualWorldBounds.intersects(value6.getVisualWorldBounds()) &&
          value2.add(value6));
  }
  if (value2.size === 0) return arg1;
  let value3 = new Set();
  for (let value5 of [...arg1, ...value2]) value5.parent && value3.add(value5.parent);
  let items = [],
    value4 = new Set();
  for (let value5 of value3)
    for (let value6 of value5.children)
      (value.has(value6) || value2.has(value6)) &&
        !value4.has(value6) &&
        (items.push(value6), value4.add(value6));
  for (let value5 of arg1) value4.has(value5) || items.push(value5);
  return items;
}

function R$e(arg1, arg2) {
  if (arg2.length === 1) {
    let value = arg2[0];
    arg1.withExportRoot(value, () => {
      arg1.needsTransformWrapper(value)
        ? arg1.exportTransformWrapper(
            value,
            {
              exportRoot: true,
            },
            () => value.exportCode(arg1),
          )
        : value.exportCode(arg1);
    });
  } else B$e(arg1, arg2);
}

function z$e(arg1) {
  return l5.find((item) => item.id === arg1) ?? E$e;
}

function B$e(arg1, arg2) {
  let result = arg2.filter((item) => arg1.canExportNode(item));
  if (result.length === 0) return;
  let value = new Map(result.map((item) => [item, item.getParentSpaceBounds()])),
    value2 = 1 / 0,
    value3 = 1 / 0,
    value4 = -1 / 0,
    value5 = -1 / 0;
  for (let value6 of value.values())
    ((value2 = Math.min(value2, value6.minX)),
      (value3 = Math.min(value3, value6.minY)),
      (value4 = Math.max(value4, value6.maxX)),
      (value5 = Math.max(value5, value6.maxY)));
  arg1.element(`div`, {
    style: {
      position: `relative`,
      width: zb(value4 - value2),
      height: zb(value5 - value3),
    },
    children: () => {
      for (let value6 of result)
        arg1.withAbsolutePosition(
          value6,
          value6.properties.resolved.x - value2,
          value6.properties.resolved.y - value3,
          () => value6.exportCode(arg1),
        );
    },
  });
}

var V$e = class extends Error {
  constructor(arg1, arg2, arg3) {
    super(arg1);
    this.status = arg2;
    this.body = arg3;
    this.name = `APIRequestError`;
  }
};
var d5 = (function (arg1) {
  arg1[(arg1.None = 0)] = `None`;
  arg1[(arg1.Navigation = 1)] = `Navigation`;
  arg1[(arg1.Editing = 2)] = `Editing`;
  arg1[(arg1.Shortcuts = 4)] = `Shortcuts`;
  return arg1;
})({});
var H$e = [`agent`, `agent-and-model`, `model`];
var U$e = [`google`, `baidu`];
var f5 = (function (arg1) {
  arg1[(arg1.Fit = 0)] = `Fit`;
  arg1[(arg1.ActualSize = 1)] = `ActualSize`;
  return arg1;
})({});
var p5 = (function (arg1) {
  arg1[(arg1.ActualSize = 0)] = `ActualSize`;
  arg1[(arg1.Fill = 1)] = `Fill`;
  return arg1;
})({});
var m5 = 8;
function W$e(arg1, arg2, arg3) {
  let options = {
      x: arg1.x + m5,
      y: arg1.y + m5,
      width: arg1.width - 16,
      height: arg1.height - 16,
    },
    value = (options.width - m5 * (arg2.length - 1)) / arg2.length;
  return arg2.map((item, index) =>
    G$e(
      {
        x: options.x + index * (value + m5),
        y: options.y,
        width: value,
        height: options.height,
      },
      item,
      arg3,
    ),
  );
}

function G$e(arg1, arg2, arg3) {
  let options = {
      width: arg1.width,
      height: arg1.height,
    },
    result = Cn(arg2.properties.resolved.deviceId ?? `responsive`),
    value,
    value2,
    value3;
  if (z(result)) {
    let result2 = Math.min(1, options.width / result.width, options.height / result.height);
    value = result.width * result2;
    value2 = result.height * result2;
    value3 = {
      width: result.width,
      height: result.height,
    };
  } else {
    switch (arg3) {
      case p5.ActualSize:
        ((value = Math.min(options.width, arg2.viewport.width)),
          (value2 = Math.min(options.height, arg2.viewport.height)));
        break;
      case p5.Fill:
        ((value = options.width), (value2 = options.height));
        break;
      default:
        throw Error(`Unhandled browser presentation size ${arg3}`);
    }
    value3 = {
      width: value,
      height: value2,
    };
  }
  return {
    rect: {
      x: arg1.x + (arg1.width - value) / 2,
      y: arg1.y + (arg1.height - value2) / 2,
      width: value,
      height: value2,
    },
    viewport: value3,
  };
}

var K$e = class {
  constructor(arg1, arg2, arg3) {
    this.startLocalPoint = null;
    this.node = null;
    this.originalRadius = null;
    this.originalUndoSnapshot = null;
    this.sceneManager = arg1;
    this.handle = arg3;
    this.startPoint = arg1.camera.toWorld(arg2.x, arg2.y);
  }
  onEnter() {
    if (
      ((this.sceneManager.didDrag = false), this.sceneManager.selectionManager.selectedNodes.size !== 1)
    )
      return;
    let value = this.sceneManager.selectionManager.selectedNodes.values().next().value;
    if (value.type !== `rectangle`) return;
    let result = this.sceneManager.scenegraph.beginUpdate();
    result &&
      ((this.originalUndoSnapshot = result),
      (this.node = value),
      (this.startLocalPoint = value.worldToLocal(this.startPoint.x, this.startPoint.y)),
      this.originalUndoSnapshot.snapshotProperties(value, [`cornerRadius`]),
      (this.originalRadius = structuredClone(value.properties.resolved.cornerRadius ?? [0, 0, 0, 0])));
  }
  onExit() {
    this.originalUndoSnapshot &&=
      (this.sceneManager.scenegraph.commitBlock(this.originalUndoSnapshot, {
        undo: true,
      }),
      null);
    this.node = null;
    this.originalRadius = null;
  }
  onPointerDown() {}
  onPointerMove(arg1) {
    let sceneManager = this.sceneManager;
    if (
      (sceneManager.setCursor(`default`),
      !this.node ||
        this.startLocalPoint == null ||
        this.originalRadius == null ||
        !this.handle ||
        !this.sceneManager.input)
    )
      return;
    let worldMouse = this.sceneManager.input.worldMouse;
    sceneManager.didDrag = true;
    sceneManager.selectionManager.setHoveredNode(null);
    let node = this.node,
      result = node.worldToLocal(worldMouse.x, worldMouse.y),
      value = result.x - this.startLocalPoint.x,
      value2 = result.y - this.startLocalPoint.y,
      number = 0;
    switch (this.handle) {
      case `cr_tl`:
        number = (value + value2) / 2;
        break;
      case `cr_tr`:
        number = (-value + value2) / 2;
        break;
      case `cr_bl`:
        number = (value - value2) / 2;
        break;
      case `cr_br`:
        number = (-value - value2) / 2;
    }
    let value3 = Ant[this.handle];
    if (value3 == null) return;
    let value4 =
        (this.originalRadius[0] === this.originalRadius[1] &&
          this.originalRadius[1] === this.originalRadius[2] &&
          this.originalRadius[2] === this.originalRadius[3]) !== arg1.altKey,
      result2 = Math.round(Math.max(0, this.originalRadius[value3] + number)),
      items = [
        this.originalRadius[0],
        this.originalRadius[1],
        this.originalRadius[2],
        this.originalRadius[3],
      ];
    value4
      ? ((items[0] = result2), (items[1] = result2), (items[2] = result2), (items[3] = result2))
      : (items[value3] = result2);
    let result3 = this.sceneManager.scenegraph.beginUpdate();
    result3 &&
      (result3.update(node, {
        cornerRadius: items,
      }),
      this.sceneManager.scenegraph.commitBlock(result3, {
        undo: false,
      }));
  }
  onPointerUp() {
    let sceneManager = this.sceneManager;
    sceneManager.stateManager.transitionTo(new FS(sceneManager));
  }
  onKeyUp() {}
  onToolChange() {}
  render() {}
};
function h5(arg1, arg2, arg3, arg4) {
  if (arg3 || arg4) {
    if (arg2 instanceof TextNode) {
      if (
        arg2.properties.resolved.textGrowth == null ||
        arg2.properties.resolved.textGrowth === `auto`
      ) {
        let value = arg4 ? `fixed-width-height` : `fixed-width`;
        arg1.update(arg2, {
          textGrowth: value,
        });
      } else
        arg2.properties.resolved.textGrowth === `fixed-width` &&
          arg4 &&
          arg1.update(arg2, {
            textGrowth: `fixed-width-height`,
          });
    }
    let options = {
      horizontalSizing: arg2.properties.horizontalSizing,
      verticalSizing: arg2.properties.verticalSizing,
    };
    arg3 && !arg2.hasFixedSize(R6.Horizontal) && (options.horizontalSizing = B6.Fixed);
    arg4 && !arg2.hasFixedSize(R6.Vertical) && (options.verticalSizing = B6.Fixed);
    arg1.update(arg2, options);
  }
}

var g5 = class {
  static calculateRectFromPoints(arg1, arg2, value = false, value2 = false) {
    let x = arg1.x,
      y = arg1.y,
      x10 = arg2.x,
      y10 = arg2.y,
      value3 = x10 - x,
      value4 = y10 - y;
    if (value) {
      let value5 = Math.sign(value3) || 1,
        value6 = Math.sign(value4) || 1,
        result5 = Math.max(Math.abs(value3), Math.abs(value4));
      value3 = result5 * value5;
      value4 = result5 * value6;
      x10 = x + value3;
      y10 = y + value4;
    }
    value2 &&
      ((x = arg1.x - value3), (y = arg1.y - value4), (x10 = arg1.x + value3), (y10 = arg1.y + value4));
    let result = Math.abs(x - x10),
      result2 = Math.abs(y - y10),
      result3 = Math.min(x, x10),
      result4 = Math.min(y, y10);
    return Q4.MakeXYWH(result3, result4, result, result2);
  }
  static calculateCombinedBoundsNew(arg1) {
    if (!arg1 || arg1.size === 0) return null;
    let value = 1 / 0,
      value2 = 1 / 0,
      value3 = -1 / 0,
      value4 = -1 / 0;
    for (let value5 of arg1) {
      if (value5.destroyed) continue;
      let worldBounds = value5.getWorldBounds();
      value = Math.min(value, worldBounds.minX);
      value2 = Math.min(value2, worldBounds.minY);
      value3 = Math.max(value3, worldBounds.maxX);
      value4 = Math.max(value4, worldBounds.maxY);
    }
    return !Number.isFinite(value) ||
      !Number.isFinite(value2) ||
      !Number.isFinite(value3) ||
      !Number.isFinite(value4)
      ? null
      : new Q4(value, value2, value3, value4);
  }
  static calculateCombinedBoundsFromArray(arg1) {
    if (arg1.length === 0) return null;
    let value = 1 / 0,
      value2 = 1 / 0,
      value3 = -1 / 0,
      value4 = -1 / 0;
    for (let value5 of arg1) {
      if (value5.destroyed) continue;
      let worldBounds = value5.getWorldBounds();
      value = Math.min(value, worldBounds.minX);
      value2 = Math.min(value2, worldBounds.minY);
      value3 = Math.max(value3, worldBounds.maxX);
      value4 = Math.max(value4, worldBounds.maxY);
    }
    return !Number.isFinite(value) ||
      !Number.isFinite(value2) ||
      !Number.isFinite(value3) ||
      !Number.isFinite(value4)
      ? null
      : new Q4(value, value2, value3, value4);
  }
  static svgToBase64(arg1) {
    return `data:image/svg+xml;base64,${btoa(unescape(encodeURIComponent(arg1)))}`;
  }
  static getTopLevelNodes(arg1, arg2) {
    let value = new Set(arg1),
      items = [],
      handleAction = (arg12) => {
        value.has(arg12)
          ? (items.push(arg12), value.delete(arg12))
          : arg12.children.forEach(handleAction);
      };
    handleAction(arg2);
    return items;
  }
};
var q$e = 1e-9;
function _5(arg1, arg2) {
  let { dx: dx2, dy: dy2, point } = arg2,
    value = dx2 < 0 ? arg1.maxX : arg1.minX,
    value2 = dy2 < 0 ? arg1.maxY : arg1.minY,
    value3 = dx2 * arg1.width,
    value4 = dy2 * arg1.height;
  arg2.symmetric && ((value = arg1.centerX), (value2 = arg1.centerY), (value3 /= 2), (value4 /= 2));
  let result = f3(value3, 0, q$e),
    result2 = f3(value4, 0, q$e),
    number = 1,
    number2 = 1;
  if (
    (result || (number = (point.x - value) / value3),
    result2 || (number2 = (point.y - value2) / value4),
    arg2.proportional)
  ) {
    if (dx2 === 0) ((number = Math.abs(number2)), (value = arg1.centerX));
    else if (dy2 === 0) ((number2 = Math.abs(number)), (value2 = arg1.centerY));
    else if (!result && !result2) {
      let result3 = Math.max(Math.abs(number), Math.abs(number2));
      number = number < 0 ? -result3 : result3;
      number2 = number2 < 0 ? -result3 : result3;
    }
  }
  return {
    scaleX: number,
    scaleY: number2,
    pivotX: value,
    pivotY: value2,
  };
}

function J$e(arg1) {
  return new w6()
    .translate(-arg1.pivotX, -arg1.pivotY)
    .scale(arg1.scaleX, arg1.scaleY)
    .translate(arg1.pivotX, arg1.pivotY);
}

function Y$e(arg1, arg2) {
  return {
    x: (arg1.minX - arg2.pivotX) * arg2.scaleX + arg2.pivotX,
    y: (arg1.minY - arg2.pivotY) * arg2.scaleY + arg2.pivotY,
    width: arg1.width * arg2.scaleX,
    height: arg1.height * arg2.scaleY,
  };
}

var X$e = class {
  constructor(arg1, arg2, arg3, arg4) {
    this.resizeStartNodeStates = new Map();
    this.initialBounds = null;
    this.boundingBoxToWorld = new w6();
    this.worldToBoundingBox = new w6();
    this.scaling = false;
    this.sceneManager = arg1;
    this.handle = arg3;
    this.startPoint = arg1.camera.toWorld(arg2.x, arg2.y);
    this.cursor = arg4;
    this.updateBatch = arg1.scenegraph.createUpdateBatch();
  }
  captureNodeInitialState(arg1) {
    let result = arg1.localBounds(),
      result2 = arg1.getWorldMatrix().clone();
    return {
      node: arg1,
      localWidth: result.width,
      localHeight: result.height,
      worldTransform: result2,
      worldTransformInverse: result2.clone().invert(),
      flipX: arg1.properties.resolved.flipX ?? false,
      flipY: arg1.properties.resolved.flipY ?? false,
    };
  }
  collectInitialStatesRecursively(arg1) {
    if (
      (this.resizeStartNodeStates.set(arg1, this.captureNodeInitialState(arg1)), arg1.type === `group`)
    )
      for (let value of arg1.children) this.collectInitialStatesRecursively(value);
  }
  onEnter() {
    let sceneManager = this.sceneManager;
    sceneManager.didDrag = false;
    let value = null;
    if ((this.boundingBoxToWorld.identity(), sceneManager.selectionManager.selectedNodes.size === 1)) {
      let value2 = sceneManager.selectionManager.selectedNodes.values().next().value;
      value2 &&
        ((value = value2.localBounds().clone()),
        this.boundingBoxToWorld.copyFrom(value2.getWorldMatrix()));
    } else
      ((value = g5.calculateCombinedBoundsNew(sceneManager.selectionManager.selectedNodes)),
        value &&
          ((this.boundingBoxToWorld.tx = value.x),
          (this.boundingBoxToWorld.ty = value.y),
          value.move(0, 0)));
    if ((this.worldToBoundingBox.copyFrom(this.boundingBoxToWorld).invert(), value == null))
      sceneManager.stateManager.transitionTo(new FS(sceneManager));
    else {
      if (sceneManager.activeTool === `scale`)
        (sceneManager.stateManager.scaleTool.beginDrag(), (this.scaling = true));
      else
        for (let value2 of sceneManager.selectionManager.selectedNodes)
          this.collectInitialStatesRecursively(value2);
      this.initialBounds = value;
      sceneManager.guidesGraph.clear();
    }
  }
  onExit() {
    this.sceneManager.guidesGraph.clear();
    this.updateBatch.end();
    this.scaling &&= (this.sceneManager.stateManager.scaleTool.endDrag(), false);
    this.initialBounds = null;
    this.sceneManager.snapManager.reset();
  }
  onPointerMove(arg1) {
    if (!this.sceneManager.input) return;
    let sceneManager = this.sceneManager,
      worldMouse = this.sceneManager.input.worldMouse,
      initialBounds = this.initialBounds;
    if (initialBounds == null) return;
    sceneManager.setCursor(this.cursor);
    sceneManager.didDrag = true;
    let result = this.calculateResize(
        initialBounds,
        this.worldToBoundingBox.apply(this.startPoint),
        this.worldToBoundingBox.apply(worldMouse),
        this.handle,
        arg1.shiftKey || this.scaling,
        arg1.ctrlKey,
        arg1.altKey,
      ),
      result2 = Y$e(initialBounds, result),
      result3 = J$e(result),
      value = result2.width < 0,
      value2 = result2.height < 0;
    if (this.scaling) {
      let result4 = Math.abs(result.scaleX);
      initialBounds.width === 0 && (result4 = Math.abs(result.scaleY));
      result4 !== 0 &&
        Number.isFinite(result4) &&
        sceneManager.stateManager.scaleTool.drag(this.updateBatch, {
          matrix: new w6()
            .append(this.boundingBoxToWorld)
            .append(result3)
            .append(this.worldToBoundingBox),
          factor: result4,
          flipX: value,
          flipY: value2,
        });
    } else
      for (let value3 of this.sceneManager.selectionManager.selectedNodes)
        this.applyMatrixTransformToNode(this.updateBatch, value3, result3, result2, value, value2, true);
  }
  onPointerUp() {
    let sceneManager = this.sceneManager;
    sceneManager.stateManager.transitionTo(new FS(sceneManager));
  }
  applyMatrixTransformToNode(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let result = this.resizeStartNodeStates.get(arg2);
    if (!result) return;
    let worldTransform = result.worldTransform,
      result2 = new w6().append(this.worldToBoundingBox).append(worldTransform),
      result3 = new w6().append(arg3).append(result2),
      result4 = new w6().append(this.boundingBoxToWorld).append(result3);
    this.applyWorldTransformToNode(arg1, arg2, result, result4, arg4, arg5, arg6, arg7);
    for (let value of arg2.children)
      this.applyMatrixTransformToNode(arg1, value, arg3, arg4, arg5, arg6, false);
  }
  applyWorldTransformToNode(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    let result = new w6().append(arg3.worldTransformInverse).append(arg4),
      result2 = Math.sqrt(result.a * result.a + result.c * result.c),
      result3 = Math.sqrt(result.b * result.b + result.d * result.d),
      value = arg3.localWidth * result2,
      value2 = arg3.localHeight * result3;
    this.initialBounds?.width === 0 && (value = Math.abs(arg5.width));
    this.initialBounds?.height === 0 && (value2 = Math.abs(arg5.height));
    arg8 &&
      this.sceneManager.config.data.roundToPixels &&
      ((value = Math.round(value)), (value2 = Math.round(value2)));
    let result4 = arg2.worldToParent(arg4.tx, arg4.ty);
    h5(arg1, arg2, !f3(arg3.localWidth, value), !f3(arg3.localHeight, value2));
    arg1.update(arg2, {
      flipX: arg6 !== arg3.flipX,
      flipY: arg7 !== arg3.flipY,
      width: value,
      height: value2,
      x: result4.x,
      y: result4.y,
    });
  }
  getPointForHandle(arg1, arg2) {
    let x = arg1.x,
      y = arg1.y;
    arg2.includes(`t`) && (y = arg1.y);
    arg2.includes(`l`) && (x = arg1.x);
    arg2.includes(`b`) && (y = arg1.y + arg1.height);
    arg2.includes(`r`) && (x = arg1.x + arg1.width);
    return new C6(x, y);
  }
  calculateResize(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let value = arg3.x - arg2.x,
      value2 = arg3.y - arg2.y;
    if (this.sceneManager.config.data.snapToObjects && !arg6) {
      let items = [false, false],
        c = this.boundingBoxToWorld.c,
        b4 = this.boundingBoxToWorld.b,
        number3 = 1e-14;
      switch (arg4) {
        case `br`:
        case `bl`:
        case `tr`:
        case `tl`:
          ((items[0] = true), (items[1] = true));
          break;
        case `b`:
        case `t`:
          (f3(b4, 0, number3) && f3(c, 0, number3) && (items[1] = true),
            f3(Math.abs(b4), 1, number3) && f3(Math.abs(c), 1, number3) && (items[0] = true));
          break;
        case `l`:
        case `r`:
          (f3(b4, 0, number3) && f3(c, 0, number3) && (items[0] = true),
            f3(Math.abs(b4), 1, number3) && f3(Math.abs(c), 1, number3) && (items[1] = true));
      }
      if (items[0] || items[1]) {
        let pointForHandle2 = this.getPointForHandle(arg1, arg4);
        pointForHandle2.x += value;
        pointForHandle2.y += value2;
        let result = this.boundingBoxToWorld.apply(pointForHandle2),
          result2 = this.sceneManager.snapManager.snapPoint(
            [result.x, result.y],
            this.sceneManager.selectionManager.selectedNodes,
            items[0] && items[1],
            items,
          );
        result.x += result2[0];
        result.y += result2[1];
        let result3 = this.worldToBoundingBox.apply(result);
        value += result3.x - pointForHandle2.x;
        value2 += result3.y - pointForHandle2.y;
      }
    }
    let pointForHandle = this.getPointForHandle(arg1, arg4);
    pointForHandle.x += value;
    pointForHandle.y += value2;
    this.sceneManager.config.data.roundToPixels &&
      ((pointForHandle.x = Math.round(pointForHandle.x)),
      (pointForHandle.y = Math.round(pointForHandle.y)));
    let number = 0,
      number2 = 0;
    arg4.includes(`l`) && (number = -1);
    arg4.includes(`r`) && (number = 1);
    arg4.includes(`t`) && (number2 = -1);
    arg4.includes(`b`) && (number2 = 1);
    return _5(arg1, {
      dx: number,
      dy: number2,
      point: pointForHandle,
      proportional: arg5,
      symmetric: arg7,
    });
  }
  onPointerDown() {}
  onKeyUp() {}
  onToolChange() {}
  render() {}
};
var Z$e = `
<svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
<mask id="path-1-outside-1_19_316" maskUnits="userSpaceOnUse" x="1.75" y="6.46973" width="20" height="12" fill="black">
<rect fill="white" x="1.75" y="6.46973" width="20" height="12"/>
<path d="M20.75 12C20.75 12.1989 20.6709 12.3896 20.5303 12.5303L16.5303 16.5303L15.4697 15.4697L18.1895 12.75L5.81055 12.75L8.53027 15.4697L7.46973 16.5303L3.46973 12.5303C3.32908 12.3896 3.25001 12.1989 3.25 12C3.25 11.8011 3.32908 11.6104 3.46973 11.4697L7.46973 7.46973L8.53027 8.53027L5.81055 11.25L18.1895 11.25L15.4697 8.53027L16.5303 7.46973L20.5303 11.4697C20.6709 11.6104 20.75 11.8011 20.75 12Z"/>
</mask>
<path d="M20.75 12C20.75 12.1989 20.6709 12.3896 20.5303 12.5303L16.5303 16.5303L15.4697 15.4697L18.1895 12.75L5.81055 12.75L8.53027 15.4697L7.46973 16.5303L3.46973 12.5303C3.32908 12.3896 3.25001 12.1989 3.25 12C3.25 11.8011 3.32908 11.6104 3.46973 11.4697L7.46973 7.46973L8.53027 8.53027L5.81055 11.25L18.1895 11.25L15.4697 8.53027L16.5303 7.46973L20.5303 11.4697C20.6709 11.6104 20.75 11.8011 20.75 12Z" fill="black"/>
<path d="M20.75 12L21.75 12L21.75 12L20.75 12ZM20.5303 12.5303L21.2374 13.2374L21.2374 13.2374L20.5303 12.5303ZM16.5303 16.5303L15.8232 17.2374C16.2137 17.6279 16.8469 17.6279 17.2374 17.2374L16.5303 16.5303ZM15.4697 15.4697L14.7626 14.7626C14.3721 15.1531 14.3721 15.7863 14.7626 16.1768L15.4697 15.4697ZM18.1895 12.75L18.8966 13.4571C19.1826 13.1711 19.2681 12.741 19.1133 12.3673C18.9586 11.9936 18.5939 11.75 18.1895 11.75L18.1895 12.75ZM5.81055 12.75L5.81055 11.75C5.40608 11.75 5.04145 11.9936 4.88667 12.3673C4.73189 12.741 4.81744 13.1711 5.10344 13.4571L5.81055 12.75ZM8.53027 15.4697L9.23738 16.1768C9.6279 15.7863 9.6279 15.1531 9.23738 14.7626L8.53027 15.4697ZM7.46973 16.5303L6.76262 17.2374C7.15314 17.6279 7.78631 17.6279 8.17683 17.2374L7.46973 16.5303ZM3.46973 12.5303L2.76262 13.2374L2.76262 13.2374L3.46973 12.5303ZM3.25 12L2.25 12L2.25 12L3.25 12ZM3.46973 11.4697L2.76262 10.7626L2.76261 10.7626L3.46973 11.4697ZM7.46973 7.46973L8.17683 6.76262C7.78631 6.37209 7.15314 6.37209 6.76262 6.76262L7.46973 7.46973ZM8.53027 8.53027L9.23738 9.23738C9.6279 8.84686 9.6279 8.21369 9.23738 7.82317L8.53027 8.53027ZM5.81055 11.25L5.10344 10.5429C4.81744 10.8289 4.73189 11.259 4.88667 11.6327C5.04145 12.0064 5.40608 12.25 5.81055 12.25L5.81055 11.25ZM18.1895 11.25L18.1895 12.25C18.5939 12.25 18.9586 12.0064 19.1133 11.6327C19.2681 11.259 19.1826 10.8289 18.8966 10.5429L18.1895 11.25ZM15.4697 8.53027L14.7626 7.82317C14.3721 8.21369 14.3721 8.84686 14.7626 9.23738L15.4697 8.53027ZM16.5303 7.46973L17.2374 6.76262C16.8469 6.3721 16.2137 6.3721 15.8232 6.76262L16.5303 7.46973ZM20.5303 11.4697L21.2374 10.7626L21.2374 10.7626L20.5303 11.4697ZM20.75 12L19.75 12C19.75 11.9334 19.7765 11.8699 19.8232 11.8232L20.5303 12.5303L21.2374 13.2374C21.5654 12.9094 21.75 12.4644 21.75 12L20.75 12ZM20.5303 12.5303L19.8232 11.8232L15.8232 15.8232L16.5303 16.5303L17.2374 17.2374L21.2374 13.2374L20.5303 12.5303ZM16.5303 16.5303L17.2374 15.8232L16.1768 14.7626L15.4697 15.4697L14.7626 16.1768L15.8232 17.2374L16.5303 16.5303ZM15.4697 15.4697L16.1768 16.1768L18.8966 13.4571L18.1895 12.75L17.4823 12.0429L14.7626 14.7626L15.4697 15.4697ZM18.1895 12.75L18.1895 11.75L5.81055 11.75L5.81055 12.75L5.81055 13.75L18.1895 13.75L18.1895 12.75ZM5.81055 12.75L5.10344 13.4571L7.82317 16.1768L8.53027 15.4697L9.23738 14.7626L6.51765 12.0429L5.81055 12.75ZM8.53027 15.4697L7.82317 14.7626L6.76262 15.8232L7.46973 16.5303L8.17683 17.2374L9.23738 16.1768L8.53027 15.4697ZM7.46973 16.5303L8.17683 15.8232L4.17683 11.8232L3.46973 12.5303L2.76262 13.2374L6.76262 17.2374L7.46973 16.5303ZM3.46973 12.5303L4.17683 11.8232C4.22354 11.8699 4.25 11.9334 4.25 12L3.25 12L2.25 12C2.25001 12.4644 2.43462 12.9094 2.76262 13.2374L3.46973 12.5303ZM3.25 12L4.25 12C4.25 12.0666 4.22352 12.1301 4.17685 12.1768L3.46973 11.4697L2.76261 10.7626C2.43464 11.0906 2.25 11.5356 2.25 12L3.25 12ZM3.46973 11.4697L4.17683 12.1768L8.17683 8.17683L7.46973 7.46973L6.76262 6.76262L2.76262 10.7626L3.46973 11.4697ZM7.46973 7.46973L6.76262 8.17683L7.82317 9.23738L8.53027 8.53027L9.23738 7.82317L8.17683 6.76262L7.46973 7.46973ZM8.53027 8.53027L7.82317 7.82317L5.10344 10.5429L5.81055 11.25L6.51765 11.9571L9.23738 9.23738L8.53027 8.53027ZM5.81055 11.25L5.81055 12.25L18.1895 12.25L18.1895 11.25L18.1895 10.25L5.81055 10.25L5.81055 11.25ZM18.1895 11.25L18.8966 10.5429L16.1768 7.82317L15.4697 8.53027L14.7626 9.23738L17.4823 11.9571L18.1895 11.25ZM15.4697 8.53027L16.1768 9.23738L17.2374 8.17683L16.5303 7.46973L15.8232 6.76262L14.7626 7.82317L15.4697 8.53027ZM16.5303 7.46973L15.8232 8.17683L19.8232 12.1768L20.5303 11.4697L21.2374 10.7626L17.2374 6.76262L16.5303 7.46973ZM20.5303 11.4697L19.8232 12.1768C19.7765 12.1301 19.75 12.0666 19.75 12L20.75 12L21.75 12C21.75 11.5356 21.5654 11.0906 21.2374 10.7626L20.5303 11.4697Z" fill="white" mask="url(#path-1-outside-1_19_316)"/>
</svg>`;
var Q$e = `
<svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
<mask id="path-1-outside-1_19_325" maskUnits="userSpaceOnUse" x="7.875" y="2.25" width="8" height="20" fill="black">
<rect fill="white" x="7.875" y="2.25" width="8" height="20"/>
<path d="M11.835 4.75C15.8871 8.68563 15.8871 15.3144 11.835 19.25L14.875 19.25L14.875 20.75L9.875 20.75C9.46079 20.75 9.125 20.4142 9.125 20L9.125 15L10.625 15L10.625 18.3291C14.2904 14.9466 14.2904 9.05336 10.625 5.6709L10.625 9L9.125 9L9.125 4C9.125 3.58579 9.46079 3.25 9.875 3.25L14.875 3.25L14.875 4.75L11.835 4.75Z"/>
</mask>
<path d="M11.835 4.75C15.8871 8.68563 15.8871 15.3144 11.835 19.25L14.875 19.25L14.875 20.75L9.875 20.75C9.46079 20.75 9.125 20.4142 9.125 20L9.125 15L10.625 15L10.625 18.3291C14.2904 14.9466 14.2904 9.05336 10.625 5.6709L10.625 9L9.125 9L9.125 4C9.125 3.58579 9.46079 3.25 9.875 3.25L14.875 3.25L14.875 4.75L11.835 4.75Z" fill="black"/>
<path d="M11.835 4.75L11.835 3.75C11.4278 3.75 11.0614 3.99681 10.9083 4.37406C10.7553 4.75132 10.8462 5.18369 11.1382 5.46734L11.835 4.75ZM11.835 19.25L11.1382 18.5327C10.8462 18.8163 10.7553 19.2487 10.9083 19.6259C11.0614 20.0032 11.4278 20.25 11.835 20.25L11.835 19.25ZM14.875 19.25L15.875 19.25C15.875 18.6977 15.4273 18.25 14.875 18.25L14.875 19.25ZM14.875 20.75L14.875 21.75C15.4273 21.75 15.875 21.3023 15.875 20.75L14.875 20.75ZM9.875 20.75L9.875 19.75L9.875 19.75L9.875 20.75ZM9.125 20L8.125 20L8.125 20L9.125 20ZM9.125 15L9.125 14C8.57271 14 8.125 14.4477 8.125 15L9.125 15ZM10.625 15L11.625 15C11.625 14.4477 11.1773 14 10.625 14L10.625 15ZM10.625 18.3291L9.625 18.3291C9.625 18.7263 9.86005 19.0858 10.2239 19.2451C10.5877 19.4044 11.0113 19.3334 11.3032 19.064L10.625 18.3291ZM10.625 5.6709L11.3032 4.936C11.0113 4.66665 10.5877 4.59556 10.2239 4.75488C9.86005 4.9142 9.625 5.27373 9.625 5.6709L10.625 5.6709ZM10.625 9L10.625 10C11.1773 10 11.625 9.55228 11.625 9L10.625 9ZM9.125 9L8.125 9C8.125 9.55228 8.57271 10 9.125 10L9.125 9ZM9.125 4L8.125 4L8.125 4L9.125 4ZM9.875 3.25L9.875 4.25L9.875 4.25L9.875 3.25ZM14.875 3.25L15.875 3.25C15.875 2.69772 15.4273 2.25 14.875 2.25L14.875 3.25ZM14.875 4.75L14.875 5.75C15.4273 5.75 15.875 5.30228 15.875 4.75L14.875 4.75ZM11.835 4.75L11.1382 5.46734C14.786 9.01023 14.786 14.9898 11.1382 18.5327L11.835 19.25L12.5317 19.9673C16.9882 15.639 16.9882 8.36104 12.5317 4.03266L11.835 4.75ZM11.835 19.25L11.835 20.25L14.875 20.25L14.875 19.25L14.875 18.25L11.835 18.25L11.835 19.25ZM14.875 19.25L13.875 19.25L13.875 20.75L14.875 20.75L15.875 20.75L15.875 19.25L14.875 19.25ZM14.875 20.75L14.875 19.75L9.875 19.75L9.875 20.75L9.875 21.75L14.875 21.75L14.875 20.75ZM9.875 20.75L9.875 19.75C10.0131 19.75 10.125 19.8619 10.125 20L9.125 20L8.125 20C8.125 20.9665 8.9085 21.75 9.875 21.75L9.875 20.75ZM9.125 20L10.125 20L10.125 15L9.125 15L8.125 15L8.125 20L9.125 20ZM9.125 15L9.125 16L10.625 16L10.625 15L10.625 14L9.125 14L9.125 15ZM10.625 15L9.625 15L9.625 18.3291L10.625 18.3291L11.625 18.3291L11.625 15L10.625 15ZM10.625 18.3291L11.3032 19.064C15.3976 15.2856 15.3976 8.71444 11.3032 4.936L10.625 5.6709L9.94682 6.4058C13.1831 9.39228 13.1831 14.6077 9.94682 17.5942L10.625 18.3291ZM10.625 5.6709L9.625 5.6709L9.625 9L10.625 9L11.625 9L11.625 5.6709L10.625 5.6709ZM10.625 9L10.625 8L9.125 8L9.125 9L9.125 10L10.625 10L10.625 9ZM9.125 9L10.125 9L10.125 4L9.125 4L8.125 4L8.125 9L9.125 9ZM9.125 4L10.125 4C10.125 4.13807 10.0131 4.25 9.875 4.25L9.875 3.25L9.875 2.25C8.9085 2.25 8.125 3.0335 8.125 4L9.125 4ZM9.875 3.25L9.875 4.25L14.875 4.25L14.875 3.25L14.875 2.25L9.875 2.25L9.875 3.25ZM14.875 3.25L13.875 3.25L13.875 4.75L14.875 4.75L15.875 4.75L15.875 3.25L14.875 3.25ZM14.875 4.75L14.875 3.75L11.835 3.75L11.835 4.75L11.835 5.75L14.875 5.75L14.875 4.75Z" fill="white" mask="url(#path-1-outside-1_19_325)"/>
</svg>
`;
var v5;
var $$e = null;
mx ||
  ((v5 = document.createElement(`canvas`)),
  ($$e = v5.getContext(`2d`, {
    willReadFrequently: true,
  })));
function eet(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  if (!v5) return;
  let value = (arg3.width + arg6) * arg2,
    value2 = (arg3.height + arg6) * arg2;
  v5.width = value;
  v5.height = value2;
  arg1.clearRect(0, 0, value, value2);
  arg1.save();
  arg1.scale(arg2, arg2);
  arg1.translate(arg6, arg6);
  arg1.translate(arg4, arg5);
  arg1.rotate(arg7);
  arg1.translate(-arg4, -arg5);
  arg1.drawImage(arg3, 0, 0);
  arg1.restore();
  return v5.toDataURL(`image/png`);
}

function tet(arg1, arg2, arg3) {
  let value = null;
  typeof Image < `u` && ((value = new Image()), (value.src = `data:image/svg+xml;base64,${btoa(arg1)}`));
  return {
    image: value,
    cache: Array(64),
    originX: arg2,
    originY: arg3,
    lastDpi: 0,
  };
}

var net = {
  rotate: tet(Q$e, 12, 12),
  resize: tet(Z$e, 10, 12),
};
function y5(arg1, arg2, arg3, arg4) {
  if (!$$e) return `default`;
  let value = net[arg1];
  if (!value.image?.complete) return `default`;
  let result = SXe();
  value.lastDpi !== result && (value.cache.fill(void 0), (value.lastDpi = result));
  let result2 = UBe(arg2, arg3, arg4),
    result3 = WBe(Math.atan2(result2.y, result2.x)),
    value2 = Math.floor((result3 * value.cache.length) / (Math.PI * 2)) % value.cache.length,
    value3 = value.cache[value2];
  if (!value3) {
    let result4 = eet($$e, result, value.image, value.originX, value.originY, 2, result3);
    value3 = `-webkit-image-set(url("${result4}") 2x, url("${result4}") 1x) ${value.originX + 2} ${value.originY + 2}, auto`;
    value.cache[value2] = value3;
  }
  return value3;
}

export {
  $Ze,
  $x,
  Bx,
  CQe,
  Cx,
  Dx,
  Ex,
  F$e,
  Gx,
  H$e,
  Hx,
  J$e,
  Jx,
  K$e,
  KXe,
  LXe,
  NXe,
  Nx,
  Ox,
  PXe,
  Qx,
  Sx,
  TXe,
  TextNode,
  U$e,
  Ux,
  V$e,
  W$e,
  Wx,
  X$e,
  Xx,
  ZXe,
  Zx,
  _5,
  d5,
  dQe,
  dZe,
  e5,
  f5,
  fQe,
  fZe,
  g5,
  h5,
  hQe,
  hZe,
  kXe,
  l5,
  lQe,
  n5,
  p5,
  qx,
  r5,
  rQe,
  t5,
  tQe,
  u5,
  vx,
  wQe,
  wZe,
  wx,
  xZe,
  xx,
  y5,
  yx,
  zx,
};
