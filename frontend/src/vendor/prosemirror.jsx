import { bR, cR, dR, fR, k_n, pR, sR, vR, v_n, yR } from "../runtime.js";

function A_n(e, t) {
  let n = [];
  return r(t), n.sort(k_n);
  function r(t) {
    let i = e[t];
    if (i.length == 1 && !i[0].term) return r(i[0].to);
    n.push(t);
    for (let e = 0; e < i.length; e++) {
      let {
        term: t,
        to: a
      } = i[e];
      !t && n.indexOf(a) == -1 && r(a);
    }
  }
}

function j_n(e) {
  let t = Object.create(null);
  return n(A_n(e, 0));
  function n(r) {
    let i = [];
    r.forEach(t => {
      e[t].forEach(({
        term: t,
        to: n
      }) => {
        if (!t) return;
        let r;
        for (let e = 0; e < i.length; e++) i[e][0] == t && (r = i[e][1]);
        A_n(e, n).forEach(e => {
          r || i.push([t, r = []]), r.indexOf(e) == -1 && r.push(e);
        });
      });
    });
    let a = t[r.join(`,`)] = new bR(r.indexOf(e.length - 1) > -1);
    for (let e = 0; e < i.length; e++) {
      let r = i[e][1].sort(k_n);
      a.next.push({
        type: i[e][0],
        next: t[r.join(`,`)] || n(r)
      });
    }
    return a;
  }
}

function M_n(e, t) {
  for (let n = 0, r = [e]; n < r.length; n++) {
    let e = r[n],
      i = !e.validEnd,
      a = [];
    for (let t = 0; t < e.next.length; t++) {
      let {
        type: n,
        next: o
      } = e.next[t];
      a.push(n.name), i && !(n.isText || n.hasRequiredAttrs()) && (i = false), r.indexOf(o) == -1 && r.push(o);
    }
    i && t.err(`Only non-generatable nodes (` + a.join(`, `) + `) in a required position (see https://prosemirror.net/docs/guide/#generatable)`);
  }
}

function N_n(e) {
  let t = Object.create(null);
  for (let n in e) {
    let r = e[n];
    if (!r.hasDefault) return null;
    t[n] = r.default;
  }
  return t;
}

function P_n(e, t) {
  let n = Object.create(null);
  for (let r in e) {
    let i = t && t[r];
    if (i === void 0) {
      let t = e[r];
      if (t.hasDefault) i = t.default;else throw RangeError(`No value supplied for attribute ` + r);
    }
    n[r] = i;
  }
  return n;
}

function F_n(e, t, n, r) {
  for (let i in t) if (!(i in e)) throw RangeError(`Unsupported attribute ${i} for ${n} of type ${r}`);
  for (let n in e) e[n].validate && e[n].validate(t[n]);
}

function I_n(e, t) {
  let n = Object.create(null);
  if (t) for (let r in t) n[r] = new z_n(e, r, t[r]);
  return n;
}

var L_n = class e {
  constructor(e, t, n) {
    this.name = e, this.schema = t, this.spec = n, this.markSet = null, this.groups = n.group ? n.group.split(` `) : [], this.attrs = I_n(e, n.attrs), this.defaultAttrs = N_n(this.attrs), this.contentMatch = null, this.inlineContent = null, this.isBlock = !(n.inline || e == `text`), this.isText = e == `text`;
  }
  get isInline() {
    return !this.isBlock;
  }
  get isTextblock() {
    return this.isBlock && this.inlineContent;
  }
  get isLeaf() {
    return this.contentMatch == bR.empty;
  }
  get isAtom() {
    return this.isLeaf || !!this.spec.atom;
  }
  isInGroup(e) {
    return this.groups.indexOf(e) > -1;
  }
  get whitespace() {
    return this.spec.whitespace || (this.spec.code ? `pre` : `normal`);
  }
  hasRequiredAttrs() {
    for (let e in this.attrs) if (this.attrs[e].isRequired) return true;
    return false;
  }
  compatibleContent(e) {
    return this == e || this.contentMatch.compatible(e.contentMatch);
  }
  computeAttrs(e) {
    return !e && this.defaultAttrs ? this.defaultAttrs : P_n(this.attrs, e);
  }
  create(e = null, t, n) {
    if (this.isText) throw Error(`NodeType.create can't construct text nodes`);
    return new yR(this, this.computeAttrs(e), cR.from(t), dR.setFrom(n));
  }
  createChecked(e = null, t, n) {
    return t = cR.from(t), this.checkContent(t), new yR(this, this.computeAttrs(e), t, dR.setFrom(n));
  }
  createAndFill(e = null, t, n) {
    if (e = this.computeAttrs(e), t = cR.from(t), t.size) {
      let e = this.contentMatch.fillBefore(t);
      if (!e) return null;
      t = e.append(t);
    }
    let r = this.contentMatch.matchFragment(t),
      i = r && r.fillBefore(cR.empty, true);
    return i ? new yR(this, e, t.append(i), dR.setFrom(n)) : null;
  }
  validContent(e) {
    let t = this.contentMatch.matchFragment(e);
    if (!t || !t.validEnd) return false;
    for (let t = 0; t < e.childCount; t++) if (!this.allowsMarks(e.child(t).marks)) return false;
    return true;
  }
  checkContent(e) {
    if (!this.validContent(e)) throw RangeError(`Invalid content for node ${this.name}: ${e.toString().slice(0, 50)}`);
  }
  checkAttrs(e) {
    F_n(this.attrs, e, `node`, this.name);
  }
  allowsMarkType(e) {
    return this.markSet == null || this.markSet.indexOf(e) > -1;
  }
  allowsMarks(e) {
    if (this.markSet == null) return true;
    for (let t = 0; t < e.length; t++) if (!this.allowsMarkType(e[t].type)) return false;
    return true;
  }
  allowedMarks(e) {
    if (this.markSet == null) return e;
    let t;
    for (let n = 0; n < e.length; n++) this.allowsMarkType(e[n].type) ? t && t.push(e[n]) : t ||= e.slice(0, n);
    return t ? t.length ? t : dR.none : e;
  }
  static compile(t, n) {
    let r = Object.create(null);
    t.forEach((t, i) => r[t] = new e(t, n, i));
    let i = n.spec.topNode || `doc`;
    if (!r[i]) throw RangeError(`Schema is missing its top node type ('` + i + `')`);
    if (!r.text) throw RangeError(`Every schema needs a 'text' type`);
    for (let e in r.text.attrs) throw RangeError(`The text node type should not have attributes`);
    return r;
  }
};
function R_n(e, t, n) {
  let r = n.split(`|`);
  return n => {
    let i = n === null ? `null` : typeof n;
    if (r.indexOf(i) < 0) throw RangeError(`Expected value of type ${r} for attribute ${t} on type ${e}, got ${i}`);
  };
}

var z_n = class {
  constructor(e, t, n) {
    this.hasDefault = Object.prototype.hasOwnProperty.call(n, `default`), this.default = n.default, this.validate = typeof n.validate == `string` ? R_n(e, t, n.validate) : n.validate;
  }
  get isRequired() {
    return !this.hasDefault;
  }
};
var B_n = class e {
  constructor(e, t, n, r) {
    this.name = e, this.rank = t, this.schema = n, this.spec = r, this.attrs = I_n(e, r.attrs), this.excluded = null;
    let i = N_n(this.attrs);
    this.instance = i ? new dR(this, i) : null;
  }
  create(e = null) {
    return !e && this.instance ? this.instance : new dR(this, P_n(this.attrs, e));
  }
  static compile(t, n) {
    let r = Object.create(null),
      i = 0;
    return t.forEach((t, a) => r[t] = new e(t, i++, n, a)), r;
  }
  removeFromSet(e) {
    for (var t = 0; t < e.length; t++) e[t].type == this && (e = e.slice(0, t).concat(e.slice(t + 1)), t--);
    return e;
  }
  isInSet(e) {
    for (let t = 0; t < e.length; t++) if (e[t].type == this) return e[t];
  }
  checkAttrs(e) {
    F_n(this.attrs, e, `mark`, this.name);
  }
  excludes(e) {
    return this.excluded.indexOf(e) > -1;
  }
};
var V_n = class {
  constructor(e) {
    this.linebreakReplacement = null, this.cached = Object.create(null);
    let t = this.spec = {};
    for (let n in e) t[n] = e[n];
    t.nodes = sR.from(e.nodes), t.marks = sR.from(e.marks || {}), this.nodes = L_n.compile(this.spec.nodes, this), this.marks = B_n.compile(this.spec.marks, this);
    let n = Object.create(null);
    for (let e in this.nodes) {
      if (e in this.marks) throw RangeError(e + ` can not be both a node and a mark`);
      let t = this.nodes[e],
        r = t.spec.content || ``,
        i = t.spec.marks;
      if (t.contentMatch = n[r] || (n[r] = bR.parse(r, this.nodes)), t.inlineContent = t.contentMatch.inlineContent, t.spec.linebreakReplacement) {
        if (this.linebreakReplacement) throw RangeError(`Multiple linebreak nodes defined`);
        if (!t.isInline || !t.isLeaf) throw RangeError(`Linebreak replacement nodes must be inline leaf nodes`);
        this.linebreakReplacement = t;
      }
      t.markSet = i == `_` ? null : i ? H_n(this, i.split(` `)) : i == `` || !t.inlineContent ? [] : null;
    }
    for (let e in this.marks) {
      let t = this.marks[e],
        n = t.spec.excludes;
      t.excluded = n == null ? [t] : n == `` ? [] : H_n(this, n.split(` `));
    }
    this.nodeFromJSON = e => yR.fromJSON(this, e), this.markFromJSON = e => dR.fromJSON(this, e), this.topNodeType = this.nodes[this.spec.topNode || `doc`], this.cached.wrappings = Object.create(null);
  }
  node(e, t = null, n, r) {
    if (typeof e == `string`) e = this.nodeType(e);else if (!(e instanceof L_n)) throw RangeError(`Invalid node type: ` + e);else if (e.schema != this) throw RangeError(`Node type from different schema used (` + e.name + `)`);
    return e.createChecked(t, n, r);
  }
  text(e, t) {
    let n = this.nodes.text;
    return new v_n(n, n.defaultAttrs, e, dR.setFrom(t));
  }
  mark(e, t) {
    return typeof e == `string` && (e = this.marks[e]), e.create(t);
  }
  nodeType(e) {
    let t = this.nodes[e];
    if (!t) throw RangeError(`Unknown node type: ` + e);
    return t;
  }
};
function H_n(e, t) {
  let n = [];
  for (let r = 0; r < t.length; r++) {
    let i = t[r],
      a = e.marks[i],
      o = a;
    if (a) n.push(a);else for (let t in e.marks) {
      let r = e.marks[t];
      (i == `_` || r.spec.group && r.spec.group.split(` `).indexOf(i) > -1) && n.push(o = r);
    }
    if (!o) throw SyntaxError(`Unknown mark type: '` + t[r] + `'`);
  }
  return n;
}

function U_n(e) {
  return e.tag != null;
}

function W_n(e) {
  return e.style != null;
}

var xR = class e {
  constructor(e, t) {
    this.schema = e, this.rules = t, this.tags = [], this.styles = [];
    let n = this.matchedStyles = [];
    t.forEach(e => {
      if (U_n(e)) this.tags.push(e);else if (W_n(e)) {
        let t = /[^=]*/.exec(e.style)[0];
        n.indexOf(t) < 0 && n.push(t), this.styles.push(e);
      }
    }), this.normalizeLists = !this.tags.some(t => {
      if (!/^(ul|ol)\b/.test(t.tag) || !t.node) return false;
      let n = e.nodes[t.node];
      return n.contentMatch.matchType(n);
    });
  }
  parse(e, t = {}) {
    let n = new X_n(this, t, false);
    return n.addAll(e, dR.none, t.from, t.to), n.finish();
  }
  parseSlice(e, t = {}) {
    let n = new X_n(this, t, true);
    return n.addAll(e, dR.none, t.from, t.to), pR.maxOpen(n.finish());
  }
  matchTag(e, t, n) {
    for (let r = n ? this.tags.indexOf(n) + 1 : 0; r < this.tags.length; r++) {
      let n = this.tags[r];
      if (Q_n(e, n.tag) && (n.namespace === void 0 || e.namespaceURI == n.namespace) && (!n.context || t.matchesContext(n.context))) {
        if (n.getAttrs) {
          let t = n.getAttrs(e);
          if (t === false) continue;
          n.attrs = t || void 0;
        }
        return n;
      }
    }
  }
  matchStyle(e, t, n, r) {
    for (let i = r ? this.styles.indexOf(r) + 1 : 0; i < this.styles.length; i++) {
      let r = this.styles[i],
        a = r.style;
      if (!(a.indexOf(e) != 0 || r.context && !n.matchesContext(r.context) || a.length > e.length && (a.charCodeAt(e.length) != 61 || a.slice(e.length + 1) != t))) {
        if (r.getAttrs) {
          let e = r.getAttrs(t);
          if (e === false) continue;
          r.attrs = e || void 0;
        }
        return r;
      }
    }
  }
  static schemaRules(e) {
    let t = [];
    function n(e) {
      let n = e.priority == null ? 50 : e.priority,
        r = 0;
      for (; r < t.length; r++) {
        let e = t[r];
        if ((e.priority == null ? 50 : e.priority) < n) break;
      }
      t.splice(r, 0, e);
    }
    for (let t in e.marks) {
      let r = e.marks[t].spec.parseDOM;
      r && r.forEach(e => {
        n(e = $_n(e)), e.mark || e.ignore || e.clearMark || (e.mark = t);
      });
    }
    for (let t in e.nodes) {
      let r = e.nodes[t].spec.parseDOM;
      r && r.forEach(e => {
        n(e = $_n(e)), e.node || e.ignore || e.mark || (e.node = t);
      });
    }
    return t;
  }
  static fromSchema(t) {
    return t.cached.domParser || (t.cached.domParser = new e(t, e.schemaRules(t)));
  }
};
var G_n = {
  address: true,
  article: true,
  aside: true,
  blockquote: true,
  body: true,
  canvas: true,
  dd: true,
  div: true,
  dl: true,
  fieldset: true,
  figcaption: true,
  figure: true,
  footer: true,
  form: true,
  h1: true,
  h2: true,
  h3: true,
  h4: true,
  h5: true,
  h6: true,
  header: true,
  hgroup: true,
  hr: true,
  li: true,
  noscript: true,
  ol: true,
  output: true,
  p: true,
  pre: true,
  section: true,
  table: true,
  tfoot: true,
  ul: true
};
var K_n = {
  head: true,
  noscript: true,
  object: true,
  script: true,
  style: true,
  title: true
};
var q_n = {
  ol: true,
  ul: true
};
var SR = 1;
var J_n = 2;
var CR = 4;
function Y_n(e, t, n) {
  return t == null ? e && e.whitespace == `pre` ? 3 : n & -5 : (t ? SR : 0) | (t === `full` ? J_n : 0);
}

var wR = class {
  constructor(e, t, n, r, i, a) {
    this.type = e, this.attrs = t, this.marks = n, this.solid = r, this.options = a, this.content = [], this.activeMarks = dR.none, this.match = i || (a & CR ? null : e.contentMatch);
  }
  findWrapping(e) {
    if (!this.match) {
      if (!this.type) return [];
      let t = this.type.contentMatch.fillBefore(cR.from(e));
      if (t) this.match = this.type.contentMatch.matchFragment(t);else {
        let t = this.type.contentMatch,
          n;
        return (n = t.findWrapping(e.type)) ? (this.match = t, n) : null;
      }
    }
    return this.match.findWrapping(e.type);
  }
  finish(e) {
    if (!(this.options & SR)) {
      let e = this.content[this.content.length - 1],
        t;
      if (e && e.isText && (t = /[ \t\r\n\u000c]+$/.exec(e.text))) {
        let n = e;
        e.text.length == t[0].length ? this.content.pop() : this.content[this.content.length - 1] = n.withText(n.text.slice(0, n.text.length - t[0].length));
      }
    }
    let t = cR.from(this.content);
    return !e && this.match && (t = t.append(this.match.fillBefore(cR.empty, true))), this.type ? this.type.create(this.attrs, t, this.marks) : t;
  }
  inlineContext(e) {
    return this.type ? this.type.inlineContent : this.content.length ? this.content[0].isInline : e.parentNode && !G_n.hasOwnProperty(e.parentNode.nodeName.toLowerCase());
  }
};
var X_n = class {
  constructor(e, t, n) {
    this.parser = e, this.options = t, this.isOpen = n, this.open = 0, this.localPreserveWS = false;
    let r = t.topNode,
      i,
      a = Y_n(null, t.preserveWhitespace, 0) | (n ? CR : 0);
    i = r ? new wR(r.type, r.attrs, dR.none, true, t.topMatch || r.type.contentMatch, a) : n ? new wR(null, null, dR.none, true, null, a) : new wR(e.schema.topNodeType, null, dR.none, true, null, a), this.nodes = [i], this.find = t.findPositions, this.needsBlock = false;
  }
  get top() {
    return this.nodes[this.open];
  }
  addDOM(e, t) {
    e.nodeType == 3 ? this.addTextNode(e, t) : e.nodeType == 1 && this.addElement(e, t);
  }
  addTextNode(e, t) {
    let n = e.nodeValue,
      r = this.top,
      i = r.options & J_n ? `full` : this.localPreserveWS || (r.options & SR) > 0,
      {
        schema: a
      } = this.parser;
    if (i === `full` || r.inlineContext(e) || /[^ \t\r\n\u000c]/.test(n)) {
      if (!i) {
        if (n = n.replace(/[ \t\r\n\u000c]+/g, ` `), /^[ \t\r\n\u000c]/.test(n) && this.open == this.nodes.length - 1) {
          let t = r.content[r.content.length - 1],
            i = e.previousSibling;
          (!t || i && i.nodeName == `BR` || t.isText && /[ \t\r\n\u000c]$/.test(t.text)) && (n = n.slice(1));
        }
      } else if (i === `full`) n = n.replace(/\r\n?/g, `
`);else if (a.linebreakReplacement && /[\r\n]/.test(n) && this.top.findWrapping(a.linebreakReplacement.create())) {
        let e = n.split(/\r?\n|\r/);
        for (let n = 0; n < e.length; n++) n && this.insertNode(a.linebreakReplacement.create(), t, true), e[n] && this.insertNode(a.text(e[n]), t, !/\S/.test(e[n]));
        n = ``;
      } else n = n.replace(/\r?\n|\r/g, ` `);
      n && this.insertNode(a.text(n), t, !/\S/.test(n)), this.findInText(e);
    } else this.findInside(e);
  }
  addElement(e, t, n) {
    let r = this.localPreserveWS,
      i = this.top;
    (e.tagName == `PRE` || /pre/.test(e.style && e.style.whiteSpace)) && (this.localPreserveWS = true);
    let a = e.nodeName.toLowerCase(),
      o;
    q_n.hasOwnProperty(a) && this.parser.normalizeLists && Z_n(e);
    let s = this.options.ruleFromNode && this.options.ruleFromNode(e) || (o = this.parser.matchTag(e, this, n));
    e: if (s ? s.ignore : K_n.hasOwnProperty(a)) this.findInside(e), this.ignoreFallback(e, t);else if (!s || s.skip || s.closeParent) {
      s && s.closeParent ? this.open = Math.max(0, this.open - 1) : s && s.skip.nodeType && (e = s.skip);
      let n,
        r = this.needsBlock;
      if (G_n.hasOwnProperty(a)) i.content.length && i.content[0].isInline && this.open && (this.open--, i = this.top), n = true, i.type || (this.needsBlock = true);else if (!e.firstChild) {
        this.leafFallback(e, t);
        break e;
      }
      let o = s && s.skip ? t : this.readStyles(e, t);
      o && this.addAll(e, o), n && this.sync(i), this.needsBlock = r;
    } else {
      let n = this.readStyles(e, t);
      n && this.addElementByRule(e, s, n, s.consuming === false ? o : void 0);
    }
    this.localPreserveWS = r;
  }
  leafFallback(e, t) {
    e.nodeName == `BR` && this.top.type && this.top.type.inlineContent && this.addTextNode(e.ownerDocument.createTextNode(`
`), t);
  }
  ignoreFallback(e, t) {
    e.nodeName != `BR` || this.top.type && this.top.type.inlineContent || this.findPlace(this.parser.schema.text(`-`), t, true);
  }
  readStyles(e, t) {
    let n = e.style;
    if (n && n.length) for (let e = 0; e < this.parser.matchedStyles.length; e++) {
      let r = this.parser.matchedStyles[e],
        i = n.getPropertyValue(r);
      if (i) for (let e;;) {
        let n = this.parser.matchStyle(r, i, this, e);
        if (!n) break;
        if (n.ignore) return null;
        if (t = n.clearMark ? t.filter(e => !n.clearMark(e)) : t.concat(this.parser.schema.marks[n.mark].create(n.attrs)), n.consuming === false) e = n;else break;
      }
    }
    return t;
  }
  addElementByRule(e, t, n, r) {
    let i, a;
    if (t.node) {
      if (a = this.parser.schema.nodes[t.node], a.isLeaf) this.insertNode(a.create(t.attrs), n, e.nodeName == `BR`) || this.leafFallback(e, n);else {
        let e = this.enter(a, t.attrs || null, n, t.preserveWhitespace);
        e && (i = true, n = e);
      }
    } else {
      let e = this.parser.schema.marks[t.mark];
      n = n.concat(e.create(t.attrs));
    }
    let o = this.top;
    if (a && a.isLeaf) this.findInside(e);else if (r) this.addElement(e, n, r);else if (t.getContent) this.findInside(e), t.getContent(e, this.parser.schema).forEach(e => this.insertNode(e, n, false));else {
      let r = e;
      typeof t.contentElement == `string` ? r = e.querySelector(t.contentElement) : typeof t.contentElement == `function` ? r = t.contentElement(e) : t.contentElement && (r = t.contentElement), this.findAround(e, r, true), this.addAll(r, n), this.findAround(e, r, false);
    }
    i && this.sync(o) && this.open--;
  }
  addAll(e, t, n, r) {
    let i = n || 0;
    for (let a = n ? e.childNodes[n] : e.firstChild, o = r == null ? null : e.childNodes[r]; a != o; a = a.nextSibling, ++i) this.findAtPoint(e, i), this.addDOM(a, t);
    this.findAtPoint(e, i);
  }
  findPlace(e, t, n) {
    let r, i;
    for (let t = this.open, a = 0; t >= 0; t--) {
      let o = this.nodes[t],
        s = o.findWrapping(e);
      if (s && (!r || r.length > s.length + a) && (r = s, i = o, !s.length)) break;
      if (o.solid) {
        if (n) break;
        a += 2;
      }
    }
    if (!r) return null;
    this.sync(i);
    for (let e = 0; e < r.length; e++) t = this.enterInner(r[e], null, t, false);
    return t;
  }
  insertNode(e, t, n) {
    if (e.isInline && this.needsBlock && !this.top.type) {
      let e = this.textblockFromContext();
      e && (t = this.enterInner(e, null, t));
    }
    let r = this.findPlace(e, t, n);
    if (r) {
      this.closeExtra();
      let t = this.top;
      t.match &&= t.match.matchType(e.type);
      let n = dR.none;
      for (let i of r.concat(e.marks)) (t.type ? t.type.allowsMarkType(i.type) : e1n(i.type, e.type)) && (n = i.addToSet(n));
      return t.content.push(e.mark(n)), true;
    }
    return false;
  }
  enter(e, t, n, r) {
    let i = this.findPlace(e.create(t), n, false);
    return i &&= this.enterInner(e, t, n, true, r), i;
  }
  enterInner(e, t, n, r = false, i) {
    this.closeExtra();
    let a = this.top;
    a.match = a.match && a.match.matchType(e);
    let o = Y_n(e, i, a.options);
    a.options & CR && a.content.length == 0 && (o |= CR);
    let s = dR.none;
    return n = n.filter(t => !(a.type ? a.type.allowsMarkType(t.type) : e1n(t.type, e)) || (s = t.addToSet(s), false)), this.nodes.push(new wR(e, t, s, r, null, o)), this.open++, n;
  }
  closeExtra(e = false) {
    let t = this.nodes.length - 1;
    if (t > this.open) {
      for (; t > this.open; t--) this.nodes[t - 1].content.push(this.nodes[t].finish(e));
      this.nodes.length = this.open + 1;
    }
  }
  finish() {
    return this.open = 0, this.closeExtra(this.isOpen), this.nodes[0].finish(!!(this.isOpen || this.options.topOpen));
  }
  sync(e) {
    for (let t = this.open; t >= 0; t--) if (this.nodes[t] == e) return this.open = t, true;else this.localPreserveWS && (this.nodes[t].options |= SR);
    return false;
  }
  get currentPos() {
    this.closeExtra();
    let e = 0;
    for (let t = this.open; t >= 0; t--) {
      let n = this.nodes[t].content;
      for (let t = n.length - 1; t >= 0; t--) e += n[t].nodeSize;
      t && e++;
    }
    return e;
  }
  findAtPoint(e, t) {
    if (this.find) for (let n = 0; n < this.find.length; n++) this.find[n].node == e && this.find[n].offset == t && (this.find[n].pos = this.currentPos);
  }
  findInside(e) {
    if (this.find) for (let t = 0; t < this.find.length; t++) this.find[t].pos == null && e.nodeType == 1 && e.contains(this.find[t].node) && (this.find[t].pos = this.currentPos);
  }
  findAround(e, t, n) {
    if (e != t && this.find) for (let r = 0; r < this.find.length; r++) this.find[r].pos == null && e.nodeType == 1 && e.contains(this.find[r].node) && t.compareDocumentPosition(this.find[r].node) & (n ? 2 : 4) && (this.find[r].pos = this.currentPos);
  }
  findInText(e) {
    if (this.find) for (let t = 0; t < this.find.length; t++) this.find[t].node == e && (this.find[t].pos = this.currentPos - (e.nodeValue.length - this.find[t].offset));
  }
  matchesContext(e) {
    if (e.indexOf(`|`) > -1) return e.split(/\s*\|\s*/).some(this.matchesContext, this);
    let t = e.split(`/`),
      n = this.options.context,
      r = !this.isOpen && (!n || n.parent.type == this.nodes[0].type),
      i = -(n ? n.depth + 1 : 0) + +!r,
      a = (e, o) => {
        for (; e >= 0; e--) {
          let s = t[e];
          if (s == ``) {
            if (e == t.length - 1 || e == 0) continue;
            for (; o >= i; o--) if (a(e - 1, o)) return true;
            return false;
          }
          {
            let e = o > 0 || o == 0 && r ? this.nodes[o].type : n && o >= i ? n.node(o - i).type : null;
            if (!e || e.name != s && !e.isInGroup(s)) return false;
            o--;
          }
        }
        return true;
      };
    return a(t.length - 1, this.open);
  }
  textblockFromContext() {
    let e = this.options.context;
    if (e) for (let t = e.depth; t >= 0; t--) {
      let n = e.node(t).contentMatchAt(e.indexAfter(t)).defaultType;
      if (n && n.isTextblock && n.defaultAttrs) return n;
    }
    for (let e in this.parser.schema.nodes) {
      let t = this.parser.schema.nodes[e];
      if (t.isTextblock && t.defaultAttrs) return t;
    }
  }
};
function Z_n(e) {
  for (let t = e.firstChild, n = null; t; t = t.nextSibling) {
    let e = t.nodeType == 1 ? t.nodeName.toLowerCase() : null;
    e && q_n.hasOwnProperty(e) && n ? (n.appendChild(t), t = n) : e == `li` ? n = t : e && (n = null);
  }
}

function Q_n(e, t) {
  return (e.matches || e.msMatchesSelector || e.webkitMatchesSelector || e.mozMatchesSelector).call(e, t);
}

function $_n(e) {
  let t = {};
  for (let n in e) t[n] = e[n];
  return t;
}

function e1n(e, t) {
  let n = t.schema.nodes;
  for (let r in n) {
    let i = n[r];
    if (!i.allowsMarkType(e)) continue;
    let a = [],
      o = e => {
        a.push(e);
        for (let n = 0; n < e.edgeCount; n++) {
          let {
            type: r,
            next: i
          } = e.edge(n);
          if (r == t || a.indexOf(i) < 0 && o(i)) return true;
        }
      };
    if (o(i.contentMatch)) return true;
  }
}

var TR = class e {
  constructor(e, t) {
    this.nodes = e, this.marks = t;
  }
  serializeFragment(e, t = {}, n) {
    n ||= ER(t).createDocumentFragment();
    let r = n,
      i = [];
    return e.forEach(e => {
      if (i.length || e.marks.length) {
        let n = 0,
          a = 0;
        for (; n < i.length && a < e.marks.length;) {
          let t = e.marks[a];
          if (!this.marks[t.type.name]) a++;else {
            if (!t.eq(i[n][0]) || t.type.spec.spanning === false) break;
            n++, a++;
          }
        }
        for (; n < i.length;) r = i.pop()[1];
        for (; a < e.marks.length;) {
          let n = e.marks[a++],
            o = this.serializeMark(n, e.isInline, t);
          o && (i.push([n, r]), r.appendChild(o.dom), r = o.contentDOM || o.dom);
        }
      }
      r.appendChild(this.serializeNodeInner(e, t));
    }), n;
  }
  serializeNodeInner(e, t) {
    if (e.isText) return ER(t).createTextNode(e.text);
    let {
      dom: n,
      contentDOM: r
    } = DR(ER(t), this.nodes[e.type.name](e), null, e.attrs);
    if (r) {
      if (e.isLeaf) throw RangeError(`Content hole not allowed in a leaf node spec`);
      this.serializeFragment(e.content, t, r);
    }
    return n;
  }
  serializeNode(e, t = {}) {
    let n = this.serializeNodeInner(e, t);
    for (let r = e.marks.length - 1; r >= 0; r--) {
      let i = this.serializeMark(e.marks[r], e.isInline, t);
      i && ((i.contentDOM || i.dom).appendChild(n), n = i.dom);
    }
    return n;
  }
  serializeMark(e, t, n = {}) {
    let r = this.marks[e.type.name];
    return r && DR(ER(n), r(e, t), null, e.attrs);
  }
  static renderSpec(e, t, n = null, r) {
    return typeof t == `string` ? {
      dom: e.createTextNode(t)
    } : DR(e, t, n, r);
  }
  static fromSchema(t) {
    return t.cached.domSerializer || (t.cached.domSerializer = new e(this.nodesFromSchema(t), this.marksFromSchema(t)));
  }
  static nodesFromSchema(e) {
    let t = t1n(e.nodes);
    return t.text ||= e => e.text, t;
  }
  static marksFromSchema(e) {
    return t1n(e.marks);
  }
};
function t1n(e) {
  let t = {};
  for (let n in e) {
    let r = e[n].spec.toDOM;
    r && (t[n] = r);
  }
  return t;
}

function ER(e) {
  return e.document || window.document;
}

var n1n = new WeakMap();
function r1n(e) {
  let t = n1n.get(e);
  return t === void 0 && n1n.set(e, t = i1n(e)), t;
}

function i1n(e) {
  let t = null;
  function n(e) {
    if (e && typeof e == `object`) {
      if (Array.isArray(e)) {
        if (typeof e[0] == `string`) t ||= [], t.push(e);else for (let t = 0; t < e.length; t++) n(e[t]);
      } else for (let t in e) n(e[t]);
    }
  }
  return n(e), t;
}

function DR(e, t, n, r) {
  if (t.nodeType == 1) return {
    dom: t
  };
  if (t.dom && t.dom.nodeType == 1) return t;
  let i = t[0],
    a;
  if (typeof i != `string`) throw RangeError(`Invalid array passed to renderSpec`);
  if (r && (a = r1n(r)) && a.indexOf(t) > -1) throw RangeError(`Using an array from an attribute object as a DOM spec. This may be an attempted cross site scripting attack.`);
  let o = i.indexOf(` `);
  o > 0 && (n = i.slice(0, o), i = i.slice(o + 1));
  let s,
    c = n ? e.createElementNS(n, i) : e.createElement(i),
    l = t[1],
    u = 1;
  if (l && typeof l == `object` && l.nodeType == null && !Array.isArray(l)) {
    u = 2;
    for (let e in l) if (l[e] != null) {
      let t = e.indexOf(` `);
      t > 0 ? c.setAttributeNS(e.slice(0, t), e.slice(t + 1), l[e]) : e == `style` && c.style ? c.style.cssText = l[e] : c.setAttribute(e, l[e]);
    }
  }
  for (let i = u; i < t.length; i++) {
    let a = t[i];
    if (a === 0) {
      if (i < t.length - 1 || i > u) throw RangeError(`Content hole must be the only child of its parent node`);
      return {
        dom: c,
        contentDOM: c
      };
    }
    if (typeof a == `string`) c.appendChild(e.createTextNode(a));else {
      let {
        dom: t,
        contentDOM: i
      } = DR(e, a, n, r);
      if (c.appendChild(t), i) {
        if (s) throw RangeError(`Multiple content holes`);
        s = i;
      }
    }
  }
  return {
    dom: c,
    contentDOM: s
  };
}

var a1n = 65535;
var o1n = 2 ** 16;
function s1n(e, t) {
  return e + t * o1n;
}

function c1n(e) {
  return e & a1n;
}

function l1n(e) {
  return (e - (e & a1n)) / o1n;
}

var u1n = 1;
var d1n = 2;
var f1n = 4;
var p1n = 8;
var m1n = class {
  constructor(e, t, n) {
    this.pos = e, this.delInfo = t, this.recover = n;
  }
  get deleted() {
    return (this.delInfo & p1n) > 0;
  }
  get deletedBefore() {
    return (this.delInfo & 5) > 0;
  }
  get deletedAfter() {
    return (this.delInfo & 6) > 0;
  }
  get deletedAcross() {
    return (this.delInfo & f1n) > 0;
  }
};
var OR = class e {
  constructor(t, n = false) {
    if (this.ranges = t, this.inverted = n, !t.length && e.empty) return e.empty;
  }
  recover(e) {
    let t = 0,
      n = c1n(e);
    if (!this.inverted) for (let e = 0; e < n; e++) t += this.ranges[e * 3 + 2] - this.ranges[e * 3 + 1];
    return this.ranges[n * 3] + t + l1n(e);
  }
  mapResult(e, t = 1) {
    return this._map(e, t, false);
  }
  map(e, t = 1) {
    return this._map(e, t, true);
  }
  _map(e, t, n) {
    let r = 0,
      i = this.inverted ? 2 : 1,
      a = this.inverted ? 1 : 2;
    for (let o = 0; o < this.ranges.length; o += 3) {
      let s = this.ranges[o] - (this.inverted ? r : 0);
      if (s > e) break;
      let c = this.ranges[o + i],
        l = this.ranges[o + a],
        u = s + c;
      if (e <= u) {
        let i = c ? e == s ? -1 : e == u ? 1 : t : t,
          a = s + r + (i < 0 ? 0 : l);
        if (n) return a;
        let d = e == (t < 0 ? s : u) ? null : s1n(o / 3, e - s),
          f = e == s ? d1n : e == u ? u1n : f1n;
        return (t < 0 ? e != s : e != u) && (f |= p1n), new m1n(a, f, d);
      }
      r += l - c;
    }
    return n ? e + r : new m1n(e + r, 0, null);
  }
  touches(e, t) {
    let n = 0,
      r = c1n(t),
      i = this.inverted ? 2 : 1,
      a = this.inverted ? 1 : 2;
    for (let t = 0; t < this.ranges.length; t += 3) {
      let o = this.ranges[t] - (this.inverted ? n : 0);
      if (o > e) break;
      let s = this.ranges[t + i];
      if (e <= o + s && t == r * 3) return true;
      n += this.ranges[t + a] - s;
    }
    return false;
  }
  forEach(e) {
    let t = this.inverted ? 2 : 1,
      n = this.inverted ? 1 : 2;
    for (let r = 0, i = 0; r < this.ranges.length; r += 3) {
      let a = this.ranges[r],
        o = a - (this.inverted ? i : 0),
        s = a + (this.inverted ? 0 : i),
        c = this.ranges[r + t],
        l = this.ranges[r + n];
      e(o, o + c, s, s + l), i += l - c;
    }
  }
  invert() {
    return new e(this.ranges, !this.inverted);
  }
  toString() {
    return (this.inverted ? `-` : ``) + JSON.stringify(this.ranges);
  }
  static offset(t) {
    return t == 0 ? e.empty : new e(t < 0 ? [0, -t, 0] : [0, 0, t]);
  }
};
OR.empty = new OR([]);
var h1n = class e {
  constructor(e, t, n = 0, r = e ? e.length : 0) {
    this.mirror = t, this.from = n, this.to = r, this._maps = e || [], this.ownData = !(e || t);
  }
  get maps() {
    return this._maps;
  }
  slice(t = 0, n = this.maps.length) {
    return new e(this._maps, this.mirror, t, n);
  }
  appendMap(e, t) {
    this.ownData ||= (this._maps = this._maps.slice(), this.mirror = this.mirror && this.mirror.slice(), true), this.to = this._maps.push(e), t != null && this.setMirror(this._maps.length - 1, t);
  }
  appendMapping(e) {
    for (let t = 0, n = this._maps.length; t < e._maps.length; t++) {
      let r = e.getMirror(t);
      this.appendMap(e._maps[t], r != null && r < t ? n + r : void 0);
    }
  }
  getMirror(e) {
    if (this.mirror) {
      for (let t = 0; t < this.mirror.length; t++) if (this.mirror[t] == e) return this.mirror[t + (t % 2 ? -1 : 1)];
    }
  }
  setMirror(e, t) {
    this.mirror ||= [], this.mirror.push(e, t);
  }
  appendMappingInverted(e) {
    for (let t = e.maps.length - 1, n = this._maps.length + e._maps.length; t >= 0; t--) {
      let r = e.getMirror(t);
      this.appendMap(e._maps[t].invert(), r != null && r > t ? n - r - 1 : void 0);
    }
  }
  invert() {
    let t = new e();
    return t.appendMappingInverted(this), t;
  }
  map(e, t = 1) {
    if (this.mirror) return this._map(e, t, true);
    for (let n = this.from; n < this.to; n++) e = this._maps[n].map(e, t);
    return e;
  }
  mapResult(e, t = 1) {
    return this._map(e, t, false);
  }
  _map(e, t, n) {
    let r = 0;
    for (let n = this.from; n < this.to; n++) {
      let i = this._maps[n].mapResult(e, t);
      if (i.recover != null) {
        let t = this.getMirror(n);
        if (t != null && t > n && t < this.to) {
          n = t, e = this._maps[t].recover(i.recover);
          continue;
        }
      }
      r |= i.delInfo, e = i.pos;
    }
    return n ? e : new m1n(e, r, null);
  }
};
var g1n = Object.create(null);
var kR = class {
  getMap() {
    return OR.empty;
  }
  merge(e) {
    return null;
  }
  static fromJSON(e, t) {
    if (!t || !t.stepType) throw RangeError(`Invalid input for Step.fromJSON`);
    let n = g1n[t.stepType];
    if (!n) throw RangeError(`No step type ${t.stepType} defined`);
    return n.fromJSON(e, t);
  }
  static jsonID(e, t) {
    if (e in g1n) throw RangeError(`Duplicate use of step JSON ID ` + e);
    return g1n[e] = t, t.prototype.jsonID = e, t;
  }
};
var AR = class e {
  constructor(e, t) {
    this.doc = e, this.failed = t;
  }
  static ok(t) {
    return new e(t, null);
  }
  static fail(t) {
    return new e(null, t);
  }
  static fromReplace(t, n, r, i) {
    try {
      return e.ok(t.replace(n, r, i));
    } catch (t) {
      if (t instanceof fR) return e.fail(t.message);
      throw t;
    }
  }
};
function _1n(e, t, n) {
  let r = [];
  for (let i = 0; i < e.childCount; i++) {
    let a = e.child(i);
    a.content.size && (a = a.copy(_1n(a.content, t, a))), a.isInline && (a = t(a, n, i)), r.push(a);
  }
  return cR.fromArray(r);
}

var v1n = class e extends kR {
  constructor(e, t, n) {
    super(), this.from = e, this.to = t, this.mark = n;
  }
  apply(e) {
    let t = e.slice(this.from, this.to),
      n = e.resolve(this.from),
      r = n.node(n.sharedDepth(this.to)),
      i = new pR(_1n(t.content, (e, t) => !e.isAtom || !t.type.allowsMarkType(this.mark.type) ? e : e.mark(this.mark.addToSet(e.marks)), r), t.openStart, t.openEnd);
    return AR.fromReplace(e, this.from, this.to, i);
  }
  invert() {
    return new jR(this.from, this.to, this.mark);
  }
  map(t) {
    let n = t.mapResult(this.from, 1),
      r = t.mapResult(this.to, -1);
    return n.deleted && r.deleted || n.pos >= r.pos ? null : new e(n.pos, r.pos, this.mark);
  }
  merge(t) {
    return t instanceof e && t.mark.eq(this.mark) && this.from <= t.to && this.to >= t.from ? new e(Math.min(this.from, t.from), Math.max(this.to, t.to), this.mark) : null;
  }
  toJSON() {
    return {
      stepType: `addMark`,
      mark: this.mark.toJSON(),
      from: this.from,
      to: this.to
    };
  }
  static fromJSON(t, n) {
    if (typeof n.from != `number` || typeof n.to != `number`) throw RangeError(`Invalid input for AddMarkStep.fromJSON`);
    return new e(n.from, n.to, t.markFromJSON(n.mark));
  }
};
kR.jsonID(`addMark`, v1n);
var jR = class e extends kR {
  constructor(e, t, n) {
    super(), this.from = e, this.to = t, this.mark = n;
  }
  apply(e) {
    let t = e.slice(this.from, this.to),
      n = new pR(_1n(t.content, e => e.mark(this.mark.removeFromSet(e.marks)), e), t.openStart, t.openEnd);
    return AR.fromReplace(e, this.from, this.to, n);
  }
  invert() {
    return new v1n(this.from, this.to, this.mark);
  }
  map(t) {
    let n = t.mapResult(this.from, 1),
      r = t.mapResult(this.to, -1);
    return n.deleted && r.deleted || n.pos >= r.pos ? null : new e(n.pos, r.pos, this.mark);
  }
  merge(t) {
    return t instanceof e && t.mark.eq(this.mark) && this.from <= t.to && this.to >= t.from ? new e(Math.min(this.from, t.from), Math.max(this.to, t.to), this.mark) : null;
  }
  toJSON() {
    return {
      stepType: `removeMark`,
      mark: this.mark.toJSON(),
      from: this.from,
      to: this.to
    };
  }
  static fromJSON(t, n) {
    if (typeof n.from != `number` || typeof n.to != `number`) throw RangeError(`Invalid input for RemoveMarkStep.fromJSON`);
    return new e(n.from, n.to, t.markFromJSON(n.mark));
  }
};
kR.jsonID(`removeMark`, jR);
var y1n = class e extends kR {
  constructor(e, t) {
    super(), this.pos = e, this.mark = t;
  }
  apply(e) {
    let t = e.nodeAt(this.pos);
    if (!t) return AR.fail(`No node at mark step's position`);
    let n = t.type.create(t.attrs, null, this.mark.addToSet(t.marks));
    return AR.fromReplace(e, this.pos, this.pos + 1, new pR(cR.from(n), 0, +!t.isLeaf));
  }
  invert(t) {
    let n = t.nodeAt(this.pos);
    if (n) {
      let t = this.mark.addToSet(n.marks);
      if (t.length == n.marks.length) {
        for (let r = 0; r < n.marks.length; r++) if (!n.marks[r].isInSet(t)) return new e(this.pos, n.marks[r]);
        return new e(this.pos, this.mark);
      }
    }
    return new MR(this.pos, this.mark);
  }
  map(t) {
    let n = t.mapResult(this.pos, 1);
    return n.deletedAfter ? null : new e(n.pos, this.mark);
  }
  toJSON() {
    return {
      stepType: `addNodeMark`,
      pos: this.pos,
      mark: this.mark.toJSON()
    };
  }
  static fromJSON(t, n) {
    if (typeof n.pos != `number`) throw RangeError(`Invalid input for AddNodeMarkStep.fromJSON`);
    return new e(n.pos, t.markFromJSON(n.mark));
  }
};
kR.jsonID(`addNodeMark`, y1n);
var MR = class e extends kR {
  constructor(e, t) {
    super(), this.pos = e, this.mark = t;
  }
  apply(e) {
    let t = e.nodeAt(this.pos);
    if (!t) return AR.fail(`No node at mark step's position`);
    let n = t.type.create(t.attrs, null, this.mark.removeFromSet(t.marks));
    return AR.fromReplace(e, this.pos, this.pos + 1, new pR(cR.from(n), 0, +!t.isLeaf));
  }
  invert(e) {
    let t = e.nodeAt(this.pos);
    return !t || !this.mark.isInSet(t.marks) ? this : new y1n(this.pos, this.mark);
  }
  map(t) {
    let n = t.mapResult(this.pos, 1);
    return n.deletedAfter ? null : new e(n.pos, this.mark);
  }
  toJSON() {
    return {
      stepType: `removeNodeMark`,
      pos: this.pos,
      mark: this.mark.toJSON()
    };
  }
  static fromJSON(t, n) {
    if (typeof n.pos != `number`) throw RangeError(`Invalid input for RemoveNodeMarkStep.fromJSON`);
    return new e(n.pos, t.markFromJSON(n.mark));
  }
};
kR.jsonID(`removeNodeMark`, MR);
var NR = class e extends kR {
  constructor(e, t, n, r = false) {
    super(), this.from = e, this.to = t, this.slice = n, this.structure = r;
  }
  apply(e) {
    return this.structure && b1n(e, this.from, this.to) ? AR.fail(`Structure replace would overwrite content`) : AR.fromReplace(e, this.from, this.to, this.slice);
  }
  getMap() {
    return new OR([this.from, this.to - this.from, this.slice.size]);
  }
  invert(t) {
    return new e(this.from, this.from + this.slice.size, t.slice(this.from, this.to));
  }
  map(t) {
    let n = t.mapResult(this.to, -1),
      r = this.from == this.to && e.MAP_BIAS < 0 ? n : t.mapResult(this.from, 1);
    return r.deletedAcross && n.deletedAcross ? null : new e(r.pos, Math.max(r.pos, n.pos), this.slice, this.structure);
  }
  merge(t) {
    if (!(t instanceof e) || t.structure || this.structure) return null;
    if (this.from + this.slice.size == t.from && !this.slice.openEnd && !t.slice.openStart) {
      let n = this.slice.size + t.slice.size == 0 ? pR.empty : new pR(this.slice.content.append(t.slice.content), this.slice.openStart, t.slice.openEnd);
      return new e(this.from, this.to + (t.to - t.from), n, this.structure);
    }
    if (t.to == this.from && !this.slice.openStart && !t.slice.openEnd) {
      let n = this.slice.size + t.slice.size == 0 ? pR.empty : new pR(t.slice.content.append(this.slice.content), t.slice.openStart, this.slice.openEnd);
      return new e(t.from, this.to, n, this.structure);
    }
    return null;
  }
  toJSON() {
    let e = {
      stepType: `replace`,
      from: this.from,
      to: this.to
    };
    return this.slice.size && (e.slice = this.slice.toJSON()), this.structure && (e.structure = true), e;
  }
  static fromJSON(t, n) {
    if (typeof n.from != `number` || typeof n.to != `number`) throw RangeError(`Invalid input for ReplaceStep.fromJSON`);
    return new e(n.from, n.to, pR.fromJSON(t, n.slice), !!n.structure);
  }
};
NR.MAP_BIAS = 1, kR.jsonID(`replace`, NR);
var PR = class e extends kR {
  constructor(e, t, n, r, i, a, o = false) {
    super(), this.from = e, this.to = t, this.gapFrom = n, this.gapTo = r, this.slice = i, this.insert = a, this.structure = o;
  }
  apply(e) {
    if (this.structure && (b1n(e, this.from, this.gapFrom) || b1n(e, this.gapTo, this.to))) return AR.fail(`Structure gap-replace would overwrite content`);
    let t = e.slice(this.gapFrom, this.gapTo);
    if (t.openStart || t.openEnd) return AR.fail(`Gap is not a flat range`);
    let n = this.slice.insertAt(this.insert, t.content);
    return n ? AR.fromReplace(e, this.from, this.to, n) : AR.fail(`Content does not fit in gap`);
  }
  getMap() {
    return new OR([this.from, this.gapFrom - this.from, this.insert, this.gapTo, this.to - this.gapTo, this.slice.size - this.insert]);
  }
  invert(t) {
    let n = this.gapTo - this.gapFrom;
    return new e(this.from, this.from + this.slice.size + n, this.from + this.insert, this.from + this.insert + n, t.slice(this.from, this.to).removeBetween(this.gapFrom - this.from, this.gapTo - this.from), this.gapFrom - this.from, this.structure);
  }
  map(t) {
    let n = t.mapResult(this.from, 1),
      r = t.mapResult(this.to, -1),
      i = this.from == this.gapFrom ? n.pos : t.map(this.gapFrom, -1),
      a = this.to == this.gapTo ? r.pos : t.map(this.gapTo, 1);
    return n.deletedAcross && r.deletedAcross || i < n.pos || a > r.pos ? null : new e(n.pos, r.pos, i, a, this.slice, this.insert, this.structure);
  }
  toJSON() {
    let e = {
      stepType: `replaceAround`,
      from: this.from,
      to: this.to,
      gapFrom: this.gapFrom,
      gapTo: this.gapTo,
      insert: this.insert
    };
    return this.slice.size && (e.slice = this.slice.toJSON()), this.structure && (e.structure = true), e;
  }
  static fromJSON(t, n) {
    if (typeof n.from != `number` || typeof n.to != `number` || typeof n.gapFrom != `number` || typeof n.gapTo != `number` || typeof n.insert != `number`) throw RangeError(`Invalid input for ReplaceAroundStep.fromJSON`);
    return new e(n.from, n.to, n.gapFrom, n.gapTo, pR.fromJSON(t, n.slice), n.insert, !!n.structure);
  }
};
kR.jsonID(`replaceAround`, PR);
function b1n(e, t, n) {
  let r = e.resolve(t),
    i = n - t,
    a = r.depth;
  for (; i > 0 && a > 0 && r.indexAfter(a) == r.node(a).childCount;) a--, i--;
  if (i > 0) {
    let e = r.node(a).maybeChild(r.indexAfter(a));
    for (; i > 0;) {
      if (!e || e.isLeaf) return true;
      e = e.firstChild, i--;
    }
  }
  return false;
}

function x1n(e, t, n, r) {
  let i = [],
    a = [],
    o,
    s;
  e.doc.nodesBetween(t, n, (e, c, l) => {
    if (!e.isInline) return;
    let u = e.marks;
    if (!r.isInSet(u) && l.type.allowsMarkType(r.type)) {
      let l = Math.max(c, t),
        d = Math.min(c + e.nodeSize, n),
        f = r.addToSet(u);
      for (let e = 0; e < u.length; e++) u[e].isInSet(f) || (o && o.to == l && o.mark.eq(u[e]) ? o.to = d : i.push(o = new jR(l, d, u[e])));
      s && s.to == l ? s.to = d : a.push(s = new v1n(l, d, r));
    }
  }), i.forEach(t => e.step(t)), a.forEach(t => e.step(t));
}

function S1n(e, t, n, r) {
  let i = [],
    a = 0;
  e.doc.nodesBetween(t, n, (e, o) => {
    if (!e.isInline) return;
    a++;
    let s = null;
    if (r instanceof B_n) {
      let t = e.marks,
        n;
      for (; n = r.isInSet(t);) (s ||= []).push(n), t = n.removeFromSet(t);
    } else r ? r.isInSet(e.marks) && (s = [r]) : s = e.marks;
    if (s && s.length) {
      let r = Math.min(o + e.nodeSize, n);
      for (let e = 0; e < s.length; e++) {
        let n = s[e],
          c;
        for (let e = 0; e < i.length; e++) {
          let t = i[e];
          t.step == a - 1 && n.eq(i[e].style) && (c = t);
        }
        c ? (c.to = r, c.step = a) : i.push({
          style: n,
          from: Math.max(o, t),
          to: r,
          step: a
        });
      }
    }
  }), i.forEach(t => e.step(new jR(t.from, t.to, t.style)));
}

function C1n(e, t, n, r = n.contentMatch, i = true) {
  let a = e.doc.nodeAt(t),
    o = [],
    s = t + 1;
  for (let t = 0; t < a.childCount; t++) {
    let c = a.child(t),
      l = s + c.nodeSize,
      u = r.matchType(c.type);
    if (!u) o.push(new NR(s, l, pR.empty));else {
      r = u;
      for (let t = 0; t < c.marks.length; t++) n.allowsMarkType(c.marks[t].type) || e.step(new jR(s, l, c.marks[t]));
      if (i && c.isText && n.whitespace != `pre`) {
        let e,
          t = /\r?\n|\r/g,
          r;
        for (; e = t.exec(c.text);) r ||= new pR(cR.from(n.schema.text(` `, n.allowedMarks(c.marks))), 0, 0), o.push(new NR(s + e.index, s + e.index + e[0].length, r));
      }
    }
    s = l;
  }
  if (!r.validEnd) {
    let t = r.fillBefore(cR.empty, true);
    e.replace(s, s, new pR(t, 0, 0));
  }
  for (let t = o.length - 1; t >= 0; t--) e.step(o[t]);
}

function w1n(e, t, n) {
  return (t == 0 || e.canReplace(t, e.childCount)) && (n == e.childCount || e.canReplace(0, n));
}

function FR(e) {
  let t = e.parent.content.cutByIndex(e.startIndex, e.endIndex);
  for (let n = e.depth, r = 0, i = 0;; --n) {
    let a = e.$from.node(n),
      o = e.$from.index(n) + r,
      s = e.$to.indexAfter(n) - i;
    if (n < e.depth && a.canReplace(o, s, t)) return n;
    if (n == 0 || a.type.spec.isolating || !w1n(a, o, s)) break;
    o && (r = 1), s < a.childCount && (i = 1);
  }
  return null;
}

function T1n(e, t, n) {
  let {
      $from: r,
      $to: i,
      depth: a
    } = t,
    o = r.before(a + 1),
    s = i.after(a + 1),
    c = o,
    l = s,
    u = cR.empty,
    d = 0;
  for (let e = a, t = false; e > n; e--) t || r.index(e) > 0 ? (t = true, u = cR.from(r.node(e).copy(u)), d++) : c--;
  let f = cR.empty,
    p = 0;
  for (let e = a, t = false; e > n; e--) t || i.after(e + 1) < i.end(e) ? (t = true, f = cR.from(i.node(e).copy(f)), p++) : l++;
  e.step(new PR(c, l, o, s, new pR(u.append(f), d, p), u.size - d, true));
}

function E1n(e, t, n = null, r = e) {
  let i = O1n(e, t),
    a = i && k1n(r, t);
  return a ? i.map(D1n).concat({
    type: t,
    attrs: n
  }).concat(a.map(D1n)) : null;
}

function D1n(e) {
  return {
    type: e,
    attrs: null
  };
}

function O1n(e, t) {
  let {
      parent: n,
      startIndex: r,
      endIndex: i
    } = e,
    a = n.contentMatchAt(r).findWrapping(t);
  if (!a) return null;
  let o = a.length ? a[0] : t;
  return n.canReplaceWith(r, i, o) ? a : null;
}

function k1n(e, t) {
  let {
      parent: n,
      startIndex: r,
      endIndex: i
    } = e,
    a = n.child(r),
    o = t.contentMatch.findWrapping(a.type);
  if (!o) return null;
  let s = (o.length ? o[o.length - 1] : t).contentMatch;
  for (let e = r; s && e < i; e++) s = s.matchType(n.child(e).type);
  return !s || !s.validEnd ? null : o;
}

function A1n(e, t, n) {
  let r = cR.empty;
  for (let e = n.length - 1; e >= 0; e--) {
    if (r.size) {
      let t = n[e].type.contentMatch.matchFragment(r);
      if (!t || !t.validEnd) throw RangeError(`Wrapper type given to Transform.wrap does not form valid content of its parent wrapper`);
    }
    r = cR.from(n[e].type.create(n[e].attrs, r));
  }
  let i = t.start,
    a = t.end;
  e.step(new PR(i, a, i, a, new pR(r, 0, 0), n.length, true));
}

function j1n(e, t, n, r, i) {
  if (!r.isTextblock) throw RangeError(`Type given to setBlockType should be a textblock`);
  let a = e.steps.length;
  e.doc.nodesBetween(t, n, (t, n) => {
    let o = typeof i == `function` ? i(t) : i;
    if (t.isTextblock && !t.hasMarkup(r, o) && P1n(e.doc, e.mapping.slice(a).map(n), r)) {
      let i = null;
      if (r.schema.linebreakReplacement) {
        let e = r.whitespace == `pre`,
          t = !!r.contentMatch.matchType(r.schema.linebreakReplacement);
        e && !t ? i = false : !e && t && (i = true);
      }
      i === false && N1n(e, t, n, a), C1n(e, e.mapping.slice(a).map(n, 1), r, void 0, i === null);
      let s = e.mapping.slice(a),
        c = s.map(n, 1),
        l = s.map(n + t.nodeSize, 1);
      return e.step(new PR(c, l, c + 1, l - 1, new pR(cR.from(r.create(o, null, t.marks)), 0, 0), 1, true)), i === true && M1n(e, t, n, a), false;
    }
  });
}

function M1n(e, t, n, r) {
  t.forEach((i, a) => {
    if (i.isText) {
      let o,
        s = /\r?\n|\r/g;
      for (; o = s.exec(i.text);) {
        let i = e.mapping.slice(r).map(n + 1 + a + o.index);
        e.replaceWith(i, i + 1, t.type.schema.linebreakReplacement.create());
      }
    }
  });
}

function N1n(e, t, n, r) {
  t.forEach((i, a) => {
    if (i.type == i.type.schema.linebreakReplacement) {
      let i = e.mapping.slice(r).map(n + 1 + a);
      e.replaceWith(i, i + 1, t.type.schema.text(`
`));
    }
  });
}

function P1n(e, t, n) {
  let r = e.resolve(t),
    i = r.index();
  return r.parent.canReplaceWith(i, i + 1, n);
}

function F1n(e, t, n, r, i) {
  let a = e.doc.nodeAt(t);
  if (!a) throw RangeError(`No node at given position`);
  n ||= a.type;
  let o = n.create(r, null, i || a.marks);
  if (a.isLeaf) return e.replaceWith(t, t + a.nodeSize, o);
  if (!n.validContent(a.content)) throw RangeError(`Invalid content for node type ` + n.name);
  e.step(new PR(t, t + a.nodeSize, t + 1, t + a.nodeSize - 1, new pR(cR.from(o), 0, 0), 1, true));
}

function IR(e, t, n = 1, r) {
  let i = e.resolve(t),
    a = i.depth - n,
    o = r && r[r.length - 1] || i.parent;
  if (a < 0 || i.parent.type.spec.isolating || !i.parent.canReplace(i.index(), i.parent.childCount) || !o.type.validContent(i.parent.content.cutByIndex(i.index(), i.parent.childCount))) return false;
  for (let e = i.depth - 1, t = n - 2; e > a; e--, t--) {
    let n = i.node(e),
      a = i.index(e);
    if (n.type.spec.isolating) return false;
    let o = n.content.cutByIndex(a, n.childCount),
      s = r && r[t + 1];
    s && (o = o.replaceChild(0, s.type.create(s.attrs)));
    let c = r && r[t] || n;
    if (!n.canReplace(a + 1, n.childCount) || !c.type.validContent(o)) return false;
  }
  let s = i.indexAfter(a),
    c = r && r[0];
  return i.node(a).canReplaceWith(s, s, c ? c.type : i.node(a + 1).type);
}

function I1n(e, t, n = 1, r) {
  let i = e.doc.resolve(t),
    a = cR.empty,
    o = cR.empty;
  for (let e = i.depth, t = i.depth - n, s = n - 1; e > t; e--, s--) {
    a = cR.from(i.node(e).copy(a));
    let t = r && r[s];
    o = cR.from(t ? t.type.create(t.attrs, o) : i.node(e).copy(o));
  }
  e.step(new NR(t, t, new pR(a.append(o), n, n), true));
}

function LR(e, t) {
  let n = e.resolve(t),
    r = n.index();
  return R1n(n.nodeBefore, n.nodeAfter) && n.parent.canReplace(r, r + 1);
}

function L1n(e, t) {
  t.content.size || e.type.compatibleContent(t.type);
  let n = e.contentMatchAt(e.childCount),
    {
      linebreakReplacement: r
    } = e.type.schema;
  for (let i = 0; i < t.childCount; i++) {
    let a = t.child(i),
      o = a.type == r ? e.type.schema.nodes.text : a.type;
    if (n = n.matchType(o), !n || !e.type.allowsMarks(a.marks)) return false;
  }
  return n.validEnd;
}

function R1n(e, t) {
  return !!(e && t && !e.isLeaf && L1n(e, t));
}

function RR(e, t, n = -1) {
  let r = e.resolve(t);
  for (let e = r.depth;; e--) {
    let i,
      a,
      o = r.index(e);
    if (e == r.depth ? (i = r.nodeBefore, a = r.nodeAfter) : n > 0 ? (i = r.node(e + 1), o++, a = r.node(e).maybeChild(o)) : (i = r.node(e).maybeChild(o - 1), a = r.node(e + 1)), i && !i.isTextblock && R1n(i, a) && r.node(e).canReplace(o, o + 1)) return t;
    if (e == 0) break;
    t = n < 0 ? r.before(e) : r.after(e);
  }
}

function z1n(e, t, n) {
  let r = null,
    {
      linebreakReplacement: i
    } = e.doc.type.schema,
    a = e.doc.resolve(t - n),
    o = a.node().type;
  if (i && o.inlineContent) {
    let e = o.whitespace == `pre`,
      t = !!o.contentMatch.matchType(i);
    e && !t ? r = false : !e && t && (r = true);
  }
  let s = e.steps.length;
  if (r === false) {
    let r = e.doc.resolve(t + n);
    N1n(e, r.node(), r.before(), s);
  }
  o.inlineContent && C1n(e, t + n - 1, o, a.node().contentMatchAt(a.index()), r == null);
  let c = e.mapping.slice(s),
    l = c.map(t - n);
  if (e.step(new NR(l, c.map(t + n, -1), pR.empty, true)), r === true) {
    let t = e.doc.resolve(l);
    M1n(e, t.node(), t.before(), e.steps.length);
  }
  return e;
}

function B1n(e, t, n) {
  let r = e.resolve(t);
  if (r.parent.canReplaceWith(r.index(), r.index(), n)) return t;
  if (r.parentOffset == 0) for (let e = r.depth - 1; e >= 0; e--) {
    let t = r.index(e);
    if (r.node(e).canReplaceWith(t, t, n)) return r.before(e + 1);
    if (t > 0) return null;
  }
  if (r.parentOffset == r.parent.content.size) for (let e = r.depth - 1; e >= 0; e--) {
    let t = r.indexAfter(e);
    if (r.node(e).canReplaceWith(t, t, n)) return r.after(e + 1);
    if (t < r.node(e).childCount) return null;
  }
  return null;
}

function V1n(e, t, n) {
  let r = e.resolve(t);
  if (!n.content.size) return t;
  let i = n.content;
  for (let e = 0; e < n.openStart; e++) i = i.firstChild.content;
  for (let e = 1; e <= (n.openStart == 0 && n.size ? 2 : 1); e++) for (let t = r.depth; t >= 0; t--) {
    let n = t == r.depth ? 0 : r.pos <= (r.start(t + 1) + r.end(t + 1)) / 2 ? -1 : 1,
      a = r.index(t) + +(n > 0),
      o = r.node(t),
      s = false;
    if (e == 1) s = o.canReplace(a, a, i);else {
      let e = o.contentMatchAt(a).findWrapping(i.firstChild.type);
      s = e && o.canReplaceWith(a, a, e[0]);
    }
    if (s) return n == 0 ? r.pos : n < 0 ? r.before(t + 1) : r.after(t + 1);
  }
  return null;
}

function zR(e, t, n = t, r = pR.empty) {
  if (t == n && !r.size) return null;
  let i = e.resolve(t),
    a = e.resolve(n);
  return H1n(i, a, r) ? new NR(t, n, r) : new U1n(i, a, r).fit();
}

function H1n(e, t, n) {
  return !n.openStart && !n.openEnd && e.start() == t.start() && e.parent.canReplace(e.index(), t.index(), n.content);
}

var U1n = class {
  constructor(e, t, n) {
    this.$from = e, this.$to = t, this.unplaced = n, this.frontier = [], this.placed = cR.empty;
    for (let t = 0; t <= e.depth; t++) {
      let n = e.node(t);
      this.frontier.push({
        type: n.type,
        match: n.contentMatchAt(e.indexAfter(t))
      });
    }
    for (let t = e.depth; t > 0; t--) this.placed = cR.from(e.node(t).copy(this.placed));
  }
  get depth() {
    return this.frontier.length - 1;
  }
  fit() {
    for (; this.unplaced.size;) {
      let e = this.findFittable();
      e ? this.placeNodes(e) : this.openMore() || this.dropNode();
    }
    let e = this.mustMoveInline(),
      t = this.placed.size - this.depth - this.$from.depth,
      n = this.$from,
      r = this.close(e < 0 ? this.$to : n.doc.resolve(e));
    if (!r) return null;
    let i = this.placed,
      a = n.depth,
      o = r.depth;
    for (; a && o && i.childCount == 1;) i = i.firstChild.content, a--, o--;
    let s = new pR(i, a, o);
    return e > -1 ? new PR(n.pos, e, this.$to.pos, this.$to.end(), s, t) : s.size || n.pos != this.$to.pos ? new NR(n.pos, r.pos, s) : null;
  }
  findFittable() {
    let e = this.unplaced.openStart;
    for (let t = this.unplaced.content, n = 0, r = this.unplaced.openEnd; n < e; n++) {
      let i = t.firstChild;
      if (t.childCount > 1 && (r = 0), i.type.spec.isolating && r <= n) {
        e = n;
        break;
      }
      t = i.content;
    }
    for (let t = 1; t <= 2; t++) for (let n = t == 1 ? e : this.unplaced.openStart; n >= 0; n--) {
      let e,
        r = null;
      n ? (r = W1n(this.unplaced.content, n - 1).firstChild, e = r.content) : e = this.unplaced.content;
      let i = e.firstChild;
      for (let e = this.depth; e >= 0; e--) {
        let {
            type: a,
            match: o
          } = this.frontier[e],
          s,
          c = null;
        if (t == 1 && (i ? o.matchType(i.type) || (c = o.fillBefore(cR.from(i), false)) : r && a.compatibleContent(r.type))) return {
          sliceDepth: n,
          frontierDepth: e,
          parent: r,
          inject: c
        };
        if (t == 2 && i && (s = o.findWrapping(i.type))) return {
          sliceDepth: n,
          frontierDepth: e,
          parent: r,
          wrap: s
        };
        if (r && o.matchType(r.type)) break;
      }
    }
  }
  openMore() {
    let {
        content: e,
        openStart: t,
        openEnd: n
      } = this.unplaced,
      r = W1n(e, t);
    return !r.childCount || r.firstChild.isLeaf ? false : (this.unplaced = new pR(e, t + 1, Math.max(n, r.size + t >= e.size - n ? t + 1 : 0)), true);
  }
  dropNode() {
    let {
        content: e,
        openStart: t,
        openEnd: n
      } = this.unplaced,
      r = W1n(e, t);
    if (r.childCount <= 1 && t > 0) {
      let i = e.size - t <= t + r.size;
      this.unplaced = new pR(BR(e, t - 1, 1), t - 1, i ? t - 1 : n);
    } else this.unplaced = new pR(BR(e, t, 1), t, n);
  }
  placeNodes({
    sliceDepth: e,
    frontierDepth: t,
    parent: n,
    inject: r,
    wrap: i
  }) {
    for (; this.depth > t;) this.closeFrontierNode();
    if (i) for (let e = 0; e < i.length; e++) this.openFrontierNode(i[e]);
    let a = this.unplaced,
      o = n ? n.content : a.content,
      s = a.openStart - e,
      c = 0,
      l = [],
      {
        match: u,
        type: d
      } = this.frontier[t];
    if (r) {
      for (let e = 0; e < r.childCount; e++) l.push(r.child(e));
      u = u.matchFragment(r);
    }
    let f = o.size + e - (a.content.size - a.openEnd);
    for (; c < o.childCount;) {
      let e = o.child(c),
        t = u.matchType(e.type);
      if (!t) break;
      c++, (c > 1 || s == 0 || e.content.size) && (u = t, l.push(G1n(e.mark(d.allowedMarks(e.marks)), c == 1 ? s : 0, c == o.childCount ? f : -1)));
    }
    let p = c == o.childCount;
    p || (f = -1), this.placed = VR(this.placed, t, cR.from(l)), this.frontier[t].match = u, p && f < 0 && n && n.type == this.frontier[this.depth].type && this.frontier.length > 1 && this.closeFrontierNode();
    for (let e = 0, t = o; e < f; e++) {
      let e = t.lastChild;
      this.frontier.push({
        type: e.type,
        match: e.contentMatchAt(e.childCount)
      }), t = e.content;
    }
    this.unplaced = p ? e == 0 ? pR.empty : new pR(BR(a.content, e - 1, 1), e - 1, f < 0 ? a.openEnd : e - 1) : new pR(BR(a.content, e, c), a.openStart, a.openEnd);
  }
  mustMoveInline() {
    if (!this.$to.parent.isTextblock) return -1;
    let e = this.frontier[this.depth],
      t;
    if (!e.type.isTextblock || !K1n(this.$to, this.$to.depth, e.type, e.match, false) || this.$to.depth == this.depth && (t = this.findCloseLevel(this.$to)) && t.depth == this.depth) return -1;
    let {
        depth: n
      } = this.$to,
      r = this.$to.after(n);
    for (; n > 1 && r == this.$to.end(--n);) ++r;
    return r;
  }
  findCloseLevel(e) {
    e: for (let t = Math.min(this.depth, e.depth); t >= 0; t--) {
      let {
          match: n,
          type: r
        } = this.frontier[t],
        i = t < e.depth && e.end(t + 1) == e.pos + (e.depth - (t + 1)),
        a = K1n(e, t, r, n, i);
      if (a) {
        for (let n = t - 1; n >= 0; n--) {
          let {
              match: t,
              type: r
            } = this.frontier[n],
            i = K1n(e, n, r, t, true);
          if (!i || i.childCount) continue e;
        }
        return {
          depth: t,
          fit: a,
          move: i ? e.doc.resolve(e.after(t + 1)) : e
        };
      }
    }
  }
  close(e) {
    let t = this.findCloseLevel(e);
    if (!t) return null;
    for (; this.depth > t.depth;) this.closeFrontierNode();
    t.fit.childCount && (this.placed = VR(this.placed, t.depth, t.fit)), e = t.move;
    for (let n = t.depth + 1; n <= e.depth; n++) {
      let t = e.node(n),
        r = t.type.contentMatch.fillBefore(t.content, true, e.index(n));
      this.openFrontierNode(t.type, t.attrs, r);
    }
    return e;
  }
  openFrontierNode(e, t = null, n) {
    let r = this.frontier[this.depth];
    r.match = r.match.matchType(e), this.placed = VR(this.placed, this.depth, cR.from(e.create(t, n))), this.frontier.push({
      type: e,
      match: e.contentMatch
    });
  }
  closeFrontierNode() {
    let e = this.frontier.pop().match.fillBefore(cR.empty, true);
    e.childCount && (this.placed = VR(this.placed, this.frontier.length, e));
  }
};
function BR(e, t, n) {
  return t == 0 ? e.cutByIndex(n, e.childCount) : e.replaceChild(0, e.firstChild.copy(BR(e.firstChild.content, t - 1, n)));
}

function VR(e, t, n) {
  return t == 0 ? e.append(n) : e.replaceChild(e.childCount - 1, e.lastChild.copy(VR(e.lastChild.content, t - 1, n)));
}

function W1n(e, t) {
  for (let n = 0; n < t; n++) e = e.firstChild.content;
  return e;
}

function G1n(e, t, n) {
  if (t <= 0) return e;
  let r = e.content;
  return t > 1 && (r = r.replaceChild(0, G1n(r.firstChild, t - 1, r.childCount == 1 ? n - 1 : 0))), t > 0 && (r = e.type.contentMatch.fillBefore(r).append(r), n <= 0 && (r = r.append(e.type.contentMatch.matchFragment(r).fillBefore(cR.empty, true)))), e.copy(r);
}

function K1n(e, t, n, r, i) {
  let a = e.node(t),
    o = i ? e.indexAfter(t) : e.index(t);
  if (o == a.childCount && !n.compatibleContent(a.type)) return null;
  let s = r.fillBefore(a.content, true, o);
  return s && !q1n(n, a.content, o) ? s : null;
}

function q1n(e, t, n) {
  for (let r = n; r < t.childCount; r++) if (!e.allowsMarks(t.child(r).marks)) return true;
  return false;
}

function J1n(e) {
  return e.spec.defining || e.spec.definingForContent;
}

function Y1n(e, t, n, r) {
  if (!r.size) return e.deleteRange(t, n);
  let i = e.doc.resolve(t),
    a = e.doc.resolve(n);
  if (H1n(i, a, r)) return e.step(new NR(t, n, r));
  let o = $1n(i, a);
  o[o.length - 1] == 0 && o.pop();
  let s = -(i.depth + 1);
  o.unshift(s);
  for (let e = i.depth, t = i.pos - 1; e > 0; e--, t--) {
    let n = i.node(e).type.spec;
    if (n.defining || n.definingAsContext || n.isolating) break;
    o.indexOf(e) > -1 ? s = e : i.before(e) == t && o.splice(1, 0, -e);
  }
  let c = o.indexOf(s),
    l = [],
    u = r.openStart;
  for (let e = r.content, t = 0;; t++) {
    let n = e.firstChild;
    if (l.push(n), t == r.openStart) break;
    e = n.content;
  }
  for (let e = u - 1; e >= 0; e--) {
    let t = l[e],
      n = J1n(t.type);
    if (n && !t.sameMarkup(i.node(Math.abs(s) - 1))) u = e;else if (n || !t.type.isTextblock) break;
  }
  for (let t = r.openStart; t >= 0; t--) {
    let s = (t + u + 1) % (r.openStart + 1),
      d = l[s];
    if (d) for (let t = 0; t < o.length; t++) {
      let l = o[(t + c) % o.length],
        u = true;
      l < 0 && (u = false, l = -l);
      let f = i.node(l - 1),
        p = i.index(l - 1);
      if (f.canReplaceWith(p, p, d.type, d.marks)) return e.replace(i.before(l), u ? a.after(l) : n, new pR(X1n(r.content, 0, r.openStart, s), s, r.openEnd));
    }
  }
  let d = e.steps.length;
  for (let s = o.length - 1; s >= 0 && (e.replace(t, n, r), !(e.steps.length > d)); s--) {
    let e = o[s];
    e < 0 || (t = i.before(e), n = a.after(e));
  }
}

function X1n(e, t, n, r, i) {
  if (t < n) {
    let i = e.firstChild;
    e = e.replaceChild(0, i.copy(X1n(i.content, t + 1, n, r, i)));
  }
  if (t > r) {
    let t = i.contentMatchAt(0),
      n = t.fillBefore(e).append(e);
    e = n.append(t.matchFragment(n).fillBefore(cR.empty, true));
  }
  return e;
}

function Z1n(e, t, n, r) {
  if (!r.isInline && t == n && e.doc.resolve(t).parent.content.size) {
    let i = B1n(e.doc, t, r.type);
    i != null && (t = n = i);
  }
  e.replaceRange(t, n, new pR(cR.from(r), 0, 0));
}

function Q1n(e, t, n) {
  let r = e.doc.resolve(t),
    i = e.doc.resolve(n);
  if (r.parent.isTextblock && i.parent.isTextblock && r.start() != i.start() && r.parentOffset == 0 && i.parentOffset == 0) {
    let a = r.sharedDepth(n),
      o = false;
    for (let e = r.depth; e > a; e--) r.node(e).type.spec.isolating && (o = true);
    for (let e = i.depth; e > a; e--) i.node(e).type.spec.isolating && (o = true);
    if (!o) {
      for (let e = r.depth; e > 0 && t == r.start(e); e--) t = r.before(e);
      for (let e = i.depth; e > 0 && n == i.start(e); e--) n = i.before(e);
      r = e.doc.resolve(t), i = e.doc.resolve(n);
    }
  }
  let a = $1n(r, i);
  for (let t = 0; t < a.length; t++) {
    let n = a[t],
      o = t == a.length - 1;
    if (o && n == 0 || r.node(n).type.contentMatch.validEnd) return e.delete(r.start(n), i.end(n));
    if (n > 0 && (o || r.node(n - 1).canReplace(r.index(n - 1), i.indexAfter(n - 1)))) return e.delete(r.before(n), i.after(n));
  }
  for (let a = 1; a <= r.depth && a <= i.depth; a++) if (t - r.start(a) == r.depth - a && n > r.end(a) && i.end(a) - n != i.depth - a && r.start(a - 1) == i.start(a - 1) && r.node(a - 1).canReplace(r.index(a - 1), i.index(a - 1))) return e.delete(r.before(a), n);
  e.delete(t, n);
}

function $1n(e, t) {
  let n = [],
    r = Math.min(e.depth, t.depth);
  for (let i = r; i >= 0; i--) {
    let r = e.start(i);
    if (r < e.pos - (e.depth - i) || t.end(i) > t.pos + (t.depth - i) || e.node(i).type.spec.isolating || t.node(i).type.spec.isolating) break;
    (r == t.start(i) || i == e.depth && i == t.depth && e.parent.inlineContent && t.parent.inlineContent && i && t.start(i - 1) == r - 1) && n.push(i);
  }
  return n;
}

var e0n = class e extends kR {
  constructor(e, t, n) {
    super(), this.pos = e, this.attr = t, this.value = n;
  }
  apply(e) {
    let t = e.nodeAt(this.pos);
    if (!t) return AR.fail(`No node at attribute step's position`);
    let n = Object.create(null);
    for (let e in t.attrs) n[e] = t.attrs[e];
    n[this.attr] = this.value;
    let r = t.type.create(n, null, t.marks);
    return AR.fromReplace(e, this.pos, this.pos + 1, new pR(cR.from(r), 0, +!t.isLeaf));
  }
  getMap() {
    return OR.empty;
  }
  invert(t) {
    return new e(this.pos, this.attr, t.nodeAt(this.pos).attrs[this.attr]);
  }
  map(t) {
    let n = t.mapResult(this.pos, 1);
    return n.deletedAfter ? null : new e(n.pos, this.attr, this.value);
  }
  toJSON() {
    return {
      stepType: `attr`,
      pos: this.pos,
      attr: this.attr,
      value: this.value
    };
  }
  static fromJSON(t, n) {
    if (typeof n.pos != `number` || typeof n.attr != `string`) throw RangeError(`Invalid input for AttrStep.fromJSON`);
    return new e(n.pos, n.attr, n.value);
  }
};
kR.jsonID(`attr`, e0n);
var t0n = class e extends kR {
  constructor(e, t) {
    super(), this.attr = e, this.value = t;
  }
  apply(e) {
    let t = Object.create(null);
    for (let n in e.attrs) t[n] = e.attrs[n];
    t[this.attr] = this.value;
    let n = e.type.create(t, e.content, e.marks);
    return AR.ok(n);
  }
  getMap() {
    return OR.empty;
  }
  invert(t) {
    return new e(this.attr, t.attrs[this.attr]);
  }
  map(e) {
    return this;
  }
  toJSON() {
    return {
      stepType: `docAttr`,
      attr: this.attr,
      value: this.value
    };
  }
  static fromJSON(t, n) {
    if (typeof n.attr != `string`) throw RangeError(`Invalid input for DocAttrStep.fromJSON`);
    return new e(n.attr, n.value);
  }
};
kR.jsonID(`docAttr`, t0n);
var HR = class extends Error {};
HR = function e(t) {
  let n = Error.call(this, t);
  return n.__proto__ = e.prototype, n;
}, HR.prototype = Object.create(Error.prototype), HR.prototype.constructor = HR, HR.prototype.name = `TransformError`;
var n0n = class {
  constructor(e) {
    this.doc = e, this.steps = [], this.docs = [], this.mapping = new h1n();
  }
  get before() {
    return this.docs.length ? this.docs[0] : this.doc;
  }
  step(e) {
    let t = this.maybeStep(e);
    if (t.failed) throw new HR(t.failed);
    return this;
  }
  maybeStep(e) {
    let t = e.apply(this.doc);
    return t.failed || this.addStep(e, t.doc), t;
  }
  get docChanged() {
    return this.steps.length > 0;
  }
  changedRange() {
    let e = 1e9,
      t = -1e9;
    for (let n = 0; n < this.mapping.maps.length; n++) {
      let r = this.mapping.maps[n];
      n && (e = r.map(e, 1), t = r.map(t, -1)), r.forEach((n, r, i, a) => {
        e = Math.min(e, i), t = Math.max(t, a);
      });
    }
    return e == 1e9 ? null : {
      from: e,
      to: t
    };
  }
  addStep(e, t) {
    this.docs.push(this.doc), this.steps.push(e), this.mapping.appendMap(e.getMap()), this.doc = t;
  }
  replace(e, t = e, n = pR.empty) {
    let r = zR(this.doc, e, t, n);
    return r && this.step(r), this;
  }
  replaceWith(e, t, n) {
    return this.replace(e, t, new pR(cR.from(n), 0, 0));
  }
  delete(e, t) {
    return this.replace(e, t, pR.empty);
  }
  insert(e, t) {
    return this.replaceWith(e, e, t);
  }
  replaceRange(e, t, n) {
    return Y1n(this, e, t, n), this;
  }
  replaceRangeWith(e, t, n) {
    return Z1n(this, e, t, n), this;
  }
  deleteRange(e, t) {
    return Q1n(this, e, t), this;
  }
  lift(e, t) {
    return T1n(this, e, t), this;
  }
  join(e, t = 1) {
    return z1n(this, e, t), this;
  }
  wrap(e, t) {
    return A1n(this, e, t), this;
  }
  setBlockType(e, t = e, n, r = null) {
    return j1n(this, e, t, n, r), this;
  }
  setNodeMarkup(e, t, n = null, r) {
    return F1n(this, e, t, n, r), this;
  }
  setNodeAttribute(e, t, n) {
    return this.step(new e0n(e, t, n)), this;
  }
  setDocAttribute(e, t) {
    return this.step(new t0n(e, t)), this;
  }
  addNodeMark(e, t) {
    return this.step(new y1n(e, t)), this;
  }
  removeNodeMark(e, t) {
    let n = this.doc.nodeAt(e);
    if (!n) throw RangeError(`No node at position ` + e);
    if (t instanceof dR) t.isInSet(n.marks) && this.step(new MR(e, t));else {
      let r = n.marks,
        i,
        a = [];
      for (; i = t.isInSet(r);) a.push(new MR(e, i)), r = i.removeFromSet(r);
      for (let e = a.length - 1; e >= 0; e--) this.step(a[e]);
    }
    return this;
  }
  split(e, t = 1, n) {
    return I1n(this, e, t, n), this;
  }
  addMark(e, t, n) {
    return x1n(this, e, t, n), this;
  }
  removeMark(e, t, n) {
    return S1n(this, e, t, n), this;
  }
  clearIncompatible(e, t, n) {
    return C1n(this, e, t, n), this;
  }
};
var r0n = Object.create(null);
var UR = class {
  constructor(e, t, n) {
    this.$anchor = e, this.$head = t, this.ranges = n || [new i0n(e.min(t), e.max(t))];
  }
  get anchor() {
    return this.$anchor.pos;
  }
  get head() {
    return this.$head.pos;
  }
  get from() {
    return this.$from.pos;
  }
  get to() {
    return this.$to.pos;
  }
  get $from() {
    return this.ranges[0].$from;
  }
  get $to() {
    return this.ranges[0].$to;
  }
  get empty() {
    let e = this.ranges;
    for (let t = 0; t < e.length; t++) if (e[t].$from.pos != e[t].$to.pos) return false;
    return true;
  }
  content() {
    return this.$from.doc.slice(this.from, this.to, true);
  }
  replace(e, t = pR.empty) {
    let n = t.content.lastChild,
      r = null;
    for (let e = 0; e < t.openEnd; e++) r = n, n = n.lastChild;
    let i = e.steps.length,
      a = this.ranges;
    for (let o = 0; o < a.length; o++) {
      let {
          $from: s,
          $to: c
        } = a[o],
        l = e.mapping.slice(i);
      e.replaceRange(l.map(s.pos), l.map(c.pos), o ? pR.empty : t), o == 0 && u0n(e, i, (n ? n.isInline : r && r.isTextblock) ? -1 : 1);
    }
  }
  replaceWith(e, t) {
    let n = e.steps.length,
      r = this.ranges;
    for (let i = 0; i < r.length; i++) {
      let {
          $from: a,
          $to: o
        } = r[i],
        s = e.mapping.slice(n),
        c = s.map(a.pos),
        l = s.map(o.pos);
      i ? e.deleteRange(c, l) : (e.replaceRangeWith(c, l, t), u0n(e, n, t.isInline ? -1 : 1));
    }
  }
  static findFrom(e, t, n = false) {
    let r = e.parent.inlineContent ? new WR(e) : qR(e.node(0), e.parent, e.pos, e.index(), t, n);
    if (r) return r;
    for (let r = e.depth - 1; r >= 0; r--) {
      let i = t < 0 ? qR(e.node(0), e.node(r), e.before(r + 1), e.index(r), t, n) : qR(e.node(0), e.node(r), e.after(r + 1), e.index(r) + 1, t, n);
      if (i) return i;
    }
    return null;
  }
  static near(e, t = 1) {
    return this.findFrom(e, t) || this.findFrom(e, -t) || new KR(e.node(0));
  }
  static atStart(e) {
    return qR(e, e, 0, 0, 1) || new KR(e);
  }
  static atEnd(e) {
    return qR(e, e, e.content.size, e.childCount, -1) || new KR(e);
  }
  static fromJSON(e, t) {
    if (!t || !t.type) throw RangeError(`Invalid input for Selection.fromJSON`);
    let n = r0n[t.type];
    if (!n) throw RangeError(`No selection type ${t.type} defined`);
    return n.fromJSON(e, t);
  }
  static jsonID(e, t) {
    if (e in r0n) throw RangeError(`Duplicate use of selection JSON ID ` + e);
    return r0n[e] = t, t.prototype.jsonID = e, t;
  }
  getBookmark() {
    return WR.between(this.$anchor, this.$head).getBookmark();
  }
};
UR.prototype.visible = true;
var i0n = class {
  constructor(e, t) {
    this.$from = e, this.$to = t;
  }
};
var a0n = false;
function o0n(e) {
  !a0n && !e.parent.inlineContent && (a0n = true, console.warn(`TextSelection endpoint not pointing into a node with inline content (` + e.parent.type.name + `)`));
}

var WR = class e extends UR {
  constructor(e, t = e) {
    o0n(e), o0n(t), super(e, t);
  }
  get $cursor() {
    return this.$anchor.pos == this.$head.pos ? this.$head : null;
  }
  map(t, n) {
    let r = t.resolve(n.map(this.head));
    if (!r.parent.inlineContent) return UR.near(r);
    let i = t.resolve(n.map(this.anchor));
    return new e(i.parent.inlineContent ? i : r, r);
  }
  replace(e, t = pR.empty) {
    if (super.replace(e, t), t == pR.empty) {
      let t = this.$from.marksAcross(this.$to);
      t && e.ensureMarks(t);
    }
  }
  eq(t) {
    return t instanceof e && t.anchor == this.anchor && t.head == this.head;
  }
  getBookmark() {
    return new s0n(this.anchor, this.head);
  }
  toJSON() {
    return {
      type: `text`,
      anchor: this.anchor,
      head: this.head
    };
  }
  static fromJSON(t, n) {
    if (typeof n.anchor != `number` || typeof n.head != `number`) throw RangeError(`Invalid input for TextSelection.fromJSON`);
    return new e(t.resolve(n.anchor), t.resolve(n.head));
  }
  static create(e, t, n = t) {
    let r = e.resolve(t);
    return new this(r, n == t ? r : e.resolve(n));
  }
  static between(t, n, r) {
    let i = t.pos - n.pos;
    if ((!r || i) && (r = i >= 0 ? 1 : -1), !n.parent.inlineContent) {
      let e = UR.findFrom(n, r, true) || UR.findFrom(n, -r, true);
      if (e) n = e.$head;else return UR.near(n, r);
    }
    return t.parent.inlineContent || (i == 0 ? t = n : (t = (UR.findFrom(t, -r, true) || UR.findFrom(t, r, true)).$anchor, t.pos < n.pos != i < 0 && (t = n))), new e(t, n);
  }
};
UR.jsonID(`text`, WR);
var s0n = class e {
  constructor(e, t) {
    this.anchor = e, this.head = t;
  }
  map(t) {
    return new e(t.map(this.anchor), t.map(this.head));
  }
  resolve(e) {
    return WR.between(e.resolve(this.anchor), e.resolve(this.head));
  }
};
var GR = class e extends UR {
  constructor(e) {
    let t = e.nodeAfter,
      n = e.node(0).resolve(e.pos + t.nodeSize);
    super(e, n), this.node = t;
  }
  map(t, n) {
    let {
        deleted: r,
        pos: i
      } = n.mapResult(this.anchor),
      a = t.resolve(i);
    return r ? UR.near(a) : new e(a);
  }
  content() {
    return new pR(cR.from(this.node), 0, 0);
  }
  eq(t) {
    return t instanceof e && t.anchor == this.anchor;
  }
  toJSON() {
    return {
      type: `node`,
      anchor: this.anchor
    };
  }
  getBookmark() {
    return new c0n(this.anchor);
  }
  static fromJSON(t, n) {
    if (typeof n.anchor != `number`) throw RangeError(`Invalid input for NodeSelection.fromJSON`);
    return new e(t.resolve(n.anchor));
  }
  static create(t, n) {
    return new e(t.resolve(n));
  }
  static isSelectable(e) {
    return !e.isText && e.type.spec.selectable !== false;
  }
};
GR.prototype.visible = false, UR.jsonID(`node`, GR);
var c0n = class e {
  constructor(e) {
    this.anchor = e;
  }
  map(t) {
    let {
      deleted: n,
      pos: r
    } = t.mapResult(this.anchor);
    return n ? new s0n(r, r) : new e(r);
  }
  resolve(e) {
    let t = e.resolve(this.anchor),
      n = t.nodeAfter;
    return n && GR.isSelectable(n) ? new GR(t) : UR.near(t);
  }
};
var KR = class e extends UR {
  constructor(e) {
    super(e.resolve(0), e.resolve(e.content.size));
  }
  replace(e, t = pR.empty) {
    if (t == pR.empty) {
      e.delete(0, e.doc.content.size);
      let t = UR.atStart(e.doc);
      t.eq(e.selection) || e.setSelection(t);
    } else super.replace(e, t);
  }
  toJSON() {
    return {
      type: `all`
    };
  }
  static fromJSON(t) {
    return new e(t);
  }
  map(t) {
    return new e(t);
  }
  eq(t) {
    return t instanceof e;
  }
  getBookmark() {
    return l0n;
  }
};
UR.jsonID(`all`, KR);
var l0n = {
  map() {
    return this;
  },
  resolve(e) {
    return new KR(e);
  }
};
function qR(e, t, n, r, i, a = false) {
  if (t.inlineContent) return WR.create(e, n);
  for (let o = r - (i > 0 ? 0 : 1); i > 0 ? o < t.childCount : o >= 0; o += i) {
    let r = t.child(o);
    if (!r.isAtom) {
      let t = qR(e, r, n + i, i < 0 ? r.childCount : 0, i, a);
      if (t) return t;
    } else if (!a && GR.isSelectable(r)) return GR.create(e, n - (i < 0 ? r.nodeSize : 0));
    n += r.nodeSize * i;
  }
  return null;
}

function u0n(e, t, n) {
  let r = e.steps.length - 1;
  if (r < t) return;
  let i = e.steps[r];
  if (!(i instanceof NR || i instanceof PR)) return;
  let a = e.mapping.maps[r],
    o;
  a.forEach((e, t, n, r) => {
    o ??= r;
  }), e.setSelection(UR.near(e.doc.resolve(o), n));
}

var d0n = 1;
var f0n = 2;
var p0n = 4;
var m0n = class extends n0n {
  constructor(e) {
    super(e.doc), this.curSelectionFor = 0, this.updated = 0, this.meta = Object.create(null), this.time = Date.now(), this.curSelection = e.selection, this.storedMarks = e.storedMarks;
  }
  get selection() {
    return this.curSelectionFor < this.steps.length && (this.curSelection = this.curSelection.map(this.doc, this.mapping.slice(this.curSelectionFor)), this.curSelectionFor = this.steps.length), this.curSelection;
  }
  setSelection(e) {
    if (e.$from.doc != this.doc) throw RangeError(`Selection passed to setSelection must point at the current document`);
    return this.curSelection = e, this.curSelectionFor = this.steps.length, this.updated = (this.updated | d0n) & -3, this.storedMarks = null, this;
  }
  get selectionSet() {
    return (this.updated & d0n) > 0;
  }
  setStoredMarks(e) {
    return this.storedMarks = e, this.updated |= f0n, this;
  }
  ensureMarks(e) {
    return dR.sameSet(this.storedMarks || this.selection.$from.marks(), e) || this.setStoredMarks(e), this;
  }
  addStoredMark(e) {
    return this.ensureMarks(e.addToSet(this.storedMarks || this.selection.$head.marks()));
  }
  removeStoredMark(e) {
    return this.ensureMarks(e.removeFromSet(this.storedMarks || this.selection.$head.marks()));
  }
  get storedMarksSet() {
    return (this.updated & f0n) > 0;
  }
  addStep(e, t) {
    super.addStep(e, t), this.updated &= -3, this.storedMarks = null;
  }
  setTime(e) {
    return this.time = e, this;
  }
  replaceSelection(e) {
    return this.selection.replace(this, e), this;
  }
  replaceSelectionWith(e, t = true) {
    let n = this.selection;
    return t && (e = e.mark(this.storedMarks || (n.empty ? n.$from.marks() : n.$from.marksAcross(n.$to) || dR.none))), n.replaceWith(this, e), this;
  }
  deleteSelection() {
    return this.selection.replace(this), this;
  }
  insertText(e, t, n) {
    let r = this.doc.type.schema;
    if (t == null) return e ? this.replaceSelectionWith(r.text(e), true) : this.deleteSelection();
    {
      if (n ??= t, !e) return this.deleteRange(t, n);
      let i = this.storedMarks;
      if (!i) {
        let e = this.doc.resolve(t);
        i = n == t ? e.marks() : e.marksAcross(this.doc.resolve(n));
      }
      return this.replaceRangeWith(t, n, r.text(e, i)), !this.selection.empty && this.selection.to == t + e.length && this.setSelection(UR.near(this.selection.$to)), this;
    }
  }
  setMeta(e, t) {
    return this.meta[typeof e == `string` ? e : e.key] = t, this;
  }
  getMeta(e) {
    return this.meta[typeof e == `string` ? e : e.key];
  }
  get isGeneric() {
    for (let e in this.meta) return false;
    return true;
  }
  scrollIntoView() {
    return this.updated |= p0n, this;
  }
  get scrolledIntoView() {
    return (this.updated & p0n) > 0;
  }
};
function h0n(e, t) {
  return !t || !e ? e : e.bind(t);
}

var JR = class {
  constructor(e, t, n) {
    this.name = e, this.init = h0n(t.init, n), this.apply = h0n(t.apply, n);
  }
};
var g0n = [new JR(`doc`, {
  init(e) {
    return e.doc || e.schema.topNodeType.createAndFill();
  },
  apply(e) {
    return e.doc;
  }
}), new JR(`selection`, {
  init(e, t) {
    return e.selection || UR.atStart(t.doc);
  },
  apply(e) {
    return e.selection;
  }
}), new JR(`storedMarks`, {
  init(e) {
    return e.storedMarks || null;
  },
  apply(e, t, n, r) {
    return r.selection.$cursor ? e.storedMarks : null;
  }
}), new JR(`scrollToSelection`, {
  init() {
    return 0;
  },
  apply(e, t) {
    return e.scrolledIntoView ? t + 1 : t;
  }
})];
var _0n = class {
  constructor(e, t) {
    this.schema = e, this.plugins = [], this.pluginsByKey = Object.create(null), this.fields = g0n.slice(), t && t.forEach(e => {
      if (this.pluginsByKey[e.key]) throw RangeError(`Adding different instances of a keyed plugin (` + e.key + `)`);
      this.plugins.push(e), this.pluginsByKey[e.key] = e, e.spec.state && this.fields.push(new JR(e.key, e.spec.state, e));
    });
  }
};
var v0n = class e {
  constructor(e) {
    this.config = e;
  }
  get schema() {
    return this.config.schema;
  }
  get plugins() {
    return this.config.plugins;
  }
  apply(e) {
    return this.applyTransaction(e).state;
  }
  filterTransaction(e, t = -1) {
    for (let n = 0; n < this.config.plugins.length; n++) if (n != t) {
      let t = this.config.plugins[n];
      if (t.spec.filterTransaction && !t.spec.filterTransaction.call(t, e, this)) return false;
    }
    return true;
  }
  applyTransaction(e) {
    if (!this.filterTransaction(e)) return {
      state: this,
      transactions: []
    };
    let t = [e],
      n = this.applyInner(e),
      r = null;
    for (;;) {
      let i = false;
      for (let a = 0; a < this.config.plugins.length; a++) {
        let o = this.config.plugins[a];
        if (o.spec.appendTransaction) {
          let s = r ? r[a].n : 0,
            c = r ? r[a].state : this,
            l = s < t.length && o.spec.appendTransaction.call(o, s ? t.slice(s) : t, c, n);
          if (l && n.filterTransaction(l, a)) {
            if (l.setMeta(`appendedTransaction`, e), !r) {
              r = [];
              for (let e = 0; e < this.config.plugins.length; e++) r.push(e < a ? {
                state: n,
                n: t.length
              } : {
                state: this,
                n: 0
              });
            }
            t.push(l), n = n.applyInner(l), i = true;
          }
          r && (r[a] = {
            state: n,
            n: t.length
          });
        }
      }
      if (!i) return {
        state: n,
        transactions: t
      };
    }
  }
  applyInner(t) {
    if (!t.before.eq(this.doc)) throw RangeError(`Applying a mismatched transaction`);
    let n = new e(this.config),
      r = this.config.fields;
    for (let e = 0; e < r.length; e++) {
      let i = r[e];
      n[i.name] = i.apply(t, this[i.name], this, n);
    }
    return n;
  }
  get tr() {
    return new m0n(this);
  }
  static create(t) {
    let n = new _0n(t.doc ? t.doc.type.schema : t.schema, t.plugins),
      r = new e(n);
    for (let e = 0; e < n.fields.length; e++) r[n.fields[e].name] = n.fields[e].init(t, r);
    return r;
  }
  reconfigure(t) {
    let n = new _0n(this.schema, t.plugins),
      r = n.fields,
      i = new e(n);
    for (let e = 0; e < r.length; e++) {
      let n = r[e].name;
      i[n] = this.hasOwnProperty(n) ? this[n] : r[e].init(t, i);
    }
    return i;
  }
  toJSON(e) {
    let t = {
      doc: this.doc.toJSON(),
      selection: this.selection.toJSON()
    };
    if (this.storedMarks && (t.storedMarks = this.storedMarks.map(e => e.toJSON())), e && typeof e == `object`) for (let n in e) {
      if (n == `doc` || n == `selection`) throw RangeError("The JSON fields `doc` and `selection` are reserved");
      let r = e[n],
        i = r.spec.state;
      i && i.toJSON && (t[n] = i.toJSON.call(r, this[r.key]));
    }
    return t;
  }
  static fromJSON(t, n, r) {
    if (!n) throw RangeError(`Invalid input for EditorState.fromJSON`);
    if (!t.schema) throw RangeError(`Required config field 'schema' missing`);
    let i = new _0n(t.schema, t.plugins),
      a = new e(i);
    return i.fields.forEach(e => {
      if (e.name == `doc`) a.doc = yR.fromJSON(t.schema, n.doc);else if (e.name == `selection`) a.selection = UR.fromJSON(a.doc, n.selection);else if (e.name == `storedMarks`) n.storedMarks && (a.storedMarks = n.storedMarks.map(t.schema.markFromJSON));else {
        if (r) for (let i in r) {
          let o = r[i],
            s = o.spec.state;
          if (o.key == e.name && s && s.fromJSON && Object.prototype.hasOwnProperty.call(n, i)) {
            a[e.name] = s.fromJSON.call(o, t, n[i], a);
            return;
          }
        }
        a[e.name] = e.init(t, a);
      }
    }), a;
  }
};
function y0n(e, t, n) {
  for (let r in e) {
    let i = e[r];
    i instanceof Function ? i = i.bind(t) : r == `handleDOMEvents` && (i = y0n(i, t, {})), n[r] = i;
  }
  return n;
}

var YR = class {
  constructor(e) {
    this.spec = e, this.props = {}, e.props && y0n(e.props, this, this.props), this.key = e.key ? e.key.key : x0n(`plugin`);
  }
  getState(e) {
    return e[this.key];
  }
};
var b0n = Object.create(null);
function x0n(e) {
  return e in b0n ? e + `$` + ++b0n[e] : (b0n[e] = 0, e + `$`);
}

var XR = class {
  constructor(e = `key`) {
    this.key = x0n(e);
  }
  get(e) {
    return e.config.pluginsByKey[this.key];
  }
  getState(e) {
    return e[this.key];
  }
};
var S0n = (e, t) => !e.selection.empty && (t && t(e.tr.deleteSelection().scrollIntoView()), true);
function C0n(e, t) {
  let {
    $cursor: n
  } = e.selection;
  return !n || (t ? !t.endOfTextblock(`backward`, e) : n.parentOffset > 0) ? null : n;
}

var w0n = (e, t, n) => {
  let r = C0n(e, n);
  if (!r) return false;
  let i = k0n(r);
  if (!i) {
    let n = r.blockRange(),
      i = n && FR(n);
    return i != null && (t && t(e.tr.lift(n, i).scrollIntoView()), true);
  }
  let a = i.nodeBefore;
  if (q0n(e, i, t, -1)) return true;
  if (r.parent.content.size == 0 && (ZR(a, `end`) || GR.isSelectable(a))) for (let n = r.depth;; n--) {
    let o = zR(e.doc, r.before(n), r.after(n), pR.empty);
    if (o && o.slice.size < o.to - o.from) {
      if (t) {
        let n = e.tr.step(o);
        n.setSelection(ZR(a, `end`) ? UR.findFrom(n.doc.resolve(n.mapping.map(i.pos, -1)), -1) : GR.create(n.doc, i.pos - a.nodeSize)), t(n.scrollIntoView());
      }
      return true;
    }
    if (n == 1 || r.node(n - 1).childCount > 1) break;
  }
  return a.isAtom && i.depth == r.depth - 1 ? (t && t(e.tr.delete(i.pos - a.nodeSize, i.pos).scrollIntoView()), true) : false;
};
var T0n = (e, t, n) => {
  let r = C0n(e, n);
  if (!r) return false;
  let i = k0n(r);
  return i ? D0n(e, i, t) : false;
};
var E0n = (e, t, n) => {
  let r = A0n(e, n);
  if (!r) return false;
  let i = N0n(r);
  return i ? D0n(e, i, t) : false;
};
function D0n(e, t, n) {
  let r = t.nodeBefore,
    i = t.pos - 1;
  for (; !r.isTextblock; i--) {
    if (r.type.spec.isolating) return false;
    let e = r.lastChild;
    if (!e) return false;
    r = e;
  }
  let a = t.nodeAfter,
    o = t.pos + 1;
  for (; !a.isTextblock; o++) {
    if (a.type.spec.isolating) return false;
    let e = a.firstChild;
    if (!e) return false;
    a = e;
  }
  let s = zR(e.doc, i, o, pR.empty);
  if (!s || s.from != i || s instanceof NR && s.slice.size >= o - i) return false;
  if (n) {
    let t = e.tr.step(s);
    t.setSelection(WR.create(t.doc, i)), n(t.scrollIntoView());
  }
  return true;
}

function ZR(e, t, n = false) {
  for (let r = e; r; r = t == `start` ? r.firstChild : r.lastChild) {
    if (r.isTextblock) return true;
    if (n && r.childCount != 1) return false;
  }
  return false;
}

var O0n = (e, t, n) => {
  let {
      $head: r,
      empty: i
    } = e.selection,
    a = r;
  if (!i) return false;
  if (r.parent.isTextblock) {
    if (n ? !n.endOfTextblock(`backward`, e) : r.parentOffset > 0) return false;
    a = k0n(r);
  }
  let o = a && a.nodeBefore;
  return !o || !GR.isSelectable(o) ? false : (t && t(e.tr.setSelection(GR.create(e.doc, a.pos - o.nodeSize)).scrollIntoView()), true);
};
function k0n(e) {
  if (!e.parent.type.spec.isolating) for (let t = e.depth - 1; t >= 0; t--) {
    if (e.index(t) > 0) return e.doc.resolve(e.before(t + 1));
    if (e.node(t).type.spec.isolating) break;
  }
  return null;
}

function A0n(e, t) {
  let {
    $cursor: n
  } = e.selection;
  return !n || (t ? !t.endOfTextblock(`forward`, e) : n.parentOffset < n.parent.content.size) ? null : n;
}

var j0n = (e, t, n) => {
  let r = A0n(e, n);
  if (!r) return false;
  let i = N0n(r);
  if (!i) return false;
  let a = i.nodeAfter;
  if (q0n(e, i, t, 1)) return true;
  if (r.parent.content.size == 0 && (ZR(a, `start`) || GR.isSelectable(a))) {
    let n = zR(e.doc, r.before(), r.after(), pR.empty);
    if (n && n.slice.size < n.to - n.from) {
      if (t) {
        let r = e.tr.step(n);
        r.setSelection(ZR(a, `start`) ? UR.findFrom(r.doc.resolve(r.mapping.map(i.pos)), 1) : GR.create(r.doc, r.mapping.map(i.pos))), t(r.scrollIntoView());
      }
      return true;
    }
  }
  return a.isAtom && i.depth == r.depth - 1 ? (t && t(e.tr.delete(i.pos, i.pos + a.nodeSize).scrollIntoView()), true) : false;
};
var M0n = (e, t, n) => {
  let {
      $head: r,
      empty: i
    } = e.selection,
    a = r;
  if (!i) return false;
  if (r.parent.isTextblock) {
    if (n ? !n.endOfTextblock(`forward`, e) : r.parentOffset < r.parent.content.size) return false;
    a = N0n(r);
  }
  let o = a && a.nodeAfter;
  return !o || !GR.isSelectable(o) ? false : (t && t(e.tr.setSelection(GR.create(e.doc, a.pos)).scrollIntoView()), true);
};
function N0n(e) {
  if (!e.parent.type.spec.isolating) for (let t = e.depth - 1; t >= 0; t--) {
    let n = e.node(t);
    if (e.index(t) + 1 < n.childCount) return e.doc.resolve(e.after(t + 1));
    if (n.type.spec.isolating) break;
  }
  return null;
}

var P0n = (e, t) => {
  let n = e.selection,
    r = n instanceof GR,
    i;
  if (r) {
    if (n.node.isTextblock || !LR(e.doc, n.from)) return false;
    i = n.from;
  } else if (i = RR(e.doc, n.from, -1), i == null) return false;
  if (t) {
    let n = e.tr.join(i);
    r && n.setSelection(GR.create(n.doc, i - e.doc.resolve(i).nodeBefore.nodeSize)), t(n.scrollIntoView());
  }
  return true;
};
var F0n = (e, t) => {
  let n = e.selection,
    r;
  if (n instanceof GR) {
    if (n.node.isTextblock || !LR(e.doc, n.to)) return false;
    r = n.to;
  } else if (r = RR(e.doc, n.to, 1), r == null) return false;
  return t && t(e.tr.join(r).scrollIntoView()), true;
};
var I0n = (e, t) => {
  let {
      $from: n,
      $to: r
    } = e.selection,
    i = n.blockRange(r),
    a = i && FR(i);
  return a != null && (t && t(e.tr.lift(i, a).scrollIntoView()), true);
};
var L0n = (e, t) => {
  let {
    $head: n,
    $anchor: r
  } = e.selection;
  return !n.parent.type.spec.code || !n.sameParent(r) ? false : (t && t(e.tr.insertText(`
`).scrollIntoView()), true);
};
function R0n(e) {
  for (let t = 0; t < e.edgeCount; t++) {
    let {
      type: n
    } = e.edge(t);
    if (n.isTextblock && !n.hasRequiredAttrs()) return n;
  }
  return null;
}

var z0n = (e, t) => {
  let {
    $head: n,
    $anchor: r
  } = e.selection;
  if (!n.parent.type.spec.code || !n.sameParent(r)) return false;
  let i = n.node(-1),
    a = n.indexAfter(-1),
    o = R0n(i.contentMatchAt(a));
  if (!o || !i.canReplaceWith(a, a, o)) return false;
  if (t) {
    let r = n.after(),
      i = e.tr.replaceWith(r, r, o.createAndFill());
    i.setSelection(UR.near(i.doc.resolve(r), 1)), t(i.scrollIntoView());
  }
  return true;
};
var B0n = (e, t) => {
  let n = e.selection,
    {
      $from: r,
      $to: i
    } = n;
  if (n instanceof KR || r.parent.inlineContent || i.parent.inlineContent) return false;
  let a = R0n(i.parent.contentMatchAt(i.indexAfter()));
  if (!a || !a.isTextblock) return false;
  if (t) {
    let n = (!r.parentOffset && i.index() < i.parent.childCount ? r : i).pos,
      o = e.tr.insert(n, a.createAndFill());
    o.setSelection(WR.create(o.doc, n + 1)), t(o.scrollIntoView());
  }
  return true;
};
var V0n = (e, t) => {
  let {
    $cursor: n
  } = e.selection;
  if (!n || n.parent.content.size) return false;
  if (n.depth > 1 && n.after() != n.end(-1)) {
    let r = n.before();
    if (IR(e.doc, r)) return t && t(e.tr.split(r).scrollIntoView()), true;
  }
  let r = n.blockRange(),
    i = r && FR(r);
  return i != null && (t && t(e.tr.lift(r, i).scrollIntoView()), true);
};
function H0n(e) {
  return (t, n) => {
    let {
      $from: r,
      $to: i
    } = t.selection;
    if (t.selection instanceof GR && t.selection.node.isBlock) return !r.parentOffset || !IR(t.doc, r.pos) ? false : (n && n(t.tr.split(r.pos).scrollIntoView()), true);
    if (!r.depth) return false;
    let a = [],
      o,
      s,
      c = false,
      l = false;
    for (let t = r.depth;; t--) if (r.node(t).isBlock) {
      c = r.end(t) == r.pos + (r.depth - t), l = r.start(t) == r.pos - (r.depth - t), s = R0n(r.node(t - 1).contentMatchAt(r.indexAfter(t - 1)));
      let n = e && e(i.parent, c, r);
      a.unshift(n || (c && s ? {
        type: s
      } : null)), o = t;
      break;
    } else {
      if (t == 1) return false;
      a.unshift(null);
    }
    let u = t.tr;
    (t.selection instanceof WR || t.selection instanceof KR) && u.deleteSelection();
    let d = u.mapping.map(r.pos),
      f = IR(u.doc, d, a.length, a);
    if (f ||= (a[0] = s ? {
      type: s
    } : null, IR(u.doc, d, a.length, a)), !f) return false;
    if (u.split(d, a.length, a), !c && l && r.node(o).type != s) {
      let e = u.mapping.map(r.before(o)),
        t = u.doc.resolve(e);
      s && r.node(o - 1).canReplaceWith(t.index(), t.index() + 1, s) && u.setNodeMarkup(u.mapping.map(r.before(o)), s);
    }
    return n && n(u.scrollIntoView()), true;
  };
}

var U0n = H0n();
var W0n = (e, t) => {
  let {
      $from: n,
      to: r
    } = e.selection,
    i,
    a = n.sharedDepth(r);
  return a != 0 && (i = n.before(a), t && t(e.tr.setSelection(GR.create(e.doc, i))), true);
};
var G0n = (e, t) => (t && t(e.tr.setSelection(new KR(e.doc))), true);
function K0n(e, t, n) {
  let r = t.nodeBefore,
    i = t.nodeAfter,
    a = t.index();
  return !r || !i || !r.type.compatibleContent(i.type) ? false : !r.content.size && t.parent.canReplace(a - 1, a) ? (n && n(e.tr.delete(t.pos - r.nodeSize, t.pos).scrollIntoView()), true) : !t.parent.canReplace(a, a + 1) || !(i.isTextblock || LR(e.doc, t.pos)) ? false : (n && n(e.tr.join(t.pos).scrollIntoView()), true);
}

function q0n(e, t, n, r) {
  let i = t.nodeBefore,
    a = t.nodeAfter,
    o,
    s,
    c = i.type.spec.isolating || a.type.spec.isolating;
  if (!c && K0n(e, t, n)) return true;
  let l = !c && t.parent.canReplace(t.index(), t.index() + 1);
  if (l && (o = (s = i.contentMatchAt(i.childCount)).findWrapping(a.type)) && s.matchType(o[0] || a.type).validEnd) {
    if (n) {
      let r = t.pos + a.nodeSize,
        s = cR.empty;
      for (let e = o.length - 1; e >= 0; e--) s = cR.from(o[e].create(null, s));
      s = cR.from(i.copy(s));
      let c = e.tr.step(new PR(t.pos - 1, r, t.pos, r, new pR(s, 1, 0), o.length, true)),
        l = c.doc.resolve(r + 2 * o.length);
      l.nodeAfter && l.nodeAfter.type == i.type && LR(c.doc, l.pos) && c.join(l.pos), n(c.scrollIntoView());
    }
    return true;
  }
  let u = a.type.spec.isolating || r > 0 && c ? null : UR.findFrom(t, 1),
    d = u && u.$from.blockRange(u.$to),
    f = d && FR(d);
  if (f != null && f >= t.depth) return n && n(e.tr.lift(d, f).scrollIntoView()), true;
  if (l && ZR(a, `start`, true) && ZR(i, `end`)) {
    let r = i,
      o = [];
    for (; o.push(r), !r.isTextblock;) r = r.lastChild;
    let s = a,
      c = 1;
    for (; !s.isTextblock; s = s.firstChild) c++;
    if (r.canReplace(r.childCount, r.childCount, s.content)) {
      if (n) {
        let r = cR.empty;
        for (let e = o.length - 1; e >= 0; e--) r = cR.from(o[e].copy(r));
        n(e.tr.step(new PR(t.pos - o.length, t.pos + a.nodeSize, t.pos + c, t.pos + a.nodeSize - c, new pR(r, o.length, 0), 0, true)).scrollIntoView());
      }
      return true;
    }
  }
  return false;
}

function J0n(e) {
  return function (t, n) {
    let r = t.selection,
      i = e < 0 ? r.$from : r.$to,
      a = i.depth;
    for (; i.node(a).isInline;) {
      if (!a) return false;
      a--;
    }
    return i.node(a).isTextblock ? (n && n(t.tr.setSelection(WR.create(t.doc, e < 0 ? i.start(a) : i.end(a)))), true) : false;
  };
}

var Y0n = J0n(-1);
var X0n = J0n(1);
function Z0n(e, t = null) {
  return function (n, r) {
    let {
        $from: i,
        $to: a
      } = n.selection,
      o = i.blockRange(a),
      s = o && E1n(o, e, t);
    return s ? (r && r(n.tr.wrap(o, s).scrollIntoView()), true) : false;
  };
}

function Q0n(e, t = null) {
  return function (n, r) {
    let i = false;
    for (let r = 0; r < n.selection.ranges.length && !i; r++) {
      let {
        $from: {
          pos: a
        },
        $to: {
          pos: o
        }
      } = n.selection.ranges[r];
      n.doc.nodesBetween(a, o, (r, a) => {
        if (i) return false;
        if (r.isTextblock && !r.hasMarkup(e, t)) {
          if (r.type == e) i = true;else {
            let t = n.doc.resolve(a),
              r = t.index();
            i = t.parent.canReplaceWith(r, r + 1, e);
          }
        }
      });
    }
    if (!i) return false;
    if (r) {
      let i = n.tr;
      for (let r = 0; r < n.selection.ranges.length; r++) {
        let {
          $from: {
            pos: a
          },
          $to: {
            pos: o
          }
        } = n.selection.ranges[r];
        i.setBlockType(a, o, e, t);
      }
      r(i.scrollIntoView());
    }
    return true;
  };
}

function $0n(...e) {
  return function (t, n, r) {
    for (let i = 0; i < e.length; i++) if (e[i](t, n, r)) return true;
    return false;
  };
}

var evn = $0n(S0n, w0n, O0n);
var tvn = $0n(S0n, j0n, M0n);
var QR = {
  Enter: $0n(L0n, B0n, V0n, U0n),
  "Mod-Enter": z0n,
  Backspace: evn,
  "Mod-Backspace": evn,
  "Shift-Backspace": evn,
  Delete: tvn,
  "Mod-Delete": tvn,
  "Mod-a": G0n
};
var nvn = {
  "Ctrl-h": QR.Backspace,
  "Alt-Backspace": QR[`Mod-Backspace`],
  "Ctrl-d": QR.Delete,
  "Ctrl-Alt-Backspace": QR[`Mod-Delete`],
  "Alt-Delete": QR[`Mod-Delete`],
  "Alt-d": QR[`Mod-Delete`],
  "Ctrl-a": Y0n,
  "Ctrl-e": X0n
};
for (let e in QR) nvn[e] = QR[e];
typeof navigator < `u` ? /Mac|iP(hone|[oa]d)/.test(navigator.platform) : typeof os < `u` && os.platform && os.platform();
function rvn(e, t = null) {
  return function (n, r) {
    let {
        $from: i,
        $to: a
      } = n.selection,
      o = i.blockRange(a);
    if (!o) return false;
    let s = r ? n.tr : null;
    return ivn(s, o, e, t) ? (r && r(s.scrollIntoView()), true) : false;
  };
}

function ivn(e, t, n, r = null) {
  let i = false,
    a = t,
    o = t.$from.doc;
  if (t.depth >= 2 && t.$from.node(t.depth - 1).type.compatibleContent(n) && t.startIndex == 0) {
    if (t.$from.index(t.depth - 1) == 0) return false;
    let e = o.resolve(t.start - 2);
    a = new vR(e, e, t.depth), t.endIndex < t.parent.childCount && (t = new vR(t.$from, o.resolve(t.$to.end(t.depth)), t.depth)), i = true;
  }
  let s = E1n(a, n, r, t);
  return s ? (e && avn(e, t, s, i, n), true) : false;
}

function avn(e, t, n, r, i) {
  let a = cR.empty;
  for (let e = n.length - 1; e >= 0; e--) a = cR.from(n[e].type.create(n[e].attrs, a));
  e.step(new PR(t.start - (r ? 2 : 0), t.end, t.start, t.end, new pR(a, 0, 0), n.length, true));
  let o = 0;
  for (let e = 0; e < n.length; e++) n[e].type == i && (o = e + 1);
  let s = n.length - o,
    c = t.start + n.length - (r ? 2 : 0),
    l = t.parent;
  for (let n = t.startIndex, r = t.endIndex, i = true; n < r; n++, i = false) !i && IR(e.doc, c, s) && (e.split(c, s), c += 2 * s), c += l.child(n).nodeSize;
  return e;
}

function ovn(e) {
  return function (t, n) {
    let {
        $from: r,
        $to: i
      } = t.selection,
      a = r.blockRange(i, t => t.childCount > 0 && t.firstChild.type == e);
    return a ? n ? r.node(a.depth - 1).type == e ? svn(t, n, e, a) : cvn(t, n, a) : true : false;
  };
}

function svn(e, t, n, r) {
  let i = e.tr,
    a = r.end,
    o = r.$to.end(r.depth);
  a < o && (i.step(new PR(a - 1, o, a, o, new pR(cR.from(n.create(null, r.parent.copy())), 1, 0), 1, true)), r = new vR(i.doc.resolve(r.$from.pos), i.doc.resolve(o), r.depth));
  let s = FR(r);
  if (s == null) return false;
  i.lift(r, s);
  let c = i.doc.resolve(i.mapping.map(a, -1) - 1);
  return LR(i.doc, c.pos) && c.nodeBefore.type == c.nodeAfter.type && i.join(c.pos), t(i.scrollIntoView()), true;
}

function cvn(e, t, n) {
  let r = e.tr,
    i = n.parent;
  for (let e = n.end, t = n.endIndex - 1, a = n.startIndex; t > a; t--) e -= i.child(t).nodeSize, r.delete(e - 1, e + 1);
  let a = r.doc.resolve(n.start),
    o = a.nodeAfter;
  if (r.mapping.map(n.end) != n.start + a.nodeAfter.nodeSize) return false;
  let s = n.startIndex == 0,
    c = n.endIndex == i.childCount,
    l = a.node(-1),
    u = a.index(-1);
  if (!l.canReplace(u + +!s, u + 1, o.content.append(c ? cR.empty : cR.from(i)))) return false;
  let d = a.pos,
    f = d + o.nodeSize;
  return r.step(new PR(d - +!!s, f + +!!c, d + 1, f - 1, new pR((s ? cR.empty : cR.from(i.copy(cR.empty))).append(c ? cR.empty : cR.from(i.copy(cR.empty))), +!s, +!c), +!s)), t(r.scrollIntoView()), true;
}

function lvn(e) {
  return function (t, n) {
    let {
        $from: r,
        $to: i
      } = t.selection,
      a = r.blockRange(i, t => t.childCount > 0 && t.firstChild.type == e);
    if (!a) return false;
    let o = a.startIndex;
    if (o == 0) return false;
    let s = a.parent,
      c = s.child(o - 1);
    if (c.type != e) return false;
    if (n) {
      let r = c.lastChild && c.lastChild.type == s.type,
        i = cR.from(r ? e.create() : null),
        o = new pR(cR.from(e.create(null, cR.from(s.type.create(null, i)))), r ? 3 : 1, 0),
        l = a.start,
        u = a.end;
      n(t.tr.step(new PR(l - (r ? 3 : 1), u, l, u, o, 1, true)).scrollIntoView());
    }
    return true;
  };
}

var $R = function (e) {
  for (var t = 0;; t++) if (e = e.previousSibling, !e) return t;
};
var ez = function (e) {
  let t = e.assignedSlot || e.parentNode;
  return t && t.nodeType == 11 ? t.host : t;
};
var uvn = null;
var tz = function (e, t, n) {
  let r = uvn ||= document.createRange();
  return r.setEnd(e, n ?? e.nodeValue.length), r.setStart(e, t || 0), r;
};
var dvn = function () {
  uvn = null;
};
var nz = function (e, t, n, r) {
  return n && (pvn(e, t, n, r, -1) || pvn(e, t, n, r, 1));
};
var fvn = /^(img|br|input|textarea|hr)$/i;
function pvn(e, t, n, r, i) {
  for (;;) {
    if (e == n && t == r) return true;
    if (t == (i < 0 ? 0 : rz(e))) {
      let n = e.parentNode;
      if (!n || n.nodeType != 1 || iz(e) || fvn.test(e.nodeName) || e.contentEditable == `false`) return false;
      t = $R(e) + (i < 0 ? 0 : 1), e = n;
    } else if (e.nodeType == 1) {
      let n = e.childNodes[t + (i < 0 ? -1 : 0)];
      if (n.nodeType == 1 && n.contentEditable == `false`) {
        if (n.pmViewDesc?.ignoreForSelection) t += i;else return false;
      } else e = n, t = i < 0 ? rz(e) : 0;
    } else return false;
  }
}

function rz(e) {
  return e.nodeType == 3 ? e.nodeValue.length : e.childNodes.length;
}

function mvn(e, t) {
  for (;;) {
    if (e.nodeType == 3 && t) return e;
    if (e.nodeType == 1 && t > 0) {
      if (e.contentEditable == `false`) return null;
      e = e.childNodes[t - 1], t = rz(e);
    } else if (e.parentNode && !iz(e)) t = $R(e), e = e.parentNode;else return null;
  }
}

function hvn(e, t) {
  for (;;) {
    if (e.nodeType == 3 && t < e.nodeValue.length) return e;
    if (e.nodeType == 1 && t < e.childNodes.length) {
      if (e.contentEditable == `false`) return null;
      e = e.childNodes[t], t = 0;
    } else if (e.parentNode && !iz(e)) t = $R(e) + 1, e = e.parentNode;else return null;
  }
}

function gvn(e, t, n) {
  for (let r = t == 0, i = t == rz(e); r || i;) {
    if (e == n) return true;
    let t = $R(e);
    if (e = e.parentNode, !e) return false;
    r &&= t == 0, i &&= t == rz(e);
  }
}

function iz(e) {
  let t;
  for (let n = e; n && !(t = n.pmViewDesc); n = n.parentNode);
  return t && t.node && t.node.isBlock && (t.dom == e || t.contentDOM == e);
}

var az = function (e) {
  return e.focusNode && nz(e.focusNode, e.focusOffset, e.anchorNode, e.anchorOffset);
};
function oz(e, t) {
  let n = document.createEvent(`Event`);
  return n.initEvent(`keydown`, true, true), n.keyCode = e, n.key = n.code = t, n;
}

function _vn(e) {
  let t = e.activeElement;
  for (; t && t.shadowRoot;) t = t.shadowRoot.activeElement;
  return t;
}

function vvn(e, t, n) {
  if (e.caretPositionFromPoint) try {
    let r = e.caretPositionFromPoint(t, n);
    if (r) return {
      node: r.offsetNode,
      offset: Math.min(rz(r.offsetNode), r.offset)
    };
  } catch {}
  if (e.caretRangeFromPoint) {
    let r = e.caretRangeFromPoint(t, n);
    if (r) return {
      node: r.startContainer,
      offset: Math.min(rz(r.startContainer), r.startOffset)
    };
  }
}

var sz = typeof navigator < `u` ? navigator : null;
var yvn = typeof document < `u` ? document : null;
var cz = sz && sz.userAgent || ``;
var bvn = /Edge\/(\d+)/.exec(cz);
var xvn = /MSIE \d/.exec(cz);
var Svn = /Trident\/(?:[7-9]|\d{2,})\..*rv:(\d+)/.exec(cz);
var lz = !!(xvn || Svn || bvn);
var uz = xvn ? document.documentMode : Svn ? +Svn[1] : bvn ? +bvn[1] : 0;
var dz = !lz && /gecko\/(\d+)/i.test(cz);
dz && +(/Firefox\/(\d+)/.exec(cz) || [0, 0])[1];
var Cvn = !lz && /Chrome\/(\d+)/.exec(cz);
var fz = !!Cvn;
var wvn = Cvn ? +Cvn[1] : 0;
var pz = !lz && !!sz && /Apple Computer/.test(sz.vendor);
var mz = pz && (/Mobile\/\w+/.test(cz) || !!sz && sz.maxTouchPoints > 2);
var hz = mz || (sz ? /Mac/.test(sz.platform) : false);
var Tvn = sz ? /Win/.test(sz.platform) : false;
var gz = /Android \d/.test(cz);
var _z = !!yvn && `webkitFontSmoothing` in yvn.documentElement.style;
var Evn = _z ? +(/\bAppleWebKit\/(\d+)/.exec(navigator.userAgent) || [0, 0])[1] : 0;
function Dvn(e) {
  let t = e.defaultView && e.defaultView.visualViewport;
  return t ? {
    left: 0,
    right: t.width,
    top: 0,
    bottom: t.height
  } : {
    left: 0,
    right: e.documentElement.clientWidth,
    top: 0,
    bottom: e.documentElement.clientHeight
  };
}

function vz(e, t) {
  return typeof e == `number` ? e : e[t];
}

function Ovn(e) {
  let t = e.getBoundingClientRect(),
    n = t.width / e.offsetWidth || 1,
    r = t.height / e.offsetHeight || 1;
  return {
    left: t.left,
    right: t.left + e.clientWidth * n,
    top: t.top,
    bottom: t.top + e.clientHeight * r
  };
}

function kvn(e, t, n) {
  if (!Uvn(t) && t.left == 0) return;
  let r = e.someProp(`scrollThreshold`) || 0,
    i = e.someProp(`scrollMargin`) || 5,
    a = e.dom.ownerDocument;
  for (let o = n || e.dom; o;) {
    if (o.nodeType != 1) {
      o = ez(o);
      continue;
    }
    let e = o,
      n = e == a.body,
      s = n ? Dvn(a) : Ovn(e),
      c = 0,
      l = 0;
    if (t.top < s.top + vz(r, `top`) ? l = -(s.top - t.top + vz(i, `top`)) : t.bottom > s.bottom - vz(r, `bottom`) && (l = t.bottom - t.top > s.bottom - s.top ? t.top + vz(i, `top`) - s.top : t.bottom - s.bottom + vz(i, `bottom`)), t.left < s.left + vz(r, `left`) ? c = -(s.left - t.left + vz(i, `left`)) : t.right > s.right - vz(r, `right`) && (c = t.right - s.right + vz(i, `right`)), c || l) {
      if (n) a.defaultView.scrollBy(c, l);else {
        let n = e.scrollLeft,
          r = e.scrollTop;
        l && (e.scrollTop += l), c && (e.scrollLeft += c);
        let i = e.scrollLeft - n,
          a = e.scrollTop - r;
        t = {
          left: t.left - i,
          top: t.top - a,
          right: t.right - i,
          bottom: t.bottom - a
        };
      }
    }
    let u = n ? `fixed` : getComputedStyle(o).position;
    if (/^(fixed|sticky)$/.test(u)) break;
    o = u == `absolute` ? o.offsetParent : ez(o);
  }
}

function Avn(e) {
  let t = e.dom.getBoundingClientRect(),
    n = Math.max(0, t.top),
    r,
    i;
  for (let a = (t.left + t.right) / 2, o = n + 1; o < Math.min(innerHeight, t.bottom); o += 5) {
    let t = e.root.elementFromPoint(a, o);
    if (!t || t == e.dom || !e.dom.contains(t)) continue;
    let s = t.getBoundingClientRect();
    if (s.top >= n - 20) {
      r = t, i = s.top;
      break;
    }
  }
  return {
    refDOM: r,
    refTop: i,
    stack: jvn(e.dom)
  };
}

function jvn(e) {
  let t = [],
    n = e.ownerDocument;
  for (let r = e; r && (t.push({
    dom: r,
    top: r.scrollTop,
    left: r.scrollLeft
  }), e != n); r = ez(r));
  return t;
}

function Mvn({
  refDOM: e,
  refTop: t,
  stack: n
}) {
  let r = e ? e.getBoundingClientRect().top : 0;
  Nvn(n, r == 0 ? 0 : r - t);
}

function Nvn(e, t) {
  for (let n = 0; n < e.length; n++) {
    let {
      dom: r,
      top: i,
      left: a
    } = e[n];
    r.scrollTop != i + t && (r.scrollTop = i + t), r.scrollLeft != a && (r.scrollLeft = a);
  }
}

var yz = null;
function Pvn(e) {
  if (e.setActive) return e.setActive();
  if (yz) return e.focus(yz);
  let t = jvn(e);
  e.focus(yz == null ? {
    get preventScroll() {
      return yz = {
        preventScroll: true
      }, true;
    }
  } : void 0), yz || (yz = false, Nvn(t, 0));
}

function Fvn(e, t) {
  let n,
    r = 2e8,
    i,
    a = 0,
    o = t.top,
    s = t.top,
    c,
    l;
  for (let u = e.firstChild, d = 0; u; u = u.nextSibling, d++) {
    let e;
    if (u.nodeType == 1) e = u.getClientRects();else if (u.nodeType == 3) e = tz(u).getClientRects();else continue;
    for (let f = 0; f < e.length; f++) {
      let p = e[f];
      if (p.top <= o && p.bottom >= s) {
        o = Math.max(p.bottom, o), s = Math.min(p.top, s);
        let e = p.left > t.left ? p.left - t.left : p.right < t.left ? t.left - p.right : 0;
        if (e < r) {
          n = u, r = e, i = e && n.nodeType == 3 ? {
            left: p.right < t.left ? p.right : p.left,
            top: t.top
          } : t, u.nodeType == 1 && e && (a = d + +(t.left >= (p.left + p.right) / 2));
          continue;
        }
      } else p.top > t.top && !c && p.left <= t.left && p.right >= t.left && (c = u, l = {
        left: Math.max(p.left, Math.min(p.right, t.left)),
        top: p.top
      });
      !n && (t.left >= p.right && t.top >= p.top || t.left >= p.left && t.top >= p.bottom) && (a = d + 1);
    }
  }
  return !n && c && (n = c, i = l, r = 0), n && n.nodeType == 3 ? Ivn(n, i) : !n || r && n.nodeType == 1 ? {
    node: e,
    offset: a
  } : Fvn(n, i);
}

function Ivn(e, t) {
  let n = e.nodeValue.length,
    r = document.createRange(),
    i;
  for (let a = 0; a < n; a++) {
    r.setEnd(e, a + 1), r.setStart(e, a);
    let n = bz(r, 1);
    if (n.top != n.bottom && Lvn(t, n)) {
      i = {
        node: e,
        offset: a + +(t.left >= (n.left + n.right) / 2)
      };
      break;
    }
  }
  return r.detach(), i || {
    node: e,
    offset: 0
  };
}

function Lvn(e, t) {
  return e.left >= t.left - 1 && e.left <= t.right + 1 && e.top >= t.top - 1 && e.top <= t.bottom + 1;
}

function Rvn(e, t) {
  let n = e.parentNode;
  return n && /^li$/i.test(n.nodeName) && t.left < e.getBoundingClientRect().left ? n : e;
}

function zvn(e, t, n) {
  let {
      node: r,
      offset: i
    } = Fvn(t, n),
    a = -1;
  if (r.nodeType == 1 && !r.firstChild) {
    let e = r.getBoundingClientRect();
    a = e.left != e.right && n.left > (e.left + e.right) / 2 ? 1 : -1;
  }
  return e.docView.posFromDOM(r, i, a);
}

function Bvn(e, t, n, r) {
  let i = -1;
  for (let n = t, a = false; n != e.dom;) {
    let t = e.docView.nearestDesc(n, true),
      o;
    if (!t) return null;
    if (t.dom.nodeType == 1 && (t.node.isBlock && t.parent || !t.contentDOM) && ((o = t.dom.getBoundingClientRect()).width || o.height) && (t.node.isBlock && t.parent && !/^T(R|BODY|HEAD|FOOT)$/.test(t.dom.nodeName) && (!a && o.left > r.left || o.top > r.top ? i = t.posBefore : (!a && o.right < r.left || o.bottom < r.top) && (i = t.posAfter), a = true), !t.contentDOM && i < 0 && !t.node.isText)) return (t.node.isBlock ? r.top < (o.top + o.bottom) / 2 : r.left < (o.left + o.right) / 2) ? t.posBefore : t.posAfter;
    n = t.dom.parentNode;
  }
  return i > -1 ? i : e.docView.posFromDOM(t, n, -1);
}

function Vvn(e, t, n) {
  let r = e.childNodes.length;
  if (r && n.top < n.bottom) for (let i = Math.max(0, Math.min(r - 1, Math.floor(r * (t.top - n.top) / (n.bottom - n.top)) - 2)), a = i;;) {
    let n = e.childNodes[a];
    if (n.nodeType == 1) {
      let e = n.getClientRects();
      for (let r = 0; r < e.length; r++) {
        let i = e[r];
        if (Lvn(t, i)) return Vvn(n, t, i);
      }
    }
    if ((a = (a + 1) % r) == i) break;
  }
  return e;
}

function Hvn(e, t) {
  let n = e.dom.ownerDocument,
    r,
    i = 0,
    a = vvn(n, t.left, t.top);
  a && ({
    node: r,
    offset: i
  } = a);
  let o = (e.root.elementFromPoint ? e.root : n).elementFromPoint(t.left, t.top),
    s;
  if (!o || !e.dom.contains(o.nodeType == 1 ? o : o.parentNode)) {
    let n = e.dom.getBoundingClientRect();
    if (!Lvn(t, n) || (o = Vvn(e.dom, t, n), !o)) return null;
  }
  if (pz) for (let e = o; r && e; e = ez(e)) e.draggable && (r = void 0);
  if (o = Rvn(o, t), r) {
    if (dz && r.nodeType == 1 && (i = Math.min(i, r.childNodes.length), i < r.childNodes.length)) {
      let e = r.childNodes[i],
        n;
      e.nodeName == `IMG` && (n = e.getBoundingClientRect()).right <= t.left && n.bottom > t.top && i++;
    }
    let n;
    _z && i && r.nodeType == 1 && (n = r.childNodes[i - 1]).nodeType == 1 && n.contentEditable == `false` && n.getBoundingClientRect().top >= t.top && i--, r == e.dom && i == r.childNodes.length - 1 && r.lastChild.nodeType == 1 && t.top > r.lastChild.getBoundingClientRect().bottom ? s = e.state.doc.content.size : (i == 0 || r.nodeType != 1 || r.childNodes[i - 1].nodeName != `BR`) && (s = Bvn(e, r, i, t));
  }
  s ??= zvn(e, o, t);
  let c = e.docView.nearestDesc(o, true);
  return {
    pos: s,
    inside: c ? c.posAtStart - c.border : -1
  };
}

function Uvn(e) {
  return e.top < e.bottom || e.left < e.right;
}

function bz(e, t) {
  let n = e.getClientRects();
  if (n.length) {
    let e = n[t < 0 ? 0 : n.length - 1];
    if (Uvn(e)) return e;
  }
  return Array.prototype.find.call(n, Uvn) || e.getBoundingClientRect();
}

var Wvn = /[\u0590-\u05f4\u0600-\u06ff\u0700-\u08ac]/;
function Gvn(e, t, n) {
  let {
      node: r,
      offset: i,
      atom: a
    } = e.docView.domFromPos(t, n < 0 ? -1 : 1),
    o = _z || dz;
  if (r.nodeType == 3) {
    if (o && (Wvn.test(r.nodeValue) || (n < 0 ? !i : i == r.nodeValue.length))) {
      let e = bz(tz(r, i, i), n);
      if (dz && i && /\s/.test(r.nodeValue[i - 1]) && i < r.nodeValue.length) {
        let t = bz(tz(r, i - 1, i - 1), -1);
        if (t.top == e.top) {
          let n = bz(tz(r, i, i + 1), -1);
          if (n.top != e.top) return xz(n, n.left < t.left);
        }
      }
      return e;
    }
    {
      let e = i,
        t = i,
        a = n < 0 ? 1 : -1;
      return n < 0 && !i ? (t++, a = -1) : n >= 0 && i == r.nodeValue.length ? (e--, a = 1) : n < 0 ? e-- : t++, xz(bz(tz(r, e, t), a), a < 0);
    }
  }
  if (!e.state.doc.resolve(t - (a || 0)).parent.inlineContent) {
    if (a == null && i && (n < 0 || i == rz(r))) {
      let e = r.childNodes[i - 1];
      if (e.nodeType == 1) return Kvn(e.getBoundingClientRect(), false);
    }
    if (a == null && i < rz(r)) {
      let e = r.childNodes[i];
      if (e.nodeType == 1) return Kvn(e.getBoundingClientRect(), true);
    }
    return Kvn(r.getBoundingClientRect(), n >= 0);
  }
  if (a == null && i && (n < 0 || i == rz(r))) {
    let e = r.childNodes[i - 1],
      t = e.nodeType == 3 ? tz(e, rz(e) - +!o) : e.nodeType == 1 && (e.nodeName != `BR` || !e.nextSibling) ? e : null;
    if (t) return xz(bz(t, 1), false);
  }
  if (a == null && i < rz(r)) {
    let e = r.childNodes[i];
    for (; e.pmViewDesc && e.pmViewDesc.ignoreForCoords;) e = e.nextSibling;
    let t = e ? e.nodeType == 3 ? tz(e, 0, +!o) : e.nodeType == 1 ? e : null : null;
    if (t) return xz(bz(t, -1), true);
  }
  return xz(bz(r.nodeType == 3 ? tz(r) : r, -n), n >= 0);
}

function xz(e, t) {
  if (e.width == 0) return e;
  let n = t ? e.left : e.right;
  return {
    top: e.top,
    bottom: e.bottom,
    left: n,
    right: n
  };
}

function Kvn(e, t) {
  if (e.height == 0) return e;
  let n = t ? e.top : e.bottom;
  return {
    top: n,
    bottom: n,
    left: e.left,
    right: e.right
  };
}

function qvn(e, t, n) {
  let r = e.state,
    i = e.root.activeElement;
  r != t && e.updateState(t), i != e.dom && e.focus();
  try {
    return n();
  } finally {
    r != t && e.updateState(r), i != e.dom && i && i.focus();
  }
}

function Jvn(e, t, n) {
  let r = t.selection,
    i = n == `up` ? r.$from : r.$to;
  return qvn(e, t, () => {
    let {
      node: t
    } = e.docView.domFromPos(i.pos, n == `up` ? -1 : 1);
    for (;;) {
      let n = e.docView.nearestDesc(t, true);
      if (!n) break;
      if (n.node.isBlock) {
        t = n.contentDOM || n.dom;
        break;
      }
      t = n.dom.parentNode;
    }
    let r = Gvn(e, i.pos, 1);
    for (let e = t.firstChild; e; e = e.nextSibling) {
      let t;
      if (e.nodeType == 1) t = e.getClientRects();else if (e.nodeType == 3) t = tz(e, 0, e.nodeValue.length).getClientRects();else continue;
      for (let e = 0; e < t.length; e++) {
        let i = t[e];
        if (i.bottom > i.top + 1 && (n == `up` ? r.top - i.top > (i.bottom - r.top) * 2 : i.bottom - r.bottom > (r.bottom - i.top) * 2)) return false;
      }
    }
    return true;
  });
}

var Yvn = /[\u0590-\u08ac]/;
function Xvn(e, t, n) {
  let {
    $head: r
  } = t.selection;
  if (!r.parent.isTextblock) return false;
  let i = r.parentOffset,
    a = !i,
    o = i == r.parent.content.size,
    s = e.domSelection();
  return s ? !Yvn.test(r.parent.textContent) || !s.modify ? n == `left` || n == `backward` ? a : o : qvn(e, t, () => {
    let {
        focusNode: t,
        focusOffset: i,
        anchorNode: a,
        anchorOffset: o
      } = e.domSelectionRange(),
      c = s.caretBidiLevel;
    s.modify(`move`, n, `character`);
    let l = r.depth ? e.docView.domAfterPos(r.before()) : e.dom,
      {
        focusNode: u,
        focusOffset: d
      } = e.domSelectionRange(),
      f = u && !l.contains(u.nodeType == 1 ? u : u.parentNode) || t == u && i == d;
    try {
      s.collapse(a, o), t && (t != a || i != o) && s.extend && s.extend(t, i);
    } catch {}
    return c != null && (s.caretBidiLevel = c), f;
  }) : r.pos == r.start() || r.pos == r.end();
}

var Zvn = null;
var Qvn = null;
var $vn = false;
function eyn(e, t, n) {
  return Zvn == t && Qvn == n ? $vn : (Zvn = t, Qvn = n, $vn = n == `up` || n == `down` ? Jvn(e, t, n) : Xvn(e, t, n));
}

var Sz = 0;
var tyn = 1;
var Cz = 2;
var wz = 3;
var Tz = class {
  constructor(e, t, n, r) {
    this.parent = e, this.children = t, this.dom = n, this.contentDOM = r, this.dirty = Sz, n.pmViewDesc = this;
  }
  matchesWidget(e) {
    return false;
  }
  matchesMark(e) {
    return false;
  }
  matchesNode(e, t, n) {
    return false;
  }
  matchesHack(e) {
    return false;
  }
  parseRule(e) {
    return null;
  }
  stopEvent(e) {
    return false;
  }
  get size() {
    let e = 0;
    for (let t = 0; t < this.children.length; t++) e += this.children[t].size;
    return e;
  }
  get border() {
    return 0;
  }
  destroy() {
    this.parent = void 0, this.dom.pmViewDesc == this && (this.dom.pmViewDesc = void 0);
    for (let e = 0; e < this.children.length; e++) this.children[e].destroy();
  }
  posBeforeChild(e) {
    for (let t = 0, n = this.posAtStart;; t++) {
      let r = this.children[t];
      if (r == e) return n;
      n += r.size;
    }
  }
  get posBefore() {
    return this.parent.posBeforeChild(this);
  }
  get posAtStart() {
    return this.parent ? this.parent.posBeforeChild(this) + this.border : 0;
  }
  get posAfter() {
    return this.posBefore + this.size;
  }
  get posAtEnd() {
    return this.posAtStart + this.size - 2 * this.border;
  }
  localPosFromDOM(e, t, n) {
    if (this.contentDOM && this.contentDOM.contains(e.nodeType == 1 ? e : e.parentNode)) {
      if (n < 0) {
        let n, r;
        if (e == this.contentDOM) n = e.childNodes[t - 1];else {
          for (; e.parentNode != this.contentDOM;) e = e.parentNode;
          n = e.previousSibling;
        }
        for (; n && !((r = n.pmViewDesc) && r.parent == this);) n = n.previousSibling;
        return n ? this.posBeforeChild(r) + r.size : this.posAtStart;
      }
      {
        let n, r;
        if (e == this.contentDOM) n = e.childNodes[t];else {
          for (; e.parentNode != this.contentDOM;) e = e.parentNode;
          n = e.nextSibling;
        }
        for (; n && !((r = n.pmViewDesc) && r.parent == this);) n = n.nextSibling;
        return n ? this.posBeforeChild(r) : this.posAtEnd;
      }
    }
    let r;
    if (e == this.dom && this.contentDOM) r = t > $R(this.contentDOM);else if (this.contentDOM && this.contentDOM != this.dom && this.dom.contains(this.contentDOM)) r = e.compareDocumentPosition(this.contentDOM) & 2;else if (this.dom.firstChild) {
      if (t == 0) for (let t = e;; t = t.parentNode) {
        if (t == this.dom) {
          r = false;
          break;
        }
        if (t.previousSibling) break;
      }
      if (r == null && t == e.childNodes.length) for (let t = e;; t = t.parentNode) {
        if (t == this.dom) {
          r = true;
          break;
        }
        if (t.nextSibling) break;
      }
    }
    return r ?? n > 0 ? this.posAtEnd : this.posAtStart;
  }
  nearestDesc(e, t = false) {
    for (let n = true, r = e; r; r = r.parentNode) {
      let i = this.getDesc(r),
        a;
      if (i && (!t || i.node)) {
        if (n && (a = i.nodeDOM) && !(a.nodeType == 1 ? a.contains(e.nodeType == 1 ? e : e.parentNode) : a == e)) n = false;else return i;
      }
    }
  }
  getDesc(e) {
    let t = e.pmViewDesc;
    for (let e = t; e; e = e.parent) if (e == this) return t;
  }
  posFromDOM(e, t, n) {
    for (let r = e; r; r = r.parentNode) {
      let i = this.getDesc(r);
      if (i) return i.localPosFromDOM(e, t, n);
    }
    return -1;
  }
  descAt(e) {
    for (let t = 0, n = 0; t < this.children.length; t++) {
      let r = this.children[t],
        i = n + r.size;
      if (n == e && i != n) {
        for (; !r.border && r.children.length;) for (let e = 0; e < r.children.length; e++) {
          let t = r.children[e];
          if (t.size) {
            r = t;
            break;
          }
        }
        return r;
      }
      if (e < i) return r.descAt(e - n - r.border);
      n = i;
    }
  }
  domFromPos(e, t) {
    if (!this.contentDOM) return {
      node: this.dom,
      offset: 0,
      atom: e + 1
    };
    let n = 0,
      r = 0;
    for (let t = 0; n < this.children.length; n++) {
      let i = this.children[n],
        a = t + i.size;
      if (a > e || i instanceof oyn) {
        r = e - t;
        break;
      }
      t = a;
    }
    if (r) return this.children[n].domFromPos(r - this.children[n].border, t);
    for (let e; n && !(e = this.children[n - 1]).size && e instanceof nyn && e.side >= 0; n--);
    if (t <= 0) {
      let e,
        r = true;
      for (; e = n ? this.children[n - 1] : null, e && e.dom.parentNode != this.contentDOM; n--, r = false);
      return e && t && r && !e.border && !e.domAtom ? e.domFromPos(e.size, t) : {
        node: this.contentDOM,
        offset: e ? $R(e.dom) + 1 : 0
      };
    }
    {
      let e,
        r = true;
      for (; e = n < this.children.length ? this.children[n] : null, e && e.dom.parentNode != this.contentDOM; n++, r = false);
      return e && r && !e.border && !e.domAtom ? e.domFromPos(0, t) : {
        node: this.contentDOM,
        offset: e ? $R(e.dom) : this.contentDOM.childNodes.length
      };
    }
  }
  parseRange(e, t, n = 0) {
    if (this.children.length == 0) return {
      node: this.contentDOM,
      from: e,
      to: t,
      fromOffset: 0,
      toOffset: this.contentDOM.childNodes.length
    };
    let r = -1,
      i = -1;
    for (let a = n, o = 0;; o++) {
      let n = this.children[o],
        s = a + n.size;
      if (r == -1 && e <= s) {
        let i = a + n.border;
        if (e >= i && t <= s - n.border && n.node && n.contentDOM && this.contentDOM.contains(n.contentDOM)) return n.parseRange(e, t, i);
        e = a;
        for (let t = o; t > 0; t--) {
          let n = this.children[t - 1];
          if (n.size && n.dom.parentNode == this.contentDOM && !n.emptyChildAt(1)) {
            r = $R(n.dom) + 1;
            break;
          }
          e -= n.size;
        }
        r == -1 && (r = 0);
      }
      if (r > -1 && (s > t || o == this.children.length - 1)) {
        t = s;
        for (let e = o + 1; e < this.children.length; e++) {
          let n = this.children[e];
          if (n.size && n.dom.parentNode == this.contentDOM && !n.emptyChildAt(-1)) {
            i = $R(n.dom);
            break;
          }
          t += n.size;
        }
        i == -1 && (i = this.contentDOM.childNodes.length);
        break;
      }
      a = s;
    }
    return {
      node: this.contentDOM,
      from: e,
      to: t,
      fromOffset: r,
      toOffset: i
    };
  }
  emptyChildAt(e) {
    if (this.border || !this.contentDOM || !this.children.length) return false;
    let t = this.children[e < 0 ? 0 : this.children.length - 1];
    return t.size == 0 || t.emptyChildAt(e);
  }
  domAfterPos(e) {
    let {
      node: t,
      offset: n
    } = this.domFromPos(e, 0);
    if (t.nodeType != 1 || n == t.childNodes.length) throw RangeError(`No node after pos ` + e);
    return t.childNodes[n];
  }
  setSelection(e, t, n, r = false) {
    let i = Math.min(e, t),
      a = Math.max(e, t);
    for (let o = 0, s = 0; o < this.children.length; o++) {
      let c = this.children[o],
        l = s + c.size;
      if (i > s && a < l) return c.setSelection(e - s - c.border, t - s - c.border, n, r);
      s = l;
    }
    let o = this.domFromPos(e, e ? -1 : 1),
      s = t == e ? o : this.domFromPos(t, t ? -1 : 1),
      c = n.root.getSelection(),
      l = n.domSelectionRange(),
      u = false;
    if ((dz || pz) && e == t) {
      let {
        node: e,
        offset: t
      } = o;
      if (e.nodeType == 3) {
        if (u = !!(t && e.nodeValue[t - 1] == `
`), u && t == e.nodeValue.length) for (let t = e, n; t; t = t.parentNode) {
          if (n = t.nextSibling) {
            n.nodeName == `BR` && (o = s = {
              node: n.parentNode,
              offset: $R(n) + 1
            });
            break;
          }
          let e = t.pmViewDesc;
          if (e && e.node && e.node.isBlock) break;
        }
      } else {
        let n = e.childNodes[t - 1];
        u = n && (n.nodeName == `BR` || n.contentEditable == `false`);
      }
    }
    if (dz && l.focusNode && l.focusNode != s.node && l.focusNode.nodeType == 1) {
      let e = l.focusNode.childNodes[l.focusOffset];
      e && e.contentEditable == `false` && (r = true);
    }
    if (!(r || u && pz) && nz(o.node, o.offset, l.anchorNode, l.anchorOffset) && nz(s.node, s.offset, l.focusNode, l.focusOffset)) return;
    let d = false;
    if ((c.extend || e == t) && !(u && dz)) {
      c.collapse(o.node, o.offset);
      try {
        e != t && c.extend(s.node, s.offset), d = true;
      } catch {}
    }
    if (!d) {
      if (e > t) {
        let e = o;
        o = s, s = e;
      }
      let n = document.createRange();
      n.setEnd(s.node, s.offset), n.setStart(o.node, o.offset), c.removeAllRanges(), c.addRange(n);
    }
  }
  ignoreMutation(e) {
    return !this.contentDOM && e.type != `selection`;
  }
  get contentLost() {
    return this.contentDOM && this.contentDOM != this.dom && !this.dom.contains(this.contentDOM);
  }
  markDirty(e, t) {
    for (let n = 0, r = 0; r < this.children.length; r++) {
      let i = this.children[r],
        a = n + i.size;
      if (n == a ? e <= a && t >= n : e < a && t > n) {
        let r = n + i.border,
          o = a - i.border;
        if (e >= r && t <= o) {
          this.dirty = e == n || t == a ? Cz : tyn, e == r && t == o && (i.contentLost || i.dom.parentNode != this.contentDOM) ? i.dirty = wz : i.markDirty(e - r, t - r);
          return;
        }
        i.dirty = i.dom == i.contentDOM && i.dom.parentNode == this.contentDOM && !i.children.length ? Cz : wz;
      }
      n = a;
    }
    this.dirty = Cz;
  }
  markParentsDirty() {
    let e = 1;
    for (let t = this.parent; t; t = t.parent, e++) {
      let n = e == 1 ? Cz : tyn;
      t.dirty < n && (t.dirty = n);
    }
  }
  get domAtom() {
    return false;
  }
  get ignoreForCoords() {
    return false;
  }
  get ignoreForSelection() {
    return false;
  }
  isText(e) {
    return false;
  }
};
var nyn = class extends Tz {
  constructor(e, t, n, r) {
    let i,
      a = t.type.toDOM;
    if (typeof a == `function` && (a = a(n, () => {
      if (!i) return r;
      if (i.parent) return i.parent.posBeforeChild(i);
    })), !t.type.spec.raw) {
      if (a.nodeType != 1) {
        let e = document.createElement(`span`);
        e.appendChild(a), a = e;
      }
      a.contentEditable = `false`, a.classList.add(`ProseMirror-widget`);
    }
    super(e, [], a, null), this.widget = t, this.widget = t, i = this;
  }
  matchesWidget(e) {
    return this.dirty == Sz && e.type.eq(this.widget.type);
  }
  parseRule() {
    return {
      ignore: true
    };
  }
  stopEvent(e) {
    let t = this.widget.spec.stopEvent;
    return t ? t(e) : false;
  }
  ignoreMutation(e) {
    return e.type != `selection` || this.widget.spec.ignoreSelection;
  }
  destroy() {
    this.widget.type.destroy(this.dom), super.destroy();
  }
  get domAtom() {
    return true;
  }
  get ignoreForSelection() {
    return !!this.widget.type.spec.relaxedSide;
  }
  get side() {
    return this.widget.type.side;
  }
};
var ryn = class extends Tz {
  constructor(e, t, n, r) {
    super(e, [], t, null), this.textDOM = n, this.text = r;
  }
  get size() {
    return this.text.length;
  }
  localPosFromDOM(e, t) {
    return e == this.textDOM ? this.posAtStart + t : this.posAtStart + (t ? this.size : 0);
  }
  domFromPos(e) {
    return {
      node: this.textDOM,
      offset: e
    };
  }
  ignoreMutation(e) {
    return e.type === `characterData` && e.target.nodeValue == e.oldValue;
  }
};
var Ez = class e extends Tz {
  constructor(e, t, n, r, i) {
    super(e, [], n, r), this.mark = t, this.spec = i;
  }
  static create(t, n, r, i) {
    let a = i.nodeViews[n.type.name],
      o = a && a(n, i, r);
    return o && o.dom || (o = TR.renderSpec(document, n.type.spec.toDOM(n, r), null, n.attrs)), new e(t, n, o.dom, o.contentDOM || o.dom, o);
  }
  parseRule() {
    return this.dirty & wz || this.mark.type.spec.reparseInView ? null : {
      mark: this.mark.type.name,
      attrs: this.mark.attrs,
      contentElement: this.contentDOM
    };
  }
  matchesMark(e) {
    return this.dirty != wz && this.mark.eq(e);
  }
  markDirty(e, t) {
    if (super.markDirty(e, t), this.dirty != Sz) {
      let e = this.parent;
      for (; !e.node;) e = e.parent;
      e.dirty < this.dirty && (e.dirty = this.dirty), this.dirty = Sz;
    }
  }
  slice(t, n, r) {
    let i = e.create(this.parent, this.mark, true, r),
      a = this.children,
      o = this.size;
    n < o && (a = byn(a, n, o, r)), t > 0 && (a = byn(a, 0, t, r));
    for (let e = 0; e < a.length; e++) a[e].parent = i;
    return i.children = a, i;
  }
  ignoreMutation(e) {
    return this.spec.ignoreMutation ? this.spec.ignoreMutation(e) : super.ignoreMutation(e);
  }
  destroy() {
    this.spec.destroy && this.spec.destroy(), super.destroy();
  }
};
var Dz = class e extends Tz {
  constructor(e, t, n, r, i, a, o) {
    super(e, [], i, a), this.node = t, this.outerDeco = n, this.innerDeco = r, this.nodeDOM = o;
  }
  static create(t, n, r, i, a, o) {
    let s = a.nodeViews[n.type.name],
      c,
      l = s && s(n, a, () => {
        if (!c) return o;
        if (c.parent) return c.parent.posBeforeChild(c);
      }, r, i),
      u = l && l.dom,
      d = l && l.contentDOM;
    if (n.isText) {
      if (!u) u = document.createTextNode(n.text);else if (u.nodeType != 3) throw RangeError(`Text must be rendered as a DOM text node`);
    } else if (!u) {
      let e = TR.renderSpec(document, n.type.spec.toDOM(n), null, n.attrs);
      ({
        dom: u,
        contentDOM: d
      } = e);
    }
    !d && !n.isText && u.nodeName != `BR` && (u.hasAttribute(`contenteditable`) || (u.contentEditable = `false`), n.type.spec.draggable && (u.draggable = true));
    let f = u;
    return u = fyn(u, r, n), l ? c = new syn(t, n, r, i, u, d || null, f, l) : n.isText ? new ayn(t, n, r, i, u, f) : new e(t, n, r, i, u, d || null, f);
  }
  parseRule(e) {
    if (this.node.type.spec.reparseInView) return null;
    let t = {
      node: this.node.type.name,
      attrs: this.node.attrs
    };
    if (this.node.type.whitespace == `pre` && (t.preserveWhitespace = `full`), !this.contentDOM) t.getContent = () => this.node.content;else if (!this.contentLost) t.contentElement = this.contentDOM;else {
      for (let e = this.children.length - 1; e >= 0; e--) {
        let n = this.children[e];
        if (this.dom.contains(n.dom.parentNode)) {
          t.contentElement = n.dom.parentNode;
          break;
        }
      }
      if (!t.contentElement) {
        let n = e && e.find(t => t.nodeType == 1 && e.indexOf(t.parentNode) < 0 && this.dom.contains(t));
        n ? t.contentElement = n : t.getContent = () => cR.empty;
      }
    }
    return t;
  }
  matchesNode(e, t, n) {
    return this.dirty == Sz && e.eq(this.node) && Az(t, this.outerDeco) && n.eq(this.innerDeco);
  }
  get size() {
    return this.node.nodeSize;
  }
  get border() {
    return +!this.node.isLeaf;
  }
  updateChildren(e, t) {
    let n = this.node.inlineContent,
      r = t,
      i = e.composing ? this.localCompositionInfo(e, t) : null,
      a = i && i.pos > -1 ? i : null,
      o = i && i.pos < 0,
      s = new myn(this, a && a.node, e);
    _yn(this.node, this.innerDeco, (t, i, a) => {
      t.spec.marks ? s.syncToMarks(t.spec.marks, n, e, i) : t.type.side >= 0 && !a && s.syncToMarks(i == this.node.childCount ? dR.none : this.node.child(i).marks, n, e, i), s.placeWidget(t, e, r);
    }, (t, a, c, l) => {
      s.syncToMarks(t.marks, n, e, l);
      let u;
      s.findNodeMatch(t, a, c, l) || o && e.state.selection.from > r && e.state.selection.to < r + t.nodeSize && (u = s.findIndexWithChild(i.node)) > -1 && s.updateNodeAt(t, a, c, u, e) || s.updateNextNode(t, a, c, e, l, r) || s.addNode(t, a, c, e, r), r += t.nodeSize;
    }), s.syncToMarks([], n, e, 0), this.node.isTextblock && s.addTextblockHacks(), s.destroyRest(), (s.changed || this.dirty == Cz) && (a && this.protectLocalComposition(e, a), cyn(this.contentDOM, this.children, e), mz && vyn(this.dom));
  }
  localCompositionInfo(e, t) {
    let {
      from: n,
      to: r
    } = e.state.selection;
    if (!(e.state.selection instanceof WR) || n < t || r > t + this.node.content.size) return null;
    let i = e.input.compositionNode;
    if (!i || !this.dom.contains(i.parentNode)) return null;
    if (this.node.inlineContent) {
      let e = i.nodeValue,
        a = yyn(this.node.content, e, n - t, r - t);
      return a < 0 ? null : {
        node: i,
        pos: a,
        text: e
      };
    }
    return {
      node: i,
      pos: -1,
      text: ``
    };
  }
  protectLocalComposition(e, {
    node: t,
    pos: n,
    text: r
  }) {
    if (this.getDesc(t)) return;
    let i = t;
    for (; i.parentNode != this.contentDOM; i = i.parentNode) {
      for (; i.previousSibling;) i.parentNode.removeChild(i.previousSibling);
      for (; i.nextSibling;) i.parentNode.removeChild(i.nextSibling);
      i.pmViewDesc && (i.pmViewDesc = void 0);
    }
    let a = new ryn(this, i, t, r);
    e.input.compositionNodes.push(a), this.children = byn(this.children, n, n + r.length, e, a);
  }
  update(e, t, n, r) {
    return this.dirty == wz || !e.sameMarkup(this.node) ? false : (this.updateInner(e, t, n, r), true);
  }
  updateInner(e, t, n, r) {
    this.updateOuterDeco(t), this.node = e, this.innerDeco = n, this.contentDOM && this.updateChildren(r, this.posAtStart), this.dirty = Sz;
  }
  updateOuterDeco(e) {
    if (Az(e, this.outerDeco)) return;
    let t = this.nodeDOM.nodeType != 1,
      n = this.dom;
    this.dom = uyn(this.dom, this.nodeDOM, lyn(this.outerDeco, this.node, t), lyn(e, this.node, t)), this.dom != n && (n.pmViewDesc = void 0, this.dom.pmViewDesc = this), this.outerDeco = e;
  }
  selectNode() {
    this.nodeDOM.nodeType == 1 && (this.nodeDOM.classList.add(`ProseMirror-selectednode`), (this.contentDOM || !this.node.type.spec.draggable) && (this.nodeDOM.draggable = true));
  }
  deselectNode() {
    this.nodeDOM.nodeType == 1 && (this.nodeDOM.classList.remove(`ProseMirror-selectednode`), (this.contentDOM || !this.node.type.spec.draggable) && this.nodeDOM.removeAttribute(`draggable`));
  }
  get domAtom() {
    return this.node.isAtom;
  }
};
function iyn(e, t, n, r, i) {
  fyn(r, t, e);
  let a = new Dz(void 0, e, t, n, r, r, r);
  return a.contentDOM && a.updateChildren(i, 0), a;
}

var ayn = class e extends Dz {
  constructor(e, t, n, r, i, a) {
    super(e, t, n, r, i, null, a);
  }
  parseRule() {
    let e = this.nodeDOM.parentNode;
    for (; e && e != this.dom && !e.pmIsDeco;) e = e.parentNode;
    return {
      skip: e || true
    };
  }
  update(e, t, n, r) {
    return this.dirty == wz || this.dirty != Sz && !this.inParent() || !e.sameMarkup(this.node) ? false : (this.updateOuterDeco(t), (this.dirty != Sz || e.text != this.node.text) && e.text != this.nodeDOM.nodeValue && (this.nodeDOM.nodeValue = e.text, r.trackWrites == this.nodeDOM && (r.trackWrites = null)), this.node = e, this.dirty = Sz, true);
  }
  inParent() {
    let e = this.parent.contentDOM;
    for (let t = this.nodeDOM; t; t = t.parentNode) if (t == e) return true;
    return false;
  }
  domFromPos(e) {
    return {
      node: this.nodeDOM,
      offset: e
    };
  }
  localPosFromDOM(e, t, n) {
    return e == this.nodeDOM ? this.posAtStart + Math.min(t, this.node.text.length) : super.localPosFromDOM(e, t, n);
  }
  ignoreMutation(e) {
    return e.type != `characterData` && e.type != `selection`;
  }
  slice(t, n, r) {
    let i = this.node.cut(t, n),
      a = document.createTextNode(i.text);
    return new e(this.parent, i, this.outerDeco, this.innerDeco, a, a);
  }
  markDirty(e, t) {
    super.markDirty(e, t), this.dom != this.nodeDOM && (e == 0 || t == this.nodeDOM.nodeValue.length) && (this.dirty = wz);
  }
  get domAtom() {
    return false;
  }
  isText(e) {
    return this.node.text == e;
  }
};
var oyn = class extends Tz {
  parseRule() {
    return {
      ignore: true
    };
  }
  matchesHack(e) {
    return this.dirty == Sz && this.dom.nodeName == e;
  }
  get domAtom() {
    return true;
  }
  get ignoreForCoords() {
    return this.dom.nodeName == `IMG`;
  }
};
var syn = class extends Dz {
  constructor(e, t, n, r, i, a, o, s) {
    super(e, t, n, r, i, a, o), this.spec = s;
  }
  update(e, t, n, r) {
    if (this.dirty == wz) return false;
    if (this.spec.update && (this.node.type == e.type || this.spec.multiType)) {
      let i = this.spec.update(e, t, n);
      return i && this.updateInner(e, t, n, r), i;
    }
    return !this.contentDOM && !e.isLeaf ? false : super.update(e, t, n, r);
  }
  selectNode() {
    this.spec.selectNode ? this.spec.selectNode() : super.selectNode();
  }
  deselectNode() {
    this.spec.deselectNode ? this.spec.deselectNode() : super.deselectNode();
  }
  setSelection(e, t, n, r) {
    this.spec.setSelection ? this.spec.setSelection(e, t, n.root) : super.setSelection(e, t, n, r);
  }
  destroy() {
    this.spec.destroy && this.spec.destroy(), super.destroy();
  }
  stopEvent(e) {
    return this.spec.stopEvent ? this.spec.stopEvent(e) : false;
  }
  ignoreMutation(e) {
    return this.spec.ignoreMutation ? this.spec.ignoreMutation(e) : super.ignoreMutation(e);
  }
};
function cyn(e, t, n) {
  let r = e.firstChild,
    i = false;
  for (let a = 0; a < t.length; a++) {
    let o = t[a],
      s = o.dom;
    if (s.parentNode == e) {
      for (; s != r;) r = pyn(r), i = true;
      r = r.nextSibling;
    } else i = true, e.insertBefore(s, r);
    if (o instanceof Ez) {
      let t = r ? r.previousSibling : e.lastChild;
      cyn(o.contentDOM, o.children, n), r = t ? t.nextSibling : e.firstChild;
    }
  }
  for (; r;) r = pyn(r), i = true;
  i && n.trackWrites == e && (n.trackWrites = null);
}

var Oz = function (e) {
  e && (this.nodeName = e);
};
Oz.prototype = Object.create(null);
var kz = [new Oz()];
function lyn(e, t, n) {
  if (e.length == 0) return kz;
  let r = n ? kz[0] : new Oz(),
    i = [r];
  for (let a = 0; a < e.length; a++) {
    let o = e[a].type.attrs;
    if (o) {
      o.nodeName && i.push(r = new Oz(o.nodeName));
      for (let e in o) {
        let a = o[e];
        a != null && (n && i.length == 1 && i.push(r = new Oz(t.isInline ? `span` : `div`)), e == `class` ? r.class = (r.class ? r.class + ` ` : ``) + a : e == `style` ? r.style = (r.style ? r.style + `;` : ``) + a : e != `nodeName` && (r[e] = a));
      }
    }
  }
  return i;
}

function uyn(e, t, n, r) {
  if (n == kz && r == kz) return t;
  let i = t;
  for (let t = 0; t < r.length; t++) {
    let a = r[t],
      o = n[t];
    if (t) {
      let t;
      o && o.nodeName == a.nodeName && i != e && (t = i.parentNode) && t.nodeName.toLowerCase() == a.nodeName || (t = document.createElement(a.nodeName), t.pmIsDeco = true, t.appendChild(i), o = kz[0]), i = t;
    }
    dyn(i, o || kz[0], a);
  }
  return i;
}

function dyn(e, t, n) {
  for (let r in t) r != `class` && r != `style` && r != `nodeName` && !(r in n) && e.removeAttribute(r);
  for (let r in n) r != `class` && r != `style` && r != `nodeName` && n[r] != t[r] && e.setAttribute(r, n[r]);
  if (t.class != n.class) {
    let r = t.class ? t.class.split(` `).filter(Boolean) : [],
      i = n.class ? n.class.split(` `).filter(Boolean) : [];
    for (let t = 0; t < r.length; t++) i.indexOf(r[t]) == -1 && e.classList.remove(r[t]);
    for (let t = 0; t < i.length; t++) r.indexOf(i[t]) == -1 && e.classList.add(i[t]);
    e.classList.length == 0 && e.removeAttribute(`class`);
  }
  if (t.style != n.style) {
    if (t.style) {
      let n = /\s*([\w\-\xa1-\uffff]+)\s*:(?:"(?:\\.|[^"])*"|'(?:\\.|[^'])*'|\(.*?\)|[^;])*/g,
        r;
      for (; r = n.exec(t.style);) e.style.removeProperty(r[1]);
    }
    n.style && (e.style.cssText += n.style);
  }
}

function fyn(e, t, n) {
  return uyn(e, e, kz, lyn(t, n, e.nodeType != 1));
}

function Az(e, t) {
  if (e.length != t.length) return false;
  for (let n = 0; n < e.length; n++) if (!e[n].type.eq(t[n].type)) return false;
  return true;
}

function pyn(e) {
  let t = e.nextSibling;
  return e.parentNode.removeChild(e), t;
}

var myn = class {
  constructor(e, t, n) {
    this.lock = t, this.view = n, this.index = 0, this.stack = [], this.changed = false, this.top = e, this.preMatch = hyn(e.node.content, e);
  }
  destroyBetween(e, t) {
    if (e != t) {
      for (let n = e; n < t; n++) this.top.children[n].destroy();
      this.top.children.splice(e, t - e), this.changed = true;
    }
  }
  destroyRest() {
    this.destroyBetween(this.index, this.top.children.length);
  }
  syncToMarks(e, t, n, r) {
    let i = 0,
      a = this.stack.length >> 1,
      o = Math.min(a, e.length);
    for (; i < o && (i == a - 1 ? this.top : this.stack[i + 1 << 1]).matchesMark(e[i]) && e[i].type.spec.spanning !== false;) i++;
    for (; i < a;) this.destroyRest(), this.top.dirty = Sz, this.index = this.stack.pop(), this.top = this.stack.pop(), a--;
    for (; a < e.length;) {
      this.stack.push(this.top, this.index + 1);
      let i = -1,
        o = this.top.children.length;
      r < this.preMatch.index && (o = Math.min(this.index + 3, o));
      for (let t = this.index; t < o; t++) {
        let n = this.top.children[t];
        if (n.matchesMark(e[a]) && !this.isLocked(n.dom)) {
          i = t;
          break;
        }
      }
      if (i < 0 && this.index < this.top.children.length) {
        let t = this.top.children[this.index];
        t instanceof Ez && t.dirty != wz && t.mark.type == e[a].type && t.spec.update && !this.isLocked(t.dom) && t.spec.update(e[a]) && (t.mark = e[a], i = this.index, this.changed = true);
      }
      if (i > -1) i > this.index && (this.changed = true, this.destroyBetween(this.index, i)), this.top = this.top.children[this.index];else {
        let r = Ez.create(this.top, e[a], t, n);
        this.top.children.splice(this.index, 0, r), this.top = r, this.changed = true;
      }
      this.index = 0, a++;
    }
  }
  findNodeMatch(e, t, n, r) {
    let i = -1,
      a;
    if (r >= this.preMatch.index && (a = this.preMatch.matches[r - this.preMatch.index]).parent == this.top && a.matchesNode(e, t, n)) i = this.top.children.indexOf(a, this.index);else for (let r = this.index, a = Math.min(this.top.children.length, r + 5); r < a; r++) {
      let a = this.top.children[r];
      if (a.matchesNode(e, t, n) && !this.preMatch.matched.has(a)) {
        i = r;
        break;
      }
    }
    return i < 0 ? false : (this.destroyBetween(this.index, i), this.index++, true);
  }
  updateNodeAt(e, t, n, r, i) {
    let a = this.top.children[r];
    return a.dirty == wz && a.dom == a.contentDOM && (a.dirty = Cz), a.update(e, t, n, i) ? (this.destroyBetween(this.index, r), this.index++, true) : false;
  }
  findIndexWithChild(e) {
    for (;;) {
      let t = e.parentNode;
      if (!t) return -1;
      if (t == this.top.contentDOM) {
        let t = e.pmViewDesc;
        if (t) {
          for (let e = this.index; e < this.top.children.length; e++) if (this.top.children[e] == t) return e;
        }
        return -1;
      }
      e = t;
    }
  }
  updateNextNode(e, t, n, r, i, a) {
    for (let o = this.index; o < this.top.children.length; o++) {
      let s = this.top.children[o];
      if (s instanceof Dz) {
        let c = this.preMatch.matched.get(s);
        if (c != null && c != i) return false;
        let l = s.dom,
          u,
          d = this.isLocked(l) && !(e.isText && s.node && s.node.isText && s.nodeDOM.nodeValue == e.text && s.dirty != wz && Az(t, s.outerDeco));
        if (!d && s.update(e, t, n, r)) return this.destroyBetween(this.index, o), s.dom != l && (this.changed = true), this.index++, true;
        if (!d && (u = this.recreateWrapper(s, e, t, n, r, a))) return this.destroyBetween(this.index, o), this.top.children[this.index] = u, u.contentDOM && (u.dirty = Cz, u.updateChildren(r, a + 1), u.dirty = Sz), this.changed = true, this.index++, true;
        break;
      }
    }
    return false;
  }
  recreateWrapper(e, t, n, r, i, a) {
    if (e.dirty || t.isAtom || !e.children.length || !e.node.content.eq(t.content) || !Az(n, e.outerDeco) || !r.eq(e.innerDeco)) return null;
    let o = Dz.create(this.top, t, n, r, i, a);
    if (o.contentDOM) {
      o.children = e.children, e.children = [];
      for (let e of o.children) e.parent = o;
    }
    return e.destroy(), o;
  }
  addNode(e, t, n, r, i) {
    let a = Dz.create(this.top, e, t, n, r, i);
    a.contentDOM && a.updateChildren(r, i + 1), this.top.children.splice(this.index++, 0, a), this.changed = true;
  }
  placeWidget(e, t, n) {
    let r = this.index < this.top.children.length ? this.top.children[this.index] : null;
    if (r && r.matchesWidget(e) && (e == r.widget || !r.widget.type.toDOM.parentNode)) this.index++;else {
      let r = new nyn(this.top, e, t, n);
      this.top.children.splice(this.index++, 0, r), this.changed = true;
    }
  }
  addTextblockHacks() {
    let e = this.top.children[this.index - 1],
      t = this.top;
    for (; e instanceof Ez;) t = e, e = t.children[t.children.length - 1];
    (!e || !(e instanceof ayn) || /\n$/.test(e.node.text) || this.view.requiresGeckoHackNode && /\s$/.test(e.node.text)) && ((pz || fz) && e && e.dom.contentEditable == `false` && this.addHackNode(`IMG`, t), this.addHackNode(`BR`, this.top));
  }
  addHackNode(e, t) {
    if (t == this.top && this.index < t.children.length && t.children[this.index].matchesHack(e)) this.index++;else {
      let n = document.createElement(e);
      e == `IMG` && (n.className = `ProseMirror-separator`, n.alt = ``), e == `BR` && (n.className = `ProseMirror-trailingBreak`);
      let r = new oyn(this.top, [], n, null);
      t == this.top ? t.children.splice(this.index++, 0, r) : t.children.push(r), this.changed = true;
    }
  }
  isLocked(e) {
    return this.lock && (e == this.lock || e.nodeType == 1 && e.contains(this.lock.parentNode));
  }
};
function hyn(e, t) {
  let n = t,
    r = n.children.length,
    i = e.childCount,
    a = new Map(),
    o = [];
  e: for (; i > 0;) {
    let s;
    for (;;) if (r) {
      let e = n.children[r - 1];
      if (e instanceof Ez) n = e, r = e.children.length;else {
        s = e, r--;
        break;
      }
    } else if (n == t) break e;else r = n.parent.children.indexOf(n), n = n.parent;
    let c = s.node;
    if (c) {
      if (c != e.child(i - 1)) break;
      --i, a.set(s, i), o.push(s);
    }
  }
  return {
    index: i,
    matched: a,
    matches: o.reverse()
  };
}

function gyn(e, t) {
  return e.type.side - t.type.side;
}

function _yn(e, t, n, r) {
  let i = t.locals(e),
    a = 0;
  if (i.length == 0) {
    for (let n = 0; n < e.childCount; n++) {
      let o = e.child(n);
      r(o, i, t.forChild(a, o), n), a += o.nodeSize;
    }
    return;
  }
  let o = 0,
    s = [],
    c = null;
  for (let l = 0;;) {
    let u, d;
    for (; o < i.length && i[o].to == a;) {
      let e = i[o++];
      e.widget && (u ? (d ||= [u]).push(e) : u = e);
    }
    if (u) {
      if (d) {
        d.sort(gyn);
        for (let e = 0; e < d.length; e++) n(d[e], l, !!c);
      } else n(u, l, !!c);
    }
    let f, p;
    if (c) p = -1, f = c, c = null;else if (l < e.childCount) p = l, f = e.child(l++);else break;
    for (let e = 0; e < s.length; e++) s[e].to <= a && s.splice(e--, 1);
    for (; o < i.length && i[o].from <= a && i[o].to > a;) s.push(i[o++]);
    let m = a + f.nodeSize;
    if (f.isText) {
      let e = m;
      o < i.length && i[o].from < e && (e = i[o].from);
      for (let t = 0; t < s.length; t++) s[t].to < e && (e = s[t].to);
      e < m && (c = f.cut(e - a), f = f.cut(0, e - a), m = e, p = -1);
    } else for (; o < i.length && i[o].to < m;) o++;
    let h = f.isInline && !f.isLeaf ? s.filter(e => !e.inline) : s.slice();
    r(f, h, t.forChild(a, f), p), a = m;
  }
}

function vyn(e) {
  if (e.nodeName == `UL` || e.nodeName == `OL`) {
    let t = e.style.cssText;
    e.style.cssText = t + `; list-style: square !important`, window.getComputedStyle(e).listStyle, e.style.cssText = t;
  }
}

function yyn(e, t, n, r) {
  for (let i = 0, a = 0; i < e.childCount && a <= r;) {
    let o = e.child(i++),
      s = a;
    if (a += o.nodeSize, !o.isText) continue;
    let c = o.text;
    for (; i < e.childCount;) {
      let t = e.child(i++);
      if (a += t.nodeSize, !t.isText) break;
      c += t.text;
    }
    if (a >= n) {
      if (a >= r && c.slice(r - t.length - s, r - s) == t) return r - t.length;
      let e = s < r ? c.lastIndexOf(t, r - s - 1) : -1;
      if (e >= 0 && e + t.length + s >= n) return s + e;
      if (n == r && c.length >= r + t.length - s && c.slice(r - s, r - s + t.length) == t) return r;
    }
  }
  return -1;
}

function byn(e, t, n, r, i) {
  let a = [];
  for (let o = 0, s = 0; o < e.length; o++) {
    let c = e[o],
      l = s,
      u = s += c.size;
    l >= n || u <= t ? a.push(c) : (l < t && a.push(c.slice(0, t - l, r)), i &&= (a.push(i), void 0), u > n && a.push(c.slice(n - l, c.size, r)));
  }
  return a;
}

function xyn(e, t = null) {
  let n = e.domSelectionRange(),
    r = e.state.doc;
  if (!n.focusNode) return null;
  let i = e.docView.nearestDesc(n.focusNode),
    a = i && i.size == 0,
    o = e.docView.posFromDOM(n.focusNode, n.focusOffset, 1);
  if (o < 0) return null;
  let s = r.resolve(o),
    c,
    l;
  if (az(n)) {
    for (c = o; i && !i.node;) i = i.parent;
    let e = i.node;
    if (i && e.isAtom && GR.isSelectable(e) && i.parent && !(e.isInline && gvn(n.focusNode, n.focusOffset, i.dom))) {
      let e = i.posBefore;
      l = new GR(o == e ? s : r.resolve(e));
    }
  } else {
    if (n instanceof e.dom.ownerDocument.defaultView.Selection && n.rangeCount > 1) {
      let t = o,
        i = o;
      for (let r = 0; r < n.rangeCount; r++) {
        let a = n.getRangeAt(r);
        t = Math.min(t, e.docView.posFromDOM(a.startContainer, a.startOffset, 1)), i = Math.max(i, e.docView.posFromDOM(a.endContainer, a.endOffset, -1));
      }
      if (t < 0) return null;
      [c, o] = i == e.state.selection.anchor ? [i, t] : [t, i], s = r.resolve(o);
    } else c = e.docView.posFromDOM(n.anchorNode, n.anchorOffset, 1);
    if (c < 0) return null;
  }
  let u = r.resolve(c);
  if (!l) {
    let n = t == `pointer` || e.state.selection.head < s.pos && !a ? 1 : -1;
    l = jyn(e, u, s, n);
  }
  return l;
}

function Syn(e) {
  return e.editable ? e.hasFocus() : Nyn(e) && document.activeElement && document.activeElement.contains(e.dom);
}

function jz(e, t = false) {
  let n = e.state.selection;
  if (kyn(e, n), !Syn(e)) return;
  let r = e.input.mouseDown;
  if (!t && fz && r) {
    let t = e.domSelectionRange(),
      n = e.domObserver.currentSelection;
    if (t.anchorNode && n.anchorNode && nz(t.anchorNode, t.anchorOffset, n.anchorNode, n.anchorOffset) && r.delaySelUpdate()) {
      e.domObserver.setCurSelection();
      return;
    }
  }
  if (e.domObserver.disconnectSelection(), e.cursorWrapper) Oyn(e);else {
    let {
        anchor: r,
        head: i
      } = n,
      a,
      o;
    Cyn && !(n instanceof WR) && (n.$from.parent.inlineContent || (a = wyn(e, n.from)), !n.empty && !n.$from.parent.inlineContent && (o = wyn(e, n.to))), e.docView.setSelection(r, i, e, t), Cyn && (a && Eyn(a), o && Eyn(o)), n.visible ? e.dom.classList.remove(`ProseMirror-hideselection`) : (e.dom.classList.add(`ProseMirror-hideselection`), `onselectionchange` in document && Dyn(e));
  }
  e.domObserver.setCurSelection(), e.domObserver.connectSelection();
}

var Cyn = pz || fz && wvn < 63;
function wyn(e, t) {
  let {
      node: n,
      offset: r
    } = e.docView.domFromPos(t, 0),
    i = r < n.childNodes.length ? n.childNodes[r] : null,
    a = r ? n.childNodes[r - 1] : null;
  if (pz && i && i.contentEditable == `false`) return Tyn(i);
  if ((!i || i.contentEditable == `false`) && (!a || a.contentEditable == `false`)) {
    if (i) return Tyn(i);
    if (a) return Tyn(a);
  }
}

function Tyn(e) {
  return e.contentEditable = `true`, pz && e.draggable && (e.draggable = false, e.wasDraggable = true), e;
}

function Eyn(e) {
  e.contentEditable = `false`, e.wasDraggable &&= (e.draggable = true, null);
}

function Dyn(e) {
  let t = e.dom.ownerDocument;
  t.removeEventListener(`selectionchange`, e.input.hideSelectionGuard);
  let n = e.domSelectionRange(),
    r = n.anchorNode,
    i = n.anchorOffset;
  t.addEventListener(`selectionchange`, e.input.hideSelectionGuard = () => {
    (n.anchorNode != r || n.anchorOffset != i) && (t.removeEventListener(`selectionchange`, e.input.hideSelectionGuard), setTimeout(() => {
      (!Syn(e) || e.state.selection.visible) && e.dom.classList.remove(`ProseMirror-hideselection`);
    }, 20));
  });
}

function Oyn(e) {
  let t = e.domSelection();
  if (!t) return;
  let n = e.cursorWrapper.dom,
    r = n.nodeName == `IMG`;
  r ? t.collapse(n.parentNode, $R(n) + 1) : t.collapse(n, 0), !r && !e.state.selection.visible && lz && uz <= 11 && (n.disabled = true, n.disabled = false);
}

function kyn(e, t) {
  if (t instanceof GR) {
    let n = e.docView.descAt(t.from);
    n != e.lastSelectedViewDesc && (Ayn(e), n && n.selectNode(), e.lastSelectedViewDesc = n);
  } else Ayn(e);
}

function Ayn(e) {
  e.lastSelectedViewDesc &&= (e.lastSelectedViewDesc.parent && e.lastSelectedViewDesc.deselectNode(), void 0);
}

function jyn(e, t, n, r) {
  return e.someProp(`createSelectionBetween`, r => r(e, t, n)) || WR.between(t, n, r);
}

function Myn(e) {
  return e.editable && !e.hasFocus() ? false : Nyn(e);
}

function Nyn(e) {
  let t = e.domSelectionRange();
  if (!t.anchorNode) return false;
  try {
    return e.dom.contains(t.anchorNode.nodeType == 3 ? t.anchorNode.parentNode : t.anchorNode) && (e.editable || e.dom.contains(t.focusNode.nodeType == 3 ? t.focusNode.parentNode : t.focusNode));
  } catch {
    return false;
  }
}

function Pyn(e) {
  let t = e.docView.domFromPos(e.state.selection.anchor, 0),
    n = e.domSelectionRange();
  return nz(t.node, t.offset, n.anchorNode, n.anchorOffset);
}

function Fyn(e, t) {
  let {
      $anchor: n,
      $head: r
    } = e.selection,
    i = t > 0 ? n.max(r) : n.min(r),
    a = i.parent.inlineContent ? i.depth ? e.doc.resolve(t > 0 ? i.after() : i.before()) : null : i;
  return a && UR.findFrom(a, t);
}

function Mz(e, t) {
  return e.dispatch(e.state.tr.setSelection(t).scrollIntoView()), true;
}

function Iyn(e, t, n) {
  let r = e.state.selection;
  if (r instanceof WR) {
    if (n.indexOf(`s`) > -1) {
      let {
          $head: n
        } = r,
        i = n.textOffset ? null : t < 0 ? n.nodeBefore : n.nodeAfter;
      if (!i || i.isText || !i.isLeaf) return false;
      let a = e.state.doc.resolve(n.pos + i.nodeSize * (t < 0 ? -1 : 1));
      return Mz(e, new WR(r.$anchor, a));
    }
    if (!r.empty) return false;
    if (e.endOfTextblock(t > 0 ? `forward` : `backward`)) {
      let n = Fyn(e.state, t);
      return n && n instanceof GR ? Mz(e, n) : false;
    }
    if (!(hz && n.indexOf(`m`) > -1)) {
      let n = r.$head,
        i = n.textOffset ? null : t < 0 ? n.nodeBefore : n.nodeAfter,
        a;
      if (!i || i.isText) return false;
      let o = t < 0 ? n.pos - i.nodeSize : n.pos;
      return i.isAtom || (a = e.docView.descAt(o)) && !a.contentDOM ? GR.isSelectable(i) ? Mz(e, new GR(t < 0 ? e.state.doc.resolve(n.pos - i.nodeSize) : n)) : _z ? Mz(e, new WR(e.state.doc.resolve(t < 0 ? o : o + i.nodeSize))) : false : false;
    }
  } else if (r instanceof GR && r.node.isInline) return Mz(e, new WR(t > 0 ? r.$to : r.$from));else {
    let n = Fyn(e.state, t);
    return n ? Mz(e, n) : false;
  }
}

function Nz(e) {
  return e.nodeType == 3 ? e.nodeValue.length : e.childNodes.length;
}

function Pz(e, t) {
  let n = e.pmViewDesc;
  return n && n.size == 0 && (t < 0 || e.nextSibling || e.nodeName != `BR`);
}

function Fz(e, t) {
  return t < 0 ? Lyn(e) : Ryn(e);
}

function Lyn(e) {
  let t = e.domSelectionRange(),
    n = t.focusNode,
    r = t.focusOffset;
  if (!n) return;
  let i,
    a,
    o = false;
  for (dz && n.nodeType == 1 && r < Nz(n) && Pz(n.childNodes[r], -1) && (o = true);;) if (r > 0) {
    if (n.nodeType != 1) break;
    {
      let e = n.childNodes[r - 1];
      if (Pz(e, -1)) i = n, a = --r;else if (e.nodeType == 3) n = e, r = n.nodeValue.length;else break;
    }
  } else if (zyn(n)) break;else {
    let t = n.previousSibling;
    for (; t && Pz(t, -1);) i = n.parentNode, a = $R(t), t = t.previousSibling;
    if (t) n = t, r = Nz(n);else {
      if (n = n.parentNode, n == e.dom) break;
      r = 0;
    }
  }
  o ? Hyn(e, n, r) : i && Hyn(e, i, a);
}

function Ryn(e) {
  let t = e.domSelectionRange(),
    n = t.focusNode,
    r = t.focusOffset;
  if (!n) return;
  let i = Nz(n),
    a,
    o;
  for (;;) if (r < i) {
    if (n.nodeType != 1) break;
    if (Pz(n.childNodes[r], 1)) a = n, o = ++r;else break;
  } else if (zyn(n)) break;else {
    let t = n.nextSibling;
    for (; t && Pz(t, 1);) a = t.parentNode, o = $R(t) + 1, t = t.nextSibling;
    if (t) n = t, r = 0, i = Nz(n);else {
      if (n = n.parentNode, n == e.dom) break;
      r = i = 0;
    }
  }
  a && Hyn(e, a, o);
}

function zyn(e) {
  let t = e.pmViewDesc;
  return t && t.node && t.node.isBlock;
}

function Byn(e, t) {
  for (; e && t == e.childNodes.length && !iz(e);) t = $R(e) + 1, e = e.parentNode;
  for (; e && t < e.childNodes.length;) {
    let n = e.childNodes[t];
    if (n.nodeType == 3) return n;
    if (n.nodeType == 1 && n.contentEditable == `false`) break;
    e = n, t = 0;
  }
}

function Vyn(e, t) {
  for (; e && !t && !iz(e);) t = $R(e), e = e.parentNode;
  for (; e && t;) {
    let n = e.childNodes[t - 1];
    if (n.nodeType == 3) return n;
    if (n.nodeType == 1 && n.contentEditable == `false`) break;
    e = n, t = e.childNodes.length;
  }
}

function Hyn(e, t, n) {
  if (t.nodeType != 3) {
    let e, r;
    (r = Byn(t, n)) ? (t = r, n = 0) : (e = Vyn(t, n)) && (t = e, n = e.nodeValue.length);
  }
  let r = e.domSelection();
  if (!r) return;
  if (az(r)) {
    let e = document.createRange();
    e.setEnd(t, n), e.setStart(t, n), r.removeAllRanges(), r.addRange(e);
  } else r.extend && r.extend(t, n);
  e.domObserver.setCurSelection();
  let {
    state: i
  } = e;
  setTimeout(() => {
    e.state == i && jz(e);
  }, 50);
}

function Uyn(e, t) {
  let n = e.state.doc.resolve(t);
  if (!(fz || Tvn) && n.parent.inlineContent) {
    let r = e.coordsAtPos(t);
    if (t > n.start()) {
      let n = e.coordsAtPos(t - 1),
        i = (n.top + n.bottom) / 2;
      if (i > r.top && i < r.bottom && Math.abs(n.left - r.left) > 1) return n.left < r.left ? `ltr` : `rtl`;
    }
    if (t < n.end()) {
      let n = e.coordsAtPos(t + 1),
        i = (n.top + n.bottom) / 2;
      if (i > r.top && i < r.bottom && Math.abs(n.left - r.left) > 1) return n.left > r.left ? `ltr` : `rtl`;
    }
  }
  return getComputedStyle(e.dom).direction == `rtl` ? `rtl` : `ltr`;
}

function Wyn(e, t, n) {
  let r = e.state.selection;
  if (r instanceof WR && !r.empty || n.indexOf(`s`) > -1 || hz && n.indexOf(`m`) > -1) return false;
  let {
    $from: i,
    $to: a
  } = r;
  if (!i.parent.inlineContent || e.endOfTextblock(t < 0 ? `up` : `down`)) {
    let n = Fyn(e.state, t);
    if (n && n instanceof GR) return Mz(e, n);
  }
  if (!i.parent.inlineContent) {
    let n = t < 0 ? i : a,
      o = r instanceof KR ? UR.near(n, t) : UR.findFrom(n, t);
    return o ? Mz(e, o) : false;
  }
  return false;
}

function Gyn(e, t) {
  if (!(e.state.selection instanceof WR)) return true;
  let {
    $head: n,
    $anchor: r,
    empty: i
  } = e.state.selection;
  if (!n.sameParent(r)) return true;
  if (!i) return false;
  if (e.endOfTextblock(t > 0 ? `forward` : `backward`)) return true;
  let a = !n.textOffset && (t < 0 ? n.nodeBefore : n.nodeAfter);
  if (a && !a.isText) {
    let r = e.state.tr;
    return t < 0 ? r.delete(n.pos - a.nodeSize, n.pos) : r.delete(n.pos, n.pos + a.nodeSize), e.dispatch(r), true;
  }
  return false;
}

function Kyn(e, t, n) {
  e.domObserver.stop(), t.contentEditable = n, e.domObserver.start();
}

function qyn(e) {
  if (!pz || e.state.selection.$head.parentOffset > 0) return false;
  let {
    focusNode: t,
    focusOffset: n
  } = e.domSelectionRange();
  if (t && t.nodeType == 1 && n == 0 && t.firstChild && t.firstChild.contentEditable == `false`) {
    let n = t.firstChild;
    Kyn(e, n, `true`), setTimeout(() => Kyn(e, n, `false`), 20);
  }
  return false;
}

function Jyn(e) {
  let t = ``;
  return e.ctrlKey && (t += `c`), e.metaKey && (t += `m`), e.altKey && (t += `a`), e.shiftKey && (t += `s`), t;
}

function Yyn(e, t) {
  let n = t.keyCode,
    r = Jyn(t);
  if (n == 8 || hz && n == 72 && r == `c`) return Gyn(e, -1) || Fz(e, -1);
  if (n == 46 && !t.shiftKey || hz && n == 68 && r == `c`) return Gyn(e, 1) || Fz(e, 1);
  if (n == 13 || n == 27) return true;
  if (n == 37 || hz && n == 66 && r == `c`) {
    let t = n == 37 ? Uyn(e, e.state.selection.from) == `ltr` ? -1 : 1 : -1;
    return Iyn(e, t, r) || Fz(e, t);
  }
  if (n == 39 || hz && n == 70 && r == `c`) {
    let t = n == 39 ? Uyn(e, e.state.selection.from) == `ltr` ? 1 : -1 : 1;
    return Iyn(e, t, r) || Fz(e, t);
  }
  return n == 38 || hz && n == 80 && r == `c` ? Wyn(e, -1, r) || Fz(e, -1) : n == 40 || hz && n == 78 && r == `c` ? qyn(e) || Wyn(e, 1, r) || Fz(e, 1) : !(r != (hz ? `m` : `c`) || n != 66 && n != 73 && n != 89 && n != 90);
}

function Xyn(e, t) {
  e.someProp(`transformCopied`, n => {
    t = n(t, e);
  });
  let n = [],
    {
      content: r,
      openStart: i,
      openEnd: a
    } = t;
  for (; i > 1 && a > 1 && r.childCount == 1 && r.firstChild.childCount == 1;) {
    i--, a--;
    let e = r.firstChild;
    n.push(e.type.name, e.attrs == e.type.defaultAttrs ? null : e.attrs), r = e.content;
  }
  let o = e.someProp(`clipboardSerializer`) || TR.fromSchema(e.state.schema),
    s = o2n(),
    c = s.createElement(`div`);
  c.appendChild(o.serializeFragment(r, {
    document: s
  }));
  let l = c.firstChild,
    u,
    d = 0;
  for (; l && l.nodeType == 1 && (u = a2n[l.nodeName.toLowerCase()]);) {
    for (let e = u.length - 1; e >= 0; e--) {
      let t = s.createElement(u[e]);
      for (; c.firstChild;) t.appendChild(c.firstChild);
      c.appendChild(t), d++;
    }
    l = c.firstChild;
  }
  return l && l.nodeType == 1 && l.setAttribute(`data-pm-slice`, `${i} ${a}${d ? ` -${d}` : ``} ${JSON.stringify(n)}`), {
    dom: c,
    text: e.someProp(`clipboardTextSerializer`, n => n(t, e)) || t.content.textBetween(0, t.content.size, `

`),
    slice: t
  };
}

function Zyn(e, t, n, r, i) {
  let a = i.parent.type.spec.code,
    o,
    s;
  if (!n && !t) return null;
  let c = !!t && (r || a || !n);
  if (c) {
    if (e.someProp(`transformPastedText`, n => {
      t = n(t, a || r, e);
    }), a) return s = new pR(cR.from(e.state.schema.text(t.replace(/\r\n?/g, `
`))), 0, 0), e.someProp(`transformPasted`, t => {
      s = t(s, e, true);
    }), s;
    let n = e.someProp(`clipboardTextParser`, n => n(t, i, r, e));
    if (n) s = n;else {
      let n = i.marks(),
        {
          schema: r
        } = e.state,
        a = TR.fromSchema(r);
      o = document.createElement(`div`), t.split(/(?:\r\n?|\n)+/).forEach(e => {
        let t = o.appendChild(document.createElement(`p`));
        e && t.appendChild(a.serializeNode(r.text(e, n)));
      });
    }
  } else e.someProp(`transformPastedHTML`, t => {
    n = t(n, e);
  }), o = l2n(n), _z && u2n(o);
  let l = o && o.querySelector(`[data-pm-slice]`),
    u = l && /^(\d+) (\d+)(?: -(\d+))? (.*)/.exec(l.getAttribute(`data-pm-slice`) || ``);
  if (u && u[3]) for (let e = +u[3]; e > 0; e--) {
    let e = o.firstChild;
    for (; e && e.nodeType != 1;) e = e.nextSibling;
    if (!e) break;
    o = e;
  }
  if (s ||= (e.someProp(`clipboardParser`) || e.someProp(`domParser`) || xR.fromSchema(e.state.schema)).parseSlice(o, {
    preserveWhitespace: !!(c || u),
    context: i,
    ruleFromNode(e) {
      return e.nodeName == `BR` && !e.nextSibling && e.parentNode && !Qyn.test(e.parentNode.nodeName) ? {
        ignore: true
      } : null;
    }
  }), u) s = d2n(i2n(s, +u[1], +u[2]), u[4]);else if (s = pR.maxOpen($yn(s.content, i), true), s.openStart || s.openEnd) {
    let e = 0,
      t = 0;
    for (let t = s.content.firstChild; e < s.openStart && !t.type.spec.isolating; e++, t = t.firstChild);
    for (let e = s.content.lastChild; t < s.openEnd && !e.type.spec.isolating; t++, e = e.lastChild);
    s = i2n(s, e, t);
  }
  return e.someProp(`transformPasted`, t => {
    s = t(s, e, c);
  }), s;
}

var Qyn = /^(a|abbr|acronym|b|cite|code|del|em|i|ins|kbd|label|output|q|ruby|s|samp|span|strong|sub|sup|time|u|tt|var)$/i;
function $yn(e, t) {
  if (e.childCount < 2) return e;
  for (let n = t.depth; n >= 0; n--) {
    let r = t.node(n).contentMatchAt(t.index(n)),
      i,
      a = [];
    if (e.forEach(e => {
      if (!a) return;
      let t = r.findWrapping(e.type),
        n;
      if (!t) return a = null;
      if (n = a.length && i.length && t2n(t, i, e, a[a.length - 1], 0)) a[a.length - 1] = n;else {
        a.length && (a[a.length - 1] = n2n(a[a.length - 1], i.length));
        let n = e2n(e, t);
        a.push(n), r = r.matchType(n.type), i = t;
      }
    }), a) return cR.from(a);
  }
  return e;
}

function e2n(e, t, n = 0) {
  for (let r = t.length - 1; r >= n; r--) e = t[r].create(null, cR.from(e));
  return e;
}

function t2n(e, t, n, r, i) {
  if (i < e.length && i < t.length && e[i] == t[i]) {
    let a = t2n(e, t, n, r.lastChild, i + 1);
    if (a) return r.copy(r.content.replaceChild(r.childCount - 1, a));
    if (r.contentMatchAt(r.childCount).matchType(i == e.length - 1 ? n.type : e[i + 1])) return r.copy(r.content.append(cR.from(e2n(n, e, i + 1))));
  }
}

function n2n(e, t) {
  if (t == 0) return e;
  let n = e.content.replaceChild(e.childCount - 1, n2n(e.lastChild, t - 1)),
    r = e.contentMatchAt(e.childCount).fillBefore(cR.empty, true);
  return e.copy(n.append(r));
}

function r2n(e, t, n, r, i, a) {
  let o = t < 0 ? e.firstChild : e.lastChild,
    s = o.content;
  return e.childCount > 1 && (a = 0), i < r - 1 && (s = r2n(s, t, n, r, i + 1, a)), i >= n && (s = t < 0 ? o.contentMatchAt(0).fillBefore(s, a <= i).append(s) : s.append(o.contentMatchAt(o.childCount).fillBefore(cR.empty, true))), e.replaceChild(t < 0 ? 0 : e.childCount - 1, o.copy(s));
}

function i2n(e, t, n) {
  return t < e.openStart && (e = new pR(r2n(e.content, -1, t, e.openStart, 0, e.openEnd), t, e.openEnd)), n < e.openEnd && (e = new pR(r2n(e.content, 1, n, e.openEnd, 0, 0), e.openStart, n)), e;
}

var a2n = {
  thead: [`table`],
  tbody: [`table`],
  tfoot: [`table`],
  caption: [`table`],
  colgroup: [`table`],
  col: [`table`, `colgroup`],
  tr: [`table`, `tbody`],
  td: [`table`, `tbody`, `tr`],
  th: [`table`, `tbody`, `tr`]
};
function o2n() {
  return document.implementation.createHTMLDocument(`title`);
}

var s2n = null;
function c2n(e) {
  let t = window.trustedTypes;
  return t ? (s2n ||= t.defaultPolicy || t.createPolicy(`ProseMirrorClipboard`, {
    createHTML: e => e
  }), s2n.createHTML(e)) : e;
}

function l2n(e) {
  let t = /^(\s*<meta [^>]*>)*/.exec(e);
  t && (e = e.slice(t[0].length));
  let n = o2n(),
    r = n.body,
    i = /<([a-z][^>\s]+)/i.exec(e),
    a;
  if ((a = i && a2n[i[1].toLowerCase()]) && (e = a.map(e => `<` + e + `>`).join(``) + e + a.map(e => `</` + e + `>`).reverse().join(``)), r.innerHTML = c2n(e), a) for (let e = 0; e < a.length; e++) r = r.querySelector(a[e]) || r;
  for (let e = 0; e < n.styleSheets.length; e++) {
    let t = n.styleSheets[e];
    for (let e = 0; e < t.rules.length; e++) {
      let n = t.rules[e];
      if (n instanceof CSSStyleRule) {
        let e = r.querySelectorAll(n.selectorText);
        for (let t = 0; t < e.length; t++) e[t].style.cssText += n.style.cssText;
      }
    }
  }
  return r;
}

function u2n(e) {
  let t = e.querySelectorAll(fz ? `span:not([class]):not([style])` : `span.Apple-converted-space`);
  for (let n = 0; n < t.length; n++) {
    let r = t[n];
    r.childNodes.length == 1 && r.textContent == `\xA0` && r.parentNode && r.parentNode.replaceChild(e.ownerDocument.createTextNode(` `), r);
  }
}

function d2n(e, t) {
  if (!e.size) return e;
  let n = e.content.firstChild.type.schema,
    r;
  try {
    r = JSON.parse(t);
  } catch {
    return e;
  }
  let {
    content: i,
    openStart: a,
    openEnd: o
  } = e;
  for (let e = r.length - 2; e >= 0; e -= 2) {
    let t = n.nodes[r[e]];
    if (!t || t.hasRequiredAttrs()) break;
    i = cR.from(t.create(r[e + 1], i)), a++, o++;
  }
  return new pR(i, a, o);
}

var Iz = {};
var Lz = {};
var f2n = {
  touchstart: true,
  touchmove: true
};
var p2n = class {
  constructor() {
    this.shiftKey = false, this.mouseDown = null, this.lastKeyCode = null, this.lastKeyCodeTime = 0, this.lastClick = {
      time: 0,
      x: 0,
      y: 0,
      type: ``,
      button: 0
    }, this.lastSelectionOrigin = null, this.lastSelectionTime = 0, this.lastIOSEnter = 0, this.lastIOSEnterFallbackTimeout = -1, this.lastFocus = 0, this.lastTouch = 0, this.lastChromeDelete = 0, this.composing = false, this.compositionNode = null, this.composingTimeout = -1, this.compositionNodes = [], this.compositionEndedAt = -2e8, this.compositionID = 1, this.badSafariComposition = false, this.compositionPendingChanges = 0, this.domChangeCount = 0, this.eventHandlers = Object.create(null), this.hideSelectionGuard = null;
  }
};
function m2n(e) {
  for (let t in Iz) {
    let n = Iz[t];
    e.dom.addEventListener(t, e.input.eventHandlers[t] = t => {
      v2n(e, t) && !_2n(e, t) && (e.editable || !(t.type in Lz)) && n(e, t);
    }, f2n[t] ? {
      passive: true
    } : void 0);
  }
  pz && e.dom.addEventListener(`input`, () => null), g2n(e);
}

function Rz(e, t) {
  e.input.lastSelectionOrigin = t, e.input.lastSelectionTime = Date.now();
}

function h2n(e) {
  e.input.mouseDown && e.input.mouseDown.done(), e.domObserver.stop();
  for (let t in e.input.eventHandlers) e.dom.removeEventListener(t, e.input.eventHandlers[t]);
  clearTimeout(e.input.composingTimeout), clearTimeout(e.input.lastIOSEnterFallbackTimeout);
}

function g2n(e) {
  e.someProp(`handleDOMEvents`, t => {
    for (let n in t) e.input.eventHandlers[n] || e.dom.addEventListener(n, e.input.eventHandlers[n] = t => _2n(e, t));
  });
}

function _2n(e, t) {
  return e.someProp(`handleDOMEvents`, n => {
    let r = n[t.type];
    return r ? r(e, t) || t.defaultPrevented : false;
  });
}

function v2n(e, t) {
  if (!t.bubbles) return true;
  if (t.defaultPrevented) return false;
  for (let n = t.target; n != e.dom; n = n.parentNode) if (!n || n.nodeType == 11 || n.pmViewDesc && n.pmViewDesc.stopEvent(t)) return false;
  return true;
}

function y2n(e, t) {
  !_2n(e, t) && Iz[t.type] && (e.editable || !(t.type in Lz)) && Iz[t.type](e, t);
}

Lz.keydown = (e, t) => {
  let n = t;
  if (e.input.shiftKey = n.keyCode == 16 || n.shiftKey, !P2n(e) && (e.input.lastKeyCode = n.keyCode, e.input.lastKeyCodeTime = Date.now(), !(gz && fz && n.keyCode == 13))) {
    if (n.keyCode != 229 && e.domObserver.forceFlush(), mz && n.keyCode == 13 && !n.ctrlKey && !n.altKey && !n.metaKey) {
      let t = Date.now();
      e.input.lastIOSEnter = t, e.input.lastIOSEnterFallbackTimeout = setTimeout(() => {
        e.input.lastIOSEnter == t && (e.someProp(`handleKeyDown`, t => t(e, oz(13, `Enter`))), e.input.lastIOSEnter = 0);
      }, 200);
    } else e.someProp(`handleKeyDown`, t => t(e, n)) || Yyn(e, n) ? n.preventDefault() : Rz(e, `key`);
  }
}, Lz.keyup = (e, t) => {
  t.keyCode == 16 && (e.input.shiftKey = false);
}, Lz.keypress = (e, t) => {
  let n = t;
  if (P2n(e) || !n.charCode || n.ctrlKey && !n.altKey || hz && n.metaKey) return;
  if (e.someProp(`handleKeyPress`, t => t(e, n))) {
    n.preventDefault();
    return;
  }
  let r = e.state.selection;
  if (!(r instanceof WR) || !r.$from.sameParent(r.$to)) {
    let t = String.fromCharCode(n.charCode),
      i = () => e.state.tr.insertText(t).scrollIntoView();
    !/[\r\n]/.test(t) && !e.someProp(`handleTextInput`, n => n(e, r.$from.pos, r.$to.pos, t, i)) && e.dispatch(i()), n.preventDefault();
  }
};
function zz(e) {
  return {
    left: e.clientX,
    top: e.clientY
  };
}

function b2n(e, t) {
  let n = t.x - e.clientX,
    r = t.y - e.clientY;
  return n * n + r * r < 100;
}

function x2n(e, t, n, r, i) {
  if (r == -1) return false;
  let a = e.state.doc.resolve(r);
  for (let r = a.depth + 1; r > 0; r--) if (e.someProp(t, t => r > a.depth ? t(e, n, a.nodeAfter, a.before(r), i, true) : t(e, n, a.node(r), a.before(r), i, false))) return true;
  return false;
}

function Bz(e, t, n) {
  if (e.focused || e.focus(), e.state.selection.eq(t)) return;
  let r = e.state.tr.setSelection(t);
  n == `pointer` && r.setMeta(`pointer`, true), e.dispatch(r);
}

function S2n(e, t) {
  if (t == -1) return false;
  let n = e.state.doc.resolve(t),
    r = n.nodeAfter;
  return r && r.isAtom && GR.isSelectable(r) ? (Bz(e, new GR(n), `pointer`), true) : false;
}

function C2n(e, t) {
  if (t == -1) return false;
  let n = e.state.selection,
    r,
    i;
  n instanceof GR && (r = n.node);
  let a = e.state.doc.resolve(t);
  for (let e = a.depth + 1; e > 0; e--) {
    let t = e > a.depth ? a.nodeAfter : a.node(e);
    if (GR.isSelectable(t)) {
      i = r && n.$from.depth > 0 && e >= n.$from.depth && a.before(n.$from.depth + 1) == n.$from.pos ? a.before(n.$from.depth) : a.before(e);
      break;
    }
  }
  return i != null && (Bz(e, GR.create(e.state.doc, i), `pointer`), true);
}

function w2n(e, t, n, r, i) {
  return x2n(e, `handleClickOn`, t, n, r) || e.someProp(`handleClick`, n => n(e, t, r)) || (i ? C2n(e, n) : S2n(e, n));
}

function T2n(e, t, n, r) {
  return x2n(e, `handleDoubleClickOn`, t, n, r) || e.someProp(`handleDoubleClick`, n => n(e, t, r));
}

function E2n(e, t, n, r) {
  return x2n(e, `handleTripleClickOn`, t, n, r) || e.someProp(`handleTripleClick`, n => n(e, t, r)) || D2n(e, n, r);
}

function D2n(e, t, n) {
  if (n.button != 0) return false;
  let r = O2n(e, t, true),
    i = e.state.doc;
  return r ? (Bz(e, r, `pointer`), r instanceof WR && i.eq(e.state.doc) && (e.input.mouseDown = new N2n(e, r)), true) : false;
}

function O2n(e, t, n) {
  let r = e.state.doc;
  if (t == -1) return r.inlineContent ? WR.create(r, 0, r.content.size) : null;
  let i = r.resolve(t);
  for (let e = i.depth + 1; e > 0; e--) {
    let t = e > i.depth ? i.nodeAfter : i.node(e),
      a = i.before(e);
    if (t.inlineContent) return WR.create(r, a + 1, a + 1 + t.content.size);
    if (n && GR.isSelectable(t)) return GR.create(r, a);
  }
  return null;
}

function k2n(e) {
  return Vz(e);
}

var A2n = hz ? `metaKey` : `ctrlKey`;
Iz.mousedown = (e, t) => {
  let n = t;
  e.input.shiftKey = n.shiftKey;
  let r = k2n(e),
    i = Date.now(),
    a = `singleClick`;
  i - e.input.lastClick.time < 500 && b2n(n, e.input.lastClick) && !n[A2n] && e.input.lastClick.button == n.button && (e.input.lastClick.type == `singleClick` ? a = `doubleClick` : e.input.lastClick.type == `doubleClick` && (a = `tripleClick`)), e.input.lastClick = {
    time: i,
    x: n.clientX,
    y: n.clientY,
    type: a,
    button: n.button
  }, e.input.mouseDown && e.input.mouseDown.done();
  let o = e.posAtCoords(zz(n));
  o && (a == `singleClick` ? e.input.mouseDown = new M2n(e, o, n, !!r) : (a == `doubleClick` ? T2n : E2n)(e, o.pos, o.inside, n) ? n.preventDefault() : Rz(e, `pointer`));
};
var j2n = class {
  constructor(e) {
    this.view = e, this.mightDrag = null, e.root.addEventListener(`mouseup`, this.up = this.up.bind(this)), e.root.addEventListener(`mousemove`, this.move = this.move.bind(this));
  }
  up(e) {
    this.done();
  }
  move(e) {
    e.buttons == 0 && this.done();
  }
  done() {
    this.view.root.removeEventListener(`mouseup`, this.up), this.view.root.removeEventListener(`mousemove`, this.move), this.view.input.mouseDown == this && (this.view.input.mouseDown = null);
  }
  delaySelUpdate() {
    return false;
  }
};
var M2n = class extends j2n {
  constructor(e, t, n, r) {
    super(e), this.pos = t, this.event = n, this.flushed = r, this.delayedSelectionSync = false, this.startDoc = e.state.doc, this.selectNode = !!n[A2n], this.allowDefault = n.shiftKey;
    let i, a;
    if (t.inside > -1) i = e.state.doc.nodeAt(t.inside), a = t.inside;else {
      let n = e.state.doc.resolve(t.pos);
      i = n.parent, a = n.depth ? n.before() : 0;
    }
    let o = r ? null : n.target,
      s = o ? e.docView.nearestDesc(o, true) : null;
    this.target = s && s.nodeDOM.nodeType == 1 ? s.nodeDOM : null;
    let {
      selection: c
    } = e.state;
    n.button == 0 && (i.type.spec.draggable && i.type.spec.selectable !== false || c instanceof GR && c.from <= a && c.to > a) && (this.mightDrag = {
      node: i,
      pos: a,
      addAttr: !(!this.target || this.target.draggable),
      setUneditable: !!(this.target && dz && !this.target.hasAttribute(`contentEditable`))
    }), this.target && this.mightDrag && (this.mightDrag.addAttr || this.mightDrag.setUneditable) && (this.view.domObserver.stop(), this.mightDrag.addAttr && (this.target.draggable = true), this.mightDrag.setUneditable && setTimeout(() => {
      this.view.input.mouseDown == this && this.target.setAttribute(`contentEditable`, `false`);
    }, 20), this.view.domObserver.start()), Rz(e, `pointer`);
  }
  done() {
    super.done(), this.mightDrag && this.target && (this.view.domObserver.stop(), this.mightDrag.addAttr && this.target.removeAttribute(`draggable`), this.mightDrag.setUneditable && this.target.removeAttribute(`contentEditable`), this.view.domObserver.start()), this.delayedSelectionSync && setTimeout(() => {
      this.view.isDestroyed || jz(this.view);
    });
  }
  up(e) {
    if (this.done(), !this.view.dom.contains(e.target)) return;
    let t = this.pos;
    this.view.state.doc != this.startDoc && (t = this.view.posAtCoords(zz(e))), this.updateAllowDefault(e), this.allowDefault || !t ? Rz(this.view, `pointer`) : w2n(this.view, t.pos, t.inside, e, this.selectNode) ? e.preventDefault() : e.button == 0 && (this.flushed || pz && this.mightDrag && !this.mightDrag.node.isAtom || fz && !this.view.state.selection.visible && Math.min(Math.abs(t.pos - this.view.state.selection.from), Math.abs(t.pos - this.view.state.selection.to)) <= 2) ? (Bz(this.view, UR.near(this.view.state.doc.resolve(t.pos)), `pointer`), e.preventDefault()) : Rz(this.view, `pointer`);
  }
  move(e) {
    this.updateAllowDefault(e), Rz(this.view, `pointer`), super.move(e);
  }
  updateAllowDefault(e) {
    !this.allowDefault && (Math.abs(this.event.x - e.clientX) > 4 || Math.abs(this.event.y - e.clientY) > 4) && (this.allowDefault = true);
  }
  delaySelUpdate() {
    return this.allowDefault ? (this.delayedSelectionSync = true, true) : false;
  }
};
var N2n = class extends j2n {
  constructor(e, t) {
    super(e), this.startSelection = t, this.startDoc = e.state.doc;
  }
  move(e) {
    if (e.buttons == 0 || this.view.isDestroyed || !this.view.state.doc.eq(this.startDoc)) {
      this.done();
      return;
    }
    e.preventDefault(), Rz(this.view, `pointer`);
    let t = this.view.posAtCoords(zz(e)),
      n = t && O2n(this.view, t.inside, false);
    if (!n) return;
    let {
        doc: r
      } = this.view.state,
      i = this.startSelection,
      [a, o] = n.from < i.from ? [i.to, n.from] : [i.from, n.to];
    Bz(this.view, WR.create(r, a, o), `pointer`);
  }
};
Iz.touchstart = e => {
  e.input.lastTouch = Date.now(), k2n(e), Rz(e, `pointer`);
}, Iz.touchmove = e => {
  e.input.lastTouch = Date.now(), Rz(e, `pointer`);
}, Iz.contextmenu = e => k2n(e);
function P2n(e, t) {
  return e.composing ? true : pz && Math.abs(Date.now() - e.input.compositionEndedAt) < 500 ? (e.input.compositionEndedAt = -2e8, true) : false;
}

var F2n = gz ? 5e3 : -1;
Lz.compositionstart = Lz.compositionupdate = e => {
  if (!e.composing) {
    e.domObserver.flush();
    let {
        state: t
      } = e,
      n = t.selection.$to;
    if (t.selection instanceof WR && (t.storedMarks || !n.textOffset && n.parentOffset && n.nodeBefore.marks.some(e => e.type.spec.inclusive === false) || fz && Tvn && I2n(e))) e.markCursor = e.state.storedMarks || n.marks(), Vz(e, true), e.markCursor = null;else if (Vz(e, !t.selection.empty), dz && t.selection.empty && n.parentOffset && !n.textOffset && n.nodeBefore.marks.length) {
      let t = e.domSelectionRange();
      for (let n = t.focusNode, r = t.focusOffset; n && n.nodeType == 1 && r != 0;) {
        let t = r < 0 ? n.lastChild : n.childNodes[r - 1];
        if (!t) break;
        if (t.nodeType == 3) {
          let n = e.domSelection();
          n && n.collapse(t, t.nodeValue.length);
          break;
        }
        n = t, r = -1;
      }
    }
    e.input.composing = true;
  }
  L2n(e, F2n);
};
function I2n(e) {
  let {
    focusNode: t,
    focusOffset: n
  } = e.domSelectionRange();
  if (!t || t.nodeType != 1 || n >= t.childNodes.length) return false;
  let r = t.childNodes[n];
  return r.nodeType == 1 && r.contentEditable == `false`;
}

Lz.compositionend = (e, t) => {
  e.composing && (e.input.composing = false, e.input.compositionEndedAt = Date.now(), e.input.compositionPendingChanges = e.domObserver.pendingRecords().length ? e.input.compositionID : 0, e.input.compositionNode = null, e.input.badSafariComposition ? e.domObserver.forceFlush() : e.input.compositionPendingChanges && Promise.resolve().then(() => e.domObserver.flush()), e.input.compositionID++, L2n(e, 20));
};
function L2n(e, t) {
  clearTimeout(e.input.composingTimeout), t > -1 && (e.input.composingTimeout = setTimeout(() => Vz(e), t));
}

function R2n(e) {
  for (e.composing && (e.input.composing = false, e.input.compositionEndedAt = Date.now()); e.input.compositionNodes.length > 0;) e.input.compositionNodes.pop().markParentsDirty();
}

function z2n(e) {
  let t = e.domSelectionRange();
  if (!t.focusNode) return null;
  let n = mvn(t.focusNode, t.focusOffset),
    r = hvn(t.focusNode, t.focusOffset);
  if (n && r && n != r) {
    let t = r.pmViewDesc,
      i = e.domObserver.lastChangedTextNode;
    if (n == i || r == i) return i;
    if (!t || !t.isText(r.nodeValue)) return r;
    if (e.input.compositionNode == r) {
      let e = n.pmViewDesc;
      if (e && e.isText(n.nodeValue)) return r;
    }
  }
  return n || r;
}

function Vz(e, t = false) {
  if (!(gz && e.domObserver.flushingSoon >= 0)) {
    if (e.domObserver.forceFlush(), R2n(e), t || e.docView && e.docView.dirty) {
      let n = xyn(e),
        r = e.state.selection;
      return n && !n.eq(r) ? e.dispatch(e.state.tr.setSelection(n)) : (e.markCursor || t) && !r.$from.node(r.$from.sharedDepth(r.to)).inlineContent ? e.dispatch(e.state.tr.deleteSelection()) : e.updateState(e.state), true;
    }
    return false;
  }
}

function B2n(e, t) {
  if (!e.dom.parentNode) return;
  let n = e.dom.parentNode.appendChild(document.createElement(`div`));
  n.appendChild(t), n.style.cssText = `position: fixed; left: -10000px; top: 10px`;
  let r = getSelection(),
    i = document.createRange();
  i.selectNodeContents(t), e.dom.blur(), r.removeAllRanges(), r.addRange(i), setTimeout(() => {
    n.parentNode && n.parentNode.removeChild(n), e.focus();
  }, 50);
}

var Hz = lz && uz < 15 || mz && Evn < 604;
Iz.copy = Lz.cut = (e, t) => {
  let n = t,
    r = e.state.selection,
    i = n.type == `cut`;
  if (r.empty) return;
  let a = Hz ? null : n.clipboardData,
    {
      dom: o,
      text: s
    } = Xyn(e, r.content());
  a ? (n.preventDefault(), a.clearData(), a.setData(`text/html`, o.innerHTML), a.setData(`text/plain`, s)) : B2n(e, o), i && e.dispatch(e.state.tr.deleteSelection().scrollIntoView().setMeta(`uiEvent`, `cut`));
};
function V2n(e) {
  return e.openStart == 0 && e.openEnd == 0 && e.content.childCount == 1 ? e.content.firstChild : null;
}

function H2n(e, t) {
  if (!e.dom.parentNode) return;
  let n = e.input.shiftKey || e.state.selection.$from.parent.type.spec.code,
    r = e.dom.parentNode.appendChild(document.createElement(n ? `textarea` : `div`));
  n || (r.contentEditable = `true`), r.style.cssText = `position: fixed; left: -10000px; top: 10px`, r.focus();
  let i = e.input.shiftKey && e.input.lastKeyCode != 45;
  setTimeout(() => {
    e.focus(), r.parentNode && r.parentNode.removeChild(r), n ? Uz(e, r.value, null, i, t) : Uz(e, r.textContent, r.innerHTML, i, t);
  }, 50);
}

function Uz(e, t, n, r, i) {
  let a = Zyn(e, t, n, r, e.state.selection.$from);
  if (e.someProp(`handlePaste`, t => t(e, i, a || pR.empty))) return true;
  if (!a) return false;
  let o = V2n(a),
    s = o ? e.state.tr.replaceSelectionWith(o, r) : e.state.tr.replaceSelection(a);
  return e.dispatch(s.scrollIntoView().setMeta(`paste`, true).setMeta(`uiEvent`, `paste`)), true;
}

function U2n(e) {
  let t = e.getData(`text/plain`) || e.getData(`Text`);
  if (t) return t;
  let n = e.getData(`text/uri-list`);
  return n ? n.replace(/\r?\n/g, ` `) : ``;
}

Lz.paste = (e, t) => {
  let n = t;
  if (e.composing && !gz) return;
  let r = Hz ? null : n.clipboardData,
    i = e.input.shiftKey && e.input.lastKeyCode != 45;
  r && Uz(e, U2n(r), r.getData(`text/html`), i, n) ? n.preventDefault() : H2n(e, n);
};
var W2n = class {
  constructor(e, t, n) {
    this.slice = e, this.move = t, this.node = n;
  }
};
var G2n = hz ? `altKey` : `ctrlKey`;
function K2n(e, t) {
  let n;
  return e.someProp(`dragCopies`, e => {
    n ||= e(t);
  }), n == null ? !t[G2n] : !n;
}

Iz.dragstart = (e, t) => {
  let n = t,
    r = e.input.mouseDown;
  if (r && r.done(), !n.dataTransfer) return;
  let i = e.state.selection,
    a = i.empty ? null : e.posAtCoords(zz(n)),
    o;
  if (!(a && a.pos >= i.from && a.pos <= (i instanceof GR ? i.to - 1 : i.to))) {
    if (r && r.mightDrag) o = GR.create(e.state.doc, r.mightDrag.pos);else if (n.target && n.target.nodeType == 1) {
      let t = e.docView.nearestDesc(n.target, true);
      t && t.node.type.spec.draggable && t != e.docView && (o = GR.create(e.state.doc, t.posBefore));
    }
  }
  let {
    dom: s,
    text: c,
    slice: l
  } = Xyn(e, (o || e.state.selection).content());
  (!n.dataTransfer.files.length || !fz || wvn > 120) && n.dataTransfer.clearData(), n.dataTransfer.setData(Hz ? `Text` : `text/html`, s.innerHTML), n.dataTransfer.effectAllowed = `copyMove`, Hz || n.dataTransfer.setData(`text/plain`, c), e.dragging = new W2n(l, K2n(e, n), o);
}, Iz.dragend = e => {
  let t = e.dragging;
  window.setTimeout(() => {
    e.dragging == t && (e.dragging = null);
  }, 50);
}, Lz.dragover = Lz.dragenter = (e, t) => t.preventDefault(), Lz.drop = (e, t) => {
  try {
    q2n(e, t, e.dragging);
  } finally {
    e.dragging = null;
  }
};
function q2n(e, t, n) {
  if (!t.dataTransfer) return;
  let r = e.posAtCoords(zz(t));
  if (!r) return;
  let i = e.state.doc.resolve(r.pos),
    a = n && n.slice;
  a ? e.someProp(`transformPasted`, t => {
    a = t(a, e, false);
  }) : a = Zyn(e, U2n(t.dataTransfer), Hz ? null : t.dataTransfer.getData(`text/html`), false, i);
  let o = !!(n && K2n(e, t));
  if (e.someProp(`handleDrop`, n => n(e, t, a || pR.empty, o))) {
    t.preventDefault();
    return;
  }
  if (!a) return;
  t.preventDefault();
  let s = a ? V1n(e.state.doc, i.pos, a) : i.pos;
  s ??= i.pos;
  let c = e.state.tr;
  if (o) {
    let {
      node: e
    } = n;
    e ? e.replace(c) : c.deleteSelection();
  }
  let l = c.mapping.map(s),
    u = a.openStart == 0 && a.openEnd == 0 && a.content.childCount == 1,
    d = c.doc;
  if (u ? c.replaceRangeWith(l, l, a.content.firstChild) : c.replaceRange(l, l, a), c.doc.eq(d)) return;
  let f = c.doc.resolve(l);
  if (u && GR.isSelectable(a.content.firstChild) && f.nodeAfter && f.nodeAfter.sameMarkup(a.content.firstChild)) c.setSelection(new GR(f));else {
    let t = c.mapping.map(s);
    c.mapping.maps[c.mapping.maps.length - 1].forEach((e, n, r, i) => t = i), c.setSelection(jyn(e, f, c.doc.resolve(t)));
  }
  e.focus(), e.dispatch(c.setMeta(`uiEvent`, `drop`));
}

Iz.focus = e => {
  e.input.lastFocus = Date.now(), e.focused || (e.domObserver.stop(), e.dom.classList.add(`ProseMirror-focused`), e.domObserver.start(), e.focused = true, setTimeout(() => {
    e.docView && e.hasFocus() && !e.domObserver.currentSelection.eq(e.domSelectionRange()) && jz(e);
  }, 20));
}, Iz.blur = (e, t) => {
  let n = t;
  e.focused &&= (e.domObserver.stop(), e.dom.classList.remove(`ProseMirror-focused`), e.domObserver.start(), n.relatedTarget && e.dom.contains(n.relatedTarget) && e.domObserver.currentSelection.clear(), false);
}, Iz.beforeinput = (e, t) => {
  if (gz && t.inputType == `deleteContentBackward`) {
    e.domObserver.flushSoon();
    let {
      domChangeCount: t
    } = e.input;
    setTimeout(() => {
      if (e.input.domChangeCount != t || (e.dom.blur(), e.focus(), e.someProp(`handleKeyDown`, t => t(e, oz(8, `Backspace`))))) return;
      let {
        $cursor: n
      } = e.state.selection;
      n && n.pos > 0 && e.dispatch(e.state.tr.delete(n.pos - 1, n.pos).scrollIntoView());
    }, 50);
  }
};
for (let e in Lz) Iz[e] = Lz[e];
function Wz(e, t) {
  if (e == t) return true;
  for (let n in e) if (e[n] !== t[n]) return false;
  for (let n in t) if (!(n in e)) return false;
  return true;
}

var J2n = class e {
  constructor(e, t) {
    this.toDOM = e, this.spec = t || Jz, this.side = this.spec.side || 0;
  }
  map(e, t, n, r) {
    let {
      pos: i,
      deleted: a
    } = e.mapResult(t.from + r, this.side < 0 ? -1 : 1);
    return a ? null : new Kz(i - n, i - n, this);
  }
  valid() {
    return true;
  }
  eq(t) {
    return this == t || t instanceof e && (this.spec.key && this.spec.key == t.spec.key || this.toDOM == t.toDOM && Wz(this.spec, t.spec));
  }
  destroy(e) {
    this.spec.destroy && this.spec.destroy(e);
  }
};
var Gz = class e {
  constructor(e, t) {
    this.attrs = e, this.spec = t || Jz;
  }
  map(e, t, n, r) {
    let i = e.map(t.from + r, this.spec.inclusiveStart ? -1 : 1) - n,
      a = e.map(t.to + r, this.spec.inclusiveEnd ? 1 : -1) - n;
    return i >= a ? null : new Kz(i, a, this);
  }
  valid(e, t) {
    return t.from < t.to;
  }
  eq(t) {
    return this == t || t instanceof e && Wz(this.attrs, t.attrs) && Wz(this.spec, t.spec);
  }
  static is(t) {
    return t.type instanceof e;
  }
  destroy() {}
};
var Y2n = class e {
  constructor(e, t) {
    this.attrs = e, this.spec = t || Jz;
  }
  map(e, t, n, r) {
    let i = e.mapResult(t.from + r, 1);
    if (i.deleted) return null;
    let a = e.mapResult(t.to + r, -1);
    return a.deleted || a.pos <= i.pos ? null : new Kz(i.pos - n, a.pos - n, this);
  }
  valid(e, t) {
    let {
        index: n,
        offset: r
      } = e.content.findIndex(t.from),
      i;
    return r == t.from && !(i = e.child(n)).isText && r + i.nodeSize == t.to;
  }
  eq(t) {
    return this == t || t instanceof e && Wz(this.attrs, t.attrs) && Wz(this.spec, t.spec);
  }
  destroy() {}
};
var Kz = class e {
  constructor(e, t, n) {
    this.from = e, this.to = t, this.type = n;
  }
  copy(t, n) {
    return new e(t, n, this.type);
  }
  eq(e, t = 0) {
    return this.type.eq(e.type) && this.from + t == e.from && this.to + t == e.to;
  }
  map(e, t, n) {
    return this.type.map(e, this, t, n);
  }
  static widget(t, n, r) {
    return new e(t, t, new J2n(n, r));
  }
  static inline(t, n, r, i) {
    return new e(t, n, new Gz(r, i));
  }
  static node(t, n, r, i) {
    return new e(t, n, new Y2n(r, i));
  }
  get spec() {
    return this.type.spec;
  }
  get inline() {
    return this.type instanceof Gz;
  }
  get widget() {
    return this.type instanceof J2n;
  }
};
var qz = [];
var Jz = {};
var Yz = class e {
  constructor(e, t) {
    this.local = e.length ? e : qz, this.children = t.length ? t : qz;
  }
  static create(e, t) {
    return t.length ? Zz(t, e, 0, Jz) : Xz;
  }
  find(e, t, n) {
    let r = [];
    return this.findInner(e ?? 0, t ?? 1e9, r, 0, n), r;
  }
  findInner(e, t, n, r, i) {
    for (let a = 0; a < this.local.length; a++) {
      let o = this.local[a];
      o.from <= t && o.to >= e && (!i || i(o.spec)) && n.push(o.copy(o.from + r, o.to + r));
    }
    for (let a = 0; a < this.children.length; a += 3) if (this.children[a] < t && this.children[a + 1] > e) {
      let o = this.children[a] + 1;
      this.children[a + 2].findInner(e - o, t - o, n, r + o, i);
    }
  }
  map(e, t, n) {
    return this == Xz || e.maps.length == 0 ? this : this.mapInner(e, t, 0, 0, n || Jz);
  }
  mapInner(t, n, r, i, a) {
    let o;
    for (let e = 0; e < this.local.length; e++) {
      let s = this.local[e].map(t, r, i);
      s && s.type.valid(n, s) ? (o ||= []).push(s) : a.onRemove && a.onRemove(this.local[e].spec);
    }
    return this.children.length ? Z2n(this.children, o || [], t, n, r, i, a) : o ? new e(o.sort(Qz), qz) : Xz;
  }
  add(t, n) {
    return n.length ? this == Xz ? e.create(t, n) : this.addInner(t, n, 0) : this;
  }
  addInner(t, n, r) {
    let i,
      a = 0;
    t.forEach((e, t) => {
      let o = t + r,
        s;
      if (s = e4n(n, e, o)) {
        for (i ||= this.children.slice(); a < i.length && i[a] < t;) a += 3;
        i[a] == t ? i[a + 2] = i[a + 2].addInner(e, s, o + 1) : i.splice(a, 0, t, t + e.nodeSize, Zz(s, e, o + 1, Jz)), a += 3;
      }
    });
    let o = Q2n(a ? t4n(n) : n, -r);
    for (let e = 0; e < o.length; e++) o[e].type.valid(t, o[e]) || o.splice(e--, 1);
    return new e(o.length ? this.local.concat(o).sort(Qz) : this.local, i || this.children);
  }
  remove(e) {
    return e.length == 0 || this == Xz ? this : this.removeInner(e, 0);
  }
  removeInner(t, n) {
    let r = this.children,
      i = this.local;
    for (let e = 0; e < r.length; e += 3) {
      let i,
        a = r[e] + n,
        o = r[e + 1] + n;
      for (let e = 0, n; e < t.length; e++) (n = t[e]) && n.from > a && n.to < o && (t[e] = null, (i ||= []).push(n));
      if (!i) continue;
      r == this.children && (r = this.children.slice());
      let s = r[e + 2].removeInner(i, a + 1);
      s == Xz ? (r.splice(e, 3), e -= 3) : r[e + 2] = s;
    }
    if (i.length) {
      for (let e = 0, r; e < t.length; e++) if (r = t[e]) for (let e = 0; e < i.length; e++) i[e].eq(r, n) && (i == this.local && (i = this.local.slice()), i.splice(e--, 1));
    }
    return r == this.children && i == this.local ? this : i.length || r.length ? new e(i, r) : Xz;
  }
  forChild(t, n) {
    if (this == Xz) return this;
    if (n.isLeaf) return e.empty;
    let r, i;
    for (let e = 0; e < this.children.length; e += 3) if (this.children[e] >= t) {
      this.children[e] == t && (r = this.children[e + 2]);
      break;
    }
    let a = t + 1,
      o = a + n.content.size;
    for (let e = 0; e < this.local.length; e++) {
      let t = this.local[e];
      if (t.from < o && t.to > a && t.type instanceof Gz) {
        let e = Math.max(a, t.from) - a,
          n = Math.min(o, t.to) - a;
        e < n && (i ||= []).push(t.copy(e, n));
      }
    }
    if (i) {
      let t = new e(i.sort(Qz), qz);
      return r ? new X2n([t, r]) : t;
    }
    return r || Xz;
  }
  eq(t) {
    if (this == t) return true;
    if (!(t instanceof e) || this.local.length != t.local.length || this.children.length != t.children.length) return false;
    for (let e = 0; e < this.local.length; e++) if (!this.local[e].eq(t.local[e])) return false;
    for (let e = 0; e < this.children.length; e += 3) if (this.children[e] != t.children[e] || this.children[e + 1] != t.children[e + 1] || !this.children[e + 2].eq(t.children[e + 2])) return false;
    return true;
  }
  locals(e) {
    return n4n(this.localsInner(e));
  }
  localsInner(e) {
    if (this == Xz) return qz;
    if (e.inlineContent || !this.local.some(Gz.is)) return this.local;
    let t = [];
    for (let e = 0; e < this.local.length; e++) this.local[e].type instanceof Gz || t.push(this.local[e]);
    return t;
  }
  forEachSet(e) {
    e(this);
  }
};
Yz.empty = new Yz([], []), Yz.removeOverlap = n4n;
var Xz = Yz.empty;
var X2n = class e {
  constructor(e) {
    this.members = e;
  }
  map(t, n) {
    let r = this.members.map(e => e.map(t, n, Jz));
    return e.from(r);
  }
  forChild(t, n) {
    if (n.isLeaf) return Yz.empty;
    let r = [];
    for (let i = 0; i < this.members.length; i++) {
      let a = this.members[i].forChild(t, n);
      a != Xz && (a instanceof e ? r = r.concat(a.members) : r.push(a));
    }
    return e.from(r);
  }
  eq(t) {
    if (!(t instanceof e) || t.members.length != this.members.length) return false;
    for (let e = 0; e < this.members.length; e++) if (!this.members[e].eq(t.members[e])) return false;
    return true;
  }
  locals(e) {
    let t,
      n = true;
    for (let r = 0; r < this.members.length; r++) {
      let i = this.members[r].localsInner(e);
      if (i.length) {
        if (!t) t = i;else {
          n &&= (t = t.slice(), false);
          for (let e = 0; e < i.length; e++) t.push(i[e]);
        }
      }
    }
    return t ? n4n(n ? t : t.sort(Qz)) : qz;
  }
  static from(t) {
    switch (t.length) {
      case 0:
        return Xz;
      case 1:
        return t[0];
      default:
        return new e(t.every(e => e instanceof Yz) ? t : t.reduce((e, t) => e.concat(t instanceof Yz ? t : t.members), []));
    }
  }
  forEachSet(e) {
    for (let t = 0; t < this.members.length; t++) this.members[t].forEachSet(e);
  }
};
function Z2n(e, t, n, r, i, a, o) {
  let s = e.slice();
  for (let e = 0, t = a; e < n.maps.length; e++) {
    let r = 0;
    n.maps[e].forEach((e, n, i, a) => {
      let o = a - i - (n - e);
      for (let i = 0; i < s.length; i += 3) {
        let a = s[i + 1];
        if (a < 0 || e > a + t - r) continue;
        let c = s[i] + t - r;
        n >= c ? s[i + 1] = e <= c ? -2 : -1 : e >= t && o && (s[i] += o, s[i + 1] += o);
      }
      r += o;
    }), t = n.maps[e].map(t, -1);
  }
  let c = false;
  for (let t = 0; t < s.length; t += 3) if (s[t + 1] < 0) {
    if (s[t + 1] == -2) {
      c = true, s[t + 1] = -1;
      continue;
    }
    let l = n.map(e[t] + a),
      u = l - i;
    if (u < 0 || u >= r.content.size) {
      c = true;
      continue;
    }
    let d = n.map(e[t + 1] + a, -1) - i,
      {
        index: f,
        offset: p
      } = r.content.findIndex(u),
      m = r.maybeChild(f);
    if (m && p == u && p + m.nodeSize == d) {
      let r = s[t + 2].mapInner(n, m, l + 1, e[t] + a + 1, o);
      r == Xz ? (s[t + 1] = -2, c = true) : (s[t] = u, s[t + 1] = d, s[t + 2] = r);
    } else c = true;
  }
  if (c) {
    let c = Zz($2n(s, e, t, n, i, a, o), r, 0, o);
    t = c.local;
    for (let e = 0; e < s.length; e += 3) s[e + 1] < 0 && (s.splice(e, 3), e -= 3);
    for (let e = 0, t = 0; e < c.children.length; e += 3) {
      let n = c.children[e];
      for (; t < s.length && s[t] < n;) t += 3;
      s.splice(t, 0, c.children[e], c.children[e + 1], c.children[e + 2]);
    }
  }
  return new Yz(t.sort(Qz), s);
}

function Q2n(e, t) {
  if (!t || !e.length) return e;
  let n = [];
  for (let r = 0; r < e.length; r++) {
    let i = e[r];
    n.push(new Kz(i.from + t, i.to + t, i.type));
  }
  return n;
}

function $2n(e, t, n, r, i, a, o) {
  function s(e, t) {
    for (let a = 0; a < e.local.length; a++) {
      let s = e.local[a].map(r, i, t);
      s ? n.push(s) : o.onRemove && o.onRemove(e.local[a].spec);
    }
    for (let n = 0; n < e.children.length; n += 3) s(e.children[n + 2], e.children[n] + t + 1);
  }
  for (let n = 0; n < e.length; n += 3) e[n + 1] == -1 && s(e[n + 2], t[n] + a + 1);
  return n;
}

function e4n(e, t, n) {
  if (t.isLeaf) return null;
  let r = n + t.nodeSize,
    i = null;
  for (let t = 0, a; t < e.length; t++) (a = e[t]) && a.from > n && a.to < r && ((i ||= []).push(a), e[t] = null);
  return i;
}

function t4n(e) {
  let t = [];
  for (let n = 0; n < e.length; n++) e[n] != null && t.push(e[n]);
  return t;
}

function Zz(e, t, n, r) {
  let i = [],
    a = false;
  t.forEach((t, o) => {
    let s = e4n(e, t, o + n);
    if (s) {
      a = true;
      let e = Zz(s, t, n + o + 1, r);
      e != Xz && i.push(o, o + t.nodeSize, e);
    }
  });
  let o = Q2n(a ? t4n(e) : e, -n).sort(Qz);
  for (let e = 0; e < o.length; e++) o[e].type.valid(t, o[e]) || (r.onRemove && r.onRemove(o[e].spec), o.splice(e--, 1));
  return o.length || i.length ? new Yz(o, i) : Xz;
}

function Qz(e, t) {
  return e.from - t.from || e.to - t.to;
}

function n4n(e) {
  let t = e;
  for (let n = 0; n < t.length - 1; n++) {
    let r = t[n];
    if (r.from != r.to) for (let i = n + 1; i < t.length; i++) {
      let a = t[i];
      if (a.from == r.from) a.to != r.to && (t == e && (t = e.slice()), t[i] = a.copy(a.from, r.to), r4n(t, i + 1, a.copy(r.to, a.to)));else {
        a.from < r.to && (t == e && (t = e.slice()), t[n] = r.copy(r.from, a.from), r4n(t, i, r.copy(a.from, r.to)));
        break;
      }
    }
  }
  return t;
}

function r4n(e, t, n) {
  for (; t < e.length && Qz(n, e[t]) > 0;) t++;
  e.splice(t, 0, n);
}

function i4n(e) {
  let t = [];
  return e.someProp(`decorations`, n => {
    let r = n(e.state);
    r && r != Xz && t.push(r);
  }), e.cursorWrapper && t.push(Yz.create(e.state.doc, [e.cursorWrapper.deco])), X2n.from(t);
}

var a4n = {
  childList: true,
  characterData: true,
  characterDataOldValue: true,
  attributes: true,
  attributeOldValue: true,
  subtree: true
};
var o4n = lz && uz <= 11;
var s4n = class {
  constructor() {
    this.anchorNode = null, this.anchorOffset = 0, this.focusNode = null, this.focusOffset = 0;
  }
  set(e) {
    this.anchorNode = e.anchorNode, this.anchorOffset = e.anchorOffset, this.focusNode = e.focusNode, this.focusOffset = e.focusOffset;
  }
  clear() {
    this.anchorNode = this.focusNode = null;
  }
  eq(e) {
    return e.anchorNode == this.anchorNode && e.anchorOffset == this.anchorOffset && e.focusNode == this.focusNode && e.focusOffset == this.focusOffset;
  }
};
var c4n = class {
  constructor(e, t) {
    this.view = e, this.handleDOMChange = t, this.queue = [], this.flushingSoon = -1, this.observer = null, this.currentSelection = new s4n(), this.onCharData = null, this.suppressingSelectionUpdates = false, this.lastChangedTextNode = null, this.observer = window.MutationObserver && new window.MutationObserver(t => {
      for (let e = 0; e < t.length; e++) this.queue.push(t[e]);
      lz && uz <= 11 && t.some(e => e.type == `childList` && e.removedNodes.length || e.type == `characterData` && e.oldValue.length > e.target.nodeValue.length) ? this.flushSoon() : pz && e.composing && t.some(e => e.type == `childList` && e.target.nodeName == `TR`) ? (e.input.badSafariComposition = true, this.flushSoon()) : this.flush();
    }), o4n && (this.onCharData = e => {
      this.queue.push({
        target: e.target,
        type: `characterData`,
        oldValue: e.prevValue
      }), this.flushSoon();
    }), this.onSelectionChange = this.onSelectionChange.bind(this);
  }
  flushSoon() {
    this.flushingSoon < 0 && (this.flushingSoon = window.setTimeout(() => {
      this.flushingSoon = -1, this.flush();
    }, 20));
  }
  forceFlush() {
    this.flushingSoon > -1 && (window.clearTimeout(this.flushingSoon), this.flushingSoon = -1, this.flush());
  }
  start() {
    this.observer && (this.observer.takeRecords(), this.observer.observe(this.view.dom, a4n)), this.onCharData && this.view.dom.addEventListener(`DOMCharacterDataModified`, this.onCharData), this.connectSelection();
  }
  stop() {
    if (this.observer) {
      let e = this.observer.takeRecords();
      if (e.length) {
        for (let t = 0; t < e.length; t++) this.queue.push(e[t]);
        window.setTimeout(() => this.flush(), 20);
      }
      this.observer.disconnect();
    }
    this.onCharData && this.view.dom.removeEventListener(`DOMCharacterDataModified`, this.onCharData), this.disconnectSelection();
  }
  connectSelection() {
    this.view.dom.ownerDocument.addEventListener(`selectionchange`, this.onSelectionChange);
  }
  disconnectSelection() {
    this.view.dom.ownerDocument.removeEventListener(`selectionchange`, this.onSelectionChange);
  }
  suppressSelectionUpdates() {
    this.suppressingSelectionUpdates = true, setTimeout(() => this.suppressingSelectionUpdates = false, 50);
  }
  onSelectionChange() {
    if (Myn(this.view)) {
      if (this.suppressingSelectionUpdates) return jz(this.view);
      if (lz && uz <= 11 && !this.view.state.selection.empty) {
        let e = this.view.domSelectionRange();
        if (e.focusNode && nz(e.focusNode, e.focusOffset, e.anchorNode, e.anchorOffset)) return this.flushSoon();
      }
      this.flush();
    }
  }
  setCurSelection() {
    this.currentSelection.set(this.view.domSelectionRange());
  }
  ignoreSelectionChange(e) {
    if (!e.focusNode) return true;
    let t = new Set(),
      n;
    for (let n = e.focusNode; n; n = ez(n)) t.add(n);
    for (let r = e.anchorNode; r; r = ez(r)) if (t.has(r)) {
      n = r;
      break;
    }
    let r = n && this.view.docView.nearestDesc(n);
    if (r && r.ignoreMutation({
      type: `selection`,
      target: n.nodeType == 3 ? n.parentNode : n
    })) return this.setCurSelection(), true;
  }
  pendingRecords() {
    if (this.observer) for (let e of this.observer.takeRecords()) this.queue.push(e);
    return this.queue;
  }
  flush() {
    let {
      view: e
    } = this;
    if (!e.docView || this.flushingSoon > -1) return;
    let t = this.pendingRecords();
    t.length && (this.queue = []);
    let n = e.domSelectionRange(),
      r = !this.suppressingSelectionUpdates && !this.currentSelection.eq(n) && Myn(e) && !this.ignoreSelectionChange(n),
      i = -1,
      a = -1,
      o = false,
      s = [];
    if (e.editable) for (let e = 0; e < t.length; e++) {
      let n = this.registerMutation(t[e], s);
      n && (i = i < 0 ? n.from : Math.min(n.from, i), a = a < 0 ? n.to : Math.max(n.to, a), n.typeOver && (o = true));
    }
    if (s.some(e => e.nodeName == `BR`) && (e.input.lastKeyCode == 8 || e.input.lastKeyCode == 46 || fz && (e.composing || e.input.compositionEndedAt > Date.now() - 50) && t.some(e => e.type == `childList` && e.removedNodes.length))) {
      for (let e of s) if (e.nodeName == `BR` && e.parentNode) {
        let t = e.nextSibling;
        for (; t && t.nodeType == 1;) {
          if (t.contentEditable == `false`) {
            e.parentNode.removeChild(e);
            break;
          }
          t = t.firstChild;
        }
      }
    } else if (dz && s.length) {
      let t = s.filter(e => e.nodeName == `BR`);
      if (t.length == 2) {
        let [e, n] = t;
        e.parentNode && e.parentNode.parentNode == n.parentNode ? n.remove() : e.remove();
      } else {
        let {
          focusNode: n
        } = this.currentSelection;
        for (let r of t) {
          let t = r.parentNode;
          t && t.nodeName == `LI` && (!n || m4n(e, n) != t) && r.remove();
        }
      }
    }
    let c = null;
    i < 0 && r && e.input.lastFocus > Date.now() - 200 && Math.max(e.input.lastTouch, e.input.lastClick.time) < Date.now() - 300 && az(n) && (c = xyn(e)) && c.eq(UR.near(e.state.doc.resolve(0), 1)) ? (e.input.lastFocus = 0, jz(e), this.currentSelection.set(n), e.scrollToSelection()) : (i > -1 || r) && (i > -1 && (e.docView.markDirty(i, a), d4n(e)), e.input.badSafariComposition && (e.input.badSafariComposition = false, h4n(e, s)), this.handleDOMChange(i, a, o, s), e.docView && e.docView.dirty ? e.updateState(e.state) : this.currentSelection.eq(n) || jz(e), this.currentSelection.set(n));
  }
  registerMutation(e, t) {
    if (t.indexOf(e.target) > -1) return null;
    let n = this.view.docView.nearestDesc(e.target);
    if (e.type == `attributes` && (n == this.view.docView || e.attributeName == `contenteditable` || e.attributeName == `style` && !e.oldValue && !e.target.getAttribute(`style`)) || !n || n.ignoreMutation(e)) return null;
    if (e.type == `childList`) {
      for (let n = 0; n < e.addedNodes.length; n++) {
        let r = e.addedNodes[n];
        t.push(r), r.nodeType == 3 && (this.lastChangedTextNode = r);
      }
      if (n.contentDOM && n.contentDOM != n.dom && !n.contentDOM.contains(e.target)) return {
        from: n.posBefore,
        to: n.posAfter
      };
      let r = e.previousSibling,
        i = e.nextSibling;
      if (lz && uz <= 11 && e.addedNodes.length) for (let t = 0; t < e.addedNodes.length; t++) {
        let {
          previousSibling: n,
          nextSibling: a
        } = e.addedNodes[t];
        (!n || Array.prototype.indexOf.call(e.addedNodes, n) < 0) && (r = n), (!a || Array.prototype.indexOf.call(e.addedNodes, a) < 0) && (i = a);
      }
      let a = r && r.parentNode == e.target ? $R(r) + 1 : 0,
        o = n.localPosFromDOM(e.target, a, -1),
        s = i && i.parentNode == e.target ? $R(i) : e.target.childNodes.length;
      return {
        from: o,
        to: n.localPosFromDOM(e.target, s, 1)
      };
    }
    return e.type == `attributes` ? {
      from: n.posAtStart - n.border,
      to: n.posAtEnd + n.border
    } : (this.lastChangedTextNode = e.target, {
      from: n.posAtStart,
      to: n.posAtEnd,
      typeOver: e.target.nodeValue == e.oldValue
    });
  }
};
var l4n = new WeakMap();
var u4n = false;
function d4n(e) {
  if (!l4n.has(e) && (l4n.set(e, null), [`normal`, `nowrap`, `pre-line`].indexOf(getComputedStyle(e.dom).whiteSpace) !== -1)) {
    if (e.requiresGeckoHackNode = dz, u4n) return;
    console.warn(`ProseMirror expects the CSS white-space property to be set, preferably to 'pre-wrap'. It is recommended to load style/prosemirror.css from the prosemirror-view package.`), u4n = true;
  }
}

function f4n(e, t) {
  let n = t.startContainer,
    r = t.startOffset,
    i = t.endContainer,
    a = t.endOffset,
    o = e.domAtPos(e.state.selection.anchor);
  return nz(o.node, o.offset, i, a) && ([n, r, i, a] = [i, a, n, r]), {
    anchorNode: n,
    anchorOffset: r,
    focusNode: i,
    focusOffset: a
  };
}

function p4n(e, t) {
  if (t.getComposedRanges) {
    let n = t.getComposedRanges(e.root)[0];
    if (n) return f4n(e, n);
  }
  let n;
  function r(e) {
    e.preventDefault(), e.stopImmediatePropagation(), n = e.getTargetRanges()[0];
  }
  return e.dom.addEventListener(`beforeinput`, r, true), document.execCommand(`indent`), e.dom.removeEventListener(`beforeinput`, r, true), n ? f4n(e, n) : null;
}

function m4n(e, t) {
  for (let n = t.parentNode; n && n != e.dom; n = n.parentNode) {
    let t = e.docView.nearestDesc(n, true);
    if (t && t.node.isBlock) return n;
  }
  return null;
}

function h4n(e, t) {
  let {
    focusNode: n,
    focusOffset: r
  } = e.domSelectionRange();
  for (let i of t) if (i.parentNode?.nodeName == `TR`) {
    let t = i.nextSibling;
    for (; t && t.nodeName != `TD` && t.nodeName != `TH`;) t = t.nextSibling;
    if (t) {
      let a = t;
      for (;;) {
        let e = a.firstChild;
        if (!e || e.nodeType != 1 || e.contentEditable == `false` || /^(BR|IMG)$/.test(e.nodeName)) break;
        a = e;
      }
      a.insertBefore(i, a.firstChild), n == i && e.domSelection().collapse(i, r);
    } else i.parentNode.removeChild(i);
  }
}

function g4n(e, t, n, r) {
  let {
      node: i,
      fromOffset: a,
      toOffset: o,
      from: s,
      to: c
    } = e.docView.parseRange(t, n),
    l = e.domSelectionRange(),
    u,
    d = l.anchorNode;
  if (d && e.dom.contains(d.nodeType == 1 ? d : d.parentNode) && (u = [{
    node: d,
    offset: l.anchorOffset
  }], az(l) || u.push({
    node: l.focusNode,
    offset: l.focusOffset
  })), fz && e.input.lastKeyCode === 8) for (let e = o; e > a; e--) {
    let t = i.childNodes[e - 1],
      n = t.pmViewDesc;
    if (t.nodeName == `BR` && !n) {
      o = e;
      break;
    }
    if (!n || n.size) break;
  }
  let f = e.state.doc,
    p = e.someProp(`domParser`) || xR.fromSchema(e.state.schema),
    m = f.resolve(s),
    h = null,
    g = p.parse(i, {
      topNode: m.parent,
      topMatch: m.parent.contentMatchAt(m.index()),
      topOpen: true,
      from: a,
      to: o,
      preserveWhitespace: m.parent.type.whitespace != `pre` || `full`,
      findPositions: u,
      ruleFromNode: _4n(r),
      context: m
    });
  if (u && u[0].pos != null) {
    let e = u[0].pos,
      t = u[1] && u[1].pos;
    t ??= e, h = {
      anchor: e + s,
      head: t + s
    };
  }
  return {
    doc: g,
    sel: h,
    from: s,
    to: c
  };
}

var _4n = e => t => {
  let n = t.pmViewDesc;
  if (n) return n.parseRule(e);
  if (t.nodeName == `BR` && t.parentNode) {
    if (pz && /^(ul|ol)$/i.test(t.parentNode.nodeName)) {
      let e = document.createElement(`div`);
      return e.appendChild(document.createElement(`li`)), {
        skip: e
      };
    }
    if (t.parentNode.lastChild == t || pz && /^(tr|table)$/i.test(t.parentNode.nodeName)) return {
      ignore: true
    };
  } else if (t.nodeName == `IMG` && t.getAttribute(`mark-placeholder`)) return {
    ignore: true
  };
  return null;
};
var v4n = /^(a|abbr|acronym|b|bd[io]|big|br|button|cite|code|data(list)?|del|dfn|em|i|img|ins|kbd|label|map|mark|meter|output|q|ruby|s|samp|small|span|strong|su[bp]|time|u|tt|var)$/i;
function y4n(e, t, n, r, i) {
  let a = e.input.compositionPendingChanges || (e.composing ? e.input.compositionID : 0);
  if (e.input.compositionPendingChanges = 0, t < 0) {
    let t = e.input.lastSelectionTime > Date.now() - 50 ? e.input.lastSelectionOrigin : null,
      n = xyn(e, t);
    if (n && !e.state.selection.eq(n)) {
      if (fz && gz && e.input.lastKeyCode === 13 && Date.now() - 100 < e.input.lastKeyCodeTime && e.someProp(`handleKeyDown`, t => t(e, oz(13, `Enter`)))) return;
      let r = e.state.tr.setSelection(n);
      t == `pointer` ? r.setMeta(`pointer`, true) : t == `key` && r.scrollIntoView(), a && r.setMeta(`composition`, a), e.dispatch(r);
    }
    return;
  }
  let o = e.state.doc.resolve(t),
    s = o.sharedDepth(n);
  t = o.before(s + 1), n = e.state.doc.resolve(n).after(s + 1);
  let c = e.state.selection,
    l = g4n(e, t, n, i),
    u = e.state.doc,
    d = u.slice(l.from, l.to),
    f,
    p;
  e.input.lastKeyCode === 8 && Date.now() - 100 < e.input.lastKeyCodeTime ? (f = e.state.selection.to, p = `end`) : (f = e.state.selection.from, p = `start`), e.input.lastKeyCode = null;
  let m = w4n(d.content, l.doc.content, l.from, f, p);
  if (m && e.input.domChangeCount++, (mz && e.input.lastIOSEnter > Date.now() - 225 || gz) && i.some(e => e.nodeType == 1 && !v4n.test(e.nodeName)) && (!m || m.endA >= m.endB) && e.someProp(`handleKeyDown`, t => t(e, oz(13, `Enter`)))) {
    e.input.lastIOSEnter = 0;
    return;
  }
  if (!m) {
    if (r && c instanceof WR && !c.empty && c.$head.sameParent(c.$anchor) && !e.composing && !(l.sel && l.sel.anchor != l.sel.head)) m = {
      start: c.from,
      endA: c.to,
      endB: c.to
    };else {
      if (l.sel) {
        let t = b4n(e, e.state.doc, l.sel);
        if (t && !t.eq(e.state.selection)) {
          let n = e.state.tr.setSelection(t);
          a && n.setMeta(`composition`, a), e.dispatch(n);
        }
      }
      return;
    }
  }
  e.state.selection.from < e.state.selection.to && m.start == m.endB && e.state.selection instanceof WR && (m.start > e.state.selection.from && m.start <= e.state.selection.from + 2 && e.state.selection.from >= l.from ? m.start = e.state.selection.from : m.endA < e.state.selection.to && m.endA >= e.state.selection.to - 2 && e.state.selection.to <= l.to && (m.endB += e.state.selection.to - m.endA, m.endA = e.state.selection.to)), lz && uz <= 11 && m.endB == m.start + 1 && m.endA == m.start && m.start > l.from && l.doc.textBetween(m.start - l.from - 1, m.start - l.from + 1) == ` \xA0` && (m.start--, m.endA--, m.endB--);
  let h = l.doc.resolveNoCache(m.start - l.from),
    g = l.doc.resolveNoCache(m.endB - l.from),
    _ = u.resolve(m.start),
    v = h.sameParent(g) && h.parent.inlineContent && _.end() >= m.endA;
  if ((mz && e.input.lastIOSEnter > Date.now() - 225 && (!v || i.some(e => e.nodeName == `DIV` || e.nodeName == `P`)) || !v && h.pos < l.doc.content.size && (!h.sameParent(g) || !h.parent.inlineContent) && h.pos < g.pos && !/\S/.test(l.doc.textBetween(h.pos, g.pos, ``, ``))) && e.someProp(`handleKeyDown`, t => t(e, oz(13, `Enter`)))) {
    e.input.lastIOSEnter = 0;
    return;
  }
  if (e.state.selection.anchor > m.start && S4n(u, m.start, m.endA, h, g) && e.someProp(`handleKeyDown`, t => t(e, oz(8, `Backspace`)))) {
    gz && fz && e.domObserver.suppressSelectionUpdates();
    return;
  }
  fz && m.endB == m.start && (e.input.lastChromeDelete = Date.now()), gz && !v && h.start() != g.start() && g.parentOffset == 0 && h.depth == g.depth && l.sel && l.sel.anchor == l.sel.head && l.sel.head == m.endA && (m.endB -= 2, g = l.doc.resolveNoCache(m.endB - l.from), setTimeout(() => {
    e.someProp(`handleKeyDown`, function (t) {
      return t(e, oz(13, `Enter`));
    });
  }, 20));
  let y = m.start,
    b = m.endA,
    x = t => {
      let n = t || e.state.tr.replace(y, b, l.doc.slice(m.start - l.from, m.endB - l.from));
      if (l.sel) {
        let t = b4n(e, n.doc, l.sel);
        t && !(fz && e.composing && t.empty && (m.start != m.endB || e.input.lastChromeDelete < Date.now() - 100) && (t.head == y || t.head == n.mapping.map(b) - 1) || lz && t.empty && t.head == y) && n.setSelection(t);
      }
      return a && n.setMeta(`composition`, a), n.scrollIntoView();
    },
    S;
  if (v) {
    if (h.pos == g.pos) {
      lz && uz <= 11 && h.parentOffset == 0 && (e.domObserver.suppressSelectionUpdates(), setTimeout(() => jz(e), 20));
      let t = x(e.state.tr.delete(y, b)),
        n = u.resolve(m.start).marksAcross(u.resolve(m.endA));
      n && t.ensureMarks(n), e.dispatch(t);
    } else if (m.endA == m.endB && (S = x4n(h.parent.content.cut(h.parentOffset, g.parentOffset), _.parent.content.cut(_.parentOffset, m.endA - _.start())))) {
      let t = x(e.state.tr);
      S.type == `add` ? t.addMark(y, b, S.mark) : t.removeMark(y, b, S.mark), e.dispatch(t);
    } else if (h.parent.child(h.index()).isText && h.index() == g.index() - +!g.textOffset) {
      let t = h.parent.textBetween(h.parentOffset, g.parentOffset),
        n = () => x(e.state.tr.insertText(t, y, b));
      e.someProp(`handleTextInput`, r => r(e, y, b, t, n)) || e.dispatch(n());
    } else e.dispatch(x());
  } else e.dispatch(x());
}

function b4n(e, t, n) {
  return Math.max(n.anchor, n.head) > t.content.size ? null : jyn(e, t.resolve(n.anchor), t.resolve(n.head));
}

function x4n(e, t) {
  let n = e.firstChild.marks,
    r = t.firstChild.marks,
    i = n,
    a = r,
    o,
    s,
    c;
  for (let e = 0; e < r.length; e++) i = r[e].removeFromSet(i);
  for (let e = 0; e < n.length; e++) a = n[e].removeFromSet(a);
  if (i.length == 1 && a.length == 0) s = i[0], o = `add`, c = e => e.mark(s.addToSet(e.marks));else if (i.length == 0 && a.length == 1) s = a[0], o = `remove`, c = e => e.mark(s.removeFromSet(e.marks));else return null;
  let l = [];
  for (let e = 0; e < t.childCount; e++) l.push(c(t.child(e)));
  if (cR.from(l).eq(e)) return {
    mark: s,
    type: o
  };
}

function S4n(e, t, n, r, i) {
  if (n - t <= i.pos - r.pos || C4n(r, true, false) < i.pos) return false;
  let a = e.resolve(t);
  if (!r.parent.isTextblock) {
    let e = a.nodeAfter;
    return e != null && n == t + e.nodeSize;
  }
  if (a.parentOffset < a.parent.content.size || !a.parent.isTextblock) return false;
  let o = e.resolve(C4n(a, true, true));
  return !o.parent.isTextblock || o.pos > n || C4n(o, true, false) < n ? false : r.parent.content.cut(r.parentOffset).eq(o.parent.content);
}

function C4n(e, t, n) {
  let r = e.depth,
    i = t ? e.end() : e.pos;
  for (; r > 0 && (t || e.indexAfter(r) == e.node(r).childCount);) r--, i++, t = false;
  if (n) {
    let t = e.node(r).maybeChild(e.indexAfter(r));
    for (; t && !t.isLeaf;) t = t.firstChild, i++;
  }
  return i;
}

function w4n(e, t, n, r, i) {
  let a = e.findDiffStart(t, n),
    o = n + e.size,
    s = n + t.size;
  if (a == null) return null;
  let {
    a: c,
    b: l
  } = e.findDiffEnd(t, o, s);
  if (i == `end`) {
    let e = Math.max(0, a - Math.min(c, l));
    r -= c + e - a;
  }
  if (c < a && o < s) {
    let e = r <= a && r >= c ? a - r : 0;
    a -= e, l = a + (l - c), c = a;
  } else if (l < a) {
    let e = r <= a && r >= l ? a - r : 0;
    a -= e, c = a + (c - l), l = a;
  }
  return {
    start: a,
    endA: c,
    endB: l
  };
}

var T4n = class {
  constructor(e, t) {
    this._root = null, this.focused = false, this.trackWrites = null, this.mounted = false, this.markCursor = null, this.cursorWrapper = null, this.lastSelectedViewDesc = void 0, this.input = new p2n(), this.prevDirectPlugins = [], this.pluginViews = [], this.requiresGeckoHackNode = false, this.dragging = null, this._props = t, this.state = t.state, this.directPlugins = t.plugins || [], this.directPlugins.forEach(M4n), this.dispatch = this.dispatch.bind(this), this.dom = e && e.mount || document.createElement(`div`), e && (e.appendChild ? e.appendChild(this.dom) : typeof e == `function` ? e(this.dom) : e.mount && (this.mounted = true)), this.editable = O4n(this), D4n(this), this.nodeViews = A4n(this), this.docView = iyn(this.state.doc, E4n(this), i4n(this), this.dom, this), this.domObserver = new c4n(this, (e, t, n, r) => y4n(this, e, t, n, r)), this.domObserver.start(), m2n(this), this.updatePluginViews();
  }
  get composing() {
    return this.input.composing;
  }
  get props() {
    if (this._props.state != this.state) {
      let e = this._props;
      this._props = {};
      for (let t in e) this._props[t] = e[t];
      this._props.state = this.state;
    }
    return this._props;
  }
  update(e) {
    e.handleDOMEvents != this._props.handleDOMEvents && g2n(this);
    let t = this._props;
    this._props = e, e.plugins && (e.plugins.forEach(M4n), this.directPlugins = e.plugins), this.updateStateInner(e.state, t);
  }
  setProps(e) {
    let t = {};
    for (let e in this._props) t[e] = this._props[e];
    t.state = this.state;
    for (let n in e) t[n] = e[n];
    this.update(t);
  }
  updateState(e) {
    this.updateStateInner(e, this._props);
  }
  updateStateInner(e, t) {
    let n = this.state,
      r = false,
      i = false;
    e.storedMarks && this.composing && (R2n(this), i = true), this.state = e;
    let a = n.plugins != e.plugins || this._props.plugins != t.plugins;
    if (a || this._props.plugins != t.plugins || this._props.nodeViews != t.nodeViews) {
      let e = A4n(this);
      j4n(e, this.nodeViews) && (this.nodeViews = e, r = true);
    }
    (a || t.handleDOMEvents != this._props.handleDOMEvents) && g2n(this), this.editable = O4n(this), D4n(this);
    let o = i4n(this),
      s = E4n(this),
      c = n.plugins != e.plugins && !n.doc.eq(e.doc) ? `reset` : e.scrollToSelection > n.scrollToSelection ? `to selection` : `preserve`,
      l = r || !this.docView.matchesNode(e.doc, s, o);
    (l || !e.selection.eq(n.selection)) && (i = true);
    let u = c == `preserve` && i && this.dom.style.overflowAnchor == null && Avn(this);
    if (i) {
      this.domObserver.stop();
      let t = l && (lz || fz) && !this.composing && !n.selection.empty && !e.selection.empty && k4n(n.selection, e.selection);
      if (l) {
        let n = fz ? this.trackWrites = this.domSelectionRange().focusNode : null;
        this.composing && (this.input.compositionNode = z2n(this)), (r || !this.docView.update(e.doc, s, o, this)) && (this.docView.updateOuterDeco(s), this.docView.destroy(), this.docView = iyn(e.doc, s, o, this.dom, this)), !n || this.trackWrites && this.dom.contains(this.trackWrites) || (t = true);
      }
      let i = this.input.mouseDown;
      t || !(i && this.domObserver.currentSelection.eq(this.domSelectionRange()) && Pyn(this) && i.delaySelUpdate()) ? jz(this, t) : (kyn(this, e.selection), this.domObserver.setCurSelection()), this.domObserver.start();
    }
    this.updatePluginViews(n), this.dragging?.node && !n.doc.eq(e.doc) && this.updateDraggedNode(this.dragging, n), c == `reset` ? this.dom.scrollTop = 0 : c == `to selection` ? this.scrollToSelection() : u && Mvn(u);
  }
  scrollToSelection() {
    let e = this.domSelectionRange().focusNode;
    if (e && this.dom.contains(e.nodeType == 1 ? e : e.parentNode) && !this.someProp(`handleScrollToSelection`, e => e(this))) {
      if (this.state.selection instanceof GR) {
        let t = this.docView.domAfterPos(this.state.selection.from);
        t.nodeType == 1 && kvn(this, t.getBoundingClientRect(), e);
      } else kvn(this, this.coordsAtPos(this.state.selection.head, 1), e);
    }
  }
  destroyPluginViews() {
    let e;
    for (; e = this.pluginViews.pop();) e.destroy && e.destroy();
  }
  updatePluginViews(e) {
    if (!e || e.plugins != this.state.plugins || this.directPlugins != this.prevDirectPlugins) {
      this.prevDirectPlugins = this.directPlugins, this.destroyPluginViews();
      for (let e = 0; e < this.directPlugins.length; e++) {
        let t = this.directPlugins[e];
        t.spec.view && this.pluginViews.push(t.spec.view(this));
      }
      for (let e = 0; e < this.state.plugins.length; e++) {
        let t = this.state.plugins[e];
        t.spec.view && this.pluginViews.push(t.spec.view(this));
      }
    } else for (let t = 0; t < this.pluginViews.length; t++) {
      let n = this.pluginViews[t];
      n.update && n.update(this, e);
    }
  }
  updateDraggedNode(e, t) {
    let n = e.node,
      r = -1;
    if (n.from < this.state.doc.content.size && this.state.doc.nodeAt(n.from) == n.node) r = n.from;else {
      let e = n.from + (this.state.doc.content.size - t.doc.content.size);
      (e > 0 && e < this.state.doc.content.size && this.state.doc.nodeAt(e)) == n.node && (r = e);
    }
    this.dragging = new W2n(e.slice, e.move, r < 0 ? void 0 : GR.create(this.state.doc, r));
  }
  someProp(e, t) {
    let n = this._props && this._props[e],
      r;
    if (n != null && (r = t ? t(n) : n)) return r;
    for (let n = 0; n < this.directPlugins.length; n++) {
      let i = this.directPlugins[n].props[e];
      if (i != null && (r = t ? t(i) : i)) return r;
    }
    let i = this.state.plugins;
    if (i) for (let n = 0; n < i.length; n++) {
      let a = i[n].props[e];
      if (a != null && (r = t ? t(a) : a)) return r;
    }
  }
  hasFocus() {
    if (lz) {
      let e = this.root.activeElement;
      if (e == this.dom) return true;
      if (!e || !this.dom.contains(e)) return false;
      for (; e && this.dom != e && this.dom.contains(e);) {
        if (e.contentEditable == `false`) return false;
        e = e.parentElement;
      }
      return true;
    }
    return this.root.activeElement == this.dom;
  }
  focus() {
    this.domObserver.stop(), this.editable && Pvn(this.dom), jz(this), this.domObserver.start();
  }
  get root() {
    let e = this._root;
    if (e == null) {
      for (let e = this.dom.parentNode; e; e = e.parentNode) if (e.nodeType == 9 || e.nodeType == 11 && e.host) return e.getSelection || (Object.getPrototypeOf(e).getSelection = () => e.ownerDocument.getSelection()), this._root = e;
    }
    return e || document;
  }
  updateRoot() {
    this._root = null;
  }
  posAtCoords(e) {
    return Hvn(this, e);
  }
  coordsAtPos(e, t = 1) {
    return Gvn(this, e, t);
  }
  domAtPos(e, t = 0) {
    return this.docView.domFromPos(e, t);
  }
  nodeDOM(e) {
    let t = this.docView.descAt(e);
    return t ? t.nodeDOM : null;
  }
  posAtDOM(e, t, n = -1) {
    let r = this.docView.posFromDOM(e, t, n);
    if (r == null) throw RangeError(`DOM position not inside the editor`);
    return r;
  }
  endOfTextblock(e, t) {
    return eyn(this, t || this.state, e);
  }
  pasteHTML(e, t) {
    return Uz(this, ``, e, false, t || new ClipboardEvent(`paste`));
  }
  pasteText(e, t) {
    return Uz(this, e, null, true, t || new ClipboardEvent(`paste`));
  }
  serializeForClipboard(e) {
    return Xyn(this, e);
  }
  destroy() {
    this.docView && (h2n(this), this.destroyPluginViews(), this.mounted ? (this.docView.update(this.state.doc, [], i4n(this), this), this.dom.textContent = ``) : this.dom.parentNode && this.dom.parentNode.removeChild(this.dom), this.docView.destroy(), this.docView = null, dvn());
  }
  get isDestroyed() {
    return this.docView == null;
  }
  dispatchEvent(e) {
    return y2n(this, e);
  }
  domSelectionRange() {
    let e = this.domSelection();
    return e ? pz && this.root.nodeType === 11 && _vn(this.dom.ownerDocument) == this.dom && p4n(this, e) || e : {
      focusNode: null,
      focusOffset: 0,
      anchorNode: null,
      anchorOffset: 0
    };
  }
  domSelection() {
    return this.root.getSelection();
  }
};
T4n.prototype.dispatch = function (e) {
  let t = this._props.dispatchTransaction;
  t ? t.call(this, e) : this.updateState(this.state.apply(e));
};
function E4n(e) {
  let t = Object.create(null);
  return t.class = `ProseMirror`, t.contenteditable = String(e.editable), e.someProp(`attributes`, n => {
    if (typeof n == `function` && (n = n(e.state)), n) for (let e in n) e == `class` ? t.class += ` ` + n[e] : e == `style` ? t.style = (t.style ? t.style + `;` : ``) + n[e] : !t[e] && e != `contenteditable` && e != `nodeName` && (t[e] = String(n[e]));
  }), t.translate ||= `no`, [Kz.node(0, e.state.doc.content.size, t)];
}

function D4n(e) {
  if (e.markCursor) {
    let t = document.createElement(`img`);
    t.className = `ProseMirror-separator`, t.setAttribute(`mark-placeholder`, `true`), t.setAttribute(`alt`, ``), e.cursorWrapper = {
      dom: t,
      deco: Kz.widget(e.state.selection.from, t, {
        raw: true,
        marks: e.markCursor
      })
    };
  } else e.cursorWrapper = null;
}

function O4n(e) {
  return !e.someProp(`editable`, t => t(e.state) === false);
}

function k4n(e, t) {
  let n = Math.min(e.$anchor.sharedDepth(e.head), t.$anchor.sharedDepth(t.head));
  return e.$anchor.start(n) != t.$anchor.start(n);
}

function A4n(e) {
  let t = Object.create(null);
  function n(e) {
    for (let n in e) Object.prototype.hasOwnProperty.call(t, n) || (t[n] = e[n]);
  }
  return e.someProp(`nodeViews`, n), e.someProp(`markViews`, n), t;
}

function j4n(e, t) {
  let n = 0,
    r = 0;
  for (let r in e) {
    if (e[r] != t[r]) return true;
    n++;
  }
  for (let e in t) r++;
  return n != r;
}

function M4n(e) {
  if (e.spec.state || e.spec.filterTransaction || e.spec.appendTransaction) throw RangeError(`Plugins passed directly to the view must not have a state component`);
}

for (var $z = {
    8: `Backspace`,
    9: `Tab`,
    10: `Enter`,
    12: `NumLock`,
    13: `Enter`,
    16: `Shift`,
    17: `Control`,
    18: `Alt`,
    20: `CapsLock`,
    27: `Escape`,
    32: ` `,
    33: `PageUp`,
    34: `PageDown`,
    35: `End`,
    36: `Home`,
    37: `ArrowLeft`,
    38: `ArrowUp`,
    39: `ArrowRight`,
    40: `ArrowDown`,
    44: `PrintScreen`,
    45: `Insert`,
    46: `Delete`,
    59: `;`,
    61: `=`,
    91: `Meta`,
    92: `Meta`,
    106: `*`,
    107: `+`,
    108: `,`,
    109: `-`,
    110: `.`,
    111: `/`,
    144: `NumLock`,
    145: `ScrollLock`,
    160: `Shift`,
    161: `Shift`,
    162: `Control`,
    163: `Control`,
    164: `Alt`,
    165: `Alt`,
    173: `-`,
    186: `;`,
    187: `=`,
    188: `,`,
    189: `-`,
    190: `.`,
    191: `/`,
    192: "`",
    219: `[`,
    220: `\\`,
    221: `]`,
    222: `'`
  }, eB = {
    48: `)`,
    49: `!`,
    50: `@`,
    51: `#`,
    52: `$`,
    53: `%`,
    54: `^`,
    55: `&`,
    56: `*`,
    57: `(`,
    59: `:`,
    61: `+`,
    173: `_`,
    186: `:`,
    187: `+`,
    188: `<`,
    189: `_`,
    190: `>`,
    191: `?`,
    192: `~`,
    219: `{`,
    220: `|`,
    221: `}`,
    222: `"`
  }, N4n = typeof navigator < `u` && /Mac/.test(navigator.platform), P4n = typeof navigator < `u` && /MSIE \d|Trident\/(?:[7-9]|\d{2,})\..*rv:(\d+)/.exec(navigator.userAgent), tB = 0; tB < 10; tB++) $z[48 + tB] = $z[96 + tB] = String(tB);
for (var tB = 1; tB <= 24; tB++) $z[tB + 111] = `F` + tB;
for (var tB = 65; tB <= 90; tB++) $z[tB] = String.fromCharCode(tB + 32), eB[tB] = String.fromCharCode(tB);
for (var F4n in $z) eB.hasOwnProperty(F4n) || (eB[F4n] = $z[F4n]);
function I4n(e) {
  var t = !(N4n && e.metaKey && e.shiftKey && !e.ctrlKey && !e.altKey || P4n && e.shiftKey && e.key && e.key.length == 1 || e.key == `Unidentified`) && e.key || (e.shiftKey ? eB : $z)[e.keyCode] || e.key || `Unidentified`;
  return t == `Esc` && (t = `Escape`), t == `Del` && (t = `Delete`), t == `Left` && (t = `ArrowLeft`), t == `Up` && (t = `ArrowUp`), t == `Right` && (t = `ArrowRight`), t == `Down` && (t = `ArrowDown`), t;
}

var L4n = typeof navigator < `u` && /Mac|iP(hone|[oa]d)/.test(navigator.platform);
var R4n = typeof navigator < `u` && /Win/.test(navigator.platform);
function z4n(e) {
  let t = e.split(/-(?!$)/),
    n = t[t.length - 1];
  n == `Space` && (n = ` `);
  let r, i, a, o;
  for (let e = 0; e < t.length - 1; e++) {
    let n = t[e];
    if (/^(cmd|meta|m)$/i.test(n)) o = true;else if (/^a(lt)?$/i.test(n)) r = true;else if (/^(c|ctrl|control)$/i.test(n)) i = true;else if (/^s(hift)?$/i.test(n)) a = true;else if (/^mod$/i.test(n)) L4n ? o = true : i = true;else throw Error(`Unrecognized modifier name: ` + n);
  }
  return r && (n = `Alt-` + n), i && (n = `Ctrl-` + n), o && (n = `Meta-` + n), a && (n = `Shift-` + n), n;
}

function B4n(e) {
  let t = Object.create(null);
  for (let n in e) t[z4n(n)] = e[n];
  return t;
}

function V4n(e, t, n = true) {
  return t.altKey && (e = `Alt-` + e), t.ctrlKey && (e = `Ctrl-` + e), t.metaKey && (e = `Meta-` + e), n && t.shiftKey && (e = `Shift-` + e), e;
}

function H4n(e) {
  return new YR({
    props: {
      handleKeyDown: U4n(e)
    }
  });
}

function U4n(e) {
  let t = B4n(e);
  return function (e, n) {
    let r = I4n(n),
      i,
      a = t[V4n(r, n)];
    if (a && a(e.state, e.dispatch, e)) return true;
    if (r.length == 1 && r != ` `) {
      if (n.shiftKey) {
        let i = t[V4n(r, n, false)];
        if (i && i(e.state, e.dispatch, e)) return true;
      }
      if ((n.altKey || n.metaKey || n.ctrlKey) && !(R4n && n.ctrlKey && n.altKey) && (i = $z[n.keyCode]) && i != r) {
        let r = t[V4n(i, n)];
        if (r && r(e.state, e.dispatch, e)) return true;
      }
    }
    return false;
  };
}

var W4n = Object.defineProperty;
var G4n = (e, t) => {
  for (var n in t) W4n(e, n, {
    get: t[n],
    enumerable: true
  });
};
function nB(e) {
  let {
      state: t,
      transaction: n
    } = e,
    {
      selection: r
    } = n,
    {
      doc: i
    } = n,
    {
      storedMarks: a
    } = n;
  return {
    ...t,
    apply: t.apply.bind(t),
    applyTransaction: t.applyTransaction.bind(t),
    plugins: t.plugins,
    schema: t.schema,
    reconfigure: t.reconfigure.bind(t),
    toJSON: t.toJSON.bind(t),
    get storedMarks() {
      return a;
    },
    get selection() {
      return r;
    },
    get doc() {
      return i;
    },
    get tr() {
      return r = n.selection, i = n.doc, a = n.storedMarks, n;
    }
  };
}

var rB = class {
  constructor(e) {
    this.editor = e.editor, this.rawCommands = this.editor.extensionManager.commands, this.customState = e.state;
  }
  get hasCustomState() {
    return !!this.customState;
  }
  get state() {
    return this.customState || this.editor.state;
  }
  get commands() {
    let {
        rawCommands: e,
        editor: t,
        state: n
      } = this,
      {
        view: r
      } = t,
      {
        tr: i
      } = n,
      a = this.buildProps(i);
    return Object.fromEntries(Object.entries(e).map(([e, t]) => [e, (...e) => {
      let n = t(...e)(a);
      return !i.getMeta(`preventDispatch`) && !this.hasCustomState && r.dispatch(i), n;
    }]));
  }
  get chain() {
    return () => this.createChain();
  }
  get can() {
    return () => this.createCan();
  }
  createChain(e, t = true) {
    let {
        rawCommands: n,
        editor: r,
        state: i
      } = this,
      {
        view: a
      } = r,
      o = [],
      s = !!e,
      c = e || i.tr,
      l = () => (!s && t && !c.getMeta(`preventDispatch`) && !this.hasCustomState && a.dispatch(c), o.every(e => e === true)),
      u = {
        ...Object.fromEntries(Object.entries(n).map(([e, n]) => [e, (...e) => {
          let r = this.buildProps(c, t),
            i = n(...e)(r);
          return o.push(i), u;
        }])),
        run: l
      };
    return u;
  }
  createCan(e) {
    let {
        rawCommands: t,
        state: n
      } = this,
      r = e || n.tr,
      i = this.buildProps(r, false);
    return {
      ...Object.fromEntries(Object.entries(t).map(([e, t]) => [e, (...e) => t(...e)({
        ...i,
        dispatch: void 0
      })])),
      chain: () => this.createChain(r, false)
    };
  }
  buildProps(e, t = true) {
    let {
        rawCommands: n,
        editor: r,
        state: i
      } = this,
      {
        view: a
      } = r,
      o = {
        tr: e,
        editor: r,
        view: a,
        state: nB({
          state: i,
          transaction: e
        }),
        dispatch: t ? () => void 0 : void 0,
        chain: () => this.createChain(e, t),
        can: () => this.createCan(e),
        get commands() {
          return Object.fromEntries(Object.entries(n).map(([e, t]) => [e, (...e) => t(...e)(o)]));
        }
      };
    return o;
  }
};
var K4n = {};
G4n(K4n, {
  blur: () => q4n,
  clearContent: () => J4n,
  clearNodes: () => Y4n,
  command: () => X4n,
  createParagraphNear: () => Z4n,
  cut: () => Q4n,
  deleteCurrentNode: () => $4n,
  deleteNode: () => e3n,
  deleteRange: () => t3n,
  deleteSelection: () => a3n,
  enter: () => o3n,
  exitCode: () => s3n,
  extendMarkRange: () => f3n,
  first: () => p3n,
  focus: () => v3n,
  forEach: () => y3n,
  insertContent: () => b3n,
  insertContentAt: () => w3n,
  insertDefaultBlock: () => E3n,
  joinBackward: () => k3n,
  joinDown: () => O3n,
  joinForward: () => A3n,
  joinItemBackward: () => j3n,
  joinItemForward: () => M3n,
  joinTextblockBackward: () => N3n,
  joinTextblockForward: () => P3n,
  joinUp: () => D3n,
  keyboardShortcut: () => L3n,
  lift: () => R3n,
  liftEmptyBlock: () => z3n,
  liftListItem: () => B3n,
  newlineInCode: () => V3n,
  resetAttributes: () => U3n,
  scrollIntoView: () => W3n,
  selectAll: () => G3n,
  selectNodeBackward: () => K3n,
  selectNodeForward: () => q3n,
  selectParentNode: () => J3n,
  selectTextblockEnd: () => Y3n,
  selectTextblockStart: () => X3n,
  setContent: () => Q3n,
  setMark: () => L6n,
  setMeta: () => R6n,
  setNode: () => z6n,
  setNodeSelection: () => B6n,
  setTextDirection: () => V6n,
  setTextSelection: () => H6n,
  sinkListItem: () => U6n,
  splitBlock: () => G6n,
  splitListItem: () => K6n,
  toggleList: () => Q6n,
  toggleMark: () => $6n,
  toggleNode: () => ebn,
  toggleWrap: () => tbn,
  undoInputRule: () => nbn,
  unsetAllMarks: () => rbn,
  unsetMark: () => ibn,
  unsetTextDirection: () => abn,
  updateAttributes: () => obn,
  wrapIn: () => sbn,
  wrapInList: () => cbn
});
var q4n = () => ({
  editor: e,
  view: t
}) => (requestAnimationFrame(() => {
  var n;
  e.isDestroyed || (t.dom.blur(), (n = window == null ? void 0 : window.getSelection()) == null || n.removeAllRanges());
}), true);
var J4n = (e = true) => ({
  commands: t
}) => t.setContent(``, {
  emitUpdate: e
});
var Y4n = () => ({
  state: e,
  tr: t,
  dispatch: n
}) => {
  let {
      selection: r
    } = t,
    {
      ranges: i
    } = r;
  return n && i.forEach(({
    $from: n,
    $to: r
  }) => {
    e.doc.nodesBetween(n.pos, r.pos, (e, n) => {
      if (e.type.isText) return;
      let {
          doc: r,
          mapping: i
        } = t,
        a = r.resolve(i.map(n)),
        o = r.resolve(i.map(n + e.nodeSize)),
        s = a.blockRange(o);
      if (!s) return;
      let c = FR(s);
      if (e.type.isTextblock) {
        let {
          defaultType: e
        } = a.parent.contentMatchAt(a.index());
        t.setNodeMarkup(s.start, e);
      }
      (c || c === 0) && t.lift(s, c);
    });
  }), true;
};
var X4n = e => t => e(t);
var Z4n = () => ({
  state: e,
  dispatch: t
}) => B0n(e, t);
var Q4n = (e, t) => ({
  editor: n,
  tr: r
}) => {
  let {
      state: i
    } = n,
    a = i.doc.slice(e.from, e.to);
  r.deleteRange(e.from, e.to);
  let o = r.mapping.map(t);
  return r.insert(o, a.content), r.setSelection(new WR(r.doc.resolve(Math.max(o - 1, 0)))), true;
};
var $4n = () => ({
  tr: e,
  dispatch: t
}) => {
  let {
      selection: n
    } = e,
    r = n.$anchor.node();
  if (r.content.size > 0) return false;
  let i = e.selection.$anchor;
  for (let n = i.depth; n > 0; --n) if (i.node(n).type === r.type) {
    if (t) {
      let t = i.before(n),
        r = i.after(n);
      e.delete(t, r).scrollIntoView();
    }
    return true;
  }
  return false;
};
function iB(e, t) {
  if (typeof e == `string`) {
    if (!t.nodes[e]) throw Error(`There is no node type named '${e}'. Maybe you forgot to add the extension?`);
    return t.nodes[e];
  }
  return e;
}

var e3n = e => ({
  tr: t,
  state: n,
  dispatch: r
}) => {
  let i = iB(e, n.schema),
    a = t.selection.$anchor;
  for (let e = a.depth; e > 0; --e) if (a.node(e).type === i) {
    if (r) {
      let n = a.before(e),
        r = a.after(e);
      t.delete(n, r).scrollIntoView();
    }
    return true;
  }
  return false;
};
var t3n = e => ({
  tr: t,
  dispatch: n
}) => {
  let {
    from: r,
    to: i
  } = e;
  return n && t.delete(r, i), true;
};
var n3n = e => e.content ? /^text(\*|\+)/.test(e.content) : false;
var r3n = (e, t, n) => !e.parent.isInline || n === `left` && e.pos > e.start() || n === `right` && e.pos < e.end() || !n3n(t.nodes[e.parent.type.name].spec) ? e.pos : n === `left` ? e.start() - 1 : e.end() + 1;
var i3n = (e, t, n) => ({
  from: r3n(e, n, `left`),
  to: r3n(t, n, `right`)
});
var a3n = () => ({
  state: e,
  dispatch: t
}) => {
  if (e.selection.empty) return false;
  if (t) {
    let n = e.tr,
      {
        ranges: r
      } = e.selection,
      i = n.steps.length;
    r.forEach(t => {
      let r = n.mapping.slice(i),
        {
          from: a,
          to: o
        } = i3n(n.doc.resolve(r.map(t.$from.pos)), n.doc.resolve(r.map(t.$to.pos)), e.schema);
      n.deleteRange(a, o);
    }), n.selection.empty || n.setSelection(WR.near(n.doc.resolve(n.selection.from))), n.scrollIntoView(), t(n);
  }
  return true;
};
var o3n = () => ({
  commands: e
}) => e.keyboardShortcut(`Enter`);
var s3n = () => ({
  state: e,
  dispatch: t
}) => z0n(e, t);
function c3n(e) {
  return Object.prototype.toString.call(e) === `[object RegExp]`;
}

function aB(e, t, n = {
  strict: true
}) {
  let r = Object.keys(t);
  return !r.length || r.every(r => n.strict ? t[r] === e[r] : c3n(t[r]) ? t[r].test(e[r]) : t[r] === e[r]);
}

function l3n(e, t, n = {}) {
  return e.find(e => e.type === t && aB(Object.fromEntries(Object.keys(n).map(t => [t, e.attrs[t]])), n));
}

function u3n(e, t, n = {}) {
  return !!l3n(e, t, n);
}

function d3n(e, t, n) {
  if (!e || !t) return;
  let r = e.parent.childAfter(e.parentOffset);
  if (r.node && r.node.marks.some(e => e.type === t) || (r = e.parent.childBefore(e.parentOffset)), !r.node || !r.node.marks.some(e => e.type === t)) return;
  if (!n) {
    let e = r.node.marks.find(e => e.type === t);
    e && (n = e.attrs);
  }
  if (!l3n([...r.node.marks], t, n)) return;
  let i = r.index,
    a = e.start() + r.offset,
    o = i + 1,
    s = a + r.node.nodeSize;
  for (; i > 0 && u3n([...e.parent.child(i - 1).marks], t, n);) --i, a -= e.parent.child(i).nodeSize;
  for (; o < e.parent.childCount && u3n([...e.parent.child(o).marks], t, n);) s += e.parent.child(o).nodeSize, o += 1;
  return {
    from: a,
    to: s
  };
}

function oB(e, t) {
  if (typeof e == `string`) {
    if (!t.marks[e]) throw Error(`There is no mark type named '${e}'. Maybe you forgot to add the extension?`);
    return t.marks[e];
  }
  return e;
}

var f3n = (e, t) => ({
  tr: n,
  state: r,
  dispatch: i
}) => {
  let a = oB(e, r.schema),
    {
      doc: o,
      selection: s
    } = n,
    {
      $from: c,
      from: l,
      to: u
    } = s;
  if (i) {
    let e = d3n(c, a, t);
    if (e && e.from <= l && e.to >= u) {
      let t = WR.create(o, e.from, e.to);
      n.setSelection(t);
    }
  }
  return true;
};
var p3n = e => t => {
  let n = typeof e == `function` ? e(t) : e;
  for (let e = 0; e < n.length; e += 1) if (n[e](t)) return true;
  return false;
};
function m3n(e) {
  return e instanceof WR;
}

function sB(e = 0, t = 0, n = 0) {
  return Math.min(Math.max(e, t), n);
}

function h3n(e, t = null) {
  if (!t) return null;
  let n = UR.atStart(e),
    r = UR.atEnd(e);
  if (t === `start` || t === true) return n;
  if (t === `end`) return r;
  let i = n.from,
    a = r.to;
  return t === `all` ? WR.create(e, sB(0, i, a), sB(e.content.size, i, a)) : WR.create(e, sB(t, i, a), sB(t, i, a));
}

function g3n() {
  return [`Android`].includes(navigator.platform) || /android/i.test(navigator.userAgent);
}

function cB() {
  return [`iPad Simulator`, `iPhone Simulator`, `iPod Simulator`, `iPad`, `iPhone`, `iPod`].includes(navigator.platform) || navigator.userAgent.includes(`Mac`) && `ontouchend` in document;
}

function _3n() {
  return typeof navigator < `u` && /^((?!chrome|android).)*safari/i.test(navigator.userAgent);
}

var v3n = (e = null, t = {}) => ({
  editor: n,
  view: r,
  tr: i,
  dispatch: a
}) => {
  t = {
    scrollIntoView: true,
    ...t
  };
  let o = () => {
    (cB() || g3n()) && r.dom.focus(), _3n() && !cB() && !g3n() && r.dom.focus({
      preventScroll: true
    }), requestAnimationFrame(() => {
      n.isDestroyed || (r.focus(), t?.scrollIntoView && n.commands.scrollIntoView());
    });
  };
  try {
    if (r.hasFocus() && e === null || e === false) return true;
  } catch {
    return false;
  }
  if (a && e === null && !m3n(n.state.selection)) return o(), true;
  let s = h3n(i.doc, e) || n.state.selection,
    c = n.state.selection.eq(s);
  return a && (c || i.setSelection(s), c && i.storedMarks && i.setStoredMarks(i.storedMarks), o()), true;
};
var y3n = (e, t) => n => e.every((e, r) => t(e, {
  ...n,
  index: r
}));
var b3n = (e, t) => ({
  tr: n,
  commands: r
}) => r.insertContentAt({
  from: n.selection.from,
  to: n.selection.to
}, e, t);
var x3n = e => {
  let t = e.childNodes;
  for (let n = t.length - 1; n >= 0; --n) {
    let r = t[n];
    r.nodeType === 3 && r.nodeValue && /^(\n\s\s|\n)$/.test(r.nodeValue) ? e.removeChild(r) : r.nodeType === 1 && x3n(r);
  }
  return e;
};
function lB(e) {
  if (typeof window > `u`) throw Error(`[tiptap error]: there is no window object available, so this function cannot be used`);
  let t = `<body>${e}</body>`;
  return x3n(new window.DOMParser().parseFromString(t, `text/html`).body);
}

function uB(e, t, n) {
  if (e instanceof yR || e instanceof cR) return e;
  n = {
    slice: true,
    parseOptions: {},
    ...n
  };
  let r = typeof e == `object` && !!e,
    i = typeof e == `string`;
  if (r) try {
    if (Array.isArray(e) && e.length > 0) return cR.fromArray(e.map(e => t.nodeFromJSON(e)));
    let r = t.nodeFromJSON(e);
    return n.errorOnInvalidContent && r.check(), r;
  } catch (r) {
    if (n.errorOnInvalidContent) throw Error(`[tiptap error]: Invalid JSON content`, {
      cause: r
    });
    return console.warn(`[tiptap warn]: Invalid content.`, `Passed value:`, e, `Error:`, r), uB(``, t, n);
  }
  if (i) {
    if (n.errorOnInvalidContent) {
      let r = false,
        i = ``,
        a = new V_n({
          topNode: t.spec.topNode,
          marks: t.spec.marks,
          nodes: t.spec.nodes.append({
            __tiptap__private__unknown__catch__all__node: {
              content: `inline*`,
              group: `block`,
              parseDOM: [{
                tag: `*`,
                getAttrs: e => (r = true, i = typeof e == `string` ? e : e.outerHTML, null)
              }]
            }
          })
        });
      if (n.slice ? xR.fromSchema(a).parseSlice(lB(e), n.parseOptions) : xR.fromSchema(a).parse(lB(e), n.parseOptions), n.errorOnInvalidContent && r) throw Error(`[tiptap error]: Invalid HTML content`, {
        cause: Error(`Invalid element found: ${i}`)
      });
    }
    let r = xR.fromSchema(t);
    return n.slice ? r.parseSlice(lB(e), n.parseOptions).content : r.parse(lB(e), n.parseOptions);
  }
  return uB(``, t, n);
}

function S3n(e, t, n) {
  let r = e.steps.length - 1;
  if (r < t) return;
  let i = e.steps[r];
  if (!(i instanceof NR || i instanceof PR)) return;
  let a = e.mapping.maps[r],
    o = 0;
  a.forEach((e, t, n, r) => {
    o === 0 && (o = r);
  }), e.setSelection(UR.near(e.doc.resolve(o), n));
}

var C3n = e => !(`type` in e);
var w3n = (e, t, n) => ({
  tr: r,
  dispatch: i,
  editor: a
}) => {
  if (i) {
    n = {
      parseOptions: a.options.parseOptions,
      updateSelection: true,
      applyInputRules: false,
      applyPasteRules: false,
      ...n
    };
    let i,
      o = e => {
        a.emit(`contentError`, {
          editor: a,
          error: e,
          disableCollaboration: () => {
            `collaboration` in a.storage && typeof a.storage.collaboration == `object` && a.storage.collaboration && (a.storage.collaboration.isDisabled = true);
          }
        });
      },
      s = {
        preserveWhitespace: `full`,
        ...n.parseOptions
      };
    if (!n.errorOnInvalidContent && !a.options.enableContentCheck && a.options.emitContentError) try {
      uB(t, a.schema, {
        parseOptions: s,
        errorOnInvalidContent: true
      });
    } catch (e) {
      o(e);
    }
    try {
      i = uB(t, a.schema, {
        parseOptions: s,
        errorOnInvalidContent: n.errorOnInvalidContent ?? a.options.enableContentCheck
      });
    } catch (e) {
      return o(e), false;
    }
    let {
        from: c,
        to: l
      } = typeof e == `number` ? {
        from: e,
        to: e
      } : {
        from: e.from,
        to: e.to
      },
      u = true,
      d = true;
    if ((C3n(i) ? i : [i]).forEach(e => {
      e.check(), u = u ? e.isText && e.marks.length === 0 : false, d = d ? e.isBlock : false;
    }), c === l && d) {
      let {
        parent: e
      } = r.doc.resolve(c);
      e.isTextblock && !e.type.spec.code && !e.childCount && (--c, l += 1);
    }
    let f;
    if (u) {
      if (Array.isArray(t)) f = t.map(e => e.text || ``).join(``);else if (t instanceof cR) {
        let e = ``;
        t.forEach(t => {
          t.text && (e += t.text);
        }), f = e;
      } else f = typeof t == `object` && t && t.text ? t.text : t;
      r.insertText(f, c, l);
    } else {
      f = i;
      let e = r.doc.resolve(c),
        t = e.node(),
        n = e.parentOffset === 0,
        a = t.isText || t.isTextblock,
        o = t.content.size > 0;
      n && a && o && d && (c = Math.max(0, c - 1)), r.replaceWith(c, l, f);
    }
    n.updateSelection && S3n(r, r.steps.length - 1, -1), n.applyInputRules && r.setMeta(`applyInputRules`, {
      from: c,
      text: f
    }), n.applyPasteRules && r.setMeta(`applyPasteRules`, {
      from: c,
      text: f
    });
  }
  return true;
};
function T3n(e) {
  for (let t = 0; t < e.edgeCount; t += 1) {
    let {
      type: n
    } = e.edge(t);
    if (n.isTextblock && !n.hasRequiredAttrs()) return n;
  }
  return null;
}

var E3n = (e = {}) => ({
  tr: t,
  dispatch: n,
  editor: r
}) => {
  let {
      pos: i,
      attrs: a,
      content: o,
      updateSelection: s = true
    } = e,
    c;
  c = typeof i == `number` ? t.doc.resolve(i) : i || t.selection.$from;
  let l = T3n(c.parent.contentMatchAt(c.index()));
  if (!l) return false;
  let u = Object.keys(l.spec.attrs || {}),
    d = a ? Object.fromEntries(Object.entries(a).filter(([e]) => u.includes(e))) : {},
    f;
  if (o) {
    let e = uB(o, r.schema);
    f = l.createAndFill(d, e);
  } else f = l.createAndFill(d);
  return f ? (n && (t.insert(c.pos, f), s && S3n(t, t.steps.length - 1, -1)), true) : false;
};
var D3n = () => ({
  state: e,
  dispatch: t
}) => P0n(e, t);
var O3n = () => ({
  state: e,
  dispatch: t
}) => F0n(e, t);
var k3n = () => ({
  state: e,
  dispatch: t
}) => w0n(e, t);
var A3n = () => ({
  state: e,
  dispatch: t
}) => j0n(e, t);
var j3n = () => ({
  state: e,
  dispatch: t,
  tr: n
}) => {
  try {
    let r = RR(e.doc, e.selection.$from.pos, -1);
    return r != null && (n.join(r, 2), t && t(n), true);
  } catch {
    return false;
  }
};
var M3n = () => ({
  state: e,
  dispatch: t,
  tr: n
}) => {
  try {
    let r = RR(e.doc, e.selection.$from.pos, 1);
    return r != null && (n.join(r, 2), t && t(n), true);
  } catch {
    return false;
  }
};
var N3n = () => ({
  state: e,
  dispatch: t
}) => T0n(e, t);
var P3n = () => ({
  state: e,
  dispatch: t
}) => E0n(e, t);
function F3n() {
  return typeof navigator < `u` && /Mac/.test(navigator.platform);
}

function I3n(e) {
  let t = e.split(/-(?!$)/),
    n = t[t.length - 1];
  n === `Space` && (n = ` `);
  let r, i, a, o;
  for (let e = 0; e < t.length - 1; e += 1) {
    let n = t[e];
    if (/^(cmd|meta|m)$/i.test(n)) o = true;else if (/^a(lt)?$/i.test(n)) r = true;else if (/^(c|ctrl|control)$/i.test(n)) i = true;else if (/^s(hift)?$/i.test(n)) a = true;else if (/^mod$/i.test(n)) cB() || F3n() ? o = true : i = true;else throw Error(`Unrecognized modifier name: ${n}`);
  }
  return r && (n = `Alt-${n}`), i && (n = `Ctrl-${n}`), o && (n = `Meta-${n}`), a && (n = `Shift-${n}`), n;
}

var L3n = e => ({
  editor: t,
  view: n,
  tr: r,
  dispatch: i
}) => {
  let a = I3n(e).split(/-(?!$)/),
    o = a.find(e => ![`Alt`, `Ctrl`, `Meta`, `Shift`].includes(e)),
    s = new KeyboardEvent(`keydown`, {
      key: o === `Space` ? ` ` : o,
      altKey: a.includes(`Alt`),
      ctrlKey: a.includes(`Ctrl`),
      metaKey: a.includes(`Meta`),
      shiftKey: a.includes(`Shift`),
      bubbles: true,
      cancelable: true
    });
  return t.captureTransaction(() => {
    n.someProp(`handleKeyDown`, e => e(n, s));
  })?.steps.forEach(e => {
    let t = e.map(r.mapping);
    t && i && r.maybeStep(t);
  }), true;
};
function dB(e, t, n = {}) {
  let {
      from: r,
      to: i,
      empty: a
    } = e.selection,
    o = t ? iB(t, e.schema) : null,
    s = [];
  e.doc.nodesBetween(r, i, (e, t) => {
    if (e.isText) return;
    let n = Math.max(r, t),
      a = Math.min(i, t + e.nodeSize);
    s.push({
      node: e,
      from: n,
      to: a
    });
  });
  let c = i - r,
    l = s.filter(e => !o || o.name === e.node.type.name).filter(e => aB(e.node.attrs, n, {
      strict: false
    }));
  return a ? !!l.length : l.reduce((e, t) => e + t.to - t.from, 0) >= c;
}

var R3n = (e, t = {}) => ({
  state: n,
  dispatch: r
}) => dB(n, iB(e, n.schema), t) ? I0n(n, r) : false;
var z3n = () => ({
  state: e,
  dispatch: t
}) => V0n(e, t);
var B3n = e => ({
  state: t,
  dispatch: n
}) => ovn(iB(e, t.schema))(t, n);
var V3n = () => ({
  state: e,
  dispatch: t
}) => L0n(e, t);
function fB(e, t) {
  return t.nodes[e] ? `node` : t.marks[e] ? `mark` : null;
}

function H3n(e, t) {
  let n = typeof t == `string` ? [t] : t;
  return Object.keys(e).reduce((t, r) => (n.includes(r) || (t[r] = e[r]), t), {});
}

var U3n = (e, t) => ({
  tr: n,
  state: r,
  dispatch: i
}) => {
  let a = null,
    o = null,
    s = fB(typeof e == `string` ? e : e.name, r.schema);
  if (!s) return false;
  s === `node` && (a = iB(e, r.schema)), s === `mark` && (o = oB(e, r.schema));
  let c = false;
  return n.selection.ranges.forEach(e => {
    r.doc.nodesBetween(e.$from.pos, e.$to.pos, (e, r) => {
      a && a === e.type && (c = true, i && n.setNodeMarkup(r, void 0, H3n(e.attrs, t))), o && e.marks.length && e.marks.forEach(a => {
        o === a.type && (c = true, i && n.addMark(r, r + e.nodeSize, o.create(H3n(a.attrs, t))));
      });
    });
  }), c;
};
var W3n = () => ({
  tr: e,
  dispatch: t
}) => (t && e.scrollIntoView(), true);
var G3n = () => ({
  tr: e,
  dispatch: t
}) => {
  if (t) {
    let t = new KR(e.doc);
    e.setSelection(t);
  }
  return true;
};
var K3n = () => ({
  state: e,
  dispatch: t
}) => O0n(e, t);
var q3n = () => ({
  state: e,
  dispatch: t
}) => M0n(e, t);
var J3n = () => ({
  state: e,
  dispatch: t
}) => W0n(e, t);
var Y3n = () => ({
  state: e,
  dispatch: t
}) => X0n(e, t);
var X3n = () => ({
  state: e,
  dispatch: t
}) => Y0n(e, t);
function Z3n(e, t, n = {}, r = {}) {
  return uB(e, t, {
    slice: false,
    parseOptions: n,
    errorOnInvalidContent: r.errorOnInvalidContent
  });
}

var Q3n = (e, {
  errorOnInvalidContent: t,
  emitUpdate: n = true,
  parseOptions: r = {}
} = {}) => ({
  editor: i,
  tr: a,
  dispatch: o,
  commands: s
}) => {
  let {
    doc: c
  } = a;
  if (r.preserveWhitespace !== `full`) {
    let s = Z3n(e, i.schema, r, {
      errorOnInvalidContent: t ?? i.options.enableContentCheck
    });
    return o && a.replaceWith(0, c.content.size, s).setMeta(`preventUpdate`, !n), true;
  }
  return o && a.setMeta(`preventUpdate`, !n), s.insertContentAt({
    from: 0,
    to: c.content.size
  }, e, {
    parseOptions: r,
    errorOnInvalidContent: t ?? i.options.enableContentCheck
  });
};
function $3n(e, t) {
  let n = oB(t, e.schema),
    {
      from: r,
      to: i,
      empty: a
    } = e.selection,
    o = [];
  a ? (e.storedMarks && o.push(...e.storedMarks), o.push(...e.selection.$head.marks())) : e.doc.nodesBetween(r, i, e => {
    o.push(...e.marks);
  });
  let s = o.find(e => e.type.name === n.name);
  return s ? {
    ...s.attrs
  } : {};
}

function e6n(e, t) {
  let n = new n0n(e);
  return t.forEach(e => {
    e.steps.forEach(e => {
      n.step(e);
    });
  }), n;
}

function t6n(e, t) {
  for (let n = e.depth; n > 0; --n) {
    let r = e.node(n);
    if (t(r)) return {
      pos: n > 0 ? e.before(n) : 0,
      start: e.start(n),
      depth: n,
      node: r
    };
  }
}

function n6n(e) {
  return t => t6n(t.$from, e);
}

function pB(e, t, n) {
  return e.config[t] === void 0 && e.parent ? pB(e.parent, t, n) : typeof e.config[t] == `function` ? e.config[t].bind({
    ...n,
    parent: e.parent ? pB(e.parent, t, n) : null
  }) : e.config[t];
}

function r6n(e) {
  return e.map(e => {
    let t = pB(e, `addExtensions`, {
      name: e.name,
      options: e.options,
      storage: e.storage
    });
    return t ? [e, ...r6n(t())] : e;
  }).flat(10);
}

function i6n(e, t) {
  let n = TR.fromSchema(t).serializeFragment(e),
    r = document.implementation.createHTMLDocument().createElement(`div`);
  return r.appendChild(n), r.innerHTML;
}

function a6n(e) {
  return typeof e == `function`;
}

function mB(e, t = void 0, ...n) {
  return a6n(e) ? t ? e.bind(t)(...n) : e(...n) : e;
}

function o6n(e = {}) {
  return Object.keys(e).length === 0 && e.constructor === Object;
}

function hB(e) {
  return {
    baseExtensions: e.filter(e => e.type === `extension`),
    nodeExtensions: e.filter(e => e.type === `node`),
    markExtensions: e.filter(e => e.type === `mark`)
  };
}

function s6n(e) {
  let t = [],
    {
      nodeExtensions: n,
      markExtensions: r
    } = hB(e),
    i = [...n, ...r],
    a = {
      default: null,
      validate: void 0,
      rendered: true,
      renderHTML: null,
      parseHTML: null,
      keepOnSplit: true,
      isRequired: false
    },
    o = n.filter(e => e.name !== `text`).map(e => e.name),
    s = r.map(e => e.name),
    c = [...o, ...s];
  return e.forEach(e => {
    let n = pB(e, `addGlobalAttributes`, {
      name: e.name,
      options: e.options,
      storage: e.storage,
      extensions: i
    });
    n && n().forEach(e => {
      let n;
      n = Array.isArray(e.types) ? e.types : e.types === `*` ? c : e.types === `nodes` ? o : e.types === `marks` ? s : [], n.forEach(n => {
        Object.entries(e.attributes).forEach(([e, r]) => {
          t.push({
            type: n,
            name: e,
            attribute: {
              ...a,
              ...r
            }
          });
        });
      });
    });
  }), i.forEach(e => {
    let n = pB(e, `addAttributes`, {
      name: e.name,
      options: e.options,
      storage: e.storage
    });
    if (!n) return;
    let r = n();
    Object.entries(r).forEach(([n, r]) => {
      let i = {
        ...a,
        ...r
      };
      typeof i?.default == `function` && (i.default = i.default()), i?.isRequired && i?.default === void 0 && delete i.default, t.push({
        type: e.name,
        name: n,
        attribute: i
      });
    });
  }), t;
}

function c6n(e) {
  let t = [],
    n = ``,
    r = false,
    i = false,
    a = 0,
    o = e.length;
  for (let s = 0; s < o; s += 1) {
    let o = e[s];
    if (o === `'` && !i) r = !r, n += o;else if (o === `"` && !r) i = !i, n += o;else {
      if (!r && !i) {
        if (o === `(`) {
          a += 1, n += o;
          continue;
        }
        if (o === `)` && a > 0) {
          --a, n += o;
          continue;
        }
        if (o === `;` && a === 0) {
          t.push(n), n = ``;
          continue;
        }
      }
      n += o;
    }
  }
  return n && t.push(n), t;
}

function l6n(e) {
  let t = [],
    n = c6n(e || ``),
    r = n.length;
  for (let e = 0; e < r; e += 1) {
    let r = n[e],
      i = r.indexOf(`:`);
    if (i === -1) continue;
    let a = r.slice(0, i).trim(),
      o = r.slice(i + 1).trim();
    a && o && t.push([a, o]);
  }
  return t;
}

function u6n(...e) {
  return e.filter(e => !!e).reduce((e, t) => {
    let n = {
      ...e
    };
    return Object.entries(t).forEach(([e, t]) => {
      if (!n[e]) n[e] = t;else if (e === `class`) {
        let r = t ? String(t).split(` `) : [],
          i = n[e] ? n[e].split(` `) : [],
          a = r.filter(e => !i.includes(e));
        n[e] = [...i, ...a].join(` `);
      } else if (e === `style`) {
        let r = new Map([...l6n(n[e]), ...l6n(t)]);
        n[e] = Array.from(r.entries()).map(([e, t]) => `${e}: ${t}`).join(`; `);
      } else n[e] = t;
    }), n;
  }, {});
}

function gB(e, t) {
  return t.filter(t => t.type === e.type.name).filter(e => e.attribute.rendered).map(t => t.attribute.renderHTML ? t.attribute.renderHTML(e.attrs) || {} : {
    [t.name]: e.attrs[t.name]
  }).reduce((e, t) => u6n(e, t), {});
}

function d6n(e) {
  return typeof e == `string` ? e.match(/^[+-]?(?:\d*\.)?\d+$/) ? Number(e) : e === `true` || e !== `false` && e : e;
}

function f6n(e, t) {
  return `style` in e ? e : {
    ...e,
    getAttrs: n => {
      let r = e.getAttrs ? e.getAttrs(n) : e.attrs;
      if (r === false) return false;
      let i = t.reduce((e, t) => {
        let r = t.attribute.parseHTML ? t.attribute.parseHTML(n) : d6n(n.getAttribute(t.name));
        return r == null ? e : {
          ...e,
          [t.name]: r
        };
      }, {});
      return {
        ...r,
        ...i
      };
    }
  };
}

function p6n(e) {
  return Object.fromEntries(Object.entries(e).filter(([e, t]) => e === `attrs` && o6n(t) ? false : t != null));
}

function m6n(e) {
  let t = {};
  return !e?.attribute?.isRequired && `default` in (e?.attribute || {}) && (t.default = e.attribute.default), e?.attribute?.validate !== void 0 && (t.validate = e.attribute.validate), [e.name, t];
}

function h6n(e, t) {
  let n = s6n(e),
    {
      nodeExtensions: r,
      markExtensions: i
    } = hB(e);
  return new V_n({
    topNode: r.find(e => pB(e, `topNode`))?.name,
    nodes: Object.fromEntries(r.map(r => {
      let i = n.filter(e => e.type === r.name),
        a = {
          name: r.name,
          options: r.options,
          storage: r.storage,
          editor: t
        },
        o = p6n({
          ...e.reduce((e, t) => {
            let n = pB(t, `extendNodeSchema`, a);
            return {
              ...e,
              ...(n ? n(r) : {})
            };
          }, {}),
          content: mB(pB(r, `content`, a)),
          marks: mB(pB(r, `marks`, a)),
          group: mB(pB(r, `group`, a)),
          inline: mB(pB(r, `inline`, a)),
          atom: mB(pB(r, `atom`, a)),
          selectable: mB(pB(r, `selectable`, a)),
          draggable: mB(pB(r, `draggable`, a)),
          code: mB(pB(r, `code`, a)),
          whitespace: mB(pB(r, `whitespace`, a)),
          linebreakReplacement: mB(pB(r, `linebreakReplacement`, a)),
          defining: mB(pB(r, `defining`, a)),
          isolating: mB(pB(r, `isolating`, a)),
          attrs: Object.fromEntries(i.map(m6n))
        }),
        s = mB(pB(r, `parseHTML`, a));
      s && (o.parseDOM = s.map(e => f6n(e, i)));
      let c = pB(r, `renderHTML`, a);
      c && (o.toDOM = e => c({
        node: e,
        HTMLAttributes: gB(e, i)
      }));
      let l = pB(r, `renderText`, a);
      return l && (o.toText = l), [r.name, o];
    })),
    marks: Object.fromEntries(i.map(r => {
      let i = n.filter(e => e.type === r.name),
        a = {
          name: r.name,
          options: r.options,
          storage: r.storage,
          editor: t
        },
        o = p6n({
          ...e.reduce((e, t) => {
            let n = pB(t, `extendMarkSchema`, a);
            return {
              ...e,
              ...(n ? n(r) : {})
            };
          }, {}),
          inclusive: mB(pB(r, `inclusive`, a)),
          excludes: mB(pB(r, `excludes`, a)),
          group: mB(pB(r, `group`, a)),
          spanning: mB(pB(r, `spanning`, a)),
          code: mB(pB(r, `code`, a)),
          attrs: Object.fromEntries(i.map(m6n))
        }),
        s = mB(pB(r, `parseHTML`, a));
      s && (o.parseDOM = s.map(e => f6n(e, i)));
      let c = pB(r, `renderHTML`, a);
      return c && (o.toDOM = e => c({
        mark: e,
        HTMLAttributes: gB(e, i)
      })), [r.name, o];
    }))
  });
}

function g6n(e) {
  let t = e.filter((t, n) => e.indexOf(t) !== n);
  return Array.from(new Set(t));
}

function _B(e) {
  return e.sort((e, t) => {
    let n = pB(e, `priority`) || 100,
      r = pB(t, `priority`) || 100;
    return n > r ? -1 : +(n < r);
  });
}

function _6n(e) {
  let t = _B(r6n(e)),
    n = g6n(t.map(e => e.name));
  return n.length && console.warn(`[tiptap warn]: Duplicate extension names found: [${n.map(e => `'${e}'`).join(`, `)}]. This can lead to issues.`), t;
}

function v6n(e, t, n) {
  let {
      from: r,
      to: i
    } = t,
    {
      blockSeparator: a = `

`,
      textSerializers: o = {}
    } = n || {},
    s = ``;
  return e.nodesBetween(r, i, (e, n, c, l) => {
    e.isBlock && n > r && (s += a);
    let u = o?.[e.type.name];
    if (u) return c && (s += u({
      node: e,
      pos: n,
      parent: c,
      index: l,
      range: t
    })), false;
    e.isText && (s += e?.text?.slice(Math.max(r, n) - n, i - n));
  }), s;
}

function y6n(e, t) {
  return v6n(e, {
    from: 0,
    to: e.content.size
  }, t);
}

function b6n(e) {
  return Object.fromEntries(Object.entries(e.nodes).filter(([, e]) => e.spec.toText).map(([e, t]) => [e, t.spec.toText]));
}

function x6n(e, t) {
  let n = iB(t, e.schema),
    {
      from: r,
      to: i
    } = e.selection,
    a = [];
  e.doc.nodesBetween(r, i, e => {
    a.push(e);
  });
  let o = a.reverse().find(e => e.type.name === n.name);
  return o ? {
    ...o.attrs
  } : {};
}

function S6n(e, t) {
  let n = fB(typeof t == `string` ? t : t.name, e.schema);
  return n === `node` ? x6n(e, t) : n === `mark` ? $3n(e, t) : {};
}

function C6n(e, t = JSON.stringify) {
  let n = {};
  return e.filter(e => {
    let r = t(e);
    return Object.prototype.hasOwnProperty.call(n, r) ? false : n[r] = true;
  });
}

function w6n(e) {
  let t = C6n(e);
  return t.length === 1 ? t : t.filter((e, n) => !t.filter((e, t) => t !== n).some(t => e.oldRange.from >= t.oldRange.from && e.oldRange.to <= t.oldRange.to && e.newRange.from >= t.newRange.from && e.newRange.to <= t.newRange.to));
}

function T6n(e) {
  let {
      mapping: t,
      steps: n
    } = e,
    r = [];
  return t.maps.forEach((e, i) => {
    let a = [];
    if (e.ranges.length) e.forEach((e, t) => {
      a.push({
        from: e,
        to: t
      });
    });else {
      let {
        from: e,
        to: t
      } = n[i];
      if (e === void 0 || t === void 0) return;
      a.push({
        from: e,
        to: t
      });
    }
    a.forEach(({
      from: e,
      to: n
    }) => {
      let a = t.slice(i).map(e, -1),
        o = t.slice(i).map(n),
        s = t.invert().map(a, -1),
        c = t.invert().map(o);
      r.push({
        oldRange: {
          from: s,
          to: c
        },
        newRange: {
          from: a,
          to: o
        }
      });
    });
  }), w6n(r);
}

function vB(e, t) {
  return t.nodes[e] || t.marks[e] || null;
}

function yB(e, t, n) {
  return Object.fromEntries(Object.entries(n).filter(([n]) => {
    let r = e.find(e => e.type === t && e.name === n);
    return r ? r.attribute.keepOnSplit : false;
  }));
}

var E6n = (e, t = 500) => {
  let n = ``,
    r = e.parentOffset;
  return e.parent.nodesBetween(Math.max(0, r - t), r, (e, t, i, a) => {
    var o;
    let s = (o = e.type.spec).toText?.call(o, {
      node: e,
      pos: t,
      parent: i,
      index: a
    }) || e.textContent || `%leaf%`;
    n += e.isAtom && !e.isText ? s : s.slice(0, Math.max(0, r - t));
  }), n;
};
function D6n(e, t, n = {}) {
  let {
      empty: r,
      ranges: i
    } = e.selection,
    a = t ? oB(t, e.schema) : null;
  if (r) return !!(e.storedMarks || e.selection.$from.marks()).filter(e => !a || a.name === e.type.name).find(e => aB(e.attrs, n, {
    strict: false
  }));
  let o = 0,
    s = [];
  if (i.forEach(({
    $from: t,
    $to: n
  }) => {
    let r = t.pos,
      i = n.pos;
    e.doc.nodesBetween(r, i, (e, t) => {
      if (a && e.inlineContent && !e.type.allowsMarkType(a)) return false;
      if (!e.isText && !e.marks.length) return;
      let n = Math.max(r, t),
        c = Math.min(i, t + e.nodeSize),
        l = c - n;
      o += l, s.push(...e.marks.map(e => ({
        mark: e,
        from: n,
        to: c
      })));
    });
  }), o === 0) return false;
  let c = s.filter(e => !a || a.name === e.mark.type.name).filter(e => aB(e.mark.attrs, n, {
      strict: false
    })).reduce((e, t) => e + t.to - t.from, 0),
    l = s.filter(e => !a || e.mark.type !== a && e.mark.type.excludes(a)).reduce((e, t) => e + t.to - t.from, 0);
  return (c > 0 ? c + l : c) >= o;
}

function O6n(e, t, n = {}) {
  if (!t) return dB(e, null, n) || D6n(e, null, n);
  let r = fB(t, e.schema);
  return r === `node` ? dB(e, t, n) : r === `mark` && D6n(e, t, n);
}

function k6n(e, t) {
  return Array.isArray(t) ? t.some(t => (typeof t == `string` ? t : t.name) === e.name) : t;
}

function A6n(e, t) {
  let {
      nodeExtensions: n
    } = hB(t),
    r = n.find(t => t.name === e);
  if (!r) return false;
  let i = mB(pB(r, `group`, {
    name: r.name,
    options: r.options,
    storage: r.storage
  }));
  return typeof i == `string` && i.split(` `).includes(`list`);
}

function bB(e, {
  checkChildren: t = true,
  ignoreWhitespace: n = false
} = {}) {
  if (n) {
    if (e.type.name === `hardBreak`) return true;
    if (e.isText) return !/\S/.test(e.text ?? ``);
  }
  if (e.isText) return !e.text;
  if (e.isAtom || e.isLeaf) return false;
  if (e.content.childCount === 0) return true;
  if (t) {
    let r = true;
    return e.content.forEach(e => {
      r !== false && (bB(e, {
        ignoreWhitespace: n,
        checkChildren: t
      }) || (r = false));
    }), r;
  }
  return false;
}

function j6n(e) {
  return e instanceof GR;
}

function M6n({
  selection: e,
  pos: t,
  nodeSize: n,
  selectedOnTextSelection: r = false
}) {
  let {
    from: i,
    to: a
  } = e;
  return !!(i <= t && a >= t + n || r && m3n(e) && i > t && a < t + n);
}

var N6n = class e {
  constructor(e) {
    this.position = e;
  }
  static fromJSON(t) {
    return new e(t.position);
  }
  toJSON() {
    return {
      position: this.position
    };
  }
};
function P6n(e, t) {
  let n = t.mapping.mapResult(e.position);
  return {
    position: new N6n(n.pos),
    mapResult: n
  };
}

function F6n(e) {
  return new N6n(e);
}

function I6n(e, t, n) {
  let {
      selection: r
    } = t,
    i = null;
  if (m3n(r) && (i = r.$cursor), i) {
    let t = e.storedMarks ?? i.marks();
    return i.parent.type.allowsMarkType(n) && (!!n.isInSet(t) || !t.some(e => e.type.excludes(n)));
  }
  let {
    ranges: a
  } = r;
  return a.some(({
    $from: t,
    $to: r
  }) => {
    let i = t.depth === 0 && e.doc.inlineContent && e.doc.type.allowsMarkType(n);
    return e.doc.nodesBetween(t.pos, r.pos, (e, t, r) => {
      if (i) return false;
      if (e.isInline) {
        let t = !r || r.type.allowsMarkType(n),
          a = !!n.isInSet(e.marks) || !e.marks.some(e => e.type.excludes(n));
        i = t && a;
      }
      return !i;
    }), i;
  });
}

var L6n = (e, t = {}) => ({
  tr: n,
  state: r,
  dispatch: i
}) => {
  let {
      selection: a
    } = n,
    {
      empty: o,
      ranges: s
    } = a,
    c = oB(e, r.schema);
  if (i) {
    if (o) {
      let e = $3n(r, c);
      n.addStoredMark(c.create({
        ...e,
        ...t
      }));
    } else s.forEach(e => {
      let i = e.$from.pos,
        a = e.$to.pos;
      r.doc.nodesBetween(i, a, (e, r) => {
        let o = Math.max(r, i),
          s = Math.min(r + e.nodeSize, a);
        e.marks.find(e => e.type === c) ? e.marks.forEach(e => {
          c === e.type && n.addMark(o, s, c.create({
            ...e.attrs,
            ...t
          }));
        }) : n.addMark(o, s, c.create(t));
      });
    });
  }
  return I6n(r, n, c);
};
var R6n = (e, t) => ({
  tr: n
}) => (n.setMeta(e, t), true);
var z6n = (e, t = {}) => ({
  state: n,
  dispatch: r,
  chain: i
}) => {
  let a = iB(e, n.schema),
    o;
  return n.selection.$anchor.sameParent(n.selection.$head) && (o = n.selection.$anchor.parent.attrs), a.isTextblock ? i().command(({
    commands: e
  }) => Q0n(a, {
    ...o,
    ...t
  })(n) ? true : e.clearNodes()).command(({
    state: e
  }) => Q0n(a, {
    ...o,
    ...t
  })(e, r)).run() : (console.warn(`[tiptap warn]: Currently "setNode()" only supports text block nodes.`), false);
};
var B6n = e => ({
  tr: t,
  dispatch: n
}) => {
  if (n) {
    let {
        doc: n
      } = t,
      r = sB(e, 0, n.content.size),
      i = GR.create(n, r);
    t.setSelection(i);
  }
  return true;
};
var V6n = (e, t) => ({
  tr: n,
  state: r,
  dispatch: i
}) => {
  let {
      selection: a
    } = r,
    o,
    s;
  return typeof t == `number` ? (o = t, s = t) : t && `from` in t && `to` in t ? (o = t.from, s = t.to) : (o = a.from, s = a.to), i && n.doc.nodesBetween(o, s, (t, r) => {
    t.isText || n.setNodeMarkup(r, void 0, {
      ...t.attrs,
      dir: e
    });
  }), true;
};
var H6n = e => ({
  tr: t,
  dispatch: n
}) => {
  if (n) {
    let {
        doc: n
      } = t,
      {
        from: r,
        to: i
      } = typeof e == `number` ? {
        from: e,
        to: e
      } : e,
      a = WR.atStart(n).from,
      o = WR.atEnd(n).to,
      s = sB(r, a, o),
      c = sB(i, a, o),
      l = WR.create(n, s, c);
    t.setSelection(l);
  }
  return true;
};
var U6n = e => ({
  state: t,
  dispatch: n
}) => lvn(iB(e, t.schema))(t, n);
function W6n(e, t) {
  let n = e.storedMarks || e.selection.$to.parentOffset && e.selection.$from.marks();
  if (n) {
    let r = n.filter(e => t?.includes(e.type.name));
    e.tr.ensureMarks(r);
  }
}

var G6n = ({
  keepMarks: e = true
} = {}) => ({
  tr: t,
  state: n,
  dispatch: r,
  editor: i
}) => {
  let {
      selection: a,
      doc: o
    } = t,
    {
      $from: s,
      $to: c
    } = a,
    l = yB(i.extensionManager.attributes, s.node().type.name, s.node().attrs);
  if (a instanceof GR && a.node.isBlock) return !s.parentOffset || !IR(o, s.pos) ? false : (r && (e && W6n(n, i.extensionManager.splittableMarks), t.split(s.pos).scrollIntoView()), true);
  if (!s.parent.isBlock) return false;
  let u = c.parentOffset === c.parent.content.size,
    d = s.depth === 0 ? void 0 : T3n(s.node(-1).contentMatchAt(s.indexAfter(-1))),
    f = u && d ? [{
      type: d,
      attrs: l
    }] : void 0,
    p = IR(t.doc, t.mapping.map(s.pos), 1, f);
  if (!f && !p && IR(t.doc, t.mapping.map(s.pos), 1, d ? [{
    type: d
  }] : void 0) && (p = true, f = d ? [{
    type: d,
    attrs: l
  }] : void 0), r) {
    if (p && (a instanceof WR && t.deleteSelection(), t.split(t.mapping.map(s.pos), 1, f), d && !u && !s.parentOffset && s.parent.type !== d)) {
      let e = t.mapping.map(s.before()),
        n = t.doc.resolve(e);
      s.node(-1).canReplaceWith(n.index(), n.index() + 1, d) && t.setNodeMarkup(t.mapping.map(s.before()), d);
    }
    e && W6n(n, i.extensionManager.splittableMarks), t.scrollIntoView();
  }
  return p;
};
var K6n = (e, t = {}) => ({
  tr: n,
  state: r,
  dispatch: i,
  editor: a
}) => {
  let o = iB(e, r.schema),
    {
      $from: s,
      $to: c
    } = r.selection,
    l = r.selection.node;
  if (l && l.isBlock || s.depth < 2 || !s.sameParent(c)) return false;
  let u = s.node(-1);
  if (u.type !== o) return false;
  let d = a.extensionManager.attributes;
  if (s.parent.content.size === 0 && s.node(-1).childCount === s.indexAfter(-1)) {
    if (s.depth === 2 || s.node(-3).type !== o || s.index(-2) !== s.node(-2).childCount - 1) return false;
    if (i) {
      let e = cR.empty,
        r = s.index(-1) ? 1 : s.index(-2) ? 2 : 3;
      for (let t = s.depth - r; t >= s.depth - 3; --t) e = cR.from(s.node(t).copy(e));
      let i = s.indexAfter(-1) < s.node(-2).childCount ? 1 : s.indexAfter(-2) < s.node(-3).childCount ? 2 : 3,
        a = {
          ...yB(d, s.node().type.name, s.node().attrs),
          ...t
        },
        c = o.contentMatch.defaultType?.createAndFill(a) || void 0;
      e = e.append(cR.from(o.createAndFill(null, c) || void 0));
      let l = s.before(s.depth - (r - 1));
      n.replace(l, s.after(-i), new pR(e, 4 - r, 0));
      let u = -1;
      n.doc.nodesBetween(l, n.doc.content.size, (e, t) => {
        if (u > -1) return false;
        e.isTextblock && e.content.size === 0 && (u = t + 1);
      }), u > -1 && n.setSelection(WR.near(n.doc.resolve(u))), n.scrollIntoView();
    }
    return true;
  }
  let f = c.pos === s.end() ? u.contentMatchAt(0).defaultType : null,
    p = {
      ...yB(d, u.type.name, u.attrs),
      ...t
    },
    m = {
      ...yB(d, s.node().type.name, s.node().attrs),
      ...t
    };
  n.delete(s.pos, c.pos);
  let h = f ? [{
    type: o,
    attrs: p
  }, {
    type: f,
    attrs: m
  }] : [{
    type: o,
    attrs: p
  }];
  if (!IR(n.doc, s.pos, 2)) return false;
  if (i) {
    let {
        selection: e,
        storedMarks: t
      } = r,
      {
        splittableMarks: o
      } = a.extensionManager,
      c = t || e.$to.parentOffset && e.$from.marks();
    if (n.split(s.pos, 2, h).scrollIntoView(), !c || !i) return true;
    let l = c.filter(e => o.includes(e.type.name));
    n.ensureMarks(l);
  }
  return true;
};
function q6n(e) {
  return !e || e === `1` ? null : e;
}

function J6n(e, t) {
  return q6n(e) === q6n(t);
}

var Y6n = (e, t) => {
  let n = n6n(e => e.type === t)(e.selection);
  if (!n) return true;
  let r = e.doc.resolve(Math.max(0, n.pos - 1)).before(n.depth);
  if (r === void 0) return true;
  let i = e.doc.nodeAt(r);
  return !(n.node.type === i?.type && LR(e.doc, n.pos)) || !J6n(n.node.attrs.type, i?.attrs.type) || e.join(n.pos), true;
};
var X6n = (e, t) => {
  let n = n6n(e => e.type === t)(e.selection);
  if (!n) return true;
  let r = e.doc.resolve(n.start).after(n.depth);
  if (r === void 0) return true;
  let i = e.doc.nodeAt(r);
  return !(n.node.type === i?.type && LR(e.doc, r)) || !J6n(n.node.attrs.type, i?.attrs.type) || e.join(r), true;
};
function Z6n(e) {
  let t = e.doc,
    n = t.firstChild;
  if (!n) return null;
  let r = t.resolve(1),
    i = t.resolve(n.nodeSize - 1);
  return WR.between(r, i);
}

var Q6n = (e, t, n, r = {}) => ({
  editor: i,
  tr: a,
  state: o,
  dispatch: s,
  chain: c,
  commands: l,
  can: u
}) => {
  let {
      extensions: d,
      splittableMarks: f
    } = i.extensionManager,
    p = iB(e, o.schema),
    m = iB(t, o.schema),
    {
      selection: h,
      storedMarks: g
    } = o,
    {
      $from: _,
      $to: v
    } = h,
    y = _.blockRange(v),
    b = g || h.$to.parentOffset && h.$from.marks();
  if (!y) return false;
  let x = n6n(e => A6n(e.type.name, d))(h),
    S = h.from === 0 && h.to === o.doc.content.size,
    C = o.doc.content.content,
    w = C.length === 1 ? C[0] : null,
    T = S && w && A6n(w.type.name, d) ? {
      node: w,
      pos: 0,
      depth: 0
    } : null,
    E = x ?? T,
    D = !!x && y.depth >= 1 && y.depth - x.depth <= 1,
    O = !!T;
  if ((D || O) && E) {
    if (E.node.type === p) return S && O ? c().command(({
      tr: e,
      dispatch: t
    }) => {
      let n = Z6n(e);
      return n ? (e.setSelection(n), t && t(e), true) : false;
    }).liftListItem(m).run() : l.liftListItem(m);
    if (A6n(E.node.type.name, d) && p.validContent(E.node.content)) return c().command(() => (a.setNodeMarkup(E.pos, p), true)).command(() => Y6n(a, p)).command(() => X6n(a, p)).run();
  }
  return !n || !b || !s ? c().command(() => u().wrapInList(p, r) ? true : l.clearNodes()).wrapInList(p, r).command(() => Y6n(a, p)).command(() => X6n(a, p)).run() : c().command(() => {
    let e = u().wrapInList(p, r),
      t = b.filter(e => f.includes(e.type.name));
    return a.ensureMarks(t), e ? true : l.clearNodes();
  }).wrapInList(p, r).command(() => Y6n(a, p)).command(() => X6n(a, p)).run();
};
var $6n = (e, t = {}, n = {}) => ({
  state: r,
  commands: i
}) => {
  let {
      extendEmptyMarkRange: a = false
    } = n,
    o = oB(e, r.schema);
  return D6n(r, o, t) ? i.unsetMark(o, {
    extendEmptyMarkRange: a
  }) : i.setMark(o, t);
};
var ebn = (e, t, n = {}) => ({
  state: r,
  commands: i
}) => {
  let a = iB(e, r.schema),
    o = iB(t, r.schema),
    s = dB(r, a, n),
    c;
  return r.selection.$anchor.sameParent(r.selection.$head) && (c = r.selection.$anchor.parent.attrs), s ? i.setNode(o, c) : i.setNode(a, {
    ...c,
    ...n
  });
};
var tbn = (e, t = {}) => ({
  state: n,
  commands: r
}) => {
  let i = iB(e, n.schema);
  return dB(n, i, t) ? r.lift(i) : r.wrapIn(i, t);
};
var nbn = () => ({
  state: e,
  dispatch: t
}) => {
  let n = e.plugins;
  for (let r = 0; r < n.length; r += 1) {
    let i = n[r],
      a;
    if (i.spec.isInputRules && (a = i.getState(e))) {
      if (t) {
        let t = e.tr,
          n = a.transform;
        for (let e = n.steps.length - 1; e >= 0; --e) t.step(n.steps[e].invert(n.docs[e]));
        if (a.text) {
          let n = t.doc.resolve(a.from).marks();
          t.replaceWith(a.from, a.to, e.schema.text(a.text, n));
        } else t.delete(a.from, a.to);
      }
      return true;
    }
  }
  return false;
};
var rbn = (e = {}) => ({
  tr: t,
  dispatch: n,
  editor: r
}) => {
  let {
      ignoreClearable: i = false
    } = e,
    {
      selection: a
    } = t,
    {
      empty: o,
      ranges: s
    } = a;
  if (o) return true;
  let {
    nonClearableMarks: c
  } = r.extensionManager;
  if (n) {
    let e = Object.values(r.schema.marks).filter(e => i || !c.includes(e.name));
    s.forEach(n => {
      for (let r of e) t.removeMark(n.$from.pos, n.$to.pos, r);
    });
  }
  return true;
};
var ibn = (e, t = {}) => ({
  tr: n,
  state: r,
  dispatch: i
}) => {
  let {
      extendEmptyMarkRange: a = false
    } = t,
    {
      selection: o
    } = n,
    s = oB(e, r.schema),
    {
      $from: c,
      empty: l,
      ranges: u
    } = o;
  if (!i) return true;
  if (l && a) {
    let {
        from: e,
        to: t
      } = o,
      r = d3n(c, s, c.marks().find(e => e.type === s)?.attrs);
    r && (e = r.from, t = r.to), n.removeMark(e, t, s);
  } else u.forEach(e => {
    n.removeMark(e.$from.pos, e.$to.pos, s);
  });
  return n.removeStoredMark(s), true;
};
var abn = e => ({
  tr: t,
  state: n,
  dispatch: r
}) => {
  let {
      selection: i
    } = n,
    a,
    o;
  return typeof e == `number` ? (a = e, o = e) : e && `from` in e && `to` in e ? (a = e.from, o = e.to) : (a = i.from, o = i.to), r && t.doc.nodesBetween(a, o, (e, n) => {
    if (e.isText) return;
    let r = {
      ...e.attrs
    };
    delete r.dir, t.setNodeMarkup(n, void 0, r);
  }), true;
};
var obn = (e, t = {}) => ({
  tr: n,
  state: r,
  dispatch: i
}) => {
  let a = null,
    o = null,
    s = fB(typeof e == `string` ? e : e.name, r.schema);
  if (!s) return false;
  s === `node` && (a = iB(e, r.schema)), s === `mark` && (o = oB(e, r.schema));
  let c = false;
  return n.selection.ranges.forEach(e => {
    let s = e.$from.pos,
      l = e.$to.pos,
      u,
      d,
      f,
      p;
    n.selection.empty ? r.doc.nodesBetween(s, l, (e, t) => {
      a && a === e.type && (c = true, f = Math.max(t, s), p = Math.min(t + e.nodeSize, l), u = t, d = e);
    }) : r.doc.nodesBetween(s, l, (e, r) => {
      r < s && a && a === e.type && (c = true, f = Math.max(r, s), p = Math.min(r + e.nodeSize, l), u = r, d = e), r >= s && r <= l && (a && a === e.type && (c = true, i && n.setNodeMarkup(r, void 0, {
        ...e.attrs,
        ...t
      })), o && e.marks.length && e.marks.forEach(a => {
        if (o === a.type && (c = true, i)) {
          let i = Math.max(r, s),
            c = Math.min(r + e.nodeSize, l);
          n.addMark(i, c, o.create({
            ...a.attrs,
            ...t
          }));
        }
      }));
    }), d && (u !== void 0 && i && n.setNodeMarkup(u, void 0, {
      ...d.attrs,
      ...t
    }), o && d.marks.length && d.marks.forEach(e => {
      o === e.type && i && n.addMark(f, p, o.create({
        ...e.attrs,
        ...t
      }));
    }));
  }), c;
};
var sbn = (e, t = {}) => ({
  state: n,
  dispatch: r
}) => Z0n(iB(e, n.schema), t)(n, r);
var cbn = (e, t = {}) => ({
  state: n,
  dispatch: r
}) => rvn(iB(e, n.schema), t)(n, r);
var lbn = class {
  constructor() {
    this.callbacks = {};
  }
  on(e, t) {
    return this.callbacks[e] || (this.callbacks[e] = []), this.callbacks[e].push(t), this;
  }
  emit(e, ...t) {
    let n = this.callbacks[e];
    return n && n.forEach(e => e.apply(this, t)), this;
  }
  off(e, t) {
    let n = this.callbacks[e];
    return n && (t ? this.callbacks[e] = n.filter(e => e !== t) : delete this.callbacks[e]), this;
  }
  once(e, t) {
    let n = (...r) => {
      this.off(e, n), t.apply(this, r);
    };
    return this.on(e, n);
  }
  removeAllListeners() {
    this.callbacks = {};
  }
};
function ubn(e, t, n) {
  let r = document.querySelector(`style[data-tiptap-style${n ? `-${n}` : ``}]`);
  if (r !== null) return r;
  let i = document.createElement(`style`);
  return t && i.setAttribute(`nonce`, t), i.setAttribute(`data-tiptap-style${n ? `-${n}` : ``}`, ``), i.innerHTML = e, document.getElementsByTagName(`head`)[0].appendChild(i), i;
}

function dbn(e) {
  return typeof e == `number`;
}

function fbn(e) {
  return Object.prototype.toString.call(e).slice(8, -1);
}

function xB(e) {
  return fbn(e) === `Object` && e.constructor === Object && Object.getPrototypeOf(e) === Object.prototype;
}

G4n({}, {
  createAtomBlockMarkdownSpec: () => hbn,
  createBlockMarkdownSpec: () => gbn,
  createInlineMarkdownSpec: () => ybn,
  parseAttributes: () => pbn,
  parseIndentedBlocks: () => bbn,
  renderNestedMarkdownContent: () => xbn,
  serializeAttributes: () => mbn
});
function pbn(e) {
  if (!e?.trim()) return {};
  let t = {},
    n = [],
    r = e.replace(/["']([^"']*)["']/g, e => (n.push(e), `__QUOTED_${n.length - 1}__`)),
    i = r.match(/(?:^|\s)\.([\w-]+)/g);
  i && (t.class = i.map(e => e.trim().slice(1)).join(` `));
  let a = r.match(/(?:^|\s)#([\w-]+)/);
  a && (t.id = a[1]), Array.from(r.matchAll(/([a-zA-Z][\w-]*)\s*=\s*(__QUOTED_\d+__)/g)).forEach(([, e, r]) => {
    let i = parseInt(r.match(/__QUOTED_(\d+)__/)?.[1] || `0`, 10),
      a = n[i];
    a && (t[e] = a.slice(1, -1));
  });
  let o = r.replace(/(?:^|\s)\.([\w-]+)/g, ``).replace(/(?:^|\s)#([\w-]+)/g, ``).replace(/([a-zA-Z][\w-]*)\s*=\s*__QUOTED_\d+__/g, ``).trim();
  return o && o.split(/\s+/).filter(Boolean).forEach(e => {
    e.match(/^[a-zA-Z][\w-]*$/) && (t[e] = true);
  }), t;
}

function mbn(e) {
  if (!e || Object.keys(e).length === 0) return ``;
  let t = [];
  return e.class && String(e.class).split(/\s+/).filter(Boolean).forEach(e => t.push(`.${e}`)), e.id && t.push(`#${e.id}`), Object.entries(e).forEach(([e, n]) => {
    e !== `class` && e !== `id` && (n === true ? t.push(e) : n !== false && n != null && t.push(`${e}="${String(n)}"`));
  }), t.join(` `);
}

function hbn(e) {
  let {
      nodeName: t,
      name: n,
      parseAttributes: r = pbn,
      serializeAttributes: i = mbn,
      defaultAttributes: a = {},
      requiredAttributes: o = [],
      allowedAttributes: s
    } = e,
    c = n || t,
    l = e => {
      if (!s) return e;
      let t = {};
      return s.forEach(n => {
        n in e && (t[n] = e[n]);
      }), t;
    };
  return {
    parseMarkdown: (e, n) => {
      let r = {
        ...a,
        ...e.attributes
      };
      return n.createNode(t, r, []);
    },
    markdownTokenizer: {
      name: t,
      level: `block`,
      start(e) {
        let t = RegExp(`^:::${c}(?:\\s|$)`, `m`),
          n = e.match(t)?.index;
        return n === void 0 ? -1 : n;
      },
      tokenize(e, n, i) {
        let a = RegExp(`^:::${c}(?:\\s+\\{([^}]*)\\})?\\s*:::(?:\\n|$)`),
          s = e.match(a);
        if (!s) return;
        let l = s[1] || ``,
          u = r(l);
        if (!o.find(e => !(e in u))) return {
          type: t,
          raw: s[0],
          attributes: u
        };
      }
    },
    renderMarkdown: e => {
      let t = l(e.attrs || {}),
        n = i(t),
        r = n ? ` {${n}}` : ``;
      return `:::${c}${r} :::`;
    }
  };
}

function gbn(e) {
  let {
      nodeName: t,
      name: n,
      getContent: r,
      parseAttributes: i = pbn,
      serializeAttributes: a = mbn,
      defaultAttributes: o = {},
      content: s = `block`,
      allowedAttributes: c
    } = e,
    l = n || t,
    u = e => {
      if (!c) return e;
      let t = {};
      return c.forEach(n => {
        n in e && (t[n] = e[n]);
      }), t;
    };
  return {
    parseMarkdown: (e, n) => {
      let i;
      if (r) {
        let t = r(e);
        i = typeof t == `string` ? [{
          type: `text`,
          text: t
        }] : t;
      } else i = s === `block` ? n.parseChildren(e.tokens || []) : n.parseInline(e.tokens || []);
      let a = {
        ...o,
        ...e.attributes
      };
      return n.createNode(t, a, i);
    },
    markdownTokenizer: {
      name: t,
      level: `block`,
      start(e) {
        let t = RegExp(`^:::${l}`, `m`),
          n = e.match(t)?.index;
        return n === void 0 ? -1 : n;
      },
      tokenize(e, n, r) {
        let a = RegExp(`^:::${l}(?:\\s+\\{([^}]*)\\})?\\s*\\n`),
          o = e.match(a);
        if (!o) return;
        let [c, u = ``] = o,
          d = i(u),
          f = 1,
          p = c.length,
          m = ``,
          h = /^:::([\w-]*)(\s.*)?/gm,
          g = e.slice(p);
        for (h.lastIndex = 0;;) {
          let n = h.exec(g);
          if (n === null) break;
          let i = n.index,
            a = n[1];
          if (!n[2]?.endsWith(`:::`)) {
            if (a) f += 1;else if (--f, f === 0) {
              let a = g.slice(0, i);
              m = a.trim();
              let o = e.slice(0, p + i + n[0].length),
                c = [];
              if (m) {
                if (s === `block`) for (c = r.blockTokens(a), c.forEach(e => {
                  e.text && (!e.tokens || e.tokens.length === 0) && (e.tokens = r.inlineTokens(e.text));
                }); c.length > 0;) {
                  let e = c[c.length - 1];
                  if (e.type === `paragraph` && (!e.text || e.text.trim() === ``)) c.pop();else break;
                } else c = r.inlineTokens(m);
              }
              return {
                type: t,
                raw: o,
                attributes: d,
                content: m,
                tokens: c
              };
            }
          }
        }
      }
    },
    renderMarkdown: (e, t) => {
      let n = u(e.attrs || {}),
        r = a(n),
        i = r ? ` {${r}}` : ``,
        o = t.renderChildren(e.content || [], `

`);
      return `:::${l}${i}

${o}

:::`;
    }
  };
}

function _bn(e) {
  if (!e.trim()) return {};
  let t = {},
    n = /(\w+)=(?:"([^"]*)"|'([^']*)')/g,
    r = n.exec(e);
  for (; r !== null;) {
    let [, i, a, o] = r;
    t[i] = a || o, r = n.exec(e);
  }
  return t;
}

function vbn(e) {
  return Object.entries(e).filter(([, e]) => e != null).map(([e, t]) => `${e}="${t}"`).join(` `);
}

function ybn(e) {
  let {
      nodeName: t,
      name: n,
      getContent: r,
      parseAttributes: i = _bn,
      serializeAttributes: a = vbn,
      defaultAttributes: o = {},
      selfClosing: s = false,
      allowedAttributes: c
    } = e,
    l = n || t,
    u = e => {
      if (!c) return e;
      let t = {};
      return c.forEach(n => {
        let r = typeof n == `string` ? n : n.name,
          i = typeof n == `string` ? void 0 : n.skipIfDefault;
        if (r in e) {
          let n = e[r];
          if (i !== void 0 && n === i) return;
          t[r] = n;
        }
      }), t;
    },
    d = l.replace(/[.*+?^${}()|[\]\\]/g, `\\$&`);
  return {
    parseMarkdown: (e, n) => {
      let i = {
        ...o,
        ...e.attributes
      };
      if (s) return n.createNode(t, i);
      let a = r ? r(e) : e.content || ``;
      return a ? n.createNode(t, i, [n.createTextNode(a)]) : n.createNode(t, i, []);
    },
    markdownTokenizer: {
      name: t,
      level: `inline`,
      start(e) {
        let t = RegExp(s ? `\\[${d}\\s*[^\\]]*\\]` : `\\[${d}\\s*[^\\]]*\\][\\s\\S]*?\\[\\/${d}\\]`),
          n = e.match(t)?.index;
        return n === void 0 ? -1 : n;
      },
      tokenize(e, n, r) {
        let a = RegExp(s ? `^\\[${d}\\s*([^\\]]*)\\]` : `^\\[${d}\\s*([^\\]]*)\\]([\\s\\S]*?)\\[\\/${d}\\]`),
          o = e.match(a);
        if (!o) return;
        let c = ``,
          l = ``;
        if (s) {
          let [, e] = o;
          l = e;
        } else {
          let [, e, t] = o;
          l = e, c = t || ``;
        }
        let u = i(l.trim());
        return {
          type: t,
          raw: o[0],
          content: c.trim(),
          attributes: u
        };
      }
    },
    renderMarkdown: e => {
      let t = ``;
      r ? t = r(e) : e.content && e.content.length > 0 && (t = e.content.filter(e => e.type === `text`).map(e => e.text).join(``));
      let n = u(e.attrs || {}),
        i = a(n),
        o = i ? ` ${i}` : ``;
      return s ? `[${l}${o}]` : `[${l}${o}]${t}[/${l}]`;
    }
  };
}

function bbn(e, t, n) {
  let r = e.split(`
`),
    i = [],
    a = ``,
    o = 0,
    s = t.baseIndentSize || 2;
  for (; o < r.length;) {
    let e = r[o],
      c = e.match(t.itemPattern);
    if (!c) {
      if (i.length > 0) break;
      if (e.trim() === ``) {
        o += 1, a = `${a}${e}
`;
        continue;
      }
      return;
    }
    let l = t.extractItemData(c),
      {
        indentLevel: u,
        mainContent: d
      } = l;
    a = `${a}${e}
`;
    let f = [d];
    for (o += 1; o < r.length;) {
      let e = r[o];
      if (e.trim() === ``) {
        let t = r.slice(o + 1).findIndex(e => e.trim() !== ``);
        if (t === -1) break;
        if ((r[o + 1 + t].match(/^(\s*)/)?.[1]?.length || 0) > u) {
          f.push(e), a = `${a}${e}
`, o += 1;
          continue;
        }
        break;
      }
      if ((e.match(/^(\s*)/)?.[1]?.length || 0) > u) f.push(e), a = `${a}${e}
`, o += 1;else break;
    }
    let p,
      m = f.slice(1);
    if (m.length > 0) {
      let e = m.map(e => e.slice(u + s)).join(`
`);
      e.trim() && (p = t.customNestedParser ? t.customNestedParser(e) : n.blockTokens(e));
    }
    let h = t.createToken(l, p);
    i.push(h);
  }
  if (i.length !== 0) return {
    items: i,
    raw: a
  };
}

function xbn(e, t, n, r) {
  if (!e || !Array.isArray(e.content)) return ``;
  let i = typeof n == `function` ? n(r) : n,
    [a, ...o] = e.content,
    s = `${i}${t.renderChildren([a])}`;
  return o && o.length > 0 && o.forEach((e, n) => {
    let r = t.renderChild?.call(t, e, n + 1) ?? t.renderChildren([e]);
    if (r != null) {
      let n = r.split(`
`).map(e => e ? t.indent(e) : t.indent(``)).join(`
`);
      s += e.type === `paragraph` ? `

${n}` : `
${n}`;
    }
  }), s;
}

function Sbn(e, t) {
  let n = {
    ...e
  };
  return xB(e) && xB(t) && Object.keys(t).forEach(r => {
    xB(t[r]) && xB(e[r]) ? n[r] = Sbn(e[r], t[r]) : n[r] = t[r];
  }), n;
}

function Cbn(e, t, n = {}) {
  let {
      state: r
    } = t,
    {
      doc: i,
      tr: a
    } = r,
    o = e;
  i.descendants((t, r) => {
    let i = a.mapping.map(r),
      s = a.mapping.map(r) + t.nodeSize,
      c = null;
    if (t.marks.forEach(e => {
      if (e !== o) return false;
      c = e;
    }), !c) return;
    let l = false;
    if (Object.keys(n).forEach(e => {
      n[e] !== c.attrs[e] && (l = true);
    }), l) {
      let t = e.type.create({
        ...e.attrs,
        ...n
      });
      a.removeMark(i, s, e.type), a.addMark(i, s, t);
    }
  }), a.docChanged && t.view.dispatch(a);
}

var wbn = (e, t) => {
  if (c3n(t)) return t.exec(e);
  let n = t(e);
  if (!n) return null;
  let r = [n.text];
  return r.index = n.index, r.input = e, r.data = n.data, n.replaceWith && (n.text.includes(n.replaceWith) || console.warn(`[tiptap warn]: "inputRuleMatch.replaceWith" must be part of "inputRuleMatch.text".`), r.push(n.replaceWith)), r;
};
function SB(e) {
  let {
      editor: t,
      from: n,
      to: r,
      text: i,
      rules: a,
      plugin: o
    } = e,
    {
      view: s
    } = t;
  if (s.composing) return false;
  let c = s.state.doc.resolve(n);
  if (c.parent.type.spec.code || (c.nodeBefore || c.nodeAfter)?.marks.find(e => e.type.spec.code)) return false;
  let l = false,
    u = E6n(c) + i;
  return a.forEach(e => {
    if (l) return;
    let a = wbn(u, e.find);
    if (!a) return;
    let d = a[0].length - i.length;
    if (d > 0) {
      let e = c.parentOffset - d;
      if (e < 0 || c.parent.textBetween(e, c.parentOffset) !== a[0].slice(0, d)) return;
    }
    let f = s.state.tr,
      p = nB({
        state: s.state,
        transaction: f
      }),
      m = {
        from: n - (a[0].length - i.length),
        to: r
      },
      {
        commands: h,
        chain: g,
        can: _
      } = new rB({
        editor: t,
        state: p
      });
    e.handler({
      state: p,
      range: m,
      match: a,
      commands: h,
      chain: g,
      can: _
    }) !== null && f.steps.length && (e.undoable && f.setMeta(o, {
      transform: f,
      from: n,
      to: r,
      text: i
    }), s.dispatch(f), l = true);
  }), l;
}

function Tbn(e) {
  let {
      editor: t,
      rules: n
    } = e,
    r = new YR({
      state: {
        init() {
          return null;
        },
        apply(e, i, a) {
          let o = e.getMeta(r);
          if (o) return o;
          let s = e.getMeta(`applyInputRules`);
          return s && setTimeout(() => {
            let {
              text: e
            } = s;
            e = typeof e == `string` ? e : i6n(cR.from(e), a.schema);
            let {
                from: i
              } = s,
              o = i + e.length;
            SB({
              editor: t,
              from: i,
              to: o,
              text: e,
              rules: n,
              plugin: r
            });
          }), e.selectionSet || e.docChanged ? null : i;
        }
      },
      props: {
        handleTextInput(e, i, a, o) {
          return SB({
            editor: t,
            from: i,
            to: a,
            text: o,
            rules: n,
            plugin: r
          });
        },
        handleDOMEvents: {
          compositionend: e => (setTimeout(() => {
            let {
              $cursor: i
            } = e.state.selection;
            i && SB({
              editor: t,
              from: i.pos,
              to: i.pos,
              text: ``,
              rules: n,
              plugin: r
            });
          }), false)
        },
        handleKeyDown(e, i) {
          if (i.key !== `Enter`) return false;
          let {
            $cursor: a
          } = e.state.selection;
          return a ? SB({
            editor: t,
            from: a.pos,
            to: a.pos,
            text: `
`,
            rules: n,
            plugin: r
          }) : false;
        }
      },
      isInputRules: true
    });
  return r;
}

var Ebn = class {
  constructor(e = {}) {
    this.type = `extendable`, this.parent = null, this.child = null, this.name = ``, this.config = {
      name: this.name
    }, this.config = {
      ...this.config,
      ...e
    }, this.name = this.config.name;
  }
  get options() {
    return {
      ...mB(pB(this, `addOptions`, {
        name: this.name
      }))
    };
  }
  get storage() {
    return {
      ...mB(pB(this, `addStorage`, {
        name: this.name,
        options: this.options
      }))
    };
  }
  configure(e = {}) {
    let t = this.extend({
      ...this.config,
      addOptions: () => Sbn(this.options, e)
    });
    return t.name = this.name, t.parent = this.parent, this.child = null, t;
  }
  extend(e = {}) {
    let t = new this.constructor({
      ...this.config,
      ...e
    });
    return t.parent = this, this.child = t, t.name = `name` in e ? e.name : t.parent.name, t;
  }
};
var Dbn = class e extends Ebn {
  constructor() {
    super(...arguments), this.type = `mark`;
  }
  static create(t = {}) {
    let n = typeof t == `function` ? t() : t;
    return new e(n);
  }
  static handleExit({
    editor: e,
    mark: t
  }) {
    let {
        tr: n
      } = e.state,
      r = e.state.selection.$from;
    if (r.pos === r.end()) {
      let i = r.marks();
      if (!i.find(e => e?.type.name === t.name)) return false;
      let a = i.find(e => e?.type.name === t.name);
      return a && n.removeStoredMark(a), n.insertText(` `, r.pos), e.view.dispatch(n), true;
    }
    return false;
  }
  configure(e) {
    return super.configure(e);
  }
  extend(e) {
    let t = typeof e == `function` ? e() : e;
    return super.extend(t);
  }
};
var Obn = (e, t, n) => {
  if (c3n(t)) return [...e.matchAll(t)];
  let r = t(e, n);
  return r ? r.map(t => {
    let n = [t.text];
    return n.index = t.index, n.input = e, n.data = t.data, t.replaceWith && (t.text.includes(t.replaceWith) || console.warn(`[tiptap warn]: "pasteRuleMatch.replaceWith" must be part of "pasteRuleMatch.text".`), n.push(t.replaceWith)), n;
  }) : [];
};
function kbn(e) {
  let {
      editor: t,
      state: n,
      from: r,
      to: i,
      rule: a,
      pasteEvent: o,
      dropEvent: s
    } = e,
    {
      commands: c,
      chain: l,
      can: u
    } = new rB({
      editor: t,
      state: n
    }),
    d = [];
  return n.doc.nodesBetween(r, i, (e, t) => {
    if (e.type?.spec?.code || !(e.isText || e.isTextblock || e.isInline)) return;
    let f = e.content?.size ?? e.nodeSize ?? 0,
      p = Math.max(r, t),
      m = Math.min(i, t + f);
    p >= m || Obn(e.isText ? e.text || `` : e.textBetween(p - t, m - t, void 0, `￼`), a.find, o).forEach(e => {
      if (e.index === void 0) return;
      let t = p + e.index + 1,
        r = t + e[0].length,
        i = {
          from: n.tr.mapping.map(t),
          to: n.tr.mapping.map(r)
        },
        f = a.handler({
          state: n,
          range: i,
          match: e,
          commands: c,
          chain: l,
          can: u,
          pasteEvent: o,
          dropEvent: s
        });
      d.push(f);
    });
  }), d.every(e => e !== null);
}

var Abn = null;
var jbn = e => {
  var t;
  let n = new ClipboardEvent(`paste`, {
    clipboardData: new DataTransfer()
  });
  return (t = n.clipboardData) == null || t.setData(`text/html`, e), n;
};
function Mbn(e) {
  let {
      editor: t,
      rules: n
    } = e,
    r = null,
    i = false,
    a = false,
    o = typeof ClipboardEvent < `u` ? new ClipboardEvent(`paste`) : null,
    s;
  try {
    s = typeof DragEvent < `u` ? new DragEvent(`drop`) : null;
  } catch {
    s = null;
  }
  let c = ({
    state: e,
    from: n,
    to: r,
    rule: i,
    pasteEvt: a
  }) => {
    let c = e.tr,
      l = nB({
        state: e,
        transaction: c
      });
    if (kbn({
      editor: t,
      state: l,
      from: Math.max(n - 1, 0),
      to: r.b - 1,
      rule: i,
      pasteEvent: a,
      dropEvent: s
    }) && c.steps.length) {
      try {
        s = typeof DragEvent < `u` ? new DragEvent(`drop`) : null;
      } catch {
        s = null;
      }
      return o = typeof ClipboardEvent < `u` ? new ClipboardEvent(`paste`) : null, c;
    }
  };
  return n.map(e => new YR({
    view(e) {
      let n = n => {
          r = e.dom.parentElement?.contains(n.target) ? e.dom.parentElement : null, r && (Abn = t);
        },
        i = () => {
          Abn &&= null;
        };
      return window.addEventListener(`dragstart`, n), window.addEventListener(`dragend`, i), {
        destroy() {
          window.removeEventListener(`dragstart`, n), window.removeEventListener(`dragend`, i);
        }
      };
    },
    props: {
      handleDOMEvents: {
        drop: (e, t) => {
          if (a = r === e.dom.parentElement, s = t, !a) {
            let e = Abn;
            e?.isEditable && setTimeout(() => {
              let t = e.state.selection;
              t && e.commands.deleteRange({
                from: t.from,
                to: t.to
              });
            }, 10);
          }
          return false;
        },
        paste: (e, t) => {
          let n = t.clipboardData?.getData(`text/html`);
          return o = t, i = !!n?.includes(`data-pm-slice`), false;
        }
      }
    },
    appendTransaction: (t, n, r) => {
      let s = t[0],
        l = s.getMeta(`uiEvent`) === `paste` && !i,
        u = s.getMeta(`uiEvent`) === `drop` && !a,
        d = s.getMeta(`applyPasteRules`),
        f = !!d;
      if (!l && !u && !f) return;
      if (f) {
        let {
          text: t
        } = d;
        t = typeof t == `string` ? t : i6n(cR.from(t), r.schema);
        let {
            from: n
          } = d,
          i = n + t.length,
          a = jbn(t);
        return c({
          rule: e,
          state: r,
          from: n,
          to: {
            b: i
          },
          pasteEvt: a
        });
      }
      let p = n.doc.content.findDiffStart(r.doc.content),
        m = n.doc.content.findDiffEnd(r.doc.content);
      if (dbn(p) && m && p !== m.b) return c({
        rule: e,
        state: r,
        from: p,
        to: m,
        pasteEvt: o
      });
    }
  }));
}

var CB = class {
  constructor(e, t) {
    this.splittableMarks = [], this.nonClearableMarks = [], this.editor = t, this.baseExtensions = e, this.extensions = _6n(e), this.schema = h6n(this.extensions, t), this.setupExtensions();
  }
  get commands() {
    return this.extensions.reduce((e, t) => {
      let n = pB(t, `addCommands`, {
        name: t.name,
        options: t.options,
        storage: this.editor.extensionStorage[t.name],
        editor: this.editor,
        type: vB(t.name, this.schema)
      });
      return n ? {
        ...e,
        ...n()
      } : e;
    }, {});
  }
  get plugins() {
    let {
      editor: e
    } = this;
    return _B([...this.extensions].reverse()).flatMap(t => {
      let n = {
          name: t.name,
          options: t.options,
          storage: this.editor.extensionStorage[t.name],
          editor: e,
          type: vB(t.name, this.schema)
        },
        r = [],
        i = pB(t, `addKeyboardShortcuts`, n),
        a = {};
      if (t.type === `mark` && pB(t, `exitable`, n) && (a.ArrowRight = () => Dbn.handleExit({
        editor: e,
        mark: t
      })), i) {
        let t = Object.fromEntries(Object.entries(i()).map(([t, n]) => [t, () => n({
          editor: e
        })]));
        a = {
          ...a,
          ...t
        };
      }
      let o = H4n(a);
      r.push(o);
      let s = pB(t, `addInputRules`, n);
      if (k6n(t, e.options.enableInputRules) && s) {
        let t = s();
        if (t && t.length) {
          let n = Tbn({
              editor: e,
              rules: t
            }),
            i = Array.isArray(n) ? n : [n];
          r.push(...i);
        }
      }
      let c = pB(t, `addPasteRules`, n);
      if (k6n(t, e.options.enablePasteRules) && c) {
        let t = c();
        if (t && t.length) {
          let n = Mbn({
            editor: e,
            rules: t
          });
          r.push(...n);
        }
      }
      let l = pB(t, `addProseMirrorPlugins`, n);
      if (l) {
        let e = l();
        r.push(...e);
      }
      return r;
    });
  }
  get attributes() {
    return s6n(this.extensions);
  }
  get nodeViews() {
    let {
        editor: e
      } = this,
      {
        nodeExtensions: t
      } = hB(this.extensions);
    return Object.fromEntries(t.filter(e => !!pB(e, `addNodeView`)).map(t => {
      let n = this.attributes.filter(e => e.type === t.name),
        r = pB(t, `addNodeView`, {
          name: t.name,
          options: t.options,
          storage: this.editor.extensionStorage[t.name],
          editor: e,
          type: iB(t.name, this.schema)
        });
      if (!r) return [];
      let i = r();
      return i ? [t.name, (r, a, o, s, c) => {
        let l = gB(r, n);
        return i({
          node: r,
          view: a,
          getPos: o,
          decorations: s,
          innerDecorations: c,
          editor: e,
          extension: t,
          HTMLAttributes: l
        });
      }] : [];
    }));
  }
  dispatchTransaction(e) {
    let {
      editor: t
    } = this;
    return _B([...this.extensions].reverse()).reduceRight((e, n) => {
      let r = {
          name: n.name,
          options: n.options,
          storage: this.editor.extensionStorage[n.name],
          editor: t,
          type: vB(n.name, this.schema)
        },
        i = pB(n, `dispatchTransaction`, r);
      return i ? t => {
        i.call(r, {
          transaction: t,
          next: e
        });
      } : e;
    }, e);
  }
  transformPastedHTML(e) {
    let {
      editor: t
    } = this;
    return _B([...this.extensions]).reduce((e, n) => {
      let r = {
          name: n.name,
          options: n.options,
          storage: this.editor.extensionStorage[n.name],
          editor: t,
          type: vB(n.name, this.schema)
        },
        i = pB(n, `transformPastedHTML`, r);
      return i ? (t, n) => {
        let a = e(t, n);
        return i.call(r, a);
      } : e;
    }, e || (e => e));
  }
  get markViews() {
    let {
        editor: e
      } = this,
      {
        markExtensions: t
      } = hB(this.extensions);
    return Object.fromEntries(t.filter(e => !!pB(e, `addMarkView`)).map(t => {
      let n = this.attributes.filter(e => e.type === t.name),
        r = pB(t, `addMarkView`, {
          name: t.name,
          options: t.options,
          storage: this.editor.extensionStorage[t.name],
          editor: e,
          type: oB(t.name, this.schema)
        });
      return r ? [t.name, (i, a, o) => {
        let s = gB(i, n);
        return r()({
          mark: i,
          view: a,
          inline: o,
          editor: e,
          extension: t,
          HTMLAttributes: s,
          updateAttributes: t => {
            Cbn(i, e, t);
          }
        });
      }] : [];
    }));
  }
  destroy() {
    this.extensions.forEach(e => {
      let t = e;
      for (; t.parent;) {
        let e = t.parent;
        e.child === t && (e.child = null), t = e;
      }
    }), this.extensions = [], this.baseExtensions = [], this.schema = null, this.editor = null;
  }
  setupExtensions() {
    let e = this.extensions;
    this.editor.extensionStorage = Object.fromEntries(e.map(e => [e.name, e.storage])), e.forEach(e => {
      let t = {
        name: e.name,
        options: e.options,
        storage: this.editor.extensionStorage[e.name],
        editor: this.editor,
        type: vB(e.name, this.schema)
      };
      e.type === `mark` && ((mB(pB(e, `keepOnSplit`, t)) ?? true) && this.splittableMarks.push(e.name), (mB(pB(e, `clearable`, t)) ?? true) || this.nonClearableMarks.push(e.name));
      let n = pB(e, `onBeforeCreate`, t),
        r = pB(e, `onCreate`, t),
        i = pB(e, `onUpdate`, t),
        a = pB(e, `onSelectionUpdate`, t),
        o = pB(e, `onTransaction`, t),
        s = pB(e, `onFocus`, t),
        c = pB(e, `onBlur`, t),
        l = pB(e, `onDestroy`, t);
      n && this.editor.on(`beforeCreate`, n), r && this.editor.on(`create`, r), i && this.editor.on(`update`, i), a && this.editor.on(`selectionUpdate`, a), o && this.editor.on(`transaction`, o), s && this.editor.on(`focus`, s), c && this.editor.on(`blur`, c), l && this.editor.on(`destroy`, l);
    });
  }
};
CB.resolve = _6n, CB.sort = _B, CB.flatten = r6n, G4n({}, {
  ClipboardTextSerializer: () => Nbn,
  Commands: () => Pbn,
  Delete: () => Fbn,
  Drop: () => Ibn,
  Editable: () => Lbn,
  FocusEvents: () => zbn,
  Keymap: () => Bbn,
  Paste: () => Vbn,
  Tabindex: () => Hbn,
  TextDirection: () => Ubn,
  focusEventsPluginKey: () => Rbn
});
var wB = class e extends Ebn {
  constructor() {
    super(...arguments), this.type = `extension`;
  }
  static create(t = {}) {
    let n = typeof t == `function` ? t() : t;
    return new e(n);
  }
  configure(e) {
    return super.configure(e);
  }
  extend(e) {
    let t = typeof e == `function` ? e() : e;
    return super.extend(t);
  }
};
var Nbn = wB.create({
  name: `clipboardTextSerializer`,
  addOptions() {
    return {
      blockSeparator: void 0
    };
  },
  addProseMirrorPlugins() {
    return [new YR({
      key: new XR(`clipboardTextSerializer`),
      props: {
        clipboardTextSerializer: () => {
          let {
              editor: e
            } = this,
            {
              state: t,
              schema: n
            } = e,
            {
              doc: r,
              selection: i
            } = t,
            a = b6n(n),
            {
              blockSeparator: o
            } = this.options,
            s = {
              ...(o === void 0 ? {} : {
                blockSeparator: o
              }),
              textSerializers: a
            };
          return [...i.ranges].sort((e, t) => e.$from.pos - t.$from.pos).map(({
            $from: e,
            $to: t
          }) => v6n(r, {
            from: e.pos,
            to: t.pos
          }, s)).join(o ?? `

`);
        }
      }
    })];
  }
});
var Pbn = wB.create({
  name: `commands`,
  addCommands() {
    return {
      ...K4n
    };
  }
});
var Fbn = wB.create({
  name: `delete`,
  onUpdate({
    transaction: e,
    appendedTransactions: t
  }) {
    let n = () => {
      var n;
      if ((n = this.editor.options.coreExtensionOptions?.delete)?.filterTransaction?.call(n, e) ?? e.getMeta(`y-sync$`)) return;
      let r = e6n(e.before, [e, ...t]);
      T6n(r).forEach(t => {
        r.mapping.mapResult(t.oldRange.from).deletedAfter && r.mapping.mapResult(t.oldRange.to).deletedBefore && r.before.nodesBetween(t.oldRange.from, t.oldRange.to, (n, i) => {
          let a = i + n.nodeSize - 2,
            o = t.oldRange.from <= i && a <= t.oldRange.to;
          this.editor.emit(`delete`, {
            type: `node`,
            node: n,
            from: i,
            to: a,
            newFrom: r.mapping.map(i),
            newTo: r.mapping.map(a),
            deletedRange: t.oldRange,
            newRange: t.newRange,
            partial: !o,
            editor: this.editor,
            transaction: e,
            combinedTransform: r
          });
        });
      });
      let i = r.mapping;
      r.steps.forEach((t, n) => {
        if (t instanceof jR) {
          let a = i.slice(n).map(t.from, -1),
            o = i.slice(n).map(t.to),
            s = i.invert().map(a, -1),
            c = i.invert().map(o),
            l = a > 0 && r.doc.nodeAt(a - 1)?.marks.some(e => e.eq(t.mark)),
            u = r.doc.nodeAt(o)?.marks.some(e => e.eq(t.mark));
          this.editor.emit(`delete`, {
            type: `mark`,
            mark: t.mark,
            from: t.from,
            to: t.to,
            deletedRange: {
              from: s,
              to: c
            },
            newRange: {
              from: a,
              to: o
            },
            partial: !!(u || l),
            editor: this.editor,
            transaction: e,
            combinedTransform: r
          });
        }
      });
    };
    this.editor.options.coreExtensionOptions?.delete?.async ?? true ? setTimeout(n, 0) : n();
  }
});
var Ibn = wB.create({
  name: `drop`,
  addProseMirrorPlugins() {
    return [new YR({
      key: new XR(`tiptapDrop`),
      props: {
        handleDrop: (e, t, n, r) => {
          this.editor.emit(`drop`, {
            editor: this.editor,
            event: t,
            slice: n,
            moved: r
          });
        }
      }
    })];
  }
});
var Lbn = wB.create({
  name: `editable`,
  addProseMirrorPlugins() {
    return [new YR({
      key: new XR(`editable`),
      props: {
        editable: () => this.editor.options.editable
      }
    })];
  }
});
var Rbn = new XR(`focusEvents`);
var zbn = wB.create({
  name: `focusEvents`,
  addProseMirrorPlugins() {
    let {
      editor: e
    } = this;
    return [new YR({
      key: Rbn,
      props: {
        handleDOMEvents: {
          focus: (t, n) => {
            e.isFocused = true;
            let r = e.state.tr.setMeta(`focus`, {
              event: n
            }).setMeta(`addToHistory`, false);
            return t.dispatch(r), false;
          },
          blur: (t, n) => {
            e.isFocused = false;
            let r = e.state.tr.setMeta(`blur`, {
              event: n
            }).setMeta(`addToHistory`, false);
            return t.dispatch(r), false;
          }
        }
      }
    })];
  }
});
var Bbn = wB.create({
  name: `keymap`,
  addKeyboardShortcuts() {
    let e = () => this.editor.commands.first(({
        commands: e
      }) => [() => e.undoInputRule(), () => e.command(({
        tr: t
      }) => {
        let {
            selection: n,
            doc: r
          } = t,
          {
            empty: i,
            $anchor: a
          } = n,
          {
            pos: o,
            parent: s
          } = a,
          c = a.parent.isTextblock && o > 0 ? t.doc.resolve(o - 1) : a,
          l = c.parent.type.spec.isolating,
          u = a.pos - a.parentOffset,
          d = l && c.parent.childCount === 1 ? u === a.pos : UR.atStart(r).from === o;
        return !i || !s.type.isTextblock || s.textContent.length || !d || d && a.parent.type.name === `paragraph` ? false : e.clearNodes();
      }), () => e.deleteSelection(), () => e.joinBackward(), () => e.selectNodeBackward()]),
      t = () => this.editor.commands.first(({
        commands: e
      }) => [() => e.deleteSelection(), () => e.deleteCurrentNode(), () => e.joinForward(), () => e.selectNodeForward()]),
      n = {
        Enter: () => this.editor.commands.first(({
          commands: e
        }) => [() => e.newlineInCode(), () => e.createParagraphNear(), () => e.liftEmptyBlock(), () => e.splitBlock()]),
        "Mod-Enter": () => this.editor.commands.exitCode(),
        Backspace: e,
        "Mod-Backspace": e,
        "Shift-Backspace": e,
        Delete: t,
        "Mod-Delete": t,
        "Mod-a": () => this.editor.commands.selectAll()
      },
      r = {
        ...n
      },
      i = {
        ...n,
        "Ctrl-h": e,
        "Alt-Backspace": e,
        "Ctrl-d": t,
        "Ctrl-Alt-Backspace": t,
        "Alt-Delete": t,
        "Alt-d": t,
        "Ctrl-a": () => this.editor.commands.selectTextblockStart(),
        "Ctrl-e": () => this.editor.commands.selectTextblockEnd()
      };
    return cB() || F3n() ? i : r;
  },
  addProseMirrorPlugins() {
    return [new YR({
      key: new XR(`clearDocument`),
      appendTransaction: (e, t, n) => {
        if (e.some(e => e.getMeta(`composition`))) return;
        let r = e.some(e => e.docChanged) && !t.doc.eq(n.doc),
          i = e.some(e => e.getMeta(`preventClearDocument`));
        if (!r || i) return;
        let {
            empty: a,
            from: o,
            to: s
          } = t.selection,
          c = UR.atStart(t.doc).from,
          l = UR.atEnd(t.doc).to;
        if (a || o !== c || s !== l || !bB(n.doc)) return;
        let u = n.tr,
          d = nB({
            state: n,
            transaction: u
          }),
          {
            commands: f
          } = new rB({
            editor: this.editor,
            state: d
          });
        if (f.clearNodes(), u.steps.length) return u;
      }
    })];
  }
});
var Vbn = wB.create({
  name: `paste`,
  addProseMirrorPlugins() {
    return [new YR({
      key: new XR(`tiptapPaste`),
      props: {
        handlePaste: (e, t, n) => {
          this.editor.emit(`paste`, {
            editor: this.editor,
            event: t,
            slice: n
          });
        }
      }
    })];
  }
});
var Hbn = wB.create({
  name: `tabindex`,
  addOptions() {
    return {
      value: void 0
    };
  },
  addProseMirrorPlugins() {
    return [new YR({
      key: new XR(`tabindex`),
      props: {
        attributes: () => !this.editor.isEditable && this.options.value === void 0 ? {} : {
          tabindex: this.options.value ?? `0`
        }
      }
    })];
  }
});
var Ubn = wB.create({
  name: `textDirection`,
  addOptions() {
    return {
      direction: void 0
    };
  },
  addGlobalAttributes() {
    if (!this.options.direction) return [];
    let {
      nodeExtensions: e
    } = hB(this.extensions);
    return [{
      types: e.filter(e => e.name !== `text`).map(e => e.name),
      attributes: {
        dir: {
          default: this.options.direction,
          parseHTML: e => {
            let t = e.getAttribute(`dir`);
            return t && (t === `ltr` || t === `rtl` || t === `auto`) ? t : this.options.direction;
          },
          renderHTML: e => e.dir ? {
            dir: e.dir
          } : {}
        }
      }
    }];
  },
  addProseMirrorPlugins() {
    return [new YR({
      key: new XR(`textDirection`),
      props: {
        attributes: () => {
          let e = this.options.direction;
          return e ? {
            dir: e
          } : {};
        }
      }
    })];
  }
});
var Wbn = class e {
  constructor(e, t, n = false, r = null) {
    this.currentNode = null, this.actualDepth = null, this.isBlock = n, this.resolvedPos = e, this.editor = t, this.currentNode = r;
  }
  get name() {
    return this.node.type.name;
  }
  get node() {
    return this.currentNode || this.resolvedPos.node();
  }
  get element() {
    return this.editor.view.domAtPos(this.pos).node;
  }
  get depth() {
    return this.actualDepth ?? this.resolvedPos.depth;
  }
  get pos() {
    return this.resolvedPos.pos;
  }
  get content() {
    return this.node.content;
  }
  set content(e) {
    let t = this.from,
      n = this.to;
    if (this.isBlock) {
      if (this.content.size === 0) {
        console.error(`You can\u2019t set content on a block node. Tried to set content on ${this.name} at ${this.pos}`);
        return;
      }
      t = this.from + 1, n = this.to - 1;
    }
    this.editor.commands.insertContentAt({
      from: t,
      to: n
    }, e);
  }
  get attributes() {
    return this.node.attrs;
  }
  get textContent() {
    return this.node.textContent;
  }
  get size() {
    return this.node.nodeSize;
  }
  get from() {
    return this.isBlock ? this.pos : this.resolvedPos.start(this.resolvedPos.depth);
  }
  get range() {
    return {
      from: this.from,
      to: this.to
    };
  }
  get to() {
    return this.isBlock ? this.pos + this.size : this.resolvedPos.end(this.resolvedPos.depth) + +!this.node.isText;
  }
  get parent() {
    if (this.depth === 0) return null;
    let t = this.resolvedPos.start(this.resolvedPos.depth - 1),
      n = this.resolvedPos.doc.resolve(t);
    return new e(n, this.editor);
  }
  get before() {
    let t = this.resolvedPos.doc.resolve(this.from - (this.isBlock ? 1 : 2));
    return t.depth !== this.depth && (t = this.resolvedPos.doc.resolve(this.from - 3)), new e(t, this.editor);
  }
  get after() {
    let t = this.resolvedPos.doc.resolve(this.to + (this.isBlock ? 2 : 1));
    return t.depth !== this.depth && (t = this.resolvedPos.doc.resolve(this.to + 3)), new e(t, this.editor);
  }
  get children() {
    let t = [];
    return this.node.content.forEach((n, r) => {
      let i = n.isBlock && !n.isTextblock,
        a = n.isAtom && !n.isText,
        o = n.isInline,
        s = this.pos + r + +!a;
      if (s < 0 || s > this.resolvedPos.doc.nodeSize - 2) return;
      let c = this.resolvedPos.doc.resolve(s);
      if (!i && !o && c.depth <= this.depth) return;
      let l = new e(c, this.editor, i, i || o ? n : null);
      i && (l.actualDepth = this.depth + 1), t.push(l);
    }), t;
  }
  get firstChild() {
    return this.children[0] || null;
  }
  get lastChild() {
    let e = this.children;
    return e[e.length - 1] || null;
  }
  closest(e, t = {}) {
    let n = null,
      r = this.parent;
    for (; r && !n;) {
      if (r.node.type.name === e) {
        if (Object.keys(t).length > 0) {
          let e = r.node.attrs,
            n = Object.keys(t);
          for (let r = 0; r < n.length; r += 1) {
            let i = n[r];
            if (e[i] !== t[i]) break;
          }
        } else n = r;
      }
      r = r.parent;
    }
    return n;
  }
  querySelector(e, t = {}) {
    return this.querySelectorAll(e, t, true)[0] || null;
  }
  querySelectorAll(e, t = {}, n = false) {
    let r = [];
    if (!this.children || this.children.length === 0) return r;
    let i = Object.keys(t);
    return this.children.forEach(a => {
      n && r.length > 0 || (a.node.type.name === e && i.every(e => t[e] === a.node.attrs[e]) && r.push(a), n && r.length > 0 || (r = r.concat(a.querySelectorAll(e, t, n))));
    }), r;
  }
  setAttribute(e) {
    let {
      tr: t
    } = this.editor.state;
    t.setNodeMarkup(this.from, void 0, {
      ...this.node.attrs,
      ...e
    }), this.editor.view.dispatch(t);
  }
};
var Gbn = `.ProseMirror {
  position: relative;
}

.ProseMirror {
  word-wrap: break-word;
  white-space: pre-wrap;
  white-space: break-spaces;
  -webkit-font-variant-ligatures: none;
  font-variant-ligatures: none;
  font-feature-settings: "liga" 0; /* the above doesn't seem to work in Edge */
}

.ProseMirror [contenteditable="false"] {
  white-space: normal;
}

.ProseMirror [contenteditable="false"] [contenteditable="true"] {
  white-space: pre-wrap;
}

.ProseMirror pre {
  white-space: pre-wrap;
}

img.ProseMirror-separator {
  display: inline !important;
  border: none !important;
  margin: 0 !important;
  width: 0 !important;
  height: 0 !important;
}

.ProseMirror-gapcursor {
  display: none;
  pointer-events: none;
  position: absolute;
  margin: 0;
}

.ProseMirror-gapcursor:after {
  content: "";
  display: block;
  position: absolute;
  top: -2px;
  width: 20px;
  border-top: 1px solid black;
  animation: ProseMirror-cursor-blink 1.1s steps(2, start) infinite;
}

@keyframes ProseMirror-cursor-blink {
  to {
    visibility: hidden;
  }
}

.ProseMirror-hideselection *::selection {
  background: transparent;
}

.ProseMirror-hideselection *::-moz-selection {
  background: transparent;
}

.ProseMirror-hideselection * {
  caret-color: transparent;
}

.ProseMirror-focused .ProseMirror-gapcursor {
  display: block;
}`;
var Kbn = class extends lbn {
  constructor(e = {}) {
    super(), this.css = null, this.className = `tiptap`, this.editorView = null, this.isFocused = false, this.destroyed = false, this.isInitialized = false, this.extensionStorage = {}, this.instanceId = Math.random().toString(36).slice(2, 9), this.options = {
      element: typeof document < `u` ? document.createElement(`div`) : null,
      content: ``,
      injectCSS: true,
      injectNonce: void 0,
      extensions: [],
      autofocus: false,
      editable: true,
      textDirection: void 0,
      editorProps: {},
      parseOptions: {},
      coreExtensionOptions: {},
      enableInputRules: true,
      enablePasteRules: true,
      enableCoreExtensions: true,
      enableContentCheck: false,
      emitContentError: false,
      onBeforeCreate: () => null,
      onCreate: () => null,
      onMount: () => null,
      onUnmount: () => null,
      onUpdate: () => null,
      onSelectionUpdate: () => null,
      onTransaction: () => null,
      onFocus: () => null,
      onBlur: () => null,
      onDestroy: () => null,
      onContentError: ({
        error: e
      }) => {
        throw e;
      },
      onPaste: () => null,
      onDrop: () => null,
      onDelete: () => null,
      enableExtensionDispatchTransaction: true
    }, this.isCapturingTransaction = false, this.capturedTransaction = null, this.utils = {
      getUpdatedPosition: P6n,
      createMappablePosition: F6n
    }, this.setOptions(e), this.createExtensionManager(), this.createCommandManager(), this.createSchema(), this.on(`beforeCreate`, this.options.onBeforeCreate), this.emit(`beforeCreate`, {
      editor: this
    }), this.on(`mount`, this.options.onMount), this.on(`unmount`, this.options.onUnmount), this.on(`contentError`, this.options.onContentError), this.on(`create`, this.options.onCreate), this.on(`update`, this.options.onUpdate), this.on(`selectionUpdate`, this.options.onSelectionUpdate), this.on(`transaction`, this.options.onTransaction), this.on(`focus`, this.options.onFocus), this.on(`blur`, this.options.onBlur), this.on(`destroy`, this.options.onDestroy), this.on(`drop`, ({
      event: e,
      slice: t,
      moved: n
    }) => this.options.onDrop(e, t, n)), this.on(`paste`, ({
      event: e,
      slice: t
    }) => this.options.onPaste(e, t)), this.on(`delete`, this.options.onDelete);
    let t = this.createDoc();
    if (!this.editorState) {
      let e = h3n(t, this.options.autofocus);
      this.editorState = v0n.create({
        doc: t,
        schema: this.schema,
        selection: e || void 0
      });
    }
    this.options.element && this.mount(this.options.element);
  }
  mount(e) {
    if (typeof document > `u`) throw Error(`[tiptap error]: The editor cannot be mounted because there is no 'document' defined in this environment.`);
    this.createView(e), this.emit(`mount`, {
      editor: this
    }), this.css && !document.head.contains(this.css) && document.head.appendChild(this.css), window.setTimeout(() => {
      this.isDestroyed || (this.options.autofocus !== false && this.options.autofocus !== null && this.commands.focus(this.options.autofocus), this.emit(`create`, {
        editor: this
      }), this.isInitialized = true);
    }, 0);
  }
  unmount() {
    if (this.editorView) {
      let e = this.editorView.dom;
      e?.editor && delete e.editor, this.editorView.destroy();
    }
    if (this.editorView = null, this.isInitialized = false, this.css && !document.querySelectorAll(`.${this.className}`).length) try {
      typeof this.css.remove == `function` ? this.css.remove() : this.css.parentNode && this.css.parentNode.removeChild(this.css);
    } catch (e) {
      console.warn(`Failed to remove CSS element:`, e);
    }
    this.css = null, this.emit(`unmount`, {
      editor: this
    });
  }
  get storage() {
    return this.extensionStorage;
  }
  get commands() {
    return this.commandManager.commands;
  }
  chain() {
    return this.commandManager.chain();
  }
  can() {
    return this.commandManager.can();
  }
  injectCSS() {
    this.options.injectCSS && typeof document < `u` && (this.css = ubn(Gbn, this.options.injectNonce));
  }
  setOptions(e = {}) {
    this.options = {
      ...this.options,
      ...e
    }, this.editorView && this.state && !this.isDestroyed && (this.options.editorProps && this.view.setProps(this.options.editorProps), this.view.updateState(this.state));
  }
  setEditable(e, t = true) {
    this.setOptions({
      editable: e
    }), t && this.emit(`update`, {
      editor: this,
      transaction: this.state.tr,
      appendedTransactions: []
    });
  }
  get isEditable() {
    return this.options.editable && this.view && this.view.editable;
  }
  get view() {
    return this.editorView ? this.editorView : new Proxy({
      state: this.editorState,
      updateState: e => {
        this.editorState = e;
      },
      dispatch: e => {
        this.dispatchTransaction(e);
      },
      composing: false,
      dragging: null,
      editable: true,
      isDestroyed: false
    }, {
      get: (e, t) => {
        if (this.editorView) return this.editorView[t];
        if (t === `state`) return this.editorState;
        if (t in e) return Reflect.get(e, t);
        throw Error(`[tiptap error]: The editor view is not available. Cannot access view['${t}']. The editor may not be mounted yet.`);
      }
    });
  }
  get state() {
    return this.editorView && (this.editorState = this.view.state), this.editorState;
  }
  registerPlugin(e, t) {
    let n = a6n(t) ? t(e, [...this.state.plugins]) : [...this.state.plugins, e],
      r = this.state.reconfigure({
        plugins: n
      });
    return this.view.updateState(r), r;
  }
  unregisterPlugin(e) {
    if (this.isDestroyed) return;
    let t = this.state.plugins,
      n = t;
    if ([].concat(e).forEach(e => {
      let t = typeof e == `string` ? `${e}$` : e.key;
      n = n.filter(e => !e.key.startsWith(t));
    }), t.length === n.length) return;
    let r = this.state.reconfigure({
      plugins: n
    });
    return this.view.updateState(r), r;
  }
  createExtensionManager() {
    let e = [...(this.options.enableCoreExtensions ? [Lbn, Nbn.configure({
      blockSeparator: this.options.coreExtensionOptions?.clipboardTextSerializer?.blockSeparator
    }), Pbn, zbn, Bbn, Hbn.configure({
      value: this.options.coreExtensionOptions?.tabindex?.value
    }), Ibn, Vbn, Fbn, Ubn.configure({
      direction: this.options.textDirection
    })].filter(e => typeof this.options.enableCoreExtensions != `object` || this.options.enableCoreExtensions[e.name] !== false) : []), ...this.options.extensions].filter(e => [`extension`, `node`, `mark`].includes(e?.type));
    this.extensionManager = new CB(e, this);
  }
  createCommandManager() {
    this.commandManager = new rB({
      editor: this
    });
  }
  createSchema() {
    this.schema = this.extensionManager.schema;
  }
  createDoc() {
    let e;
    try {
      e = Z3n(this.options.content, this.schema, this.options.parseOptions, {
        errorOnInvalidContent: this.options.enableContentCheck
      });
    } catch (e) {
      if (!(e instanceof Error) || ![`[tiptap error]: Invalid JSON content`, `[tiptap error]: Invalid HTML content`].includes(e.message)) throw e;
      let t = Z3n(this.options.content, this.schema, this.options.parseOptions, {
        errorOnInvalidContent: false
      });
      return this.editorState = v0n.create({
        doc: t,
        schema: this.schema,
        selection: h3n(t, this.options.autofocus) || void 0
      }), this.emit(`contentError`, {
        editor: this,
        error: e,
        disableCollaboration: () => {
          `collaboration` in this.storage && typeof this.storage.collaboration == `object` && this.storage.collaboration && (this.storage.collaboration.isDisabled = true), this.options.extensions = this.options.extensions.filter(e => e.name !== `collaboration`), this.createExtensionManager();
        }
      }), this.editorState.doc;
    }
    return e;
  }
  createView(e) {
    let {
        editorProps: t,
        enableExtensionDispatchTransaction: n
      } = this.options,
      r = t.dispatchTransaction || this.dispatchTransaction.bind(this),
      i = n ? this.extensionManager.dispatchTransaction(r) : r,
      a = t.transformPastedHTML,
      o = this.extensionManager.transformPastedHTML(a);
    this.editorView = new T4n(e, {
      ...t,
      attributes: {
        role: `textbox`,
        ...t?.attributes
      },
      dispatchTransaction: i,
      transformPastedHTML: o,
      state: this.editorState,
      markViews: this.extensionManager.markViews,
      nodeViews: this.extensionManager.nodeViews
    });
    let s = this.state.reconfigure({
      plugins: this.extensionManager.plugins
    });
    this.view.updateState(s), this.prependClass(), this.injectCSS();
    let c = this.view.dom;
    c.editor = this;
  }
  createNodeViews() {
    this.view.isDestroyed || this.view.setProps({
      markViews: this.extensionManager.markViews,
      nodeViews: this.extensionManager.nodeViews
    });
  }
  prependClass() {
    this.view.dom.className = `${this.className} ${this.view.dom.className}`;
  }
  captureTransaction(e) {
    this.isCapturingTransaction = true, e(), this.isCapturingTransaction = false;
    let t = this.capturedTransaction;
    return this.capturedTransaction = null, t;
  }
  dispatchTransaction(e) {
    if (this.view.isDestroyed) return;
    if (this.isCapturingTransaction) {
      if (!this.capturedTransaction) {
        this.capturedTransaction = e;
        return;
      }
      e.steps.forEach(e => this.capturedTransaction?.step(e));
      return;
    }
    let {
        state: t,
        transactions: n
      } = this.state.applyTransaction(e),
      r = !this.state.selection.eq(t.selection),
      i = n.includes(e),
      a = this.state;
    if (this.emit(`beforeTransaction`, {
      editor: this,
      transaction: e,
      nextState: t
    }), !i) return;
    this.view.updateState(t), this.emit(`transaction`, {
      editor: this,
      transaction: e,
      appendedTransactions: n.slice(1)
    }), r && this.emit(`selectionUpdate`, {
      editor: this,
      transaction: e
    });
    let o = n.findLast(e => e.getMeta(`focus`) || e.getMeta(`blur`)),
      s = o?.getMeta(`focus`),
      c = o?.getMeta(`blur`);
    s && this.emit(`focus`, {
      editor: this,
      event: s.event,
      transaction: o
    }), c && this.emit(`blur`, {
      editor: this,
      event: c.event,
      transaction: o
    }), e.getMeta(`preventUpdate`) || !n.some(e => e.docChanged) || a.doc.eq(t.doc) || this.emit(`update`, {
      editor: this,
      transaction: e,
      appendedTransactions: n.slice(1)
    });
  }
  getAttributes(e) {
    return S6n(this.state, e);
  }
  isActive(e, t) {
    let n = typeof e == `string` ? e : null,
      r = typeof e == `string` ? t : e;
    return O6n(this.state, n, r);
  }
  getJSON() {
    return this.state.doc.toJSON();
  }
  getHTML() {
    return i6n(this.state.doc.content, this.schema);
  }
  getText(e) {
    let {
      blockSeparator: t = `

`,
      textSerializers: n = {}
    } = e || {};
    return y6n(this.state.doc, {
      blockSeparator: t,
      textSerializers: {
        ...b6n(this.schema),
        ...n
      }
    });
  }
  get isEmpty() {
    return bB(this.state.doc);
  }
  destroy() {
    this.destroyed || (this.destroyed = true, this.emit(`destroy`), this.unmount(), this.removeAllListeners(), this.extensionManager.destroy(), this.extensionManager = null, this.schema = null, this.commandManager = null, this.extensionStorage = {});
  }
  get isDestroyed() {
    return this.editorView?.isDestroyed ?? true;
  }
  $node(e, t) {
    return this.$doc?.querySelector(e, t) || null;
  }
  $nodes(e, t) {
    return this.$doc?.querySelectorAll(e, t) || null;
  }
  $pos(e) {
    let t = this.state.doc.resolve(e),
      n = e > 0 && t.nodeAfter && !t.nodeAfter.isText && t.nodeAfter.isAtom ? t.nodeAfter : null;
    return new Wbn(t, this, false, n);
  }
  get $doc() {
    return this.$pos(0);
  }
};
var TB = class e extends Ebn {
  constructor() {
    super(...arguments), this.type = `node`;
  }
  static create(t = {}) {
    let n = typeof t == `function` ? t() : t;
    return new e(n);
  }
  configure(e) {
    return super.configure(e);
  }
  extend(e) {
    let t = typeof e == `function` ? e() : e;
    return super.extend(t);
  }
};
var qbn = class {
  constructor(e, t, n) {
    this.isDragging = false, this.component = e, this.editor = t.editor, this.options = {
      stopEvent: null,
      ignoreMutation: null,
      ...n
    }, this.extension = t.extension, this.node = t.node, this.decorations = t.decorations, this.innerDecorations = t.innerDecorations, this.view = t.view, this.HTMLAttributes = t.HTMLAttributes, this.getPos = () => {
      try {
        return t.getPos();
      } catch {
        return;
      }
    }, this.mount();
  }
  mount() {}
  get dom() {
    return this.editor.view.dom;
  }
  get contentDOM() {
    return null;
  }
  onDragStart(e) {
    var t;
    let {
        view: n
      } = this.editor,
      r = e.target,
      i = r.nodeType === 3 ? r.parentElement?.closest(`[data-drag-handle]`) : r.closest(`[data-drag-handle]`);
    if (!this.dom || this.contentDOM?.contains(r) || !i) return;
    let a = 0,
      o = 0;
    if (this.dom !== i) {
      let t = this.dom.getBoundingClientRect(),
        n = i.getBoundingClientRect(),
        r = e.offsetX ?? e.nativeEvent?.offsetX,
        s = e.offsetY ?? e.nativeEvent?.offsetY;
      a = n.x - t.x + r, o = n.y - t.y + s;
    }
    let s = this.dom.cloneNode(true);
    try {
      let e = this.dom.getBoundingClientRect();
      s.style.width = `${Math.round(e.width)}px`, s.style.height = `${Math.round(e.height)}px`, s.style.boxSizing = `border-box`, s.style.pointerEvents = `none`;
    } catch {}
    let c = null;
    try {
      c = document.createElement(`div`), c.style.position = `absolute`, c.style.top = `-9999px`, c.style.left = `-9999px`, c.style.pointerEvents = `none`, c.appendChild(s), document.body.appendChild(c), (t = e.dataTransfer) == null || t.setDragImage(s, a, o);
    } finally {
      c && setTimeout(() => {
        try {
          c?.remove();
        } catch {}
      }, 0);
    }
    let l = this.getPos();
    if (typeof l != `number`) return;
    let u = GR.create(n.state.doc, l),
      d = n.state.tr.setSelection(u);
    n.dispatch(d);
  }
  stopEvent(e) {
    if (!this.dom) return false;
    if (typeof this.options.stopEvent == `function`) return this.options.stopEvent({
      event: e
    });
    let t = e.target;
    if (!this.dom.contains(t) || this.contentDOM?.contains(t)) return false;
    let n = e.type.startsWith(`drag`),
      r = e.type === `dragover` || e.type === `dragenter`,
      i = e.type === `drop`;
    if (([`INPUT`, `BUTTON`, `SELECT`, `TEXTAREA`].includes(t.tagName) || t.isContentEditable) && !i && !n) return true;
    let {
        isEditable: a
      } = this.editor,
      {
        isDragging: o
      } = this,
      s = !!this.node.type.spec.draggable,
      c = GR.isSelectable(this.node),
      l = e.type === `copy`,
      u = e.type === `paste`,
      d = e.type === `cut`,
      f = e.type === `mousedown`;
    if (!s && c && n && e.target === this.dom && e.preventDefault(), s && n && !o && e.target === this.dom) return e.preventDefault(), false;
    if (s && a && !o && f) {
      let e = t.closest(`[data-drag-handle]`);
      e && (this.dom === e || this.dom.contains(e)) && (this.isDragging = true, document.addEventListener(`dragend`, () => {
        this.isDragging = false;
      }, {
        once: true
      }), document.addEventListener(`drop`, () => {
        this.isDragging = false;
      }, {
        once: true
      }), document.addEventListener(`mouseup`, () => {
        this.isDragging = false;
      }, {
        once: true
      }));
    }
    return !(o || r || i || l || u || d || f && c);
  }
  ignoreMutation(e) {
    return !this.dom || !this.contentDOM ? true : typeof this.options.ignoreMutation == `function` ? this.options.ignoreMutation({
      mutation: e
    }) : this.node.isLeaf || this.node.isAtom ? true : e.type === `selection` || this.dom.contains(e.target) && e.type === `childList` && (cB() || g3n()) && this.editor.isFocused && [...Array.from(e.addedNodes), ...Array.from(e.removedNodes)].every(e => e.isContentEditable) ? false : this.contentDOM === e.target && e.type === `attributes` || !this.contentDOM.contains(e.target);
  }
  updateAttributes(e) {
    this.editor.commands.command(({
      tr: t
    }) => {
      let n = this.getPos();
      return typeof n == `number` && (t.setNodeMarkup(n, void 0, {
        ...this.node.attrs,
        ...e
      }), true);
    });
  }
  deleteNode() {
    let e = this.getPos();
    if (typeof e != `number`) return;
    let t = e + this.node.nodeSize;
    this.editor.commands.deleteRange({
      from: e,
      to: t
    });
  }
};
var Jbn = TB.create({
  name: `doc`,
  topNode: true,
  content: `block+`,
  renderMarkdown: (e, t) => e.content ? t.renderChildren(e.content, `

`) : ``
});
var EB = `&nbsp;`;
var Ybn = `\xA0`;
var Xbn = TB.create({
  name: `paragraph`,
  priority: 1e3,
  addOptions() {
    return {
      HTMLAttributes: {}
    };
  },
  group: `block`,
  content: `inline*`,
  parseHTML() {
    return [{
      tag: `p`
    }];
  },
  renderHTML({
    HTMLAttributes: e
  }) {
    return [`p`, u6n(this.options.HTMLAttributes, e), 0];
  },
  parseMarkdown: (e, t) => {
    let n = e.tokens || [];
    if (n.length === 1 && n[0].type === `image`) return t.parseChildren([n[0]]);
    let r = t.parseInline(n);
    return n.length === 1 && n[0].type === `text` && (n[0].raw === EB || n[0].text === EB || n[0].raw === Ybn || n[0].text === Ybn) && r.length === 1 && r[0].type === `text` && (r[0].text === EB || r[0].text === Ybn) ? t.createNode(`paragraph`, void 0, []) : t.createNode(`paragraph`, void 0, r);
  },
  renderMarkdown: (e, t, n) => {
    if (!e) return ``;
    let r = Array.isArray(e.content) ? e.content : [];
    if (r.length === 0) {
      let e = Array.isArray(n?.previousNode?.content) ? n.previousNode.content : [];
      return n?.previousNode?.type === `paragraph` && e.length === 0 ? EB : ``;
    }
    return t.renderChildren(r);
  },
  addCommands() {
    return {
      setParagraph: () => ({
        commands: e
      }) => e.setNode(this.name)
    };
  },
  addKeyboardShortcuts() {
    return {
      "Mod-Alt-0": () => this.editor.commands.setParagraph()
    };
  }
});
var Zbn = TB.create({
  name: `text`,
  group: `inline`,
  parseMarkdown: e => ({
    type: `text`,
    text: e.text || ``
  }),
  renderMarkdown: e => e.text || ``
});
function Qbn(e = {}) {
  return new YR({
    view(t) {
      return new $bn(t, e);
    }
  });
}

var $bn = class {
  constructor(e, t) {
    this.editorView = e, this.cursorPos = null, this.element = null, this.timeout = -1, this.lastDragEvent = null, this.width = t.width ?? 1, this.color = t.color === false ? void 0 : t.color || `black`, this.class = t.class, this.handlers = [`dragover`, `dragend`, `drop`, `dragleave`].map(t => {
      let n = e => {
        this[t](e);
      };
      return e.dom.addEventListener(t, n), {
        name: t,
        handler: n
      };
    });
  }
  destroy() {
    this.handlers.forEach(({
      name: e,
      handler: t
    }) => this.editorView.dom.removeEventListener(e, t));
  }
  update(e, t) {
    if (this.cursorPos != null && t.doc != e.state.doc) {
      if (this.lastDragEvent) {
        let e = this.computeTarget(this.lastDragEvent);
        e == this.cursorPos ? this.updateOverlay() : this.setCursor(e);
      } else this.updateOverlay();
    }
  }
  setCursor(e) {
    e != this.cursorPos && (this.cursorPos = e, e == null ? (this.element.parentNode.removeChild(this.element), this.element = null) : this.updateOverlay());
  }
  updateOverlay() {
    let e = this.editorView.state.doc.resolve(this.cursorPos),
      t = !e.parent.inlineContent,
      n,
      r = this.editorView.dom,
      i = r.getBoundingClientRect(),
      a = i.width / r.offsetWidth,
      o = i.height / r.offsetHeight;
    if (t) {
      let t = e.nodeBefore,
        r = e.nodeAfter;
      if (t || r) {
        let e = this.editorView.nodeDOM(this.cursorPos - (t ? t.nodeSize : 0));
        if (e) {
          let i = e.getBoundingClientRect(),
            a = t ? i.bottom : i.top;
          t && r && (a = (a + this.editorView.nodeDOM(this.cursorPos).getBoundingClientRect().top) / 2);
          let s = this.width / 2 * o;
          n = {
            left: i.left,
            right: i.right,
            top: a - s,
            bottom: a + s
          };
        }
      }
    }
    if (!n) {
      let e = this.editorView.coordsAtPos(this.cursorPos),
        t = this.width / 2 * a;
      n = {
        left: e.left - t,
        right: e.left + t,
        top: e.top,
        bottom: e.bottom
      };
    }
    let s = this.editorView.dom.offsetParent;
    this.element || (this.element = s.appendChild(document.createElement(`div`)), this.class && (this.element.className = this.class), this.element.style.cssText = `position: absolute; z-index: 50; pointer-events: none;`, this.color && (this.element.style.backgroundColor = this.color)), this.element.classList.toggle(`prosemirror-dropcursor-block`, t), this.element.classList.toggle(`prosemirror-dropcursor-inline`, !t);
    let c, l;
    if (!s || s == document.body && getComputedStyle(s).position == `static`) c = -pageXOffset, l = -pageYOffset;else {
      let e = s.getBoundingClientRect(),
        t = e.width / s.offsetWidth,
        n = e.height / s.offsetHeight;
      c = e.left - s.scrollLeft * t, l = e.top - s.scrollTop * n;
    }
    this.element.style.left = (n.left - c) / a + `px`, this.element.style.top = (n.top - l) / o + `px`, this.element.style.width = (n.right - n.left) / a + `px`, this.element.style.height = (n.bottom - n.top) / o + `px`;
  }
  scheduleRemoval(e) {
    clearTimeout(this.timeout), this.timeout = setTimeout(() => this.setCursor(null), e);
  }
  computeTarget(e) {
    let t = this.editorView.posAtCoords({
        left: e.clientX,
        top: e.clientY
      }),
      n = t && t.inside >= 0 && this.editorView.state.doc.nodeAt(t.inside),
      r = n && n.type.spec.disableDropCursor,
      i = typeof r == `function` ? r(this.editorView, t, e) : r;
    if (!t || i) return null;
    let a = t.pos;
    if (this.editorView.dragging && this.editorView.dragging.slice) {
      let e = V1n(this.editorView.state.doc, a, this.editorView.dragging.slice);
      e != null && (a = e);
    }
    return a;
  }
  dragover(e) {
    if (!this.editorView.editable) return;
    this.lastDragEvent = e;
    let t = this.computeTarget(e);
    t != null && (this.setCursor(t), this.scheduleRemoval(5e3));
  }
  dragend() {
    this.scheduleRemoval(20);
  }
  drop() {
    this.scheduleRemoval(20);
  }
  dragleave(e) {
    this.editorView.dom.contains(e.relatedTarget) || this.setCursor(null);
  }
};
var DB = class e extends UR {
  constructor(e) {
    super(e, e);
  }
  map(t, n) {
    let r = t.resolve(n.map(this.head));
    return e.valid(r) ? new e(r) : UR.near(r);
  }
  content() {
    return pR.empty;
  }
  eq(t) {
    return t instanceof e && t.head == this.head;
  }
  toJSON() {
    return {
      type: `gapcursor`,
      pos: this.head
    };
  }
  static fromJSON(t, n) {
    if (typeof n.pos != `number`) throw RangeError(`Invalid input for GapCursor.fromJSON`);
    return new e(t.resolve(n.pos));
  }
  getBookmark() {
    return new e8n(this.anchor);
  }
  static valid(e) {
    let t = e.parent;
    if (t.inlineContent || !n8n(e) || !r8n(e)) return false;
    let n = t.type.spec.allowGapCursor;
    if (n != null) return n;
    let r = t.contentMatchAt(e.index()).defaultType;
    return r && r.isTextblock;
  }
  static findGapCursorFrom(t, n, r = false) {
    e: for (;;) {
      if (!r && e.valid(t)) return t;
      let i = t.pos,
        a = null;
      for (let r = t.depth;; r--) {
        let o = t.node(r);
        if (n > 0 ? t.indexAfter(r) < o.childCount : t.index(r) > 0) {
          a = o.child(n > 0 ? t.indexAfter(r) : t.index(r) - 1);
          break;
        }
        if (r == 0) return null;
        i += n;
        let s = t.doc.resolve(i);
        if (e.valid(s)) return s;
      }
      for (;;) {
        let o = n > 0 ? a.firstChild : a.lastChild;
        if (!o) {
          if (a.isAtom && !a.isText && !GR.isSelectable(a)) {
            t = t.doc.resolve(i + a.nodeSize * n), r = false;
            continue e;
          }
          break;
        }
        a = o, i += n;
        let s = t.doc.resolve(i);
        if (e.valid(s)) return s;
      }
      return null;
    }
  }
};
DB.prototype.visible = false, DB.findFrom = DB.findGapCursorFrom, UR.jsonID(`gapcursor`, DB);
var e8n = class e {
  constructor(e) {
    this.pos = e;
  }
  map(t) {
    return new e(t.map(this.pos));
  }
  resolve(e) {
    let t = e.resolve(this.pos);
    return DB.valid(t) ? new DB(t) : UR.near(t);
  }
};
function t8n(e) {
  return e.isAtom || e.spec.isolating || e.spec.createGapCursor;
}

function n8n(e) {
  for (let t = e.depth; t >= 0; t--) {
    let n = e.index(t),
      r = e.node(t);
    if (n == 0) {
      if (r.type.spec.isolating) return true;
    } else for (let e = r.child(n - 1);; e = e.lastChild) {
      if (e.childCount == 0 && !e.inlineContent || t8n(e.type)) return true;
      if (e.inlineContent) return false;
    }
  }
  return true;
}

function r8n(e) {
  for (let t = e.depth; t >= 0; t--) {
    let n = e.indexAfter(t),
      r = e.node(t);
    if (n == r.childCount) {
      if (r.type.spec.isolating) return true;
    } else for (let e = r.child(n);; e = e.firstChild) {
      if (e.childCount == 0 && !e.inlineContent || t8n(e.type)) return true;
      if (e.inlineContent) return false;
    }
  }
  return true;
}

function i8n() {
  return new YR({
    props: {
      decorations: c8n,
      createSelectionBetween(e, t, n) {
        return t.pos == n.pos && DB.valid(n) ? new DB(n) : null;
      },
      handleClick: o8n,
      handleKeyDown: a8n,
      handleDOMEvents: {
        beforeinput: s8n
      }
    }
  });
}

var a8n = U4n({
  ArrowLeft: OB(`horiz`, -1),
  ArrowRight: OB(`horiz`, 1),
  ArrowUp: OB(`vert`, -1),
  ArrowDown: OB(`vert`, 1)
});
function OB(e, t) {
  let n = e == `vert` ? t > 0 ? `down` : `up` : t > 0 ? `right` : `left`;
  return function (e, r, i) {
    let a = e.selection,
      o = t > 0 ? a.$to : a.$from,
      s = a.empty;
    if (a instanceof WR) {
      if (!i.endOfTextblock(n) || o.depth == 0) return false;
      s = false, o = e.doc.resolve(t > 0 ? o.after() : o.before());
    }
    let c = DB.findGapCursorFrom(o, t, s);
    return c ? (r && r(e.tr.setSelection(new DB(c))), true) : false;
  };
}

function o8n(e, t, n) {
  if (!e || !e.editable) return false;
  let r = e.state.doc.resolve(t);
  if (!DB.valid(r)) return false;
  let i = e.posAtCoords({
    left: n.clientX,
    top: n.clientY
  });
  return i && i.inside > -1 && GR.isSelectable(e.state.doc.nodeAt(i.inside)) ? false : (e.dispatch(e.state.tr.setSelection(new DB(r))), true);
}

function s8n(e, t) {
  if (t.inputType != `insertCompositionText` || !(e.state.selection instanceof DB)) return false;
  let {
      $from: n
    } = e.state.selection,
    r = n.parent.contentMatchAt(n.index()).findWrapping(e.state.schema.nodes.text);
  if (!r) return false;
  let i = cR.empty;
  for (let e = r.length - 1; e >= 0; e--) i = cR.from(r[e].createAndFill(null, i));
  let a = e.state.tr.replace(n.pos, n.pos, new pR(i, 0, 0));
  return a.setSelection(WR.near(a.doc.resolve(n.pos + 1))), e.dispatch(a), false;
}

function c8n(e) {
  if (!(e.selection instanceof DB)) return null;
  let t = document.createElement(`div`);
  return t.className = `ProseMirror-gapcursor`, Yz.create(e.doc, [Kz.widget(e.selection.head, t, {
    key: `gapcursor`
  })]);
}

var kB = 200;
var AB = function () {};
AB.prototype.append = function (e) {
  return e.length ? (e = AB.from(e), !this.length && e || e.length < kB && this.leafAppend(e) || this.length < kB && e.leafPrepend(this) || this.appendInner(e)) : this;
}, AB.prototype.prepend = function (e) {
  return e.length ? AB.from(e).append(this) : this;
}, AB.prototype.appendInner = function (e) {
  return new u8n(this, e);
}, AB.prototype.slice = function (e, t) {
  return e === void 0 && (e = 0), t === void 0 && (t = this.length), e >= t ? AB.empty : this.sliceInner(Math.max(0, e), Math.min(this.length, t));
}, AB.prototype.get = function (e) {
  if (!(e < 0 || e >= this.length)) return this.getInner(e);
}, AB.prototype.forEach = function (e, t, n) {
  t === void 0 && (t = 0), n === void 0 && (n = this.length), t <= n ? this.forEachInner(e, t, n, 0) : this.forEachInvertedInner(e, t, n, 0);
}, AB.prototype.map = function (e, t, n) {
  t === void 0 && (t = 0), n === void 0 && (n = this.length);
  var r = [];
  return this.forEach(function (t, n) {
    return r.push(e(t, n));
  }, t, n), r;
}, AB.from = function (e) {
  return e instanceof AB ? e : e && e.length ? new l8n(e) : AB.empty;
};
var l8n = function (e) {
  function t(t) {
    e.call(this), this.values = t;
  }
  e && (t.__proto__ = e), t.prototype = Object.create(e && e.prototype), t.prototype.constructor = t;
  var n = {
    length: {
      configurable: true
    },
    depth: {
      configurable: true
    }
  };
  return t.prototype.flatten = function () {
    return this.values;
  }, t.prototype.sliceInner = function (e, n) {
    return e == 0 && n == this.length ? this : new t(this.values.slice(e, n));
  }, t.prototype.getInner = function (e) {
    return this.values[e];
  }, t.prototype.forEachInner = function (e, t, n, r) {
    for (var i = t; i < n; i++) if (e(this.values[i], r + i) === false) return false;
  }, t.prototype.forEachInvertedInner = function (e, t, n, r) {
    for (var i = t - 1; i >= n; i--) if (e(this.values[i], r + i) === false) return false;
  }, t.prototype.leafAppend = function (e) {
    if (this.length + e.length <= kB) return new t(this.values.concat(e.flatten()));
  }, t.prototype.leafPrepend = function (e) {
    if (this.length + e.length <= kB) return new t(e.flatten().concat(this.values));
  }, n.length.get = function () {
    return this.values.length;
  }, n.depth.get = function () {
    return 0;
  }, Object.defineProperties(t.prototype, n), t;
}(AB);
AB.empty = new l8n([]);
var u8n = function (e) {
  function t(t, n) {
    e.call(this), this.left = t, this.right = n, this.length = t.length + n.length, this.depth = Math.max(t.depth, n.depth) + 1;
  }
  return e && (t.__proto__ = e), t.prototype = Object.create(e && e.prototype), t.prototype.constructor = t, t.prototype.flatten = function () {
    return this.left.flatten().concat(this.right.flatten());
  }, t.prototype.getInner = function (e) {
    return e < this.left.length ? this.left.get(e) : this.right.get(e - this.left.length);
  }, t.prototype.forEachInner = function (e, t, n, r) {
    var i = this.left.length;
    if (t < i && this.left.forEachInner(e, t, Math.min(n, i), r) === false || n > i && this.right.forEachInner(e, Math.max(t - i, 0), Math.min(this.length, n) - i, r + i) === false) return false;
  }, t.prototype.forEachInvertedInner = function (e, t, n, r) {
    var i = this.left.length;
    if (t > i && this.right.forEachInvertedInner(e, t - i, Math.max(n, i) - i, r + i) === false || n < i && this.left.forEachInvertedInner(e, Math.min(t, i), n, r) === false) return false;
  }, t.prototype.sliceInner = function (e, t) {
    if (e == 0 && t == this.length) return this;
    var n = this.left.length;
    return t <= n ? this.left.slice(e, t) : e >= n ? this.right.slice(e - n, t - n) : this.left.slice(e, n).append(this.right.slice(0, t - n));
  }, t.prototype.leafAppend = function (e) {
    var n = this.right.leafAppend(e);
    if (n) return new t(this.left, n);
  }, t.prototype.leafPrepend = function (e) {
    var n = this.left.leafPrepend(e);
    if (n) return new t(n, this.right);
  }, t.prototype.appendInner = function (e) {
    return this.left.depth >= Math.max(this.right.depth, e.depth) + 1 ? new t(this.left, new t(this.right, e)) : new t(this, e);
  }, t;
}(AB);
var d8n = 500;
var jB = class e {
  constructor(e, t) {
    this.items = e, this.eventCount = t;
  }
  popEvent(t, n) {
    if (this.eventCount == 0) return null;
    let r = this.items.length;
    for (;; r--) if (this.items.get(r - 1).selection) {
      --r;
      break;
    }
    let i, a;
    n && (i = this.remapping(r, this.items.length), a = i.maps.length);
    let o = t.tr,
      s,
      c,
      l = [],
      u = [];
    return this.items.forEach((t, n) => {
      if (!t.step) i || (i = this.remapping(r, n + 1), a = i.maps.length), a--, u.push(t);else {
        if (i) {
          u.push(new MB(t.map));
          let e = t.step.map(i.slice(a)),
            n;
          e && o.maybeStep(e).doc && (n = o.mapping.maps[o.mapping.maps.length - 1], l.push(new MB(n, void 0, void 0, l.length + u.length))), a--, n && i.appendMap(n, a);
        } else o.maybeStep(t.step);
        if (t.selection) return s = i ? t.selection.map(i.slice(a)) : t.selection, c = new e(this.items.slice(0, r).append(u.reverse().concat(l)), this.eventCount - 1), false;
      }
    }, this.items.length, 0), {
      remaining: c,
      transform: o,
      selection: s
    };
  }
  addTransform(t, n, r, i) {
    let a = [],
      o = this.eventCount,
      s = this.items,
      c = !i && s.length ? s.get(s.length - 1) : null;
    for (let e = 0; e < t.steps.length; e++) {
      let r = t.steps[e].invert(t.docs[e]),
        l = new MB(t.mapping.maps[e], r, n),
        u;
      (u = c && c.merge(l)) && (l = u, e ? a.pop() : s = s.slice(0, s.length - 1)), a.push(l), n &&= (o++, void 0), i || (c = l);
    }
    let l = o - r.depth;
    return l > p8n && (s = f8n(s, l), o -= l), new e(s.append(a), o);
  }
  remapping(e, t) {
    let n = new h1n();
    return this.items.forEach((t, r) => {
      let i = t.mirrorOffset != null && r - t.mirrorOffset >= e ? n.maps.length - t.mirrorOffset : void 0;
      n.appendMap(t.map, i);
    }, e, t), n;
  }
  addMaps(t) {
    return this.eventCount == 0 ? this : new e(this.items.append(t.map(e => new MB(e))), this.eventCount);
  }
  rebased(t, n) {
    if (!this.eventCount) return this;
    let r = [],
      i = Math.max(0, this.items.length - n),
      a = t.mapping,
      o = t.steps.length,
      s = this.eventCount;
    this.items.forEach(e => {
      e.selection && s--;
    }, i);
    let c = n;
    this.items.forEach(e => {
      let n = a.getMirror(--c);
      if (n == null) return;
      o = Math.min(o, n);
      let i = a.maps[n];
      if (e.step) {
        let o = t.steps[n].invert(t.docs[n]),
          l = e.selection && e.selection.map(a.slice(c + 1, n));
        l && s++, r.push(new MB(i, o, l));
      } else r.push(new MB(i));
    }, i);
    let l = [];
    for (let e = n; e < o; e++) l.push(new MB(a.maps[e]));
    let u = this.items.slice(0, i).append(l).append(r),
      d = new e(u, s);
    return d.emptyItemCount() > d8n && (d = d.compress(this.items.length - r.length)), d;
  }
  emptyItemCount() {
    let e = 0;
    return this.items.forEach(t => {
      t.step || e++;
    }), e;
  }
  compress(t = this.items.length) {
    let n = this.remapping(0, t),
      r = n.maps.length,
      i = [],
      a = 0;
    return this.items.forEach((e, o) => {
      if (o >= t) i.push(e), e.selection && a++;else if (e.step) {
        let t = e.step.map(n.slice(r)),
          o = t && t.getMap();
        if (r--, o && n.appendMap(o, r), t) {
          let s = e.selection && e.selection.map(n.slice(r));
          s && a++;
          let c = new MB(o.invert(), t, s),
            l,
            u = i.length - 1;
          (l = i.length && i[u].merge(c)) ? i[u] = l : i.push(c);
        }
      } else e.map && r--;
    }, this.items.length, 0), new e(AB.from(i.reverse()), a);
  }
};
jB.empty = new jB(AB.empty, 0);
function f8n(e, t) {
  let n;
  return e.forEach((e, r) => {
    if (e.selection && t-- == 0) return n = r, false;
  }), e.slice(n);
}

var MB = class e {
  constructor(e, t, n, r) {
    this.map = e, this.step = t, this.selection = n, this.mirrorOffset = r;
  }
  merge(t) {
    if (this.step && t.step && !t.selection) {
      let n = t.step.merge(this.step);
      if (n) return new e(n.getMap().invert(), n, this.selection);
    }
  }
};
var NB = class {
  constructor(e, t, n, r, i) {
    this.done = e, this.undone = t, this.prevRanges = n, this.prevTime = r, this.prevComposition = i;
  }
};
var p8n = 20;
function m8n(e, t, n, r) {
  let i = n.getMeta(FB),
    a;
  if (i) return i.historyState;
  n.getMeta(x8n) && (e = new NB(e.done, e.undone, null, 0, -1));
  let o = n.getMeta(`appendedTransaction`);
  if (n.steps.length == 0) return e;
  if (o && o.getMeta(FB)) return o.getMeta(FB).redo ? new NB(e.done.addTransform(n, void 0, r, PB(t)), e.undone, g8n(n.mapping.maps), e.prevTime, e.prevComposition) : new NB(e.done, e.undone.addTransform(n, void 0, r, PB(t)), null, e.prevTime, e.prevComposition);
  if (n.getMeta(`addToHistory`) !== false && !(o && o.getMeta(`addToHistory`) === false)) {
    let i = n.getMeta(`composition`),
      a = e.prevTime == 0 || !o && e.prevComposition != i && (e.prevTime < (n.time || 0) - r.newGroupDelay || !h8n(n, e.prevRanges)),
      s = o ? _8n(e.prevRanges, n.mapping) : g8n(n.mapping.maps);
    return new NB(e.done.addTransform(n, a ? t.selection.getBookmark() : void 0, r, PB(t)), jB.empty, s, n.time, i ?? e.prevComposition);
  }
  return (a = n.getMeta(`rebased`)) ? new NB(e.done.rebased(n, a), e.undone.rebased(n, a), _8n(e.prevRanges, n.mapping), e.prevTime, e.prevComposition) : new NB(e.done.addMaps(n.mapping.maps), e.undone.addMaps(n.mapping.maps), _8n(e.prevRanges, n.mapping), e.prevTime, e.prevComposition);
}

function h8n(e, t) {
  if (!t) return false;
  if (!e.docChanged) return true;
  let n = false;
  return e.mapping.maps[0].forEach((e, r) => {
    for (let i = 0; i < t.length; i += 2) e <= t[i + 1] && r >= t[i] && (n = true);
  }), n;
}

function g8n(e) {
  let t = [];
  for (let n = e.length - 1; n >= 0 && t.length == 0; n--) e[n].forEach((e, n, r, i) => t.push(r, i));
  return t;
}

function _8n(e, t) {
  if (!e) return null;
  let n = [];
  for (let r = 0; r < e.length; r += 2) {
    let i = t.map(e[r], 1),
      a = t.map(e[r + 1], -1);
    i <= a && n.push(i, a);
  }
  return n;
}

function v8n(e, t, n) {
  let r = PB(t),
    i = FB.get(t).spec.config,
    a = (n ? e.undone : e.done).popEvent(t, r);
  if (!a) return null;
  let o = a.selection.resolve(a.transform.doc),
    s = (n ? e.done : e.undone).addTransform(a.transform, t.selection.getBookmark(), i, r),
    c = new NB(n ? s : a.remaining, n ? a.remaining : s, null, 0, -1);
  return a.transform.setSelection(o).setMeta(FB, {
    redo: n,
    historyState: c
  });
}

var y8n = false;
var b8n = null;
function PB(e) {
  let t = e.plugins;
  if (b8n != t) {
    y8n = false, b8n = t;
    for (let e = 0; e < t.length; e++) if (t[e].spec.historyPreserveItems) {
      y8n = true;
      break;
    }
  }
  return y8n;
}

var FB = new XR(`history`);
var x8n = new XR(`closeHistory`);
function S8n(e = {}) {
  return e = {
    depth: e.depth || 100,
    newGroupDelay: e.newGroupDelay || 500
  }, new YR({
    key: FB,
    state: {
      init() {
        return new NB(jB.empty, jB.empty, null, 0, -1);
      },
      apply(t, n, r) {
        return m8n(n, r, t, e);
      }
    },
    config: e,
    props: {
      handleDOMEvents: {
        beforeinput(e, t) {
          let n = t.inputType,
            r = n == `historyUndo` ? w8n : n == `historyRedo` ? T8n : null;
          return !r || !e.editable ? false : (t.preventDefault(), r(e.state, e.dispatch));
        }
      }
    }
  });
}

function C8n(e, t) {
  return (n, r) => {
    let i = FB.getState(n);
    if (!i || (e ? i.undone : i.done).eventCount == 0) return false;
    if (r) {
      let a = v8n(i, n, e);
      a && r(t ? a.scrollIntoView() : a);
    }
    return true;
  };
}

var w8n = C8n(false, true);
var T8n = C8n(true, true);
wB.create({
  name: `characterCount`,
  addOptions() {
    return {
      limit: null,
      autoTrim: true,
      mode: `textSize`,
      textCounter: e => e.length,
      wordCounter: e => e.split(` `).filter(e => e !== ``).length
    };
  },
  addStorage() {
    return {
      characters: () => 0,
      words: () => 0
    };
  },
  onBeforeCreate() {
    this.storage.characters = e => {
      let t = e?.node || this.editor.state.doc;
      if ((e?.mode || this.options.mode) === `textSize`) {
        let e = t.textBetween(0, t.content.size, void 0, ` `);
        return this.options.textCounter(e);
      }
      return t.nodeSize;
    }, this.storage.words = e => {
      let t = e?.node || this.editor.state.doc,
        n = t.textBetween(0, t.content.size, ` `, ` `);
      return this.options.wordCounter(n);
    };
  },
  addProseMirrorPlugins() {
    let e = false;
    return [new YR({
      key: new XR(`characterCount`),
      appendTransaction: (t, n, r) => {
        if (e) return;
        let i = this.options.limit,
          a = this.options.autoTrim;
        if (i == null || i === 0 || a === false) {
          e = true;
          return;
        }
        let o = this.storage.characters({
          node: r.doc
        });
        if (o > i) {
          let t = o - i;
          console.warn(`[CharacterCount] Initial content exceeded limit of ${i} characters. Content was automatically trimmed.`);
          let n = r.tr.deleteRange(0, t);
          return e = true, n;
        }
        e = true;
      },
      filterTransaction: (e, t) => {
        let n = this.options.limit;
        if (!e.docChanged || n === 0 || n == null) return true;
        let r = this.storage.characters({
            node: t.doc
          }),
          i = this.storage.characters({
            node: e.doc
          });
        if (i <= n || r > n && i > n && i <= r) return true;
        if (r > n && i > n && i > r || !e.getMeta(`paste`)) return false;
        let a = e.selection.$head.pos,
          o = a - (i - n),
          s = a;
        return e.deleteRange(o, s), !(this.storage.characters({
          node: e.doc
        }) > n);
      }
    })];
  }
}), wB.create({
  name: `dropCursor`,
  addOptions() {
    return {
      color: `currentColor`,
      width: 1,
      class: void 0
    };
  },
  addProseMirrorPlugins() {
    return [Qbn(this.options)];
  }
}), wB.create({
  name: `focus`,
  addOptions() {
    return {
      className: `has-focus`,
      mode: `all`
    };
  },
  addProseMirrorPlugins() {
    return [new YR({
      key: new XR(`focus`),
      props: {
        decorations: ({
          doc: e,
          selection: t
        }) => {
          let {
              isEditable: n,
              isFocused: r
            } = this.editor,
            {
              anchor: i
            } = t,
            a = [];
          if (!n || !r) return Yz.create(e, []);
          let o = 0;
          this.options.mode === `deepest` && e.descendants((e, t) => {
            if (!e.isText) {
              if (!(i >= t && i <= t + e.nodeSize - 1)) return false;
              o += 1;
            }
          });
          let s = 0;
          return e.descendants((e, t) => {
            if (e.isText || !(i >= t && i <= t + e.nodeSize - 1)) return false;
            if (s += 1, this.options.mode === `deepest` && o - s > 0 || this.options.mode === `shallowest` && s > 1) return this.options.mode === `deepest`;
            a.push(Kz.node(t, t + e.nodeSize, {
              class: this.options.className
            }));
          }), Yz.create(e, a);
        }
      }
    })];
  }
}), wB.create({
  name: `gapCursor`,
  addProseMirrorPlugins() {
    return [i8n()];
  },
  extendNodeSchema(e) {
    return {
      allowGapCursor: mB(pB(e, `allowGapCursor`, {
        name: e.name,
        options: e.options,
        storage: e.storage
      })) ?? null
    };
  }
});
var E8n = `placeholder`;
var D8n = new XR(`tiptap__placeholder`);
function O8n(e) {
  let {
      editor: t,
      placeholder: n,
      dataAttribute: r,
      pos: i,
      node: a,
      isEmptyDoc: o,
      hasAnchor: s,
      classes: {
        emptyNode: c,
        emptyEditor: l
      }
    } = e,
    u = [c];
  return o && u.push(l), Kz.node(i, i + a.nodeSize, {
    class: u.join(` `),
    [r]: typeof n == `function` ? n({
      editor: t,
      node: a,
      pos: i,
      hasAnchor: s
    }) : n
  });
}

function k8n(e, t) {
  return typeof e == `function` ? e(t) : e;
}

function A8n({
  editor: e,
  options: t,
  dataAttribute: n,
  doc: r,
  selection: i,
  from: a,
  to: o
}) {
  let {
      anchor: s
    } = i,
    c = [],
    l = e.isEmpty;
  return r.nodesBetween(a, o, (r, i) => {
    let a = s >= i && s <= i + r.nodeSize,
      o = !r.isLeaf && bB(r);
    return r.type.isTextblock && (a || !t.showOnlyCurrent) && o && c.push(O8n({
      editor: e,
      isEmptyDoc: l,
      dataAttribute: n,
      hasAnchor: a,
      placeholder: t.placeholder,
      classes: {
        emptyEditor: t.emptyEditorClass,
        emptyNode: k8n(t.emptyNodeClass, {
          editor: e,
          node: r,
          pos: i,
          hasAnchor: a
        })
      },
      node: r,
      pos: i
    })), t.includeChildren;
  }), c;
}

function j8n({
  editor: e,
  options: t,
  dataAttribute: n,
  doc: r,
  selection: i
}) {
  if (!e.isEditable && t.showOnlyWhenEditable) return null;
  let {
      anchor: a
    } = i,
    o = [],
    s = e.isEmpty;
  if (t.showOnlyCurrent && !t.includeChildren) {
    let i = r.resolve(a),
      c = i.depth > 0 ? i.node(1) : i.nodeAfter,
      l = i.depth > 0 ? i.before(1) : a;
    if (c && c.type.isTextblock && bB(c)) {
      let r = a >= l && a <= l + c.nodeSize;
      o.push(O8n({
        editor: e,
        isEmptyDoc: s,
        dataAttribute: n,
        hasAnchor: r,
        placeholder: t.placeholder,
        classes: {
          emptyEditor: t.emptyEditorClass,
          emptyNode: k8n(t.emptyNodeClass, {
            editor: e,
            node: c,
            pos: l,
            hasAnchor: r
          })
        },
        node: c,
        pos: l
      }));
    }
  } else o.push(...A8n({
    editor: e,
    options: t,
    dataAttribute: n,
    doc: r,
    selection: i,
    from: 0,
    to: r.content.size
  }));
  return Yz.create(r, o);
}

function IB(e, t) {
  let n = e.resolve(t);
  if (n.depth === 0) {
    let e = n.nodeAfter ?? n.nodeBefore;
    if (!e) return {
      from: t,
      to: t
    };
    let r = n.nodeAfter ? t : t - e.nodeSize;
    return {
      from: r,
      to: r + e.nodeSize
    };
  }
  let r = n.before(1);
  return {
    from: r,
    to: r + n.node(1).nodeSize
  };
}

function LB(e, t) {
  return {
    from: Math.max(0, t.from - 1),
    to: Math.min(e.content.size, t.to - 1)
  };
}

function M8n(e, t, n) {
  let r = [];
  return e.forEach((e, i) => {
    let a = i,
      o = a + e.nodeSize,
      s = a + 1,
      c = o + 1;
    s < n && c > t && r.push({
      from: a,
      to: o
    });
  }), r;
}

function N8n(e) {
  if (e.length === 0) return [];
  let t = [...e].sort((e, t) => e.from - t.from),
    n = [{
      ...t[0]
    }];
  for (let e = 1; e < t.length; e += 1) {
    let r = n[n.length - 1],
      i = t[e];
    i.from <= r.to ? r.to = Math.max(r.to, i.to) : n.push({
      ...i
    });
  }
  return n;
}

function P8n(e, t) {
  let n = M8n(e, t.from, t.to);
  return n.push(LB(e, IB(e, t.from))), t.to > t.from ? n.push(LB(e, IB(e, Math.min(t.to, e.content.size + 1) - 1))) : t.from < e.content.size + 1 && n.push(LB(e, IB(e, Math.min(t.from + 1, e.content.size)))), n;
}

function F8n(e, t, n) {
  let r = [];
  if (e.docChanged) {
    let t = T6n(e);
    for (let e of t) r.push(...P8n(n.doc, e.newRange));
  }
  return e.selectionSet && (r.push(LB(n.doc, IB(n.doc, e.mapping.map(t.selection.anchor)))), r.push(LB(n.doc, IB(n.doc, n.selection.anchor)))), N8n(r);
}

function I8n(e, t, n) {
  let r = Math.max(0, Math.min(e, n.content.size));
  return {
    from: r,
    to: Math.max(r, Math.min(t, n.content.size))
  };
}

function L8n({
  decorations: e,
  ranges: t,
  editor: n,
  options: r,
  dataAttribute: i,
  doc: a,
  selection: o
}) {
  let s = e;
  for (let e of t) {
    let {
        from: t,
        to: c
      } = I8n(e.from, e.to, a),
      l = s.find(t, c).filter(e => e.from >= t && e.to <= c);
    l.length && (s = s.remove(l));
    let u = A8n({
      editor: n,
      options: r,
      dataAttribute: i,
      doc: a,
      selection: o,
      from: t,
      to: c
    });
    u.length && (s = s.add(a, u));
  }
  return s;
}

function R8n({
  editor: e,
  options: t,
  dataAttribute: n
}) {
  return {
    init(r, i) {
      return j8n({
        editor: e,
        options: t,
        dataAttribute: n,
        doc: i.doc,
        selection: i.selection
      }) ?? Yz.empty;
    },
    apply(r, i, a, o) {
      return !r.docChanged && !r.selectionSet ? i : L8n({
        decorations: i.map(r.mapping, r.doc),
        ranges: F8n(r, a, o),
        editor: e,
        options: t,
        dataAttribute: n,
        doc: o.doc,
        selection: o.selection
      });
    }
  };
}

function z8n(e) {
  return e.replace(/\s+/g, `-`).replace(/[^a-zA-Z0-9-]/g, ``).replace(/^[0-9-]+/, ``).replace(/^-+/, ``).toLowerCase();
}

function B8n({
  editor: e,
  options: t
}) {
  let n = t.dataAttribute ? `data-${z8n(t.dataAttribute)}` : `data-${E8n}`,
    r = t.showOnlyCurrent && !t.includeChildren;
  return new YR({
    key: D8n,
    ...(r ? {} : {
      state: R8n({
        editor: e,
        options: t,
        dataAttribute: n
      })
    }),
    props: {
      decorations: r ? ({
        doc: r,
        selection: i
      }) => j8n({
        editor: e,
        options: t,
        dataAttribute: n,
        doc: r,
        selection: i
      }) : n => t.showOnlyWhenEditable && !e.isEditable ? Yz.empty : D8n.getState(n) ?? Yz.empty
    }
  });
}

var V8n = wB.create({
  name: `placeholder`,
  addOptions() {
    return {
      emptyEditorClass: `is-editor-empty`,
      emptyNodeClass: `is-empty`,
      dataAttribute: E8n,
      placeholder: `Write something …`,
      showOnlyWhenEditable: true,
      showOnlyCurrent: true,
      includeChildren: false
    };
  },
  addProseMirrorPlugins() {
    return [B8n({
      editor: this.editor,
      options: this.options
    })];
  }
});
function H8n(e, t) {
  return !e.selection.empty && !j6n(e.selection) && t.isEditable;
}

function U8n(e, t) {
  return H8n(e, t) && !t.isFocused && !t.view.dragging;
}

function W8n() {
  var e;
  (e = window.getSelection()) == null || e.removeAllRanges();
}

function G8n(e) {
  e.focus();
}

wB.create({
  name: `selection`,
  addOptions() {
    return {
      className: `selection`
    };
  },
  addProseMirrorPlugins() {
    let {
      editor: e,
      options: t
    } = this;
    return [new YR({
      key: new XR(`selection`),
      props: {
        decorations(n) {
          return U8n(n, e) ? Yz.create(n.doc, [Kz.inline(n.selection.from, n.selection.to, {
            class: t.className
          })]) : null;
        },
        handleDOMEvents: {
          blur(t) {
            return H8n(t.state, e) && W8n(), false;
          },
          focus(t) {
            return H8n(t.state, e) && requestAnimationFrame(() => {
              !e.isDestroyed && t.hasFocus() && G8n(t);
            }), false;
          }
        }
      }
    })];
  }
});
function K8n({
  types: e,
  node: t
}) {
  return t && Array.isArray(e) && e.includes(t.type) || t?.type === e;
}

wB.create({
  name: `trailingNode`,
  addOptions() {
    return {
      node: void 0,
      notAfter: []
    };
  },
  addProseMirrorPlugins() {
    let e = new XR(this.name),
      t = this.options.node || this.editor.schema.topNodeType.contentMatch.defaultType?.name || `paragraph`,
      n = Object.entries(this.editor.schema.nodes).map(([, e]) => e).filter(e => (this.options.notAfter || []).concat(t).includes(e.name));
    return [new YR({
      key: e,
      appendTransaction: (n, r, i) => {
        let {
            doc: a,
            tr: o,
            schema: s
          } = i,
          c = e.getState(i),
          l = a.content.size,
          u = s.nodes[t];
        if (!n.some(e => e.getMeta(`skipTrailingNode`)) && c) return o.insert(l, u.create());
      },
      state: {
        init: (e, t) => !K8n({
          node: t.tr.doc.lastChild,
          types: n
        }),
        apply: (e, t) => !e.docChanged || e.getMeta(`__uniqueIDTransaction`) ? t : !K8n({
          node: e.doc.lastChild,
          types: n
        })
      }
    })];
  }
});
var q8n = wB.create({
  name: `undoRedo`,
  addOptions() {
    return {
      depth: 100,
      newGroupDelay: 500
    };
  },
  addCommands() {
    return {
      undo: () => ({
        state: e,
        dispatch: t
      }) => w8n(e, t),
      redo: () => ({
        state: e,
        dispatch: t
      }) => T8n(e, t)
    };
  },
  addProseMirrorPlugins() {
    return [S8n(this.options)];
  },
  addKeyboardShortcuts() {
    return {
      "Mod-z": () => this.editor.commands.undo(),
      "Shift-Mod-z": () => this.editor.commands.redo(),
      "Mod-y": () => this.editor.commands.redo(),
      "Mod-я": () => this.editor.commands.undo(),
      "Shift-Mod-я": () => this.editor.commands.redo()
    };
  }
});
var J8n = (...e) => t => {
  e.forEach(e => {
    typeof e == `function` ? e(t) : e && (e.current = t);
  });
};

export { J8n, Jbn, Kbn, Kz, M6n, M_n, TB, V8n, Xbn, YR, Yz, Zbn, gB, j_n, q8n, qbn, u6n, wB };
