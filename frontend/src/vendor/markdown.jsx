import { $Ln, $Rn, BRn, JRn, KLn, KRn, MO, Q, QRn, RRn, React, TRn, UG, URn, VG, WG, WRn, XRn, YG, ZRn, _K, aNt, cK, createCommonJS, dLn, defineExports, gK, hK, kRn, lK, mK, qRn, rRn, sK, toESModule, tzn, uK, vK, vRn, yK } from "../runtime.js";

var bK;
(function (e) {
  e[e.Legacy = 0] = `Legacy`, e[e.Strict = 1] = `Strict`, e[e.Attribute = 2] = `Attribute`;
})(bK ||= {});
var nzn = class {
  constructor(e, t, n) {
    this.decodeTree = e, this.emitCodePoint = t, this.errors = n, this.state = yK.EntityStart, this.consumed = 1, this.result = 0, this.treeIndex = 0, this.excess = 1, this.decodeMode = bK.Strict;
  }
  startEntity(e) {
    this.decodeMode = e, this.state = yK.EntityStart, this.result = 0, this.treeIndex = 0, this.excess = 1, this.consumed = 1;
  }
  write(e, t) {
    switch (this.state) {
      case yK.EntityStart:
        return e.charCodeAt(t) === _K.NUM ? (this.state = yK.NumericStart, this.consumed += 1, this.stateNumericStart(e, t + 1)) : (this.state = yK.NamedEntity, this.stateNamedEntity(e, t));
      case yK.NumericStart:
        return this.stateNumericStart(e, t);
      case yK.NumericDecimal:
        return this.stateNumericDecimal(e, t);
      case yK.NumericHex:
        return this.stateNumericHex(e, t);
      case yK.NamedEntity:
        return this.stateNamedEntity(e, t);
    }
  }
  stateNumericStart(e, t) {
    return t >= e.length ? -1 : (e.charCodeAt(t) | ZRn) === _K.LOWER_X ? (this.state = yK.NumericHex, this.consumed += 1, this.stateNumericHex(e, t + 1)) : (this.state = yK.NumericDecimal, this.stateNumericDecimal(e, t));
  }
  addToNumericResult(e, t, n, r) {
    if (t !== n) {
      let i = n - t;
      this.result = this.result * r ** +i + Number.parseInt(e.substr(t, i), r), this.consumed += i;
    }
  }
  stateNumericHex(e, t) {
    let n = t;
    for (; t < e.length;) {
      let r = e.charCodeAt(t);
      if (QRn(r) || $Rn(r)) t += 1;else return this.addToNumericResult(e, n, t, 16), this.emitNumericEntity(r, 3);
    }
    return this.addToNumericResult(e, n, t, 16), -1;
  }
  stateNumericDecimal(e, t) {
    let n = t;
    for (; t < e.length;) {
      let r = e.charCodeAt(t);
      if (QRn(r)) t += 1;else return this.addToNumericResult(e, n, t, 10), this.emitNumericEntity(r, 2);
    }
    return this.addToNumericResult(e, n, t, 10), -1;
  }
  emitNumericEntity(e, t) {
    var n;
    if (this.consumed <= t) return (n = this.errors) == null || n.absenceOfDigitsInNumericCharacterReference(this.consumed), 0;
    if (e === _K.SEMI) this.consumed += 1;else if (this.decodeMode === bK.Strict) return 0;
    return this.emitCodePoint(XRn(this.result), this.consumed), this.errors && (e !== _K.SEMI && this.errors.missingSemicolonAfterCharacterReference(), this.errors.validateNumericCharacterReference(this.result)), this.consumed;
  }
  stateNamedEntity(e, t) {
    let {
        decodeTree: n
      } = this,
      r = n[this.treeIndex],
      i = (r & vK.VALUE_LENGTH) >> 14;
    for (; t < e.length; t++, this.excess++) {
      let a = e.charCodeAt(t);
      if (this.treeIndex = rzn(n, r, this.treeIndex + Math.max(1, i), a), this.treeIndex < 0) return this.result === 0 || this.decodeMode === bK.Attribute && (i === 0 || tzn(a)) ? 0 : this.emitNotTerminatedNamedEntity();
      if (r = n[this.treeIndex], i = (r & vK.VALUE_LENGTH) >> 14, i !== 0) {
        if (a === _K.SEMI) return this.emitNamedEntityData(this.treeIndex, i, this.consumed + this.excess);
        this.decodeMode !== bK.Strict && (this.result = this.treeIndex, this.consumed += this.excess, this.excess = 0);
      }
    }
    return -1;
  }
  emitNotTerminatedNamedEntity() {
    var e;
    let {
        result: t,
        decodeTree: n
      } = this,
      r = (n[t] & vK.VALUE_LENGTH) >> 14;
    return this.emitNamedEntityData(t, r, this.consumed), (e = this.errors) == null || e.missingSemicolonAfterCharacterReference(), this.consumed;
  }
  emitNamedEntityData(e, t, n) {
    let {
      decodeTree: r
    } = this;
    return this.emitCodePoint(t === 1 ? r[e] & ~vK.VALUE_LENGTH : r[e + 1], n), t === 3 && this.emitCodePoint(r[e + 2], n), n;
  }
  end() {
    var e;
    switch (this.state) {
      case yK.NamedEntity:
        return this.result !== 0 && (this.decodeMode !== bK.Attribute || this.result === this.treeIndex) ? this.emitNotTerminatedNamedEntity() : 0;
      case yK.NumericDecimal:
        return this.emitNumericEntity(0, 2);
      case yK.NumericHex:
        return this.emitNumericEntity(0, 3);
      case yK.NumericStart:
        return (e = this.errors) == null || e.absenceOfDigitsInNumericCharacterReference(this.consumed), 0;
      case yK.EntityStart:
        return 0;
    }
  }
};
function rzn(e, t, n, r) {
  let i = (t & vK.BRANCH_LENGTH) >> 7,
    a = t & vK.JUMP_TABLE;
  if (i === 0) return a !== 0 && r === a ? n : -1;
  if (a) {
    let t = r - a;
    return t < 0 || t >= i ? -1 : e[n + t] - 1;
  }
  let o = n,
    s = o + i - 1;
  for (; o <= s;) {
    let t = o + s >>> 1,
      n = e[t];
    if (n < r) o = t + 1;else if (n > r) s = t - 1;else return e[t + i];
  }
  return -1;
}

var xK;
(function (e) {
  e.HTML = `http://www.w3.org/1999/xhtml`, e.MATHML = `http://www.w3.org/1998/Math/MathML`, e.SVG = `http://www.w3.org/2000/svg`, e.XLINK = `http://www.w3.org/1999/xlink`, e.XML = `http://www.w3.org/XML/1998/namespace`, e.XMLNS = `http://www.w3.org/2000/xmlns/`;
})(xK ||= {});
var SK;
(function (e) {
  e.TYPE = `type`, e.ACTION = `action`, e.ENCODING = `encoding`, e.PROMPT = `prompt`, e.NAME = `name`, e.COLOR = `color`, e.FACE = `face`, e.SIZE = `size`;
})(SK ||= {});
var CK;
(function (e) {
  e.NO_QUIRKS = `no-quirks`, e.QUIRKS = `quirks`, e.LIMITED_QUIRKS = `limited-quirks`;
})(CK ||= {});
var wK;
(function (e) {
  e.A = `a`, e.ADDRESS = `address`, e.ANNOTATION_XML = `annotation-xml`, e.APPLET = `applet`, e.AREA = `area`, e.ARTICLE = `article`, e.ASIDE = `aside`, e.B = `b`, e.BASE = `base`, e.BASEFONT = `basefont`, e.BGSOUND = `bgsound`, e.BIG = `big`, e.BLOCKQUOTE = `blockquote`, e.BODY = `body`, e.BR = `br`, e.BUTTON = `button`, e.CAPTION = `caption`, e.CENTER = `center`, e.CODE = `code`, e.COL = `col`, e.COLGROUP = `colgroup`, e.DD = `dd`, e.DESC = `desc`, e.DETAILS = `details`, e.DIALOG = `dialog`, e.DIR = `dir`, e.DIV = `div`, e.DL = `dl`, e.DT = `dt`, e.EM = `em`, e.EMBED = `embed`, e.FIELDSET = `fieldset`, e.FIGCAPTION = `figcaption`, e.FIGURE = `figure`, e.FONT = `font`, e.FOOTER = `footer`, e.FOREIGN_OBJECT = `foreignObject`, e.FORM = `form`, e.FRAME = `frame`, e.FRAMESET = `frameset`, e.H1 = `h1`, e.H2 = `h2`, e.H3 = `h3`, e.H4 = `h4`, e.H5 = `h5`, e.H6 = `h6`, e.HEAD = `head`, e.HEADER = `header`, e.HGROUP = `hgroup`, e.HR = `hr`, e.HTML = `html`, e.I = `i`, e.IMG = `img`, e.IMAGE = `image`, e.INPUT = `input`, e.IFRAME = `iframe`, e.KEYGEN = `keygen`, e.LABEL = `label`, e.LI = `li`, e.LINK = `link`, e.LISTING = `listing`, e.MAIN = `main`, e.MALIGNMARK = `malignmark`, e.MARQUEE = `marquee`, e.MATH = `math`, e.MENU = `menu`, e.META = `meta`, e.MGLYPH = `mglyph`, e.MI = `mi`, e.MO = `mo`, e.MN = `mn`, e.MS = `ms`, e.MTEXT = `mtext`, e.NAV = `nav`, e.NOBR = `nobr`, e.NOFRAMES = `noframes`, e.NOEMBED = `noembed`, e.NOSCRIPT = `noscript`, e.OBJECT = `object`, e.OL = `ol`, e.OPTGROUP = `optgroup`, e.OPTION = `option`, e.P = `p`, e.PARAM = `param`, e.PLAINTEXT = `plaintext`, e.PRE = `pre`, e.RB = `rb`, e.RP = `rp`, e.RT = `rt`, e.RTC = `rtc`, e.RUBY = `ruby`, e.S = `s`, e.SCRIPT = `script`, e.SEARCH = `search`, e.SECTION = `section`, e.SELECT = `select`, e.SOURCE = `source`, e.SMALL = `small`, e.SPAN = `span`, e.STRIKE = `strike`, e.STRONG = `strong`, e.STYLE = `style`, e.SUB = `sub`, e.SUMMARY = `summary`, e.SUP = `sup`, e.TABLE = `table`, e.TBODY = `tbody`, e.TEMPLATE = `template`, e.TEXTAREA = `textarea`, e.TFOOT = `tfoot`, e.TD = `td`, e.TH = `th`, e.THEAD = `thead`, e.TITLE = `title`, e.TR = `tr`, e.TRACK = `track`, e.TT = `tt`, e.U = `u`, e.UL = `ul`, e.SVG = `svg`, e.VAR = `var`, e.WBR = `wbr`, e.XMP = `xmp`;
})(wK ||= {});
var $;
(function (e) {
  e[e.UNKNOWN = 0] = `UNKNOWN`, e[e.A = 1] = `A`, e[e.ADDRESS = 2] = `ADDRESS`, e[e.ANNOTATION_XML = 3] = `ANNOTATION_XML`, e[e.APPLET = 4] = `APPLET`, e[e.AREA = 5] = `AREA`, e[e.ARTICLE = 6] = `ARTICLE`, e[e.ASIDE = 7] = `ASIDE`, e[e.B = 8] = `B`, e[e.BASE = 9] = `BASE`, e[e.BASEFONT = 10] = `BASEFONT`, e[e.BGSOUND = 11] = `BGSOUND`, e[e.BIG = 12] = `BIG`, e[e.BLOCKQUOTE = 13] = `BLOCKQUOTE`, e[e.BODY = 14] = `BODY`, e[e.BR = 15] = `BR`, e[e.BUTTON = 16] = `BUTTON`, e[e.CAPTION = 17] = `CAPTION`, e[e.CENTER = 18] = `CENTER`, e[e.CODE = 19] = `CODE`, e[e.COL = 20] = `COL`, e[e.COLGROUP = 21] = `COLGROUP`, e[e.DD = 22] = `DD`, e[e.DESC = 23] = `DESC`, e[e.DETAILS = 24] = `DETAILS`, e[e.DIALOG = 25] = `DIALOG`, e[e.DIR = 26] = `DIR`, e[e.DIV = 27] = `DIV`, e[e.DL = 28] = `DL`, e[e.DT = 29] = `DT`, e[e.EM = 30] = `EM`, e[e.EMBED = 31] = `EMBED`, e[e.FIELDSET = 32] = `FIELDSET`, e[e.FIGCAPTION = 33] = `FIGCAPTION`, e[e.FIGURE = 34] = `FIGURE`, e[e.FONT = 35] = `FONT`, e[e.FOOTER = 36] = `FOOTER`, e[e.FOREIGN_OBJECT = 37] = `FOREIGN_OBJECT`, e[e.FORM = 38] = `FORM`, e[e.FRAME = 39] = `FRAME`, e[e.FRAMESET = 40] = `FRAMESET`, e[e.H1 = 41] = `H1`, e[e.H2 = 42] = `H2`, e[e.H3 = 43] = `H3`, e[e.H4 = 44] = `H4`, e[e.H5 = 45] = `H5`, e[e.H6 = 46] = `H6`, e[e.HEAD = 47] = `HEAD`, e[e.HEADER = 48] = `HEADER`, e[e.HGROUP = 49] = `HGROUP`, e[e.HR = 50] = `HR`, e[e.HTML = 51] = `HTML`, e[e.I = 52] = `I`, e[e.IMG = 53] = `IMG`, e[e.IMAGE = 54] = `IMAGE`, e[e.INPUT = 55] = `INPUT`, e[e.IFRAME = 56] = `IFRAME`, e[e.KEYGEN = 57] = `KEYGEN`, e[e.LABEL = 58] = `LABEL`, e[e.LI = 59] = `LI`, e[e.LINK = 60] = `LINK`, e[e.LISTING = 61] = `LISTING`, e[e.MAIN = 62] = `MAIN`, e[e.MALIGNMARK = 63] = `MALIGNMARK`, e[e.MARQUEE = 64] = `MARQUEE`, e[e.MATH = 65] = `MATH`, e[e.MENU = 66] = `MENU`, e[e.META = 67] = `META`, e[e.MGLYPH = 68] = `MGLYPH`, e[e.MI = 69] = `MI`, e[e.MO = 70] = `MO`, e[e.MN = 71] = `MN`, e[e.MS = 72] = `MS`, e[e.MTEXT = 73] = `MTEXT`, e[e.NAV = 74] = `NAV`, e[e.NOBR = 75] = `NOBR`, e[e.NOFRAMES = 76] = `NOFRAMES`, e[e.NOEMBED = 77] = `NOEMBED`, e[e.NOSCRIPT = 78] = `NOSCRIPT`, e[e.OBJECT = 79] = `OBJECT`, e[e.OL = 80] = `OL`, e[e.OPTGROUP = 81] = `OPTGROUP`, e[e.OPTION = 82] = `OPTION`, e[e.P = 83] = `P`, e[e.PARAM = 84] = `PARAM`, e[e.PLAINTEXT = 85] = `PLAINTEXT`, e[e.PRE = 86] = `PRE`, e[e.RB = 87] = `RB`, e[e.RP = 88] = `RP`, e[e.RT = 89] = `RT`, e[e.RTC = 90] = `RTC`, e[e.RUBY = 91] = `RUBY`, e[e.S = 92] = `S`, e[e.SCRIPT = 93] = `SCRIPT`, e[e.SEARCH = 94] = `SEARCH`, e[e.SECTION = 95] = `SECTION`, e[e.SELECT = 96] = `SELECT`, e[e.SOURCE = 97] = `SOURCE`, e[e.SMALL = 98] = `SMALL`, e[e.SPAN = 99] = `SPAN`, e[e.STRIKE = 100] = `STRIKE`, e[e.STRONG = 101] = `STRONG`, e[e.STYLE = 102] = `STYLE`, e[e.SUB = 103] = `SUB`, e[e.SUMMARY = 104] = `SUMMARY`, e[e.SUP = 105] = `SUP`, e[e.TABLE = 106] = `TABLE`, e[e.TBODY = 107] = `TBODY`, e[e.TEMPLATE = 108] = `TEMPLATE`, e[e.TEXTAREA = 109] = `TEXTAREA`, e[e.TFOOT = 110] = `TFOOT`, e[e.TD = 111] = `TD`, e[e.TH = 112] = `TH`, e[e.THEAD = 113] = `THEAD`, e[e.TITLE = 114] = `TITLE`, e[e.TR = 115] = `TR`, e[e.TRACK = 116] = `TRACK`, e[e.TT = 117] = `TT`, e[e.U = 118] = `U`, e[e.UL = 119] = `UL`, e[e.SVG = 120] = `SVG`, e[e.VAR = 121] = `VAR`, e[e.WBR = 122] = `WBR`, e[e.XMP = 123] = `XMP`;
})($ ||= {});
var izn = new Map([[wK.A, $.A], [wK.ADDRESS, $.ADDRESS], [wK.ANNOTATION_XML, $.ANNOTATION_XML], [wK.APPLET, $.APPLET], [wK.AREA, $.AREA], [wK.ARTICLE, $.ARTICLE], [wK.ASIDE, $.ASIDE], [wK.B, $.B], [wK.BASE, $.BASE], [wK.BASEFONT, $.BASEFONT], [wK.BGSOUND, $.BGSOUND], [wK.BIG, $.BIG], [wK.BLOCKQUOTE, $.BLOCKQUOTE], [wK.BODY, $.BODY], [wK.BR, $.BR], [wK.BUTTON, $.BUTTON], [wK.CAPTION, $.CAPTION], [wK.CENTER, $.CENTER], [wK.CODE, $.CODE], [wK.COL, $.COL], [wK.COLGROUP, $.COLGROUP], [wK.DD, $.DD], [wK.DESC, $.DESC], [wK.DETAILS, $.DETAILS], [wK.DIALOG, $.DIALOG], [wK.DIR, $.DIR], [wK.DIV, $.DIV], [wK.DL, $.DL], [wK.DT, $.DT], [wK.EM, $.EM], [wK.EMBED, $.EMBED], [wK.FIELDSET, $.FIELDSET], [wK.FIGCAPTION, $.FIGCAPTION], [wK.FIGURE, $.FIGURE], [wK.FONT, $.FONT], [wK.FOOTER, $.FOOTER], [wK.FOREIGN_OBJECT, $.FOREIGN_OBJECT], [wK.FORM, $.FORM], [wK.FRAME, $.FRAME], [wK.FRAMESET, $.FRAMESET], [wK.H1, $.H1], [wK.H2, $.H2], [wK.H3, $.H3], [wK.H4, $.H4], [wK.H5, $.H5], [wK.H6, $.H6], [wK.HEAD, $.HEAD], [wK.HEADER, $.HEADER], [wK.HGROUP, $.HGROUP], [wK.HR, $.HR], [wK.HTML, $.HTML], [wK.I, $.I], [wK.IMG, $.IMG], [wK.IMAGE, $.IMAGE], [wK.INPUT, $.INPUT], [wK.IFRAME, $.IFRAME], [wK.KEYGEN, $.KEYGEN], [wK.LABEL, $.LABEL], [wK.LI, $.LI], [wK.LINK, $.LINK], [wK.LISTING, $.LISTING], [wK.MAIN, $.MAIN], [wK.MALIGNMARK, $.MALIGNMARK], [wK.MARQUEE, $.MARQUEE], [wK.MATH, $.MATH], [wK.MENU, $.MENU], [wK.META, $.META], [wK.MGLYPH, $.MGLYPH], [wK.MI, $.MI], [wK.MO, $.MO], [wK.MN, $.MN], [wK.MS, $.MS], [wK.MTEXT, $.MTEXT], [wK.NAV, $.NAV], [wK.NOBR, $.NOBR], [wK.NOFRAMES, $.NOFRAMES], [wK.NOEMBED, $.NOEMBED], [wK.NOSCRIPT, $.NOSCRIPT], [wK.OBJECT, $.OBJECT], [wK.OL, $.OL], [wK.OPTGROUP, $.OPTGROUP], [wK.OPTION, $.OPTION], [wK.P, $.P], [wK.PARAM, $.PARAM], [wK.PLAINTEXT, $.PLAINTEXT], [wK.PRE, $.PRE], [wK.RB, $.RB], [wK.RP, $.RP], [wK.RT, $.RT], [wK.RTC, $.RTC], [wK.RUBY, $.RUBY], [wK.S, $.S], [wK.SCRIPT, $.SCRIPT], [wK.SEARCH, $.SEARCH], [wK.SECTION, $.SECTION], [wK.SELECT, $.SELECT], [wK.SOURCE, $.SOURCE], [wK.SMALL, $.SMALL], [wK.SPAN, $.SPAN], [wK.STRIKE, $.STRIKE], [wK.STRONG, $.STRONG], [wK.STYLE, $.STYLE], [wK.SUB, $.SUB], [wK.SUMMARY, $.SUMMARY], [wK.SUP, $.SUP], [wK.TABLE, $.TABLE], [wK.TBODY, $.TBODY], [wK.TEMPLATE, $.TEMPLATE], [wK.TEXTAREA, $.TEXTAREA], [wK.TFOOT, $.TFOOT], [wK.TD, $.TD], [wK.TH, $.TH], [wK.THEAD, $.THEAD], [wK.TITLE, $.TITLE], [wK.TR, $.TR], [wK.TRACK, $.TRACK], [wK.TT, $.TT], [wK.U, $.U], [wK.UL, $.UL], [wK.SVG, $.SVG], [wK.VAR, $.VAR], [wK.WBR, $.WBR], [wK.XMP, $.XMP]]);
function TK(e) {
  return izn.get(e) ?? $.UNKNOWN;
}

var EK = $;
var azn = {
  [xK.HTML]: new Set([EK.ADDRESS, EK.APPLET, EK.AREA, EK.ARTICLE, EK.ASIDE, EK.BASE, EK.BASEFONT, EK.BGSOUND, EK.BLOCKQUOTE, EK.BODY, EK.BR, EK.BUTTON, EK.CAPTION, EK.CENTER, EK.COL, EK.COLGROUP, EK.DD, EK.DETAILS, EK.DIR, EK.DIV, EK.DL, EK.DT, EK.EMBED, EK.FIELDSET, EK.FIGCAPTION, EK.FIGURE, EK.FOOTER, EK.FORM, EK.FRAME, EK.FRAMESET, EK.H1, EK.H2, EK.H3, EK.H4, EK.H5, EK.H6, EK.HEAD, EK.HEADER, EK.HGROUP, EK.HR, EK.HTML, EK.IFRAME, EK.IMG, EK.INPUT, EK.LI, EK.LINK, EK.LISTING, EK.MAIN, EK.MARQUEE, EK.MENU, EK.META, EK.NAV, EK.NOEMBED, EK.NOFRAMES, EK.NOSCRIPT, EK.OBJECT, EK.OL, EK.P, EK.PARAM, EK.PLAINTEXT, EK.PRE, EK.SCRIPT, EK.SECTION, EK.SELECT, EK.SOURCE, EK.STYLE, EK.SUMMARY, EK.TABLE, EK.TBODY, EK.TD, EK.TEMPLATE, EK.TEXTAREA, EK.TFOOT, EK.TH, EK.THEAD, EK.TITLE, EK.TR, EK.TRACK, EK.UL, EK.WBR, EK.XMP]),
  [xK.MATHML]: new Set([EK.MI, EK.MO, EK.MN, EK.MS, EK.MTEXT, EK.ANNOTATION_XML]),
  [xK.SVG]: new Set([EK.TITLE, EK.FOREIGN_OBJECT, EK.DESC]),
  [xK.XLINK]: new Set(),
  [xK.XML]: new Set(),
  [xK.XMLNS]: new Set()
};
var ozn = new Set([EK.H1, EK.H2, EK.H3, EK.H4, EK.H5, EK.H6]);
wK.STYLE, wK.SCRIPT, wK.XMP, wK.IFRAME, wK.NOEMBED, wK.NOFRAMES, wK.PLAINTEXT;
var DK;
(function (e) {
  e[e.DATA = 0] = `DATA`, e[e.RCDATA = 1] = `RCDATA`, e[e.RAWTEXT = 2] = `RAWTEXT`, e[e.SCRIPT_DATA = 3] = `SCRIPT_DATA`, e[e.PLAINTEXT = 4] = `PLAINTEXT`, e[e.TAG_OPEN = 5] = `TAG_OPEN`, e[e.END_TAG_OPEN = 6] = `END_TAG_OPEN`, e[e.TAG_NAME = 7] = `TAG_NAME`, e[e.RCDATA_LESS_THAN_SIGN = 8] = `RCDATA_LESS_THAN_SIGN`, e[e.RCDATA_END_TAG_OPEN = 9] = `RCDATA_END_TAG_OPEN`, e[e.RCDATA_END_TAG_NAME = 10] = `RCDATA_END_TAG_NAME`, e[e.RAWTEXT_LESS_THAN_SIGN = 11] = `RAWTEXT_LESS_THAN_SIGN`, e[e.RAWTEXT_END_TAG_OPEN = 12] = `RAWTEXT_END_TAG_OPEN`, e[e.RAWTEXT_END_TAG_NAME = 13] = `RAWTEXT_END_TAG_NAME`, e[e.SCRIPT_DATA_LESS_THAN_SIGN = 14] = `SCRIPT_DATA_LESS_THAN_SIGN`, e[e.SCRIPT_DATA_END_TAG_OPEN = 15] = `SCRIPT_DATA_END_TAG_OPEN`, e[e.SCRIPT_DATA_END_TAG_NAME = 16] = `SCRIPT_DATA_END_TAG_NAME`, e[e.SCRIPT_DATA_ESCAPE_START = 17] = `SCRIPT_DATA_ESCAPE_START`, e[e.SCRIPT_DATA_ESCAPE_START_DASH = 18] = `SCRIPT_DATA_ESCAPE_START_DASH`, e[e.SCRIPT_DATA_ESCAPED = 19] = `SCRIPT_DATA_ESCAPED`, e[e.SCRIPT_DATA_ESCAPED_DASH = 20] = `SCRIPT_DATA_ESCAPED_DASH`, e[e.SCRIPT_DATA_ESCAPED_DASH_DASH = 21] = `SCRIPT_DATA_ESCAPED_DASH_DASH`, e[e.SCRIPT_DATA_ESCAPED_LESS_THAN_SIGN = 22] = `SCRIPT_DATA_ESCAPED_LESS_THAN_SIGN`, e[e.SCRIPT_DATA_ESCAPED_END_TAG_OPEN = 23] = `SCRIPT_DATA_ESCAPED_END_TAG_OPEN`, e[e.SCRIPT_DATA_ESCAPED_END_TAG_NAME = 24] = `SCRIPT_DATA_ESCAPED_END_TAG_NAME`, e[e.SCRIPT_DATA_DOUBLE_ESCAPE_START = 25] = `SCRIPT_DATA_DOUBLE_ESCAPE_START`, e[e.SCRIPT_DATA_DOUBLE_ESCAPED = 26] = `SCRIPT_DATA_DOUBLE_ESCAPED`, e[e.SCRIPT_DATA_DOUBLE_ESCAPED_DASH = 27] = `SCRIPT_DATA_DOUBLE_ESCAPED_DASH`, e[e.SCRIPT_DATA_DOUBLE_ESCAPED_DASH_DASH = 28] = `SCRIPT_DATA_DOUBLE_ESCAPED_DASH_DASH`, e[e.SCRIPT_DATA_DOUBLE_ESCAPED_LESS_THAN_SIGN = 29] = `SCRIPT_DATA_DOUBLE_ESCAPED_LESS_THAN_SIGN`, e[e.SCRIPT_DATA_DOUBLE_ESCAPE_END = 30] = `SCRIPT_DATA_DOUBLE_ESCAPE_END`, e[e.BEFORE_ATTRIBUTE_NAME = 31] = `BEFORE_ATTRIBUTE_NAME`, e[e.ATTRIBUTE_NAME = 32] = `ATTRIBUTE_NAME`, e[e.AFTER_ATTRIBUTE_NAME = 33] = `AFTER_ATTRIBUTE_NAME`, e[e.BEFORE_ATTRIBUTE_VALUE = 34] = `BEFORE_ATTRIBUTE_VALUE`, e[e.ATTRIBUTE_VALUE_DOUBLE_QUOTED = 35] = `ATTRIBUTE_VALUE_DOUBLE_QUOTED`, e[e.ATTRIBUTE_VALUE_SINGLE_QUOTED = 36] = `ATTRIBUTE_VALUE_SINGLE_QUOTED`, e[e.ATTRIBUTE_VALUE_UNQUOTED = 37] = `ATTRIBUTE_VALUE_UNQUOTED`, e[e.AFTER_ATTRIBUTE_VALUE_QUOTED = 38] = `AFTER_ATTRIBUTE_VALUE_QUOTED`, e[e.SELF_CLOSING_START_TAG = 39] = `SELF_CLOSING_START_TAG`, e[e.BOGUS_COMMENT = 40] = `BOGUS_COMMENT`, e[e.MARKUP_DECLARATION_OPEN = 41] = `MARKUP_DECLARATION_OPEN`, e[e.COMMENT_START = 42] = `COMMENT_START`, e[e.COMMENT_START_DASH = 43] = `COMMENT_START_DASH`, e[e.COMMENT = 44] = `COMMENT`, e[e.COMMENT_LESS_THAN_SIGN = 45] = `COMMENT_LESS_THAN_SIGN`, e[e.COMMENT_LESS_THAN_SIGN_BANG = 46] = `COMMENT_LESS_THAN_SIGN_BANG`, e[e.COMMENT_LESS_THAN_SIGN_BANG_DASH = 47] = `COMMENT_LESS_THAN_SIGN_BANG_DASH`, e[e.COMMENT_LESS_THAN_SIGN_BANG_DASH_DASH = 48] = `COMMENT_LESS_THAN_SIGN_BANG_DASH_DASH`, e[e.COMMENT_END_DASH = 49] = `COMMENT_END_DASH`, e[e.COMMENT_END = 50] = `COMMENT_END`, e[e.COMMENT_END_BANG = 51] = `COMMENT_END_BANG`, e[e.DOCTYPE = 52] = `DOCTYPE`, e[e.BEFORE_DOCTYPE_NAME = 53] = `BEFORE_DOCTYPE_NAME`, e[e.DOCTYPE_NAME = 54] = `DOCTYPE_NAME`, e[e.AFTER_DOCTYPE_NAME = 55] = `AFTER_DOCTYPE_NAME`, e[e.AFTER_DOCTYPE_PUBLIC_KEYWORD = 56] = `AFTER_DOCTYPE_PUBLIC_KEYWORD`, e[e.BEFORE_DOCTYPE_PUBLIC_IDENTIFIER = 57] = `BEFORE_DOCTYPE_PUBLIC_IDENTIFIER`, e[e.DOCTYPE_PUBLIC_IDENTIFIER_DOUBLE_QUOTED = 58] = `DOCTYPE_PUBLIC_IDENTIFIER_DOUBLE_QUOTED`, e[e.DOCTYPE_PUBLIC_IDENTIFIER_SINGLE_QUOTED = 59] = `DOCTYPE_PUBLIC_IDENTIFIER_SINGLE_QUOTED`, e[e.AFTER_DOCTYPE_PUBLIC_IDENTIFIER = 60] = `AFTER_DOCTYPE_PUBLIC_IDENTIFIER`, e[e.BETWEEN_DOCTYPE_PUBLIC_AND_SYSTEM_IDENTIFIERS = 61] = `BETWEEN_DOCTYPE_PUBLIC_AND_SYSTEM_IDENTIFIERS`, e[e.AFTER_DOCTYPE_SYSTEM_KEYWORD = 62] = `AFTER_DOCTYPE_SYSTEM_KEYWORD`, e[e.BEFORE_DOCTYPE_SYSTEM_IDENTIFIER = 63] = `BEFORE_DOCTYPE_SYSTEM_IDENTIFIER`, e[e.DOCTYPE_SYSTEM_IDENTIFIER_DOUBLE_QUOTED = 64] = `DOCTYPE_SYSTEM_IDENTIFIER_DOUBLE_QUOTED`, e[e.DOCTYPE_SYSTEM_IDENTIFIER_SINGLE_QUOTED = 65] = `DOCTYPE_SYSTEM_IDENTIFIER_SINGLE_QUOTED`, e[e.AFTER_DOCTYPE_SYSTEM_IDENTIFIER = 66] = `AFTER_DOCTYPE_SYSTEM_IDENTIFIER`, e[e.BOGUS_DOCTYPE = 67] = `BOGUS_DOCTYPE`, e[e.CDATA_SECTION = 68] = `CDATA_SECTION`, e[e.CDATA_SECTION_BRACKET = 69] = `CDATA_SECTION_BRACKET`, e[e.CDATA_SECTION_END = 70] = `CDATA_SECTION_END`, e[e.CHARACTER_REFERENCE = 71] = `CHARACTER_REFERENCE`, e[e.AMBIGUOUS_AMPERSAND = 72] = `AMBIGUOUS_AMPERSAND`;
})(DK ||= {});
var OK = {
  DATA: DK.DATA,
  RCDATA: DK.RCDATA,
  RAWTEXT: DK.RAWTEXT,
  SCRIPT_DATA: DK.SCRIPT_DATA,
  PLAINTEXT: DK.PLAINTEXT,
  CDATA_SECTION: DK.CDATA_SECTION
};
function szn(e) {
  return e >= Q.DIGIT_0 && e <= Q.DIGIT_9;
}

function kK(e) {
  return e >= Q.LATIN_CAPITAL_A && e <= Q.LATIN_CAPITAL_Z;
}

function czn(e) {
  return e >= Q.LATIN_SMALL_A && e <= Q.LATIN_SMALL_Z;
}

function AK(e) {
  return czn(e) || kK(e);
}

function lzn(e) {
  return AK(e) || szn(e);
}

function jK(e) {
  return e + 32;
}

function uzn(e) {
  return e === Q.SPACE || e === Q.LINE_FEED || e === Q.TABULATION || e === Q.FORM_FEED;
}

function dzn(e) {
  return uzn(e) || e === Q.SOLIDUS || e === Q.GREATER_THAN_SIGN;
}

function fzn(e) {
  return e === Q.NULL ? hK.nullCharacterReference : e > 1114111 ? hK.characterReferenceOutsideUnicodeRange : BRn(e) ? hK.surrogateCharacterReference : WRn(e) ? hK.noncharacterCharacterReference : URn(e) || e === Q.CARRIAGE_RETURN ? hK.controlCharacterReference : null;
}

var pzn = class {
  constructor(e, t) {
    this.options = e, this.handler = t, this.paused = false, this.inLoop = false, this.inForeignNode = false, this.lastStartTagName = ``, this.active = false, this.state = DK.DATA, this.returnState = DK.DATA, this.entityStartPos = 0, this.consumedAfterSnapshot = -1, this.currentCharacterToken = null, this.currentToken = null, this.currentAttr = {
      name: ``,
      value: ``
    }, this.preprocessor = new KRn(t), this.currentLocation = this.getCurrentLocation(-1), this.entityDecoder = new nzn(JRn, (e, t) => {
      this.preprocessor.pos = this.entityStartPos + t - 1, this._flushCodePointConsumedAsCharacterReference(e);
    }, t.onParseError ? {
      missingSemicolonAfterCharacterReference: () => {
        this._err(hK.missingSemicolonAfterCharacterReference, 1);
      },
      absenceOfDigitsInNumericCharacterReference: e => {
        this._err(hK.absenceOfDigitsInNumericCharacterReference, this.entityStartPos - this.preprocessor.pos + e);
      },
      validateNumericCharacterReference: e => {
        let t = fzn(e);
        t && this._err(t, 1);
      }
    } : void 0);
  }
  _err(e, t = 0) {
    var n, r;
    (r = (n = this.handler).onParseError) == null || r.call(n, this.preprocessor.getError(e, t));
  }
  getCurrentLocation(e) {
    return this.options.sourceCodeLocationInfo ? {
      startLine: this.preprocessor.line,
      startCol: this.preprocessor.col - e,
      startOffset: this.preprocessor.offset - e,
      endLine: -1,
      endCol: -1,
      endOffset: -1
    } : null;
  }
  _runParsingLoop() {
    if (!this.inLoop) {
      for (this.inLoop = true; this.active && !this.paused;) {
        this.consumedAfterSnapshot = 0;
        let e = this._consume();
        this._ensureHibernation() || this._callState(e);
      }
      this.inLoop = false;
    }
  }
  pause() {
    this.paused = true;
  }
  resume(e) {
    if (!this.paused) throw Error(`Parser was already resumed`);
    this.paused = false, this.inLoop || (this._runParsingLoop(), this.paused || e?.());
  }
  write(e, t, n) {
    this.active = true, this.preprocessor.write(e, t), this._runParsingLoop(), this.paused || n?.();
  }
  insertHtmlAtCurrentPos(e) {
    this.active = true, this.preprocessor.insertHtmlAtCurrentPos(e), this._runParsingLoop();
  }
  _ensureHibernation() {
    return this.preprocessor.endOfChunkHit ? (this.preprocessor.retreat(this.consumedAfterSnapshot), this.consumedAfterSnapshot = 0, this.active = false, true) : false;
  }
  _consume() {
    return this.consumedAfterSnapshot++, this.preprocessor.advance();
  }
  _advanceBy(e) {
    this.consumedAfterSnapshot += e;
    for (let t = 0; t < e; t++) this.preprocessor.advance();
  }
  _consumeSequenceIfMatch(e, t) {
    return this.preprocessor.startsWith(e, t) ? (this._advanceBy(e.length - 1), true) : false;
  }
  _createStartTagToken() {
    this.currentToken = {
      type: gK.START_TAG,
      tagName: ``,
      tagID: $.UNKNOWN,
      selfClosing: false,
      ackSelfClosing: false,
      attrs: [],
      location: this.getCurrentLocation(1)
    };
  }
  _createEndTagToken() {
    this.currentToken = {
      type: gK.END_TAG,
      tagName: ``,
      tagID: $.UNKNOWN,
      selfClosing: false,
      ackSelfClosing: false,
      attrs: [],
      location: this.getCurrentLocation(2)
    };
  }
  _createCommentToken(e) {
    this.currentToken = {
      type: gK.COMMENT,
      data: ``,
      location: this.getCurrentLocation(e)
    };
  }
  _createDoctypeToken(e) {
    this.currentToken = {
      type: gK.DOCTYPE,
      name: e,
      forceQuirks: false,
      publicId: null,
      systemId: null,
      location: this.currentLocation
    };
  }
  _createCharacterToken(e, t) {
    this.currentCharacterToken = {
      type: e,
      chars: t,
      location: this.currentLocation
    };
  }
  _createAttr(e) {
    this.currentAttr = {
      name: e,
      value: ``
    }, this.currentLocation = this.getCurrentLocation(0);
  }
  _leaveAttrName() {
    var e;
    let t = this.currentToken;
    if (qRn(t, this.currentAttr.name) === null) {
      if (t.attrs.push(this.currentAttr), t.location && this.currentLocation) {
        let n = (e = t.location).attrs ?? (e.attrs = Object.create(null));
        n[this.currentAttr.name] = this.currentLocation, this._leaveAttrValue();
      }
    } else this._err(hK.duplicateAttribute);
  }
  _leaveAttrValue() {
    this.currentLocation && (this.currentLocation.endLine = this.preprocessor.line, this.currentLocation.endCol = this.preprocessor.col, this.currentLocation.endOffset = this.preprocessor.offset);
  }
  prepareToken(e) {
    this._emitCurrentCharacterToken(e.location), this.currentToken = null, e.location && (e.location.endLine = this.preprocessor.line, e.location.endCol = this.preprocessor.col + 1, e.location.endOffset = this.preprocessor.offset + 1), this.currentLocation = this.getCurrentLocation(-1);
  }
  emitCurrentTagToken() {
    let e = this.currentToken;
    this.prepareToken(e), e.tagID = TK(e.tagName), e.type === gK.START_TAG ? (this.lastStartTagName = e.tagName, this.handler.onStartTag(e)) : (e.attrs.length > 0 && this._err(hK.endTagWithAttributes), e.selfClosing && this._err(hK.endTagWithTrailingSolidus), this.handler.onEndTag(e)), this.preprocessor.dropParsedChunk();
  }
  emitCurrentComment(e) {
    this.prepareToken(e), this.handler.onComment(e), this.preprocessor.dropParsedChunk();
  }
  emitCurrentDoctype(e) {
    this.prepareToken(e), this.handler.onDoctype(e), this.preprocessor.dropParsedChunk();
  }
  _emitCurrentCharacterToken(e) {
    if (this.currentCharacterToken) {
      switch (e && this.currentCharacterToken.location && (this.currentCharacterToken.location.endLine = e.startLine, this.currentCharacterToken.location.endCol = e.startCol, this.currentCharacterToken.location.endOffset = e.startOffset), this.currentCharacterToken.type) {
        case gK.CHARACTER:
          this.handler.onCharacter(this.currentCharacterToken);
          break;
        case gK.NULL_CHARACTER:
          this.handler.onNullCharacter(this.currentCharacterToken);
          break;
        case gK.WHITESPACE_CHARACTER:
          this.handler.onWhitespaceCharacter(this.currentCharacterToken);
      }
      this.currentCharacterToken = null;
    }
  }
  _emitEOFToken() {
    let e = this.getCurrentLocation(0);
    e && (e.endLine = e.startLine, e.endCol = e.startCol, e.endOffset = e.startOffset), this._emitCurrentCharacterToken(e), this.handler.onEof({
      type: gK.EOF,
      location: e
    }), this.active = false;
  }
  _appendCharToCurrentCharacterToken(e, t) {
    if (this.currentCharacterToken) {
      if (this.currentCharacterToken.type === e) {
        this.currentCharacterToken.chars += t;
        return;
      }
      this.currentLocation = this.getCurrentLocation(0), this._emitCurrentCharacterToken(this.currentLocation), this.preprocessor.dropParsedChunk();
    }
    this._createCharacterToken(e, t);
  }
  _emitCodePoint(e) {
    let t = uzn(e) ? gK.WHITESPACE_CHARACTER : e === Q.NULL ? gK.NULL_CHARACTER : gK.CHARACTER;
    this._appendCharToCurrentCharacterToken(t, String.fromCodePoint(e));
  }
  _emitChars(e) {
    this._appendCharToCurrentCharacterToken(gK.CHARACTER, e);
  }
  _startCharacterReference() {
    this.returnState = this.state, this.state = DK.CHARACTER_REFERENCE, this.entityStartPos = this.preprocessor.pos, this.entityDecoder.startEntity(this._isCharacterReferenceInAttribute() ? bK.Attribute : bK.Legacy);
  }
  _isCharacterReferenceInAttribute() {
    return this.returnState === DK.ATTRIBUTE_VALUE_DOUBLE_QUOTED || this.returnState === DK.ATTRIBUTE_VALUE_SINGLE_QUOTED || this.returnState === DK.ATTRIBUTE_VALUE_UNQUOTED;
  }
  _flushCodePointConsumedAsCharacterReference(e) {
    this._isCharacterReferenceInAttribute() ? this.currentAttr.value += String.fromCodePoint(e) : this._emitCodePoint(e);
  }
  _callState(e) {
    switch (this.state) {
      case DK.DATA:
        this._stateData(e);
        break;
      case DK.RCDATA:
        this._stateRcdata(e);
        break;
      case DK.RAWTEXT:
        this._stateRawtext(e);
        break;
      case DK.SCRIPT_DATA:
        this._stateScriptData(e);
        break;
      case DK.PLAINTEXT:
        this._statePlaintext(e);
        break;
      case DK.TAG_OPEN:
        this._stateTagOpen(e);
        break;
      case DK.END_TAG_OPEN:
        this._stateEndTagOpen(e);
        break;
      case DK.TAG_NAME:
        this._stateTagName(e);
        break;
      case DK.RCDATA_LESS_THAN_SIGN:
        this._stateRcdataLessThanSign(e);
        break;
      case DK.RCDATA_END_TAG_OPEN:
        this._stateRcdataEndTagOpen(e);
        break;
      case DK.RCDATA_END_TAG_NAME:
        this._stateRcdataEndTagName(e);
        break;
      case DK.RAWTEXT_LESS_THAN_SIGN:
        this._stateRawtextLessThanSign(e);
        break;
      case DK.RAWTEXT_END_TAG_OPEN:
        this._stateRawtextEndTagOpen(e);
        break;
      case DK.RAWTEXT_END_TAG_NAME:
        this._stateRawtextEndTagName(e);
        break;
      case DK.SCRIPT_DATA_LESS_THAN_SIGN:
        this._stateScriptDataLessThanSign(e);
        break;
      case DK.SCRIPT_DATA_END_TAG_OPEN:
        this._stateScriptDataEndTagOpen(e);
        break;
      case DK.SCRIPT_DATA_END_TAG_NAME:
        this._stateScriptDataEndTagName(e);
        break;
      case DK.SCRIPT_DATA_ESCAPE_START:
        this._stateScriptDataEscapeStart(e);
        break;
      case DK.SCRIPT_DATA_ESCAPE_START_DASH:
        this._stateScriptDataEscapeStartDash(e);
        break;
      case DK.SCRIPT_DATA_ESCAPED:
        this._stateScriptDataEscaped(e);
        break;
      case DK.SCRIPT_DATA_ESCAPED_DASH:
        this._stateScriptDataEscapedDash(e);
        break;
      case DK.SCRIPT_DATA_ESCAPED_DASH_DASH:
        this._stateScriptDataEscapedDashDash(e);
        break;
      case DK.SCRIPT_DATA_ESCAPED_LESS_THAN_SIGN:
        this._stateScriptDataEscapedLessThanSign(e);
        break;
      case DK.SCRIPT_DATA_ESCAPED_END_TAG_OPEN:
        this._stateScriptDataEscapedEndTagOpen(e);
        break;
      case DK.SCRIPT_DATA_ESCAPED_END_TAG_NAME:
        this._stateScriptDataEscapedEndTagName(e);
        break;
      case DK.SCRIPT_DATA_DOUBLE_ESCAPE_START:
        this._stateScriptDataDoubleEscapeStart(e);
        break;
      case DK.SCRIPT_DATA_DOUBLE_ESCAPED:
        this._stateScriptDataDoubleEscaped(e);
        break;
      case DK.SCRIPT_DATA_DOUBLE_ESCAPED_DASH:
        this._stateScriptDataDoubleEscapedDash(e);
        break;
      case DK.SCRIPT_DATA_DOUBLE_ESCAPED_DASH_DASH:
        this._stateScriptDataDoubleEscapedDashDash(e);
        break;
      case DK.SCRIPT_DATA_DOUBLE_ESCAPED_LESS_THAN_SIGN:
        this._stateScriptDataDoubleEscapedLessThanSign(e);
        break;
      case DK.SCRIPT_DATA_DOUBLE_ESCAPE_END:
        this._stateScriptDataDoubleEscapeEnd(e);
        break;
      case DK.BEFORE_ATTRIBUTE_NAME:
        this._stateBeforeAttributeName(e);
        break;
      case DK.ATTRIBUTE_NAME:
        this._stateAttributeName(e);
        break;
      case DK.AFTER_ATTRIBUTE_NAME:
        this._stateAfterAttributeName(e);
        break;
      case DK.BEFORE_ATTRIBUTE_VALUE:
        this._stateBeforeAttributeValue(e);
        break;
      case DK.ATTRIBUTE_VALUE_DOUBLE_QUOTED:
        this._stateAttributeValueDoubleQuoted(e);
        break;
      case DK.ATTRIBUTE_VALUE_SINGLE_QUOTED:
        this._stateAttributeValueSingleQuoted(e);
        break;
      case DK.ATTRIBUTE_VALUE_UNQUOTED:
        this._stateAttributeValueUnquoted(e);
        break;
      case DK.AFTER_ATTRIBUTE_VALUE_QUOTED:
        this._stateAfterAttributeValueQuoted(e);
        break;
      case DK.SELF_CLOSING_START_TAG:
        this._stateSelfClosingStartTag(e);
        break;
      case DK.BOGUS_COMMENT:
        this._stateBogusComment(e);
        break;
      case DK.MARKUP_DECLARATION_OPEN:
        this._stateMarkupDeclarationOpen(e);
        break;
      case DK.COMMENT_START:
        this._stateCommentStart(e);
        break;
      case DK.COMMENT_START_DASH:
        this._stateCommentStartDash(e);
        break;
      case DK.COMMENT:
        this._stateComment(e);
        break;
      case DK.COMMENT_LESS_THAN_SIGN:
        this._stateCommentLessThanSign(e);
        break;
      case DK.COMMENT_LESS_THAN_SIGN_BANG:
        this._stateCommentLessThanSignBang(e);
        break;
      case DK.COMMENT_LESS_THAN_SIGN_BANG_DASH:
        this._stateCommentLessThanSignBangDash(e);
        break;
      case DK.COMMENT_LESS_THAN_SIGN_BANG_DASH_DASH:
        this._stateCommentLessThanSignBangDashDash(e);
        break;
      case DK.COMMENT_END_DASH:
        this._stateCommentEndDash(e);
        break;
      case DK.COMMENT_END:
        this._stateCommentEnd(e);
        break;
      case DK.COMMENT_END_BANG:
        this._stateCommentEndBang(e);
        break;
      case DK.DOCTYPE:
        this._stateDoctype(e);
        break;
      case DK.BEFORE_DOCTYPE_NAME:
        this._stateBeforeDoctypeName(e);
        break;
      case DK.DOCTYPE_NAME:
        this._stateDoctypeName(e);
        break;
      case DK.AFTER_DOCTYPE_NAME:
        this._stateAfterDoctypeName(e);
        break;
      case DK.AFTER_DOCTYPE_PUBLIC_KEYWORD:
        this._stateAfterDoctypePublicKeyword(e);
        break;
      case DK.BEFORE_DOCTYPE_PUBLIC_IDENTIFIER:
        this._stateBeforeDoctypePublicIdentifier(e);
        break;
      case DK.DOCTYPE_PUBLIC_IDENTIFIER_DOUBLE_QUOTED:
        this._stateDoctypePublicIdentifierDoubleQuoted(e);
        break;
      case DK.DOCTYPE_PUBLIC_IDENTIFIER_SINGLE_QUOTED:
        this._stateDoctypePublicIdentifierSingleQuoted(e);
        break;
      case DK.AFTER_DOCTYPE_PUBLIC_IDENTIFIER:
        this._stateAfterDoctypePublicIdentifier(e);
        break;
      case DK.BETWEEN_DOCTYPE_PUBLIC_AND_SYSTEM_IDENTIFIERS:
        this._stateBetweenDoctypePublicAndSystemIdentifiers(e);
        break;
      case DK.AFTER_DOCTYPE_SYSTEM_KEYWORD:
        this._stateAfterDoctypeSystemKeyword(e);
        break;
      case DK.BEFORE_DOCTYPE_SYSTEM_IDENTIFIER:
        this._stateBeforeDoctypeSystemIdentifier(e);
        break;
      case DK.DOCTYPE_SYSTEM_IDENTIFIER_DOUBLE_QUOTED:
        this._stateDoctypeSystemIdentifierDoubleQuoted(e);
        break;
      case DK.DOCTYPE_SYSTEM_IDENTIFIER_SINGLE_QUOTED:
        this._stateDoctypeSystemIdentifierSingleQuoted(e);
        break;
      case DK.AFTER_DOCTYPE_SYSTEM_IDENTIFIER:
        this._stateAfterDoctypeSystemIdentifier(e);
        break;
      case DK.BOGUS_DOCTYPE:
        this._stateBogusDoctype(e);
        break;
      case DK.CDATA_SECTION:
        this._stateCdataSection(e);
        break;
      case DK.CDATA_SECTION_BRACKET:
        this._stateCdataSectionBracket(e);
        break;
      case DK.CDATA_SECTION_END:
        this._stateCdataSectionEnd(e);
        break;
      case DK.CHARACTER_REFERENCE:
        this._stateCharacterReference();
        break;
      case DK.AMBIGUOUS_AMPERSAND:
        this._stateAmbiguousAmpersand(e);
        break;
      default:
        throw Error(`Unknown state`);
    }
  }
  _stateData(e) {
    switch (e) {
      case Q.LESS_THAN_SIGN:
        this.state = DK.TAG_OPEN;
        break;
      case Q.AMPERSAND:
        this._startCharacterReference();
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this._emitCodePoint(e);
        break;
      case Q.EOF:
        this._emitEOFToken();
        break;
      default:
        this._emitCodePoint(e);
    }
  }
  _stateRcdata(e) {
    switch (e) {
      case Q.AMPERSAND:
        this._startCharacterReference();
        break;
      case Q.LESS_THAN_SIGN:
        this.state = DK.RCDATA_LESS_THAN_SIGN;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this._emitChars(`�`);
        break;
      case Q.EOF:
        this._emitEOFToken();
        break;
      default:
        this._emitCodePoint(e);
    }
  }
  _stateRawtext(e) {
    switch (e) {
      case Q.LESS_THAN_SIGN:
        this.state = DK.RAWTEXT_LESS_THAN_SIGN;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this._emitChars(`�`);
        break;
      case Q.EOF:
        this._emitEOFToken();
        break;
      default:
        this._emitCodePoint(e);
    }
  }
  _stateScriptData(e) {
    switch (e) {
      case Q.LESS_THAN_SIGN:
        this.state = DK.SCRIPT_DATA_LESS_THAN_SIGN;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this._emitChars(`�`);
        break;
      case Q.EOF:
        this._emitEOFToken();
        break;
      default:
        this._emitCodePoint(e);
    }
  }
  _statePlaintext(e) {
    switch (e) {
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this._emitChars(`�`);
        break;
      case Q.EOF:
        this._emitEOFToken();
        break;
      default:
        this._emitCodePoint(e);
    }
  }
  _stateTagOpen(e) {
    if (AK(e)) this._createStartTagToken(), this.state = DK.TAG_NAME, this._stateTagName(e);else switch (e) {
      case Q.EXCLAMATION_MARK:
        this.state = DK.MARKUP_DECLARATION_OPEN;
        break;
      case Q.SOLIDUS:
        this.state = DK.END_TAG_OPEN;
        break;
      case Q.QUESTION_MARK:
        this._err(hK.unexpectedQuestionMarkInsteadOfTagName), this._createCommentToken(1), this.state = DK.BOGUS_COMMENT, this._stateBogusComment(e);
        break;
      case Q.EOF:
        this._err(hK.eofBeforeTagName), this._emitChars(`<`), this._emitEOFToken();
        break;
      default:
        this._err(hK.invalidFirstCharacterOfTagName), this._emitChars(`<`), this.state = DK.DATA, this._stateData(e);
    }
  }
  _stateEndTagOpen(e) {
    if (AK(e)) this._createEndTagToken(), this.state = DK.TAG_NAME, this._stateTagName(e);else switch (e) {
      case Q.GREATER_THAN_SIGN:
        this._err(hK.missingEndTagName), this.state = DK.DATA;
        break;
      case Q.EOF:
        this._err(hK.eofBeforeTagName), this._emitChars(`</`), this._emitEOFToken();
        break;
      default:
        this._err(hK.invalidFirstCharacterOfTagName), this._createCommentToken(2), this.state = DK.BOGUS_COMMENT, this._stateBogusComment(e);
    }
  }
  _stateTagName(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        this.state = DK.BEFORE_ATTRIBUTE_NAME;
        break;
      case Q.SOLIDUS:
        this.state = DK.SELF_CLOSING_START_TAG;
        break;
      case Q.GREATER_THAN_SIGN:
        this.state = DK.DATA, this.emitCurrentTagToken();
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), t.tagName += `�`;
        break;
      case Q.EOF:
        this._err(hK.eofInTag), this._emitEOFToken();
        break;
      default:
        t.tagName += String.fromCodePoint(kK(e) ? jK(e) : e);
    }
  }
  _stateRcdataLessThanSign(e) {
    e === Q.SOLIDUS ? this.state = DK.RCDATA_END_TAG_OPEN : (this._emitChars(`<`), this.state = DK.RCDATA, this._stateRcdata(e));
  }
  _stateRcdataEndTagOpen(e) {
    AK(e) ? (this.state = DK.RCDATA_END_TAG_NAME, this._stateRcdataEndTagName(e)) : (this._emitChars(`</`), this.state = DK.RCDATA, this._stateRcdata(e));
  }
  handleSpecialEndTag(e) {
    if (!this.preprocessor.startsWith(this.lastStartTagName, false)) return !this._ensureHibernation();
    this._createEndTagToken();
    let t = this.currentToken;
    switch (t.tagName = this.lastStartTagName, this.preprocessor.peek(this.lastStartTagName.length)) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        return this._advanceBy(this.lastStartTagName.length), this.state = DK.BEFORE_ATTRIBUTE_NAME, false;
      case Q.SOLIDUS:
        return this._advanceBy(this.lastStartTagName.length), this.state = DK.SELF_CLOSING_START_TAG, false;
      case Q.GREATER_THAN_SIGN:
        return this._advanceBy(this.lastStartTagName.length), this.emitCurrentTagToken(), this.state = DK.DATA, false;
      default:
        return !this._ensureHibernation();
    }
  }
  _stateRcdataEndTagName(e) {
    this.handleSpecialEndTag(e) && (this._emitChars(`</`), this.state = DK.RCDATA, this._stateRcdata(e));
  }
  _stateRawtextLessThanSign(e) {
    e === Q.SOLIDUS ? this.state = DK.RAWTEXT_END_TAG_OPEN : (this._emitChars(`<`), this.state = DK.RAWTEXT, this._stateRawtext(e));
  }
  _stateRawtextEndTagOpen(e) {
    AK(e) ? (this.state = DK.RAWTEXT_END_TAG_NAME, this._stateRawtextEndTagName(e)) : (this._emitChars(`</`), this.state = DK.RAWTEXT, this._stateRawtext(e));
  }
  _stateRawtextEndTagName(e) {
    this.handleSpecialEndTag(e) && (this._emitChars(`</`), this.state = DK.RAWTEXT, this._stateRawtext(e));
  }
  _stateScriptDataLessThanSign(e) {
    switch (e) {
      case Q.SOLIDUS:
        this.state = DK.SCRIPT_DATA_END_TAG_OPEN;
        break;
      case Q.EXCLAMATION_MARK:
        this.state = DK.SCRIPT_DATA_ESCAPE_START, this._emitChars(`<!`);
        break;
      default:
        this._emitChars(`<`), this.state = DK.SCRIPT_DATA, this._stateScriptData(e);
    }
  }
  _stateScriptDataEndTagOpen(e) {
    AK(e) ? (this.state = DK.SCRIPT_DATA_END_TAG_NAME, this._stateScriptDataEndTagName(e)) : (this._emitChars(`</`), this.state = DK.SCRIPT_DATA, this._stateScriptData(e));
  }
  _stateScriptDataEndTagName(e) {
    this.handleSpecialEndTag(e) && (this._emitChars(`</`), this.state = DK.SCRIPT_DATA, this._stateScriptData(e));
  }
  _stateScriptDataEscapeStart(e) {
    e === Q.HYPHEN_MINUS ? (this.state = DK.SCRIPT_DATA_ESCAPE_START_DASH, this._emitChars(`-`)) : (this.state = DK.SCRIPT_DATA, this._stateScriptData(e));
  }
  _stateScriptDataEscapeStartDash(e) {
    e === Q.HYPHEN_MINUS ? (this.state = DK.SCRIPT_DATA_ESCAPED_DASH_DASH, this._emitChars(`-`)) : (this.state = DK.SCRIPT_DATA, this._stateScriptData(e));
  }
  _stateScriptDataEscaped(e) {
    switch (e) {
      case Q.HYPHEN_MINUS:
        this.state = DK.SCRIPT_DATA_ESCAPED_DASH, this._emitChars(`-`);
        break;
      case Q.LESS_THAN_SIGN:
        this.state = DK.SCRIPT_DATA_ESCAPED_LESS_THAN_SIGN;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this._emitChars(`�`);
        break;
      case Q.EOF:
        this._err(hK.eofInScriptHtmlCommentLikeText), this._emitEOFToken();
        break;
      default:
        this._emitCodePoint(e);
    }
  }
  _stateScriptDataEscapedDash(e) {
    switch (e) {
      case Q.HYPHEN_MINUS:
        this.state = DK.SCRIPT_DATA_ESCAPED_DASH_DASH, this._emitChars(`-`);
        break;
      case Q.LESS_THAN_SIGN:
        this.state = DK.SCRIPT_DATA_ESCAPED_LESS_THAN_SIGN;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this.state = DK.SCRIPT_DATA_ESCAPED, this._emitChars(`�`);
        break;
      case Q.EOF:
        this._err(hK.eofInScriptHtmlCommentLikeText), this._emitEOFToken();
        break;
      default:
        this.state = DK.SCRIPT_DATA_ESCAPED, this._emitCodePoint(e);
    }
  }
  _stateScriptDataEscapedDashDash(e) {
    switch (e) {
      case Q.HYPHEN_MINUS:
        this._emitChars(`-`);
        break;
      case Q.LESS_THAN_SIGN:
        this.state = DK.SCRIPT_DATA_ESCAPED_LESS_THAN_SIGN;
        break;
      case Q.GREATER_THAN_SIGN:
        this.state = DK.SCRIPT_DATA, this._emitChars(`>`);
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this.state = DK.SCRIPT_DATA_ESCAPED, this._emitChars(`�`);
        break;
      case Q.EOF:
        this._err(hK.eofInScriptHtmlCommentLikeText), this._emitEOFToken();
        break;
      default:
        this.state = DK.SCRIPT_DATA_ESCAPED, this._emitCodePoint(e);
    }
  }
  _stateScriptDataEscapedLessThanSign(e) {
    e === Q.SOLIDUS ? this.state = DK.SCRIPT_DATA_ESCAPED_END_TAG_OPEN : AK(e) ? (this._emitChars(`<`), this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPE_START, this._stateScriptDataDoubleEscapeStart(e)) : (this._emitChars(`<`), this.state = DK.SCRIPT_DATA_ESCAPED, this._stateScriptDataEscaped(e));
  }
  _stateScriptDataEscapedEndTagOpen(e) {
    AK(e) ? (this.state = DK.SCRIPT_DATA_ESCAPED_END_TAG_NAME, this._stateScriptDataEscapedEndTagName(e)) : (this._emitChars(`</`), this.state = DK.SCRIPT_DATA_ESCAPED, this._stateScriptDataEscaped(e));
  }
  _stateScriptDataEscapedEndTagName(e) {
    this.handleSpecialEndTag(e) && (this._emitChars(`</`), this.state = DK.SCRIPT_DATA_ESCAPED, this._stateScriptDataEscaped(e));
  }
  _stateScriptDataDoubleEscapeStart(e) {
    if (this.preprocessor.startsWith(mK.SCRIPT, false) && dzn(this.preprocessor.peek(mK.SCRIPT.length))) {
      this._emitCodePoint(e);
      for (let e = 0; e < mK.SCRIPT.length; e++) this._emitCodePoint(this._consume());
      this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED;
    } else this._ensureHibernation() || (this.state = DK.SCRIPT_DATA_ESCAPED, this._stateScriptDataEscaped(e));
  }
  _stateScriptDataDoubleEscaped(e) {
    switch (e) {
      case Q.HYPHEN_MINUS:
        this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED_DASH, this._emitChars(`-`);
        break;
      case Q.LESS_THAN_SIGN:
        this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED_LESS_THAN_SIGN, this._emitChars(`<`);
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this._emitChars(`�`);
        break;
      case Q.EOF:
        this._err(hK.eofInScriptHtmlCommentLikeText), this._emitEOFToken();
        break;
      default:
        this._emitCodePoint(e);
    }
  }
  _stateScriptDataDoubleEscapedDash(e) {
    switch (e) {
      case Q.HYPHEN_MINUS:
        this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED_DASH_DASH, this._emitChars(`-`);
        break;
      case Q.LESS_THAN_SIGN:
        this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED_LESS_THAN_SIGN, this._emitChars(`<`);
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED, this._emitChars(`�`);
        break;
      case Q.EOF:
        this._err(hK.eofInScriptHtmlCommentLikeText), this._emitEOFToken();
        break;
      default:
        this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED, this._emitCodePoint(e);
    }
  }
  _stateScriptDataDoubleEscapedDashDash(e) {
    switch (e) {
      case Q.HYPHEN_MINUS:
        this._emitChars(`-`);
        break;
      case Q.LESS_THAN_SIGN:
        this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED_LESS_THAN_SIGN, this._emitChars(`<`);
        break;
      case Q.GREATER_THAN_SIGN:
        this.state = DK.SCRIPT_DATA, this._emitChars(`>`);
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED, this._emitChars(`�`);
        break;
      case Q.EOF:
        this._err(hK.eofInScriptHtmlCommentLikeText), this._emitEOFToken();
        break;
      default:
        this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED, this._emitCodePoint(e);
    }
  }
  _stateScriptDataDoubleEscapedLessThanSign(e) {
    e === Q.SOLIDUS ? (this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPE_END, this._emitChars(`/`)) : (this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED, this._stateScriptDataDoubleEscaped(e));
  }
  _stateScriptDataDoubleEscapeEnd(e) {
    if (this.preprocessor.startsWith(mK.SCRIPT, false) && dzn(this.preprocessor.peek(mK.SCRIPT.length))) {
      this._emitCodePoint(e);
      for (let e = 0; e < mK.SCRIPT.length; e++) this._emitCodePoint(this._consume());
      this.state = DK.SCRIPT_DATA_ESCAPED;
    } else this._ensureHibernation() || (this.state = DK.SCRIPT_DATA_DOUBLE_ESCAPED, this._stateScriptDataDoubleEscaped(e));
  }
  _stateBeforeAttributeName(e) {
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        break;
      case Q.SOLIDUS:
      case Q.GREATER_THAN_SIGN:
      case Q.EOF:
        this.state = DK.AFTER_ATTRIBUTE_NAME, this._stateAfterAttributeName(e);
        break;
      case Q.EQUALS_SIGN:
        this._err(hK.unexpectedEqualsSignBeforeAttributeName), this._createAttr(`=`), this.state = DK.ATTRIBUTE_NAME;
        break;
      default:
        this._createAttr(``), this.state = DK.ATTRIBUTE_NAME, this._stateAttributeName(e);
    }
  }
  _stateAttributeName(e) {
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
      case Q.SOLIDUS:
      case Q.GREATER_THAN_SIGN:
      case Q.EOF:
        this._leaveAttrName(), this.state = DK.AFTER_ATTRIBUTE_NAME, this._stateAfterAttributeName(e);
        break;
      case Q.EQUALS_SIGN:
        this._leaveAttrName(), this.state = DK.BEFORE_ATTRIBUTE_VALUE;
        break;
      case Q.QUOTATION_MARK:
      case Q.APOSTROPHE:
      case Q.LESS_THAN_SIGN:
        this._err(hK.unexpectedCharacterInAttributeName), this.currentAttr.name += String.fromCodePoint(e);
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this.currentAttr.name += `�`;
        break;
      default:
        this.currentAttr.name += String.fromCodePoint(kK(e) ? jK(e) : e);
    }
  }
  _stateAfterAttributeName(e) {
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        break;
      case Q.SOLIDUS:
        this.state = DK.SELF_CLOSING_START_TAG;
        break;
      case Q.EQUALS_SIGN:
        this.state = DK.BEFORE_ATTRIBUTE_VALUE;
        break;
      case Q.GREATER_THAN_SIGN:
        this.state = DK.DATA, this.emitCurrentTagToken();
        break;
      case Q.EOF:
        this._err(hK.eofInTag), this._emitEOFToken();
        break;
      default:
        this._createAttr(``), this.state = DK.ATTRIBUTE_NAME, this._stateAttributeName(e);
    }
  }
  _stateBeforeAttributeValue(e) {
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        break;
      case Q.QUOTATION_MARK:
        this.state = DK.ATTRIBUTE_VALUE_DOUBLE_QUOTED;
        break;
      case Q.APOSTROPHE:
        this.state = DK.ATTRIBUTE_VALUE_SINGLE_QUOTED;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.missingAttributeValue), this.state = DK.DATA, this.emitCurrentTagToken();
        break;
      default:
        this.state = DK.ATTRIBUTE_VALUE_UNQUOTED, this._stateAttributeValueUnquoted(e);
    }
  }
  _stateAttributeValueDoubleQuoted(e) {
    switch (e) {
      case Q.QUOTATION_MARK:
        this.state = DK.AFTER_ATTRIBUTE_VALUE_QUOTED;
        break;
      case Q.AMPERSAND:
        this._startCharacterReference();
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this.currentAttr.value += `�`;
        break;
      case Q.EOF:
        this._err(hK.eofInTag), this._emitEOFToken();
        break;
      default:
        this.currentAttr.value += String.fromCodePoint(e);
    }
  }
  _stateAttributeValueSingleQuoted(e) {
    switch (e) {
      case Q.APOSTROPHE:
        this.state = DK.AFTER_ATTRIBUTE_VALUE_QUOTED;
        break;
      case Q.AMPERSAND:
        this._startCharacterReference();
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this.currentAttr.value += `�`;
        break;
      case Q.EOF:
        this._err(hK.eofInTag), this._emitEOFToken();
        break;
      default:
        this.currentAttr.value += String.fromCodePoint(e);
    }
  }
  _stateAttributeValueUnquoted(e) {
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        this._leaveAttrValue(), this.state = DK.BEFORE_ATTRIBUTE_NAME;
        break;
      case Q.AMPERSAND:
        this._startCharacterReference();
        break;
      case Q.GREATER_THAN_SIGN:
        this._leaveAttrValue(), this.state = DK.DATA, this.emitCurrentTagToken();
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this.currentAttr.value += `�`;
        break;
      case Q.QUOTATION_MARK:
      case Q.APOSTROPHE:
      case Q.LESS_THAN_SIGN:
      case Q.EQUALS_SIGN:
      case Q.GRAVE_ACCENT:
        this._err(hK.unexpectedCharacterInUnquotedAttributeValue), this.currentAttr.value += String.fromCodePoint(e);
        break;
      case Q.EOF:
        this._err(hK.eofInTag), this._emitEOFToken();
        break;
      default:
        this.currentAttr.value += String.fromCodePoint(e);
    }
  }
  _stateAfterAttributeValueQuoted(e) {
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        this._leaveAttrValue(), this.state = DK.BEFORE_ATTRIBUTE_NAME;
        break;
      case Q.SOLIDUS:
        this._leaveAttrValue(), this.state = DK.SELF_CLOSING_START_TAG;
        break;
      case Q.GREATER_THAN_SIGN:
        this._leaveAttrValue(), this.state = DK.DATA, this.emitCurrentTagToken();
        break;
      case Q.EOF:
        this._err(hK.eofInTag), this._emitEOFToken();
        break;
      default:
        this._err(hK.missingWhitespaceBetweenAttributes), this.state = DK.BEFORE_ATTRIBUTE_NAME, this._stateBeforeAttributeName(e);
    }
  }
  _stateSelfClosingStartTag(e) {
    switch (e) {
      case Q.GREATER_THAN_SIGN:
        {
          let e = this.currentToken;
          e.selfClosing = true, this.state = DK.DATA, this.emitCurrentTagToken();
          break;
        }
      case Q.EOF:
        this._err(hK.eofInTag), this._emitEOFToken();
        break;
      default:
        this._err(hK.unexpectedSolidusInTag), this.state = DK.BEFORE_ATTRIBUTE_NAME, this._stateBeforeAttributeName(e);
    }
  }
  _stateBogusComment(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.GREATER_THAN_SIGN:
        this.state = DK.DATA, this.emitCurrentComment(t);
        break;
      case Q.EOF:
        this.emitCurrentComment(t), this._emitEOFToken();
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), t.data += `�`;
        break;
      default:
        t.data += String.fromCodePoint(e);
    }
  }
  _stateMarkupDeclarationOpen(e) {
    this._consumeSequenceIfMatch(mK.DASH_DASH, true) ? (this._createCommentToken(mK.DASH_DASH.length + 1), this.state = DK.COMMENT_START) : this._consumeSequenceIfMatch(mK.DOCTYPE, false) ? (this.currentLocation = this.getCurrentLocation(mK.DOCTYPE.length + 1), this.state = DK.DOCTYPE) : this._consumeSequenceIfMatch(mK.CDATA_START, true) ? this.inForeignNode ? this.state = DK.CDATA_SECTION : (this._err(hK.cdataInHtmlContent), this._createCommentToken(mK.CDATA_START.length + 1), this.currentToken.data = `[CDATA[`, this.state = DK.BOGUS_COMMENT) : this._ensureHibernation() || (this._err(hK.incorrectlyOpenedComment), this._createCommentToken(2), this.state = DK.BOGUS_COMMENT, this._stateBogusComment(e));
  }
  _stateCommentStart(e) {
    switch (e) {
      case Q.HYPHEN_MINUS:
        this.state = DK.COMMENT_START_DASH;
        break;
      case Q.GREATER_THAN_SIGN:
        {
          this._err(hK.abruptClosingOfEmptyComment), this.state = DK.DATA;
          let e = this.currentToken;
          this.emitCurrentComment(e);
          break;
        }
      default:
        this.state = DK.COMMENT, this._stateComment(e);
    }
  }
  _stateCommentStartDash(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.HYPHEN_MINUS:
        this.state = DK.COMMENT_END;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.abruptClosingOfEmptyComment), this.state = DK.DATA, this.emitCurrentComment(t);
        break;
      case Q.EOF:
        this._err(hK.eofInComment), this.emitCurrentComment(t), this._emitEOFToken();
        break;
      default:
        t.data += `-`, this.state = DK.COMMENT, this._stateComment(e);
    }
  }
  _stateComment(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.HYPHEN_MINUS:
        this.state = DK.COMMENT_END_DASH;
        break;
      case Q.LESS_THAN_SIGN:
        t.data += `<`, this.state = DK.COMMENT_LESS_THAN_SIGN;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), t.data += `�`;
        break;
      case Q.EOF:
        this._err(hK.eofInComment), this.emitCurrentComment(t), this._emitEOFToken();
        break;
      default:
        t.data += String.fromCodePoint(e);
    }
  }
  _stateCommentLessThanSign(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.EXCLAMATION_MARK:
        t.data += `!`, this.state = DK.COMMENT_LESS_THAN_SIGN_BANG;
        break;
      case Q.LESS_THAN_SIGN:
        t.data += `<`;
        break;
      default:
        this.state = DK.COMMENT, this._stateComment(e);
    }
  }
  _stateCommentLessThanSignBang(e) {
    e === Q.HYPHEN_MINUS ? this.state = DK.COMMENT_LESS_THAN_SIGN_BANG_DASH : (this.state = DK.COMMENT, this._stateComment(e));
  }
  _stateCommentLessThanSignBangDash(e) {
    e === Q.HYPHEN_MINUS ? this.state = DK.COMMENT_LESS_THAN_SIGN_BANG_DASH_DASH : (this.state = DK.COMMENT_END_DASH, this._stateCommentEndDash(e));
  }
  _stateCommentLessThanSignBangDashDash(e) {
    e !== Q.GREATER_THAN_SIGN && e !== Q.EOF && this._err(hK.nestedComment), this.state = DK.COMMENT_END, this._stateCommentEnd(e);
  }
  _stateCommentEndDash(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.HYPHEN_MINUS:
        this.state = DK.COMMENT_END;
        break;
      case Q.EOF:
        this._err(hK.eofInComment), this.emitCurrentComment(t), this._emitEOFToken();
        break;
      default:
        t.data += `-`, this.state = DK.COMMENT, this._stateComment(e);
    }
  }
  _stateCommentEnd(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.GREATER_THAN_SIGN:
        this.state = DK.DATA, this.emitCurrentComment(t);
        break;
      case Q.EXCLAMATION_MARK:
        this.state = DK.COMMENT_END_BANG;
        break;
      case Q.HYPHEN_MINUS:
        t.data += `-`;
        break;
      case Q.EOF:
        this._err(hK.eofInComment), this.emitCurrentComment(t), this._emitEOFToken();
        break;
      default:
        t.data += `--`, this.state = DK.COMMENT, this._stateComment(e);
    }
  }
  _stateCommentEndBang(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.HYPHEN_MINUS:
        t.data += `--!`, this.state = DK.COMMENT_END_DASH;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.incorrectlyClosedComment), this.state = DK.DATA, this.emitCurrentComment(t);
        break;
      case Q.EOF:
        this._err(hK.eofInComment), this.emitCurrentComment(t), this._emitEOFToken();
        break;
      default:
        t.data += `--!`, this.state = DK.COMMENT, this._stateComment(e);
    }
  }
  _stateDoctype(e) {
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        this.state = DK.BEFORE_DOCTYPE_NAME;
        break;
      case Q.GREATER_THAN_SIGN:
        this.state = DK.BEFORE_DOCTYPE_NAME, this._stateBeforeDoctypeName(e);
        break;
      case Q.EOF:
        {
          this._err(hK.eofInDoctype), this._createDoctypeToken(null);
          let e = this.currentToken;
          e.forceQuirks = true, this.emitCurrentDoctype(e), this._emitEOFToken();
          break;
        }
      default:
        this._err(hK.missingWhitespaceBeforeDoctypeName), this.state = DK.BEFORE_DOCTYPE_NAME, this._stateBeforeDoctypeName(e);
    }
  }
  _stateBeforeDoctypeName(e) {
    if (kK(e)) this._createDoctypeToken(String.fromCharCode(jK(e))), this.state = DK.DOCTYPE_NAME;else switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), this._createDoctypeToken(`�`), this.state = DK.DOCTYPE_NAME;
        break;
      case Q.GREATER_THAN_SIGN:
        {
          this._err(hK.missingDoctypeName), this._createDoctypeToken(null);
          let e = this.currentToken;
          e.forceQuirks = true, this.emitCurrentDoctype(e), this.state = DK.DATA;
          break;
        }
      case Q.EOF:
        {
          this._err(hK.eofInDoctype), this._createDoctypeToken(null);
          let e = this.currentToken;
          e.forceQuirks = true, this.emitCurrentDoctype(e), this._emitEOFToken();
          break;
        }
      default:
        this._createDoctypeToken(String.fromCodePoint(e)), this.state = DK.DOCTYPE_NAME;
    }
  }
  _stateDoctypeName(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        this.state = DK.AFTER_DOCTYPE_NAME;
        break;
      case Q.GREATER_THAN_SIGN:
        this.state = DK.DATA, this.emitCurrentDoctype(t);
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), t.name += `�`;
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        t.name += String.fromCodePoint(kK(e) ? jK(e) : e);
    }
  }
  _stateAfterDoctypeName(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        break;
      case Q.GREATER_THAN_SIGN:
        this.state = DK.DATA, this.emitCurrentDoctype(t);
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        this._consumeSequenceIfMatch(mK.PUBLIC, false) ? this.state = DK.AFTER_DOCTYPE_PUBLIC_KEYWORD : this._consumeSequenceIfMatch(mK.SYSTEM, false) ? this.state = DK.AFTER_DOCTYPE_SYSTEM_KEYWORD : this._ensureHibernation() || (this._err(hK.invalidCharacterSequenceAfterDoctypeName), t.forceQuirks = true, this.state = DK.BOGUS_DOCTYPE, this._stateBogusDoctype(e));
    }
  }
  _stateAfterDoctypePublicKeyword(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        this.state = DK.BEFORE_DOCTYPE_PUBLIC_IDENTIFIER;
        break;
      case Q.QUOTATION_MARK:
        this._err(hK.missingWhitespaceAfterDoctypePublicKeyword), t.publicId = ``, this.state = DK.DOCTYPE_PUBLIC_IDENTIFIER_DOUBLE_QUOTED;
        break;
      case Q.APOSTROPHE:
        this._err(hK.missingWhitespaceAfterDoctypePublicKeyword), t.publicId = ``, this.state = DK.DOCTYPE_PUBLIC_IDENTIFIER_SINGLE_QUOTED;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.missingDoctypePublicIdentifier), t.forceQuirks = true, this.state = DK.DATA, this.emitCurrentDoctype(t);
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        this._err(hK.missingQuoteBeforeDoctypePublicIdentifier), t.forceQuirks = true, this.state = DK.BOGUS_DOCTYPE, this._stateBogusDoctype(e);
    }
  }
  _stateBeforeDoctypePublicIdentifier(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        break;
      case Q.QUOTATION_MARK:
        t.publicId = ``, this.state = DK.DOCTYPE_PUBLIC_IDENTIFIER_DOUBLE_QUOTED;
        break;
      case Q.APOSTROPHE:
        t.publicId = ``, this.state = DK.DOCTYPE_PUBLIC_IDENTIFIER_SINGLE_QUOTED;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.missingDoctypePublicIdentifier), t.forceQuirks = true, this.state = DK.DATA, this.emitCurrentDoctype(t);
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        this._err(hK.missingQuoteBeforeDoctypePublicIdentifier), t.forceQuirks = true, this.state = DK.BOGUS_DOCTYPE, this._stateBogusDoctype(e);
    }
  }
  _stateDoctypePublicIdentifierDoubleQuoted(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.QUOTATION_MARK:
        this.state = DK.AFTER_DOCTYPE_PUBLIC_IDENTIFIER;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), t.publicId += `�`;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.abruptDoctypePublicIdentifier), t.forceQuirks = true, this.emitCurrentDoctype(t), this.state = DK.DATA;
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        t.publicId += String.fromCodePoint(e);
    }
  }
  _stateDoctypePublicIdentifierSingleQuoted(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.APOSTROPHE:
        this.state = DK.AFTER_DOCTYPE_PUBLIC_IDENTIFIER;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), t.publicId += `�`;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.abruptDoctypePublicIdentifier), t.forceQuirks = true, this.emitCurrentDoctype(t), this.state = DK.DATA;
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        t.publicId += String.fromCodePoint(e);
    }
  }
  _stateAfterDoctypePublicIdentifier(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        this.state = DK.BETWEEN_DOCTYPE_PUBLIC_AND_SYSTEM_IDENTIFIERS;
        break;
      case Q.GREATER_THAN_SIGN:
        this.state = DK.DATA, this.emitCurrentDoctype(t);
        break;
      case Q.QUOTATION_MARK:
        this._err(hK.missingWhitespaceBetweenDoctypePublicAndSystemIdentifiers), t.systemId = ``, this.state = DK.DOCTYPE_SYSTEM_IDENTIFIER_DOUBLE_QUOTED;
        break;
      case Q.APOSTROPHE:
        this._err(hK.missingWhitespaceBetweenDoctypePublicAndSystemIdentifiers), t.systemId = ``, this.state = DK.DOCTYPE_SYSTEM_IDENTIFIER_SINGLE_QUOTED;
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        this._err(hK.missingQuoteBeforeDoctypeSystemIdentifier), t.forceQuirks = true, this.state = DK.BOGUS_DOCTYPE, this._stateBogusDoctype(e);
    }
  }
  _stateBetweenDoctypePublicAndSystemIdentifiers(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        break;
      case Q.GREATER_THAN_SIGN:
        this.emitCurrentDoctype(t), this.state = DK.DATA;
        break;
      case Q.QUOTATION_MARK:
        t.systemId = ``, this.state = DK.DOCTYPE_SYSTEM_IDENTIFIER_DOUBLE_QUOTED;
        break;
      case Q.APOSTROPHE:
        t.systemId = ``, this.state = DK.DOCTYPE_SYSTEM_IDENTIFIER_SINGLE_QUOTED;
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        this._err(hK.missingQuoteBeforeDoctypeSystemIdentifier), t.forceQuirks = true, this.state = DK.BOGUS_DOCTYPE, this._stateBogusDoctype(e);
    }
  }
  _stateAfterDoctypeSystemKeyword(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        this.state = DK.BEFORE_DOCTYPE_SYSTEM_IDENTIFIER;
        break;
      case Q.QUOTATION_MARK:
        this._err(hK.missingWhitespaceAfterDoctypeSystemKeyword), t.systemId = ``, this.state = DK.DOCTYPE_SYSTEM_IDENTIFIER_DOUBLE_QUOTED;
        break;
      case Q.APOSTROPHE:
        this._err(hK.missingWhitespaceAfterDoctypeSystemKeyword), t.systemId = ``, this.state = DK.DOCTYPE_SYSTEM_IDENTIFIER_SINGLE_QUOTED;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.missingDoctypeSystemIdentifier), t.forceQuirks = true, this.state = DK.DATA, this.emitCurrentDoctype(t);
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        this._err(hK.missingQuoteBeforeDoctypeSystemIdentifier), t.forceQuirks = true, this.state = DK.BOGUS_DOCTYPE, this._stateBogusDoctype(e);
    }
  }
  _stateBeforeDoctypeSystemIdentifier(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        break;
      case Q.QUOTATION_MARK:
        t.systemId = ``, this.state = DK.DOCTYPE_SYSTEM_IDENTIFIER_DOUBLE_QUOTED;
        break;
      case Q.APOSTROPHE:
        t.systemId = ``, this.state = DK.DOCTYPE_SYSTEM_IDENTIFIER_SINGLE_QUOTED;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.missingDoctypeSystemIdentifier), t.forceQuirks = true, this.state = DK.DATA, this.emitCurrentDoctype(t);
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        this._err(hK.missingQuoteBeforeDoctypeSystemIdentifier), t.forceQuirks = true, this.state = DK.BOGUS_DOCTYPE, this._stateBogusDoctype(e);
    }
  }
  _stateDoctypeSystemIdentifierDoubleQuoted(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.QUOTATION_MARK:
        this.state = DK.AFTER_DOCTYPE_SYSTEM_IDENTIFIER;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), t.systemId += `�`;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.abruptDoctypeSystemIdentifier), t.forceQuirks = true, this.emitCurrentDoctype(t), this.state = DK.DATA;
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        t.systemId += String.fromCodePoint(e);
    }
  }
  _stateDoctypeSystemIdentifierSingleQuoted(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.APOSTROPHE:
        this.state = DK.AFTER_DOCTYPE_SYSTEM_IDENTIFIER;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter), t.systemId += `�`;
        break;
      case Q.GREATER_THAN_SIGN:
        this._err(hK.abruptDoctypeSystemIdentifier), t.forceQuirks = true, this.emitCurrentDoctype(t), this.state = DK.DATA;
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        t.systemId += String.fromCodePoint(e);
    }
  }
  _stateAfterDoctypeSystemIdentifier(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.SPACE:
      case Q.LINE_FEED:
      case Q.TABULATION:
      case Q.FORM_FEED:
        break;
      case Q.GREATER_THAN_SIGN:
        this.emitCurrentDoctype(t), this.state = DK.DATA;
        break;
      case Q.EOF:
        this._err(hK.eofInDoctype), t.forceQuirks = true, this.emitCurrentDoctype(t), this._emitEOFToken();
        break;
      default:
        this._err(hK.unexpectedCharacterAfterDoctypeSystemIdentifier), this.state = DK.BOGUS_DOCTYPE, this._stateBogusDoctype(e);
    }
  }
  _stateBogusDoctype(e) {
    let t = this.currentToken;
    switch (e) {
      case Q.GREATER_THAN_SIGN:
        this.emitCurrentDoctype(t), this.state = DK.DATA;
        break;
      case Q.NULL:
        this._err(hK.unexpectedNullCharacter);
        break;
      case Q.EOF:
        this.emitCurrentDoctype(t), this._emitEOFToken();
    }
  }
  _stateCdataSection(e) {
    switch (e) {
      case Q.RIGHT_SQUARE_BRACKET:
        this.state = DK.CDATA_SECTION_BRACKET;
        break;
      case Q.EOF:
        this._err(hK.eofInCdata), this._emitEOFToken();
        break;
      default:
        this._emitCodePoint(e);
    }
  }
  _stateCdataSectionBracket(e) {
    e === Q.RIGHT_SQUARE_BRACKET ? this.state = DK.CDATA_SECTION_END : (this._emitChars(`]`), this.state = DK.CDATA_SECTION, this._stateCdataSection(e));
  }
  _stateCdataSectionEnd(e) {
    switch (e) {
      case Q.GREATER_THAN_SIGN:
        this.state = DK.DATA;
        break;
      case Q.RIGHT_SQUARE_BRACKET:
        this._emitChars(`]`);
        break;
      default:
        this._emitChars(`]]`), this.state = DK.CDATA_SECTION, this._stateCdataSection(e);
    }
  }
  _stateCharacterReference() {
    let e = this.entityDecoder.write(this.preprocessor.html, this.preprocessor.pos);
    if (e < 0) {
      if (this.preprocessor.lastChunkWritten) e = this.entityDecoder.end();else {
        this.active = false, this.preprocessor.pos = this.preprocessor.html.length - 1, this.consumedAfterSnapshot = 0, this.preprocessor.endOfChunkHit = true;
        return;
      }
    }
    e === 0 ? (this.preprocessor.pos = this.entityStartPos, this._flushCodePointConsumedAsCharacterReference(Q.AMPERSAND), this.state = !this._isCharacterReferenceInAttribute() && lzn(this.preprocessor.peek(1)) ? DK.AMBIGUOUS_AMPERSAND : this.returnState) : this.state = this.returnState;
  }
  _stateAmbiguousAmpersand(e) {
    lzn(e) ? this._flushCodePointConsumedAsCharacterReference(e) : (e === Q.SEMICOLON && this._err(hK.unknownNamedCharacterReference), this.state = this.returnState, this._callState(e));
  }
};
var mzn = new Set([$.DD, $.DT, $.LI, $.OPTGROUP, $.OPTION, $.P, $.RB, $.RP, $.RT, $.RTC]);
var hzn = new Set([...mzn, $.CAPTION, $.COLGROUP, $.TBODY, $.TD, $.TFOOT, $.TH, $.THEAD, $.TR]);
var MK = new Set([$.APPLET, $.CAPTION, $.HTML, $.MARQUEE, $.OBJECT, $.TABLE, $.TD, $.TEMPLATE, $.TH]);
var gzn = new Set([...MK, $.OL, $.UL]);
var _zn = new Set([...MK, $.BUTTON]);
var vzn = new Set([$.ANNOTATION_XML, $.MI, $.MN, $.MO, $.MS, $.MTEXT]);
var yzn = new Set([$.DESC, $.FOREIGN_OBJECT, $.TITLE]);
var bzn = new Set([$.TR, $.TEMPLATE, $.HTML]);
var xzn = new Set([$.TBODY, $.TFOOT, $.THEAD, $.TEMPLATE, $.HTML]);
var Szn = new Set([$.TABLE, $.TEMPLATE, $.HTML]);
var Czn = new Set([$.TD, $.TH]);
var wzn = class {
  get currentTmplContentOrNode() {
    return this._isInTemplate() ? this.treeAdapter.getTemplateContent(this.current) : this.current;
  }
  constructor(e, t, n) {
    this.treeAdapter = t, this.handler = n, this.items = [], this.tagIDs = [], this.stackTop = -1, this.tmplCount = 0, this.currentTagId = $.UNKNOWN, this.current = e;
  }
  _indexOf(e) {
    return this.items.lastIndexOf(e, this.stackTop);
  }
  _isInTemplate() {
    return this.currentTagId === $.TEMPLATE && this.treeAdapter.getNamespaceURI(this.current) === xK.HTML;
  }
  _updateCurrentElement() {
    this.current = this.items[this.stackTop], this.currentTagId = this.tagIDs[this.stackTop];
  }
  push(e, t) {
    this.stackTop++, this.items[this.stackTop] = e, this.current = e, this.tagIDs[this.stackTop] = t, this.currentTagId = t, this._isInTemplate() && this.tmplCount++, this.handler.onItemPush(e, t, true);
  }
  pop() {
    let e = this.current;
    this.tmplCount > 0 && this._isInTemplate() && this.tmplCount--, this.stackTop--, this._updateCurrentElement(), this.handler.onItemPop(e, true);
  }
  replace(e, t) {
    let n = this._indexOf(e);
    this.items[n] = t, n === this.stackTop && (this.current = t);
  }
  insertAfter(e, t, n) {
    let r = this._indexOf(e) + 1;
    this.items.splice(r, 0, t), this.tagIDs.splice(r, 0, n), this.stackTop++, r === this.stackTop && this._updateCurrentElement(), this.current && this.currentTagId !== void 0 && this.handler.onItemPush(this.current, this.currentTagId, r === this.stackTop);
  }
  popUntilTagNamePopped(e) {
    let t = this.stackTop + 1;
    do t = this.tagIDs.lastIndexOf(e, t - 1); while (t > 0 && this.treeAdapter.getNamespaceURI(this.items[t]) !== xK.HTML);
    this.shortenToLength(Math.max(t, 0));
  }
  shortenToLength(e) {
    for (; this.stackTop >= e;) {
      let t = this.current;
      this.tmplCount > 0 && this._isInTemplate() && --this.tmplCount, this.stackTop--, this._updateCurrentElement(), this.handler.onItemPop(t, this.stackTop < e);
    }
  }
  popUntilElementPopped(e) {
    let t = this._indexOf(e);
    this.shortenToLength(Math.max(t, 0));
  }
  popUntilPopped(e, t) {
    let n = this._indexOfTagNames(e, t);
    this.shortenToLength(Math.max(n, 0));
  }
  popUntilNumberedHeaderPopped() {
    this.popUntilPopped(ozn, xK.HTML);
  }
  popUntilTableCellPopped() {
    this.popUntilPopped(Czn, xK.HTML);
  }
  popAllUpToHtmlElement() {
    this.tmplCount = 0, this.shortenToLength(1);
  }
  _indexOfTagNames(e, t) {
    for (let n = this.stackTop; n >= 0; n--) if (e.has(this.tagIDs[n]) && this.treeAdapter.getNamespaceURI(this.items[n]) === t) return n;
    return -1;
  }
  clearBackTo(e, t) {
    let n = this._indexOfTagNames(e, t);
    this.shortenToLength(n + 1);
  }
  clearBackToTableContext() {
    this.clearBackTo(Szn, xK.HTML);
  }
  clearBackToTableBodyContext() {
    this.clearBackTo(xzn, xK.HTML);
  }
  clearBackToTableRowContext() {
    this.clearBackTo(bzn, xK.HTML);
  }
  remove(e) {
    let t = this._indexOf(e);
    t >= 0 && (t === this.stackTop ? this.pop() : (this.items.splice(t, 1), this.tagIDs.splice(t, 1), this.stackTop--, this._updateCurrentElement(), this.handler.onItemPop(e, false)));
  }
  tryPeekProperlyNestedBodyElement() {
    return this.stackTop >= 1 && this.tagIDs[1] === $.BODY ? this.items[1] : null;
  }
  contains(e) {
    return this._indexOf(e) > -1;
  }
  getCommonAncestor(e) {
    let t = this._indexOf(e) - 1;
    return t >= 0 ? this.items[t] : null;
  }
  isRootHtmlElementCurrent() {
    return this.stackTop === 0 && this.tagIDs[0] === $.HTML;
  }
  hasInDynamicScope(e, t) {
    for (let n = this.stackTop; n >= 0; n--) {
      let r = this.tagIDs[n];
      switch (this.treeAdapter.getNamespaceURI(this.items[n])) {
        case xK.HTML:
          if (r === e) return true;
          if (t.has(r)) return false;
          break;
        case xK.SVG:
          if (yzn.has(r)) return false;
          break;
        case xK.MATHML:
          if (vzn.has(r)) return false;
      }
    }
    return true;
  }
  hasInScope(e) {
    return this.hasInDynamicScope(e, MK);
  }
  hasInListItemScope(e) {
    return this.hasInDynamicScope(e, gzn);
  }
  hasInButtonScope(e) {
    return this.hasInDynamicScope(e, _zn);
  }
  hasNumberedHeaderInScope() {
    for (let e = this.stackTop; e >= 0; e--) {
      let t = this.tagIDs[e];
      switch (this.treeAdapter.getNamespaceURI(this.items[e])) {
        case xK.HTML:
          if (ozn.has(t)) return true;
          if (MK.has(t)) return false;
          break;
        case xK.SVG:
          if (yzn.has(t)) return false;
          break;
        case xK.MATHML:
          if (vzn.has(t)) return false;
      }
    }
    return true;
  }
  hasInTableScope(e) {
    for (let t = this.stackTop; t >= 0; t--) if (this.treeAdapter.getNamespaceURI(this.items[t]) === xK.HTML) switch (this.tagIDs[t]) {
      case e:
        return true;
      case $.TABLE:
      case $.HTML:
        return false;
    }
    return true;
  }
  hasTableBodyContextInTableScope() {
    for (let e = this.stackTop; e >= 0; e--) if (this.treeAdapter.getNamespaceURI(this.items[e]) === xK.HTML) switch (this.tagIDs[e]) {
      case $.TBODY:
      case $.THEAD:
      case $.TFOOT:
        return true;
      case $.TABLE:
      case $.HTML:
        return false;
    }
    return true;
  }
  hasInSelectScope(e) {
    for (let t = this.stackTop; t >= 0; t--) if (this.treeAdapter.getNamespaceURI(this.items[t]) === xK.HTML) switch (this.tagIDs[t]) {
      case e:
        return true;
      case $.OPTION:
      case $.OPTGROUP:
        break;
      default:
        return false;
    }
    return true;
  }
  generateImpliedEndTags() {
    for (; this.currentTagId !== void 0 && mzn.has(this.currentTagId);) this.pop();
  }
  generateImpliedEndTagsThoroughly() {
    for (; this.currentTagId !== void 0 && hzn.has(this.currentTagId);) this.pop();
  }
  generateImpliedEndTagsWithExclusion(e) {
    for (; this.currentTagId !== void 0 && this.currentTagId !== e && hzn.has(this.currentTagId);) this.pop();
  }
};
var Tzn = 3;
var NK;
(function (e) {
  e[e.Marker = 0] = `Marker`, e[e.Element = 1] = `Element`;
})(NK ||= {});
var Ezn = {
  type: NK.Marker
};
var Dzn = class {
  constructor(e) {
    this.treeAdapter = e, this.entries = [], this.bookmark = null;
  }
  _getNoahArkConditionCandidates(e, t) {
    let n = [],
      r = t.length,
      i = this.treeAdapter.getTagName(e),
      a = this.treeAdapter.getNamespaceURI(e);
    for (let e = 0; e < this.entries.length; e++) {
      let t = this.entries[e];
      if (t.type === NK.Marker) break;
      let {
        element: o
      } = t;
      if (this.treeAdapter.getTagName(o) === i && this.treeAdapter.getNamespaceURI(o) === a) {
        let t = this.treeAdapter.getAttrList(o);
        t.length === r && n.push({
          idx: e,
          attrs: t
        });
      }
    }
    return n;
  }
  _ensureNoahArkCondition(e) {
    if (this.entries.length < Tzn) return;
    let t = this.treeAdapter.getAttrList(e),
      n = this._getNoahArkConditionCandidates(e, t);
    if (n.length < Tzn) return;
    let r = new Map(t.map(e => [e.name, e.value])),
      i = 0;
    for (let e = 0; e < n.length; e++) {
      let t = n[e];
      t.attrs.every(e => r.get(e.name) === e.value) && (i += 1, i >= Tzn && this.entries.splice(t.idx, 1));
    }
  }
  insertMarker() {
    this.entries.unshift(Ezn);
  }
  pushElement(e, t) {
    this._ensureNoahArkCondition(e), this.entries.unshift({
      type: NK.Element,
      element: e,
      token: t
    });
  }
  insertElementAfterBookmark(e, t) {
    let n = this.entries.indexOf(this.bookmark);
    this.entries.splice(n, 0, {
      type: NK.Element,
      element: e,
      token: t
    });
  }
  removeEntry(e) {
    let t = this.entries.indexOf(e);
    t !== -1 && this.entries.splice(t, 1);
  }
  clearToLastMarker() {
    let e = this.entries.indexOf(Ezn);
    e === -1 ? this.entries.length = 0 : this.entries.splice(0, e + 1);
  }
  getElementEntryInScopeWithTagName(e) {
    let t = this.entries.find(t => t.type === NK.Marker || this.treeAdapter.getTagName(t.element) === e);
    return t && t.type === NK.Element ? t : null;
  }
  getElementEntry(e) {
    return this.entries.find(t => t.type === NK.Element && t.element === e);
  }
};
var PK = {
  createDocument() {
    return {
      nodeName: `#document`,
      mode: CK.NO_QUIRKS,
      childNodes: []
    };
  },
  createDocumentFragment() {
    return {
      nodeName: `#document-fragment`,
      childNodes: []
    };
  },
  createElement(e, t, n) {
    return {
      nodeName: e,
      tagName: e,
      attrs: n,
      namespaceURI: t,
      childNodes: [],
      parentNode: null
    };
  },
  createCommentNode(e) {
    return {
      nodeName: `#comment`,
      data: e,
      parentNode: null
    };
  },
  createTextNode(e) {
    return {
      nodeName: `#text`,
      value: e,
      parentNode: null
    };
  },
  appendChild(e, t) {
    e.childNodes.push(t), t.parentNode = e;
  },
  insertBefore(e, t, n) {
    let r = e.childNodes.indexOf(n);
    e.childNodes.splice(r, 0, t), t.parentNode = e;
  },
  setTemplateContent(e, t) {
    e.content = t;
  },
  getTemplateContent(e) {
    return e.content;
  },
  setDocumentType(e, t, n, r) {
    let i = e.childNodes.find(e => e.nodeName === `#documentType`);
    if (i) i.name = t, i.publicId = n, i.systemId = r;else {
      let i = {
        nodeName: `#documentType`,
        name: t,
        publicId: n,
        systemId: r,
        parentNode: null
      };
      PK.appendChild(e, i);
    }
  },
  setDocumentMode(e, t) {
    e.mode = t;
  },
  getDocumentMode(e) {
    return e.mode;
  },
  detachNode(e) {
    if (e.parentNode) {
      let t = e.parentNode.childNodes.indexOf(e);
      e.parentNode.childNodes.splice(t, 1), e.parentNode = null;
    }
  },
  insertText(e, t) {
    if (e.childNodes.length > 0) {
      let n = e.childNodes[e.childNodes.length - 1];
      if (PK.isTextNode(n)) {
        n.value += t;
        return;
      }
    }
    PK.appendChild(e, PK.createTextNode(t));
  },
  insertTextBefore(e, t, n) {
    let r = e.childNodes[e.childNodes.indexOf(n) - 1];
    r && PK.isTextNode(r) ? r.value += t : PK.insertBefore(e, PK.createTextNode(t), n);
  },
  adoptAttributes(e, t) {
    let n = new Set(e.attrs.map(e => e.name));
    for (let r = 0; r < t.length; r++) n.has(t[r].name) || e.attrs.push(t[r]);
  },
  getFirstChild(e) {
    return e.childNodes[0];
  },
  getChildNodes(e) {
    return e.childNodes;
  },
  getParentNode(e) {
    return e.parentNode;
  },
  getAttrList(e) {
    return e.attrs;
  },
  getTagName(e) {
    return e.tagName;
  },
  getNamespaceURI(e) {
    return e.namespaceURI;
  },
  getTextNodeContent(e) {
    return e.value;
  },
  getCommentNodeContent(e) {
    return e.data;
  },
  getDocumentTypeNodeName(e) {
    return e.name;
  },
  getDocumentTypeNodePublicId(e) {
    return e.publicId;
  },
  getDocumentTypeNodeSystemId(e) {
    return e.systemId;
  },
  isTextNode(e) {
    return e.nodeName === `#text`;
  },
  isCommentNode(e) {
    return e.nodeName === `#comment`;
  },
  isDocumentTypeNode(e) {
    return e.nodeName === `#documentType`;
  },
  isElementNode(e) {
    return Object.prototype.hasOwnProperty.call(e, `tagName`);
  },
  setNodeSourceCodeLocation(e, t) {
    e.sourceCodeLocation = t;
  },
  getNodeSourceCodeLocation(e) {
    return e.sourceCodeLocation;
  },
  updateNodeSourceCodeLocation(e, t) {
    e.sourceCodeLocation = {
      ...e.sourceCodeLocation,
      ...t
    };
  }
};
var Ozn = `html`;
var kzn = `about:legacy-compat`;
var Azn = `http://www.ibm.com/data/dtd/v11/ibmxhtml1-transitional.dtd`;
var jzn = `+//silmaril//dtd html pro v0r11 19970101//,-//as//dtd html 3.0 aswedit + extensions//,-//advasoft ltd//dtd html 3.0 aswedit + extensions//,-//ietf//dtd html 2.0 level 1//,-//ietf//dtd html 2.0 level 2//,-//ietf//dtd html 2.0 strict level 1//,-//ietf//dtd html 2.0 strict level 2//,-//ietf//dtd html 2.0 strict//,-//ietf//dtd html 2.0//,-//ietf//dtd html 2.1e//,-//ietf//dtd html 3.0//,-//ietf//dtd html 3.2 final//,-//ietf//dtd html 3.2//,-//ietf//dtd html 3//,-//ietf//dtd html level 0//,-//ietf//dtd html level 1//,-//ietf//dtd html level 2//,-//ietf//dtd html level 3//,-//ietf//dtd html strict level 0//,-//ietf//dtd html strict level 1//,-//ietf//dtd html strict level 2//,-//ietf//dtd html strict level 3//,-//ietf//dtd html strict//,-//ietf//dtd html//,-//metrius//dtd metrius presentational//,-//microsoft//dtd internet explorer 2.0 html strict//,-//microsoft//dtd internet explorer 2.0 html//,-//microsoft//dtd internet explorer 2.0 tables//,-//microsoft//dtd internet explorer 3.0 html strict//,-//microsoft//dtd internet explorer 3.0 html//,-//microsoft//dtd internet explorer 3.0 tables//,-//netscape comm. corp.//dtd html//,-//netscape comm. corp.//dtd strict html//,-//o'reilly and associates//dtd html 2.0//,-//o'reilly and associates//dtd html extended 1.0//,-//o'reilly and associates//dtd html extended relaxed 1.0//,-//sq//dtd html 2.0 hotmetal + extensions//,-//softquad software//dtd hotmetal pro 6.0::19990601::extensions to html 4.0//,-//softquad//dtd hotmetal pro 4.0::19971010::extensions to html 4.0//,-//spyglass//dtd html 2.0 extended//,-//sun microsystems corp.//dtd hotjava html//,-//sun microsystems corp.//dtd hotjava strict html//,-//w3c//dtd html 3 1995-03-24//,-//w3c//dtd html 3.2 draft//,-//w3c//dtd html 3.2 final//,-//w3c//dtd html 3.2//,-//w3c//dtd html 3.2s draft//,-//w3c//dtd html 4.0 frameset//,-//w3c//dtd html 4.0 transitional//,-//w3c//dtd html experimental 19960712//,-//w3c//dtd html experimental 970421//,-//w3c//dtd w3 html//,-//w3o//dtd w3 html 3.0//,-//webtechs//dtd mozilla html 2.0//,-//webtechs//dtd mozilla html//`.split(`,`);
var Mzn = [...jzn, `-//w3c//dtd html 4.01 frameset//`, `-//w3c//dtd html 4.01 transitional//`];
var Nzn = new Set([`-//w3o//dtd w3 html strict 3.0//en//`, `-/w3c/dtd html 4.0 transitional/en`, `html`]);
var Pzn = [`-//w3c//dtd xhtml 1.0 frameset//`, `-//w3c//dtd xhtml 1.0 transitional//`];
var Fzn = [...Pzn, `-//w3c//dtd html 4.01 frameset//`, `-//w3c//dtd html 4.01 transitional//`];
function Izn(e, t) {
  return t.some(t => e.startsWith(t));
}

function Lzn(e) {
  return e.name === Ozn && e.publicId === null && (e.systemId === null || e.systemId === kzn);
}

function Rzn(e) {
  if (e.name !== Ozn) return CK.QUIRKS;
  let {
    systemId: t
  } = e;
  if (t && t.toLowerCase() === Azn) return CK.QUIRKS;
  let {
    publicId: n
  } = e;
  if (n !== null) {
    if (n = n.toLowerCase(), Nzn.has(n)) return CK.QUIRKS;
    let e = t === null ? Mzn : jzn;
    if (Izn(n, e)) return CK.QUIRKS;
    if (e = t === null ? Pzn : Fzn, Izn(n, e)) return CK.LIMITED_QUIRKS;
  }
  return CK.NO_QUIRKS;
}

var zzn = {
  TEXT_HTML: `text/html`,
  APPLICATION_XML: `application/xhtml+xml`
};
var Bzn = `definitionurl`;
var Vzn = `definitionURL`;
var Hzn = new Map(`attributeName.attributeType.baseFrequency.baseProfile.calcMode.clipPathUnits.diffuseConstant.edgeMode.filterUnits.glyphRef.gradientTransform.gradientUnits.kernelMatrix.kernelUnitLength.keyPoints.keySplines.keyTimes.lengthAdjust.limitingConeAngle.markerHeight.markerUnits.markerWidth.maskContentUnits.maskUnits.numOctaves.pathLength.patternContentUnits.patternTransform.patternUnits.pointsAtX.pointsAtY.pointsAtZ.preserveAlpha.preserveAspectRatio.primitiveUnits.refX.refY.repeatCount.repeatDur.requiredExtensions.requiredFeatures.specularConstant.specularExponent.spreadMethod.startOffset.stdDeviation.stitchTiles.surfaceScale.systemLanguage.tableValues.targetX.targetY.textLength.viewBox.viewTarget.xChannelSelector.yChannelSelector.zoomAndPan`.split(`.`).map(e => [e.toLowerCase(), e]));
var Uzn = new Map([[`xlink:actuate`, {
  prefix: `xlink`,
  name: `actuate`,
  namespace: xK.XLINK
}], [`xlink:arcrole`, {
  prefix: `xlink`,
  name: `arcrole`,
  namespace: xK.XLINK
}], [`xlink:href`, {
  prefix: `xlink`,
  name: `href`,
  namespace: xK.XLINK
}], [`xlink:role`, {
  prefix: `xlink`,
  name: `role`,
  namespace: xK.XLINK
}], [`xlink:show`, {
  prefix: `xlink`,
  name: `show`,
  namespace: xK.XLINK
}], [`xlink:title`, {
  prefix: `xlink`,
  name: `title`,
  namespace: xK.XLINK
}], [`xlink:type`, {
  prefix: `xlink`,
  name: `type`,
  namespace: xK.XLINK
}], [`xml:lang`, {
  prefix: `xml`,
  name: `lang`,
  namespace: xK.XML
}], [`xml:space`, {
  prefix: `xml`,
  name: `space`,
  namespace: xK.XML
}], [`xmlns`, {
  prefix: ``,
  name: `xmlns`,
  namespace: xK.XMLNS
}], [`xmlns:xlink`, {
  prefix: `xmlns`,
  name: `xlink`,
  namespace: xK.XMLNS
}]]);
var Wzn = new Map(`altGlyph.altGlyphDef.altGlyphItem.animateColor.animateMotion.animateTransform.clipPath.feBlend.feColorMatrix.feComponentTransfer.feComposite.feConvolveMatrix.feDiffuseLighting.feDisplacementMap.feDistantLight.feFlood.feFuncA.feFuncB.feFuncG.feFuncR.feGaussianBlur.feImage.feMerge.feMergeNode.feMorphology.feOffset.fePointLight.feSpecularLighting.feSpotLight.feTile.feTurbulence.foreignObject.glyphRef.linearGradient.radialGradient.textPath`.split(`.`).map(e => [e.toLowerCase(), e]));
var Gzn = new Set([$.B, $.BIG, $.BLOCKQUOTE, $.BODY, $.BR, $.CENTER, $.CODE, $.DD, $.DIV, $.DL, $.DT, $.EM, $.EMBED, $.H1, $.H2, $.H3, $.H4, $.H5, $.H6, $.HEAD, $.HR, $.I, $.IMG, $.LI, $.LISTING, $.MENU, $.META, $.NOBR, $.OL, $.P, $.PRE, $.RUBY, $.S, $.SMALL, $.SPAN, $.STRONG, $.STRIKE, $.SUB, $.SUP, $.TABLE, $.TT, $.U, $.UL, $.VAR]);
function Kzn(e) {
  let t = e.tagID;
  return t === $.FONT && e.attrs.some(({
    name: e
  }) => e === SK.COLOR || e === SK.SIZE || e === SK.FACE) || Gzn.has(t);
}

function qzn(e) {
  for (let t = 0; t < e.attrs.length; t++) if (e.attrs[t].name === Bzn) {
    e.attrs[t].name = Vzn;
    break;
  }
}

function Jzn(e) {
  for (let t = 0; t < e.attrs.length; t++) {
    let n = Hzn.get(e.attrs[t].name);
    n != null && (e.attrs[t].name = n);
  }
}

function Yzn(e) {
  for (let t = 0; t < e.attrs.length; t++) {
    let n = Uzn.get(e.attrs[t].name);
    n && (e.attrs[t].prefix = n.prefix, e.attrs[t].name = n.name, e.attrs[t].namespace = n.namespace);
  }
}

function Xzn(e) {
  let t = Wzn.get(e.tagName);
  t != null && (e.tagName = t, e.tagID = TK(e.tagName));
}

function Zzn(e, t) {
  return t === xK.MATHML && (e === $.MI || e === $.MO || e === $.MN || e === $.MS || e === $.MTEXT);
}

function Qzn(e, t, n) {
  if (t === xK.MATHML && e === $.ANNOTATION_XML) {
    for (let e = 0; e < n.length; e++) if (n[e].name === SK.ENCODING) {
      let t = n[e].value.toLowerCase();
      return t === zzn.TEXT_HTML || t === zzn.APPLICATION_XML;
    }
  }
  return t === xK.SVG && (e === $.FOREIGN_OBJECT || e === $.DESC || e === $.TITLE);
}

function $zn(e, t, n, r) {
  return (!r || r === xK.HTML) && Qzn(e, t, n) || (!r || r === xK.MATHML) && Zzn(e, t);
}

var eBn = `hidden`;
var tBn = 8;
var nBn = 3;
var FK;
(function (e) {
  e[e.INITIAL = 0] = `INITIAL`, e[e.BEFORE_HTML = 1] = `BEFORE_HTML`, e[e.BEFORE_HEAD = 2] = `BEFORE_HEAD`, e[e.IN_HEAD = 3] = `IN_HEAD`, e[e.IN_HEAD_NO_SCRIPT = 4] = `IN_HEAD_NO_SCRIPT`, e[e.AFTER_HEAD = 5] = `AFTER_HEAD`, e[e.IN_BODY = 6] = `IN_BODY`, e[e.TEXT = 7] = `TEXT`, e[e.IN_TABLE = 8] = `IN_TABLE`, e[e.IN_TABLE_TEXT = 9] = `IN_TABLE_TEXT`, e[e.IN_CAPTION = 10] = `IN_CAPTION`, e[e.IN_COLUMN_GROUP = 11] = `IN_COLUMN_GROUP`, e[e.IN_TABLE_BODY = 12] = `IN_TABLE_BODY`, e[e.IN_ROW = 13] = `IN_ROW`, e[e.IN_CELL = 14] = `IN_CELL`, e[e.IN_SELECT = 15] = `IN_SELECT`, e[e.IN_SELECT_IN_TABLE = 16] = `IN_SELECT_IN_TABLE`, e[e.IN_TEMPLATE = 17] = `IN_TEMPLATE`, e[e.AFTER_BODY = 18] = `AFTER_BODY`, e[e.IN_FRAMESET = 19] = `IN_FRAMESET`, e[e.AFTER_FRAMESET = 20] = `AFTER_FRAMESET`, e[e.AFTER_AFTER_BODY = 21] = `AFTER_AFTER_BODY`, e[e.AFTER_AFTER_FRAMESET = 22] = `AFTER_AFTER_FRAMESET`;
})(FK ||= {});
var rBn = {
  startLine: -1,
  startCol: -1,
  startOffset: -1,
  endLine: -1,
  endCol: -1,
  endOffset: -1
};
var iBn = new Set([$.TABLE, $.TBODY, $.TFOOT, $.THEAD, $.TR]);
var aBn = {
  scriptingEnabled: true,
  sourceCodeLocationInfo: false,
  treeAdapter: PK,
  onParseError: null
};
var oBn = class {
  constructor(e, t, n = null, r = null) {
    this.fragmentContext = n, this.scriptHandler = r, this.currentToken = null, this.stopped = false, this.insertionMode = FK.INITIAL, this.originalInsertionMode = FK.INITIAL, this.headElement = null, this.formElement = null, this.currentNotInHTML = false, this.tmplInsertionModeStack = [], this.pendingCharacterTokens = [], this.hasNonWhitespacePendingCharacterToken = false, this.framesetOk = true, this.skipNextNewLine = false, this.fosterParentingEnabled = false, this.options = {
      ...aBn,
      ...e
    }, this.treeAdapter = this.options.treeAdapter, this.onParseError = this.options.onParseError, this.onParseError && (this.options.sourceCodeLocationInfo = true), this.document = t ?? this.treeAdapter.createDocument(), this.tokenizer = new pzn(this.options, this), this.activeFormattingElements = new Dzn(this.treeAdapter), this.fragmentContextID = n ? TK(this.treeAdapter.getTagName(n)) : $.UNKNOWN, this._setContextModes(n ?? this.document, this.fragmentContextID), this.openElements = new wzn(this.document, this.treeAdapter, this);
  }
  static parse(e, t) {
    let n = new this(t);
    return n.tokenizer.write(e, true), n.document;
  }
  static getFragmentParser(e, t) {
    let n = {
      ...aBn,
      ...t
    };
    e ??= n.treeAdapter.createElement(wK.TEMPLATE, xK.HTML, []);
    let r = n.treeAdapter.createElement(`documentmock`, xK.HTML, []),
      i = new this(n, r, e);
    return i.fragmentContextID === $.TEMPLATE && i.tmplInsertionModeStack.unshift(FK.IN_TEMPLATE), i._initTokenizerForFragmentParsing(), i._insertFakeRootElement(), i._resetInsertionMode(), i._findFormInFragmentContext(), i;
  }
  getFragment() {
    let e = this.treeAdapter.getFirstChild(this.document),
      t = this.treeAdapter.createDocumentFragment();
    return this._adoptNodes(e, t), t;
  }
  _err(e, t, n) {
    if (!this.onParseError) return;
    let r = e.location ?? rBn,
      i = {
        code: t,
        startLine: r.startLine,
        startCol: r.startCol,
        startOffset: r.startOffset,
        endLine: n ? r.startLine : r.endLine,
        endCol: n ? r.startCol : r.endCol,
        endOffset: n ? r.startOffset : r.endOffset
      };
    this.onParseError(i);
  }
  onItemPush(e, t, n) {
    var r, i;
    (i = (r = this.treeAdapter).onItemPush) == null || i.call(r, e), n && this.openElements.stackTop > 0 && this._setContextModes(e, t);
  }
  onItemPop(e, t) {
    var n, r;
    if (this.options.sourceCodeLocationInfo && this._setEndLocation(e, this.currentToken), (r = (n = this.treeAdapter).onItemPop) == null || r.call(n, e, this.openElements.current), t) {
      let e, t;
      this.openElements.stackTop === 0 && this.fragmentContext ? (e = this.fragmentContext, t = this.fragmentContextID) : {
        current: e,
        currentTagId: t
      } = this.openElements, this._setContextModes(e, t);
    }
  }
  _setContextModes(e, t) {
    let n = e === this.document || e && this.treeAdapter.getNamespaceURI(e) === xK.HTML;
    this.currentNotInHTML = !n, this.tokenizer.inForeignNode = !n && e !== void 0 && t !== void 0 && !this._isIntegrationPoint(t, e);
  }
  _switchToTextParsing(e, t) {
    this._insertElement(e, xK.HTML), this.tokenizer.state = t, this.originalInsertionMode = this.insertionMode, this.insertionMode = FK.TEXT;
  }
  switchToPlaintextParsing() {
    this.insertionMode = FK.TEXT, this.originalInsertionMode = FK.IN_BODY, this.tokenizer.state = OK.PLAINTEXT;
  }
  _getAdjustedCurrentElement() {
    return this.openElements.stackTop === 0 && this.fragmentContext ? this.fragmentContext : this.openElements.current;
  }
  _findFormInFragmentContext() {
    let e = this.fragmentContext;
    for (; e;) {
      if (this.treeAdapter.getTagName(e) === wK.FORM) {
        this.formElement = e;
        break;
      }
      e = this.treeAdapter.getParentNode(e);
    }
  }
  _initTokenizerForFragmentParsing() {
    if (this.fragmentContext && this.treeAdapter.getNamespaceURI(this.fragmentContext) === xK.HTML) switch (this.fragmentContextID) {
      case $.TITLE:
      case $.TEXTAREA:
        this.tokenizer.state = OK.RCDATA;
        break;
      case $.STYLE:
      case $.XMP:
      case $.IFRAME:
      case $.NOEMBED:
      case $.NOFRAMES:
      case $.NOSCRIPT:
        this.tokenizer.state = OK.RAWTEXT;
        break;
      case $.SCRIPT:
        this.tokenizer.state = OK.SCRIPT_DATA;
        break;
      case $.PLAINTEXT:
        this.tokenizer.state = OK.PLAINTEXT;
    }
  }
  _setDocumentType(e) {
    let t = e.name || ``,
      n = e.publicId || ``,
      r = e.systemId || ``;
    if (this.treeAdapter.setDocumentType(this.document, t, n, r), e.location) {
      let t = this.treeAdapter.getChildNodes(this.document).find(e => this.treeAdapter.isDocumentTypeNode(e));
      t && this.treeAdapter.setNodeSourceCodeLocation(t, e.location);
    }
  }
  _attachElementToTree(e, t) {
    if (this.options.sourceCodeLocationInfo) {
      let n = t && {
        ...t,
        startTag: t
      };
      this.treeAdapter.setNodeSourceCodeLocation(e, n);
    }
    if (this._shouldFosterParentOnInsertion()) this._fosterParentElement(e);else {
      let t = this.openElements.currentTmplContentOrNode;
      this.treeAdapter.appendChild(t ?? this.document, e);
    }
  }
  _appendElement(e, t) {
    let n = this.treeAdapter.createElement(e.tagName, t, e.attrs);
    this._attachElementToTree(n, e.location);
  }
  _insertElement(e, t) {
    let n = this.treeAdapter.createElement(e.tagName, t, e.attrs);
    this._attachElementToTree(n, e.location), this.openElements.push(n, e.tagID);
  }
  _insertFakeElement(e, t) {
    let n = this.treeAdapter.createElement(e, xK.HTML, []);
    this._attachElementToTree(n, null), this.openElements.push(n, t);
  }
  _insertTemplate(e) {
    let t = this.treeAdapter.createElement(e.tagName, xK.HTML, e.attrs),
      n = this.treeAdapter.createDocumentFragment();
    this.treeAdapter.setTemplateContent(t, n), this._attachElementToTree(t, e.location), this.openElements.push(t, e.tagID), this.options.sourceCodeLocationInfo && this.treeAdapter.setNodeSourceCodeLocation(n, null);
  }
  _insertFakeRootElement() {
    let e = this.treeAdapter.createElement(wK.HTML, xK.HTML, []);
    this.options.sourceCodeLocationInfo && this.treeAdapter.setNodeSourceCodeLocation(e, null), this.treeAdapter.appendChild(this.openElements.current, e), this.openElements.push(e, $.HTML);
  }
  _appendCommentNode(e, t) {
    let n = this.treeAdapter.createCommentNode(e.data);
    this.treeAdapter.appendChild(t, n), this.options.sourceCodeLocationInfo && this.treeAdapter.setNodeSourceCodeLocation(n, e.location);
  }
  _insertCharacters(e) {
    let t, n;
    if (this._shouldFosterParentOnInsertion() ? ({
      parent: t,
      beforeElement: n
    } = this._findFosterParentingLocation(), n ? this.treeAdapter.insertTextBefore(t, e.chars, n) : this.treeAdapter.insertText(t, e.chars)) : (t = this.openElements.currentTmplContentOrNode, this.treeAdapter.insertText(t, e.chars)), !e.location) return;
    let r = this.treeAdapter.getChildNodes(t),
      i = r[(n ? r.lastIndexOf(n) : r.length) - 1];
    if (this.treeAdapter.getNodeSourceCodeLocation(i)) {
      let {
        endLine: t,
        endCol: n,
        endOffset: r
      } = e.location;
      this.treeAdapter.updateNodeSourceCodeLocation(i, {
        endLine: t,
        endCol: n,
        endOffset: r
      });
    } else this.options.sourceCodeLocationInfo && this.treeAdapter.setNodeSourceCodeLocation(i, e.location);
  }
  _adoptNodes(e, t) {
    for (let n = this.treeAdapter.getFirstChild(e); n; n = this.treeAdapter.getFirstChild(e)) this.treeAdapter.detachNode(n), this.treeAdapter.appendChild(t, n);
  }
  _setEndLocation(e, t) {
    if (this.treeAdapter.getNodeSourceCodeLocation(e) && t.location) {
      let n = t.location,
        r = this.treeAdapter.getTagName(e),
        i = t.type === gK.END_TAG && r === t.tagName ? {
          endTag: {
            ...n
          },
          endLine: n.endLine,
          endCol: n.endCol,
          endOffset: n.endOffset
        } : {
          endLine: n.startLine,
          endCol: n.startCol,
          endOffset: n.startOffset
        };
      this.treeAdapter.updateNodeSourceCodeLocation(e, i);
    }
  }
  shouldProcessStartTagTokenInForeignContent(e) {
    if (!this.currentNotInHTML) return false;
    let t, n;
    return this.openElements.stackTop === 0 && this.fragmentContext ? (t = this.fragmentContext, n = this.fragmentContextID) : {
      current: t,
      currentTagId: n
    } = this.openElements, e.tagID === $.SVG && this.treeAdapter.getTagName(t) === wK.ANNOTATION_XML && this.treeAdapter.getNamespaceURI(t) === xK.MATHML ? false : this.tokenizer.inForeignNode || (e.tagID === $.MGLYPH || e.tagID === $.MALIGNMARK) && n !== void 0 && !this._isIntegrationPoint(n, t, xK.HTML);
  }
  _processToken(e) {
    switch (e.type) {
      case gK.CHARACTER:
        this.onCharacter(e);
        break;
      case gK.NULL_CHARACTER:
        this.onNullCharacter(e);
        break;
      case gK.COMMENT:
        this.onComment(e);
        break;
      case gK.DOCTYPE:
        this.onDoctype(e);
        break;
      case gK.START_TAG:
        this._processStartTag(e);
        break;
      case gK.END_TAG:
        this.onEndTag(e);
        break;
      case gK.EOF:
        this.onEof(e);
        break;
      case gK.WHITESPACE_CHARACTER:
        this.onWhitespaceCharacter(e);
    }
  }
  _isIntegrationPoint(e, t, n) {
    return $zn(e, this.treeAdapter.getNamespaceURI(t), this.treeAdapter.getAttrList(t), n);
  }
  _reconstructActiveFormattingElements() {
    let e = this.activeFormattingElements.entries.length;
    if (e) {
      let t = this.activeFormattingElements.entries.findIndex(e => e.type === NK.Marker || this.openElements.contains(e.element)),
        n = t === -1 ? e - 1 : t - 1;
      for (let e = n; e >= 0; e--) {
        let t = this.activeFormattingElements.entries[e];
        this._insertElement(t.token, this.treeAdapter.getNamespaceURI(t.element)), t.element = this.openElements.current;
      }
    }
  }
  _closeTableCell() {
    this.openElements.generateImpliedEndTags(), this.openElements.popUntilTableCellPopped(), this.activeFormattingElements.clearToLastMarker(), this.insertionMode = FK.IN_ROW;
  }
  _closePElement() {
    this.openElements.generateImpliedEndTagsWithExclusion($.P), this.openElements.popUntilTagNamePopped($.P);
  }
  _resetInsertionMode() {
    for (let e = this.openElements.stackTop; e >= 0; e--) switch (e === 0 && this.fragmentContext ? this.fragmentContextID : this.openElements.tagIDs[e]) {
      case $.TR:
        this.insertionMode = FK.IN_ROW;
        return;
      case $.TBODY:
      case $.THEAD:
      case $.TFOOT:
        this.insertionMode = FK.IN_TABLE_BODY;
        return;
      case $.CAPTION:
        this.insertionMode = FK.IN_CAPTION;
        return;
      case $.COLGROUP:
        this.insertionMode = FK.IN_COLUMN_GROUP;
        return;
      case $.TABLE:
        this.insertionMode = FK.IN_TABLE;
        return;
      case $.BODY:
        this.insertionMode = FK.IN_BODY;
        return;
      case $.FRAMESET:
        this.insertionMode = FK.IN_FRAMESET;
        return;
      case $.SELECT:
        this._resetInsertionModeForSelect(e);
        return;
      case $.TEMPLATE:
        this.insertionMode = this.tmplInsertionModeStack[0];
        return;
      case $.HTML:
        this.insertionMode = this.headElement ? FK.AFTER_HEAD : FK.BEFORE_HEAD;
        return;
      case $.TD:
      case $.TH:
        if (e > 0) {
          this.insertionMode = FK.IN_CELL;
          return;
        }
        break;
      case $.HEAD:
        if (e > 0) {
          this.insertionMode = FK.IN_HEAD;
          return;
        }
    }
    this.insertionMode = FK.IN_BODY;
  }
  _resetInsertionModeForSelect(e) {
    if (e > 0) for (let t = e - 1; t > 0; t--) {
      let e = this.openElements.tagIDs[t];
      if (e === $.TEMPLATE) break;
      if (e === $.TABLE) {
        this.insertionMode = FK.IN_SELECT_IN_TABLE;
        return;
      }
    }
    this.insertionMode = FK.IN_SELECT;
  }
  _isElementCausesFosterParenting(e) {
    return iBn.has(e);
  }
  _shouldFosterParentOnInsertion() {
    return this.fosterParentingEnabled && this.openElements.currentTagId !== void 0 && this._isElementCausesFosterParenting(this.openElements.currentTagId);
  }
  _findFosterParentingLocation() {
    for (let e = this.openElements.stackTop; e >= 0; e--) {
      let t = this.openElements.items[e];
      switch (this.openElements.tagIDs[e]) {
        case $.TEMPLATE:
          if (this.treeAdapter.getNamespaceURI(t) === xK.HTML) return {
            parent: this.treeAdapter.getTemplateContent(t),
            beforeElement: null
          };
          break;
        case $.TABLE:
          {
            let n = this.treeAdapter.getParentNode(t);
            return n ? {
              parent: n,
              beforeElement: t
            } : {
              parent: this.openElements.items[e - 1],
              beforeElement: null
            };
          }
      }
    }
    return {
      parent: this.openElements.items[0],
      beforeElement: null
    };
  }
  _fosterParentElement(e) {
    let t = this._findFosterParentingLocation();
    t.beforeElement ? this.treeAdapter.insertBefore(t.parent, e, t.beforeElement) : this.treeAdapter.appendChild(t.parent, e);
  }
  _isSpecialElement(e, t) {
    return azn[this.treeAdapter.getNamespaceURI(e)].has(t);
  }
  onCharacter(e) {
    if (this.skipNextNewLine = false, this.tokenizer.inForeignNode) iHn(this, e);else switch (this.insertionMode) {
      case FK.INITIAL:
        IK(this, e);
        break;
      case FK.BEFORE_HTML:
        LK(this, e);
        break;
      case FK.BEFORE_HEAD:
        RK(this, e);
        break;
      case FK.IN_HEAD:
        VK(this, e);
        break;
      case FK.IN_HEAD_NO_SCRIPT:
        HK(this, e);
        break;
      case FK.AFTER_HEAD:
        UK(this, e);
        break;
      case FK.IN_BODY:
      case FK.IN_CAPTION:
      case FK.IN_CELL:
      case FK.IN_TEMPLATE:
        kBn(this, e);
        break;
      case FK.TEXT:
      case FK.IN_SELECT:
      case FK.IN_SELECT_IN_TABLE:
        this._insertCharacters(e);
        break;
      case FK.IN_TABLE:
      case FK.IN_TABLE_BODY:
      case FK.IN_ROW:
        SVn(this, e);
        break;
      case FK.IN_TABLE_TEXT:
        MVn(this, e);
        break;
      case FK.IN_COLUMN_GROUP:
        ZK(this, e);
        break;
      case FK.AFTER_BODY:
        eq(this, e);
        break;
      case FK.AFTER_AFTER_BODY:
        tq(this, e);
    }
  }
  onNullCharacter(e) {
    if (this.skipNextNewLine = false, this.tokenizer.inForeignNode) rHn(this, e);else switch (this.insertionMode) {
      case FK.INITIAL:
        IK(this, e);
        break;
      case FK.BEFORE_HTML:
        LK(this, e);
        break;
      case FK.BEFORE_HEAD:
        RK(this, e);
        break;
      case FK.IN_HEAD:
        VK(this, e);
        break;
      case FK.IN_HEAD_NO_SCRIPT:
        HK(this, e);
        break;
      case FK.AFTER_HEAD:
        UK(this, e);
        break;
      case FK.TEXT:
        this._insertCharacters(e);
        break;
      case FK.IN_TABLE:
      case FK.IN_TABLE_BODY:
      case FK.IN_ROW:
        SVn(this, e);
        break;
      case FK.IN_COLUMN_GROUP:
        ZK(this, e);
        break;
      case FK.AFTER_BODY:
        eq(this, e);
        break;
      case FK.AFTER_AFTER_BODY:
        tq(this, e);
    }
  }
  onComment(e) {
    if (this.skipNextNewLine = false, this.currentNotInHTML) mBn(this, e);else switch (this.insertionMode) {
      case FK.INITIAL:
      case FK.BEFORE_HTML:
      case FK.BEFORE_HEAD:
      case FK.IN_HEAD:
      case FK.IN_HEAD_NO_SCRIPT:
      case FK.AFTER_HEAD:
      case FK.IN_BODY:
      case FK.IN_TABLE:
      case FK.IN_CAPTION:
      case FK.IN_COLUMN_GROUP:
      case FK.IN_TABLE_BODY:
      case FK.IN_ROW:
      case FK.IN_CELL:
      case FK.IN_SELECT:
      case FK.IN_SELECT_IN_TABLE:
      case FK.IN_TEMPLATE:
      case FK.IN_FRAMESET:
      case FK.AFTER_FRAMESET:
        mBn(this, e);
        break;
      case FK.IN_TABLE_TEXT:
        XK(this, e);
        break;
      case FK.AFTER_BODY:
        hBn(this, e);
        break;
      case FK.AFTER_AFTER_BODY:
      case FK.AFTER_AFTER_FRAMESET:
        gBn(this, e);
    }
  }
  onDoctype(e) {
    switch (this.skipNextNewLine = false, this.insertionMode) {
      case FK.INITIAL:
        vBn(this, e);
        break;
      case FK.BEFORE_HEAD:
      case FK.IN_HEAD:
      case FK.IN_HEAD_NO_SCRIPT:
      case FK.AFTER_HEAD:
        this._err(e, hK.misplacedDoctype);
        break;
      case FK.IN_TABLE_TEXT:
        XK(this, e);
    }
  }
  onStartTag(e) {
    this.skipNextNewLine = false, this.currentToken = e, this._processStartTag(e), e.selfClosing && !e.ackSelfClosing && this._err(e, hK.nonVoidHtmlElementStartTagWithTrailingSolidus);
  }
  _processStartTag(e) {
    this.shouldProcessStartTagTokenInForeignContent(e) ? oHn(this, e) : this._startTagOutsideForeignContent(e);
  }
  _startTagOutsideForeignContent(e) {
    switch (this.insertionMode) {
      case FK.INITIAL:
        IK(this, e);
        break;
      case FK.BEFORE_HTML:
        yBn(this, e);
        break;
      case FK.BEFORE_HEAD:
        xBn(this, e);
        break;
      case FK.IN_HEAD:
        zK(this, e);
        break;
      case FK.IN_HEAD_NO_SCRIPT:
        wBn(this, e);
        break;
      case FK.AFTER_HEAD:
        EBn(this, e);
        break;
      case FK.IN_BODY:
        GK(this, e);
        break;
      case FK.IN_TABLE:
        qK(this, e);
        break;
      case FK.IN_TABLE_TEXT:
        XK(this, e);
        break;
      case FK.IN_CAPTION:
        PVn(this, e);
        break;
      case FK.IN_COLUMN_GROUP:
        IVn(this, e);
        break;
      case FK.IN_TABLE_BODY:
        QK(this, e);
        break;
      case FK.IN_ROW:
        $K(this, e);
        break;
      case FK.IN_CELL:
        BVn(this, e);
        break;
      case FK.IN_SELECT:
        HVn(this, e);
        break;
      case FK.IN_SELECT_IN_TABLE:
        WVn(this, e);
        break;
      case FK.IN_TEMPLATE:
        KVn(this, e);
        break;
      case FK.AFTER_BODY:
        YVn(this, e);
        break;
      case FK.IN_FRAMESET:
        ZVn(this, e);
        break;
      case FK.AFTER_FRAMESET:
        $Vn(this, e);
        break;
      case FK.AFTER_AFTER_BODY:
        tHn(this, e);
        break;
      case FK.AFTER_AFTER_FRAMESET:
        nHn(this, e);
    }
  }
  onEndTag(e) {
    this.skipNextNewLine = false, this.currentToken = e, this.currentNotInHTML ? sHn(this, e) : this._endTagOutsideForeignContent(e);
  }
  _endTagOutsideForeignContent(e) {
    switch (this.insertionMode) {
      case FK.INITIAL:
        IK(this, e);
        break;
      case FK.BEFORE_HTML:
        bBn(this, e);
        break;
      case FK.BEFORE_HEAD:
        SBn(this, e);
        break;
      case FK.IN_HEAD:
        CBn(this, e);
        break;
      case FK.IN_HEAD_NO_SCRIPT:
        TBn(this, e);
        break;
      case FK.AFTER_HEAD:
        DBn(this, e);
        break;
      case FK.IN_BODY:
        KK(this, e);
        break;
      case FK.TEXT:
        bVn(this, e);
        break;
      case FK.IN_TABLE:
        JK(this, e);
        break;
      case FK.IN_TABLE_TEXT:
        XK(this, e);
        break;
      case FK.IN_CAPTION:
        FVn(this, e);
        break;
      case FK.IN_COLUMN_GROUP:
        LVn(this, e);
        break;
      case FK.IN_TABLE_BODY:
        RVn(this, e);
        break;
      case FK.IN_ROW:
        zVn(this, e);
        break;
      case FK.IN_CELL:
        VVn(this, e);
        break;
      case FK.IN_SELECT:
        UVn(this, e);
        break;
      case FK.IN_SELECT_IN_TABLE:
        GVn(this, e);
        break;
      case FK.IN_TEMPLATE:
        qVn(this, e);
        break;
      case FK.AFTER_BODY:
        XVn(this, e);
        break;
      case FK.IN_FRAMESET:
        QVn(this, e);
        break;
      case FK.AFTER_FRAMESET:
        eHn(this, e);
        break;
      case FK.AFTER_AFTER_BODY:
        tq(this, e);
    }
  }
  onEof(e) {
    switch (this.insertionMode) {
      case FK.INITIAL:
        IK(this, e);
        break;
      case FK.BEFORE_HTML:
        LK(this, e);
        break;
      case FK.BEFORE_HEAD:
        RK(this, e);
        break;
      case FK.IN_HEAD:
        VK(this, e);
        break;
      case FK.IN_HEAD_NO_SCRIPT:
        HK(this, e);
        break;
      case FK.AFTER_HEAD:
        UK(this, e);
        break;
      case FK.IN_BODY:
      case FK.IN_TABLE:
      case FK.IN_CAPTION:
      case FK.IN_COLUMN_GROUP:
      case FK.IN_TABLE_BODY:
      case FK.IN_ROW:
      case FK.IN_CELL:
      case FK.IN_SELECT:
      case FK.IN_SELECT_IN_TABLE:
        yVn(this, e);
        break;
      case FK.TEXT:
        xVn(this, e);
        break;
      case FK.IN_TABLE_TEXT:
        XK(this, e);
        break;
      case FK.IN_TEMPLATE:
        JVn(this, e);
        break;
      case FK.AFTER_BODY:
      case FK.IN_FRAMESET:
      case FK.AFTER_FRAMESET:
      case FK.AFTER_AFTER_BODY:
      case FK.AFTER_AFTER_FRAMESET:
        _Bn(this, e);
    }
  }
  onWhitespaceCharacter(e) {
    if (this.skipNextNewLine && (this.skipNextNewLine = false, e.chars.charCodeAt(0) === Q.LINE_FEED)) {
      if (e.chars.length === 1) return;
      e.chars = e.chars.substr(1);
    }
    if (this.tokenizer.inForeignNode) this._insertCharacters(e);else switch (this.insertionMode) {
      case FK.IN_HEAD:
      case FK.IN_HEAD_NO_SCRIPT:
      case FK.AFTER_HEAD:
      case FK.TEXT:
      case FK.IN_COLUMN_GROUP:
      case FK.IN_SELECT:
      case FK.IN_SELECT_IN_TABLE:
      case FK.IN_FRAMESET:
      case FK.AFTER_FRAMESET:
        this._insertCharacters(e);
        break;
      case FK.IN_BODY:
      case FK.IN_CAPTION:
      case FK.IN_CELL:
      case FK.IN_TEMPLATE:
      case FK.AFTER_BODY:
      case FK.AFTER_AFTER_BODY:
      case FK.AFTER_AFTER_FRAMESET:
        OBn(this, e);
        break;
      case FK.IN_TABLE:
      case FK.IN_TABLE_BODY:
      case FK.IN_ROW:
        SVn(this, e);
        break;
      case FK.IN_TABLE_TEXT:
        jVn(this, e);
    }
  }
};
function sBn(e, t) {
  let n = e.activeFormattingElements.getElementEntryInScopeWithTagName(t.tagName);
  return n ? e.openElements.contains(n.element) ? e.openElements.hasInScope(t.tagID) || (n = null) : (e.activeFormattingElements.removeEntry(n), n = null) : vVn(e, t), n;
}

function cBn(e, t) {
  let n = null,
    r = e.openElements.stackTop;
  for (; r >= 0; r--) {
    let i = e.openElements.items[r];
    if (i === t.element) break;
    e._isSpecialElement(i, e.openElements.tagIDs[r]) && (n = i);
  }
  return n || (e.openElements.shortenToLength(Math.max(r, 0)), e.activeFormattingElements.removeEntry(t)), n;
}

function lBn(e, t, n) {
  let r = t,
    i = e.openElements.getCommonAncestor(t);
  for (let a = 0, o = i; o !== n; a++, o = i) {
    i = e.openElements.getCommonAncestor(o);
    let n = e.activeFormattingElements.getElementEntry(o),
      s = n && a >= nBn;
    !n || s ? (s && e.activeFormattingElements.removeEntry(n), e.openElements.remove(o)) : (o = uBn(e, n), r === t && (e.activeFormattingElements.bookmark = n), e.treeAdapter.detachNode(r), e.treeAdapter.appendChild(o, r), r = o);
  }
  return r;
}

function uBn(e, t) {
  let n = e.treeAdapter.getNamespaceURI(t.element),
    r = e.treeAdapter.createElement(t.token.tagName, n, t.token.attrs);
  return e.openElements.replace(t.element, r), t.element = r, r;
}

function dBn(e, t, n) {
  let r = TK(e.treeAdapter.getTagName(t));
  if (e._isElementCausesFosterParenting(r)) e._fosterParentElement(n);else {
    let i = e.treeAdapter.getNamespaceURI(t);
    r === $.TEMPLATE && i === xK.HTML && (t = e.treeAdapter.getTemplateContent(t)), e.treeAdapter.appendChild(t, n);
  }
}

function fBn(e, t, n) {
  let r = e.treeAdapter.getNamespaceURI(n.element),
    {
      token: i
    } = n,
    a = e.treeAdapter.createElement(i.tagName, r, i.attrs);
  e._adoptNodes(t, a), e.treeAdapter.appendChild(t, a), e.activeFormattingElements.insertElementAfterBookmark(a, i), e.activeFormattingElements.removeEntry(n), e.openElements.remove(n.element), e.openElements.insertAfter(t, a, i.tagID);
}

function pBn(e, t) {
  for (let n = 0; n < tBn; n++) {
    let n = sBn(e, t);
    if (!n) break;
    let r = cBn(e, n);
    if (!r) break;
    e.activeFormattingElements.bookmark = n;
    let i = lBn(e, r, n.element),
      a = e.openElements.getCommonAncestor(n.element);
    e.treeAdapter.detachNode(i), a && dBn(e, a, i), fBn(e, r, n);
  }
}

function mBn(e, t) {
  e._appendCommentNode(t, e.openElements.currentTmplContentOrNode);
}

function hBn(e, t) {
  e._appendCommentNode(t, e.openElements.items[0]);
}

function gBn(e, t) {
  e._appendCommentNode(t, e.document);
}

function _Bn(e, t) {
  if (e.stopped = true, t.location) {
    let n = e.fragmentContext ? 0 : 2;
    for (let r = e.openElements.stackTop; r >= n; r--) e._setEndLocation(e.openElements.items[r], t);
    if (!e.fragmentContext && e.openElements.stackTop >= 0) {
      let n = e.openElements.items[0],
        r = e.treeAdapter.getNodeSourceCodeLocation(n);
      if (r && !r.endTag && (e._setEndLocation(n, t), e.openElements.stackTop >= 1)) {
        let n = e.openElements.items[1],
          r = e.treeAdapter.getNodeSourceCodeLocation(n);
        r && !r.endTag && e._setEndLocation(n, t);
      }
    }
  }
}

function vBn(e, t) {
  e._setDocumentType(t);
  let n = t.forceQuirks ? CK.QUIRKS : Rzn(t);
  Lzn(t) || e._err(t, hK.nonConformingDoctype), e.treeAdapter.setDocumentMode(e.document, n), e.insertionMode = FK.BEFORE_HTML;
}

function IK(e, t) {
  e._err(t, hK.missingDoctype, true), e.treeAdapter.setDocumentMode(e.document, CK.QUIRKS), e.insertionMode = FK.BEFORE_HTML, e._processToken(t);
}

function yBn(e, t) {
  t.tagID === $.HTML ? (e._insertElement(t, xK.HTML), e.insertionMode = FK.BEFORE_HEAD) : LK(e, t);
}

function bBn(e, t) {
  let n = t.tagID;
  (n === $.HTML || n === $.HEAD || n === $.BODY || n === $.BR) && LK(e, t);
}

function LK(e, t) {
  e._insertFakeRootElement(), e.insertionMode = FK.BEFORE_HEAD, e._processToken(t);
}

function xBn(e, t) {
  switch (t.tagID) {
    case $.HTML:
      GK(e, t);
      break;
    case $.HEAD:
      e._insertElement(t, xK.HTML), e.headElement = e.openElements.current, e.insertionMode = FK.IN_HEAD;
      break;
    default:
      RK(e, t);
  }
}

function SBn(e, t) {
  let n = t.tagID;
  n === $.HEAD || n === $.BODY || n === $.HTML || n === $.BR ? RK(e, t) : e._err(t, hK.endTagWithoutMatchingOpenElement);
}

function RK(e, t) {
  e._insertFakeElement(wK.HEAD, $.HEAD), e.headElement = e.openElements.current, e.insertionMode = FK.IN_HEAD, e._processToken(t);
}

function zK(e, t) {
  switch (t.tagID) {
    case $.HTML:
      GK(e, t);
      break;
    case $.BASE:
    case $.BASEFONT:
    case $.BGSOUND:
    case $.LINK:
    case $.META:
      e._appendElement(t, xK.HTML), t.ackSelfClosing = true;
      break;
    case $.TITLE:
      e._switchToTextParsing(t, OK.RCDATA);
      break;
    case $.NOSCRIPT:
      e.options.scriptingEnabled ? e._switchToTextParsing(t, OK.RAWTEXT) : (e._insertElement(t, xK.HTML), e.insertionMode = FK.IN_HEAD_NO_SCRIPT);
      break;
    case $.NOFRAMES:
    case $.STYLE:
      e._switchToTextParsing(t, OK.RAWTEXT);
      break;
    case $.SCRIPT:
      e._switchToTextParsing(t, OK.SCRIPT_DATA);
      break;
    case $.TEMPLATE:
      e._insertTemplate(t), e.activeFormattingElements.insertMarker(), e.framesetOk = false, e.insertionMode = FK.IN_TEMPLATE, e.tmplInsertionModeStack.unshift(FK.IN_TEMPLATE);
      break;
    case $.HEAD:
      e._err(t, hK.misplacedStartTagForHeadElement);
      break;
    default:
      VK(e, t);
  }
}

function CBn(e, t) {
  switch (t.tagID) {
    case $.HEAD:
      e.openElements.pop(), e.insertionMode = FK.AFTER_HEAD;
      break;
    case $.BODY:
    case $.BR:
    case $.HTML:
      VK(e, t);
      break;
    case $.TEMPLATE:
      BK(e, t);
      break;
    default:
      e._err(t, hK.endTagWithoutMatchingOpenElement);
  }
}

function BK(e, t) {
  e.openElements.tmplCount > 0 ? (e.openElements.generateImpliedEndTagsThoroughly(), e.openElements.currentTagId !== $.TEMPLATE && e._err(t, hK.closingOfElementWithOpenChildElements), e.openElements.popUntilTagNamePopped($.TEMPLATE), e.activeFormattingElements.clearToLastMarker(), e.tmplInsertionModeStack.shift(), e._resetInsertionMode()) : e._err(t, hK.endTagWithoutMatchingOpenElement);
}

function VK(e, t) {
  e.openElements.pop(), e.insertionMode = FK.AFTER_HEAD, e._processToken(t);
}

function wBn(e, t) {
  switch (t.tagID) {
    case $.HTML:
      GK(e, t);
      break;
    case $.BASEFONT:
    case $.BGSOUND:
    case $.HEAD:
    case $.LINK:
    case $.META:
    case $.NOFRAMES:
    case $.STYLE:
      zK(e, t);
      break;
    case $.NOSCRIPT:
      e._err(t, hK.nestedNoscriptInHead);
      break;
    default:
      HK(e, t);
  }
}

function TBn(e, t) {
  switch (t.tagID) {
    case $.NOSCRIPT:
      e.openElements.pop(), e.insertionMode = FK.IN_HEAD;
      break;
    case $.BR:
      HK(e, t);
      break;
    default:
      e._err(t, hK.endTagWithoutMatchingOpenElement);
  }
}

function HK(e, t) {
  let n = t.type === gK.EOF ? hK.openElementsLeftAfterEof : hK.disallowedContentInNoscriptInHead;
  e._err(t, n), e.openElements.pop(), e.insertionMode = FK.IN_HEAD, e._processToken(t);
}

function EBn(e, t) {
  switch (t.tagID) {
    case $.HTML:
      GK(e, t);
      break;
    case $.BODY:
      e._insertElement(t, xK.HTML), e.framesetOk = false, e.insertionMode = FK.IN_BODY;
      break;
    case $.FRAMESET:
      e._insertElement(t, xK.HTML), e.insertionMode = FK.IN_FRAMESET;
      break;
    case $.BASE:
    case $.BASEFONT:
    case $.BGSOUND:
    case $.LINK:
    case $.META:
    case $.NOFRAMES:
    case $.SCRIPT:
    case $.STYLE:
    case $.TEMPLATE:
    case $.TITLE:
      e._err(t, hK.abandonedHeadElementChild), e.openElements.push(e.headElement, $.HEAD), zK(e, t), e.openElements.remove(e.headElement);
      break;
    case $.HEAD:
      e._err(t, hK.misplacedStartTagForHeadElement);
      break;
    default:
      UK(e, t);
  }
}

function DBn(e, t) {
  switch (t.tagID) {
    case $.BODY:
    case $.HTML:
    case $.BR:
      UK(e, t);
      break;
    case $.TEMPLATE:
      BK(e, t);
      break;
    default:
      e._err(t, hK.endTagWithoutMatchingOpenElement);
  }
}

function UK(e, t) {
  e._insertFakeElement(wK.BODY, $.BODY), e.insertionMode = FK.IN_BODY, WK(e, t);
}

function WK(e, t) {
  switch (t.type) {
    case gK.CHARACTER:
      kBn(e, t);
      break;
    case gK.WHITESPACE_CHARACTER:
      OBn(e, t);
      break;
    case gK.COMMENT:
      mBn(e, t);
      break;
    case gK.START_TAG:
      GK(e, t);
      break;
    case gK.END_TAG:
      KK(e, t);
      break;
    case gK.EOF:
      yVn(e, t);
  }
}

function OBn(e, t) {
  e._reconstructActiveFormattingElements(), e._insertCharacters(t);
}

function kBn(e, t) {
  e._reconstructActiveFormattingElements(), e._insertCharacters(t), e.framesetOk = false;
}

function ABn(e, t) {
  e.openElements.tmplCount === 0 && e.treeAdapter.adoptAttributes(e.openElements.items[0], t.attrs);
}

function jBn(e, t) {
  let n = e.openElements.tryPeekProperlyNestedBodyElement();
  n && e.openElements.tmplCount === 0 && (e.framesetOk = false, e.treeAdapter.adoptAttributes(n, t.attrs));
}

function MBn(e, t) {
  let n = e.openElements.tryPeekProperlyNestedBodyElement();
  e.framesetOk && n && (e.treeAdapter.detachNode(n), e.openElements.popAllUpToHtmlElement(), e._insertElement(t, xK.HTML), e.insertionMode = FK.IN_FRAMESET);
}

function NBn(e, t) {
  e.openElements.hasInButtonScope($.P) && e._closePElement(), e._insertElement(t, xK.HTML);
}

function PBn(e, t) {
  e.openElements.hasInButtonScope($.P) && e._closePElement(), e.openElements.currentTagId !== void 0 && ozn.has(e.openElements.currentTagId) && e.openElements.pop(), e._insertElement(t, xK.HTML);
}

function FBn(e, t) {
  e.openElements.hasInButtonScope($.P) && e._closePElement(), e._insertElement(t, xK.HTML), e.skipNextNewLine = true, e.framesetOk = false;
}

function IBn(e, t) {
  let n = e.openElements.tmplCount > 0;
  (!e.formElement || n) && (e.openElements.hasInButtonScope($.P) && e._closePElement(), e._insertElement(t, xK.HTML), n || (e.formElement = e.openElements.current));
}

function LBn(e, t) {
  e.framesetOk = false;
  let n = t.tagID;
  for (let t = e.openElements.stackTop; t >= 0; t--) {
    let r = e.openElements.tagIDs[t];
    if (n === $.LI && r === $.LI || (n === $.DD || n === $.DT) && (r === $.DD || r === $.DT)) {
      e.openElements.generateImpliedEndTagsWithExclusion(r), e.openElements.popUntilTagNamePopped(r);
      break;
    }
    if (r !== $.ADDRESS && r !== $.DIV && r !== $.P && e._isSpecialElement(e.openElements.items[t], r)) break;
  }
  e.openElements.hasInButtonScope($.P) && e._closePElement(), e._insertElement(t, xK.HTML);
}

function RBn(e, t) {
  e.openElements.hasInButtonScope($.P) && e._closePElement(), e._insertElement(t, xK.HTML), e.tokenizer.state = OK.PLAINTEXT;
}

function zBn(e, t) {
  e.openElements.hasInScope($.BUTTON) && (e.openElements.generateImpliedEndTags(), e.openElements.popUntilTagNamePopped($.BUTTON)), e._reconstructActiveFormattingElements(), e._insertElement(t, xK.HTML), e.framesetOk = false;
}

function BBn(e, t) {
  let n = e.activeFormattingElements.getElementEntryInScopeWithTagName(wK.A);
  n && (pBn(e, t), e.openElements.remove(n.element), e.activeFormattingElements.removeEntry(n)), e._reconstructActiveFormattingElements(), e._insertElement(t, xK.HTML), e.activeFormattingElements.pushElement(e.openElements.current, t);
}

function VBn(e, t) {
  e._reconstructActiveFormattingElements(), e._insertElement(t, xK.HTML), e.activeFormattingElements.pushElement(e.openElements.current, t);
}

function HBn(e, t) {
  e._reconstructActiveFormattingElements(), e.openElements.hasInScope($.NOBR) && (pBn(e, t), e._reconstructActiveFormattingElements()), e._insertElement(t, xK.HTML), e.activeFormattingElements.pushElement(e.openElements.current, t);
}

function UBn(e, t) {
  e._reconstructActiveFormattingElements(), e._insertElement(t, xK.HTML), e.activeFormattingElements.insertMarker(), e.framesetOk = false;
}

function WBn(e, t) {
  e.treeAdapter.getDocumentMode(e.document) !== CK.QUIRKS && e.openElements.hasInButtonScope($.P) && e._closePElement(), e._insertElement(t, xK.HTML), e.framesetOk = false, e.insertionMode = FK.IN_TABLE;
}

function GBn(e, t) {
  e._reconstructActiveFormattingElements(), e._appendElement(t, xK.HTML), e.framesetOk = false, t.ackSelfClosing = true;
}

function KBn(e) {
  let t = qRn(e, SK.TYPE);
  return t != null && t.toLowerCase() === eBn;
}

function qBn(e, t) {
  e._reconstructActiveFormattingElements(), e._appendElement(t, xK.HTML), KBn(t) || (e.framesetOk = false), t.ackSelfClosing = true;
}

function JBn(e, t) {
  e._appendElement(t, xK.HTML), t.ackSelfClosing = true;
}

function YBn(e, t) {
  e.openElements.hasInButtonScope($.P) && e._closePElement(), e._appendElement(t, xK.HTML), e.framesetOk = false, t.ackSelfClosing = true;
}

function XBn(e, t) {
  t.tagName = wK.IMG, t.tagID = $.IMG, GBn(e, t);
}

function ZBn(e, t) {
  e._insertElement(t, xK.HTML), e.skipNextNewLine = true, e.tokenizer.state = OK.RCDATA, e.originalInsertionMode = e.insertionMode, e.framesetOk = false, e.insertionMode = FK.TEXT;
}

function QBn(e, t) {
  e.openElements.hasInButtonScope($.P) && e._closePElement(), e._reconstructActiveFormattingElements(), e.framesetOk = false, e._switchToTextParsing(t, OK.RAWTEXT);
}

function $Bn(e, t) {
  e.framesetOk = false, e._switchToTextParsing(t, OK.RAWTEXT);
}

function eVn(e, t) {
  e._switchToTextParsing(t, OK.RAWTEXT);
}

function tVn(e, t) {
  e._reconstructActiveFormattingElements(), e._insertElement(t, xK.HTML), e.framesetOk = false, e.insertionMode = e.insertionMode === FK.IN_TABLE || e.insertionMode === FK.IN_CAPTION || e.insertionMode === FK.IN_TABLE_BODY || e.insertionMode === FK.IN_ROW || e.insertionMode === FK.IN_CELL ? FK.IN_SELECT_IN_TABLE : FK.IN_SELECT;
}

function nVn(e, t) {
  e.openElements.currentTagId === $.OPTION && e.openElements.pop(), e._reconstructActiveFormattingElements(), e._insertElement(t, xK.HTML);
}

function rVn(e, t) {
  e.openElements.hasInScope($.RUBY) && e.openElements.generateImpliedEndTags(), e._insertElement(t, xK.HTML);
}

function iVn(e, t) {
  e.openElements.hasInScope($.RUBY) && e.openElements.generateImpliedEndTagsWithExclusion($.RTC), e._insertElement(t, xK.HTML);
}

function aVn(e, t) {
  e._reconstructActiveFormattingElements(), qzn(t), Yzn(t), t.selfClosing ? e._appendElement(t, xK.MATHML) : e._insertElement(t, xK.MATHML), t.ackSelfClosing = true;
}

function oVn(e, t) {
  e._reconstructActiveFormattingElements(), Jzn(t), Yzn(t), t.selfClosing ? e._appendElement(t, xK.SVG) : e._insertElement(t, xK.SVG), t.ackSelfClosing = true;
}

function sVn(e, t) {
  e._reconstructActiveFormattingElements(), e._insertElement(t, xK.HTML);
}

function GK(e, t) {
  switch (t.tagID) {
    case $.I:
    case $.S:
    case $.B:
    case $.U:
    case $.EM:
    case $.TT:
    case $.BIG:
    case $.CODE:
    case $.FONT:
    case $.SMALL:
    case $.STRIKE:
    case $.STRONG:
      VBn(e, t);
      break;
    case $.A:
      BBn(e, t);
      break;
    case $.H1:
    case $.H2:
    case $.H3:
    case $.H4:
    case $.H5:
    case $.H6:
      PBn(e, t);
      break;
    case $.P:
    case $.DL:
    case $.OL:
    case $.UL:
    case $.DIV:
    case $.DIR:
    case $.NAV:
    case $.MAIN:
    case $.MENU:
    case $.ASIDE:
    case $.CENTER:
    case $.FIGURE:
    case $.FOOTER:
    case $.HEADER:
    case $.HGROUP:
    case $.DIALOG:
    case $.DETAILS:
    case $.ADDRESS:
    case $.ARTICLE:
    case $.SEARCH:
    case $.SECTION:
    case $.SUMMARY:
    case $.FIELDSET:
    case $.BLOCKQUOTE:
    case $.FIGCAPTION:
      NBn(e, t);
      break;
    case $.LI:
    case $.DD:
    case $.DT:
      LBn(e, t);
      break;
    case $.BR:
    case $.IMG:
    case $.WBR:
    case $.AREA:
    case $.EMBED:
    case $.KEYGEN:
      GBn(e, t);
      break;
    case $.HR:
      YBn(e, t);
      break;
    case $.RB:
    case $.RTC:
      rVn(e, t);
      break;
    case $.RT:
    case $.RP:
      iVn(e, t);
      break;
    case $.PRE:
    case $.LISTING:
      FBn(e, t);
      break;
    case $.XMP:
      QBn(e, t);
      break;
    case $.SVG:
      oVn(e, t);
      break;
    case $.HTML:
      ABn(e, t);
      break;
    case $.BASE:
    case $.LINK:
    case $.META:
    case $.STYLE:
    case $.TITLE:
    case $.SCRIPT:
    case $.BGSOUND:
    case $.BASEFONT:
    case $.TEMPLATE:
      zK(e, t);
      break;
    case $.BODY:
      jBn(e, t);
      break;
    case $.FORM:
      IBn(e, t);
      break;
    case $.NOBR:
      HBn(e, t);
      break;
    case $.MATH:
      aVn(e, t);
      break;
    case $.TABLE:
      WBn(e, t);
      break;
    case $.INPUT:
      qBn(e, t);
      break;
    case $.PARAM:
    case $.TRACK:
    case $.SOURCE:
      JBn(e, t);
      break;
    case $.IMAGE:
      XBn(e, t);
      break;
    case $.BUTTON:
      zBn(e, t);
      break;
    case $.APPLET:
    case $.OBJECT:
    case $.MARQUEE:
      UBn(e, t);
      break;
    case $.IFRAME:
      $Bn(e, t);
      break;
    case $.SELECT:
      tVn(e, t);
      break;
    case $.OPTION:
    case $.OPTGROUP:
      nVn(e, t);
      break;
    case $.NOEMBED:
    case $.NOFRAMES:
      eVn(e, t);
      break;
    case $.FRAMESET:
      MBn(e, t);
      break;
    case $.TEXTAREA:
      ZBn(e, t);
      break;
    case $.NOSCRIPT:
      e.options.scriptingEnabled ? eVn(e, t) : sVn(e, t);
      break;
    case $.PLAINTEXT:
      RBn(e, t);
      break;
    case $.COL:
    case $.TH:
    case $.TD:
    case $.TR:
    case $.HEAD:
    case $.FRAME:
    case $.TBODY:
    case $.TFOOT:
    case $.THEAD:
    case $.CAPTION:
    case $.COLGROUP:
      break;
    default:
      sVn(e, t);
  }
}

function cVn(e, t) {
  if (e.openElements.hasInScope($.BODY) && (e.insertionMode = FK.AFTER_BODY, e.options.sourceCodeLocationInfo)) {
    let n = e.openElements.tryPeekProperlyNestedBodyElement();
    n && e._setEndLocation(n, t);
  }
}

function lVn(e, t) {
  e.openElements.hasInScope($.BODY) && (e.insertionMode = FK.AFTER_BODY, XVn(e, t));
}

function uVn(e, t) {
  let n = t.tagID;
  e.openElements.hasInScope(n) && (e.openElements.generateImpliedEndTags(), e.openElements.popUntilTagNamePopped(n));
}

function dVn(e) {
  let t = e.openElements.tmplCount > 0,
    {
      formElement: n
    } = e;
  t || (e.formElement = null), (n || t) && e.openElements.hasInScope($.FORM) && (e.openElements.generateImpliedEndTags(), t ? e.openElements.popUntilTagNamePopped($.FORM) : n && e.openElements.remove(n));
}

function fVn(e) {
  e.openElements.hasInButtonScope($.P) || e._insertFakeElement(wK.P, $.P), e._closePElement();
}

function pVn(e) {
  e.openElements.hasInListItemScope($.LI) && (e.openElements.generateImpliedEndTagsWithExclusion($.LI), e.openElements.popUntilTagNamePopped($.LI));
}

function mVn(e, t) {
  let n = t.tagID;
  e.openElements.hasInScope(n) && (e.openElements.generateImpliedEndTagsWithExclusion(n), e.openElements.popUntilTagNamePopped(n));
}

function hVn(e) {
  e.openElements.hasNumberedHeaderInScope() && (e.openElements.generateImpliedEndTags(), e.openElements.popUntilNumberedHeaderPopped());
}

function gVn(e, t) {
  let n = t.tagID;
  e.openElements.hasInScope(n) && (e.openElements.generateImpliedEndTags(), e.openElements.popUntilTagNamePopped(n), e.activeFormattingElements.clearToLastMarker());
}

function _Vn(e) {
  e._reconstructActiveFormattingElements(), e._insertFakeElement(wK.BR, $.BR), e.openElements.pop(), e.framesetOk = false;
}

function vVn(e, t) {
  let n = t.tagName,
    r = t.tagID;
  for (let t = e.openElements.stackTop; t > 0; t--) {
    let i = e.openElements.items[t],
      a = e.openElements.tagIDs[t];
    if (r === a && (r !== $.UNKNOWN || e.treeAdapter.getTagName(i) === n)) {
      e.openElements.generateImpliedEndTagsWithExclusion(r), e.openElements.stackTop >= t && e.openElements.shortenToLength(t);
      break;
    }
    if (e._isSpecialElement(i, a)) break;
  }
}

function KK(e, t) {
  switch (t.tagID) {
    case $.A:
    case $.B:
    case $.I:
    case $.S:
    case $.U:
    case $.EM:
    case $.TT:
    case $.BIG:
    case $.CODE:
    case $.FONT:
    case $.NOBR:
    case $.SMALL:
    case $.STRIKE:
    case $.STRONG:
      pBn(e, t);
      break;
    case $.P:
      fVn(e);
      break;
    case $.DL:
    case $.UL:
    case $.OL:
    case $.DIR:
    case $.DIV:
    case $.NAV:
    case $.PRE:
    case $.MAIN:
    case $.MENU:
    case $.ASIDE:
    case $.BUTTON:
    case $.CENTER:
    case $.FIGURE:
    case $.FOOTER:
    case $.HEADER:
    case $.HGROUP:
    case $.DIALOG:
    case $.ADDRESS:
    case $.ARTICLE:
    case $.DETAILS:
    case $.SEARCH:
    case $.SECTION:
    case $.SUMMARY:
    case $.LISTING:
    case $.FIELDSET:
    case $.BLOCKQUOTE:
    case $.FIGCAPTION:
      uVn(e, t);
      break;
    case $.LI:
      pVn(e);
      break;
    case $.DD:
    case $.DT:
      mVn(e, t);
      break;
    case $.H1:
    case $.H2:
    case $.H3:
    case $.H4:
    case $.H5:
    case $.H6:
      hVn(e);
      break;
    case $.BR:
      _Vn(e);
      break;
    case $.BODY:
      cVn(e, t);
      break;
    case $.HTML:
      lVn(e, t);
      break;
    case $.FORM:
      dVn(e);
      break;
    case $.APPLET:
    case $.OBJECT:
    case $.MARQUEE:
      gVn(e, t);
      break;
    case $.TEMPLATE:
      BK(e, t);
      break;
    default:
      vVn(e, t);
  }
}

function yVn(e, t) {
  e.tmplInsertionModeStack.length > 0 ? JVn(e, t) : _Bn(e, t);
}

function bVn(e, t) {
  var n;
  t.tagID === $.SCRIPT && ((n = e.scriptHandler) == null || n.call(e, e.openElements.current)), e.openElements.pop(), e.insertionMode = e.originalInsertionMode;
}

function xVn(e, t) {
  e._err(t, hK.eofInElementThatCanContainOnlyText), e.openElements.pop(), e.insertionMode = e.originalInsertionMode, e.onEof(t);
}

function SVn(e, t) {
  if (e.openElements.currentTagId !== void 0 && iBn.has(e.openElements.currentTagId)) switch (e.pendingCharacterTokens.length = 0, e.hasNonWhitespacePendingCharacterToken = false, e.originalInsertionMode = e.insertionMode, e.insertionMode = FK.IN_TABLE_TEXT, t.type) {
    case gK.CHARACTER:
      MVn(e, t);
      break;
    case gK.WHITESPACE_CHARACTER:
      jVn(e, t);
  } else YK(e, t);
}

function CVn(e, t) {
  e.openElements.clearBackToTableContext(), e.activeFormattingElements.insertMarker(), e._insertElement(t, xK.HTML), e.insertionMode = FK.IN_CAPTION;
}

function wVn(e, t) {
  e.openElements.clearBackToTableContext(), e._insertElement(t, xK.HTML), e.insertionMode = FK.IN_COLUMN_GROUP;
}

function TVn(e, t) {
  e.openElements.clearBackToTableContext(), e._insertFakeElement(wK.COLGROUP, $.COLGROUP), e.insertionMode = FK.IN_COLUMN_GROUP, IVn(e, t);
}

function EVn(e, t) {
  e.openElements.clearBackToTableContext(), e._insertElement(t, xK.HTML), e.insertionMode = FK.IN_TABLE_BODY;
}

function DVn(e, t) {
  e.openElements.clearBackToTableContext(), e._insertFakeElement(wK.TBODY, $.TBODY), e.insertionMode = FK.IN_TABLE_BODY, QK(e, t);
}

function OVn(e, t) {
  e.openElements.hasInTableScope($.TABLE) && (e.openElements.popUntilTagNamePopped($.TABLE), e._resetInsertionMode(), e._processStartTag(t));
}

function kVn(e, t) {
  KBn(t) ? e._appendElement(t, xK.HTML) : YK(e, t), t.ackSelfClosing = true;
}

function AVn(e, t) {
  !e.formElement && e.openElements.tmplCount === 0 && (e._insertElement(t, xK.HTML), e.formElement = e.openElements.current, e.openElements.pop());
}

function qK(e, t) {
  switch (t.tagID) {
    case $.TD:
    case $.TH:
    case $.TR:
      DVn(e, t);
      break;
    case $.STYLE:
    case $.SCRIPT:
    case $.TEMPLATE:
      zK(e, t);
      break;
    case $.COL:
      TVn(e, t);
      break;
    case $.FORM:
      AVn(e, t);
      break;
    case $.TABLE:
      OVn(e, t);
      break;
    case $.TBODY:
    case $.TFOOT:
    case $.THEAD:
      EVn(e, t);
      break;
    case $.INPUT:
      kVn(e, t);
      break;
    case $.CAPTION:
      CVn(e, t);
      break;
    case $.COLGROUP:
      wVn(e, t);
      break;
    default:
      YK(e, t);
  }
}

function JK(e, t) {
  switch (t.tagID) {
    case $.TABLE:
      e.openElements.hasInTableScope($.TABLE) && (e.openElements.popUntilTagNamePopped($.TABLE), e._resetInsertionMode());
      break;
    case $.TEMPLATE:
      BK(e, t);
      break;
    case $.BODY:
    case $.CAPTION:
    case $.COL:
    case $.COLGROUP:
    case $.HTML:
    case $.TBODY:
    case $.TD:
    case $.TFOOT:
    case $.TH:
    case $.THEAD:
    case $.TR:
      break;
    default:
      YK(e, t);
  }
}

function YK(e, t) {
  let n = e.fosterParentingEnabled;
  e.fosterParentingEnabled = true, WK(e, t), e.fosterParentingEnabled = n;
}

function jVn(e, t) {
  e.pendingCharacterTokens.push(t);
}

function MVn(e, t) {
  e.pendingCharacterTokens.push(t), e.hasNonWhitespacePendingCharacterToken = true;
}

function XK(e, t) {
  let n = 0;
  if (e.hasNonWhitespacePendingCharacterToken) for (; n < e.pendingCharacterTokens.length; n++) YK(e, e.pendingCharacterTokens[n]);else for (; n < e.pendingCharacterTokens.length; n++) e._insertCharacters(e.pendingCharacterTokens[n]);
  e.insertionMode = e.originalInsertionMode, e._processToken(t);
}

var NVn = new Set([$.CAPTION, $.COL, $.COLGROUP, $.TBODY, $.TD, $.TFOOT, $.TH, $.THEAD, $.TR]);
function PVn(e, t) {
  let n = t.tagID;
  NVn.has(n) ? e.openElements.hasInTableScope($.CAPTION) && (e.openElements.generateImpliedEndTags(), e.openElements.popUntilTagNamePopped($.CAPTION), e.activeFormattingElements.clearToLastMarker(), e.insertionMode = FK.IN_TABLE, qK(e, t)) : GK(e, t);
}

function FVn(e, t) {
  let n = t.tagID;
  switch (n) {
    case $.CAPTION:
    case $.TABLE:
      e.openElements.hasInTableScope($.CAPTION) && (e.openElements.generateImpliedEndTags(), e.openElements.popUntilTagNamePopped($.CAPTION), e.activeFormattingElements.clearToLastMarker(), e.insertionMode = FK.IN_TABLE, n === $.TABLE && JK(e, t));
      break;
    case $.BODY:
    case $.COL:
    case $.COLGROUP:
    case $.HTML:
    case $.TBODY:
    case $.TD:
    case $.TFOOT:
    case $.TH:
    case $.THEAD:
    case $.TR:
      break;
    default:
      KK(e, t);
  }
}

function IVn(e, t) {
  switch (t.tagID) {
    case $.HTML:
      GK(e, t);
      break;
    case $.COL:
      e._appendElement(t, xK.HTML), t.ackSelfClosing = true;
      break;
    case $.TEMPLATE:
      zK(e, t);
      break;
    default:
      ZK(e, t);
  }
}

function LVn(e, t) {
  switch (t.tagID) {
    case $.COLGROUP:
      e.openElements.currentTagId === $.COLGROUP && (e.openElements.pop(), e.insertionMode = FK.IN_TABLE);
      break;
    case $.TEMPLATE:
      BK(e, t);
      break;
    case $.COL:
      break;
    default:
      ZK(e, t);
  }
}

function ZK(e, t) {
  e.openElements.currentTagId === $.COLGROUP && (e.openElements.pop(), e.insertionMode = FK.IN_TABLE, e._processToken(t));
}

function QK(e, t) {
  switch (t.tagID) {
    case $.TR:
      e.openElements.clearBackToTableBodyContext(), e._insertElement(t, xK.HTML), e.insertionMode = FK.IN_ROW;
      break;
    case $.TH:
    case $.TD:
      e.openElements.clearBackToTableBodyContext(), e._insertFakeElement(wK.TR, $.TR), e.insertionMode = FK.IN_ROW, $K(e, t);
      break;
    case $.CAPTION:
    case $.COL:
    case $.COLGROUP:
    case $.TBODY:
    case $.TFOOT:
    case $.THEAD:
      e.openElements.hasTableBodyContextInTableScope() && (e.openElements.clearBackToTableBodyContext(), e.openElements.pop(), e.insertionMode = FK.IN_TABLE, qK(e, t));
      break;
    default:
      qK(e, t);
  }
}

function RVn(e, t) {
  let n = t.tagID;
  switch (t.tagID) {
    case $.TBODY:
    case $.TFOOT:
    case $.THEAD:
      e.openElements.hasInTableScope(n) && (e.openElements.clearBackToTableBodyContext(), e.openElements.pop(), e.insertionMode = FK.IN_TABLE);
      break;
    case $.TABLE:
      e.openElements.hasTableBodyContextInTableScope() && (e.openElements.clearBackToTableBodyContext(), e.openElements.pop(), e.insertionMode = FK.IN_TABLE, JK(e, t));
      break;
    case $.BODY:
    case $.CAPTION:
    case $.COL:
    case $.COLGROUP:
    case $.HTML:
    case $.TD:
    case $.TH:
    case $.TR:
      break;
    default:
      JK(e, t);
  }
}

function $K(e, t) {
  switch (t.tagID) {
    case $.TH:
    case $.TD:
      e.openElements.clearBackToTableRowContext(), e._insertElement(t, xK.HTML), e.insertionMode = FK.IN_CELL, e.activeFormattingElements.insertMarker();
      break;
    case $.CAPTION:
    case $.COL:
    case $.COLGROUP:
    case $.TBODY:
    case $.TFOOT:
    case $.THEAD:
    case $.TR:
      e.openElements.hasInTableScope($.TR) && (e.openElements.clearBackToTableRowContext(), e.openElements.pop(), e.insertionMode = FK.IN_TABLE_BODY, QK(e, t));
      break;
    default:
      qK(e, t);
  }
}

function zVn(e, t) {
  switch (t.tagID) {
    case $.TR:
      e.openElements.hasInTableScope($.TR) && (e.openElements.clearBackToTableRowContext(), e.openElements.pop(), e.insertionMode = FK.IN_TABLE_BODY);
      break;
    case $.TABLE:
      e.openElements.hasInTableScope($.TR) && (e.openElements.clearBackToTableRowContext(), e.openElements.pop(), e.insertionMode = FK.IN_TABLE_BODY, RVn(e, t));
      break;
    case $.TBODY:
    case $.TFOOT:
    case $.THEAD:
      (e.openElements.hasInTableScope(t.tagID) || e.openElements.hasInTableScope($.TR)) && (e.openElements.clearBackToTableRowContext(), e.openElements.pop(), e.insertionMode = FK.IN_TABLE_BODY, RVn(e, t));
      break;
    case $.BODY:
    case $.CAPTION:
    case $.COL:
    case $.COLGROUP:
    case $.HTML:
    case $.TD:
    case $.TH:
      break;
    default:
      JK(e, t);
  }
}

function BVn(e, t) {
  let n = t.tagID;
  NVn.has(n) ? (e.openElements.hasInTableScope($.TD) || e.openElements.hasInTableScope($.TH)) && (e._closeTableCell(), $K(e, t)) : GK(e, t);
}

function VVn(e, t) {
  let n = t.tagID;
  switch (n) {
    case $.TD:
    case $.TH:
      e.openElements.hasInTableScope(n) && (e.openElements.generateImpliedEndTags(), e.openElements.popUntilTagNamePopped(n), e.activeFormattingElements.clearToLastMarker(), e.insertionMode = FK.IN_ROW);
      break;
    case $.TABLE:
    case $.TBODY:
    case $.TFOOT:
    case $.THEAD:
    case $.TR:
      e.openElements.hasInTableScope(n) && (e._closeTableCell(), zVn(e, t));
      break;
    case $.BODY:
    case $.CAPTION:
    case $.COL:
    case $.COLGROUP:
    case $.HTML:
      break;
    default:
      KK(e, t);
  }
}

function HVn(e, t) {
  switch (t.tagID) {
    case $.HTML:
      GK(e, t);
      break;
    case $.OPTION:
      e.openElements.currentTagId === $.OPTION && e.openElements.pop(), e._insertElement(t, xK.HTML);
      break;
    case $.OPTGROUP:
      e.openElements.currentTagId === $.OPTION && e.openElements.pop(), e.openElements.currentTagId === $.OPTGROUP && e.openElements.pop(), e._insertElement(t, xK.HTML);
      break;
    case $.HR:
      e.openElements.currentTagId === $.OPTION && e.openElements.pop(), e.openElements.currentTagId === $.OPTGROUP && e.openElements.pop(), e._appendElement(t, xK.HTML), t.ackSelfClosing = true;
      break;
    case $.INPUT:
    case $.KEYGEN:
    case $.TEXTAREA:
    case $.SELECT:
      e.openElements.hasInSelectScope($.SELECT) && (e.openElements.popUntilTagNamePopped($.SELECT), e._resetInsertionMode(), t.tagID !== $.SELECT && e._processStartTag(t));
      break;
    case $.SCRIPT:
    case $.TEMPLATE:
      zK(e, t);
  }
}

function UVn(e, t) {
  switch (t.tagID) {
    case $.OPTGROUP:
      e.openElements.stackTop > 0 && e.openElements.currentTagId === $.OPTION && e.openElements.tagIDs[e.openElements.stackTop - 1] === $.OPTGROUP && e.openElements.pop(), e.openElements.currentTagId === $.OPTGROUP && e.openElements.pop();
      break;
    case $.OPTION:
      e.openElements.currentTagId === $.OPTION && e.openElements.pop();
      break;
    case $.SELECT:
      e.openElements.hasInSelectScope($.SELECT) && (e.openElements.popUntilTagNamePopped($.SELECT), e._resetInsertionMode());
      break;
    case $.TEMPLATE:
      BK(e, t);
  }
}

function WVn(e, t) {
  let n = t.tagID;
  n === $.CAPTION || n === $.TABLE || n === $.TBODY || n === $.TFOOT || n === $.THEAD || n === $.TR || n === $.TD || n === $.TH ? (e.openElements.popUntilTagNamePopped($.SELECT), e._resetInsertionMode(), e._processStartTag(t)) : HVn(e, t);
}

function GVn(e, t) {
  let n = t.tagID;
  n === $.CAPTION || n === $.TABLE || n === $.TBODY || n === $.TFOOT || n === $.THEAD || n === $.TR || n === $.TD || n === $.TH ? e.openElements.hasInTableScope(n) && (e.openElements.popUntilTagNamePopped($.SELECT), e._resetInsertionMode(), e.onEndTag(t)) : UVn(e, t);
}

function KVn(e, t) {
  switch (t.tagID) {
    case $.BASE:
    case $.BASEFONT:
    case $.BGSOUND:
    case $.LINK:
    case $.META:
    case $.NOFRAMES:
    case $.SCRIPT:
    case $.STYLE:
    case $.TEMPLATE:
    case $.TITLE:
      zK(e, t);
      break;
    case $.CAPTION:
    case $.COLGROUP:
    case $.TBODY:
    case $.TFOOT:
    case $.THEAD:
      e.tmplInsertionModeStack[0] = FK.IN_TABLE, e.insertionMode = FK.IN_TABLE, qK(e, t);
      break;
    case $.COL:
      e.tmplInsertionModeStack[0] = FK.IN_COLUMN_GROUP, e.insertionMode = FK.IN_COLUMN_GROUP, IVn(e, t);
      break;
    case $.TR:
      e.tmplInsertionModeStack[0] = FK.IN_TABLE_BODY, e.insertionMode = FK.IN_TABLE_BODY, QK(e, t);
      break;
    case $.TD:
    case $.TH:
      e.tmplInsertionModeStack[0] = FK.IN_ROW, e.insertionMode = FK.IN_ROW, $K(e, t);
      break;
    default:
      e.tmplInsertionModeStack[0] = FK.IN_BODY, e.insertionMode = FK.IN_BODY, GK(e, t);
  }
}

function qVn(e, t) {
  t.tagID === $.TEMPLATE && BK(e, t);
}

function JVn(e, t) {
  e.openElements.tmplCount > 0 ? (e.openElements.popUntilTagNamePopped($.TEMPLATE), e.activeFormattingElements.clearToLastMarker(), e.tmplInsertionModeStack.shift(), e._resetInsertionMode(), e.onEof(t)) : _Bn(e, t);
}

function YVn(e, t) {
  t.tagID === $.HTML ? GK(e, t) : eq(e, t);
}

function XVn(e, t) {
  if (t.tagID === $.HTML) {
    if (e.fragmentContext || (e.insertionMode = FK.AFTER_AFTER_BODY), e.options.sourceCodeLocationInfo && e.openElements.tagIDs[0] === $.HTML) {
      e._setEndLocation(e.openElements.items[0], t);
      let n = e.openElements.items[1];
      n && !e.treeAdapter.getNodeSourceCodeLocation(n)?.endTag && e._setEndLocation(n, t);
    }
  } else eq(e, t);
}

function eq(e, t) {
  e.insertionMode = FK.IN_BODY, WK(e, t);
}

function ZVn(e, t) {
  switch (t.tagID) {
    case $.HTML:
      GK(e, t);
      break;
    case $.FRAMESET:
      e._insertElement(t, xK.HTML);
      break;
    case $.FRAME:
      e._appendElement(t, xK.HTML), t.ackSelfClosing = true;
      break;
    case $.NOFRAMES:
      zK(e, t);
  }
}

function QVn(e, t) {
  t.tagID === $.FRAMESET && !e.openElements.isRootHtmlElementCurrent() && (e.openElements.pop(), !e.fragmentContext && e.openElements.currentTagId !== $.FRAMESET && (e.insertionMode = FK.AFTER_FRAMESET));
}

function $Vn(e, t) {
  switch (t.tagID) {
    case $.HTML:
      GK(e, t);
      break;
    case $.NOFRAMES:
      zK(e, t);
  }
}

function eHn(e, t) {
  t.tagID === $.HTML && (e.insertionMode = FK.AFTER_AFTER_FRAMESET);
}

function tHn(e, t) {
  t.tagID === $.HTML ? GK(e, t) : tq(e, t);
}

function tq(e, t) {
  e.insertionMode = FK.IN_BODY, WK(e, t);
}

function nHn(e, t) {
  switch (t.tagID) {
    case $.HTML:
      GK(e, t);
      break;
    case $.NOFRAMES:
      zK(e, t);
  }
}

function rHn(e, t) {
  t.chars = `�`, e._insertCharacters(t);
}

function iHn(e, t) {
  e._insertCharacters(t), e.framesetOk = false;
}

function aHn(e) {
  for (; e.treeAdapter.getNamespaceURI(e.openElements.current) !== xK.HTML && e.openElements.currentTagId !== void 0 && !e._isIntegrationPoint(e.openElements.currentTagId, e.openElements.current);) e.openElements.pop();
}

function oHn(e, t) {
  if (Kzn(t)) aHn(e), e._startTagOutsideForeignContent(t);else {
    let n = e._getAdjustedCurrentElement(),
      r = e.treeAdapter.getNamespaceURI(n);
    r === xK.MATHML ? qzn(t) : r === xK.SVG && (Xzn(t), Jzn(t)), Yzn(t), t.selfClosing ? e._appendElement(t, r) : e._insertElement(t, r), t.ackSelfClosing = true;
  }
}

function sHn(e, t) {
  if (t.tagID === $.P || t.tagID === $.BR) aHn(e), e._endTagOutsideForeignContent(t);else for (let n = e.openElements.stackTop; n > 0; n--) {
    let r = e.openElements.items[n];
    if (e.treeAdapter.getNamespaceURI(r) === xK.HTML) {
      e._endTagOutsideForeignContent(t);
      break;
    }
    let i = e.treeAdapter.getTagName(r);
    if (i.toLowerCase() === t.tagName) {
      t.tagName = i, e.openElements.shortenToLength(n);
      break;
    }
  }
}

wK.AREA, wK.BASE, wK.BASEFONT, wK.BGSOUND, wK.BR, wK.COL, wK.EMBED, wK.FRAME, wK.HR, wK.IMG, wK.INPUT, wK.KEYGEN, wK.LINK, wK.META, wK.PARAM, wK.SOURCE, wK.TRACK, wK.WBR;
var nq = cHn(`end`);
var rq = cHn(`start`);
function cHn(e) {
  return t;
  function t(t) {
    let n = t && t.position && t.position[e] || {};
    if (typeof n.line == `number` && n.line > 0 && typeof n.column == `number` && n.column > 0) return {
      line: n.line,
      column: n.column,
      offset: typeof n.offset == `number` && n.offset > -1 ? n.offset : void 0
    };
  }
}

function lHn(e) {
  let t = rq(e),
    n = nq(e);
  if (t && n) return {
    start: t,
    end: n
  };
}

var uHn = /<(\/?)(iframe|noembed|noframes|plaintext|script|style|textarea|title|xmp)(?=[\t\n\f\r />])/gi;
var dHn = new Set([`mdxFlowExpression`, `mdxJsxFlowElement`, `mdxJsxTextElement`, `mdxTextExpression`, `mdxjsEsm`]);
var fHn = {
  sourceCodeLocationInfo: true,
  scriptingEnabled: false
};
function pHn(e, t) {
  let n = EHn(e),
    r = TRn(`type`, {
      handlers: {
        root: hHn,
        element: gHn,
        text: _Hn,
        comment: bHn,
        doctype: vHn,
        raw: xHn
      },
      unknown: SHn
    }),
    i = {
      parser: n ? new oBn(fHn) : oBn.getFragmentParser(void 0, fHn),
      handle(e) {
        r(e, i);
      },
      stitches: false,
      options: t || {}
    };
  r(e, i), iq(i, rq());
  let a = vRn(n ? i.parser.document : i.parser.getFragment(), {
    file: i.options.file
  });
  return i.stitches && WG(a, `comment`, function (e, t, n) {
    let r = e;
    if (r.value.stitch && n && t !== void 0) {
      let e = n.children;
      return e[t] = r.value.stitch, t;
    }
  }), a.type === `root` && a.children.length === 1 && a.children[0].type === e.type ? a.children[0] : a;
}

function mHn(e, t) {
  let n = -1;
  if (e) for (; ++n < e.length;) t.handle(e[n]);
}

function hHn(e, t) {
  mHn(e.children, t);
}

function gHn(e, t) {
  wHn(e, t), mHn(e.children, t), THn(e, t);
}

function _Hn(e, t) {
  t.parser.tokenizer.state > 4 && (t.parser.tokenizer.state = 0);
  let n = {
    type: gK.CHARACTER,
    chars: e.value,
    location: aq(e)
  };
  iq(t, rq(e)), t.parser.currentToken = n, t.parser._processToken(t.parser.currentToken);
}

function vHn(e, t) {
  let n = {
    type: gK.DOCTYPE,
    name: `html`,
    forceQuirks: false,
    publicId: ``,
    systemId: ``,
    location: aq(e)
  };
  iq(t, rq(e)), t.parser.currentToken = n, t.parser._processToken(t.parser.currentToken);
}

function yHn(e, t) {
  t.stitches = true;
  let n = DHn(e);
  `children` in e && `children` in n && (n.children = pHn({
    type: `root`,
    children: e.children
  }, t.options).children), bHn({
    type: `comment`,
    value: {
      stitch: n
    }
  }, t);
}

function bHn(e, t) {
  let n = e.value,
    r = {
      type: gK.COMMENT,
      data: n,
      location: aq(e)
    };
  iq(t, rq(e)), t.parser.currentToken = r, t.parser._processToken(t.parser.currentToken);
}

function xHn(e, t) {
  if (t.parser.tokenizer.preprocessor.html = ``, t.parser.tokenizer.preprocessor.pos = -1, t.parser.tokenizer.preprocessor.lastGapPos = -2, t.parser.tokenizer.preprocessor.gapStack = [], t.parser.tokenizer.preprocessor.skipNextNewLine = false, t.parser.tokenizer.preprocessor.lastChunkWritten = false, t.parser.tokenizer.preprocessor.endOfChunkHit = false, t.parser.tokenizer.preprocessor.isEol = false, CHn(t, rq(e)), t.parser.tokenizer.write(t.options.tagfilter ? e.value.replace(uHn, `&lt;$1$2`) : e.value, false), t.parser.tokenizer._runParsingLoop(), t.parser.tokenizer.state === 72 || t.parser.tokenizer.state === 78) {
    t.parser.tokenizer.preprocessor.lastChunkWritten = true;
    let e = t.parser.tokenizer._consume();
    t.parser.tokenizer._callState(e);
  }
}

function SHn(e, t) {
  let n = e;
  if (t.options.passThrough && t.options.passThrough.includes(n.type)) yHn(n, t);else {
    let e = ``;
    throw dHn.has(n.type) && (e = ". It looks like you are using MDX nodes with `hast-util-raw` (or `rehype-raw`). If you use this because you are using remark or rehype plugins that inject `'html'` nodes, then please raise an issue with that plugin, as its a bad and slow idea. If you use this because you are using markdown syntax, then you have to configure this utility (or plugin) to pass through these nodes (see `passThrough` in docs), but you can also migrate to use the MDX syntax"), Error("Cannot compile `" + n.type + "` node" + e);
  }
}

function iq(e, t) {
  CHn(e, t);
  let n = e.parser.tokenizer.currentCharacterToken;
  n && n.location && (n.location.endLine = e.parser.tokenizer.preprocessor.line, n.location.endCol = e.parser.tokenizer.preprocessor.col + 1, n.location.endOffset = e.parser.tokenizer.preprocessor.offset + 1, e.parser.currentToken = n, e.parser._processToken(e.parser.currentToken)), e.parser.tokenizer.paused = false, e.parser.tokenizer.inLoop = false, e.parser.tokenizer.active = false, e.parser.tokenizer.returnState = OK.DATA, e.parser.tokenizer.charRefCode = -1, e.parser.tokenizer.consumedAfterSnapshot = -1, e.parser.tokenizer.currentLocation = null, e.parser.tokenizer.currentCharacterToken = null, e.parser.tokenizer.currentToken = null, e.parser.tokenizer.currentAttr = {
    name: ``,
    value: ``
  };
}

function CHn(e, t) {
  if (t && t.offset !== void 0) {
    let n = {
      startLine: t.line,
      startCol: t.column,
      startOffset: t.offset,
      endLine: -1,
      endCol: -1,
      endOffset: -1
    };
    e.parser.tokenizer.preprocessor.lineStartPos = -t.column + 1, e.parser.tokenizer.preprocessor.droppedBufferSize = t.offset, e.parser.tokenizer.preprocessor.line = t.line, e.parser.tokenizer.currentLocation = n;
  }
}

function wHn(e, t) {
  let n = e.tagName.toLowerCase();
  if (t.parser.tokenizer.state === OK.PLAINTEXT) return;
  iq(t, rq(e));
  let r = t.parser.openElements.current,
    i = `namespaceURI` in r ? r.namespaceURI : uK.html;
  i === uK.html && n === `svg` && (i = uK.svg);
  let a = kRn({
      ...e,
      children: []
    }, {
      space: i === uK.svg ? `svg` : `html`
    }),
    o = {
      type: gK.START_TAG,
      tagName: n,
      tagID: TK(n),
      selfClosing: false,
      ackSelfClosing: false,
      attrs: `attrs` in a ? a.attrs : [],
      location: aq(e)
    };
  t.parser.currentToken = o, t.parser._processToken(t.parser.currentToken), t.parser.tokenizer.lastStartTagName = n;
}

function THn(e, t) {
  let n = e.tagName.toLowerCase();
  if (!t.parser.tokenizer.inForeignNode && RRn.includes(n) || t.parser.tokenizer.state === OK.PLAINTEXT) return;
  iq(t, nq(e));
  let r = {
    type: gK.END_TAG,
    tagName: n,
    tagID: TK(n),
    selfClosing: false,
    ackSelfClosing: false,
    attrs: [],
    location: aq(e)
  };
  t.parser.currentToken = r, t.parser._processToken(t.parser.currentToken), n === t.parser.tokenizer.lastStartTagName && (t.parser.tokenizer.state === OK.RCDATA || t.parser.tokenizer.state === OK.RAWTEXT || t.parser.tokenizer.state === OK.SCRIPT_DATA) && (t.parser.tokenizer.state = OK.DATA);
}

function EHn(e) {
  let t = e.type === `root` ? e.children[0] : e;
  return !!(t && (t.type === `doctype` || t.type === `element` && t.tagName.toLowerCase() === `html`));
}

function aq(e) {
  let t = rq(e) || {
      line: void 0,
      column: void 0,
      offset: void 0
    },
    n = nq(e) || {
      line: void 0,
      column: void 0,
      offset: void 0
    };
  return {
    startLine: t.line,
    startCol: t.column,
    startOffset: t.offset,
    endLine: n.line,
    endCol: n.column,
    endOffset: n.offset
  };
}

function DHn(e) {
  return `children` in e ? YG({
    ...e,
    children: []
  }) : YG(e);
}

function OHn(e) {
  return function (t, n) {
    return pHn(t, {
      ...e,
      file: n
    });
  };
}

var oq = [`ariaDescribedBy`, `ariaLabel`, `ariaLabelledBy`];
var sq = {
  ancestors: {
    tbody: [`table`],
    td: [`table`],
    th: [`table`],
    thead: [`table`],
    tfoot: [`table`],
    tr: [`table`]
  },
  attributes: {
    a: [...oq, `dataFootnoteBackref`, `dataFootnoteRef`, [`className`, `data-footnote-backref`], `href`],
    blockquote: [`cite`],
    code: [[`className`, /^language-./]],
    del: [`cite`],
    div: [`itemScope`, `itemType`],
    dl: [...oq],
    h2: [[`className`, `sr-only`]],
    img: [...oq, `longDesc`, `src`],
    input: [[`disabled`, true], [`type`, `checkbox`]],
    ins: [`cite`],
    li: [[`className`, `task-list-item`]],
    ol: [...oq, [`className`, `contains-task-list`]],
    q: [`cite`],
    section: [`dataFootnotes`, [`className`, `footnotes`]],
    source: [`srcSet`],
    summary: [...oq],
    table: [...oq],
    ul: [...oq, [`className`, `contains-task-list`]],
    "*": `abbr.accept.acceptCharset.accessKey.action.align.alt.axis.border.cellPadding.cellSpacing.char.charOff.charSet.checked.clear.colSpan.color.cols.compact.coords.dateTime.dir.encType.frame.hSpace.headers.height.hrefLang.htmlFor.id.isMap.itemProp.label.lang.maxLength.media.method.multiple.name.noHref.noShade.noWrap.open.prompt.readOnly.rev.rowSpan.rows.rules.scope.selected.shape.size.span.start.summary.tabIndex.title.useMap.vAlign.value.width`.split(`.`)
  },
  clobber: [`ariaDescribedBy`, `ariaLabelledBy`, `id`, `name`],
  clobberPrefix: `user-content-`,
  protocols: {
    cite: [`http`, `https`],
    href: [`http`, `https`, `irc`, `ircs`, `mailto`, `xmpp`],
    longDesc: [`http`, `https`],
    src: [`http`, `https`]
  },
  required: {
    input: {
      disabled: true,
      type: `checkbox`
    }
  },
  strip: [`script`],
  tagNames: `a.b.blockquote.br.code.dd.del.details.div.dl.dt.em.h1.h2.h3.h4.h5.h6.hr.i.img.input.ins.kbd.li.ol.p.picture.pre.q.rp.rt.ruby.s.samp.section.source.span.strike.strong.sub.summary.sup.table.tbody.td.tfoot.th.thead.tr.tt.ul.var`.split(`.`)
};
var cq = {}.hasOwnProperty;
function kHn(e, t) {
  let n = {
      type: `root`,
      children: []
    },
    r = AHn({
      schema: t ? {
        ...sq,
        ...t
      } : sq,
      stack: []
    }, e);
  return r && (Array.isArray(r) ? r.length === 1 ? n = r[0] : n.children = r : n = r), n;
}

function AHn(e, t) {
  if (t && typeof t == `object`) {
    let n = t;
    switch (typeof n.type == `string` ? n.type : ``) {
      case `comment`:
        return jHn(e, n);
      case `doctype`:
        return MHn(e, n);
      case `element`:
        return NHn(e, n);
      case `root`:
        return PHn(e, n);
      case `text`:
        return FHn(e, n);
    }
  }
}

function jHn(e, t) {
  if (e.schema.allowComments) {
    let e = typeof t.value == `string` ? t.value : ``,
      n = e.indexOf(`-->`),
      r = {
        type: `comment`,
        value: n < 0 ? e : e.slice(0, n)
      };
    return lq(r, t), r;
  }
}

function MHn(e, t) {
  if (e.schema.allowDoctypes) {
    let e = {
      type: `doctype`
    };
    return lq(e, t), e;
  }
}

function NHn(e, t) {
  let n = typeof t.tagName == `string` ? t.tagName : ``;
  e.stack.push(n);
  let r = IHn(e, t.children),
    i = LHn(e, t.properties);
  e.stack.pop();
  let a = false;
  if (n && n !== `*` && (!e.schema.tagNames || e.schema.tagNames.includes(n)) && (a = true, e.schema.ancestors && cq.call(e.schema.ancestors, n))) {
    let t = e.schema.ancestors[n],
      r = -1;
    for (a = false; ++r < t.length;) e.stack.includes(t[r]) && (a = true);
  }
  if (!a) return e.schema.strip && !e.schema.strip.includes(n) ? r : void 0;
  let o = {
    type: `element`,
    tagName: n,
    properties: i,
    children: r
  };
  return lq(o, t), o;
}

function PHn(e, t) {
  let n = {
    type: `root`,
    children: IHn(e, t.children)
  };
  return lq(n, t), n;
}

function FHn(e, t) {
  let n = {
    type: `text`,
    value: typeof t.value == `string` ? t.value : ``
  };
  return lq(n, t), n;
}

function IHn(e, t) {
  let n = [];
  if (Array.isArray(t)) {
    let r = t,
      i = -1;
    for (; ++i < r.length;) {
      let t = AHn(e, r[i]);
      t && (Array.isArray(t) ? n.push(...t) : n.push(t));
    }
  }
  return n;
}

function LHn(e, t) {
  let n = e.stack[e.stack.length - 1],
    r = e.schema.attributes,
    i = e.schema.required,
    a = r && cq.call(r, n) ? r[n] : void 0,
    o = r && cq.call(r, `*`) ? r[`*`] : void 0,
    s = t && typeof t == `object` ? t : {},
    c = {},
    l;
  for (l in s) if (cq.call(s, l)) {
    let t = s[l],
      n = RHn(e, HHn(a, l), l, t);
    n ??= RHn(e, HHn(o, l), l, t), n != null && (c[l] = n);
  }
  if (i && cq.call(i, n)) {
    let e = i[n];
    for (l in e) cq.call(e, l) && !cq.call(c, l) && (c[l] = e[l]);
  }
  return c;
}

function RHn(e, t, n, r) {
  return t ? Array.isArray(r) ? zHn(e, t, n, r) : BHn(e, t, n, r) : void 0;
}

function zHn(e, t, n, r) {
  let i = -1,
    a = [];
  for (; ++i < r.length;) {
    let o = BHn(e, t, n, r[i]);
    (typeof o == `number` || typeof o == `string`) && a.push(o);
  }
  return a;
}

function BHn(e, t, n, r) {
  if ((typeof r == `boolean` || typeof r == `number` || typeof r == `string`) && VHn(e, n, r)) {
    if (typeof t == `object` && t.length > 1) {
      let e = false,
        n = 0;
      for (; ++n < t.length;) {
        let i = t[n];
        if (i && typeof i == `object` && `flags` in i) {
          if (i.test(String(r))) {
            e = true;
            break;
          }
        } else if (i === r) {
          e = true;
          break;
        }
      }
      if (!e) return;
    }
    return e.schema.clobber && e.schema.clobberPrefix && e.schema.clobber.includes(n) ? e.schema.clobberPrefix + r : r;
  }
}

function VHn(e, t, n) {
  let r = e.schema.protocols && cq.call(e.schema.protocols, t) ? e.schema.protocols[t] : void 0;
  if (!r || r.length === 0) return true;
  let i = String(n),
    a = i.indexOf(`:`),
    o = i.indexOf(`?`),
    s = i.indexOf(`#`),
    c = i.indexOf(`/`);
  if (a < 0 || c > -1 && a > c || o > -1 && a > o || s > -1 && a > s) return true;
  let l = -1;
  for (; ++l < r.length;) {
    let e = r[l];
    if (a === e.length && i.slice(0, e.length) === e) return true;
  }
  return false;
}

function lq(e, t) {
  let n = lHn(t);
  t.data && (e.data = YG(t.data)), n && (e.position = n);
}

function HHn(e, t) {
  let n,
    r = -1;
  if (e) for (; ++r < e.length;) {
    let i = e[r],
      a = typeof i == `string` ? i : i[0];
    if (a === t) return i;
    a === `data*` && (n = i);
  }
  if (t.length > 4 && t.slice(0, 4).toLowerCase() === `data`) return n;
}

function UHn(e) {
  return function (t) {
    return kHn(t, e);
  };
}

function WHn(e, t) {
  let n = String(e);
  if (typeof t != `string`) throw TypeError(`Expected character`);
  let r = 0,
    i = n.indexOf(t);
  for (; i !== -1;) r++, i = n.indexOf(t, i + t.length);
  return r;
}

var uq = vq(/[A-Za-z]/);
var dq = vq(/[\dA-Za-z]/);
var GHn = vq(/[#-'*+\--9=?A-Z^-~]/);
function fq(e) {
  return e !== null && (e < 32 || e === 127);
}

var KHn = vq(/\d/);
var qHn = vq(/[\dA-Fa-f]/);
var JHn = vq(/[!-/:-@[-`{-~]/);
function pq(e) {
  return e !== null && e < -2;
}

function mq(e) {
  return e !== null && (e < 0 || e === 32);
}

function hq(e) {
  return e === -2 || e === -1 || e === 32;
}

var gq = vq(/\p{P}|\p{S}/u);
var _q = vq(/\s/);
function vq(e) {
  return t;
  function t(t) {
    return t !== null && t > -1 && e.test(String.fromCharCode(t));
  }
}

function YHn(e) {
  if (typeof e != `string`) throw TypeError(`Expected a string`);
  return e.replace(/[|\\{}()[\]^$+*?.]/g, `\\$&`).replace(/-/g, `\\x2d`);
}

function XHn(e, t, n) {
  let r = VG((n || {}).ignore || []),
    i = ZHn(t),
    a = -1;
  for (; ++a < i.length;) dLn(e, `text`, o);
  function o(e, t) {
    let n = -1,
      i;
    for (; ++n < t.length;) {
      let e = t[n],
        a = i ? i.children : void 0;
      if (r(e, a ? a.indexOf(e) : void 0, i)) return;
      i = e;
    }
    if (i) return s(e, t);
  }
  function s(e, t) {
    let n = t[t.length - 1],
      r = i[a][0],
      o = i[a][1],
      s = 0,
      c = n.children.indexOf(e),
      l = false,
      u = [];
    r.lastIndex = 0;
    let d = r.exec(e.value);
    for (; d;) {
      let n = d.index,
        i = {
          index: d.index,
          input: d.input,
          stack: [...t, e]
        },
        a = o(...d, i);
      if (typeof a == `string` && (a = a.length > 0 ? {
        type: `text`,
        value: a
      } : void 0), a === false ? r.lastIndex = n + 1 : (s !== n && u.push({
        type: `text`,
        value: e.value.slice(s, n)
      }), Array.isArray(a) ? u.push(...a) : a && u.push(a), s = n + d[0].length, l = true), !r.global) break;
      d = r.exec(e.value);
    }
    return l ? (s < e.value.length && u.push({
      type: `text`,
      value: e.value.slice(s)
    }), n.children.splice(c, 1, ...u)) : u = [e], c + u.length;
  }
}

function ZHn(e) {
  let t = [];
  if (!Array.isArray(e)) throw TypeError(`Expected find and replace tuple or list of tuples`);
  let n = !e[0] || Array.isArray(e[0]) ? e : [e],
    r = -1;
  for (; ++r < n.length;) {
    let e = n[r];
    t.push([QHn(e[0]), $Hn(e[1])]);
  }
  return t;
}

function QHn(e) {
  return typeof e == `string` ? new RegExp(YHn(e), `g`) : e;
}

function $Hn(e) {
  return typeof e == `function` ? e : function () {
    return e;
  };
}

var eUn = `phrasing`;
var tUn = [`autolink`, `link`, `image`, `label`];
function nUn() {
  return {
    transforms: [uUn],
    enter: {
      literalAutolink: iUn,
      literalAutolinkEmail: aUn,
      literalAutolinkHttp: aUn,
      literalAutolinkWww: aUn
    },
    exit: {
      literalAutolink: lUn,
      literalAutolinkEmail: cUn,
      literalAutolinkHttp: oUn,
      literalAutolinkWww: sUn
    }
  };
}

function rUn() {
  return {
    unsafe: [{
      character: `@`,
      before: `[+\\-.\\w]`,
      after: `[\\-.\\w]`,
      inConstruct: eUn,
      notInConstruct: tUn
    }, {
      character: `.`,
      before: `[Ww]`,
      after: `[\\-.\\w]`,
      inConstruct: eUn,
      notInConstruct: tUn
    }, {
      character: `:`,
      before: `[ps]`,
      after: `\\/`,
      inConstruct: eUn,
      notInConstruct: tUn
    }]
  };
}

function iUn(e) {
  this.enter({
    type: `link`,
    title: null,
    url: ``,
    children: []
  }, e);
}

function aUn(e) {
  this.config.enter.autolinkProtocol.call(this, e);
}

function oUn(e) {
  this.config.exit.autolinkProtocol.call(this, e);
}

function sUn(e) {
  this.config.exit.data.call(this, e);
  let t = this.stack[this.stack.length - 1];
  t.type, t.url = `http://` + this.sliceSerialize(e);
}

function cUn(e) {
  this.config.exit.autolinkEmail.call(this, e);
}

function lUn(e) {
  this.exit(e);
}

function uUn(e) {
  XHn(e, [[/(https?:\/\/|www(?=\.))([-.\w]+)([^ \t\r\n]*)/gi, dUn], [/(?<=^|\s|\p{P}|\p{S})([-.\w+]+)@([-\w]+(?:\.[-\w]+)+)/gu, fUn]], {
    ignore: [`link`, `linkReference`]
  });
}

function dUn(e, t, n, r, i) {
  let a = ``;
  if (!hUn(i) || (/^w/i.test(t) && (n = t + n, t = ``, a = `http://`), !pUn(n))) return false;
  let o = mUn(n + r);
  if (!o[0]) return false;
  let s = {
    type: `link`,
    title: null,
    url: a + t + o[0],
    children: [{
      type: `text`,
      value: t + o[0]
    }]
  };
  return o[1] ? [s, {
    type: `text`,
    value: o[1]
  }] : s;
}

function fUn(e, t, n, r) {
  return !hUn(r, true) || /[-\d_]$/.test(n) ? false : {
    type: `link`,
    title: null,
    url: `mailto:` + t + `@` + n,
    children: [{
      type: `text`,
      value: t + `@` + n
    }]
  };
}

function pUn(e) {
  let t = e.split(`.`);
  return !(t.length < 2 || t[t.length - 1] && (/_/.test(t[t.length - 1]) || !/[a-zA-Z\d]/.test(t[t.length - 1])) || t[t.length - 2] && (/_/.test(t[t.length - 2]) || !/[a-zA-Z\d]/.test(t[t.length - 2])));
}

function mUn(e) {
  let t = /[!"&'),.:;<>?\]}]+$/.exec(e);
  if (!t) return [e, void 0];
  e = e.slice(0, t.index);
  let n = t[0],
    r = n.indexOf(`)`),
    i = WHn(e, `(`),
    a = WHn(e, `)`);
  for (; r !== -1 && i > a;) e += n.slice(0, r + 1), n = n.slice(r + 1), r = n.indexOf(`)`), a++;
  return [e, n];
}

function hUn(e, t) {
  let n = e.input.charCodeAt(e.index - 1);
  return (e.index === 0 || _q(n) || gq(n)) && (!t || n !== 47);
}

function yq(e) {
  return e.replace(/[\t\n\r ]+/g, ` `).replace(/^ | $/g, ``).toLowerCase().toUpperCase();
}

TUn.peek = wUn;
function gUn() {
  this.buffer();
}

function _Un(e) {
  this.enter({
    type: `footnoteReference`,
    identifier: ``,
    label: ``
  }, e);
}

function vUn() {
  this.buffer();
}

function yUn(e) {
  this.enter({
    type: `footnoteDefinition`,
    identifier: ``,
    label: ``,
    children: []
  }, e);
}

function bUn(e) {
  let t = this.resume(),
    n = this.stack[this.stack.length - 1];
  n.type, n.identifier = yq(this.sliceSerialize(e)).toLowerCase(), n.label = t;
}

function xUn(e) {
  this.exit(e);
}

function SUn(e) {
  let t = this.resume(),
    n = this.stack[this.stack.length - 1];
  n.type, n.identifier = yq(this.sliceSerialize(e)).toLowerCase(), n.label = t;
}

function CUn(e) {
  this.exit(e);
}

function wUn() {
  return `[`;
}

function TUn(e, t, n, r) {
  let i = n.createTracker(r),
    a = i.move(`[^`),
    o = n.enter(`footnoteReference`),
    s = n.enter(`reference`);
  return a += i.move(n.safe(n.associationId(e), {
    after: `]`,
    before: a
  })), s(), o(), a += i.move(`]`), a;
}

function EUn() {
  return {
    enter: {
      gfmFootnoteCallString: gUn,
      gfmFootnoteCall: _Un,
      gfmFootnoteDefinitionLabelString: vUn,
      gfmFootnoteDefinition: yUn
    },
    exit: {
      gfmFootnoteCallString: bUn,
      gfmFootnoteCall: xUn,
      gfmFootnoteDefinitionLabelString: SUn,
      gfmFootnoteDefinition: CUn
    }
  };
}

function DUn(e) {
  let t = false;
  return e && e.firstLineBlank && (t = true), {
    handlers: {
      footnoteDefinition: n,
      footnoteReference: TUn
    },
    unsafe: [{
      character: `[`,
      inConstruct: [`label`, `phrasing`, `reference`]
    }]
  };
  function n(e, n, r, i) {
    let a = r.createTracker(i),
      o = a.move(`[^`),
      s = r.enter(`footnoteDefinition`),
      c = r.enter(`label`);
    return o += a.move(r.safe(r.associationId(e), {
      before: o,
      after: `]`
    })), c(), o += a.move(`]:`), e.children && e.children.length > 0 && (a.shift(4), o += a.move((t ? `
` : ` `) + r.indentLines(r.containerFlow(e, a.current()), t ? kUn : OUn))), s(), o;
  }
}

function OUn(e, t, n) {
  return t === 0 ? e : kUn(e, t, n);
}

function kUn(e, t, n) {
  return (n ? `` : `    `) + e;
}

var AUn = [`autolink`, `destinationLiteral`, `destinationRaw`, `reference`, `titleQuote`, `titleApostrophe`];
FUn.peek = IUn;
function jUn() {
  return {
    canContainEols: [`delete`],
    enter: {
      strikethrough: NUn
    },
    exit: {
      strikethrough: PUn
    }
  };
}

function MUn() {
  return {
    unsafe: [{
      character: `~`,
      inConstruct: `phrasing`,
      notInConstruct: AUn
    }],
    handlers: {
      delete: FUn
    }
  };
}

function NUn(e) {
  this.enter({
    type: `delete`,
    children: []
  }, e);
}

function PUn(e) {
  this.exit(e);
}

function FUn(e, t, n, r) {
  let i = n.createTracker(r),
    a = n.enter(`strikethrough`),
    o = i.move(`~~`);
  return o += n.containerPhrasing(e, {
    ...i.current(),
    before: o,
    after: `~`
  }), o += i.move(`~~`), a(), o;
}

function IUn() {
  return `~`;
}

function LUn(e) {
  return e.length;
}

function RUn(e, t) {
  let n = t || {},
    r = (n.align || []).concat(),
    i = n.stringLength || LUn,
    a = [],
    o = [],
    s = [],
    c = [],
    l = 0,
    u = -1;
  for (; ++u < e.length;) {
    let t = [],
      r = [],
      a = -1;
    for (e[u].length > l && (l = e[u].length); ++a < e[u].length;) {
      let o = zUn(e[u][a]);
      if (n.alignDelimiters !== false) {
        let e = i(o);
        r[a] = e, (c[a] === void 0 || e > c[a]) && (c[a] = e);
      }
      t.push(o);
    }
    o[u] = t, s[u] = r;
  }
  let d = -1;
  if (typeof r == `object` && `length` in r) for (; ++d < l;) a[d] = BUn(r[d]);else {
    let e = BUn(r);
    for (; ++d < l;) a[d] = e;
  }
  d = -1;
  let f = [],
    p = [];
  for (; ++d < l;) {
    let e = a[d],
      t = ``,
      r = ``;
    e === 99 ? (t = `:`, r = `:`) : e === 108 ? t = `:` : e === 114 && (r = `:`);
    let i = n.alignDelimiters === false ? 1 : Math.max(1, c[d] - t.length - r.length),
      o = t + `-`.repeat(i) + r;
    n.alignDelimiters !== false && (i = t.length + i + r.length, i > c[d] && (c[d] = i), p[d] = i), f[d] = o;
  }
  o.splice(1, 0, f), s.splice(1, 0, p), u = -1;
  let m = [];
  for (; ++u < o.length;) {
    let e = o[u],
      t = s[u];
    d = -1;
    let r = [];
    for (; ++d < l;) {
      let i = e[d] || ``,
        o = ``,
        s = ``;
      if (n.alignDelimiters !== false) {
        let e = c[d] - (t[d] || 0),
          n = a[d];
        n === 114 ? o = ` `.repeat(e) : n === 99 ? e % 2 ? (o = ` `.repeat(e / 2 + .5), s = ` `.repeat(e / 2 - .5)) : (o = ` `.repeat(e / 2), s = o) : s = ` `.repeat(e);
      }
      n.delimiterStart !== false && !d && r.push(`|`), n.padding === false || n.alignDelimiters === false && i === `` || n.delimiterStart === false && !d || r.push(` `), n.alignDelimiters !== false && r.push(o), r.push(i), n.alignDelimiters !== false && r.push(s), n.padding !== false && r.push(` `), (n.delimiterEnd !== false || d !== l - 1) && r.push(`|`);
    }
    m.push(n.delimiterEnd === false ? r.join(``).replace(/ +$/, ``) : r.join(``));
  }
  return m.join(`
`);
}

function zUn(e) {
  return e == null ? `` : String(e);
}

function BUn(e) {
  let t = typeof e == `string` ? e.codePointAt(0) : 0;
  return t === 67 || t === 99 ? 99 : t === 76 || t === 108 ? 108 : t === 82 || t === 114 ? 114 : 0;
}

function VUn(e, t, n, r) {
  let i = n.enter(`blockquote`),
    a = n.createTracker(r);
  a.move(`> `), a.shift(2);
  let o = n.indentLines(n.containerFlow(e, a.current()), HUn);
  return i(), o;
}

function HUn(e, t, n) {
  return `>` + (n ? `` : ` `) + e;
}

function UUn(e, t) {
  return WUn(e, t.inConstruct, true) && !WUn(e, t.notInConstruct, false);
}

function WUn(e, t, n) {
  if (typeof t == `string` && (t = [t]), !t || t.length === 0) return n;
  let r = -1;
  for (; ++r < t.length;) if (e.includes(t[r])) return true;
  return false;
}

function GUn(e, t, n, r) {
  let i = -1;
  for (; ++i < n.unsafe.length;) if (n.unsafe[i].character === `
` && UUn(n.stack, n.unsafe[i])) return /[ \t]/.test(r.before) ? `` : ` `;
  return `\\
`;
}

function KUn(e, t) {
  let n = String(e),
    r = n.indexOf(t),
    i = r,
    a = 0,
    o = 0;
  if (typeof t != `string`) throw TypeError(`Expected substring`);
  for (; r !== -1;) r === i ? ++a > o && (o = a) : a = 1, i = r + t.length, r = n.indexOf(t, i);
  return o;
}

function qUn(e, t) {
  return !(t.options.fences !== false || !e.value || e.lang || !/[^ \r\n]/.test(e.value) || /^[\t ]*(?:[\r\n]|$)|(?:^|[\r\n])[\t ]*$/.test(e.value));
}

function JUn(e) {
  let t = e.options.fence || "`";
  if (t !== "`" && t !== `~`) throw Error("Cannot serialize code with `" + t + "` for `options.fence`, expected `` ` `` or `~`");
  return t;
}

function YUn(e, t, n, r) {
  let i = JUn(n),
    a = e.value || ``,
    o = i === "`" ? `GraveAccent` : `Tilde`;
  if (qUn(e, n)) {
    let e = n.enter(`codeIndented`),
      t = n.indentLines(a, XUn);
    return e(), t;
  }
  let s = n.createTracker(r),
    c = i.repeat(Math.max(KUn(a, i) + 1, 3)),
    l = n.enter(`codeFenced`),
    u = s.move(c);
  if (e.lang) {
    let t = n.enter(`codeFencedLang${o}`);
    u += s.move(n.safe(e.lang, {
      before: u,
      after: ` `,
      encode: ["`"],
      ...s.current()
    })), t();
  }
  if (e.lang && e.meta) {
    let t = n.enter(`codeFencedMeta${o}`);
    u += s.move(` `), u += s.move(n.safe(e.meta, {
      before: u,
      after: `
`,
      encode: ["`"],
      ...s.current()
    })), t();
  }
  return u += s.move(`
`), a && (u += s.move(a + `
`)), u += s.move(c), l(), u;
}

function XUn(e, t, n) {
  return (n ? `` : `    `) + e;
}

function ZUn(e) {
  let t = e.options.quote || `"`;
  if (t !== `"` && t !== `'`) throw Error("Cannot serialize title with `" + t + "` for `options.quote`, expected `\"`, or `'`");
  return t;
}

function QUn(e, t, n, r) {
  let i = ZUn(n),
    a = i === `"` ? `Quote` : `Apostrophe`,
    o = n.enter(`definition`),
    s = n.enter(`label`),
    c = n.createTracker(r),
    l = c.move(`[`);
  return l += c.move(n.safe(n.associationId(e), {
    before: l,
    after: `]`,
    ...c.current()
  })), l += c.move(`]: `), s(), !e.url || /[\0- \u007F]/.test(e.url) ? (s = n.enter(`destinationLiteral`), l += c.move(`<`), l += c.move(n.safe(e.url, {
    before: l,
    after: `>`,
    ...c.current()
  })), l += c.move(`>`)) : (s = n.enter(`destinationRaw`), l += c.move(n.safe(e.url, {
    before: l,
    after: e.title ? ` ` : `
`,
    ...c.current()
  }))), s(), e.title && (s = n.enter(`title${a}`), l += c.move(` ` + i), l += c.move(n.safe(e.title, {
    before: l,
    after: i,
    ...c.current()
  })), l += c.move(i), s()), o(), l;
}

function $Un(e) {
  let t = e.options.emphasis || `*`;
  if (t !== `*` && t !== `_`) throw Error("Cannot serialize emphasis with `" + t + "` for `options.emphasis`, expected `*`, or `_`");
  return t;
}

function bq(e) {
  return `&#x` + e.toString(16).toUpperCase() + `;`;
}

function xq(e) {
  if (e === null || mq(e) || _q(e)) return 1;
  if (gq(e)) return 2;
}

function Sq(e, t, n) {
  let r = xq(e),
    i = xq(t);
  return r === void 0 ? i === void 0 ? n === `_` ? {
    inside: true,
    outside: true
  } : {
    inside: false,
    outside: false
  } : i === 1 ? {
    inside: true,
    outside: true
  } : {
    inside: false,
    outside: true
  } : r === 1 ? i === void 0 ? {
    inside: false,
    outside: false
  } : i === 1 ? {
    inside: true,
    outside: true
  } : {
    inside: false,
    outside: false
  } : i === void 0 ? {
    inside: false,
    outside: false
  } : i === 1 ? {
    inside: true,
    outside: false
  } : {
    inside: false,
    outside: false
  };
}

eWn.peek = tWn;
function eWn(e, t, n, r) {
  let i = $Un(n),
    a = n.enter(`emphasis`),
    o = n.createTracker(r),
    s = o.move(i),
    c = o.move(n.containerPhrasing(e, {
      after: i,
      before: s,
      ...o.current()
    })),
    l = c.charCodeAt(0),
    u = Sq(r.before.charCodeAt(r.before.length - 1), l, i);
  u.inside && (c = bq(l) + c.slice(1));
  let d = c.charCodeAt(c.length - 1),
    f = Sq(r.after.charCodeAt(0), d, i);
  f.inside && (c = c.slice(0, -1) + bq(d));
  let p = o.move(i);
  return a(), n.attentionEncodeSurroundingInfo = {
    after: f.outside,
    before: u.outside
  }, s + c + p;
}

function tWn(e, t, n) {
  return n.options.emphasis || `*`;
}

var nWn = {};
function rWn(e, t) {
  let n = t || nWn;
  return iWn(e, typeof n.includeImageAlt != `boolean` || n.includeImageAlt, typeof n.includeHtml != `boolean` || n.includeHtml);
}

function iWn(e, t, n) {
  if (oWn(e)) {
    if (`value` in e) return e.type === `html` && !n ? `` : e.value;
    if (t && `alt` in e && e.alt) return e.alt;
    if (`children` in e) return aWn(e.children, t, n);
  }
  return Array.isArray(e) ? aWn(e, t, n) : ``;
}

function aWn(e, t, n) {
  let r = [],
    i = -1;
  for (; ++i < e.length;) r[i] = iWn(e[i], t, n);
  return r.join(``);
}

function oWn(e) {
  return !!(e && typeof e == `object`);
}

function sWn(e, t) {
  let n = false;
  return WG(e, function (e) {
    if (`value` in e && /\r?\n|\r/.test(e.value) || e.type === `break`) return n = true, false;
  }), !!((!e.depth || e.depth < 3) && rWn(e) && (t.options.setext || n));
}

function cWn(e, t, n, r) {
  let i = Math.max(Math.min(6, e.depth || 1), 1),
    a = n.createTracker(r);
  if (sWn(e, n)) {
    let t = n.enter(`headingSetext`),
      r = n.enter(`phrasing`),
      o = n.containerPhrasing(e, {
        ...a.current(),
        before: `
`,
        after: `
`
      });
    return r(), t(), o + `
` + (i === 1 ? `=` : `-`).repeat(o.length - (Math.max(o.lastIndexOf(`\r`), o.lastIndexOf(`
`)) + 1));
  }
  let o = `#`.repeat(i),
    s = n.enter(`headingAtx`),
    c = n.enter(`phrasing`);
  a.move(o + ` `);
  let l = n.containerPhrasing(e, {
    before: `# `,
    after: `
`,
    ...a.current()
  });
  return /^[\t ]/.test(l) && (l = bq(l.charCodeAt(0)) + l.slice(1)), l = l ? o + ` ` + l : o, n.options.closeAtx && (l += ` ` + o), c(), s(), l;
}

lWn.peek = uWn;
function lWn(e) {
  return e.value || ``;
}

function uWn() {
  return `<`;
}

dWn.peek = fWn;
function dWn(e, t, n, r) {
  let i = ZUn(n),
    a = i === `"` ? `Quote` : `Apostrophe`,
    o = n.enter(`image`),
    s = n.enter(`label`),
    c = n.createTracker(r),
    l = c.move(`![`);
  return l += c.move(n.safe(e.alt, {
    before: l,
    after: `]`,
    ...c.current()
  })), l += c.move(`](`), s(), !e.url && e.title || /[\0- \u007F]/.test(e.url) ? (s = n.enter(`destinationLiteral`), l += c.move(`<`), l += c.move(n.safe(e.url, {
    before: l,
    after: `>`,
    ...c.current()
  })), l += c.move(`>`)) : (s = n.enter(`destinationRaw`), l += c.move(n.safe(e.url, {
    before: l,
    after: e.title ? ` ` : `)`,
    ...c.current()
  }))), s(), e.title && (s = n.enter(`title${a}`), l += c.move(` ` + i), l += c.move(n.safe(e.title, {
    before: l,
    after: i,
    ...c.current()
  })), l += c.move(i), s()), l += c.move(`)`), o(), l;
}

function fWn() {
  return `!`;
}

pWn.peek = mWn;
function pWn(e, t, n, r) {
  let i = e.referenceType,
    a = n.enter(`imageReference`),
    o = n.enter(`label`),
    s = n.createTracker(r),
    c = s.move(`![`),
    l = n.safe(e.alt, {
      before: c,
      after: `]`,
      ...s.current()
    });
  c += s.move(l + `][`), o();
  let u = n.stack;
  n.stack = [], o = n.enter(`reference`);
  let d = n.safe(n.associationId(e), {
    before: c,
    after: `]`,
    ...s.current()
  });
  return o(), n.stack = u, a(), i === `full` || !l || l !== d ? c += s.move(d + `]`) : i === `shortcut` ? c = c.slice(0, -1) : c += s.move(`]`), c;
}

function mWn() {
  return `!`;
}

hWn.peek = gWn;
function hWn(e, t, n) {
  let r = e.value || ``,
    i = "`",
    a = -1;
  for (; RegExp("(^|[^`])" + i + "([^`]|$)").test(r);) i += "`";
  for (/[^ \r\n]/.test(r) && (/^[ \r\n]/.test(r) && /[ \r\n]$/.test(r) || /^`|`$/.test(r)) && (r = ` ` + r + ` `); ++a < n.unsafe.length;) {
    let e = n.unsafe[a],
      t = n.compilePattern(e),
      i;
    if (e.atBreak) for (; i = t.exec(r);) {
      let e = i.index;
      r.charCodeAt(e) === 10 && r.charCodeAt(e - 1) === 13 && e--, r = r.slice(0, e) + ` ` + r.slice(i.index + 1);
    }
  }
  return i + r + i;
}

function gWn() {
  return "`";
}

function _Wn(e, t) {
  let n = rWn(e);
  return !(t.options.resourceLink || !e.url || e.title || !e.children || e.children.length !== 1 || e.children[0].type !== `text` || n !== e.url && `mailto:` + n !== e.url || !/^[a-z][a-z+.-]+:/i.test(e.url) || /[\0- <>\u007F]/.test(e.url));
}

vWn.peek = yWn;
function vWn(e, t, n, r) {
  let i = ZUn(n),
    a = i === `"` ? `Quote` : `Apostrophe`,
    o = n.createTracker(r),
    s,
    c;
  if (_Wn(e, n)) {
    let t = n.stack;
    n.stack = [], s = n.enter(`autolink`);
    let r = o.move(`<`);
    return r += o.move(n.containerPhrasing(e, {
      before: r,
      after: `>`,
      ...o.current()
    })), r += o.move(`>`), s(), n.stack = t, r;
  }
  s = n.enter(`link`), c = n.enter(`label`);
  let l = o.move(`[`);
  return l += o.move(n.containerPhrasing(e, {
    before: l,
    after: `](`,
    ...o.current()
  })), l += o.move(`](`), c(), !e.url && e.title || /[\0- \u007F]/.test(e.url) ? (c = n.enter(`destinationLiteral`), l += o.move(`<`), l += o.move(n.safe(e.url, {
    before: l,
    after: `>`,
    ...o.current()
  })), l += o.move(`>`)) : (c = n.enter(`destinationRaw`), l += o.move(n.safe(e.url, {
    before: l,
    after: e.title ? ` ` : `)`,
    ...o.current()
  }))), c(), e.title && (c = n.enter(`title${a}`), l += o.move(` ` + i), l += o.move(n.safe(e.title, {
    before: l,
    after: i,
    ...o.current()
  })), l += o.move(i), c()), l += o.move(`)`), s(), l;
}

function yWn(e, t, n) {
  return _Wn(e, n) ? `<` : `[`;
}

bWn.peek = xWn;
function bWn(e, t, n, r) {
  let i = e.referenceType,
    a = n.enter(`linkReference`),
    o = n.enter(`label`),
    s = n.createTracker(r),
    c = s.move(`[`),
    l = n.containerPhrasing(e, {
      before: c,
      after: `]`,
      ...s.current()
    });
  c += s.move(l + `][`), o();
  let u = n.stack;
  n.stack = [], o = n.enter(`reference`);
  let d = n.safe(n.associationId(e), {
    before: c,
    after: `]`,
    ...s.current()
  });
  return o(), n.stack = u, a(), i === `full` || !l || l !== d ? c += s.move(d + `]`) : i === `shortcut` ? c = c.slice(0, -1) : c += s.move(`]`), c;
}

function xWn() {
  return `[`;
}

function SWn(e) {
  let t = e.options.bullet || `*`;
  if (t !== `*` && t !== `+` && t !== `-`) throw Error("Cannot serialize items with `" + t + "` for `options.bullet`, expected `*`, `+`, or `-`");
  return t;
}

function CWn(e) {
  let t = SWn(e),
    n = e.options.bulletOther;
  if (!n) return t === `*` ? `-` : `*`;
  if (n !== `*` && n !== `+` && n !== `-`) throw Error("Cannot serialize items with `" + n + "` for `options.bulletOther`, expected `*`, `+`, or `-`");
  if (n === t) throw Error("Expected `bullet` (`" + t + "`) and `bulletOther` (`" + n + "`) to be different");
  return n;
}

function wWn(e) {
  let t = e.options.bulletOrdered || `.`;
  if (t !== `.` && t !== `)`) throw Error("Cannot serialize items with `" + t + "` for `options.bulletOrdered`, expected `.` or `)`");
  return t;
}

function TWn(e) {
  let t = e.options.rule || `*`;
  if (t !== `*` && t !== `-` && t !== `_`) throw Error("Cannot serialize rules with `" + t + "` for `options.rule`, expected `*`, `-`, or `_`");
  return t;
}

function EWn(e, t, n, r) {
  let i = n.enter(`list`),
    a = n.bulletCurrent,
    o = e.ordered ? wWn(n) : SWn(n),
    s = e.ordered ? o === `.` ? `)` : `.` : CWn(n),
    c = t && n.bulletLastUsed ? o === n.bulletLastUsed : false;
  if (!e.ordered) {
    let t = e.children ? e.children[0] : void 0;
    if (o !== `*` && o !== `-` || !t || t.children && t.children[0] || n.stack[n.stack.length - 1] !== `list` || n.stack[n.stack.length - 2] !== `listItem` || n.stack[n.stack.length - 3] !== `list` || n.stack[n.stack.length - 4] !== `listItem` || n.indexStack[n.indexStack.length - 1] !== 0 || n.indexStack[n.indexStack.length - 2] !== 0 || n.indexStack[n.indexStack.length - 3] !== 0 || (c = true), TWn(n) === o && t) {
      let t = -1;
      for (; ++t < e.children.length;) {
        let n = e.children[t];
        if (n && n.type === `listItem` && n.children && n.children[0] && n.children[0].type === `thematicBreak`) {
          c = true;
          break;
        }
      }
    }
  }
  c && (o = s), n.bulletCurrent = o;
  let l = n.containerFlow(e, r);
  return n.bulletLastUsed = o, n.bulletCurrent = a, i(), l;
}

function DWn(e) {
  let t = e.options.listItemIndent || `one`;
  if (t !== `tab` && t !== `one` && t !== `mixed`) throw Error("Cannot serialize items with `" + t + "` for `options.listItemIndent`, expected `tab`, `one`, or `mixed`");
  return t;
}

function OWn(e, t, n, r) {
  let i = DWn(n),
    a = n.bulletCurrent || SWn(n);
  t && t.type === `list` && t.ordered && (a = (typeof t.start == `number` && t.start > -1 ? t.start : 1) + (n.options.incrementListMarker === false ? 0 : t.children.indexOf(e)) + a);
  let o = a.length + 1;
  (i === `tab` || i === `mixed` && (t && t.type === `list` && t.spread || e.spread)) && (o = Math.ceil(o / 4) * 4);
  let s = n.createTracker(r);
  s.move(a + ` `.repeat(o - a.length)), s.shift(o);
  let c = n.enter(`listItem`),
    l = n.indentLines(n.containerFlow(e, s.current()), u);
  return c(), l;
  function u(e, t, n) {
    return t ? (n ? `` : ` `.repeat(o)) + e : (n ? a : a + ` `.repeat(o - a.length)) + e;
  }
}

function kWn(e, t, n, r) {
  let i = n.enter(`paragraph`),
    a = n.enter(`phrasing`),
    o = n.containerPhrasing(e, r);
  return a(), i(), o;
}

var AWn = VG([`break`, `delete`, `emphasis`, `footnote`, `footnoteReference`, `image`, `imageReference`, `inlineCode`, `inlineMath`, `link`, `linkReference`, `mdxJsxTextElement`, `mdxTextExpression`, `strong`, `text`, `textDirective`]);
function jWn(e, t, n, r) {
  return (e.children.some(function (e) {
    return AWn(e);
  }) ? n.containerPhrasing : n.containerFlow).call(n, e, r);
}

function MWn(e) {
  let t = e.options.strong || `*`;
  if (t !== `*` && t !== `_`) throw Error("Cannot serialize strong with `" + t + "` for `options.strong`, expected `*`, or `_`");
  return t;
}

NWn.peek = PWn;
function NWn(e, t, n, r) {
  let i = MWn(n),
    a = n.enter(`strong`),
    o = n.createTracker(r),
    s = o.move(i + i),
    c = o.move(n.containerPhrasing(e, {
      after: i,
      before: s,
      ...o.current()
    })),
    l = c.charCodeAt(0),
    u = Sq(r.before.charCodeAt(r.before.length - 1), l, i);
  u.inside && (c = bq(l) + c.slice(1));
  let d = c.charCodeAt(c.length - 1),
    f = Sq(r.after.charCodeAt(0), d, i);
  f.inside && (c = c.slice(0, -1) + bq(d));
  let p = o.move(i + i);
  return a(), n.attentionEncodeSurroundingInfo = {
    after: f.outside,
    before: u.outside
  }, s + c + p;
}

function PWn(e, t, n) {
  return n.options.strong || `*`;
}

function FWn(e, t, n, r) {
  return n.safe(e.value, r);
}

function IWn(e) {
  let t = e.options.ruleRepetition || 3;
  if (t < 3) throw Error("Cannot serialize rules with repetition `" + t + "` for `options.ruleRepetition`, expected `3` or more");
  return t;
}

function LWn(e, t, n) {
  let r = (TWn(n) + (n.options.ruleSpaces ? ` ` : ``)).repeat(IWn(n));
  return n.options.ruleSpaces ? r.slice(0, -1) : r;
}

var RWn = {
  blockquote: VUn,
  break: GUn,
  code: YUn,
  definition: QUn,
  emphasis: eWn,
  hardBreak: GUn,
  heading: cWn,
  html: lWn,
  image: dWn,
  imageReference: pWn,
  inlineCode: hWn,
  link: vWn,
  linkReference: bWn,
  list: EWn,
  listItem: OWn,
  paragraph: kWn,
  root: jWn,
  strong: NWn,
  text: FWn,
  thematicBreak: LWn
};
var zWn = document.createElement(`i`);
function BWn(e) {
  let t = `&` + e + `;`;
  zWn.innerHTML = t;
  let n = zWn.textContent;
  return n.charCodeAt(n.length - 1) === 59 && e !== `semi` ? false : n !== t && n;
}

function VWn(e, t) {
  let n = Number.parseInt(e, t);
  return n < 9 || n === 11 || n > 13 && n < 32 || n > 126 && n < 160 || n > 55295 && n < 57344 || n > 64975 && n < 65008 || (n & 65535) == 65535 || (n & 65535) == 65534 || n > 1114111 ? `�` : String.fromCodePoint(n);
}

var HWn = /\\([!-/:-@[-`{-~])|&(#(?:\d{1,7}|x[\da-f]{1,6})|[\da-z]{1,31});/gi;
function UWn(e) {
  return e.replace(HWn, WWn);
}

function WWn(e, t, n) {
  if (t) return t;
  if (n.charCodeAt(0) === 35) {
    let e = n.charCodeAt(1),
      t = e === 120 || e === 88;
    return VWn(n.slice(t ? 2 : 1), t ? 16 : 10);
  }
  return BWn(n) || e;
}

function GWn() {
  return {
    enter: {
      table: KWn,
      tableData: XWn,
      tableHeader: XWn,
      tableRow: JWn
    },
    exit: {
      codeText: ZWn,
      table: qWn,
      tableData: YWn,
      tableHeader: YWn,
      tableRow: YWn
    }
  };
}

function KWn(e) {
  let t = e._align;
  this.enter({
    type: `table`,
    align: t.map(function (e) {
      return e === `none` ? null : e;
    }),
    children: []
  }, e), this.data.inTable = true;
}

function qWn(e) {
  this.exit(e), this.data.inTable = void 0;
}

function JWn(e) {
  this.enter({
    type: `tableRow`,
    children: []
  }, e);
}

function YWn(e) {
  this.exit(e);
}

function XWn(e) {
  this.enter({
    type: `tableCell`,
    children: []
  }, e);
}

function ZWn(e) {
  let t = this.resume();
  this.data.inTable && (t = t.replace(/\\([\\|])/g, QWn));
  let n = this.stack[this.stack.length - 1];
  n.type, n.value = t, this.exit(e);
}

function QWn(e, t) {
  return t === `|` ? t : e;
}

function $Wn(e) {
  let t = e || {},
    n = t.tableCellPadding,
    r = t.tablePipeAlign,
    i = t.stringLength,
    a = n ? ` ` : `|`;
  return {
    unsafe: [{
      character: `\r`,
      inConstruct: `tableCell`
    }, {
      character: `
`,
      inConstruct: `tableCell`
    }, {
      atBreak: true,
      character: `|`,
      after: `[	 :-]`
    }, {
      character: `|`,
      inConstruct: `tableCell`
    }, {
      atBreak: true,
      character: `:`,
      after: `-`
    }, {
      atBreak: true,
      character: `-`,
      after: `[:|-]`
    }],
    handlers: {
      inlineCode: f,
      table: o,
      tableCell: c,
      tableRow: s
    }
  };
  function o(e, t, n, r) {
    return l(u(e, n, r), e.align);
  }
  function s(e, t, n, r) {
    let i = l([d(e, n, r)]);
    return i.slice(0, i.indexOf(`
`));
  }
  function c(e, t, n, r) {
    let i = n.enter(`tableCell`),
      o = n.enter(`phrasing`),
      s = n.containerPhrasing(e, {
        ...r,
        before: a,
        after: a
      });
    return o(), i(), s;
  }
  function l(e, t) {
    return RUn(e, {
      align: t,
      alignDelimiters: r,
      padding: n,
      stringLength: i
    });
  }
  function u(e, t, n) {
    let r = e.children,
      i = -1,
      a = [],
      o = t.enter(`table`);
    for (; ++i < r.length;) a[i] = d(r[i], t, n);
    return o(), a;
  }
  function d(e, t, n) {
    let r = e.children,
      i = -1,
      a = [],
      o = t.enter(`tableRow`);
    for (; ++i < r.length;) a[i] = c(r[i], e, t, n);
    return o(), a;
  }
  function f(e, t, n) {
    let r = RWn.inlineCode(e, t, n);
    return n.stack.includes(`tableCell`) && (r = r.replace(/\|/g, `\\$&`)), r;
  }
}

function eGn() {
  return {
    exit: {
      taskListCheckValueChecked: nGn,
      taskListCheckValueUnchecked: nGn,
      paragraph: rGn
    }
  };
}

function tGn() {
  return {
    unsafe: [{
      atBreak: true,
      character: `-`,
      after: `[:|-]`
    }],
    handlers: {
      listItem: iGn
    }
  };
}

function nGn(e) {
  let t = this.stack[this.stack.length - 2];
  t.type, t.checked = e.type === `taskListCheckValueChecked`;
}

function rGn(e) {
  let t = this.stack[this.stack.length - 2];
  if (t && t.type === `listItem` && typeof t.checked == `boolean`) {
    let e = this.stack[this.stack.length - 1];
    e.type;
    let n = e.children[0];
    if (n && n.type === `text`) {
      let r = t.children,
        i = -1,
        a;
      for (; ++i < r.length;) {
        let e = r[i];
        if (e.type === `paragraph`) {
          a = e;
          break;
        }
      }
      a === e && (n.value = n.value.slice(1), n.value.length === 0 ? e.children.shift() : e.position && n.position && typeof n.position.start.offset == `number` && (n.position.start.column++, n.position.start.offset++, e.position.start = Object.assign({}, n.position.start)));
    }
  }
  this.exit(e);
}

function iGn(e, t, n, r) {
  let i = e.children[0],
    a = typeof e.checked == `boolean` && i && i.type === `paragraph`,
    o = `[` + (e.checked ? `x` : ` `) + `] `,
    s = n.createTracker(r);
  a && s.move(o);
  let c = RWn.listItem(e, t, n, {
    ...r,
    ...s.current()
  });
  return a && (c = c.replace(/^(?:[*+-]|\d+\.)([\r\n]| {1,3})/, l)), c;
  function l(e) {
    return e + o;
  }
}

function aGn() {
  return [nUn(), EUn(), jUn(), GWn(), eGn()];
}

function oGn(e) {
  return {
    extensions: [rUn(), DUn(e), MUn(), $Wn(e), tGn()]
  };
}

function Cq(e, t, n, r) {
  let i = e.length,
    a = 0,
    o;
  if (t = t < 0 ? -t > i ? 0 : i + t : t > i ? i : t, n = n > 0 ? n : 0, r.length < 1e4) o = Array.from(r), o.unshift(t, n), e.splice(...o);else for (n && e.splice(t, n); a < r.length;) o = r.slice(a, a + 1e4), o.unshift(t, 0), e.splice(...o), a += 1e4, t += 1e4;
}

function wq(e, t) {
  return e.length > 0 ? (Cq(e, e.length, 0, t), e) : t;
}

var sGn = {}.hasOwnProperty;
function cGn(e) {
  let t = {},
    n = -1;
  for (; ++n < e.length;) lGn(t, e[n]);
  return t;
}

function lGn(e, t) {
  let n;
  for (n in t) {
    let r = (sGn.call(e, n) ? e[n] : void 0) || (e[n] = {}),
      i = t[n],
      a;
    if (i) for (a in i) {
      sGn.call(r, a) || (r[a] = []);
      let e = i[a];
      uGn(r[a], Array.isArray(e) ? e : e ? [e] : []);
    }
  }
}

function uGn(e, t) {
  let n = -1,
    r = [];
  for (; ++n < t.length;) (t[n].add === `after` ? e : r).push(t[n]);
  Cq(e, 0, 0, r);
}

var dGn = {
  tokenize: SGn,
  partial: true
};
var fGn = {
  tokenize: CGn,
  partial: true
};
var pGn = {
  tokenize: wGn,
  partial: true
};
var mGn = {
  tokenize: TGn,
  partial: true
};
var hGn = {
  tokenize: EGn,
  partial: true
};
var gGn = {
  name: `wwwAutolink`,
  tokenize: bGn,
  previous: DGn
};
var _Gn = {
  name: `protocolAutolink`,
  tokenize: xGn,
  previous: OGn
};
var Tq = {
  name: `emailAutolink`,
  tokenize: yGn,
  previous: kGn
};
var Eq = {};
function vGn() {
  return {
    text: Eq
  };
}

for (var Dq = 48; Dq < 123;) Eq[Dq] = Tq, Dq++, Dq === 58 ? Dq = 65 : Dq === 91 && (Dq = 97);
Eq[43] = Tq, Eq[45] = Tq, Eq[46] = Tq, Eq[95] = Tq, Eq[72] = [Tq, _Gn], Eq[104] = [Tq, _Gn], Eq[87] = [Tq, gGn], Eq[119] = [Tq, gGn];
function yGn(e, t, n) {
  let r = this,
    i,
    a;
  return o;
  function o(t) {
    return !AGn(t) || !kGn.call(r, r.previous) || jGn(r.events) ? n(t) : (e.enter(`literalAutolink`), e.enter(`literalAutolinkEmail`), s(t));
  }
  function s(t) {
    return AGn(t) ? (e.consume(t), s) : t === 64 ? (e.consume(t), c) : n(t);
  }
  function c(t) {
    return t === 46 ? e.check(hGn, u, l)(t) : t === 45 || t === 95 || dq(t) ? (a = true, e.consume(t), c) : u(t);
  }
  function l(t) {
    return e.consume(t), i = true, c;
  }
  function u(o) {
    return a && i && uq(r.previous) ? (e.exit(`literalAutolinkEmail`), e.exit(`literalAutolink`), t(o)) : n(o);
  }
}

function bGn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return t !== 87 && t !== 119 || !DGn.call(r, r.previous) || jGn(r.events) ? n(t) : (e.enter(`literalAutolink`), e.enter(`literalAutolinkWww`), e.check(dGn, e.attempt(fGn, e.attempt(pGn, a), n), n)(t));
  }
  function a(n) {
    return e.exit(`literalAutolinkWww`), e.exit(`literalAutolink`), t(n);
  }
}

function xGn(e, t, n) {
  let r = this,
    i = ``,
    a = false;
  return o;
  function o(t) {
    return (t === 72 || t === 104) && OGn.call(r, r.previous) && !jGn(r.events) ? (e.enter(`literalAutolink`), e.enter(`literalAutolinkHttp`), i += String.fromCodePoint(t), e.consume(t), s) : n(t);
  }
  function s(t) {
    if (uq(t) && i.length < 5) return i += String.fromCodePoint(t), e.consume(t), s;
    if (t === 58) {
      let n = i.toLowerCase();
      if (n === `http` || n === `https`) return e.consume(t), c;
    }
    return n(t);
  }
  function c(t) {
    return t === 47 ? (e.consume(t), a ? l : (a = true, c)) : n(t);
  }
  function l(t) {
    return t === null || fq(t) || mq(t) || _q(t) || gq(t) ? n(t) : e.attempt(fGn, e.attempt(pGn, u), n)(t);
  }
  function u(n) {
    return e.exit(`literalAutolinkHttp`), e.exit(`literalAutolink`), t(n);
  }
}

function SGn(e, t, n) {
  let r = 0;
  return i;
  function i(t) {
    return (t === 87 || t === 119) && r < 3 ? (r++, e.consume(t), i) : t === 46 && r === 3 ? (e.consume(t), a) : n(t);
  }
  function a(e) {
    return e === null ? n(e) : t(e);
  }
}

function CGn(e, t, n) {
  let r, i, a;
  return o;
  function o(t) {
    return t === 46 || t === 95 ? e.check(mGn, c, s)(t) : t === null || mq(t) || _q(t) || t !== 45 && gq(t) ? c(t) : (a = true, e.consume(t), o);
  }
  function s(t) {
    return t === 95 ? r = true : (i = r, r = void 0), e.consume(t), o;
  }
  function c(e) {
    return i || r || !a ? n(e) : t(e);
  }
}

function wGn(e, t) {
  let n = 0,
    r = 0;
  return i;
  function i(o) {
    return o === 40 ? (n++, e.consume(o), i) : o === 41 && r < n ? a(o) : o === 33 || o === 34 || o === 38 || o === 39 || o === 41 || o === 42 || o === 44 || o === 46 || o === 58 || o === 59 || o === 60 || o === 63 || o === 93 || o === 95 || o === 126 ? e.check(mGn, t, a)(o) : o === null || mq(o) || _q(o) ? t(o) : (e.consume(o), i);
  }
  function a(t) {
    return t === 41 && r++, e.consume(t), i;
  }
}

function TGn(e, t, n) {
  return r;
  function r(o) {
    return o === 33 || o === 34 || o === 39 || o === 41 || o === 42 || o === 44 || o === 46 || o === 58 || o === 59 || o === 63 || o === 95 || o === 126 ? (e.consume(o), r) : o === 38 ? (e.consume(o), a) : o === 93 ? (e.consume(o), i) : o === 60 || o === null || mq(o) || _q(o) ? t(o) : n(o);
  }
  function i(e) {
    return e === null || e === 40 || e === 91 || mq(e) || _q(e) ? t(e) : r(e);
  }
  function a(e) {
    return uq(e) ? o(e) : n(e);
  }
  function o(t) {
    return t === 59 ? (e.consume(t), r) : uq(t) ? (e.consume(t), o) : n(t);
  }
}

function EGn(e, t, n) {
  return r;
  function r(t) {
    return e.consume(t), i;
  }
  function i(e) {
    return dq(e) ? n(e) : t(e);
  }
}

function DGn(e) {
  return e === null || e === 40 || e === 42 || e === 95 || e === 91 || e === 93 || e === 126 || mq(e);
}

function OGn(e) {
  return !uq(e);
}

function kGn(e) {
  return !(e === 47 || AGn(e));
}

function AGn(e) {
  return e === 43 || e === 45 || e === 46 || e === 95 || dq(e);
}

function jGn(e) {
  let t = e.length,
    n = false;
  for (; t--;) {
    let r = e[t][1];
    if ((r.type === `labelLink` || r.type === `labelImage`) && !r._balanced) {
      n = true;
      break;
    }
    if (r._gfmAutolinkLiteralWalkedInto) {
      n = false;
      break;
    }
  }
  return e.length > 0 && !n && (e[e.length - 1][1]._gfmAutolinkLiteralWalkedInto = true), n;
}

function Oq(e) {
  let t = [],
    n = -1,
    r = 0,
    i = 0;
  for (; ++n < e.length;) {
    let a = e.charCodeAt(n),
      o = ``;
    if (a === 37 && dq(e.charCodeAt(n + 1)) && dq(e.charCodeAt(n + 2))) i = 2;else if (a < 128) /[!#$&-;=?-Z_a-z~]/.test(String.fromCharCode(a)) || (o = String.fromCharCode(a));else if (a > 55295 && a < 57344) {
      let t = e.charCodeAt(n + 1);
      a < 56320 && t > 56319 && t < 57344 ? (o = String.fromCharCode(a, t), i = 1) : o = `�`;
    } else o = String.fromCharCode(a);
    o &&= (t.push(e.slice(r, n), encodeURIComponent(o)), r = n + i + 1, ``), i &&= (n += i, 0);
  }
  return t.join(``) + e.slice(r);
}

function kq(e, t, n) {
  let r = [],
    i = -1;
  for (; ++i < e.length;) {
    let a = e[i].resolveAll;
    a && !r.includes(a) && (t = a(t, n), r.push(a));
  }
  return t;
}

var MGn = {
  name: `attention`,
  resolveAll: NGn,
  tokenize: PGn
};
function NGn(e, t) {
  let n = -1,
    r,
    i,
    a,
    o,
    s,
    c,
    l,
    u;
  for (; ++n < e.length;) if (e[n][0] === `enter` && e[n][1].type === `attentionSequence` && e[n][1]._close) {
    for (r = n; r--;) if (e[r][0] === `exit` && e[r][1].type === `attentionSequence` && e[r][1]._open && t.sliceSerialize(e[r][1]).charCodeAt(0) === t.sliceSerialize(e[n][1]).charCodeAt(0)) {
      if ((e[r][1]._close || e[n][1]._open) && (e[n][1].end.offset - e[n][1].start.offset) % 3 && !((e[r][1].end.offset - e[r][1].start.offset + e[n][1].end.offset - e[n][1].start.offset) % 3)) continue;
      c = e[r][1].end.offset - e[r][1].start.offset > 1 && e[n][1].end.offset - e[n][1].start.offset > 1 ? 2 : 1;
      let d = {
          ...e[r][1].end
        },
        f = {
          ...e[n][1].start
        };
      FGn(d, -c), FGn(f, c), o = {
        type: c > 1 ? `strongSequence` : `emphasisSequence`,
        start: d,
        end: {
          ...e[r][1].end
        }
      }, s = {
        type: c > 1 ? `strongSequence` : `emphasisSequence`,
        start: {
          ...e[n][1].start
        },
        end: f
      }, a = {
        type: c > 1 ? `strongText` : `emphasisText`,
        start: {
          ...e[r][1].end
        },
        end: {
          ...e[n][1].start
        }
      }, i = {
        type: c > 1 ? `strong` : `emphasis`,
        start: {
          ...o.start
        },
        end: {
          ...s.end
        }
      }, e[r][1].end = {
        ...o.start
      }, e[n][1].start = {
        ...s.end
      }, l = [], e[r][1].end.offset - e[r][1].start.offset && (l = wq(l, [[`enter`, e[r][1], t], [`exit`, e[r][1], t]])), l = wq(l, [[`enter`, i, t], [`enter`, o, t], [`exit`, o, t], [`enter`, a, t]]), l = wq(l, kq(t.parser.constructs.insideSpan.null, e.slice(r + 1, n), t)), l = wq(l, [[`exit`, a, t], [`enter`, s, t], [`exit`, s, t], [`exit`, i, t]]), e[n][1].end.offset - e[n][1].start.offset ? (u = 2, l = wq(l, [[`enter`, e[n][1], t], [`exit`, e[n][1], t]])) : u = 0, Cq(e, r - 1, n - r + 3, l), n = r + l.length - u - 2;
      break;
    }
  }
  for (n = -1; ++n < e.length;) e[n][1].type === `attentionSequence` && (e[n][1].type = `data`);
  return e;
}

function PGn(e, t) {
  let n = this.parser.constructs.attentionMarkers.null,
    r = this.previous,
    i = xq(r),
    a;
  return o;
  function o(t) {
    return a = t, e.enter(`attentionSequence`), s(t);
  }
  function s(o) {
    if (o === a) return e.consume(o), s;
    let c = e.exit(`attentionSequence`),
      l = xq(o),
      u = !l || l === 2 && i || n.includes(o),
      d = !i || i === 2 && l || n.includes(r);
    return c._open = !!(a === 42 ? u : u && (i || !d)), c._close = !!(a === 42 ? d : d && (l || !u)), t(o);
  }
}

function FGn(e, t) {
  e.column += t, e.offset += t, e._bufferIndex += t;
}

var IGn = {
  name: `autolink`,
  tokenize: LGn
};
function LGn(e, t, n) {
  let r = 0;
  return i;
  function i(t) {
    return e.enter(`autolink`), e.enter(`autolinkMarker`), e.consume(t), e.exit(`autolinkMarker`), e.enter(`autolinkProtocol`), a;
  }
  function a(t) {
    return uq(t) ? (e.consume(t), o) : t === 64 ? n(t) : l(t);
  }
  function o(e) {
    return e === 43 || e === 45 || e === 46 || dq(e) ? (r = 1, s(e)) : l(e);
  }
  function s(t) {
    return t === 58 ? (e.consume(t), r = 0, c) : (t === 43 || t === 45 || t === 46 || dq(t)) && r++ < 32 ? (e.consume(t), s) : (r = 0, l(t));
  }
  function c(r) {
    return r === 62 ? (e.exit(`autolinkProtocol`), e.enter(`autolinkMarker`), e.consume(r), e.exit(`autolinkMarker`), e.exit(`autolink`), t) : r === null || r === 32 || r === 60 || fq(r) ? n(r) : (e.consume(r), c);
  }
  function l(t) {
    return t === 64 ? (e.consume(t), u) : GHn(t) ? (e.consume(t), l) : n(t);
  }
  function u(e) {
    return dq(e) ? d(e) : n(e);
  }
  function d(n) {
    return n === 46 ? (e.consume(n), r = 0, u) : n === 62 ? (e.exit(`autolinkProtocol`).type = `autolinkEmail`, e.enter(`autolinkMarker`), e.consume(n), e.exit(`autolinkMarker`), e.exit(`autolink`), t) : f(n);
  }
  function f(t) {
    if ((t === 45 || dq(t)) && r++ < 63) {
      let n = t === 45 ? f : d;
      return e.consume(t), n;
    }
    return n(t);
  }
}

function Aq(e, t, n, r) {
  let i = r ? r - 1 : 1 / 0,
    a = 0;
  return o;
  function o(r) {
    return hq(r) ? (e.enter(n), s(r)) : t(r);
  }
  function s(r) {
    return hq(r) && a++ < i ? (e.consume(r), s) : (e.exit(n), t(r));
  }
}

var jq = {
  partial: true,
  tokenize: RGn
};
function RGn(e, t, n) {
  return r;
  function r(t) {
    return hq(t) ? Aq(e, i, `linePrefix`)(t) : i(t);
  }
  function i(e) {
    return e === null || pq(e) ? t(e) : n(e);
  }
}

var zGn = {
  continuation: {
    tokenize: VGn
  },
  exit: HGn,
  name: `blockQuote`,
  tokenize: BGn
};
function BGn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    if (t === 62) {
      let n = r.containerState;
      return n.open ||= (e.enter(`blockQuote`, {
        _container: true
      }), true), e.enter(`blockQuotePrefix`), e.enter(`blockQuoteMarker`), e.consume(t), e.exit(`blockQuoteMarker`), a;
    }
    return n(t);
  }
  function a(n) {
    return hq(n) ? (e.enter(`blockQuotePrefixWhitespace`), e.consume(n), e.exit(`blockQuotePrefixWhitespace`), e.exit(`blockQuotePrefix`), t) : (e.exit(`blockQuotePrefix`), t(n));
  }
}

function VGn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return hq(t) ? Aq(e, a, `linePrefix`, r.parser.constructs.disable.null.includes(`codeIndented`) ? void 0 : 4)(t) : a(t);
  }
  function a(r) {
    return e.attempt(zGn, t, n)(r);
  }
}

function HGn(e) {
  e.exit(`blockQuote`);
}

var UGn = {
  name: `characterEscape`,
  tokenize: WGn
};
function WGn(e, t, n) {
  return r;
  function r(t) {
    return e.enter(`characterEscape`), e.enter(`escapeMarker`), e.consume(t), e.exit(`escapeMarker`), i;
  }
  function i(r) {
    return JHn(r) ? (e.enter(`characterEscapeValue`), e.consume(r), e.exit(`characterEscapeValue`), e.exit(`characterEscape`), t) : n(r);
  }
}

var GGn = {
  name: `characterReference`,
  tokenize: KGn
};
function KGn(e, t, n) {
  let r = this,
    i = 0,
    a,
    o;
  return s;
  function s(t) {
    return e.enter(`characterReference`), e.enter(`characterReferenceMarker`), e.consume(t), e.exit(`characterReferenceMarker`), c;
  }
  function c(t) {
    return t === 35 ? (e.enter(`characterReferenceMarkerNumeric`), e.consume(t), e.exit(`characterReferenceMarkerNumeric`), l) : (e.enter(`characterReferenceValue`), a = 31, o = dq, u(t));
  }
  function l(t) {
    return t === 88 || t === 120 ? (e.enter(`characterReferenceMarkerHexadecimal`), e.consume(t), e.exit(`characterReferenceMarkerHexadecimal`), e.enter(`characterReferenceValue`), a = 6, o = qHn, u) : (e.enter(`characterReferenceValue`), a = 7, o = KHn, u(t));
  }
  function u(s) {
    if (s === 59 && i) {
      let i = e.exit(`characterReferenceValue`);
      return o === dq && !BWn(r.sliceSerialize(i)) ? n(s) : (e.enter(`characterReferenceMarker`), e.consume(s), e.exit(`characterReferenceMarker`), e.exit(`characterReference`), t);
    }
    return o(s) && i++ < a ? (e.consume(s), u) : n(s);
  }
}

var qGn = {
  partial: true,
  tokenize: XGn
};
var JGn = {
  concrete: true,
  name: `codeFenced`,
  tokenize: YGn
};
function YGn(e, t, n) {
  let r = this,
    i = {
      partial: true,
      tokenize: x
    },
    a = 0,
    o = 0,
    s;
  return c;
  function c(e) {
    return l(e);
  }
  function l(t) {
    let n = r.events[r.events.length - 1];
    return a = n && n[1].type === `linePrefix` ? n[2].sliceSerialize(n[1], true).length : 0, s = t, e.enter(`codeFenced`), e.enter(`codeFencedFence`), e.enter(`codeFencedFenceSequence`), u(t);
  }
  function u(t) {
    return t === s ? (o++, e.consume(t), u) : o < 3 ? n(t) : (e.exit(`codeFencedFenceSequence`), hq(t) ? Aq(e, d, `whitespace`)(t) : d(t));
  }
  function d(n) {
    return n === null || pq(n) ? (e.exit(`codeFencedFence`), r.interrupt ? t(n) : e.check(qGn, h, b)(n)) : (e.enter(`codeFencedFenceInfo`), e.enter(`chunkString`, {
      contentType: `string`
    }), f(n));
  }
  function f(t) {
    return t === null || pq(t) ? (e.exit(`chunkString`), e.exit(`codeFencedFenceInfo`), d(t)) : hq(t) ? (e.exit(`chunkString`), e.exit(`codeFencedFenceInfo`), Aq(e, p, `whitespace`)(t)) : t === 96 && t === s ? n(t) : (e.consume(t), f);
  }
  function p(t) {
    return t === null || pq(t) ? d(t) : (e.enter(`codeFencedFenceMeta`), e.enter(`chunkString`, {
      contentType: `string`
    }), m(t));
  }
  function m(t) {
    return t === null || pq(t) ? (e.exit(`chunkString`), e.exit(`codeFencedFenceMeta`), d(t)) : t === 96 && t === s ? n(t) : (e.consume(t), m);
  }
  function h(t) {
    return e.attempt(i, b, g)(t);
  }
  function g(t) {
    return e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), _;
  }
  function _(t) {
    return a > 0 && hq(t) ? Aq(e, v, `linePrefix`, a + 1)(t) : v(t);
  }
  function v(t) {
    return t === null || pq(t) ? e.check(qGn, h, b)(t) : (e.enter(`codeFlowValue`), y(t));
  }
  function y(t) {
    return t === null || pq(t) ? (e.exit(`codeFlowValue`), v(t)) : (e.consume(t), y);
  }
  function b(n) {
    return e.exit(`codeFenced`), t(n);
  }
  function x(e, t, n) {
    let i = 0;
    return a;
    function a(t) {
      return e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), c;
    }
    function c(t) {
      return e.enter(`codeFencedFence`), hq(t) ? Aq(e, l, `linePrefix`, r.parser.constructs.disable.null.includes(`codeIndented`) ? void 0 : 4)(t) : l(t);
    }
    function l(t) {
      return t === s ? (e.enter(`codeFencedFenceSequence`), u(t)) : n(t);
    }
    function u(t) {
      return t === s ? (i++, e.consume(t), u) : i >= o ? (e.exit(`codeFencedFenceSequence`), hq(t) ? Aq(e, d, `whitespace`)(t) : d(t)) : n(t);
    }
    function d(r) {
      return r === null || pq(r) ? (e.exit(`codeFencedFence`), t(r)) : n(r);
    }
  }
}

function XGn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return t === null ? n(t) : (e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), a);
  }
  function a(e) {
    return r.parser.lazy[r.now().line] ? n(e) : t(e);
  }
}

var ZGn = {
  name: `codeIndented`,
  tokenize: $Gn
};
var QGn = {
  partial: true,
  tokenize: eKn
};
function $Gn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return e.enter(`codeIndented`), Aq(e, a, `linePrefix`, 5)(t);
  }
  function a(e) {
    let t = r.events[r.events.length - 1];
    return t && t[1].type === `linePrefix` && t[2].sliceSerialize(t[1], true).length >= 4 ? o(e) : n(e);
  }
  function o(t) {
    return t === null ? c(t) : pq(t) ? e.attempt(QGn, o, c)(t) : (e.enter(`codeFlowValue`), s(t));
  }
  function s(t) {
    return t === null || pq(t) ? (e.exit(`codeFlowValue`), o(t)) : (e.consume(t), s);
  }
  function c(n) {
    return e.exit(`codeIndented`), t(n);
  }
}

function eKn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return r.parser.lazy[r.now().line] ? n(t) : pq(t) ? (e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), i) : Aq(e, a, `linePrefix`, 5)(t);
  }
  function a(e) {
    let a = r.events[r.events.length - 1];
    return a && a[1].type === `linePrefix` && a[2].sliceSerialize(a[1], true).length >= 4 ? t(e) : pq(e) ? i(e) : n(e);
  }
}

var tKn = {
  name: `codeText`,
  previous: rKn,
  resolve: nKn,
  tokenize: iKn
};
function nKn(e) {
  let t = e.length - 4,
    n = 3,
    r,
    i;
  if ((e[n][1].type === `lineEnding` || e[n][1].type === `space`) && (e[t][1].type === `lineEnding` || e[t][1].type === `space`)) {
    for (r = n; ++r < t;) if (e[r][1].type === `codeTextData`) {
      e[n][1].type = `codeTextPadding`, e[t][1].type = `codeTextPadding`, n += 2, t -= 2;
      break;
    }
  }
  for (r = n - 1, t++; ++r <= t;) i === void 0 ? r !== t && e[r][1].type !== `lineEnding` && (i = r) : (r === t || e[r][1].type === `lineEnding`) && (e[i][1].type = `codeTextData`, r !== i + 2 && (e[i][1].end = e[r - 1][1].end, e.splice(i + 2, r - i - 2), t -= r - i - 2, r = i + 2), i = void 0);
  return e;
}

function rKn(e) {
  return e !== 96 || this.events[this.events.length - 1][1].type === `characterEscape`;
}

function iKn(e, t, n) {
  let r = 0,
    i,
    a;
  return o;
  function o(t) {
    return e.enter(`codeText`), e.enter(`codeTextSequence`), s(t);
  }
  function s(t) {
    return t === 96 ? (e.consume(t), r++, s) : (e.exit(`codeTextSequence`), c(t));
  }
  function c(t) {
    return t === null ? n(t) : t === 32 ? (e.enter(`space`), e.consume(t), e.exit(`space`), c) : t === 96 ? (a = e.enter(`codeTextSequence`), i = 0, u(t)) : pq(t) ? (e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), c) : (e.enter(`codeTextData`), l(t));
  }
  function l(t) {
    return t === null || t === 32 || t === 96 || pq(t) ? (e.exit(`codeTextData`), c(t)) : (e.consume(t), l);
  }
  function u(n) {
    return n === 96 ? (e.consume(n), i++, u) : i === r ? (e.exit(`codeTextSequence`), e.exit(`codeText`), t(n)) : (a.type = `codeTextData`, l(n));
  }
}

var aKn = class {
  constructor(e) {
    this.left = e ? [...e] : [], this.right = [];
  }
  get(e) {
    if (e < 0 || e >= this.left.length + this.right.length) throw RangeError("Cannot access index `" + e + "` in a splice buffer of size `" + (this.left.length + this.right.length) + "`");
    return e < this.left.length ? this.left[e] : this.right[this.right.length - e + this.left.length - 1];
  }
  get length() {
    return this.left.length + this.right.length;
  }
  shift() {
    return this.setCursor(0), this.right.pop();
  }
  slice(e, t) {
    let n = t ?? 1 / 0;
    return n < this.left.length ? this.left.slice(e, n) : e > this.left.length ? this.right.slice(this.right.length - n + this.left.length, this.right.length - e + this.left.length).reverse() : this.left.slice(e).concat(this.right.slice(this.right.length - n + this.left.length).reverse());
  }
  splice(e, t, n) {
    let r = t || 0;
    this.setCursor(Math.trunc(e));
    let i = this.right.splice(this.right.length - r, 1 / 0);
    return n && Mq(this.left, n), i.reverse();
  }
  pop() {
    return this.setCursor(1 / 0), this.left.pop();
  }
  push(e) {
    this.setCursor(1 / 0), this.left.push(e);
  }
  pushMany(e) {
    this.setCursor(1 / 0), Mq(this.left, e);
  }
  unshift(e) {
    this.setCursor(0), this.right.push(e);
  }
  unshiftMany(e) {
    this.setCursor(0), Mq(this.right, e.reverse());
  }
  setCursor(e) {
    if (!(e === this.left.length || e > this.left.length && this.right.length === 0 || e < 0 && this.left.length === 0)) {
      if (e < this.left.length) {
        let t = this.left.splice(e, 1 / 0);
        Mq(this.right, t.reverse());
      } else {
        let t = this.right.splice(this.left.length + this.right.length - e, 1 / 0);
        Mq(this.left, t.reverse());
      }
    }
  }
};
function Mq(e, t) {
  let n = 0;
  if (t.length < 1e4) e.push(...t);else for (; n < t.length;) e.push(...t.slice(n, n + 1e4)), n += 1e4;
}

function oKn(e) {
  let t = {},
    n = -1,
    r,
    i,
    a,
    o,
    s,
    c,
    l,
    u = new aKn(e);
  for (; ++n < u.length;) {
    for (; n in t;) n = t[n];
    if (r = u.get(n), n && r[1].type === `chunkFlow` && u.get(n - 1)[1].type === `listItemPrefix` && (c = r[1]._tokenizer.events, a = 0, a < c.length && c[a][1].type === `lineEndingBlank` && (a += 2), a < c.length && c[a][1].type === `content`)) for (; ++a < c.length && c[a][1].type !== `content`;) c[a][1].type === `chunkText` && (c[a][1]._isInFirstContentOfListItem = true, a++);
    if (r[0] === `enter`) r[1].contentType && (Object.assign(t, sKn(u, n)), n = t[n], l = true);else if (r[1]._container) {
      for (a = n, i = void 0; a--;) if (o = u.get(a), o[1].type === `lineEnding` || o[1].type === `lineEndingBlank`) o[0] === `enter` && (i && (u.get(i)[1].type = `lineEndingBlank`), o[1].type = `lineEnding`, i = a);else if (o[1].type !== `linePrefix` && o[1].type !== `listItemIndent`) break;
      i && (r[1].end = {
        ...u.get(i)[1].start
      }, s = u.slice(i, n), s.unshift(r), u.splice(i, n - i + 1, s));
    }
  }
  return Cq(e, 0, 1 / 0, u.slice(0)), !l;
}

function sKn(e, t) {
  let n = e.get(t)[1],
    r = e.get(t)[2],
    i = t - 1,
    a = [],
    o = n._tokenizer;
  o || (o = r.parser[n.contentType](n.start), n._contentTypeTextTrailing && (o._contentTypeTextTrailing = true));
  let s = o.events,
    c = [],
    l = {},
    u,
    d,
    f = -1,
    p = n,
    m = 0,
    h = 0,
    g = [h];
  for (; p;) {
    for (; e.get(++i)[1] !== p;);
    a.push(i), p._tokenizer || (u = r.sliceStream(p), p.next || u.push(null), d && o.defineSkip(p.start), p._isInFirstContentOfListItem && (o._gfmTasklistFirstContentOfListItem = true), o.write(u), p._isInFirstContentOfListItem && (o._gfmTasklistFirstContentOfListItem = void 0)), d = p, p = p.next;
  }
  for (p = n; ++f < s.length;) s[f][0] === `exit` && s[f - 1][0] === `enter` && s[f][1].type === s[f - 1][1].type && s[f][1].start.line !== s[f][1].end.line && (h = f + 1, g.push(h), p._tokenizer = void 0, p.previous = void 0, p = p.next);
  for (o.events = [], p ? (p._tokenizer = void 0, p.previous = void 0) : g.pop(), f = g.length; f--;) {
    let t = s.slice(g[f], g[f + 1]),
      n = a.pop();
    c.push([n, n + t.length - 1]), e.splice(n, 2, t);
  }
  for (c.reverse(), f = -1; ++f < c.length;) l[m + c[f][0]] = m + c[f][1], m += c[f][1] - c[f][0] - 1;
  return l;
}

var cKn = {
  resolve: uKn,
  tokenize: dKn
};
var lKn = {
  partial: true,
  tokenize: fKn
};
function uKn(e) {
  return oKn(e), e;
}

function dKn(e, t) {
  let n;
  return r;
  function r(t) {
    return e.enter(`content`), n = e.enter(`chunkContent`, {
      contentType: `content`
    }), i(t);
  }
  function i(t) {
    return t === null ? a(t) : pq(t) ? e.check(lKn, o, a)(t) : (e.consume(t), i);
  }
  function a(n) {
    return e.exit(`chunkContent`), e.exit(`content`), t(n);
  }
  function o(t) {
    return e.consume(t), e.exit(`chunkContent`), n.next = e.enter(`chunkContent`, {
      contentType: `content`,
      previous: n
    }), n = n.next, i;
  }
}

function fKn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return e.exit(`chunkContent`), e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), Aq(e, a, `linePrefix`);
  }
  function a(i) {
    if (i === null || pq(i)) return n(i);
    let a = r.events[r.events.length - 1];
    return !r.parser.constructs.disable.null.includes(`codeIndented`) && a && a[1].type === `linePrefix` && a[2].sliceSerialize(a[1], true).length >= 4 ? t(i) : e.interrupt(r.parser.constructs.flow, n, t)(i);
  }
}

function pKn(e, t, n, r, i, a, o, s, c) {
  let l = c || 1 / 0,
    u = 0;
  return d;
  function d(t) {
    return t === 60 ? (e.enter(r), e.enter(i), e.enter(a), e.consume(t), e.exit(a), f) : t === null || t === 32 || t === 41 || fq(t) ? n(t) : (e.enter(r), e.enter(o), e.enter(s), e.enter(`chunkString`, {
      contentType: `string`
    }), h(t));
  }
  function f(n) {
    return n === 62 ? (e.enter(a), e.consume(n), e.exit(a), e.exit(i), e.exit(r), t) : (e.enter(s), e.enter(`chunkString`, {
      contentType: `string`
    }), p(n));
  }
  function p(t) {
    return t === 62 ? (e.exit(`chunkString`), e.exit(s), f(t)) : t === null || t === 60 || pq(t) ? n(t) : (e.consume(t), t === 92 ? m : p);
  }
  function m(t) {
    return t === 60 || t === 62 || t === 92 ? (e.consume(t), p) : p(t);
  }
  function h(i) {
    return !u && (i === null || i === 41 || mq(i)) ? (e.exit(`chunkString`), e.exit(s), e.exit(o), e.exit(r), t(i)) : u < l && i === 40 ? (e.consume(i), u++, h) : i === 41 ? (e.consume(i), u--, h) : i === null || i === 32 || i === 40 || fq(i) ? n(i) : (e.consume(i), i === 92 ? g : h);
  }
  function g(t) {
    return t === 40 || t === 41 || t === 92 ? (e.consume(t), h) : h(t);
  }
}

function mKn(e, t, n, r, i, a) {
  let o = this,
    s = 0,
    c;
  return l;
  function l(t) {
    return e.enter(r), e.enter(i), e.consume(t), e.exit(i), e.enter(a), u;
  }
  function u(l) {
    return s > 999 || l === null || l === 91 || l === 93 && !c || l === 94 && !s && `_hiddenFootnoteSupport` in o.parser.constructs ? n(l) : l === 93 ? (e.exit(a), e.enter(i), e.consume(l), e.exit(i), e.exit(r), t) : pq(l) ? (e.enter(`lineEnding`), e.consume(l), e.exit(`lineEnding`), u) : (e.enter(`chunkString`, {
      contentType: `string`
    }), d(l));
  }
  function d(t) {
    return t === null || t === 91 || t === 93 || pq(t) || s++ > 999 ? (e.exit(`chunkString`), u(t)) : (e.consume(t), c ||= !hq(t), t === 92 ? f : d);
  }
  function f(t) {
    return t === 91 || t === 92 || t === 93 ? (e.consume(t), s++, d) : d(t);
  }
}

function hKn(e, t, n, r, i, a) {
  let o;
  return s;
  function s(t) {
    return t === 34 || t === 39 || t === 40 ? (e.enter(r), e.enter(i), e.consume(t), e.exit(i), o = t === 40 ? 41 : t, c) : n(t);
  }
  function c(n) {
    return n === o ? (e.enter(i), e.consume(n), e.exit(i), e.exit(r), t) : (e.enter(a), l(n));
  }
  function l(t) {
    return t === o ? (e.exit(a), c(o)) : t === null ? n(t) : pq(t) ? (e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), Aq(e, l, `linePrefix`)) : (e.enter(`chunkString`, {
      contentType: `string`
    }), u(t));
  }
  function u(t) {
    return t === o || t === null || pq(t) ? (e.exit(`chunkString`), l(t)) : (e.consume(t), t === 92 ? d : u);
  }
  function d(t) {
    return t === o || t === 92 ? (e.consume(t), u) : u(t);
  }
}

function Nq(e, t) {
  let n;
  return r;
  function r(i) {
    return pq(i) ? (e.enter(`lineEnding`), e.consume(i), e.exit(`lineEnding`), n = true, r) : hq(i) ? Aq(e, r, n ? `linePrefix` : `lineSuffix`)(i) : t(i);
  }
}

var gKn = {
  name: `definition`,
  tokenize: vKn
};
var _Kn = {
  partial: true,
  tokenize: yKn
};
function vKn(e, t, n) {
  let r = this,
    i;
  return a;
  function a(t) {
    return e.enter(`definition`), o(t);
  }
  function o(t) {
    return mKn.call(r, e, s, n, `definitionLabel`, `definitionLabelMarker`, `definitionLabelString`)(t);
  }
  function s(t) {
    return i = yq(r.sliceSerialize(r.events[r.events.length - 1][1]).slice(1, -1)), t === 58 ? (e.enter(`definitionMarker`), e.consume(t), e.exit(`definitionMarker`), c) : n(t);
  }
  function c(t) {
    return mq(t) ? Nq(e, l)(t) : l(t);
  }
  function l(t) {
    return pKn(e, u, n, `definitionDestination`, `definitionDestinationLiteral`, `definitionDestinationLiteralMarker`, `definitionDestinationRaw`, `definitionDestinationString`)(t);
  }
  function u(t) {
    return e.attempt(_Kn, d, d)(t);
  }
  function d(t) {
    return hq(t) ? Aq(e, f, `whitespace`)(t) : f(t);
  }
  function f(a) {
    return a === null || pq(a) ? (e.exit(`definition`), r.parser.defined.push(i), t(a)) : n(a);
  }
}

function yKn(e, t, n) {
  return r;
  function r(t) {
    return mq(t) ? Nq(e, i)(t) : n(t);
  }
  function i(t) {
    return hKn(e, a, n, `definitionTitle`, `definitionTitleMarker`, `definitionTitleString`)(t);
  }
  function a(t) {
    return hq(t) ? Aq(e, o, `whitespace`)(t) : o(t);
  }
  function o(e) {
    return e === null || pq(e) ? t(e) : n(e);
  }
}

var bKn = {
  name: `hardBreakEscape`,
  tokenize: xKn
};
function xKn(e, t, n) {
  return r;
  function r(t) {
    return e.enter(`hardBreakEscape`), e.consume(t), i;
  }
  function i(r) {
    return pq(r) ? (e.exit(`hardBreakEscape`), t(r)) : n(r);
  }
}

var SKn = {
  name: `headingAtx`,
  resolve: CKn,
  tokenize: wKn
};
function CKn(e, t) {
  let n = e.length - 2,
    r = 3,
    i,
    a;
  return e[r][1].type === `whitespace` && (r += 2), n - 2 > r && e[n][1].type === `whitespace` && (n -= 2), e[n][1].type === `atxHeadingSequence` && (r === n - 1 || n - 4 > r && e[n - 2][1].type === `whitespace`) && (n -= r + 1 === n ? 2 : 4), n > r && (i = {
    type: `atxHeadingText`,
    start: e[r][1].start,
    end: e[n][1].end
  }, a = {
    type: `chunkText`,
    start: e[r][1].start,
    end: e[n][1].end,
    contentType: `text`
  }, Cq(e, r, n - r + 1, [[`enter`, i, t], [`enter`, a, t], [`exit`, a, t], [`exit`, i, t]])), e;
}

function wKn(e, t, n) {
  let r = 0;
  return i;
  function i(t) {
    return e.enter(`atxHeading`), a(t);
  }
  function a(t) {
    return e.enter(`atxHeadingSequence`), o(t);
  }
  function o(t) {
    return t === 35 && r++ < 6 ? (e.consume(t), o) : t === null || mq(t) ? (e.exit(`atxHeadingSequence`), s(t)) : n(t);
  }
  function s(n) {
    return n === 35 ? (e.enter(`atxHeadingSequence`), c(n)) : n === null || pq(n) ? (e.exit(`atxHeading`), t(n)) : hq(n) ? Aq(e, s, `whitespace`)(n) : (e.enter(`atxHeadingText`), l(n));
  }
  function c(t) {
    return t === 35 ? (e.consume(t), c) : (e.exit(`atxHeadingSequence`), s(t));
  }
  function l(t) {
    return t === null || t === 35 || mq(t) ? (e.exit(`atxHeadingText`), s(t)) : (e.consume(t), l);
  }
}

var TKn = `address.article.aside.base.basefont.blockquote.body.caption.center.col.colgroup.dd.details.dialog.dir.div.dl.dt.fieldset.figcaption.figure.footer.form.frame.frameset.h1.h2.h3.h4.h5.h6.head.header.hr.html.iframe.legend.li.link.main.menu.menuitem.nav.noframes.ol.optgroup.option.p.param.search.section.summary.table.tbody.td.tfoot.th.thead.title.tr.track.ul`.split(`.`);
var EKn = [`pre`, `script`, `style`, `textarea`];
var DKn = {
  concrete: true,
  name: `htmlFlow`,
  resolveTo: AKn,
  tokenize: jKn
};
var OKn = {
  partial: true,
  tokenize: NKn
};
var kKn = {
  partial: true,
  tokenize: MKn
};
function AKn(e) {
  let t = e.length;
  for (; t-- && (e[t][0] !== `enter` || e[t][1].type !== `htmlFlow`););
  return t > 1 && e[t - 2][1].type === `linePrefix` && (e[t][1].start = e[t - 2][1].start, e[t + 1][1].start = e[t - 2][1].start, e.splice(t - 2, 2)), e;
}

function jKn(e, t, n) {
  let r = this,
    i,
    a,
    o,
    s,
    c;
  return l;
  function l(e) {
    return u(e);
  }
  function u(t) {
    return e.enter(`htmlFlow`), e.enter(`htmlFlowData`), e.consume(t), d;
  }
  function d(s) {
    return s === 33 ? (e.consume(s), f) : s === 47 ? (e.consume(s), a = true, h) : s === 63 ? (e.consume(s), i = 3, r.interrupt ? t : I) : uq(s) ? (e.consume(s), o = String.fromCharCode(s), g) : n(s);
  }
  function f(a) {
    return a === 45 ? (e.consume(a), i = 2, p) : a === 91 ? (e.consume(a), i = 5, s = 0, m) : uq(a) ? (e.consume(a), i = 4, r.interrupt ? t : I) : n(a);
  }
  function p(i) {
    return i === 45 ? (e.consume(i), r.interrupt ? t : I) : n(i);
  }
  function m(i) {
    return i === `CDATA[`.charCodeAt(s++) ? (e.consume(i), s === 6 ? r.interrupt ? t : O : m) : n(i);
  }
  function h(t) {
    return uq(t) ? (e.consume(t), o = String.fromCharCode(t), g) : n(t);
  }
  function g(s) {
    if (s === null || s === 47 || s === 62 || mq(s)) {
      let c = s === 47,
        l = o.toLowerCase();
      return !c && !a && EKn.includes(l) ? (i = 1, r.interrupt ? t(s) : O(s)) : TKn.includes(o.toLowerCase()) ? (i = 6, c ? (e.consume(s), _) : r.interrupt ? t(s) : O(s)) : (i = 7, r.interrupt && !r.parser.lazy[r.now().line] ? n(s) : a ? v(s) : y(s));
    }
    return s === 45 || dq(s) ? (e.consume(s), o += String.fromCharCode(s), g) : n(s);
  }
  function _(i) {
    return i === 62 ? (e.consume(i), r.interrupt ? t : O) : n(i);
  }
  function v(t) {
    return hq(t) ? (e.consume(t), v) : E(t);
  }
  function y(t) {
    return t === 47 ? (e.consume(t), E) : t === 58 || t === 95 || uq(t) ? (e.consume(t), b) : hq(t) ? (e.consume(t), y) : E(t);
  }
  function b(t) {
    return t === 45 || t === 46 || t === 58 || t === 95 || dq(t) ? (e.consume(t), b) : x(t);
  }
  function x(t) {
    return t === 61 ? (e.consume(t), S) : hq(t) ? (e.consume(t), x) : y(t);
  }
  function S(t) {
    return t === null || t === 60 || t === 61 || t === 62 || t === 96 ? n(t) : t === 34 || t === 39 ? (e.consume(t), c = t, C) : hq(t) ? (e.consume(t), S) : w(t);
  }
  function C(t) {
    return t === c ? (e.consume(t), c = null, T) : t === null || pq(t) ? n(t) : (e.consume(t), C);
  }
  function w(t) {
    return t === null || t === 34 || t === 39 || t === 47 || t === 60 || t === 61 || t === 62 || t === 96 || mq(t) ? x(t) : (e.consume(t), w);
  }
  function T(e) {
    return e === 47 || e === 62 || hq(e) ? y(e) : n(e);
  }
  function E(t) {
    return t === 62 ? (e.consume(t), D) : n(t);
  }
  function D(t) {
    return t === null || pq(t) ? O(t) : hq(t) ? (e.consume(t), D) : n(t);
  }
  function O(t) {
    return t === 45 && i === 2 ? (e.consume(t), M) : t === 60 && i === 1 ? (e.consume(t), N) : t === 62 && i === 4 ? (e.consume(t), L) : t === 63 && i === 3 ? (e.consume(t), I) : t === 93 && i === 5 ? (e.consume(t), F) : pq(t) && (i === 6 || i === 7) ? (e.exit(`htmlFlowData`), e.check(OKn, ee, k)(t)) : t === null || pq(t) ? (e.exit(`htmlFlowData`), k(t)) : (e.consume(t), O);
  }
  function k(t) {
    return e.check(kKn, A, ee)(t);
  }
  function A(t) {
    return e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), j;
  }
  function j(t) {
    return t === null || pq(t) ? k(t) : (e.enter(`htmlFlowData`), O(t));
  }
  function M(t) {
    return t === 45 ? (e.consume(t), I) : O(t);
  }
  function N(t) {
    return t === 47 ? (e.consume(t), o = ``, P) : O(t);
  }
  function P(t) {
    if (t === 62) {
      let n = o.toLowerCase();
      return EKn.includes(n) ? (e.consume(t), L) : O(t);
    }
    return uq(t) && o.length < 8 ? (e.consume(t), o += String.fromCharCode(t), P) : O(t);
  }
  function F(t) {
    return t === 93 ? (e.consume(t), I) : O(t);
  }
  function I(t) {
    return t === 62 ? (e.consume(t), L) : t === 45 && i === 2 ? (e.consume(t), I) : O(t);
  }
  function L(t) {
    return t === null || pq(t) ? (e.exit(`htmlFlowData`), ee(t)) : (e.consume(t), L);
  }
  function ee(n) {
    return e.exit(`htmlFlow`), t(n);
  }
}

function MKn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return pq(t) ? (e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), a) : n(t);
  }
  function a(e) {
    return r.parser.lazy[r.now().line] ? n(e) : t(e);
  }
}

function NKn(e, t, n) {
  return r;
  function r(r) {
    return e.enter(`lineEnding`), e.consume(r), e.exit(`lineEnding`), e.attempt(jq, t, n);
  }
}

var PKn = {
  name: `htmlText`,
  tokenize: FKn
};
function FKn(e, t, n) {
  let r = this,
    i,
    a,
    o;
  return s;
  function s(t) {
    return e.enter(`htmlText`), e.enter(`htmlTextData`), e.consume(t), c;
  }
  function c(t) {
    return t === 33 ? (e.consume(t), l) : t === 47 ? (e.consume(t), x) : t === 63 ? (e.consume(t), y) : uq(t) ? (e.consume(t), w) : n(t);
  }
  function l(t) {
    return t === 45 ? (e.consume(t), u) : t === 91 ? (e.consume(t), a = 0, m) : uq(t) ? (e.consume(t), v) : n(t);
  }
  function u(t) {
    return t === 45 ? (e.consume(t), p) : n(t);
  }
  function d(t) {
    return t === null ? n(t) : t === 45 ? (e.consume(t), f) : pq(t) ? (o = d, N(t)) : (e.consume(t), d);
  }
  function f(t) {
    return t === 45 ? (e.consume(t), p) : d(t);
  }
  function p(e) {
    return e === 62 ? M(e) : e === 45 ? f(e) : d(e);
  }
  function m(t) {
    return t === `CDATA[`.charCodeAt(a++) ? (e.consume(t), a === 6 ? h : m) : n(t);
  }
  function h(t) {
    return t === null ? n(t) : t === 93 ? (e.consume(t), g) : pq(t) ? (o = h, N(t)) : (e.consume(t), h);
  }
  function g(t) {
    return t === 93 ? (e.consume(t), _) : h(t);
  }
  function _(t) {
    return t === 62 ? M(t) : t === 93 ? (e.consume(t), _) : h(t);
  }
  function v(t) {
    return t === null || t === 62 ? M(t) : pq(t) ? (o = v, N(t)) : (e.consume(t), v);
  }
  function y(t) {
    return t === null ? n(t) : t === 63 ? (e.consume(t), b) : pq(t) ? (o = y, N(t)) : (e.consume(t), y);
  }
  function b(e) {
    return e === 62 ? M(e) : y(e);
  }
  function x(t) {
    return uq(t) ? (e.consume(t), S) : n(t);
  }
  function S(t) {
    return t === 45 || dq(t) ? (e.consume(t), S) : C(t);
  }
  function C(t) {
    return pq(t) ? (o = C, N(t)) : hq(t) ? (e.consume(t), C) : M(t);
  }
  function w(t) {
    return t === 45 || dq(t) ? (e.consume(t), w) : t === 47 || t === 62 || mq(t) ? T(t) : n(t);
  }
  function T(t) {
    return t === 47 ? (e.consume(t), M) : t === 58 || t === 95 || uq(t) ? (e.consume(t), E) : pq(t) ? (o = T, N(t)) : hq(t) ? (e.consume(t), T) : M(t);
  }
  function E(t) {
    return t === 45 || t === 46 || t === 58 || t === 95 || dq(t) ? (e.consume(t), E) : D(t);
  }
  function D(t) {
    return t === 61 ? (e.consume(t), O) : pq(t) ? (o = D, N(t)) : hq(t) ? (e.consume(t), D) : T(t);
  }
  function O(t) {
    return t === null || t === 60 || t === 61 || t === 62 || t === 96 ? n(t) : t === 34 || t === 39 ? (e.consume(t), i = t, k) : pq(t) ? (o = O, N(t)) : hq(t) ? (e.consume(t), O) : (e.consume(t), A);
  }
  function k(t) {
    return t === i ? (e.consume(t), i = void 0, j) : t === null ? n(t) : pq(t) ? (o = k, N(t)) : (e.consume(t), k);
  }
  function A(t) {
    return t === null || t === 34 || t === 39 || t === 60 || t === 61 || t === 96 ? n(t) : t === 47 || t === 62 || mq(t) ? T(t) : (e.consume(t), A);
  }
  function j(e) {
    return e === 47 || e === 62 || mq(e) ? T(e) : n(e);
  }
  function M(r) {
    return r === 62 ? (e.consume(r), e.exit(`htmlTextData`), e.exit(`htmlText`), t) : n(r);
  }
  function N(t) {
    return e.exit(`htmlTextData`), e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), P;
  }
  function P(t) {
    return hq(t) ? Aq(e, F, `linePrefix`, r.parser.constructs.disable.null.includes(`codeIndented`) ? void 0 : 4)(t) : F(t);
  }
  function F(t) {
    return e.enter(`htmlTextData`), o(t);
  }
}

var IKn = {
  name: `labelEnd`,
  resolveAll: BKn,
  resolveTo: VKn,
  tokenize: HKn
};
var LKn = {
  tokenize: UKn
};
var RKn = {
  tokenize: WKn
};
var zKn = {
  tokenize: GKn
};
function BKn(e) {
  let t = -1,
    n = [];
  for (; ++t < e.length;) {
    let r = e[t][1];
    if (n.push(e[t]), r.type === `labelImage` || r.type === `labelLink` || r.type === `labelEnd`) {
      let e = r.type === `labelImage` ? 4 : 2;
      r.type = `data`, t += e;
    }
  }
  return e.length !== n.length && Cq(e, 0, e.length, n), e;
}

function VKn(e, t) {
  let n = e.length,
    r = 0,
    i,
    a,
    o,
    s;
  for (; n--;) if (i = e[n][1], a) {
    if (i.type === `link` || i.type === `labelLink` && i._inactive) break;
    e[n][0] === `enter` && i.type === `labelLink` && (i._inactive = true);
  } else if (o) {
    if (e[n][0] === `enter` && (i.type === `labelImage` || i.type === `labelLink`) && !i._balanced && (a = n, i.type !== `labelLink`)) {
      r = 2;
      break;
    }
  } else i.type === `labelEnd` && (o = n);
  let c = {
      type: e[a][1].type === `labelLink` ? `link` : `image`,
      start: {
        ...e[a][1].start
      },
      end: {
        ...e[e.length - 1][1].end
      }
    },
    l = {
      type: `label`,
      start: {
        ...e[a][1].start
      },
      end: {
        ...e[o][1].end
      }
    },
    u = {
      type: `labelText`,
      start: {
        ...e[a + r + 2][1].end
      },
      end: {
        ...e[o - 2][1].start
      }
    };
  return s = [[`enter`, c, t], [`enter`, l, t]], s = wq(s, e.slice(a + 1, a + r + 3)), s = wq(s, [[`enter`, u, t]]), s = wq(s, kq(t.parser.constructs.insideSpan.null, e.slice(a + r + 4, o - 3), t)), s = wq(s, [[`exit`, u, t], e[o - 2], e[o - 1], [`exit`, l, t]]), s = wq(s, e.slice(o + 1)), s = wq(s, [[`exit`, c, t]]), Cq(e, a, e.length, s), e;
}

function HKn(e, t, n) {
  let r = this,
    i = r.events.length,
    a,
    o;
  for (; i--;) if ((r.events[i][1].type === `labelImage` || r.events[i][1].type === `labelLink`) && !r.events[i][1]._balanced) {
    a = r.events[i][1];
    break;
  }
  return s;
  function s(t) {
    return a ? a._inactive ? d(t) : (o = r.parser.defined.includes(yq(r.sliceSerialize({
      start: a.end,
      end: r.now()
    }))), e.enter(`labelEnd`), e.enter(`labelMarker`), e.consume(t), e.exit(`labelMarker`), e.exit(`labelEnd`), c) : n(t);
  }
  function c(t) {
    return t === 40 ? e.attempt(LKn, u, o ? u : d)(t) : t === 91 ? e.attempt(RKn, u, o ? l : d)(t) : o ? u(t) : d(t);
  }
  function l(t) {
    return e.attempt(zKn, u, d)(t);
  }
  function u(e) {
    return t(e);
  }
  function d(e) {
    return a._balanced = true, n(e);
  }
}

function UKn(e, t, n) {
  return r;
  function r(t) {
    return e.enter(`resource`), e.enter(`resourceMarker`), e.consume(t), e.exit(`resourceMarker`), i;
  }
  function i(t) {
    return mq(t) ? Nq(e, a)(t) : a(t);
  }
  function a(t) {
    return t === 41 ? u(t) : pKn(e, o, s, `resourceDestination`, `resourceDestinationLiteral`, `resourceDestinationLiteralMarker`, `resourceDestinationRaw`, `resourceDestinationString`, 32)(t);
  }
  function o(t) {
    return mq(t) ? Nq(e, c)(t) : u(t);
  }
  function s(e) {
    return n(e);
  }
  function c(t) {
    return t === 34 || t === 39 || t === 40 ? hKn(e, l, n, `resourceTitle`, `resourceTitleMarker`, `resourceTitleString`)(t) : u(t);
  }
  function l(t) {
    return mq(t) ? Nq(e, u)(t) : u(t);
  }
  function u(r) {
    return r === 41 ? (e.enter(`resourceMarker`), e.consume(r), e.exit(`resourceMarker`), e.exit(`resource`), t) : n(r);
  }
}

function WKn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return mKn.call(r, e, a, o, `reference`, `referenceMarker`, `referenceString`)(t);
  }
  function a(e) {
    return r.parser.defined.includes(yq(r.sliceSerialize(r.events[r.events.length - 1][1]).slice(1, -1))) ? t(e) : n(e);
  }
  function o(e) {
    return n(e);
  }
}

function GKn(e, t, n) {
  return r;
  function r(t) {
    return e.enter(`reference`), e.enter(`referenceMarker`), e.consume(t), e.exit(`referenceMarker`), i;
  }
  function i(r) {
    return r === 93 ? (e.enter(`referenceMarker`), e.consume(r), e.exit(`referenceMarker`), e.exit(`reference`), t) : n(r);
  }
}

var KKn = {
  name: `labelStartImage`,
  resolveAll: IKn.resolveAll,
  tokenize: qKn
};
function qKn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return e.enter(`labelImage`), e.enter(`labelImageMarker`), e.consume(t), e.exit(`labelImageMarker`), a;
  }
  function a(t) {
    return t === 91 ? (e.enter(`labelMarker`), e.consume(t), e.exit(`labelMarker`), e.exit(`labelImage`), o) : n(t);
  }
  function o(e) {
    return e === 94 && `_hiddenFootnoteSupport` in r.parser.constructs ? n(e) : t(e);
  }
}

var JKn = {
  name: `labelStartLink`,
  resolveAll: IKn.resolveAll,
  tokenize: YKn
};
function YKn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return e.enter(`labelLink`), e.enter(`labelMarker`), e.consume(t), e.exit(`labelMarker`), e.exit(`labelLink`), a;
  }
  function a(e) {
    return e === 94 && `_hiddenFootnoteSupport` in r.parser.constructs ? n(e) : t(e);
  }
}

var XKn = {
  name: `lineEnding`,
  tokenize: ZKn
};
function ZKn(e, t) {
  return n;
  function n(n) {
    return e.enter(`lineEnding`), e.consume(n), e.exit(`lineEnding`), Aq(e, t, `linePrefix`);
  }
}

var Pq = {
  name: `thematicBreak`,
  tokenize: QKn
};
function QKn(e, t, n) {
  let r = 0,
    i;
  return a;
  function a(t) {
    return e.enter(`thematicBreak`), o(t);
  }
  function o(e) {
    return i = e, s(e);
  }
  function s(a) {
    return a === i ? (e.enter(`thematicBreakSequence`), c(a)) : r >= 3 && (a === null || pq(a)) ? (e.exit(`thematicBreak`), t(a)) : n(a);
  }
  function c(t) {
    return t === i ? (e.consume(t), r++, c) : (e.exit(`thematicBreakSequence`), hq(t) ? Aq(e, s, `whitespace`)(t) : s(t));
  }
}

var Fq = {
  continuation: {
    tokenize: nqn
  },
  exit: iqn,
  name: `list`,
  tokenize: tqn
};
var $Kn = {
  partial: true,
  tokenize: aqn
};
var eqn = {
  partial: true,
  tokenize: rqn
};
function tqn(e, t, n) {
  let r = this,
    i = r.events[r.events.length - 1],
    a = i && i[1].type === `linePrefix` ? i[2].sliceSerialize(i[1], true).length : 0,
    o = 0;
  return s;
  function s(t) {
    let i = r.containerState.type || (t === 42 || t === 43 || t === 45 ? `listUnordered` : `listOrdered`);
    if (i === `listUnordered` ? !r.containerState.marker || t === r.containerState.marker : KHn(t)) {
      if (r.containerState.type || (r.containerState.type = i, e.enter(i, {
        _container: true
      })), i === `listUnordered`) return e.enter(`listItemPrefix`), t === 42 || t === 45 ? e.check(Pq, n, l)(t) : l(t);
      if (!r.interrupt || t === 49) return e.enter(`listItemPrefix`), e.enter(`listItemValue`), c(t);
    }
    return n(t);
  }
  function c(t) {
    return KHn(t) && ++o < 10 ? (e.consume(t), c) : (!r.interrupt || o < 2) && (r.containerState.marker ? t === r.containerState.marker : t === 41 || t === 46) ? (e.exit(`listItemValue`), l(t)) : n(t);
  }
  function l(t) {
    return e.enter(`listItemMarker`), e.consume(t), e.exit(`listItemMarker`), r.containerState.marker = r.containerState.marker || t, e.check(jq, r.interrupt ? n : u, e.attempt($Kn, f, d));
  }
  function u(e) {
    return r.containerState.initialBlankLine = true, a++, f(e);
  }
  function d(t) {
    return hq(t) ? (e.enter(`listItemPrefixWhitespace`), e.consume(t), e.exit(`listItemPrefixWhitespace`), f) : n(t);
  }
  function f(n) {
    return r.containerState.size = a + r.sliceSerialize(e.exit(`listItemPrefix`), true).length, t(n);
  }
}

function nqn(e, t, n) {
  let r = this;
  return r.containerState._closeFlow = void 0, e.check(jq, i, a);
  function i(n) {
    return r.containerState.furtherBlankLines = r.containerState.furtherBlankLines || r.containerState.initialBlankLine, Aq(e, t, `listItemIndent`, r.containerState.size + 1)(n);
  }
  function a(n) {
    return r.containerState.furtherBlankLines || !hq(n) ? (r.containerState.furtherBlankLines = void 0, r.containerState.initialBlankLine = void 0, o(n)) : (r.containerState.furtherBlankLines = void 0, r.containerState.initialBlankLine = void 0, e.attempt(eqn, t, o)(n));
  }
  function o(i) {
    return r.containerState._closeFlow = true, r.interrupt = void 0, Aq(e, e.attempt(Fq, t, n), `linePrefix`, r.parser.constructs.disable.null.includes(`codeIndented`) ? void 0 : 4)(i);
  }
}

function rqn(e, t, n) {
  let r = this;
  return Aq(e, i, `listItemIndent`, r.containerState.size + 1);
  function i(e) {
    let i = r.events[r.events.length - 1];
    return i && i[1].type === `listItemIndent` && i[2].sliceSerialize(i[1], true).length === r.containerState.size ? t(e) : n(e);
  }
}

function iqn(e) {
  e.exit(this.containerState.type);
}

function aqn(e, t, n) {
  let r = this;
  return Aq(e, i, `listItemPrefixWhitespace`, r.parser.constructs.disable.null.includes(`codeIndented`) ? void 0 : 5);
  function i(e) {
    let i = r.events[r.events.length - 1];
    return !hq(e) && i && i[1].type === `listItemPrefixWhitespace` ? t(e) : n(e);
  }
}

var oqn = {
  name: `setextUnderline`,
  resolveTo: sqn,
  tokenize: cqn
};
function sqn(e, t) {
  let n = e.length,
    r,
    i,
    a;
  for (; n--;) if (e[n][0] === `enter`) {
    if (e[n][1].type === `content`) {
      r = n;
      break;
    }
    e[n][1].type === `paragraph` && (i = n);
  } else e[n][1].type === `content` && e.splice(n, 1), !a && e[n][1].type === `definition` && (a = n);
  let o = {
    type: `setextHeading`,
    start: {
      ...e[r][1].start
    },
    end: {
      ...e[e.length - 1][1].end
    }
  };
  return e[i][1].type = `setextHeadingText`, a ? (e.splice(i, 0, [`enter`, o, t]), e.splice(a + 1, 0, [`exit`, e[r][1], t]), e[r][1].end = {
    ...e[a][1].end
  }) : e[r][1] = o, e.push([`exit`, o, t]), e;
}

function cqn(e, t, n) {
  let r = this,
    i;
  return a;
  function a(t) {
    let a = r.events.length,
      s;
    for (; a--;) if (r.events[a][1].type !== `lineEnding` && r.events[a][1].type !== `linePrefix` && r.events[a][1].type !== `content`) {
      s = r.events[a][1].type === `paragraph`;
      break;
    }
    return !r.parser.lazy[r.now().line] && (r.interrupt || s) ? (e.enter(`setextHeadingLine`), i = t, o(t)) : n(t);
  }
  function o(t) {
    return e.enter(`setextHeadingLineSequence`), s(t);
  }
  function s(t) {
    return t === i ? (e.consume(t), s) : (e.exit(`setextHeadingLineSequence`), hq(t) ? Aq(e, c, `lineSuffix`)(t) : c(t));
  }
  function c(r) {
    return r === null || pq(r) ? (e.exit(`setextHeadingLine`), t(r)) : n(r);
  }
}

var lqn = {
  tokenize: _qn,
  partial: true
};
function uqn() {
  return {
    document: {
      91: {
        name: `gfmFootnoteDefinition`,
        tokenize: mqn,
        continuation: {
          tokenize: hqn
        },
        exit: gqn
      }
    },
    text: {
      91: {
        name: `gfmFootnoteCall`,
        tokenize: pqn
      },
      93: {
        name: `gfmPotentialFootnoteCall`,
        add: `after`,
        tokenize: dqn,
        resolveTo: fqn
      }
    }
  };
}

function dqn(e, t, n) {
  let r = this,
    i = r.events.length,
    a = r.parser.gfmFootnotes || (r.parser.gfmFootnotes = []),
    o;
  for (; i--;) {
    let e = r.events[i][1];
    if (e.type === `labelImage`) {
      o = e;
      break;
    }
    if (e.type === `gfmFootnoteCall` || e.type === `labelLink` || e.type === `label` || e.type === `image` || e.type === `link`) break;
  }
  return s;
  function s(i) {
    if (!o || !o._balanced) return n(i);
    let s = yq(r.sliceSerialize({
      start: o.end,
      end: r.now()
    }));
    return s.codePointAt(0) !== 94 || !a.includes(s.slice(1)) ? n(i) : (e.enter(`gfmFootnoteCallLabelMarker`), e.consume(i), e.exit(`gfmFootnoteCallLabelMarker`), t(i));
  }
}

function fqn(e, t) {
  let n = e.length;
  for (; n--;) if (e[n][1].type === `labelImage` && e[n][0] === `enter`) {
    e[n][1];
    break;
  }
  e[n + 1][1].type = `data`, e[n + 3][1].type = `gfmFootnoteCallLabelMarker`;
  let r = {
      type: `gfmFootnoteCall`,
      start: Object.assign({}, e[n + 3][1].start),
      end: Object.assign({}, e[e.length - 1][1].end)
    },
    i = {
      type: `gfmFootnoteCallMarker`,
      start: Object.assign({}, e[n + 3][1].end),
      end: Object.assign({}, e[n + 3][1].end)
    };
  i.end.column++, i.end.offset++, i.end._bufferIndex++;
  let a = {
      type: `gfmFootnoteCallString`,
      start: Object.assign({}, i.end),
      end: Object.assign({}, e[e.length - 1][1].start)
    },
    o = {
      type: `chunkString`,
      contentType: `string`,
      start: Object.assign({}, a.start),
      end: Object.assign({}, a.end)
    },
    s = [e[n + 1], e[n + 2], [`enter`, r, t], e[n + 3], e[n + 4], [`enter`, i, t], [`exit`, i, t], [`enter`, a, t], [`enter`, o, t], [`exit`, o, t], [`exit`, a, t], e[e.length - 2], e[e.length - 1], [`exit`, r, t]];
  return e.splice(n, e.length - n + 1, ...s), e;
}

function pqn(e, t, n) {
  let r = this,
    i = r.parser.gfmFootnotes || (r.parser.gfmFootnotes = []),
    a = 0,
    o;
  return s;
  function s(t) {
    return e.enter(`gfmFootnoteCall`), e.enter(`gfmFootnoteCallLabelMarker`), e.consume(t), e.exit(`gfmFootnoteCallLabelMarker`), c;
  }
  function c(t) {
    return t === 94 ? (e.enter(`gfmFootnoteCallMarker`), e.consume(t), e.exit(`gfmFootnoteCallMarker`), e.enter(`gfmFootnoteCallString`), e.enter(`chunkString`).contentType = `string`, l) : n(t);
  }
  function l(s) {
    if (a > 999 || s === 93 && !o || s === null || s === 91 || mq(s)) return n(s);
    if (s === 93) {
      e.exit(`chunkString`);
      let a = e.exit(`gfmFootnoteCallString`);
      return i.includes(yq(r.sliceSerialize(a))) ? (e.enter(`gfmFootnoteCallLabelMarker`), e.consume(s), e.exit(`gfmFootnoteCallLabelMarker`), e.exit(`gfmFootnoteCall`), t) : n(s);
    }
    return mq(s) || (o = true), a++, e.consume(s), s === 92 ? u : l;
  }
  function u(t) {
    return t === 91 || t === 92 || t === 93 ? (e.consume(t), a++, l) : l(t);
  }
}

function mqn(e, t, n) {
  let r = this,
    i = r.parser.gfmFootnotes || (r.parser.gfmFootnotes = []),
    a,
    o = 0,
    s;
  return c;
  function c(t) {
    return e.enter(`gfmFootnoteDefinition`)._container = true, e.enter(`gfmFootnoteDefinitionLabel`), e.enter(`gfmFootnoteDefinitionLabelMarker`), e.consume(t), e.exit(`gfmFootnoteDefinitionLabelMarker`), l;
  }
  function l(t) {
    return t === 94 ? (e.enter(`gfmFootnoteDefinitionMarker`), e.consume(t), e.exit(`gfmFootnoteDefinitionMarker`), e.enter(`gfmFootnoteDefinitionLabelString`), e.enter(`chunkString`).contentType = `string`, u) : n(t);
  }
  function u(t) {
    if (o > 999 || t === 93 && !s || t === null || t === 91 || mq(t)) return n(t);
    if (t === 93) {
      e.exit(`chunkString`);
      let n = e.exit(`gfmFootnoteDefinitionLabelString`);
      return a = yq(r.sliceSerialize(n)), e.enter(`gfmFootnoteDefinitionLabelMarker`), e.consume(t), e.exit(`gfmFootnoteDefinitionLabelMarker`), e.exit(`gfmFootnoteDefinitionLabel`), f;
    }
    return mq(t) || (s = true), o++, e.consume(t), t === 92 ? d : u;
  }
  function d(t) {
    return t === 91 || t === 92 || t === 93 ? (e.consume(t), o++, u) : u(t);
  }
  function f(t) {
    return t === 58 ? (e.enter(`definitionMarker`), e.consume(t), e.exit(`definitionMarker`), i.includes(a) || i.push(a), Aq(e, p, `gfmFootnoteDefinitionWhitespace`)) : n(t);
  }
  function p(e) {
    return t(e);
  }
}

function hqn(e, t, n) {
  return e.check(jq, t, e.attempt(lqn, t, n));
}

function gqn(e) {
  e.exit(`gfmFootnoteDefinition`);
}

function _qn(e, t, n) {
  let r = this;
  return Aq(e, i, `gfmFootnoteDefinitionIndent`, 5);
  function i(e) {
    let i = r.events[r.events.length - 1];
    return i && i[1].type === `gfmFootnoteDefinitionIndent` && i[2].sliceSerialize(i[1], true).length === 4 ? t(e) : n(e);
  }
}

function vqn(e) {
  let t = (e || {}).singleTilde,
    n = {
      name: `strikethrough`,
      tokenize: i,
      resolveAll: r
    };
  return t ??= true, {
    text: {
      126: n
    },
    insideSpan: {
      null: [n]
    },
    attentionMarkers: {
      null: [126]
    }
  };
  function r(e, t) {
    let n = -1;
    for (; ++n < e.length;) if (e[n][0] === `enter` && e[n][1].type === `strikethroughSequenceTemporary` && e[n][1]._close) {
      let r = n;
      for (; r--;) if (e[r][0] === `exit` && e[r][1].type === `strikethroughSequenceTemporary` && e[r][1]._open && e[n][1].end.offset - e[n][1].start.offset === e[r][1].end.offset - e[r][1].start.offset) {
        e[n][1].type = `strikethroughSequence`, e[r][1].type = `strikethroughSequence`;
        let i = {
            type: `strikethrough`,
            start: Object.assign({}, e[r][1].start),
            end: Object.assign({}, e[n][1].end)
          },
          a = {
            type: `strikethroughText`,
            start: Object.assign({}, e[r][1].end),
            end: Object.assign({}, e[n][1].start)
          },
          o = [[`enter`, i, t], [`enter`, e[r][1], t], [`exit`, e[r][1], t], [`enter`, a, t]],
          s = t.parser.constructs.insideSpan.null;
        s && Cq(o, o.length, 0, kq(s, e.slice(r + 1, n), t)), Cq(o, o.length, 0, [[`exit`, a, t], [`enter`, e[n][1], t], [`exit`, e[n][1], t], [`exit`, i, t]]), Cq(e, r - 1, n - r + 3, o), n = r + o.length - 2;
        break;
      }
    }
    for (n = -1; ++n < e.length;) e[n][1].type === `strikethroughSequenceTemporary` && (e[n][1].type = `data`);
    return e;
  }
  function i(e, n, r) {
    let i = this.previous,
      a = this.events,
      o = 0;
    return s;
    function s(t) {
      return i === 126 && a[a.length - 1][1].type !== `characterEscape` ? r(t) : (e.enter(`strikethroughSequenceTemporary`), c(t));
    }
    function c(a) {
      let s = xq(i);
      if (a === 126) return o > 1 ? r(a) : (e.consume(a), o++, c);
      if (o < 2 && !t) return r(a);
      let l = e.exit(`strikethroughSequenceTemporary`),
        u = xq(a);
      return l._open = !u || u === 2 && !!s, l._close = !s || s === 2 && !!u, n(a);
    }
  }
}

var yqn = class {
  constructor() {
    this.map = [];
  }
  add(e, t, n) {
    bqn(this, e, t, n);
  }
  consume(e) {
    if (this.map.sort(function (e, t) {
      return e[0] - t[0];
    }), this.map.length === 0) return;
    let t = this.map.length,
      n = [];
    for (; t > 0;) --t, n.push(e.slice(this.map[t][0] + this.map[t][1]), this.map[t][2]), e.length = this.map[t][0];
    n.push(e.slice()), e.length = 0;
    let r = n.pop();
    for (; r;) {
      for (let t of r) e.push(t);
      r = n.pop();
    }
    this.map.length = 0;
  }
};
function bqn(e, t, n, r) {
  let i = 0;
  if (n !== 0 || r.length !== 0) {
    for (; i < e.map.length;) {
      if (e.map[i][0] === t) {
        e.map[i][1] += n, e.map[i][2].push(...r);
        return;
      }
      i += 1;
    }
    e.map.push([t, n, r]);
  }
}

function xqn(e, t) {
  let n = false,
    r = [];
  for (; t < e.length;) {
    let i = e[t];
    if (n) {
      if (i[0] === `enter`) i[1].type === `tableContent` && r.push(e[t + 1][1].type === `tableDelimiterMarker` ? `left` : `none`);else if (i[1].type === `tableContent`) {
        if (e[t - 1][1].type === `tableDelimiterMarker`) {
          let e = r.length - 1;
          r[e] = r[e] === `left` ? `center` : `right`;
        }
      } else if (i[1].type === `tableDelimiterRow`) break;
    } else i[0] === `enter` && i[1].type === `tableDelimiterRow` && (n = true);
    t += 1;
  }
  return r;
}

function Sqn() {
  return {
    flow: {
      null: {
        name: `table`,
        tokenize: Cqn,
        resolveAll: wqn
      }
    }
  };
}

function Cqn(e, t, n) {
  let r = this,
    i = 0,
    a = 0,
    o;
  return s;
  function s(e) {
    let t = r.events.length - 1;
    for (; t > -1;) {
      let e = r.events[t][1].type;
      if (e === `lineEnding` || e === `linePrefix`) t--;else break;
    }
    let i = t > -1 ? r.events[t][1].type : null,
      a = i === `tableHead` || i === `tableRow` ? S : c;
    return a === S && r.parser.lazy[r.now().line] ? n(e) : a(e);
  }
  function c(t) {
    return e.enter(`tableHead`), e.enter(`tableRow`), l(t);
  }
  function l(e) {
    return e === 124 || (o = true, a += 1), u(e);
  }
  function u(t) {
    return t === null ? n(t) : pq(t) ? a > 1 ? (a = 0, r.interrupt = true, e.exit(`tableRow`), e.enter(`lineEnding`), e.consume(t), e.exit(`lineEnding`), p) : n(t) : hq(t) ? Aq(e, u, `whitespace`)(t) : (a += 1, o && (o = false, i += 1), t === 124 ? (e.enter(`tableCellDivider`), e.consume(t), e.exit(`tableCellDivider`), o = true, u) : (e.enter(`data`), d(t)));
  }
  function d(t) {
    return t === null || t === 124 || mq(t) ? (e.exit(`data`), u(t)) : (e.consume(t), t === 92 ? f : d);
  }
  function f(t) {
    return t === 92 || t === 124 ? (e.consume(t), d) : d(t);
  }
  function p(t) {
    return r.interrupt = false, r.parser.lazy[r.now().line] ? n(t) : (e.enter(`tableDelimiterRow`), o = false, hq(t) ? Aq(e, m, `linePrefix`, r.parser.constructs.disable.null.includes(`codeIndented`) ? void 0 : 4)(t) : m(t));
  }
  function m(t) {
    return t === 45 || t === 58 ? g(t) : t === 124 ? (o = true, e.enter(`tableCellDivider`), e.consume(t), e.exit(`tableCellDivider`), h) : x(t);
  }
  function h(t) {
    return hq(t) ? Aq(e, g, `whitespace`)(t) : g(t);
  }
  function g(t) {
    return t === 58 ? (a += 1, o = true, e.enter(`tableDelimiterMarker`), e.consume(t), e.exit(`tableDelimiterMarker`), _) : t === 45 ? (a += 1, _(t)) : t === null || pq(t) ? b(t) : x(t);
  }
  function _(t) {
    return t === 45 ? (e.enter(`tableDelimiterFiller`), v(t)) : x(t);
  }
  function v(t) {
    return t === 45 ? (e.consume(t), v) : t === 58 ? (o = true, e.exit(`tableDelimiterFiller`), e.enter(`tableDelimiterMarker`), e.consume(t), e.exit(`tableDelimiterMarker`), y) : (e.exit(`tableDelimiterFiller`), y(t));
  }
  function y(t) {
    return hq(t) ? Aq(e, b, `whitespace`)(t) : b(t);
  }
  function b(n) {
    return n === 124 ? m(n) : n === null || pq(n) ? !o || i !== a ? x(n) : (e.exit(`tableDelimiterRow`), e.exit(`tableHead`), t(n)) : x(n);
  }
  function x(e) {
    return n(e);
  }
  function S(t) {
    return e.enter(`tableRow`), C(t);
  }
  function C(n) {
    return n === 124 ? (e.enter(`tableCellDivider`), e.consume(n), e.exit(`tableCellDivider`), C) : n === null || pq(n) ? (e.exit(`tableRow`), t(n)) : hq(n) ? Aq(e, C, `whitespace`)(n) : (e.enter(`data`), w(n));
  }
  function w(t) {
    return t === null || t === 124 || mq(t) ? (e.exit(`data`), C(t)) : (e.consume(t), t === 92 ? T : w);
  }
  function T(t) {
    return t === 92 || t === 124 ? (e.consume(t), w) : w(t);
  }
}

function wqn(e, t) {
  let n = -1,
    r = true,
    i = 0,
    a = [0, 0, 0, 0],
    o = [0, 0, 0, 0],
    s = false,
    c = 0,
    l,
    u,
    d,
    f = new yqn();
  for (; ++n < e.length;) {
    let p = e[n],
      m = p[1];
    p[0] === `enter` ? m.type === `tableHead` ? (s = false, c !== 0 && (Tqn(f, t, c, l, u), u = void 0, c = 0), l = {
      type: `table`,
      start: Object.assign({}, m.start),
      end: Object.assign({}, m.end)
    }, f.add(n, 0, [[`enter`, l, t]])) : m.type === `tableRow` || m.type === `tableDelimiterRow` ? (r = true, d = void 0, a = [0, 0, 0, 0], o = [0, n + 1, 0, 0], s && (s = false, u = {
      type: `tableBody`,
      start: Object.assign({}, m.start),
      end: Object.assign({}, m.end)
    }, f.add(n, 0, [[`enter`, u, t]])), i = m.type === `tableDelimiterRow` ? 2 : u ? 3 : 1) : i && (m.type === `data` || m.type === `tableDelimiterMarker` || m.type === `tableDelimiterFiller`) ? (r = false, o[2] === 0 && (a[1] !== 0 && (o[0] = o[1], d = Iq(f, t, a, i, void 0, d), a = [0, 0, 0, 0]), o[2] = n)) : m.type === `tableCellDivider` && (r ? r = false : (a[1] !== 0 && (o[0] = o[1], d = Iq(f, t, a, i, void 0, d)), a = o, o = [a[1], n, 0, 0])) : m.type === `tableHead` ? (s = true, c = n) : m.type === `tableRow` || m.type === `tableDelimiterRow` ? (c = n, a[1] === 0 ? o[1] !== 0 && (d = Iq(f, t, o, i, n, d)) : (o[0] = o[1], d = Iq(f, t, a, i, n, d)), i = 0) : i && (m.type === `data` || m.type === `tableDelimiterMarker` || m.type === `tableDelimiterFiller`) && (o[3] = n);
  }
  for (c !== 0 && Tqn(f, t, c, l, u), f.consume(t.events), n = -1; ++n < t.events.length;) {
    let e = t.events[n];
    e[0] === `enter` && e[1].type === `table` && (e[1]._align = xqn(t.events, n));
  }
  return e;
}

function Iq(e, t, n, r, i, a) {
  let o = r === 1 ? `tableHeader` : r === 2 ? `tableDelimiter` : `tableData`;
  n[0] !== 0 && (a.end = Object.assign({}, Lq(t.events, n[0])), e.add(n[0], 0, [[`exit`, a, t]]));
  let s = Lq(t.events, n[1]);
  if (a = {
    type: o,
    start: Object.assign({}, s),
    end: Object.assign({}, s)
  }, e.add(n[1], 0, [[`enter`, a, t]]), n[2] !== 0) {
    let i = Lq(t.events, n[2]),
      a = Lq(t.events, n[3]),
      o = {
        type: `tableContent`,
        start: Object.assign({}, i),
        end: Object.assign({}, a)
      };
    if (e.add(n[2], 0, [[`enter`, o, t]]), r !== 2) {
      let r = t.events[n[2]],
        i = t.events[n[3]];
      if (r[1].end = Object.assign({}, i[1].end), r[1].type = `chunkText`, r[1].contentType = `text`, n[3] > n[2] + 1) {
        let t = n[2] + 1,
          r = n[3] - n[2] - 1;
        e.add(t, r, []);
      }
    }
    e.add(n[3] + 1, 0, [[`exit`, o, t]]);
  }
  return i !== void 0 && (a.end = Object.assign({}, Lq(t.events, i)), e.add(i, 0, [[`exit`, a, t]]), a = void 0), a;
}

function Tqn(e, t, n, r, i) {
  let a = [],
    o = Lq(t.events, n);
  i && (i.end = Object.assign({}, o), a.push([`exit`, i, t])), r.end = Object.assign({}, o), a.push([`exit`, r, t]), e.add(n + 1, 0, a);
}

function Lq(e, t) {
  let n = e[t],
    r = n[0] === `enter` ? `start` : `end`;
  return n[1][r];
}

var Eqn = {
  name: `tasklistCheck`,
  tokenize: Oqn
};
function Dqn() {
  return {
    text: {
      91: Eqn
    }
  };
}

function Oqn(e, t, n) {
  let r = this;
  return i;
  function i(t) {
    return r.previous !== null || !r._gfmTasklistFirstContentOfListItem ? n(t) : (e.enter(`taskListCheck`), e.enter(`taskListCheckMarker`), e.consume(t), e.exit(`taskListCheckMarker`), a);
  }
  function a(t) {
    return mq(t) ? (e.enter(`taskListCheckValueUnchecked`), e.consume(t), e.exit(`taskListCheckValueUnchecked`), o) : t === 88 || t === 120 ? (e.enter(`taskListCheckValueChecked`), e.consume(t), e.exit(`taskListCheckValueChecked`), o) : n(t);
  }
  function o(t) {
    return t === 93 ? (e.enter(`taskListCheckMarker`), e.consume(t), e.exit(`taskListCheckMarker`), e.exit(`taskListCheck`), s) : n(t);
  }
  function s(r) {
    return pq(r) ? t(r) : hq(r) ? e.check({
      tokenize: kqn
    }, t, n)(r) : n(r);
  }
}

function kqn(e, t, n) {
  return Aq(e, r, `whitespace`);
  function r(e) {
    return e === null ? n(e) : t(e);
  }
}

function Aqn(e) {
  return cGn([vGn(), uqn(), vqn(e), Sqn(), Dqn()]);
}

var jqn = {};
function Mqn(e) {
  let t = this,
    n = e || jqn,
    r = t.data(),
    i = r.micromarkExtensions ||= [],
    a = r.fromMarkdownExtensions ||= [],
    o = r.toMarkdownExtensions ||= [];
  i.push(Aqn(n)), a.push(aGn()), o.push(oGn(n));
}

var Nqn = Object.defineProperty;
var Pqn = Object.defineProperties;
var Fqn = Object.getOwnPropertyDescriptors;
var Iqn = Object.getOwnPropertySymbols;
var Lqn = Object.prototype.hasOwnProperty;
var Rqn = Object.prototype.propertyIsEnumerable;
var zqn = (e, t, n) => t in e ? Nqn(e, t, {
  enumerable: true,
  configurable: true,
  writable: true,
  value: n
}) : e[t] = n;
var Bqn = (e, t) => {
  for (var n in t ||= {}) Lqn.call(t, n) && zqn(e, n, t[n]);
  if (Iqn) for (var n of Iqn(t)) Rqn.call(t, n) && zqn(e, n, t[n]);
  return e;
};
var Vqn = (e, t) => Pqn(e, Fqn(t));
var Rq = (e, t) => {
  let n = false,
    r = false;
  for (let i = 0; i < t; i += 1) e[i] === `\\` && i + 1 < e.length && e[i + 1] === "`" ? i += 1 : e.substring(i, i + 3) === "```" ? (r = !r, i += 2) : !r && e[i] === "`" && (n = !n);
  return n || r;
};
var Hqn = (e, t) => {
  let n = e.substring(t, t + 3) === "```",
    r = t > 0 && e.substring(t - 1, t + 2) === "```",
    i = t > 1 && e.substring(t - 2, t + 1) === "```";
  return n || r || i;
};
var Uqn = e => {
  let t = 0;
  for (let n = 0; n < e.length; n += 1) e[n] === `\\` && n + 1 < e.length && e[n + 1] === "`" ? n += 1 : e[n] === "`" && !Hqn(e, n) && (t += 1);
  return t;
};
var zq = (e, t) => {
  let n = false,
    r = false,
    i = -1;
  for (let a = 0; a < e.length; a += 1) if (e[a] === `\\` && a + 1 < e.length && e[a + 1] === "`") a += 1;else if (e.substring(a, a + 3) === "```") r = !r, a += 2;else if (!r && e[a] === "`") {
    if (n) {
      if (i < t && t < a) return true;
      n = false, i = -1;
    } else n = true, i = a;
  }
  return false;
};
var Wqn = /^(\s*(?:[-*+]|\d+[.)]) +)>(=?\s*[$]?\d)/gm;
var Gqn = e => !e || typeof e != `string` || !e.includes(`>`) ? e : e.replace(Wqn, (t, n, r, i) => Rq(e, i) ? t : `${n}\\>${r}`);
var Kqn = /(\*\*)([^*]*\*?)$/;
var qqn = /(__)([^_]*?)$/;
var Jqn = /(\*\*\*)([^*]*?)$/;
var Yqn = /(\*)([^*]*?)$/;
var Xqn = /(_)([^_]*?)$/;
var Zqn = /(`)([^`]*?)$/;
var Qqn = /(~~)([^~]*?)$/;
var Bq = /^[\s_~*`]*$/;
var $qn = /^[\s]*[-*+][\s]+$/;
var eJn = /[\p{L}\p{N}_]/u;
var tJn = /^```[^`\n]*```?$/;
var nJn = /^\*{4,}$/;
var rJn = /(__)([^_]+)_$/;
var iJn = /(~~)([^~]+)~$/;
var aJn = /~~/g;
var Vq = e => {
  if (!e) return false;
  let t = e.charCodeAt(0);
  return t >= 48 && t <= 57 || t >= 65 && t <= 90 || t >= 97 && t <= 122 || t === 95 || eJn.test(e);
};
var oJn = (e, t) => {
  let n = 1;
  for (let r = t - 1; r >= 0; --r) if (e[r] === `]`) n += 1;else if (e[r] === `[` && (--n, n === 0)) return r;
  return -1;
};
var sJn = (e, t) => {
  let n = 1;
  for (let r = t + 1; r < e.length; r += 1) if (e[r] === `[`) n += 1;else if (e[r] === `]` && (--n, n === 0)) return r;
  return -1;
};
var Hq = (e, t) => {
  let n = false,
    r = false;
  for (let i = 0; i < e.length && i < t; i += 1) e[i] === `\\` && e[i + 1] === `$` ? i += 1 : e[i] === `$` && (e[i + 1] === `$` ? (r = !r, i += 1, n = false) : r || (n = !n));
  return n || r;
};
var cJn = (e, t) => {
  for (let n = t; n < e.length; n += 1) {
    if (e[n] === `)`) return true;
    if (e[n] === `
`) return false;
  }
  return false;
};
var lJn = (e, t) => {
  for (let n = t - 1; n >= 0; --n) {
    if (e[n] === `)`) return false;
    if (e[n] === `(`) return n > 0 && e[n - 1] === `]` && cJn(e, t);
    if (e[n] === `
`) return false;
  }
  return false;
};
var uJn = (e, t) => {
  for (let n = t - 1; n >= 0; --n) {
    if (e[n] === `>`) return false;
    if (e[n] === `<`) {
      let t = n + 1 < e.length ? e[n + 1] : ``;
      return t >= `a` && t <= `z` || t >= `A` && t <= `Z` || t === `/`;
    }
    if (e[n] === `
`) return false;
  }
  return false;
};
var dJn = (e, t, n) => {
  let r = 0;
  for (let n = t - 1; n >= 0; --n) if (e[n] === `
`) {
    r = n + 1;
    break;
  }
  let i = e.length;
  for (let n = t; n < e.length; n += 1) if (e[n] === `
`) {
    i = n;
    break;
  }
  let a = e.substring(r, i),
    o = 0,
    s = false;
  for (let e of a) if (e === n) o += 1;else if (e !== ` ` && e !== `	`) {
    s = true;
    break;
  }
  return o >= 3 && !s;
};
var fJn = (e, t, n, r) => n === `\\` || e.includes(`$`) && Hq(e, t) ? true : n !== `*` && r === `*` ? (t < e.length - 2 ? e[t + 2] : ``) !== `*` : !!(n === `*` || n && r && Vq(n) && Vq(r) || (!n || n === ` ` || n === `	` || n === `
`) && (!r || r === ` ` || r === `	` || r === `
`));
var pJn = e => {
  let t = 0,
    n = false,
    r = e.length;
  for (let i = 0; i < r; i += 1) {
    if (e[i] === "`" && i + 2 < r && e[i + 1] === "`" && e[i + 2] === "`") {
      n = !n, i += 2;
      continue;
    }
    if (n || e[i] !== `*`) continue;
    let a = i > 0 ? e[i - 1] : ``,
      o = i < r - 1 ? e[i + 1] : ``;
    fJn(e, i, a, o) || (t += 1);
  }
  return t;
};
var mJn = (e, t, n, r) => !!(n === `\\` || e.includes(`$`) && Hq(e, t) || lJn(e, t) || uJn(e, t) || n === `_` || r === `_` || n && r && Vq(n) && Vq(r));
var hJn = e => {
  let t = 0,
    n = false,
    r = e.length;
  for (let i = 0; i < r; i += 1) {
    if (e[i] === "`" && i + 2 < r && e[i + 1] === "`" && e[i + 2] === "`") {
      n = !n, i += 2;
      continue;
    }
    if (n || e[i] !== `_`) continue;
    let a = i > 0 ? e[i - 1] : ``,
      o = i < r - 1 ? e[i + 1] : ``;
    mJn(e, i, a, o) || (t += 1);
  }
  return t;
};
var gJn = e => {
  let t = 0,
    n = 0,
    r = false;
  for (let i = 0; i < e.length; i += 1) e[i] === "`" && i + 2 < e.length && e[i + 1] === "`" && e[i + 2] === "`" ? (n >= 3 && (t += Math.floor(n / 3)), n = 0, r = !r, i += 2) : r || (e[i] === `*` ? n += 1 : (n >= 3 && (t += Math.floor(n / 3)), n = 0));
  return n >= 3 && (t += Math.floor(n / 3)), t;
};
var _Jn = e => {
  let t = 0,
    n = false;
  for (let r = 0; r < e.length; r += 1) e[r] === "`" && r + 2 < e.length && e[r + 1] === "`" && e[r + 2] === "`" ? (n = !n, r += 2) : n || e[r] === `*` && r + 1 < e.length && e[r + 1] === `*` && (t += 1, r += 1);
  return t;
};
var vJn = e => {
  let t = 0,
    n = false;
  for (let r = 0; r < e.length; r += 1) e[r] === "`" && r + 2 < e.length && e[r + 1] === "`" && e[r + 2] === "`" ? (n = !n, r += 2) : n || e[r] === `_` && r + 1 < e.length && e[r + 1] === `_` && (t += 1, r += 1);
  return t;
};
var yJn = (e, t, n) => {
  if (!t || Bq.test(t)) return true;
  let r = e.substring(0, n).lastIndexOf(`
`),
    i = r === -1 ? 0 : r + 1,
    a = e.substring(i, n);
  return $qn.test(a) && t.includes(`
`) ? true : dJn(e, n, `*`);
};
var bJn = e => {
  let t = e.match(Kqn);
  if (!t) return e;
  let n = t[2],
    r = e.lastIndexOf(t[1]);
  return Rq(e, r) || zq(e, r) || yJn(e, n, r) ? e : _Jn(e) % 2 == 1 ? n.endsWith(`*`) ? `${e}*` : `${e}**` : e;
};
var xJn = (e, t, n) => {
  if (!t || Bq.test(t)) return true;
  let r = e.substring(0, n).lastIndexOf(`
`),
    i = r === -1 ? 0 : r + 1,
    a = e.substring(i, n);
  return $qn.test(a) && t.includes(`
`) ? true : dJn(e, n, `_`);
};
var SJn = e => {
  let t = e.match(qqn);
  if (!t) {
    let t = e.match(rJn);
    if (t) {
      let n = e.lastIndexOf(t[1]);
      if (!(Rq(e, n) || zq(e, n)) && vJn(e) % 2 == 1) return `${e}_`;
    }
    return e;
  }
  let n = t[2],
    r = e.lastIndexOf(t[1]);
  return Rq(e, r) || zq(e, r) || xJn(e, n, r) ? e : vJn(e) % 2 == 1 ? `${e}__` : e;
};
var CJn = e => {
  let t = false;
  for (let n = 0; n < e.length; n += 1) if (e[n] === "`" && n + 2 < e.length && e[n + 1] === "`" && e[n + 2] === "`") t = !t, n += 2;else if (!t && e[n] === `*` && e[n - 1] !== `*` && e[n + 1] !== `*` && e[n - 1] !== `\\` && !Hq(e, n)) {
    let t = n > 0 ? e[n - 1] : ``,
      r = n < e.length - 1 ? e[n + 1] : ``;
    if ((!t || t === ` ` || t === `	` || t === `
`) && (!r || r === ` ` || r === `	` || r === `
`) || t && r && Vq(t) && Vq(r)) continue;
    return n;
  }
  return -1;
};
var wJn = e => {
  if (!e.match(Yqn)) return e;
  let t = CJn(e);
  if (t === -1 || Rq(e, t) || zq(e, t)) return e;
  let n = e.substring(t + 1);
  return !n || Bq.test(n) ? e : pJn(e) % 2 == 1 ? `${e}*` : e;
};
var TJn = e => {
  let t = false;
  for (let n = 0; n < e.length; n += 1) if (e[n] === "`" && n + 2 < e.length && e[n + 1] === "`" && e[n + 2] === "`") t = !t, n += 2;else if (!t && e[n] === `_` && e[n - 1] !== `_` && e[n + 1] !== `_` && e[n - 1] !== `\\` && !Hq(e, n) && !lJn(e, n)) {
    let t = n > 0 ? e[n - 1] : ``,
      r = n < e.length - 1 ? e[n + 1] : ``;
    if (t && r && Vq(t) && Vq(r)) continue;
    return n;
  }
  return -1;
};
var EJn = e => {
  let t = e.length;
  for (; t > 0 && e[t - 1] === `
`;) --t;
  return t < e.length ? `${e.slice(0, t)}_${e.slice(t)}` : `${e}_`;
};
var DJn = e => {
  if (!e.endsWith(`**`)) return null;
  let t = e.slice(0, -2);
  if (_Jn(t) % 2 != 1) return null;
  let n = t.indexOf(`**`),
    r = TJn(t);
  return n !== -1 && r !== -1 && n < r ? `${t}_**` : null;
};
var OJn = e => {
  if (!e.match(Xqn)) return e;
  let t = TJn(e);
  if (t === -1) return e;
  let n = e.substring(t + 1);
  if (!n || Bq.test(n) || Rq(e, t) || zq(e, t)) return e;
  if (hJn(e) % 2 == 1) {
    let t = DJn(e);
    return t === null ? EJn(e) : t;
  }
  return e;
};
var kJn = e => {
  let t = _Jn(e),
    n = pJn(e);
  return t % 2 == 0 && n % 2 == 0;
};
var AJn = (e, t, n) => !t || Bq.test(t) || Rq(e, n) || zq(e, n) ? true : dJn(e, n, `*`);
var jJn = e => {
  if (nJn.test(e)) return e;
  let t = e.match(Jqn);
  return t ? AJn(e, t[2], e.lastIndexOf(t[1])) ? e : gJn(e) % 2 == 1 ? kJn(e) ? e : `${e}***` : e : e;
};
var MJn = /<[a-zA-Z/][^>]*$/;
var NJn = e => {
  let t = e.match(MJn);
  return !t || t.index === void 0 || Rq(e, t.index) ? e : e.substring(0, t.index).trimEnd();
};
var PJn = e => !e.match(tJn) || e.includes(`
`) ? null : e.endsWith("``") && !e.endsWith("```") ? `${e}\`` : e;
var FJn = e => (e.match(/```/g) || []).length % 2 == 1;
var IJn = e => {
  let t = PJn(e);
  if (t !== null) return t;
  let n = e.match(Zqn);
  if (n && !FJn(e)) {
    let t = n[2];
    if (!t || Bq.test(t)) return e;
    if (Uqn(e) % 2 == 1) return `${e}\``;
  }
  return e;
};
var LJn = (e, t) => t >= 2 && e.substring(t - 2, t + 1) === "```" || t >= 1 && e.substring(t - 1, t + 2) === "```" || t <= e.length - 3 && e.substring(t, t + 3) === "```";
var RJn = e => {
  let t = 0,
    n = false;
  for (let r = 0; r < e.length - 1; r += 1) e[r] === "`" && !LJn(e, r) && (n = !n), !n && e[r] === `$` && e[r + 1] === `$` && (t += 1, r += 1);
  return t;
};
var zJn = e => {
  let t = 0,
    n = false;
  for (let r = 0; r < e.length; r += 1) e[r] === `\\` ? r += 1 : e[r] === "`" && !LJn(e, r) ? n = !n : !n && e[r] === `$` && (r + 1 < e.length && e[r + 1] === `$` ? r += 1 : t += 1);
  return t;
};
var BJn = e => {
  if (e.endsWith(`$`) && !e.endsWith(`$$`)) return `${e}$`;
  let t = e.indexOf(`$$`);
  return t !== -1 && e.indexOf(`
`, t) !== -1 && !e.endsWith(`
`) ? `${e}
$$` : `${e}$$`;
};
var VJn = e => RJn(e) % 2 == 0 ? e : BJn(e);
var HJn = e => zJn(e) % 2 == 1 ? `${e}$` : e;
var UJn = (e, t, n) => {
  if (e.substring(t + 2).includes(`)`)) return null;
  let r = oJn(e, t);
  if (r === -1 || Rq(e, r)) return null;
  let i = r > 0 && e[r - 1] === `!`,
    a = i ? r - 1 : r,
    o = e.substring(0, a);
  if (i) return o;
  let s = e.substring(r + 1, t);
  return n === `text-only` ? `${o}${s}` : `${o}[${s}](streamdown:incomplete-link)`;
};
var WJn = (e, t) => {
  for (let n = 0; n < t; n++) if (e[n] === `[` && !Rq(e, n)) {
    if (n > 0 && e[n - 1] === `!`) continue;
    let t = sJn(e, n);
    if (t === -1) return n;
    if (t + 1 < e.length && e[t + 1] === `(`) {
      let r = e.indexOf(`)`, t + 2);
      r !== -1 && (n = r);
    }
  }
  return t;
};
var GJn = (e, t, n) => {
  let r = t > 0 && e[t - 1] === `!`,
    i = r ? t - 1 : t;
  if (!e.substring(t + 1).includes(`]`) || sJn(e, t) === -1) {
    let a = e.substring(0, i);
    if (r) return a;
    if (n === `text-only`) {
      let n = WJn(e, t);
      return e.substring(0, n) + e.substring(n + 1);
    }
    return `${e}](streamdown:incomplete-link)`;
  }
  return null;
};
var KJn = (e, t = `protocol`) => {
  let n = e.lastIndexOf(`](`);
  if (n !== -1 && !Rq(e, n)) {
    let r = UJn(e, n, t);
    if (r !== null) return r;
  }
  for (let n = e.length - 1; n >= 0; --n) if (e[n] === `[` && !Rq(e, n)) {
    let r = GJn(e, n, t);
    if (r !== null) return r;
  }
  return e;
};
var qJn = /^-{1,2}$/;
var JJn = /^[\s]*-{1,2}[\s]+$/;
var YJn = /^={1,2}$/;
var XJn = /^[\s]*={1,2}[\s]+$/;
var ZJn = e => {
  if (!e || typeof e != `string`) return e;
  let t = e.lastIndexOf(`
`);
  if (t === -1) return e;
  let n = e.substring(t + 1),
    r = e.substring(0, t),
    i = n.trim();
  if (qJn.test(i) && !n.match(JJn)) {
    let t = r.split(`
`).at(-1);
    if (t && t.trim().length > 0) return `${e}\u200B`;
  }
  if (YJn.test(i) && !n.match(XJn)) {
    let t = r.split(`
`).at(-1);
    if (t && t.trim().length > 0) return `${e}\u200B`;
  }
  return e;
};
var QJn = RegExp(`(?<=[\\p{L}\\p{N}_])~(?!~)(?=[\\p{L}\\p{N}_])`, `gu`);
var $Jn = e => !e || typeof e != `string` || !e.includes(`~`) ? e : e.replace(QJn, (t, n) => Rq(e, n) ? t : `\\~`);
var eYn = e => {
  let t = e.match(Qqn);
  if (t) {
    let n = t[2];
    if (!n || Bq.test(n)) return e;
    let r = e.lastIndexOf(t[1]);
    if (Rq(e, r) || zq(e, r)) return e;
    if (e.match(aJn)?.length % 2 == 1) return `${e}~~`;
  } else {
    let t = e.match(iJn);
    if (t) {
      let n = e.lastIndexOf(t[0].slice(0, 2));
      if (Rq(e, n) || zq(e, n)) return e;
      if (e.match(aJn)?.length % 2 == 1) return `${e}~`;
    }
  }
  return e;
};
var tYn = e => e !== false;
var nYn = e => e === true;
var Uq = {
  SINGLE_TILDE: 0,
  COMPARISON_OPERATORS: 5,
  HTML_TAGS: 10,
  SETEXT_HEADINGS: 15,
  LINKS: 20,
  BOLD_ITALIC: 30,
  BOLD: 35,
  ITALIC_DOUBLE_UNDERSCORE: 40,
  ITALIC_SINGLE_ASTERISK: 41,
  ITALIC_SINGLE_UNDERSCORE: 42,
  INLINE_CODE: 50,
  STRIKETHROUGH: 60,
  KATEX: 70,
  INLINE_KATEX: 75,
  DEFAULT: 100
};
var rYn = [{
  handler: {
    name: `singleTilde`,
    handle: $Jn,
    priority: Uq.SINGLE_TILDE
  },
  optionKey: `singleTilde`
}, {
  handler: {
    name: `comparisonOperators`,
    handle: Gqn,
    priority: Uq.COMPARISON_OPERATORS
  },
  optionKey: `comparisonOperators`
}, {
  handler: {
    name: `htmlTags`,
    handle: NJn,
    priority: Uq.HTML_TAGS
  },
  optionKey: `htmlTags`
}, {
  handler: {
    name: `setextHeadings`,
    handle: ZJn,
    priority: Uq.SETEXT_HEADINGS
  },
  optionKey: `setextHeadings`
}, {
  handler: {
    name: `links`,
    handle: KJn,
    priority: Uq.LINKS
  },
  optionKey: `links`,
  earlyReturn: e => e.endsWith(`](streamdown:incomplete-link)`)
}, {
  handler: {
    name: `boldItalic`,
    handle: jJn,
    priority: Uq.BOLD_ITALIC
  },
  optionKey: `boldItalic`
}, {
  handler: {
    name: `bold`,
    handle: bJn,
    priority: Uq.BOLD
  },
  optionKey: `bold`
}, {
  handler: {
    name: `italicDoubleUnderscore`,
    handle: SJn,
    priority: Uq.ITALIC_DOUBLE_UNDERSCORE
  },
  optionKey: `italic`
}, {
  handler: {
    name: `italicSingleAsterisk`,
    handle: wJn,
    priority: Uq.ITALIC_SINGLE_ASTERISK
  },
  optionKey: `italic`
}, {
  handler: {
    name: `italicSingleUnderscore`,
    handle: OJn,
    priority: Uq.ITALIC_SINGLE_UNDERSCORE
  },
  optionKey: `italic`
}, {
  handler: {
    name: `inlineCode`,
    handle: IJn,
    priority: Uq.INLINE_CODE
  },
  optionKey: `inlineCode`
}, {
  handler: {
    name: `strikethrough`,
    handle: eYn,
    priority: Uq.STRIKETHROUGH
  },
  optionKey: `strikethrough`
}, {
  handler: {
    name: `katex`,
    handle: VJn,
    priority: Uq.KATEX
  },
  optionKey: `katex`
}, {
  handler: {
    name: `inlineKatex`,
    handle: HJn,
    priority: Uq.INLINE_KATEX
  },
  optionKey: `inlineKatex`
}];
var iYn = e => {
  let t = e?.linkMode ?? `protocol`;
  return rYn.filter(({
    handler: t,
    optionKey: n
  }) => t.name === `links` ? tYn(e?.links) || tYn(e?.images) : t.name === `inlineKatex` ? nYn(e?.inlineKatex) : tYn(e?.[n])).map(({
    handler: e,
    earlyReturn: n
  }) => e.name === `links` ? {
    handler: Vqn(Bqn({}, e), {
      handle: e => KJn(e, t)
    }),
    earlyReturn: t === `protocol` ? n : void 0
  } : {
    handler: e,
    earlyReturn: n
  });
};
var aYn = (e, t) => {
  if (!e || typeof e != `string`) return e;
  let n = e.endsWith(` `) && !e.endsWith(`  `) ? e.slice(0, -1) : e,
    r = iYn(t),
    i = (t?.handlers ?? []).map(e => ({
      handler: Vqn(Bqn({}, e), {
        priority: e.priority ?? Uq.DEFAULT
      }),
      earlyReturn: void 0
    })),
    a = [...r, ...i].sort((e, t) => (e.handler.priority ?? 0) - (t.handler.priority ?? 0));
  for (let {
    handler: e,
    earlyReturn: t
  } of a) if (n = e.handle(n), t != null && t(n)) return n;
  return n;
};
var oYn = /^[$_\p{ID_Start}][$_\u{200C}\u{200D}\p{ID_Continue}]*$/u;
var sYn = /^[$_\p{ID_Start}][-$_\u{200C}\u{200D}\p{ID_Continue}]*$/u;
var cYn = {};
function lYn(e, t) {
  return ((t || cYn).jsx ? sYn : oYn).test(e);
}

var uYn = /[ \t\n\f\r]/g;
function dYn(e) {
  return typeof e == `object` ? e.type === `text` && fYn(e.value) : fYn(e);
}

function fYn(e) {
  return e.replace(uYn, ``) === ``;
}

var pYn = createCommonJS((e, t) => {
  var n = /\/\*[^*]*\*+([^/*][^*]*\*+)*\//g,
    r = /\n/g,
    i = /^\s*/,
    a = /^(\*?[-#/*\\\w]+(\[[0-9a-z_-]+\])?)\s*/,
    o = /^:\s*/,
    s = /^((?:'(?:\\'|.)*?'|"(?:\\"|.)*?"|\([^)]*?\)|[^};])+)/,
    c = /^[;\s]*/,
    l = /^\s+|\s+$/g;
  function u(e) {
    return e ? e.replace(l, ``) : ``;
  }
  t.exports = function (e, t) {
    if (typeof e != `string`) throw TypeError(`First argument must be a string`);
    if (!e) return [];
    t ||= {};
    var l = 1,
      d = 1;
    function f(e) {
      var t = e.match(r);
      t && (l += t.length);
      var n = e.lastIndexOf(`
`);
      d = ~n ? e.length - n : d + e.length;
    }
    function p() {
      var e = {
        line: l,
        column: d
      };
      return function (t) {
        return t.position = new m(e), _(), t;
      };
    }
    function m(e) {
      this.start = e, this.end = {
        line: l,
        column: d
      }, this.source = t.source;
    }
    m.prototype.content = e;
    function h(n) {
      var r = Error(t.source + `:` + l + `:` + d + `: ` + n);
      if (r.reason = n, r.filename = t.source, r.line = l, r.column = d, r.source = e, !t.silent) throw r;
    }
    function g(t) {
      var n = t.exec(e);
      if (n) {
        var r = n[0];
        return f(r), e = e.slice(r.length), n;
      }
    }
    function _() {
      g(i);
    }
    function v(e) {
      var t;
      for (e ||= []; t = y();) t !== false && e.push(t);
      return e;
    }
    function y() {
      var t = p();
      if (e.charAt(0) == `/` && e.charAt(1) == `*`) {
        for (var n = 2; e.charAt(n) != `` && (e.charAt(n) != `*` || e.charAt(n + 1) != `/`);) ++n;
        if (n += 2, e.charAt(n - 1) === ``) return h(`End of comment missing`);
        var r = e.slice(2, n - 2);
        return d += 2, f(r), e = e.slice(n), d += 2, t({
          type: `comment`,
          comment: r
        });
      }
    }
    function b() {
      var e = p(),
        t = g(a);
      if (t) {
        if (y(), !g(o)) return h(`property missing ':'`);
        var r = g(s),
          i = e({
            type: `declaration`,
            property: u(t[0].replace(n, ``)),
            value: r ? u(r[0].replace(n, ``)) : ``
          });
        return g(c), i;
      }
    }
    function x() {
      var e = [];
      v(e);
      for (var t; t = b();) t !== false && (e.push(t), v(e));
      return e;
    }
    return _(), x();
  };
});
var mYn = createCommonJS((e, t, n) => {
  var r = n && n.__importDefault || function (e) {
    return e && e.__esModule ? e : {
      default: e
    };
  };
  Object.defineProperty(e, "__esModule", {
    value: true
  }), e.default = a;
  var i = r(pYn());
  function a(e, t) {
    let n = null;
    if (!e || typeof e != `string`) return n;
    let r = (0, i.default)(e),
      a = typeof t == `function`;
    return r.forEach(e => {
      if (e.type !== `declaration`) return;
      let {
        property: r,
        value: i
      } = e;
      a ? t(r, i, e) : i && (n ||= {}, n[r] = i);
    }), n;
  }
});
var hYn = createCommonJS(e => {
  Object.defineProperty(e, "__esModule", {
    value: true
  }), e.camelCase = void 0;
  var t = /^--[a-zA-Z0-9_-]+$/,
    n = /-([a-z])/g,
    r = /^[^-]+$/,
    i = /^-(webkit|moz|ms|o|khtml)-/,
    a = /^-(ms)-/,
    o = function (e) {
      return !e || r.test(e) || t.test(e);
    },
    s = function (e, t) {
      return t.toUpperCase();
    },
    c = function (e, t) {
      return `${t}-`;
    };
  e.camelCase = function (e, t) {
    return t === void 0 && (t = {}), o(e) ? e : (e = e.toLowerCase(), e = t.reactCompat ? e.replace(a, c) : e.replace(i, c), e.replace(n, s));
  };
});
var gYn = createCommonJS((e, t, n) => {
  var r = (n && n.__importDefault || function (e) {
      return e && e.__esModule ? e : {
        default: e
      };
    })(mYn()),
    i = hYn();
  function a(e, t) {
    var n = {};
    return !e || typeof e != `string` || (0, r.default)(e, function (e, r) {
      e && r && (n[(0, i.camelCase)(e, t)] = r);
    }), n;
  }
  a.default = a, t.exports = a;
});
function Wq(e) {
  return !e || typeof e != `object` ? `` : `position` in e || `type` in e ? vYn(e.position) : `start` in e || `end` in e ? vYn(e) : `line` in e || `column` in e ? _Yn(e) : ``;
}

function _Yn(e) {
  return yYn(e && e.line) + `:` + yYn(e && e.column);
}

function vYn(e) {
  return _Yn(e && e.start) + `-` + _Yn(e && e.end);
}

function yYn(e) {
  return e && typeof e == `number` ? e : 1;
}

var Gq = class extends Error {
  constructor(e, t, n) {
    super(), typeof t == `string` && (n = t, t = void 0);
    let r = ``,
      i = {},
      a = false;
    if (t && (i = `line` in t && `column` in t || `start` in t && `end` in t ? {
      place: t
    } : `type` in t ? {
      ancestors: [t],
      place: t.position
    } : {
      ...t
    }), typeof e == `string` ? r = e : !i.cause && e && (a = true, r = e.message, i.cause = e), !i.ruleId && !i.source && typeof n == `string`) {
      let e = n.indexOf(`:`);
      e === -1 ? i.ruleId = n : (i.source = n.slice(0, e), i.ruleId = n.slice(e + 1));
    }
    if (!i.place && i.ancestors && i.ancestors) {
      let e = i.ancestors[i.ancestors.length - 1];
      e && (i.place = e.position);
    }
    let o = i.place && `start` in i.place ? i.place.start : i.place;
    this.ancestors = i.ancestors || void 0, this.cause = i.cause || void 0, this.column = o ? o.column : void 0, this.fatal = void 0, this.file = ``, this.message = r, this.line = o ? o.line : void 0, this.name = Wq(i.place) || `1:1`, this.place = i.place || void 0, this.reason = this.message, this.ruleId = i.ruleId || void 0, this.source = i.source || void 0, this.stack = a && i.cause && typeof i.cause.stack == `string` ? i.cause.stack : ``, this.actual = void 0, this.expected = void 0, this.note = void 0, this.url = void 0;
  }
};
Gq.prototype.file = ``, Gq.prototype.name = ``, Gq.prototype.reason = ``, Gq.prototype.message = ``, Gq.prototype.stack = ``, Gq.prototype.column = void 0, Gq.prototype.line = void 0, Gq.prototype.ancestors = void 0, Gq.prototype.cause = void 0, Gq.prototype.fatal = void 0, Gq.prototype.place = void 0, Gq.prototype.ruleId = void 0, Gq.prototype.source = void 0;
var bYn = toESModule(gYn(), 1);
var xYn = {}.hasOwnProperty;
var SYn = new Map();
var CYn = /[A-Z]/g;
var wYn = new Set([`table`, `tbody`, `thead`, `tfoot`, `tr`]);
var TYn = new Set([`td`, `th`]);
var EYn = `https://github.com/syntax-tree/hast-util-to-jsx-runtime`;
function DYn(e, t) {
  if (!t || t.Fragment === void 0) throw TypeError("Expected `Fragment` in options");
  let n = t.filePath || void 0,
    r;
  if (t.development) {
    if (typeof t.jsxDEV != `function`) throw TypeError("Expected `jsxDEV` in options when `development: true`");
    r = RYn(n, t.jsxDEV);
  } else {
    if (typeof t.jsx != `function`) throw TypeError("Expected `jsx` in production options");
    if (typeof t.jsxs != `function`) throw TypeError("Expected `jsxs` in production options");
    r = LYn(n, t.jsx, t.jsxs);
  }
  let i = {
      Fragment: t.Fragment,
      ancestors: [],
      components: t.components || {},
      create: r,
      elementAttributeNameCase: t.elementAttributeNameCase || `react`,
      evaluater: t.createEvaluater ? t.createEvaluater() : void 0,
      filePath: n,
      ignoreInvalidStyle: t.ignoreInvalidStyle || false,
      passKeys: t.passKeys !== false,
      passNode: t.passNode || false,
      schema: t.space === `svg` ? lK : cK,
      stylePropertyNameCase: t.stylePropertyNameCase || `dom`,
      tableCellAlignToStyle: t.tableCellAlignToStyle !== false
    },
    a = OYn(i, e, void 0);
  return a && typeof a != `string` ? a : i.create(e, i.Fragment, {
    children: a || void 0
  }, void 0);
}

function OYn(e, t, n) {
  if (t.type === `element`) return kYn(e, t, n);
  if (t.type === `mdxFlowExpression` || t.type === `mdxTextExpression`) return AYn(e, t);
  if (t.type === `mdxJsxFlowElement` || t.type === `mdxJsxTextElement`) return MYn(e, t, n);
  if (t.type === `mdxjsEsm`) return jYn(e, t);
  if (t.type === `root`) return NYn(e, t, n);
  if (t.type === `text`) return PYn(e, t);
}

function kYn(e, t, n) {
  let r = e.schema,
    i = r;
  t.tagName.toLowerCase() === `svg` && r.space === `html` && (i = lK, e.schema = i), e.ancestors.push(t);
  let a = WYn(e, t.tagName, false),
    o = zYn(e, t),
    s = VYn(e, t);
  return wYn.has(t.tagName) && (s = s.filter(function (e) {
    return typeof e != `string` || !dYn(e);
  })), FYn(e, o, a, t), IYn(o, s), e.ancestors.pop(), e.schema = r, e.create(t, a, o, n);
}

function AYn(e, t) {
  if (t.data && t.data.estree && e.evaluater) {
    let n = t.data.estree.body[0];
    return n.type, e.evaluater.evaluateExpression(n.expression);
  }
  Kq(e, t.position);
}

function jYn(e, t) {
  if (t.data && t.data.estree && e.evaluater) return e.evaluater.evaluateProgram(t.data.estree);
  Kq(e, t.position);
}

function MYn(e, t, n) {
  let r = e.schema,
    i = r;
  t.name === `svg` && r.space === `html` && (i = lK, e.schema = i), e.ancestors.push(t);
  let a = t.name === null ? e.Fragment : WYn(e, t.name, true),
    o = BYn(e, t),
    s = VYn(e, t);
  return FYn(e, o, a, t), IYn(o, s), e.ancestors.pop(), e.schema = r, e.create(t, a, o, n);
}

function NYn(e, t, n) {
  let r = {};
  return IYn(r, VYn(e, t)), e.create(t, e.Fragment, r, n);
}

function PYn(e, t) {
  return t.value;
}

function FYn(e, t, n, r) {
  typeof n != `string` && n !== e.Fragment && e.passNode && (t.node = r);
}

function IYn(e, t) {
  if (t.length > 0) {
    let n = t.length > 1 ? t : t[0];
    n && (e.children = n);
  }
}

function LYn(e, t, n) {
  return r;
  function r(e, r, i, a) {
    let o = Array.isArray(i.children) ? n : t;
    return a ? o(r, i, a) : o(r, i);
  }
}

function RYn(e, t) {
  return n;
  function n(n, r, i, a) {
    let o = Array.isArray(i.children),
      s = rq(n);
    return t(r, i, a, o, {
      columnNumber: s ? s.column - 1 : void 0,
      fileName: e,
      lineNumber: s ? s.line : void 0
    }, void 0);
  }
}

function zYn(e, t) {
  let n = {},
    r,
    i;
  for (i in t.properties) if (i !== `children` && xYn.call(t.properties, i)) {
    let a = HYn(e, i, t.properties[i]);
    if (a) {
      let [i, o] = a;
      e.tableCellAlignToStyle && i === `align` && typeof o == `string` && TYn.has(t.tagName) ? r = o : n[i] = o;
    }
  }
  if (r) {
    let t = n.style ||= {};
    t[e.stylePropertyNameCase === `css` ? `text-align` : `textAlign`] = r;
  }
  return n;
}

function BYn(e, t) {
  let n = {};
  for (let r of t.attributes) if (r.type === `mdxJsxExpressionAttribute`) {
    if (r.data && r.data.estree && e.evaluater) {
      let t = r.data.estree.body[0];
      t.type;
      let i = t.expression;
      i.type;
      let a = i.properties[0];
      a.type, Object.assign(n, e.evaluater.evaluateExpression(a.argument));
    } else Kq(e, t.position);
  } else {
    let i = r.name,
      a;
    if (r.value && typeof r.value == `object`) {
      if (r.value.data && r.value.data.estree && e.evaluater) {
        let t = r.value.data.estree.body[0];
        t.type, a = e.evaluater.evaluateExpression(t.expression);
      } else Kq(e, t.position);
    } else a = r.value === null || r.value;
    n[i] = a;
  }
  return n;
}

function VYn(e, t) {
  let n = [],
    r = -1,
    i = e.passKeys ? new Map() : SYn;
  for (; ++r < t.children.length;) {
    let a = t.children[r],
      o;
    if (e.passKeys) {
      let e = a.type === `element` ? a.tagName : a.type === `mdxJsxFlowElement` || a.type === `mdxJsxTextElement` ? a.name : void 0;
      if (e) {
        let t = i.get(e) || 0;
        o = e + `-` + t, i.set(e, t + 1);
      }
    }
    let s = OYn(e, a, o);
    s !== void 0 && n.push(s);
  }
  return n;
}

function HYn(e, t, n) {
  let r = sK(e.schema, t);
  if (!(n == null || typeof n == `number` && Number.isNaN(n))) {
    if (Array.isArray(n) && (n = r.commaSeparated ? $Ln(n) : rRn(n)), r.property === `style`) {
      let t = typeof n == `object` ? n : UYn(e, String(n));
      return e.stylePropertyNameCase === `css` && (t = GYn(t)), [`style`, t];
    }
    return [e.elementAttributeNameCase === `react` && r.space ? KLn[r.property] || r.property : r.attribute, n];
  }
}

function UYn(e, t) {
  try {
    return (0, bYn.default)(t, {
      reactCompat: true
    });
  } catch (t) {
    if (e.ignoreInvalidStyle) return {};
    let n = t,
      r = new Gq("Cannot parse `style` attribute", {
        ancestors: e.ancestors,
        cause: n,
        ruleId: `style`,
        source: `hast-util-to-jsx-runtime`
      });
    throw r.file = e.filePath || void 0, r.url = EYn + `#cannot-parse-style-attribute`, r;
  }
}

function WYn(e, t, n) {
  let r;
  if (!n) r = {
    type: `Literal`,
    value: t
  };else if (t.includes(`.`)) {
    let e = t.split(`.`),
      n = -1,
      i;
    for (; ++n < e.length;) {
      let t = lYn(e[n]) ? {
        type: `Identifier`,
        name: e[n]
      } : {
        type: `Literal`,
        value: e[n]
      };
      i = i ? {
        type: `MemberExpression`,
        object: i,
        property: t,
        computed: !!(n && t.type === `Literal`),
        optional: false
      } : t;
    }
    r = i;
  } else r = lYn(t) && !/^[a-z]/.test(t) ? {
    type: `Identifier`,
    name: t
  } : {
    type: `Literal`,
    value: t
  };
  if (r.type === `Literal`) {
    let t = r.value;
    return xYn.call(e.components, t) ? e.components[t] : t;
  }
  if (e.evaluater) return e.evaluater.evaluateExpression(r);
  Kq(e);
}

function Kq(e, t) {
  let n = new Gq("Cannot handle MDX estrees without `createEvaluater`", {
    ancestors: e.ancestors,
    place: t,
    ruleId: `mdx-estree`,
    source: `hast-util-to-jsx-runtime`
  });
  throw n.file = e.filePath || void 0, n.url = EYn + `#cannot-handle-mdx-estrees-without-createevaluater`, n;
}

function GYn(e) {
  let t = {},
    n;
  for (n in e) xYn.call(e, n) && (t[KYn(n)] = e[n]);
  return t;
}

function KYn(e) {
  let t = e.replace(CYn, qYn);
  return t.slice(0, 3) === `ms-` && (t = `-` + t), t;
}

function qYn(e) {
  return `-` + e.toLowerCase();
}

var JYn = {
  action: [`form`],
  cite: [`blockquote`, `del`, `ins`, `q`],
  data: [`object`],
  formAction: [`button`, `input`],
  href: [`a`, `area`, `base`, `link`],
  icon: [`menuitem`],
  itemId: null,
  manifest: [`html`],
  ping: [`a`, `area`],
  poster: [`video`],
  src: [`audio`, `embed`, `iframe`, `img`, `input`, `script`, `source`, `track`, `video`]
};
var YYn = {
  tokenize: XYn
};
function XYn(e) {
  let t = e.attempt(this.parser.constructs.contentInitial, r, i),
    n;
  return t;
  function r(n) {
    if (n === null) e.consume(n);else return e.enter(`lineEnding`), e.consume(n), e.exit(`lineEnding`), Aq(e, t, `linePrefix`);
  }
  function i(t) {
    return e.enter(`paragraph`), a(t);
  }
  function a(t) {
    let r = e.enter(`chunkText`, {
      contentType: `text`,
      previous: n
    });
    return n && (n.next = r), n = r, o(t);
  }
  function o(t) {
    if (t === null) e.exit(`chunkText`), e.exit(`paragraph`), e.consume(t);else return pq(t) ? (e.consume(t), e.exit(`chunkText`), a) : (e.consume(t), o);
  }
}

var ZYn = {
  tokenize: $Yn
};
var QYn = {
  tokenize: eXn
};
function $Yn(e) {
  let t = this,
    n = [],
    r = 0,
    i,
    a,
    o;
  return s;
  function s(i) {
    if (r < n.length) {
      let a = n[r];
      return t.containerState = a[1], e.attempt(a[0].continuation, c, l)(i);
    }
    return l(i);
  }
  function c(e) {
    if (r++, t.containerState._closeFlow) {
      t.containerState._closeFlow = void 0, i && v();
      let n = t.events.length,
        a = n,
        o;
      for (; a--;) if (t.events[a][0] === `exit` && t.events[a][1].type === `chunkFlow`) {
        o = t.events[a][1].end;
        break;
      }
      _(r);
      let s = n;
      for (; s < t.events.length;) t.events[s][1].end = {
        ...o
      }, s++;
      return Cq(t.events, a + 1, 0, t.events.slice(n)), t.events.length = s, l(e);
    }
    return s(e);
  }
  function l(a) {
    if (r === n.length) {
      if (!i) return f(a);
      if (i.currentConstruct && i.currentConstruct.concrete) return m(a);
      t.interrupt = !(!i.currentConstruct || i._gfmTableDynamicInterruptHack);
    }
    return t.containerState = {}, e.check(QYn, u, d)(a);
  }
  function u(e) {
    return i && v(), _(r), f(e);
  }
  function d(e) {
    return t.parser.lazy[t.now().line] = r !== n.length, o = t.now().offset, m(e);
  }
  function f(n) {
    return t.containerState = {}, e.attempt(QYn, p, m)(n);
  }
  function p(e) {
    return r++, n.push([t.currentConstruct, t.containerState]), f(e);
  }
  function m(n) {
    if (n === null) i && v(), _(0), e.consume(n);else return i ||= t.parser.flow(t.now()), e.enter(`chunkFlow`, {
      _tokenizer: i,
      contentType: `flow`,
      previous: a
    }), h(n);
  }
  function h(n) {
    if (n === null) g(e.exit(`chunkFlow`), true), _(0), e.consume(n);else return pq(n) ? (e.consume(n), g(e.exit(`chunkFlow`)), r = 0, t.interrupt = void 0, s) : (e.consume(n), h);
  }
  function g(e, n) {
    let s = t.sliceStream(e);
    if (n && s.push(null), e.previous = a, a && (a.next = e), a = e, i.defineSkip(e.start), i.write(s), t.parser.lazy[e.start.line]) {
      let e = i.events.length;
      for (; e--;) if (i.events[e][1].start.offset < o && (!i.events[e][1].end || i.events[e][1].end.offset > o)) return;
      let n = t.events.length,
        a = n,
        s,
        c;
      for (; a--;) if (t.events[a][0] === `exit` && t.events[a][1].type === `chunkFlow`) {
        if (s) {
          c = t.events[a][1].end;
          break;
        }
        s = true;
      }
      for (_(r), e = n; e < t.events.length;) t.events[e][1].end = {
        ...c
      }, e++;
      Cq(t.events, a + 1, 0, t.events.slice(n)), t.events.length = e;
    }
  }
  function _(r) {
    let i = n.length;
    for (; i-- > r;) {
      let r = n[i];
      t.containerState = r[1], r[0].exit.call(t, e);
    }
    n.length = r;
  }
  function v() {
    i.write([null]), a = void 0, i = void 0, t.containerState._closeFlow = void 0;
  }
}

function eXn(e, t, n) {
  return Aq(e, e.attempt(this.parser.constructs.document, t, n), `linePrefix`, this.parser.constructs.disable.null.includes(`codeIndented`) ? void 0 : 4);
}

var tXn = {
  tokenize: nXn
};
function nXn(e) {
  let t = this,
    n = e.attempt(jq, r, e.attempt(this.parser.constructs.flowInitial, i, Aq(e, e.attempt(this.parser.constructs.flow, i, e.attempt(cKn, i)), `linePrefix`)));
  return n;
  function r(r) {
    if (r === null) e.consume(r);else return e.enter(`lineEndingBlank`), e.consume(r), e.exit(`lineEndingBlank`), t.currentConstruct = void 0, n;
  }
  function i(r) {
    if (r === null) e.consume(r);else return e.enter(`lineEnding`), e.consume(r), e.exit(`lineEnding`), t.currentConstruct = void 0, n;
  }
}

var rXn = {
  resolveAll: sXn()
};
var iXn = oXn(`string`);
var aXn = oXn(`text`);
function oXn(e) {
  return {
    resolveAll: sXn(e === `text` ? cXn : void 0),
    tokenize: t
  };
  function t(t) {
    let n = this,
      r = this.parser.constructs[e],
      i = t.attempt(r, a, o);
    return a;
    function a(e) {
      return c(e) ? i(e) : o(e);
    }
    function o(e) {
      if (e === null) t.consume(e);else return t.enter(`data`), t.consume(e), s;
    }
    function s(e) {
      return c(e) ? (t.exit(`data`), i(e)) : (t.consume(e), s);
    }
    function c(e) {
      if (e === null) return true;
      let t = r[e],
        i = -1;
      if (t) for (; ++i < t.length;) {
        let e = t[i];
        if (!e.previous || e.previous.call(n, n.previous)) return true;
      }
      return false;
    }
  }
}

function sXn(e) {
  return t;
  function t(t, n) {
    let r = -1,
      i;
    for (; ++r <= t.length;) i === void 0 ? t[r] && t[r][1].type === `data` && (i = r, r++) : t[r] && t[r][1].type === `data` || (r !== i + 2 && (t[i][1].end = t[r - 1][1].end, t.splice(i + 2, r - i - 2), r = i + 2), i = void 0);
    return e ? e(t, n) : t;
  }
}

function cXn(e, t) {
  let n = 0;
  for (; ++n <= e.length;) if ((n === e.length || e[n][1].type === `lineEnding`) && e[n - 1][1].type === `data`) {
    let r = e[n - 1][1],
      i = t.sliceStream(r),
      a = i.length,
      o = -1,
      s = 0,
      c;
    for (; a--;) {
      let e = i[a];
      if (typeof e == `string`) {
        for (o = e.length; e.charCodeAt(o - 1) === 32;) s++, o--;
        if (o) break;
        o = -1;
      } else if (e === -2) c = true, s++;else if (e !== -1) {
        a++;
        break;
      }
    }
    if (t._contentTypeTextTrailing && n === e.length && (s = 0), s) {
      let i = {
        type: n === e.length || c || s < 2 ? `lineSuffix` : `hardBreakTrailing`,
        start: {
          _bufferIndex: a ? o : r.start._bufferIndex + o,
          _index: r.start._index + a,
          line: r.end.line,
          column: r.end.column - s,
          offset: r.end.offset - s
        },
        end: {
          ...r.end
        }
      };
      r.end = {
        ...i.start
      }, r.start.offset === r.end.offset ? Object.assign(r, i) : (e.splice(n, 0, [`enter`, i, t], [`exit`, i, t]), n += 2);
    }
    n++;
  }
  return e;
}

var lXn = defineExports({
  attentionMarkers: () => _Xn,
  contentInitial: () => dXn,
  disable: () => vXn,
  document: () => uXn,
  flow: () => pXn,
  flowInitial: () => fXn,
  insideSpan: () => gXn,
  string: () => mXn,
  text: () => hXn
});
var uXn = {
  42: Fq,
  43: Fq,
  45: Fq,
  48: Fq,
  49: Fq,
  50: Fq,
  51: Fq,
  52: Fq,
  53: Fq,
  54: Fq,
  55: Fq,
  56: Fq,
  57: Fq,
  62: zGn
};
var dXn = {
  91: gKn
};
var fXn = {
  [-2]: ZGn,
  [-1]: ZGn,
  32: ZGn
};
var pXn = {
  35: SKn,
  42: Pq,
  45: [oqn, Pq],
  60: DKn,
  61: oqn,
  95: Pq,
  96: JGn,
  126: JGn
};
var mXn = {
  38: GGn,
  92: UGn
};
var hXn = {
  [-5]: XKn,
  [-4]: XKn,
  [-3]: XKn,
  33: KKn,
  38: GGn,
  42: MGn,
  60: [IGn, PKn],
  91: JKn,
  92: [bKn, UGn],
  93: IKn,
  95: MGn,
  96: tKn
};
var gXn = {
  null: [MGn, rXn]
};
var _Xn = {
  null: [42, 95]
};
var vXn = {
  null: []
};
function yXn(e, t, n) {
  let r = {
      _bufferIndex: -1,
      _index: 0,
      line: n && n.line || 1,
      column: n && n.column || 1,
      offset: n && n.offset || 0
    },
    i = {},
    a = [],
    o = [],
    s = [],
    c = {
      attempt: C(x),
      check: C(S),
      consume: v,
      enter: y,
      exit: b,
      interrupt: C(S, {
        interrupt: true
      })
    },
    l = {
      code: null,
      containerState: {},
      defineSkip: h,
      events: [],
      now: m,
      parser: e,
      previous: null,
      sliceSerialize: f,
      sliceStream: p,
      write: d
    },
    u = t.tokenize.call(l, c);
  return t.resolveAll && a.push(t), l;
  function d(e) {
    return o = wq(o, e), g(), o[o.length - 1] === null ? (w(t, 0), l.events = kq(a, l.events, l), l.events) : [];
  }
  function f(e, t) {
    return xXn(p(e), t);
  }
  function p(e) {
    return bXn(o, e);
  }
  function m() {
    let {
      _bufferIndex: e,
      _index: t,
      line: n,
      column: i,
      offset: a
    } = r;
    return {
      _bufferIndex: e,
      _index: t,
      line: n,
      column: i,
      offset: a
    };
  }
  function h(e) {
    i[e.line] = e.column, E();
  }
  function g() {
    let e;
    for (; r._index < o.length;) {
      let t = o[r._index];
      if (typeof t == `string`) for (e = r._index, r._bufferIndex < 0 && (r._bufferIndex = 0); r._index === e && r._bufferIndex < t.length;) _(t.charCodeAt(r._bufferIndex));else _(t);
    }
  }
  function _(e) {
    u = u(e);
  }
  function v(e) {
    pq(e) ? (r.line++, r.column = 1, r.offset += e === -3 ? 2 : 1, E()) : e !== -1 && (r.column++, r.offset++), r._bufferIndex < 0 ? r._index++ : (r._bufferIndex++, r._bufferIndex === o[r._index].length && (r._bufferIndex = -1, r._index++)), l.previous = e;
  }
  function y(e, t) {
    let n = t || {};
    return n.type = e, n.start = m(), l.events.push([`enter`, n, l]), s.push(n), n;
  }
  function b(e) {
    let t = s.pop();
    return t.end = m(), l.events.push([`exit`, t, l]), t;
  }
  function x(e, t) {
    w(e, t.from);
  }
  function S(e, t) {
    t.restore();
  }
  function C(e, t) {
    return n;
    function n(n, r, i) {
      let a, o, s, u;
      return Array.isArray(n) ? f(n) : `tokenize` in n ? f([n]) : d(n);
      function d(e) {
        return t;
        function t(t) {
          let n = t !== null && e[t],
            r = t !== null && e.null;
          return f([...(Array.isArray(n) ? n : n ? [n] : []), ...(Array.isArray(r) ? r : r ? [r] : [])])(t);
        }
      }
      function f(e) {
        return a = e, o = 0, e.length === 0 ? i : p(e[o]);
      }
      function p(e) {
        return n;
        function n(n) {
          return u = T(), s = e, e.partial || (l.currentConstruct = e), e.name && l.parser.constructs.disable.null.includes(e.name) ? h(n) : e.tokenize.call(t ? Object.assign(Object.create(l), t) : l, c, m, h)(n);
        }
      }
      function m(t) {
        return e(s, u), r;
      }
      function h(e) {
        return u.restore(), ++o < a.length ? p(a[o]) : i;
      }
    }
  }
  function w(e, t) {
    e.resolveAll && !a.includes(e) && a.push(e), e.resolve && Cq(l.events, t, l.events.length - t, e.resolve(l.events.slice(t), l)), e.resolveTo && (l.events = e.resolveTo(l.events, l));
  }
  function T() {
    let e = m(),
      t = l.previous,
      n = l.currentConstruct,
      i = l.events.length,
      a = Array.from(s);
    return {
      from: i,
      restore: o
    };
    function o() {
      r = e, l.previous = t, l.currentConstruct = n, l.events.length = i, s = a, E();
    }
  }
  function E() {
    r.line in i && r.column < 2 && (r.column = i[r.line], r.offset += i[r.line] - 1);
  }
}

function bXn(e, t) {
  let n = t.start._index,
    r = t.start._bufferIndex,
    i = t.end._index,
    a = t.end._bufferIndex,
    o;
  if (n === i) o = [e[n].slice(r, a)];else {
    if (o = e.slice(n, i), r > -1) {
      let e = o[0];
      typeof e == `string` ? o[0] = e.slice(r) : o.shift();
    }
    a > 0 && o.push(e[i].slice(0, a));
  }
  return o;
}

function xXn(e, t) {
  let n = -1,
    r = [],
    i;
  for (; ++n < e.length;) {
    let a = e[n],
      o;
    if (typeof a == `string`) o = a;else switch (a) {
      case -5:
        o = `\r`;
        break;
      case -4:
        o = `
`;
        break;
      case -3:
        o = `\r
`;
        break;
      case -2:
        o = t ? ` ` : `	`;
        break;
      case -1:
        if (!t && i) continue;
        o = ` `;
        break;
      default:
        o = String.fromCharCode(a);
    }
    i = a === -2, r.push(o);
  }
  return r.join(``);
}

function SXn(e) {
  let t = {
    constructs: cGn([lXn, ...((e || {}).extensions || [])]),
    content: n(YYn),
    defined: [],
    document: n(ZYn),
    flow: n(tXn),
    lazy: {},
    string: n(iXn),
    text: n(aXn)
  };
  return t;
  function n(e) {
    return n;
    function n(n) {
      return yXn(t, e, n);
    }
  }
}

function CXn(e) {
  for (; !oKn(e););
  return e;
}

var wXn = /[\0\t\n\r]/g;
function TXn() {
  let e = 1,
    t = ``,
    n = true,
    r;
  return i;
  function i(i, a, o) {
    let s = [],
      c,
      l,
      u,
      d,
      f;
    for (i = t + (typeof i == `string` ? i.toString() : new TextDecoder(a || void 0).decode(i)), u = 0, t = ``, n &&= (i.charCodeAt(0) === 65279 && u++, void 0); u < i.length;) {
      if (wXn.lastIndex = u, c = wXn.exec(i), d = c && c.index !== void 0 ? c.index : i.length, f = i.charCodeAt(d), !c) {
        t = i.slice(u);
        break;
      }
      if (f === 10 && u === d && r) s.push(-3), r = void 0;else switch (r &&= (s.push(-5), void 0), u < d && (s.push(i.slice(u, d)), e += d - u), f) {
        case 0:
          s.push(65533), e++;
          break;
        case 9:
          for (l = Math.ceil(e / 4) * 4, s.push(-2); e++ < l;) s.push(-1);
          break;
        case 10:
          s.push(-4), e = 1;
          break;
        default:
          r = true, e = 1;
      }
      u = d + 1;
    }
    return o && (r && s.push(-5), t && s.push(t), s.push(null)), s;
  }
}

var EXn = {}.hasOwnProperty;
function DXn(e, t, n) {
  return typeof t != `string` && (n = t, t = void 0), OXn(n)(CXn(SXn(n).document().write(TXn()(e, t, true))));
}

function OXn(e) {
  let t = {
    transforms: [],
    canContainEols: [`emphasis`, `fragment`, `heading`, `paragraph`, `strong`],
    enter: {
      autolink: a(ge),
      autolinkProtocol: T,
      autolinkEmail: T,
      atxHeading: a(fe),
      blockQuote: a(se),
      characterEscape: T,
      characterReference: T,
      codeFenced: a(ce),
      codeFencedFenceInfo: o,
      codeFencedFenceMeta: o,
      codeIndented: a(ce, o),
      codeText: a(le, o),
      codeTextData: T,
      data: T,
      codeFlowValue: T,
      definition: a(ue),
      definitionDestinationString: o,
      definitionLabelString: o,
      definitionTitleString: o,
      emphasis: a(de),
      hardBreakEscape: a(pe),
      hardBreakTrailing: a(pe),
      htmlFlow: a(me, o),
      htmlFlowData: T,
      htmlText: a(me, o),
      htmlTextData: T,
      image: a(he),
      label: o,
      link: a(ge),
      listItem: a(ve),
      listItemValue: f,
      listOrdered: a(_e, d),
      listUnordered: a(_e),
      paragraph: a(ye),
      reference: te,
      referenceString: o,
      resourceDestinationString: o,
      resourceTitleString: o,
      setextHeading: a(fe),
      strong: a(be),
      thematicBreak: a(Se)
    },
    exit: {
      atxHeading: c(),
      atxHeadingSequence: x,
      autolink: c(),
      autolinkEmail: oe,
      autolinkProtocol: ae,
      blockQuote: c(),
      characterEscapeValue: E,
      characterReferenceMarkerHexadecimal: ne,
      characterReferenceMarkerNumeric: ne,
      characterReferenceValue: re,
      characterReference: ie,
      codeFenced: c(g),
      codeFencedFence: h,
      codeFencedFenceInfo: p,
      codeFencedFenceMeta: m,
      codeFlowValue: E,
      codeIndented: c(_),
      codeText: c(j),
      codeTextData: E,
      data: E,
      definition: c(),
      definitionDestinationString: b,
      definitionLabelString: v,
      definitionTitleString: y,
      emphasis: c(),
      hardBreakEscape: c(O),
      hardBreakTrailing: c(O),
      htmlFlow: c(k),
      htmlFlowData: E,
      htmlText: c(A),
      htmlTextData: E,
      image: c(N),
      label: F,
      labelText: P,
      lineEnding: D,
      link: c(M),
      listItem: c(),
      listOrdered: c(),
      listUnordered: c(),
      paragraph: c(),
      referenceString: R,
      resourceDestinationString: I,
      resourceTitleString: L,
      resource: ee,
      setextHeading: c(w),
      setextHeadingLineSequence: C,
      setextHeadingText: S,
      strong: c(),
      thematicBreak: c()
    }
  };
  kXn(t, (e || {}).mdastExtensions || []);
  let n = {};
  return r;
  function r(e) {
    let r = {
        type: `root`,
        children: []
      },
      a = {
        stack: [r],
        tokenStack: [],
        config: t,
        enter: s,
        exit: l,
        buffer: o,
        resume: u,
        data: n
      },
      c = [],
      d = -1;
    for (; ++d < e.length;) (e[d][1].type === `listOrdered` || e[d][1].type === `listUnordered`) && (e[d][0] === `enter` ? c.push(d) : d = i(e, c.pop(), d));
    for (d = -1; ++d < e.length;) {
      let n = t[e[d][0]];
      EXn.call(n, e[d][1].type) && n[e[d][1].type].call(Object.assign({
        sliceSerialize: e[d][2].sliceSerialize
      }, a), e[d][1]);
    }
    if (a.tokenStack.length > 0) {
      let e = a.tokenStack[a.tokenStack.length - 1];
      (e[1] || jXn).call(a, void 0, e[0]);
    }
    for (r.position = {
      start: qq(e.length > 0 ? e[0][1].start : {
        line: 1,
        column: 1,
        offset: 0
      }),
      end: qq(e.length > 0 ? e[e.length - 2][1].end : {
        line: 1,
        column: 1,
        offset: 0
      })
    }, d = -1; ++d < t.transforms.length;) r = t.transforms[d](r) || r;
    return r;
  }
  function i(e, t, n) {
    let r = t - 1,
      i = -1,
      a = false,
      o,
      s,
      c,
      l;
    for (; ++r <= n;) {
      let t = e[r];
      switch (t[1].type) {
        case `listUnordered`:
        case `listOrdered`:
        case `blockQuote`:
          t[0] === `enter` ? i++ : i--, l = void 0;
          break;
        case `lineEndingBlank`:
          t[0] === `enter` && (o && !l && !i && !c && (c = r), l = void 0);
          break;
        case `linePrefix`:
        case `listItemValue`:
        case `listItemMarker`:
        case `listItemPrefix`:
        case `listItemPrefixWhitespace`:
          break;
        default:
          l = void 0;
      }
      if (!i && t[0] === `enter` && t[1].type === `listItemPrefix` || i === -1 && t[0] === `exit` && (t[1].type === `listUnordered` || t[1].type === `listOrdered`)) {
        if (o) {
          let i = r;
          for (s = void 0; i--;) {
            let t = e[i];
            if (t[1].type === `lineEnding` || t[1].type === `lineEndingBlank`) {
              if (t[0] === `exit`) continue;
              s && (e[s][1].type = `lineEndingBlank`, a = true), t[1].type = `lineEnding`, s = i;
            } else if (t[1].type !== `linePrefix` && t[1].type !== `blockQuotePrefix` && t[1].type !== `blockQuotePrefixWhitespace` && t[1].type !== `blockQuoteMarker` && t[1].type !== `listItemIndent`) break;
          }
          c && (!s || c < s) && (o._spread = true), o.end = Object.assign({}, s ? e[s][1].start : t[1].end), e.splice(s || r, 0, [`exit`, o, t[2]]), r++, n++;
        }
        if (t[1].type === `listItemPrefix`) {
          let i = {
            type: `listItem`,
            _spread: false,
            start: Object.assign({}, t[1].start),
            end: void 0
          };
          o = i, e.splice(r, 0, [`enter`, i, t[2]]), r++, n++, c = void 0, l = true;
        }
      }
    }
    return e[t][1]._spread = a, n;
  }
  function a(e, t) {
    return n;
    function n(n) {
      s.call(this, e(n), n), t && t.call(this, n);
    }
  }
  function o() {
    this.stack.push({
      type: `fragment`,
      children: []
    });
  }
  function s(e, t, n) {
    this.stack[this.stack.length - 1].children.push(e), this.stack.push(e), this.tokenStack.push([t, n || void 0]), e.position = {
      start: qq(t.start),
      end: void 0
    };
  }
  function c(e) {
    return t;
    function t(t) {
      e && e.call(this, t), l.call(this, t);
    }
  }
  function l(e, t) {
    let n = this.stack.pop(),
      r = this.tokenStack.pop();
    if (r) r[0].type !== e.type && (t ? t.call(this, e, r[0]) : (r[1] || jXn).call(this, e, r[0]));else throw Error("Cannot close `" + e.type + "` (" + Wq({
      start: e.start,
      end: e.end
    }) + `): it’s not open`);
    n.position.end = qq(e.end);
  }
  function u() {
    return rWn(this.stack.pop());
  }
  function d() {
    this.data.expectingFirstListItemValue = true;
  }
  function f(e) {
    if (this.data.expectingFirstListItemValue) {
      let t = this.stack[this.stack.length - 2];
      t.start = Number.parseInt(this.sliceSerialize(e), 10), this.data.expectingFirstListItemValue = void 0;
    }
  }
  function p() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.lang = e;
  }
  function m() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.meta = e;
  }
  function h() {
    this.data.flowCodeInside || (this.buffer(), this.data.flowCodeInside = true);
  }
  function g() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.value = e.replace(/^(\r?\n|\r)|(\r?\n|\r)$/g, ``), this.data.flowCodeInside = void 0;
  }
  function _() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.value = e.replace(/(\r?\n|\r)$/g, ``);
  }
  function v(e) {
    let t = this.resume(),
      n = this.stack[this.stack.length - 1];
    n.label = t, n.identifier = yq(this.sliceSerialize(e)).toLowerCase();
  }
  function y() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.title = e;
  }
  function b() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.url = e;
  }
  function x(e) {
    let t = this.stack[this.stack.length - 1];
    t.depth ||= this.sliceSerialize(e).length;
  }
  function S() {
    this.data.setextHeadingSlurpLineEnding = true;
  }
  function C(e) {
    let t = this.stack[this.stack.length - 1];
    t.depth = this.sliceSerialize(e).codePointAt(0) === 61 ? 1 : 2;
  }
  function w() {
    this.data.setextHeadingSlurpLineEnding = void 0;
  }
  function T(e) {
    let t = this.stack[this.stack.length - 1].children,
      n = t[t.length - 1];
    n && n.type === `text` || (n = xe(), n.position = {
      start: qq(e.start),
      end: void 0
    }, t.push(n)), this.stack.push(n);
  }
  function E(e) {
    let t = this.stack.pop();
    t.value += this.sliceSerialize(e), t.position.end = qq(e.end);
  }
  function D(e) {
    let n = this.stack[this.stack.length - 1];
    if (this.data.atHardBreak) {
      let t = n.children[n.children.length - 1];
      t.position.end = qq(e.end), this.data.atHardBreak = void 0;
    } else !this.data.setextHeadingSlurpLineEnding && t.canContainEols.includes(n.type) && (T.call(this, e), E.call(this, e));
  }
  function O() {
    this.data.atHardBreak = true;
  }
  function k() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.value = e;
  }
  function A() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.value = e;
  }
  function j() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.value = e;
  }
  function M() {
    let e = this.stack[this.stack.length - 1];
    if (this.data.inReference) {
      let t = this.data.referenceType || `shortcut`;
      e.type += `Reference`, e.referenceType = t, delete e.url, delete e.title;
    } else delete e.identifier, delete e.label;
    this.data.referenceType = void 0;
  }
  function N() {
    let e = this.stack[this.stack.length - 1];
    if (this.data.inReference) {
      let t = this.data.referenceType || `shortcut`;
      e.type += `Reference`, e.referenceType = t, delete e.url, delete e.title;
    } else delete e.identifier, delete e.label;
    this.data.referenceType = void 0;
  }
  function P(e) {
    let t = this.sliceSerialize(e),
      n = this.stack[this.stack.length - 2];
    n.label = UWn(t), n.identifier = yq(t).toLowerCase();
  }
  function F() {
    let e = this.stack[this.stack.length - 1],
      t = this.resume(),
      n = this.stack[this.stack.length - 1];
    this.data.inReference = true, n.type === `link` ? n.children = e.children : n.alt = t;
  }
  function I() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.url = e;
  }
  function L() {
    let e = this.resume(),
      t = this.stack[this.stack.length - 1];
    t.title = e;
  }
  function ee() {
    this.data.inReference = void 0;
  }
  function te() {
    this.data.referenceType = `collapsed`;
  }
  function R(e) {
    let t = this.resume(),
      n = this.stack[this.stack.length - 1];
    n.label = t, n.identifier = yq(this.sliceSerialize(e)).toLowerCase(), this.data.referenceType = `full`;
  }
  function ne(e) {
    this.data.characterReferenceType = e.type;
  }
  function re(e) {
    let t = this.sliceSerialize(e),
      n = this.data.characterReferenceType,
      r;
    n ? (r = VWn(t, n === `characterReferenceMarkerNumeric` ? 10 : 16), this.data.characterReferenceType = void 0) : r = BWn(t);
    let i = this.stack[this.stack.length - 1];
    i.value += r;
  }
  function ie(e) {
    let t = this.stack.pop();
    t.position.end = qq(e.end);
  }
  function ae(e) {
    E.call(this, e);
    let t = this.stack[this.stack.length - 1];
    t.url = this.sliceSerialize(e);
  }
  function oe(e) {
    E.call(this, e);
    let t = this.stack[this.stack.length - 1];
    t.url = `mailto:` + this.sliceSerialize(e);
  }
  function se() {
    return {
      type: `blockquote`,
      children: []
    };
  }
  function ce() {
    return {
      type: `code`,
      lang: null,
      meta: null,
      value: ``
    };
  }
  function le() {
    return {
      type: `inlineCode`,
      value: ``
    };
  }
  function ue() {
    return {
      type: `definition`,
      identifier: ``,
      label: null,
      title: null,
      url: ``
    };
  }
  function de() {
    return {
      type: `emphasis`,
      children: []
    };
  }
  function fe() {
    return {
      type: `heading`,
      depth: 0,
      children: []
    };
  }
  function pe() {
    return {
      type: `break`
    };
  }
  function me() {
    return {
      type: `html`,
      value: ``
    };
  }
  function he() {
    return {
      type: `image`,
      title: null,
      url: ``,
      alt: null
    };
  }
  function ge() {
    return {
      type: `link`,
      title: null,
      url: ``,
      children: []
    };
  }
  function _e(e) {
    return {
      type: `list`,
      ordered: e.type === `listOrdered`,
      start: null,
      spread: e._spread,
      children: []
    };
  }
  function ve(e) {
    return {
      type: `listItem`,
      spread: e._spread,
      checked: null,
      children: []
    };
  }
  function ye() {
    return {
      type: `paragraph`,
      children: []
    };
  }
  function be() {
    return {
      type: `strong`,
      children: []
    };
  }
  function xe() {
    return {
      type: `text`,
      value: ``
    };
  }
  function Se() {
    return {
      type: `thematicBreak`
    };
  }
}

function qq(e) {
  return {
    line: e.line,
    column: e.column,
    offset: e.offset
  };
}

function kXn(e, t) {
  let n = -1;
  for (; ++n < t.length;) {
    let r = t[n];
    Array.isArray(r) ? kXn(e, r) : AXn(e, r);
  }
}

function AXn(e, t) {
  let n;
  for (n in t) if (EXn.call(t, n)) switch (n) {
    case `canContainEols`:
    case `transforms`:
      {
        let r = t[n];
        r && e[n].push(...r);
        break;
      }
    case `enter`:
    case `exit`:
      {
        let r = t[n];
        r && Object.assign(e[n], r);
        break;
      }
  }
}

function jXn(e, t) {
  throw Error(e ? "Cannot close `" + e.type + "` (" + Wq({
    start: e.start,
    end: e.end
  }) + "): a different token (`" + t.type + "`, " + Wq({
    start: t.start,
    end: t.end
  }) + `) is open` : "Cannot close document, a token (`" + t.type + "`, " + Wq({
    start: t.start,
    end: t.end
  }) + `) is still open`);
}

function MXn(e) {
  let t = this;
  t.parser = n;
  function n(n) {
    return DXn(n, {
      ...t.data(`settings`),
      ...e,
      extensions: t.data(`micromarkExtensions`) || [],
      mdastExtensions: t.data(`fromMarkdownExtensions`) || []
    });
  }
}

function NXn(e, t) {
  let n = {
    type: `element`,
    tagName: `blockquote`,
    properties: {},
    children: e.wrap(e.all(t), true)
  };
  return e.patch(t, n), e.applyData(t, n);
}

function PXn(e, t) {
  let n = {
    type: `element`,
    tagName: `br`,
    properties: {},
    children: []
  };
  return e.patch(t, n), [e.applyData(t, n), {
    type: `text`,
    value: `
`
  }];
}

function FXn(e, t) {
  let n = t.value ? t.value + `
` : ``,
    r = {},
    i = t.lang ? t.lang.split(/\s+/) : [];
  i.length > 0 && (r.className = [`language-` + i[0]]);
  let a = {
    type: `element`,
    tagName: `code`,
    properties: r,
    children: [{
      type: `text`,
      value: n
    }]
  };
  return t.meta && (a.data = {
    meta: t.meta
  }), e.patch(t, a), a = e.applyData(t, a), a = {
    type: `element`,
    tagName: `pre`,
    properties: {},
    children: [a]
  }, e.patch(t, a), a;
}

function IXn(e, t) {
  let n = {
    type: `element`,
    tagName: `del`,
    properties: {},
    children: e.all(t)
  };
  return e.patch(t, n), e.applyData(t, n);
}

function LXn(e, t) {
  let n = {
    type: `element`,
    tagName: `em`,
    properties: {},
    children: e.all(t)
  };
  return e.patch(t, n), e.applyData(t, n);
}

function RXn(e, t) {
  let n = typeof e.options.clobberPrefix == `string` ? e.options.clobberPrefix : `user-content-`,
    r = String(t.identifier).toUpperCase(),
    i = Oq(r.toLowerCase()),
    a = e.footnoteOrder.indexOf(r),
    o,
    s = e.footnoteCounts.get(r);
  s === void 0 ? (s = 0, e.footnoteOrder.push(r), o = e.footnoteOrder.length) : o = a + 1, s += 1, e.footnoteCounts.set(r, s);
  let c = {
    type: `element`,
    tagName: `a`,
    properties: {
      href: `#` + n + `fn-` + i,
      id: n + `fnref-` + i + (s > 1 ? `-` + s : ``),
      dataFootnoteRef: true,
      ariaDescribedBy: [`footnote-label`]
    },
    children: [{
      type: `text`,
      value: String(o)
    }]
  };
  e.patch(t, c);
  let l = {
    type: `element`,
    tagName: `sup`,
    properties: {},
    children: [c]
  };
  return e.patch(t, l), e.applyData(t, l);
}

function zXn(e, t) {
  let n = {
    type: `element`,
    tagName: `h` + t.depth,
    properties: {},
    children: e.all(t)
  };
  return e.patch(t, n), e.applyData(t, n);
}

function BXn(e, t) {
  if (e.options.allowDangerousHtml) {
    let n = {
      type: `raw`,
      value: t.value
    };
    return e.patch(t, n), e.applyData(t, n);
  }
}

function VXn(e, t) {
  let n = t.referenceType,
    r = `]`;
  if (n === `collapsed` ? r += `[]` : n === `full` && (r += `[` + (t.label || t.identifier) + `]`), t.type === `imageReference`) return [{
    type: `text`,
    value: `![` + t.alt + r
  }];
  let i = e.all(t),
    a = i[0];
  a && a.type === `text` ? a.value = `[` + a.value : i.unshift({
    type: `text`,
    value: `[`
  });
  let o = i[i.length - 1];
  return o && o.type === `text` ? o.value += r : i.push({
    type: `text`,
    value: r
  }), i;
}

function HXn(e, t) {
  let n = String(t.identifier).toUpperCase(),
    r = e.definitionById.get(n);
  if (!r) return VXn(e, t);
  let i = {
    src: Oq(r.url || ``),
    alt: t.alt
  };
  r.title !== null && r.title !== void 0 && (i.title = r.title);
  let a = {
    type: `element`,
    tagName: `img`,
    properties: i,
    children: []
  };
  return e.patch(t, a), e.applyData(t, a);
}

function UXn(e, t) {
  let n = {
    src: Oq(t.url)
  };
  t.alt !== null && t.alt !== void 0 && (n.alt = t.alt), t.title !== null && t.title !== void 0 && (n.title = t.title);
  let r = {
    type: `element`,
    tagName: `img`,
    properties: n,
    children: []
  };
  return e.patch(t, r), e.applyData(t, r);
}

function WXn(e, t) {
  let n = {
    type: `text`,
    value: t.value.replace(/\r?\n|\r/g, ` `)
  };
  e.patch(t, n);
  let r = {
    type: `element`,
    tagName: `code`,
    properties: {},
    children: [n]
  };
  return e.patch(t, r), e.applyData(t, r);
}

function GXn(e, t) {
  let n = String(t.identifier).toUpperCase(),
    r = e.definitionById.get(n);
  if (!r) return VXn(e, t);
  let i = {
    href: Oq(r.url || ``)
  };
  r.title !== null && r.title !== void 0 && (i.title = r.title);
  let a = {
    type: `element`,
    tagName: `a`,
    properties: i,
    children: e.all(t)
  };
  return e.patch(t, a), e.applyData(t, a);
}

function KXn(e, t) {
  let n = {
    href: Oq(t.url)
  };
  t.title !== null && t.title !== void 0 && (n.title = t.title);
  let r = {
    type: `element`,
    tagName: `a`,
    properties: n,
    children: e.all(t)
  };
  return e.patch(t, r), e.applyData(t, r);
}

function qXn(e, t, n) {
  let r = e.all(t),
    i = n ? JXn(n) : YXn(t),
    a = {},
    o = [];
  if (typeof t.checked == `boolean`) {
    let e = r[0],
      n;
    e && e.type === `element` && e.tagName === `p` ? n = e : (n = {
      type: `element`,
      tagName: `p`,
      properties: {},
      children: []
    }, r.unshift(n)), n.children.length > 0 && n.children.unshift({
      type: `text`,
      value: ` `
    }), n.children.unshift({
      type: `element`,
      tagName: `input`,
      properties: {
        type: `checkbox`,
        checked: t.checked,
        disabled: true
      },
      children: []
    }), a.className = [`task-list-item`];
  }
  let s = -1;
  for (; ++s < r.length;) {
    let e = r[s];
    (i || s !== 0 || e.type !== `element` || e.tagName !== `p`) && o.push({
      type: `text`,
      value: `
`
    }), e.type === `element` && e.tagName === `p` && !i ? o.push(...e.children) : o.push(e);
  }
  let c = r[r.length - 1];
  c && (i || c.type !== `element` || c.tagName !== `p`) && o.push({
    type: `text`,
    value: `
`
  });
  let l = {
    type: `element`,
    tagName: `li`,
    properties: a,
    children: o
  };
  return e.patch(t, l), e.applyData(t, l);
}

function JXn(e) {
  let t = false;
  if (e.type === `list`) {
    t = e.spread || false;
    let n = e.children,
      r = -1;
    for (; !t && ++r < n.length;) t = YXn(n[r]);
  }
  return t;
}

function YXn(e) {
  return e.spread ?? e.children.length > 1;
}

function XXn(e, t) {
  let n = {},
    r = e.all(t),
    i = -1;
  for (typeof t.start == `number` && t.start !== 1 && (n.start = t.start); ++i < r.length;) {
    let e = r[i];
    if (e.type === `element` && e.tagName === `li` && e.properties && Array.isArray(e.properties.className) && e.properties.className.includes(`task-list-item`)) {
      n.className = [`contains-task-list`];
      break;
    }
  }
  let a = {
    type: `element`,
    tagName: t.ordered ? `ol` : `ul`,
    properties: n,
    children: e.wrap(r, true)
  };
  return e.patch(t, a), e.applyData(t, a);
}

function ZXn(e, t) {
  let n = {
    type: `element`,
    tagName: `p`,
    properties: {},
    children: e.all(t)
  };
  return e.patch(t, n), e.applyData(t, n);
}

function QXn(e, t) {
  let n = {
    type: `root`,
    children: e.wrap(e.all(t))
  };
  return e.patch(t, n), e.applyData(t, n);
}

function $Xn(e, t) {
  let n = {
    type: `element`,
    tagName: `strong`,
    properties: {},
    children: e.all(t)
  };
  return e.patch(t, n), e.applyData(t, n);
}

function eZn(e, t) {
  let n = e.all(t),
    r = n.shift(),
    i = [];
  if (r) {
    let n = {
      type: `element`,
      tagName: `thead`,
      properties: {},
      children: e.wrap([r], true)
    };
    e.patch(t.children[0], n), i.push(n);
  }
  if (n.length > 0) {
    let r = {
        type: `element`,
        tagName: `tbody`,
        properties: {},
        children: e.wrap(n, true)
      },
      a = rq(t.children[1]),
      o = nq(t.children[t.children.length - 1]);
    a && o && (r.position = {
      start: a,
      end: o
    }), i.push(r);
  }
  let a = {
    type: `element`,
    tagName: `table`,
    properties: {},
    children: e.wrap(i, true)
  };
  return e.patch(t, a), e.applyData(t, a);
}

function tZn(e, t, n) {
  let r = n ? n.children : void 0,
    i = (r ? r.indexOf(t) : 1) === 0 ? `th` : `td`,
    a = n && n.type === `table` ? n.align : void 0,
    o = a ? a.length : t.children.length,
    s = -1,
    c = [];
  for (; ++s < o;) {
    let n = t.children[s],
      r = {},
      o = a ? a[s] : void 0;
    o && (r.align = o);
    let l = {
      type: `element`,
      tagName: i,
      properties: r,
      children: []
    };
    n && (l.children = e.all(n), e.patch(n, l), l = e.applyData(n, l)), c.push(l);
  }
  let l = {
    type: `element`,
    tagName: `tr`,
    properties: {},
    children: e.wrap(c, true)
  };
  return e.patch(t, l), e.applyData(t, l);
}

function nZn(e, t) {
  let n = {
    type: `element`,
    tagName: `td`,
    properties: {},
    children: e.all(t)
  };
  return e.patch(t, n), e.applyData(t, n);
}

var rZn = 9;
var iZn = 32;
function aZn(e) {
  let t = String(e),
    n = /\r?\n|\r/g,
    r = n.exec(t),
    i = 0,
    a = [];
  for (; r;) a.push(oZn(t.slice(i, r.index), i > 0, true), r[0]), i = r.index + r[0].length, r = n.exec(t);
  return a.push(oZn(t.slice(i), i > 0, false)), a.join(``);
}

function oZn(e, t, n) {
  let r = 0,
    i = e.length;
  if (t) {
    let t = e.codePointAt(r);
    for (; t === rZn || t === iZn;) r++, t = e.codePointAt(r);
  }
  if (n) {
    let t = e.codePointAt(i - 1);
    for (; t === rZn || t === iZn;) i--, t = e.codePointAt(i - 1);
  }
  return i > r ? e.slice(r, i) : ``;
}

function sZn(e, t) {
  let n = {
    type: `text`,
    value: aZn(String(t.value))
  };
  return e.patch(t, n), e.applyData(t, n);
}

function cZn(e, t) {
  let n = {
    type: `element`,
    tagName: `hr`,
    properties: {},
    children: []
  };
  return e.patch(t, n), e.applyData(t, n);
}

var lZn = {
  blockquote: NXn,
  break: PXn,
  code: FXn,
  delete: IXn,
  emphasis: LXn,
  footnoteReference: RXn,
  heading: zXn,
  html: BXn,
  imageReference: HXn,
  image: UXn,
  inlineCode: WXn,
  linkReference: GXn,
  link: KXn,
  listItem: qXn,
  list: XXn,
  paragraph: ZXn,
  root: QXn,
  strong: $Xn,
  table: eZn,
  tableCell: nZn,
  tableRow: tZn,
  text: sZn,
  thematicBreak: cZn,
  toml: Jq,
  yaml: Jq,
  definition: Jq,
  footnoteDefinition: Jq
};
function Jq() {}

function uZn(e, t) {
  let n = [{
    type: `text`,
    value: `↩`
  }];
  return t > 1 && n.push({
    type: `element`,
    tagName: `sup`,
    properties: {},
    children: [{
      type: `text`,
      value: String(t)
    }]
  }), n;
}

function dZn(e, t) {
  return `Back to reference ` + (e + 1) + (t > 1 ? `-` + t : ``);
}

function fZn(e) {
  let t = typeof e.options.clobberPrefix == `string` ? e.options.clobberPrefix : `user-content-`,
    n = e.options.footnoteBackContent || uZn,
    r = e.options.footnoteBackLabel || dZn,
    i = e.options.footnoteLabel || `Footnotes`,
    a = e.options.footnoteLabelTagName || `h2`,
    o = e.options.footnoteLabelProperties || {
      className: [`sr-only`]
    },
    s = [],
    c = -1;
  for (; ++c < e.footnoteOrder.length;) {
    let i = e.footnoteById.get(e.footnoteOrder[c]);
    if (!i) continue;
    let a = e.all(i),
      o = String(i.identifier).toUpperCase(),
      l = Oq(o.toLowerCase()),
      u = 0,
      d = [],
      f = e.footnoteCounts.get(o);
    for (; f !== void 0 && ++u <= f;) {
      d.length > 0 && d.push({
        type: `text`,
        value: ` `
      });
      let e = typeof n == `string` ? n : n(c, u);
      typeof e == `string` && (e = {
        type: `text`,
        value: e
      }), d.push({
        type: `element`,
        tagName: `a`,
        properties: {
          href: `#` + t + `fnref-` + l + (u > 1 ? `-` + u : ``),
          dataFootnoteBackref: ``,
          ariaLabel: typeof r == `string` ? r : r(c, u),
          className: [`data-footnote-backref`]
        },
        children: Array.isArray(e) ? e : [e]
      });
    }
    let p = a[a.length - 1];
    if (p && p.type === `element` && p.tagName === `p`) {
      let e = p.children[p.children.length - 1];
      e && e.type === `text` ? e.value += ` ` : p.children.push({
        type: `text`,
        value: ` `
      }), p.children.push(...d);
    } else a.push(...d);
    let m = {
      type: `element`,
      tagName: `li`,
      properties: {
        id: t + `fn-` + l
      },
      children: e.wrap(a, true)
    };
    e.patch(i, m), s.push(m);
  }
  if (s.length !== 0) return {
    type: `element`,
    tagName: `section`,
    properties: {
      dataFootnotes: true,
      className: [`footnotes`]
    },
    children: [{
      type: `element`,
      tagName: a,
      properties: {
        ...YG(o),
        id: `footnote-label`
      },
      children: [{
        type: `text`,
        value: i
      }]
    }, {
      type: `text`,
      value: `
`
    }, {
      type: `element`,
      tagName: `ol`,
      properties: {},
      children: e.wrap(s, true)
    }, {
      type: `text`,
      value: `
`
    }]
  };
}

var pZn = {}.hasOwnProperty;
var mZn = {};
function hZn(e, t) {
  let n = t || mZn,
    r = new Map(),
    i = new Map(),
    a = {
      all: s,
      applyData: _Zn,
      definitionById: r,
      footnoteById: i,
      footnoteCounts: new Map(),
      footnoteOrder: [],
      handlers: {
        ...lZn,
        ...n.handlers
      },
      one: o,
      options: n,
      patch: gZn,
      wrap: yZn
    };
  return WG(e, function (e) {
    if (e.type === `definition` || e.type === `footnoteDefinition`) {
      let t = e.type === `definition` ? r : i,
        n = String(e.identifier).toUpperCase();
      t.has(n) || t.set(n, e);
    }
  }), a;
  function o(e, t) {
    let n = e.type,
      r = a.handlers[n];
    if (pZn.call(a.handlers, n) && r) return r(a, e, t);
    if (a.options.passThrough && a.options.passThrough.includes(n)) {
      if (`children` in e) {
        let {
            children: t,
            ...n
          } = e,
          r = YG(n);
        return r.children = a.all(e), r;
      }
      return YG(e);
    }
    return (a.options.unknownHandler || vZn)(a, e, t);
  }
  function s(e) {
    let t = [];
    if (`children` in e) {
      let n = e.children,
        r = -1;
      for (; ++r < n.length;) {
        let i = a.one(n[r], e);
        if (i) {
          if (r && n[r - 1].type === `break` && (!Array.isArray(i) && i.type === `text` && (i.value = bZn(i.value)), !Array.isArray(i) && i.type === `element`)) {
            let e = i.children[0];
            e && e.type === `text` && (e.value = bZn(e.value));
          }
          Array.isArray(i) ? t.push(...i) : t.push(i);
        }
      }
    }
    return t;
  }
}

function gZn(e, t) {
  e.position && (t.position = lHn(e));
}

function _Zn(e, t) {
  let n = t;
  if (e && e.data) {
    let t = e.data.hName,
      r = e.data.hChildren,
      i = e.data.hProperties;
    typeof t == `string` && (n.type === `element` ? n.tagName = t : n = {
      type: `element`,
      tagName: t,
      properties: {},
      children: `children` in n ? n.children : [n]
    }), n.type === `element` && i && Object.assign(n.properties, YG(i)), `children` in n && n.children && r != null && (n.children = r);
  }
  return n;
}

function vZn(e, t) {
  let n = t.data || {},
    r = `value` in t && !(pZn.call(n, `hProperties`) || pZn.call(n, `hChildren`)) ? {
      type: `text`,
      value: t.value
    } : {
      type: `element`,
      tagName: `div`,
      properties: {},
      children: e.all(t)
    };
  return e.patch(t, r), e.applyData(t, r);
}

function yZn(e, t) {
  let n = [],
    r = -1;
  for (t && n.push({
    type: `text`,
    value: `
`
  }); ++r < e.length;) r && n.push({
    type: `text`,
    value: `
`
  }), n.push(e[r]);
  return t && e.length > 0 && n.push({
    type: `text`,
    value: `
`
  }), n;
}

function bZn(e) {
  let t = 0,
    n = e.charCodeAt(t);
  for (; n === 9 || n === 32;) t++, n = e.charCodeAt(t);
  return e.slice(t);
}

function xZn(e, t) {
  let n = hZn(e, t),
    r = n.one(e, void 0),
    i = fZn(n),
    a = Array.isArray(r) ? {
      type: `root`,
      children: r
    } : r || {
      type: `root`,
      children: []
    };
  return i && (`children` in a, a.children.push({
    type: `text`,
    value: `
`
  }, i)), a;
}

function SZn(e, t) {
  return e && `run` in e ? async function (n, r) {
    let i = xZn(n, {
      file: r,
      ...t
    });
    await e.run(i, r);
  } : function (n, r) {
    return xZn(n, {
      file: r,
      ...(e || t)
    });
  };
}

function CZn(e) {
  if (e) throw e;
}

var wZn = createCommonJS((e, t) => {
  var n = Object.prototype.hasOwnProperty,
    r = Object.prototype.toString,
    i = Object.defineProperty,
    a = Object.getOwnPropertyDescriptor,
    o = function (e) {
      return typeof Array.isArray == `function` ? Array.isArray(e) : r.call(e) === `[object Array]`;
    },
    s = function (e) {
      if (!e || r.call(e) !== `[object Object]`) return false;
      var t = n.call(e, `constructor`),
        i = e.constructor && e.constructor.prototype && n.call(e.constructor.prototype, `isPrototypeOf`);
      if (e.constructor && !t && !i) return false;
      for (var a in e);
      return a === void 0 || n.call(e, a);
    },
    c = function (e, t) {
      i && t.name === `__proto__` ? i(e, t.name, {
        enumerable: true,
        configurable: true,
        value: t.newValue,
        writable: true
      }) : e[t.name] = t.newValue;
    },
    l = function (e, t) {
      if (t === `__proto__`) {
        if (!n.call(e, t)) return;
        if (a) return a(e, t).value;
      }
      return e[t];
    };
  t.exports = function e() {
    var t,
      n,
      r,
      i,
      a,
      u,
      d = arguments[0],
      f = 1,
      p = arguments.length,
      m = false;
    for (typeof d == `boolean` && (m = d, d = arguments[1] || {}, f = 2), (d == null || typeof d != `object` && typeof d != `function`) && (d = {}); f < p; ++f) if (t = arguments[f], t != null) for (n in t) r = l(d, n), i = l(t, n), d !== i && (m && i && (s(i) || (a = o(i))) ? (a ? (a = false, u = r && o(r) ? r : []) : u = r && s(r) ? r : {}, c(d, {
      name: n,
      newValue: e(m, u, i)
    })) : i !== void 0 && c(d, {
      name: n,
      newValue: i
    }));
    return d;
  };
});
function TZn(e) {
  if (typeof e != `object` || !e) return false;
  let t = Object.getPrototypeOf(e);
  return (t === null || t === Object.prototype || Object.getPrototypeOf(t) === null) && !(Symbol.toStringTag in e) && !(Symbol.iterator in e);
}

function EZn() {
  let e = [],
    t = {
      run: n,
      use: r
    };
  return t;
  function n(...t) {
    let n = -1,
      r = t.pop();
    if (typeof r != `function`) throw TypeError(`Expected function as last argument, not ` + r);
    i(null, ...t);
    function i(a, ...o) {
      let s = e[++n],
        c = -1;
      if (a) r(a);else {
        for (; ++c < t.length;) (o[c] === null || o[c] === void 0) && (o[c] = t[c]);
        t = o, s ? DZn(s, i)(...o) : r(null, ...o);
      }
    }
  }
  function r(n) {
    if (typeof n != `function`) throw TypeError("Expected `middelware` to be a function, not " + n);
    return e.push(n), t;
  }
}

function DZn(e, t) {
  let n;
  return r;
  function r(...t) {
    let r = e.length > t.length,
      o;
    r && t.push(i);
    try {
      o = e.apply(this, t);
    } catch (e) {
      let t = e;
      if (r && n) throw t;
      return i(t);
    }
    r || (o && o.then && typeof o.then == `function` ? o.then(a, i) : o instanceof Error ? i(o) : a(o));
  }
  function i(e, ...r) {
    n || (n = true, t(e, ...r));
  }
  function a(e) {
    i(null, e);
  }
}

var Yq = {
  basename: OZn,
  dirname: kZn,
  extname: AZn,
  join: jZn,
  sep: `/`
};
function OZn(e, t) {
  if (t !== void 0 && typeof t != `string`) throw TypeError(`"ext" argument must be a string`);
  Xq(e);
  let n = 0,
    r = -1,
    i = e.length,
    a;
  if (t === void 0 || t.length === 0 || t.length > e.length) {
    for (; i--;) if (e.codePointAt(i) === 47) {
      if (a) {
        n = i + 1;
        break;
      }
    } else r < 0 && (a = true, r = i + 1);
    return r < 0 ? `` : e.slice(n, r);
  }
  if (t === e) return ``;
  let o = -1,
    s = t.length - 1;
  for (; i--;) if (e.codePointAt(i) === 47) {
    if (a) {
      n = i + 1;
      break;
    }
  } else o < 0 && (a = true, o = i + 1), s > -1 && (e.codePointAt(i) === t.codePointAt(s--) ? s < 0 && (r = i) : (s = -1, r = o));
  return n === r ? r = o : r < 0 && (r = e.length), e.slice(n, r);
}

function kZn(e) {
  if (Xq(e), e.length === 0) return `.`;
  let t = -1,
    n = e.length,
    r;
  for (; --n;) if (e.codePointAt(n) === 47) {
    if (r) {
      t = n;
      break;
    }
  } else r ||= true;
  return t < 0 ? e.codePointAt(0) === 47 ? `/` : `.` : t === 1 && e.codePointAt(0) === 47 ? `//` : e.slice(0, t);
}

function AZn(e) {
  Xq(e);
  let t = e.length,
    n = -1,
    r = 0,
    i = -1,
    a = 0,
    o;
  for (; t--;) {
    let s = e.codePointAt(t);
    if (s === 47) {
      if (o) {
        r = t + 1;
        break;
      }
    } else n < 0 && (o = true, n = t + 1), s === 46 ? i < 0 ? i = t : a !== 1 && (a = 1) : i > -1 && (a = -1);
  }
  return i < 0 || n < 0 || a === 0 || a === 1 && i === n - 1 && i === r + 1 ? `` : e.slice(i, n);
}

function jZn(...e) {
  let t = -1,
    n;
  for (; ++t < e.length;) Xq(e[t]), e[t] && (n = n === void 0 ? e[t] : n + `/` + e[t]);
  return n === void 0 ? `.` : MZn(n);
}

function MZn(e) {
  Xq(e);
  let t = e.codePointAt(0) === 47,
    n = NZn(e, !t);
  return n.length === 0 && !t && (n = `.`), n.length > 0 && e.codePointAt(e.length - 1) === 47 && (n += `/`), t ? `/` + n : n;
}

function NZn(e, t) {
  let n = ``,
    r = 0,
    i = -1,
    a = 0,
    o = -1,
    s,
    c;
  for (; ++o <= e.length;) {
    if (o < e.length) s = e.codePointAt(o);else if (s === 47) break;else s = 47;
    if (s === 47) {
      if (i !== o - 1 && a !== 1) {
        if (i !== o - 1 && a === 2) {
          if (n.length < 2 || r !== 2 || n.codePointAt(n.length - 1) !== 46 || n.codePointAt(n.length - 2) !== 46) {
            if (n.length > 2) {
              if (c = n.lastIndexOf(`/`), c !== n.length - 1) {
                c < 0 ? (n = ``, r = 0) : (n = n.slice(0, c), r = n.length - 1 - n.lastIndexOf(`/`)), i = o, a = 0;
                continue;
              }
            } else if (n.length > 0) {
              n = ``, r = 0, i = o, a = 0;
              continue;
            }
          }
          t && (n = n.length > 0 ? n + `/..` : `..`, r = 2);
        } else n.length > 0 ? n += `/` + e.slice(i + 1, o) : n = e.slice(i + 1, o), r = o - i - 1;
      }
      i = o, a = 0;
    } else s === 46 && a > -1 ? a++ : a = -1;
  }
  return n;
}

function Xq(e) {
  if (typeof e != `string`) throw TypeError(`Path must be a string. Received ` + JSON.stringify(e));
}

var PZn = {
  cwd: FZn
};
function FZn() {
  return `/`;
}

function IZn(e) {
  return !!(typeof e == `object` && e && `href` in e && e.href && `protocol` in e && e.protocol && e.auth === void 0);
}

function LZn(e) {
  if (typeof e == `string`) e = new URL(e);else if (!IZn(e)) {
    let t = TypeError('The "path" argument must be of type string or an instance of URL. Received `' + e + "`");
    throw t.code = `ERR_INVALID_ARG_TYPE`, t;
  }
  if (e.protocol !== `file:`) {
    let e = TypeError(`The URL must be of scheme file`);
    throw e.code = `ERR_INVALID_URL_SCHEME`, e;
  }
  return RZn(e);
}

function RZn(e) {
  if (e.hostname !== ``) {
    let e = TypeError(`File URL host must be "localhost" or empty on darwin`);
    throw e.code = `ERR_INVALID_FILE_URL_HOST`, e;
  }
  let t = e.pathname,
    n = -1;
  for (; ++n < t.length;) if (t.codePointAt(n) === 37 && t.codePointAt(n + 1) === 50) {
    let e = t.codePointAt(n + 2);
    if (e === 70 || e === 102) {
      let e = TypeError(`File URL path must not include encoded / characters`);
      throw e.code = `ERR_INVALID_FILE_URL_PATH`, e;
    }
  }
  return decodeURIComponent(t);
}

var zZn = [`history`, `path`, `basename`, `stem`, `extname`, `dirname`];
var BZn = class {
  constructor(e) {
    let t;
    t = e ? IZn(e) ? {
      path: e
    } : typeof e == `string` || WZn(e) ? {
      value: e
    } : e : {}, this.cwd = `cwd` in t ? `` : PZn.cwd(), this.data = {}, this.history = [], this.messages = [], this.value, this.map, this.result, this.stored;
    let n = -1;
    for (; ++n < zZn.length;) {
      let e = zZn[n];
      e in t && t[e] !== void 0 && t[e] !== null && (this[e] = e === `history` ? [...t[e]] : t[e]);
    }
    let r;
    for (r in t) zZn.includes(r) || (this[r] = t[r]);
  }
  get basename() {
    return typeof this.path == `string` ? Yq.basename(this.path) : void 0;
  }
  set basename(e) {
    HZn(e, `basename`), VZn(e, `basename`), this.path = Yq.join(this.dirname || ``, e);
  }
  get dirname() {
    return typeof this.path == `string` ? Yq.dirname(this.path) : void 0;
  }
  set dirname(e) {
    UZn(this.basename, `dirname`), this.path = Yq.join(e || ``, this.basename);
  }
  get extname() {
    return typeof this.path == `string` ? Yq.extname(this.path) : void 0;
  }
  set extname(e) {
    if (VZn(e, `extname`), UZn(this.dirname, `extname`), e) {
      if (e.codePointAt(0) !== 46) throw Error("`extname` must start with `.`");
      if (e.includes(`.`, 1)) throw Error("`extname` cannot contain multiple dots");
    }
    this.path = Yq.join(this.dirname, this.stem + (e || ``));
  }
  get path() {
    return this.history[this.history.length - 1];
  }
  set path(e) {
    IZn(e) && (e = LZn(e)), HZn(e, `path`), this.path !== e && this.history.push(e);
  }
  get stem() {
    return typeof this.path == `string` ? Yq.basename(this.path, this.extname) : void 0;
  }
  set stem(e) {
    HZn(e, `stem`), VZn(e, `stem`), this.path = Yq.join(this.dirname || ``, e + (this.extname || ``));
  }
  fail(e, t, n) {
    let r = this.message(e, t, n);
    throw r.fatal = true, r;
  }
  info(e, t, n) {
    let r = this.message(e, t, n);
    return r.fatal = void 0, r;
  }
  message(e, t, n) {
    let r = new Gq(e, t, n);
    return this.path && (r.name = this.path + `:` + r.name, r.file = this.path), r.fatal = false, this.messages.push(r), r;
  }
  toString(e) {
    return this.value === void 0 ? `` : typeof this.value == `string` ? this.value : new TextDecoder(e || void 0).decode(this.value);
  }
};
function VZn(e, t) {
  if (e && e.includes(Yq.sep)) throw Error("`" + t + "` cannot be a path: did not expect `" + Yq.sep + "`");
}

function HZn(e, t) {
  if (!e) throw Error("`" + t + "` cannot be empty");
}

function UZn(e, t) {
  if (!e) throw Error("Setting `" + t + "` requires `path` to be set too");
}

function WZn(e) {
  return !!(e && typeof e == `object` && `byteLength` in e && `byteOffset` in e);
}

var GZn = function (e) {
  let t = this.constructor.prototype,
    n = t[e],
    r = function () {
      return n.apply(r, arguments);
    };
  return Object.setPrototypeOf(r, t), r;
};
var KZn = toESModule(wZn(), 1);
var qZn = {}.hasOwnProperty;
var JZn = new class e extends GZn {
  constructor() {
    super(`copy`), this.Compiler = void 0, this.Parser = void 0, this.attachers = [], this.compiler = void 0, this.freezeIndex = -1, this.frozen = void 0, this.namespace = {}, this.parser = void 0, this.transformers = EZn();
  }
  copy() {
    let t = new e(),
      n = -1;
    for (; ++n < this.attachers.length;) {
      let e = this.attachers[n];
      t.use(...e);
    }
    return t.data((0, KZn.default)(true, {}, this.namespace)), t;
  }
  data(e, t) {
    return typeof e == `string` ? arguments.length === 2 ? (ZZn(`data`, this.frozen), this.namespace[e] = t, this) : qZn.call(this.namespace, e) && this.namespace[e] || void 0 : e ? (ZZn(`data`, this.frozen), this.namespace = e, this) : this.namespace;
  }
  freeze() {
    if (this.frozen) return this;
    let e = this;
    for (; ++this.freezeIndex < this.attachers.length;) {
      let [t, ...n] = this.attachers[this.freezeIndex];
      if (n[0] === false) continue;
      n[0] === true && (n[0] = void 0);
      let r = t.call(e, ...n);
      typeof r == `function` && this.transformers.use(r);
    }
    return this.frozen = true, this.freezeIndex = 1 / 0, this;
  }
  parse(e) {
    this.freeze();
    let t = Zq(e),
      n = this.parser || this.Parser;
    return YZn(`parse`, n), n(String(t), t);
  }
  process(e, t) {
    let n = this;
    return this.freeze(), YZn(`process`, this.parser || this.Parser), XZn(`process`, this.compiler || this.Compiler), t ? r(void 0, t) : new Promise(r);
    function r(r, i) {
      let a = Zq(e),
        o = n.parse(a);
      n.run(o, a, function (e, t, r) {
        if (e || !t || !r) return s(e);
        let i = t,
          a = n.stringify(i, r);
        tQn(a) ? r.value = a : r.result = a, s(e, r);
      });
      function s(e, n) {
        e || !n ? i(e) : r ? r(n) : t(void 0, n);
      }
    }
  }
  processSync(e) {
    let t = false,
      n;
    return this.freeze(), YZn(`processSync`, this.parser || this.Parser), XZn(`processSync`, this.compiler || this.Compiler), this.process(e, r), $Zn(`processSync`, `process`, t), n;
    function r(e, r) {
      t = true, CZn(e), n = r;
    }
  }
  run(e, t, n) {
    QZn(e), this.freeze();
    let r = this.transformers;
    return !n && typeof t == `function` && (n = t, t = void 0), n ? i(void 0, n) : new Promise(i);
    function i(i, a) {
      let o = Zq(t);
      r.run(e, o, s);
      function s(t, r, o) {
        let s = r || e;
        t ? a(t) : i ? i(s) : n(void 0, s, o);
      }
    }
  }
  runSync(e, t) {
    let n = false,
      r;
    return this.run(e, t, i), $Zn(`runSync`, `run`, n), r;
    function i(e, t) {
      CZn(e), r = t, n = true;
    }
  }
  stringify(e, t) {
    this.freeze();
    let n = Zq(t),
      r = this.compiler || this.Compiler;
    return XZn(`stringify`, r), QZn(e), r(e, n);
  }
  use(e, ...t) {
    let n = this.attachers,
      r = this.namespace;
    if (ZZn(`use`, this.frozen), e != null) {
      if (typeof e == `function`) s(e, t);else if (typeof e == `object`) Array.isArray(e) ? o(e) : a(e);else throw TypeError("Expected usable value, not `" + e + "`");
    }
    return this;
    function i(e) {
      if (typeof e == `function`) s(e, []);else if (typeof e == `object`) {
        if (Array.isArray(e)) {
          let [t, ...n] = e;
          s(t, n);
        } else a(e);
      } else throw TypeError("Expected usable value, not `" + e + "`");
    }
    function a(e) {
      if (!(`plugins` in e) && !(`settings` in e)) throw Error("Expected usable value but received an empty preset, which is probably a mistake: presets typically come with `plugins` and sometimes with `settings`, but this has neither");
      o(e.plugins), e.settings && (r.settings = (0, KZn.default)(true, r.settings, e.settings));
    }
    function o(e) {
      let t = -1;
      if (e != null) {
        if (Array.isArray(e)) for (; ++t < e.length;) i(e[t]);else throw TypeError("Expected a list of plugins, not `" + e + "`");
      }
    }
    function s(e, t) {
      let r = -1,
        i = -1;
      for (; ++r < n.length;) if (n[r][0] === e) {
        i = r;
        break;
      }
      if (i === -1) n.push([e, ...t]);else if (t.length > 0) {
        let [r, ...a] = t,
          o = n[i][1];
        TZn(o) && TZn(r) && (r = (0, KZn.default)(true, o, r)), n[i] = [e, r, ...a];
      }
    }
  }
}().freeze();
function YZn(e, t) {
  if (typeof t != `function`) throw TypeError("Cannot `" + e + "` without `parser`");
}

function XZn(e, t) {
  if (typeof t != `function`) throw TypeError("Cannot `" + e + "` without `compiler`");
}

function ZZn(e, t) {
  if (t) throw Error("Cannot call `" + e + "` on a frozen processor.\nCreate a new processor first, by calling it: use `processor()` instead of `processor`.");
}

function QZn(e) {
  if (!TZn(e) || typeof e.type != `string`) throw TypeError("Expected node, got `" + e + "`");
}

function $Zn(e, t, n) {
  if (!n) throw Error("`" + e + "` finished async. Use `" + t + "` instead");
}

function Zq(e) {
  return eQn(e) ? e : new BZn(e);
}

function eQn(e) {
  return !!(e && typeof e == `object` && `message` in e && `messages` in e);
}

function tQn(e) {
  return typeof e == `string` || nQn(e);
}

function nQn(e) {
  return !!(e && typeof e == `object` && `byteLength` in e && `byteOffset` in e);
}

function rQn() {
  return {
    async: false,
    breaks: false,
    extensions: null,
    gfm: true,
    hooks: null,
    pedantic: false,
    renderer: null,
    silent: false,
    tokenizer: null,
    walkTokens: null
  };
}

var Qq = rQn();
function iQn(e) {
  Qq = e;
}

var $q = {
  exec: () => null
};
function eJ(e, t = ``) {
  let n = typeof e == `string` ? e : e.source,
    r = {
      replace: (e, t) => {
        let i = typeof t == `string` ? t : t.source;
        return i = i.replace(tJ.caret, `$1`), n = n.replace(e, i), r;
      },
      getRegex: () => new RegExp(n, t)
    };
  return r;
}

var aQn = (() => {
  try {
    return true;
  } catch {
    return false;
  }
})();
var tJ = {
  codeRemoveIndent: /^(?: {1,4}| {0,3}\t)/gm,
  outputLinkReplace: /\\([\[\]])/g,
  indentCodeCompensation: /^(\s+)(?:```)/,
  beginningSpace: /^\s+/,
  endingHash: /#$/,
  startingSpaceChar: /^ /,
  endingSpaceChar: / $/,
  nonSpaceChar: /[^ ]/,
  newLineCharGlobal: /\n/g,
  tabCharGlobal: /\t/g,
  multipleSpaceGlobal: /\s+/g,
  blankLine: /^[ \t]*$/,
  doubleBlankLine: /\n[ \t]*\n[ \t]*$/,
  blockquoteStart: /^ {0,3}>/,
  blockquoteSetextReplace: /\n {0,3}((?:=+|-+) *)(?=\n|$)/g,
  blockquoteSetextReplace2: /^ {0,3}>[ \t]?/gm,
  listReplaceNesting: /^ {1,4}(?=( {4})*[^ ])/g,
  listIsTask: /^\[[ xX]\] +\S/,
  listReplaceTask: /^\[[ xX]\] +/,
  listTaskCheckbox: /\[[ xX]\]/,
  anyLine: /\n.*\n/,
  hrefBrackets: /^<(.*)>$/,
  tableDelimiter: /[:|]/,
  tableAlignChars: /^\||\| *$/g,
  tableRowBlankLine: /\n[ \t]*$/,
  tableAlignRight: /^ *-+: *$/,
  tableAlignCenter: /^ *:-+: *$/,
  tableAlignLeft: /^ *:-+ *$/,
  startATag: /^<a /i,
  endATag: /^<\/a>/i,
  startPreScriptTag: /^<(pre|code|kbd|script)(\s|>)/i,
  endPreScriptTag: /^<\/(pre|code|kbd|script)(\s|>)/i,
  startAngleBracket: /^</,
  endAngleBracket: />$/,
  pedanticHrefTitle: /^([^'"]*[^\s])\s+(['"])(.*)\2/,
  unicodeAlphaNumeric: /[\p{L}\p{N}]/u,
  escapeTest: /[&<>"']/,
  escapeReplace: /[&<>"']/g,
  escapeTestNoEncode: /[<>"']|&(?!(#\d{1,7}|#[Xx][a-fA-F0-9]{1,6}|\w+);)/,
  escapeReplaceNoEncode: /[<>"']|&(?!(#\d{1,7}|#[Xx][a-fA-F0-9]{1,6}|\w+);)/g,
  caret: /(^|[^\[])\^/g,
  percentDecode: /%25/g,
  findPipe: /\|/g,
  splitPipe: / \|/,
  slashPipe: /\\\|/g,
  carriageReturn: /\r\n|\r/g,
  spaceLine: /^ +$/gm,
  notSpaceStart: /^\S*/,
  endingNewline: /\n$/,
  listItemRegex: e => RegExp(`^( {0,3}${e})((?:[	 ][^\\n]*)?(?:\\n|$))`),
  nextBulletRegex: e => RegExp(`^ {0,${Math.min(3, e - 1)}}(?:[*+-]|\\d{1,9}[.)])((?:[ 	][^\\n]*)?(?:\\n|$))`),
  hrRegex: e => RegExp(`^ {0,${Math.min(3, e - 1)}}((?:- *){3,}|(?:_ *){3,}|(?:\\* *){3,})(?:\\n+|$)`),
  fencesBeginRegex: e => RegExp(`^ {0,${Math.min(3, e - 1)}}(?:\`\`\`|~~~)`),
  headingBeginRegex: e => RegExp(`^ {0,${Math.min(3, e - 1)}}#`),
  htmlBeginRegex: e => RegExp(`^ {0,${Math.min(3, e - 1)}}<(?:[a-z].*>|!--)`, `i`),
  blockquoteBeginRegex: e => RegExp(`^ {0,${Math.min(3, e - 1)}}>`)
};
var oQn = /^(?:[ \t]*(?:\n|$))+/;
var sQn = /^((?: {4}| {0,3}\t)[^\n]+(?:\n(?:[ \t]*(?:\n|$))*)?)+/;
var cQn = /^ {0,3}(`{3,}(?=[^`\n]*(?:\n|$))|~{3,})([^\n]*)(?:\n|$)(?:|([\s\S]*?)(?:\n|$))(?: {0,3}\1[~`]* *(?=\n|$)|$)/;
var nJ = /^ {0,3}((?:-[\t ]*){3,}|(?:_[ \t]*){3,}|(?:\*[ \t]*){3,})(?:\n+|$)/;
var lQn = /^ {0,3}(#{1,6})(?=\s|$)(.*)(?:\n+|$)/;
var uQn = / {0,3}(?:[*+-]|\d{1,9}[.)])/;
var dQn = /^(?!bull |blockCode|fences|blockquote|heading|html|table)((?:.|\n(?!\s*?\n|bull |blockCode|fences|blockquote|heading|html|table))+?)\n {0,3}(=+|-+) *(?:\n+|$)/;
var fQn = eJ(dQn).replace(/bull/g, uQn).replace(/blockCode/g, /(?: {4}| {0,3}\t)/).replace(/fences/g, / {0,3}(?:`{3,}|~{3,})/).replace(/blockquote/g, / {0,3}>/).replace(/heading/g, / {0,3}#{1,6}/).replace(/html/g, / {0,3}<[^\n>]+>\n/).replace(/\|table/g, ``).getRegex();
var pQn = eJ(dQn).replace(/bull/g, uQn).replace(/blockCode/g, /(?: {4}| {0,3}\t)/).replace(/fences/g, / {0,3}(?:`{3,}|~{3,})/).replace(/blockquote/g, / {0,3}>/).replace(/heading/g, / {0,3}#{1,6}/).replace(/html/g, / {0,3}<[^\n>]+>\n/).replace(/table/g, / {0,3}\|?(?:[:\- ]*\|)+[\:\- ]*\n/).getRegex();
var mQn = /^([^\n]+(?:\n(?!hr|heading|lheading|blockquote|fences|list|html|table| +\n)[^\n]+)*)/;
var hQn = /^[^\n]+/;
var gQn = /(?!\s*\])(?:\\[\s\S]|[^\[\]\\])+/;
var _Qn = eJ(/^ {0,3}\[(label)\]: *(?:\n[ \t]*)?([^<\s][^\s]*|<.*?>)(?:(?: +(?:\n[ \t]*)?| *\n[ \t]*)(title))? *(?:\n+|$)/).replace(`label`, gQn).replace(`title`, /(?:"(?:\\"?|[^"\\])*"|'[^'\n]*(?:\n[^'\n]+)*\n?'|\([^()]*\))/).getRegex();
var vQn = eJ(/^(bull)([ \t][^\n]+?)?(?:\n|$)/).replace(/bull/g, uQn).getRegex();
var rJ = `address|article|aside|base|basefont|blockquote|body|caption|center|col|colgroup|dd|details|dialog|dir|div|dl|dt|fieldset|figcaption|figure|footer|form|frame|frameset|h[1-6]|head|header|hr|html|iframe|legend|li|link|main|menu|menuitem|meta|nav|noframes|ol|optgroup|option|p|param|search|section|summary|table|tbody|td|tfoot|th|thead|title|tr|track|ul`;
var yQn = /<!--(?:-?>|[\s\S]*?(?:-->|$))/;
var bQn = eJ(`^ {0,3}(?:<(script|pre|style|textarea)[\\s>][\\s\\S]*?(?:</\\1>[^\\n]*\\n+|$)|comment[^\\n]*(\\n+|$)|<\\?[\\s\\S]*?(?:\\?>\\n*|$)|<![A-Z][\\s\\S]*?(?:>\\n*|$)|<!\\[CDATA\\[[\\s\\S]*?(?:\\]\\]>\\n*|$)|</?(tag)(?: +|\\n|/?>)[\\s\\S]*?(?:(?:\\n[ 	]*)+\\n|$)|<(?!script|pre|style|textarea)([a-z][\\w-]*)(?:attribute)*? */?>(?=[ \\t]*(?:\\n|$))[\\s\\S]*?(?:(?:\\n[ 	]*)+\\n|$)|</(?!script|pre|style|textarea)[a-z][\\w-]*\\s*>(?=[ \\t]*(?:\\n|$))[\\s\\S]*?(?:(?:\\n[ 	]*)+\\n|$))`, `i`).replace(`comment`, yQn).replace(`tag`, rJ).replace(`attribute`, / +[a-zA-Z:_][\w.:-]*(?: *= *"[^"\n]*"| *= *'[^'\n]*'| *= *[^\s"'=<>`]+)?/).getRegex();
var xQn = eJ(mQn).replace(`hr`, nJ).replace(`heading`, ` {0,3}#{1,6}(?:\\s|$)`).replace(`|lheading`, ``).replace(`|table`, ``).replace(`blockquote`, ` {0,3}>`).replace(`fences`, " {0,3}(?:`{3,}(?=[^`\\n]*\\n)|~{3,})[^\\n]*\\n").replace(`list`, ` {0,3}(?:[*+-]|1[.)])[ \\t]`).replace(`html`, `</?(?:tag)(?: +|\\n|/?>)|<(?:script|pre|style|textarea|!--)`).replace(`tag`, rJ).getRegex();
var SQn = {
  blockquote: eJ(/^( {0,3}> ?(paragraph|[^\n]*)(?:\n|$))+/).replace(`paragraph`, xQn).getRegex(),
  code: sQn,
  def: _Qn,
  fences: cQn,
  heading: lQn,
  hr: nJ,
  html: bQn,
  lheading: fQn,
  list: vQn,
  newline: oQn,
  paragraph: xQn,
  table: $q,
  text: hQn
};
var CQn = eJ(`^ *([^\\n ].*)\\n {0,3}((?:\\| *)?:?-+:? *(?:\\| *:?-+:? *)*(?:\\| *)?)(?:\\n((?:(?! *\\n|hr|heading|blockquote|code|fences|list|html).*(?:\\n|$))*)\\n*|$)`).replace(`hr`, nJ).replace(`heading`, ` {0,3}#{1,6}(?:\\s|$)`).replace(`blockquote`, ` {0,3}>`).replace(`code`, `(?: {4}| {0,3}	)[^\\n]`).replace(`fences`, " {0,3}(?:`{3,}(?=[^`\\n]*\\n)|~{3,})[^\\n]*\\n").replace(`list`, ` {0,3}(?:[*+-]|1[.)])[ \\t]`).replace(`html`, `</?(?:tag)(?: +|\\n|/?>)|<(?:script|pre|style|textarea|!--)`).replace(`tag`, rJ).getRegex();
var wQn = {
  ...SQn,
  lheading: pQn,
  table: CQn,
  paragraph: eJ(mQn).replace(`hr`, nJ).replace(`heading`, ` {0,3}#{1,6}(?:\\s|$)`).replace(`|lheading`, ``).replace(`table`, CQn).replace(`blockquote`, ` {0,3}>`).replace(`fences`, " {0,3}(?:`{3,}(?=[^`\\n]*\\n)|~{3,})[^\\n]*\\n").replace(`list`, ` {0,3}(?:[*+-]|1[.)])[ \\t]`).replace(`html`, `</?(?:tag)(?: +|\\n|/?>)|<(?:script|pre|style|textarea|!--)`).replace(`tag`, rJ).getRegex()
};
var TQn = {
  ...SQn,
  html: eJ(`^ *(?:comment *(?:\\n|\\s*$)|<(tag)[\\s\\S]+?</\\1> *(?:\\n{2,}|\\s*$)|<tag(?:"[^"]*"|'[^']*'|\\s[^'"/>\\s]*)*?/?> *(?:\\n{2,}|\\s*$))`).replace(`comment`, yQn).replace(/tag/g, `(?!(?:a|em|strong|small|s|cite|q|dfn|abbr|data|time|code|var|samp|kbd|sub|sup|i|b|u|mark|ruby|rt|rp|bdi|bdo|span|br|wbr|ins|del|img)\\b)\\w+(?!:|[^\\w\\s@]*@)\\b`).getRegex(),
  def: /^ *\[([^\]]+)\]: *<?([^\s>]+)>?(?: +(["(][^\n]+[")]))? *(?:\n+|$)/,
  heading: /^(#{1,6})(.*)(?:\n+|$)/,
  fences: $q,
  lheading: /^(.+?)\n {0,3}(=+|-+) *(?:\n+|$)/,
  paragraph: eJ(mQn).replace(`hr`, nJ).replace(`heading`, ` *#{1,6} *[^
]`).replace(`lheading`, fQn).replace(`|table`, ``).replace(`blockquote`, ` {0,3}>`).replace(`|fences`, ``).replace(`|list`, ``).replace(`|html`, ``).replace(`|tag`, ``).getRegex()
};
var EQn = /^\\([!"#$%&'()*+,\-./:;<=>?@\[\]\\^_`{|}~])/;
var DQn = /^(`+)([^`]|[^`][\s\S]*?[^`])\1(?!`)/;
var OQn = /^( {2,}|\\)\n(?!\s*$)/;
var kQn = /^(`+|[^`])(?:(?= {2,}\n)|[\s\S]*?(?:(?=[\\<!\[`*_]|\b_|$)|[^ ](?= {2,}\n)))/;
var iJ = /[\p{P}\p{S}]/u;
var aJ = /[\s\p{P}\p{S}]/u;
var AQn = /[^\s\p{P}\p{S}]/u;
var jQn = eJ(/^((?![*_])punctSpace)/, `u`).replace(/punctSpace/g, aJ).getRegex();
var MQn = /(?!~)[\p{P}\p{S}]/u;
var NQn = /(?!~)[\s\p{P}\p{S}]/u;
var PQn = /(?:[^\s\p{P}\p{S}]|~)/u;
var FQn = eJ(/link|precode-code|html/, `g`).replace(`link`, /\[(?:[^\[\]`]|(?<a>`+)[^`]+\k<a>(?!`))*?\]\((?:\\[\s\S]|[^\\\(\)]|\((?:\\[\s\S]|[^\\\(\)])*\))*\)/).replace(`precode-`, aQn ? "(?<!`)()" : "(^^|[^`])").replace(`code`, /(?<b>`+)[^`]+\k<b>(?!`)/).replace(`html`, /<(?! )[^<>]*?>/).getRegex();
var IQn = /^(?:\*+(?:((?!\*)punct)|([^\s*]))?)|^_+(?:((?!_)punct)|([^\s_]))?/;
var LQn = eJ(IQn, `u`).replace(/punct/g, iJ).getRegex();
var RQn = eJ(IQn, `u`).replace(/punct/g, MQn).getRegex();
var zQn = `^[^_*]*?__[^_*]*?\\*[^_*]*?(?=__)|[^*]+(?=[^*])|(?!\\*)punct(\\*+)(?=[\\s]|$)|notPunctSpace(\\*+)(?!\\*)(?=punctSpace|$)|(?!\\*)punctSpace(\\*+)(?=notPunctSpace)|[\\s](\\*+)(?!\\*)(?=punct)|(?!\\*)punct(\\*+)(?!\\*)(?=punct)|notPunctSpace(\\*+)(?=notPunctSpace)`;
var BQn = eJ(zQn, `gu`).replace(/notPunctSpace/g, AQn).replace(/punctSpace/g, aJ).replace(/punct/g, iJ).getRegex();
var VQn = eJ(zQn, `gu`).replace(/notPunctSpace/g, PQn).replace(/punctSpace/g, NQn).replace(/punct/g, MQn).getRegex();
var HQn = eJ(`^[^_*]*?\\*\\*[^_*]*?_[^_*]*?(?=\\*\\*)|[^_]+(?=[^_])|(?!_)punct(_+)(?=[\\s]|$)|notPunctSpace(_+)(?!_)(?=punctSpace|$)|(?!_)punctSpace(_+)(?=notPunctSpace)|[\\s](_+)(?!_)(?=punct)|(?!_)punct(_+)(?!_)(?=punct)`, `gu`).replace(/notPunctSpace/g, AQn).replace(/punctSpace/g, aJ).replace(/punct/g, iJ).getRegex();
var UQn = eJ(/^~~?(?:((?!~)punct)|[^\s~])/, `u`).replace(/punct/g, iJ).getRegex();
var WQn = eJ(`^[^~]+(?=[^~])|(?!~)punct(~~?)(?=[\\s]|$)|notPunctSpace(~~?)(?!~)(?=punctSpace|$)|(?!~)punctSpace(~~?)(?=notPunctSpace)|[\\s](~~?)(?!~)(?=punct)|(?!~)punct(~~?)(?!~)(?=punct)|notPunctSpace(~~?)(?=notPunctSpace)`, `gu`).replace(/notPunctSpace/g, AQn).replace(/punctSpace/g, aJ).replace(/punct/g, iJ).getRegex();
var GQn = eJ(/\\(punct)/, `gu`).replace(/punct/g, iJ).getRegex();
var KQn = eJ(/^<(scheme:[^\s\x00-\x1f<>]*|email)>/).replace(`scheme`, /[a-zA-Z][a-zA-Z0-9+.-]{1,31}/).replace(`email`, /[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+(@)[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+(?![-_])/).getRegex();
var qQn = eJ(yQn).replace(`(?:-->|$)`, `-->`).getRegex();
var JQn = eJ(`^comment|^</[a-zA-Z][\\w:-]*\\s*>|^<[a-zA-Z][\\w-]*(?:attribute)*?\\s*/?>|^<\\?[\\s\\S]*?\\?>|^<![a-zA-Z]+\\s[\\s\\S]*?>|^<!\\[CDATA\\[[\\s\\S]*?\\]\\]>`).replace(`comment`, qQn).replace(`attribute`, /\s+[a-zA-Z:_][\w.:-]*(?:\s*=\s*"[^"]*"|\s*=\s*'[^']*'|\s*=\s*[^\s"'=<>`]+)?/).getRegex();
var oJ = /(?:\[(?:\\[\s\S]|[^\[\]\\])*\]|\\[\s\S]|`+(?!`)[^`]*?`+(?!`)|``+(?=\])|[^\[\]\\`])*?/;
var YQn = eJ(/^!?\[(label)\]\(\s*(href)(?:(?:[ \t]+(?:\n[ \t]*)?|\n[ \t]*)(title))?\s*\)/).replace(`label`, oJ).replace(`href`, /<(?:\\.|[^\n<>\\])+>|[^ \t\n\x00-\x1f]*/).replace(`title`, /"(?:\\"?|[^"\\])*"|'(?:\\'?|[^'\\])*'|\((?:\\\)?|[^)\\])*\)/).getRegex();
var XQn = eJ(/^!?\[(label)\]\[(ref)\]/).replace(`label`, oJ).replace(`ref`, gQn).getRegex();
var ZQn = eJ(/^!?\[(ref)\](?:\[\])?/).replace(`ref`, gQn).getRegex();
var QQn = eJ(`reflink|nolink(?!\\()`, `g`).replace(`reflink`, XQn).replace(`nolink`, ZQn).getRegex();
var $Qn = /[hH][tT][tT][pP][sS]?|[fF][tT][pP]/;
var e$n = {
  _backpedal: $q,
  anyPunctuation: GQn,
  autolink: KQn,
  blockSkip: FQn,
  br: OQn,
  code: DQn,
  del: $q,
  delLDelim: $q,
  delRDelim: $q,
  emStrongLDelim: LQn,
  emStrongRDelimAst: BQn,
  emStrongRDelimUnd: HQn,
  escape: EQn,
  link: YQn,
  nolink: ZQn,
  punctuation: jQn,
  reflink: XQn,
  reflinkSearch: QQn,
  tag: JQn,
  text: kQn,
  url: $q
};
var t$n = {
  ...e$n,
  link: eJ(/^!?\[(label)\]\((.*?)\)/).replace(`label`, oJ).getRegex(),
  reflink: eJ(/^!?\[(label)\]\s*\[([^\]]*)\]/).replace(`label`, oJ).getRegex()
};
var n$n = {
  ...e$n,
  emStrongRDelimAst: VQn,
  emStrongLDelim: RQn,
  delLDelim: UQn,
  delRDelim: WQn,
  url: eJ(/^((?:protocol):\/\/|www\.)(?:[a-zA-Z0-9\-]+\.?)+[^\s<]*|^email/).replace(`protocol`, $Qn).replace(`email`, /[A-Za-z0-9._+-]+(@)[a-zA-Z0-9-_]+(?:\.[a-zA-Z0-9-_]*[a-zA-Z0-9])+(?![-_])/).getRegex(),
  _backpedal: /(?:[^?!.,:;*_'"~()&]+|\([^)]*\)|&(?![a-zA-Z0-9]+;$)|[?!.,:;*_'"~)]+(?!$))+/,
  del: /^(~~?)(?=[^\s~])((?:\\[\s\S]|[^\\])*?(?:\\[\s\S]|[^\s~\\]))\1(?=[^~]|$)/,
  text: eJ(/^([`~]+|[^`~])(?:(?= {2,}\n)|(?=[a-zA-Z0-9.!#$%&'*+\/=?_`{\|}~-]+@)|[\s\S]*?(?:(?=[\\<!\[`*~_]|\b_|protocol:\/\/|www\.|$)|[^ ](?= {2,}\n)|[^a-zA-Z0-9.!#$%&'*+\/=?_`{\|}~-](?=[a-zA-Z0-9.!#$%&'*+\/=?_`{\|}~-]+@)))/).replace(`protocol`, $Qn).getRegex()
};
var r$n = {
  ...n$n,
  br: eJ(OQn).replace(`{2,}`, `*`).getRegex(),
  text: eJ(n$n.text).replace(`\\b_`, `\\b_| {2,}\\n`).replace(/\{2,\}/g, `*`).getRegex()
};
var sJ = {
  normal: SQn,
  gfm: wQn,
  pedantic: TQn
};
var cJ = {
  normal: e$n,
  gfm: n$n,
  breaks: r$n,
  pedantic: t$n
};
var i$n = {
  "&": `&amp;`,
  "<": `&lt;`,
  ">": `&gt;`,
  '"': `&quot;`,
  "'": `&#39;`
};
var a$n = e => i$n[e];
function lJ(e, t) {
  if (t) {
    if (tJ.escapeTest.test(e)) return e.replace(tJ.escapeReplace, a$n);
  } else if (tJ.escapeTestNoEncode.test(e)) return e.replace(tJ.escapeReplaceNoEncode, a$n);
  return e;
}

function o$n(e) {
  try {
    e = encodeURI(e).replace(tJ.percentDecode, `%`);
  } catch {
    return null;
  }
  return e;
}

function s$n(e, t) {
  let n = e.replace(tJ.findPipe, (e, t, n) => {
      let r = false,
        i = t;
      for (; --i >= 0 && n[i] === `\\`;) r = !r;
      return r ? `|` : ` |`;
    }).split(tJ.splitPipe),
    r = 0;
  if (n[0].trim() || n.shift(), n.length > 0 && !n.at(-1)?.trim() && n.pop(), t) {
    if (n.length > t) n.splice(t);else for (; n.length < t;) n.push(``);
  }
  for (; r < n.length; r++) n[r] = n[r].trim().replace(tJ.slashPipe, `|`);
  return n;
}

function uJ(e, t, n) {
  let r = e.length;
  if (r === 0) return ``;
  let i = 0;
  for (; i < r;) {
    let a = e.charAt(r - i - 1);
    if (a === t && !n) i++;else if (a !== t && n) i++;else break;
  }
  return e.slice(0, r - i);
}

function c$n(e, t) {
  if (e.indexOf(t[1]) === -1) return -1;
  let n = 0;
  for (let r = 0; r < e.length; r++) if (e[r] === `\\`) r++;else if (e[r] === t[0]) n++;else if (e[r] === t[1] && (n--, n < 0)) return r;
  return n > 0 ? -2 : -1;
}

function l$n(e, t = 0) {
  let n = t,
    r = ``;
  for (let t of e) if (t === `	`) {
    let e = 4 - n % 4;
    r += ` `.repeat(e), n += e;
  } else r += t, n++;
  return r;
}

function u$n(e, t, n, r, i) {
  let a = t.href,
    o = t.title || null,
    s = e[1].replace(i.other.outputLinkReplace, `$1`);
  r.state.inLink = true;
  let c = {
    type: e[0].charAt(0) === `!` ? `image` : `link`,
    raw: n,
    href: a,
    title: o,
    text: s,
    tokens: r.inlineTokens(s)
  };
  return r.state.inLink = false, c;
}

function d$n(e, t, n) {
  let r = e.match(n.other.indentCodeCompensation);
  if (r === null) return t;
  let i = r[1];
  return t.split(`
`).map(e => {
    let t = e.match(n.other.beginningSpace);
    if (t === null) return e;
    let [r] = t;
    return r.length >= i.length ? e.slice(i.length) : e;
  }).join(`
`);
}

var dJ = class {
  options;
  rules;
  lexer;
  constructor(e) {
    this.options = e || Qq;
  }
  space(e) {
    let t = this.rules.block.newline.exec(e);
    if (t && t[0].length > 0) return {
      type: `space`,
      raw: t[0]
    };
  }
  code(e) {
    let t = this.rules.block.code.exec(e);
    if (t) {
      let e = t[0].replace(this.rules.other.codeRemoveIndent, ``);
      return {
        type: `code`,
        raw: t[0],
        codeBlockStyle: `indented`,
        text: this.options.pedantic ? e : uJ(e, `
`)
      };
    }
  }
  fences(e) {
    let t = this.rules.block.fences.exec(e);
    if (t) {
      let e = t[0],
        n = d$n(e, t[3] || ``, this.rules);
      return {
        type: `code`,
        raw: e,
        lang: t[2] ? t[2].trim().replace(this.rules.inline.anyPunctuation, `$1`) : t[2],
        text: n
      };
    }
  }
  heading(e) {
    let t = this.rules.block.heading.exec(e);
    if (t) {
      let e = t[2].trim();
      if (this.rules.other.endingHash.test(e)) {
        let t = uJ(e, `#`);
        (this.options.pedantic || !t || this.rules.other.endingSpaceChar.test(t)) && (e = t.trim());
      }
      return {
        type: `heading`,
        raw: t[0],
        depth: t[1].length,
        text: e,
        tokens: this.lexer.inline(e)
      };
    }
  }
  hr(e) {
    let t = this.rules.block.hr.exec(e);
    if (t) return {
      type: `hr`,
      raw: uJ(t[0], `
`)
    };
  }
  blockquote(e) {
    let t = this.rules.block.blockquote.exec(e);
    if (t) {
      let e = uJ(t[0], `
`).split(`
`),
        n = ``,
        r = ``,
        i = [];
      for (; e.length > 0;) {
        let t = false,
          a = [],
          o = 0;
        for (; o < e.length; o++) if (this.rules.other.blockquoteStart.test(e[o])) a.push(e[o]), t = true;else if (!t) a.push(e[o]);else break;
        e = e.slice(o);
        let s = a.join(`
`),
          c = s.replace(this.rules.other.blockquoteSetextReplace, `
    $1`).replace(this.rules.other.blockquoteSetextReplace2, ``);
        n = n ? `${n}
${s}` : s, r = r ? `${r}
${c}` : c;
        let l = this.lexer.state.top;
        if (this.lexer.state.top = true, this.lexer.blockTokens(c, i, true), this.lexer.state.top = l, e.length === 0) break;
        let u = i.at(-1);
        if (u?.type === `code`) break;
        if (u?.type === `blockquote`) {
          let t = u,
            a = t.raw + `
` + e.join(`
`),
            o = this.blockquote(a);
          i[i.length - 1] = o, n = n.substring(0, n.length - t.raw.length) + o.raw, r = r.substring(0, r.length - t.text.length) + o.text;
          break;
        }
        if (u?.type === `list`) {
          let t = u,
            a = t.raw + `
` + e.join(`
`),
            o = this.list(a);
          i[i.length - 1] = o, n = n.substring(0, n.length - u.raw.length) + o.raw, r = r.substring(0, r.length - t.raw.length) + o.raw, e = a.substring(i.at(-1).raw.length).split(`
`);
        }
      }
      return {
        type: `blockquote`,
        raw: n,
        tokens: i,
        text: r
      };
    }
  }
  list(e) {
    let t = this.rules.block.list.exec(e);
    if (t) {
      let n = t[1].trim(),
        r = n.length > 1,
        i = {
          type: `list`,
          raw: ``,
          ordered: r,
          start: r ? +n.slice(0, -1) : ``,
          loose: false,
          items: []
        };
      n = r ? `\\d{1,9}\\${n.slice(-1)}` : `\\${n}`, this.options.pedantic && (n = r ? n : `[*+-]`);
      let a = this.rules.other.listItemRegex(n),
        o = false;
      for (; e;) {
        let n = false,
          r = ``,
          s = ``;
        if (!(t = a.exec(e)) || this.rules.block.hr.test(e)) break;
        r = t[0], e = e.substring(r.length);
        let c = l$n(t[2].split(`
`, 1)[0], t[1].length),
          l = e.split(`
`, 1)[0],
          u = !c.trim(),
          d = 0;
        if (this.options.pedantic ? (d = 2, s = c.trimStart()) : u ? d = t[1].length + 1 : (d = c.search(this.rules.other.nonSpaceChar), d = d > 4 ? 1 : d, s = c.slice(d), d += t[1].length), u && this.rules.other.blankLine.test(l) && (r += l + `
`, e = e.substring(l.length + 1), n = true), !n) {
          let t = this.rules.other.nextBulletRegex(d),
            n = this.rules.other.hrRegex(d),
            i = this.rules.other.fencesBeginRegex(d),
            a = this.rules.other.headingBeginRegex(d),
            o = this.rules.other.htmlBeginRegex(d),
            f = this.rules.other.blockquoteBeginRegex(d);
          for (; e;) {
            let p = e.split(`
`, 1)[0],
              m;
            if (l = p, this.options.pedantic ? (l = l.replace(this.rules.other.listReplaceNesting, `  `), m = l) : m = l.replace(this.rules.other.tabCharGlobal, `    `), i.test(l) || a.test(l) || o.test(l) || f.test(l) || t.test(l) || n.test(l)) break;
            if (m.search(this.rules.other.nonSpaceChar) >= d || !l.trim()) s += `
` + m.slice(d);else {
              if (u || c.replace(this.rules.other.tabCharGlobal, `    `).search(this.rules.other.nonSpaceChar) >= 4 || i.test(c) || a.test(c) || n.test(c)) break;
              s += `
` + l;
            }
            u = !l.trim(), r += p + `
`, e = e.substring(p.length + 1), c = m.slice(d);
          }
        }
        i.loose || (o ? i.loose = true : this.rules.other.doubleBlankLine.test(r) && (o = true)), i.items.push({
          type: `list_item`,
          raw: r,
          task: !!this.options.gfm && this.rules.other.listIsTask.test(s),
          loose: false,
          text: s,
          tokens: []
        }), i.raw += r;
      }
      let s = i.items.at(-1);
      if (s) s.raw = s.raw.trimEnd(), s.text = s.text.trimEnd();else return;
      i.raw = i.raw.trimEnd();
      for (let e of i.items) {
        if (this.lexer.state.top = false, e.tokens = this.lexer.blockTokens(e.text, []), e.task) {
          if (e.text = e.text.replace(this.rules.other.listReplaceTask, ``), e.tokens[0]?.type === `text` || e.tokens[0]?.type === `paragraph`) {
            e.tokens[0].raw = e.tokens[0].raw.replace(this.rules.other.listReplaceTask, ``), e.tokens[0].text = e.tokens[0].text.replace(this.rules.other.listReplaceTask, ``);
            for (let e = this.lexer.inlineQueue.length - 1; e >= 0; e--) if (this.rules.other.listIsTask.test(this.lexer.inlineQueue[e].src)) {
              this.lexer.inlineQueue[e].src = this.lexer.inlineQueue[e].src.replace(this.rules.other.listReplaceTask, ``);
              break;
            }
          }
          let t = this.rules.other.listTaskCheckbox.exec(e.raw);
          if (t) {
            let n = {
              type: `checkbox`,
              raw: t[0] + ` `,
              checked: t[0] !== `[ ]`
            };
            e.checked = n.checked, i.loose ? e.tokens[0] && [`paragraph`, `text`].includes(e.tokens[0].type) && `tokens` in e.tokens[0] && e.tokens[0].tokens ? (e.tokens[0].raw = n.raw + e.tokens[0].raw, e.tokens[0].text = n.raw + e.tokens[0].text, e.tokens[0].tokens.unshift(n)) : e.tokens.unshift({
              type: `paragraph`,
              raw: n.raw,
              text: n.raw,
              tokens: [n]
            }) : e.tokens.unshift(n);
          }
        }
        if (!i.loose) {
          let t = e.tokens.filter(e => e.type === `space`);
          i.loose = t.length > 0 && t.some(e => this.rules.other.anyLine.test(e.raw));
        }
      }
      if (i.loose) for (let e of i.items) {
        e.loose = true;
        for (let t of e.tokens) t.type === `text` && (t.type = `paragraph`);
      }
      return i;
    }
  }
  html(e) {
    let t = this.rules.block.html.exec(e);
    if (t) return {
      type: `html`,
      block: true,
      raw: t[0],
      pre: t[1] === `pre` || t[1] === `script` || t[1] === `style`,
      text: t[0]
    };
  }
  def(e) {
    let t = this.rules.block.def.exec(e);
    if (t) {
      let e = t[1].toLowerCase().replace(this.rules.other.multipleSpaceGlobal, ` `),
        n = t[2] ? t[2].replace(this.rules.other.hrefBrackets, `$1`).replace(this.rules.inline.anyPunctuation, `$1`) : ``,
        r = t[3] ? t[3].substring(1, t[3].length - 1).replace(this.rules.inline.anyPunctuation, `$1`) : t[3];
      return {
        type: `def`,
        tag: e,
        raw: t[0],
        href: n,
        title: r
      };
    }
  }
  table(e) {
    let t = this.rules.block.table.exec(e);
    if (!t || !this.rules.other.tableDelimiter.test(t[2])) return;
    let n = s$n(t[1]),
      r = t[2].replace(this.rules.other.tableAlignChars, ``).split(`|`),
      i = t[3]?.trim() ? t[3].replace(this.rules.other.tableRowBlankLine, ``).split(`
`) : [],
      a = {
        type: `table`,
        raw: t[0],
        header: [],
        align: [],
        rows: []
      };
    if (n.length === r.length) {
      for (let e of r) this.rules.other.tableAlignRight.test(e) ? a.align.push(`right`) : this.rules.other.tableAlignCenter.test(e) ? a.align.push(`center`) : this.rules.other.tableAlignLeft.test(e) ? a.align.push(`left`) : a.align.push(null);
      for (let e = 0; e < n.length; e++) a.header.push({
        text: n[e],
        tokens: this.lexer.inline(n[e]),
        header: true,
        align: a.align[e]
      });
      for (let e of i) a.rows.push(s$n(e, a.header.length).map((e, t) => ({
        text: e,
        tokens: this.lexer.inline(e),
        header: false,
        align: a.align[t]
      })));
      return a;
    }
  }
  lheading(e) {
    let t = this.rules.block.lheading.exec(e);
    if (t) {
      let e = t[1].trim();
      return {
        type: `heading`,
        raw: t[0],
        depth: t[2].charAt(0) === `=` ? 1 : 2,
        text: e,
        tokens: this.lexer.inline(e)
      };
    }
  }
  paragraph(e) {
    let t = this.rules.block.paragraph.exec(e);
    if (t) {
      let e = t[1].charAt(t[1].length - 1) === `
` ? t[1].slice(0, -1) : t[1];
      return {
        type: `paragraph`,
        raw: t[0],
        text: e,
        tokens: this.lexer.inline(e)
      };
    }
  }
  text(e) {
    let t = this.rules.block.text.exec(e);
    if (t) return {
      type: `text`,
      raw: t[0],
      text: t[0],
      tokens: this.lexer.inline(t[0])
    };
  }
  escape(e) {
    let t = this.rules.inline.escape.exec(e);
    if (t) return {
      type: `escape`,
      raw: t[0],
      text: t[1]
    };
  }
  tag(e) {
    let t = this.rules.inline.tag.exec(e);
    if (t) return !this.lexer.state.inLink && this.rules.other.startATag.test(t[0]) ? this.lexer.state.inLink = true : this.lexer.state.inLink && this.rules.other.endATag.test(t[0]) && (this.lexer.state.inLink = false), !this.lexer.state.inRawBlock && this.rules.other.startPreScriptTag.test(t[0]) ? this.lexer.state.inRawBlock = true : this.lexer.state.inRawBlock && this.rules.other.endPreScriptTag.test(t[0]) && (this.lexer.state.inRawBlock = false), {
      type: `html`,
      raw: t[0],
      inLink: this.lexer.state.inLink,
      inRawBlock: this.lexer.state.inRawBlock,
      block: false,
      text: t[0]
    };
  }
  link(e) {
    let t = this.rules.inline.link.exec(e);
    if (t) {
      let e = t[2].trim();
      if (!this.options.pedantic && this.rules.other.startAngleBracket.test(e)) {
        if (!this.rules.other.endAngleBracket.test(e)) return;
        let t = uJ(e.slice(0, -1), `\\`);
        if ((e.length - t.length) % 2 == 0) return;
      } else {
        let e = c$n(t[2], `()`);
        if (e === -2) return;
        if (e > -1) {
          let n = (t[0].indexOf(`!`) === 0 ? 5 : 4) + t[1].length + e;
          t[2] = t[2].substring(0, e), t[0] = t[0].substring(0, n).trim(), t[3] = ``;
        }
      }
      let n = t[2],
        r = ``;
      if (this.options.pedantic) {
        let e = this.rules.other.pedanticHrefTitle.exec(n);
        e && (n = e[1], r = e[3]);
      } else r = t[3] ? t[3].slice(1, -1) : ``;
      return n = n.trim(), this.rules.other.startAngleBracket.test(n) && (n = this.options.pedantic && !this.rules.other.endAngleBracket.test(e) ? n.slice(1) : n.slice(1, -1)), u$n(t, {
        href: n && n.replace(this.rules.inline.anyPunctuation, `$1`),
        title: r && r.replace(this.rules.inline.anyPunctuation, `$1`)
      }, t[0], this.lexer, this.rules);
    }
  }
  reflink(e, t) {
    let n;
    if ((n = this.rules.inline.reflink.exec(e)) || (n = this.rules.inline.nolink.exec(e))) {
      let e = t[(n[2] || n[1]).replace(this.rules.other.multipleSpaceGlobal, ` `).toLowerCase()];
      if (!e) {
        let e = n[0].charAt(0);
        return {
          type: `text`,
          raw: e,
          text: e
        };
      }
      return u$n(n, e, n[0], this.lexer, this.rules);
    }
  }
  emStrong(e, t, n = ``) {
    let r = this.rules.inline.emStrongLDelim.exec(e);
    if (!(!r || !r[1] && !r[2] && !r[3] && !r[4] || r[4] && n.match(this.rules.other.unicodeAlphaNumeric)) && (!(r[1] || r[3]) || !n || this.rules.inline.punctuation.exec(n))) {
      let n = [...r[0]].length - 1,
        i,
        a,
        o = n,
        s = 0,
        c = r[0][0] === `*` ? this.rules.inline.emStrongRDelimAst : this.rules.inline.emStrongRDelimUnd;
      for (c.lastIndex = 0, t = t.slice(-1 * e.length + n); (r = c.exec(t)) !== null;) {
        if (i = r[1] || r[2] || r[3] || r[4] || r[5] || r[6], !i) continue;
        if (a = [...i].length, r[3] || r[4]) {
          o += a;
          continue;
        }
        if ((r[5] || r[6]) && n % 3 && !((n + a) % 3)) {
          s += a;
          continue;
        }
        if (o -= a, o > 0) continue;
        a = Math.min(a, a + o + s);
        let t = [...r[0]][0].length,
          c = e.slice(0, n + r.index + t + a);
        if (Math.min(n, a) % 2) {
          let e = c.slice(1, -1);
          return {
            type: `em`,
            raw: c,
            text: e,
            tokens: this.lexer.inlineTokens(e)
          };
        }
        let l = c.slice(2, -2);
        return {
          type: `strong`,
          raw: c,
          text: l,
          tokens: this.lexer.inlineTokens(l)
        };
      }
    }
  }
  codespan(e) {
    let t = this.rules.inline.code.exec(e);
    if (t) {
      let e = t[2].replace(this.rules.other.newLineCharGlobal, ` `),
        n = this.rules.other.nonSpaceChar.test(e),
        r = this.rules.other.startingSpaceChar.test(e) && this.rules.other.endingSpaceChar.test(e);
      return n && r && (e = e.substring(1, e.length - 1)), {
        type: `codespan`,
        raw: t[0],
        text: e
      };
    }
  }
  br(e) {
    let t = this.rules.inline.br.exec(e);
    if (t) return {
      type: `br`,
      raw: t[0]
    };
  }
  del(e, t, n = ``) {
    let r = this.rules.inline.delLDelim.exec(e);
    if (r && (!r[1] || !n || this.rules.inline.punctuation.exec(n))) {
      let n = [...r[0]].length - 1,
        i,
        a,
        o = n,
        s = this.rules.inline.delRDelim;
      for (s.lastIndex = 0, t = t.slice(-1 * e.length + n); (r = s.exec(t)) !== null;) {
        if (i = r[1] || r[2] || r[3] || r[4] || r[5] || r[6], !i || (a = [...i].length, a !== n)) continue;
        if (r[3] || r[4]) {
          o += a;
          continue;
        }
        if (o -= a, o > 0) continue;
        a = Math.min(a, a + o);
        let t = [...r[0]][0].length,
          s = e.slice(0, n + r.index + t + a),
          c = s.slice(n, -n);
        return {
          type: `del`,
          raw: s,
          text: c,
          tokens: this.lexer.inlineTokens(c)
        };
      }
    }
  }
  autolink(e) {
    let t = this.rules.inline.autolink.exec(e);
    if (t) {
      let e, n;
      return t[2] === `@` ? (e = t[1], n = `mailto:` + e) : (e = t[1], n = e), {
        type: `link`,
        raw: t[0],
        text: e,
        href: n,
        tokens: [{
          type: `text`,
          raw: e,
          text: e
        }]
      };
    }
  }
  url(e) {
    let t;
    if (t = this.rules.inline.url.exec(e)) {
      let e, n;
      if (t[2] === `@`) e = t[0], n = `mailto:` + e;else {
        let r;
        do r = t[0], t[0] = this.rules.inline._backpedal.exec(t[0])?.[0] ?? ``; while (r !== t[0]);
        e = t[0], n = t[1] === `www.` ? `http://` + t[0] : t[0];
      }
      return {
        type: `link`,
        raw: t[0],
        text: e,
        href: n,
        tokens: [{
          type: `text`,
          raw: e,
          text: e
        }]
      };
    }
  }
  inlineText(e) {
    let t = this.rules.inline.text.exec(e);
    if (t) {
      let e = this.lexer.state.inRawBlock;
      return {
        type: `text`,
        raw: t[0],
        text: t[0],
        escaped: e
      };
    }
  }
};
var fJ = class e {
  tokens;
  options;
  state;
  inlineQueue;
  tokenizer;
  constructor(e) {
    this.tokens = [], this.tokens.links = Object.create(null), this.options = e || Qq, this.options.tokenizer = this.options.tokenizer || new dJ(), this.tokenizer = this.options.tokenizer, this.tokenizer.options = this.options, this.tokenizer.lexer = this, this.inlineQueue = [], this.state = {
      inLink: false,
      inRawBlock: false,
      top: true
    };
    let t = {
      other: tJ,
      block: sJ.normal,
      inline: cJ.normal
    };
    this.options.pedantic ? (t.block = sJ.pedantic, t.inline = cJ.pedantic) : this.options.gfm && (t.block = sJ.gfm, t.inline = this.options.breaks ? cJ.breaks : cJ.gfm), this.tokenizer.rules = t;
  }
  static get rules() {
    return {
      block: sJ,
      inline: cJ
    };
  }
  static lex(t, n) {
    return new e(n).lex(t);
  }
  static lexInline(t, n) {
    return new e(n).inlineTokens(t);
  }
  lex(e) {
    e = e.replace(tJ.carriageReturn, `
`), this.blockTokens(e, this.tokens);
    for (let e = 0; e < this.inlineQueue.length; e++) {
      let t = this.inlineQueue[e];
      this.inlineTokens(t.src, t.tokens);
    }
    return this.inlineQueue = [], this.tokens;
  }
  blockTokens(e, t = [], n = false) {
    for (this.tokenizer.lexer = this, this.options.pedantic && (e = e.replace(tJ.tabCharGlobal, `    `).replace(tJ.spaceLine, ``)); e;) {
      let r;
      if (this.options.extensions?.block?.some(n => (r = n.call({
        lexer: this
      }, e, t)) ? (e = e.substring(r.raw.length), t.push(r), true) : false)) continue;
      if (r = this.tokenizer.space(e)) {
        e = e.substring(r.raw.length);
        let n = t.at(-1);
        r.raw.length === 1 && n !== void 0 ? n.raw += `
` : t.push(r);
        continue;
      }
      if (r = this.tokenizer.code(e)) {
        e = e.substring(r.raw.length);
        let n = t.at(-1);
        n?.type === `paragraph` || n?.type === `text` ? (n.raw += (n.raw.endsWith(`
`) ? `` : `
`) + r.raw, n.text += `
` + r.text, this.inlineQueue.at(-1).src = n.text) : t.push(r);
        continue;
      }
      if ((r = this.tokenizer.fences(e)) || (r = this.tokenizer.heading(e)) || (r = this.tokenizer.hr(e)) || (r = this.tokenizer.blockquote(e)) || (r = this.tokenizer.list(e)) || (r = this.tokenizer.html(e))) {
        e = e.substring(r.raw.length), t.push(r);
        continue;
      }
      if (r = this.tokenizer.def(e)) {
        e = e.substring(r.raw.length);
        let n = t.at(-1);
        n?.type === `paragraph` || n?.type === `text` ? (n.raw += (n.raw.endsWith(`
`) ? `` : `
`) + r.raw, n.text += `
` + r.raw, this.inlineQueue.at(-1).src = n.text) : this.tokens.links[r.tag] || (this.tokens.links[r.tag] = {
          href: r.href,
          title: r.title
        }, t.push(r));
        continue;
      }
      if ((r = this.tokenizer.table(e)) || (r = this.tokenizer.lheading(e))) {
        e = e.substring(r.raw.length), t.push(r);
        continue;
      }
      let i = e;
      if (this.options.extensions?.startBlock) {
        let t = 1 / 0,
          n = e.slice(1),
          r;
        this.options.extensions.startBlock.forEach(e => {
          r = e.call({
            lexer: this
          }, n), typeof r == `number` && r >= 0 && (t = Math.min(t, r));
        }), t < 1 / 0 && t >= 0 && (i = e.substring(0, t + 1));
      }
      if (this.state.top && (r = this.tokenizer.paragraph(i))) {
        let a = t.at(-1);
        n && a?.type === `paragraph` ? (a.raw += (a.raw.endsWith(`
`) ? `` : `
`) + r.raw, a.text += `
` + r.text, this.inlineQueue.pop(), this.inlineQueue.at(-1).src = a.text) : t.push(r), n = i.length !== e.length, e = e.substring(r.raw.length);
      } else if (r = this.tokenizer.text(e)) {
        e = e.substring(r.raw.length);
        let n = t.at(-1);
        n?.type === `text` ? (n.raw += (n.raw.endsWith(`
`) ? `` : `
`) + r.raw, n.text += `
` + r.text, this.inlineQueue.pop(), this.inlineQueue.at(-1).src = n.text) : t.push(r);
      } else if (e) {
        let t = `Infinite loop on byte: ` + e.charCodeAt(0);
        if (this.options.silent) {
          console.error(t);
          break;
        }
        throw Error(t);
      }
    }
    return this.state.top = true, t;
  }
  inline(e, t = []) {
    return this.inlineQueue.push({
      src: e,
      tokens: t
    }), t;
  }
  inlineTokens(e, t = []) {
    this.tokenizer.lexer = this;
    let n = e,
      r = null;
    if (this.tokens.links) {
      let e = Object.keys(this.tokens.links);
      if (e.length > 0) for (; (r = this.tokenizer.rules.inline.reflinkSearch.exec(n)) !== null;) e.includes(r[0].slice(r[0].lastIndexOf(`[`) + 1, -1)) && (n = n.slice(0, r.index) + `[` + `a`.repeat(r[0].length - 2) + `]` + n.slice(this.tokenizer.rules.inline.reflinkSearch.lastIndex));
    }
    for (; (r = this.tokenizer.rules.inline.anyPunctuation.exec(n)) !== null;) n = n.slice(0, r.index) + `++` + n.slice(this.tokenizer.rules.inline.anyPunctuation.lastIndex);
    let i;
    for (; (r = this.tokenizer.rules.inline.blockSkip.exec(n)) !== null;) i = r[2] ? r[2].length : 0, n = n.slice(0, r.index + i) + `[` + `a`.repeat(r[0].length - i - 2) + `]` + n.slice(this.tokenizer.rules.inline.blockSkip.lastIndex);
    n = this.options.hooks?.emStrongMask?.call({
      lexer: this
    }, n) ?? n;
    let a = false,
      o = ``;
    for (; e;) {
      a || (o = ``), a = false;
      let r;
      if (this.options.extensions?.inline?.some(n => (r = n.call({
        lexer: this
      }, e, t)) ? (e = e.substring(r.raw.length), t.push(r), true) : false)) continue;
      if ((r = this.tokenizer.escape(e)) || (r = this.tokenizer.tag(e)) || (r = this.tokenizer.link(e))) {
        e = e.substring(r.raw.length), t.push(r);
        continue;
      }
      if (r = this.tokenizer.reflink(e, this.tokens.links)) {
        e = e.substring(r.raw.length);
        let n = t.at(-1);
        r.type === `text` && n?.type === `text` ? (n.raw += r.raw, n.text += r.text) : t.push(r);
        continue;
      }
      if ((r = this.tokenizer.emStrong(e, n, o)) || (r = this.tokenizer.codespan(e)) || (r = this.tokenizer.br(e)) || (r = this.tokenizer.del(e, n, o)) || (r = this.tokenizer.autolink(e)) || !this.state.inLink && (r = this.tokenizer.url(e))) {
        e = e.substring(r.raw.length), t.push(r);
        continue;
      }
      let i = e;
      if (this.options.extensions?.startInline) {
        let t = 1 / 0,
          n = e.slice(1),
          r;
        this.options.extensions.startInline.forEach(e => {
          r = e.call({
            lexer: this
          }, n), typeof r == `number` && r >= 0 && (t = Math.min(t, r));
        }), t < 1 / 0 && t >= 0 && (i = e.substring(0, t + 1));
      }
      if (r = this.tokenizer.inlineText(i)) {
        e = e.substring(r.raw.length), r.raw.slice(-1) !== `_` && (o = r.raw.slice(-1)), a = true;
        let n = t.at(-1);
        n?.type === `text` ? (n.raw += r.raw, n.text += r.text) : t.push(r);
      } else if (e) {
        let t = `Infinite loop on byte: ` + e.charCodeAt(0);
        if (this.options.silent) {
          console.error(t);
          break;
        }
        throw Error(t);
      }
    }
    return t;
  }
};
var pJ = class {
  options;
  parser;
  constructor(e) {
    this.options = e || Qq;
  }
  space(e) {
    return ``;
  }
  code({
    text: e,
    lang: t,
    escaped: n
  }) {
    let r = (t || ``).match(tJ.notSpaceStart)?.[0],
      i = e.replace(tJ.endingNewline, ``) + `
`;
    return r ? `<pre><code class="language-` + lJ(r) + `">` + (n ? i : lJ(i, true)) + `</code></pre>
` : `<pre><code>` + (n ? i : lJ(i, true)) + `</code></pre>
`;
  }
  blockquote({
    tokens: e
  }) {
    return `<blockquote>
${this.parser.parse(e)}</blockquote>
`;
  }
  html({
    text: e
  }) {
    return e;
  }
  def(e) {
    return ``;
  }
  heading({
    tokens: e,
    depth: t
  }) {
    return `<h${t}>${this.parser.parseInline(e)}</h${t}>
`;
  }
  hr(e) {
    return `<hr>
`;
  }
  list(e) {
    let t = e.ordered,
      n = e.start,
      r = ``;
    for (let t = 0; t < e.items.length; t++) {
      let n = e.items[t];
      r += this.listitem(n);
    }
    let i = t ? `ol` : `ul`,
      a = t && n !== 1 ? ` start="` + n + `"` : ``;
    return `<` + i + a + `>
` + r + `</` + i + `>
`;
  }
  listitem(e) {
    return `<li>${this.parser.parse(e.tokens)}</li>
`;
  }
  checkbox({
    checked: e
  }) {
    return `<input ` + (e ? `checked="" ` : ``) + `disabled="" type="checkbox"> `;
  }
  paragraph({
    tokens: e
  }) {
    return `<p>${this.parser.parseInline(e)}</p>
`;
  }
  table(e) {
    let t = ``,
      n = ``;
    for (let t = 0; t < e.header.length; t++) n += this.tablecell(e.header[t]);
    t += this.tablerow({
      text: n
    });
    let r = ``;
    for (let t = 0; t < e.rows.length; t++) {
      let i = e.rows[t];
      n = ``;
      for (let e = 0; e < i.length; e++) n += this.tablecell(i[e]);
      r += this.tablerow({
        text: n
      });
    }
    return r &&= `<tbody>${r}</tbody>`, `<table>
<thead>
` + t + `</thead>
` + r + `</table>
`;
  }
  tablerow({
    text: e
  }) {
    return `<tr>
${e}</tr>
`;
  }
  tablecell(e) {
    let t = this.parser.parseInline(e.tokens),
      n = e.header ? `th` : `td`;
    return (e.align ? `<${n} align="${e.align}">` : `<${n}>`) + t + `</${n}>
`;
  }
  strong({
    tokens: e
  }) {
    return `<strong>${this.parser.parseInline(e)}</strong>`;
  }
  em({
    tokens: e
  }) {
    return `<em>${this.parser.parseInline(e)}</em>`;
  }
  codespan({
    text: e
  }) {
    return `<code>${lJ(e, true)}</code>`;
  }
  br(e) {
    return `<br>`;
  }
  del({
    tokens: e
  }) {
    return `<del>${this.parser.parseInline(e)}</del>`;
  }
  link({
    href: e,
    title: t,
    tokens: n
  }) {
    let r = this.parser.parseInline(n),
      i = o$n(e);
    if (i === null) return r;
    e = i;
    let a = `<a href="` + e + `"`;
    return t && (a += ` title="` + lJ(t) + `"`), a += `>` + r + `</a>`, a;
  }
  image({
    href: e,
    title: t,
    text: n,
    tokens: r
  }) {
    r && (n = this.parser.parseInline(r, this.parser.textRenderer));
    let i = o$n(e);
    if (i === null) return lJ(n);
    e = i;
    let a = `<img src="${e}" alt="${lJ(n)}"`;
    return t && (a += ` title="${lJ(t)}"`), a += `>`, a;
  }
  text(e) {
    return `tokens` in e && e.tokens ? this.parser.parseInline(e.tokens) : `escaped` in e && e.escaped ? e.text : lJ(e.text);
  }
};
var f$n = class {
  strong({
    text: e
  }) {
    return e;
  }
  em({
    text: e
  }) {
    return e;
  }
  codespan({
    text: e
  }) {
    return e;
  }
  del({
    text: e
  }) {
    return e;
  }
  html({
    text: e
  }) {
    return e;
  }
  text({
    text: e
  }) {
    return e;
  }
  link({
    text: e
  }) {
    return `` + e;
  }
  image({
    text: e
  }) {
    return `` + e;
  }
  br() {
    return ``;
  }
  checkbox({
    raw: e
  }) {
    return e;
  }
};
var mJ = class e {
  options;
  renderer;
  textRenderer;
  constructor(e) {
    this.options = e || Qq, this.options.renderer = this.options.renderer || new pJ(), this.renderer = this.options.renderer, this.renderer.options = this.options, this.renderer.parser = this, this.textRenderer = new f$n();
  }
  static parse(t, n) {
    return new e(n).parse(t);
  }
  static parseInline(t, n) {
    return new e(n).parseInline(t);
  }
  parse(e) {
    this.renderer.parser = this;
    let t = ``;
    for (let n = 0; n < e.length; n++) {
      let r = e[n];
      if (this.options.extensions?.renderers?.[r.type]) {
        let e = r,
          n = this.options.extensions.renderers[e.type].call({
            parser: this
          }, e);
        if (n !== false || ![`space`, `hr`, `heading`, `code`, `table`, `blockquote`, `list`, `html`, `def`, `paragraph`, `text`].includes(e.type)) {
          t += n || ``;
          continue;
        }
      }
      let i = r;
      switch (i.type) {
        case `space`:
          t += this.renderer.space(i);
          break;
        case `hr`:
          t += this.renderer.hr(i);
          break;
        case `heading`:
          t += this.renderer.heading(i);
          break;
        case `code`:
          t += this.renderer.code(i);
          break;
        case `table`:
          t += this.renderer.table(i);
          break;
        case `blockquote`:
          t += this.renderer.blockquote(i);
          break;
        case `list`:
          t += this.renderer.list(i);
          break;
        case `checkbox`:
          t += this.renderer.checkbox(i);
          break;
        case `html`:
          t += this.renderer.html(i);
          break;
        case `def`:
          t += this.renderer.def(i);
          break;
        case `paragraph`:
          t += this.renderer.paragraph(i);
          break;
        case `text`:
          t += this.renderer.text(i);
          break;
        default:
          {
            let e = `Token with "` + i.type + `" type was not found.`;
            if (this.options.silent) return console.error(e), ``;
            throw Error(e);
          }
      }
    }
    return t;
  }
  parseInline(e, t = this.renderer) {
    this.renderer.parser = this;
    let n = ``;
    for (let r = 0; r < e.length; r++) {
      let i = e[r];
      if (this.options.extensions?.renderers?.[i.type]) {
        let e = this.options.extensions.renderers[i.type].call({
          parser: this
        }, i);
        if (e !== false || ![`escape`, `html`, `link`, `image`, `strong`, `em`, `codespan`, `br`, `del`, `text`].includes(i.type)) {
          n += e || ``;
          continue;
        }
      }
      let a = i;
      switch (a.type) {
        case `escape`:
          n += t.text(a);
          break;
        case `html`:
          n += t.html(a);
          break;
        case `link`:
          n += t.link(a);
          break;
        case `image`:
          n += t.image(a);
          break;
        case `checkbox`:
          n += t.checkbox(a);
          break;
        case `strong`:
          n += t.strong(a);
          break;
        case `em`:
          n += t.em(a);
          break;
        case `codespan`:
          n += t.codespan(a);
          break;
        case `br`:
          n += t.br(a);
          break;
        case `del`:
          n += t.del(a);
          break;
        case `text`:
          n += t.text(a);
          break;
        default:
          {
            let e = `Token with "` + a.type + `" type was not found.`;
            if (this.options.silent) return console.error(e), ``;
            throw Error(e);
          }
      }
    }
    return n;
  }
};
var hJ = class {
  options;
  block;
  constructor(e) {
    this.options = e || Qq;
  }
  static passThroughHooks = new Set([`preprocess`, `postprocess`, `processAllTokens`, `emStrongMask`]);
  static passThroughHooksRespectAsync = new Set([`preprocess`, `postprocess`, `processAllTokens`]);
  preprocess(e) {
    return e;
  }
  postprocess(e) {
    return e;
  }
  processAllTokens(e) {
    return e;
  }
  emStrongMask(e) {
    return e;
  }
  provideLexer(e = this.block) {
    return e ? fJ.lex : fJ.lexInline;
  }
  provideParser(e = this.block) {
    return e ? mJ.parse : mJ.parseInline;
  }
};
var gJ = new class {
  defaults = rQn();
  options = this.setOptions;
  parse = this.parseMarkdown(true);
  parseInline = this.parseMarkdown(false);
  Parser = mJ;
  Renderer = pJ;
  TextRenderer = f$n;
  Lexer = fJ;
  Tokenizer = dJ;
  Hooks = hJ;
  constructor(...e) {
    this.use(...e);
  }
  walkTokens(e, t) {
    let n = [];
    for (let r of e) switch (n = n.concat(t.call(this, r)), r.type) {
      case `table`:
        {
          let e = r;
          for (let r of e.header) n = n.concat(this.walkTokens(r.tokens, t));
          for (let r of e.rows) for (let e of r) n = n.concat(this.walkTokens(e.tokens, t));
          break;
        }
      case `list`:
        {
          let e = r;
          n = n.concat(this.walkTokens(e.items, t));
          break;
        }
      default:
        {
          let e = r;
          this.defaults.extensions?.childTokens?.[e.type] ? this.defaults.extensions.childTokens[e.type].forEach(r => {
            let i = e[r].flat(1 / 0);
            n = n.concat(this.walkTokens(i, t));
          }) : e.tokens && (n = n.concat(this.walkTokens(e.tokens, t)));
        }
    }
    return n;
  }
  use(...e) {
    let t = this.defaults.extensions || {
      renderers: {},
      childTokens: {}
    };
    return e.forEach(e => {
      let n = {
        ...e
      };
      if (n.async = this.defaults.async || n.async || false, e.extensions && (e.extensions.forEach(e => {
        if (!e.name) throw Error(`extension name required`);
        if (`renderer` in e) {
          let n = t.renderers[e.name];
          n ? t.renderers[e.name] = function (...t) {
            let r = e.renderer.apply(this, t);
            return r === false && (r = n.apply(this, t)), r;
          } : t.renderers[e.name] = e.renderer;
        }
        if (`tokenizer` in e) {
          if (!e.level || e.level !== `block` && e.level !== `inline`) throw Error(`extension level must be 'block' or 'inline'`);
          let n = t[e.level];
          n ? n.unshift(e.tokenizer) : t[e.level] = [e.tokenizer], e.start && (e.level === `block` ? t.startBlock ? t.startBlock.push(e.start) : t.startBlock = [e.start] : e.level === `inline` && (t.startInline ? t.startInline.push(e.start) : t.startInline = [e.start]));
        }
        `childTokens` in e && e.childTokens && (t.childTokens[e.name] = e.childTokens);
      }), n.extensions = t), e.renderer) {
        let t = this.defaults.renderer || new pJ(this.defaults);
        for (let n in e.renderer) {
          if (!(n in t)) throw Error(`renderer '${n}' does not exist`);
          if ([`options`, `parser`].includes(n)) continue;
          let r = n,
            i = e.renderer[r],
            a = t[r];
          t[r] = (...e) => {
            let n = i.apply(t, e);
            return n === false && (n = a.apply(t, e)), n || ``;
          };
        }
        n.renderer = t;
      }
      if (e.tokenizer) {
        let t = this.defaults.tokenizer || new dJ(this.defaults);
        for (let n in e.tokenizer) {
          if (!(n in t)) throw Error(`tokenizer '${n}' does not exist`);
          if ([`options`, `rules`, `lexer`].includes(n)) continue;
          let r = n,
            i = e.tokenizer[r],
            a = t[r];
          t[r] = (...e) => {
            let n = i.apply(t, e);
            return n === false && (n = a.apply(t, e)), n;
          };
        }
        n.tokenizer = t;
      }
      if (e.hooks) {
        let t = this.defaults.hooks || new hJ();
        for (let n in e.hooks) {
          if (!(n in t)) throw Error(`hook '${n}' does not exist`);
          if ([`options`, `block`].includes(n)) continue;
          let r = n,
            i = e.hooks[r],
            a = t[r];
          t[r] = hJ.passThroughHooks.has(n) ? e => {
            if (this.defaults.async && hJ.passThroughHooksRespectAsync.has(n)) return (async () => {
              let n = await i.call(t, e);
              return a.call(t, n);
            })();
            let r = i.call(t, e);
            return a.call(t, r);
          } : (...e) => {
            if (this.defaults.async) return (async () => {
              let n = await i.apply(t, e);
              return n === false && (n = await a.apply(t, e)), n;
            })();
            let n = i.apply(t, e);
            return n === false && (n = a.apply(t, e)), n;
          };
        }
        n.hooks = t;
      }
      if (e.walkTokens) {
        let t = this.defaults.walkTokens,
          r = e.walkTokens;
        n.walkTokens = function (e) {
          let n = [];
          return n.push(r.call(this, e)), t && (n = n.concat(t.call(this, e))), n;
        };
      }
      this.defaults = {
        ...this.defaults,
        ...n
      };
    }), this;
  }
  setOptions(e) {
    return this.defaults = {
      ...this.defaults,
      ...e
    }, this;
  }
  lexer(e, t) {
    return fJ.lex(e, t ?? this.defaults);
  }
  parser(e, t) {
    return mJ.parse(e, t ?? this.defaults);
  }
  parseMarkdown(e) {
    return (t, n) => {
      let r = {
          ...n
        },
        i = {
          ...this.defaults,
          ...r
        },
        a = this.onError(!!i.silent, !!i.async);
      if (this.defaults.async === true && r.async === false) return a(Error(`marked(): The async option was set to true by an extension. Remove async: false from the parse options object to return a Promise.`));
      if (typeof t > `u` || t === null) return a(Error(`marked(): input parameter is undefined or null`));
      if (typeof t != `string`) return a(Error(`marked(): input parameter is of type ` + Object.prototype.toString.call(t) + `, string expected`));
      if (i.hooks && (i.hooks.options = i, i.hooks.block = e), i.async) return (async () => {
        let n = i.hooks ? await i.hooks.preprocess(t) : t,
          r = await (i.hooks ? await i.hooks.provideLexer(e) : e ? fJ.lex : fJ.lexInline)(n, i),
          a = i.hooks ? await i.hooks.processAllTokens(r) : r;
        i.walkTokens && (await Promise.all(this.walkTokens(a, i.walkTokens)));
        let o = await (i.hooks ? await i.hooks.provideParser(e) : e ? mJ.parse : mJ.parseInline)(a, i);
        return i.hooks ? await i.hooks.postprocess(o) : o;
      })().catch(a);
      try {
        i.hooks && (t = i.hooks.preprocess(t));
        let n = (i.hooks ? i.hooks.provideLexer(e) : e ? fJ.lex : fJ.lexInline)(t, i);
        i.hooks && (n = i.hooks.processAllTokens(n)), i.walkTokens && this.walkTokens(n, i.walkTokens);
        let r = (i.hooks ? i.hooks.provideParser(e) : e ? mJ.parse : mJ.parseInline)(n, i);
        return i.hooks && (r = i.hooks.postprocess(r)), r;
      } catch (e) {
        return a(e);
      }
    };
  }
  onError(e, t) {
    return n => {
      if (n.message += `
Please report this to https://github.com/markedjs/marked.`, e) {
        let e = `<p>An error occurred:</p><pre>` + lJ(n.message + ``, true) + `</pre>`;
        return t ? Promise.resolve(e) : e;
      }
      if (t) return Promise.reject(n);
      throw n;
    };
  }
}();
function _J(e, t) {
  return gJ.parse(e, t);
}

_J.options = _J.setOptions = function (e) {
  return gJ.setOptions(e), _J.defaults = gJ.defaults, iQn(_J.defaults), _J;
}, _J.getDefaults = rQn, _J.defaults = Qq, _J.use = function (...e) {
  return gJ.use(...e), _J.defaults = gJ.defaults, iQn(_J.defaults), _J;
}, _J.walkTokens = function (e, t) {
  return gJ.walkTokens(e, t);
}, _J.parseInline = gJ.parseInline, _J.Parser = mJ, _J.parser = mJ.parse, _J.Renderer = pJ, _J.TextRenderer = f$n, _J.Lexer = fJ, _J.lexer = fJ.lex, _J.Tokenizer = dJ, _J.Hooks = hJ, _J.parse = _J, _J.options, _J.setOptions, _J.use, _J.walkTokens, _J.parseInline, mJ.parse, fJ.lex;
var p$n = 300;
var m$n = `300px`;
var h$n = 500;
function g$n(e = {}) {
  let {
      immediate: t = false,
      debounceDelay: n = p$n,
      rootMargin: r = m$n,
      idleTimeout: i = h$n
    } = e,
    [a, o] = React.useState(false),
    s = React.useRef(null),
    c = React.useRef(null),
    l = React.useRef(null),
    u = React.useMemo(() => e => {
      let t = Date.now();
      return window.setTimeout(() => {
        e({
          didTimeout: false,
          timeRemaining: () => Math.max(0, 50 - (Date.now() - t))
        });
      }, 1);
    }, []),
    d = React.useMemo(() => typeof window < `u` && window.requestIdleCallback ? (e, t) => window.requestIdleCallback(e, t) : u, [u]),
    f = React.useMemo(() => typeof window < `u` && window.cancelIdleCallback ? e => window.cancelIdleCallback(e) : e => {
      clearTimeout(e);
    }, []);
  return React.useEffect(() => {
    if (t) {
      o(true);
      return;
    }
    let e = s.current;
    if (!e) return;
    c.current &&= (clearTimeout(c.current), null), l.current &&= (f(l.current), null);
    let a = () => {
        c.current &&= (clearTimeout(c.current), null), l.current &&= (f(l.current), null);
      },
      u = e => {
        l.current = d(t => {
          t.timeRemaining() > 0 || t.didTimeout ? (o(true), e.disconnect()) : l.current = d(() => {
            o(true), e.disconnect();
          }, {
            timeout: i / 2
          });
        }, {
          timeout: i
        });
      },
      p = e => {
        a(), c.current = window.setTimeout(() => {
          var t;
          let n = e.takeRecords();
          (n.length === 0 || (t = n.at(-1)?.isIntersecting) != null && t) && u(e);
        }, n);
      },
      m = (e, t) => {
        e.isIntersecting ? p(t) : a();
      },
      h = new IntersectionObserver(e => {
        for (let t of e) m(t, h);
      }, {
        rootMargin: r,
        threshold: 0
      });
    return h.observe(e), () => {
      c.current && clearTimeout(c.current), l.current && f(l.current), h.disconnect();
    };
  }, [t, n, r, i, f, d]), {
    shouldRender: a,
    containerRef: s
  };
}

var _$n = /\s/;
var v$n = /^\s+$/;
var y$n = new Set([`code`, `pre`, `svg`, `math`, `annotation`]);
var b$n = e => typeof e == `object` && !!e && `type` in e && e.type === `element`;
var x$n = e => e.some(e => b$n(e) && y$n.has(e.tagName));
var S$n = e => {
  let t = [],
    n = ``,
    r = false;
  for (let i of e) {
    let e = _$n.test(i);
    e !== r && n && (t.push(n), n = ``), n += i, r = e;
  }
  return n && t.push(n), t;
};
var C$n = e => {
  let t = [],
    n = ``;
  for (let r of e) _$n.test(r) ? n += r : (n &&= (t.push(n), ``), t.push(r));
  return n && t.push(n), t;
};
var w$n = (e, t, n, r, i, a) => {
  let o = `--sd-animation:sd-${t};--sd-duration:${i ? 0 : n}ms;--sd-easing:${r}`;
  return a && (o += `;--sd-delay:${a}ms`), {
    type: `element`,
    tagName: `span`,
    properties: {
      "data-sd-animate": true,
      style: o
    },
    children: [{
      type: `text`,
      value: e
    }]
  };
};
var T$n = (e, t, n, r, i) => {
  let a = t.at(-1);
  if (!(a && `children` in a)) return;
  if (x$n(t)) return UG;
  let o = a,
    s = o.children.indexOf(e);
  if (s === -1) return;
  let c = e.value;
  if (!c.trim()) {
    i.count += c.length;
    return;
  }
  let l = n.sep === `char` ? C$n(c) : S$n(c),
    u = r.prevContentLength,
    d = l.map(e => {
      let t = i.count;
      if (i.count += e.length, v$n.test(e)) return {
        type: `text`,
        value: e
      };
      let r = u > 0 && t < u,
        a = r ? 0 : i.newIndex++ * n.stagger;
      return w$n(e, n.animation, n.duration, n.easing, r, a);
    });
  return o.children.splice(s, 1, ...d), s + d.length;
};
var E$n = 0;
function D$n(e) {
  let t = {
      animation: e?.animation ?? `fadeIn`,
      duration: e?.duration ?? 150,
      easing: e?.easing ?? `ease`,
      sep: e?.sep ?? `word`,
      stagger: e?.stagger ?? 40
    },
    n = {
      prevContentLength: 0,
      lastRenderCharCount: 0
    },
    r = E$n++,
    i = () => e => {
      let r = {
        count: 0,
        newIndex: 0
      };
      dLn(e, `text`, (e, i) => T$n(e, i, t, n, r)), n.lastRenderCharCount = r.count, n.prevContentLength = 0;
    };
  return Object.defineProperty(i, "name", {
    value: `rehypeAnimate$${r}`
  }), {
    name: `animate`,
    type: `animate`,
    rehypePlugin: i,
    setPrevContentLength(e) {
      n.prevContentLength = e;
    },
    getLastRenderCharCount() {
      let e = n.lastRenderCharCount;
      return n.lastRenderCharCount = 0, e;
    }
  };
}

D$n();
var CodeThemeContext = (0, React.createContext)(false);
var k$n = () => React.useContext(CodeThemeContext);
var A$n = (...e) => aNt(MO(e));
var j$n = (e, t) => {
  if (!e || !t) return t;
  let n = `${e}:`;
  return t.split(/\s+/).filter(Boolean).map(t => t.startsWith(n) ? t : `${e}:${t}`).join(` `);
};
var M$n = e => e ? (...t) => j$n(e, aNt(MO(t))) : A$n;
var vJ = (e, t, n) => {
  let r = typeof t == `string` && n.startsWith(`text/csv`) ? `﻿` : ``,
    i = typeof t == `string` ? new Blob([r + t], {
      type: n
    }) : t,
    a = URL.createObjectURL(i),
    o = document.createElement(`a`);
  o.href = a, o.download = e, document.body.appendChild(o), o.click(), document.body.removeChild(o), URL.revokeObjectURL(a);
};
var CodeSettingsContext = (0, React.createContext)(A$n);
var yJ = () => React.useContext(CodeSettingsContext);
var P$n = A$n(`block`, `before:content-[counter(line)]`, `before:inline-block`, `before:[counter-increment:line]`, `before:w-6`, `before:mr-4`, `before:text-[13px]`, `before:text-right`, `before:text-muted-foreground/50`, `before:font-mono`, `before:select-none`);
var F$n = e => {
  let t = {};
  for (let n of e.split(`;`)) {
    let e = n.indexOf(`:`);
    if (e > 0) {
      let r = n.slice(0, e).trim(),
        i = n.slice(e + 1).trim();
      r && i && (t[r] = i);
    }
  }
  return t;
};

export { CodeSettingsContext, CodeThemeContext, D$n, DYn, F$n, JYn, JZn, M$n, MXn, Mqn, OHn, P$n, SZn, UHn, aYn, fJ, g$n, k$n, sq, vJ, yJ };
