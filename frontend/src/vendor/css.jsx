import { Ame, Bhe, Dme, Ehe, Eme, F1, H1, I1, J1, Jme, L1, M1, Mme, N1, Ome, P1, Qfe, R0, R1, Tme, U0, V1, Vhe, Y_e, Yhe, Z_e, a1, age, bhe, cme, defineExports, e1e, e_e, ege, i0, ige, j1, jme, kme, o0, o1, oge, p0, rge, sme, t1e, t_e, uge, w1, wme, z0 } from "../runtime.js";

function W0(e, t) {
  return typeof e == `string` && (e = Y_e(e)), {
    type: `MatchGraph`,
    match: U0(e),
    syntax: t || null,
    source: e
  };
}

var {
  hasOwnProperty: c1e
} = Object.prototype;
var l1e = 0;
var u1e = 1;
var d1e = 2;
var f1e = 3;
var p1e = `Match`;
var m1e = `Mismatch`;
var h1e = `Maximum iteration number exceeded (please fill an issue on https://github.com/csstree/csstree/issues)`;
var g1e = 15e3;
var _1e = 0;
function v1e(e) {
  let t = null,
    n = null,
    r = e;
  for (; r !== null;) n = r.prev, r.prev = t, t = r, r = n;
  return t;
}

function y1e(e, t) {
  if (e.length !== t.length) return false;
  for (let n = 0; n < e.length; n++) {
    let r = t.charCodeAt(n),
      i = e.charCodeAt(n);
    if (i >= 65 && i <= 90 && (i |= 32), i !== r) return false;
  }
  return true;
}

function b1e(e) {
  return e.type === 9 && e.value !== `?`;
}

function x1e(e) {
  return e === null || e.type === 18 || e.type === 2 || e.type === 21 || e.type === 19 || e.type === 23 || b1e(e);
}

function S1e(e) {
  return e === null || e.type === 22 || e.type === 20 || e.type === 24 || e.type === 9 && e.value === `/`;
}

function C1e(e, t, n) {
  function r() {
    do v++, _ = v < e.length ? e[v] : null; while (_ !== null && (_.type === 13 || _.type === 25));
  }
  function i(t) {
    let n = v + t;
    return n < e.length ? e[n] : null;
  }
  function a(e, t) {
    return {
      nextState: e,
      matchStack: b,
      syntaxStack: d,
      thenStack: f,
      tokenIndex: v,
      prev: t
    };
  }
  function o(e) {
    f = {
      nextState: e,
      matchStack: b,
      syntaxStack: d,
      prev: f
    };
  }
  function s(e) {
    p = a(e, p);
  }
  function c() {
    b = {
      type: u1e,
      syntax: t.syntax,
      token: _,
      prev: b
    }, r(), m = null, v > y && (y = v);
  }
  function l() {
    d = {
      syntax: t.syntax,
      opts: t.syntax.opts || d !== null && d.opts || null,
      prev: d
    }, b = {
      type: d1e,
      syntax: t.syntax,
      token: b.token,
      prev: b
    };
  }
  function u() {
    b = b.type === d1e ? b.prev : {
      type: f1e,
      syntax: d.syntax,
      token: b.token,
      prev: b
    }, d = d.prev;
  }
  let d = null,
    f = null,
    p = null,
    m = null,
    h = 0,
    g = null,
    _ = null,
    v = -1,
    y = 0,
    b = {
      type: l1e,
      syntax: null,
      token: null,
      prev: null
    };
  for (r(); g === null && ++h < g1e;) switch (t.type) {
    case `Match`:
      if (f === null) {
        if (_ !== null && (v !== e.length - 1 || _.value !== `\\0` && _.value !== `\\9`)) {
          t = z0;
          break;
        }
        g = p1e;
        break;
      }
      if (t = f.nextState, t === t1e) {
        if (f.matchStack === b) {
          t = z0;
          break;
        }
        t = R0;
      }
      for (; f.syntaxStack !== d;) u();
      f = f.prev;
      break;
    case `Mismatch`:
      if (m !== null && m !== false) (p === null || v > p.tokenIndex) && (p = m, m = false);else if (p === null) {
        g = m1e;
        break;
      }
      t = p.nextState, f = p.thenStack, d = p.syntaxStack, b = p.matchStack, v = p.tokenIndex, _ = v < e.length ? e[v] : null, p = p.prev;
      break;
    case `MatchGraph`:
      t = t.match;
      break;
    case `If`:
      t.else !== z0 && s(t.else), t.then !== R0 && o(t.then), t = t.match;
      break;
    case `MatchOnce`:
      t = {
        type: `MatchOnceBuffer`,
        syntax: t,
        index: 0,
        mask: 0
      };
      break;
    case `MatchOnceBuffer`:
      {
        let e = t.syntax.terms;
        if (t.index === e.length) {
          if (t.mask === 0 || t.syntax.all) {
            t = z0;
            break;
          }
          t = R0;
          break;
        }
        if (t.mask === (1 << e.length) - 1) {
          t = R0;
          break;
        }
        for (; t.index < e.length; t.index++) {
          let n = 1 << t.index;
          if ((t.mask & n) === 0) {
            s(t), o({
              type: `AddMatchOnce`,
              syntax: t.syntax,
              mask: t.mask | n
            }), t = e[t.index++];
            break;
          }
        }
        break;
      }
    case `AddMatchOnce`:
      t = {
        type: `MatchOnceBuffer`,
        syntax: t.syntax,
        index: 0,
        mask: t.mask
      };
      break;
    case `Enum`:
      if (_ !== null) {
        let e = _.value.toLowerCase();
        if (e.indexOf(`\\`) !== -1 && (e = e.replace(/\\[09].*$/, ``)), c1e.call(t.map, e)) {
          t = t.map[e];
          break;
        }
      }
      t = z0;
      break;
    case `Generic`:
      {
        let e = d === null ? null : d.opts,
          n = v + Math.floor(t.fn(_, i, e));
        if (!isNaN(n) && n > v) {
          for (; v < n;) c();
          t = R0;
        } else t = z0;
        break;
      }
    case `Type`:
    case `Property`:
      {
        let e = t.type === `Type` ? `types` : `properties`,
          r = c1e.call(n, e) ? n[e][t.name] : null;
        if (!r || !r.match) throw Error(`Bad syntax reference: ` + (t.type === `Type` ? `<` + t.name + `>` : `<'` + t.name + `'>`));
        if (m !== false && _ !== null && t.type === `Type` && (t.name === `custom-ident` && _.type === 1 || t.name === `length` && _.value === `0`)) {
          m === null && (m = a(t, p)), t = z0;
          break;
        }
        l(), t = r.matchRef || r.match;
        break;
      }
    case `Keyword`:
      {
        let e = t.name;
        if (_ !== null) {
          let n = _.value;
          if (n.indexOf(`\\`) !== -1 && (n = n.replace(/\\[09].*$/, ``)), y1e(n, e)) {
            c(), t = R0;
            break;
          }
        }
        t = z0;
        break;
      }
    case `AtKeyword`:
    case `Function`:
      if (_ !== null && y1e(_.value, t.name)) {
        c(), t = R0;
        break;
      }
      t = z0;
      break;
    case `Token`:
      if (_ !== null && _.value === t.value) {
        c(), t = R0;
        break;
      }
      t = z0;
      break;
    case `Comma`:
      _ !== null && _.type === 18 ? x1e(b.token) ? t = z0 : (c(), t = S1e(_) ? z0 : R0) : t = x1e(b.token) || S1e(_) ? R0 : z0;
      break;
    case `String`:
      let r = ``,
        h = v;
      for (; h < e.length && r.length < t.value.length; h++) r += e[h].value;
      if (y1e(r, t.value)) {
        for (; v < h;) c();
        t = R0;
      } else t = z0;
      break;
    default:
      throw Error(`Unknown node type: ` + t.type);
  }
  switch (_1e += h, g) {
    case null:
      console.warn(`[csstree-match] BREAK after 15000 iterations`), g = h1e, b = null;
      break;
    case p1e:
      for (; d !== null;) u();
      break;
    default:
      b = null;
  }
  return {
    tokens: e,
    reason: g,
    iterations: h,
    match: b,
    longestMatch: y
  };
}

function w1e(e, t, n) {
  let r = C1e(e, t, n || {});
  if (r.match === null) return r;
  let i = r.match,
    a = r.match = {
      syntax: t.syntax || null,
      match: []
    },
    o = [a];
  for (i = v1e(i).prev; i !== null;) {
    switch (i.type) {
      case d1e:
        a.match.push(a = {
          syntax: i.syntax,
          match: []
        }), o.push(a);
        break;
      case f1e:
        o.pop(), a = o[o.length - 1];
        break;
      default:
        a.match.push({
          syntax: i.syntax || null,
          token: i.token.value,
          node: i.token.node
        });
    }
    i = i.prev;
  }
  return r;
}

var T1e = defineExports({
  getTrace: () => E1e,
  isKeyword: () => k1e,
  isProperty: () => O1e,
  isType: () => D1e
});
function E1e(e) {
  function t(e) {
    return e === null ? false : e.type === `Type` || e.type === `Property` || e.type === `Keyword`;
  }
  function n(i) {
    if (Array.isArray(i.match)) {
      for (let e = 0; e < i.match.length; e++) if (n(i.match[e])) return t(i.syntax) && r.unshift(i.syntax), true;
    } else if (i.node === e) return r = t(i.syntax) ? [i.syntax] : [], true;
    return false;
  }
  let r = null;
  return this.matched !== null && n(this.matched), r;
}

function D1e(e, t) {
  return A1e(this, e, e => e.type === `Type` && e.name === t);
}

function O1e(e, t) {
  return A1e(this, e, e => e.type === `Property` && e.name === t);
}

function k1e(e) {
  return A1e(this, e, e => e.type === `Keyword`);
}

function A1e(e, t, n) {
  let r = E1e.call(e, t);
  return r !== null && r.some(n);
}

function j1e(e) {
  return `node` in e ? e.node : j1e(e.match[0]);
}

function M1e(e) {
  return `node` in e ? e.node : M1e(e.match[e.match.length - 1]);
}

function N1e(e, t, n, r, i) {
  function a(n) {
    if (n.syntax !== null && n.syntax.type === r && n.syntax.name === i) {
      let r = j1e(n),
        i = M1e(n);
      e.syntax.walk(t, function (e, t, n) {
        if (e === r) {
          let e = new o0();
          do {
            if (e.appendData(t.data), t.data === i) break;
            t = t.next;
          } while (t !== null);
          o.push({
            parent: n,
            nodes: e
          });
        }
      });
    }
    Array.isArray(n.match) && n.match.forEach(a);
  }
  let o = [];
  return n.matched !== null && a(n.matched), o;
}

var {
  hasOwnProperty: G0
} = Object.prototype;
function P1e(e) {
  return typeof e == `number` && isFinite(e) && Math.floor(e) === e && e >= 0;
}

function F1e(e) {
  return !!e && P1e(e.offset) && P1e(e.line) && P1e(e.column);
}

function I1e(e, t) {
  return function (n, r) {
    if (!n || n.constructor !== Object) return r(n, `Type of node should be an Object`);
    for (let i in n) {
      let a = true;
      if (G0.call(n, i) !== false) {
        if (i === `type`) n.type !== e && r(n, "Wrong node type `" + n.type + "`, expected `" + e + "`");else if (i === `loc`) {
          if (n.loc === null) continue;
          if (n.loc && n.loc.constructor === Object) {
            if (typeof n.loc.source != `string`) i += `.source`;else if (!F1e(n.loc.start)) i += `.start`;else if (!F1e(n.loc.end)) i += `.end`;else continue;
          }
          a = false;
        } else if (t.hasOwnProperty(i)) {
          a = false;
          for (let e = 0; !a && e < t[i].length; e++) {
            let r = t[i][e];
            switch (r) {
              case String:
                a = typeof n[i] == `string`;
                break;
              case Boolean:
                a = typeof n[i] == `boolean`;
                break;
              case null:
                a = n[i] === null;
                break;
              default:
                typeof r == `string` ? a = n[i] && n[i].type === r : Array.isArray(r) && (a = n[i] instanceof o0);
            }
          }
        } else r(n, "Unknown field `" + i + "` for " + e + ` node type`);
        a || r(n, "Bad value for `" + e + `.` + i + "`");
      }
    }
    for (let i in t) G0.call(t, i) && G0.call(n, i) === false && r(n, "Field `" + e + `.` + i + "` is missed");
  };
}

function L1e(e, t) {
  let n = [];
  for (let r = 0; r < e.length; r++) {
    let i = e[r];
    if (i === String || i === Boolean) n.push(i.name.toLowerCase());else if (i === null) n.push(`null`);else if (typeof i == `string`) n.push(i);else if (Array.isArray(i)) n.push(`List<` + (L1e(i, t) || `any`) + `>`);else throw Error("Wrong value `" + i + "` in `" + t + "` structure definition");
  }
  return n.join(` | `);
}

function R1e(e, t) {
  let n = t.structure,
    r = {
      type: String,
      loc: true
    },
    i = {
      type: `"` + e + `"`
    };
  for (let t in n) G0.call(n, t) !== false && (i[t] = L1e(r[t] = Array.isArray(n[t]) ? n[t].slice() : [n[t]], e + `.` + t));
  return {
    docs: i,
    check: I1e(e, r)
  };
}

function z1e(e) {
  let t = {};
  if (e.node) {
    for (let n in e.node) if (G0.call(e.node, n)) {
      let r = e.node[n];
      if (r.structure) t[n] = R1e(n, r);else throw Error("Missed `structure` field in `" + n + "` node type definition");
    }
  }
  return t;
}

function B1e(e, t, n) {
  let r = {};
  for (let i in e) e[i].syntax && (r[i] = n ? e[i].syntax : ege(e[i].syntax, {
    compact: t
  }));
  return r;
}

function V1e(e, t, n) {
  let r = {};
  for (let [i, a] of Object.entries(e)) r[i] = {
    prelude: a.prelude && (n ? a.prelude.syntax : ege(a.prelude.syntax, {
      compact: t
    })),
    descriptors: a.descriptors && B1e(a.descriptors, t, n)
  };
  return r;
}

function H1e(e) {
  for (let t = 0; t < e.length; t++) if (e[t].value.toLowerCase() === `var(`) return true;
  return false;
}

function U1e(e) {
  let t = e.terms[0];
  return e.explicit === false && e.terms.length === 1 && t.type === `Multiplier` && t.comma === true;
}

function K0(e, t, n) {
  return {
    matched: e,
    iterations: n,
    error: t,
    ...T1e
  };
}

function q0(e, t, n, r) {
  let i = e1e(n, e.syntax),
    a;
  return H1e(i) ? K0(null, Error(`Matching for a tree with var() is not supported`)) : (r && (a = w1e(i, e.cssWideKeywordsSyntax, e)), (!r || !a.match) && (a = w1e(i, t.match, e), !a.match) ? K0(null, new rge(a.reason, t.syntax, n, a), a.iterations) : K0(a.match, null, a.iterations));
}

var W1e = class {
  constructor(e, t, n) {
    if (this.cssWideKeywords = uge, this.syntax = t, this.generic = false, this.units = {
      ...t_e
    }, this.atrules = Object.create(null), this.properties = Object.create(null), this.types = Object.create(null), this.structure = n || z1e(e), e) {
      if (e.cssWideKeywords && (this.cssWideKeywords = e.cssWideKeywords), e.units) for (let t of Object.keys(t_e)) Array.isArray(e.units[t]) && (this.units[t] = e.units[t]);
      if (e.types) for (let [t, n] of Object.entries(e.types)) this.addType_(t, n);
      if (e.generic) {
        this.generic = true;
        for (let [e, t] of Object.entries(e_e(this.units))) this.addType_(e, t);
      }
      if (e.atrules) for (let [t, n] of Object.entries(e.atrules)) this.addAtrule_(t, n);
      if (e.properties) for (let [t, n] of Object.entries(e.properties)) this.addProperty_(t, n);
    }
    this.cssWideKeywordsSyntax = W0(this.cssWideKeywords.join(` |  `));
  }
  checkStructure(e) {
    function t(e, t) {
      r.push({
        node: e,
        message: t
      });
    }
    let n = this.structure,
      r = [];
    return this.syntax.walk(e, function (e) {
      n.hasOwnProperty(e.type) ? n[e.type].check(e, t) : t(e, "Unknown node type `" + e.type + "`");
    }), r.length ? r : false;
  }
  createDescriptor(e, t, n, r = null) {
    let i = {
        type: t,
        name: n
      },
      a = {
        type: t,
        name: n,
        parent: r,
        serializable: typeof e == `string` || e && typeof e.type == `string`,
        syntax: null,
        match: null,
        matchRef: null
      };
    return typeof e == `function` ? a.match = W0(e, i) : (typeof e == `string` ? Object.defineProperty(a, "syntax", {
      get() {
        return Object.defineProperty(a, "syntax", {
          value: Y_e(e)
        }), a.syntax;
      }
    }) : a.syntax = e, Object.defineProperty(a, "match", {
      get() {
        return Object.defineProperty(a, "match", {
          value: W0(a.syntax, i)
        }), a.match;
      }
    }), t === `Property` && Object.defineProperty(a, "matchRef", {
      get() {
        let e = a.syntax,
          t = U1e(e) ? W0({
            ...e,
            terms: [e.terms[0].term]
          }, i) : null;
        return Object.defineProperty(a, "matchRef", {
          value: t
        }), t;
      }
    })), a;
  }
  addAtrule_(e, t) {
    t && (this.atrules[e] = {
      type: `Atrule`,
      name: e,
      prelude: t.prelude ? this.createDescriptor(t.prelude, `AtrulePrelude`, e) : null,
      descriptors: t.descriptors ? Object.keys(t.descriptors).reduce((n, r) => (n[r] = this.createDescriptor(t.descriptors[r], `AtruleDescriptor`, r, e), n), Object.create(null)) : null
    });
  }
  addProperty_(e, t) {
    t && (this.properties[e] = this.createDescriptor(t, `Property`, e));
  }
  addType_(e, t) {
    t && (this.types[e] = this.createDescriptor(t, `Type`, e));
  }
  checkAtruleName(e) {
    if (!this.getAtrule(e)) return new p0(`Unknown at-rule`, `@` + e);
  }
  checkAtrulePrelude(e, t) {
    let n = this.checkAtruleName(e);
    if (n) return n;
    let r = this.getAtrule(e);
    if (!r.prelude && t) return SyntaxError("At-rule `@" + e + "` should not contain a prelude");
    if (r.prelude && !t && !q0(this, r.prelude, ``, false).matched) return SyntaxError("At-rule `@" + e + "` should contain a prelude");
  }
  checkAtruleDescriptorName(e, t) {
    let n = this.checkAtruleName(e);
    if (n) return n;
    let r = this.getAtrule(e),
      i = ige(t);
    if (!r.descriptors) return SyntaxError("At-rule `@" + e + "` has no known descriptors");
    if (!r.descriptors[i.name] && !r.descriptors[i.basename]) return new p0(`Unknown at-rule descriptor`, t);
  }
  checkPropertyName(e) {
    if (!this.getProperty(e)) return new p0(`Unknown property`, e);
  }
  matchAtrulePrelude(e, t) {
    let n = this.checkAtrulePrelude(e, t);
    if (n) return K0(null, n);
    let r = this.getAtrule(e);
    return r.prelude ? q0(this, r.prelude, t || ``, false) : K0(null, null);
  }
  matchAtruleDescriptor(e, t, n) {
    let r = this.checkAtruleDescriptorName(e, t);
    if (r) return K0(null, r);
    let i = this.getAtrule(e),
      a = ige(t);
    return q0(this, i.descriptors[a.name] || i.descriptors[a.basename], n, false);
  }
  matchDeclaration(e) {
    return e.type === `Declaration` ? this.matchProperty(e.property, e.value) : K0(null, Error(`Not a Declaration node`));
  }
  matchProperty(e, t) {
    if (age(e).custom) return K0(null, Error(`Lexer matching doesn't applicable for custom properties`));
    let n = this.checkPropertyName(e);
    return n ? K0(null, n) : q0(this, this.getProperty(e), t, true);
  }
  matchType(e, t) {
    let n = this.getType(e);
    return n ? q0(this, n, t, false) : K0(null, new p0(`Unknown type`, e));
  }
  match(e, t) {
    return typeof e != `string` && (!e || !e.type) ? K0(null, new p0(`Bad syntax`)) : (typeof e != `string` && e.match || (e = this.createDescriptor(e, `Type`, `anonymous`)), q0(this, e, t, false));
  }
  findValueFragments(e, t, n, r) {
    return N1e(this, t, this.matchProperty(e, t), n, r);
  }
  findDeclarationValueFragments(e, t, n) {
    return N1e(this, e.value, this.matchDeclaration(e), t, n);
  }
  findAllFragments(e, t, n) {
    let r = [];
    return this.syntax.walk(e, {
      visit: `Declaration`,
      enter: e => {
        r.push.apply(r, this.findDeclarationValueFragments(e, t, n));
      }
    }), r;
  }
  getAtrule(e, t = true) {
    let n = ige(e);
    return (n.vendor && t ? this.atrules[n.name] || this.atrules[n.basename] : this.atrules[n.name]) || null;
  }
  getAtrulePrelude(e, t = true) {
    let n = this.getAtrule(e, t);
    return n && n.prelude || null;
  }
  getAtruleDescriptor(e, t) {
    return this.atrules.hasOwnProperty(e) && this.atrules.declarators && this.atrules[e].declarators[t] || null;
  }
  getProperty(e, t = true) {
    let n = age(e);
    return (n.vendor && t ? this.properties[n.name] || this.properties[n.basename] : this.properties[n.name]) || null;
  }
  getType(e) {
    return hasOwnProperty.call(this.types, e) ? this.types[e] : null;
  }
  validate() {
    function e(e, t) {
      return t ? `<${e}>` : `<'${e}'>`;
    }
    function t(a, o, s, c) {
      if (s.has(o)) return s.get(o);
      s.set(o, false), c.syntax !== null && Z_e(c.syntax, function (c) {
        if (c.type !== `Type` && c.type !== `Property`) return;
        let l = c.type === `Type` ? a.types : a.properties,
          u = c.type === `Type` ? r : i;
        hasOwnProperty.call(l, c.name) ? t(a, c.name, u, l[c.name]) && (n.push(`${e(o, s === r)} used broken syntax definition ${e(c.name, c.type === `Type`)}`), s.set(o, true)) : (n.push(`${e(o, s === r)} used missed syntax definition ${e(c.name, c.type === `Type`)}`), s.set(o, true));
      }, this);
    }
    let n = [],
      r = new Map(),
      i = new Map();
    for (let e in this.types) t(this, e, r, this.types[e]);
    for (let e in this.properties) t(this, e, i, this.properties[e]);
    let a = [...r.keys()].filter(e => r.get(e)),
      o = [...i.keys()].filter(e => i.get(e));
    return a.length || o.length ? {
      errors: n,
      types: a,
      properties: o
    } : null;
  }
  dump(e, t) {
    return {
      generic: this.generic,
      cssWideKeywords: this.cssWideKeywords,
      units: this.units,
      types: B1e(this.types, !t, e),
      properties: B1e(this.properties, !t, e),
      atrules: V1e(this.atrules, !t, e)
    };
  }
  toString() {
    return JSON.stringify(this.dump());
  }
};
function G1e(e, t) {
  return typeof t == `string` && /^\s*\|/.test(t) ? typeof e == `string` ? e + t : t.replace(/^\s*\|\s*/, ``) : t || null;
}

function K1e(e, t) {
  let n = Object.create(null);
  for (let r of Object.keys(e)) t.includes(r) && (n[r] = e[r]);
  return n;
}

function q1e(e, t, n) {
  let r = {
    ...e
  };
  for (let [e, i] of Object.entries(t)) r[e] = {
    ...r[e],
    ...(n ? K1e(i, n) : i)
  };
  return r;
}

function J1e(e, t) {
  let n = {
    ...e
  };
  for (let [r, i] of Object.entries(t)) switch (r) {
    case `generic`:
      n[r] = !!i;
      break;
    case `cssWideKeywords`:
      n[r] = e[r] ? [...e[r], ...i] : i || [];
      break;
    case `units`:
      n[r] = {
        ...e[r]
      };
      for (let [e, t] of Object.entries(i)) n[r][e] = Array.isArray(t) ? t : [];
      break;
    case `atrules`:
      n[r] = {
        ...e[r]
      };
      for (let [e, t] of Object.entries(i)) {
        let i = n[r][e] || {},
          a = n[r][e] = {
            prelude: i.prelude || null,
            descriptors: {
              ...i.descriptors
            }
          };
        if (t) {
          a.prelude = t.prelude ? G1e(a.prelude, t.prelude) : a.prelude || null;
          for (let [e, n] of Object.entries(t.descriptors || {})) a.descriptors[e] = n ? G1e(a.descriptors[e], n) : null;
          Object.keys(a.descriptors).length || (a.descriptors = null);
        }
      }
      break;
    case `types`:
    case `properties`:
      n[r] = {
        ...e[r]
      };
      for (let [e, t] of Object.entries(i)) n[r][e] = G1e(n[r][e], t);
      break;
    case `parseContext`:
      n[r] = {
        ...e[r],
        ...i
      };
      break;
    case `scope`:
    case `features`:
      n[r] = q1e(e[r], i);
      break;
    case `atrule`:
    case `pseudo`:
      n[r] = q1e(e[r], i, [`parse`]);
      break;
    case `node`:
      n[r] = q1e(e[r], i, [`name`, `structure`, `parse`, `generate`, `walkContext`]);
  }
  return n;
}

function Y1e(e) {
  let t = bhe(e),
    n = Yhe(e),
    r = Bhe(e),
    {
      fromPlainObject: i,
      toPlainObject: a
    } = Vhe(n),
    o = {
      lexer: null,
      createLexer: e => new W1e(e, o, o.lexer.structure),
      tokenize: i0,
      parse: t,
      generate: r,
      walk: n,
      find: n.find,
      findLast: n.findLast,
      findAll: n.findAll,
      fromPlainObject: i,
      toPlainObject: a,
      fork(t) {
        let n = J1e({}, e);
        return Y1e(typeof t == `function` ? t(n) : J1e(n, t));
      }
    };
  return o.lexer = new W1e({
    generic: e.generic,
    cssWideKeywords: e.cssWideKeywords,
    units: e.units,
    types: e.types,
    atrules: e.atrules,
    properties: e.properties,
    node: e.node
  }, o), o;
}

var X1e = e => Y1e(J1e({}, e));
var Z1e = {
  generic: true,
  cssWideKeywords: [`initial`, `inherit`, `unset`, `revert`, `revert-layer`],
  units: {
    angle: [`deg`, `grad`, `rad`, `turn`],
    decibel: [`db`],
    flex: [`fr`],
    frequency: [`hz`, `khz`],
    length: `cm.mm.q.in.pt.pc.px.em.rem.ex.rex.cap.rcap.ch.rch.ic.ric.lh.rlh.vw.svw.lvw.dvw.vh.svh.lvh.dvh.vi.svi.lvi.dvi.vb.svb.lvb.dvb.vmin.svmin.lvmin.dvmin.vmax.svmax.lvmax.dvmax.cqw.cqh.cqi.cqb.cqmin.cqmax`.split(`.`),
    resolution: [`dpi`, `dpcm`, `dppx`, `x`],
    semitones: [`st`],
    time: [`s`, `ms`]
  },
  types: {
    "abs()": `abs( <calc-sum> )`,
    "absolute-size": `xx-small|x-small|small|medium|large|x-large|xx-large|xxx-large`,
    "acos()": `acos( <calc-sum> )`,
    "alpha-value": `<number>|<percentage>`,
    "an+b": `odd|even|<integer>|<n-dimension>|'+'? † n|-n|<ndashdigit-dimension>|'+'? † <ndashdigit-ident>|<dashndashdigit-ident>|<n-dimension> <signed-integer>|'+'? † n <signed-integer>|-n <signed-integer>|<ndash-dimension> <signless-integer>|'+'? † n- <signless-integer>|-n- <signless-integer>|<n-dimension> ['+'|'-'] <signless-integer>|'+'? † n ['+'|'-'] <signless-integer>|-n ['+'|'-'] <signless-integer>`,
    "anchor()": `anchor( <anchor-name>?&&<anchor-side> , <length-percentage>? )`,
    "anchor-name": `<dashed-ident>`,
    "anchor-side": `inside|outside|top|left|right|bottom|start|end|self-start|self-end|<percentage>|center`,
    "anchor-size": `width|height|block|inline|self-block|self-inline`,
    "anchor-size()": `anchor-size( [<anchor-name>||<anchor-size>]? , <length-percentage>? )`,
    "angle-percentage": `<angle>|<percentage>`,
    "angular-color-hint": `<angle-percentage>|<zero>`,
    "angular-color-stop": `<color> <color-stop-angle>?`,
    "angular-color-stop-list": `<angular-color-stop> , [<angular-color-hint>? , <angular-color-stop>]#?`,
    "animateable-feature": `scroll-position|contents|<custom-ident>`,
    "animation-action": `none|play|play-once|play-forwards|play-backwards|pause|reset|replay`,
    "asin()": `asin( <calc-sum> )`,
    "atan()": `atan( <calc-sum> )`,
    "atan2()": `atan2( <calc-sum> , <calc-sum> )`,
    attachment: `scroll|fixed|local`,
    "attr()": `attr( <attr-name> <attr-type>? , <declaration-value>? )`,
    "attr-matcher": `['~'|'|'|'^'|'$'|'*']? '='`,
    "attr-modifier": `i|s`,
    "attr-type": `type( <syntax> )|raw-string|number|<attr-unit>`,
    "attribute-selector": `'[' <wq-name> ']'|'[' <wq-name> <attr-matcher> [<string-token>|<ident-token>] <attr-modifier>? ']'`,
    "auto-repeat": `repeat( [auto-fill|auto-fit] , [<line-names>? <fixed-size>]+ <line-names>? )`,
    "auto-track-list": `[<line-names>? [<fixed-size>|<fixed-repeat>]]* <line-names>? <auto-repeat> [<line-names>? [<fixed-size>|<fixed-repeat>]]* <line-names>?`,
    axis: `block|inline|x|y`,
    "baseline-position": `[first|last]? baseline`,
    "basic-shape": `<inset()>|<xywh()>|<rect()>|<circle()>|<ellipse()>|<polygon()>|<path()>`,
    "basic-shape-rect": `<inset()>|<rect()>|<xywh()>`,
    "bg-clip": `<visual-box>|border-area|text`,
    "bg-image": `<image>|none`,
    "bg-layer": `<bg-image>||<bg-position> [/ <bg-size>]?||<repeat-style>||<attachment>||<visual-box>||<visual-box>`,
    "bg-position": `[[left|center|right|top|bottom|<length-percentage>]|[left|center|right|<length-percentage>] [top|center|bottom|<length-percentage>]|[center|[left|right] <length-percentage>?]&&[center|[top|bottom] <length-percentage>?]]`,
    "bg-size": `[<length-percentage [0,∞]>|auto]{1,2}|cover|contain`,
    "blend-mode": `normal|multiply|screen|overlay|darken|lighten|color-dodge|color-burn|hard-light|soft-light|difference|exclusion|hue|saturation|color|luminosity`,
    "blur()": `blur( <length>? )`,
    "brightness()": `brightness( [<number>|<percentage>]? )`,
    "calc()": `calc( <calc-sum> )`,
    "calc-constant": `e|pi|infinity|-infinity|NaN`,
    "calc-product": `<calc-value> ['*' <calc-value>|'/' <number>]*`,
    "calc-size()": `calc-size( <calc-size-basis> , <calc-sum> )`,
    "calc-size-basis": `<intrinsic-size-keyword>|<calc-size()>|any|<calc-sum>`,
    "calc-sum": `<calc-product> [['+'|'-'] <calc-product>]*`,
    "calc-value": `<number>|<dimension>|<percentage>|<calc-constant>|( <calc-sum> )`,
    "cf-final-image": `<image>|<color>`,
    "cf-mixing-image": `<percentage>?&&<image>`,
    "circle()": `circle( <radial-size>? [at <position>]? )`,
    "clamp()": `clamp( <calc-sum>#{3} )`,
    "class-selector": `'.' <ident-token>`,
    "clip-source": `<url>`,
    color: `<color-base>|currentColor|<system-color>|<device-cmyk()>|<light-dark()>|<-non-standard-color>`,
    "color()": `color( <colorspace-params> [/ [<alpha-value>|none]]? )`,
    "color-base": `<hex-color>|<color-function>|<named-color>|<color-mix()>|transparent`,
    "color-function": `<rgb()>|<rgba()>|<hsl()>|<hsla()>|<hwb()>|<lab()>|<lch()>|<oklab()>|<oklch()>|<color()>`,
    "color-interpolation-method": `in [<rectangular-color-space>|<polar-color-space> <hue-interpolation-method>?|<custom-color-space>]`,
    "color-mix()": `color-mix( <color-interpolation-method> , [<color>&&<percentage [0,100]>?]#{2} )`,
    "color-stop": `<color-stop-length>|<color-stop-angle>`,
    "color-stop-angle": `[<angle-percentage>|<zero>]{1,2}`,
    "color-stop-length": `<length-percentage>{1,2}`,
    "color-stop-list": `<linear-color-stop> , [<linear-color-hint>? , <linear-color-stop>]#?`,
    "colorspace-params": `[<predefined-rgb-params>|<xyz-params>]`,
    combinator: `'>'|'+'|'~'|['|' '|']`,
    "common-lig-values": `[common-ligatures|no-common-ligatures]`,
    "compat-auto": `searchfield|textarea|checkbox|radio|menulist|listbox|meter|progress-bar|button`,
    "compat-special": `textfield|menulist-button`,
    "complex-selector": `<complex-selector-unit> [<combinator>? <complex-selector-unit>]*`,
    "complex-selector-list": `<complex-selector>#`,
    "composite-style": `clear|copy|source-over|source-in|source-out|source-atop|destination-over|destination-in|destination-out|destination-atop|xor`,
    "compositing-operator": `add|subtract|intersect|exclude`,
    "compound-selector": `[<type-selector>? <subclass-selector>*]!`,
    "compound-selector-list": `<compound-selector>#`,
    "conic-gradient()": `conic-gradient( [<conic-gradient-syntax>] )`,
    "conic-gradient-syntax": `[[[from [<angle>|<zero>]]? [at <position>]?]||<color-interpolation-method>]? , <angular-color-stop-list>`,
    "container-condition": `not <query-in-parens>|<query-in-parens> [[and <query-in-parens>]*|[or <query-in-parens>]*]`,
    "container-name": `<custom-ident>`,
    "container-query": `not <query-in-parens>|<query-in-parens> [[and <query-in-parens>]*|[or <query-in-parens>]*]`,
    "content-distribution": `space-between|space-around|space-evenly|stretch`,
    "content-list": `[<string>|contents|<image>|<counter>|<quote>|<target>|<leader()>|<attr()>]+`,
    "content-position": `center|start|end|flex-start|flex-end`,
    "content-replacement": `<image>`,
    "contextual-alt-values": `[contextual|no-contextual]`,
    "contrast()": `contrast( [<number>|<percentage>]? )`,
    "coord-box": `content-box|padding-box|border-box|fill-box|stroke-box|view-box`,
    "corner-shape-value": `round|scoop|bevel|notch|square|squircle|<superellipse()>`,
    "cos()": `cos( <calc-sum> )`,
    counter: `<counter()>|<counters()>`,
    "counter()": `counter( <counter-name> , <counter-style>? )`,
    "counter-name": `<custom-ident>`,
    "counter-style": `<counter-style-name>|symbols( )`,
    "counter-style-name": `<custom-ident>`,
    "counters()": `counters( <counter-name> , <string> , <counter-style>? )`,
    "cross-fade()": `cross-fade( <cf-mixing-image> , <cf-final-image>? )`,
    "cubic-bezier()": `cubic-bezier( [<number [0,1]> , <number>]#{2} )`,
    "cubic-bezier-easing-function": `ease|ease-in|ease-out|ease-in-out|cubic-bezier( <number [0,1]> , <number> , <number [0,1]> , <number> )`,
    "cursor-predefined": `auto|default|none|context-menu|help|pointer|progress|wait|cell|crosshair|text|vertical-text|alias|copy|move|no-drop|not-allowed|e-resize|n-resize|ne-resize|nw-resize|s-resize|se-resize|sw-resize|w-resize|ew-resize|ns-resize|nesw-resize|nwse-resize|col-resize|row-resize|all-scroll|zoom-in|zoom-out|grab|grabbing`,
    "custom-color-space": `<dashed-ident>`,
    "custom-params": `<dashed-ident> [<number>|<percentage>|none]+`,
    dasharray: `[[<length-percentage>|<number>]+]#`,
    "dashndashdigit-ident": `<ident-token>`,
    "deprecated-system-color": `ActiveBorder|ActiveCaption|AppWorkspace|Background|ButtonHighlight|ButtonShadow|CaptionText|InactiveBorder|InactiveCaption|InactiveCaptionText|InfoBackground|InfoText|Menu|MenuText|Scrollbar|ThreeDDarkShadow|ThreeDFace|ThreeDHighlight|ThreeDLightShadow|ThreeDShadow|Window|WindowFrame|WindowText`,
    "discretionary-lig-values": `[discretionary-ligatures|no-discretionary-ligatures]`,
    "display-box": `contents|none`,
    "display-inside": `flow|flow-root|table|flex|grid|ruby`,
    "display-internal": `table-row-group|table-header-group|table-footer-group|table-row|table-cell|table-column-group|table-column|table-caption|ruby-base|ruby-text|ruby-base-container|ruby-text-container`,
    "display-legacy": `inline-block|inline-list-item|inline-table|inline-flex|inline-grid`,
    "display-listitem": `<display-outside>?&&[flow|flow-root]?&&list-item`,
    "display-outside": `block|inline|run-in`,
    "drop-shadow()": `drop-shadow( [<color>?&&<length>{2,3}] )`,
    "dynamic-range-limit-mix()": `dynamic-range-limit-mix( [<'dynamic-range-limit'>&&<percentage [0,100]>]#{2,} )`,
    "easing-function": `<linear-easing-function>|<cubic-bezier-easing-function>|<step-easing-function>`,
    "east-asian-variant-values": `[jis78|jis83|jis90|jis04|simplified|traditional]`,
    "east-asian-width-values": `[full-width|proportional-width]`,
    "element()": `element( <custom-ident> , [first|start|last|first-except]? )|element( <id-selector> )`,
    "ellipse()": `ellipse( <radial-size>? [at <position>]? )`,
    "env()": `env( <custom-ident> , <declaration-value>? )`,
    "exp()": `exp( <calc-sum> )`,
    "explicit-track-list": `[<line-names>? <track-size>]+ <line-names>?`,
    "family-name": `<string>|<custom-ident>+`,
    "feature-tag-value": `<string> [<integer>|on|off]?`,
    "feature-type": `@stylistic|@historical-forms|@styleset|@character-variant|@swash|@ornaments|@annotation`,
    "feature-value-block": `<feature-type> '{' <feature-value-declaration-list> '}'`,
    "feature-value-block-list": `<feature-value-block>+`,
    "feature-value-declaration": `<custom-ident> : <integer>+ ;`,
    "feature-value-declaration-list": `<feature-value-declaration>`,
    "feature-value-name": `<custom-ident>`,
    "filter-function": `<blur()>|<brightness()>|<contrast()>|<drop-shadow()>|<grayscale()>|<hue-rotate()>|<invert()>|<opacity()>|<saturate()>|<sepia()>`,
    "filter-value-list": `[<filter-function>|<url>]+`,
    "final-bg-layer": `<bg-image>||<bg-position> [/ <bg-size>]?||<repeat-style>||<attachment>||<visual-box>||<visual-box>||<'background-color'>`,
    "fit-content()": `fit-content( <length-percentage [0,∞]> )`,
    "fixed-breadth": `<length-percentage>`,
    "fixed-repeat": `repeat( [<integer [1,∞]>] , [<line-names>? <fixed-size>]+ <line-names>? )`,
    "fixed-size": `<fixed-breadth>|minmax( <fixed-breadth> , <track-breadth> )|minmax( <inflexible-breadth> , <fixed-breadth> )`,
    "font-stretch-absolute": `normal|ultra-condensed|extra-condensed|condensed|semi-condensed|semi-expanded|expanded|extra-expanded|ultra-expanded|<percentage>`,
    "font-variant-css2": `normal|small-caps`,
    "font-weight-absolute": `normal|bold|<number [1,1000]>`,
    "font-width-css3": `normal|ultra-condensed|extra-condensed|condensed|semi-condensed|semi-expanded|expanded|extra-expanded|ultra-expanded`,
    "form-control-identifier": `select`,
    "frequency-percentage": `<frequency>|<percentage>`,
    "generic-complete": `serif|sans-serif|system-ui|cursive|fantasy|math|monospace`,
    "general-enclosed": `[<function-token> <any-value>? )]|[( <any-value>? )]`,
    "generic-family": `<generic-script-specific>|<generic-complete>|<generic-incomplete>|<-non-standard-generic-family>`,
    "generic-incomplete": `ui-serif|ui-sans-serif|ui-monospace|ui-rounded`,
    "geometry-box": `<shape-box>|fill-box|stroke-box|view-box`,
    gradient: `<linear-gradient()>|<repeating-linear-gradient()>|<radial-gradient()>|<repeating-radial-gradient()>|<conic-gradient()>|<repeating-conic-gradient()>|<-legacy-gradient>`,
    "grayscale()": `grayscale( [<number>|<percentage>]? )`,
    "grid-line": `auto|<custom-ident>|[<integer>&&<custom-ident>?]|[span&&[<integer>||<custom-ident>]]`,
    "historical-lig-values": `[historical-ligatures|no-historical-ligatures]`,
    "hsl()": `hsl( <hue> , <percentage> , <percentage> , <alpha-value>? )|hsl( [<hue>|none] [<percentage>|<number>|none] [<percentage>|<number>|none] [/ [<alpha-value>|none]]? )`,
    "hsla()": `hsla( <hue> , <percentage> , <percentage> , <alpha-value>? )|hsla( [<hue>|none] [<percentage>|<number>|none] [<percentage>|<number>|none] [/ [<alpha-value>|none]]? )`,
    hue: `<number>|<angle>`,
    "hue-interpolation-method": `[shorter|longer|increasing|decreasing] hue`,
    "hue-rotate()": `hue-rotate( [<angle>|<zero>]? )`,
    "hwb()": `hwb( [<hue>|none] [<percentage>|<number>|none] [<percentage>|<number>|none] [/ [<alpha-value>|none]]? )`,
    "hypot()": `hypot( <calc-sum># )`,
    image: `<url>|<image()>|<image-set()>|<element()>|<paint()>|<cross-fade()>|<gradient>`,
    "image()": `image( <image-tags>? [<image-src>? , <color>?]! )`,
    "image-set()": `image-set( <image-set-option># )`,
    "image-set-option": `[<image>|<string>] [<resolution>||type( <string> )]`,
    "image-src": `<url>|<string>`,
    "image-tags": `ltr|rtl`,
    "inflexible-breadth": `<length-percentage>|min-content|max-content|auto`,
    "inset()": `inset( <length-percentage>{1,4} [round <'border-radius'>]? )`,
    "invert()": `invert( [<number>|<percentage>]? )`,
    "keyframe-block": `<keyframe-selector># { <declaration-list> }`,
    "keyframe-selector": `from|to|<percentage [0,100]>|<timeline-range-name> <percentage>`,
    "keyframes-name": `<custom-ident>|<string>`,
    "lab()": `lab( [<percentage>|<number>|none] [<percentage>|<number>|none] [<percentage>|<number>|none] [/ [<alpha-value>|none]]? )`,
    "layer()": `layer( <layer-name> )`,
    "layer-name": `<ident> ['.' <ident>]*`,
    "lch()": `lch( [<percentage>|<number>|none] [<percentage>|<number>|none] [<hue>|none] [/ [<alpha-value>|none]]? )`,
    "leader()": `leader( <leader-type> )`,
    "leader-type": `dotted|solid|space|<string>`,
    "length-percentage": `<length>|<percentage>`,
    "light-dark()": `light-dark( <color> , <color> )`,
    "line-name-list": `[<line-names>|<name-repeat>]+`,
    "line-names": `'[' <custom-ident>* ']'`,
    "line-style": `none|hidden|dotted|dashed|solid|double|groove|ridge|inset|outset`,
    "line-width": `<length>|thin|medium|thick`,
    "linear()": `linear( [<number>&&<percentage>{0,2}]# )`,
    "linear-color-hint": `<length-percentage>`,
    "linear-color-stop": `<color> <color-stop-length>?`,
    "linear-easing-function": `linear|<linear()>`,
    "linear-gradient()": `linear-gradient( [<linear-gradient-syntax>] )`,
    "linear-gradient-syntax": `[[<angle>|<zero>|to <side-or-corner>]||<color-interpolation-method>]? , <color-stop-list>`,
    "log()": `log( <calc-sum> , <calc-sum>? )`,
    "mask-layer": `<mask-reference>||<position> [/ <bg-size>]?||<repeat-style>||<geometry-box>||[<geometry-box>|no-clip]||<compositing-operator>||<masking-mode>`,
    "mask-position": `[<length-percentage>|left|center|right] [<length-percentage>|top|center|bottom]?`,
    "mask-reference": `none|<image>|<mask-source>`,
    "mask-source": `<url>`,
    "masking-mode": `alpha|luminance|match-source`,
    "matrix()": `matrix( <number>#{6} )`,
    "matrix3d()": `matrix3d( <number>#{16} )`,
    "max()": `max( <calc-sum># )`,
    "media-and": `<media-in-parens> [and <media-in-parens>]+`,
    "media-condition": `<media-not>|<media-and>|<media-or>|<media-in-parens>`,
    "media-condition-without-or": `<media-not>|<media-and>|<media-in-parens>`,
    "media-feature": `( [<mf-plain>|<mf-boolean>|<mf-range>] )`,
    "media-in-parens": `( <media-condition> )|<media-feature>|<general-enclosed>`,
    "media-not": `not <media-in-parens>`,
    "media-or": `<media-in-parens> [or <media-in-parens>]+`,
    "media-query": `<media-condition>|[not|only]? <media-type> [and <media-condition-without-or>]?`,
    "media-query-list": `<media-query>#`,
    "media-type": `<ident>`,
    "mf-boolean": `<mf-name>`,
    "mf-name": `<ident>`,
    "mf-plain": `<mf-name> : <mf-value>`,
    "mf-range": `<mf-name> ['<'|'>']? '='? <mf-value>|<mf-value> ['<'|'>']? '='? <mf-name>|<mf-value> '<' '='? <mf-name> '<' '='? <mf-value>|<mf-value> '>' '='? <mf-name> '>' '='? <mf-value>`,
    "mf-value": `<number>|<dimension>|<ident>|<ratio>`,
    "min()": `min( <calc-sum># )`,
    "minmax()": `minmax( [<length-percentage>|min-content|max-content|auto] , [<length-percentage>|<flex>|min-content|max-content|auto] )`,
    "mod()": `mod( <calc-sum> , <calc-sum> )`,
    "n-dimension": `<dimension-token>`,
    "name-repeat": `repeat( [<integer [1,∞]>|auto-fill] , <line-names>+ )`,
    "named-color": `aliceblue|antiquewhite|aqua|aquamarine|azure|beige|bisque|black|blanchedalmond|blue|blueviolet|brown|burlywood|cadetblue|chartreuse|chocolate|coral|cornflowerblue|cornsilk|crimson|cyan|darkblue|darkcyan|darkgoldenrod|darkgray|darkgreen|darkgrey|darkkhaki|darkmagenta|darkolivegreen|darkorange|darkorchid|darkred|darksalmon|darkseagreen|darkslateblue|darkslategray|darkslategrey|darkturquoise|darkviolet|deeppink|deepskyblue|dimgray|dimgrey|dodgerblue|firebrick|floralwhite|forestgreen|fuchsia|gainsboro|ghostwhite|gold|goldenrod|gray|green|greenyellow|grey|honeydew|hotpink|indianred|indigo|ivory|khaki|lavender|lavenderblush|lawngreen|lemonchiffon|lightblue|lightcoral|lightcyan|lightgoldenrodyellow|lightgray|lightgreen|lightgrey|lightpink|lightsalmon|lightseagreen|lightskyblue|lightslategray|lightslategrey|lightsteelblue|lightyellow|lime|limegreen|linen|magenta|maroon|mediumaquamarine|mediumblue|mediumorchid|mediumpurple|mediumseagreen|mediumslateblue|mediumspringgreen|mediumturquoise|mediumvioletred|midnightblue|mintcream|mistyrose|moccasin|navajowhite|navy|oldlace|olive|olivedrab|orange|orangered|orchid|palegoldenrod|palegreen|paleturquoise|palevioletred|papayawhip|peachpuff|peru|pink|plum|powderblue|purple|rebeccapurple|red|rosybrown|royalblue|saddlebrown|salmon|sandybrown|seagreen|seashell|sienna|silver|skyblue|slateblue|slategray|slategrey|snow|springgreen|steelblue|tan|teal|thistle|tomato|turquoise|violet|wheat|white|whitesmoke|yellow|yellowgreen`,
    "namespace-prefix": `<ident>`,
    "ndash-dimension": `<dimension-token>`,
    "ndashdigit-dimension": `<dimension-token>`,
    "ndashdigit-ident": `<ident-token>`,
    "ns-prefix": `[<ident-token>|'*']? '|'`,
    "number-percentage": `<number>|<percentage>`,
    "numeric-figure-values": `[lining-nums|oldstyle-nums]`,
    "numeric-fraction-values": `[diagonal-fractions|stacked-fractions]`,
    "numeric-spacing-values": `[proportional-nums|tabular-nums]`,
    "offset-path": `<ray()>|<url>|<basic-shape>`,
    "oklab()": `oklab( [<percentage>|<number>|none] [<percentage>|<number>|none] [<percentage>|<number>|none] [/ [<alpha-value>|none]]? )`,
    "oklch()": `oklch( [<percentage>|<number>|none] [<percentage>|<number>|none] [<hue>|none] [/ [<alpha-value>|none]]? )`,
    "opacity()": `opacity( [<number>|<percentage>]? )`,
    "opacity-value": `<number>|<percentage>`,
    "outline-line-style": `none|dotted|dashed|solid|double|groove|ridge|inset|outset`,
    "outline-radius": `<length>|<percentage>`,
    "overflow-position": `unsafe|safe`,
    "page-body": `<declaration>? [; <page-body>]?|<page-margin-box> <page-body>`,
    "page-margin-box": `<page-margin-box-type> '{' <declaration-list> '}'`,
    "page-margin-box-type": `@top-left-corner|@top-left|@top-center|@top-right|@top-right-corner|@bottom-left-corner|@bottom-left|@bottom-center|@bottom-right|@bottom-right-corner|@left-top|@left-middle|@left-bottom|@right-top|@right-middle|@right-bottom`,
    "page-selector": `<pseudo-page>+|<ident> <pseudo-page>*`,
    "page-selector-list": `[<page-selector>#]?`,
    "page-size": `A5|A4|A3|B5|B4|JIS-B5|JIS-B4|letter|legal|ledger`,
    paint: `none|<color>|<url> [none|<color>]?|context-fill|context-stroke`,
    "paint()": `paint( <ident> , <declaration-value>? )`,
    "paint-box": `<visual-box>|fill-box|stroke-box`,
    "palette-identifier": `<dashed-ident>`,
    "palette-mix()": `palette-mix( <color-interpolation-method> , [[normal|light|dark|<palette-identifier>|<palette-mix()>]&&<percentage [0,100]>?]#{2} )`,
    "path()": `path( <'fill-rule'>? , <string> )`,
    "perspective()": `perspective( [<length [0,∞]>|none] )`,
    "polar-color-space": `hsl|hwb|lch|oklch`,
    "polygon()": `polygon( <'fill-rule'>? , [<length-percentage> <length-percentage>]# )`,
    position: `[[left|center|right]||[top|center|bottom]|[left|center|right|<length-percentage>] [top|center|bottom|<length-percentage>]?|[[left|right] <length-percentage>]&&[[top|bottom] <length-percentage>]]`,
    "position-area": `[[left|center|right|span-left|span-right|x-start|x-end|span-x-start|span-x-end|x-self-start|x-self-end|span-x-self-start|span-x-self-end|span-all]||[top|center|bottom|span-top|span-bottom|y-start|y-end|span-y-start|span-y-end|y-self-start|y-self-end|span-y-self-start|span-y-self-end|span-all]|[block-start|center|block-end|span-block-start|span-block-end|span-all]||[inline-start|center|inline-end|span-inline-start|span-inline-end|span-all]|[self-block-start|center|self-block-end|span-self-block-start|span-self-block-end|span-all]||[self-inline-start|center|self-inline-end|span-self-inline-start|span-self-inline-end|span-all]|[start|center|end|span-start|span-end|span-all]{1,2}|[self-start|center|self-end|span-self-start|span-self-end|span-all]{1,2}]`,
    "pow()": `pow( <calc-sum> , <calc-sum> )`,
    "predefined-rgb": `srgb|srgb-linear|display-p3|display-p3-linear|a98-rgb|prophoto-rgb|rec2020`,
    "predefined-rgb-params": `<predefined-rgb> [<number>|<percentage>|none]{3}`,
    "pseudo-class-selector": `':' <ident-token>|':' <function-token> <any-value> ')'`,
    "pseudo-element-selector": `':' <pseudo-class-selector>|<legacy-pseudo-element-selector>`,
    "pseudo-page": `: [left|right|first|blank]`,
    "query-in-parens": `( <container-condition> )|( <size-feature> )|style( <style-query> )|<general-enclosed>`,
    quote: `open-quote|close-quote|no-open-quote|no-close-quote`,
    "radial-extent": `closest-corner|closest-side|farthest-corner|farthest-side`,
    "radial-gradient()": `radial-gradient( [<radial-gradient-syntax>] )`,
    "radial-gradient-syntax": `[[[<radial-shape>||<radial-size>]? [at <position>]?]||<color-interpolation-method>]? , <color-stop-list>`,
    "radial-shape": `circle|ellipse`,
    "radial-size": `<radial-extent>|<length [0,∞]>|<length-percentage [0,∞]>{2}`,
    ratio: `<number [0,∞]> [/ <number [0,∞]>]?`,
    "ray()": `ray( <angle>&&<ray-size>?&&contain?&&[at <position>]? )`,
    "ray-size": `closest-side|closest-corner|farthest-side|farthest-corner|sides`,
    "rect()": `rect( [<length-percentage>|auto]{4} [round <'border-radius'>]? )`,
    "rectangular-color-space": `srgb|srgb-linear|display-p3|display-p3-linear|a98-rgb|prophoto-rgb|rec2020|lab|oklab|xyz|xyz-d50|xyz-d65`,
    "relative-selector": `<combinator>? <complex-selector>`,
    "relative-selector-list": `<relative-selector>#`,
    "relative-size": `larger|smaller`,
    "rem()": `rem( <calc-sum> , <calc-sum> )`,
    "repeat-style": `repeat-x|repeat-y|[repeat|space|round|no-repeat]{1,2}`,
    "repeating-conic-gradient()": `repeating-conic-gradient( [<conic-gradient-syntax>] )`,
    "repeating-linear-gradient()": `repeating-linear-gradient( [<linear-gradient-syntax>] )`,
    "repeating-radial-gradient()": `repeating-radial-gradient( [<radial-gradient-syntax>] )`,
    "reversed-counter-name": `reversed( <counter-name> )`,
    "rgb()": `rgb( <percentage>#{3} , <alpha-value>? )|rgb( <number>#{3} , <alpha-value>? )|rgb( [<number>|<percentage>|none]{3} [/ [<alpha-value>|none]]? )`,
    "rgba()": `rgba( <percentage>#{3} , <alpha-value>? )|rgba( <number>#{3} , <alpha-value>? )|rgba( [<number>|<percentage>|none]{3} [/ [<alpha-value>|none]]? )`,
    "rotate()": `rotate( [<angle>|<zero>] )`,
    "rotate3d()": `rotate3d( <number> , <number> , <number> , [<angle>|<zero>] )`,
    "rotateX()": `rotateX( [<angle>|<zero>] )`,
    "rotateY()": `rotateY( [<angle>|<zero>] )`,
    "rotateZ()": `rotateZ( [<angle>|<zero>] )`,
    "round()": `round( <rounding-strategy>? , <calc-sum> , <calc-sum> )`,
    "rounding-strategy": `nearest|up|down|to-zero`,
    "saturate()": `saturate( [<number>|<percentage>]? )`,
    "scale()": `scale( [<number>|<percentage>]#{1,2} )`,
    "scale3d()": `scale3d( [<number>|<percentage>]#{3} )`,
    "scaleX()": `scaleX( [<number>|<percentage>] )`,
    "scaleY()": `scaleY( [<number>|<percentage>] )`,
    "scaleZ()": `scaleZ( [<number>|<percentage>] )`,
    "scope-end": `<forgiving-selector-list>`,
    "scope-start": `<forgiving-selector-list>`,
    "scroll()": `scroll( [<scroller>||<axis>]? )`,
    scroller: `root|nearest|self`,
    "scroll-state-feature": `<media-query-list>`,
    "scroll-state-in-parens": `( <scroll-state-query> )|( <scroll-state-feature> )|<general-enclosed>`,
    "scroll-state-query": `not <scroll-state-in-parens>|<scroll-state-in-parens> [[and <scroll-state-in-parens>]*|[or <scroll-state-in-parens>]*]|<scroll-state-feature>`,
    "selector-list": `<complex-selector-list>`,
    "self-position": `center|start|end|self-start|self-end|flex-start|flex-end`,
    "sepia()": `sepia( [<number>|<percentage>]? )`,
    shadow: `inset?&&<length>{2,4}&&<color>?`,
    "shadow-t": `[<length>{2,3}&&<color>?]`,
    shape: `rect( <top> , <right> , <bottom> , <left> )|rect( <top> <right> <bottom> <left> )`,
    "shape-box": `<visual-box>|margin-box`,
    "side-or-corner": `[left|right]||[top|bottom]`,
    "sign()": `sign( <calc-sum> )`,
    "signed-integer": `<number-token>`,
    "signless-integer": `<number-token>`,
    "sin()": `sin( <calc-sum> )`,
    "single-animation": `<'animation-duration'>||<easing-function>||<'animation-delay'>||<single-animation-iteration-count>||<single-animation-direction>||<single-animation-fill-mode>||<single-animation-play-state>||[none|<keyframes-name>]||<single-animation-timeline>`,
    "single-animation-composition": `replace|add|accumulate`,
    "single-animation-direction": `normal|reverse|alternate|alternate-reverse`,
    "single-animation-fill-mode": `none|forwards|backwards|both`,
    "single-animation-iteration-count": `infinite|<number>`,
    "single-animation-play-state": `running|paused`,
    "single-animation-timeline": `auto|none|<dashed-ident>|<scroll()>|<view()>`,
    "single-transition": `[none|<single-transition-property>]||<time>||<easing-function>||<time>||<transition-behavior-value>`,
    "single-transition-property": `all|<custom-ident>`,
    size: `closest-side|farthest-side|closest-corner|farthest-corner|<length>|<length-percentage>{2}`,
    "size-feature": `<mf-plain>|<mf-boolean>|<mf-range>`,
    "skew()": `skew( [<angle>|<zero>] , [<angle>|<zero>]? )`,
    "skewX()": `skewX( [<angle>|<zero>] )`,
    "skewY()": `skewY( [<angle>|<zero>] )`,
    "sqrt()": `sqrt( <calc-sum> )`,
    "step-position": `jump-start|jump-end|jump-none|jump-both|start|end`,
    "step-easing-function": `step-start|step-end|<steps()>`,
    "steps()": `steps( <integer> , <step-position>? )`,
    "style-feature": `<declaration>`,
    "style-in-parens": `( <style-condition> )|( <style-feature> )|<general-enclosed>`,
    "style-query": `<style-condition>|<style-feature>`,
    "subclass-selector": `<id-selector>|<class-selector>|<attribute-selector>|<pseudo-class-selector>`,
    "superellipse()": `superellipse( [<number>|infinity|-infinity] )`,
    "supports-condition": `not <supports-in-parens>|<supports-in-parens> [and <supports-in-parens>]*|<supports-in-parens> [or <supports-in-parens>]*`,
    "supports-decl": `( <declaration> )`,
    "supports-feature": `<supports-decl>|<supports-selector-fn>`,
    "supports-in-parens": `( <supports-condition> )|<supports-feature>|<general-enclosed>`,
    "supports-selector-fn": `selector( <complex-selector> )`,
    symbol: `<string>|<image>|<custom-ident>`,
    "symbols()": `symbols( <symbols-type>? [<string>|<image>]+ )`,
    "symbols-type": `cyclic|numeric|alphabetic|symbolic|fixed`,
    "system-color": `AccentColor|AccentColorText|ActiveText|ButtonBorder|ButtonFace|ButtonText|Canvas|CanvasText|Field|FieldText|GrayText|Highlight|HighlightText|LinkText|Mark|MarkText|SelectedItem|SelectedItemText|VisitedText`,
    "system-family-name": `caption|icon|menu|message-box|small-caption|status-bar`,
    "tan()": `tan( <calc-sum> )`,
    target: `<target-counter()>|<target-counters()>|<target-text()>`,
    "target-counter()": `target-counter( [<string>|<url>] , <custom-ident> , <counter-style>? )`,
    "target-counters()": `target-counters( [<string>|<url>] , <custom-ident> , <string> , <counter-style>? )`,
    "target-text()": `target-text( [<string>|<url>] , [content|before|after|first-letter]? )`,
    "text-edge": `[text|cap|ex|ideographic|ideographic-ink] [text|alphabetic|ideographic|ideographic-ink]?`,
    "time-percentage": `<time>|<percentage>`,
    "timeline-range-name": `cover|contain|entry|exit|entry-crossing|exit-crossing`,
    "track-breadth": `<length-percentage>|<flex>|min-content|max-content|auto`,
    "track-list": `[<line-names>? [<track-size>|<track-repeat>]]+ <line-names>?`,
    "track-repeat": `repeat( [<integer [1,∞]>] , [<line-names>? <track-size>]+ <line-names>? )`,
    "track-size": `<track-breadth>|minmax( <inflexible-breadth> , <track-breadth> )|fit-content( <length-percentage> )`,
    "transform-function": `<matrix()>|<translate()>|<translateX()>|<translateY()>|<scale()>|<scaleX()>|<scaleY()>|<rotate()>|<skew()>|<skewX()>|<skewY()>|<matrix3d()>|<translate3d()>|<translateZ()>|<scale3d()>|<scaleZ()>|<rotate3d()>|<rotateX()>|<rotateY()>|<rotateZ()>|<perspective()>`,
    "transform-list": `<transform-function>+`,
    "transition-behavior-value": `normal|allow-discrete`,
    "translate()": `translate( <length-percentage> , <length-percentage>? )`,
    "translate3d()": `translate3d( <length-percentage> , <length-percentage> , <length> )`,
    "translateX()": `translateX( <length-percentage> )`,
    "translateY()": `translateY( <length-percentage> )`,
    "translateZ()": `translateZ( <length> )`,
    "try-size": `most-width|most-height|most-block-size|most-inline-size`,
    "try-tactic": `flip-block||flip-inline||flip-start`,
    "type-or-unit": `string|color|url|integer|number|length|angle|time|frequency|cap|ch|em|ex|ic|lh|rlh|rem|vb|vi|vw|vh|vmin|vmax|mm|Q|cm|in|pt|pc|px|deg|grad|rad|turn|ms|s|Hz|kHz|%`,
    "type-selector": `<wq-name>|<ns-prefix>? '*'`,
    "var()": `var( <custom-property-name> , <declaration-value>? )`,
    "view()": `view( [<axis>||<'view-timeline-inset'>]? )`,
    "viewport-length": `auto|<length-percentage>`,
    "visual-box": `content-box|padding-box|border-box`,
    "wq-name": `<ns-prefix>? <ident-token>`,
    "xywh()": `xywh( <length-percentage>{2} <length-percentage [0,∞]>{2} [round <'border-radius'>]? )`,
    xyz: `xyz|xyz-d50|xyz-d65`,
    "xyz-params": `<xyz-space> [<number>|<percentage>|none]{3}`,
    "-legacy-gradient": `<-webkit-gradient()>|<-legacy-linear-gradient>|<-legacy-repeating-linear-gradient>|<-legacy-radial-gradient>|<-legacy-repeating-radial-gradient>`,
    "-legacy-linear-gradient": `-moz-linear-gradient( <-legacy-linear-gradient-arguments> )|-webkit-linear-gradient( <-legacy-linear-gradient-arguments> )|-o-linear-gradient( <-legacy-linear-gradient-arguments> )`,
    "-legacy-repeating-linear-gradient": `-moz-repeating-linear-gradient( <-legacy-linear-gradient-arguments> )|-webkit-repeating-linear-gradient( <-legacy-linear-gradient-arguments> )|-o-repeating-linear-gradient( <-legacy-linear-gradient-arguments> )`,
    "-legacy-linear-gradient-arguments": `[<angle>|<side-or-corner>]? , <color-stop-list>`,
    "-legacy-radial-gradient": `-moz-radial-gradient( <-legacy-radial-gradient-arguments> )|-webkit-radial-gradient( <-legacy-radial-gradient-arguments> )|-o-radial-gradient( <-legacy-radial-gradient-arguments> )`,
    "-legacy-repeating-radial-gradient": `-moz-repeating-radial-gradient( <-legacy-radial-gradient-arguments> )|-webkit-repeating-radial-gradient( <-legacy-radial-gradient-arguments> )|-o-repeating-radial-gradient( <-legacy-radial-gradient-arguments> )`,
    "-legacy-radial-gradient-arguments": `[<position> ,]? [[[<-legacy-radial-gradient-shape>||<-legacy-radial-gradient-size>]|[<length>|<percentage>]{2}] ,]? <color-stop-list>`,
    "-legacy-radial-gradient-size": `closest-side|closest-corner|farthest-side|farthest-corner|contain|cover`,
    "-legacy-radial-gradient-shape": `circle|ellipse`,
    "-non-standard-font": `-apple-system-body|-apple-system-headline|-apple-system-subheadline|-apple-system-caption1|-apple-system-caption2|-apple-system-footnote|-apple-system-short-body|-apple-system-short-headline|-apple-system-short-subheadline|-apple-system-short-caption1|-apple-system-short-footnote|-apple-system-tall-body`,
    "-non-standard-color": `-moz-ButtonDefault|-moz-ButtonHoverFace|-moz-ButtonHoverText|-moz-CellHighlight|-moz-CellHighlightText|-moz-Combobox|-moz-ComboboxText|-moz-Dialog|-moz-DialogText|-moz-dragtargetzone|-moz-EvenTreeRow|-moz-Field|-moz-FieldText|-moz-html-CellHighlight|-moz-html-CellHighlightText|-moz-mac-accentdarkestshadow|-moz-mac-accentdarkshadow|-moz-mac-accentface|-moz-mac-accentlightesthighlight|-moz-mac-accentlightshadow|-moz-mac-accentregularhighlight|-moz-mac-accentregularshadow|-moz-mac-chrome-active|-moz-mac-chrome-inactive|-moz-mac-focusring|-moz-mac-menuselect|-moz-mac-menushadow|-moz-mac-menutextselect|-moz-MenuHover|-moz-MenuHoverText|-moz-MenuBarText|-moz-MenuBarHoverText|-moz-nativehyperlinktext|-moz-OddTreeRow|-moz-win-communicationstext|-moz-win-mediatext|-moz-activehyperlinktext|-moz-default-background-color|-moz-default-color|-moz-hyperlinktext|-moz-visitedhyperlinktext|-webkit-activelink|-webkit-focus-ring-color|-webkit-link|-webkit-text`,
    "-non-standard-image-rendering": `optimize-contrast|-moz-crisp-edges|-o-crisp-edges|-webkit-optimize-contrast`,
    "-non-standard-overflow": `overlay|-moz-scrollbars-none|-moz-scrollbars-horizontal|-moz-scrollbars-vertical|-moz-hidden-unscrollable`,
    "-non-standard-size": `intrinsic|min-intrinsic|-webkit-fill-available|-webkit-fit-content|-webkit-min-content|-webkit-max-content|-moz-available|-moz-fit-content|-moz-min-content|-moz-max-content`,
    "-webkit-gradient()": `-webkit-gradient( <-webkit-gradient-type> , <-webkit-gradient-point> [, <-webkit-gradient-point>|, <-webkit-gradient-radius> , <-webkit-gradient-point>] [, <-webkit-gradient-radius>]? [, <-webkit-gradient-color-stop>]* )`,
    "-webkit-gradient-color-stop": `from( <color> )|color-stop( [<number-zero-one>|<percentage>] , <color> )|to( <color> )`,
    "-webkit-gradient-point": `[left|center|right|<length-percentage>] [top|center|bottom|<length-percentage>]`,
    "-webkit-gradient-radius": `<length>|<percentage>`,
    "-webkit-gradient-type": `linear|radial`,
    "-webkit-mask-box-repeat": `repeat|stretch|round`,
    "-ms-filter-function-list": `<-ms-filter-function>+`,
    "-ms-filter-function": `<-ms-filter-function-progid>|<-ms-filter-function-legacy>`,
    "-ms-filter-function-progid": `'progid:' [<ident-token> '.']* [<ident-token>|<function-token> <any-value>? )]`,
    "-ms-filter-function-legacy": `<ident-token>|<function-token> <any-value>? )`,
    age: `child|young|old`,
    "attr-name": `<wq-name>`,
    "attr-fallback": `<any-value>`,
    autospace: `no-autospace|[ideograph-alpha||ideograph-numeric||punctuation]||[insert|replace]`,
    bottom: `<length>|auto`,
    "generic-voice": `[<age>? <gender> <integer>?]`,
    gender: `male|female|neutral`,
    "generic-script-specific": `generic( kai )|generic( fangsong )|generic( nastaliq )`,
    "-non-standard-generic-family": `-apple-system|BlinkMacSystemFont`,
    "intrinsic-size-keyword": `min-content|max-content|fit-content`,
    left: `<length>|auto`,
    "device-cmyk()": `<legacy-device-cmyk-syntax>|<modern-device-cmyk-syntax>`,
    "legacy-device-cmyk-syntax": `device-cmyk( <number>#{4} )`,
    "modern-device-cmyk-syntax": `device-cmyk( <cmyk-component>{4} [/ [<alpha-value>|none]]? )`,
    "cmyk-component": `<number>|<percentage>|none`,
    "color-space": `<rectangular-color-space>|<polar-color-space>|<custom-color-space>`,
    right: `<length>|auto`,
    "forgiving-selector-list": `<complex-real-selector-list>`,
    "forgiving-relative-selector-list": `<relative-real-selector-list>`,
    "complex-real-selector-list": `<complex-real-selector>#`,
    "simple-selector-list": `<simple-selector>#`,
    "relative-real-selector-list": `<relative-real-selector>#`,
    "complex-selector-unit": `[<compound-selector>? <pseudo-compound-selector>*]!`,
    "complex-real-selector": `<compound-selector> [<combinator>? <compound-selector>]*`,
    "relative-real-selector": `<combinator>? <complex-real-selector>`,
    "pseudo-compound-selector": `<pseudo-element-selector> <pseudo-class-selector>*`,
    "simple-selector": `<type-selector>|<subclass-selector>`,
    "legacy-pseudo-element-selector": `':' [before|after|first-line|first-letter]`,
    "svg-length": `<percentage>|<length>|<number>`,
    "svg-writing-mode": `lr-tb|rl-tb|tb-rl|lr|rl|tb`,
    top: `<length>|auto`,
    x: `<number>`,
    y: `<number>`,
    declaration: `<ident-token> : <declaration-value>? ['!' important]?`,
    "declaration-list": `[<declaration>? ';']* <declaration>?`,
    url: `url( <string> <url-modifier>* )|<url-token>`,
    "url-modifier": `<ident>|<function-token> <any-value> )`,
    "number-zero-one": `<number [0,1]>`,
    "number-one-or-greater": `<number [1,∞]>`,
    "xyz-space": `xyz|xyz-d50|xyz-d65`,
    "style-condition": `not <style-in-parens>|<style-in-parens> [[and <style-in-parens>]*|[or <style-in-parens>]*]`,
    "-non-standard-display": `-ms-inline-flexbox|-ms-grid|-ms-inline-grid|-webkit-flex|-webkit-inline-flex|-webkit-box|-webkit-inline-box|-moz-inline-stack|-moz-box|-moz-inline-box`,
    "inset-area": `[[left|center|right|span-left|span-right|x-start|x-end|span-x-start|span-x-end|x-self-start|x-self-end|span-x-self-start|span-x-self-end|span-all]||[top|center|bottom|span-top|span-bottom|y-start|y-end|span-y-start|span-y-end|y-self-start|y-self-end|span-y-self-start|span-y-self-end|span-all]|[block-start|center|block-end|span-block-start|span-block-end|span-all]||[inline-start|center|inline-end|span-inline-start|span-inline-end|span-all]|[self-block-start|self-block-end|span-self-block-start|span-self-block-end|span-all]||[self-inline-start|self-inline-end|span-self-inline-start|span-self-inline-end|span-all]|[start|center|end|span-start|span-end|span-all]{1,2}|[self-start|center|self-end|span-self-start|span-self-end|span-all]{1,2}]`,
    syntax: `'*'|<syntax-component> [<syntax-combinator> <syntax-component>]*|<syntax-string>`,
    "syntax-component": `<syntax-single-component> <syntax-multiplier>?|'<' transform-list '>'`,
    "syntax-single-component": `'<' <syntax-type-name> '>'|<ident>`,
    "syntax-type-name": `angle|color|custom-ident|image|integer|length|length-percentage|number|percentage|resolution|string|time|url|transform-function`,
    "syntax-combinator": `'|'`,
    "syntax-multiplier": `'#'|'+'`,
    "syntax-string": `<string>`
  },
  properties: {
    "--*": `<declaration-value>`,
    "-ms-accelerator": `false|true`,
    "-ms-block-progression": `tb|rl|bt|lr`,
    "-ms-content-zoom-chaining": `none|chained`,
    "-ms-content-zoom-limit": `<'-ms-content-zoom-limit-min'> <'-ms-content-zoom-limit-max'>`,
    "-ms-content-zoom-limit-max": `<percentage>`,
    "-ms-content-zoom-limit-min": `<percentage>`,
    "-ms-content-zoom-snap": `<'-ms-content-zoom-snap-type'>||<'-ms-content-zoom-snap-points'>`,
    "-ms-content-zoom-snap-points": `snapInterval( <percentage> , <percentage> )|snapList( <percentage># )`,
    "-ms-content-zoom-snap-type": `none|proximity|mandatory`,
    "-ms-content-zooming": `none|zoom`,
    "-ms-filter": `<string>`,
    "-ms-flow-from": `[none|<custom-ident>]#`,
    "-ms-flow-into": `[none|<custom-ident>]#`,
    "-ms-grid-columns": `none|<track-list>|<auto-track-list>`,
    "-ms-grid-rows": `none|<track-list>|<auto-track-list>`,
    "-ms-high-contrast-adjust": `auto|none`,
    "-ms-hyphenate-limit-chars": `auto|<integer>{1,3}`,
    "-ms-hyphenate-limit-lines": `no-limit|<integer>`,
    "-ms-hyphenate-limit-zone": `<percentage>|<length>`,
    "-ms-ime-align": `auto|after`,
    "-ms-overflow-style": `auto|none|scrollbar|-ms-autohiding-scrollbar`,
    "-ms-scroll-chaining": `chained|none`,
    "-ms-scroll-limit": `<'-ms-scroll-limit-x-min'> <'-ms-scroll-limit-y-min'> <'-ms-scroll-limit-x-max'> <'-ms-scroll-limit-y-max'>`,
    "-ms-scroll-limit-x-max": `auto|<length>`,
    "-ms-scroll-limit-x-min": `<length>`,
    "-ms-scroll-limit-y-max": `auto|<length>`,
    "-ms-scroll-limit-y-min": `<length>`,
    "-ms-scroll-rails": `none|railed`,
    "-ms-scroll-snap-points-x": `snapInterval( <length-percentage> , <length-percentage> )|snapList( <length-percentage># )`,
    "-ms-scroll-snap-points-y": `snapInterval( <length-percentage> , <length-percentage> )|snapList( <length-percentage># )`,
    "-ms-scroll-snap-type": `none|proximity|mandatory`,
    "-ms-scroll-snap-x": `<'-ms-scroll-snap-type'> <'-ms-scroll-snap-points-x'>`,
    "-ms-scroll-snap-y": `<'-ms-scroll-snap-type'> <'-ms-scroll-snap-points-y'>`,
    "-ms-scroll-translation": `none|vertical-to-horizontal`,
    "-ms-scrollbar-3dlight-color": `<color>`,
    "-ms-scrollbar-arrow-color": `<color>`,
    "-ms-scrollbar-base-color": `<color>`,
    "-ms-scrollbar-darkshadow-color": `<color>`,
    "-ms-scrollbar-face-color": `<color>`,
    "-ms-scrollbar-highlight-color": `<color>`,
    "-ms-scrollbar-shadow-color": `<color>`,
    "-ms-scrollbar-track-color": `<color>`,
    "-ms-text-autospace": `none|ideograph-alpha|ideograph-numeric|ideograph-parenthesis|ideograph-space`,
    "-ms-touch-select": `grippers|none`,
    "-ms-user-select": `none|element|text`,
    "-ms-wrap-flow": `auto|both|start|end|maximum|clear`,
    "-ms-wrap-margin": `<length>`,
    "-ms-wrap-through": `wrap|none`,
    "-moz-appearance": `none|button|button-arrow-down|button-arrow-next|button-arrow-previous|button-arrow-up|button-bevel|button-focus|caret|checkbox|checkbox-container|checkbox-label|checkmenuitem|dualbutton|groupbox|listbox|listitem|menuarrow|menubar|menucheckbox|menuimage|menuitem|menuitemtext|menulist|menulist-button|menulist-text|menulist-textfield|menupopup|menuradio|menuseparator|meterbar|meterchunk|progressbar|progressbar-vertical|progresschunk|progresschunk-vertical|radio|radio-container|radio-label|radiomenuitem|range|range-thumb|resizer|resizerpanel|scale-horizontal|scalethumbend|scalethumb-horizontal|scalethumbstart|scalethumbtick|scalethumb-vertical|scale-vertical|scrollbarbutton-down|scrollbarbutton-left|scrollbarbutton-right|scrollbarbutton-up|scrollbarthumb-horizontal|scrollbarthumb-vertical|scrollbartrack-horizontal|scrollbartrack-vertical|searchfield|separator|sheet|spinner|spinner-downbutton|spinner-textfield|spinner-upbutton|splitter|statusbar|statusbarpanel|tab|tabpanel|tabpanels|tab-scroll-arrow-back|tab-scroll-arrow-forward|textfield|textfield-multiline|toolbar|toolbarbutton|toolbarbutton-dropdown|toolbargripper|toolbox|tooltip|treeheader|treeheadercell|treeheadersortarrow|treeitem|treeline|treetwisty|treetwistyopen|treeview|-moz-mac-unified-toolbar|-moz-win-borderless-glass|-moz-win-browsertabbar-toolbox|-moz-win-communicationstext|-moz-win-communications-toolbox|-moz-win-exclude-glass|-moz-win-glass|-moz-win-mediatext|-moz-win-media-toolbox|-moz-window-button-box|-moz-window-button-box-maximized|-moz-window-button-close|-moz-window-button-maximize|-moz-window-button-minimize|-moz-window-button-restore|-moz-window-frame-bottom|-moz-window-frame-left|-moz-window-frame-right|-moz-window-titlebar|-moz-window-titlebar-maximized`,
    "-moz-binding": `<url>|none`,
    "-moz-border-bottom-colors": `<color>+|none`,
    "-moz-border-left-colors": `<color>+|none`,
    "-moz-border-right-colors": `<color>+|none`,
    "-moz-border-top-colors": `<color>+|none`,
    "-moz-context-properties": `none|[fill|fill-opacity|stroke|stroke-opacity]#`,
    "-moz-float-edge": `border-box|content-box|margin-box|padding-box`,
    "-moz-force-broken-image-icon": `0|1`,
    "-moz-orient": `inline|block|horizontal|vertical`,
    "-moz-outline-radius": `<outline-radius>{1,4} [/ <outline-radius>{1,4}]?`,
    "-moz-outline-radius-bottomleft": `<outline-radius>`,
    "-moz-outline-radius-bottomright": `<outline-radius>`,
    "-moz-outline-radius-topleft": `<outline-radius>`,
    "-moz-outline-radius-topright": `<outline-radius>`,
    "-moz-stack-sizing": `ignore|stretch-to-fit`,
    "-moz-text-blink": `none|blink`,
    "-moz-user-focus": `ignore|normal|select-after|select-before|select-menu|select-same|select-all|none`,
    "-moz-user-input": `auto|none|enabled|disabled`,
    "-moz-user-modify": `read-only|read-write|write-only`,
    "-moz-window-dragging": `drag|no-drag`,
    "-moz-window-shadow": `default|menu|tooltip|sheet|none`,
    "-webkit-appearance": `none|button|button-bevel|caps-lock-indicator|caret|checkbox|default-button|inner-spin-button|listbox|listitem|media-controls-background|media-controls-fullscreen-background|media-current-time-display|media-enter-fullscreen-button|media-exit-fullscreen-button|media-fullscreen-button|media-mute-button|media-overlay-play-button|media-play-button|media-seek-back-button|media-seek-forward-button|media-slider|media-sliderthumb|media-time-remaining-display|media-toggle-closed-captions-button|media-volume-slider|media-volume-slider-container|media-volume-sliderthumb|menulist|menulist-button|menulist-text|menulist-textfield|meter|progress-bar|progress-bar-value|push-button|radio|scrollbarbutton-down|scrollbarbutton-left|scrollbarbutton-right|scrollbarbutton-up|scrollbargripper-horizontal|scrollbargripper-vertical|scrollbarthumb-horizontal|scrollbarthumb-vertical|scrollbartrack-horizontal|scrollbartrack-vertical|searchfield|searchfield-cancel-button|searchfield-decoration|searchfield-results-button|searchfield-results-decoration|slider-horizontal|slider-vertical|sliderthumb-horizontal|sliderthumb-vertical|square-button|textarea|textfield|-apple-pay-button`,
    "-webkit-border-before": `<'border-width'>||<'border-style'>||<color>`,
    "-webkit-border-before-color": `<color>`,
    "-webkit-border-before-style": `<'border-style'>`,
    "-webkit-border-before-width": `<'border-width'>`,
    "-webkit-box-reflect": `[above|below|right|left]? <length>? <image>?`,
    "-webkit-line-clamp": `none|<integer>`,
    "-webkit-mask": `[<mask-reference>||<position> [/ <bg-size>]?||<repeat-style>||[<visual-box>|border|padding|content|text]||[<visual-box>|border|padding|content]]#`,
    "-webkit-mask-attachment": `<attachment>#`,
    "-webkit-mask-clip": `[<coord-box>|no-clip|border|padding|content|text]#`,
    "-webkit-mask-composite": `<composite-style>#`,
    "-webkit-mask-image": `<mask-reference>#`,
    "-webkit-mask-origin": `[<coord-box>|border|padding|content]#`,
    "-webkit-mask-position": `<position>#`,
    "-webkit-mask-position-x": `[<length-percentage>|left|center|right]#`,
    "-webkit-mask-position-y": `[<length-percentage>|top|center|bottom]#`,
    "-webkit-mask-repeat": `<repeat-style>#`,
    "-webkit-mask-repeat-x": `repeat|no-repeat|space|round`,
    "-webkit-mask-repeat-y": `repeat|no-repeat|space|round`,
    "-webkit-mask-size": `<bg-size>#`,
    "-webkit-overflow-scrolling": `auto|touch`,
    "-webkit-tap-highlight-color": `<color>`,
    "-webkit-text-fill-color": `<color>`,
    "-webkit-text-stroke": `<length>||<color>`,
    "-webkit-text-stroke-color": `<color>`,
    "-webkit-text-stroke-width": `<length>`,
    "-webkit-touch-callout": `default|none`,
    "-webkit-user-modify": `read-only|read-write|read-write-plaintext-only`,
    "-webkit-user-select": `auto|none|text|all`,
    "accent-color": `auto|<color>`,
    "align-content": `normal|<baseline-position>|<content-distribution>|<overflow-position>? <content-position>`,
    "align-items": `normal|stretch|<baseline-position>|[<overflow-position>? <self-position>]|anchor-center`,
    "align-self": `auto|normal|stretch|<baseline-position>|<overflow-position>? <self-position>|anchor-center`,
    "align-tracks": `[normal|<baseline-position>|<content-distribution>|<overflow-position>? <content-position>]#`,
    "alignment-baseline": `auto|baseline|before-edge|text-before-edge|middle|central|after-edge|text-after-edge|ideographic|alphabetic|hanging|mathematical`,
    all: `initial|inherit|unset|revert|revert-layer`,
    "anchor-name": `none|<dashed-ident>#`,
    "anchor-scope": `none|all|<dashed-ident>#`,
    animation: `<single-animation>#`,
    "animation-composition": `<single-animation-composition>#`,
    "animation-delay": `<time>#`,
    "animation-direction": `<single-animation-direction>#`,
    "animation-duration": `[auto|<time [0s,∞]>]#`,
    "animation-fill-mode": `<single-animation-fill-mode>#`,
    "animation-iteration-count": `<single-animation-iteration-count>#`,
    "animation-name": `[none|<keyframes-name>]#`,
    "animation-play-state": `<single-animation-play-state>#`,
    "animation-range": `[<'animation-range-start'> <'animation-range-end'>?]#`,
    "animation-range-end": `[normal|<length-percentage>|<timeline-range-name> <length-percentage>?]#`,
    "animation-range-start": `[normal|<length-percentage>|<timeline-range-name> <length-percentage>?]#`,
    "animation-timeline": `<single-animation-timeline>#`,
    "animation-timing-function": `<easing-function>#`,
    "animation-trigger": `[none|[<dashed-ident> <animation-action>+]+]#`,
    appearance: `none|auto|<compat-auto>|<compat-special>`,
    "aspect-ratio": `auto||<ratio>`,
    "backdrop-filter": `none|<filter-value-list>`,
    "backface-visibility": `visible|hidden`,
    background: `<bg-layer>#? , <final-bg-layer>`,
    "background-attachment": `<attachment>#`,
    "background-blend-mode": `<blend-mode>#`,
    "background-clip": `<bg-clip>#`,
    "background-color": `<color>`,
    "background-image": `<bg-image>#`,
    "background-origin": `<visual-box>#`,
    "background-position": `<bg-position>#`,
    "background-position-x": `[center|[[left|right|x-start|x-end]? <length-percentage>?]!]#`,
    "background-position-y": `[center|[[top|bottom|y-start|y-end]? <length-percentage>?]!]#`,
    "background-repeat": `<repeat-style>#`,
    "background-size": `<bg-size>#`,
    "baseline-shift": `baseline|sub|super|<svg-length>`,
    "baseline-source": `auto|first|last`,
    "block-size": `<'width'>`,
    border: `<line-width>||<line-style>||<color>`,
    "border-block": `<'border-block-start'>`,
    "border-block-color": `<'border-top-color'>{1,2}`,
    "border-block-end": `<'border-top-width'>||<'border-top-style'>||<color>`,
    "border-block-end-color": `<'border-top-color'>`,
    "border-block-end-style": `<'border-top-style'>`,
    "border-block-end-width": `<'border-top-width'>`,
    "border-block-start": `<'border-top-width'>||<'border-top-style'>||<color>`,
    "border-block-start-color": `<'border-top-color'>`,
    "border-block-start-style": `<'border-top-style'>`,
    "border-block-start-width": `<'border-top-width'>`,
    "border-block-style": `<'border-top-style'>{1,2}`,
    "border-block-width": `<'border-top-width'>{1,2}`,
    "border-bottom": `<line-width>||<line-style>||<color>`,
    "border-bottom-color": `<'border-top-color'>`,
    "border-bottom-left-radius": `<length-percentage [0,∞]>{1,2}`,
    "border-bottom-right-radius": `<length-percentage [0,∞]>{1,2}`,
    "border-bottom-style": `<line-style>`,
    "border-bottom-width": `<line-width>`,
    "border-collapse": `separate|collapse`,
    "border-color": `<color>{1,4}`,
    "border-end-end-radius": `<'border-top-left-radius'>`,
    "border-end-start-radius": `<'border-top-left-radius'>`,
    "border-image": `<'border-image-source'>||<'border-image-slice'> [/ <'border-image-width'>|/ <'border-image-width'>? / <'border-image-outset'>]?||<'border-image-repeat'>`,
    "border-image-outset": `[<length [0,∞]>|<number [0,∞]>]{1,4}`,
    "border-image-repeat": `[stretch|repeat|round|space]{1,2}`,
    "border-image-slice": `[<number [0,∞]>|<percentage [0,∞]>]{1,4}&&fill?`,
    "border-image-source": `none|<image>`,
    "border-image-width": `[<length-percentage [0,∞]>|<number [0,∞]>|auto]{1,4}`,
    "border-inline": `<'border-block-start'>`,
    "border-inline-color": `<'border-top-color'>{1,2}`,
    "border-inline-end": `<'border-top-width'>||<'border-top-style'>||<color>`,
    "border-inline-end-color": `<'border-top-color'>`,
    "border-inline-end-style": `<'border-top-style'>`,
    "border-inline-end-width": `<'border-top-width'>`,
    "border-inline-start": `<'border-top-width'>||<'border-top-style'>||<color>`,
    "border-inline-start-color": `<'border-top-color'>`,
    "border-inline-start-style": `<'border-top-style'>`,
    "border-inline-start-width": `<'border-top-width'>`,
    "border-inline-style": `<'border-top-style'>{1,2}`,
    "border-inline-width": `<'border-top-width'>{1,2}`,
    "border-left": `<line-width>||<line-style>||<color>`,
    "border-left-color": `<color>`,
    "border-left-style": `<line-style>`,
    "border-left-width": `<line-width>`,
    "border-radius": `<length-percentage [0,∞]>{1,4} [/ <length-percentage [0,∞]>{1,4}]?`,
    "border-right": `<line-width>||<line-style>||<color>`,
    "border-right-color": `<color>`,
    "border-right-style": `<line-style>`,
    "border-right-width": `<line-width>`,
    "border-spacing": `<length>{1,2}`,
    "border-start-end-radius": `<'border-top-left-radius'>`,
    "border-start-start-radius": `<'border-top-left-radius'>`,
    "border-style": `<line-style>{1,4}`,
    "border-top": `<line-width>||<line-style>||<color>`,
    "border-top-color": `<color>`,
    "border-top-left-radius": `<length-percentage [0,∞]>{1,2}`,
    "border-top-right-radius": `<length-percentage [0,∞]>{1,2}`,
    "border-top-style": `<line-style>`,
    "border-top-width": `<line-width>`,
    "border-width": `<line-width>{1,4}`,
    bottom: `auto|<length-percentage>|<anchor()>|<anchor-size()>`,
    "box-align": `start|center|end|baseline|stretch`,
    "box-decoration-break": `slice|clone`,
    "box-direction": `normal|reverse|inherit`,
    "box-flex": `<number>`,
    "box-flex-group": `<integer>`,
    "box-lines": `single|multiple`,
    "box-ordinal-group": `<integer>`,
    "box-orient": `horizontal|vertical|inline-axis|block-axis|inherit`,
    "box-pack": `start|center|end|justify`,
    "box-shadow": `none|<shadow>#`,
    "box-sizing": `content-box|border-box`,
    "break-after": `auto|avoid|always|all|avoid-page|page|left|right|recto|verso|avoid-column|column|avoid-region|region`,
    "break-before": `auto|avoid|always|all|avoid-page|page|left|right|recto|verso|avoid-column|column|avoid-region|region`,
    "break-inside": `auto|avoid|avoid-page|avoid-column|avoid-region`,
    "caption-side": `top|bottom`,
    caret: `<'caret-color'>||<'caret-animation'>||<'caret-shape'>`,
    "caret-animation": `auto|manual`,
    "caret-color": `auto|<color>`,
    "caret-shape": `auto|bar|block|underscore`,
    clear: `none|left|right|both|inline-start|inline-end`,
    clip: `<shape>|auto`,
    "clip-path": `<clip-source>|[<basic-shape>||<geometry-box>]|none`,
    "clip-rule": `nonzero|evenodd`,
    color: `<color>`,
    "color-interpolation-filters": `auto|sRGB|linearRGB`,
    "color-scheme": `normal|[light|dark|<custom-ident>]+&&only?`,
    "column-count": `<integer>|auto`,
    "column-fill": `auto|balance`,
    "column-gap": `normal|<length-percentage>`,
    "column-height": `auto|<length [0,∞]>`,
    "column-rule": `<'column-rule-width'>||<'column-rule-style'>||<'column-rule-color'>`,
    "column-rule-color": `<color>`,
    "column-rule-style": `<'border-style'>`,
    "column-rule-width": `<'border-width'>`,
    "column-span": `none|all`,
    "column-width": `auto|<length [0,∞]>`,
    "column-wrap": `auto|nowrap|wrap`,
    columns: `[<'column-width'>||<'column-count'>] [/ <'column-height'>]?`,
    contain: `none|strict|content|[[size||inline-size]||layout||style||paint]`,
    "contain-intrinsic-block-size": `auto? [none|<length>]`,
    "contain-intrinsic-height": `auto? [none|<length>]`,
    "contain-intrinsic-inline-size": `auto? [none|<length>]`,
    "contain-intrinsic-size": `[auto? [none|<length>]]{1,2}`,
    "contain-intrinsic-width": `auto? [none|<length>]`,
    container: `<'container-name'> [/ <'container-type'>]?`,
    "container-name": `none|<custom-ident>+`,
    "container-type": `normal||[size|inline-size]`,
    content: `normal|none|[<content-replacement>|<content-list>] [/ [<string>|<counter>|<attr()>]+]?`,
    "content-visibility": `visible|auto|hidden`,
    "corner-block-end-shape": `<corner-shape-value>{1,2}`,
    "corner-block-start-shape": `<corner-shape-value>{1,2}`,
    "corner-bottom-shape": `<corner-shape-value>{1,2}`,
    "corner-bottom-left-shape": `<corner-shape-value>`,
    "corner-bottom-right-shape": `<corner-shape-value>`,
    "corner-end-end-shape": `<corner-shape-value>`,
    "corner-end-start-shape": `<corner-shape-value>`,
    "corner-inline-end-shape": `<corner-shape-value>{1,2}`,
    "corner-inline-start-shape": `<corner-shape-value>{1,2}`,
    "corner-left-shape": `<corner-shape-value>{1,2}`,
    "corner-right-shape": `<corner-shape-value>{1,2}`,
    "corner-shape": `<corner-shape-value>{1,4}`,
    "corner-start-start-shape": `<corner-shape-value>`,
    "corner-start-end-shape": `<corner-shape-value>`,
    "corner-top-shape": `<corner-shape-value>{1,2}`,
    "corner-top-left-shape": `<corner-shape-value>`,
    "corner-top-right-shape": `<corner-shape-value>`,
    "counter-increment": `[<counter-name> <integer>?]+|none`,
    "counter-reset": `[<counter-name> <integer>?|<reversed-counter-name> <integer>?]+|none`,
    "counter-set": `[<counter-name> <integer>?]+|none`,
    cursor: `[[<url> [<x> <y>]? ,]* [auto|default|none|context-menu|help|pointer|progress|wait|cell|crosshair|text|vertical-text|alias|copy|move|no-drop|not-allowed|e-resize|n-resize|ne-resize|nw-resize|s-resize|se-resize|sw-resize|w-resize|ew-resize|ns-resize|nesw-resize|nwse-resize|col-resize|row-resize|all-scroll|zoom-in|zoom-out|grab|grabbing|hand|-webkit-grab|-webkit-grabbing|-webkit-zoom-in|-webkit-zoom-out|-moz-grab|-moz-grabbing|-moz-zoom-in|-moz-zoom-out]]`,
    cx: `<length>|<percentage>`,
    cy: `<length>|<percentage>`,
    d: `none|path( <string> )`,
    direction: `ltr|rtl`,
    display: `[<display-outside>||<display-inside>]|<display-listitem>|<display-internal>|<display-box>|<display-legacy>|<-non-standard-display>`,
    "dominant-baseline": `auto|use-script|no-change|reset-size|ideographic|alphabetic|hanging|mathematical|central|middle|text-after-edge|text-before-edge`,
    "dynamic-range-limit": `standard|no-limit|constrained|<dynamic-range-limit-mix()>`,
    "empty-cells": `show|hide`,
    "field-sizing": `content|fixed`,
    fill: `<paint>`,
    "fill-opacity": `<number-zero-one>|<percentage>`,
    "fill-rule": `nonzero|evenodd`,
    filter: `none|<filter-value-list>|<-ms-filter-function-list>`,
    flex: `none|[<'flex-grow'> <'flex-shrink'>?||<'flex-basis'>]`,
    "flex-basis": `content|<'width'>`,
    "flex-direction": `row|row-reverse|column|column-reverse`,
    "flex-flow": `<'flex-direction'>||<'flex-wrap'>`,
    "flex-grow": `<number>`,
    "flex-shrink": `<number>`,
    "flex-wrap": `nowrap|wrap|wrap-reverse`,
    float: `left|right|none|inline-start|inline-end`,
    "flood-color": `<color>`,
    "flood-opacity": `<'opacity'>`,
    font: `[[<'font-style'>||<font-variant-css2>||<'font-weight'>||<font-width-css3>]? <'font-size'> [/ <'line-height'>]? <'font-family'>#]|<system-family-name>|<-non-standard-font>`,
    "font-family": `[<family-name>|<generic-family>]#`,
    "font-feature-settings": `normal|<feature-tag-value>#`,
    "font-kerning": `auto|normal|none`,
    "font-language-override": `normal|<string>`,
    "font-optical-sizing": `auto|none`,
    "font-palette": `normal|light|dark|<palette-identifier>|<palette-mix()>`,
    "font-size": `<absolute-size>|<relative-size>|<length-percentage [0,∞]>|math`,
    "font-size-adjust": `none|[ex-height|cap-height|ch-width|ic-width|ic-height]? [from-font|<number>]`,
    "font-smooth": `auto|never|always|<absolute-size>|<length>`,
    "font-stretch": `<font-stretch-absolute>`,
    "font-style": `normal|italic|oblique <angle>?`,
    "font-synthesis": `none|[weight||style||small-caps||position]`,
    "font-synthesis-position": `auto|none`,
    "font-synthesis-small-caps": `auto|none`,
    "font-synthesis-style": `auto|none`,
    "font-synthesis-weight": `auto|none`,
    "font-variant": `normal|none|[<common-lig-values>||<discretionary-lig-values>||<historical-lig-values>||<contextual-alt-values>||stylistic( <feature-value-name> )||historical-forms||styleset( <feature-value-name># )||character-variant( <feature-value-name># )||swash( <feature-value-name> )||ornaments( <feature-value-name> )||annotation( <feature-value-name> )||[small-caps|all-small-caps|petite-caps|all-petite-caps|unicase|titling-caps]||<numeric-figure-values>||<numeric-spacing-values>||<numeric-fraction-values>||ordinal||slashed-zero||<east-asian-variant-values>||<east-asian-width-values>||ruby]`,
    "font-variant-alternates": `normal|[stylistic( <feature-value-name> )||historical-forms||styleset( <feature-value-name># )||character-variant( <feature-value-name># )||swash( <feature-value-name> )||ornaments( <feature-value-name> )||annotation( <feature-value-name> )]`,
    "font-variant-caps": `normal|small-caps|all-small-caps|petite-caps|all-petite-caps|unicase|titling-caps`,
    "font-variant-east-asian": `normal|[<east-asian-variant-values>||<east-asian-width-values>||ruby]`,
    "font-variant-emoji": `normal|text|emoji|unicode`,
    "font-variant-ligatures": `normal|none|[<common-lig-values>||<discretionary-lig-values>||<historical-lig-values>||<contextual-alt-values>]`,
    "font-variant-numeric": `normal|[<numeric-figure-values>||<numeric-spacing-values>||<numeric-fraction-values>||ordinal||slashed-zero]`,
    "font-variant-position": `normal|sub|super`,
    "font-variation-settings": `normal|[<string> <number>]#`,
    "font-weight": `<font-weight-absolute>|bolder|lighter`,
    "font-width": `normal|<percentage [0,∞]>|ultra-condensed|extra-condensed|condensed|semi-condensed|semi-expanded|expanded|extra-expanded|ultra-expanded`,
    "forced-color-adjust": `auto|none|preserve-parent-color`,
    gap: `<'row-gap'> <'column-gap'>?`,
    grid: `<'grid-template'>|<'grid-template-rows'> / [auto-flow&&dense?] <'grid-auto-columns'>?|[auto-flow&&dense?] <'grid-auto-rows'>? / <'grid-template-columns'>`,
    "grid-area": `<grid-line> [/ <grid-line>]{0,3}`,
    "grid-auto-columns": `<track-size>+`,
    "grid-auto-flow": `[row|column]||dense`,
    "grid-auto-rows": `<track-size>+`,
    "grid-column": `<grid-line> [/ <grid-line>]?`,
    "grid-column-end": `<grid-line>`,
    "grid-column-gap": `<length-percentage>`,
    "grid-column-start": `<grid-line>`,
    "grid-gap": `<'grid-row-gap'> <'grid-column-gap'>?`,
    "grid-row": `<grid-line> [/ <grid-line>]?`,
    "grid-row-end": `<grid-line>`,
    "grid-row-gap": `<length-percentage>`,
    "grid-row-start": `<grid-line>`,
    "grid-template": `none|[<'grid-template-rows'> / <'grid-template-columns'>]|[<line-names>? <string> <track-size>? <line-names>?]+ [/ <explicit-track-list>]?`,
    "grid-template-areas": `none|<string>+`,
    "grid-template-columns": `none|<track-list>|<auto-track-list>|subgrid <line-name-list>?`,
    "grid-template-rows": `none|<track-list>|<auto-track-list>|subgrid <line-name-list>?`,
    "hanging-punctuation": `none|[first||[force-end|allow-end]||last]`,
    height: `auto|<length-percentage [0,∞]>|min-content|max-content|fit-content|fit-content( <length-percentage [0,∞]> )|<calc-size()>|<anchor-size()>|stretch|<-non-standard-size>`,
    "hyphenate-character": `auto|<string>`,
    "hyphenate-limit-chars": `[auto|<integer>]{1,3}`,
    hyphens: `none|manual|auto`,
    "image-orientation": `from-image|<angle>|[<angle>? flip]`,
    "image-rendering": `auto|crisp-edges|pixelated|smooth|optimizeSpeed|optimizeQuality|<-non-standard-image-rendering>`,
    "image-resolution": `[from-image||<resolution>]&&snap?`,
    "ime-mode": `auto|normal|active|inactive|disabled`,
    "initial-letter": `normal|[<number> <integer>?]`,
    "initial-letter-align": `[auto|alphabetic|hanging|ideographic]`,
    "inline-size": `<'width'>`,
    inset: `<'top'>{1,4}`,
    "inset-block": `<'top'>{1,2}`,
    "inset-block-end": `<'top'>`,
    "inset-block-start": `<'top'>`,
    "inset-inline": `<'top'>{1,2}`,
    "inset-inline-end": `<'top'>`,
    "inset-inline-start": `<'top'>`,
    "interpolate-size": `numeric-only|allow-keywords`,
    isolation: `auto|isolate`,
    interactivity: `auto|inert`,
    "interest-delay": `<'interest-delay-start'>{1,2}`,
    "interest-delay-end": `normal|<time>`,
    "interest-delay-start": `normal|<time>`,
    "justify-content": `normal|<content-distribution>|<overflow-position>? [<content-position>|left|right]`,
    "justify-items": `normal|stretch|<baseline-position>|<overflow-position>? [<self-position>|left|right]|legacy|legacy&&[left|right|center]|anchor-center`,
    "justify-self": `auto|normal|stretch|<baseline-position>|<overflow-position>? [<self-position>|left|right]|anchor-center`,
    "justify-tracks": `[normal|<content-distribution>|<overflow-position>? [<content-position>|left|right]]#`,
    left: `auto|<length-percentage>|<anchor()>|<anchor-size()>`,
    "letter-spacing": `normal|<length-percentage>`,
    "lighting-color": `<color>`,
    "line-break": `auto|loose|normal|strict|anywhere`,
    "line-clamp": `none|<integer>`,
    "line-height": `normal|<number>|<length>|<percentage>`,
    "line-height-step": `<length>`,
    "list-style": `<'list-style-type'>||<'list-style-position'>||<'list-style-image'>`,
    "list-style-image": `<image>|none`,
    "list-style-position": `inside|outside`,
    "list-style-type": `<counter-style>|<string>|none`,
    margin: `<'margin-top'>{1,4}`,
    "margin-block": `<'margin-top'>{1,2}`,
    "margin-block-end": `<'margin-top'>`,
    "margin-block-start": `<'margin-top'>`,
    "margin-bottom": `<length-percentage>|auto|<anchor-size()>`,
    "margin-inline": `<'margin-top'>{1,2}`,
    "margin-inline-end": `<'margin-top'>`,
    "margin-inline-start": `<'margin-top'>`,
    "margin-left": `<length-percentage>|auto|<anchor-size()>`,
    "margin-right": `<length-percentage>|auto|<anchor-size()>`,
    "margin-top": `<length-percentage>|auto|<anchor-size()>`,
    "margin-trim": `none|in-flow|all`,
    marker: `none|<url>`,
    "marker-end": `none|<url>`,
    "marker-mid": `none|<url>`,
    "marker-start": `none|<url>`,
    mask: `<mask-layer>#`,
    "mask-border": `<'mask-border-source'>||<'mask-border-slice'> [/ <'mask-border-width'>? [/ <'mask-border-outset'>]?]?||<'mask-border-repeat'>||<'mask-border-mode'>`,
    "mask-border-mode": `luminance|alpha`,
    "mask-border-outset": `[<length>|<number>]{1,4}`,
    "mask-border-repeat": `[stretch|repeat|round|space]{1,2}`,
    "mask-border-slice": `<number-percentage>{1,4} fill?`,
    "mask-border-source": `none|<image>`,
    "mask-border-width": `[<length-percentage>|<number>|auto]{1,4}`,
    "mask-clip": `[<coord-box>|no-clip]#`,
    "mask-composite": `<compositing-operator>#`,
    "mask-image": `<mask-reference>#`,
    "mask-mode": `<masking-mode>#`,
    "mask-origin": `<coord-box>#`,
    "mask-position": `<position>#`,
    "mask-repeat": `<repeat-style>#`,
    "mask-size": `<bg-size>#`,
    "mask-type": `luminance|alpha`,
    "masonry-auto-flow": `[pack|next]||[definite-first|ordered]`,
    "math-depth": `auto-add|add( <integer> )|<integer>`,
    "math-shift": `normal|compact`,
    "math-style": `normal|compact`,
    "max-block-size": `<'max-width'>`,
    "max-height": `none|<length-percentage [0,∞]>|min-content|max-content|fit-content|fit-content( <length-percentage [0,∞]> )|<calc-size()>|<anchor-size()>|stretch|<-non-standard-size>`,
    "max-inline-size": `<'max-width'>`,
    "max-lines": `none|<integer>`,
    "max-width": `none|<length-percentage [0,∞]>|min-content|max-content|fit-content|fit-content( <length-percentage [0,∞]> )|<calc-size()>|<anchor-size()>|stretch|<-non-standard-size>`,
    "min-block-size": `<'min-width'>`,
    "min-height": `auto|<length-percentage [0,∞]>|min-content|max-content|fit-content|fit-content( <length-percentage [0,∞]> )|<calc-size()>|<anchor-size()>|stretch|<-non-standard-size>`,
    "min-inline-size": `<'min-width'>`,
    "min-width": `auto|<length-percentage [0,∞]>|min-content|max-content|fit-content|fit-content( <length-percentage [0,∞]> )|<calc-size()>|<anchor-size()>|stretch|<-non-standard-size>`,
    "mix-blend-mode": `<blend-mode>|plus-darker|plus-lighter`,
    "object-fit": `fill|contain|cover|none|scale-down`,
    "object-position": `<position>`,
    "object-view-box": `none|<basic-shape-rect>`,
    offset: `[<'offset-position'>? [<'offset-path'> [<'offset-distance'>||<'offset-rotate'>]?]?]! [/ <'offset-anchor'>]?`,
    "offset-anchor": `auto|<position>`,
    "offset-distance": `<length-percentage>`,
    "offset-path": `none|<offset-path>||<coord-box>`,
    "offset-position": `normal|auto|<position>`,
    "offset-rotate": `[auto|reverse]||<angle>`,
    opacity: `<opacity-value>`,
    order: `<integer>`,
    orphans: `<integer>`,
    outline: `<'outline-width'>||<'outline-style'>||<'outline-color'>`,
    "outline-color": `auto|<color>`,
    "outline-offset": `<length>`,
    "outline-style": `auto|<outline-line-style>`,
    "outline-width": `<line-width>`,
    overflow: `[visible|hidden|clip|scroll|auto]{1,2}|<-non-standard-overflow>`,
    "overflow-anchor": `auto|none`,
    "overflow-block": `visible|hidden|clip|scroll|auto|<-non-standard-overflow>`,
    "overflow-clip-box": `padding-box|content-box`,
    "overflow-clip-margin": `<visual-box>||<length [0,∞]>`,
    "overflow-inline": `visible|hidden|clip|scroll|auto|<-non-standard-overflow>`,
    "overflow-wrap": `normal|break-word|anywhere`,
    "overflow-x": `visible|hidden|clip|scroll|auto|<-non-standard-overflow>`,
    "overflow-y": `visible|hidden|clip|scroll|auto|<-non-standard-overflow>`,
    overlay: `none|auto`,
    "overscroll-behavior": `[contain|none|auto]{1,2}`,
    "overscroll-behavior-block": `contain|none|auto`,
    "overscroll-behavior-inline": `contain|none|auto`,
    "overscroll-behavior-x": `contain|none|auto`,
    "overscroll-behavior-y": `contain|none|auto`,
    padding: `<'padding-top'>{1,4}`,
    "padding-block": `<'padding-top'>{1,2}`,
    "padding-block-end": `<'padding-top'>`,
    "padding-block-start": `<'padding-top'>`,
    "padding-bottom": `<length-percentage [0,∞]>`,
    "padding-inline": `<'padding-top'>{1,2}`,
    "padding-inline-end": `<'padding-top'>`,
    "padding-inline-start": `<'padding-top'>`,
    "padding-left": `<length-percentage [0,∞]>`,
    "padding-right": `<length-percentage [0,∞]>`,
    "padding-top": `<length-percentage [0,∞]>`,
    page: `auto|<custom-ident>`,
    "page-break-after": `auto|always|avoid|left|right|recto|verso`,
    "page-break-before": `auto|always|avoid|left|right|recto|verso`,
    "page-break-inside": `auto|avoid`,
    "paint-order": `normal|[fill||stroke||markers]`,
    perspective: `none|<length>`,
    "perspective-origin": `<position>`,
    "place-content": `<'align-content'> <'justify-content'>?`,
    "place-items": `<'align-items'> <'justify-items'>?`,
    "place-self": `<'align-self'> <'justify-self'>?`,
    "pointer-events": `auto|none|visiblePainted|visibleFill|visibleStroke|visible|painted|fill|stroke|all|inherit`,
    position: `static|relative|absolute|sticky|fixed|-webkit-sticky`,
    "position-anchor": `auto|none|<anchor-name>`,
    "position-area": `none|<position-area>`,
    "position-try": `<'position-try-order'>? <'position-try-fallbacks'>`,
    "position-try-fallbacks": `none|[[<dashed-ident>||<try-tactic>]|<'position-area'>]#`,
    "position-try-order": `normal|<try-size>`,
    "position-visibility": `always|[anchors-valid||anchors-visible||no-overflow]`,
    "print-color-adjust": `economy|exact`,
    quotes: `none|auto|[<string> <string>]+`,
    r: `<length>|<percentage>`,
    "reading-flow": `normal|source-order|flex-visual|flex-flow|grid-rows|grid-columns|grid-order`,
    "reading-order": `<integer>`,
    resize: `none|both|horizontal|vertical|block|inline`,
    right: `auto|<length-percentage>|<anchor()>|<anchor-size()>`,
    rotate: `none|<angle>|[x|y|z|<number>{3}]&&<angle>`,
    "row-gap": `normal|<length-percentage>`,
    "ruby-align": `start|center|space-between|space-around`,
    "ruby-merge": `separate|collapse|auto`,
    "ruby-overhang": `auto|none`,
    "ruby-position": `[alternate||[over|under]]|inter-character`,
    rx: `<length>|<percentage>`,
    ry: `<length>|<percentage>`,
    scale: `none|[<number>|<percentage>]{1,3}`,
    "scroll-behavior": `auto|smooth`,
    "scroll-initial-target": `none|nearest`,
    "scroll-margin": `<length>{1,4}`,
    "scroll-margin-block": `<length>{1,2}`,
    "scroll-margin-block-end": `<length>`,
    "scroll-margin-block-start": `<length>`,
    "scroll-margin-bottom": `<length>`,
    "scroll-margin-inline": `<length>{1,2}`,
    "scroll-margin-inline-end": `<length>`,
    "scroll-margin-inline-start": `<length>`,
    "scroll-margin-left": `<length>`,
    "scroll-margin-right": `<length>`,
    "scroll-margin-top": `<length>`,
    "scroll-marker-group": `none|before|after`,
    "scroll-padding": `[auto|<length-percentage>]{1,4}`,
    "scroll-padding-block": `[auto|<length-percentage>]{1,2}`,
    "scroll-padding-block-end": `auto|<length-percentage>`,
    "scroll-padding-block-start": `auto|<length-percentage>`,
    "scroll-padding-bottom": `auto|<length-percentage>`,
    "scroll-padding-inline": `[auto|<length-percentage>]{1,2}`,
    "scroll-padding-inline-end": `auto|<length-percentage>`,
    "scroll-padding-inline-start": `auto|<length-percentage>`,
    "scroll-padding-left": `auto|<length-percentage>`,
    "scroll-padding-right": `auto|<length-percentage>`,
    "scroll-padding-top": `auto|<length-percentage>`,
    "scroll-snap-align": `[none|start|end|center]{1,2}`,
    "scroll-snap-coordinate": `none|<position>#`,
    "scroll-snap-destination": `<position>`,
    "scroll-snap-points-x": `none|repeat( <length-percentage> )`,
    "scroll-snap-points-y": `none|repeat( <length-percentage> )`,
    "scroll-snap-stop": `normal|always`,
    "scroll-snap-type": `none|[x|y|block|inline|both] [mandatory|proximity]?`,
    "scroll-snap-type-x": `none|mandatory|proximity`,
    "scroll-snap-type-y": `none|mandatory|proximity`,
    "scroll-target-group": `none|auto`,
    "scroll-timeline": `[<'scroll-timeline-name'> <'scroll-timeline-axis'>?]#`,
    "scroll-timeline-axis": `[block|inline|x|y]#`,
    "scroll-timeline-name": `[none|<dashed-ident>]#`,
    "scrollbar-color": `auto|<color>{2}`,
    "scrollbar-gutter": `auto|stable&&both-edges?`,
    "scrollbar-width": `auto|thin|none`,
    "shape-image-threshold": `<opacity-value>`,
    "shape-margin": `<length-percentage>`,
    "shape-outside": `none|[<shape-box>||<basic-shape>]|<image>`,
    "shape-rendering": `auto|optimizeSpeed|crispEdges|geometricPrecision`,
    "speak-as": `normal|spell-out||digits||[literal-punctuation|no-punctuation]`,
    "stop-color": `<'color'>`,
    "stop-opacity": `<'opacity'>`,
    stroke: `<paint>`,
    "stroke-color": `<color>`,
    "stroke-dasharray": `none|[<svg-length>+]#`,
    "stroke-dashoffset": `<svg-length>`,
    "stroke-linecap": `butt|round|square`,
    "stroke-linejoin": `miter|round|bevel`,
    "stroke-miterlimit": `<number-one-or-greater>`,
    "stroke-opacity": `<'opacity'>`,
    "stroke-width": `<svg-length>`,
    "tab-size": `<integer>|<length>`,
    "table-layout": `auto|fixed`,
    "text-align": `start|end|left|right|center|justify|match-parent`,
    "text-align-last": `auto|start|end|left|right|center|justify`,
    "text-anchor": `start|middle|end`,
    "text-autospace": `normal|<autospace>|auto`,
    "text-box": `normal|<'text-box-trim'>||<'text-box-edge'>`,
    "text-box-edge": `auto|<text-edge>`,
    "text-box-trim": `none|trim-start|trim-end|trim-both`,
    "text-combine-upright": `none|all|[digits <integer>?]`,
    "text-decoration": `<'text-decoration-line'>||<'text-decoration-style'>||<'text-decoration-color'>||<'text-decoration-thickness'>`,
    "text-decoration-color": `<color>`,
    "text-decoration-inset": `<length>{1,2}|auto`,
    "text-decoration-line": `none|[underline||overline||line-through||blink]|spelling-error|grammar-error`,
    "text-decoration-skip": `none|[objects||[spaces|[leading-spaces||trailing-spaces]]||edges||box-decoration]`,
    "text-decoration-skip-ink": `auto|all|none`,
    "text-decoration-style": `solid|double|dotted|dashed|wavy`,
    "text-decoration-thickness": `auto|from-font|<length>|<percentage>`,
    "text-emphasis": `<'text-emphasis-style'>||<'text-emphasis-color'>`,
    "text-emphasis-color": `<color>`,
    "text-emphasis-position": `auto|[over|under]&&[right|left]?`,
    "text-emphasis-style": `none|[[filled|open]||[dot|circle|double-circle|triangle|sesame]]|<string>`,
    "text-indent": `<length-percentage>&&hanging?&&each-line?`,
    "text-justify": `auto|inter-character|inter-word|none`,
    "text-orientation": `mixed|upright|sideways`,
    "text-overflow": `[clip|ellipsis|<string>]{1,2}`,
    "text-rendering": `auto|optimizeSpeed|optimizeLegibility|geometricPrecision`,
    "text-shadow": `none|<shadow-t>#`,
    "text-size-adjust": `none|auto|<percentage>`,
    "text-spacing-trim": `space-all|normal|space-first|trim-start`,
    "text-transform": `none|[capitalize|uppercase|lowercase]||full-width||full-size-kana|math-auto`,
    "text-underline-offset": `auto|<length>|<percentage>`,
    "text-underline-position": `auto|from-font|[under||[left|right]]`,
    "text-wrap": `<'text-wrap-mode'>||<'text-wrap-style'>`,
    "text-wrap-mode": `wrap|nowrap`,
    "text-wrap-style": `auto|balance|stable|pretty`,
    "timeline-scope": `none|<dashed-ident>#`,
    "timeline-trigger": `none|[<'timeline-trigger-name'> <'timeline-trigger-source'> <'timeline-trigger-range'> ['/' <'timeline-trigger-exit-range'>]?]#`,
    "timeline-trigger-name": `none|<dashed-ident>#`,
    "timeline-trigger-exit-range": `[<'timeline-trigger-exit-range-start'> <'timeline-trigger-exit-range-end'>?]#`,
    "timeline-trigger-exit-range-end": `[auto|normal|<length-percentage>|<timeline-range-name> <length-percentage>?]#`,
    "timeline-trigger-exit-range-start": `[auto|normal|<length-percentage>|<timeline-range-name> <length-percentage>?]#`,
    "timeline-trigger-range": `[<'timeline-trigger-range-start'> <'timeline-trigger-range-end'>?]#`,
    "timeline-trigger-range-end": `[normal|<length-percentage>|<timeline-range-name> <length-percentage>?]#`,
    "timeline-trigger-range-start": `[normal|<length-percentage>|<timeline-range-name> <length-percentage>?]#`,
    "timeline-trigger-source": `<single-animation-timeline>#`,
    top: `auto|<length-percentage>|<anchor()>|<anchor-size()>`,
    "touch-action": `auto|none|[[pan-x|pan-left|pan-right]||[pan-y|pan-up|pan-down]||pinch-zoom]|manipulation`,
    transform: `none|<transform-list>`,
    "transform-box": `content-box|border-box|fill-box|stroke-box|view-box`,
    "transform-origin": `[<length-percentage>|left|center|right|top|bottom]|[[<length-percentage>|left|center|right]&&[<length-percentage>|top|center|bottom]] <length>?`,
    "transform-style": `flat|preserve-3d`,
    transition: `<single-transition>#`,
    "transition-behavior": `<transition-behavior-value>#`,
    "transition-delay": `<time>#`,
    "transition-duration": `<time>#`,
    "transition-property": `none|<single-transition-property>#`,
    "transition-timing-function": `<easing-function>#`,
    translate: `none|<length-percentage> [<length-percentage> <length>?]?`,
    "trigger-scope": `none|all|<dashed-ident>#`,
    "unicode-bidi": `normal|embed|isolate|bidi-override|isolate-override|plaintext|-moz-isolate|-moz-isolate-override|-moz-plaintext|-webkit-isolate|-webkit-isolate-override|-webkit-plaintext`,
    "user-select": `auto|text|none|all`,
    "vector-effect": `none|non-scaling-stroke|non-scaling-size|non-rotation|fixed-position`,
    "vertical-align": `baseline|sub|super|text-top|text-bottom|middle|top|bottom|<percentage>|<length>`,
    "view-timeline": `[<'view-timeline-name'> [<'view-timeline-axis'>||<'view-timeline-inset'>]?]#`,
    "view-timeline-axis": `[block|inline|x|y]#`,
    "view-timeline-inset": `[[auto|<length-percentage>]{1,2}]#`,
    "view-timeline-name": `[none|<dashed-ident>]#`,
    "view-transition-class": `none|<custom-ident>+`,
    "view-transition-name": `none|<custom-ident>|match-element`,
    visibility: `visible|hidden|collapse`,
    "white-space": `normal|pre|pre-wrap|pre-line|<'white-space-collapse'>||<'text-wrap-mode'>`,
    "white-space-collapse": `collapse|preserve|preserve-breaks|preserve-spaces|break-spaces`,
    widows: `<integer>`,
    width: `auto|<length-percentage [0,∞]>|min-content|max-content|fit-content|fit-content( <length-percentage [0,∞]> )|<calc-size()>|<anchor-size()>|stretch|<-non-standard-size>`,
    "will-change": `auto|<animateable-feature>#`,
    "word-break": `normal|break-all|keep-all|break-word|auto-phrase`,
    "word-spacing": `normal|<length>`,
    "word-wrap": `normal|break-word`,
    "writing-mode": `horizontal-tb|vertical-rl|vertical-lr|sideways-rl|sideways-lr|<svg-writing-mode>`,
    x: `<length>|<percentage>`,
    y: `<length>|<percentage>`,
    "z-index": `auto|<integer>`,
    zoom: `normal|reset|<number [0,∞]>||<percentage [0,∞]>`,
    "-moz-background-clip": `padding|border`,
    "-moz-border-radius-bottomleft": `<'border-bottom-left-radius'>`,
    "-moz-border-radius-bottomright": `<'border-bottom-right-radius'>`,
    "-moz-border-radius-topleft": `<'border-top-left-radius'>`,
    "-moz-border-radius-topright": `<'border-bottom-right-radius'>`,
    "-moz-control-character-visibility": `visible|hidden`,
    "-moz-osx-font-smoothing": `auto|grayscale`,
    "-moz-user-select": `none|text|all|-moz-none`,
    "-ms-flex-align": `start|end|center|baseline|stretch`,
    "-ms-flex-item-align": `auto|start|end|center|baseline|stretch`,
    "-ms-flex-line-pack": `start|end|center|justify|distribute|stretch`,
    "-ms-flex-negative": `<'flex-shrink'>`,
    "-ms-flex-pack": `start|end|center|justify|distribute`,
    "-ms-flex-order": `<integer>`,
    "-ms-flex-positive": `<'flex-grow'>`,
    "-ms-flex-preferred-size": `<'flex-basis'>`,
    "-ms-interpolation-mode": `nearest-neighbor|bicubic`,
    "-ms-grid-column-align": `start|end|center|stretch`,
    "-ms-grid-row-align": `start|end|center|stretch`,
    "-ms-hyphenate-limit-last": `none|always|column|page|spread`,
    "-webkit-background-clip": `[<visual-box>|border|padding|content|text]#`,
    "-webkit-column-break-after": `always|auto|avoid`,
    "-webkit-column-break-before": `always|auto|avoid`,
    "-webkit-column-break-inside": `always|auto|avoid`,
    "-webkit-font-smoothing": `auto|none|antialiased|subpixel-antialiased`,
    "-webkit-mask-box-image": `[<url>|<gradient>|none] [<length-percentage>{4} <-webkit-mask-box-repeat>{2}]?`,
    "-webkit-print-color-adjust": `economy|exact`,
    "-webkit-text-security": `none|circle|disc|square`,
    "-webkit-user-drag": `none|element|auto`,
    behavior: `<url>+`,
    cue: `<'cue-before'> <'cue-after'>?`,
    "cue-after": `<url> <decibel>?|none`,
    "cue-before": `<url> <decibel>?|none`,
    "glyph-orientation-horizontal": `<angle>`,
    "glyph-orientation-vertical": `<angle>`,
    kerning: `auto|<svg-length>`,
    pause: `<'pause-before'> <'pause-after'>?`,
    "pause-after": `<time>|none|x-weak|weak|medium|strong|x-strong`,
    "pause-before": `<time>|none|x-weak|weak|medium|strong|x-strong`,
    "position-try-options": `<'position-try-fallbacks'>`,
    rest: `<'rest-before'> <'rest-after'>?`,
    "rest-after": `<time>|none|x-weak|weak|medium|strong|x-strong`,
    "rest-before": `<time>|none|x-weak|weak|medium|strong|x-strong`,
    speak: `auto|never|always`,
    "voice-balance": `<number>|left|center|right|leftwards|rightwards`,
    "voice-duration": `auto|<time>`,
    "voice-family": `[[<family-name>|<generic-voice>] ,]* [<family-name>|<generic-voice>]|preserve`,
    "voice-pitch": `<frequency>&&absolute|[[x-low|low|medium|high|x-high]||[<frequency>|<semitones>|<percentage>]]`,
    "voice-range": `<frequency>&&absolute|[[x-low|low|medium|high|x-high]||[<frequency>|<semitones>|<percentage>]]`,
    "voice-rate": `[normal|x-slow|slow|medium|fast|x-fast]||<percentage>`,
    "voice-stress": `normal|strong|moderate|none|reduced`,
    "voice-volume": `silent|[[x-soft|soft|medium|loud|x-loud]||<decibel>]`,
    "white-space-trim": `none|discard-before||discard-after||discard-inner`
  },
  atrules: {
    charset: {
      prelude: `<string>`,
      descriptors: null
    },
    "counter-style": {
      prelude: `<counter-style-name>`,
      descriptors: {
        "additive-symbols": `[<integer [0,∞]>&&<symbol>]#`,
        fallback: `<counter-style-name>`,
        negative: `<symbol> <symbol>?`,
        pad: `<integer [0,∞]>&&<symbol>`,
        prefix: `<symbol>`,
        range: `[[<integer>|infinite]{2}]#|auto`,
        "speak-as": `auto|bullets|numbers|words|spell-out|<counter-style-name>`,
        suffix: `<symbol>`,
        symbols: `<symbol>+`,
        system: `cyclic|numeric|alphabetic|symbolic|additive|[fixed <integer>?]|[extends <counter-style-name>]`
      }
    },
    container: {
      prelude: `[<container-name>]? <container-condition>`,
      descriptors: null
    },
    document: {
      prelude: `[<url>|url-prefix( <string> )|domain( <string> )|media-document( <string> )|regexp( <string> )]#`,
      descriptors: null
    },
    "font-face": {
      prelude: null,
      descriptors: {
        "ascent-override": `normal|<percentage>`,
        "descent-override": `normal|<percentage>`,
        "font-display": `auto|block|swap|fallback|optional`,
        "font-family": `<family-name>`,
        "font-feature-settings": `normal|<feature-tag-value>#`,
        "font-stretch": `<font-stretch-absolute>{1,2}`,
        "font-style": `normal|italic|oblique <angle>{0,2}`,
        "font-variation-settings": `normal|[<string> <number>]#`,
        "font-weight": `<font-weight-absolute>{1,2}`,
        "line-gap-override": `normal|<percentage>`,
        "size-adjust": `<percentage>`,
        src: `[<url> [format( <string># )]?|local( <family-name> )]#`,
        "unicode-range": `<urange>#`
      }
    },
    "font-feature-values": {
      prelude: `<family-name>#`,
      descriptors: null
    },
    "font-palette-values": {
      prelude: `<dashed-ident>`,
      descriptors: {
        "base-palette": `light|dark|<integer [0,∞]>`,
        "font-family": `<family-name>#`,
        "override-colors": `[<integer [0,∞]> <color>]#`
      }
    },
    import: {
      prelude: `[<string>|<url>] [layer|layer( <layer-name> )]? [supports( [<supports-condition>|<declaration>] )]? <media-query-list>?`,
      descriptors: null
    },
    keyframes: {
      prelude: `<keyframes-name>`,
      descriptors: null
    },
    layer: {
      prelude: `[<layer-name>#|<layer-name>?]`,
      descriptors: null
    },
    media: {
      prelude: `<media-query-list>`,
      descriptors: null
    },
    namespace: {
      prelude: `<namespace-prefix>? [<string>|<url>]`,
      descriptors: null
    },
    page: {
      prelude: `<page-selector-list>`,
      descriptors: {
        bleed: `auto|<length>`,
        marks: `none|[crop||cross]`,
        "page-orientation": `upright|rotate-left|rotate-right`,
        size: `<length [0,∞]>{1,2}|auto|[<page-size>||[portrait|landscape]]`
      }
    },
    "position-try": {
      prelude: `<dashed-ident>`,
      descriptors: {
        top: `<'top'>`,
        left: `<'left'>`,
        bottom: `<'bottom'>`,
        right: `<'right'>`,
        "inset-block-start": `<'inset-block-start'>`,
        "inset-block-end": `<'inset-block-end'>`,
        "inset-inline-start": `<'inset-inline-start'>`,
        "inset-inline-end": `<'inset-inline-end'>`,
        "inset-block": `<'inset-block'>`,
        "inset-inline": `<'inset-inline'>`,
        inset: `<'inset'>`,
        "margin-top": `<'margin-top'>`,
        "margin-left": `<'margin-left'>`,
        "margin-bottom": `<'margin-bottom'>`,
        "margin-right": `<'margin-right'>`,
        "margin-block-start": `<'margin-block-start'>`,
        "margin-block-end": `<'margin-block-end'>`,
        "margin-inline-start": `<'margin-inline-start'>`,
        "margin-inline-end": `<'margin-inline-end'>`,
        margin: `<'margin'>`,
        "margin-block": `<'margin-block'>`,
        "margin-inline": `<'margin-inline'>`,
        width: `<'width'>`,
        height: `<'height'>`,
        "min-width": `<'min-width'>`,
        "min-height": `<'min-height'>`,
        "max-width": `<'max-width'>`,
        "max-height": `<'max-height'>`,
        "block-size": `<'block-size'>`,
        "inline-size": `<'inline-size'>`,
        "min-block-size": `<'min-block-size'>`,
        "min-inline-size": `<'min-inline-size'>`,
        "max-block-size": `<'max-block-size'>`,
        "max-inline-size": `<'max-inline-size'>`,
        "align-self": `<'align-self'>|anchor-center`,
        "justify-self": `<'justify-self'>|anchor-center`
      }
    },
    property: {
      prelude: `<custom-property-name>`,
      descriptors: {
        inherits: `true|false`,
        "initial-value": `<declaration-value>?`,
        syntax: `<string>`
      }
    },
    scope: {
      prelude: `[( <scope-start> )]? [to ( <scope-end> )]?`,
      descriptors: null
    },
    "starting-style": {
      prelude: null,
      descriptors: null
    },
    supports: {
      prelude: `<supports-condition>`,
      descriptors: null
    },
    "view-transition": {
      prelude: null,
      descriptors: {
        navigation: `auto|none`,
        types: `none|<custom-ident>+`
      }
    },
    "font-features-values": {
      prelude: `[<string>|<custom-ident>]+`,
      descriptors: {
        "font-display": `auto|block|swap|fallback|optional`
      }
    }
  }
};
var Q1e = defineExports({
  generate: () => i0e,
  name: () => t0e,
  parse: () => r0e,
  structure: () => n0e
});
var J0 = 43;
var Y0 = 45;
var X0 = 110;
var Z0 = true;
var $1e = false;
function Q0(e, t) {
  let n = this.tokenStart + e,
    r = this.charCodeAt(n);
  for ((r === J0 || r === Y0) && (t && this.error(`Number sign is not allowed`), n++); n < this.tokenEnd; n++) L1(this.charCodeAt(n)) || this.error(`Integer is expected`, n);
}

function $0(e) {
  return Q0.call(this, 0, e);
}

function ev(e, t) {
  if (!this.cmpChar(this.tokenStart + e, t)) {
    let n = ``;
    switch (t) {
      case X0:
        n = `N is expected`;
        break;
      case Y0:
        n = `HyphenMinus is expected`;
    }
    this.error(n, this.tokenStart + e);
  }
}

function e0e() {
  let e = 0,
    t = 0,
    n = this.tokenType;
  for (; n === 13 || n === 25;) n = this.lookupType(++e);
  if (n !== 10) {
    if (this.isDelim(J0, e) || this.isDelim(Y0, e)) {
      t = this.isDelim(J0, e) ? J0 : Y0;
      do n = this.lookupType(++e); while (n === 13 || n === 25);
      n !== 10 && (this.skip(e), $0.call(this, Z0));
    } else return null;
  }
  return e > 0 && this.skip(e), t === 0 && (n = this.charCodeAt(this.tokenStart), n !== J0 && n !== Y0 && this.error(`Number sign is expected`)), $0.call(this, t !== 0), t === Y0 ? `-` + this.consume(10) : this.consume(10);
}

var t0e = `AnPlusB`;
var n0e = {
  a: [String, null],
  b: [String, null]
};
function r0e() {
  let e = this.tokenStart,
    t = null,
    n = null;
  if (this.tokenType === 10) $0.call(this, $1e), n = this.consume(10);else if (this.tokenType === 1 && this.cmpChar(this.tokenStart, Y0)) switch (t = `-1`, ev.call(this, 1, X0), this.tokenEnd - this.tokenStart) {
    case 2:
      this.next(), n = e0e.call(this);
      break;
    case 3:
      ev.call(this, 2, Y0), this.next(), this.skipSC(), $0.call(this, Z0), n = `-` + this.consume(10);
      break;
    default:
      ev.call(this, 2, Y0), Q0.call(this, 3, Z0), this.next(), n = this.substrToCursor(e + 2);
  } else if (this.tokenType === 1 || this.isDelim(J0) && this.lookupType(1) === 1) {
    let r = 0;
    switch (t = `1`, this.isDelim(J0) && (r = 1, this.next()), ev.call(this, 0, X0), this.tokenEnd - this.tokenStart) {
      case 1:
        this.next(), n = e0e.call(this);
        break;
      case 2:
        ev.call(this, 1, Y0), this.next(), this.skipSC(), $0.call(this, Z0), n = `-` + this.consume(10);
        break;
      default:
        ev.call(this, 1, Y0), Q0.call(this, 2, Z0), this.next(), n = this.substrToCursor(e + r + 1);
    }
  } else if (this.tokenType === 12) {
    let r = this.charCodeAt(this.tokenStart),
      i = r === J0 || r === Y0,
      a = this.tokenStart + i;
    for (; a < this.tokenEnd && L1(this.charCodeAt(a)); a++);
    a === this.tokenStart + i && this.error(`Integer is expected`, this.tokenStart + i), ev.call(this, a - this.tokenStart, X0), t = this.substring(e, a), a + 1 === this.tokenEnd ? (this.next(), n = e0e.call(this)) : (ev.call(this, a - this.tokenStart + 1, Y0), a + 2 === this.tokenEnd ? (this.next(), this.skipSC(), $0.call(this, Z0), n = `-` + this.consume(10)) : (Q0.call(this, a - this.tokenStart + 2, Z0), this.next(), n = this.substrToCursor(a + 1)));
  } else this.error();
  return t !== null && t.charCodeAt(0) === J0 && (t = t.substr(1)), n !== null && n.charCodeAt(0) === J0 && (n = n.substr(1)), {
    type: `AnPlusB`,
    loc: this.getLocation(e, this.tokenStart),
    a: t,
    b: n
  };
}

function i0e(e) {
  if (e.a) {
    let t = e.a === `+1` && `n` || e.a === `1` && `n` || e.a === `-1` && `-n` || e.a + `n`;
    if (e.b) {
      let n = e.b[0] === `-` || e.b[0] === `+` ? e.b : `+` + e.b;
      this.tokenize(t + n);
    } else this.tokenize(t);
  } else this.tokenize(e.b);
}

var a0e = defineExports({
  generate: () => f0e,
  name: () => c0e,
  parse: () => d0e,
  structure: () => u0e,
  walkContext: () => l0e
});
function o0e() {
  return this.Raw(this.consumeUntilLeftCurlyBracketOrSemicolon, true);
}

function s0e() {
  for (let e = 1, t; t = this.lookupType(e); e++) {
    if (t === 24) return true;
    if (t === 23 || t === 3) return false;
  }
  return false;
}

var c0e = `Atrule`;
var l0e = `atrule`;
var u0e = {
  name: String,
  prelude: [`AtrulePrelude`, `Raw`, null],
  block: [`Block`, null]
};
function d0e(e = false) {
  let t = this.tokenStart,
    n,
    r,
    i = null,
    a = null;
  switch (this.eat(3), n = this.substrToCursor(t + 1), r = n.toLowerCase(), this.skipSC(), this.eof === false && this.tokenType !== 23 && this.tokenType !== 17 && (i = this.parseAtrulePrelude ? this.parseWithFallback(this.AtrulePrelude.bind(this, n, e), o0e) : o0e.call(this, this.tokenIndex), this.skipSC()), this.tokenType) {
    case 17:
      this.next();
      break;
    case 23:
      a = hasOwnProperty.call(this.atrule, r) && typeof this.atrule[r].block == `function` ? this.atrule[r].block.call(this, e) : this.Block(s0e.call(this));
  }
  return {
    type: `Atrule`,
    loc: this.getLocation(t, this.tokenStart),
    name: n,
    prelude: i,
    block: a
  };
}

function f0e(e) {
  this.token(3, `@` + e.name), e.prelude !== null && this.node(e.prelude), e.block ? this.node(e.block) : this.token(17, `;`);
}

var p0e = defineExports({
  generate: () => v0e,
  name: () => m0e,
  parse: () => _0e,
  structure: () => g0e,
  walkContext: () => h0e
});
var m0e = `AtrulePrelude`;
var h0e = `atrulePrelude`;
var g0e = {
  children: [[]]
};
function _0e(e) {
  let t = null;
  return e !== null && (e = e.toLowerCase()), this.skipSC(), t = hasOwnProperty.call(this.atrule, e) && typeof this.atrule[e].prelude == `function` ? this.atrule[e].prelude.call(this) : this.readSequence(this.scope.AtrulePrelude), this.skipSC(), this.eof !== true && this.tokenType !== 23 && this.tokenType !== 17 && this.error(`Semicolon or block is expected`), {
    type: `AtrulePrelude`,
    loc: this.getLocationFromList(t),
    children: t
  };
}

function v0e(e) {
  this.children(e);
}

var y0e = defineExports({
  generate: () => A0e,
  name: () => D0e,
  parse: () => k0e,
  structure: () => O0e
});
var b0e = 36;
var x0e = 42;
var tv = 61;
var S0e = 94;
var C0e = 124;
var w0e = 126;
function T0e() {
  this.eof && this.error(`Unexpected end of input`);
  let e = this.tokenStart,
    t = false;
  return this.isDelim(x0e) ? (t = true, this.next()) : this.isDelim(C0e) || this.eat(1), this.isDelim(C0e) ? this.charCodeAt(this.tokenStart + 1) === tv ? t && this.error(`Identifier is expected`, this.tokenEnd) : (this.next(), this.eat(1)) : t && this.error(`Vertical line is expected`), {
    type: `Identifier`,
    loc: this.getLocation(e, this.tokenStart),
    name: this.substrToCursor(e)
  };
}

function E0e() {
  let e = this.tokenStart,
    t = this.charCodeAt(e);
  return t !== tv && t !== w0e && t !== S0e && t !== b0e && t !== x0e && t !== C0e && this.error(`Attribute selector (=, ~=, ^=, $=, *=, |=) is expected`), this.next(), t !== tv && (this.isDelim(tv) || this.error(`Equal sign is expected`), this.next()), this.substrToCursor(e);
}

var D0e = `AttributeSelector`;
var O0e = {
  name: `Identifier`,
  matcher: [String, null],
  value: [`String`, `Identifier`, null],
  flags: [String, null]
};
function k0e() {
  let e = this.tokenStart,
    t,
    n = null,
    r = null,
    i = null;
  return this.eat(19), this.skipSC(), t = T0e.call(this), this.skipSC(), this.tokenType !== 20 && (this.tokenType !== 1 && (n = E0e.call(this), this.skipSC(), r = this.tokenType === 5 ? this.String() : this.Identifier(), this.skipSC()), this.tokenType === 1 && (i = this.consume(1), this.skipSC())), this.eat(20), {
    type: `AttributeSelector`,
    loc: this.getLocation(e, this.tokenStart),
    name: t,
    matcher: n,
    value: r,
    flags: i
  };
}

function A0e(e) {
  this.token(9, `[`), this.node(e.name), e.matcher !== null && (this.tokenize(e.matcher), this.node(e.value)), e.flags !== null && this.token(1, e.flags), this.token(9, `]`);
}

var j0e = defineExports({
  generate: () => V0e,
  name: () => L0e,
  parse: () => B0e,
  structure: () => z0e,
  walkContext: () => R0e
});
var M0e = 38;
function N0e() {
  return this.Raw(null, true);
}

function P0e() {
  return this.parseWithFallback(this.Rule, N0e);
}

function F0e() {
  return this.Raw(this.consumeUntilSemicolonIncluded, true);
}

function I0e() {
  if (this.tokenType === 17) return F0e.call(this, this.tokenIndex);
  let e = this.parseWithFallback(this.Declaration, F0e);
  return this.tokenType === 17 && this.next(), e;
}

var L0e = `Block`;
var R0e = `block`;
var z0e = {
  children: [[`Atrule`, `Rule`, `Declaration`]]
};
function B0e(e) {
  let t = e ? I0e : P0e,
    n = this.tokenStart,
    r = this.createList();
  this.eat(23);
  e: for (; !this.eof;) switch (this.tokenType) {
    case 24:
      break e;
    case 13:
    case 25:
      this.next();
      break;
    case 3:
      r.push(this.parseWithFallback(this.Atrule.bind(this, e), N0e));
      break;
    default:
      e && this.isDelim(M0e) ? r.push(P0e.call(this)) : r.push(t.call(this));
  }
  return this.eof || this.eat(24), {
    type: `Block`,
    loc: this.getLocation(n, this.tokenStart),
    children: r
  };
}

function V0e(e) {
  this.token(23, `{`), this.children(e, e => {
    e.type === `Declaration` && this.token(17, `;`);
  }), this.token(24, `}`);
}

var H0e = defineExports({
  generate: () => K0e,
  name: () => U0e,
  parse: () => G0e,
  structure: () => W0e
});
var U0e = `Brackets`;
var W0e = {
  children: [[]]
};
function G0e(e, t) {
  let n = this.tokenStart,
    r = null;
  return this.eat(19), r = e.call(this, t), this.eof || this.eat(20), {
    type: `Brackets`,
    loc: this.getLocation(n, this.tokenStart),
    children: r
  };
}

function K0e(e) {
  this.token(9, `[`), this.children(e), this.token(9, `]`);
}

var q0e = defineExports({
  generate: () => X0e,
  name: () => `CDC`,
  parse: () => Y0e,
  structure: () => J0e
});
var J0e = [];
function Y0e() {
  let e = this.tokenStart;
  return this.eat(15), {
    type: `CDC`,
    loc: this.getLocation(e, this.tokenStart)
  };
}

function X0e() {
  this.token(15, `-->`);
}

var Z0e = defineExports({
  generate: () => eve,
  name: () => `CDO`,
  parse: () => $0e,
  structure: () => Q0e
});
var Q0e = [];
function $0e() {
  let e = this.tokenStart;
  return this.eat(14), {
    type: `CDO`,
    loc: this.getLocation(e, this.tokenStart)
  };
}

function eve() {
  this.token(14, `<!--`);
}

var tve = defineExports({
  generate: () => ove,
  name: () => rve,
  parse: () => ave,
  structure: () => ive
});
var nve = 46;
var rve = `ClassSelector`;
var ive = {
  name: String
};
function ave() {
  return this.eatDelim(nve), {
    type: `ClassSelector`,
    loc: this.getLocation(this.tokenStart - 1, this.tokenEnd),
    name: this.consume(1)
  };
}

function ove(e) {
  this.token(9, `.`), this.token(1, e.name);
}

var sve = defineExports({
  generate: () => hve,
  name: () => fve,
  parse: () => mve,
  structure: () => pve
});
var cve = 43;
var lve = 47;
var uve = 62;
var dve = 126;
var fve = `Combinator`;
var pve = {
  name: String
};
function mve() {
  let e = this.tokenStart,
    t;
  switch (this.tokenType) {
    case 13:
      t = ` `;
      break;
    case 9:
      switch (this.charCodeAt(this.tokenStart)) {
        case uve:
        case cve:
        case dve:
          this.next();
          break;
        case lve:
          this.next(), this.eatIdent(`deep`), this.eatDelim(lve);
          break;
        default:
          this.error(`Combinator is expected`);
      }
      t = this.substrToCursor(e);
  }
  return {
    type: `Combinator`,
    loc: this.getLocation(e, this.tokenStart),
    name: t
  };
}

function hve(e) {
  this.tokenize(e.name);
}

var gve = defineExports({
  generate: () => Sve,
  name: () => yve,
  parse: () => xve,
  structure: () => bve
});
var _ve = 42;
var vve = 47;
var yve = `Comment`;
var bve = {
  value: String
};
function xve() {
  let e = this.tokenStart,
    t = this.tokenEnd;
  return this.eat(25), t - e + 2 >= 2 && this.charCodeAt(t - 2) === _ve && this.charCodeAt(t - 1) === vve && (t -= 2), {
    type: `Comment`,
    loc: this.getLocation(e, this.tokenStart),
    value: this.substring(e + 2, t)
  };
}

function Sve(e) {
  this.token(25, `/*` + e.value + `*/`);
}

var Cve = defineExports({
  generate: () => Ave,
  name: () => Tve,
  parse: () => kve,
  structure: () => Eve
});
var wve = new Set([16, 22, 0]);
var Tve = `Condition`;
var Eve = {
  kind: String,
  children: [[`Identifier`, `Feature`, `FeatureFunction`, `FeatureRange`, `SupportsDeclaration`]]
};
function Dve(e) {
  return this.lookupTypeNonSC(1) === 1 && wve.has(this.lookupTypeNonSC(2)) ? this.Feature(e) : this.FeatureRange(e);
}

var Ove = {
  media: Dve,
  container: Dve,
  supports() {
    return this.SupportsDeclaration();
  }
};
function kve(e = `media`) {
  let t = this.createList();
  e: for (; !this.eof;) switch (this.tokenType) {
    case 25:
    case 13:
      this.next();
      continue;
    case 1:
      t.push(this.Identifier());
      break;
    case 21:
      {
        let n = this.parseWithFallback(() => Ove[e].call(this, e), () => null);
        n ||= this.parseWithFallback(() => {
          this.eat(21);
          let t = this.Condition(e);
          return this.eat(22), t;
        }, () => this.GeneralEnclosed(e)), t.push(n);
        break;
      }
    case 2:
      {
        let n = this.parseWithFallback(() => this.FeatureFunction(e), () => null);
        n ||= this.GeneralEnclosed(e), t.push(n);
        break;
      }
    default:
      break e;
  }
  return t.isEmpty && this.error(`Condition is expected`), {
    type: `Condition`,
    loc: this.getLocationFromList(t),
    kind: e,
    children: t
  };
}

function Ave(e) {
  e.children.forEach(e => {
    e.type === `Condition` ? (this.token(21, `(`), this.node(e), this.token(22, `)`)) : this.node(e);
  });
}

var jve = defineExports({
  generate: () => Kve,
  name: () => Hve,
  parse: () => Gve,
  structure: () => Wve,
  walkContext: () => Uve
});
var Mve = 33;
var Nve = 35;
var Pve = 36;
var Fve = 38;
var Ive = 42;
var Lve = 43;
var Rve = 47;
function zve() {
  return this.Raw(this.consumeUntilExclamationMarkOrSemicolon, true);
}

function Bve() {
  return this.Raw(this.consumeUntilExclamationMarkOrSemicolon, false);
}

function Vve() {
  let e = this.tokenIndex,
    t = this.Value();
  return t.type !== `Raw` && this.eof === false && this.tokenType !== 17 && this.isDelim(Mve) === false && this.isBalanceEdge(e) === false && this.error(), t;
}

var Hve = `Declaration`;
var Uve = `declaration`;
var Wve = {
  important: [Boolean, String],
  property: String,
  value: [`Value`, `Raw`]
};
function Gve() {
  let e = this.tokenStart,
    t = this.tokenIndex,
    n = qve.call(this),
    r = oge(n),
    i = r ? this.parseCustomProperty : this.parseValue,
    a = r ? Bve : zve,
    o = false,
    s;
  this.skipSC(), this.eat(16);
  let c = this.tokenIndex;
  if (r || this.skipSC(), s = i ? this.parseWithFallback(Vve, a) : a.call(this, this.tokenIndex), r && s.type === `Value` && s.children.isEmpty) {
    for (let e = c - this.tokenIndex; e <= 0; e++) if (this.lookupType(e) === 13) {
      s.children.appendData({
        type: `WhiteSpace`,
        loc: null,
        value: ` `
      });
      break;
    }
  }
  return this.isDelim(Mve) && (o = Jve.call(this), this.skipSC()), this.eof === false && this.tokenType !== 17 && this.isBalanceEdge(t) === false && this.error(), {
    type: `Declaration`,
    loc: this.getLocation(e, this.tokenStart),
    important: o,
    property: n,
    value: s
  };
}

function Kve(e) {
  this.token(1, e.property), this.token(16, `:`), this.node(e.value), e.important && (this.token(9, `!`), this.token(1, e.important === true ? `important` : e.important));
}

function qve() {
  let e = this.tokenStart;
  if (this.tokenType === 9) switch (this.charCodeAt(this.tokenStart)) {
    case Ive:
    case Pve:
    case Lve:
    case Nve:
    case Fve:
      this.next();
      break;
    case Rve:
      this.next(), this.isDelim(Rve) && this.next();
  }
  return this.tokenType === 4 ? this.eat(4) : this.eat(1), this.substrToCursor(e);
}

function Jve() {
  this.eat(9), this.skipSC();
  let e = this.consume(1);
  return e === `important` || e;
}

var Yve = defineExports({
  generate: () => tye,
  name: () => Qve,
  parse: () => eye,
  structure: () => $ve
});
var Xve = 38;
function Zve() {
  return this.Raw(this.consumeUntilSemicolonIncluded, true);
}

var Qve = `DeclarationList`;
var $ve = {
  children: [[`Declaration`, `Atrule`, `Rule`]]
};
function eye() {
  let e = this.createList();
  for (; !this.eof;) switch (this.tokenType) {
    case 13:
    case 25:
    case 17:
      this.next();
      break;
    case 3:
      e.push(this.parseWithFallback(this.Atrule.bind(this, true), Zve));
      break;
    default:
      this.isDelim(Xve) ? e.push(this.parseWithFallback(this.Rule, Zve)) : e.push(this.parseWithFallback(this.Declaration, Zve));
  }
  return {
    type: `DeclarationList`,
    loc: this.getLocationFromList(e),
    children: e
  };
}

function tye(e) {
  this.children(e, e => {
    e.type === `Declaration` && this.token(17, `;`);
  });
}

var nye = defineExports({
  generate: () => oye,
  name: () => rye,
  parse: () => aye,
  structure: () => iye
});
var rye = `Dimension`;
var iye = {
  value: String,
  unit: String
};
function aye() {
  let e = this.tokenStart,
    t = this.consumeNumber(12);
  return {
    type: `Dimension`,
    loc: this.getLocation(e, this.tokenStart),
    value: t,
    unit: this.substring(e + t.length, this.tokenStart)
  };
}

function oye(e) {
  this.token(12, e.value + e.unit);
}

var sye = defineExports({
  generate: () => fye,
  name: () => lye,
  parse: () => dye,
  structure: () => uye
});
var cye = 47;
var lye = `Feature`;
var uye = {
  kind: String,
  name: String,
  value: [`Identifier`, `Number`, `Dimension`, `Ratio`, `Function`, null]
};
function dye(e) {
  let t = this.tokenStart,
    n,
    r = null;
  if (this.eat(21), this.skipSC(), n = this.consume(1), this.skipSC(), this.tokenType !== 22) {
    switch (this.eat(16), this.skipSC(), this.tokenType) {
      case 10:
        r = this.lookupNonWSType(1) === 9 ? this.Ratio() : this.Number();
        break;
      case 12:
        r = this.Dimension();
        break;
      case 1:
        r = this.Identifier();
        break;
      case 2:
        r = this.parseWithFallback(() => {
          let e = this.Function(this.readSequence, this.scope.Value);
          return this.skipSC(), this.isDelim(cye) && this.error(), e;
        }, () => this.Ratio());
        break;
      default:
        this.error(`Number, dimension, ratio or identifier is expected`);
    }
    this.skipSC();
  }
  return this.eof || this.eat(22), {
    type: `Feature`,
    loc: this.getLocation(t, this.tokenStart),
    kind: e,
    name: n,
    value: r
  };
}

function fye(e) {
  this.token(21, `(`), this.token(1, e.name), e.value !== null && (this.token(16, `:`), this.node(e.value)), this.token(22, `)`);
}

var pye = defineExports({
  generate: () => vye,
  name: () => mye,
  parse: () => _ye,
  structure: () => hye
});
var mye = `FeatureFunction`;
var hye = {
  kind: String,
  feature: String,
  value: [`Declaration`, `Selector`]
};
function gye(e, t) {
  let n = (this.features[e] || {})[t];
  return typeof n != `function` && this.error(`Unknown feature ${t}()`), n;
}

function _ye(e = `unknown`) {
  let t = this.tokenStart,
    n = this.consumeFunctionName(),
    r = gye.call(this, e, n.toLowerCase());
  this.skipSC();
  let i = this.parseWithFallback(() => {
    let e = this.tokenIndex,
      t = r.call(this);
    return this.eof === false && this.isBalanceEdge(e) === false && this.error(), t;
  }, () => this.Raw(null, false));
  return this.eof || this.eat(22), {
    type: `FeatureFunction`,
    loc: this.getLocation(t, this.tokenStart),
    kind: e,
    feature: n,
    value: i
  };
}

function vye(e) {
  this.token(2, e.feature + `(`), this.node(e.value), this.token(22, `)`);
}

var yye = defineExports({
  generate: () => kye,
  name: () => wye,
  parse: () => Oye,
  structure: () => Tye
});
var bye = 47;
var xye = 60;
var Sye = 61;
var Cye = 62;
var wye = `FeatureRange`;
var Tye = {
  kind: String,
  left: [`Identifier`, `Number`, `Dimension`, `Ratio`, `Function`],
  leftComparison: String,
  middle: [`Identifier`, `Number`, `Dimension`, `Ratio`, `Function`],
  rightComparison: [String, null],
  right: [`Identifier`, `Number`, `Dimension`, `Ratio`, `Function`, null]
};
function Eye() {
  switch (this.skipSC(), this.tokenType) {
    case 10:
      return this.isDelim(bye, this.lookupOffsetNonSC(1)) ? this.Ratio() : this.Number();
    case 12:
      return this.Dimension();
    case 1:
      return this.Identifier();
    case 2:
      return this.parseWithFallback(() => {
        let e = this.Function(this.readSequence, this.scope.Value);
        return this.skipSC(), this.isDelim(bye) && this.error(), e;
      }, () => this.Ratio());
    default:
      this.error(`Number, dimension, ratio or identifier is expected`);
  }
}

function Dye(e) {
  if (this.skipSC(), this.isDelim(xye) || this.isDelim(Cye)) {
    let e = this.source[this.tokenStart];
    return this.next(), this.isDelim(Sye) ? (this.next(), e + `=`) : e;
  }
  if (this.isDelim(Sye)) return `=`;
  this.error(`Expected ${e ? `":", ` : ``}"<", ">", "=" or ")"`);
}

function Oye(e = `unknown`) {
  let t = this.tokenStart;
  this.skipSC(), this.eat(21);
  let n = Eye.call(this),
    r = Dye.call(this, n.type === `Identifier`),
    i = Eye.call(this),
    a = null,
    o = null;
  return this.lookupNonWSType(0) !== 22 && (a = Dye.call(this), o = Eye.call(this)), this.skipSC(), this.eat(22), {
    type: `FeatureRange`,
    loc: this.getLocation(t, this.tokenStart),
    kind: e,
    left: n,
    leftComparison: r,
    middle: i,
    rightComparison: a,
    right: o
  };
}

function kye(e) {
  this.token(21, `(`), this.node(e.left), this.tokenize(e.leftComparison), this.node(e.middle), e.right && (this.tokenize(e.rightComparison), this.node(e.right)), this.token(22, `)`);
}

var Aye = defineExports({
  generate: () => Fye,
  name: () => jye,
  parse: () => Pye,
  structure: () => Nye,
  walkContext: () => Mye
});
var jye = `Function`;
var Mye = `function`;
var Nye = {
  name: String,
  children: [[]]
};
function Pye(e, t) {
  let n = this.tokenStart,
    r = this.consumeFunctionName(),
    i = r.toLowerCase(),
    a;
  return a = t.hasOwnProperty(i) ? t[i].call(this, t) : e.call(this, t), this.eof || this.eat(22), {
    type: `Function`,
    loc: this.getLocation(n, this.tokenStart),
    name: r,
    children: a
  };
}

function Fye(e) {
  this.token(2, e.name + `(`), this.children(e), this.token(22, `)`);
}

var Iye = defineExports({
  generate: () => Bye,
  name: () => Lye,
  parse: () => zye,
  structure: () => Rye
});
var Lye = `GeneralEnclosed`;
var Rye = {
  kind: String,
  function: [String, null],
  children: [[]]
};
function zye(e) {
  let t = this.tokenStart,
    n = null;
  this.tokenType === 2 ? n = this.consumeFunctionName() : this.eat(21);
  let r = this.parseWithFallback(() => {
    let e = this.tokenIndex,
      t = this.readSequence(this.scope.Value);
    return this.eof === false && this.isBalanceEdge(e) === false && this.error(), t;
  }, () => this.createSingleNodeList(this.Raw(null, false)));
  return this.eof || this.eat(22), {
    type: `GeneralEnclosed`,
    loc: this.getLocation(t, this.tokenStart),
    kind: e,
    function: n,
    children: r
  };
}

function Bye(e) {
  e.function ? this.token(2, e.function + `(`) : this.token(21, `(`), this.children(e), this.token(22, `)`);
}

var Vye = defineExports({
  generate: () => Gye,
  name: () => Hye,
  parse: () => Wye,
  structure: () => Uye,
  xxx: () => `XXX`
});
var Hye = `Hash`;
var Uye = {
  value: String
};
function Wye() {
  let e = this.tokenStart;
  return this.eat(4), {
    type: `Hash`,
    loc: this.getLocation(e, this.tokenStart),
    value: this.substrToCursor(e + 1)
  };
}

function Gye(e) {
  this.token(4, `#` + e.value);
}

var Kye = defineExports({
  generate: () => Xye,
  name: () => qye,
  parse: () => Yye,
  structure: () => Jye
});
var qye = `Identifier`;
var Jye = {
  name: String
};
function Yye() {
  return {
    type: `Identifier`,
    loc: this.getLocation(this.tokenStart, this.tokenEnd),
    name: this.consume(1)
  };
}

function Xye(e) {
  this.token(1, e.name);
}

var Zye = defineExports({
  generate: () => t2e,
  name: () => Qye,
  parse: () => e2e,
  structure: () => $ye
});
var Qye = `IdSelector`;
var $ye = {
  name: String
};
function e2e() {
  let e = this.tokenStart;
  return this.eat(4), {
    type: `IdSelector`,
    loc: this.getLocation(e, this.tokenStart),
    name: this.substrToCursor(e + 1)
  };
}

function t2e(e) {
  this.token(9, `#` + e.name);
}

var n2e = defineExports({
  generate: () => s2e,
  name: () => i2e,
  parse: () => o2e,
  structure: () => a2e
});
var r2e = 46;
var i2e = `Layer`;
var a2e = {
  name: String
};
function o2e() {
  let e = this.tokenStart,
    t = this.consume(1);
  for (; this.isDelim(r2e);) this.eat(9), t += `.` + this.consume(1);
  return {
    type: `Layer`,
    loc: this.getLocation(e, this.tokenStart),
    name: t
  };
}

function s2e(e) {
  this.tokenize(e.name);
}

var c2e = defineExports({
  generate: () => f2e,
  name: () => l2e,
  parse: () => d2e,
  structure: () => u2e
});
var l2e = `LayerList`;
var u2e = {
  children: [[`Layer`]]
};
function d2e() {
  let e = this.createList();
  for (this.skipSC(); !this.eof && (e.push(this.Layer()), this.lookupTypeNonSC(0) === 18);) this.skipSC(), this.next(), this.skipSC();
  return {
    type: `LayerList`,
    loc: this.getLocationFromList(e),
    children: e
  };
}

function f2e(e) {
  this.children(e, () => this.token(18, `,`));
}

var p2e = defineExports({
  generate: () => _2e,
  name: () => m2e,
  parse: () => g2e,
  structure: () => h2e
});
var m2e = `MediaQuery`;
var h2e = {
  modifier: [String, null],
  mediaType: [String, null],
  condition: [`Condition`, null]
};
function g2e() {
  let e = this.tokenStart,
    t = null,
    n = null,
    r = null;
  if (this.skipSC(), this.tokenType === 1 && this.lookupTypeNonSC(1) !== 21) {
    let e = this.consume(1),
      i = e.toLowerCase();
    switch (i === `not` || i === `only` ? (this.skipSC(), t = i, n = this.consume(1)) : n = e, this.lookupTypeNonSC(0)) {
      case 1:
        this.skipSC(), this.eatIdent(`and`), r = this.Condition(`media`);
        break;
      case 23:
      case 17:
      case 18:
      case 0:
        break;
      default:
        this.error(`Identifier or parenthesis is expected`);
    }
  } else switch (this.tokenType) {
    case 1:
    case 21:
    case 2:
      r = this.Condition(`media`);
      break;
    case 23:
    case 17:
    case 0:
      break;
    default:
      this.error(`Identifier or parenthesis is expected`);
  }
  return {
    type: `MediaQuery`,
    loc: this.getLocation(e, this.tokenStart),
    modifier: t,
    mediaType: n,
    condition: r
  };
}

function _2e(e) {
  e.mediaType ? (e.modifier && this.token(1, e.modifier), this.token(1, e.mediaType), e.condition && (this.token(1, `and`), this.node(e.condition))) : e.condition && this.node(e.condition);
}

var v2e = defineExports({
  generate: () => S2e,
  name: () => y2e,
  parse: () => x2e,
  structure: () => b2e
});
var y2e = `MediaQueryList`;
var b2e = {
  children: [[`MediaQuery`]]
};
function x2e() {
  let e = this.createList();
  for (this.skipSC(); !this.eof && (e.push(this.MediaQuery()), this.tokenType === 18);) this.next();
  return {
    type: `MediaQueryList`,
    loc: this.getLocationFromList(e),
    children: e
  };
}

function S2e(e) {
  this.children(e, () => this.token(18, `,`));
}

var C2e = defineExports({
  generate: () => O2e,
  name: () => T2e,
  parse: () => D2e,
  structure: () => E2e
});
var w2e = 38;
var T2e = `NestingSelector`;
var E2e = {};
function D2e() {
  let e = this.tokenStart;
  return this.eatDelim(w2e), {
    type: `NestingSelector`,
    loc: this.getLocation(e, this.tokenStart)
  };
}

function O2e() {
  this.token(9, `&`);
}

var k2e = defineExports({
  generate: () => M2e,
  name: () => `Nth`,
  parse: () => j2e,
  structure: () => A2e
});
var A2e = {
  nth: [`AnPlusB`, `Identifier`],
  selector: [`SelectorList`, null]
};
function j2e() {
  this.skipSC();
  let e = this.tokenStart,
    t = e,
    n = null,
    r;
  return r = this.lookupValue(0, `odd`) || this.lookupValue(0, `even`) ? this.Identifier() : this.AnPlusB(), t = this.tokenStart, this.skipSC(), this.lookupValue(0, `of`) && (this.next(), n = this.SelectorList(), t = this.tokenStart), {
    type: `Nth`,
    loc: this.getLocation(e, t),
    nth: r,
    selector: n
  };
}

function M2e(e) {
  this.node(e.nth), e.selector !== null && (this.token(1, `of`), this.node(e.selector));
}

var N2e = defineExports({
  generate: () => L2e,
  name: () => P2e,
  parse: () => I2e,
  structure: () => F2e
});
var P2e = `Number`;
var F2e = {
  value: String
};
function I2e() {
  return {
    type: `Number`,
    loc: this.getLocation(this.tokenStart, this.tokenEnd),
    value: this.consume(10)
  };
}

function L2e(e) {
  this.token(10, e.value);
}

var R2e = defineExports({
  generate: () => H2e,
  name: () => z2e,
  parse: () => V2e,
  structure: () => B2e
});
var z2e = `Operator`;
var B2e = {
  value: String
};
function V2e() {
  let e = this.tokenStart;
  return this.next(), {
    type: `Operator`,
    loc: this.getLocation(e, this.tokenStart),
    value: this.substrToCursor(e)
  };
}

function H2e(e) {
  this.tokenize(e.value);
}

var U2e = defineExports({
  generate: () => q2e,
  name: () => W2e,
  parse: () => K2e,
  structure: () => G2e
});
var W2e = `Parentheses`;
var G2e = {
  children: [[]]
};
function K2e(e, t) {
  let n = this.tokenStart,
    r = null;
  return this.eat(21), r = e.call(this, t), this.eof || this.eat(22), {
    type: `Parentheses`,
    loc: this.getLocation(n, this.tokenStart),
    children: r
  };
}

function q2e(e) {
  this.token(21, `(`), this.children(e), this.token(22, `)`);
}

var J2e = defineExports({
  generate: () => Q2e,
  name: () => Y2e,
  parse: () => Z2e,
  structure: () => X2e
});
var Y2e = `Percentage`;
var X2e = {
  value: String
};
function Z2e() {
  return {
    type: `Percentage`,
    loc: this.getLocation(this.tokenStart, this.tokenEnd),
    value: this.consumeNumber(11)
  };
}

function Q2e(e) {
  this.token(11, e.value + `%`);
}

var $2e = defineExports({
  generate: () => i4e,
  name: () => e4e,
  parse: () => r4e,
  structure: () => n4e,
  walkContext: () => t4e
});
var e4e = `PseudoClassSelector`;
var t4e = `function`;
var n4e = {
  name: String,
  children: [[`Raw`], null]
};
function r4e() {
  let e = this.tokenStart,
    t = null,
    n,
    r;
  return this.eat(16), this.tokenType === 2 ? (n = this.consumeFunctionName(), r = n.toLowerCase(), this.lookupNonWSType(0) == 22 ? t = this.createList() : hasOwnProperty.call(this.pseudo, r) ? (this.skipSC(), t = this.pseudo[r].call(this), this.skipSC()) : (t = this.createList(), t.push(this.Raw(null, false))), this.eat(22)) : n = this.consume(1), {
    type: `PseudoClassSelector`,
    loc: this.getLocation(e, this.tokenStart),
    name: n,
    children: t
  };
}

function i4e(e) {
  this.token(16, `:`), e.children === null ? this.token(1, e.name) : (this.token(2, e.name + `(`), this.children(e), this.token(22, `)`));
}

var a4e = defineExports({
  generate: () => u4e,
  name: () => o4e,
  parse: () => l4e,
  structure: () => c4e,
  walkContext: () => s4e
});
var o4e = `PseudoElementSelector`;
var s4e = `function`;
var c4e = {
  name: String,
  children: [[`Raw`], null]
};
function l4e() {
  let e = this.tokenStart,
    t = null,
    n,
    r;
  return this.eat(16), this.eat(16), this.tokenType === 2 ? (n = this.consumeFunctionName(), r = n.toLowerCase(), this.lookupNonWSType(0) == 22 ? t = this.createList() : hasOwnProperty.call(this.pseudo, r) ? (this.skipSC(), t = this.pseudo[r].call(this), this.skipSC()) : (t = this.createList(), t.push(this.Raw(null, false))), this.eat(22)) : n = this.consume(1), {
    type: `PseudoElementSelector`,
    loc: this.getLocation(e, this.tokenStart),
    name: n,
    children: t
  };
}

function u4e(e) {
  this.token(16, `:`), this.token(16, `:`), e.children === null ? this.token(1, e.name) : (this.token(2, e.name + `(`), this.children(e), this.token(22, `)`));
}

var d4e = defineExports({
  generate: () => _4e,
  name: () => m4e,
  parse: () => g4e,
  structure: () => h4e
});
var f4e = 47;
function p4e() {
  switch (this.skipSC(), this.tokenType) {
    case 10:
      return this.Number();
    case 2:
      return this.Function(this.readSequence, this.scope.Value);
    default:
      this.error(`Number of function is expected`);
  }
}

var m4e = `Ratio`;
var h4e = {
  left: [`Number`, `Function`],
  right: [`Number`, `Function`, null]
};
function g4e() {
  let e = this.tokenStart,
    t = p4e.call(this),
    n = null;
  return this.skipSC(), this.isDelim(f4e) && (this.eatDelim(f4e), n = p4e.call(this)), {
    type: `Ratio`,
    loc: this.getLocation(e, this.tokenStart),
    left: t,
    right: n
  };
}

function _4e(e) {
  this.node(e.left), this.token(9, `/`), e.right ? this.node(e.right) : this.node(10, 1);
}

var v4e = defineExports({
  generate: () => S4e,
  name: () => `Raw`,
  parse: () => x4e,
  structure: () => b4e
});
function y4e() {
  return this.tokenIndex > 0 && this.lookupType(-1) === 13 ? this.tokenIndex > 1 ? this.getTokenStart(this.tokenIndex - 1) : this.firstCharOffset : this.tokenStart;
}

var b4e = {
  value: String
};
function x4e(e, t) {
  let n = this.getTokenStart(this.tokenIndex),
    r;
  return this.skipUntilBalanced(this.tokenIndex, e || this.consumeUntilBalanceEnd), r = t && this.tokenStart > n ? y4e.call(this) : this.tokenStart, {
    type: `Raw`,
    loc: this.getLocation(n, r),
    value: this.substring(n, r)
  };
}

function S4e(e) {
  this.tokenize(e.value);
}

var C4e = defineExports({
  generate: () => A4e,
  name: () => E4e,
  parse: () => k4e,
  structure: () => O4e,
  walkContext: () => D4e
});
function w4e() {
  return this.Raw(this.consumeUntilLeftCurlyBracket, true);
}

function T4e() {
  let e = this.SelectorList();
  return e.type !== `Raw` && this.eof === false && this.tokenType !== 23 && this.error(), e;
}

var E4e = `Rule`;
var D4e = `rule`;
var O4e = {
  prelude: [`SelectorList`, `Raw`],
  block: [`Block`]
};
function k4e() {
  let e = this.tokenIndex,
    t = this.tokenStart,
    n,
    r;
  return n = this.parseRulePrelude ? this.parseWithFallback(T4e, w4e) : w4e.call(this, e), r = this.Block(true), {
    type: `Rule`,
    loc: this.getLocation(t, this.tokenStart),
    prelude: n,
    block: r
  };
}

function A4e(e) {
  this.node(e.prelude), this.node(e.block);
}

var j4e = defineExports({
  generate: () => F4e,
  name: () => M4e,
  parse: () => P4e,
  structure: () => N4e
});
var M4e = `Scope`;
var N4e = {
  root: [`SelectorList`, `Raw`, null],
  limit: [`SelectorList`, `Raw`, null]
};
function P4e() {
  let e = null,
    t = null;
  this.skipSC();
  let n = this.tokenStart;
  return this.tokenType === 21 && (this.next(), this.skipSC(), e = this.parseWithFallback(this.SelectorList, () => this.Raw(false, true)), this.skipSC(), this.eat(22)), this.lookupNonWSType(0) === 1 && (this.skipSC(), this.eatIdent(`to`), this.skipSC(), this.eat(21), this.skipSC(), t = this.parseWithFallback(this.SelectorList, () => this.Raw(false, true)), this.skipSC(), this.eat(22)), {
    type: `Scope`,
    loc: this.getLocation(n, this.tokenStart),
    root: e,
    limit: t
  };
}

function F4e(e) {
  e.root && (this.token(21, `(`), this.node(e.root), this.token(22, `)`)), e.limit && (this.token(1, `to`), this.token(21, `(`), this.node(e.limit), this.token(22, `)`));
}

var I4e = defineExports({
  generate: () => B4e,
  name: () => L4e,
  parse: () => z4e,
  structure: () => R4e
});
var L4e = `Selector`;
var R4e = {
  children: [[`TypeSelector`, `IdSelector`, `ClassSelector`, `AttributeSelector`, `PseudoClassSelector`, `PseudoElementSelector`, `Combinator`]]
};
function z4e() {
  let e = this.readSequence(this.scope.Selector);
  return this.getFirstListNode(e) === null && this.error(`Selector is expected`), {
    type: `Selector`,
    loc: this.getLocationFromList(e),
    children: e
  };
}

function B4e(e) {
  this.children(e);
}

var V4e = defineExports({
  generate: () => K4e,
  name: () => H4e,
  parse: () => G4e,
  structure: () => W4e,
  walkContext: () => U4e
});
var H4e = `SelectorList`;
var U4e = `selector`;
var W4e = {
  children: [[`Selector`, `Raw`]]
};
function G4e() {
  let e = this.createList();
  for (; !this.eof && (e.push(this.Selector()), this.tokenType === 18);) this.next();
  return {
    type: `SelectorList`,
    loc: this.getLocationFromList(e),
    children: e
  };
}

function K4e(e) {
  this.children(e, () => this.token(18, `,`));
}

var q4e = 92;
var J4e = 34;
var Y4e = 39;
function X4e(e) {
  let t = e.length,
    n = e.charCodeAt(0),
    r = +(n === J4e || n === Y4e),
    i = r === 1 && t > 1 && e.charCodeAt(t - 1) === n ? t - 2 : t - 1,
    a = ``;
  for (let n = r; n <= i; n++) {
    let r = e.charCodeAt(n);
    if (r === q4e) {
      if (n === i) {
        n !== t - 1 && (a = e.substr(n + 1));
        break;
      }
      if (r = e.charCodeAt(++n), H1(q4e, r)) {
        let t = n - 1,
          r = J1(e, t);
        n = r - 1, a += Jme(e.substring(t + 1, r));
      } else r === 13 && e.charCodeAt(n + 1) === 10 && n++;
    } else a += e[n];
  }
  return a;
}

function Z4e(e, t) {
  let n = t ? `'` : `"`,
    r = t ? Y4e : J4e,
    i = ``,
    a = false;
  for (let t = 0; t < e.length; t++) {
    let n = e.charCodeAt(t);
    n === 0 ? i += `�` : n <= 31 || n === 127 ? (i += `\\` + n.toString(16), a = true) : n === r || n === q4e ? (i += `\\` + e.charAt(t), a = false) : (a && (R1(n) || V1(n)) && (i += ` `), i += e.charAt(t), a = false);
  }
  return n + i + n;
}

var Q4e = defineExports({
  generate: () => n3e,
  name: () => $4e,
  parse: () => t3e,
  structure: () => e3e
});
var $4e = `String`;
var e3e = {
  value: String
};
function t3e() {
  return {
    type: `String`,
    loc: this.getLocation(this.tokenStart, this.tokenEnd),
    value: X4e(this.consume(5))
  };
}

function n3e(e) {
  this.token(5, Z4e(e.value));
}

var r3e = defineExports({
  generate: () => u3e,
  name: () => o3e,
  parse: () => l3e,
  structure: () => c3e,
  walkContext: () => s3e
});
var i3e = 33;
function a3e() {
  return this.Raw(null, false);
}

var o3e = `StyleSheet`;
var s3e = `stylesheet`;
var c3e = {
  children: [[`Comment`, `CDO`, `CDC`, `Atrule`, `Rule`, `Raw`]]
};
function l3e() {
  let e = this.tokenStart,
    t = this.createList(),
    n;
  for (; !this.eof;) {
    switch (this.tokenType) {
      case 13:
        this.next();
        continue;
      case 25:
        if (this.charCodeAt(this.tokenStart + 2) !== i3e) {
          this.next();
          continue;
        }
        n = this.Comment();
        break;
      case 14:
        n = this.CDO();
        break;
      case 15:
        n = this.CDC();
        break;
      case 3:
        n = this.parseWithFallback(this.Atrule, a3e);
        break;
      default:
        n = this.parseWithFallback(this.Rule, a3e);
    }
    t.push(n);
  }
  return {
    type: `StyleSheet`,
    loc: this.getLocation(e, this.tokenStart),
    children: t
  };
}

function u3e(e) {
  this.children(e);
}

var d3e = defineExports({
  generate: () => h3e,
  name: () => f3e,
  parse: () => m3e,
  structure: () => p3e
});
var f3e = `SupportsDeclaration`;
var p3e = {
  declaration: `Declaration`
};
function m3e() {
  let e = this.tokenStart;
  this.eat(21), this.skipSC();
  let t = this.Declaration();
  return this.eof || this.eat(22), {
    type: `SupportsDeclaration`,
    loc: this.getLocation(e, this.tokenStart),
    declaration: t
  };
}

function h3e(e) {
  this.token(21, `(`), this.node(e.declaration), this.token(22, `)`);
}

var g3e = defineExports({
  generate: () => C3e,
  name: () => b3e,
  parse: () => S3e,
  structure: () => x3e
});
var _3e = 42;
var v3e = 124;
function y3e() {
  this.tokenType !== 1 && this.isDelim(_3e) === false && this.error(`Identifier or asterisk is expected`), this.next();
}

var b3e = `TypeSelector`;
var x3e = {
  name: String
};
function S3e() {
  let e = this.tokenStart;
  return this.isDelim(v3e) ? (this.next(), y3e.call(this)) : (y3e.call(this), this.isDelim(v3e) && (this.next(), y3e.call(this))), {
    type: `TypeSelector`,
    loc: this.getLocation(e, this.tokenStart),
    name: this.substrToCursor(e)
  };
}

function C3e(e) {
  this.tokenize(e.name);
}

var w3e = defineExports({
  generate: () => N3e,
  name: () => A3e,
  parse: () => M3e,
  structure: () => j3e
});
var T3e = 43;
var E3e = 45;
var D3e = 63;
function nv(e, t) {
  let n = 0;
  for (let r = this.tokenStart + e; r < this.tokenEnd; r++) {
    let i = this.charCodeAt(r);
    if (i === E3e && t && n !== 0) return nv.call(this, e + n + 1, false), -1;
    R1(i) || this.error(t && n !== 0 ? `Hyphen minus` + (n < 6 ? ` or hex digit` : ``) + ` is expected` : n < 6 ? `Hex digit is expected` : `Unexpected input`, r), ++n > 6 && this.error(`Too many hex digits`, r);
  }
  return this.next(), n;
}

function rv(e) {
  let t = 0;
  for (; this.isDelim(D3e);) ++t > e && this.error(`Too many question marks`), this.next();
}

function O3e(e) {
  this.charCodeAt(this.tokenStart) !== e && this.error((e === T3e ? `Plus sign` : `Hyphen minus`) + ` is expected`);
}

function k3e() {
  let e = 0;
  switch (this.tokenType) {
    case 10:
      if (e = nv.call(this, 1, true), this.isDelim(D3e)) {
        rv.call(this, 6 - e);
        break;
      }
      if (this.tokenType === 12 || this.tokenType === 10) {
        O3e.call(this, E3e), nv.call(this, 1, false);
        break;
      }
      break;
    case 12:
      e = nv.call(this, 1, true), e > 0 && rv.call(this, 6 - e);
      break;
    default:
      if (this.eatDelim(T3e), this.tokenType === 1) {
        e = nv.call(this, 0, true), e > 0 && rv.call(this, 6 - e);
        break;
      }
      if (this.isDelim(D3e)) {
        this.next(), rv.call(this, 5);
        break;
      }
      this.error(`Hex digit or question mark is expected`);
  }
}

var A3e = `UnicodeRange`;
var j3e = {
  value: String
};
function M3e() {
  let e = this.tokenStart;
  return this.eatIdent(`u`), k3e.call(this), {
    type: `UnicodeRange`,
    loc: this.getLocation(e, this.tokenStart),
    value: this.substrToCursor(e)
  };
}

function N3e(e) {
  this.tokenize(e.value);
}

var P3e = 32;
var F3e = 92;
var I3e = 34;
var L3e = 39;
var R3e = 40;
var z3e = 41;
function B3e(e) {
  let t = e.length,
    n = 4,
    r = e.charCodeAt(t - 1) === z3e ? t - 2 : t - 1,
    i = ``;
  for (; n < r && V1(e.charCodeAt(n));) n++;
  for (; n < r && V1(e.charCodeAt(r));) r--;
  for (let a = n; a <= r; a++) {
    let n = e.charCodeAt(a);
    if (n === F3e) {
      if (a === r) {
        a !== t - 1 && (i = e.substr(a + 1));
        break;
      }
      if (n = e.charCodeAt(++a), H1(F3e, n)) {
        let t = a - 1,
          n = J1(e, t);
        a = n - 1, i += Jme(e.substring(t + 1, n));
      } else n === 13 && e.charCodeAt(a + 1) === 10 && a++;
    } else i += e[a];
  }
  return i;
}

function V3e(e) {
  let t = ``,
    n = false;
  for (let r = 0; r < e.length; r++) {
    let i = e.charCodeAt(r);
    i === 0 ? t += `�` : i <= 31 || i === 127 ? (t += `\\` + i.toString(16), n = true) : i === P3e || i === F3e || i === I3e || i === L3e || i === R3e || i === z3e ? (t += `\\` + e.charAt(r), n = false) : (n && R1(i) && (t += ` `), t += e.charAt(r), n = false);
  }
  return `url(` + t + `)`;
}

var H3e = defineExports({
  generate: () => G3e,
  name: () => `Url`,
  parse: () => W3e,
  structure: () => U3e
});
var U3e = {
  value: String
};
function W3e() {
  let e = this.tokenStart,
    t;
  switch (this.tokenType) {
    case 7:
      t = B3e(this.consume(7));
      break;
    case 2:
      this.cmpStr(this.tokenStart, this.tokenEnd, `url(`) || this.error("Function name must be `url`"), this.eat(2), this.skipSC(), t = X4e(this.consume(5)), this.skipSC(), this.eof || this.eat(22);
      break;
    default:
      this.error(`Url or Function is expected`);
  }
  return {
    type: `Url`,
    loc: this.getLocation(e, this.tokenStart),
    value: t
  };
}

function G3e(e) {
  this.token(7, V3e(e.value));
}

var K3e = defineExports({
  generate: () => X3e,
  name: () => q3e,
  parse: () => Y3e,
  structure: () => J3e
});
var q3e = `Value`;
var J3e = {
  children: [[]]
};
function Y3e() {
  let e = this.tokenStart,
    t = this.readSequence(this.scope.Value);
  return {
    type: `Value`,
    loc: this.getLocation(e, this.tokenStart),
    children: t
  };
}

function X3e(e) {
  this.children(e);
}

var Z3e = defineExports({
  generate: () => n6e,
  name: () => $3e,
  parse: () => t6e,
  structure: () => e6e
});
var Q3e = Object.freeze({
  type: `WhiteSpace`,
  loc: null,
  value: ` `
});
var $3e = `WhiteSpace`;
var e6e = {
  value: String
};
function t6e() {
  return this.eat(13), Q3e;
}

function n6e(e) {
  this.token(13, e.value);
}

var r6e = defineExports({
  AnPlusB: () => Q1e,
  Atrule: () => a0e,
  AtrulePrelude: () => p0e,
  AttributeSelector: () => y0e,
  Block: () => j0e,
  Brackets: () => H0e,
  CDC: () => q0e,
  CDO: () => Z0e,
  ClassSelector: () => tve,
  Combinator: () => sve,
  Comment: () => gve,
  Condition: () => Cve,
  Declaration: () => jve,
  DeclarationList: () => Yve,
  Dimension: () => nye,
  Feature: () => sye,
  FeatureFunction: () => pye,
  FeatureRange: () => yye,
  Function: () => Aye,
  GeneralEnclosed: () => Iye,
  Hash: () => Vye,
  IdSelector: () => Zye,
  Identifier: () => Kye,
  Layer: () => n2e,
  LayerList: () => c2e,
  MediaQuery: () => p2e,
  MediaQueryList: () => v2e,
  NestingSelector: () => C2e,
  Nth: () => k2e,
  Number: () => N2e,
  Operator: () => R2e,
  Parentheses: () => U2e,
  Percentage: () => J2e,
  PseudoClassSelector: () => $2e,
  PseudoElementSelector: () => a4e,
  Ratio: () => d4e,
  Raw: () => v4e,
  Rule: () => C4e,
  Scope: () => j4e,
  Selector: () => I4e,
  SelectorList: () => V4e,
  String: () => Q4e,
  StyleSheet: () => r3e,
  SupportsDeclaration: () => d3e,
  TypeSelector: () => g3e,
  UnicodeRange: () => w3e,
  Url: () => H3e,
  Value: () => K3e,
  WhiteSpace: () => Z3e
});
var i6e = {
  generic: true,
  cssWideKeywords: uge,
  ...Z1e,
  node: r6e
};
var a6e = 35;
var o6e = 42;
var s6e = 43;
var c6e = 45;
var l6e = 47;
var u6e = 117;
function d6e(e) {
  switch (this.tokenType) {
    case 4:
      return this.Hash();
    case 18:
      return this.Operator();
    case 21:
      return this.Parentheses(this.readSequence, e.recognizer);
    case 19:
      return this.Brackets(this.readSequence, e.recognizer);
    case 5:
      return this.String();
    case 12:
      return this.Dimension();
    case 11:
      return this.Percentage();
    case 10:
      return this.Number();
    case 2:
      return this.cmpStr(this.tokenStart, this.tokenEnd, `url(`) ? this.Url() : this.Function(this.readSequence, e.recognizer);
    case 7:
      return this.Url();
    case 1:
      return this.cmpChar(this.tokenStart, u6e) && this.cmpChar(this.tokenStart + 1, s6e) ? this.UnicodeRange() : this.Identifier();
    case 9:
      {
        let e = this.charCodeAt(this.tokenStart);
        if (e === l6e || e === o6e || e === s6e || e === c6e) return this.Operator();
        e === a6e && this.error(`Hex or identifier is expected`, this.tokenStart + 1);
        break;
      }
  }
}

var f6e = {
  getNode: d6e
};
var p6e = 35;
var m6e = 38;
var h6e = 42;
var g6e = 43;
var _6e = 47;
var v6e = 46;
var y6e = 62;
var b6e = 124;
var x6e = 126;
function S6e(e, t) {
  t.last !== null && t.last.type !== `Combinator` && e !== null && e.type !== `Combinator` && t.push({
    type: `Combinator`,
    loc: null,
    name: ` `
  });
}

function C6e() {
  switch (this.tokenType) {
    case 19:
      return this.AttributeSelector();
    case 4:
      return this.IdSelector();
    case 16:
      return this.lookupType(1) === 16 ? this.PseudoElementSelector() : this.PseudoClassSelector();
    case 1:
      return this.TypeSelector();
    case 10:
    case 11:
      return this.Percentage();
    case 12:
      this.charCodeAt(this.tokenStart) === v6e && this.error(`Identifier is expected`, this.tokenStart + 1);
      break;
    case 9:
      switch (this.charCodeAt(this.tokenStart)) {
        case g6e:
        case y6e:
        case x6e:
        case _6e:
          return this.Combinator();
        case v6e:
          return this.ClassSelector();
        case h6e:
        case b6e:
          return this.TypeSelector();
        case p6e:
          return this.IdSelector();
        case m6e:
          return this.NestingSelector();
      }
  }
}

var w6e = {
  onWhiteSpace: S6e,
  getNode: C6e
};
function T6e() {
  return this.createSingleNodeList(this.Raw(null, false));
}

function E6e() {
  let e = this.createList();
  if (this.skipSC(), e.push(this.Identifier()), this.skipSC(), this.tokenType === 18) {
    e.push(this.Operator());
    let t = this.tokenIndex,
      n = this.parseCustomProperty ? this.Value(null) : this.Raw(this.consumeUntilExclamationMarkOrSemicolon, false);
    if (n.type === `Value` && n.children.isEmpty) {
      for (let e = t - this.tokenIndex; e <= 0; e++) if (this.lookupType(e) === 13) {
        n.children.appendData({
          type: `WhiteSpace`,
          loc: null,
          value: ` `
        });
        break;
      }
    }
    e.push(n);
  }
  return e;
}

function D6e(e) {
  return e !== null && e.type === `Operator` && (e.value[e.value.length - 1] === `-` || e.value[e.value.length - 1] === `+`);
}

var O6e = {
  getNode: d6e,
  onWhiteSpace(e, t) {
    D6e(e) && (e.value = ` ` + e.value), D6e(t.last) && (t.last.value += ` `);
  },
  expression: T6e,
  var: E6e
};
var k6e = defineExports({
  AtrulePrelude: () => f6e,
  Selector: () => w6e,
  Value: () => O6e
});
var A6e = new Set([`none`, `and`, `not`, `or`]);
var j6e = {
  parse: {
    prelude() {
      let e = this.createList();
      if (this.tokenType === 1) {
        let t = this.substring(this.tokenStart, this.tokenEnd);
        A6e.has(t.toLowerCase()) || e.push(this.Identifier());
      }
      return e.push(this.Condition(`container`)), e;
    },
    block(e = false) {
      return this.Block(e);
    }
  }
};
var M6e = {
  parse: {
    prelude: null,
    block() {
      return this.Block(true);
    }
  }
};
function N6e(e, t) {
  return this.parseWithFallback(() => {
    try {
      return e.call(this);
    } finally {
      this.skipSC(), this.lookupNonWSType(0) !== 22 && this.error();
    }
  }, t || (() => this.Raw(null, true)));
}

var P6e = {
  layer() {
    this.skipSC();
    let e = this.createList(),
      t = N6e.call(this, this.Layer);
    return (t.type !== `Raw` || t.value !== ``) && e.push(t), e;
  },
  supports() {
    this.skipSC();
    let e = this.createList(),
      t = N6e.call(this, this.Declaration, () => N6e.call(this, () => this.Condition(`supports`)));
    return (t.type !== `Raw` || t.value !== ``) && e.push(t), e;
  }
};
var F6e = {
  container: j6e,
  "font-face": M6e,
  import: {
    parse: {
      prelude() {
        let e = this.createList();
        switch (this.tokenType) {
          case 5:
            e.push(this.String());
            break;
          case 7:
          case 2:
            e.push(this.Url());
            break;
          default:
            this.error(`String or url() is expected`);
        }
        return this.skipSC(), this.tokenType === 1 && this.cmpStr(this.tokenStart, this.tokenEnd, `layer`) ? e.push(this.Identifier()) : this.tokenType === 2 && this.cmpStr(this.tokenStart, this.tokenEnd, `layer(`) && e.push(this.Function(null, P6e)), this.skipSC(), this.tokenType === 2 && this.cmpStr(this.tokenStart, this.tokenEnd, `supports(`) && e.push(this.Function(null, P6e)), (this.lookupNonWSType(0) === 1 || this.lookupNonWSType(0) === 21) && e.push(this.MediaQueryList()), e;
      },
      block: null
    }
  },
  layer: {
    parse: {
      prelude() {
        return this.createSingleNodeList(this.LayerList());
      },
      block() {
        return this.Block(false);
      }
    }
  },
  media: {
    parse: {
      prelude() {
        return this.createSingleNodeList(this.MediaQueryList());
      },
      block(e = false) {
        return this.Block(e);
      }
    }
  },
  nest: {
    parse: {
      prelude() {
        return this.createSingleNodeList(this.SelectorList());
      },
      block() {
        return this.Block(true);
      }
    }
  },
  page: {
    parse: {
      prelude() {
        return this.createSingleNodeList(this.SelectorList());
      },
      block() {
        return this.Block(true);
      }
    }
  },
  scope: {
    parse: {
      prelude() {
        return this.createSingleNodeList(this.Scope());
      },
      block(e = false) {
        return this.Block(e);
      }
    }
  },
  "starting-style": {
    parse: {
      prelude: null,
      block(e = false) {
        return this.Block(e);
      }
    }
  },
  supports: {
    parse: {
      prelude() {
        return this.createSingleNodeList(this.Condition(`supports`));
      },
      block(e = false) {
        return this.Block(e);
      }
    }
  }
};
function I6e() {
  let e = this.createList();
  this.skipSC();
  e: for (; !this.eof;) {
    switch (this.tokenType) {
      case 1:
        e.push(this.Identifier());
        break;
      case 5:
        e.push(this.String());
        break;
      case 18:
        e.push(this.Operator());
        break;
      case 22:
        break e;
      default:
        this.error(`Identifier, string or comma is expected`);
    }
    this.skipSC();
  }
  return e;
}

var iv = {
  parse() {
    return this.createSingleNodeList(this.SelectorList());
  }
};
var L6e = {
  parse() {
    return this.createSingleNodeList(this.Selector());
  }
};
var R6e = {
  parse() {
    return this.createSingleNodeList(this.Identifier());
  }
};
var z6e = {
  parse: I6e
};
var av = {
  parse() {
    return this.createSingleNodeList(this.Nth());
  }
};
var B6e = {
  parseContext: {
    default: `StyleSheet`,
    stylesheet: `StyleSheet`,
    atrule: `Atrule`,
    atrulePrelude(e) {
      return this.AtrulePrelude(e.atrule ? String(e.atrule) : null);
    },
    mediaQueryList: `MediaQueryList`,
    mediaQuery: `MediaQuery`,
    condition(e) {
      return this.Condition(e.kind);
    },
    rule: `Rule`,
    selectorList: `SelectorList`,
    selector: `Selector`,
    block() {
      return this.Block(true);
    },
    declarationList: `DeclarationList`,
    declaration: `Declaration`,
    value: `Value`
  },
  features: {
    supports: {
      selector() {
        return this.Selector();
      }
    },
    container: {
      style() {
        return this.Declaration();
      }
    }
  },
  scope: k6e,
  atrule: F6e,
  pseudo: {
    dir: R6e,
    has: iv,
    lang: z6e,
    matches: iv,
    is: iv,
    "-moz-any": iv,
    "-webkit-any": iv,
    where: iv,
    not: iv,
    "nth-child": av,
    "nth-last-child": av,
    "nth-last-of-type": av,
    "nth-of-type": av,
    slotted: L6e,
    host: L6e,
    "host-context": L6e
  },
  node: defineExports({
    AnPlusB: () => r0e,
    Atrule: () => d0e,
    AtrulePrelude: () => _0e,
    AttributeSelector: () => k0e,
    Block: () => B0e,
    Brackets: () => G0e,
    CDC: () => Y0e,
    CDO: () => $0e,
    ClassSelector: () => ave,
    Combinator: () => mve,
    Comment: () => xve,
    Condition: () => kve,
    Declaration: () => Gve,
    DeclarationList: () => eye,
    Dimension: () => aye,
    Feature: () => dye,
    FeatureFunction: () => _ye,
    FeatureRange: () => Oye,
    Function: () => Pye,
    GeneralEnclosed: () => zye,
    Hash: () => Wye,
    IdSelector: () => e2e,
    Identifier: () => Yye,
    Layer: () => o2e,
    LayerList: () => d2e,
    MediaQuery: () => g2e,
    MediaQueryList: () => x2e,
    NestingSelector: () => D2e,
    Nth: () => j2e,
    Number: () => I2e,
    Operator: () => V2e,
    Parentheses: () => K2e,
    Percentage: () => Z2e,
    PseudoClassSelector: () => r4e,
    PseudoElementSelector: () => l4e,
    Ratio: () => g4e,
    Raw: () => x4e,
    Rule: () => k4e,
    Scope: () => P4e,
    Selector: () => z4e,
    SelectorList: () => G4e,
    String: () => t3e,
    StyleSheet: () => l3e,
    SupportsDeclaration: () => m3e,
    TypeSelector: () => S3e,
    UnicodeRange: () => M3e,
    Url: () => W3e,
    Value: () => Y3e,
    WhiteSpace: () => t6e
  })
};
var V6e = {
  node: r6e
};
var H6e = X1e({
  ...i6e,
  ...B6e,
  ...V6e
});
function U6e(e) {
  let t = {};
  for (let n of Object.keys(e)) {
    let r = e[n];
    r && (Array.isArray(r) || r instanceof o0 ? r = r.map(U6e) : r.constructor === Object && (r = U6e(r))), t[n] = r;
  }
  return t;
}

var {
  tokenize: W6e,
  parse: ov,
  generate: sv,
  lexer: G6e,
  createLexer: K6e,
  walk: cv,
  find: q6e,
  findLast: J6e,
  findAll: Y6e,
  toPlainObject: X6e,
  fromPlainObject: Z6e,
  fork: Q6e
} = H6e;
var $6e = 0;
function lv(e) {
  return e >= 48 && e <= 57;
}

function uv(e) {
  return lv(e) || e >= 65 && e <= 70 || e >= 97 && e <= 102;
}

function ebe(e) {
  return e >= 65 && e <= 90;
}

function tbe(e) {
  return e >= 97 && e <= 122;
}

function nbe(e) {
  return ebe(e) || tbe(e);
}

function rbe(e) {
  return e >= 128;
}

function dv(e) {
  return nbe(e) || rbe(e) || e === 95;
}

function ibe(e) {
  return dv(e) || lv(e) || e === 45;
}

function abe(e) {
  return e >= 0 && e <= 8 || e === 11 || e >= 14 && e <= 31 || e === 127;
}

function fv(e) {
  return e === 10 || e === 13 || e === 12;
}

function pv(e) {
  return fv(e) || e === 32 || e === 9;
}

function mv(e, t) {
  return !(e !== 92 || fv(t) || t === $6e);
}

function hv(e, t, n) {
  return e === 45 ? dv(t) || t === 45 || mv(t, n) : dv(e) ? true : e === 92 && mv(e, t);
}

function obe(e, t, n) {
  return e === 43 || e === 45 ? lv(t) ? 2 : t === 46 && lv(n) ? 3 : 0 : e === 46 ? lv(t) ? 2 : 0 : +!!lv(e);
}

function sbe(e) {
  return +(e === 65279 || e === 65534);
}

var cbe = Array(128);
for (let e = 0; e < cbe.length; e++) cbe[e] = pv(e) && 130 || lv(e) && 131 || dv(e) && 132 || abe(e) && 133 || e || 128;
function lbe(e) {
  return e < 128 ? cbe[e] : 132;
}

function gv(e, t) {
  return t < e.length ? e.charCodeAt(t) : 0;
}

function ube(e, t, n) {
  return n === 13 && gv(e, t + 1) === 10 ? 2 : 1;
}

function _v(e, t, n) {
  let r = e.charCodeAt(t);
  return ebe(r) && (r |= 32), r === n;
}

function vv(e, t, n, r) {
  if (n - t !== r.length || t < 0 || n > e.length) return false;
  for (let i = t; i < n; i++) {
    let n = r.charCodeAt(i - t),
      a = e.charCodeAt(i);
    if (ebe(a) && (a |= 32), a !== n) return false;
  }
  return true;
}

function dbe(e, t) {
  for (; t >= 0 && pv(e.charCodeAt(t)); t--);
  return t + 1;
}

function yv(e, t) {
  for (; t < e.length && pv(e.charCodeAt(t)); t++);
  return t;
}

function fbe(e, t) {
  for (; t < e.length && lv(e.charCodeAt(t)); t++);
  return t;
}

function bv(e, t) {
  if (t += 2, uv(gv(e, t - 1))) {
    for (let n = Math.min(e.length, t + 5); t < n && uv(gv(e, t)); t++);
    let n = gv(e, t);
    pv(n) && (t += ube(e, t, n));
  }
  return t;
}

function xv(e, t) {
  for (; t < e.length; t++) {
    let n = e.charCodeAt(t);
    if (!ibe(n)) {
      if (mv(n, gv(e, t + 1))) t = bv(e, t) - 1;else break;
    }
  }
  return t;
}

function Sv(e, t) {
  let n = e.charCodeAt(t);
  if ((n === 43 || n === 45) && (n = e.charCodeAt(t += 1)), lv(n) && (t = fbe(e, t + 1), n = e.charCodeAt(t)), n === 46 && lv(e.charCodeAt(t + 1)) && (t += 2, t = fbe(e, t)), _v(e, t, 101)) {
    let r = 0;
    n = e.charCodeAt(t + 1), (n === 45 || n === 43) && (r = 1, n = e.charCodeAt(t + 2)), lv(n) && (t = fbe(e, t + 1 + r + 1));
  }
  return t;
}

function pbe(e, t) {
  for (; t < e.length; t++) {
    let n = e.charCodeAt(t);
    if (n === 41) {
      t++;
      break;
    }
    mv(n, gv(e, t + 1)) && (t = bv(e, t));
  }
  return t;
}

function mbe(e) {
  if (e.length === 1 && !uv(e.charCodeAt(0))) return e[0];
  let t = parseInt(e, 16);
  return (t === 0 || t >= 55296 && t <= 57343 || t > 1114111) && (t = 65533), String.fromCodePoint(t);
}

var hbe = [`EOF-token`, `ident-token`, `function-token`, `at-keyword-token`, `hash-token`, `string-token`, `bad-string-token`, `url-token`, `bad-url-token`, `delim-token`, `number-token`, `percentage-token`, `dimension-token`, `whitespace-token`, `CDO-token`, `CDC-token`, `colon-token`, `semicolon-token`, `comma-token`, `[-token`, `]-token`, `(-token`, `)-token`, `{-token`, `}-token`];
var gbe = 16384;
function Cv(e = null, t) {
  return e === null || e.length < t ? new Uint32Array(Math.max(t + 1024, gbe)) : e;
}

var _be = 10;
var vbe = 12;
var ybe = 13;
function bbe(e) {
  let t = e.source,
    n = t.length,
    r = t.length > 0 ? sbe(t.charCodeAt(0)) : 0,
    i = Cv(e.lines, n),
    a = Cv(e.columns, n),
    o = e.startLine,
    s = e.startColumn;
  for (let e = r; e < n; e++) {
    let r = t.charCodeAt(e);
    i[e] = o, a[e] = s++, (r === _be || r === ybe || r === vbe) && (r === ybe && e + 1 < n && t.charCodeAt(e + 1) === _be && (e++, i[e] = o, a[e] = s), o++, s = 1);
  }
  i[n] = o, a[n] = s, e.lines = i, e.columns = a, e.computed = true;
}

var xbe = class {
  constructor() {
    this.lines = null, this.columns = null, this.computed = false;
  }
  setSource(e, t = 0, n = 1, r = 1) {
    this.source = e, this.startOffset = t, this.startLine = n, this.startColumn = r, this.computed = false;
  }
  getLocation(e, t) {
    return this.computed || bbe(this), {
      source: t,
      offset: this.startOffset + e,
      line: this.lines[e],
      column: this.columns[e]
    };
  }
  getLocationRange(e, t, n) {
    return this.computed || bbe(this), {
      source: n,
      start: {
        offset: this.startOffset + e,
        line: this.lines[e],
        column: this.columns[e]
      },
      end: {
        offset: this.startOffset + t,
        line: this.lines[t],
        column: this.columns[t]
      }
    };
  }
};
var wv = 0xffffff;
var Tv = 24;
var Sbe = new Map([[2, 22], [21, 22], [19, 20], [23, 24]]);
var Cbe = class {
  constructor(e, t) {
    this.setSource(e, t);
  }
  reset() {
    this.eof = false, this.tokenIndex = -1, this.tokenType = 0, this.tokenStart = this.firstCharOffset, this.tokenEnd = this.firstCharOffset;
  }
  setSource(e = ``, t = () => {}) {
    e = String(e || ``);
    let n = e.length,
      r = Cv(this.offsetAndType, e.length + 1),
      i = Cv(this.balance, e.length + 1),
      a = 0,
      o = 0,
      s = 0,
      c = -1;
    for (this.offsetAndType = null, this.balance = null, t(e, (e, t, l) => {
      switch (e) {
        default:
          i[a] = n;
          break;
        case o:
          {
            let e = s & wv;
            for (s = i[e], o = s >> Tv, i[a] = e, i[e++] = a; e < a; e++) i[e] === n && (i[e] = a);
            break;
          }
        case 21:
        case 2:
        case 19:
        case 23:
          i[a] = s, o = Sbe.get(e), s = o << Tv | a;
      }
      r[a++] = e << Tv | l, c === -1 && (c = t);
    }), r[a] = 0 << Tv | n, i[a] = n, i[n] = n; s !== 0;) {
      let e = s & wv;
      s = i[e], i[e] = n;
    }
    this.source = e, this.firstCharOffset = c === -1 ? 0 : c, this.tokenCount = a, this.offsetAndType = r, this.balance = i, this.reset(), this.next();
  }
  lookupType(e) {
    return e += this.tokenIndex, e < this.tokenCount ? this.offsetAndType[e] >> Tv : 0;
  }
  lookupOffset(e) {
    return e += this.tokenIndex, e < this.tokenCount ? this.offsetAndType[e - 1] & wv : this.source.length;
  }
  lookupValue(e, t) {
    return e += this.tokenIndex, e < this.tokenCount && vv(this.source, this.offsetAndType[e - 1] & wv, this.offsetAndType[e] & wv, t);
  }
  getTokenStart(e) {
    return e === this.tokenIndex ? this.tokenStart : e > 0 ? e < this.tokenCount ? this.offsetAndType[e - 1] & wv : this.offsetAndType[this.tokenCount] & wv : this.firstCharOffset;
  }
  substrToCursor(e) {
    return this.source.substring(e, this.tokenStart);
  }
  isBalanceEdge(e) {
    return this.balance[this.tokenIndex] < e;
  }
  isDelim(e, t) {
    return t ? this.lookupType(t) === 9 && this.source.charCodeAt(this.lookupOffset(t)) === e : this.tokenType === 9 && this.source.charCodeAt(this.tokenStart) === e;
  }
  skip(e) {
    let t = this.tokenIndex + e;
    t < this.tokenCount ? (this.tokenIndex = t, this.tokenStart = this.offsetAndType[t - 1] & wv, t = this.offsetAndType[t], this.tokenType = t >> Tv, this.tokenEnd = t & wv) : (this.tokenIndex = this.tokenCount, this.next());
  }
  next() {
    let e = this.tokenIndex + 1;
    e < this.tokenCount ? (this.tokenIndex = e, this.tokenStart = this.tokenEnd, e = this.offsetAndType[e], this.tokenType = e >> Tv, this.tokenEnd = e & wv) : (this.eof = true, this.tokenIndex = this.tokenCount, this.tokenType = 0, this.tokenStart = this.tokenEnd = this.source.length);
  }
  skipSC() {
    for (; this.tokenType === 13 || this.tokenType === 25;) this.next();
  }
  skipUntilBalanced(e, t) {
    let n = e,
      r,
      i;
    e: for (; n < this.tokenCount && (r = this.balance[n], !(r < e)); n++) switch (i = n > 0 ? this.offsetAndType[n - 1] & wv : this.firstCharOffset, t(this.source.charCodeAt(i))) {
      case 1:
        break e;
      case 2:
        n++;
        break e;
      default:
        this.balance[r] === n && (n = r);
    }
    this.skip(n - this.tokenIndex);
  }
  forEachToken(e) {
    for (let t = 0, n = this.firstCharOffset; t < this.tokenCount; t++) {
      let r = n,
        i = this.offsetAndType[t],
        a = i & wv,
        o = i >> Tv;
      n = a, e(o, r, a, t);
    }
  }
  dump() {
    let e = Array(this.tokenCount);
    return this.forEachToken((t, n, r, i) => {
      e[i] = {
        idx: i,
        type: hbe[t],
        chunk: this.source.substring(n, r),
        balance: this.balance[i]
      };
    }), e;
  }
};
function Ev(e, t) {
  function n(t) {
    return t < s ? e.charCodeAt(t) : 0;
  }
  function r() {
    l = Sv(e, l), hv(n(l), n(l + 1), n(l + 2)) ? (u = 12, l = xv(e, l)) : n(l) === 37 ? (u = 11, l++) : u = 10;
  }
  function i() {
    let t = l;
    if (l = xv(e, l), vv(e, t, l, `url`) && n(l) === 40) {
      if (l = yv(e, l + 1), n(l) === 34 || n(l) === 39) {
        u = 2, l = t + 4;
        return;
      }
      o();
    } else n(l) === 40 ? (u = 2, l++) : u = 1;
  }
  function a(t) {
    for (t ||= n(l++), u = 5; l < e.length; l++) {
      let r = e.charCodeAt(l);
      switch (lbe(r)) {
        case t:
          l++;
          return;
        case 130:
          if (fv(r)) {
            l += ube(e, l, r), u = 6;
            return;
          }
          break;
        case 92:
          if (l === e.length - 1) break;
          let i = n(l + 1);
          fv(i) ? l += ube(e, l + 1, i) : mv(r, i) && (l = bv(e, l) - 1);
      }
    }
  }
  function o() {
    for (u = 7, l = yv(e, l); l < e.length; l++) {
      let t = e.charCodeAt(l);
      switch (lbe(t)) {
        case 41:
          l++;
          return;
        case 130:
          if (l = yv(e, l), n(l) === 41 || l >= e.length) {
            l < e.length && l++;
            return;
          }
          l = pbe(e, l), u = 8;
          return;
        case 34:
        case 39:
        case 40:
        case 133:
          l = pbe(e, l), u = 8;
          return;
        case 92:
          if (mv(t, n(l + 1))) {
            l = bv(e, l) - 1;
            break;
          }
          l = pbe(e, l), u = 8;
          return;
      }
    }
  }
  e = String(e || ``);
  let s = e.length,
    c = sbe(n(0)),
    l = c,
    u;
  for (; l < s;) {
    let o = e.charCodeAt(l);
    switch (lbe(o)) {
      case 130:
        u = 13, l = yv(e, l + 1);
        break;
      case 34:
        a();
        break;
      case 35:
        ibe(n(l + 1)) || mv(n(l + 1), n(l + 2)) ? (u = 4, l = xv(e, l + 1)) : (u = 9, l++);
        break;
      case 39:
        a();
        break;
      case 40:
        u = 21, l++;
        break;
      case 41:
        u = 22, l++;
        break;
      case 43:
        obe(o, n(l + 1), n(l + 2)) ? r() : (u = 9, l++);
        break;
      case 44:
        u = 18, l++;
        break;
      case 45:
        obe(o, n(l + 1), n(l + 2)) ? r() : n(l + 1) === 45 && n(l + 2) === 62 ? (u = 15, l += 3) : hv(o, n(l + 1), n(l + 2)) ? i() : (u = 9, l++);
        break;
      case 46:
        obe(o, n(l + 1), n(l + 2)) ? r() : (u = 9, l++);
        break;
      case 47:
        n(l + 1) === 42 ? (u = 25, l = e.indexOf(`*/`, l + 2), l = l === -1 ? e.length : l + 2) : (u = 9, l++);
        break;
      case 58:
        u = 16, l++;
        break;
      case 59:
        u = 17, l++;
        break;
      case 60:
        n(l + 1) === 33 && n(l + 2) === 45 && n(l + 3) === 45 ? (u = 14, l += 4) : (u = 9, l++);
        break;
      case 64:
        hv(n(l + 1), n(l + 2), n(l + 3)) ? (u = 3, l = xv(e, l + 1)) : (u = 9, l++);
        break;
      case 91:
        u = 19, l++;
        break;
      case 92:
        mv(o, n(l + 1)) ? i() : (u = 9, l++);
        break;
      case 93:
        u = 20, l++;
        break;
      case 123:
        u = 23, l++;
        break;
      case 125:
        u = 24, l++;
        break;
      case 131:
        r();
        break;
      case 132:
        i();
        break;
      default:
        u = 9, l++;
    }
    t(u, c, c = l);
  }
}

var Dv = null;
var Ov = class e {
  static createItem(e) {
    return {
      prev: null,
      next: null,
      data: e
    };
  }
  constructor() {
    this.head = null, this.tail = null, this.cursor = null;
  }
  createItem(t) {
    return e.createItem(t);
  }
  allocateCursor(e, t) {
    let n;
    return Dv === null ? n = {
      prev: e,
      next: t,
      cursor: this.cursor
    } : (n = Dv, Dv = Dv.cursor, n.prev = e, n.next = t, n.cursor = this.cursor), this.cursor = n, n;
  }
  releaseCursor() {
    let {
      cursor: e
    } = this;
    this.cursor = e.cursor, e.prev = null, e.next = null, e.cursor = Dv, Dv = e;
  }
  updateCursors(e, t, n, r) {
    let {
      cursor: i
    } = this;
    for (; i !== null;) i.prev === e && (i.prev = t), i.next === n && (i.next = r), i = i.cursor;
  }
  *[Symbol.iterator]() {
    for (let e = this.head; e !== null; e = e.next) yield e.data;
  }
  get size() {
    let e = 0;
    for (let t = this.head; t !== null; t = t.next) e++;
    return e;
  }
  get isEmpty() {
    return this.head === null;
  }
  get first() {
    return this.head && this.head.data;
  }
  get last() {
    return this.tail && this.tail.data;
  }
  fromArray(t) {
    let n = null;
    this.head = null;
    for (let r of t) {
      let t = e.createItem(r);
      n === null ? this.head = t : n.next = t, t.prev = n, n = t;
    }
    return this.tail = n, this;
  }
  toArray() {
    return [...this];
  }
  toJSON() {
    return [...this];
  }
  forEach(e, t = this) {
    let n = this.allocateCursor(null, this.head);
    for (; n.next !== null;) {
      let r = n.next;
      n.next = r.next, e.call(t, r.data, r, this);
    }
    this.releaseCursor();
  }
  forEachRight(e, t = this) {
    let n = this.allocateCursor(this.tail, null);
    for (; n.prev !== null;) {
      let r = n.prev;
      n.prev = r.prev, e.call(t, r.data, r, this);
    }
    this.releaseCursor();
  }
  reduce(e, t, n = this) {
    let r = this.allocateCursor(null, this.head),
      i = t,
      a;
    for (; r.next !== null;) a = r.next, r.next = a.next, i = e.call(n, i, a.data, a, this);
    return this.releaseCursor(), i;
  }
  reduceRight(e, t, n = this) {
    let r = this.allocateCursor(this.tail, null),
      i = t,
      a;
    for (; r.prev !== null;) a = r.prev, r.prev = a.prev, i = e.call(n, i, a.data, a, this);
    return this.releaseCursor(), i;
  }
  some(e, t = this) {
    for (let n = this.head; n !== null; n = n.next) if (e.call(t, n.data, n, this)) return true;
    return false;
  }
  map(t, n = this) {
    let r = new e();
    for (let e = this.head; e !== null; e = e.next) r.appendData(t.call(n, e.data, e, this));
    return r;
  }
  filter(t, n = this) {
    let r = new e();
    for (let e = this.head; e !== null; e = e.next) t.call(n, e.data, e, this) && r.appendData(e.data);
    return r;
  }
  nextUntil(e, t, n = this) {
    if (e === null) return;
    let r = this.allocateCursor(null, e);
    for (; r.next !== null;) {
      let e = r.next;
      if (r.next = e.next, t.call(n, e.data, e, this)) break;
    }
    this.releaseCursor();
  }
  prevUntil(e, t, n = this) {
    if (e === null) return;
    let r = this.allocateCursor(e, null);
    for (; r.prev !== null;) {
      let e = r.prev;
      if (r.prev = e.prev, t.call(n, e.data, e, this)) break;
    }
    this.releaseCursor();
  }
  clear() {
    this.head = null, this.tail = null;
  }
  copy() {
    let t = new e();
    for (let e of this) t.appendData(e);
    return t;
  }
  prepend(e) {
    return this.updateCursors(null, e, this.head, e), this.head === null ? this.tail = e : (this.head.prev = e, e.next = this.head), this.head = e, this;
  }
  prependData(t) {
    return this.prepend(e.createItem(t));
  }
  append(e) {
    return this.insert(e);
  }
  appendData(t) {
    return this.insert(e.createItem(t));
  }
  insert(e, t = null) {
    if (t !== null) {
      if (this.updateCursors(t.prev, e, t, e), t.prev === null) {
        if (this.head !== t) throw Error(`before doesn't belong to list`);
        this.head = e, t.prev = e, e.next = t, this.updateCursors(null, e);
      } else t.prev.next = e, e.prev = t.prev, t.prev = e, e.next = t;
    } else this.updateCursors(this.tail, e, null, e), this.tail === null ? this.head = e : (this.tail.next = e, e.prev = this.tail), this.tail = e;
    return this;
  }
  insertData(t, n) {
    return this.insert(e.createItem(t), n);
  }
  remove(e) {
    if (this.updateCursors(e, e.prev, e, e.next), e.prev !== null) e.prev.next = e.next;else {
      if (this.head !== e) throw Error(`item doesn't belong to list`);
      this.head = e.next;
    }
    if (e.next !== null) e.next.prev = e.prev;else {
      if (this.tail !== e) throw Error(`item doesn't belong to list`);
      this.tail = e.prev;
    }
    return e.prev = null, e.next = null, e;
  }
  push(t) {
    this.insert(e.createItem(t));
  }
  pop() {
    return this.tail === null ? null : this.remove(this.tail);
  }
  unshift(t) {
    this.prepend(e.createItem(t));
  }
  shift() {
    return this.head === null ? null : this.remove(this.head);
  }
  prependList(e) {
    return this.insertList(e, this.head);
  }
  appendList(e) {
    return this.insertList(e);
  }
  insertList(e, t) {
    return e.head === null || (t == null ? (this.updateCursors(this.tail, e.tail, null, e.head), this.tail === null ? this.head = e.head : (this.tail.next = e.head, e.head.prev = this.tail), this.tail = e.tail) : (this.updateCursors(t.prev, e.tail, t, e.head), t.prev === null ? this.head = e.head : (t.prev.next = e.head, e.head.prev = t.prev), t.prev = e.tail, e.tail.next = t), e.head = null, e.tail = null), this;
  }
  replace(e, t) {
    `head` in t ? this.insertList(t, e) : this.insert(t, e), this.remove(e);
  }
};
function kv(e, t) {
  let n = Object.create(SyntaxError.prototype),
    r = Error();
  return Object.assign(n, {
    name: e,
    message: t,
    get stack() {
      return (r.stack || ``).replace(/^(.+\n){1,3}/, `${e}: ${t}\n`);
    }
  });
}

var wbe = 100;
var Tbe = 60;
var Ebe = `    `;
function Dbe({
  source: e,
  line: t,
  column: n
}, r) {
  function i(e, t) {
    return a.slice(e, t).map((t, n) => String(e + n + 1).padStart(c) + ` |` + t).join(`
`);
  }
  let a = e.split(/\r\n?|\n|\f/),
    o = Math.max(1, t - r) - 1,
    s = Math.min(t + r, a.length + 1),
    c = Math.max(4, String(s).length) + 1,
    l = 0;
  n += 3 * (a[t - 1].substr(0, n - 1).match(/\t/g) || []).length, n > wbe && (l = n - Tbe + 3, n = 58);
  for (let e = o; e <= s; e++) e >= 0 && e < a.length && (a[e] = a[e].replace(/\t/g, Ebe), a[e] = (l > 0 && a[e].length > l ? `…` : ``) + a[e].substr(l, 98) + (a[e].length > l + wbe - 1 ? `…` : ``));
  return [i(o, t), Array(n + c + 2).join(`-`) + `^`, i(t, s)].filter(Boolean).join(`
`);
}

function Obe(e, t, n, r, i) {
  return Object.assign(kv(`SyntaxError`, e), {
    source: t,
    offset: n,
    line: r,
    column: i,
    sourceFragment(e) {
      return Dbe({
        source: t,
        line: r,
        column: i
      }, isNaN(e) ? 0 : e);
    },
    get formattedMessage() {
      return `Parse error: ${e}\n` + Dbe({
        source: t,
        line: r,
        column: i
      }, 2);
    }
  });
}

function kbe(e) {
  let t = this.createList(),
    n = false,
    r = {
      recognizer: e
    };
  for (; !this.eof;) {
    switch (this.tokenType) {
      case 25:
        this.next();
        continue;
      case 13:
        n = true, this.next();
        continue;
    }
    let i = e.getNode.call(this, r);
    if (i === void 0) break;
    n &&= (e.onWhiteSpace && e.onWhiteSpace.call(this, i, t, r), false), t.push(i);
  }
  return n && e.onWhiteSpace && e.onWhiteSpace.call(this, null, t, r), t;
}

var Abe = () => {};
var jbe = 33;
var Mbe = 35;
var Nbe = 59;
var Pbe = 123;
var Fbe = 0;
function Ibe(e) {
  return function () {
    return this[e]();
  };
}

function Lbe(e) {
  let t = Object.create(null);
  for (let n in e) {
    let r = e[n],
      i = r.parse || r;
    i && (t[n] = i);
  }
  return t;
}

function Rbe(e) {
  let t = {
    context: Object.create(null),
    scope: Object.assign(Object.create(null), e.scope),
    atrule: Lbe(e.atrule),
    pseudo: Lbe(e.pseudo),
    node: Lbe(e.node)
  };
  for (let n in e.parseContext) switch (typeof e.parseContext[n]) {
    case `function`:
      t.context[n] = e.parseContext[n];
      break;
    case `string`:
      t.context[n] = Ibe(e.parseContext[n]);
  }
  return {
    config: t,
    ...t,
    ...t.node
  };
}

function zbe(e) {
  let t = ``,
    n = `<unknown>`,
    r = false,
    i = Abe,
    a = false,
    o = new xbe(),
    s = Object.assign(new Cbe(), Rbe(e || {}), {
      parseAtrulePrelude: true,
      parseRulePrelude: true,
      parseValue: true,
      parseCustomProperty: false,
      readSequence: kbe,
      consumeUntilBalanceEnd: () => 0,
      consumeUntilLeftCurlyBracket(e) {
        return +(e === Pbe);
      },
      consumeUntilLeftCurlyBracketOrSemicolon(e) {
        return +(e === Pbe || e === Nbe);
      },
      consumeUntilExclamationMarkOrSemicolon(e) {
        return +(e === jbe || e === Nbe);
      },
      consumeUntilSemicolonIncluded(e) {
        return e === Nbe ? 2 : 0;
      },
      createList() {
        return new Ov();
      },
      createSingleNodeList(e) {
        return new Ov().appendData(e);
      },
      getFirstListNode(e) {
        return e && e.first;
      },
      getLastListNode(e) {
        return e && e.last;
      },
      parseWithFallback(e, t) {
        let n = this.tokenIndex;
        try {
          return e.call(this);
        } catch (e) {
          if (a) throw e;
          let r = t.call(this, n);
          return a = true, i(e, r), a = false, r;
        }
      },
      lookupNonWSType(e) {
        let t;
        do if (t = this.lookupType(e++), t !== 13) return t; while (t !== Fbe);
        return Fbe;
      },
      charCodeAt(e) {
        return e >= 0 && e < t.length ? t.charCodeAt(e) : 0;
      },
      substring(e, n) {
        return t.substring(e, n);
      },
      substrToCursor(e) {
        return this.source.substring(e, this.tokenStart);
      },
      cmpChar(e, n) {
        return _v(t, e, n);
      },
      cmpStr(e, n, r) {
        return vv(t, e, n, r);
      },
      consume(e) {
        let t = this.tokenStart;
        return this.eat(e), this.substrToCursor(t);
      },
      consumeFunctionName() {
        let e = t.substring(this.tokenStart, this.tokenEnd - 1);
        return this.eat(2), e;
      },
      consumeNumber(e) {
        let n = t.substring(this.tokenStart, Sv(t, this.tokenStart));
        return this.eat(e), n;
      },
      eat(e) {
        if (this.tokenType !== e) {
          let t = hbe[e].slice(0, -6).replace(/-/g, ` `).replace(/^./, e => e.toUpperCase()),
            n = `${/[[\](){}]/.test(t) ? `"${t}"` : t} is expected`,
            r = this.tokenStart;
          switch (e) {
            case 1:
              this.tokenType === 2 || this.tokenType === 7 ? (r = this.tokenEnd - 1, n = `Identifier is expected but function found`) : n = `Identifier is expected`;
              break;
            case 4:
              this.isDelim(Mbe) && (this.next(), r++, n = `Name is expected`);
              break;
            case 11:
              this.tokenType === 10 && (r = this.tokenEnd, n = `Percent sign is expected`);
          }
          this.error(n, r);
        }
        this.next();
      },
      eatIdent(e) {
        (this.tokenType !== 1 || this.lookupValue(0, e) === false) && this.error(`Identifier "${e}" is expected`), this.next();
      },
      eatDelim(e) {
        this.isDelim(e) || this.error(`Delim "${String.fromCharCode(e)}" is expected`), this.next();
      },
      getLocation(e, t) {
        return r ? o.getLocationRange(e, t, n) : null;
      },
      getLocationFromList(e) {
        if (r) {
          let t = this.getFirstListNode(e),
            r = this.getLastListNode(e);
          return o.getLocationRange(t === null ? this.tokenStart : t.loc.start.offset - o.startOffset, r === null ? this.tokenStart : r.loc.end.offset - o.startOffset, n);
        }
        return null;
      },
      error(e, n) {
        let r = n !== void 0 && n < t.length ? o.getLocation(n) : this.eof ? o.getLocation(dbe(t, t.length - 1)) : o.getLocation(this.tokenStart);
        throw new Obe(e || `Unexpected input`, t, r.offset, r.line, r.column);
      }
    });
  return Object.assign(function (e, c) {
    t = e, c ||= {}, s.setSource(t, Ev), o.setSource(t, c.offset, c.line, c.column), n = c.filename || `<unknown>`, r = !!c.positions, i = typeof c.onParseError == `function` ? c.onParseError : Abe, a = false, s.parseAtrulePrelude = `parseAtrulePrelude` in c ? !!c.parseAtrulePrelude : true, s.parseRulePrelude = `parseRulePrelude` in c ? !!c.parseRulePrelude : true, s.parseValue = `parseValue` in c ? !!c.parseValue : true, s.parseCustomProperty = `parseCustomProperty` in c && !!c.parseCustomProperty;
    let {
      context: l = `default`,
      onComment: u
    } = c;
    if (!(l in s.context)) throw Error("Unknown context `" + l + "`");
    typeof u == `function` && s.forEachToken((e, n, r) => {
      if (e === 25) {
        let e = s.getLocation(n, r),
          i = vv(t, r - 2, r, `*/`) ? t.slice(n + 2, r - 2) : t.slice(n + 2, r);
        u(i, e);
      }
    });
    let d = s.context[l].call(s, c);
    return s.eof || s.error(), d;
  }, {
    SyntaxError: Obe,
    config: s.config
  });
}

var Bbe = new Set([`Atrule`, `Selector`, `Declaration`]);
function Vbe(e) {
  let t = new Ehe.SourceMapGenerator(),
    n = {
      line: 1,
      column: 0
    },
    r = {
      line: 0,
      column: 0
    },
    i = {
      line: 1,
      column: 0
    },
    a = {
      generated: i
    },
    o = 1,
    s = 0,
    c = false,
    l = e.node;
  e.node = function (e) {
    if (e.loc && e.loc.start && Bbe.has(e.type)) {
      let l = e.loc.start.line,
        u = e.loc.start.column - 1;
      (r.line !== l || r.column !== u) && (r.line = l, r.column = u, n.line = o, n.column = s, c && (c = false, (n.line !== i.line || n.column !== i.column) && t.addMapping(a)), c = true, t.addMapping({
        source: e.loc.source,
        original: r,
        generated: n
      }));
    }
    l.call(this, e), c && Bbe.has(e.type) && (i.line = o, i.column = s);
  };
  let u = e.emit;
  e.emit = function (e, t, n) {
    for (let t = 0; t < e.length; t++) e.charCodeAt(t) === 10 ? (o++, s = 0) : s++;
    u(e, t, n);
  };
  let d = e.result;
  return e.result = function () {
    return c && t.addMapping(a), {
      css: d(),
      map: t
    };
  }, e;
}

var Hbe = defineExports({
  safe: () => Xbe,
  spec: () => Ybe
});
var Ube = 43;
var Wbe = 45;
var Gbe = (e, t) => {
  if (e === 9 && (e = t), typeof e == `string`) {
    let t = e.charCodeAt(0);
    return t > 127 ? 32768 : t << 8;
  }
  return e;
};
var Kbe = [[1, 1], [1, 2], [1, 7], [1, 8], [1, `-`], [1, 10], [1, 11], [1, 12], [1, 15], [1, 21], [3, 1], [3, 2], [3, 7], [3, 8], [3, `-`], [3, 10], [3, 11], [3, 12], [3, 15], [4, 1], [4, 2], [4, 7], [4, 8], [4, `-`], [4, 10], [4, 11], [4, 12], [4, 15], [12, 1], [12, 2], [12, 7], [12, 8], [12, `-`], [12, 10], [12, 11], [12, 12], [12, 15], [`#`, 1], [`#`, 2], [`#`, 7], [`#`, 8], [`#`, `-`], [`#`, 10], [`#`, 11], [`#`, 12], [`#`, 15], [`-`, 1], [`-`, 2], [`-`, 7], [`-`, 8], [`-`, `-`], [`-`, 10], [`-`, 11], [`-`, 12], [`-`, 15], [10, 1], [10, 2], [10, 7], [10, 8], [10, 10], [10, 11], [10, 12], [10, `%`], [10, 15], [`@`, 1], [`@`, 2], [`@`, 7], [`@`, 8], [`@`, `-`], [`@`, 15], [`.`, 10], [`.`, 11], [`.`, 12], [`+`, 10], [`+`, 11], [`+`, 12], [`/`, `*`]];
var qbe = Kbe.concat([[1, 4], [12, 4], [4, 4], [3, 21], [3, 5], [3, 16], [11, 11], [11, 12], [11, 2], [11, `-`], [22, 1], [22, 2], [22, 11], [22, 12], [22, 4], [22, `-`]]);
function Jbe(e) {
  let t = new Set(e.map(([e, t]) => Gbe(e) << 16 | Gbe(t)));
  return function (e, n, r) {
    let i = Gbe(n, r),
      a = r.charCodeAt(0);
    return (a === Wbe && n !== 1 && n !== 2 && n !== 15 || a === Ube ? t.has(e << 16 | a << 8) : t.has(e << 16 | i)) && this.emit(` `, 13, true), i;
  };
}

var Ybe = Jbe(Kbe);
var Xbe = Jbe(qbe);
var Zbe = 92;
function Qbe(e, t) {
  if (typeof t == `function`) {
    let n = null;
    e.children.forEach(e => {
      n !== null && t.call(this, n), this.node(e), n = e;
    });
  } else e.children.forEach(this.node, this);
}

function $be(e) {
  Ev(e, (t, n, r) => {
    this.token(t, e.slice(n, r));
  });
}

function e8e(e) {
  let t = new Map();
  for (let n in e.node) {
    let r = e.node[n];
    typeof (r.generate || r) == `function` && t.set(n, r.generate || r);
  }
  return function (e, n) {
    let r = ``,
      i = 0,
      a = {
        node(e) {
          if (t.has(e.type)) t.get(e.type).call(o, e);else throw Error(`Unknown node type: ` + e.type);
        },
        tokenBefore: Xbe,
        token(e, t) {
          i = this.tokenBefore(i, e, t), this.emit(t, e, false), e === 9 && t.charCodeAt(0) === Zbe && this.emit(`
`, 13, true);
        },
        emit(e) {
          r += e;
        },
        result() {
          return r;
        }
      };
    n && (typeof n.decorator == `function` && (a = n.decorator(a)), n.sourceMap && (a = Vbe(a)), n.mode in Hbe && (a.tokenBefore = Hbe[n.mode]));
    let o = {
      node: e => a.node(e),
      children: Qbe,
      token: (e, t) => a.token(e, t),
      tokenize: $be
    };
    return a.node(e), a.result();
  };
}

function t8e(e) {
  return {
    fromPlainObject(t) {
      return e(t, {
        enter(e) {
          e.children && !(e.children instanceof Ov) && (e.children = new Ov().fromArray(e.children));
        }
      }), t;
    },
    toPlainObject(t) {
      return e(t, {
        leave(e) {
          e.children && e.children instanceof Ov && (e.children = e.children.toArray());
        }
      }), t;
    }
  };
}

var {
  hasOwnProperty: n8e
} = Object.prototype;
var Av = function () {};
function r8e(e) {
  return typeof e == `function` ? e : Av;
}

function i8e(e, t) {
  return function (n, r, i) {
    n.type === t && e.call(this, n, r, i);
  };
}

function a8e(e, t) {
  let n = t.structure,
    r = [];
  for (let e in n) {
    if (n8e.call(n, e) === false) continue;
    let t = n[e],
      i = {
        name: e,
        type: false,
        nullable: false
      };
    Array.isArray(t) || (t = [t]);
    for (let e of t) e === null ? i.nullable = true : typeof e == `string` ? i.type = `node` : Array.isArray(e) && (i.type = `list`);
    i.type && r.push(i);
  }
  return r.length ? {
    context: t.walkContext,
    fields: r
  } : null;
}

function o8e(e) {
  let t = {};
  for (let n in e.node) if (n8e.call(e.node, n)) {
    let r = e.node[n];
    if (!r.structure) throw Error("Missed `structure` field in `" + n + "` node type definition");
    t[n] = a8e(n, r);
  }
  return t;
}

function s8e(e, t) {
  let n = e.fields.slice(),
    r = e.context,
    i = typeof r == `string`;
  return t && n.reverse(), function (e, a, o, s) {
    let c;
    i && (c = a[r], a[r] = e);
    for (let r of n) {
      let n = e[r.name];
      if (!r.nullable || n) {
        if (r.type === `list`) {
          if (t ? n.reduceRight(s, false) : n.reduce(s, false)) return true;
        } else if (o(n)) return true;
      }
    }
    i && (a[r] = c);
  };
}

function c8e({
  StyleSheet: e,
  Atrule: t,
  Rule: n,
  Block: r,
  DeclarationList: i
}) {
  return {
    Atrule: {
      StyleSheet: e,
      Atrule: t,
      Rule: n,
      Block: r
    },
    Rule: {
      StyleSheet: e,
      Atrule: t,
      Rule: n,
      Block: r
    },
    Declaration: {
      StyleSheet: e,
      Atrule: t,
      Rule: n,
      Block: r,
      DeclarationList: i
    }
  };
}

function l8e(e) {
  let t = o8e(e),
    n = {},
    r = {},
    i = Symbol(`break-walk`),
    a = Symbol(`skip-node`);
  for (let e in t) n8e.call(t, e) && t[e] !== null && (n[e] = s8e(t[e], false), r[e] = s8e(t[e], true));
  let o = c8e(n),
    s = c8e(r),
    c = function (e, c) {
      function l(e, t, n) {
        let r = u.call(m, e, t, n);
        return r === i || r !== a && !!(f.hasOwnProperty(e.type) && f[e.type](e, m, l, p) || d.call(m, e, t, n) === i);
      }
      let u = Av,
        d = Av,
        f = n,
        p = (e, t, n, r) => e || l(t, n, r),
        m = {
          break: i,
          skip: a,
          root: e,
          stylesheet: null,
          atrule: null,
          atrulePrelude: null,
          rule: null,
          selector: null,
          block: null,
          declaration: null,
          function: null
        };
      if (typeof c == `function`) u = c;else if (c && (u = r8e(c.enter), d = r8e(c.leave), c.reverse && (f = r), c.visit)) {
        if (o.hasOwnProperty(c.visit)) f = c.reverse ? s[c.visit] : o[c.visit];else if (!t.hasOwnProperty(c.visit)) throw Error("Bad value `" + c.visit + "` for `visit` option (should be: " + Object.keys(t).sort().join(`, `) + `)`);
        u = i8e(u, c.visit), d = i8e(d, c.visit);
      }
      if (u === Av && d === Av) throw Error("Neither `enter` nor `leave` walker handler is set or both aren't a function");
      l(e);
    };
  return c.break = i, c.skip = a, c.find = function (e, t) {
    let n = null;
    return c(e, function (e, r, a) {
      if (t.call(this, e, r, a)) return n = e, i;
    }), n;
  }, c.findLast = function (e, t) {
    let n = null;
    return c(e, {
      reverse: true,
      enter(e, r, a) {
        if (t.call(this, e, r, a)) return n = e, i;
      }
    }), n;
  }, c.findAll = function (e, t) {
    let n = [];
    return c(e, function (e, r, i) {
      t.call(this, e, r, i) && n.push(e);
    }), n;
  }, c;
}

function u8e(e) {
  return e;
}

function d8e(e) {
  let {
    min: t,
    max: n,
    comma: r
  } = e;
  return t === 0 && n === 0 ? r ? `#?` : `*` : t === 0 && n === 1 ? `?` : t === 1 && n === 0 ? r ? `#` : `+` : t === 1 && n === 1 ? `` : (r ? `#` : ``) + (t === n ? `{` + t + `}` : `{` + t + `,` + (n === 0 ? `` : n) + `}`);
}

function f8e(e) {
  if (e.type === `Range`) return ` [` + (e.min === null ? `-∞` : e.min) + `,` + (e.max === null ? `∞` : e.max) + `]`;
  throw Error("Unknown node type `" + e.type + "`");
}

function p8e(e, t, n, r) {
  let i = e.combinator === ` ` || r ? e.combinator : ` ` + e.combinator + ` `,
    a = e.terms.map(e => m8e(e, t, n, r)).join(i);
  return e.explicit || n ? (r || a[0] === `,` ? `[` : `[ `) + a + (r ? `]` : ` ]`) : a;
}

function m8e(e, t, n, r) {
  let i;
  switch (e.type) {
    case `Group`:
      i = p8e(e, t, n, r) + (e.disallowEmpty ? `!` : ``);
      break;
    case `Multiplier`:
      return m8e(e.term, t, n, r) + t(d8e(e), e);
    case `Type`:
      i = `<` + e.name + (e.opts ? t(f8e(e.opts), e.opts) : ``) + `>`;
      break;
    case `Property`:
      i = `<'` + e.name + `'>`;
      break;
    case `Keyword`:
      i = e.name;
      break;
    case `AtKeyword`:
      i = `@` + e.name;
      break;
    case `Function`:
      i = e.name + `(`;
      break;
    case `String`:
    case `Token`:
      i = e.value;
      break;
    case `Comma`:
      i = `,`;
      break;
    default:
      throw Error("Unknown node type `" + e.type + "`");
  }
  return t(i, e);
}

function h8e(e, t) {
  let n = u8e,
    r = false,
    i = false;
  return typeof t == `function` ? n = t : t && (r = !!t.forceBraces, i = !!t.compact, typeof t.decorate == `function` && (n = t.decorate)), m8e(e, n, r, i);
}

var g8e = {
  offset: 0,
  line: 1,
  column: 1
};
function _8e(e, t) {
  let n = e.tokens,
    r = e.longestMatch,
    i = r < n.length && n[r].node || null,
    a = i === t ? null : i,
    o = 0,
    s = 0,
    c = 0,
    l = ``,
    u,
    d;
  for (let e = 0; e < n.length; e++) {
    let t = n[e].value;
    e === r && (s = t.length, o = l.length), a !== null && n[e].node === a && (e <= r ? c++ : c = 0), l += t;
  }
  return r === n.length || c > 1 ? (u = jv(a || t, `end`) || Mv(g8e, l), d = Mv(u)) : (u = jv(a, `start`) || Mv(jv(t, `start`) || g8e, l.slice(0, o)), d = jv(a, `end`) || Mv(u, l.substr(o, s))), {
    css: l,
    mismatchOffset: o,
    mismatchLength: s,
    start: u,
    end: d
  };
}

function jv(e, t) {
  let n = e && e.loc && e.loc[t];
  return n ? `line` in n ? Mv(n) : n : null;
}

function Mv({
  offset: e,
  line: t,
  column: n
}, r) {
  let i = {
    offset: e,
    line: t,
    column: n
  };
  if (r) {
    let e = r.split(/\n|\r\n?|\f/);
    i.offset += r.length, i.line += e.length - 1, i.column = e.length === 1 ? i.column + r.length : e.pop().length + 1;
  }
  return i;
}

var Nv = function (e, t) {
  let n = kv(`SyntaxReferenceError`, e + (t ? " `" + t + "`" : ``));
  return n.reference = t, n;
};
var v8e = function (e, t, n, r) {
  let i = kv(`SyntaxMatchError`, e),
    {
      css: a,
      mismatchOffset: o,
      mismatchLength: s,
      start: c,
      end: l
    } = _8e(r, n);
  return i.rawMessage = e, i.syntax = t ? h8e(t) : `<generic>`, i.css = a, i.mismatchOffset = o, i.mismatchLength = s, i.message = e + `
  syntax: ` + i.syntax + `
   value: ` + (a || `<empty string>`) + `
  --------` + Array(i.mismatchOffset + 1).join(`-`) + `^`, Object.assign(i, c), i.loc = {
    source: n && n.loc && n.loc.source || `<unknown>`,
    start: c,
    end: l
  }, i;
};
var Pv = new Map();
var Fv = new Map();
var Iv = 45;
var Lv = x8e;
var Rv = S8e;
function y8e(e, t) {
  return t ||= 0, e.length - t >= 2 && e.charCodeAt(t) === Iv && e.charCodeAt(t + 1) === Iv;
}

function b8e(e, t) {
  if (t ||= 0, e.length - t >= 3 && e.charCodeAt(t) === Iv && e.charCodeAt(t + 1) !== Iv) {
    let n = e.indexOf(`-`, t + 2);
    if (n !== -1) return e.substring(t, n + 1);
  }
  return ``;
}

function x8e(e) {
  if (Pv.has(e)) return Pv.get(e);
  let t = e.toLowerCase(),
    n = Pv.get(t);
  if (n === void 0) {
    let e = y8e(t, 0),
      r = e ? `` : b8e(t, 0);
    n = Object.freeze({
      basename: t.substr(r.length),
      name: t,
      prefix: r,
      vendor: r,
      custom: e
    });
  }
  return Pv.set(e, n), n;
}

function S8e(e) {
  if (Fv.has(e)) return Fv.get(e);
  let t = e,
    n = e[0];
  n === `/` ? n = e[1] === `/` ? `//` : `/` : n !== `_` && n !== `*` && n !== `$` && n !== `#` && n !== `+` && n !== `&` && (n = ``);
  let r = y8e(t, n.length);
  if (!r && (t = t.toLowerCase(), Fv.has(t))) {
    let n = Fv.get(t);
    return Fv.set(e, n), n;
  }
  let i = r ? `` : b8e(t, n.length),
    a = t.substr(0, n.length + i.length),
    o = Object.freeze({
      basename: t.substr(a.length),
      name: t.substr(n.length),
      hack: n,
      vendor: i,
      prefix: a,
      custom: r
    });
  return Fv.set(e, o), o;
}

var C8e = [`initial`, `inherit`, `unset`, `revert`, `revert-layer`];
var zv = 43;
var Bv = 45;
var w8e = 110;
var Vv = true;
var T8e = false;
function E8e(e, t) {
  return e !== null && e.type === 9 && e.value.charCodeAt(0) === t;
}

function Hv(e, t, n) {
  for (; e !== null && (e.type === 13 || e.type === 25);) e = n(++t);
  return t;
}

function Uv(e, t, n, r) {
  if (!e) return 0;
  let i = e.value.charCodeAt(t);
  if (i === zv || i === Bv) {
    if (n) return 0;
    t++;
  }
  for (; t < e.value.length; t++) if (!lv(e.value.charCodeAt(t))) return 0;
  return r + 1;
}

function D8e(e, t, n) {
  let r = false,
    i = Hv(e, t, n);
  if (e = n(i), e === null) return t;
  if (e.type !== 10) {
    if (E8e(e, zv) || E8e(e, Bv)) {
      if (r = true, i = Hv(n(++i), i, n), e = n(i), e === null || e.type !== 10) return 0;
    } else return t;
  }
  if (!r) {
    let t = e.value.charCodeAt(0);
    if (t !== zv && t !== Bv) return 0;
  }
  return Uv(e, +!r, r, i);
}

function O8e(e, t) {
  let n = 0;
  if (!e) return 0;
  if (e.type === 10) return Uv(e, 0, T8e, n);
  if (e.type === 1 && e.value.charCodeAt(0) === Bv) {
    if (!_v(e.value, 1, w8e)) return 0;
    switch (e.value.length) {
      case 2:
        return D8e(t(++n), n, t);
      case 3:
        return e.value.charCodeAt(2) === Bv ? (n = Hv(t(++n), n, t), e = t(n), Uv(e, 0, Vv, n)) : 0;
      default:
        return e.value.charCodeAt(2) === Bv ? Uv(e, 3, Vv, n) : 0;
    }
  } else if (e.type === 1 || E8e(e, zv) && t(n + 1).type === 1) {
    if (e.type !== 1 && (e = t(++n)), e === null || !_v(e.value, 0, w8e)) return 0;
    switch (e.value.length) {
      case 1:
        return D8e(t(++n), n, t);
      case 2:
        return e.value.charCodeAt(1) === Bv ? (n = Hv(t(++n), n, t), e = t(n), Uv(e, 0, Vv, n)) : 0;
      default:
        return e.value.charCodeAt(1) === Bv ? Uv(e, 2, Vv, n) : 0;
    }
  } else if (e.type === 12) {
    let r = e.value.charCodeAt(0),
      i = +(r === zv || r === Bv),
      a = i;
    for (; a < e.value.length && lv(e.value.charCodeAt(a)); a++);
    return a === i || !_v(e.value, a, w8e) ? 0 : a + 1 === e.value.length ? D8e(t(++n), n, t) : e.value.charCodeAt(a + 1) === Bv ? a + 2 === e.value.length ? (n = Hv(t(++n), n, t), e = t(n), Uv(e, 0, Vv, n)) : Uv(e, a + 2, Vv, n) : 0;
  }
  return 0;
}

var k8e = 43;
var A8e = 45;
var j8e = 63;
var M8e = 117;
function N8e(e, t) {
  return e !== null && e.type === 9 && e.value.charCodeAt(0) === t;
}

function P8e(e, t) {
  return e.value.charCodeAt(0) === t;
}

function Wv(e, t, n) {
  let r = 0;
  for (let i = t; i < e.value.length; i++) {
    let a = e.value.charCodeAt(i);
    if (a === A8e && n && r !== 0) return Wv(e, t + r + 1, false), 6;
    if (!uv(a) || ++r > 6) return 0;
  }
  return r;
}

function Gv(e, t, n) {
  if (!e) return 0;
  for (; N8e(n(t), j8e);) {
    if (++e > 6) return 0;
    t++;
  }
  return t;
}

function F8e(e, t) {
  let n = 0;
  if (e === null || e.type !== 1 || !_v(e.value, 0, M8e) || (e = t(++n), e === null)) return 0;
  if (N8e(e, k8e)) return e = t(++n), e === null ? 0 : e.type === 1 ? Gv(Wv(e, 0, true), ++n, t) : N8e(e, j8e) ? Gv(1, ++n, t) : 0;
  if (e.type === 10) {
    let r = Wv(e, 1, true);
    return r === 0 ? 0 : (e = t(++n), e === null ? n : e.type === 12 || e.type === 10 ? !P8e(e, A8e) || !Wv(e, 1, false) ? 0 : n + 1 : Gv(r, n, t));
  }
  return e.type === 12 ? Gv(Wv(e, 1, true), ++n, t) : 0;
}

var I8e = [`calc(`, `-moz-calc(`, `-webkit-calc(`];
var L8e = new Map([[2, 22], [21, 22], [19, 20], [23, 24]]);
var R8e = `cm.mm.q.in.pt.pc.px.em.rem.ex.rex.cap.rcap.ch.rch.ic.ric.lh.rlh.vw.svw.lvw.dvw.vh.svh.lvh.dvh.vi.svi.lvi.dvi.vb.svb.lvb.dvb.vmin.svmin.lvmin.dvmin.vmax.svmax.lvmax.dvmax.cqw.cqh.cqi.cqb.cqmin.cqmax`.split(`.`);
var z8e = [`deg`, `grad`, `rad`, `turn`];
var B8e = [`s`, `ms`];
var V8e = [`hz`, `khz`];
var H8e = [`dpi`, `dpcm`, `dppx`, `x`];
var U8e = [`fr`];
var W8e = [`db`];
var G8e = [`st`];
function Kv(e, t) {
  return t < e.length ? e.charCodeAt(t) : 0;
}

function K8e(e, t) {
  return vv(e, 0, e.length, t);
}

function q8e(e, t) {
  for (let n = 0; n < t.length; n++) if (K8e(e, t[n])) return true;
  return false;
}

function J8e(e, t) {
  return t === e.length - 2 && Kv(e, t) === 92 && lv(Kv(e, t + 1));
}

function qv(e, t, n) {
  if (e && e.type === `Range`) {
    let r = Number(n !== void 0 && n !== t.length ? t.substr(0, n) : t);
    if (isNaN(r) || e.min !== null && r < e.min && typeof e.min != `string` || e.max !== null && r > e.max && typeof e.max != `string`) return true;
  }
  return false;
}

function Y8e(e, t) {
  let n = 0,
    r = [],
    i = 0;
  e: do {
    switch (e.type) {
      case 24:
      case 22:
      case 20:
        if (e.type !== n) break e;
        if (n = r.pop(), r.length === 0) {
          i++;
          break e;
        }
        break;
      case 2:
      case 21:
      case 19:
      case 23:
        r.push(n), n = L8e.get(e.type);
    }
    i++;
  } while (e = t(i));
  return i;
}

function Jv(e) {
  return function (t, n, r) {
    return t === null ? 0 : t.type === 2 && q8e(t.value, I8e) ? Y8e(t, n) : e(t, n, r);
  };
}

function Yv(e) {
  return function (t) {
    return t === null || t.type !== e ? 0 : 1;
  };
}

function X8e(e) {
  if (e === null || e.type !== 1) return 0;
  let t = e.value.toLowerCase();
  return q8e(t, C8e) || K8e(t, `default`) ? 0 : 1;
}

function Z8e(e) {
  return e === null || e.type !== 1 || Kv(e.value, 0) !== 45 || Kv(e.value, 1) !== 45 ? 0 : 1;
}

function Q8e(e) {
  if (e === null || e.type !== 4) return 0;
  let t = e.value.length;
  if (t !== 4 && t !== 5 && t !== 7 && t !== 9) return 0;
  for (let n = 1; n < t; n++) if (!uv(Kv(e.value, n))) return 0;
  return 1;
}

function $8e(e) {
  return e === null || e.type !== 4 || !hv(Kv(e.value, 1), Kv(e.value, 2), Kv(e.value, 3)) ? 0 : 1;
}

function exe(e, t) {
  if (!e) return 0;
  let n = 0,
    r = [],
    i = 0;
  e: do {
    switch (e.type) {
      case 6:
      case 8:
        break e;
      case 24:
      case 22:
      case 20:
        if (e.type !== n) break e;
        n = r.pop();
        break;
      case 17:
        if (n === 0) break e;
        break;
      case 9:
        if (n === 0 && e.value === `!`) break e;
        break;
      case 2:
      case 21:
      case 19:
      case 23:
        r.push(n), n = L8e.get(e.type);
    }
    i++;
  } while (e = t(i));
  return i;
}

function txe(e, t) {
  if (!e) return 0;
  let n = 0,
    r = [],
    i = 0;
  e: do {
    switch (e.type) {
      case 6:
      case 8:
        break e;
      case 24:
      case 22:
      case 20:
        if (e.type !== n) break e;
        n = r.pop();
        break;
      case 2:
      case 21:
      case 19:
      case 23:
        r.push(n), n = L8e.get(e.type);
    }
    i++;
  } while (e = t(i));
  return i;
}

function Xv(e) {
  return e &&= new Set(e), function (t, n, r) {
    if (t === null || t.type !== 12) return 0;
    let i = Sv(t.value, 0);
    if (e !== null) {
      let n = t.value.indexOf(`\\`, i),
        r = n === -1 || !J8e(t.value, n) ? t.value.substr(i) : t.value.substring(i, n);
      if (e.has(r.toLowerCase()) === false) return 0;
    }
    return +!qv(r, t.value, i);
  };
}

function nxe(e, t, n) {
  return e === null || e.type !== 11 || qv(n, e.value, e.value.length - 1) ? 0 : 1;
}

function rxe(e) {
  return typeof e != `function` && (e = function () {
    return 0;
  }), function (t, n, r) {
    return t !== null && t.type === 10 && Number(t.value) === 0 ? 1 : e(t, n, r);
  };
}

function ixe(e, t, n) {
  if (e === null) return 0;
  let r = Sv(e.value, 0);
  return r !== e.value.length && !J8e(e.value, r) || qv(n, e.value, r) ? 0 : 1;
}

function axe(e, t, n) {
  if (e === null || e.type !== 10) return 0;
  let r = +(Kv(e.value, 0) === 43 || Kv(e.value, 0) === 45);
  for (; r < e.value.length; r++) if (!lv(Kv(e.value, r))) return 0;
  return +!qv(n, e.value, r);
}

var oxe = {
  "ident-token": Yv(1),
  "function-token": Yv(2),
  "at-keyword-token": Yv(3),
  "hash-token": Yv(4),
  "string-token": Yv(5),
  "bad-string-token": Yv(6),
  "url-token": Yv(7),
  "bad-url-token": Yv(8),
  "delim-token": Yv(9),
  "number-token": Yv(10),
  "percentage-token": Yv(11),
  "dimension-token": Yv(12),
  "whitespace-token": Yv(13),
  "CDO-token": Yv(14),
  "CDC-token": Yv(15),
  "colon-token": Yv(16),
  "semicolon-token": Yv(17),
  "comma-token": Yv(18),
  "[-token": Yv(19),
  "]-token": Yv(20),
  "(-token": Yv(21),
  ")-token": Yv(22),
  "{-token": Yv(23),
  "}-token": Yv(24),
  string: Yv(5),
  ident: Yv(1),
  "custom-ident": X8e,
  "custom-property-name": Z8e,
  "hex-color": Q8e,
  "id-selector": $8e,
  "an-plus-b": O8e,
  urange: F8e,
  "declaration-value": exe,
  "any-value": txe,
  dimension: Jv(Xv(null)),
  angle: Jv(Xv(z8e)),
  decibel: Jv(Xv(W8e)),
  frequency: Jv(Xv(V8e)),
  flex: Jv(Xv(U8e)),
  length: Jv(rxe(Xv(R8e))),
  resolution: Jv(Xv(H8e)),
  semitones: Jv(Xv(G8e)),
  time: Jv(Xv(B8e)),
  percentage: Jv(nxe),
  zero: rxe(),
  number: Jv(ixe),
  integer: Jv(axe)
};
function sxe(e, t, n) {
  return Object.assign(kv(`SyntaxError`, e), {
    input: t,
    offset: n,
    rawMessage: e,
    message: e + `
  ` + t + `
--` + Array((n || t.length) + 1).join(`-`) + `^`
  });
}

var cxe = 9;
var lxe = 10;
var uxe = 12;
var dxe = 13;
var fxe = 32;
var pxe = class {
  constructor(e) {
    this.str = e, this.pos = 0;
  }
  charCodeAt(e) {
    return e < this.str.length ? this.str.charCodeAt(e) : 0;
  }
  charCode() {
    return this.charCodeAt(this.pos);
  }
  nextCharCode() {
    return this.charCodeAt(this.pos + 1);
  }
  nextNonWsCode(e) {
    return this.charCodeAt(this.findWsEnd(e));
  }
  findWsEnd(e) {
    for (; e < this.str.length; e++) {
      let t = this.str.charCodeAt(e);
      if (t !== dxe && t !== lxe && t !== uxe && t !== fxe && t !== cxe) break;
    }
    return e;
  }
  substringToPos(e) {
    return this.str.substring(this.pos, this.pos = e);
  }
  eat(e) {
    this.charCode() !== e && this.error("Expect `" + String.fromCharCode(e) + "`"), this.pos++;
  }
  peek() {
    return this.pos < this.str.length ? this.str.charAt(this.pos++) : ``;
  }
  error(e) {
    throw new sxe(e, this.str, this.pos);
  }
};
var mxe = 9;
var hxe = 10;
var gxe = 12;
var _xe = 13;
var vxe = 32;
var yxe = 33;
var bxe = 35;
var xxe = 38;
var Zv = 39;
var Sxe = 40;
var Cxe = 41;
var wxe = 42;
var Txe = 43;
var Exe = 44;
var Dxe = 45;
var Oxe = 60;
var kxe = 62;
var Axe = 63;
var jxe = 64;
var Qv = 91;
var Mxe = 93;
var $v = 123;
var Nxe = 124;
var Pxe = 125;
var Fxe = 8734;
var ey = new Uint8Array(128).map((e, t) => +!!/[a-zA-Z0-9\-]/.test(String.fromCharCode(t)));
var Ixe = {
  " ": 1,
  "&&": 2,
  "||": 3,
  "|": 4
};
function ty(e) {
  return e.substringToPos(e.findWsEnd(e.pos));
}

function ny(e) {
  let t = e.pos;
  for (; t < e.str.length; t++) {
    let n = e.str.charCodeAt(t);
    if (n >= 128 || ey[n] === 0) break;
  }
  return e.pos === t && e.error(`Expect a keyword`), e.substringToPos(t);
}

function ry(e) {
  let t = e.pos;
  for (; t < e.str.length; t++) {
    let n = e.str.charCodeAt(t);
    if (n < 48 || n > 57) break;
  }
  return e.pos === t && e.error(`Expect a number`), e.substringToPos(t);
}

function Lxe(e) {
  let t = e.str.indexOf(`'`, e.pos + 1);
  return t === -1 && (e.pos = e.str.length, e.error(`Expect an apostrophe`)), e.substringToPos(t + 1);
}

function Rxe(e) {
  let t = null,
    n = null;
  return e.eat($v), t = ry(e), e.charCode() === Exe ? (e.pos++, e.charCode() !== Pxe && (n = ry(e))) : n = t, e.eat(Pxe), {
    min: Number(t),
    max: n ? Number(n) : 0
  };
}

function zxe(e) {
  let t = null,
    n = false;
  switch (e.charCode()) {
    case wxe:
      e.pos++, t = {
        min: 0,
        max: 0
      };
      break;
    case Txe:
      e.pos++, t = {
        min: 1,
        max: 0
      };
      break;
    case Axe:
      e.pos++, t = {
        min: 0,
        max: 1
      };
      break;
    case bxe:
      e.pos++, n = true, e.charCode() === $v ? t = Rxe(e) : e.charCode() === Axe ? (e.pos++, t = {
        min: 0,
        max: 0
      }) : t = {
        min: 1,
        max: 0
      };
      break;
    case $v:
      t = Rxe(e);
      break;
    default:
      return null;
  }
  return {
    type: `Multiplier`,
    comma: n,
    min: t.min,
    max: t.max,
    term: null
  };
}

function iy(e, t) {
  let n = zxe(e);
  return n === null ? t : (n.term = t, e.charCode() === bxe && e.charCodeAt(e.pos - 1) === Txe ? iy(e, n) : n);
}

function Bxe(e) {
  let t = e.peek();
  return t === `` ? null : {
    type: `Token`,
    value: t
  };
}

function Vxe(e) {
  let t;
  return e.eat(Oxe), e.eat(Zv), t = ny(e), e.eat(Zv), e.eat(kxe), iy(e, {
    type: `Property`,
    name: t
  });
}

function Hxe(e) {
  let t = null,
    n = null,
    r = 1;
  return e.eat(Qv), e.charCode() === Dxe && (e.peek(), r = -1), r == -1 && e.charCode() === Fxe ? e.peek() : (t = r * Number(ry(e)), ey[e.charCode()] !== 0 && (t += ny(e))), ty(e), e.eat(Exe), ty(e), e.charCode() === Fxe ? e.peek() : (r = 1, e.charCode() === Dxe && (e.peek(), r = -1), n = r * Number(ry(e)), ey[e.charCode()] !== 0 && (n += ny(e))), e.eat(Mxe), {
    type: `Range`,
    min: t,
    max: n
  };
}

function Uxe(e) {
  let t,
    n = null;
  return e.eat(Oxe), t = ny(e), e.charCode() === Sxe && e.nextCharCode() === Cxe && (e.pos += 2, t += `()`), e.charCodeAt(e.findWsEnd(e.pos)) === Qv && (ty(e), n = Hxe(e)), e.eat(kxe), iy(e, {
    type: `Type`,
    name: t,
    opts: n
  });
}

function Wxe(e) {
  let t = ny(e);
  return e.charCode() === Sxe ? (e.pos++, {
    type: `Function`,
    name: t
  }) : iy(e, {
    type: `Keyword`,
    name: t
  });
}

function Gxe(e, t) {
  function n(e, t) {
    return {
      type: `Group`,
      terms: e,
      combinator: t,
      disallowEmpty: false,
      explicit: false
    };
  }
  let r;
  for (t = Object.keys(t).sort((e, t) => Ixe[e] - Ixe[t]); t.length > 0;) {
    r = t.shift();
    let i = 0,
      a = 0;
    for (; i < e.length; i++) {
      let t = e[i];
      t.type === `Combinator` && (t.value === r ? (a === -1 && (a = i - 1), e.splice(i, 1), i--) : (a !== -1 && i - a > 1 && (e.splice(a, i - a, n(e.slice(a, i), r)), i = a + 1), a = -1));
    }
    a !== -1 && t.length && e.splice(a, i - a, n(e.slice(a, i), r));
  }
  return r;
}

function Kxe(e) {
  let t = [],
    n = {},
    r,
    i = null,
    a = e.pos;
  for (; r = Jxe(e);) r.type !== `Spaces` && (r.type === `Combinator` ? ((i === null || i.type === `Combinator`) && (e.pos = a, e.error(`Unexpected combinator`)), n[r.value] = true) : i !== null && i.type !== `Combinator` && (n[` `] = true, t.push({
    type: `Combinator`,
    value: ` `
  })), t.push(r), i = r, a = e.pos);
  return i !== null && i.type === `Combinator` && (e.pos -= a, e.error(`Unexpected combinator`)), {
    type: `Group`,
    terms: t,
    combinator: Gxe(t, n) || ` `,
    disallowEmpty: false,
    explicit: false
  };
}

function qxe(e) {
  let t;
  return e.eat(Qv), t = Kxe(e), e.eat(Mxe), t.explicit = true, e.charCode() === yxe && (e.pos++, t.disallowEmpty = true), t;
}

function Jxe(e) {
  let t = e.charCode();
  if (t < 128 && ey[t] === 1) return Wxe(e);
  switch (t) {
    case Mxe:
      break;
    case Qv:
      return iy(e, qxe(e));
    case Oxe:
      return e.nextCharCode() === Zv ? Vxe(e) : Uxe(e);
    case Nxe:
      return {
        type: `Combinator`,
        value: e.substringToPos(e.pos + (e.nextCharCode() === Nxe ? 2 : 1))
      };
    case xxe:
      return e.pos++, e.eat(xxe), {
        type: `Combinator`,
        value: `&&`
      };
    case Exe:
      return e.pos++, {
        type: `Comma`
      };
    case Zv:
      return iy(e, {
        type: `String`,
        value: Lxe(e)
      });
    case vxe:
    case mxe:
    case hxe:
    case _xe:
    case gxe:
      return {
        type: `Spaces`,
        value: ty(e)
      };
    case jxe:
      return t = e.nextCharCode(), t < 128 && ey[t] === 1 ? (e.pos++, {
        type: `AtKeyword`,
        name: ny(e)
      }) : Bxe(e);
    case wxe:
    case Txe:
    case Axe:
    case bxe:
    case yxe:
      break;
    case $v:
      if (t = e.nextCharCode(), t < 48 || t > 57) return Bxe(e);
      break;
    default:
      return Bxe(e);
  }
}

function Yxe(e) {
  let t = new pxe(e),
    n = Kxe(t);
  return t.pos !== e.length && t.error(`Unexpected input`), n.terms.length === 1 && n.terms[0].type === `Group` ? n.terms[0] : n;
}

var ay = function () {};
function Xxe(e) {
  return typeof e == `function` ? e : ay;
}

function Zxe(e, t, n) {
  function r(e) {
    switch (i.call(n, e), e.type) {
      case `Group`:
        e.terms.forEach(r);
        break;
      case `Multiplier`:
        r(e.term);
        break;
      case `Type`:
      case `Property`:
      case `Keyword`:
      case `AtKeyword`:
      case `Function`:
      case `String`:
      case `Token`:
      case `Comma`:
        break;
      default:
        throw Error(`Unknown type: ` + e.type);
    }
    a.call(n, e);
  }
  let i = ay,
    a = ay;
  if (typeof t == `function` ? i = t : t && (i = Xxe(t.enter), a = Xxe(t.leave)), i === ay && a === ay) throw Error("Neither `enter` nor `leave` walker handler is set or both aren't a function");
  r(e, n);
}

var Qxe = {
  decorator(e) {
    let t = [],
      n = null;
    return {
      ...e,
      node(t) {
        let r = n;
        n = t, e.node.call(this, t), n = r;
      },
      emit(e, r, i) {
        t.push({
          type: r,
          value: e,
          node: i ? null : n
        });
      },
      result() {
        return t;
      }
    };
  }
};
function $xe(e) {
  let t = [];
  return Ev(e, (n, r, i) => t.push({
    type: n,
    value: e.slice(r, i),
    node: null
  })), t;
}

function e5e(e, t) {
  return typeof e == `string` ? $xe(e) : t.generate(e, Qxe);
}

var oy = {
  type: `Match`
};
var sy = {
  type: `Mismatch`
};
var t5e = {
  type: `DisallowEmpty`
};
var n5e = 40;
var r5e = 41;
function cy(e, t, n) {
  return t === oy && n === sy || e === oy && t === oy && n === oy ? e : (e.type === `If` && e.else === sy && t === oy && (t = e.then, e = e.match), {
    type: `If`,
    match: e,
    then: t,
    else: n
  });
}

function i5e(e) {
  return e.length > 2 && e.charCodeAt(e.length - 2) === n5e && e.charCodeAt(e.length - 1) === r5e;
}

function a5e(e) {
  return e.type === `Keyword` || e.type === `AtKeyword` || e.type === `Function` || e.type === `Type` && i5e(e.name);
}

function o5e(e, t, n) {
  switch (e) {
    case ` `:
      {
        let e = oy;
        for (let n = t.length - 1; n >= 0; n--) e = cy(t[n], e, sy);
        return e;
      }
    case `|`:
      {
        let e = sy,
          n = null;
        for (let r = t.length - 1; r >= 0; r--) {
          let i = t[r];
          if (a5e(i) && (n === null && r > 0 && a5e(t[r - 1]) && (n = Object.create(null), e = cy({
            type: `Enum`,
            map: n
          }, oy, e)), n !== null)) {
            let e = (i5e(i.name) ? i.name.slice(0, -1) : i.name).toLowerCase();
            if (!(e in n)) {
              n[e] = i;
              continue;
            }
          }
          n = null, e = cy(i, oy, e);
        }
        return e;
      }
    case `&&`:
      {
        if (t.length > 5) return {
          type: `MatchOnce`,
          terms: t,
          all: true
        };
        let n = sy;
        for (let r = t.length - 1; r >= 0; r--) {
          let i = t[r],
            a;
          a = t.length > 1 ? o5e(e, t.filter(function (e) {
            return e !== i;
          }), false) : oy, n = cy(i, a, n);
        }
        return n;
      }
    case `||`:
      {
        if (t.length > 5) return {
          type: `MatchOnce`,
          terms: t,
          all: false
        };
        let r = n ? oy : sy;
        for (let n = t.length - 1; n >= 0; n--) {
          let i = t[n],
            a;
          a = t.length > 1 ? o5e(e, t.filter(function (e) {
            return e !== i;
          }), true) : oy, r = cy(i, a, r);
        }
        return r;
      }
  }
}

function s5e(e) {
  let t = oy,
    n = c5e(e.term);
  if (e.max === 0) n = cy(n, t5e, sy), t = cy(n, null, sy), t.then = cy(oy, oy, t), e.comma && (t.then.else = cy({
    type: `Comma`,
    syntax: e
  }, t, sy));else for (let r = e.min || 1; r <= e.max; r++) e.comma && t !== oy && (t = cy({
    type: `Comma`,
    syntax: e
  }, t, sy)), t = cy(n, cy(oy, oy, t), sy);
  if (e.min === 0) t = cy(oy, oy, t);else for (let r = 0; r < e.min - 1; r++) e.comma && t !== oy && (t = cy({
    type: `Comma`,
    syntax: e
  }, t, sy)), t = cy(n, t, sy);
  return t;
}

function c5e(e) {
  if (typeof e == `function`) return {
    type: `Generic`,
    fn: e
  };
  switch (e.type) {
    case `Group`:
      {
        let t = o5e(e.combinator, e.terms.map(c5e), false);
        return e.disallowEmpty && (t = cy(t, t5e, sy)), t;
      }
    case `Multiplier`:
      return s5e(e);
    case `Type`:
    case `Property`:
      return {
        type: e.type,
        name: e.name,
        syntax: e
      };
    case `Keyword`:
      return {
        type: e.type,
        name: e.name.toLowerCase(),
        syntax: e
      };
    case `AtKeyword`:
      return {
        type: e.type,
        name: `@` + e.name.toLowerCase(),
        syntax: e
      };
    case `Function`:
      return {
        type: e.type,
        name: e.name.toLowerCase() + `(`,
        syntax: e
      };
    case `String`:
      return e.value.length === 3 ? {
        type: `Token`,
        value: e.value.charAt(1),
        syntax: e
      } : {
        type: e.type,
        value: e.value.substr(1, e.value.length - 2).replace(/\\'/g, `'`),
        syntax: e
      };
    case `Token`:
      return {
        type: e.type,
        value: e.value,
        syntax: e
      };
    case `Comma`:
      return {
        type: e.type,
        syntax: e
      };
    default:
      throw Error(`Unknown node type:`, e.type);
  }
}

function l5e(e, t) {
  return typeof e == `string` && (e = Yxe(e)), {
    type: `MatchGraph`,
    match: c5e(e),
    syntax: t || null,
    source: e
  };
}

var {
  hasOwnProperty: u5e
} = Object.prototype;
var d5e = 0;
var f5e = 1;
var p5e = 2;
var m5e = 3;
var h5e = `Match`;
var g5e = `Mismatch`;
var _5e = `Maximum iteration number exceeded (please fill an issue on https://github.com/csstree/csstree/issues)`;
var v5e = 15e3;
var y5e = 0;
function b5e(e) {
  let t = null,
    n = null,
    r = e;
  for (; r !== null;) n = r.prev, r.prev = t, t = r, r = n;
  return t;
}

function x5e(e, t) {
  if (e.length !== t.length) return false;
  for (let n = 0; n < e.length; n++) {
    let r = t.charCodeAt(n),
      i = e.charCodeAt(n);
    if (i >= 65 && i <= 90 && (i |= 32), i !== r) return false;
  }
  return true;
}

function S5e(e) {
  return e.type === 9 && e.value !== `?`;
}

function C5e(e) {
  return e === null || e.type === 18 || e.type === 2 || e.type === 21 || e.type === 19 || e.type === 23 || S5e(e);
}

function w5e(e) {
  return e === null || e.type === 22 || e.type === 20 || e.type === 24 || e.type === 9 && e.value === `/`;
}

function T5e(e, t, n) {
  function r() {
    do v++, _ = v < e.length ? e[v] : null; while (_ !== null && (_.type === 13 || _.type === 25));
  }
  function i(t) {
    let n = v + t;
    return n < e.length ? e[n] : null;
  }
  function a(e, t) {
    return {
      nextState: e,
      matchStack: b,
      syntaxStack: d,
      thenStack: f,
      tokenIndex: v,
      prev: t
    };
  }
  function o(e) {
    f = {
      nextState: e,
      matchStack: b,
      syntaxStack: d,
      prev: f
    };
  }
  function s(e) {
    p = a(e, p);
  }
  function c() {
    b = {
      type: f5e,
      syntax: t.syntax,
      token: _,
      prev: b
    }, r(), m = null, v > y && (y = v);
  }
  function l() {
    d = {
      syntax: t.syntax,
      opts: t.syntax.opts || d !== null && d.opts || null,
      prev: d
    }, b = {
      type: p5e,
      syntax: t.syntax,
      token: b.token,
      prev: b
    };
  }
  function u() {
    b = b.type === p5e ? b.prev : {
      type: m5e,
      syntax: d.syntax,
      token: b.token,
      prev: b
    }, d = d.prev;
  }
  let d = null,
    f = null,
    p = null,
    m = null,
    h = 0,
    g = null,
    _ = null,
    v = -1,
    y = 0,
    b = {
      type: d5e,
      syntax: null,
      token: null,
      prev: null
    };
  for (r(); g === null && ++h < v5e;) switch (t.type) {
    case `Match`:
      if (f === null) {
        if (_ !== null && (v !== e.length - 1 || _.value !== `\\0` && _.value !== `\\9`)) {
          t = sy;
          break;
        }
        g = h5e;
        break;
      }
      if (t = f.nextState, t === t5e) {
        if (f.matchStack === b) {
          t = sy;
          break;
        }
        t = oy;
      }
      for (; f.syntaxStack !== d;) u();
      f = f.prev;
      break;
    case `Mismatch`:
      if (m !== null && m !== false) (p === null || v > p.tokenIndex) && (p = m, m = false);else if (p === null) {
        g = g5e;
        break;
      }
      t = p.nextState, f = p.thenStack, d = p.syntaxStack, b = p.matchStack, v = p.tokenIndex, _ = v < e.length ? e[v] : null, p = p.prev;
      break;
    case `MatchGraph`:
      t = t.match;
      break;
    case `If`:
      t.else !== sy && s(t.else), t.then !== oy && o(t.then), t = t.match;
      break;
    case `MatchOnce`:
      t = {
        type: `MatchOnceBuffer`,
        syntax: t,
        index: 0,
        mask: 0
      };
      break;
    case `MatchOnceBuffer`:
      {
        let e = t.syntax.terms;
        if (t.index === e.length) {
          if (t.mask === 0 || t.syntax.all) {
            t = sy;
            break;
          }
          t = oy;
          break;
        }
        if (t.mask === (1 << e.length) - 1) {
          t = oy;
          break;
        }
        for (; t.index < e.length; t.index++) {
          let n = 1 << t.index;
          if ((t.mask & n) === 0) {
            s(t), o({
              type: `AddMatchOnce`,
              syntax: t.syntax,
              mask: t.mask | n
            }), t = e[t.index++];
            break;
          }
        }
        break;
      }
    case `AddMatchOnce`:
      t = {
        type: `MatchOnceBuffer`,
        syntax: t.syntax,
        index: 0,
        mask: t.mask
      };
      break;
    case `Enum`:
      if (_ !== null) {
        let e = _.value.toLowerCase();
        if (e.indexOf(`\\`) !== -1 && (e = e.replace(/\\[09].*$/, ``)), u5e.call(t.map, e)) {
          t = t.map[e];
          break;
        }
      }
      t = sy;
      break;
    case `Generic`:
      {
        let e = d === null ? null : d.opts,
          n = v + Math.floor(t.fn(_, i, e));
        if (!isNaN(n) && n > v) {
          for (; v < n;) c();
          t = oy;
        } else t = sy;
        break;
      }
    case `Type`:
    case `Property`:
      {
        let e = t.type === `Type` ? `types` : `properties`,
          r = u5e.call(n, e) ? n[e][t.name] : null;
        if (!r || !r.match) throw Error(`Bad syntax reference: ` + (t.type === `Type` ? `<` + t.name + `>` : `<'` + t.name + `'>`));
        if (m !== false && _ !== null && t.type === `Type` && (t.name === `custom-ident` && _.type === 1 || t.name === `length` && _.value === `0`)) {
          m === null && (m = a(t, p)), t = sy;
          break;
        }
        l(), t = r.match;
        break;
      }
    case `Keyword`:
      {
        let e = t.name;
        if (_ !== null) {
          let n = _.value;
          if (n.indexOf(`\\`) !== -1 && (n = n.replace(/\\[09].*$/, ``)), x5e(n, e)) {
            c(), t = oy;
            break;
          }
        }
        t = sy;
        break;
      }
    case `AtKeyword`:
    case `Function`:
      if (_ !== null && x5e(_.value, t.name)) {
        c(), t = oy;
        break;
      }
      t = sy;
      break;
    case `Token`:
      if (_ !== null && _.value === t.value) {
        c(), t = oy;
        break;
      }
      t = sy;
      break;
    case `Comma`:
      _ !== null && _.type === 18 ? C5e(b.token) ? t = sy : (c(), t = w5e(_) ? sy : oy) : t = C5e(b.token) || w5e(_) ? oy : sy;
      break;
    case `String`:
      let r = ``,
        h = v;
      for (; h < e.length && r.length < t.value.length; h++) r += e[h].value;
      if (x5e(r, t.value)) {
        for (; v < h;) c();
        t = oy;
      } else t = sy;
      break;
    default:
      throw Error(`Unknown node type: ` + t.type);
  }
  switch (y5e += h, g) {
    case null:
      console.warn(`[csstree-match] BREAK after 15000 iterations`), g = _5e, b = null;
      break;
    case h5e:
      for (; d !== null;) u();
      break;
    default:
      b = null;
  }
  return {
    tokens: e,
    reason: g,
    iterations: h,
    match: b,
    longestMatch: y
  };
}

function E5e(e, t, n) {
  let r = T5e(e, t, n || {});
  if (r.match === null) return r;
  let i = r.match,
    a = r.match = {
      syntax: t.syntax || null,
      match: []
    },
    o = [a];
  for (i = b5e(i).prev; i !== null;) {
    switch (i.type) {
      case p5e:
        a.match.push(a = {
          syntax: i.syntax,
          match: []
        }), o.push(a);
        break;
      case m5e:
        o.pop(), a = o[o.length - 1];
        break;
      default:
        a.match.push({
          syntax: i.syntax || null,
          token: i.token.value,
          node: i.token.node
        });
    }
    i = i.prev;
  }
  return r;
}

var D5e = defineExports({
  getTrace: () => O5e,
  isKeyword: () => j5e,
  isProperty: () => A5e,
  isType: () => k5e
});
function O5e(e) {
  function t(e) {
    return e === null ? false : e.type === `Type` || e.type === `Property` || e.type === `Keyword`;
  }
  function n(i) {
    if (Array.isArray(i.match)) {
      for (let e = 0; e < i.match.length; e++) if (n(i.match[e])) return t(i.syntax) && r.unshift(i.syntax), true;
    } else if (i.node === e) return r = t(i.syntax) ? [i.syntax] : [], true;
    return false;
  }
  let r = null;
  return this.matched !== null && n(this.matched), r;
}

function k5e(e, t) {
  return M5e(this, e, e => e.type === `Type` && e.name === t);
}

function A5e(e, t) {
  return M5e(this, e, e => e.type === `Property` && e.name === t);
}

function j5e(e) {
  return M5e(this, e, e => e.type === `Keyword`);
}

function M5e(e, t, n) {
  let r = O5e.call(e, t);
  return r !== null && r.some(n);
}

function N5e(e) {
  return `node` in e ? e.node : N5e(e.match[0]);
}

function P5e(e) {
  return `node` in e ? e.node : P5e(e.match[e.match.length - 1]);
}

function F5e(e, t, n, r, i) {
  function a(n) {
    if (n.syntax !== null && n.syntax.type === r && n.syntax.name === i) {
      let r = N5e(n),
        i = P5e(n);
      e.syntax.walk(t, function (e, t, n) {
        if (e === r) {
          let e = new Ov();
          do {
            if (e.appendData(t.data), t.data === i) break;
            t = t.next;
          } while (t !== null);
          o.push({
            parent: n,
            nodes: e
          });
        }
      });
    }
    Array.isArray(n.match) && n.match.forEach(a);
  }
  let o = [];
  return n.matched !== null && a(n.matched), o;
}

var {
  hasOwnProperty: ly
} = Object.prototype;
function I5e(e) {
  return typeof e == `number` && isFinite(e) && Math.floor(e) === e && e >= 0;
}

function L5e(e) {
  return !!e && I5e(e.offset) && I5e(e.line) && I5e(e.column);
}

function R5e(e, t) {
  return function (n, r) {
    if (!n || n.constructor !== Object) return r(n, `Type of node should be an Object`);
    for (let i in n) {
      let a = true;
      if (ly.call(n, i) !== false) {
        if (i === `type`) n.type !== e && r(n, "Wrong node type `" + n.type + "`, expected `" + e + "`");else if (i === `loc`) {
          if (n.loc === null) continue;
          if (n.loc && n.loc.constructor === Object) {
            if (typeof n.loc.source != `string`) i += `.source`;else if (!L5e(n.loc.start)) i += `.start`;else if (!L5e(n.loc.end)) i += `.end`;else continue;
          }
          a = false;
        } else if (t.hasOwnProperty(i)) {
          a = false;
          for (let e = 0; !a && e < t[i].length; e++) {
            let r = t[i][e];
            switch (r) {
              case String:
                a = typeof n[i] == `string`;
                break;
              case Boolean:
                a = typeof n[i] == `boolean`;
                break;
              case null:
                a = n[i] === null;
                break;
              default:
                typeof r == `string` ? a = n[i] && n[i].type === r : Array.isArray(r) && (a = n[i] instanceof Ov);
            }
          }
        } else r(n, "Unknown field `" + i + "` for " + e + ` node type`);
        a || r(n, "Bad value for `" + e + `.` + i + "`");
      }
    }
    for (let i in t) ly.call(t, i) && ly.call(n, i) === false && r(n, "Field `" + e + `.` + i + "` is missed");
  };
}

function z5e(e, t) {
  let n = t.structure,
    r = {
      type: String,
      loc: true
    },
    i = {
      type: `"` + e + `"`
    };
  for (let t in n) {
    if (ly.call(n, t) === false) continue;
    let a = [],
      o = r[t] = Array.isArray(n[t]) ? n[t].slice() : [n[t]];
    for (let n = 0; n < o.length; n++) {
      let r = o[n];
      if (r === String || r === Boolean) a.push(r.name);else if (r === null) a.push(`null`);else if (typeof r == `string`) a.push(`<` + r + `>`);else if (Array.isArray(r)) a.push(`List`);else throw Error("Wrong value `" + r + "` in `" + e + `.` + t + "` structure definition");
    }
    i[t] = a.join(` | `);
  }
  return {
    docs: i,
    check: R5e(e, r)
  };
}

function B5e(e) {
  let t = {};
  if (e.node) {
    for (let n in e.node) if (ly.call(e.node, n)) {
      let r = e.node[n];
      if (r.structure) t[n] = z5e(n, r);else throw Error("Missed `structure` field in `" + n + "` node type definition");
    }
  }
  return t;
}

var V5e = l5e(C8e.join(` | `));
function H5e(e, t, n) {
  let r = {};
  for (let i in e) e[i].syntax && (r[i] = n ? e[i].syntax : h8e(e[i].syntax, {
    compact: t
  }));
  return r;
}

function U5e(e, t, n) {
  let r = {};
  for (let [i, a] of Object.entries(e)) r[i] = {
    prelude: a.prelude && (n ? a.prelude.syntax : h8e(a.prelude.syntax, {
      compact: t
    })),
    descriptors: a.descriptors && H5e(a.descriptors, t, n)
  };
  return r;
}

function W5e(e) {
  for (let t = 0; t < e.length; t++) if (e[t].value.toLowerCase() === `var(`) return true;
  return false;
}

function uy(e, t, n) {
  return {
    matched: e,
    iterations: n,
    error: t,
    ...D5e
  };
}

function dy(e, t, n, r) {
  let i = e5e(n, e.syntax),
    a;
  return W5e(i) ? uy(null, Error(`Matching for a tree with var() is not supported`)) : (r && (a = E5e(i, e.cssWideKeywordsSyntax, e)), (!r || !a.match) && (a = E5e(i, t.match, e), !a.match) ? uy(null, new v8e(a.reason, t.syntax, n, a), a.iterations) : uy(a.match, null, a.iterations));
}

var G5e = class {
  constructor(e, t, n) {
    if (this.cssWideKeywordsSyntax = V5e, this.syntax = t, this.generic = false, this.atrules = Object.create(null), this.properties = Object.create(null), this.types = Object.create(null), this.structure = n || B5e(e), e) {
      if (e.types) for (let t in e.types) this.addType_(t, e.types[t]);
      if (e.generic) {
        this.generic = true;
        for (let e in oxe) this.addType_(e, oxe[e]);
      }
      if (e.atrules) for (let t in e.atrules) this.addAtrule_(t, e.atrules[t]);
      if (e.properties) for (let t in e.properties) this.addProperty_(t, e.properties[t]);
    }
  }
  checkStructure(e) {
    function t(e, t) {
      r.push({
        node: e,
        message: t
      });
    }
    let n = this.structure,
      r = [];
    return this.syntax.walk(e, function (e) {
      n.hasOwnProperty(e.type) ? n[e.type].check(e, t) : t(e, "Unknown node type `" + e.type + "`");
    }), r.length ? r : false;
  }
  createDescriptor(e, t, n, r = null) {
    let i = {
        type: t,
        name: n
      },
      a = {
        type: t,
        name: n,
        parent: r,
        serializable: typeof e == `string` || e && typeof e.type == `string`,
        syntax: null,
        match: null
      };
    return typeof e == `function` ? a.match = l5e(e, i) : (typeof e == `string` ? Object.defineProperty(a, "syntax", {
      get() {
        return Object.defineProperty(a, "syntax", {
          value: Yxe(e)
        }), a.syntax;
      }
    }) : a.syntax = e, Object.defineProperty(a, "match", {
      get() {
        return Object.defineProperty(a, "match", {
          value: l5e(a.syntax, i)
        }), a.match;
      }
    })), a;
  }
  addAtrule_(e, t) {
    t && (this.atrules[e] = {
      type: `Atrule`,
      name: e,
      prelude: t.prelude ? this.createDescriptor(t.prelude, `AtrulePrelude`, e) : null,
      descriptors: t.descriptors ? Object.keys(t.descriptors).reduce((n, r) => (n[r] = this.createDescriptor(t.descriptors[r], `AtruleDescriptor`, r, e), n), Object.create(null)) : null
    });
  }
  addProperty_(e, t) {
    t && (this.properties[e] = this.createDescriptor(t, `Property`, e));
  }
  addType_(e, t) {
    t && (this.types[e] = this.createDescriptor(t, `Type`, e));
  }
  checkAtruleName(e) {
    if (!this.getAtrule(e)) return new Nv(`Unknown at-rule`, `@` + e);
  }
  checkAtrulePrelude(e, t) {
    let n = this.checkAtruleName(e);
    if (n) return n;
    let r = this.getAtrule(e);
    if (!r.prelude && t) return SyntaxError("At-rule `@" + e + "` should not contain a prelude");
    if (r.prelude && !t && !dy(this, r.prelude, ``, false).matched) return SyntaxError("At-rule `@" + e + "` should contain a prelude");
  }
  checkAtruleDescriptorName(e, t) {
    let n = this.checkAtruleName(e);
    if (n) return n;
    let r = this.getAtrule(e),
      i = Lv(t);
    if (!r.descriptors) return SyntaxError("At-rule `@" + e + "` has no known descriptors");
    if (!r.descriptors[i.name] && !r.descriptors[i.basename]) return new Nv(`Unknown at-rule descriptor`, t);
  }
  checkPropertyName(e) {
    if (!this.getProperty(e)) return new Nv(`Unknown property`, e);
  }
  matchAtrulePrelude(e, t) {
    let n = this.checkAtrulePrelude(e, t);
    if (n) return uy(null, n);
    let r = this.getAtrule(e);
    return r.prelude ? dy(this, r.prelude, t || ``, false) : uy(null, null);
  }
  matchAtruleDescriptor(e, t, n) {
    let r = this.checkAtruleDescriptorName(e, t);
    if (r) return uy(null, r);
    let i = this.getAtrule(e),
      a = Lv(t);
    return dy(this, i.descriptors[a.name] || i.descriptors[a.basename], n, false);
  }
  matchDeclaration(e) {
    return e.type === `Declaration` ? this.matchProperty(e.property, e.value) : uy(null, Error(`Not a Declaration node`));
  }
  matchProperty(e, t) {
    if (Rv(e).custom) return uy(null, Error(`Lexer matching doesn't applicable for custom properties`));
    let n = this.checkPropertyName(e);
    return n ? uy(null, n) : dy(this, this.getProperty(e), t, true);
  }
  matchType(e, t) {
    let n = this.getType(e);
    return n ? dy(this, n, t, false) : uy(null, new Nv(`Unknown type`, e));
  }
  match(e, t) {
    return typeof e != `string` && (!e || !e.type) ? uy(null, new Nv(`Bad syntax`)) : (typeof e != `string` && e.match || (e = this.createDescriptor(e, `Type`, `anonymous`)), dy(this, e, t, false));
  }
  findValueFragments(e, t, n, r) {
    return F5e(this, t, this.matchProperty(e, t), n, r);
  }
  findDeclarationValueFragments(e, t, n) {
    return F5e(this, e.value, this.matchDeclaration(e), t, n);
  }
  findAllFragments(e, t, n) {
    let r = [];
    return this.syntax.walk(e, {
      visit: `Declaration`,
      enter: e => {
        r.push.apply(r, this.findDeclarationValueFragments(e, t, n));
      }
    }), r;
  }
  getAtrule(e, t = true) {
    let n = Lv(e);
    return (n.vendor && t ? this.atrules[n.name] || this.atrules[n.basename] : this.atrules[n.name]) || null;
  }
  getAtrulePrelude(e, t = true) {
    let n = this.getAtrule(e, t);
    return n && n.prelude || null;
  }
  getAtruleDescriptor(e, t) {
    return this.atrules.hasOwnProperty(e) && this.atrules.declarators && this.atrules[e].declarators[t] || null;
  }
  getProperty(e, t = true) {
    let n = Rv(e);
    return (n.vendor && t ? this.properties[n.name] || this.properties[n.basename] : this.properties[n.name]) || null;
  }
  getType(e) {
    return hasOwnProperty.call(this.types, e) ? this.types[e] : null;
  }
  validate() {
    function e(r, i, a, o) {
      if (a.has(i)) return a.get(i);
      a.set(i, false), o.syntax !== null && Zxe(o.syntax, function (o) {
        if (o.type !== `Type` && o.type !== `Property`) return;
        let s = o.type === `Type` ? r.types : r.properties,
          c = o.type === `Type` ? t : n;
        (!hasOwnProperty.call(s, o.name) || e(r, o.name, c, s[o.name])) && a.set(i, true);
      }, this);
    }
    let t = new Map(),
      n = new Map();
    for (let n in this.types) e(this, n, t, this.types[n]);
    for (let t in this.properties) e(this, t, n, this.properties[t]);
    return t = [...t.keys()].filter(e => t.get(e)), n = [...n.keys()].filter(e => n.get(e)), t.length || n.length ? {
      types: t,
      properties: n
    } : null;
  }
  dump(e, t) {
    return {
      generic: this.generic,
      types: H5e(this.types, !t, e),
      properties: H5e(this.properties, !t, e),
      atrules: U5e(this.atrules, !t, e)
    };
  }
  toString() {
    return JSON.stringify(this.dump());
  }
};
var {
  hasOwnProperty: fy
} = Object.prototype;
var K5e = {
  generic: true,
  types: Z5e,
  atrules: {
    prelude: Q5e,
    descriptors: Q5e
  },
  properties: Z5e,
  parseContext: J5e,
  scope: Y5e,
  atrule: [`parse`],
  pseudo: [`parse`],
  node: [`name`, `structure`, `parse`, `generate`, `walkContext`]
};
function py(e) {
  return e && e.constructor === Object;
}

function q5e(e) {
  return py(e) ? {
    ...e
  } : e;
}

function J5e(e, t) {
  return Object.assign(e, t);
}

function Y5e(e, t) {
  for (let n in t) fy.call(t, n) && (py(e[n]) ? Y5e(e[n], t[n]) : e[n] = q5e(t[n]));
  return e;
}

function X5e(e, t) {
  return typeof t == `string` && /^\s*\|/.test(t) ? typeof e == `string` ? e + t : t.replace(/^\s*\|\s*/, ``) : t || null;
}

function Z5e(e, t) {
  if (typeof t == `string`) return X5e(e, t);
  let n = {
    ...e
  };
  for (let r in t) fy.call(t, r) && (n[r] = X5e(fy.call(e, r) ? e[r] : void 0, t[r]));
  return n;
}

function Q5e(e, t) {
  let n = Z5e(e, t);
  return !py(n) || Object.keys(n).length ? n : null;
}

function my(e, t, n) {
  for (let r in n) if (fy.call(n, r) !== false) {
    if (n[r] === true) fy.call(t, r) && (e[r] = q5e(t[r]));else if (n[r]) {
      if (typeof n[r] == `function`) {
        let i = n[r];
        e[r] = i({}, e[r]), e[r] = i(e[r] || {}, t[r]);
      } else if (py(n[r])) {
        let i = {};
        for (let t in e[r]) i[t] = my({}, e[r][t], n[r]);
        for (let e in t[r]) i[e] = my(i[e] || {}, t[r][e], n[r]);
        e[r] = i;
      } else if (Array.isArray(n[r])) {
        let i = {},
          a = n[r].reduce(function (e, t) {
            return e[t] = true, e;
          }, {});
        for (let [t, n] of Object.entries(e[r] || {})) i[t] = {}, n && my(i[t], n, a);
        for (let e in t[r]) fy.call(t[r], e) && (i[e] || (i[e] = {}), t[r] && t[r][e] && my(i[e], t[r][e], a));
        e[r] = i;
      }
    }
  }
  return e;
}

var $5e = (e, t) => my(e, t, K5e);
function e7e(e) {
  let t = zbe(e),
    n = l8e(e),
    r = e8e(e),
    {
      fromPlainObject: i,
      toPlainObject: a
    } = t8e(n),
    o = {
      lexer: null,
      createLexer: e => new G5e(e, o, o.lexer.structure),
      tokenize: Ev,
      parse: t,
      generate: r,
      walk: n,
      find: n.find,
      findLast: n.findLast,
      findAll: n.findAll,
      fromPlainObject: i,
      toPlainObject: a,
      fork(t) {
        let n = $5e({}, e);
        return e7e(typeof t == `function` ? t(n, Object.assign) : $5e(n, t));
      }
    };
  return o.lexer = new G5e({
    generic: true,
    types: e.types,
    atrules: e.atrules,
    properties: e.properties,
    node: e.node
  }, o), o;
}

var t7e = e => e7e($5e({}, e));
var n7e = {
  generic: true,
  types: {
    "absolute-size": `xx-small|x-small|small|medium|large|x-large|xx-large|xxx-large`,
    "alpha-value": `<number>|<percentage>`,
    "angle-percentage": `<angle>|<percentage>`,
    "angular-color-hint": `<angle-percentage>`,
    "angular-color-stop": `<color>&&<color-stop-angle>?`,
    "angular-color-stop-list": `[<angular-color-stop> [, <angular-color-hint>]?]# , <angular-color-stop>`,
    "animateable-feature": `scroll-position|contents|<custom-ident>`,
    attachment: `scroll|fixed|local`,
    "attr()": `attr( <attr-name> <type-or-unit>? [, <attr-fallback>]? )`,
    "attr-matcher": `['~'|'|'|'^'|'$'|'*']? '='`,
    "attr-modifier": `i|s`,
    "attribute-selector": `'[' <wq-name> ']'|'[' <wq-name> <attr-matcher> [<string-token>|<ident-token>] <attr-modifier>? ']'`,
    "auto-repeat": `repeat( [auto-fill|auto-fit] , [<line-names>? <fixed-size>]+ <line-names>? )`,
    "auto-track-list": `[<line-names>? [<fixed-size>|<fixed-repeat>]]* <line-names>? <auto-repeat> [<line-names>? [<fixed-size>|<fixed-repeat>]]* <line-names>?`,
    "baseline-position": `[first|last]? baseline`,
    "basic-shape": `<inset()>|<circle()>|<ellipse()>|<polygon()>|<path()>`,
    "bg-image": `none|<image>`,
    "bg-layer": `<bg-image>||<bg-position> [/ <bg-size>]?||<repeat-style>||<attachment>||<box>||<box>`,
    "bg-position": `[[left|center|right|top|bottom|<length-percentage>]|[left|center|right|<length-percentage>] [top|center|bottom|<length-percentage>]|[center|[left|right] <length-percentage>?]&&[center|[top|bottom] <length-percentage>?]]`,
    "bg-size": `[<length-percentage>|auto]{1,2}|cover|contain`,
    "blur()": `blur( <length> )`,
    "blend-mode": `normal|multiply|screen|overlay|darken|lighten|color-dodge|color-burn|hard-light|soft-light|difference|exclusion|hue|saturation|color|luminosity`,
    box: `border-box|padding-box|content-box`,
    "brightness()": `brightness( <number-percentage> )`,
    "calc()": `calc( <calc-sum> )`,
    "calc-sum": `<calc-product> [['+'|'-'] <calc-product>]*`,
    "calc-product": `<calc-value> ['*' <calc-value>|'/' <number>]*`,
    "calc-value": `<number>|<dimension>|<percentage>|( <calc-sum> )`,
    "cf-final-image": `<image>|<color>`,
    "cf-mixing-image": `<percentage>?&&<image>`,
    "circle()": `circle( [<shape-radius>]? [at <position>]? )`,
    "clamp()": `clamp( <calc-sum>#{3} )`,
    "class-selector": `'.' <ident-token>`,
    "clip-source": `<url>`,
    color: `<rgb()>|<rgba()>|<hsl()>|<hsla()>|<hwb()>|<lab()>|<lch()>|<hex-color>|<named-color>|currentcolor|<deprecated-system-color>`,
    "color-stop": `<color-stop-length>|<color-stop-angle>`,
    "color-stop-angle": `<angle-percentage>{1,2}`,
    "color-stop-length": `<length-percentage>{1,2}`,
    "color-stop-list": `[<linear-color-stop> [, <linear-color-hint>]?]# , <linear-color-stop>`,
    combinator: `'>'|'+'|'~'|['||']`,
    "common-lig-values": `[common-ligatures|no-common-ligatures]`,
    "compat-auto": `searchfield|textarea|push-button|slider-horizontal|checkbox|radio|square-button|menulist|listbox|meter|progress-bar|button`,
    "composite-style": `clear|copy|source-over|source-in|source-out|source-atop|destination-over|destination-in|destination-out|destination-atop|xor`,
    "compositing-operator": `add|subtract|intersect|exclude`,
    "compound-selector": `[<type-selector>? <subclass-selector>* [<pseudo-element-selector> <pseudo-class-selector>*]*]!`,
    "compound-selector-list": `<compound-selector>#`,
    "complex-selector": `<compound-selector> [<combinator>? <compound-selector>]*`,
    "complex-selector-list": `<complex-selector>#`,
    "conic-gradient()": `conic-gradient( [from <angle>]? [at <position>]? , <angular-color-stop-list> )`,
    "contextual-alt-values": `[contextual|no-contextual]`,
    "content-distribution": `space-between|space-around|space-evenly|stretch`,
    "content-list": `[<string>|contents|<image>|<counter>|<quote>|<target>|<leader()>|<attr()>]+`,
    "content-position": `center|start|end|flex-start|flex-end`,
    "content-replacement": `<image>`,
    "contrast()": `contrast( [<number-percentage>] )`,
    counter: `<counter()>|<counters()>`,
    "counter()": `counter( <counter-name> , <counter-style>? )`,
    "counter-name": `<custom-ident>`,
    "counter-style": `<counter-style-name>|symbols( )`,
    "counter-style-name": `<custom-ident>`,
    "counters()": `counters( <counter-name> , <string> , <counter-style>? )`,
    "cross-fade()": `cross-fade( <cf-mixing-image> , <cf-final-image>? )`,
    "cubic-bezier-timing-function": `ease|ease-in|ease-out|ease-in-out|cubic-bezier( <number [0,1]> , <number> , <number [0,1]> , <number> )`,
    "deprecated-system-color": `ActiveBorder|ActiveCaption|AppWorkspace|Background|ButtonFace|ButtonHighlight|ButtonShadow|ButtonText|CaptionText|GrayText|Highlight|HighlightText|InactiveBorder|InactiveCaption|InactiveCaptionText|InfoBackground|InfoText|Menu|MenuText|Scrollbar|ThreeDDarkShadow|ThreeDFace|ThreeDHighlight|ThreeDLightShadow|ThreeDShadow|Window|WindowFrame|WindowText`,
    "discretionary-lig-values": `[discretionary-ligatures|no-discretionary-ligatures]`,
    "display-box": `contents|none`,
    "display-inside": `flow|flow-root|table|flex|grid|ruby`,
    "display-internal": `table-row-group|table-header-group|table-footer-group|table-row|table-cell|table-column-group|table-column|table-caption|ruby-base|ruby-text|ruby-base-container|ruby-text-container`,
    "display-legacy": `inline-block|inline-list-item|inline-table|inline-flex|inline-grid`,
    "display-listitem": `<display-outside>?&&[flow|flow-root]?&&list-item`,
    "display-outside": `block|inline|run-in`,
    "drop-shadow()": `drop-shadow( <length>{2,3} <color>? )`,
    "east-asian-variant-values": `[jis78|jis83|jis90|jis04|simplified|traditional]`,
    "east-asian-width-values": `[full-width|proportional-width]`,
    "element()": `element( <custom-ident> , [first|start|last|first-except]? )|element( <id-selector> )`,
    "ellipse()": `ellipse( [<shape-radius>{2}]? [at <position>]? )`,
    "ending-shape": `circle|ellipse`,
    "env()": `env( <custom-ident> , <declaration-value>? )`,
    "explicit-track-list": `[<line-names>? <track-size>]+ <line-names>?`,
    "family-name": `<string>|<custom-ident>+`,
    "feature-tag-value": `<string> [<integer>|on|off]?`,
    "feature-type": `@stylistic|@historical-forms|@styleset|@character-variant|@swash|@ornaments|@annotation`,
    "feature-value-block": `<feature-type> '{' <feature-value-declaration-list> '}'`,
    "feature-value-block-list": `<feature-value-block>+`,
    "feature-value-declaration": `<custom-ident> : <integer>+ ;`,
    "feature-value-declaration-list": `<feature-value-declaration>`,
    "feature-value-name": `<custom-ident>`,
    "fill-rule": `nonzero|evenodd`,
    "filter-function": `<blur()>|<brightness()>|<contrast()>|<drop-shadow()>|<grayscale()>|<hue-rotate()>|<invert()>|<opacity()>|<saturate()>|<sepia()>`,
    "filter-function-list": `[<filter-function>|<url>]+`,
    "final-bg-layer": `<'background-color'>||<bg-image>||<bg-position> [/ <bg-size>]?||<repeat-style>||<attachment>||<box>||<box>`,
    "fit-content()": `fit-content( [<length>|<percentage>] )`,
    "fixed-breadth": `<length-percentage>`,
    "fixed-repeat": `repeat( [<integer [1,∞]>] , [<line-names>? <fixed-size>]+ <line-names>? )`,
    "fixed-size": `<fixed-breadth>|minmax( <fixed-breadth> , <track-breadth> )|minmax( <inflexible-breadth> , <fixed-breadth> )`,
    "font-stretch-absolute": `normal|ultra-condensed|extra-condensed|condensed|semi-condensed|semi-expanded|expanded|extra-expanded|ultra-expanded|<percentage>`,
    "font-variant-css21": `[normal|small-caps]`,
    "font-weight-absolute": `normal|bold|<number [1,1000]>`,
    "frequency-percentage": `<frequency>|<percentage>`,
    "general-enclosed": `[<function-token> <any-value> )]|( <ident> <any-value> )`,
    "generic-family": `serif|sans-serif|cursive|fantasy|monospace|-apple-system`,
    "generic-name": `serif|sans-serif|cursive|fantasy|monospace`,
    "geometry-box": `<shape-box>|fill-box|stroke-box|view-box`,
    gradient: `<linear-gradient()>|<repeating-linear-gradient()>|<radial-gradient()>|<repeating-radial-gradient()>|<conic-gradient()>|<repeating-conic-gradient()>|<-legacy-gradient>`,
    "grayscale()": `grayscale( <number-percentage> )`,
    "grid-line": `auto|<custom-ident>|[<integer>&&<custom-ident>?]|[span&&[<integer>||<custom-ident>]]`,
    "historical-lig-values": `[historical-ligatures|no-historical-ligatures]`,
    "hsl()": `hsl( <hue> <percentage> <percentage> [/ <alpha-value>]? )|hsl( <hue> , <percentage> , <percentage> , <alpha-value>? )`,
    "hsla()": `hsla( <hue> <percentage> <percentage> [/ <alpha-value>]? )|hsla( <hue> , <percentage> , <percentage> , <alpha-value>? )`,
    hue: `<number>|<angle>`,
    "hue-rotate()": `hue-rotate( <angle> )`,
    "hwb()": `hwb( [<hue>|none] [<percentage>|none] [<percentage>|none] [/ [<alpha-value>|none]]? )`,
    image: `<url>|<image()>|<image-set()>|<element()>|<paint()>|<cross-fade()>|<gradient>`,
    "image()": `image( <image-tags>? [<image-src>? , <color>?]! )`,
    "image-set()": `image-set( <image-set-option># )`,
    "image-set-option": `[<image>|<string>] [<resolution>||type( <string> )]`,
    "image-src": `<url>|<string>`,
    "image-tags": `ltr|rtl`,
    "inflexible-breadth": `<length>|<percentage>|min-content|max-content|auto`,
    "inset()": `inset( <length-percentage>{1,4} [round <'border-radius'>]? )`,
    "invert()": `invert( <number-percentage> )`,
    "keyframes-name": `<custom-ident>|<string>`,
    "keyframe-block": `<keyframe-selector># { <declaration-list> }`,
    "keyframe-block-list": `<keyframe-block>+`,
    "keyframe-selector": `from|to|<percentage>`,
    "layer()": `layer( <layer-name> )`,
    "layer-name": `<ident> ['.' <ident>]*`,
    "leader()": `leader( <leader-type> )`,
    "leader-type": `dotted|solid|space|<string>`,
    "length-percentage": `<length>|<percentage>`,
    "line-names": `'[' <custom-ident>* ']'`,
    "line-name-list": `[<line-names>|<name-repeat>]+`,
    "line-style": `none|hidden|dotted|dashed|solid|double|groove|ridge|inset|outset`,
    "line-width": `<length>|thin|medium|thick`,
    "linear-color-hint": `<length-percentage>`,
    "linear-color-stop": `<color> <color-stop-length>?`,
    "linear-gradient()": `linear-gradient( [<angle>|to <side-or-corner>]? , <color-stop-list> )`,
    "mask-layer": `<mask-reference>||<position> [/ <bg-size>]?||<repeat-style>||<geometry-box>||[<geometry-box>|no-clip]||<compositing-operator>||<masking-mode>`,
    "mask-position": `[<length-percentage>|left|center|right] [<length-percentage>|top|center|bottom]?`,
    "mask-reference": `none|<image>|<mask-source>`,
    "mask-source": `<url>`,
    "masking-mode": `alpha|luminance|match-source`,
    "matrix()": `matrix( <number>#{6} )`,
    "matrix3d()": `matrix3d( <number>#{16} )`,
    "max()": `max( <calc-sum># )`,
    "media-and": `<media-in-parens> [and <media-in-parens>]+`,
    "media-condition": `<media-not>|<media-and>|<media-or>|<media-in-parens>`,
    "media-condition-without-or": `<media-not>|<media-and>|<media-in-parens>`,
    "media-feature": `( [<mf-plain>|<mf-boolean>|<mf-range>] )`,
    "media-in-parens": `( <media-condition> )|<media-feature>|<general-enclosed>`,
    "media-not": `not <media-in-parens>`,
    "media-or": `<media-in-parens> [or <media-in-parens>]+`,
    "media-query": `<media-condition>|[not|only]? <media-type> [and <media-condition-without-or>]?`,
    "media-query-list": `<media-query>#`,
    "media-type": `<ident>`,
    "mf-boolean": `<mf-name>`,
    "mf-name": `<ident>`,
    "mf-plain": `<mf-name> : <mf-value>`,
    "mf-range": `<mf-name> ['<'|'>']? '='? <mf-value>|<mf-value> ['<'|'>']? '='? <mf-name>|<mf-value> '<' '='? <mf-name> '<' '='? <mf-value>|<mf-value> '>' '='? <mf-name> '>' '='? <mf-value>`,
    "mf-value": `<number>|<dimension>|<ident>|<ratio>`,
    "min()": `min( <calc-sum># )`,
    "minmax()": `minmax( [<length>|<percentage>|min-content|max-content|auto] , [<length>|<percentage>|<flex>|min-content|max-content|auto] )`,
    "name-repeat": `repeat( [<integer [1,∞]>|auto-fill] , <line-names>+ )`,
    "named-color": `transparent|aliceblue|antiquewhite|aqua|aquamarine|azure|beige|bisque|black|blanchedalmond|blue|blueviolet|brown|burlywood|cadetblue|chartreuse|chocolate|coral|cornflowerblue|cornsilk|crimson|cyan|darkblue|darkcyan|darkgoldenrod|darkgray|darkgreen|darkgrey|darkkhaki|darkmagenta|darkolivegreen|darkorange|darkorchid|darkred|darksalmon|darkseagreen|darkslateblue|darkslategray|darkslategrey|darkturquoise|darkviolet|deeppink|deepskyblue|dimgray|dimgrey|dodgerblue|firebrick|floralwhite|forestgreen|fuchsia|gainsboro|ghostwhite|gold|goldenrod|gray|green|greenyellow|grey|honeydew|hotpink|indianred|indigo|ivory|khaki|lavender|lavenderblush|lawngreen|lemonchiffon|lightblue|lightcoral|lightcyan|lightgoldenrodyellow|lightgray|lightgreen|lightgrey|lightpink|lightsalmon|lightseagreen|lightskyblue|lightslategray|lightslategrey|lightsteelblue|lightyellow|lime|limegreen|linen|magenta|maroon|mediumaquamarine|mediumblue|mediumorchid|mediumpurple|mediumseagreen|mediumslateblue|mediumspringgreen|mediumturquoise|mediumvioletred|midnightblue|mintcream|mistyrose|moccasin|navajowhite|navy|oldlace|olive|olivedrab|orange|orangered|orchid|palegoldenrod|palegreen|paleturquoise|palevioletred|papayawhip|peachpuff|peru|pink|plum|powderblue|purple|rebeccapurple|red|rosybrown|royalblue|saddlebrown|salmon|sandybrown|seagreen|seashell|sienna|silver|skyblue|slateblue|slategray|slategrey|snow|springgreen|steelblue|tan|teal|thistle|tomato|turquoise|violet|wheat|white|whitesmoke|yellow|yellowgreen|<-non-standard-color>`,
    "namespace-prefix": `<ident>`,
    "ns-prefix": `[<ident-token>|'*']? '|'`,
    "number-percentage": `<number>|<percentage>`,
    "numeric-figure-values": `[lining-nums|oldstyle-nums]`,
    "numeric-fraction-values": `[diagonal-fractions|stacked-fractions]`,
    "numeric-spacing-values": `[proportional-nums|tabular-nums]`,
    nth: `<an-plus-b>|even|odd`,
    "opacity()": `opacity( [<number-percentage>] )`,
    "overflow-position": `unsafe|safe`,
    "outline-radius": `<length>|<percentage>`,
    "page-body": `<declaration>? [; <page-body>]?|<page-margin-box> <page-body>`,
    "page-margin-box": `<page-margin-box-type> '{' <declaration-list> '}'`,
    "page-margin-box-type": `@top-left-corner|@top-left|@top-center|@top-right|@top-right-corner|@bottom-left-corner|@bottom-left|@bottom-center|@bottom-right|@bottom-right-corner|@left-top|@left-middle|@left-bottom|@right-top|@right-middle|@right-bottom`,
    "page-selector-list": `[<page-selector>#]?`,
    "page-selector": `<pseudo-page>+|<ident> <pseudo-page>*`,
    "page-size": `A5|A4|A3|B5|B4|JIS-B5|JIS-B4|letter|legal|ledger`,
    "path()": `path( [<fill-rule> ,]? <string> )`,
    "paint()": `paint( <ident> , <declaration-value>? )`,
    "perspective()": `perspective( <length> )`,
    "polygon()": `polygon( <fill-rule>? , [<length-percentage> <length-percentage>]# )`,
    position: `[[left|center|right]||[top|center|bottom]|[left|center|right|<length-percentage>] [top|center|bottom|<length-percentage>]?|[[left|right] <length-percentage>]&&[[top|bottom] <length-percentage>]]`,
    "pseudo-class-selector": `':' <ident-token>|':' <function-token> <any-value> ')'`,
    "pseudo-element-selector": `':' <pseudo-class-selector>`,
    "pseudo-page": `: [left|right|first|blank]`,
    quote: `open-quote|close-quote|no-open-quote|no-close-quote`,
    "radial-gradient()": `radial-gradient( [<ending-shape>||<size>]? [at <position>]? , <color-stop-list> )`,
    "relative-selector": `<combinator>? <complex-selector>`,
    "relative-selector-list": `<relative-selector>#`,
    "relative-size": `larger|smaller`,
    "repeat-style": `repeat-x|repeat-y|[repeat|space|round|no-repeat]{1,2}`,
    "repeating-conic-gradient()": `repeating-conic-gradient( [from <angle>]? [at <position>]? , <angular-color-stop-list> )`,
    "repeating-linear-gradient()": `repeating-linear-gradient( [<angle>|to <side-or-corner>]? , <color-stop-list> )`,
    "repeating-radial-gradient()": `repeating-radial-gradient( [<ending-shape>||<size>]? [at <position>]? , <color-stop-list> )`,
    "rgb()": `rgb( <percentage>{3} [/ <alpha-value>]? )|rgb( <number>{3} [/ <alpha-value>]? )|rgb( <percentage>#{3} , <alpha-value>? )|rgb( <number>#{3} , <alpha-value>? )`,
    "rgba()": `rgba( <percentage>{3} [/ <alpha-value>]? )|rgba( <number>{3} [/ <alpha-value>]? )|rgba( <percentage>#{3} , <alpha-value>? )|rgba( <number>#{3} , <alpha-value>? )`,
    "rotate()": `rotate( [<angle>|<zero>] )`,
    "rotate3d()": `rotate3d( <number> , <number> , <number> , [<angle>|<zero>] )`,
    "rotateX()": `rotateX( [<angle>|<zero>] )`,
    "rotateY()": `rotateY( [<angle>|<zero>] )`,
    "rotateZ()": `rotateZ( [<angle>|<zero>] )`,
    "saturate()": `saturate( <number-percentage> )`,
    "scale()": `scale( <number> , <number>? )`,
    "scale3d()": `scale3d( <number> , <number> , <number> )`,
    "scaleX()": `scaleX( <number> )`,
    "scaleY()": `scaleY( <number> )`,
    "scaleZ()": `scaleZ( <number> )`,
    "self-position": `center|start|end|self-start|self-end|flex-start|flex-end`,
    "shape-radius": `<length-percentage>|closest-side|farthest-side`,
    "skew()": `skew( [<angle>|<zero>] , [<angle>|<zero>]? )`,
    "skewX()": `skewX( [<angle>|<zero>] )`,
    "skewY()": `skewY( [<angle>|<zero>] )`,
    "sepia()": `sepia( <number-percentage> )`,
    shadow: `inset?&&<length>{2,4}&&<color>?`,
    "shadow-t": `[<length>{2,3}&&<color>?]`,
    shape: `rect( <top> , <right> , <bottom> , <left> )|rect( <top> <right> <bottom> <left> )`,
    "shape-box": `<box>|margin-box`,
    "side-or-corner": `[left|right]||[top|bottom]`,
    "single-animation": `<time>||<easing-function>||<time>||<single-animation-iteration-count>||<single-animation-direction>||<single-animation-fill-mode>||<single-animation-play-state>||[none|<keyframes-name>]`,
    "single-animation-direction": `normal|reverse|alternate|alternate-reverse`,
    "single-animation-fill-mode": `none|forwards|backwards|both`,
    "single-animation-iteration-count": `infinite|<number>`,
    "single-animation-play-state": `running|paused`,
    "single-animation-timeline": `auto|none|<timeline-name>`,
    "single-transition": `[none|<single-transition-property>]||<time>||<easing-function>||<time>`,
    "single-transition-property": `all|<custom-ident>`,
    size: `closest-side|farthest-side|closest-corner|farthest-corner|<length>|<length-percentage>{2}`,
    "step-position": `jump-start|jump-end|jump-none|jump-both|start|end`,
    "step-timing-function": `step-start|step-end|steps( <integer> [, <step-position>]? )`,
    "subclass-selector": `<id-selector>|<class-selector>|<attribute-selector>|<pseudo-class-selector>`,
    "supports-condition": `not <supports-in-parens>|<supports-in-parens> [and <supports-in-parens>]*|<supports-in-parens> [or <supports-in-parens>]*`,
    "supports-in-parens": `( <supports-condition> )|<supports-feature>|<general-enclosed>`,
    "supports-feature": `<supports-decl>|<supports-selector-fn>`,
    "supports-decl": `( <declaration> )`,
    "supports-selector-fn": `selector( <complex-selector> )`,
    symbol: `<string>|<image>|<custom-ident>`,
    target: `<target-counter()>|<target-counters()>|<target-text()>`,
    "target-counter()": `target-counter( [<string>|<url>] , <custom-ident> , <counter-style>? )`,
    "target-counters()": `target-counters( [<string>|<url>] , <custom-ident> , <string> , <counter-style>? )`,
    "target-text()": `target-text( [<string>|<url>] , [content|before|after|first-letter]? )`,
    "time-percentage": `<time>|<percentage>`,
    "timeline-name": `<custom-ident>|<string>`,
    "easing-function": `linear|<cubic-bezier-timing-function>|<step-timing-function>`,
    "track-breadth": `<length-percentage>|<flex>|min-content|max-content|auto`,
    "track-list": `[<line-names>? [<track-size>|<track-repeat>]]+ <line-names>?`,
    "track-repeat": `repeat( [<integer [1,∞]>] , [<line-names>? <track-size>]+ <line-names>? )`,
    "track-size": `<track-breadth>|minmax( <inflexible-breadth> , <track-breadth> )|fit-content( [<length>|<percentage>] )`,
    "transform-function": `<matrix()>|<translate()>|<translateX()>|<translateY()>|<scale()>|<scaleX()>|<scaleY()>|<rotate()>|<skew()>|<skewX()>|<skewY()>|<matrix3d()>|<translate3d()>|<translateZ()>|<scale3d()>|<scaleZ()>|<rotate3d()>|<rotateX()>|<rotateY()>|<rotateZ()>|<perspective()>`,
    "transform-list": `<transform-function>+`,
    "translate()": `translate( <length-percentage> , <length-percentage>? )`,
    "translate3d()": `translate3d( <length-percentage> , <length-percentage> , <length> )`,
    "translateX()": `translateX( <length-percentage> )`,
    "translateY()": `translateY( <length-percentage> )`,
    "translateZ()": `translateZ( <length> )`,
    "type-or-unit": `string|color|url|integer|number|length|angle|time|frequency|cap|ch|em|ex|ic|lh|rlh|rem|vb|vi|vw|vh|vmin|vmax|mm|Q|cm|in|pt|pc|px|deg|grad|rad|turn|ms|s|Hz|kHz|%`,
    "type-selector": `<wq-name>|<ns-prefix>? '*'`,
    "var()": `var( <custom-property-name> , <declaration-value>? )`,
    "viewport-length": `auto|<length-percentage>`,
    "visual-box": `content-box|padding-box|border-box`,
    "wq-name": `<ns-prefix>? <ident-token>`,
    "-legacy-gradient": `<-webkit-gradient()>|<-legacy-linear-gradient>|<-legacy-repeating-linear-gradient>|<-legacy-radial-gradient>|<-legacy-repeating-radial-gradient>`,
    "-legacy-linear-gradient": `-moz-linear-gradient( <-legacy-linear-gradient-arguments> )|-webkit-linear-gradient( <-legacy-linear-gradient-arguments> )|-o-linear-gradient( <-legacy-linear-gradient-arguments> )`,
    "-legacy-repeating-linear-gradient": `-moz-repeating-linear-gradient( <-legacy-linear-gradient-arguments> )|-webkit-repeating-linear-gradient( <-legacy-linear-gradient-arguments> )|-o-repeating-linear-gradient( <-legacy-linear-gradient-arguments> )`,
    "-legacy-linear-gradient-arguments": `[<angle>|<side-or-corner>]? , <color-stop-list>`,
    "-legacy-radial-gradient": `-moz-radial-gradient( <-legacy-radial-gradient-arguments> )|-webkit-radial-gradient( <-legacy-radial-gradient-arguments> )|-o-radial-gradient( <-legacy-radial-gradient-arguments> )`,
    "-legacy-repeating-radial-gradient": `-moz-repeating-radial-gradient( <-legacy-radial-gradient-arguments> )|-webkit-repeating-radial-gradient( <-legacy-radial-gradient-arguments> )|-o-repeating-radial-gradient( <-legacy-radial-gradient-arguments> )`,
    "-legacy-radial-gradient-arguments": `[<position> ,]? [[[<-legacy-radial-gradient-shape>||<-legacy-radial-gradient-size>]|[<length>|<percentage>]{2}] ,]? <color-stop-list>`,
    "-legacy-radial-gradient-size": `closest-side|closest-corner|farthest-side|farthest-corner|contain|cover`,
    "-legacy-radial-gradient-shape": `circle|ellipse`,
    "-non-standard-font": `-apple-system-body|-apple-system-headline|-apple-system-subheadline|-apple-system-caption1|-apple-system-caption2|-apple-system-footnote|-apple-system-short-body|-apple-system-short-headline|-apple-system-short-subheadline|-apple-system-short-caption1|-apple-system-short-footnote|-apple-system-tall-body`,
    "-non-standard-color": `-moz-ButtonDefault|-moz-ButtonHoverFace|-moz-ButtonHoverText|-moz-CellHighlight|-moz-CellHighlightText|-moz-Combobox|-moz-ComboboxText|-moz-Dialog|-moz-DialogText|-moz-dragtargetzone|-moz-EvenTreeRow|-moz-Field|-moz-FieldText|-moz-html-CellHighlight|-moz-html-CellHighlightText|-moz-mac-accentdarkestshadow|-moz-mac-accentdarkshadow|-moz-mac-accentface|-moz-mac-accentlightesthighlight|-moz-mac-accentlightshadow|-moz-mac-accentregularhighlight|-moz-mac-accentregularshadow|-moz-mac-chrome-active|-moz-mac-chrome-inactive|-moz-mac-focusring|-moz-mac-menuselect|-moz-mac-menushadow|-moz-mac-menutextselect|-moz-MenuHover|-moz-MenuHoverText|-moz-MenuBarText|-moz-MenuBarHoverText|-moz-nativehyperlinktext|-moz-OddTreeRow|-moz-win-communicationstext|-moz-win-mediatext|-moz-activehyperlinktext|-moz-default-background-color|-moz-default-color|-moz-hyperlinktext|-moz-visitedhyperlinktext|-webkit-activelink|-webkit-focus-ring-color|-webkit-link|-webkit-text`,
    "-non-standard-image-rendering": `optimize-contrast|-moz-crisp-edges|-o-crisp-edges|-webkit-optimize-contrast`,
    "-non-standard-overflow": `-moz-scrollbars-none|-moz-scrollbars-horizontal|-moz-scrollbars-vertical|-moz-hidden-unscrollable`,
    "-non-standard-width": `fill-available|min-intrinsic|intrinsic|-moz-available|-moz-fit-content|-moz-min-content|-moz-max-content|-webkit-min-content|-webkit-max-content`,
    "-webkit-gradient()": `-webkit-gradient( <-webkit-gradient-type> , <-webkit-gradient-point> [, <-webkit-gradient-point>|, <-webkit-gradient-radius> , <-webkit-gradient-point>] [, <-webkit-gradient-radius>]? [, <-webkit-gradient-color-stop>]* )`,
    "-webkit-gradient-color-stop": `from( <color> )|color-stop( [<number-zero-one>|<percentage>] , <color> )|to( <color> )`,
    "-webkit-gradient-point": `[left|center|right|<length-percentage>] [top|center|bottom|<length-percentage>]`,
    "-webkit-gradient-radius": `<length>|<percentage>`,
    "-webkit-gradient-type": `linear|radial`,
    "-webkit-mask-box-repeat": `repeat|stretch|round`,
    "-webkit-mask-clip-style": `border|border-box|padding|padding-box|content|content-box|text`,
    "-ms-filter-function-list": `<-ms-filter-function>+`,
    "-ms-filter-function": `<-ms-filter-function-progid>|<-ms-filter-function-legacy>`,
    "-ms-filter-function-progid": `'progid:' [<ident-token> '.']* [<ident-token>|<function-token> <any-value>? )]`,
    "-ms-filter-function-legacy": `<ident-token>|<function-token> <any-value>? )`,
    "-ms-filter": `<string>`,
    age: `child|young|old`,
    "attr-name": `<wq-name>`,
    "attr-fallback": `<any-value>`,
    "bg-clip": `<box>|border|text`,
    "border-radius": `<length-percentage>{1,2}`,
    bottom: `<length>|auto`,
    "generic-voice": `[<age>? <gender> <integer>?]`,
    gender: `male|female|neutral`,
    "lab()": `lab( [<percentage>|<number>|none] [<percentage>|<number>|none] [<percentage>|<number>|none] [/ [<alpha-value>|none]]? )`,
    "lch()": `lch( [<percentage>|<number>|none] [<percentage>|<number>|none] [<hue>|none] [/ [<alpha-value>|none]]? )`,
    left: `<length>|auto`,
    "mask-image": `<mask-reference>#`,
    paint: `none|<color>|<url> [none|<color>]?|context-fill|context-stroke`,
    ratio: `<number [0,∞]> [/ <number [0,∞]>]?`,
    "reversed-counter-name": `reversed( <counter-name> )`,
    right: `<length>|auto`,
    "svg-length": `<percentage>|<length>|<number>`,
    "svg-writing-mode": `lr-tb|rl-tb|tb-rl|lr|rl|tb`,
    top: `<length>|auto`,
    "track-group": `'(' [<string>* <track-minmax> <string>*]+ ')' ['[' <positive-integer> ']']?|<track-minmax>`,
    "track-list-v0": `[<string>* <track-group> <string>*]+|none`,
    "track-minmax": `minmax( <track-breadth> , <track-breadth> )|auto|<track-breadth>|fit-content`,
    x: `<number>`,
    y: `<number>`,
    declaration: `<ident-token> : <declaration-value>? ['!' important]?`,
    "declaration-list": `[<declaration>? ';']* <declaration>?`,
    url: `url( <string> <url-modifier>* )|<url-token>`,
    "url-modifier": `<ident>|<function-token> <any-value> )`,
    "number-zero-one": `<number [0,1]>`,
    "number-one-or-greater": `<number [1,∞]>`,
    "positive-integer": `<integer [0,∞]>`,
    "-non-standard-display": `-ms-inline-flexbox|-ms-grid|-ms-inline-grid|-webkit-flex|-webkit-inline-flex|-webkit-box|-webkit-inline-box|-moz-inline-stack|-moz-box|-moz-inline-box`
  },
  properties: {
    "--*": `<declaration-value>`,
    "-ms-accelerator": `false|true`,
    "-ms-block-progression": `tb|rl|bt|lr`,
    "-ms-content-zoom-chaining": `none|chained`,
    "-ms-content-zooming": `none|zoom`,
    "-ms-content-zoom-limit": `<'-ms-content-zoom-limit-min'> <'-ms-content-zoom-limit-max'>`,
    "-ms-content-zoom-limit-max": `<percentage>`,
    "-ms-content-zoom-limit-min": `<percentage>`,
    "-ms-content-zoom-snap": `<'-ms-content-zoom-snap-type'>||<'-ms-content-zoom-snap-points'>`,
    "-ms-content-zoom-snap-points": `snapInterval( <percentage> , <percentage> )|snapList( <percentage># )`,
    "-ms-content-zoom-snap-type": `none|proximity|mandatory`,
    "-ms-filter": `<string>`,
    "-ms-flow-from": `[none|<custom-ident>]#`,
    "-ms-flow-into": `[none|<custom-ident>]#`,
    "-ms-grid-columns": `none|<track-list>|<auto-track-list>`,
    "-ms-grid-rows": `none|<track-list>|<auto-track-list>`,
    "-ms-high-contrast-adjust": `auto|none`,
    "-ms-hyphenate-limit-chars": `auto|<integer>{1,3}`,
    "-ms-hyphenate-limit-lines": `no-limit|<integer>`,
    "-ms-hyphenate-limit-zone": `<percentage>|<length>`,
    "-ms-ime-align": `auto|after`,
    "-ms-overflow-style": `auto|none|scrollbar|-ms-autohiding-scrollbar`,
    "-ms-scrollbar-3dlight-color": `<color>`,
    "-ms-scrollbar-arrow-color": `<color>`,
    "-ms-scrollbar-base-color": `<color>`,
    "-ms-scrollbar-darkshadow-color": `<color>`,
    "-ms-scrollbar-face-color": `<color>`,
    "-ms-scrollbar-highlight-color": `<color>`,
    "-ms-scrollbar-shadow-color": `<color>`,
    "-ms-scrollbar-track-color": `<color>`,
    "-ms-scroll-chaining": `chained|none`,
    "-ms-scroll-limit": `<'-ms-scroll-limit-x-min'> <'-ms-scroll-limit-y-min'> <'-ms-scroll-limit-x-max'> <'-ms-scroll-limit-y-max'>`,
    "-ms-scroll-limit-x-max": `auto|<length>`,
    "-ms-scroll-limit-x-min": `<length>`,
    "-ms-scroll-limit-y-max": `auto|<length>`,
    "-ms-scroll-limit-y-min": `<length>`,
    "-ms-scroll-rails": `none|railed`,
    "-ms-scroll-snap-points-x": `snapInterval( <length-percentage> , <length-percentage> )|snapList( <length-percentage># )`,
    "-ms-scroll-snap-points-y": `snapInterval( <length-percentage> , <length-percentage> )|snapList( <length-percentage># )`,
    "-ms-scroll-snap-type": `none|proximity|mandatory`,
    "-ms-scroll-snap-x": `<'-ms-scroll-snap-type'> <'-ms-scroll-snap-points-x'>`,
    "-ms-scroll-snap-y": `<'-ms-scroll-snap-type'> <'-ms-scroll-snap-points-y'>`,
    "-ms-scroll-translation": `none|vertical-to-horizontal`,
    "-ms-text-autospace": `none|ideograph-alpha|ideograph-numeric|ideograph-parenthesis|ideograph-space`,
    "-ms-touch-select": `grippers|none`,
    "-ms-user-select": `none|element|text`,
    "-ms-wrap-flow": `auto|both|start|end|maximum|clear`,
    "-ms-wrap-margin": `<length>`,
    "-ms-wrap-through": `wrap|none`,
    "-moz-appearance": `none|button|button-arrow-down|button-arrow-next|button-arrow-previous|button-arrow-up|button-bevel|button-focus|caret|checkbox|checkbox-container|checkbox-label|checkmenuitem|dualbutton|groupbox|listbox|listitem|menuarrow|menubar|menucheckbox|menuimage|menuitem|menuitemtext|menulist|menulist-button|menulist-text|menulist-textfield|menupopup|menuradio|menuseparator|meterbar|meterchunk|progressbar|progressbar-vertical|progresschunk|progresschunk-vertical|radio|radio-container|radio-label|radiomenuitem|range|range-thumb|resizer|resizerpanel|scale-horizontal|scalethumbend|scalethumb-horizontal|scalethumbstart|scalethumbtick|scalethumb-vertical|scale-vertical|scrollbarbutton-down|scrollbarbutton-left|scrollbarbutton-right|scrollbarbutton-up|scrollbarthumb-horizontal|scrollbarthumb-vertical|scrollbartrack-horizontal|scrollbartrack-vertical|searchfield|separator|sheet|spinner|spinner-downbutton|spinner-textfield|spinner-upbutton|splitter|statusbar|statusbarpanel|tab|tabpanel|tabpanels|tab-scroll-arrow-back|tab-scroll-arrow-forward|textfield|textfield-multiline|toolbar|toolbarbutton|toolbarbutton-dropdown|toolbargripper|toolbox|tooltip|treeheader|treeheadercell|treeheadersortarrow|treeitem|treeline|treetwisty|treetwistyopen|treeview|-moz-mac-unified-toolbar|-moz-win-borderless-glass|-moz-win-browsertabbar-toolbox|-moz-win-communicationstext|-moz-win-communications-toolbox|-moz-win-exclude-glass|-moz-win-glass|-moz-win-mediatext|-moz-win-media-toolbox|-moz-window-button-box|-moz-window-button-box-maximized|-moz-window-button-close|-moz-window-button-maximize|-moz-window-button-minimize|-moz-window-button-restore|-moz-window-frame-bottom|-moz-window-frame-left|-moz-window-frame-right|-moz-window-titlebar|-moz-window-titlebar-maximized`,
    "-moz-binding": `<url>|none`,
    "-moz-border-bottom-colors": `<color>+|none`,
    "-moz-border-left-colors": `<color>+|none`,
    "-moz-border-right-colors": `<color>+|none`,
    "-moz-border-top-colors": `<color>+|none`,
    "-moz-context-properties": `none|[fill|fill-opacity|stroke|stroke-opacity]#`,
    "-moz-float-edge": `border-box|content-box|margin-box|padding-box`,
    "-moz-force-broken-image-icon": `0|1`,
    "-moz-image-region": `<shape>|auto`,
    "-moz-orient": `inline|block|horizontal|vertical`,
    "-moz-outline-radius": `<outline-radius>{1,4} [/ <outline-radius>{1,4}]?`,
    "-moz-outline-radius-bottomleft": `<outline-radius>`,
    "-moz-outline-radius-bottomright": `<outline-radius>`,
    "-moz-outline-radius-topleft": `<outline-radius>`,
    "-moz-outline-radius-topright": `<outline-radius>`,
    "-moz-stack-sizing": `ignore|stretch-to-fit`,
    "-moz-text-blink": `none|blink`,
    "-moz-user-focus": `ignore|normal|select-after|select-before|select-menu|select-same|select-all|none`,
    "-moz-user-input": `auto|none|enabled|disabled`,
    "-moz-user-modify": `read-only|read-write|write-only`,
    "-moz-window-dragging": `drag|no-drag`,
    "-moz-window-shadow": `default|menu|tooltip|sheet|none`,
    "-webkit-appearance": `none|button|button-bevel|caps-lock-indicator|caret|checkbox|default-button|inner-spin-button|listbox|listitem|media-controls-background|media-controls-fullscreen-background|media-current-time-display|media-enter-fullscreen-button|media-exit-fullscreen-button|media-fullscreen-button|media-mute-button|media-overlay-play-button|media-play-button|media-seek-back-button|media-seek-forward-button|media-slider|media-sliderthumb|media-time-remaining-display|media-toggle-closed-captions-button|media-volume-slider|media-volume-slider-container|media-volume-sliderthumb|menulist|menulist-button|menulist-text|menulist-textfield|meter|progress-bar|progress-bar-value|push-button|radio|scrollbarbutton-down|scrollbarbutton-left|scrollbarbutton-right|scrollbarbutton-up|scrollbargripper-horizontal|scrollbargripper-vertical|scrollbarthumb-horizontal|scrollbarthumb-vertical|scrollbartrack-horizontal|scrollbartrack-vertical|searchfield|searchfield-cancel-button|searchfield-decoration|searchfield-results-button|searchfield-results-decoration|slider-horizontal|slider-vertical|sliderthumb-horizontal|sliderthumb-vertical|square-button|textarea|textfield|-apple-pay-button`,
    "-webkit-border-before": `<'border-width'>||<'border-style'>||<color>`,
    "-webkit-border-before-color": `<color>`,
    "-webkit-border-before-style": `<'border-style'>`,
    "-webkit-border-before-width": `<'border-width'>`,
    "-webkit-box-reflect": `[above|below|right|left]? <length>? <image>?`,
    "-webkit-line-clamp": `none|<integer>`,
    "-webkit-mask": `[<mask-reference>||<position> [/ <bg-size>]?||<repeat-style>||[<box>|border|padding|content|text]||[<box>|border|padding|content]]#`,
    "-webkit-mask-attachment": `<attachment>#`,
    "-webkit-mask-clip": `[<box>|border|padding|content|text]#`,
    "-webkit-mask-composite": `<composite-style>#`,
    "-webkit-mask-image": `<mask-reference>#`,
    "-webkit-mask-origin": `[<box>|border|padding|content]#`,
    "-webkit-mask-position": `<position>#`,
    "-webkit-mask-position-x": `[<length-percentage>|left|center|right]#`,
    "-webkit-mask-position-y": `[<length-percentage>|top|center|bottom]#`,
    "-webkit-mask-repeat": `<repeat-style>#`,
    "-webkit-mask-repeat-x": `repeat|no-repeat|space|round`,
    "-webkit-mask-repeat-y": `repeat|no-repeat|space|round`,
    "-webkit-mask-size": `<bg-size>#`,
    "-webkit-overflow-scrolling": `auto|touch`,
    "-webkit-tap-highlight-color": `<color>`,
    "-webkit-text-fill-color": `<color>`,
    "-webkit-text-stroke": `<length>||<color>`,
    "-webkit-text-stroke-color": `<color>`,
    "-webkit-text-stroke-width": `<length>`,
    "-webkit-touch-callout": `default|none`,
    "-webkit-user-modify": `read-only|read-write|read-write-plaintext-only`,
    "accent-color": `auto|<color>`,
    "align-content": `normal|<baseline-position>|<content-distribution>|<overflow-position>? <content-position>`,
    "align-items": `normal|stretch|<baseline-position>|[<overflow-position>? <self-position>]`,
    "align-self": `auto|normal|stretch|<baseline-position>|<overflow-position>? <self-position>`,
    "align-tracks": `[normal|<baseline-position>|<content-distribution>|<overflow-position>? <content-position>]#`,
    all: `initial|inherit|unset|revert|revert-layer`,
    animation: `<single-animation>#`,
    "animation-delay": `<time>#`,
    "animation-direction": `<single-animation-direction>#`,
    "animation-duration": `<time>#`,
    "animation-fill-mode": `<single-animation-fill-mode>#`,
    "animation-iteration-count": `<single-animation-iteration-count>#`,
    "animation-name": `[none|<keyframes-name>]#`,
    "animation-play-state": `<single-animation-play-state>#`,
    "animation-timing-function": `<easing-function>#`,
    "animation-timeline": `<single-animation-timeline>#`,
    appearance: `none|auto|textfield|menulist-button|<compat-auto>`,
    "aspect-ratio": `auto|<ratio>`,
    azimuth: `<angle>|[[left-side|far-left|left|center-left|center|center-right|right|far-right|right-side]||behind]|leftwards|rightwards`,
    "backdrop-filter": `none|<filter-function-list>`,
    "backface-visibility": `visible|hidden`,
    background: `[<bg-layer> ,]* <final-bg-layer>`,
    "background-attachment": `<attachment>#`,
    "background-blend-mode": `<blend-mode>#`,
    "background-clip": `<bg-clip>#`,
    "background-color": `<color>`,
    "background-image": `<bg-image>#`,
    "background-origin": `<box>#`,
    "background-position": `<bg-position>#`,
    "background-position-x": `[center|[[left|right|x-start|x-end]? <length-percentage>?]!]#`,
    "background-position-y": `[center|[[top|bottom|y-start|y-end]? <length-percentage>?]!]#`,
    "background-repeat": `<repeat-style>#`,
    "background-size": `<bg-size>#`,
    "block-overflow": `clip|ellipsis|<string>`,
    "block-size": `<'width'>`,
    border: `<line-width>||<line-style>||<color>`,
    "border-block": `<'border-top-width'>||<'border-top-style'>||<color>`,
    "border-block-color": `<'border-top-color'>{1,2}`,
    "border-block-style": `<'border-top-style'>`,
    "border-block-width": `<'border-top-width'>`,
    "border-block-end": `<'border-top-width'>||<'border-top-style'>||<color>`,
    "border-block-end-color": `<'border-top-color'>`,
    "border-block-end-style": `<'border-top-style'>`,
    "border-block-end-width": `<'border-top-width'>`,
    "border-block-start": `<'border-top-width'>||<'border-top-style'>||<color>`,
    "border-block-start-color": `<'border-top-color'>`,
    "border-block-start-style": `<'border-top-style'>`,
    "border-block-start-width": `<'border-top-width'>`,
    "border-bottom": `<line-width>||<line-style>||<color>`,
    "border-bottom-color": `<'border-top-color'>`,
    "border-bottom-left-radius": `<length-percentage>{1,2}`,
    "border-bottom-right-radius": `<length-percentage>{1,2}`,
    "border-bottom-style": `<line-style>`,
    "border-bottom-width": `<line-width>`,
    "border-collapse": `collapse|separate`,
    "border-color": `<color>{1,4}`,
    "border-end-end-radius": `<length-percentage>{1,2}`,
    "border-end-start-radius": `<length-percentage>{1,2}`,
    "border-image": `<'border-image-source'>||<'border-image-slice'> [/ <'border-image-width'>|/ <'border-image-width'>? / <'border-image-outset'>]?||<'border-image-repeat'>`,
    "border-image-outset": `[<length>|<number>]{1,4}`,
    "border-image-repeat": `[stretch|repeat|round|space]{1,2}`,
    "border-image-slice": `<number-percentage>{1,4}&&fill?`,
    "border-image-source": `none|<image>`,
    "border-image-width": `[<length-percentage>|<number>|auto]{1,4}`,
    "border-inline": `<'border-top-width'>||<'border-top-style'>||<color>`,
    "border-inline-end": `<'border-top-width'>||<'border-top-style'>||<color>`,
    "border-inline-color": `<'border-top-color'>{1,2}`,
    "border-inline-style": `<'border-top-style'>`,
    "border-inline-width": `<'border-top-width'>`,
    "border-inline-end-color": `<'border-top-color'>`,
    "border-inline-end-style": `<'border-top-style'>`,
    "border-inline-end-width": `<'border-top-width'>`,
    "border-inline-start": `<'border-top-width'>||<'border-top-style'>||<color>`,
    "border-inline-start-color": `<'border-top-color'>`,
    "border-inline-start-style": `<'border-top-style'>`,
    "border-inline-start-width": `<'border-top-width'>`,
    "border-left": `<line-width>||<line-style>||<color>`,
    "border-left-color": `<color>`,
    "border-left-style": `<line-style>`,
    "border-left-width": `<line-width>`,
    "border-radius": `<length-percentage>{1,4} [/ <length-percentage>{1,4}]?`,
    "border-right": `<line-width>||<line-style>||<color>`,
    "border-right-color": `<color>`,
    "border-right-style": `<line-style>`,
    "border-right-width": `<line-width>`,
    "border-spacing": `<length> <length>?`,
    "border-start-end-radius": `<length-percentage>{1,2}`,
    "border-start-start-radius": `<length-percentage>{1,2}`,
    "border-style": `<line-style>{1,4}`,
    "border-top": `<line-width>||<line-style>||<color>`,
    "border-top-color": `<color>`,
    "border-top-left-radius": `<length-percentage>{1,2}`,
    "border-top-right-radius": `<length-percentage>{1,2}`,
    "border-top-style": `<line-style>`,
    "border-top-width": `<line-width>`,
    "border-width": `<line-width>{1,4}`,
    bottom: `<length>|<percentage>|auto`,
    "box-align": `start|center|end|baseline|stretch`,
    "box-decoration-break": `slice|clone`,
    "box-direction": `normal|reverse|inherit`,
    "box-flex": `<number>`,
    "box-flex-group": `<integer>`,
    "box-lines": `single|multiple`,
    "box-ordinal-group": `<integer>`,
    "box-orient": `horizontal|vertical|inline-axis|block-axis|inherit`,
    "box-pack": `start|center|end|justify`,
    "box-shadow": `none|<shadow>#`,
    "box-sizing": `content-box|border-box`,
    "break-after": `auto|avoid|always|all|avoid-page|page|left|right|recto|verso|avoid-column|column|avoid-region|region`,
    "break-before": `auto|avoid|always|all|avoid-page|page|left|right|recto|verso|avoid-column|column|avoid-region|region`,
    "break-inside": `auto|avoid|avoid-page|avoid-column|avoid-region`,
    "caption-side": `top|bottom|block-start|block-end|inline-start|inline-end`,
    "caret-color": `auto|<color>`,
    clear: `none|left|right|both|inline-start|inline-end`,
    clip: `<shape>|auto`,
    "clip-path": `<clip-source>|[<basic-shape>||<geometry-box>]|none`,
    color: `<color>`,
    "print-color-adjust": `economy|exact`,
    "color-scheme": `normal|[light|dark|<custom-ident>]+&&only?`,
    "column-count": `<integer>|auto`,
    "column-fill": `auto|balance|balance-all`,
    "column-gap": `normal|<length-percentage>`,
    "column-rule": `<'column-rule-width'>||<'column-rule-style'>||<'column-rule-color'>`,
    "column-rule-color": `<color>`,
    "column-rule-style": `<'border-style'>`,
    "column-rule-width": `<'border-width'>`,
    "column-span": `none|all`,
    "column-width": `<length>|auto`,
    columns: `<'column-width'>||<'column-count'>`,
    contain: `none|strict|content|[size||layout||style||paint]`,
    content: `normal|none|[<content-replacement>|<content-list>] [/ [<string>|<counter>]+]?`,
    "content-visibility": `visible|auto|hidden`,
    "counter-increment": `[<counter-name> <integer>?]+|none`,
    "counter-reset": `[<counter-name> <integer>?|<reversed-counter-name> <integer>?]+|none`,
    "counter-set": `[<counter-name> <integer>?]+|none`,
    cursor: `[[<url> [<x> <y>]? ,]* [auto|default|none|context-menu|help|pointer|progress|wait|cell|crosshair|text|vertical-text|alias|copy|move|no-drop|not-allowed|e-resize|n-resize|ne-resize|nw-resize|s-resize|se-resize|sw-resize|w-resize|ew-resize|ns-resize|nesw-resize|nwse-resize|col-resize|row-resize|all-scroll|zoom-in|zoom-out|grab|grabbing|hand|-webkit-grab|-webkit-grabbing|-webkit-zoom-in|-webkit-zoom-out|-moz-grab|-moz-grabbing|-moz-zoom-in|-moz-zoom-out]]`,
    direction: `ltr|rtl`,
    display: `[<display-outside>||<display-inside>]|<display-listitem>|<display-internal>|<display-box>|<display-legacy>|<-non-standard-display>`,
    "empty-cells": `show|hide`,
    filter: `none|<filter-function-list>|<-ms-filter-function-list>`,
    flex: `none|[<'flex-grow'> <'flex-shrink'>?||<'flex-basis'>]`,
    "flex-basis": `content|<'width'>`,
    "flex-direction": `row|row-reverse|column|column-reverse`,
    "flex-flow": `<'flex-direction'>||<'flex-wrap'>`,
    "flex-grow": `<number>`,
    "flex-shrink": `<number>`,
    "flex-wrap": `nowrap|wrap|wrap-reverse`,
    float: `left|right|none|inline-start|inline-end`,
    font: `[[<'font-style'>||<font-variant-css21>||<'font-weight'>||<'font-stretch'>]? <'font-size'> [/ <'line-height'>]? <'font-family'>]|caption|icon|menu|message-box|small-caption|status-bar`,
    "font-family": `[<family-name>|<generic-family>]#`,
    "font-feature-settings": `normal|<feature-tag-value>#`,
    "font-kerning": `auto|normal|none`,
    "font-language-override": `normal|<string>`,
    "font-optical-sizing": `auto|none`,
    "font-variation-settings": `normal|[<string> <number>]#`,
    "font-size": `<absolute-size>|<relative-size>|<length-percentage>`,
    "font-size-adjust": `none|[ex-height|cap-height|ch-width|ic-width|ic-height]? [from-font|<number>]`,
    "font-smooth": `auto|never|always|<absolute-size>|<length>`,
    "font-stretch": `<font-stretch-absolute>`,
    "font-style": `normal|italic|oblique <angle>?`,
    "font-synthesis": `none|[weight||style||small-caps]`,
    "font-variant": `normal|none|[<common-lig-values>||<discretionary-lig-values>||<historical-lig-values>||<contextual-alt-values>||stylistic( <feature-value-name> )||historical-forms||styleset( <feature-value-name># )||character-variant( <feature-value-name># )||swash( <feature-value-name> )||ornaments( <feature-value-name> )||annotation( <feature-value-name> )||[small-caps|all-small-caps|petite-caps|all-petite-caps|unicase|titling-caps]||<numeric-figure-values>||<numeric-spacing-values>||<numeric-fraction-values>||ordinal||slashed-zero||<east-asian-variant-values>||<east-asian-width-values>||ruby]`,
    "font-variant-alternates": `normal|[stylistic( <feature-value-name> )||historical-forms||styleset( <feature-value-name># )||character-variant( <feature-value-name># )||swash( <feature-value-name> )||ornaments( <feature-value-name> )||annotation( <feature-value-name> )]`,
    "font-variant-caps": `normal|small-caps|all-small-caps|petite-caps|all-petite-caps|unicase|titling-caps`,
    "font-variant-east-asian": `normal|[<east-asian-variant-values>||<east-asian-width-values>||ruby]`,
    "font-variant-ligatures": `normal|none|[<common-lig-values>||<discretionary-lig-values>||<historical-lig-values>||<contextual-alt-values>]`,
    "font-variant-numeric": `normal|[<numeric-figure-values>||<numeric-spacing-values>||<numeric-fraction-values>||ordinal||slashed-zero]`,
    "font-variant-position": `normal|sub|super`,
    "font-weight": `<font-weight-absolute>|bolder|lighter`,
    "forced-color-adjust": `auto|none`,
    gap: `<'row-gap'> <'column-gap'>?`,
    grid: `<'grid-template'>|<'grid-template-rows'> / [auto-flow&&dense?] <'grid-auto-columns'>?|[auto-flow&&dense?] <'grid-auto-rows'>? / <'grid-template-columns'>`,
    "grid-area": `<grid-line> [/ <grid-line>]{0,3}`,
    "grid-auto-columns": `<track-size>+`,
    "grid-auto-flow": `[row|column]||dense`,
    "grid-auto-rows": `<track-size>+`,
    "grid-column": `<grid-line> [/ <grid-line>]?`,
    "grid-column-end": `<grid-line>`,
    "grid-column-gap": `<length-percentage>`,
    "grid-column-start": `<grid-line>`,
    "grid-gap": `<'grid-row-gap'> <'grid-column-gap'>?`,
    "grid-row": `<grid-line> [/ <grid-line>]?`,
    "grid-row-end": `<grid-line>`,
    "grid-row-gap": `<length-percentage>`,
    "grid-row-start": `<grid-line>`,
    "grid-template": `none|[<'grid-template-rows'> / <'grid-template-columns'>]|[<line-names>? <string> <track-size>? <line-names>?]+ [/ <explicit-track-list>]?`,
    "grid-template-areas": `none|<string>+`,
    "grid-template-columns": `none|<track-list>|<auto-track-list>|subgrid <line-name-list>?`,
    "grid-template-rows": `none|<track-list>|<auto-track-list>|subgrid <line-name-list>?`,
    "hanging-punctuation": `none|[first||[force-end|allow-end]||last]`,
    height: `auto|<length>|<percentage>|min-content|max-content|fit-content|fit-content( <length-percentage> )`,
    "hyphenate-character": `auto|<string>`,
    hyphens: `none|manual|auto`,
    "image-orientation": `from-image|<angle>|[<angle>? flip]`,
    "image-rendering": `auto|crisp-edges|pixelated|optimizeSpeed|optimizeQuality|<-non-standard-image-rendering>`,
    "image-resolution": `[from-image||<resolution>]&&snap?`,
    "ime-mode": `auto|normal|active|inactive|disabled`,
    "initial-letter": `normal|[<number> <integer>?]`,
    "initial-letter-align": `[auto|alphabetic|hanging|ideographic]`,
    "inline-size": `<'width'>`,
    "input-security": `auto|none`,
    inset: `<'top'>{1,4}`,
    "inset-block": `<'top'>{1,2}`,
    "inset-block-end": `<'top'>`,
    "inset-block-start": `<'top'>`,
    "inset-inline": `<'top'>{1,2}`,
    "inset-inline-end": `<'top'>`,
    "inset-inline-start": `<'top'>`,
    isolation: `auto|isolate`,
    "justify-content": `normal|<content-distribution>|<overflow-position>? [<content-position>|left|right]`,
    "justify-items": `normal|stretch|<baseline-position>|<overflow-position>? [<self-position>|left|right]|legacy|legacy&&[left|right|center]`,
    "justify-self": `auto|normal|stretch|<baseline-position>|<overflow-position>? [<self-position>|left|right]`,
    "justify-tracks": `[normal|<content-distribution>|<overflow-position>? [<content-position>|left|right]]#`,
    left: `<length>|<percentage>|auto`,
    "letter-spacing": `normal|<length-percentage>`,
    "line-break": `auto|loose|normal|strict|anywhere`,
    "line-clamp": `none|<integer>`,
    "line-height": `normal|<number>|<length>|<percentage>`,
    "line-height-step": `<length>`,
    "list-style": `<'list-style-type'>||<'list-style-position'>||<'list-style-image'>`,
    "list-style-image": `<image>|none`,
    "list-style-position": `inside|outside`,
    "list-style-type": `<counter-style>|<string>|none`,
    margin: `[<length>|<percentage>|auto]{1,4}`,
    "margin-block": `<'margin-left'>{1,2}`,
    "margin-block-end": `<'margin-left'>`,
    "margin-block-start": `<'margin-left'>`,
    "margin-bottom": `<length>|<percentage>|auto`,
    "margin-inline": `<'margin-left'>{1,2}`,
    "margin-inline-end": `<'margin-left'>`,
    "margin-inline-start": `<'margin-left'>`,
    "margin-left": `<length>|<percentage>|auto`,
    "margin-right": `<length>|<percentage>|auto`,
    "margin-top": `<length>|<percentage>|auto`,
    "margin-trim": `none|in-flow|all`,
    mask: `<mask-layer>#`,
    "mask-border": `<'mask-border-source'>||<'mask-border-slice'> [/ <'mask-border-width'>? [/ <'mask-border-outset'>]?]?||<'mask-border-repeat'>||<'mask-border-mode'>`,
    "mask-border-mode": `luminance|alpha`,
    "mask-border-outset": `[<length>|<number>]{1,4}`,
    "mask-border-repeat": `[stretch|repeat|round|space]{1,2}`,
    "mask-border-slice": `<number-percentage>{1,4} fill?`,
    "mask-border-source": `none|<image>`,
    "mask-border-width": `[<length-percentage>|<number>|auto]{1,4}`,
    "mask-clip": `[<geometry-box>|no-clip]#`,
    "mask-composite": `<compositing-operator>#`,
    "mask-image": `<mask-reference>#`,
    "mask-mode": `<masking-mode>#`,
    "mask-origin": `<geometry-box>#`,
    "mask-position": `<position>#`,
    "mask-repeat": `<repeat-style>#`,
    "mask-size": `<bg-size>#`,
    "mask-type": `luminance|alpha`,
    "masonry-auto-flow": `[pack|next]||[definite-first|ordered]`,
    "math-style": `normal|compact`,
    "max-block-size": `<'max-width'>`,
    "max-height": `none|<length-percentage>|min-content|max-content|fit-content|fit-content( <length-percentage> )`,
    "max-inline-size": `<'max-width'>`,
    "max-lines": `none|<integer>`,
    "max-width": `none|<length-percentage>|min-content|max-content|fit-content|fit-content( <length-percentage> )|<-non-standard-width>`,
    "min-block-size": `<'min-width'>`,
    "min-height": `auto|<length>|<percentage>|min-content|max-content|fit-content|fit-content( <length-percentage> )`,
    "min-inline-size": `<'min-width'>`,
    "min-width": `auto|<length>|<percentage>|min-content|max-content|fit-content|fit-content( <length-percentage> )|<-non-standard-width>`,
    "mix-blend-mode": `<blend-mode>|plus-lighter`,
    "object-fit": `fill|contain|cover|none|scale-down`,
    "object-position": `<position>`,
    offset: `[<'offset-position'>? [<'offset-path'> [<'offset-distance'>||<'offset-rotate'>]?]?]! [/ <'offset-anchor'>]?`,
    "offset-anchor": `auto|<position>`,
    "offset-distance": `<length-percentage>`,
    "offset-path": `none|ray( [<angle>&&<size>&&contain?] )|<path()>|<url>|[<basic-shape>||<geometry-box>]`,
    "offset-position": `auto|<position>`,
    "offset-rotate": `[auto|reverse]||<angle>`,
    opacity: `<alpha-value>`,
    order: `<integer>`,
    orphans: `<integer>`,
    outline: `[<'outline-color'>||<'outline-style'>||<'outline-width'>]`,
    "outline-color": `<color>|invert`,
    "outline-offset": `<length>`,
    "outline-style": `auto|<'border-style'>`,
    "outline-width": `<line-width>`,
    overflow: `[visible|hidden|clip|scroll|auto]{1,2}|<-non-standard-overflow>`,
    "overflow-anchor": `auto|none`,
    "overflow-block": `visible|hidden|clip|scroll|auto`,
    "overflow-clip-box": `padding-box|content-box`,
    "overflow-clip-margin": `<visual-box>||<length [0,∞]>`,
    "overflow-inline": `visible|hidden|clip|scroll|auto`,
    "overflow-wrap": `normal|break-word|anywhere`,
    "overflow-x": `visible|hidden|clip|scroll|auto`,
    "overflow-y": `visible|hidden|clip|scroll|auto`,
    "overscroll-behavior": `[contain|none|auto]{1,2}`,
    "overscroll-behavior-block": `contain|none|auto`,
    "overscroll-behavior-inline": `contain|none|auto`,
    "overscroll-behavior-x": `contain|none|auto`,
    "overscroll-behavior-y": `contain|none|auto`,
    padding: `[<length>|<percentage>]{1,4}`,
    "padding-block": `<'padding-left'>{1,2}`,
    "padding-block-end": `<'padding-left'>`,
    "padding-block-start": `<'padding-left'>`,
    "padding-bottom": `<length>|<percentage>`,
    "padding-inline": `<'padding-left'>{1,2}`,
    "padding-inline-end": `<'padding-left'>`,
    "padding-inline-start": `<'padding-left'>`,
    "padding-left": `<length>|<percentage>`,
    "padding-right": `<length>|<percentage>`,
    "padding-top": `<length>|<percentage>`,
    "page-break-after": `auto|always|avoid|left|right|recto|verso`,
    "page-break-before": `auto|always|avoid|left|right|recto|verso`,
    "page-break-inside": `auto|avoid`,
    "paint-order": `normal|[fill||stroke||markers]`,
    perspective: `none|<length>`,
    "perspective-origin": `<position>`,
    "place-content": `<'align-content'> <'justify-content'>?`,
    "place-items": `<'align-items'> <'justify-items'>?`,
    "place-self": `<'align-self'> <'justify-self'>?`,
    "pointer-events": `auto|none|visiblePainted|visibleFill|visibleStroke|visible|painted|fill|stroke|all|inherit`,
    position: `static|relative|absolute|sticky|fixed|-webkit-sticky`,
    quotes: `none|auto|[<string> <string>]+`,
    resize: `none|both|horizontal|vertical|block|inline`,
    right: `<length>|<percentage>|auto`,
    rotate: `none|<angle>|[x|y|z|<number>{3}]&&<angle>`,
    "row-gap": `normal|<length-percentage>`,
    "ruby-align": `start|center|space-between|space-around`,
    "ruby-merge": `separate|collapse|auto`,
    "ruby-position": `[alternate||[over|under]]|inter-character`,
    scale: `none|<number>{1,3}`,
    "scrollbar-color": `auto|<color>{2}`,
    "scrollbar-gutter": `auto|stable&&both-edges?`,
    "scrollbar-width": `auto|thin|none`,
    "scroll-behavior": `auto|smooth`,
    "scroll-margin": `<length>{1,4}`,
    "scroll-margin-block": `<length>{1,2}`,
    "scroll-margin-block-start": `<length>`,
    "scroll-margin-block-end": `<length>`,
    "scroll-margin-bottom": `<length>`,
    "scroll-margin-inline": `<length>{1,2}`,
    "scroll-margin-inline-start": `<length>`,
    "scroll-margin-inline-end": `<length>`,
    "scroll-margin-left": `<length>`,
    "scroll-margin-right": `<length>`,
    "scroll-margin-top": `<length>`,
    "scroll-padding": `[auto|<length-percentage>]{1,4}`,
    "scroll-padding-block": `[auto|<length-percentage>]{1,2}`,
    "scroll-padding-block-start": `auto|<length-percentage>`,
    "scroll-padding-block-end": `auto|<length-percentage>`,
    "scroll-padding-bottom": `auto|<length-percentage>`,
    "scroll-padding-inline": `[auto|<length-percentage>]{1,2}`,
    "scroll-padding-inline-start": `auto|<length-percentage>`,
    "scroll-padding-inline-end": `auto|<length-percentage>`,
    "scroll-padding-left": `auto|<length-percentage>`,
    "scroll-padding-right": `auto|<length-percentage>`,
    "scroll-padding-top": `auto|<length-percentage>`,
    "scroll-snap-align": `[none|start|end|center]{1,2}`,
    "scroll-snap-coordinate": `none|<position>#`,
    "scroll-snap-destination": `<position>`,
    "scroll-snap-points-x": `none|repeat( <length-percentage> )`,
    "scroll-snap-points-y": `none|repeat( <length-percentage> )`,
    "scroll-snap-stop": `normal|always`,
    "scroll-snap-type": `none|[x|y|block|inline|both] [mandatory|proximity]?`,
    "scroll-snap-type-x": `none|mandatory|proximity`,
    "scroll-snap-type-y": `none|mandatory|proximity`,
    "shape-image-threshold": `<alpha-value>`,
    "shape-margin": `<length-percentage>`,
    "shape-outside": `none|[<shape-box>||<basic-shape>]|<image>`,
    "tab-size": `<integer>|<length>`,
    "table-layout": `auto|fixed`,
    "text-align": `start|end|left|right|center|justify|match-parent`,
    "text-align-last": `auto|start|end|left|right|center|justify`,
    "text-combine-upright": `none|all|[digits <integer>?]`,
    "text-decoration": `<'text-decoration-line'>||<'text-decoration-style'>||<'text-decoration-color'>||<'text-decoration-thickness'>`,
    "text-decoration-color": `<color>`,
    "text-decoration-line": `none|[underline||overline||line-through||blink]|spelling-error|grammar-error`,
    "text-decoration-skip": `none|[objects||[spaces|[leading-spaces||trailing-spaces]]||edges||box-decoration]`,
    "text-decoration-skip-ink": `auto|all|none`,
    "text-decoration-style": `solid|double|dotted|dashed|wavy`,
    "text-decoration-thickness": `auto|from-font|<length>|<percentage>`,
    "text-emphasis": `<'text-emphasis-style'>||<'text-emphasis-color'>`,
    "text-emphasis-color": `<color>`,
    "text-emphasis-position": `[over|under]&&[right|left]`,
    "text-emphasis-style": `none|[[filled|open]||[dot|circle|double-circle|triangle|sesame]]|<string>`,
    "text-indent": `<length-percentage>&&hanging?&&each-line?`,
    "text-justify": `auto|inter-character|inter-word|none`,
    "text-orientation": `mixed|upright|sideways`,
    "text-overflow": `[clip|ellipsis|<string>]{1,2}`,
    "text-rendering": `auto|optimizeSpeed|optimizeLegibility|geometricPrecision`,
    "text-shadow": `none|<shadow-t>#`,
    "text-size-adjust": `none|auto|<percentage>`,
    "text-transform": `none|capitalize|uppercase|lowercase|full-width|full-size-kana`,
    "text-underline-offset": `auto|<length>|<percentage>`,
    "text-underline-position": `auto|from-font|[under||[left|right]]`,
    top: `<length>|<percentage>|auto`,
    "touch-action": `auto|none|[[pan-x|pan-left|pan-right]||[pan-y|pan-up|pan-down]||pinch-zoom]|manipulation`,
    transform: `none|<transform-list>`,
    "transform-box": `content-box|border-box|fill-box|stroke-box|view-box`,
    "transform-origin": `[<length-percentage>|left|center|right|top|bottom]|[[<length-percentage>|left|center|right]&&[<length-percentage>|top|center|bottom]] <length>?`,
    "transform-style": `flat|preserve-3d`,
    transition: `<single-transition>#`,
    "transition-delay": `<time>#`,
    "transition-duration": `<time>#`,
    "transition-property": `none|<single-transition-property>#`,
    "transition-timing-function": `<easing-function>#`,
    translate: `none|<length-percentage> [<length-percentage> <length>?]?`,
    "unicode-bidi": `normal|embed|isolate|bidi-override|isolate-override|plaintext|-moz-isolate|-moz-isolate-override|-moz-plaintext|-webkit-isolate|-webkit-isolate-override|-webkit-plaintext`,
    "user-select": `auto|text|none|contain|all`,
    "vertical-align": `baseline|sub|super|text-top|text-bottom|middle|top|bottom|<percentage>|<length>`,
    visibility: `visible|hidden|collapse`,
    "white-space": `normal|pre|nowrap|pre-wrap|pre-line|break-spaces`,
    widows: `<integer>`,
    width: `auto|<length>|<percentage>|min-content|max-content|fit-content|fit-content( <length-percentage> )|fill|stretch|intrinsic|-moz-max-content|-webkit-max-content|-moz-fit-content|-webkit-fit-content`,
    "will-change": `auto|<animateable-feature>#`,
    "word-break": `normal|break-all|keep-all|break-word`,
    "word-spacing": `normal|<length>`,
    "word-wrap": `normal|break-word`,
    "writing-mode": `horizontal-tb|vertical-rl|vertical-lr|sideways-rl|sideways-lr|<svg-writing-mode>`,
    "z-index": `auto|<integer>`,
    zoom: `normal|reset|<number>|<percentage>`,
    "-moz-background-clip": `padding|border`,
    "-moz-border-radius-bottomleft": `<'border-bottom-left-radius'>`,
    "-moz-border-radius-bottomright": `<'border-bottom-right-radius'>`,
    "-moz-border-radius-topleft": `<'border-top-left-radius'>`,
    "-moz-border-radius-topright": `<'border-bottom-right-radius'>`,
    "-moz-control-character-visibility": `visible|hidden`,
    "-moz-osx-font-smoothing": `auto|grayscale`,
    "-moz-user-select": `none|text|all|-moz-none`,
    "-ms-flex-align": `start|end|center|baseline|stretch`,
    "-ms-flex-item-align": `auto|start|end|center|baseline|stretch`,
    "-ms-flex-line-pack": `start|end|center|justify|distribute|stretch`,
    "-ms-flex-negative": `<'flex-shrink'>`,
    "-ms-flex-pack": `start|end|center|justify|distribute`,
    "-ms-flex-order": `<integer>`,
    "-ms-flex-positive": `<'flex-grow'>`,
    "-ms-flex-preferred-size": `<'flex-basis'>`,
    "-ms-interpolation-mode": `nearest-neighbor|bicubic`,
    "-ms-grid-column-align": `start|end|center|stretch`,
    "-ms-grid-row-align": `start|end|center|stretch`,
    "-ms-hyphenate-limit-last": `none|always|column|page|spread`,
    "-webkit-background-clip": `[<box>|border|padding|content|text]#`,
    "-webkit-column-break-after": `always|auto|avoid`,
    "-webkit-column-break-before": `always|auto|avoid`,
    "-webkit-column-break-inside": `always|auto|avoid`,
    "-webkit-font-smoothing": `auto|none|antialiased|subpixel-antialiased`,
    "-webkit-mask-box-image": `[<url>|<gradient>|none] [<length-percentage>{4} <-webkit-mask-box-repeat>{2}]?`,
    "-webkit-print-color-adjust": `economy|exact`,
    "-webkit-text-security": `none|circle|disc|square`,
    "-webkit-user-drag": `none|element|auto`,
    "-webkit-user-select": `auto|none|text|all`,
    "alignment-baseline": `auto|baseline|before-edge|text-before-edge|middle|central|after-edge|text-after-edge|ideographic|alphabetic|hanging|mathematical`,
    "baseline-shift": `baseline|sub|super|<svg-length>`,
    behavior: `<url>+`,
    "clip-rule": `nonzero|evenodd`,
    cue: `<'cue-before'> <'cue-after'>?`,
    "cue-after": `<url> <decibel>?|none`,
    "cue-before": `<url> <decibel>?|none`,
    "dominant-baseline": `auto|use-script|no-change|reset-size|ideographic|alphabetic|hanging|mathematical|central|middle|text-after-edge|text-before-edge`,
    fill: `<paint>`,
    "fill-opacity": `<number-zero-one>`,
    "fill-rule": `nonzero|evenodd`,
    "glyph-orientation-horizontal": `<angle>`,
    "glyph-orientation-vertical": `<angle>`,
    kerning: `auto|<svg-length>`,
    marker: `none|<url>`,
    "marker-end": `none|<url>`,
    "marker-mid": `none|<url>`,
    "marker-start": `none|<url>`,
    pause: `<'pause-before'> <'pause-after'>?`,
    "pause-after": `<time>|none|x-weak|weak|medium|strong|x-strong`,
    "pause-before": `<time>|none|x-weak|weak|medium|strong|x-strong`,
    rest: `<'rest-before'> <'rest-after'>?`,
    "rest-after": `<time>|none|x-weak|weak|medium|strong|x-strong`,
    "rest-before": `<time>|none|x-weak|weak|medium|strong|x-strong`,
    "shape-rendering": `auto|optimizeSpeed|crispEdges|geometricPrecision`,
    src: `[<url> [format( <string># )]?|local( <family-name> )]#`,
    speak: `auto|none|normal`,
    "speak-as": `normal|spell-out||digits||[literal-punctuation|no-punctuation]`,
    stroke: `<paint>`,
    "stroke-dasharray": `none|[<svg-length>+]#`,
    "stroke-dashoffset": `<svg-length>`,
    "stroke-linecap": `butt|round|square`,
    "stroke-linejoin": `miter|round|bevel`,
    "stroke-miterlimit": `<number-one-or-greater>`,
    "stroke-opacity": `<number-zero-one>`,
    "stroke-width": `<svg-length>`,
    "text-anchor": `start|middle|end`,
    "unicode-range": `<urange>#`,
    "voice-balance": `<number>|left|center|right|leftwards|rightwards`,
    "voice-duration": `auto|<time>`,
    "voice-family": `[[<family-name>|<generic-voice>] ,]* [<family-name>|<generic-voice>]|preserve`,
    "voice-pitch": `<frequency>&&absolute|[[x-low|low|medium|high|x-high]||[<frequency>|<semitones>|<percentage>]]`,
    "voice-range": `<frequency>&&absolute|[[x-low|low|medium|high|x-high]||[<frequency>|<semitones>|<percentage>]]`,
    "voice-rate": `[normal|x-slow|slow|medium|fast|x-fast]||<percentage>`,
    "voice-stress": `normal|strong|moderate|none|reduced`,
    "voice-volume": `silent|[[x-soft|soft|medium|loud|x-loud]||<decibel>]`
  },
  atrules: {
    charset: {
      prelude: `<string>`,
      descriptors: null
    },
    "counter-style": {
      prelude: `<counter-style-name>`,
      descriptors: {
        "additive-symbols": `[<integer>&&<symbol>]#`,
        fallback: `<counter-style-name>`,
        negative: `<symbol> <symbol>?`,
        pad: `<integer>&&<symbol>`,
        prefix: `<symbol>`,
        range: `[[<integer>|infinite]{2}]#|auto`,
        "speak-as": `auto|bullets|numbers|words|spell-out|<counter-style-name>`,
        suffix: `<symbol>`,
        symbols: `<symbol>+`,
        system: `cyclic|numeric|alphabetic|symbolic|additive|[fixed <integer>?]|[extends <counter-style-name>]`
      }
    },
    document: {
      prelude: `[<url>|url-prefix( <string> )|domain( <string> )|media-document( <string> )|regexp( <string> )]#`,
      descriptors: null
    },
    "font-face": {
      prelude: null,
      descriptors: {
        "ascent-override": `normal|<percentage>`,
        "descent-override": `normal|<percentage>`,
        "font-display": `[auto|block|swap|fallback|optional]`,
        "font-family": `<family-name>`,
        "font-feature-settings": `normal|<feature-tag-value>#`,
        "font-variation-settings": `normal|[<string> <number>]#`,
        "font-stretch": `<font-stretch-absolute>{1,2}`,
        "font-style": `normal|italic|oblique <angle>{0,2}`,
        "font-weight": `<font-weight-absolute>{1,2}`,
        "font-variant": `normal|none|[<common-lig-values>||<discretionary-lig-values>||<historical-lig-values>||<contextual-alt-values>||stylistic( <feature-value-name> )||historical-forms||styleset( <feature-value-name># )||character-variant( <feature-value-name># )||swash( <feature-value-name> )||ornaments( <feature-value-name> )||annotation( <feature-value-name> )||[small-caps|all-small-caps|petite-caps|all-petite-caps|unicase|titling-caps]||<numeric-figure-values>||<numeric-spacing-values>||<numeric-fraction-values>||ordinal||slashed-zero||<east-asian-variant-values>||<east-asian-width-values>||ruby]`,
        "line-gap-override": `normal|<percentage>`,
        "size-adjust": `<percentage>`,
        src: `[<url> [format( <string># )]?|local( <family-name> )]#`,
        "unicode-range": `<urange>#`
      }
    },
    "font-feature-values": {
      prelude: `<family-name>#`,
      descriptors: null
    },
    import: {
      prelude: `[<string>|<url>] [layer|layer( <layer-name> )]? [supports( [<supports-condition>|<declaration>] )]? <media-query-list>?`,
      descriptors: null
    },
    keyframes: {
      prelude: `<keyframes-name>`,
      descriptors: null
    },
    layer: {
      prelude: `[<layer-name>#|<layer-name>?]`,
      descriptors: null
    },
    media: {
      prelude: `<media-query-list>`,
      descriptors: null
    },
    namespace: {
      prelude: `<namespace-prefix>? [<string>|<url>]`,
      descriptors: null
    },
    page: {
      prelude: `<page-selector-list>`,
      descriptors: {
        bleed: `auto|<length>`,
        marks: `none|[crop||cross]`,
        size: `<length>{1,2}|auto|[<page-size>||[portrait|landscape]]`
      }
    },
    property: {
      prelude: `<custom-property-name>`,
      descriptors: {
        syntax: `<string>`,
        inherits: `true|false`,
        "initial-value": `<string>`
      }
    },
    "scroll-timeline": {
      prelude: `<timeline-name>`,
      descriptors: null
    },
    supports: {
      prelude: `<supports-condition>`,
      descriptors: null
    },
    viewport: {
      prelude: null,
      descriptors: {
        height: `<viewport-length>{1,2}`,
        "max-height": `<viewport-length>`,
        "max-width": `<viewport-length>`,
        "max-zoom": `auto|<number>|<percentage>`,
        "min-height": `<viewport-length>`,
        "min-width": `<viewport-length>`,
        "min-zoom": `auto|<number>|<percentage>`,
        orientation: `auto|portrait|landscape`,
        "user-zoom": `zoom|fixed`,
        "viewport-fit": `auto|contain|cover`,
        width: `<viewport-length>{1,2}`,
        zoom: `auto|<number>|<percentage>`
      }
    }
  }
};
var r7e = defineExports({
  generate: () => l7e,
  name: () => o7e,
  parse: () => c7e,
  structure: () => s7e
});
var hy = 43;
var gy = 45;
var _y = 110;
var vy = true;
var i7e = false;
function yy(e, t) {
  let n = this.tokenStart + e,
    r = this.charCodeAt(n);
  for ((r === hy || r === gy) && (t && this.error(`Number sign is not allowed`), n++); n < this.tokenEnd; n++) lv(this.charCodeAt(n)) || this.error(`Integer is expected`, n);
}

function by(e) {
  return yy.call(this, 0, e);
}

function xy(e, t) {
  if (!this.cmpChar(this.tokenStart + e, t)) {
    let n = ``;
    switch (t) {
      case _y:
        n = `N is expected`;
        break;
      case gy:
        n = `HyphenMinus is expected`;
    }
    this.error(n, this.tokenStart + e);
  }
}

function a7e() {
  let e = 0,
    t = 0,
    n = this.tokenType;
  for (; n === 13 || n === 25;) n = this.lookupType(++e);
  if (n !== 10) {
    if (this.isDelim(hy, e) || this.isDelim(gy, e)) {
      t = this.isDelim(hy, e) ? hy : gy;
      do n = this.lookupType(++e); while (n === 13 || n === 25);
      n !== 10 && (this.skip(e), by.call(this, vy));
    } else return null;
  }
  return e > 0 && this.skip(e), t === 0 && (n = this.charCodeAt(this.tokenStart), n !== hy && n !== gy && this.error(`Number sign is expected`)), by.call(this, t !== 0), t === gy ? `-` + this.consume(10) : this.consume(10);
}

var o7e = `AnPlusB`;
var s7e = {
  a: [String, null],
  b: [String, null]
};
function c7e() {
  let e = this.tokenStart,
    t = null,
    n = null;
  if (this.tokenType === 10) by.call(this, i7e), n = this.consume(10);else if (this.tokenType === 1 && this.cmpChar(this.tokenStart, gy)) switch (t = `-1`, xy.call(this, 1, _y), this.tokenEnd - this.tokenStart) {
    case 2:
      this.next(), n = a7e.call(this);
      break;
    case 3:
      xy.call(this, 2, gy), this.next(), this.skipSC(), by.call(this, vy), n = `-` + this.consume(10);
      break;
    default:
      xy.call(this, 2, gy), yy.call(this, 3, vy), this.next(), n = this.substrToCursor(e + 2);
  } else if (this.tokenType === 1 || this.isDelim(hy) && this.lookupType(1) === 1) {
    let r = 0;
    switch (t = `1`, this.isDelim(hy) && (r = 1, this.next()), xy.call(this, 0, _y), this.tokenEnd - this.tokenStart) {
      case 1:
        this.next(), n = a7e.call(this);
        break;
      case 2:
        xy.call(this, 1, gy), this.next(), this.skipSC(), by.call(this, vy), n = `-` + this.consume(10);
        break;
      default:
        xy.call(this, 1, gy), yy.call(this, 2, vy), this.next(), n = this.substrToCursor(e + r + 1);
    }
  } else if (this.tokenType === 12) {
    let r = this.charCodeAt(this.tokenStart),
      i = r === hy || r === gy,
      a = this.tokenStart + i;
    for (; a < this.tokenEnd && lv(this.charCodeAt(a)); a++);
    a === this.tokenStart + i && this.error(`Integer is expected`, this.tokenStart + i), xy.call(this, a - this.tokenStart, _y), t = this.substring(e, a), a + 1 === this.tokenEnd ? (this.next(), n = a7e.call(this)) : (xy.call(this, a - this.tokenStart + 1, gy), a + 2 === this.tokenEnd ? (this.next(), this.skipSC(), by.call(this, vy), n = `-` + this.consume(10)) : (yy.call(this, a - this.tokenStart + 2, vy), this.next(), n = this.substrToCursor(a + 1)));
  } else this.error();
  return t !== null && t.charCodeAt(0) === hy && (t = t.substr(1)), n !== null && n.charCodeAt(0) === hy && (n = n.substr(1)), {
    type: `AnPlusB`,
    loc: this.getLocation(e, this.tokenStart),
    a: t,
    b: n
  };
}

function l7e(e) {
  if (e.a) {
    let t = e.a === `+1` && `n` || e.a === `1` && `n` || e.a === `-1` && `-n` || e.a + `n`;
    if (e.b) {
      let n = e.b[0] === `-` || e.b[0] === `+` ? e.b : `+` + e.b;
      this.tokenize(t + n);
    } else this.tokenize(t);
  } else this.tokenize(e.b);
}

var u7e = defineExports({
  generate: () => _7e,
  name: () => p7e,
  parse: () => g7e,
  structure: () => h7e,
  walkContext: () => m7e
});
function d7e(e) {
  return this.Raw(e, this.consumeUntilLeftCurlyBracketOrSemicolon, true);
}

function f7e() {
  for (let e = 1, t; t = this.lookupType(e); e++) {
    if (t === 24) return true;
    if (t === 23 || t === 3) return false;
  }
  return false;
}

var p7e = `Atrule`;
var m7e = `atrule`;
var h7e = {
  name: String,
  prelude: [`AtrulePrelude`, `Raw`, null],
  block: [`Block`, null]
};
function g7e() {
  let e = this.tokenStart,
    t,
    n,
    r = null,
    i = null;
  switch (this.eat(3), t = this.substrToCursor(e + 1), n = t.toLowerCase(), this.skipSC(), this.eof === false && this.tokenType !== 23 && this.tokenType !== 17 && (r = this.parseAtrulePrelude ? this.parseWithFallback(this.AtrulePrelude.bind(this, t), d7e) : d7e.call(this, this.tokenIndex), this.skipSC()), this.tokenType) {
    case 17:
      this.next();
      break;
    case 23:
      i = hasOwnProperty.call(this.atrule, n) && typeof this.atrule[n].block == `function` ? this.atrule[n].block.call(this) : this.Block(f7e.call(this));
  }
  return {
    type: `Atrule`,
    loc: this.getLocation(e, this.tokenStart),
    name: t,
    prelude: r,
    block: i
  };
}

function _7e(e) {
  this.token(3, `@` + e.name), e.prelude !== null && this.node(e.prelude), e.block ? this.node(e.block) : this.token(17, `;`);
}

var v7e = defineExports({
  generate: () => C7e,
  name: () => y7e,
  parse: () => S7e,
  structure: () => x7e,
  walkContext: () => b7e
});
var y7e = `AtrulePrelude`;
var b7e = `atrulePrelude`;
var x7e = {
  children: [[]]
};
function S7e(e) {
  let t = null;
  return e !== null && (e = e.toLowerCase()), this.skipSC(), t = hasOwnProperty.call(this.atrule, e) && typeof this.atrule[e].prelude == `function` ? this.atrule[e].prelude.call(this) : this.readSequence(this.scope.AtrulePrelude), this.skipSC(), this.eof !== true && this.tokenType !== 23 && this.tokenType !== 17 && this.error(`Semicolon or block is expected`), {
    type: `AtrulePrelude`,
    loc: this.getLocationFromList(t),
    children: t
  };
}

function C7e(e) {
  this.children(e);
}

var w7e = defineExports({
  generate: () => F7e,
  name: () => M7e,
  parse: () => P7e,
  structure: () => N7e
});
var T7e = 36;
var E7e = 42;
var Sy = 61;
var D7e = 94;
var O7e = 124;
var k7e = 126;
function A7e() {
  this.eof && this.error(`Unexpected end of input`);
  let e = this.tokenStart,
    t = false;
  return this.isDelim(E7e) ? (t = true, this.next()) : this.isDelim(O7e) || this.eat(1), this.isDelim(O7e) ? this.charCodeAt(this.tokenStart + 1) === Sy ? t && this.error(`Identifier is expected`, this.tokenEnd) : (this.next(), this.eat(1)) : t && this.error(`Vertical line is expected`), {
    type: `Identifier`,
    loc: this.getLocation(e, this.tokenStart),
    name: this.substrToCursor(e)
  };
}

function j7e() {
  let e = this.tokenStart,
    t = this.charCodeAt(e);
  return t !== Sy && t !== k7e && t !== D7e && t !== T7e && t !== E7e && t !== O7e && this.error(`Attribute selector (=, ~=, ^=, $=, *=, |=) is expected`), this.next(), t !== Sy && (this.isDelim(Sy) || this.error(`Equal sign is expected`), this.next()), this.substrToCursor(e);
}

var M7e = `AttributeSelector`;
var N7e = {
  name: `Identifier`,
  matcher: [String, null],
  value: [`String`, `Identifier`, null],
  flags: [String, null]
};
function P7e() {
  let e = this.tokenStart,
    t,
    n = null,
    r = null,
    i = null;
  return this.eat(19), this.skipSC(), t = A7e.call(this), this.skipSC(), this.tokenType !== 20 && (this.tokenType !== 1 && (n = j7e.call(this), this.skipSC(), r = this.tokenType === 5 ? this.String() : this.Identifier(), this.skipSC()), this.tokenType === 1 && (i = this.consume(1), this.skipSC())), this.eat(20), {
    type: `AttributeSelector`,
    loc: this.getLocation(e, this.tokenStart),
    name: t,
    matcher: n,
    value: r,
    flags: i
  };
}

function F7e(e) {
  this.token(9, `[`), this.node(e.name), e.matcher !== null && (this.tokenize(e.matcher), this.node(e.value)), e.flags !== null && this.token(1, e.flags), this.token(9, `]`);
}

var I7e = defineExports({
  generate: () => G7e,
  name: () => V7e,
  parse: () => W7e,
  structure: () => U7e,
  walkContext: () => H7e
});
function L7e(e) {
  return this.Raw(e, null, true);
}

function R7e() {
  return this.parseWithFallback(this.Rule, L7e);
}

function z7e(e) {
  return this.Raw(e, this.consumeUntilSemicolonIncluded, true);
}

function B7e() {
  if (this.tokenType === 17) return z7e.call(this, this.tokenIndex);
  let e = this.parseWithFallback(this.Declaration, z7e);
  return this.tokenType === 17 && this.next(), e;
}

var V7e = `Block`;
var H7e = `block`;
var U7e = {
  children: [[`Atrule`, `Rule`, `Declaration`]]
};
function W7e(e) {
  let t = e ? B7e : R7e,
    n = this.tokenStart,
    r = this.createList();
  this.eat(23);
  e: for (; !this.eof;) switch (this.tokenType) {
    case 24:
      break e;
    case 13:
    case 25:
      this.next();
      break;
    case 3:
      r.push(this.parseWithFallback(this.Atrule, L7e));
      break;
    default:
      r.push(t.call(this));
  }
  return this.eof || this.eat(24), {
    type: `Block`,
    loc: this.getLocation(n, this.tokenStart),
    children: r
  };
}

function G7e(e) {
  this.token(23, `{`), this.children(e, e => {
    e.type === `Declaration` && this.token(17, `;`);
  }), this.token(24, `}`);
}

var K7e = defineExports({
  generate: () => X7e,
  name: () => q7e,
  parse: () => Y7e,
  structure: () => J7e
});
var q7e = `Brackets`;
var J7e = {
  children: [[]]
};
function Y7e(e, t) {
  let n = this.tokenStart,
    r = null;
  return this.eat(19), r = e.call(this, t), this.eof || this.eat(20), {
    type: `Brackets`,
    loc: this.getLocation(n, this.tokenStart),
    children: r
  };
}

function X7e(e) {
  this.token(9, `[`), this.children(e), this.token(9, `]`);
}

var Z7e = defineExports({
  generate: () => e9e,
  name: () => `CDC`,
  parse: () => $7e,
  structure: () => Q7e
});
var Q7e = [];
function $7e() {
  let e = this.tokenStart;
  return this.eat(15), {
    type: `CDC`,
    loc: this.getLocation(e, this.tokenStart)
  };
}

function e9e() {
  this.token(15, `-->`);
}

var t9e = defineExports({
  generate: () => i9e,
  name: () => `CDO`,
  parse: () => r9e,
  structure: () => n9e
});
var n9e = [];
function r9e() {
  let e = this.tokenStart;
  return this.eat(14), {
    type: `CDO`,
    loc: this.getLocation(e, this.tokenStart)
  };
}

function i9e() {
  this.token(14, `<!--`);
}

var a9e = defineExports({
  generate: () => u9e,
  name: () => s9e,
  parse: () => l9e,
  structure: () => c9e
});
var o9e = 46;
var s9e = `ClassSelector`;
var c9e = {
  name: String
};
function l9e() {
  return this.eatDelim(o9e), {
    type: `ClassSelector`,
    loc: this.getLocation(this.tokenStart - 1, this.tokenEnd),
    name: this.consume(1)
  };
}

function u9e(e) {
  this.token(9, `.`), this.token(1, e.name);
}

var d9e = defineExports({
  generate: () => y9e,
  name: () => g9e,
  parse: () => v9e,
  structure: () => _9e
});
var f9e = 43;
var p9e = 47;
var m9e = 62;
var h9e = 126;
var g9e = `Combinator`;
var _9e = {
  name: String
};
function v9e() {
  let e = this.tokenStart,
    t;
  switch (this.tokenType) {
    case 13:
      t = ` `;
      break;
    case 9:
      switch (this.charCodeAt(this.tokenStart)) {
        case m9e:
        case f9e:
        case h9e:
          this.next();
          break;
        case p9e:
          this.next(), this.eatIdent(`deep`), this.eatDelim(p9e);
          break;
        default:
          this.error(`Combinator is expected`);
      }
      t = this.substrToCursor(e);
  }
  return {
    type: `Combinator`,
    loc: this.getLocation(e, this.tokenStart),
    name: t
  };
}

function y9e(e) {
  this.tokenize(e.name);
}

var b9e = defineExports({
  generate: () => E9e,
  name: () => C9e,
  parse: () => T9e,
  structure: () => w9e
});
var x9e = 42;
var S9e = 47;
var C9e = `Comment`;
var w9e = {
  value: String
};
function T9e() {
  let e = this.tokenStart,
    t = this.tokenEnd;
  return this.eat(25), t - e + 2 >= 2 && this.charCodeAt(t - 2) === x9e && this.charCodeAt(t - 1) === S9e && (t -= 2), {
    type: `Comment`,
    loc: this.getLocation(e, this.tokenStart),
    value: this.substring(e + 2, t)
  };
}

function E9e(e) {
  this.token(25, `/*` + e.value + `*/`);
}

var D9e = defineExports({
  generate: () => H9e,
  name: () => R9e,
  parse: () => V9e,
  structure: () => B9e,
  walkContext: () => z9e
});
var O9e = 33;
var k9e = 35;
var A9e = 36;
var j9e = 38;
var M9e = 42;
var N9e = 43;
var P9e = 47;
function F9e(e) {
  return this.Raw(e, this.consumeUntilExclamationMarkOrSemicolon, true);
}

function I9e(e) {
  return this.Raw(e, this.consumeUntilExclamationMarkOrSemicolon, false);
}

function L9e() {
  let e = this.tokenIndex,
    t = this.Value();
  return t.type !== `Raw` && this.eof === false && this.tokenType !== 17 && this.isDelim(O9e) === false && this.isBalanceEdge(e) === false && this.error(), t;
}

var R9e = `Declaration`;
var z9e = `declaration`;
var B9e = {
  important: [Boolean, String],
  property: String,
  value: [`Value`, `Raw`]
};
function V9e() {
  let e = this.tokenStart,
    t = this.tokenIndex,
    n = U9e.call(this),
    r = y8e(n),
    i = r ? this.parseCustomProperty : this.parseValue,
    a = r ? I9e : F9e,
    o = false,
    s;
  this.skipSC(), this.eat(16);
  let c = this.tokenIndex;
  if (r || this.skipSC(), s = i ? this.parseWithFallback(L9e, a) : a.call(this, this.tokenIndex), r && s.type === `Value` && s.children.isEmpty) {
    for (let e = c - this.tokenIndex; e <= 0; e++) if (this.lookupType(e) === 13) {
      s.children.appendData({
        type: `WhiteSpace`,
        loc: null,
        value: ` `
      });
      break;
    }
  }
  return this.isDelim(O9e) && (o = W9e.call(this), this.skipSC()), this.eof === false && this.tokenType !== 17 && this.isBalanceEdge(t) === false && this.error(), {
    type: `Declaration`,
    loc: this.getLocation(e, this.tokenStart),
    important: o,
    property: n,
    value: s
  };
}

function H9e(e) {
  this.token(1, e.property), this.token(16, `:`), this.node(e.value), e.important && (this.token(9, `!`), this.token(1, e.important === true ? `important` : e.important));
}

function U9e() {
  let e = this.tokenStart;
  if (this.tokenType === 9) switch (this.charCodeAt(this.tokenStart)) {
    case M9e:
    case A9e:
    case N9e:
    case k9e:
    case j9e:
      this.next();
      break;
    case P9e:
      this.next(), this.isDelim(P9e) && this.next();
  }
  return this.tokenType === 4 ? this.eat(4) : this.eat(1), this.substrToCursor(e);
}

function W9e() {
  this.eat(9), this.skipSC();
  let e = this.consume(1);
  return e === `important` || e;
}

var G9e = defineExports({
  generate: () => X9e,
  name: () => q9e,
  parse: () => Y9e,
  structure: () => J9e
});
function K9e(e) {
  return this.Raw(e, this.consumeUntilSemicolonIncluded, true);
}

var q9e = `DeclarationList`;
var J9e = {
  children: [[`Declaration`]]
};
function Y9e() {
  let e = this.createList();
  for (; !this.eof;) switch (this.tokenType) {
    case 13:
    case 25:
    case 17:
      this.next();
      break;
    default:
      e.push(this.parseWithFallback(this.Declaration, K9e));
  }
  return {
    type: `DeclarationList`,
    loc: this.getLocationFromList(e),
    children: e
  };
}

function X9e(e) {
  this.children(e, e => {
    e.type === `Declaration` && this.token(17, `;`);
  });
}

var Z9e = defineExports({
  generate: () => tSe,
  name: () => Q9e,
  parse: () => eSe,
  structure: () => $9e
});
var Q9e = `Dimension`;
var $9e = {
  value: String,
  unit: String
};
function eSe() {
  let e = this.tokenStart,
    t = this.consumeNumber(12);
  return {
    type: `Dimension`,
    loc: this.getLocation(e, this.tokenStart),
    value: t,
    unit: this.substring(e + t.length, this.tokenStart)
  };
}

function tSe(e) {
  this.token(12, e.value + e.unit);
}

var nSe = defineExports({
  generate: () => sSe,
  name: () => rSe,
  parse: () => oSe,
  structure: () => aSe,
  walkContext: () => iSe
});
var rSe = `Function`;
var iSe = `function`;
var aSe = {
  name: String,
  children: [[]]
};
function oSe(e, t) {
  let n = this.tokenStart,
    r = this.consumeFunctionName(),
    i = r.toLowerCase(),
    a;
  return a = t.hasOwnProperty(i) ? t[i].call(this, t) : e.call(this, t), this.eof || this.eat(22), {
    type: `Function`,
    loc: this.getLocation(n, this.tokenStart),
    name: r,
    children: a
  };
}

function sSe(e) {
  this.token(2, e.name + `(`), this.children(e), this.token(22, `)`);
}

var cSe = defineExports({
  generate: () => fSe,
  name: () => lSe,
  parse: () => dSe,
  structure: () => uSe,
  xxx: () => `XXX`
});
var lSe = `Hash`;
var uSe = {
  value: String
};
function dSe() {
  let e = this.tokenStart;
  return this.eat(4), {
    type: `Hash`,
    loc: this.getLocation(e, this.tokenStart),
    value: this.substrToCursor(e + 1)
  };
}

function fSe(e) {
  this.token(4, `#` + e.value);
}

var pSe = defineExports({
  generate: () => _Se,
  name: () => mSe,
  parse: () => gSe,
  structure: () => hSe
});
var mSe = `Identifier`;
var hSe = {
  name: String
};
function gSe() {
  return {
    type: `Identifier`,
    loc: this.getLocation(this.tokenStart, this.tokenEnd),
    name: this.consume(1)
  };
}

function _Se(e) {
  this.token(1, e.name);
}

var vSe = defineExports({
  generate: () => SSe,
  name: () => ySe,
  parse: () => xSe,
  structure: () => bSe
});
var ySe = `IdSelector`;
var bSe = {
  name: String
};
function xSe() {
  let e = this.tokenStart;
  return this.eat(4), {
    type: `IdSelector`,
    loc: this.getLocation(e, this.tokenStart),
    name: this.substrToCursor(e + 1)
  };
}

function SSe(e) {
  this.token(9, `#` + e.name);
}

var CSe = defineExports({
  generate: () => DSe,
  name: () => wSe,
  parse: () => ESe,
  structure: () => TSe
});
var wSe = `MediaFeature`;
var TSe = {
  name: String,
  value: [`Identifier`, `Number`, `Dimension`, `Ratio`, null]
};
function ESe() {
  let e = this.tokenStart,
    t,
    n = null;
  if (this.eat(21), this.skipSC(), t = this.consume(1), this.skipSC(), this.tokenType !== 22) {
    switch (this.eat(16), this.skipSC(), this.tokenType) {
      case 10:
        n = this.lookupNonWSType(1) === 9 ? this.Ratio() : this.Number();
        break;
      case 12:
        n = this.Dimension();
        break;
      case 1:
        n = this.Identifier();
        break;
      default:
        this.error(`Number, dimension, ratio or identifier is expected`);
    }
    this.skipSC();
  }
  return this.eat(22), {
    type: `MediaFeature`,
    loc: this.getLocation(e, this.tokenStart),
    name: t,
    value: n
  };
}

function DSe(e) {
  this.token(21, `(`), this.token(1, e.name), e.value !== null && (this.token(16, `:`), this.node(e.value)), this.token(22, `)`);
}

var OSe = defineExports({
  generate: () => MSe,
  name: () => kSe,
  parse: () => jSe,
  structure: () => ASe
});
var kSe = `MediaQuery`;
var ASe = {
  children: [[`Identifier`, `MediaFeature`, `WhiteSpace`]]
};
function jSe() {
  let e = this.createList(),
    t = null;
  this.skipSC();
  e: for (; !this.eof;) {
    switch (this.tokenType) {
      case 25:
      case 13:
        this.next();
        continue;
      case 1:
        t = this.Identifier();
        break;
      case 21:
        t = this.MediaFeature();
        break;
      default:
        break e;
    }
    e.push(t);
  }
  return t === null && this.error(`Identifier or parenthesis is expected`), {
    type: `MediaQuery`,
    loc: this.getLocationFromList(e),
    children: e
  };
}

function MSe(e) {
  this.children(e);
}

var NSe = defineExports({
  generate: () => LSe,
  name: () => PSe,
  parse: () => ISe,
  structure: () => FSe
});
var PSe = `MediaQueryList`;
var FSe = {
  children: [[`MediaQuery`]]
};
function ISe() {
  let e = this.createList();
  for (this.skipSC(); !this.eof && (e.push(this.MediaQuery()), this.tokenType === 18);) this.next();
  return {
    type: `MediaQueryList`,
    loc: this.getLocationFromList(e),
    children: e
  };
}

function LSe(e) {
  this.children(e, () => this.token(18, `,`));
}

var RSe = defineExports({
  generate: () => VSe,
  name: () => `Nth`,
  parse: () => BSe,
  structure: () => zSe
});
var zSe = {
  nth: [`AnPlusB`, `Identifier`],
  selector: [`SelectorList`, null]
};
function BSe() {
  this.skipSC();
  let e = this.tokenStart,
    t = e,
    n = null,
    r;
  return r = this.lookupValue(0, `odd`) || this.lookupValue(0, `even`) ? this.Identifier() : this.AnPlusB(), t = this.tokenStart, this.skipSC(), this.lookupValue(0, `of`) && (this.next(), n = this.SelectorList(), t = this.tokenStart), {
    type: `Nth`,
    loc: this.getLocation(e, t),
    nth: r,
    selector: n
  };
}

function VSe(e) {
  this.node(e.nth), e.selector !== null && (this.token(1, `of`), this.node(e.selector));
}

var HSe = defineExports({
  generate: () => KSe,
  name: () => USe,
  parse: () => GSe,
  structure: () => WSe
});
var USe = `Number`;
var WSe = {
  value: String
};
function GSe() {
  return {
    type: `Number`,
    loc: this.getLocation(this.tokenStart, this.tokenEnd),
    value: this.consume(10)
  };
}

function KSe(e) {
  this.token(10, e.value);
}

var qSe = defineExports({
  generate: () => ZSe,
  name: () => JSe,
  parse: () => XSe,
  structure: () => YSe
});
var JSe = `Operator`;
var YSe = {
  value: String
};
function XSe() {
  let e = this.tokenStart;
  return this.next(), {
    type: `Operator`,
    loc: this.getLocation(e, this.tokenStart),
    value: this.substrToCursor(e)
  };
}

function ZSe(e) {
  this.tokenize(e.value);
}

var QSe = defineExports({
  generate: () => nCe,
  name: () => $Se,
  parse: () => tCe,
  structure: () => eCe
});
var $Se = `Parentheses`;
var eCe = {
  children: [[]]
};
function tCe(e, t) {
  let n = this.tokenStart,
    r = null;
  return this.eat(21), r = e.call(this, t), this.eof || this.eat(22), {
    type: `Parentheses`,
    loc: this.getLocation(n, this.tokenStart),
    children: r
  };
}

function nCe(e) {
  this.token(21, `(`), this.children(e), this.token(22, `)`);
}

var rCe = defineExports({
  generate: () => sCe,
  name: () => iCe,
  parse: () => oCe,
  structure: () => aCe
});
var iCe = `Percentage`;
var aCe = {
  value: String
};
function oCe() {
  return {
    type: `Percentage`,
    loc: this.getLocation(this.tokenStart, this.tokenEnd),
    value: this.consumeNumber(11)
  };
}

function sCe(e) {
  this.token(11, e.value + `%`);
}

var cCe = defineExports({
  generate: () => pCe,
  name: () => lCe,
  parse: () => fCe,
  structure: () => dCe,
  walkContext: () => uCe
});
var lCe = `PseudoClassSelector`;
var uCe = `function`;
var dCe = {
  name: String,
  children: [[`Raw`], null]
};
function fCe() {
  let e = this.tokenStart,
    t = null,
    n,
    r;
  return this.eat(16), this.tokenType === 2 ? (n = this.consumeFunctionName(), r = n.toLowerCase(), hasOwnProperty.call(this.pseudo, r) ? (this.skipSC(), t = this.pseudo[r].call(this), this.skipSC()) : (t = this.createList(), t.push(this.Raw(this.tokenIndex, null, false))), this.eat(22)) : n = this.consume(1), {
    type: `PseudoClassSelector`,
    loc: this.getLocation(e, this.tokenStart),
    name: n,
    children: t
  };
}

function pCe(e) {
  this.token(16, `:`), e.children === null ? this.token(1, e.name) : (this.token(2, e.name + `(`), this.children(e), this.token(22, `)`));
}

var mCe = defineExports({
  generate: () => yCe,
  name: () => hCe,
  parse: () => vCe,
  structure: () => _Ce,
  walkContext: () => gCe
});
var hCe = `PseudoElementSelector`;
var gCe = `function`;
var _Ce = {
  name: String,
  children: [[`Raw`], null]
};
function vCe() {
  let e = this.tokenStart,
    t = null,
    n,
    r;
  return this.eat(16), this.eat(16), this.tokenType === 2 ? (n = this.consumeFunctionName(), r = n.toLowerCase(), hasOwnProperty.call(this.pseudo, r) ? (this.skipSC(), t = this.pseudo[r].call(this), this.skipSC()) : (t = this.createList(), t.push(this.Raw(this.tokenIndex, null, false))), this.eat(22)) : n = this.consume(1), {
    type: `PseudoElementSelector`,
    loc: this.getLocation(e, this.tokenStart),
    name: n,
    children: t
  };
}

function yCe(e) {
  this.token(16, `:`), this.token(16, `:`), e.children === null ? this.token(1, e.name) : (this.token(2, e.name + `(`), this.children(e), this.token(22, `)`));
}

var bCe = defineExports({
  generate: () => DCe,
  name: () => wCe,
  parse: () => ECe,
  structure: () => TCe
});
var xCe = 47;
var SCe = 46;
function CCe() {
  this.skipSC();
  let e = this.consume(10);
  for (let t = 0; t < e.length; t++) {
    let n = e.charCodeAt(t);
    !lv(n) && n !== SCe && this.error(`Unsigned number is expected`, this.tokenStart - e.length + t);
  }
  return Number(e) === 0 && this.error(`Zero number is not allowed`, this.tokenStart - e.length), e;
}

var wCe = `Ratio`;
var TCe = {
  left: String,
  right: String
};
function ECe() {
  let e = this.tokenStart,
    t = CCe.call(this),
    n;
  return this.skipSC(), this.eatDelim(xCe), n = CCe.call(this), {
    type: `Ratio`,
    loc: this.getLocation(e, this.tokenStart),
    left: t,
    right: n
  };
}

function DCe(e) {
  this.token(10, e.left), this.token(9, `/`), this.token(10, e.right);
}

var OCe = defineExports({
  generate: () => MCe,
  name: () => `Raw`,
  parse: () => jCe,
  structure: () => ACe
});
function kCe() {
  return this.tokenIndex > 0 && this.lookupType(-1) === 13 ? this.tokenIndex > 1 ? this.getTokenStart(this.tokenIndex - 1) : this.firstCharOffset : this.tokenStart;
}

var ACe = {
  value: String
};
function jCe(e, t, n) {
  let r = this.getTokenStart(e),
    i;
  return this.skipUntilBalanced(e, t || this.consumeUntilBalanceEnd), i = n && this.tokenStart > r ? kCe.call(this) : this.tokenStart, {
    type: `Raw`,
    loc: this.getLocation(r, i),
    value: this.substring(r, i)
  };
}

function MCe(e) {
  this.tokenize(e.value);
}

var NCe = defineExports({
  generate: () => BCe,
  name: () => ICe,
  parse: () => zCe,
  structure: () => RCe,
  walkContext: () => LCe
});
function PCe(e) {
  return this.Raw(e, this.consumeUntilLeftCurlyBracket, true);
}

function FCe() {
  let e = this.SelectorList();
  return e.type !== `Raw` && this.eof === false && this.tokenType !== 23 && this.error(), e;
}

var ICe = `Rule`;
var LCe = `rule`;
var RCe = {
  prelude: [`SelectorList`, `Raw`],
  block: [`Block`]
};
function zCe() {
  let e = this.tokenIndex,
    t = this.tokenStart,
    n,
    r;
  return n = this.parseRulePrelude ? this.parseWithFallback(FCe, PCe) : PCe.call(this, e), r = this.Block(true), {
    type: `Rule`,
    loc: this.getLocation(t, this.tokenStart),
    prelude: n,
    block: r
  };
}

function BCe(e) {
  this.node(e.prelude), this.node(e.block);
}

var VCe = defineExports({
  generate: () => GCe,
  name: () => HCe,
  parse: () => WCe,
  structure: () => UCe
});
var HCe = `Selector`;
var UCe = {
  children: [[`TypeSelector`, `IdSelector`, `ClassSelector`, `AttributeSelector`, `PseudoClassSelector`, `PseudoElementSelector`, `Combinator`, `WhiteSpace`]]
};
function WCe() {
  let e = this.readSequence(this.scope.Selector);
  return this.getFirstListNode(e) === null && this.error(`Selector is expected`), {
    type: `Selector`,
    loc: this.getLocationFromList(e),
    children: e
  };
}

function GCe(e) {
  this.children(e);
}

var KCe = defineExports({
  generate: () => ZCe,
  name: () => qCe,
  parse: () => XCe,
  structure: () => YCe,
  walkContext: () => JCe
});
var qCe = `SelectorList`;
var JCe = `selector`;
var YCe = {
  children: [[`Selector`, `Raw`]]
};
function XCe() {
  let e = this.createList();
  for (; !this.eof && (e.push(this.Selector()), this.tokenType === 18);) this.next();
  return {
    type: `SelectorList`,
    loc: this.getLocationFromList(e),
    children: e
  };
}

function ZCe(e) {
  this.children(e, () => this.token(18, `,`));
}

var QCe = 92;
var $Ce = 34;
var ewe = 39;
function twe(e) {
  let t = e.length,
    n = e.charCodeAt(0),
    r = +(n === $Ce || n === ewe),
    i = r === 1 && t > 1 && e.charCodeAt(t - 1) === n ? t - 2 : t - 1,
    a = ``;
  for (let n = r; n <= i; n++) {
    let r = e.charCodeAt(n);
    if (r === QCe) {
      if (n === i) {
        n !== t - 1 && (a = e.substr(n + 1));
        break;
      }
      if (r = e.charCodeAt(++n), mv(QCe, r)) {
        let t = n - 1,
          r = bv(e, t);
        n = r - 1, a += mbe(e.substring(t + 1, r));
      } else r === 13 && e.charCodeAt(n + 1) === 10 && n++;
    } else a += e[n];
  }
  return a;
}

function nwe(e, t) {
  let n = t ? `'` : `"`,
    r = t ? ewe : $Ce,
    i = ``,
    a = false;
  for (let t = 0; t < e.length; t++) {
    let n = e.charCodeAt(t);
    n === 0 ? i += `�` : n <= 31 || n === 127 ? (i += `\\` + n.toString(16), a = true) : n === r || n === QCe ? (i += `\\` + e.charAt(t), a = false) : (a && (uv(n) || pv(n)) && (i += ` `), i += e.charAt(t), a = false);
  }
  return n + i + n;
}

var rwe = defineExports({
  generate: () => swe,
  name: () => iwe,
  parse: () => owe,
  structure: () => awe
});
var iwe = `String`;
var awe = {
  value: String
};
function owe() {
  return {
    type: `String`,
    loc: this.getLocation(this.tokenStart, this.tokenEnd),
    value: twe(this.consume(5))
  };
}

function swe(e) {
  this.token(5, nwe(e.value));
}

var cwe = defineExports({
  generate: () => hwe,
  name: () => dwe,
  parse: () => mwe,
  structure: () => pwe,
  walkContext: () => fwe
});
var lwe = 33;
function uwe(e) {
  return this.Raw(e, null, false);
}

var dwe = `StyleSheet`;
var fwe = `stylesheet`;
var pwe = {
  children: [[`Comment`, `CDO`, `CDC`, `Atrule`, `Rule`, `Raw`]]
};
function mwe() {
  let e = this.tokenStart,
    t = this.createList(),
    n;
  for (; !this.eof;) {
    switch (this.tokenType) {
      case 13:
        this.next();
        continue;
      case 25:
        if (this.charCodeAt(this.tokenStart + 2) !== lwe) {
          this.next();
          continue;
        }
        n = this.Comment();
        break;
      case 14:
        n = this.CDO();
        break;
      case 15:
        n = this.CDC();
        break;
      case 3:
        n = this.parseWithFallback(this.Atrule, uwe);
        break;
      default:
        n = this.parseWithFallback(this.Rule, uwe);
    }
    t.push(n);
  }
  return {
    type: `StyleSheet`,
    loc: this.getLocation(e, this.tokenStart),
    children: t
  };
}

function hwe(e) {
  this.children(e);
}

var gwe = defineExports({
  generate: () => Cwe,
  name: () => bwe,
  parse: () => Swe,
  structure: () => xwe
});
var _we = 42;
var vwe = 124;
function ywe() {
  this.tokenType !== 1 && this.isDelim(_we) === false && this.error(`Identifier or asterisk is expected`), this.next();
}

var bwe = `TypeSelector`;
var xwe = {
  name: String
};
function Swe() {
  let e = this.tokenStart;
  return this.isDelim(vwe) ? (this.next(), ywe.call(this)) : (ywe.call(this), this.isDelim(vwe) && (this.next(), ywe.call(this))), {
    type: `TypeSelector`,
    loc: this.getLocation(e, this.tokenStart),
    name: this.substrToCursor(e)
  };
}

function Cwe(e) {
  this.tokenize(e.name);
}

var wwe = defineExports({
  generate: () => Nwe,
  name: () => Awe,
  parse: () => Mwe,
  structure: () => jwe
});
var Twe = 43;
var Ewe = 45;
var Dwe = 63;
function Cy(e, t) {
  let n = 0;
  for (let r = this.tokenStart + e; r < this.tokenEnd; r++) {
    let i = this.charCodeAt(r);
    if (i === Ewe && t && n !== 0) return Cy.call(this, e + n + 1, false), -1;
    uv(i) || this.error(t && n !== 0 ? `Hyphen minus` + (n < 6 ? ` or hex digit` : ``) + ` is expected` : n < 6 ? `Hex digit is expected` : `Unexpected input`, r), ++n > 6 && this.error(`Too many hex digits`, r);
  }
  return this.next(), n;
}

function wy(e) {
  let t = 0;
  for (; this.isDelim(Dwe);) ++t > e && this.error(`Too many question marks`), this.next();
}

function Owe(e) {
  this.charCodeAt(this.tokenStart) !== e && this.error((e === Twe ? `Plus sign` : `Hyphen minus`) + ` is expected`);
}

function kwe() {
  let e = 0;
  switch (this.tokenType) {
    case 10:
      if (e = Cy.call(this, 1, true), this.isDelim(Dwe)) {
        wy.call(this, 6 - e);
        break;
      }
      if (this.tokenType === 12 || this.tokenType === 10) {
        Owe.call(this, Ewe), Cy.call(this, 1, false);
        break;
      }
      break;
    case 12:
      e = Cy.call(this, 1, true), e > 0 && wy.call(this, 6 - e);
      break;
    default:
      if (this.eatDelim(Twe), this.tokenType === 1) {
        e = Cy.call(this, 0, true), e > 0 && wy.call(this, 6 - e);
        break;
      }
      if (this.isDelim(Dwe)) {
        this.next(), wy.call(this, 5);
        break;
      }
      this.error(`Hex digit or question mark is expected`);
  }
}

var Awe = `UnicodeRange`;
var jwe = {
  value: String
};
function Mwe() {
  let e = this.tokenStart;
  return this.eatIdent(`u`), kwe.call(this), {
    type: `UnicodeRange`,
    loc: this.getLocation(e, this.tokenStart),
    value: this.substrToCursor(e)
  };
}

function Nwe(e) {
  this.tokenize(e.value);
}

var Pwe = 32;
var Fwe = 92;
var Iwe = 34;
var Lwe = 39;
var Rwe = 40;
var zwe = 41;
function Bwe(e) {
  let t = e.length,
    n = 4,
    r = e.charCodeAt(t - 1) === zwe ? t - 2 : t - 1,
    i = ``;
  for (; n < r && pv(e.charCodeAt(n));) n++;
  for (; n < r && pv(e.charCodeAt(r));) r--;
  for (let a = n; a <= r; a++) {
    let n = e.charCodeAt(a);
    if (n === Fwe) {
      if (a === r) {
        a !== t - 1 && (i = e.substr(a + 1));
        break;
      }
      if (n = e.charCodeAt(++a), mv(Fwe, n)) {
        let t = a - 1,
          n = bv(e, t);
        a = n - 1, i += mbe(e.substring(t + 1, n));
      } else n === 13 && e.charCodeAt(a + 1) === 10 && a++;
    } else i += e[a];
  }
  return i;
}

function Vwe(e) {
  let t = ``,
    n = false;
  for (let r = 0; r < e.length; r++) {
    let i = e.charCodeAt(r);
    i === 0 ? t += `�` : i <= 31 || i === 127 ? (t += `\\` + i.toString(16), n = true) : i === Pwe || i === Fwe || i === Iwe || i === Lwe || i === Rwe || i === zwe ? (t += `\\` + e.charAt(r), n = false) : (n && uv(i) && (t += ` `), t += e.charAt(r), n = false);
  }
  return `url(` + t + `)`;
}

var Hwe = defineExports({
  generate: () => Gwe,
  name: () => `Url`,
  parse: () => Wwe,
  structure: () => Uwe
});
var Uwe = {
  value: String
};
function Wwe() {
  let e = this.tokenStart,
    t;
  switch (this.tokenType) {
    case 7:
      t = Bwe(this.consume(7));
      break;
    case 2:
      this.cmpStr(this.tokenStart, this.tokenEnd, `url(`) || this.error("Function name must be `url`"), this.eat(2), this.skipSC(), t = twe(this.consume(5)), this.skipSC(), this.eof || this.eat(22);
      break;
    default:
      this.error(`Url or Function is expected`);
  }
  return {
    type: `Url`,
    loc: this.getLocation(e, this.tokenStart),
    value: t
  };
}

function Gwe(e) {
  this.token(7, Vwe(e.value));
}

var Kwe = defineExports({
  generate: () => Xwe,
  name: () => qwe,
  parse: () => Ywe,
  structure: () => Jwe
});
var qwe = `Value`;
var Jwe = {
  children: [[]]
};
function Ywe() {
  let e = this.tokenStart,
    t = this.readSequence(this.scope.Value);
  return {
    type: `Value`,
    loc: this.getLocation(e, this.tokenStart),
    children: t
  };
}

function Xwe(e) {
  this.children(e);
}

var Zwe = defineExports({
  generate: () => nTe,
  name: () => $we,
  parse: () => tTe,
  structure: () => eTe
});
var Qwe = Object.freeze({
  type: `WhiteSpace`,
  loc: null,
  value: ` `
});
var $we = `WhiteSpace`;
var eTe = {
  value: String
};
function tTe() {
  return this.eat(13), Qwe;
}

function nTe(e) {
  this.token(13, e.value);
}

var rTe = defineExports({
  AnPlusB: () => r7e,
  Atrule: () => u7e,
  AtrulePrelude: () => v7e,
  AttributeSelector: () => w7e,
  Block: () => I7e,
  Brackets: () => K7e,
  CDC: () => Z7e,
  CDO: () => t9e,
  ClassSelector: () => a9e,
  Combinator: () => d9e,
  Comment: () => b9e,
  Declaration: () => D9e,
  DeclarationList: () => G9e,
  Dimension: () => Z9e,
  Function: () => nSe,
  Hash: () => cSe,
  IdSelector: () => vSe,
  Identifier: () => pSe,
  MediaFeature: () => CSe,
  MediaQuery: () => OSe,
  MediaQueryList: () => NSe,
  Nth: () => RSe,
  Number: () => HSe,
  Operator: () => qSe,
  Parentheses: () => QSe,
  Percentage: () => rCe,
  PseudoClassSelector: () => cCe,
  PseudoElementSelector: () => mCe,
  Ratio: () => bCe,
  Raw: () => OCe,
  Rule: () => NCe,
  Selector: () => VCe,
  SelectorList: () => KCe,
  String: () => rwe,
  StyleSheet: () => cwe,
  TypeSelector: () => gwe,
  UnicodeRange: () => wwe,
  Url: () => Hwe,
  Value: () => Kwe,
  WhiteSpace: () => Zwe
});
var iTe = {
  generic: true,
  ...n7e,
  node: rTe
};
var aTe = 35;
var oTe = 42;
var sTe = 43;
var cTe = 45;
var lTe = 47;
var uTe = 117;
function dTe(e) {
  switch (this.tokenType) {
    case 4:
      return this.Hash();
    case 18:
      return this.Operator();
    case 21:
      return this.Parentheses(this.readSequence, e.recognizer);
    case 19:
      return this.Brackets(this.readSequence, e.recognizer);
    case 5:
      return this.String();
    case 12:
      return this.Dimension();
    case 11:
      return this.Percentage();
    case 10:
      return this.Number();
    case 2:
      return this.cmpStr(this.tokenStart, this.tokenEnd, `url(`) ? this.Url() : this.Function(this.readSequence, e.recognizer);
    case 7:
      return this.Url();
    case 1:
      return this.cmpChar(this.tokenStart, uTe) && this.cmpChar(this.tokenStart + 1, sTe) ? this.UnicodeRange() : this.Identifier();
    case 9:
      {
        let e = this.charCodeAt(this.tokenStart);
        if (e === lTe || e === oTe || e === sTe || e === cTe) return this.Operator();
        e === aTe && this.error(`Hex or identifier is expected`, this.tokenStart + 1);
        break;
      }
  }
}

var fTe = {
  getNode: dTe
};
var pTe = 35;
var mTe = 42;
var hTe = 43;
var gTe = 47;
var _Te = 46;
var vTe = 62;
var yTe = 124;
var bTe = 126;
function xTe(e, t) {
  t.last !== null && t.last.type !== `Combinator` && e !== null && e.type !== `Combinator` && t.push({
    type: `Combinator`,
    loc: null,
    name: ` `
  });
}

function STe() {
  switch (this.tokenType) {
    case 19:
      return this.AttributeSelector();
    case 4:
      return this.IdSelector();
    case 16:
      return this.lookupType(1) === 16 ? this.PseudoElementSelector() : this.PseudoClassSelector();
    case 1:
      return this.TypeSelector();
    case 10:
    case 11:
      return this.Percentage();
    case 12:
      this.charCodeAt(this.tokenStart) === _Te && this.error(`Identifier is expected`, this.tokenStart + 1);
      break;
    case 9:
      switch (this.charCodeAt(this.tokenStart)) {
        case hTe:
        case vTe:
        case bTe:
        case gTe:
          return this.Combinator();
        case _Te:
          return this.ClassSelector();
        case mTe:
        case yTe:
          return this.TypeSelector();
        case pTe:
          return this.IdSelector();
      }
  }
}

var CTe = {
  onWhiteSpace: xTe,
  getNode: STe
};
function wTe() {
  return this.createSingleNodeList(this.Raw(this.tokenIndex, null, false));
}

function TTe() {
  let e = this.createList();
  if (this.skipSC(), e.push(this.Identifier()), this.skipSC(), this.tokenType === 18) {
    e.push(this.Operator());
    let t = this.tokenIndex,
      n = this.parseCustomProperty ? this.Value(null) : this.Raw(this.tokenIndex, this.consumeUntilExclamationMarkOrSemicolon, false);
    if (n.type === `Value` && n.children.isEmpty) {
      for (let e = t - this.tokenIndex; e <= 0; e++) if (this.lookupType(e) === 13) {
        n.children.appendData({
          type: `WhiteSpace`,
          loc: null,
          value: ` `
        });
        break;
      }
    }
    e.push(n);
  }
  return e;
}

function ETe(e) {
  return e !== null && e.type === `Operator` && (e.value[e.value.length - 1] === `-` || e.value[e.value.length - 1] === `+`);
}

var DTe = {
  getNode: dTe,
  onWhiteSpace(e, t) {
    ETe(e) && (e.value = ` ` + e.value), ETe(t.last) && (t.last.value += ` `);
  },
  expression: wTe,
  var: TTe
};
var OTe = defineExports({
  AtrulePrelude: () => fTe,
  Selector: () => CTe,
  Value: () => DTe
});
var kTe = {
  parse: {
    prelude: null,
    block() {
      return this.Block(true);
    }
  }
};
var ATe = {
  parse: {
    prelude() {
      let e = this.createList();
      switch (this.skipSC(), this.tokenType) {
        case 5:
          e.push(this.String());
          break;
        case 7:
        case 2:
          e.push(this.Url());
          break;
        default:
          this.error(`String or url() is expected`);
      }
      return (this.lookupNonWSType(0) === 1 || this.lookupNonWSType(0) === 21) && e.push(this.MediaQueryList()), e;
    },
    block: null
  }
};
var jTe = {
  parse: {
    prelude() {
      return this.createSingleNodeList(this.MediaQueryList());
    },
    block() {
      return this.Block(false);
    }
  }
};
var MTe = {
  parse: {
    prelude() {
      return this.createSingleNodeList(this.SelectorList());
    },
    block() {
      return this.Block(true);
    }
  }
};
function NTe() {
  return this.createSingleNodeList(this.Raw(this.tokenIndex, null, false));
}

function PTe() {
  return this.skipSC(), this.tokenType === 1 && this.lookupNonWSType(1) === 16 ? this.createSingleNodeList(this.Declaration()) : FTe.call(this);
}

function FTe() {
  let e = this.createList(),
    t;
  this.skipSC();
  e: for (; !this.eof;) {
    switch (this.tokenType) {
      case 25:
      case 13:
        this.next();
        continue;
      case 2:
        t = this.Function(NTe, this.scope.AtrulePrelude);
        break;
      case 1:
        t = this.Identifier();
        break;
      case 21:
        t = this.Parentheses(PTe, this.scope.AtrulePrelude);
        break;
      default:
        break e;
    }
    e.push(t);
  }
  return e;
}

var ITe = {
  "font-face": kTe,
  import: ATe,
  media: jTe,
  page: MTe,
  supports: {
    parse: {
      prelude() {
        let e = FTe.call(this);
        return this.getFirstListNode(e) === null && this.error(`Condition is expected`), e;
      },
      block() {
        return this.Block(false);
      }
    }
  }
};
var Ty = {
  parse() {
    return this.createSingleNodeList(this.SelectorList());
  }
};
var LTe = {
  parse() {
    return this.createSingleNodeList(this.Selector());
  }
};
var RTe = {
  parse() {
    return this.createSingleNodeList(this.Identifier());
  }
};
var Ey = {
  parse() {
    return this.createSingleNodeList(this.Nth());
  }
};
var zTe = {
  parseContext: {
    default: `StyleSheet`,
    stylesheet: `StyleSheet`,
    atrule: `Atrule`,
    atrulePrelude(e) {
      return this.AtrulePrelude(e.atrule ? String(e.atrule) : null);
    },
    mediaQueryList: `MediaQueryList`,
    mediaQuery: `MediaQuery`,
    rule: `Rule`,
    selectorList: `SelectorList`,
    selector: `Selector`,
    block() {
      return this.Block(true);
    },
    declarationList: `DeclarationList`,
    declaration: `Declaration`,
    value: `Value`
  },
  scope: OTe,
  atrule: ITe,
  pseudo: {
    dir: RTe,
    has: Ty,
    lang: RTe,
    matches: Ty,
    is: Ty,
    "-moz-any": Ty,
    "-webkit-any": Ty,
    where: Ty,
    not: Ty,
    "nth-child": Ey,
    "nth-last-child": Ey,
    "nth-last-of-type": Ey,
    "nth-of-type": Ey,
    slotted: LTe
  },
  node: defineExports({
    AnPlusB: () => c7e,
    Atrule: () => g7e,
    AtrulePrelude: () => S7e,
    AttributeSelector: () => P7e,
    Block: () => W7e,
    Brackets: () => Y7e,
    CDC: () => $7e,
    CDO: () => r9e,
    ClassSelector: () => l9e,
    Combinator: () => v9e,
    Comment: () => T9e,
    Declaration: () => V9e,
    DeclarationList: () => Y9e,
    Dimension: () => eSe,
    Function: () => oSe,
    Hash: () => dSe,
    IdSelector: () => xSe,
    Identifier: () => gSe,
    MediaFeature: () => ESe,
    MediaQuery: () => jSe,
    MediaQueryList: () => ISe,
    Nth: () => BSe,
    Number: () => GSe,
    Operator: () => XSe,
    Parentheses: () => tCe,
    Percentage: () => oCe,
    PseudoClassSelector: () => fCe,
    PseudoElementSelector: () => vCe,
    Ratio: () => ECe,
    Raw: () => jCe,
    Rule: () => zCe,
    Selector: () => WCe,
    SelectorList: () => XCe,
    String: () => owe,
    StyleSheet: () => mwe,
    TypeSelector: () => Swe,
    UnicodeRange: () => Mwe,
    Url: () => Wwe,
    Value: () => Ywe,
    WhiteSpace: () => tTe
  })
};
var BTe = {
  node: rTe
};
var VTe = t7e({
  ...iTe,
  ...zTe,
  ...BTe
});
function HTe(e) {
  let t = {};
  for (let n in e) {
    let r = e[n];
    r && (Array.isArray(r) || r instanceof Ov ? r = r.map(HTe) : r.constructor === Object && (r = HTe(r))), t[n] = r;
  }
  return t;
}

var {
  tokenize: UTe,
  parse: WTe,
  generate: Dy,
  lexer: GTe,
  createLexer: KTe,
  walk: Oy,
  find: qTe,
  findLast: JTe,
  findAll: YTe,
  toPlainObject: XTe,
  fromPlainObject: ZTe,
  fork: QTe
} = VTe;
var {
  hasOwnProperty: $Te
} = Object.prototype;
function eEe(e, t) {
  let n = Object.create(null);
  if (!Array.isArray(e)) return null;
  for (let r of e) t && (r = r.toLowerCase()), n[r] = true;
  return n;
}

function tEe(e) {
  if (!e) return null;
  let t = eEe(e.tags, true),
    n = eEe(e.ids),
    r = eEe(e.classes);
  return t === null && n === null && r === null ? null : {
    tags: t,
    ids: n,
    classes: r
  };
}

function nEe(e) {
  let t = false;
  if (e.scopes && Array.isArray(e.scopes)) {
    t = Object.create(null);
    for (let n = 0; n < e.scopes.length; n++) {
      let r = e.scopes[n];
      if (!r || !Array.isArray(r)) throw Error(`Wrong usage format`);
      for (let e of r) {
        if ($Te.call(t, e)) throw Error(`Class can't be used for several scopes: ${e}`);
        t[e] = n + 1;
      }
    }
  }
  return {
    whitelist: tEe(e),
    blacklist: tEe(e.blacklist),
    scopes: t
  };
}

function ky(e) {
  return !e || !e.children || e.children.isEmpty;
}

function rEe(e, t) {
  return e !== null && e.children === t;
}

function iEe(e, t, n) {
  if (e.block && (this.stylesheet !== null && (this.stylesheet.firstAtrulesAllowed = false), ky(e.block))) n.remove(t);else switch (e.name) {
    case `charset`:
      if (ky(e.prelude) || t.prev) {
        n.remove(t);
        return;
      }
      break;
    case `import`:
      if (this.stylesheet === null || !this.stylesheet.firstAtrulesAllowed) {
        n.remove(t);
        return;
      }
      n.prevUntil(t.prev, function (e) {
        if (e.type !== `Atrule` || e.name !== `import` && e.name !== `charset`) return this.root.firstAtrulesAllowed = false, n.remove(t), true;
      }, this);
      break;
    default:
      {
        let r = Lv(e.name).basename;
        (r === `keyframes` || r === `media` || r === `supports`) && (ky(e.prelude) || ky(e.block)) && n.remove(t);
      }
  }
}

function aEe(e, t, n) {
  n.remove(t);
}

function oEe(e, t, n) {
  e.value.children && e.value.children.isEmpty ? n.remove(t) : Rv(e.property).custom && /\S/.test(e.value.value) && (e.value.value = e.value.value.trim());
}

function sEe(e, t, n) {
  (rEe(this.stylesheet, n) || rEe(this.block, n)) && n.remove(t);
}

var {
  hasOwnProperty: Ay
} = Object.prototype;
var cEe = new Set([`keyframes`]);
function lEe(e, t) {
  return e.children.forEach((n, r, i) => {
    let a = false;
    Oy(n, function (n) {
      if (this.selector === null || this.selector === e) switch (n.type) {
        case `SelectorList`:
          (this.function === null || this.function.name.toLowerCase() !== `not`) && lEe(n, t) && (a = true);
          break;
        case `ClassSelector`:
          t.whitelist !== null && t.whitelist.classes !== null && !Ay.call(t.whitelist.classes, n.name) && (a = true), t.blacklist !== null && t.blacklist.classes !== null && Ay.call(t.blacklist.classes, n.name) && (a = true);
          break;
        case `IdSelector`:
          t.whitelist !== null && t.whitelist.ids !== null && !Ay.call(t.whitelist.ids, n.name) && (a = true), t.blacklist !== null && t.blacklist.ids !== null && Ay.call(t.blacklist.ids, n.name) && (a = true);
          break;
        case `TypeSelector`:
          n.name.charAt(n.name.length - 1) !== `*` && (t.whitelist !== null && t.whitelist.tags !== null && !Ay.call(t.whitelist.tags, n.name.toLowerCase()) && (a = true), t.blacklist !== null && t.blacklist.tags !== null && Ay.call(t.blacklist.tags, n.name.toLowerCase()) && (a = true));
      }
    }), a && i.remove(r);
  }), e.children.isEmpty;
}

function uEe(e, t, n, r) {
  if (ky(e.prelude) || ky(e.block)) {
    n.remove(t);
    return;
  }
  if (this.atrule && cEe.has(Lv(this.atrule.name).basename)) return;
  let {
    usage: i
  } = r;
  i && (i.whitelist !== null || i.blacklist !== null) && (lEe(e.prelude, i), ky(e.prelude)) && n.remove(t);
}

function dEe(e, t, n) {
  if (t.data.name !== `*`) return;
  let r = t.next && t.next.data.type;
  (r === `IdSelector` || r === `ClassSelector` || r === `AttributeSelector` || r === `PseudoClassSelector` || r === `PseudoElementSelector`) && n.remove(t);
}

function fEe(e, t, n) {
  n.remove(t);
}

var pEe = {
  Atrule: iEe,
  Comment: aEe,
  Declaration: oEe,
  Raw: sEe,
  Rule: uEe,
  TypeSelector: dEe,
  WhiteSpace: fEe
};
function mEe(e, t) {
  Oy(e, {
    leave(e, n, r) {
      pEe.hasOwnProperty(e.type) && pEe[e.type].call(this, e, n, r, t);
    }
  });
}

function hEe(e) {
  e.block.children.forEach(e => {
    e.prelude.children.forEach(e => {
      e.children.forEach((e, t) => {
        e.type === `Percentage` && e.value === `100` ? t.data = {
          type: `TypeSelector`,
          loc: e.loc,
          name: `to`
        } : e.type === `TypeSelector` && e.name === `from` && (t.data = {
          type: `Percentage`,
          loc: e.loc,
          value: `0`
        });
      });
    });
  });
}

function gEe(e) {
  Lv(e.name).basename === `keyframes` && hEe(e);
}

var _Ee = /^(-?\d|--)|[\u0000-\u002c\u002e\u002f\u003A-\u0040\u005B-\u005E\u0060\u007B-\u009f]/;
function vEe(e) {
  return e === `` || e === `-` ? false : !_Ee.test(e);
}

function yEe(e) {
  let t = e.value;
  t && t.type === `String` && vEe(t.value) && (e.value = {
    type: `Identifier`,
    loc: t.loc,
    name: t.value
  });
}

function bEe(e) {
  let t = e.children;
  t.forEachRight(function (e, t) {
    if (e.type === `Identifier`) {
      if (e.name === `bold`) t.data = {
        type: `Number`,
        loc: e.loc,
        value: `700`
      };else if (e.name === `normal`) {
        let e = t.prev;
        e && e.data.type === `Operator` && e.data.value === `/` && this.remove(e), this.remove(t);
      }
    }
  }), t.isEmpty && t.insert(t.createItem({
    type: `Identifier`,
    name: `normal`
  }));
}

function xEe(e) {
  let t = e.children.head.data;
  if (t.type === `Identifier`) switch (t.name) {
    case `normal`:
      e.children.head.data = {
        type: `Number`,
        loc: t.loc,
        value: `400`
      };
      break;
    case `bold`:
      e.children.head.data = {
        type: `Number`,
        loc: t.loc,
        value: `700`
      };
  }
}

function SEe(e) {
  function t() {
    r.length || r.unshift({
      type: `Number`,
      loc: null,
      value: `0`
    }, {
      type: `Number`,
      loc: null,
      value: `0`
    }), n.push.apply(n, r), r = [];
  }
  let n = [],
    r = [];
  e.children.forEach(e => {
    e.type === `Operator` && e.value === `,` ? (t(), n.push(e)) : (e.type !== `Identifier` || e.name !== `transparent` && e.name !== `none` && e.name !== `repeat` && e.name !== `scroll`) && r.push(e);
  }), t(), e.children = new Ov().fromArray(n);
}

function CEe(e) {
  e.children.forEach((e, t, n) => {
    e.type === `Identifier` && e.name.toLowerCase() === `none` && (n.head === n.tail ? t.data = {
      type: `Number`,
      loc: e.loc,
      value: `0`
    } : n.remove(t));
  });
}

var wEe = {
  font: bEe,
  "font-weight": xEe,
  background: SEe,
  border: CEe,
  outline: CEe
};
function TEe(e) {
  if (!this.declaration) return;
  let t = Rv(this.declaration.property);
  wEe.hasOwnProperty(t.basename) && wEe[t.basename](e);
}

var EEe = /^(?:\+|(-))?0*(\d*)(?:\.0*|(\.\d*?)0*)?$/;
var DEe = /^([\+\-])?0*(\d*)(?:\.0*|(\.\d*?)0*)?$/;
var OEe = new Set([`Dimension`, `Hash`, `Identifier`, `Number`, `Raw`, `UnicodeRange`]);
function jy(e, t) {
  let n = t && t.prev !== null && OEe.has(t.prev.data.type) ? DEe : EEe;
  return e = String(e).replace(n, `$1$2$3`), (e === `` || e === `-`) && (e = `0`), e;
}

function kEe(e) {
  e.value = jy(e.value);
}

var AEe = new Set([`calc`, `min`, `max`, `clamp`]);
var jEe = new Set([`px`, `mm`, `cm`, `in`, `pt`, `pc`, `em`, `ex`, `ch`, `rem`, `vh`, `vw`, `vmin`, `vmax`, `vm`]);
function MEe(e, t) {
  let n = jy(e.value);
  if (e.value = n, n === `0` && this.declaration !== null && this.atrulePrelude === null) {
    let r = e.unit.toLowerCase();
    if (!jEe.has(r) || this.declaration.property === `-ms-flex` || this.declaration.property === `flex` || this.function && AEe.has(this.function.name)) return;
    t.data = {
      type: `Number`,
      loc: e.loc,
      value: n
    };
  }
}

var NEe = new Set([`width`, `min-width`, `max-width`, `height`, `min-height`, `max-height`, `flex`, `-ms-flex`]);
function PEe(e, t) {
  e.value = jy(e.value), e.value === `0` && this.declaration && !NEe.has(this.declaration.property) && (t.data = {
    type: `Number`,
    loc: e.loc,
    value: e.value
  }, GTe.matchDeclaration(this.declaration).isType(t.data, `length`) || (t.data = e));
}

function FEe(e) {
  e.value = e.value.replace(/\\/g, `/`);
}

var IEe = {
  aliceblue: `f0f8ff`,
  antiquewhite: `faebd7`,
  aqua: `0ff`,
  aquamarine: `7fffd4`,
  azure: `f0ffff`,
  beige: `f5f5dc`,
  bisque: `ffe4c4`,
  black: `000`,
  blanchedalmond: `ffebcd`,
  blue: `00f`,
  blueviolet: `8a2be2`,
  brown: `a52a2a`,
  burlywood: `deb887`,
  cadetblue: `5f9ea0`,
  chartreuse: `7fff00`,
  chocolate: `d2691e`,
  coral: `ff7f50`,
  cornflowerblue: `6495ed`,
  cornsilk: `fff8dc`,
  crimson: `dc143c`,
  cyan: `0ff`,
  darkblue: `00008b`,
  darkcyan: `008b8b`,
  darkgoldenrod: `b8860b`,
  darkgray: `a9a9a9`,
  darkgrey: `a9a9a9`,
  darkgreen: `006400`,
  darkkhaki: `bdb76b`,
  darkmagenta: `8b008b`,
  darkolivegreen: `556b2f`,
  darkorange: `ff8c00`,
  darkorchid: `9932cc`,
  darkred: `8b0000`,
  darksalmon: `e9967a`,
  darkseagreen: `8fbc8f`,
  darkslateblue: `483d8b`,
  darkslategray: `2f4f4f`,
  darkslategrey: `2f4f4f`,
  darkturquoise: `00ced1`,
  darkviolet: `9400d3`,
  deeppink: `ff1493`,
  deepskyblue: `00bfff`,
  dimgray: `696969`,
  dimgrey: `696969`,
  dodgerblue: `1e90ff`,
  firebrick: `b22222`,
  floralwhite: `fffaf0`,
  forestgreen: `228b22`,
  fuchsia: `f0f`,
  gainsboro: `dcdcdc`,
  ghostwhite: `f8f8ff`,
  gold: `ffd700`,
  goldenrod: `daa520`,
  gray: `808080`,
  grey: `808080`,
  green: `008000`,
  greenyellow: `adff2f`,
  honeydew: `f0fff0`,
  hotpink: `ff69b4`,
  indianred: `cd5c5c`,
  indigo: `4b0082`,
  ivory: `fffff0`,
  khaki: `f0e68c`,
  lavender: `e6e6fa`,
  lavenderblush: `fff0f5`,
  lawngreen: `7cfc00`,
  lemonchiffon: `fffacd`,
  lightblue: `add8e6`,
  lightcoral: `f08080`,
  lightcyan: `e0ffff`,
  lightgoldenrodyellow: `fafad2`,
  lightgray: `d3d3d3`,
  lightgrey: `d3d3d3`,
  lightgreen: `90ee90`,
  lightpink: `ffb6c1`,
  lightsalmon: `ffa07a`,
  lightseagreen: `20b2aa`,
  lightskyblue: `87cefa`,
  lightslategray: `789`,
  lightslategrey: `789`,
  lightsteelblue: `b0c4de`,
  lightyellow: `ffffe0`,
  lime: `0f0`,
  limegreen: `32cd32`,
  linen: `faf0e6`,
  magenta: `f0f`,
  maroon: `800000`,
  mediumaquamarine: `66cdaa`,
  mediumblue: `0000cd`,
  mediumorchid: `ba55d3`,
  mediumpurple: `9370db`,
  mediumseagreen: `3cb371`,
  mediumslateblue: `7b68ee`,
  mediumspringgreen: `00fa9a`,
  mediumturquoise: `48d1cc`,
  mediumvioletred: `c71585`,
  midnightblue: `191970`,
  mintcream: `f5fffa`,
  mistyrose: `ffe4e1`,
  moccasin: `ffe4b5`,
  navajowhite: `ffdead`,
  navy: `000080`,
  oldlace: `fdf5e6`,
  olive: `808000`,
  olivedrab: `6b8e23`,
  orange: `ffa500`,
  orangered: `ff4500`,
  orchid: `da70d6`,
  palegoldenrod: `eee8aa`,
  palegreen: `98fb98`,
  paleturquoise: `afeeee`,
  palevioletred: `db7093`,
  papayawhip: `ffefd5`,
  peachpuff: `ffdab9`,
  peru: `cd853f`,
  pink: `ffc0cb`,
  plum: `dda0dd`,
  powderblue: `b0e0e6`,
  purple: `800080`,
  rebeccapurple: `639`,
  red: `f00`,
  rosybrown: `bc8f8f`,
  royalblue: `4169e1`,
  saddlebrown: `8b4513`,
  salmon: `fa8072`,
  sandybrown: `f4a460`,
  seagreen: `2e8b57`,
  seashell: `fff5ee`,
  sienna: `a0522d`,
  silver: `c0c0c0`,
  skyblue: `87ceeb`,
  slateblue: `6a5acd`,
  slategray: `708090`,
  slategrey: `708090`,
  snow: `fffafa`,
  springgreen: `00ff7f`,
  steelblue: `4682b4`,
  tan: `d2b48c`,
  teal: `008080`,
  thistle: `d8bfd8`,
  tomato: `ff6347`,
  turquoise: `40e0d0`,
  violet: `ee82ee`,
  wheat: `f5deb3`,
  white: `fff`,
  whitesmoke: `f5f5f5`,
  yellow: `ff0`,
  yellowgreen: `9acd32`
};
var LEe = {
  8e5: `maroon`,
  800080: `purple`,
  808e3: `olive`,
  808080: `gray`,
  "00ffff": `cyan`,
  f0ffff: `azure`,
  f5f5dc: `beige`,
  ffe4c4: `bisque`,
  "000000": `black`,
  "0000ff": `blue`,
  a52a2a: `brown`,
  ff7f50: `coral`,
  ffd700: `gold`,
  "008000": `green`,
  "4b0082": `indigo`,
  fffff0: `ivory`,
  f0e68c: `khaki`,
  "00ff00": `lime`,
  faf0e6: `linen`,
  "000080": `navy`,
  ffa500: `orange`,
  da70d6: `orchid`,
  cd853f: `peru`,
  ffc0cb: `pink`,
  dda0dd: `plum`,
  f00: `red`,
  ff0000: `red`,
  fa8072: `salmon`,
  a0522d: `sienna`,
  c0c0c0: `silver`,
  fffafa: `snow`,
  d2b48c: `tan`,
  "008080": `teal`,
  ff6347: `tomato`,
  ee82ee: `violet`,
  f5deb3: `wheat`,
  ffffff: `white`,
  ffff00: `yellow`
};
function REe(e, t, n) {
  return n < 0 && (n += 1), n > 1 && --n, n < 1 / 6 ? e + (t - e) * 6 * n : n < .5 ? t : n < 2 / 3 ? e + (t - e) * (2 / 3 - n) * 6 : e;
}

function zEe(e, t, n, r) {
  let i, a, o;
  if (t === 0) i = a = o = n;else {
    let r = n < .5 ? n * (1 + t) : n + t - n * t,
      s = 2 * n - r;
    i = REe(s, r, e + 1 / 3), a = REe(s, r, e), o = REe(s, r, e - 1 / 3);
  }
  return [Math.round(i * 255), Math.round(a * 255), Math.round(o * 255), r];
}

function BEe(e) {
  return e = e.toString(16), e.length === 1 ? `0` + e : e;
}

function VEe(e, t, n) {
  let r = e.head,
    i = [],
    a = false;
  for (; r !== null;) {
    let {
      type: e,
      value: t
    } = r.data;
    switch (e) {
      case `Number`:
      case `Percentage`:
        if (a) return;
        a = true, i.push({
          type: e,
          value: Number(t)
        });
        break;
      case `Operator`:
        if (t === `,`) {
          if (!a) return;
          a = false;
        } else if (a || t !== `+`) return;
        break;
      default:
        return;
    }
    r = r.next;
  }
  if (i.length === t) {
    if (i.length === 4) {
      if (i[3].type !== `Number`) return;
      i[3].type = `Alpha`;
    }
    if (n) {
      if (i[0].type !== i[1].type || i[0].type !== i[2].type) return;
    } else {
      if (i[0].type !== `Number` || i[1].type !== `Percentage` || i[2].type !== `Percentage`) return;
      i[0].type = `Angle`;
    }
    return i.map(function (e) {
      let t = Math.max(0, e.value);
      switch (e.type) {
        case `Number`:
          t = Math.min(t, 255);
          break;
        case `Percentage`:
          if (t = Math.min(t, 100) / 100, !n) return t;
          t = 255 * t;
          break;
        case `Angle`:
          return (t % 360 + 360) % 360 / 360;
        case `Alpha`:
          return Math.min(t, 1);
      }
      return Math.round(t);
    });
  }
}

function HEe(e, t) {
  let n = e.name,
    r;
  if (n === `rgba` || n === `hsla`) {
    if (r = VEe(e.children, 4, n === `rgba`), !r) return;
    if (n === `hsla` && (r = zEe(...r), e.name = `rgba`), r[3] === 0) {
      let n = this.function && this.function.name;
      if (r[0] === 0 && r[1] === 0 && r[2] === 0 || !/^(?:to|from|color-stop)$|gradient$/i.test(n)) {
        t.data = {
          type: `Identifier`,
          loc: e.loc,
          name: `transparent`
        };
        return;
      }
    }
    if (r[3] !== 1) {
      e.children.forEach((e, t, n) => {
        e.type === `Operator` ? e.value !== `,` && n.remove(t) : t.data = {
          type: `Number`,
          loc: e.loc,
          value: jy(r.shift())
        };
      });
      return;
    }
    n = `rgb`;
  }
  if (n === `hsl`) {
    if (r ||= VEe(e.children, 3, false), !r) return;
    r = zEe(...r), n = `rgb`;
  }
  if (n === `rgb`) {
    if (r ||= VEe(e.children, 3, true), !r) return;
    t.data = {
      type: `Hash`,
      loc: e.loc,
      value: BEe(r[0]) + BEe(r[1]) + BEe(r[2])
    }, WEe(t.data, t);
  }
}

function UEe(e, t) {
  if (this.declaration === null) return;
  let n = e.name.toLowerCase();
  if (IEe.hasOwnProperty(n) && GTe.matchDeclaration(this.declaration).isType(e, `color`)) {
    let r = IEe[n];
    r.length + 1 <= n.length ? t.data = {
      type: `Hash`,
      loc: e.loc,
      value: r
    } : (n === `grey` && (n = `gray`), e.name = n);
  }
}

function WEe(e, t) {
  let n = e.value.toLowerCase();
  n.length === 6 && n[0] === n[1] && n[2] === n[3] && n[4] === n[5] && (n = n[0] + n[2] + n[4]), LEe[n] ? t.data = {
    type: `Identifier`,
    loc: e.loc,
    name: LEe[n]
  } : e.value = n;
}

var GEe = {
  Atrule: gEe,
  AttributeSelector: yEe,
  Value: TEe,
  Dimension: MEe,
  Percentage: PEe,
  Number: kEe,
  Url: FEe,
  Hash: WEe,
  Identifier: UEe,
  Function: HEe
};
function KEe(e) {
  Oy(e, {
    leave(e, t, n) {
      GEe.hasOwnProperty(e.type) && GEe[e.type].call(this, e, t, n);
    }
  });
}

var qEe = class {
  constructor() {
    this.map = new Map();
  }
  resolve(e) {
    let t = this.map.get(e);
    return t === void 0 && (t = this.map.size + 1, this.map.set(e, t)), t;
  }
};
function JEe() {
  let e = new qEe();
  return function (t) {
    let n = Dy(t);
    return t.id = e.resolve(n), t.length = n.length, t.fingerprint = null, t;
  };
}

function YEe(e) {
  return e.type === `Raw` ? WTe(e.value, {
    context: `selectorList`
  }) : e;
}

function XEe(e, t) {
  for (let n = 0; n < 3; n++) if (e[n] !== t[n]) return e[n] > t[n] ? e : t;
  return e;
}

function ZEe(e) {
  return YEe(e).children.reduce((e, t) => XEe(My(t), e), [0, 0, 0]);
}

function My(e) {
  let t = 0,
    n = 0,
    r = 0;
  return e.children.forEach(e => {
    switch (e.type) {
      case `IdSelector`:
        t++;
        break;
      case `ClassSelector`:
      case `AttributeSelector`:
        n++;
        break;
      case `PseudoClassSelector`:
        switch (e.name.toLowerCase()) {
          case `not`:
          case `has`:
          case `is`:
          case `matches`:
          case `-webkit-any`:
          case `-moz-any`:
            {
              let [i, a, o] = ZEe(e.children.first);
              t += i, n += a, r += o;
              break;
            }
          case `nth-child`:
          case `nth-last-child`:
            {
              let i = e.children.first;
              if (i.type === `Nth` && i.selector) {
                let [e, a, o] = ZEe(i.selector);
                t += e, n += a + 1, r += o;
              } else n++;
              break;
            }
          case `where`:
            break;
          case `before`:
          case `after`:
          case `first-line`:
          case `first-letter`:
            r++;
            break;
          default:
            n++;
        }
        break;
      case `TypeSelector`:
        e.name.endsWith(`*`) || r++;
        break;
      case `PseudoElementSelector`:
        r++;
    }
  }), [t, n, r];
}

var QEe = new Set([`first-letter`, `first-line`, `after`, `before`]);
var $Ee = new Set([`link`, `visited`, `hover`, `active`, `first-letter`, `first-line`, `after`, `before`]);
function eDe(e, t) {
  let n = new Set();
  e.prelude.children.forEach(function (e) {
    let r = `*`,
      i = 0;
    e.children.forEach(function (a) {
      switch (a.type) {
        case `ClassSelector`:
          if (t && t.scopes) {
            let n = t.scopes[a.name] || 0;
            if (i !== 0 && n !== i) throw Error(`Selector can't has classes from different scopes: ` + Dy(e));
            i = n;
          }
          break;
        case `PseudoClassSelector`:
          {
            let e = a.name.toLowerCase();
            $Ee.has(e) || n.add(`:${e}`);
            break;
          }
        case `PseudoElementSelector`:
          {
            let e = a.name.toLowerCase();
            QEe.has(e) || n.add(`::${e}`);
            break;
          }
        case `TypeSelector`:
          r = a.name.toLowerCase();
          break;
        case `AttributeSelector`:
          a.flags && n.add(`[${a.flags.toLowerCase()}]`);
          break;
        case `Combinator`:
          r = `*`;
      }
    }), e.compareMarker = My(e).toString(), e.id = null, e.id = Dy(e), i && (e.compareMarker += `:` + i), r !== `*` && (e.compareMarker += `,` + r);
  }), e.pseudoSignature = n.size > 0 && [...n].sort().join(`,`);
}

function tDe(e, t) {
  let n = JEe();
  return Oy(e, {
    visit: `Rule`,
    enter(e) {
      e.block.children.forEach(n), eDe(e, t.usage);
    }
  }), Oy(e, {
    visit: `Atrule`,
    enter(e) {
      e.prelude && (e.prelude.id = null, e.prelude.id = Dy(e.prelude)), Lv(e.name).basename === `keyframes` && (e.block.avoidRulesMerge = true, e.block.children.forEach(function (e) {
        e.prelude.children.forEach(function (e) {
          e.compareMarker = e.id;
        });
      }));
    }
  }), {
    declaration: n
  };
}

var {
  hasOwnProperty: nDe
} = Object.prototype;
function rDe(e, t, n, r) {
  let i = t.data,
    a = Lv(i.name).basename,
    o = i.name.toLowerCase() + `/` + (i.prelude ? i.prelude.id : null);
  nDe.call(e, a) || (e[a] = Object.create(null)), r && delete e[a][o], nDe.call(e[a], o) || (e[a][o] = new Ov()), e[a][o].append(n.remove(t));
}

function iDe(e, t) {
  let n = Object.create(null),
    r = null;
  e.children.forEach(function (e, i, a) {
    if (e.type === `Atrule`) {
      let o = Lv(e.name).basename;
      switch (o) {
        case `keyframes`:
          rDe(n, i, a, true);
          return;
        case `media`:
          if (t.forceMediaMerge) {
            rDe(n, i, a, false);
            return;
          }
      }
      r === null && o !== `charset` && o !== `import` && (r = i);
    } else r === null && (r = i);
  });
  for (let t in n) for (let i in n[t]) e.children.insertList(n[t][i], t === `media` ? null : r);
}

function aDe(e) {
  return e.type === `Atrule` && e.name === `media`;
}

function oDe(e, t, n) {
  if (!aDe(e)) return;
  let r = t.prev && t.prev.data;
  r && aDe(r) && e.prelude && r.prelude && e.prelude.id === r.prelude.id && (r.block.children.appendList(e.block.children), n.remove(t));
}

function sDe(e, t) {
  iDe(e, t), Oy(e, {
    visit: `Atrule`,
    reverse: true,
    enter: oDe
  });
}

var {
  hasOwnProperty: cDe
} = Object.prototype;
function lDe(e, t) {
  let n = e.head,
    r = t.head;
  for (; n !== null && r !== null && n.data.id === r.data.id;) n = n.next, r = r.next;
  return n === null && r === null;
}

function uDe(e, t) {
  let n = e.head,
    r = t.head;
  for (; n !== null && r !== null && n.data.id === r.data.id;) n = n.next, r = r.next;
  return n === null && r === null;
}

function dDe(e, t) {
  let n = {
      eq: [],
      ne1: [],
      ne2: [],
      ne2overrided: []
    },
    r = Object.create(null),
    i = Object.create(null);
  for (let e = t.head; e; e = e.next) i[e.data.id] = true;
  for (let t = e.head; t; t = t.next) {
    let e = t.data;
    e.fingerprint && (r[e.fingerprint] = e.important), i[e.id] ? (i[e.id] = false, n.eq.push(e)) : n.ne1.push(e);
  }
  for (let e = t.head; e; e = e.next) {
    let t = e.data;
    i[t.id] && ((!cDe.call(r, t.fingerprint) || !r[t.fingerprint] && t.important) && n.ne2.push(t), n.ne2overrided.push(t));
  }
  return n;
}

function Ny(e, t) {
  return t.forEach(t => {
    let n = t.id,
      r = e.head;
    for (; r;) {
      let e = r.data.id;
      if (e === n) return;
      if (e > n) break;
      r = r.next;
    }
    e.insert(e.createItem(t), r);
  }), e;
}

function fDe(e, t) {
  let n = e.head;
  for (; n !== null;) {
    let e = t.head;
    for (; e !== null;) {
      if (n.data.compareMarker === e.data.compareMarker) return true;
      e = e.next;
    }
    n = n.next;
  }
  return false;
}

function Py(e) {
  switch (e.type) {
    case `Rule`:
      return fDe(e.prelude.children, this);
    case `Atrule`:
      if (e.block) return e.block.children.some(Py, this);
      break;
    case `Declaration`:
      return false;
  }
  return true;
}

function pDe(e, t, n) {
  let r = e.prelude.children,
    i = e.block.children;
  n.prevUntil(t.prev, function (a) {
    if (a.type !== `Rule`) return Py.call(r, a);
    let o = a.prelude.children,
      s = a.block.children;
    if (e.pseudoSignature === a.pseudoSignature) {
      if (lDe(o, r)) return s.appendList(i), n.remove(t), true;
      if (uDe(i, s)) return Ny(o, r), n.remove(t), true;
    }
    return fDe(r, o);
  });
}

function mDe(e) {
  Oy(e, {
    visit: `Rule`,
    enter: pDe
  });
}

function hDe(e, t, n) {
  let r = e.prelude.children;
  for (; r.head !== r.tail;) {
    let i = new Ov();
    i.insert(r.remove(r.head)), n.insert(n.createItem({
      type: `Rule`,
      loc: e.loc,
      prelude: {
        type: `SelectorList`,
        loc: e.prelude.loc,
        children: i
      },
      block: {
        type: `Block`,
        loc: e.block.loc,
        children: e.block.children.copy()
      },
      pseudoSignature: e.pseudoSignature
    }), t);
  }
}

function gDe(e) {
  Oy(e, {
    visit: `Rule`,
    reverse: true,
    enter: hDe
  });
}

var _De = 1;
var vDe = 2;
var Fy = 0;
var Iy = 1;
var yDe = 2;
var Ly = 3;
var bDe = [`top`, `right`, `bottom`, `left`];
var xDe = {
  "margin-top": `top`,
  "margin-right": `right`,
  "margin-bottom": `bottom`,
  "margin-left": `left`,
  "padding-top": `top`,
  "padding-right": `right`,
  "padding-bottom": `bottom`,
  "padding-left": `left`,
  "border-top-color": `top`,
  "border-right-color": `right`,
  "border-bottom-color": `bottom`,
  "border-left-color": `left`,
  "border-top-width": `top`,
  "border-right-width": `right`,
  "border-bottom-width": `bottom`,
  "border-left-width": `left`,
  "border-top-style": `top`,
  "border-right-style": `right`,
  "border-bottom-style": `bottom`,
  "border-left-style": `left`
};
var SDe = {
  margin: `margin`,
  "margin-top": `margin`,
  "margin-right": `margin`,
  "margin-bottom": `margin`,
  "margin-left": `margin`,
  padding: `padding`,
  "padding-top": `padding`,
  "padding-right": `padding`,
  "padding-bottom": `padding`,
  "padding-left": `padding`,
  "border-color": `border-color`,
  "border-top-color": `border-color`,
  "border-right-color": `border-color`,
  "border-bottom-color": `border-color`,
  "border-left-color": `border-color`,
  "border-width": `border-width`,
  "border-top-width": `border-width`,
  "border-right-width": `border-width`,
  "border-bottom-width": `border-width`,
  "border-left-width": `border-width`,
  "border-style": `border-style`,
  "border-top-style": `border-style`,
  "border-right-style": `border-style`,
  "border-bottom-style": `border-style`,
  "border-left-style": `border-style`
};
var CDe = class {
  constructor(e) {
    this.name = e, this.loc = null, this.iehack = void 0, this.sides = {
      top: null,
      right: null,
      bottom: null,
      left: null
    };
  }
  getValueSequence(e, t) {
    let n = [],
      r = ``;
    return e.value.type !== `Value` || e.value.children.some(function (t) {
      let i = false;
      switch (t.type) {
        case `Identifier`:
          switch (t.name) {
            case `\\0`:
            case `\\9`:
              r = t.name;
              return;
            case `inherit`:
            case `initial`:
            case `unset`:
            case `revert`:
              i = t.name;
          }
          break;
        case `Dimension`:
          switch (t.unit) {
            case `rem`:
            case `vw`:
            case `vh`:
            case `vmin`:
            case `vmax`:
            case `vm`:
              i = t.unit;
          }
          break;
        case `Hash`:
        case `Number`:
        case `Percentage`:
          break;
        case `Function`:
          if (t.name === `var`) return true;
          i = t.name;
          break;
        default:
          return true;
      }
      n.push({
        node: t,
        special: i,
        important: e.important
      });
    }) || n.length > t || typeof this.iehack == `string` && this.iehack !== r ? false : (this.iehack = r, n);
  }
  canOverride(e, t) {
    let n = this.sides[e];
    return !n || t.important && !n.important;
  }
  add(e, t) {
    function n() {
      let n = this.sides,
        r = xDe[e];
      if (r) {
        if (!(r in n)) return false;
        let e = this.getValueSequence(t, 1);
        if (!e || !e.length) return false;
        for (let t in n) if (n[t] !== null && n[t].special !== e[0].special) return false;
        return this.canOverride(r, e[0]) && (n[r] = e[0]), true;
      }
      if (e === this.name) {
        let e = this.getValueSequence(t, 4);
        if (!e || !e.length) return false;
        switch (e.length) {
          case 1:
            e[Iy] = e[Fy], e[yDe] = e[Fy], e[Ly] = e[Fy];
            break;
          case 2:
            e[yDe] = e[Fy], e[Ly] = e[Iy];
            break;
          case 3:
            e[Ly] = e[Iy];
        }
        for (let t = 0; t < 4; t++) for (let r in n) if (n[r] !== null && n[r].special !== e[t].special) return false;
        for (let t = 0; t < 4; t++) this.canOverride(bDe[t], e[t]) && (n[bDe[t]] = e[t]);
        return true;
      }
    }
    return n.call(this) ? (this.loc ||= t.loc, true) : false;
  }
  isOkToMinimize() {
    let e = this.sides.top,
      t = this.sides.right,
      n = this.sides.bottom,
      r = this.sides.left;
    if (e && t && n && r) {
      let i = e.important + t.important + n.important + r.important;
      return i === 0 || i === 4;
    }
    return false;
  }
  getValue() {
    let e = new Ov(),
      t = this.sides,
      n = [t.top, t.right, t.bottom, t.left],
      r = [Dy(t.top.node), Dy(t.right.node), Dy(t.bottom.node), Dy(t.left.node)];
    r[Ly] === r[Iy] && (n.pop(), r[yDe] === r[Fy] && (n.pop(), r[Iy] === r[Fy] && n.pop()));
    for (let t = 0; t < n.length; t++) e.appendData(n[t].node);
    return this.iehack && e.appendData({
      type: `Identifier`,
      loc: null,
      name: this.iehack
    }), {
      type: `Value`,
      loc: null,
      children: e
    };
  }
  getDeclaration() {
    return {
      type: `Declaration`,
      loc: this.loc,
      important: this.sides.top.important,
      property: this.name,
      value: this.getValue()
    };
  }
};
function wDe(e, t, n, r) {
  let i = e.block.children,
    a = e.prelude.children.first.id;
  return e.block.children.forEachRight(function (e, o) {
    let s = e.property;
    if (!SDe.hasOwnProperty(s)) return;
    let c = SDe[s],
      l,
      u;
    (!r || a === r) && c in t && (u = vDe, l = t[c]), (!l || !l.add(s, e)) && (u = _De, l = new CDe(c), !l.add(s, e)) ? r = null : (t[c] = l, n.push({
      operation: u,
      block: i,
      item: o,
      shorthand: l
    }), r = a);
  }), r;
}

function TDe(e, t) {
  e.forEach(function (e) {
    let n = e.shorthand;
    n.isOkToMinimize() && (e.operation === _De ? e.item.data = t(n.getDeclaration()) : e.block.remove(e.item));
  });
}

function EDe(e, t) {
  let n = {},
    r = [];
  Oy(e, {
    visit: `Rule`,
    reverse: true,
    enter(e) {
      let t = this.block || this.stylesheet,
        i = (e.pseudoSignature || ``) + `|` + e.prelude.children.first.id,
        a,
        o;
      n.hasOwnProperty(t.id) ? a = n[t.id] : (a = {
        lastShortSelector: null
      }, n[t.id] = a), a.hasOwnProperty(i) ? o = a[i] : (o = {}, a[i] = o), a.lastShortSelector = wDe.call(this, e, o, r, a.lastShortSelector);
    }
  }), TDe(r, t.declaration);
}

var DDe = 1;
var ODe = new Set([`src`]);
var kDe = {
  display: /table|ruby|flex|-(flex)?box$|grid|contents|run-in/i,
  "text-align": /^(start|end|match-parent|justify-all)$/i
};
var ADe = {
  cursor: [`auto`, `crosshair`, `default`, `move`, `text`, `wait`, `help`, `n-resize`, `e-resize`, `s-resize`, `w-resize`, `ne-resize`, `nw-resize`, `se-resize`, `sw-resize`, `pointer`, `progress`, `not-allowed`, `no-drop`, `vertical-text`, `all-scroll`, `col-resize`, `row-resize`],
  overflow: [`hidden`, `visible`, `scroll`, `auto`],
  position: [`static`, `relative`, `absolute`, `fixed`]
};
var jDe = {
  "border-width": [`border`],
  "border-style": [`border`],
  "border-color": [`border`],
  "border-top": [`border`],
  "border-right": [`border`],
  "border-bottom": [`border`],
  "border-left": [`border`],
  "border-top-width": [`border-top`, `border-width`, `border`],
  "border-right-width": [`border-right`, `border-width`, `border`],
  "border-bottom-width": [`border-bottom`, `border-width`, `border`],
  "border-left-width": [`border-left`, `border-width`, `border`],
  "border-top-style": [`border-top`, `border-style`, `border`],
  "border-right-style": [`border-right`, `border-style`, `border`],
  "border-bottom-style": [`border-bottom`, `border-style`, `border`],
  "border-left-style": [`border-left`, `border-style`, `border`],
  "border-top-color": [`border-top`, `border-color`, `border`],
  "border-right-color": [`border-right`, `border-color`, `border`],
  "border-bottom-color": [`border-bottom`, `border-color`, `border`],
  "border-left-color": [`border-left`, `border-color`, `border`],
  "margin-top": [`margin`],
  "margin-right": [`margin`],
  "margin-bottom": [`margin`],
  "margin-left": [`margin`],
  "padding-top": [`padding`],
  "padding-right": [`padding`],
  "padding-bottom": [`padding`],
  "padding-left": [`padding`],
  "font-style": [`font`],
  "font-variant": [`font`],
  "font-weight": [`font`],
  "font-size": [`font`],
  "font-family": [`font`],
  "list-style-type": [`list-style`],
  "list-style-position": [`list-style`],
  "list-style-image": [`list-style`]
};
function MDe(e, t, n) {
  let r = Rv(e).basename;
  if (r === `background`) return e + `:` + Dy(t.value);
  let i = t.id,
    a = n[i];
  if (!a) {
    switch (t.value.type) {
      case `Value`:
        let e = {},
          n = ``,
          i = ``,
          o = false;
        t.value.children.forEach(function t(a) {
          switch (a.type) {
            case `Value`:
            case `Brackets`:
            case `Parentheses`:
              a.children.forEach(t);
              break;
            case `Raw`:
              o = true;
              break;
            case `Identifier`:
              {
                let {
                  name: t
                } = a;
                n ||= Lv(t).vendor, /\\[09]/.test(t) && (i = RegExp.lastMatch), ADe.hasOwnProperty(r) ? ADe[r].indexOf(t) === -1 && (e[t] = true) : kDe.hasOwnProperty(r) && kDe[r].test(t) && (e[t] = true);
                break;
              }
            case `Function`:
              {
                let {
                  name: r
                } = a;
                n ||= Lv(r).vendor, r === `rect` && (a.children.some(e => e.type === `Operator` && e.value === `,`) || (r = `rect-backward`)), e[r + `()`] = true, a.children.forEach(t);
                break;
              }
            case `Dimension`:
              {
                let {
                  unit: t
                } = a;
                switch (/\\[09]/.test(t) && (i = RegExp.lastMatch), t) {
                  case `rem`:
                  case `vw`:
                  case `vh`:
                  case `vmin`:
                  case `vmax`:
                  case `vm`:
                    e[t] = true;
                }
                break;
              }
          }
        }), a = o ? `!` + DDe++ : `!` + Object.keys(e).sort() + `|` + i + n;
        break;
      case `Raw`:
        a = `!` + t.value.value;
        break;
      default:
        a = Dy(t.value);
    }
    n[i] = a;
  }
  return e + a;
}

function NDe(e, t, n) {
  let r = Rv(t.property);
  if (jDe.hasOwnProperty(r.basename)) {
    let i = jDe[r.basename];
    for (let a of i) {
      let i = MDe(r.prefix + a, t, n),
        o = e.hasOwnProperty(i) ? e[i] : null;
      if (o && (!t.important || o.item.data.important)) return o;
    }
  }
}

function PDe(e, t, n, r, i) {
  let a = e.block.children;
  a.forEachRight(function (e, t) {
    let {
        property: n
      } = e,
      o = MDe(n, e, i),
      s = r[o];
    s && !ODe.has(n) ? e.important && !s.item.data.important ? (r[o] = {
      block: a,
      item: t
    }, s.block.remove(s.item)) : a.remove(t) : NDe(r, e, i) ? a.remove(t) : (e.fingerprint = o, r[o] = {
      block: a,
      item: t
    });
  }), a.isEmpty && n.remove(t);
}

function FDe(e) {
  let t = {},
    n = Object.create(null);
  Oy(e, {
    visit: `Rule`,
    reverse: true,
    enter(e, r, i) {
      let a = this.block || this.stylesheet,
        o = (e.pseudoSignature || ``) + `|` + e.prelude.children.first.id,
        s,
        c;
      t.hasOwnProperty(a.id) ? s = t[a.id] : (s = {}, t[a.id] = s), s.hasOwnProperty(o) ? c = s[o] : (c = {}, s[o] = c), PDe.call(this, e, r, i, c, n);
    }
  });
}

function IDe(e, t, n) {
  let r = e.prelude.children,
    i = e.block.children,
    a = r.first.compareMarker,
    o = {};
  n.nextUntil(t.next, function (t, s) {
    if (t.type !== `Rule`) return Py.call(r, t);
    if (e.pseudoSignature !== t.pseudoSignature) return true;
    let c = t.prelude.children.head,
      l = t.block.children,
      u = c.data.compareMarker;
    if (u in o) return true;
    if (r.head === r.tail && r.first.id === c.data.id) i.appendList(l), n.remove(s);else if (uDe(i, l)) {
      let e = c.data.id;
      r.some((t, n) => {
        let i = t.id;
        if (e < i) return r.insert(c, n), true;
        if (!n.next) return r.insert(c), true;
      }), n.remove(s);
    } else {
      if (u === a) return true;
      o[u] = true;
    }
  });
}

function LDe(e) {
  Oy(e, {
    visit: `Rule`,
    enter: IDe
  });
}

function RDe(e) {
  return e.reduce((e, t) => e + t.id.length + 1, 0) - 1;
}

function zDe(e) {
  let t = 0;
  for (let n of e) t += n.length;
  return t + e.length - 1;
}

function BDe(e, t, n) {
  let r = this.block !== null && this.block.avoidRulesMerge,
    i = e.prelude.children,
    a = e.block,
    o = Object.create(null),
    s = true,
    c = true;
  n.prevUntil(t.prev, function (l, u) {
    let d = l.block,
      f = l.type;
    if (f !== `Rule`) {
      let e = Py.call(i, l);
      return !e && f === `Atrule` && d && Oy(d, {
        visit: `Rule`,
        enter(e) {
          e.prelude.children.forEach(e => {
            o[e.compareMarker] = true;
          });
        }
      }), e;
    }
    if (e.pseudoSignature !== l.pseudoSignature) return true;
    let p = l.prelude.children;
    if (c = !p.some(e => e.compareMarker in o), !c && !s) return true;
    if (s && lDe(p, i)) return d.children.appendList(a.children), n.remove(t), true;
    let m = dDe(a.children, d.children);
    if (m.eq.length) {
      if (!m.ne1.length && !m.ne2.length) return c && (Ny(i, p), n.remove(u)), true;
      if (!r) {
        if (m.ne1.length && !m.ne2.length) {
          let e = RDe(i),
            t = zDe(m.eq);
          s && e < t && (Ny(p, i), a.children.fromArray(m.ne1));
        } else if (!m.ne1.length && m.ne2.length) {
          let e = RDe(p),
            t = zDe(m.eq);
          c && e < t && (Ny(i, p), d.children.fromArray(m.ne2));
        } else {
          let r = {
              type: `SelectorList`,
              loc: null,
              children: Ny(p.copy(), i)
            },
            o = RDe(r.children) + 2;
          if (zDe(m.eq) >= o) {
            let i = n.createItem({
              type: `Rule`,
              loc: null,
              prelude: r,
              block: {
                type: `Block`,
                loc: null,
                children: new Ov().fromArray(m.eq)
              },
              pseudoSignature: e.pseudoSignature
            });
            return a.children.fromArray(m.ne1), d.children.fromArray(m.ne2overrided), s ? n.insert(i, u) : n.insert(i, t), true;
          }
        }
      }
    }
    s &&= !p.some(e => i.some(t => t.compareMarker === e.compareMarker)), p.forEach(e => {
      o[e.compareMarker] = true;
    });
  });
}

function VDe(e) {
  Oy(e, {
    visit: `Rule`,
    reverse: true,
    enter: BDe
  });
}

function HDe(e, t) {
  let n = tDe(e, t);
  t.logger(`prepare`, e), sDe(e, t), t.logger(`mergeAtrule`, e), mDe(e), t.logger(`initialMergeRuleset`, e), gDe(e), t.logger(`disjoinRuleset`, e), EDe(e, n), t.logger(`restructShorthand`, e), FDe(e), t.logger(`restructBlock`, e), LDe(e), t.logger(`mergeRuleset`, e), VDe(e), t.logger(`restructRuleset`, e);
}

function UDe(e, t) {
  let n = new Ov(),
    r = false,
    i;
  return e.nextUntil(e.head, (e, a, o) => {
    if (e.type === `Comment`) {
      if (!t || e.value.charAt(0) !== `!`) {
        o.remove(a);
        return;
      }
      if (r || i) return true;
      o.remove(a), i = e;
    } else e.type !== `WhiteSpace` && (r = true), n.insert(o.remove(a));
  }), {
    comment: i,
    stylesheet: {
      type: `StyleSheet`,
      loc: null,
      children: n
    }
  };
}

function WDe(e, t, n, r) {
  r.logger(`Compress block #${n}`, null, true);
  let i = 1;
  return e.type === `StyleSheet` && (e.firstAtrulesAllowed = t, e.id = i++), Oy(e, {
    visit: `Atrule`,
    enter(e) {
      e.block !== null && (e.block.id = i++);
    }
  }), r.logger(`init`, e), mEe(e, r), r.logger(`clean`, e), KEe(e, r), r.logger(`replace`, e), r.restructuring && HDe(e, r), e;
}

function GDe(e) {
  let t = `comments` in e ? e.comments : `exclamation`;
  return typeof t == `boolean` ? t = t ? `exclamation` : false : t !== `exclamation` && t !== `first-exclamation` && (t = false), t;
}

function KDe(e) {
  return `restructure` in e ? e.restructure : `restructuring` in e ? e.restructuring : true;
}

function qDe(e) {
  return new Ov().appendData({
    type: `Rule`,
    loc: null,
    prelude: {
      type: `SelectorList`,
      loc: null,
      children: new Ov().appendData({
        type: `Selector`,
        loc: null,
        children: new Ov().appendData({
          type: `TypeSelector`,
          loc: null,
          name: `x`
        })
      })
    },
    block: e
  });
}

function JDe(e, t) {
  e ||= {
    type: `StyleSheet`,
    loc: null,
    children: new Ov()
  }, t ||= {};
  let n = {
      logger: typeof t.logger == `function` ? t.logger : function () {},
      restructuring: KDe(t),
      forceMediaMerge: !!t.forceMediaMerge,
      usage: t.usage ? nEe(t.usage) : false
    },
    r = new Ov(),
    i = GDe(t),
    a = true,
    o,
    s,
    c = 1,
    l;
  t.clone && (e = HTe(e)), e.type === `StyleSheet` ? (o = e.children, e.children = r) : o = qDe(e);
  do {
    if (s = UDe(o, !!i), WDe(s.stylesheet, a, c++, n), l = s.stylesheet.children, s.comment && (r.isEmpty || r.insert(Ov.createItem({
      type: `Raw`,
      value: `
`
    })), r.insert(Ov.createItem(s.comment)), l.isEmpty || r.insert(Ov.createItem({
      type: `Raw`,
      value: `
`
    }))), a && !l.isEmpty) {
      let e = l.last;
      (e.type !== `Atrule` || e.name !== `import` && e.name !== `charset`) && (a = false);
    }
    i !== `exclamation` && (i = false), r.appendList(l);
  } while (!o.isEmpty);
  return {
    ast: e
  };
}

var YDe = defineExports({
  compress: () => JDe,
  find: () => nOe,
  findAll: () => iOe,
  findLast: () => rOe,
  fromPlainObject: () => aOe,
  generate: () => eOe,
  lexer: () => ZDe,
  parse: () => $De,
  specificity: () => My,
  toPlainObject: () => oOe,
  tokenize: () => QDe,
  walk: () => tOe
});
function XDe(e) {
  let t = nwe(e, true),
    n = nwe(e);
  return t.length < n.length ? t : n;
}

var {
  lexer: ZDe,
  tokenize: QDe,
  parse: $De,
  generate: eOe,
  walk: tOe,
  find: nOe,
  findLast: rOe,
  findAll: iOe,
  fromPlainObject: aOe,
  toPlainObject: oOe
} = QTe({
  node: {
    String: {
      generate(e) {
        this.token(5, XDe(e.value));
      }
    },
    Url: {
      generate(e) {
        let t = Vwe(e.value),
          n = XDe(e.value);
        this.token(7, t.length <= n.length + 5 ? t : `url(` + n + `)`);
      }
    }
  }
});
var {
  parse: sOe,
  generate: cOe,
  compress: lOe
} = YDe;
function Ry(e, t, n, r) {
  return t.debug && console.error(`## ${e} done in %d ms\n`, Date.now() - n), r;
}

function uOe(e) {
  let t;
  return function (n, r) {
    let i = n;
    if (r && (i = `[${((Date.now() - t) / 1e3).toFixed(3)}s] ${i}`), e > 1 && r) {
      let t = cOe(r);
      e === 2 && t.length > 256 && (t = t.substr(0, 256) + `...`), i += `\n  ${t}\n`;
    }
    console.error(i), t = Date.now();
  };
}

function dOe(e) {
  return e = {
    ...e
  }, typeof e.logger != `function` && e.debug && (e.logger = uOe(e.debug)), e;
}

function fOe(e, t, n) {
  Array.isArray(n) || (n = [n]), n.forEach(n => n(e, t));
}

function pOe(e, t, n) {
  n ||= {};
  let r = n.filename || `<unknown>`,
    i,
    a = Ry(`parsing`, n, Date.now(), sOe(t, {
      context: e,
      filename: r,
      positions: !!n.sourceMap
    }));
  n.beforeCompress && Ry(`beforeCompress`, n, Date.now(), fOe(a, n, n.beforeCompress));
  let o = Ry(`compress`, n, Date.now(), lOe(a, dOe(n)));
  return n.afterCompress && Ry(`afterCompress`, n, Date.now(), fOe(o, n, n.afterCompress)), i = n.sourceMap ? Ry(`generate(sourceMap: true)`, n, Date.now(), (() => {
    let e = cOe(o.ast, {
      sourceMap: true
    });
    return e.map._file = r, e.map.setSourceContent(r, t), e;
  })()) : Ry(`generate`, n, Date.now(), {
    css: cOe(o.ast),
    map: null
  }), i;
}

function mOe(e, t) {
  return pOe(`stylesheet`, e, t);
}

function hOe(e, t) {
  return pOe(`declarationList`, e, t);
}

var gOe = cv.skip;
var _Oe = (e, t) => {
  let n = [];
  e.block.children.forEach(e => {
    e.type === `Declaration` && n.push({
      name: e.property,
      value: sv(e.value),
      important: e.important === true
    });
  });
  let r = [];
  return cv(e.prelude, e => {
    if (e.type === `Selector`) {
      let i = U6e(e),
        a = false;
      cv(i, (e, t, n) => {
        e.type === `PseudoClassSelector` && (a = true, n.remove(t));
      }), r.push({
        specificity: My(e),
        dynamic: a || t,
        selector: sv(i),
        declarations: n
      });
    }
  }), r;
};
var vOe = (e, t) => {
  let n = [];
  return cv(ov(e, {
    parseValue: false,
    parseAtrulePrelude: false
  }), e => {
    if (e.type === `Rule`) return n.push(..._Oe(e, t || false)), gOe;
    if (e.type === `Atrule`) return [`keyframes`, `-webkit-keyframes`, `-o-keyframes`, `-moz-keyframes`].includes(e.name) || cv(e, e => {
      if (e.type === `Rule`) return n.push(..._Oe(e, t || true)), gOe;
    }), gOe;
  }), n;
};
var yOe = e => {
  let t = [];
  return cv(ov(e, {
    context: `declarationList`,
    parseValue: false
  }), e => {
    e.type === `Declaration` && t.push({
      name: e.property,
      value: sv(e.value),
      important: e.important === true
    });
  }), t;
};
var bOe = (e, t, n) => {
  let r = {},
    i = new Map();
  for (let [e, n] of Object.entries(t.attributes)) P1.presentation.has(e) && (r[e] = {
    type: `static`,
    inherited: false,
    value: n
  }, i.set(e, false));
  for (let {
    selector: a,
    declarations: o,
    dynamic: s
  } of e.rules) if (cme(t, a, n)) for (let {
    name: e,
    value: t,
    important: n
  } of o) {
    let a = r[e];
    a && a.type === `dynamic` || (s ? r[e] = {
      type: `dynamic`,
      inherited: false
    } : (a == null || n === true || i.get(e) === false) && (r[e] = {
      type: `static`,
      inherited: false,
      value: t
    }, i.set(e, n)));
  }
  let a = t.attributes.style == null ? [] : yOe(t.attributes.style);
  for (let {
    name: e,
    value: t,
    important: n
  } of a) {
    let a = r[e];
    a && a.type === `dynamic` || (a == null || n === true || i.get(e) === false) && (r[e] = {
      type: `static`,
      inherited: false,
      value: t
    }, i.set(e, n));
  }
  return r;
};
var xOe = (e, t) => {
  for (let n = 0; n < 4; n += 1) if (e[n] < t[n]) return -1;else if (e[n] > t[n]) return 1;
  return 0;
};
var zy = e => {
  let t = [],
    n = new Map();
  return o1(e, {
    element: {
      enter: (e, r) => {
        if (n.set(e, r), e.name === `style` && (e.attributes.type == null || e.attributes.type === `` || e.attributes.type === `text/css`)) {
          let n = e.attributes.media != null && e.attributes.media !== `all`;
          for (let r of e.children) (r.type === `text` || r.type === `cdata`) && t.push(...vOe(r.value, n));
        }
      }
    }
  }), t.sort((e, t) => xOe(e.specificity, t.specificity)), {
    rules: t,
    parents: n
  };
};
var By = (e, t) => {
  let {
      parents: n
    } = e,
    r = bOe(e, t, n),
    i = n.get(t);
  for (; i != null && i.type !== `root`;) {
    let t = bOe(e, i, n);
    for (let [e, n] of Object.entries(t)) r[e] == null && I1.has(e) && !Ome.has(e) && (r[e] = {
      ...n,
      inherited: true
    });
    i = n.get(i);
  }
  return r;
};
var Vy = (e, t, n = null, r = false) => {
  let i = w1(typeof e == `string` ? e : sv(e.data));
  for (let e of i) if (e.some((i, a) => r && (a === e.length - 1 || !Qfe(e[a + 1])) || i.type !== `attribute` || i.name !== t ? false : n == null || i.value === n)) return true;
  return false;
};
var SOe = defineExports({
  description: () => wOe,
  fn: () => DOe,
  name: () => COe
});
var COe = `removeDeprecatedAttrs`;
var wOe = `removes deprecated attributes`;
function TOe(e) {
  let t = new Set();
  return e.rules.forEach(e => {
    w1(e.selector).forEach(e => {
      e.forEach(e => {
        e.type === `attribute` && t.add(e.name);
      });
    });
  }), t;
}

function EOe(e, t, n, r) {
  t && (t.safe && t.safe.forEach(t => {
    r.has(t) || delete e.attributes[t];
  }), n.removeUnsafe && t.unsafe && t.unsafe.forEach(t => {
    r.has(t) || delete e.attributes[t];
  }));
}

function DOe(e, t) {
  let n = TOe(zy(e));
  return {
    element: {
      enter: e => {
        let r = Eme[e.name];
        r && (r.attrsGroups.has(`core`) && e.attributes[`xml:lang`] && !n.has(`xml:lang`) && e.attributes.lang && delete e.attributes[`xml:lang`], r.attrsGroups.forEach(r => {
          EOe(e, Tme[r], t, n);
        }), EOe(e, r.deprecated, t, n));
      }
    }
  };
}

var OOe = defineExports({
  description: () => AOe,
  fn: () => jOe,
  name: () => kOe
});
var kOe = `removeMetadata`;
var AOe = `removes <metadata>`;
var jOe = () => ({
  element: {
    enter: (e, t) => {
      e.name === `metadata` && M1(e, t);
    }
  }
});
var MOe = defineExports({
  description: () => POe,
  fn: () => FOe,
  name: () => NOe
});
var NOe = `removeEditorsNSData`;
var POe = `removes editors namespaces, elements and attributes`;
var FOe = (e, t) => {
  let n = [...Dme];
  Array.isArray(t.additionalNamespaces) && (n = [...Dme, ...t.additionalNamespaces]);
  let r = [];
  return {
    element: {
      enter: (e, t) => {
        if (e.name === `svg`) for (let [t, i] of Object.entries(e.attributes)) t.startsWith(`xmlns:`) && n.includes(i) && (r.push(t.slice(6)), delete e.attributes[t]);
        for (let t of Object.keys(e.attributes)) if (t.includes(`:`)) {
          let [n] = t.split(`:`);
          r.includes(n) && delete e.attributes[t];
        }
        if (e.name.includes(`:`)) {
          let [n] = e.name.split(`:`);
          r.includes(n) && M1(e, t);
        }
      }
    }
  };
};
var IOe = defineExports({
  description: () => ROe,
  fn: () => HOe,
  name: () => LOe
});
var LOe = `cleanupAttrs`;
var ROe = `cleanups attributes from newlines, trailing and repeating spaces`;
var zOe = /(\S)\r?\n(\S)/g;
var BOe = /\r?\n/g;
var VOe = /\s{2,}/g;
var HOe = (e, t) => {
  let {
    newlines: n = true,
    trim: r = true,
    spaces: i = true
  } = t;
  return {
    element: {
      enter: e => {
        for (let t of Object.keys(e.attributes)) n && (e.attributes[t] = e.attributes[t].replace(zOe, (e, t, n) => t + ` ` + n), e.attributes[t] = e.attributes[t].replace(BOe, ``)), r && (e.attributes[t] = e.attributes[t].trim()), i && (e.attributes[t] = e.attributes[t].replace(VOe, ` `));
      }
    }
  };
};
var UOe = defineExports({
  description: () => GOe,
  fn: () => KOe,
  name: () => WOe
});
var WOe = `mergeStyles`;
var GOe = `merge multiple style elements into one`;
var KOe = () => {
  let e = null,
    t = ``,
    n = `text`;
  return {
    element: {
      enter: (r, i) => {
        if (r.name === `foreignObject`) return a1;
        if (r.name !== `style` || r.attributes.type != null && r.attributes.type !== `` && r.attributes.type !== `text/css`) return;
        let a = ``;
        for (let e of r.children) e.type === `text` && (a += e.value), e.type === `cdata` && (n = `cdata`, a += e.value);
        a.trim().length === 0 ? M1(r, i) : (r.attributes.media == null ? t += a : (t += `@media ${r.attributes.media}{${a}}`, delete r.attributes.media), e == null ? e = r : (M1(r, i), e.children = [{
          type: n,
          value: t
        }]));
      }
    }
  };
};
var qOe = defineExports({
  description: () => YOe,
  fn: () => ZOe,
  name: () => JOe
});
var JOe = `inlineStyles`;
var YOe = `inline styles (additional options)`;
var XOe = [...Mme.functional, ...Mme.treeStructural];
var ZOe = (e, t) => {
  let {
      onlyMatchedOnce: n = true,
      removeMatchedSelectors: r = true,
      useMqs: i = [``, `screen`],
      usePseudos: a = [``]
    } = t,
    o = [],
    s = [];
  return {
    element: {
      enter: (e, t) => {
        if (e.name === `foreignObject`) return a1;
        if (e.name !== `style` || e.children.length === 0 || e.attributes.type != null && e.attributes.type !== `` && e.attributes.type !== `text/css`) return;
        let n = e.children.filter(e => e.type === `text` || e.type === `cdata`).map(e => e.value).join(``),
          r = null;
        try {
          r = ov(n, {
            parseValue: false,
            parseCustomProperty: false
          });
        } catch {
          return;
        }
        r.type === `StyleSheet` && o.push({
          node: e,
          parentNode: t,
          cssAst: r
        }), cv(r, {
          visit: `Rule`,
          enter(e) {
            let t = this.atrule,
              n = ``;
            t != null && (n = t.name, t.prelude != null && (n += ` ${sv(t.prelude)}`)), i.includes(n) && e.prelude.type === `SelectorList` && e.prelude.children.forEach((t, n) => {
              if (t.type === `Selector`) {
                let r = [];
                t.children.forEach((e, t, n) => {
                  e.type !== `PseudoClassSelector` && e.type !== `PseudoElementSelector` || XOe.includes(e.name) || r.push({
                    item: t,
                    list: n
                  });
                });
                let i = sv({
                  type: `Selector`,
                  children: new o0().fromArray(r.map(e => e.item.data))
                });
                if (a.includes(i)) for (let e of r) e.list.remove(e.item);
                s.push({
                  node: t,
                  rule: e,
                  item: n
                });
              }
            });
          }
        });
      }
    },
    root: {
      exit: () => {
        if (o.length === 0) return;
        let t = s.slice().sort((e, t) => xOe(My(e.item.data), My(t.item.data))).reverse();
        for (let i of t) {
          let t = sv(i.item.data),
            a = [];
          try {
            for (let n of j1(e, t)) n.type === `element` && a.push(n);
          } catch {
            continue;
          }
          if (a.length !== 0 && !(n && a.length > 1)) {
            for (let e of a) {
              let t = ov(e.attributes.style ?? ``, {
                context: `declarationList`,
                parseValue: false
              });
              if (t.type !== `DeclarationList`) continue;
              let n = new Map(),
                r;
              cv(t, {
                visit: `Declaration`,
                enter(e, t) {
                  r ??= t, n.set(e.property.toLowerCase(), t);
                }
              }), cv(i.rule, {
                visit: `Declaration`,
                enter(i) {
                  let a = i.property;
                  P1.presentation.has(a) && !s.some(e => Vy(e.item, a)) && delete e.attributes[a];
                  let o = n.get(a),
                    c = t.children.createItem(i);
                  o == null ? t.children.insert(c, r) : o.data.important !== true && i.important === true && (t.children.replace(o, c), n.set(a, c));
                }
              });
              let a = sv(t);
              a.length !== 0 && (e.attributes.style = a);
            }
            r && a.length !== 0 && i.rule.prelude.type === `SelectorList` && i.rule.prelude.children.remove(i.item), i.matchedElements = a;
          }
        }
        if (r) {
          for (let e of t) if (e.matchedElements != null && !(n && e.matchedElements.length > 1)) for (let t of e.matchedElements) {
            let n = new Set(t.attributes.class == null ? null : t.attributes.class.split(` `));
            for (let t of e.node.children) t.type === `ClassSelector` && !s.some(e => Vy(e.item, `class`, t.name, true)) && n.delete(t.name);
            n.size === 0 ? delete t.attributes.class : t.attributes.class = Array.from(n).join(` `);
            let r = e.node.children.first;
            r?.type === `IdSelector` && t.attributes.id === r.name && !s.some(e => Vy(e.item, `id`, r.name, true)) && delete t.attributes.id;
          }
          for (let e of o) if (cv(e.cssAst, {
            visit: `Rule`,
            enter: function (e, t, n) {
              e.type === `Rule` && e.prelude.type === `SelectorList` && e.prelude.children.isEmpty && n.remove(t);
            }
          }), e.cssAst.children.isEmpty) M1(e.node, e.parentNode);else {
            let t = e.node.children[0];
            (t.type === `text` || t.type === `cdata`) && (t.value = sv(e.cssAst));
          }
        }
      }
    }
  };
};
var QOe = /\burl\((["'])?#(.+?)\1\)/g;
var $Oe = /^#(.+?)$/;
var eke = /(\w+)\.[a-zA-Z]/;
var tke = (e, t) => {
  let n = `data:image/svg+xml`;
  return !t || t === `base64` ? (n += `;base64,`, e = n + Buffer.from(e).toString(`base64`)) : t === `enc` ? e = n + `,` + encodeURIComponent(e) : t === `unenc` && (e = n + `,` + e), e;
};
var Hy = (e, t, n) => {
  let r = ``,
    i,
    a;
  return e.forEach((e, o) => {
    if (i = ` `, o == 0 && (i = ``), t.noSpaceAfterFlags && (n == `A` || n == `a`)) {
      let e = o % 7;
      (e == 4 || e == 5) && (i = ``);
    }
    let s = t.leadingZero ? Uy(e) : e.toString();
    t.negativeExtraSpace && i != `` && (e < 0 || s.charAt(0) === `.` && a % 1 != 0) && (i = ``), a = e, r += i + s;
  }), r;
};
var Uy = e => {
  let t = e.toString();
  return 0 < e && e < 1 && t.startsWith(`0`) ? t.slice(1) : -1 < e && e < 0 && t[1] === `0` ? t[0] + t.slice(2) : t;
};
var nke = [...P1.animationEvent, ...P1.documentEvent, ...P1.documentElementEvent, ...P1.globalEvent, ...P1.graphicalEvent];
var Wy = e => e.name === `script` && e.children.length !== 0 || e.name === `a` && Object.entries(e.attributes).some(([e, t]) => (e === `href` || e.endsWith(`:href`)) && t != null && t.trimStart().startsWith(`javascript:`)) ? true : nke.some(t => e.attributes[t] != null);
var Gy = e => new RegExp(QOe).test(e);
var rke = (e, t) => {
  let n = [];
  if (F1.has(e)) {
    let e = t.matchAll(QOe);
    for (let t of e) n.push(t[2]);
  }
  if (e === `href` || e.endsWith(`:href`)) {
    let e = $Oe.exec(t);
    e != null && n.push(e[1]);
  }
  if (e === `begin`) {
    let e = eke.exec(t);
    e != null && n.push(e[1]);
  }
  return n.map(e => decodeURI(e));
};
var Ky = (e, t) => {
  let n = 10 ** t;
  return Math.round(e * n) / n;
};
var ike = defineExports({
  description: () => oke,
  fn: () => ske,
  name: () => ake
});
var ake = `minifyStyles`;
var oke = `minifies styles and removes unused styles`;
var ske = (e, {
  usage: t,
  ...n
}) => {
  let r = new Map(),
    i = [],
    a = new Set(),
    o = new Set(),
    s = new Set(),
    c = true,
    l = true,
    u = true,
    d = false;
  typeof t == `boolean` ? (c = t, l = t, u = t) : t && (c = t.tags == null || t.tags, l = t.ids == null || t.ids, u = t.classes == null || t.classes, d = t.force != null && t.force);
  let f = false;
  return {
    element: {
      enter: (e, t) => {
        if (Wy(e) && (f = true), a.add(e.name), e.attributes.id != null && o.add(e.attributes.id), e.attributes.class != null) for (let t of e.attributes.class.split(/\s+/)) s.add(t);
        e.name === `style` && e.children.length !== 0 ? r.set(e, t) : e.attributes.style != null && i.push(e);
      }
    },
    root: {
      exit: () => {
        let e = {};
        (!f || d) && (c && (e.tags = Array.from(a)), l && (e.ids = Array.from(o)), u && (e.classes = Array.from(s)));
        for (let [t, i] of r.entries()) if (t.children[0].type === `text` || t.children[0].type === `cdata`) {
          let r = t.children[0].value,
            a = mOe(r, {
              ...n,
              usage: e
            }).css;
          if (a.length === 0) {
            M1(t, i);
            continue;
          }
          r.indexOf(`>`) >= 0 || r.indexOf(`<`) >= 0 ? (t.children[0].type = `cdata`, t.children[0].value = a) : (t.children[0].type = `text`, t.children[0].value = a);
        }
        for (let e of i) {
          let t = e.attributes.style;
          e.attributes.style = hOe(t, {
            ...n
          }).css;
        }
      }
    }
  };
};
var cke = defineExports({
  description: () => uke,
  fn: () => gke,
  name: () => lke
});
var lke = `cleanupIds`;
var uke = `removes unused IDs and minifies used`;
var dke = `abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ`.split(``);
var fke = dke.length - 1;
var pke = (e, t) => {
  for (let n of t) if (e.startsWith(n)) return true;
  return false;
};
var mke = e => {
  if (e == null) return [0];
  e[e.length - 1] += 1;
  for (let t = e.length - 1; t > 0; t--) e[t] > fke && (e[t] = 0, e[t - 1] !== void 0 && e[t - 1]++);
  return e[0] > fke && (e[0] = 0, e.unshift(0)), e;
};
var hke = e => e.map(e => dke[e]).join(``);
var gke = (e, t) => {
  let {
      remove: n = true,
      minify: r = true,
      preserve: i = [],
      preservePrefixes: a = [],
      force: o = false
    } = t,
    s = new Set(Array.isArray(i) ? i : i ? [i] : []),
    c = Array.isArray(a) ? a : a ? [a] : [],
    l = new Map(),
    u = new Map(),
    d = false;
  return {
    element: {
      enter: e => {
        if (!o) {
          if (e.name === `style` && e.children.length !== 0 || Wy(e)) {
            d = true;
            return;
          }
          if (e.name === `svg`) {
            let t = true;
            for (let n of e.children) if (n.type !== `element` || n.name !== `defs`) {
              t = false;
              break;
            }
            if (t) return a1;
          }
        }
        for (let [t, n] of Object.entries(e.attributes)) if (t === `id`) {
          let t = n;
          l.has(t) ? delete e.attributes.id : l.set(t, e);
        } else {
          let r = rke(t, n);
          for (let n of r) {
            let r = u.get(n);
            r ?? (r = [], u.set(n, r)), r.push({
              element: e,
              name: t
            });
          }
        }
      }
    },
    root: {
      exit: () => {
        if (d) return;
        let e = e => s.has(e) || pke(e, c),
          t = null;
        for (let [n, i] of u) {
          let a = l.get(n);
          if (a != null) {
            if (r && e(n) === false) {
              let r;
              do t = mke(t), r = hke(t); while (e(r) || u.has(r) && l.get(r) == null);
              a.attributes.id = r;
              for (let {
                element: e,
                name: t
              } of i) {
                let i = e.attributes[t];
                i.includes(`#`) ? e.attributes[t] = i.replace(`#${encodeURI(n)}`, `#${r}`).replace(`#${n}`, `#${r}`) : e.attributes[t] = i.replace(`${n}.`, `${r}.`);
              }
            }
            l.delete(n);
          }
        }
        if (n) for (let [t, n] of l) e(t) === false && delete n.attributes.id;
      }
    }
  };
};
var _ke = defineExports({
  description: () => yke,
  fn: () => bke,
  name: () => vke
});
var vke = `removeUselessDefs`;
var yke = `removes elements in <defs> without id`;
var bke = () => ({
  element: {
    enter: (e, t) => {
      if (e.name === `defs` || N1.nonRendering.has(e.name) && e.attributes.id == null) {
        let n = [];
        xke(e, n), n.length === 0 && M1(e, t), e.children = n;
      }
    }
  }
});
var xke = (e, t) => {
  for (let n of e.children) n.type === `element` && (n.attributes.id != null || n.name === `style` ? t.push(n) : xke(n, t));
};
var Ske = defineExports({
  description: () => wke,
  fn: () => Dke,
  name: () => Cke
});
var Cke = `cleanupNumericValues`;
var wke = `rounds numeric values to the fixed precision, removes default "px" units`;
var Tke = /^([-+]?\d*\.?\d+([eE][-+]?\d+)?)(px|pt|pc|mm|cm|m|in|ft|em|ex|%)?$/;
var Eke = {
  cm: 96 / 2.54,
  mm: 96 / 25.4,
  in: 96,
  pt: 4 / 3,
  pc: 16,
  px: 1
};
var Dke = (e, t) => {
  let {
    floatPrecision: n = 3,
    leadingZero: r = true,
    defaultPx: i = true,
    convertToPx: a = true
  } = t;
  return {
    element: {
      enter: e => {
        if (e.attributes.viewBox != null) {
          let t = e.attributes.viewBox.trim().split(/(?:\s,?|,)\s*/g);
          e.attributes.viewBox = t.map(e => {
            let t = Number(e);
            return Number.isNaN(t) ? e : Number(t.toFixed(n));
          }).join(` `);
        }
        for (let [t, o] of Object.entries(e.attributes)) {
          if (t === `version`) continue;
          let s = Tke.exec(o);
          if (s) {
            let o = Number(Number(s[1]).toFixed(n)),
              c = s[3] || ``;
            if (a && c !== `` && c in Eke) {
              let e = Number((Eke[c] * Number(s[1])).toFixed(n));
              e.toString().length < s[0].length && (o = e, c = `px`);
            }
            let l;
            l = r ? Uy(o) : o.toString(), i && c === `px` && (c = ``), e.attributes[t] = l + c;
          }
        }
      }
    }
  };
};
var Oke = defineExports({
  description: () => Ake,
  fn: () => Ike,
  name: () => kke
});
var kke = `convertColors`;
var Ake = `converts colors: rgb() to #rrggbb and #rrggbb to #rgb`;
var jke = `([+-]?(?:\\d*\\.\\d+|\\d+\\.?)%?)`;
var Mke = `(?:\\s*,\\s*|\\s+)`;
var Nke = RegExp(`^rgb\\(\\s*` + jke + Mke + jke + Mke + jke + `\\s*\\)$`);
var Pke = /^#(([a-fA-F0-9])\2){3}$/;
var Fke = ([e, t, n]) => `#` + ((256 + e << 8 | t) << 8 | n).toString(16).slice(1).toUpperCase();
var Ike = (e, t) => {
  let {
      currentColor: n = false,
      names2hex: r = true,
      rgb2hex: i = true,
      convertCase: a = `lower`,
      shorthex: o = true,
      shortname: s = true
    } = t,
    c = 0;
  return {
    element: {
      enter: e => {
        e.name === `mask` && c++;
        for (let [t, l] of Object.entries(e.attributes)) if (jme.has(t)) {
          let u = l;
          if (n && c === 0) {
            let e;
            e = typeof n == `string` ? u === n : n instanceof RegExp ? n.exec(u) != null : u !== `none`, e && (u = `currentColor`);
          }
          if (r) {
            let e = u.toLowerCase();
            kme[e] != null && (u = kme[e]);
          }
          if (i) {
            let e = u.match(Nke);
            e != null && (u = Fke(e.slice(1, 4).map(e => {
              let t;
              return t = e.indexOf(`%`) > -1 ? Math.round(parseFloat(e) * 2.55) : Number(e), Math.max(0, Math.min(t, 255));
            })));
          }
          if (a && !Gy(u) && u !== `currentColor` && (a === `lower` ? u = u.toLowerCase() : a === `upper` && (u = u.toUpperCase())), o) {
            let e = Pke.exec(u);
            e != null && (u = `#` + e[0][1] + e[0][3] + e[0][5]);
          }
          if (s) {
            let e = u.toLowerCase();
            Ame[e] != null && (u = Ame[e]);
          }
          e.attributes[t] = u;
        }
      },
      exit: e => {
        e.name === `mask` && c--;
      }
    }
  };
};
var Lke = defineExports({
  description: () => zke,
  fn: () => Uke,
  name: () => Rke
});
var Rke = `removeUnknownsAndDefaults`;
var zke = `removes unknown elements content and attributes, removes attrs with default values`;
var Bke = new Map();
var Vke = new Map();
var Hke = new Map();
for (let [e, t] of Object.entries(Eme)) {
  let n = new Set();
  if (t.content) for (let e of t.content) n.add(e);
  if (t.contentGroups) for (let e of t.contentGroups) {
    let t = N1[e];
    if (t) for (let e of t) n.add(e);
  }
  let r = new Set();
  if (t.attrs) for (let e of t.attrs) r.add(e);
  let i = new Map();
  if (t.defaults) for (let [e, n] of Object.entries(t.defaults)) i.set(e, n);
  for (let e of t.attrsGroups) {
    let t = P1[e];
    if (t) for (let e of t) r.add(e);
    let n = wme[e];
    if (n) for (let [e, t] of Object.entries(n)) i.set(e, t);
  }
  Bke.set(e, n), Vke.set(e, r), Hke.set(e, i);
}
var Uke = (e, t) => {
  let {
      unknownContent: n = true,
      unknownAttrs: r = true,
      defaultAttrs: i = true,
      defaultMarkupDeclarations: a = true,
      uselessOverrides: o = true,
      keepDataAttrs: s = true,
      keepAriaAttrs: c = true,
      keepRoleAttr: l = false
    } = t,
    u = zy(e);
  return {
    instruction: {
      enter: e => {
        a && (e.value = e.value.replace(/\s*standalone\s*=\s*(["'])no\1/, ``));
      }
    },
    element: {
      enter: (e, t) => {
        if (e.name.includes(`:`)) return;
        if (e.name === `foreignObject`) return a1;
        if (n && t.type === `element`) {
          let n = Bke.get(t.name);
          if (n == null || n.size === 0) {
            if (Bke.get(e.name) == null) {
              M1(e, t);
              return;
            }
          } else if (n.has(e.name) === false) {
            M1(e, t);
            return;
          }
        }
        let a = Vke.get(e.name),
          d = Hke.get(e.name),
          f = t.type === `element` ? By(u, t) : null;
        for (let [t, n] of Object.entries(e.attributes)) if (!(s && t.startsWith(`data-`)) && !(c && t.startsWith(`aria-`)) && !(l && t === `role`) && t !== `xmlns`) {
          if (t.includes(`:`)) {
            let [e] = t.split(`:`);
            if (e !== `xml` && e !== `xlink`) continue;
          }
          if (r && a && a.has(t) === false && delete e.attributes[t], i && e.attributes.id == null && d && d.get(t) === n && f?.[t] == null && !u.rules.some(e => Vy(e.selector, t)) && delete e.attributes[t], o && e.attributes.id == null) {
            let r = f?.[t];
            Ome.has(t) === false && r != null && r.type === `static` && r.value === n && delete e.attributes[t];
          }
        }
      }
    }
  };
};
var Wke = defineExports({
  description: () => Kke,
  fn: () => qke,
  name: () => Gke
});
var Gke = `removeNonInheritableGroupAttrs`;
var Kke = `removes non-inheritable group's presentational attributes`;
var qke = () => ({
  element: {
    enter: e => {
      if (e.name === `g`) for (let t of Object.keys(e.attributes)) P1.presentation.has(t) && !I1.has(t) && !Ome.has(t) && delete e.attributes[t];
    }
  }
});
var Jke = defineExports({
  description: () => Xke,
  fn: () => Zke,
  name: () => Yke
});
var Yke = `removeUselessStrokeAndFill`;
var Xke = `removes useless stroke and fill attributes`;
var Zke = (e, t) => {
  let {
      stroke: n = true,
      fill: r = true,
      removeNone: i = false
    } = t,
    a = false;
  if (o1(e, {
    element: {
      enter: e => {
        (e.name === `style` || Wy(e)) && (a = true);
      }
    }
  }), a) return null;
  let o = zy(e);
  return {
    element: {
      enter: (e, t) => {
        if (e.attributes.id != null) return a1;
        if (!N1.shape.has(e.name)) return;
        let a = By(o, e),
          s = a.stroke,
          c = a[`stroke-opacity`],
          l = a[`stroke-width`],
          u = a[`marker-end`],
          d = a.fill,
          f = a[`fill-opacity`],
          p = t.type === `element` ? By(o, t) : null,
          m = p == null ? null : p.stroke;
        if (n && (s == null || s.type === `static` && s.value == `none` || c != null && c.type === `static` && c.value === `0` || l != null && l.type === `static` && l.value === `0`) && (l != null && l.type === `static` && l.value === `0` || u == null)) {
          for (let t of Object.keys(e.attributes)) t.startsWith(`stroke`) && delete e.attributes[t];
          m != null && m.type === `static` && m.value !== `none` && (e.attributes.stroke = `none`);
        }
        if (r && (d != null && d.type === `static` && d.value === `none` || f != null && f.type === `static` && f.value === `0`)) {
          for (let t of Object.keys(e.attributes)) t.startsWith(`fill-`) && delete e.attributes[t];
          (d == null || d.type === `static` && d.value !== `none`) && (e.attributes.fill = `none`);
        }
        i && (s == null || e.attributes.stroke === `none`) && (d != null && d.type === `static` && d.value === `none` || e.attributes.fill === `none`) && M1(e, t);
      }
    }
  };
};
var Qke = defineExports({
  description: () => eAe,
  fn: () => nAe,
  name: () => $ke
});
var $ke = `cleanupEnableBackground`;
var eAe = `remove or cleanup enable-background attribute when possible`;
var tAe = /^new\s0\s0\s([-+]?\d*\.?\d+([eE][-+]?\d+)?)\s([-+]?\d*\.?\d+([eE][-+]?\d+)?)$/;
var nAe = e => {
  let t = false;
  return o1(e, {
    element: {
      enter: e => {
        e.name === `filter` && (t = true);
      }
    }
  }), {
    element: {
      enter: e => {
        let n = null,
          r = null;
        if (e.attributes.style != null && (n = ov(e.attributes.style, {
          context: `declarationList`
        }), n.type === `DeclarationList`)) {
          let e = [];
          cv(n, (t, n) => {
            t.type === `Declaration` && t.property === `enable-background` && (e.push(n), r = n);
          });
          for (let t = 0; t < e.length - 1; t++) n.children.remove(e[t]);
        }
        if (!t) {
          delete e.attributes[`enable-background`], n?.type === `DeclarationList` && (r && n.children.remove(r), n.children.isEmpty ? delete e.attributes.style : e.attributes.style = sv(n));
          return;
        }
        let i = e.attributes.width != null && e.attributes.height != null;
        if ((e.name === `svg` || e.name === `mask` || e.name === `pattern`) && i) {
          let t = rAe(e.attributes[`enable-background`], e.name, e.attributes.width, e.attributes.height);
          if (t ? e.attributes[`enable-background`] = t : delete e.attributes[`enable-background`], n?.type === `DeclarationList` && r) {
            let t = rAe(sv(r.data.value), e.name, e.attributes.width, e.attributes.height);
            t ? r.data.value = {
              type: `Raw`,
              value: t
            } : n.children.remove(r);
          }
        }
        n?.type === `DeclarationList` && (n.children.isEmpty ? delete e.attributes.style : e.attributes.style = sv(n));
      }
    }
  };
};
var rAe = (e, t, n, r) => {
  let i = tAe.exec(e);
  return i != null && n === i[1] && r === i[3] ? t === `svg` ? void 0 : `new` : e;
};
var iAe = {
  M: 2,
  m: 2,
  Z: 0,
  z: 0,
  L: 2,
  l: 2,
  H: 1,
  h: 1,
  V: 1,
  v: 1,
  C: 6,
  c: 6,
  S: 4,
  s: 4,
  Q: 4,
  q: 4,
  T: 2,
  t: 2,
  A: 7,
  a: 7
};
var aAe = e => e in iAe;
var oAe = e => e === ` ` || e === `	` || e === `\r` || e === `
`;
var sAe = e => {
  let t = e.codePointAt(0);
  return t != null && 48 <= t && t <= 57;
};
var cAe = (e, t) => {
  let n = t,
    r = ``,
    i = `none`;
  for (; n < e.length; n += 1) {
    let t = e[n];
    if (t === `+` || t === `-`) {
      if (i === `none`) {
        i = `sign`, r += t;
        continue;
      }
      if (i === `e`) {
        i = `exponent_sign`, r += t;
        continue;
      }
    }
    if (sAe(t)) {
      if (i === `none` || i === `sign` || i === `whole`) {
        i = `whole`, r += t;
        continue;
      }
      if (i === `decimal_point` || i === `decimal`) {
        i = `decimal`, r += t;
        continue;
      }
      if (i === `e` || i === `exponent_sign` || i === `exponent`) {
        i = `exponent`, r += t;
        continue;
      }
    }
    if (t === `.` && (i === `none` || i === `sign` || i === `whole`)) i = `decimal_point`, r += t;else if ((t === `E` || t == `e`) && (i === `whole` || i === `decimal_point` || i === `decimal`)) i = `e`, r += t;else break;
  }
  let a = Number.parseFloat(r);
  return Number.isNaN(a) ? [t, null] : [n - 1, a];
};
var lAe = e => {
  let t = [],
    n = null,
    r = [],
    i = 0,
    a = false,
    o = false;
  for (let s = 0; s < e.length; s += 1) {
    let c = e.charAt(s);
    if (oAe(c)) continue;
    if (a && c === `,`) {
      if (o) break;
      o = true;
      continue;
    }
    if (aAe(c)) {
      if (o) return t;
      if (n == null) {
        if (c !== `M` && c !== `m`) return t;
      } else if (r.length !== 0) return t;
      n = c, r = [], i = iAe[n], a = false, i === 0 && t.push({
        command: n,
        args: r
      });
      continue;
    }
    if (n == null) return t;
    let l = s,
      u = null;
    if (n === `A` || n === `a`) {
      let t = r.length;
      (t === 0 || t === 1) && c !== `+` && c !== `-` && ([l, u] = cAe(e, s)), (t === 2 || t === 5 || t === 6) && ([l, u] = cAe(e, s)), (t === 3 || t === 4) && (c === `0` && (u = 0), c === `1` && (u = 1));
    } else [l, u] = cAe(e, s);
    if (u == null) return t;
    r.push(u), a = true, o = false, s = l, r.length === i && (t.push({
      command: n,
      args: r
    }), n === `M` && (n = `L`), n === `m` && (n = `l`), r = []);
  }
  return t;
};
var uAe = (e, t) => (t != null && (e = Ky(e, t)), {
  roundedStr: Uy(e),
  rounded: e
});
var qy = (e, t, n, r) => {
  let i = ``,
    a;
  for (let o = 0; o < t.length; o++) {
    let {
      roundedStr: s,
      rounded: c
    } = uAe(t[o], n);
    r && (e === `A` || e === `a`) && (o % 7 == 4 || o % 7 == 5) || o === 0 || c < 0 || !Number.isInteger(a) && !sAe(s[0]) ? i += s : i += ` ${s}`, a = c;
  }
  return i;
};
var Jy = ({
  pathData: e,
  precision: t,
  disableSpaceAfterFlags: n
}) => {
  if (e.length === 1) {
    let {
      command: r,
      args: i
    } = e[0];
    return r + qy(r, i, t, n);
  }
  let r = ``,
    i = {
      ...e[0]
    };
  e[1].command === `L` ? i.command = `M` : e[1].command === `l` && (i.command = `m`);
  for (let a = 1; a < e.length; a++) {
    let {
      command: o,
      args: s
    } = e[a];
    i.command === o && i.command !== `M` && i.command !== `m` || i.command === `M` && o === `L` || i.command === `m` && o === `l` ? (i.args = [...i.args, ...s], a === e.length - 1 && (r += i.command + qy(i.command, i.args, t, n))) : (r += i.command + qy(i.command, i.args, t, n), a === e.length - 1 ? r += o + qy(o, s, t, n) : i = {
      command: o,
      args: s
    });
  }
  return r;
};
var dAe = defineExports({
  description: () => mAe,
  fn: () => hAe,
  name: () => pAe
});
var fAe = N1.nonRendering;
var pAe = `removeHiddenElems`;
var mAe = `removes hidden elements (zero sized, with absent attributes)`;
var hAe = (e, t) => {
  let {
      isHidden: n = true,
      displayNone: r = true,
      opacity0: i = true,
      circleR0: a = true,
      ellipseRX0: o = true,
      ellipseRY0: s = true,
      rectWidth0: c = true,
      rectHeight0: l = true,
      patternWidth0: u = true,
      patternHeight0: d = true,
      imageWidth0: f = true,
      imageHeight0: p = true,
      pathEmptyD: m = true,
      polylineEmptyPoints: h = true,
      polygonEmptyPoints: g = true
    } = t,
    _ = zy(e),
    v = new Map(),
    y = new Set(),
    b = new Map(),
    x = new Set(),
    S = new Map(),
    C = false;
  function w(e) {
    if (x.has(e.attributes.id)) return false;
    for (let t of e.children) if (t.type === `element` && !w(t)) return false;
    return true;
  }
  function T(e, t) {
    e.type === `element` && e.attributes.id != null && t.type === `element` && t.name === `defs` && y.add(e.attributes.id), M1(e, t);
  }
  return o1(e, {
    element: {
      enter: (e, t) => {
        if (fAe.has(e.name)) return v.set(e, t), a1;
        let n = By(_, e);
        if (i && n.opacity && n.opacity.type === `static` && n.opacity.value === `0`) {
          if (e.name === `path`) return v.set(e, t), a1;
          T(e, t);
        }
      }
    }
  }), {
    element: {
      enter: (e, t) => {
        if (e.name === `style` && e.children.length !== 0 || Wy(e)) {
          C = true;
          return;
        }
        if (e.name === `defs` && b.set(e, t), e.name === `use`) for (let n of Object.keys(e.attributes)) {
          if (n !== `href` && !n.endsWith(`:href`)) continue;
          let r = e.attributes[n].slice(1),
            i = S.get(r);
          i || (i = [], S.set(r, i)), i.push({
            node: e,
            parentNode: t
          });
        }
        if (a && e.name === `circle` && e.children.length === 0 && e.attributes.r === `0` || o && e.name === `ellipse` && e.children.length === 0 && e.attributes.rx === `0` || s && e.name === `ellipse` && e.children.length === 0 && e.attributes.ry === `0` || c && e.name === `rect` && e.children.length === 0 && e.attributes.width === `0` || l && c && e.name === `rect` && e.children.length === 0 && e.attributes.height === `0` || u && e.name === `pattern` && e.attributes.width === `0` || d && e.name === `pattern` && e.attributes.height === `0` || f && e.name === `image` && e.attributes.width === `0` || p && e.name === `image` && e.attributes.height === `0` || h && e.name === `polyline` && e.attributes.points == null || g && e.name === `polygon` && e.attributes.points == null) {
          T(e, t);
          return;
        }
        let i = By(_, e);
        if (n && i.visibility && i.visibility.type === `static` && i.visibility.value === `hidden` && sme(e, `[visibility=visible]`) == null) T(e, t);else if (r && i.display && i.display.type === `static` && i.display.value === `none` && e.name !== `marker`) T(e, t);else {
          if (m && e.name === `path`) {
            if (e.attributes.d == null) {
              T(e, t);
              return;
            }
            let n = lAe(e.attributes.d);
            if (n.length === 0 || n.length === 1 && i[`marker-start`] == null && i[`marker-end`] == null) {
              T(e, t);
              return;
            }
          }
          for (let [t, n] of Object.entries(e.attributes)) {
            let e = rke(t, n);
            for (let t of e) x.add(t);
          }
        }
      }
    },
    root: {
      exit: () => {
        for (let e of y) {
          let t = S.get(e);
          if (t) for (let {
            node: e,
            parentNode: n
          } of t) M1(e, n);
        }
        if (!C) for (let [e, t] of v.entries()) w(e) && M1(e, t);
        for (let [e, t] of b.entries()) e.children.length === 0 && M1(e, t);
      }
    }
  };
};

export { By, Gy, Hy, IOe, Jke, Jy, Ky, Lke, MOe, OOe, Oke, Qke, SOe, Ske, UOe, Uy, Wke, _ke, cke, cv, dAe, ike, lAe, ov, qOe, rke, sv, tke, zy };
