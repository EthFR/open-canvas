import { CAn, Dh, Qkn, React, SAn, Xkn, bAn, cAn, dAn, iW, jsxRuntime, nAn, nW, oW, rAn, rW, sW, tW, yAn } from "../runtime.js";

var wAn = class {
  constructor(e, {
    location: t = iW.location,
    threshold: n = iW.threshold,
    distance: r = iW.distance,
    includeMatches: i = iW.includeMatches,
    findAllMatches: a = iW.findAllMatches,
    minMatchCharLength: o = iW.minMatchCharLength,
    isCaseSensitive: s = iW.isCaseSensitive,
    ignoreDiacritics: c = iW.ignoreDiacritics,
    ignoreLocation: l = iW.ignoreLocation
  } = {}) {
    if (this.options = {
      location: t,
      threshold: n,
      distance: r,
      includeMatches: i,
      findAllMatches: a,
      minMatchCharLength: o,
      isCaseSensitive: s,
      ignoreDiacritics: c,
      ignoreLocation: l
    }, e = s ? e : e.toLowerCase(), e = c ? sW(e) : e, this.pattern = e, this.chunks = [], !this.pattern.length) return;
    let u = (e, t) => {
        this.chunks.push({
          pattern: e,
          alphabet: CAn(e),
          startIndex: t
        });
      },
      d = this.pattern.length;
    if (d > oW) {
      let e = 0,
        t = d % oW,
        n = d - t;
      for (; e < n;) u(this.pattern.substr(e, oW), e), e += oW;
      if (t) {
        let e = d - oW;
        u(this.pattern.substr(e), e);
      }
    } else u(this.pattern, 0);
  }
  searchIn(e) {
    let {
      isCaseSensitive: t,
      ignoreDiacritics: n,
      includeMatches: r
    } = this.options;
    if (e = t ? e : e.toLowerCase(), e = n ? sW(e) : e, this.pattern === e) {
      let t = {
        isMatch: true,
        score: 0
      };
      return r && (t.indices = [[0, e.length - 1]]), t;
    }
    let {
        location: i,
        distance: a,
        threshold: o,
        findAllMatches: s,
        minMatchCharLength: c,
        ignoreLocation: l
      } = this.options,
      u = [],
      d = 0,
      f = false;
    this.chunks.forEach(({
      pattern: t,
      alphabet: n,
      startIndex: p
    }) => {
      let {
        isMatch: m,
        score: h,
        indices: g
      } = SAn(e, t, n, {
        location: i + p,
        distance: a,
        threshold: o,
        findAllMatches: s,
        minMatchCharLength: c,
        includeMatches: r,
        ignoreLocation: l
      });
      m && (f = true), d += h, m && g && (u = [...u, ...g]);
    });
    let p = {
      isMatch: f,
      score: f ? d / this.chunks.length : 1
    };
    return f && r && (p.indices = u), p;
  }
};
var cW = class {
  constructor(e) {
    this.pattern = e;
  }
  static isMultiMatch(e) {
    return TAn(e, this.multiRegex);
  }
  static isSingleMatch(e) {
    return TAn(e, this.singleRegex);
  }
  search() {}
};
function TAn(e, t) {
  let n = e.match(t);
  return n ? n[1] : null;
}

var EAn = class extends cW {
  constructor(e) {
    super(e);
  }
  static get type() {
    return `exact`;
  }
  static get multiRegex() {
    return /^="(.*)"$/;
  }
  static get singleRegex() {
    return /^=(.*)$/;
  }
  search(e) {
    let t = e === this.pattern;
    return {
      isMatch: t,
      score: +!t,
      indices: [0, this.pattern.length - 1]
    };
  }
};
var DAn = class extends cW {
  constructor(e) {
    super(e);
  }
  static get type() {
    return `inverse-exact`;
  }
  static get multiRegex() {
    return /^!"(.*)"$/;
  }
  static get singleRegex() {
    return /^!(.*)$/;
  }
  search(e) {
    let t = e.indexOf(this.pattern) === -1;
    return {
      isMatch: t,
      score: +!t,
      indices: [0, e.length - 1]
    };
  }
};
var OAn = class extends cW {
  constructor(e) {
    super(e);
  }
  static get type() {
    return `prefix-exact`;
  }
  static get multiRegex() {
    return /^\^"(.*)"$/;
  }
  static get singleRegex() {
    return /^\^(.*)$/;
  }
  search(e) {
    let t = e.startsWith(this.pattern);
    return {
      isMatch: t,
      score: +!t,
      indices: [0, this.pattern.length - 1]
    };
  }
};
var kAn = class extends cW {
  constructor(e) {
    super(e);
  }
  static get type() {
    return `inverse-prefix-exact`;
  }
  static get multiRegex() {
    return /^!\^"(.*)"$/;
  }
  static get singleRegex() {
    return /^!\^(.*)$/;
  }
  search(e) {
    let t = !e.startsWith(this.pattern);
    return {
      isMatch: t,
      score: +!t,
      indices: [0, e.length - 1]
    };
  }
};
var AAn = class extends cW {
  constructor(e) {
    super(e);
  }
  static get type() {
    return `suffix-exact`;
  }
  static get multiRegex() {
    return /^"(.*)"\$$/;
  }
  static get singleRegex() {
    return /^(.*)\$$/;
  }
  search(e) {
    let t = e.endsWith(this.pattern);
    return {
      isMatch: t,
      score: +!t,
      indices: [e.length - this.pattern.length, e.length - 1]
    };
  }
};
var jAn = class extends cW {
  constructor(e) {
    super(e);
  }
  static get type() {
    return `inverse-suffix-exact`;
  }
  static get multiRegex() {
    return /^!"(.*)"\$$/;
  }
  static get singleRegex() {
    return /^!(.*)\$$/;
  }
  search(e) {
    let t = !e.endsWith(this.pattern);
    return {
      isMatch: t,
      score: +!t,
      indices: [0, e.length - 1]
    };
  }
};
var MAn = class extends cW {
  constructor(e, {
    location: t = iW.location,
    threshold: n = iW.threshold,
    distance: r = iW.distance,
    includeMatches: i = iW.includeMatches,
    findAllMatches: a = iW.findAllMatches,
    minMatchCharLength: o = iW.minMatchCharLength,
    isCaseSensitive: s = iW.isCaseSensitive,
    ignoreDiacritics: c = iW.ignoreDiacritics,
    ignoreLocation: l = iW.ignoreLocation
  } = {}) {
    super(e), this._bitapSearch = new wAn(e, {
      location: t,
      threshold: n,
      distance: r,
      includeMatches: i,
      findAllMatches: a,
      minMatchCharLength: o,
      isCaseSensitive: s,
      ignoreDiacritics: c,
      ignoreLocation: l
    });
  }
  static get type() {
    return `fuzzy`;
  }
  static get multiRegex() {
    return /^"(.*)"$/;
  }
  static get singleRegex() {
    return /^(.*)$/;
  }
  search(e) {
    return this._bitapSearch.searchIn(e);
  }
};
var NAn = class extends cW {
  constructor(e) {
    super(e);
  }
  static get type() {
    return `include`;
  }
  static get multiRegex() {
    return /^'"(.*)"$/;
  }
  static get singleRegex() {
    return /^'(.*)$/;
  }
  search(e) {
    let t = 0,
      n,
      r = [],
      i = this.pattern.length;
    for (; (n = e.indexOf(this.pattern, t)) > -1;) t = n + i, r.push([n, t - 1]);
    let a = !!r.length;
    return {
      isMatch: a,
      score: +!a,
      indices: r
    };
  }
};
var PAn = [EAn, NAn, OAn, kAn, jAn, AAn, DAn, MAn];
var FAn = PAn.length;
var IAn = / +(?=(?:[^\"]*\"[^\"]*\")*[^\"]*$)/;
var LAn = `|`;
function RAn(e, t = {}) {
  return e.split(LAn).map(e => {
    let n = e.trim().split(IAn).filter(e => e && !!e.trim()),
      r = [];
    for (let e = 0, i = n.length; e < i; e += 1) {
      let i = n[e],
        a = false,
        o = -1;
      for (; !a && ++o < FAn;) {
        let e = PAn[o],
          n = e.isMultiMatch(i);
        n && (r.push(new e(n, t)), a = true);
      }
      if (!a) for (o = -1; ++o < FAn;) {
        let e = PAn[o],
          n = e.isSingleMatch(i);
        if (n) {
          r.push(new e(n, t));
          break;
        }
      }
    }
    return r;
  });
}

var zAn = new Set([MAn.type, NAn.type]);
var BAn = class {
  constructor(e, {
    isCaseSensitive: t = iW.isCaseSensitive,
    ignoreDiacritics: n = iW.ignoreDiacritics,
    includeMatches: r = iW.includeMatches,
    minMatchCharLength: i = iW.minMatchCharLength,
    ignoreLocation: a = iW.ignoreLocation,
    findAllMatches: o = iW.findAllMatches,
    location: s = iW.location,
    threshold: c = iW.threshold,
    distance: l = iW.distance
  } = {}) {
    this.query = null, this.options = {
      isCaseSensitive: t,
      ignoreDiacritics: n,
      includeMatches: r,
      minMatchCharLength: i,
      findAllMatches: o,
      ignoreLocation: a,
      location: s,
      threshold: c,
      distance: l
    }, e = t ? e : e.toLowerCase(), e = n ? sW(e) : e, this.pattern = e, this.query = RAn(this.pattern, this.options);
  }
  static condition(e, t) {
    return t.useExtendedSearch;
  }
  searchIn(e) {
    let t = this.query;
    if (!t) return {
      isMatch: false,
      score: 1
    };
    let {
      includeMatches: n,
      isCaseSensitive: r,
      ignoreDiacritics: i
    } = this.options;
    e = r ? e : e.toLowerCase(), e = i ? sW(e) : e;
    let a = 0,
      o = [],
      s = 0;
    for (let r = 0, i = t.length; r < i; r += 1) {
      let i = t[r];
      o.length = 0, a = 0;
      for (let t = 0, r = i.length; t < r; t += 1) {
        let r = i[t],
          {
            isMatch: c,
            indices: l,
            score: u
          } = r.search(e);
        if (c) {
          if (a += 1, s += u, n) {
            let e = r.constructor.type;
            zAn.has(e) ? o = [...o, ...l] : o.push(l);
          }
        } else {
          s = 0, a = 0, o.length = 0;
          break;
        }
      }
      if (a) {
        let e = {
          isMatch: true,
          score: s / a
        };
        return n && (e.indices = o), e;
      }
    }
    return {
      isMatch: false,
      score: 1
    };
  }
};
var VAn = [];
function HAn(...e) {
  VAn.push(...e);
}

function UAn(e, t) {
  for (let n = 0, r = VAn.length; n < r; n += 1) {
    let r = VAn[n];
    if (r.condition(e, t)) return new r(e, t);
  }
  return new wAn(e, t);
}

var lW = {
  AND: `$and`,
  OR: `$or`
};
var WAn = {
  PATH: `$path`,
  PATTERN: `$val`
};
var GAn = e => !!(e[lW.AND] || e[lW.OR]);
var KAn = e => !!e[WAn.PATH];
var qAn = e => !tW(e) && Qkn(e) && !GAn(e);
var JAn = e => ({
  [lW.AND]: Object.keys(e).map(t => ({
    [t]: e[t]
  }))
});
function YAn(e, t, {
  auto: n = true
} = {}) {
  let r = e => {
    let i = Object.keys(e),
      a = KAn(e);
    if (!a && i.length > 1 && !GAn(e)) return r(JAn(e));
    if (qAn(e)) {
      let r = a ? e[WAn.PATH] : i[0],
        o = a ? e[WAn.PATTERN] : e[r];
      if (!nW(o)) throw Error(rAn(r));
      let s = {
        keyId: dAn(r),
        pattern: o
      };
      return n && (s.searcher = UAn(o, t)), s;
    }
    let o = {
      children: [],
      operator: i[0]
    };
    return i.forEach(t => {
      let n = e[t];
      tW(n) && n.forEach(e => {
        o.children.push(r(e));
      });
    }), o;
  };
  return GAn(e) || (e = JAn(e)), r(e);
}

function XAn(e, {
  ignoreFieldNorm: t = iW.ignoreFieldNorm
}) {
  e.forEach(e => {
    let n = 1;
    e.matches.forEach(({
      key: e,
      norm: r,
      score: i
    }) => {
      let a = e ? e.weight : null;
      n *= (i === 0 && a ? 2 ** -52 : i) ** +((a || 1) * (t ? 1 : r));
    }), e.score = n;
  });
}

function ZAn(e, t) {
  let n = e.matches;
  t.matches = [], rW(n) && n.forEach(e => {
    if (!rW(e.indices) || !e.indices.length) return;
    let {
        indices: n,
        value: r
      } = e,
      i = {
        indices: n,
        value: r
      };
    e.key && (i.key = e.key.src), e.idx > -1 && (i.refIndex = e.idx), t.matches.push(i);
  });
}

function QAn(e, t) {
  t.score = e.score;
}

function $An(e, t, {
  includeMatches: n = iW.includeMatches,
  includeScore: r = iW.includeScore
} = {}) {
  let i = [];
  return n && i.push(ZAn), r && i.push(QAn), e.map(e => {
    let {
        idx: n
      } = e,
      r = {
        item: t[n],
        refIndex: n
      };
    return i.length && i.forEach(t => {
      t(e, r);
    }), r;
  });
}

var uW = class {
  constructor(e, t = {}, n) {
    this.options = {
      ...iW,
      ...t
    }, this.options.useExtendedSearch, this._keyStore = new cAn(this.options.keys), this.setCollection(e, n);
  }
  setCollection(e, t) {
    if (this._docs = e, t && !(t instanceof yAn)) throw Error(nAn);
    this._myIndex = t || bAn(this.options.keys, this._docs, {
      getFn: this.options.getFn,
      fieldNormWeight: this.options.fieldNormWeight
    });
  }
  add(e) {
    rW(e) && (this._docs.push(e), this._myIndex.add(e));
  }
  remove(e = () => false) {
    let t = [];
    for (let n = 0, r = this._docs.length; n < r; n += 1) {
      let i = this._docs[n];
      e(i, n) && (this.removeAt(n), --n, --r, t.push(i));
    }
    return t;
  }
  removeAt(e) {
    this._docs.splice(e, 1), this._myIndex.removeAt(e);
  }
  getIndex() {
    return this._myIndex;
  }
  search(e, {
    limit: t = -1
  } = {}) {
    let {
        includeMatches: n,
        includeScore: r,
        shouldSort: i,
        sortFn: a,
        ignoreFieldNorm: o
      } = this.options,
      s = nW(e) ? nW(this._docs[0]) ? this._searchStringList(e) : this._searchObjectList(e) : this._searchLogical(e);
    return XAn(s, {
      ignoreFieldNorm: o
    }), i && s.sort(a), Xkn(t) && t > -1 && (s = s.slice(0, t)), $An(s, this._docs, {
      includeMatches: n,
      includeScore: r
    });
  }
  _searchStringList(e) {
    let t = UAn(e, this.options),
      {
        records: n
      } = this._myIndex,
      r = [];
    return n.forEach(({
      v: e,
      i: n,
      n: i
    }) => {
      if (!rW(e)) return;
      let {
        isMatch: a,
        score: o,
        indices: s
      } = t.searchIn(e);
      a && r.push({
        item: e,
        idx: n,
        matches: [{
          score: o,
          value: e,
          norm: i,
          indices: s
        }]
      });
    }), r;
  }
  _searchLogical(e) {
    let t = YAn(e, this.options),
      n = (e, t, r) => {
        if (!e.children) {
          let {
              keyId: n,
              searcher: i
            } = e,
            a = this._findMatches({
              key: this._keyStore.get(n),
              value: this._myIndex.getValueForItemAtKeyId(t, n),
              searcher: i
            });
          return a && a.length ? [{
            idx: r,
            item: t,
            matches: a
          }] : [];
        }
        let i = [];
        for (let a = 0, o = e.children.length; a < o; a += 1) {
          let o = e.children[a],
            s = n(o, t, r);
          if (s.length) i.push(...s);else if (e.operator === lW.AND) return [];
        }
        return i;
      },
      r = this._myIndex.records,
      i = {},
      a = [];
    return r.forEach(({
      $: e,
      i: r
    }) => {
      if (rW(e)) {
        let o = n(t, e, r);
        o.length && (i[r] || (i[r] = {
          idx: r,
          item: e,
          matches: []
        }, a.push(i[r])), o.forEach(({
          matches: e
        }) => {
          i[r].matches.push(...e);
        }));
      }
    }), a;
  }
  _searchObjectList(e) {
    let t = UAn(e, this.options),
      {
        keys: n,
        records: r
      } = this._myIndex,
      i = [];
    return r.forEach(({
      $: e,
      i: r
    }) => {
      if (!rW(e)) return;
      let a = [];
      n.forEach((n, r) => {
        a.push(...this._findMatches({
          key: n,
          value: e[r],
          searcher: t
        }));
      }), a.length && i.push({
        idx: r,
        item: e,
        matches: a
      });
    }), i;
  }
  _findMatches({
    key: e,
    value: t,
    searcher: n
  }) {
    if (!rW(t)) return [];
    let r = [];
    if (tW(t)) t.forEach(({
      v: t,
      i,
      n: a
    }) => {
      if (!rW(t)) return;
      let {
        isMatch: o,
        score: s,
        indices: c
      } = n.searchIn(t);
      o && r.push({
        score: s,
        key: e,
        value: t,
        idx: i,
        norm: a,
        indices: c
      });
    });else {
      let {
          v: i,
          n: a
        } = t,
        {
          isMatch: o,
          score: s,
          indices: c
        } = n.searchIn(i);
      o && r.push({
        score: s,
        key: e,
        value: i,
        norm: a,
        indices: c
      });
    }
    return r;
  }
};
uW.version = `7.1.0`, uW.createIndex = bAn, uW.parseIndex = function (e, {
  getFn: t = iW.getFn,
  fieldNormWeight: n = iW.fieldNormWeight
} = {}) {
  let {
      keys: r,
      records: i
    } = e,
    a = new yAn({
      getFn: t,
      fieldNormWeight: n
    });
  return a.setKeys(r), a.setIndexRecords(i), a;
}, uW.config = iW, uW.parseQuery = YAn, HAn(BAn);
var dW = 0;
var fW = 1;
var pW = 2;
var ejn = 4;
function tjn(e) {
  return () => e;
}

function njn(e) {
  e();
}

function mW(e, t) {
  return n => e(t(n));
}

function rjn(e, t) {
  return () => e(t);
}

function ijn(e, t) {
  return n => e(t, n);
}

function ajn(e) {
  return e !== void 0;
}

function ojn(...e) {
  return () => {
    e.map(njn);
  };
}

function hW() {}

function gW(e, t) {
  return t(e), e;
}

function sjn(e, t) {
  return t(e);
}

function _W(...e) {
  return e;
}

function vW(e, t) {
  return e(fW, t);
}

function yW(e, t) {
  e(dW, t);
}

function cjn(e) {
  e(pW);
}

function bW(e) {
  return e(ejn);
}

function xW(e, t) {
  return vW(e, ijn(t, dW));
}

function SW(e, t) {
  let n = e(fW, e => {
    n(), t(e);
  });
  return n;
}

function ljn(e) {
  let t, n;
  return r => i => {
    t = i, n && clearTimeout(n), n = setTimeout(() => {
      r(t);
    }, e);
  };
}

function ujn(e, t) {
  return e === t;
}

function CW(e = ujn) {
  let t;
  return n => r => {
    e(t, r) || (t = r, n(r));
  };
}

function wW(e) {
  return t => n => {
    e(n) && t(n);
  };
}

function TW(e) {
  return t => mW(t, e);
}

function EW(e) {
  return t => () => {
    t(e);
  };
}

function DW(e, ...t) {
  let n = djn(...t);
  return (t, r) => {
    switch (t) {
      case pW:
        cjn(e);
        return;
      case fW:
        return vW(e, n(r));
    }
  };
}

function OW(e, t) {
  return n => r => {
    n(t = e(t, r));
  };
}

function kW(e) {
  return t => n => {
    e > 0 ? e-- : t(n);
  };
}

function AW(e) {
  let t = null,
    n;
  return r => i => {
    t = i, !n && (n = setTimeout(() => {
      n = void 0, r(t);
    }, e));
  };
}

function jW(...e) {
  let t = Array(e.length),
    n = 0,
    r = null,
    i = 2 ** e.length - 1;
  return e.forEach((e, a) => {
    let o = 2 ** a;
    vW(e, e => {
      let s = n;
      n |= o, t[a] = e, s !== i && n === i && r && (r(), r = null);
    });
  }), e => a => {
    let o = () => {
      e([a].concat(t));
    };
    n === i ? o() : r = o;
  };
}

function djn(...e) {
  return t => e.reduceRight(sjn, t);
}

function fjn(e) {
  let t,
    n,
    r = () => t?.();
  return function (i, a) {
    switch (i) {
      case fW:
        return a ? n === a ? void 0 : (r(), n = a, t = vW(e, a), t) : (r(), hW);
      case pW:
        r(), n = null;
        return;
    }
  };
}

function MW(e) {
  let t = e,
    n = PW();
  return (e, r) => {
    switch (e) {
      case dW:
        t = r;
        break;
      case fW:
        r(t);
        break;
      case ejn:
        return t;
    }
    return n(e, r);
  };
}

function NW(e, t) {
  return gW(MW(t), t => xW(e, t));
}

function PW() {
  let e = [];
  return (t, n) => {
    switch (t) {
      case dW:
        e.slice().forEach(e => {
          e(n);
        });
        return;
      case pW:
        e.splice(0, e.length);
        return;
      case fW:
        return e.push(n), () => {
          let t = e.indexOf(n);
          t > -1 && e.splice(t, 1);
        };
    }
  };
}

function FW(e) {
  return gW(PW(), t => xW(e, t));
}

function IW(e, t = [], {
  singleton: n
} = {
  singleton: true
}) {
  return {
    constructor: e,
    dependencies: t,
    id: pjn(),
    singleton: n
  };
}

var pjn = () => Symbol();
function mjn(e) {
  let t = new Map(),
    n = ({
      constructor: e,
      dependencies: r,
      id: i,
      singleton: a
    }) => {
      if (a && t.has(i)) return t.get(i);
      let o = e(r.map(e => n(e)));
      return a && t.set(i, o), o;
    };
  return n(e);
}

function LW(...e) {
  let t = PW(),
    n = Array(e.length),
    r = 0,
    i = 2 ** e.length - 1;
  return e.forEach((e, a) => {
    let o = 2 ** a;
    vW(e, e => {
      n[a] = e, r |= o, r === i && yW(t, n);
    });
  }), function (e, a) {
    switch (e) {
      case pW:
        cjn(t);
        return;
      case fW:
        return r === i && a(n), vW(t, a);
    }
  };
}

function RW(e, t = ujn) {
  return DW(e, CW(t));
}

function hjn(...e) {
  return function (t, n) {
    switch (t) {
      case pW:
        return;
      case fW:
        return ojn(...e.map(e => vW(e, n)));
    }
  };
}

var zW = (e => (e[e.DEBUG = 0] = `DEBUG`, e[e.INFO = 1] = `INFO`, e[e.WARN = 2] = `WARN`, e[e.ERROR = 3] = `ERROR`, e))(zW || {});
var gjn = {
  0: `debug`,
  3: `error`,
  1: `log`,
  2: `warn`
};
var _jn = () => typeof globalThis > `u` ? window : globalThis;
var BW = IW(() => {
  let e = MW(3);
  return {
    log: MW((t, n, r = 1) => {
      r >= (_jn().VIRTUOSO_LOG_LEVEL ?? bW(e)) && console[gjn[r]](`%creact-virtuoso: %c%s %o`, `color: #0253b3; font-weight: bold`, `color: initial`, t, n);
    }),
    logLevel: e
  };
}, [], {
  singleton: true
});
function VW(e, t, n) {
  return vjn(e, t, n).callbackRef;
}

function vjn(e, t, n) {
  let r = React.useRef(null),
    i = e => {},
    a = React.useMemo(() => typeof ResizeObserver < `u` ? new ResizeObserver(t => {
      let r = () => {
        let n = t[0].target;
        n.offsetParent !== null && e(n);
      };
      n ? r() : requestAnimationFrame(r);
    }) : null, [e, n]);
  return i = e => {
    e && t ? (a?.observe(e), r.current = e) : (r.current && a?.unobserve(r.current), r.current = null);
  }, {
    callbackRef: i,
    ref: r
  };
}

function yjn(e, t, n, r, i, a, o, s, c) {
  return vjn(React.useCallback(n => {
    let c = bjn(n.children, t, s ? `offsetWidth` : `offsetHeight`, i),
      l = n.parentElement;
    for (; !l.dataset.virtuosoScroller;) l = l.parentElement;
    let u = l.lastElementChild.dataset.viewportType === `window`,
      d;
    u && (d = l.ownerDocument.defaultView);
    let f = o ? s ? o.scrollLeft : o.scrollTop : u ? s ? d.scrollX || d.document.documentElement.scrollLeft : d.scrollY || d.document.documentElement.scrollTop : s ? l.scrollLeft : l.scrollTop,
      p = o ? s ? o.scrollWidth : o.scrollHeight : u ? s ? d.document.documentElement.scrollWidth : d.document.documentElement.scrollHeight : s ? l.scrollWidth : l.scrollHeight,
      m = o ? s ? o.offsetWidth : o.offsetHeight : u ? s ? d.innerWidth : d.innerHeight : s ? l.offsetWidth : l.offsetHeight;
    r({
      scrollHeight: p,
      scrollTop: Math.max(f, 0),
      viewportHeight: m
    }), a?.(s ? xjn(`column-gap`, getComputedStyle(n).columnGap, i) : xjn(`row-gap`, getComputedStyle(n).rowGap, i)), c !== null && e(c);
  }, [e, t, i, a, o, r, s]), n, c);
}

function bjn(e, t, n, r) {
  let i = e.length;
  if (i === 0) return null;
  let a = [];
  for (let o = 0; o < i; o++) {
    let i = e.item(o);
    if (i.dataset.index === void 0) continue;
    let s = parseInt(i.dataset.index),
      c = parseFloat(i.dataset.knownSize),
      l = t(i, n);
    if (l === 0 && r(`Zero-sized element, this should not happen`, {
      child: i
    }, zW.ERROR), l === c) continue;
    let u = a[a.length - 1];
    a.length === 0 || u.size !== l || u.endIndex !== s - 1 ? a.push({
      endIndex: s,
      size: l,
      startIndex: s
    }) : a[a.length - 1].endIndex++;
  }
  return a;
}

function xjn(e, t, n) {
  return t !== `normal` && !(t != null && t.endsWith(`px`)) && n(`${e} was not resolved to pixel value correctly`, t, zW.WARN), t === `normal` ? 0 : parseInt(t ?? `0`, 10);
}

function Sjn(e, t, n) {
  let r = React.useRef(null),
    i = React.useCallback(n => {
      if (!(n != null && n.offsetParent)) return;
      let i = n.getBoundingClientRect(),
        a = i.width,
        s,
        c;
      if (t) {
        let e = t.getBoundingClientRect(),
          n = i.top - e.top;
        c = e.height - Math.max(0, n), s = n + t.scrollTop;
      } else {
        let e = o.current.ownerDocument.defaultView;
        c = e.innerHeight - Math.max(0, i.top), s = i.top + e.scrollY;
      }
      r.current = {
        offsetTop: s,
        visibleHeight: c,
        visibleWidth: a
      }, e(r.current);
    }, [e, t]),
    {
      callbackRef: a,
      ref: o
    } = vjn(i, true, n),
    s = React.useCallback(() => {
      i(o.current);
    }, [i, o]);
  return React.useEffect(() => {
    if (t) {
      t.addEventListener(`scroll`, s);
      let e = new ResizeObserver(() => {
        requestAnimationFrame(s);
      });
      return e.observe(t), () => {
        t.removeEventListener(`scroll`, s), e.unobserve(t);
      };
    }
    {
      let e = o.current?.ownerDocument.defaultView;
      return e?.addEventListener(`scroll`, s), e?.addEventListener(`resize`, s), () => {
        e?.removeEventListener(`scroll`, s), e?.removeEventListener(`resize`, s);
      };
    }
  }, [s, t, o]), a;
}

var HW = IW(() => {
  let e = PW(),
    t = PW(),
    n = MW(0),
    r = PW(),
    i = MW(0),
    a = PW(),
    o = PW(),
    s = MW(0),
    c = MW(0),
    l = MW(0),
    u = MW(0),
    d = PW(),
    f = PW(),
    p = MW(false),
    m = MW(false),
    h = MW(false);
  return xW(DW(e, TW(({
    scrollTop: e
  }) => e)), t), xW(DW(e, TW(({
    scrollHeight: e
  }) => e)), o), xW(t, i), {
    deviation: n,
    fixedFooterHeight: l,
    fixedHeaderHeight: c,
    footerHeight: u,
    headerHeight: s,
    horizontalDirection: m,
    scrollBy: f,
    scrollContainerState: e,
    scrollHeight: o,
    scrollingInProgress: p,
    scrollTo: d,
    scrollTop: t,
    skipAnimationFrameInResizeObserver: h,
    smoothScrollTargetReached: r,
    statefulScrollTop: i,
    viewportHeight: a
  };
}, [], {
  singleton: true
});
var UW = {
  lvl: 0
};
function Cjn(e, t) {
  let n = e.length;
  if (n === 0) return [];
  let {
      index: r,
      value: i
    } = t(e[0]),
    a = [];
  for (let o = 1; o < n; o++) {
    let {
      index: n,
      value: s
    } = t(e[o]);
    a.push({
      end: n - 1,
      start: r,
      value: i
    }), r = n, i = s;
  }
  return a.push({
    end: 1 / 0,
    start: r,
    value: i
  }), a;
}

function WW(e) {
  return e === UW;
}

function GW(e, t) {
  if (!WW(e)) return t === e.k ? e.v : t < e.k ? GW(e.l, t) : GW(e.r, t);
}

function KW(e, t, n = `k`) {
  if (WW(e)) return [-1 / 0, void 0];
  if (Number(e[n]) === t) return [e.k, e.v];
  if (Number(e[n]) < t) {
    let r = KW(e.r, t, n);
    return r[0] === -1 / 0 ? [e.k, e.v] : r;
  }
  return KW(e.l, t, n);
}

function qW(e, t, n) {
  return WW(e) ? Ajn(t, n, 1) : t === e.k ? ZW(e, {
    k: t,
    v: n
  }) : t < e.k ? jjn(ZW(e, {
    l: qW(e.l, t, n)
  })) : jjn(ZW(e, {
    r: qW(e.r, t, n)
  }));
}

function JW() {
  return UW;
}

function YW(e, t, n) {
  return WW(e) ? [] : Pjn(Tjn(e, KW(e, t)[0], n));
}

function wjn(e, t) {
  if (WW(e)) return UW;
  let {
    k: n,
    l: r,
    r: i
  } = e;
  if (t === n) {
    if (WW(r)) return i;
    if (WW(i)) return r;
    {
      let [t, n] = kjn(r);
      return Ejn(ZW(e, {
        k: t,
        l: Djn(r),
        v: n
      }));
    }
  }
  return Ejn(t < n ? ZW(e, {
    l: wjn(r, t)
  }) : ZW(e, {
    r: wjn(i, t)
  }));
}

function XW(e) {
  return WW(e) ? [] : [...XW(e.l), {
    k: e.k,
    v: e.v
  }, ...XW(e.r)];
}

function Tjn(e, t, n) {
  if (WW(e)) return [];
  let {
      k: r,
      l: i,
      r: a,
      v: o
    } = e,
    s = [];
  return r > t && (s = s.concat(Tjn(i, t, n))), r >= t && r <= n && s.push({
    k: r,
    v: o
  }), r <= n && (s = s.concat(Tjn(a, t, n))), s;
}

function Ejn(e) {
  let {
    l: t,
    lvl: n,
    r
  } = e;
  if (r.lvl >= n - 1 && t.lvl >= n - 1) return e;
  if (n > r.lvl + 1) {
    if (Ojn(t)) return Mjn(ZW(e, {
      lvl: n - 1
    }));
    if (!WW(t) && !WW(t.r)) return ZW(t.r, {
      l: ZW(t, {
        r: t.r.l
      }),
      lvl: n,
      r: ZW(e, {
        l: t.r.r,
        lvl: n - 1
      })
    });
    throw Error(`Unexpected empty nodes`);
  }
  if (Ojn(e)) return Njn(ZW(e, {
    lvl: n - 1
  }));
  if (!WW(r) && !WW(r.l)) {
    let t = r.l,
      i = Ojn(t) ? r.lvl - 1 : r.lvl;
    return ZW(t, {
      l: ZW(e, {
        lvl: n - 1,
        r: t.l
      }),
      lvl: t.lvl + 1,
      r: Njn(ZW(r, {
        l: t.r,
        lvl: i
      }))
    });
  }
  throw Error(`Unexpected empty nodes`);
}

function ZW(e, t) {
  return Ajn(t.k === void 0 ? e.k : t.k, t.v === void 0 ? e.v : t.v, t.lvl === void 0 ? e.lvl : t.lvl, t.l === void 0 ? e.l : t.l, t.r === void 0 ? e.r : t.r);
}

function Djn(e) {
  return WW(e.r) ? e.l : Ejn(ZW(e, {
    r: Djn(e.r)
  }));
}

function Ojn(e) {
  return WW(e) || e.lvl > e.r.lvl;
}

function kjn(e) {
  return WW(e.r) ? [e.k, e.v] : kjn(e.r);
}

function Ajn(e, t, n, r = UW, i = UW) {
  return {
    k: e,
    l: r,
    lvl: n,
    r: i,
    v: t
  };
}

function jjn(e) {
  return Njn(Mjn(e));
}

function Mjn(e) {
  let {
    l: t
  } = e;
  return !WW(t) && t.lvl === e.lvl ? ZW(t, {
    r: ZW(e, {
      l: t.r
    })
  }) : e;
}

function Njn(e) {
  let {
    lvl: t,
    r: n
  } = e;
  return !WW(n) && !WW(n.r) && n.lvl === t && n.r.lvl === t ? ZW(n, {
    l: ZW(e, {
      r: n.l
    }),
    lvl: t + 1
  }) : e;
}

function Pjn(e) {
  return Cjn(e, ({
    k: e,
    v: t
  }) => ({
    index: e,
    value: t
  }));
}

function Fjn(e, t) {
  return !!(e && e.startIndex === t.startIndex && e.endIndex === t.endIndex);
}

function QW(e, t) {
  return !!(e && e[0] === t[0] && e[1] === t[1]);
}

var Ijn = IW(() => ({
  recalcInProgress: MW(false)
}), [], {
  singleton: true
});
function Ljn(e, t, n) {
  return e[$W(e, t, n)];
}

function $W(e, t, n, r = 0) {
  let i = e.length - 1;
  for (; r <= i;) {
    let a = Math.floor((r + i) / 2),
      o = n(e[a], t);
    if (o === 0) return a;
    if (o === -1) {
      if (i - r < 2) return a - 1;
      i = a - 1;
    } else {
      if (i === r) return a;
      r = a + 1;
    }
  }
  throw Error(`Failed binary finding record in array - ${e.join(`,`)}, searched for ${t}`);
}

function Rjn(e, t, n, r) {
  let i = $W(e, t, r),
    a = $W(e, n, r, i);
  return e.slice(i, a + 1);
}

function eG(e, t) {
  return Math.round(e.getBoundingClientRect()[t]);
}

function tG(e) {
  return !WW(e.groupOffsetTree);
}

function zjn({
  index: e
}, t) {
  return t === e ? 0 : t < e ? -1 : 1;
}

function Bjn() {
  return {
    groupIndices: [],
    groupOffsetTree: JW(),
    lastIndex: 0,
    lastOffset: 0,
    lastSize: 0,
    offsetTree: [],
    sizeTree: JW()
  };
}

function Vjn(e, t) {
  let n = WW(e) ? 0 : 1 / 0;
  for (let r of t) {
    let {
      endIndex: t,
      size: i,
      startIndex: a
    } = r;
    if (n = Math.min(n, a), WW(e)) {
      e = qW(e, 0, i);
      continue;
    }
    let o = YW(e, a - 1, t + 1);
    if (o.some(Qjn(r))) continue;
    let s = false,
      c = false;
    for (let {
      end: n,
      start: r,
      value: a
    } of o) s ? (t >= r || i === a) && (e = wjn(e, r)) : (c = a !== i, s = true), n > t && t >= r && a !== i && (e = qW(e, t + 1, a));
    c && (e = qW(e, a, i));
  }
  return [e, n];
}

function Hjn(e) {
  return typeof e.groupIndex < `u`;
}

function Ujn({
  offset: e
}, t) {
  return t === e ? 0 : t < e ? -1 : 1;
}

function nG(e, t, n) {
  if (t.length === 0) return 0;
  let {
      index: r,
      offset: i,
      size: a
    } = Ljn(t, e, zjn),
    o = e - r,
    s = a * o + (o - 1) * n + i;
  return s > 0 ? s + n : s;
}

function Wjn(e, t) {
  if (!tG(t)) return e;
  let n = 0;
  for (; t.groupIndices[n] <= e + n;) n++;
  return e + n;
}

function Gjn(e, t, n) {
  if (Hjn(e)) return t.groupIndices[e.groupIndex] + 1;
  {
    let r = Wjn(e.index === `LAST` ? n : e.index, t);
    return r = Math.max(0, r, Math.min(n, r)), r;
  }
}

function Kjn(e, t, n, r = 0) {
  return r > 0 && (t = Math.max(t, Ljn(e, r, zjn).offset)), Cjn(Rjn(e, t, n, Ujn), Zjn);
}

function qjn(e, [t, n, r, i]) {
  t.length > 0 && r(`received item sizes`, t, zW.DEBUG);
  let a = e.sizeTree,
    o = a,
    s = 0;
  if (n.length > 0 && WW(a) && t.length === 2) {
    let e = t[0].size,
      r = t[1].size;
    o = n.reduce((t, n) => qW(qW(t, n, e), n + 1, r), o);
  } else [o, s] = Vjn(o, t);
  if (o === a) return e;
  let {
    lastIndex: c,
    lastOffset: l,
    lastSize: u,
    offsetTree: d
  } = Xjn(e.offsetTree, s, o, i);
  return {
    groupIndices: n,
    groupOffsetTree: n.reduce((e, t) => qW(e, t, nG(t, d, i)), JW()),
    lastIndex: c,
    lastOffset: l,
    lastSize: u,
    offsetTree: d,
    sizeTree: o
  };
}

function Jjn(e) {
  return XW(e).map(({
    k: e,
    v: t
  }, n, r) => {
    let i = r[n + 1];
    return {
      endIndex: i ? i.k - 1 : 1 / 0,
      size: t,
      startIndex: e
    };
  });
}

function Yjn(e, t) {
  let n = 0,
    r = 0;
  for (; n < e;) n += t[r + 1] - t[r] - 1, r++;
  return r - (n === e ? 0 : 1);
}

function Xjn(e, t, n, r) {
  let i = e,
    a = 0,
    o = 0,
    s = 0,
    c = 0;
  if (t !== 0) {
    c = $W(i, t - 1, zjn), s = i[c].offset;
    let e = KW(n, t - 1);
    a = e[0], o = e[1], i.length && i[c].size === KW(n, t)[1] && --c, i = i.slice(0, c + 1);
  } else i = [];
  for (let {
    start: e,
    value: c
  } of YW(n, t, 1 / 0)) {
    let t = e - a,
      n = t * o + s + t * r;
    i.push({
      index: e,
      offset: n,
      size: c
    }), a = e, s = n, o = c;
  }
  return {
    lastIndex: a,
    lastOffset: s,
    lastSize: o,
    offsetTree: i
  };
}

function Zjn(e) {
  return {
    index: e.index,
    value: e
  };
}

function Qjn(e) {
  let {
    endIndex: t,
    size: n,
    startIndex: r
  } = e;
  return e => e.start === r && (e.end === t || e.end === 1 / 0) && e.value === n;
}

var $jn = {
  offsetHeight: `height`,
  offsetWidth: `width`
};
var rG = IW(([{
  log: e
}, {
  recalcInProgress: t
}]) => {
  let n = PW(),
    r = PW(),
    i = NW(r, 0),
    a = PW(),
    o = PW(),
    s = MW(0),
    c = MW([]),
    l = MW(void 0),
    u = MW(void 0),
    d = MW((e, t) => eG(e, $jn[t])),
    f = MW(void 0),
    p = MW(0),
    m = Bjn(),
    h = NW(DW(n, jW(c, e, p), OW(qjn, m), CW()), m),
    g = NW(DW(c, CW(), OW((e, t) => ({
      current: t,
      prev: e.current
    }), {
      current: [],
      prev: []
    }), TW(({
      prev: e
    }) => e)), []);
  xW(DW(c, wW(e => e.length > 0), jW(h, p), TW(([e, t, n]) => {
    let r = e.reduce((e, r, i) => qW(e, r, nG(r, t.offsetTree, n) || i), JW());
    return {
      ...t,
      groupIndices: e,
      groupOffsetTree: r
    };
  })), h), xW(DW(r, jW(h), wW(([e, {
    lastIndex: t
  }]) => e < t), TW(([e, {
    lastIndex: t,
    lastSize: n
  }]) => [{
    endIndex: t,
    size: n,
    startIndex: e
  }])), n), xW(l, u);
  let _ = NW(DW(l, TW(e => e === void 0)), true);
  xW(DW(u, wW(e => e !== void 0 && WW(bW(h).sizeTree)), TW(e => [{
    endIndex: 0,
    size: e,
    startIndex: 0
  }])), n);
  let v = FW(DW(n, jW(h), OW(({
    sizes: e
  }, [t, n]) => ({
    changed: n !== e,
    sizes: n
  }), {
    changed: false,
    sizes: m
  }), TW(e => e.changed)));
  vW(DW(s, OW((e, t) => ({
    diff: e.prev - t,
    prev: t
  }), {
    diff: 0,
    prev: 0
  }), TW(e => e.diff)), e => {
    let {
      groupIndices: n
    } = bW(h);
    if (e > 0) yW(t, true), yW(a, e + Yjn(e, n));else if (e < 0) {
      let t = bW(g);
      t.length > 0 && (e -= Yjn(-e, t)), yW(o, e);
    }
  }), vW(DW(s, jW(e)), ([e, t]) => {
    e < 0 && t("`firstItemIndex` prop should not be set to less than zero. If you don't know the total count, just use a very high value", {
      firstItemIndex: s
    }, zW.ERROR);
  });
  let y = FW(a);
  xW(DW(a, jW(h), TW(([e, t]) => {
    let n = t.groupIndices.length > 0,
      r = [],
      i = t.lastSize;
    if (n) {
      let n = GW(t.sizeTree, 0),
        a = 0,
        o = 0;
      for (; a < e;) {
        let e = t.groupIndices[o],
          s = t.groupIndices.length === o + 1 ? 1 / 0 : t.groupIndices[o + 1] - e - 1;
        r.push({
          endIndex: e,
          size: n,
          startIndex: e
        }), r.push({
          endIndex: e + 1 + s - 1,
          size: i,
          startIndex: e + 1
        }), o++, a += s + 1;
      }
      let s = XW(t.sizeTree);
      return a !== e && s.shift(), s.reduce((t, {
        k: n,
        v: r
      }) => {
        let i = t.ranges;
        return t.prevSize !== 0 && (i = [...t.ranges, {
          endIndex: n + e - 1,
          size: t.prevSize,
          startIndex: t.prevIndex
        }]), {
          prevIndex: n + e,
          prevSize: r,
          ranges: i
        };
      }, {
        prevIndex: e,
        prevSize: 0,
        ranges: r
      }).ranges;
    }
    return XW(t.sizeTree).reduce((t, {
      k: n,
      v: r
    }) => ({
      prevIndex: n + e,
      prevSize: r,
      ranges: [...t.ranges, {
        endIndex: n + e - 1,
        size: t.prevSize,
        startIndex: t.prevIndex
      }]
    }), {
      prevIndex: 0,
      prevSize: i,
      ranges: []
    }).ranges;
  })), n);
  let b = FW(DW(o, jW(h, p), TW(([e, {
    offsetTree: t
  }, n]) => nG(-e, t, n))));
  return xW(DW(o, jW(h, p), TW(([e, t, n]) => {
    if (t.groupIndices.length > 0) {
      if (WW(t.sizeTree)) return t;
      let r = JW(),
        i = bW(g),
        a = 0,
        o = 0,
        s = 0;
      for (; a < -e;) {
        s = i[o];
        let e = i[o + 1] - s - 1;
        o++, a += e + 1;
      }
      if (r = XW(t.sizeTree).reduce((t, {
        k: n,
        v: r
      }) => qW(t, Math.max(0, n + e), r), r), a !== -e) {
        let n = GW(t.sizeTree, s);
        r = qW(r, 0, n);
        let i = KW(t.sizeTree, -e + 1)[1];
        r = qW(r, 1, i);
      }
      return {
        ...t,
        sizeTree: r,
        ...Xjn(t.offsetTree, 0, r, n)
      };
    }
    {
      let r = XW(t.sizeTree).reduce((t, {
        k: n,
        v: r
      }) => qW(t, Math.max(0, n + e), r), JW());
      return {
        ...t,
        sizeTree: r,
        ...Xjn(t.offsetTree, 0, r, n)
      };
    }
  })), h), {
    beforeUnshiftWith: y,
    data: f,
    defaultItemSize: u,
    firstItemIndex: s,
    fixedItemSize: l,
    gap: p,
    groupIndices: c,
    itemSize: d,
    listRefresh: v,
    shiftWith: o,
    shiftWithOffset: b,
    sizeRanges: n,
    sizes: h,
    statefulTotalCount: i,
    totalCount: r,
    trackItemSizes: _,
    unshiftWith: a
  };
}, _W(BW, Ijn), {
  singleton: true
});
function eMn(e) {
  return e.reduce((e, t) => (e.groupIndices.push(e.totalCount), e.totalCount += t + 1, e), {
    groupIndices: [],
    totalCount: 0
  });
}

var tMn = IW(([{
  groupIndices: e,
  sizes: t,
  totalCount: n
}, {
  headerHeight: r,
  scrollTop: i
}]) => {
  let a = PW(),
    o = PW(),
    s = FW(DW(a, TW(eMn)));
  return xW(DW(s, TW(e => e.totalCount)), n), xW(DW(s, TW(e => e.groupIndices)), e), xW(DW(LW(i, t, r), wW(([e, t]) => tG(t)), TW(([e, t, n]) => KW(t.groupOffsetTree, Math.max(e - n, 0), `v`)[0]), CW(), TW(e => [e])), o), {
    groupCounts: a,
    topItemsIndexes: o
  };
}, _W(rG, HW));
var iG = IW(([{
  log: e
}]) => {
  let t = MW(false),
    n = FW(DW(t, wW(e => e), CW()));
  return vW(t, t => {
    t && bW(e)(`props updated`, {}, zW.DEBUG);
  }), {
    didMount: n,
    propsReady: t
  };
}, _W(BW), {
  singleton: true
});
var nMn = typeof document < `u` && `scrollBehavior` in document.documentElement.style;
function rMn(e) {
  let t = typeof e == `number` ? {
    index: e
  } : e;
  return t.align ||= `start`, t.behavior && nMn || (t.behavior = `auto`), t.offset ||= 0, t;
}

var aG = IW(([{
  gap: e,
  listRefresh: t,
  sizes: n,
  totalCount: r
}, {
  fixedFooterHeight: i,
  fixedHeaderHeight: a,
  footerHeight: o,
  headerHeight: s,
  scrollingInProgress: c,
  scrollTo: l,
  smoothScrollTargetReached: u,
  viewportHeight: d
}, {
  log: f
}]) => {
  let p = PW(),
    m = PW(),
    h = MW(0),
    g = null,
    _ = null,
    v = null;
  function y() {
    g &&= (g(), null), v &&= (v(), null), _ &&= (clearTimeout(_), null), yW(c, false);
  }
  return xW(DW(p, jW(n, d, r, h, s, o, f), jW(e, a, i), TW(([[e, n, r, i, a, o, s, l], d, f, h]) => {
    let b = rMn(e),
      {
        align: x,
        behavior: S,
        offset: C
      } = b,
      w = i - 1,
      T = Gjn(b, n, w),
      E = nG(T, n.offsetTree, d) + o;
    x === `end` ? (E += f + KW(n.sizeTree, T)[1] - r + h, T === w && (E += s)) : x === `center` ? E += (f + KW(n.sizeTree, T)[1] - r + h) / 2 : E -= a, C && (E += C);
    let D = t => {
      y(), t ? (l(`retrying to scroll to`, {
        location: e
      }, zW.DEBUG), yW(p, e)) : (yW(m, true), l(`list did not change, scroll successful`, {}, zW.DEBUG));
    };
    if (y(), S === `smooth`) {
      let e = false;
      v = vW(t, t => {
        e ||= t;
      }), g = SW(u, () => {
        D(e);
      });
    } else g = SW(DW(t, iMn(150)), D);
    return _ = setTimeout(() => {
      y();
    }, 1200), yW(c, true), l(`scrolling from index to`, {
      behavior: S,
      index: T,
      top: E
    }, zW.DEBUG), {
      behavior: S,
      top: E
    };
  })), l), {
    scrollTargetReached: m,
    scrollToIndex: p,
    topListHeight: h
  };
}, _W(rG, HW, BW), {
  singleton: true
});
function iMn(e) {
  return t => {
    let n = setTimeout(() => {
      t(false);
    }, e);
    return e => {
      e && (t(true), clearTimeout(n));
    };
  };
}

function aMn(e, t) {
  e == 0 ? t() : requestAnimationFrame(() => {
    aMn(e - 1, t);
  });
}

function oMn(e, t) {
  let n = t - 1;
  return typeof e == `number` ? e : e.index === `LAST` ? n : e.index;
}

var oG = IW(([{
  defaultItemSize: e,
  listRefresh: t,
  sizes: n
}, {
  scrollTop: r
}, {
  scrollTargetReached: i,
  scrollToIndex: a
}, {
  didMount: o
}]) => {
  let s = MW(true),
    c = MW(0),
    l = MW(true);
  return xW(DW(o, jW(c), wW(([e, t]) => !!t), EW(false)), s), xW(DW(o, jW(c), wW(([e, t]) => !!t), EW(false)), l), vW(DW(LW(t, o), jW(s, n, e, l), wW(([[, e], t, {
    sizeTree: n
  }, r, i]) => e && (!WW(n) || ajn(r)) && !t && !i), jW(c)), ([, e]) => {
    SW(i, () => {
      yW(l, true);
    }), aMn(4, () => {
      SW(r, () => {
        yW(s, true);
      }), yW(a, e);
    });
  }), {
    initialItemFinalLocationReached: l,
    initialTopMostItemIndex: c,
    scrolledToInitialItem: s
  };
}, _W(rG, HW, aG, iG), {
  singleton: true
});
function sMn(e, t) {
  return Math.abs(e - t) < 1.01;
}

var sG = `up`;
var cG = `down`;
var cMn = `none`;
var lMn = {
  atBottom: false,
  notAtBottomBecause: `NOT_SHOWING_LAST_ITEM`,
  state: {
    offsetBottom: 0,
    scrollHeight: 0,
    scrollTop: 0,
    viewportHeight: 0
  }
};
var uMn = 0;
var lG = IW(([{
  footerHeight: e,
  headerHeight: t,
  scrollBy: n,
  scrollContainerState: r,
  scrollTop: i,
  viewportHeight: a
}]) => {
  let o = MW(false),
    s = MW(true),
    c = PW(),
    l = PW(),
    u = MW(4),
    d = MW(uMn),
    f = NW(DW(hjn(DW(RW(i), kW(1), EW(true)), DW(RW(i), kW(1), EW(false), ljn(100))), CW()), false),
    p = NW(DW(hjn(DW(n, EW(true)), DW(n, EW(false), ljn(200))), CW()), false);
  xW(DW(LW(RW(i), RW(d)), TW(([e, t]) => e <= t), CW()), s), xW(DW(s, AW(50)), l);
  let m = FW(DW(LW(r, RW(a), RW(t), RW(e), RW(u)), OW((e, [{
      scrollHeight: t,
      scrollTop: n
    }, r, i, a, o]) => {
      let s = n + r - t > -o,
        c = {
          scrollHeight: t,
          scrollTop: n,
          viewportHeight: r
        };
      if (s) {
        let t, r;
        return n > e.state.scrollTop ? (t = `SCROLLED_DOWN`, r = e.state.scrollTop - n) : (t = `SIZE_DECREASED`, r = e.state.scrollTop - n || e.scrollTopDelta), {
          atBottom: true,
          atBottomBecause: t,
          scrollTopDelta: r,
          state: c
        };
      }
      let l;
      return l = c.scrollHeight > e.state.scrollHeight ? `SIZE_INCREASED` : r < e.state.viewportHeight ? `VIEWPORT_HEIGHT_DECREASING` : n < e.state.scrollTop ? `SCROLLING_UPWARDS` : `NOT_FULLY_SCROLLED_TO_LAST_ITEM_BOTTOM`, {
        atBottom: false,
        notAtBottomBecause: l,
        state: c
      };
    }, lMn), CW((e, t) => e && e.atBottom === t.atBottom))),
    h = NW(DW(r, OW((e, {
      scrollHeight: t,
      scrollTop: n,
      viewportHeight: r
    }) => {
      if (sMn(e.scrollHeight, t)) return {
        changed: false,
        jump: 0,
        scrollHeight: t,
        scrollTop: n
      };
      {
        let i = t - (n + r) < 1;
        return e.scrollTop !== n && i ? {
          changed: true,
          jump: e.scrollTop - n,
          scrollHeight: t,
          scrollTop: n
        } : {
          changed: true,
          jump: 0,
          scrollHeight: t,
          scrollTop: n
        };
      }
    }, {
      changed: false,
      jump: 0,
      scrollHeight: 0,
      scrollTop: 0
    }), wW(e => e.changed), TW(e => e.jump)), 0);
  xW(DW(m, TW(e => e.atBottom)), o), xW(DW(o, AW(50)), c);
  let g = MW(cG);
  xW(DW(r, TW(({
    scrollTop: e
  }) => e), CW(), OW((e, t) => bW(p) ? {
    direction: e.direction,
    prevScrollTop: t
  } : {
    direction: t < e.prevScrollTop ? sG : cG,
    prevScrollTop: t
  }, {
    direction: cG,
    prevScrollTop: 0
  }), TW(e => e.direction)), g), xW(DW(r, AW(50), EW(cMn)), g);
  let _ = MW(0);
  return xW(DW(f, wW(e => !e), EW(0)), _), xW(DW(i, AW(100), jW(f), wW(([e, t]) => !!t), OW(([e, t], [n]) => [t, n], [0, 0]), TW(([e, t]) => t - e)), _), {
    atBottomState: m,
    atBottomStateChange: c,
    atBottomThreshold: u,
    atTopStateChange: l,
    atTopThreshold: d,
    isAtBottom: o,
    isAtTop: s,
    isScrolling: f,
    lastJumpDueToItemResize: h,
    scrollDirection: g,
    scrollVelocity: _
  };
}, _W(HW));
var uG = `top`;
var dG = `bottom`;
var dMn = `none`;
function fMn(e, t, n) {
  return typeof e == `number` ? n === sG && t === uG || n === cG && t === dG ? e : 0 : n === sG ? t === uG ? e.main : e.reverse : t === dG ? e.main : e.reverse;
}

function pMn(e, t) {
  return typeof e == `number` ? e : e[t] ?? 0;
}

var mMn = IW(([{
  deviation: e,
  fixedHeaderHeight: t,
  headerHeight: n,
  scrollTop: r,
  viewportHeight: i
}]) => {
  let a = PW(),
    o = MW(0),
    s = MW(0),
    c = MW(0);
  return {
    increaseViewportBy: s,
    listBoundary: a,
    overscan: c,
    topListHeight: o,
    visibleRange: NW(DW(LW(RW(r), RW(i), RW(n), RW(a, QW), RW(c), RW(o), RW(t), RW(e), RW(s)), TW(([e, t, n, [r, i], a, o, s, c, l]) => {
      let u = e - c,
        d = o + s,
        f = Math.max(n - u, 0),
        p = dMn,
        m = pMn(l, uG),
        h = pMn(l, dG);
      return r -= c, r += n + s, i += n + s, i -= c, r > e + d - m && (p = sG), i < e - f + t + h && (p = cG), p === dMn ? null : [Math.max(u - n - fMn(a, uG, p) - m, 0), u - f - s + t + fMn(a, dG, p) + h];
    }), wW(e => e != null), CW(QW)), [0, 0])
  };
}, _W(HW), {
  singleton: true
});
function hMn(e, t, n) {
  if (tG(t)) {
    let r = Wjn(e, t);
    return [{
      index: KW(t.groupOffsetTree, r)[0],
      offset: 0,
      size: 0
    }, {
      data: n?.[0],
      index: r,
      offset: 0,
      size: 0
    }];
  }
  return [{
    data: n?.[0],
    index: e,
    offset: 0,
    size: 0
  }];
}

var gMn = {
  bottom: 0,
  firstItemIndex: 0,
  items: [],
  offsetBottom: 0,
  offsetTop: 0,
  top: 0,
  topItems: [],
  topListHeight: 0,
  totalCount: 0
};
function fG(e, t, n, r, i, a) {
  let {
      lastIndex: o,
      lastOffset: s,
      lastSize: c
    } = i,
    l = 0,
    u = 0;
  if (e.length > 0) {
    l = e[0].offset;
    let t = e[e.length - 1];
    u = t.offset + t.size;
  }
  let d = n - o,
    f = s + d * c + (d - 1) * r,
    p = l,
    m = f - u;
  return {
    bottom: u,
    firstItemIndex: a,
    items: vMn(e, i, a),
    offsetBottom: m,
    offsetTop: l,
    top: p,
    topItems: vMn(t, i, a),
    topListHeight: t.reduce((e, t) => t.size + e, 0),
    totalCount: n
  };
}

function _Mn(e, t, n, r, i, a) {
  let o = 0;
  if (n.groupIndices.length > 0) for (let t of n.groupIndices) {
    if (t - o >= e) break;
    o++;
  }
  let s = e + o,
    c = oMn(t, s);
  return fG(Array.from({
    length: s
  }).map((e, t) => ({
    data: a[t + c],
    index: t + c,
    offset: 0,
    size: 0
  })), [], s, i, n, r);
}

function vMn(e, t, n) {
  if (e.length === 0) return [];
  if (!tG(t)) return e.map(e => ({
    ...e,
    index: e.index + n,
    originalIndex: e.index
  }));
  let r = e[0].index,
    i = e[e.length - 1].index,
    a = [],
    o = YW(t.groupOffsetTree, r, i),
    s,
    c = 0;
  for (let r of e) {
    (!s || s.end < r.index) && (s = o.shift(), c = t.groupIndices.indexOf(s.start));
    let e;
    e = r.index === s.start ? {
      index: c,
      type: `group`
    } : {
      groupIndex: c,
      index: r.index - (c + 1) + n
    }, a.push({
      ...e,
      data: r.data,
      offset: r.offset,
      originalIndex: r.index,
      size: r.size
    });
  }
  return a;
}

var pG = IW(([{
  data: e,
  firstItemIndex: t,
  gap: n,
  sizes: r,
  totalCount: i
}, a, {
  listBoundary: o,
  topListHeight: s,
  visibleRange: c
}, {
  initialTopMostItemIndex: l,
  scrolledToInitialItem: u
}, {
  topListHeight: d
}, f, {
  didMount: p
}, {
  recalcInProgress: m
}]) => {
  let h = MW([]),
    g = MW(0),
    _ = PW();
  xW(a.topItemsIndexes, h);
  let v = NW(DW(LW(p, m, RW(c, QW), RW(i), RW(r), RW(l), u, RW(h), RW(t), RW(n), e), wW(([e, t,, n,,,,,,, r]) => {
    let i = r && r.length !== n;
    return e && !t && !i;
  }), TW(([,, [e, t], n, r, i, a, o, s, c, l]) => {
    let u = r,
      {
        offsetTree: d,
        sizeTree: f
      } = u,
      p = bW(g);
    if (n === 0) return {
      ...gMn,
      totalCount: n
    };
    if (e === 0 && t === 0) return p === 0 ? {
      ...gMn,
      totalCount: n
    } : _Mn(p, i, r, s, c, l || []);
    if (WW(f)) return p > 0 ? null : fG(hMn(oMn(i, n), u, l), [], n, c, u, s);
    let m = [];
    if (o.length > 0) {
      let e = o[0],
        t = o[o.length - 1],
        n = 0;
      for (let r of YW(f, e, t)) {
        let i = r.value,
          a = Math.max(r.start, e),
          o = Math.min(r.end, t);
        for (let e = a; e <= o; e++) m.push({
          data: l?.[e],
          index: e,
          offset: n,
          size: i
        }), n += i;
      }
    }
    if (!a) return fG([], m, n, c, u, s);
    let h = o.length > 0 ? o[o.length - 1] + 1 : 0,
      _ = Kjn(d, e, t, h);
    if (_.length === 0) return null;
    let v = n - 1;
    return fG(gW([], n => {
      for (let r of _) {
        let i = r.value,
          a = i.offset,
          o = r.start,
          s = i.size;
        if (i.offset < e) {
          o += Math.floor((e - i.offset + c) / (s + c));
          let t = o - r.start;
          a += t * s + t * c;
        }
        o < h && (a += (h - o) * s, o = h);
        let u = Math.min(r.end, v);
        for (let e = o; e <= u && !(a >= t); e++) n.push({
          data: l?.[e],
          index: e,
          offset: a,
          size: s
        }), a += s + c;
      }
    }), m, n, c, u, s);
  }), wW(e => e !== null), CW()), gMn);
  xW(DW(e, wW(ajn), TW(e => e?.length)), i), xW(DW(v, TW(e => e.topListHeight)), d), xW(d, s), xW(DW(v, TW(e => [e.top, e.bottom])), o), xW(DW(v, TW(e => e.items)), _);
  let y = FW(DW(v, wW(({
      items: e
    }) => e.length > 0), jW(i, e), wW(([{
      items: e
    }, t]) => e[e.length - 1].originalIndex === t - 1), TW(([, e, t]) => [e - 1, t]), CW(QW), TW(([e]) => e))),
    b = FW(DW(v, AW(200), wW(({
      items: e,
      topItems: t
    }) => e.length > 0 && e[0].originalIndex === t.length), TW(({
      items: e
    }) => e[0].index), CW()));
  return {
    endReached: y,
    initialItemCount: g,
    itemsRendered: _,
    listState: v,
    rangeChanged: FW(DW(v, wW(({
      items: e
    }) => e.length > 0), TW(({
      items: e
    }) => {
      let t = 0,
        n = e.length - 1;
      for (; e[t].type === `group` && t < n;) t++;
      for (; e[n].type === `group` && n > t;) n--;
      return {
        endIndex: e[n].index,
        startIndex: e[t].index
      };
    }), CW(Fjn))),
    startReached: b,
    topItemsIndexes: h,
    ...f
  };
}, _W(rG, tMn, mMn, oG, aG, lG, iG, Ijn), {
  singleton: true
});
var yMn = IW(([{
  fixedFooterHeight: e,
  fixedHeaderHeight: t,
  footerHeight: n,
  headerHeight: r
}, {
  listState: i
}]) => {
  let a = PW(),
    o = NW(DW(LW(n, e, r, t, i), TW(([e, t, n, r, i]) => e + t + n + r + i.offsetBottom + i.bottom)), 0);
  return xW(RW(o), a), {
    totalListHeight: o,
    totalListHeightChanged: a
  };
}, _W(HW, pG), {
  singleton: true
});
var bMn = IW(([{
  viewportHeight: e
}, {
  totalListHeight: t
}]) => {
  let n = MW(false);
  return {
    alignToBottom: n,
    paddingTopAddition: NW(DW(LW(n, e, t), wW(([e]) => e), TW(([, e, t]) => Math.max(0, e - t)), AW(0), CW()), 0)
  };
}, _W(HW, yMn), {
  singleton: true
});
var xMn = IW(() => ({
  context: MW(null)
}));
var SMn = ({
  itemBottom: e,
  itemTop: t,
  locationParams: {
    align: n,
    behavior: r,
    ...i
  },
  viewportBottom: a,
  viewportTop: o
}) => t < o ? {
  ...i,
  align: n ?? `start`,
  behavior: r
} : e > a ? {
  ...i,
  align: n ?? `end`,
  behavior: r
} : null;
var CMn = IW(([{
  gap: e,
  sizes: t,
  totalCount: n
}, {
  fixedFooterHeight: r,
  fixedHeaderHeight: i,
  headerHeight: a,
  scrollingInProgress: o,
  scrollTop: s,
  viewportHeight: c
}, {
  scrollToIndex: l
}]) => {
  let u = PW();
  return xW(DW(u, jW(t, c, n, a, i, r, s), jW(e), TW(([[e, t, n, r, i, a, s, c], l]) => {
    let {
        align: u,
        behavior: d,
        calculateViewLocation: f = SMn,
        done: p,
        ...m
      } = e,
      h = Gjn(e, t, r - 1),
      g = nG(h, t.offsetTree, l) + i + a,
      _ = g + KW(t.sizeTree, h)[1],
      v = c + a,
      y = c + n - s,
      b = f({
        itemBottom: _,
        itemTop: g,
        locationParams: {
          align: u,
          behavior: d,
          ...m
        },
        viewportBottom: y,
        viewportTop: v
      });
    return b ? p && SW(DW(o, wW(e => !e), kW(bW(o) ? 1 : 2)), p) : p && p(), b;
  }), wW(e => e !== null)), l), {
    scrollIntoView: u
  };
}, _W(rG, HW, aG, pG, BW), {
  singleton: true
});
function wMn(e) {
  return e ? e === `smooth` ? `smooth` : `auto` : false;
}

var TMn = (e, t) => typeof e == `function` ? wMn(e(t)) : t && wMn(e);
var EMn = IW(([{
  listRefresh: e,
  totalCount: t,
  fixedItemSize: n,
  data: r
}, {
  atBottomState: i,
  isAtBottom: a
}, {
  scrollToIndex: o
}, {
  scrolledToInitialItem: s
}, {
  didMount: c,
  propsReady: l
}, {
  log: u
}, {
  scrollingInProgress: d
}, {
  context: f
}, {
  scrollIntoView: p
}]) => {
  let m = MW(false),
    h = PW(),
    g = null;
  function _(e) {
    yW(o, {
      align: `end`,
      behavior: e,
      index: `LAST`
    });
  }
  vW(DW(LW(DW(RW(t), kW(1)), c), jW(RW(m), a, s, d), TW(([[e, t], n, r, i, a]) => {
    let o = t && i,
      s = `auto`;
    return o && (s = TMn(n, r || a), o &&= !!s), {
      followOutputBehavior: s,
      shouldFollow: o,
      totalCount: e
    };
  }), wW(({
    shouldFollow: e
  }) => e)), ({
    followOutputBehavior: t,
    totalCount: r
  }) => {
    g &&= (g(), null), bW(n) ? requestAnimationFrame(() => {
      bW(u)(`following output to `, {
        totalCount: r
      }, zW.DEBUG), _(t);
    }) : g = SW(e, () => {
      bW(u)(`following output to `, {
        totalCount: r
      }, zW.DEBUG), _(t), g = null;
    });
  });
  function v(e) {
    let t = SW(i, t => {
      e && !t.atBottom && t.notAtBottomBecause === `SIZE_INCREASED` && !g && (bW(u)(`scrolling to bottom due to increased size`, {}, zW.DEBUG), _(`auto`));
    });
    setTimeout(t, 100);
  }
  vW(DW(LW(RW(m), t, l), wW(([e,, t]) => e && t), OW(({
    value: e
  }, [, t]) => ({
    refreshed: e === t,
    value: t
  }), {
    refreshed: false,
    value: 0
  }), wW(({
    refreshed: e
  }) => e), jW(m, t)), ([, e]) => {
    bW(s) && v(e !== false);
  }), vW(h, () => {
    v(bW(m) !== false);
  }), vW(LW(RW(m), i), ([e, t]) => {
    e && !t.atBottom && t.notAtBottomBecause === `VIEWPORT_HEIGHT_DECREASING` && _(`auto`);
  });
  let y = MW(null),
    b = PW();
  return xW(hjn(DW(RW(r), TW(e => e?.length ?? 0)), DW(RW(t))), b), vW(DW(LW(DW(b, kW(1)), c), jW(RW(y), s, d, f), TW(([[e, t], n, r, i, a]) => t && r && n?.({
    context: a,
    totalCount: e,
    scrollingInProgress: i
  })), wW(e => !!e), AW(0)), t => {
    g &&= (g(), null), bW(n) ? requestAnimationFrame(() => {
      bW(u)(`scrolling into view`, {}), yW(p, t);
    }) : g = SW(e, () => {
      bW(u)(`scrolling into view`, {}), yW(p, t), g = null;
    });
  }), {
    autoscrollToBottom: h,
    followOutput: m,
    scrollIntoViewOnChange: y
  };
}, _W(rG, lG, aG, oG, iG, BW, HW, xMn, CMn));
var DMn = IW(([{
  data: e,
  firstItemIndex: t,
  gap: n,
  sizes: r
}, {
  initialTopMostItemIndex: i
}, {
  initialItemCount: a,
  listState: o
}, {
  didMount: s
}]) => (xW(DW(s, jW(a), wW(([, e]) => e !== 0), jW(i, r, t, n, e), TW(([[, e], t, n, r, i, a = []]) => _Mn(e, t, n, r, i, a))), o), {}), _W(rG, oG, pG, iG), {
  singleton: true
});
var OMn = IW(([{
  didMount: e
}, {
  scrollTo: t
}, {
  listState: n
}]) => {
  let r = MW(0);
  return vW(DW(e, jW(r), wW(([, e]) => e !== 0), TW(([, e]) => ({
    top: e
  }))), e => {
    SW(DW(n, kW(1), wW(e => e.items.length > 1)), () => {
      requestAnimationFrame(() => {
        yW(t, e);
      });
    });
  }), {
    initialScrollTop: r
  };
}, _W(iG, HW, pG), {
  singleton: true
});
var kMn = IW(([{
  scrollVelocity: e
}]) => {
  let t = MW(false),
    n = PW(),
    r = MW(false);
  return xW(DW(e, jW(r, t, n), wW(([e, t]) => !!t), TW(([e, t, n, r]) => {
    let {
      enter: i,
      exit: a
    } = t;
    if (n) {
      if (a(e, r)) return false;
    } else if (i(e, r)) return true;
    return n;
  }), CW()), t), vW(DW(LW(t, e, n), jW(r)), ([[e, t, n], r]) => {
    e && r && r.change && r.change(t, n);
  }), {
    isSeeking: t,
    scrollSeekConfiguration: r,
    scrollSeekRangeChanged: n,
    scrollVelocity: e
  };
}, _W(lG), {
  singleton: true
});
var AMn = IW(([{
  scrollContainerState: e,
  scrollTo: t
}]) => {
  let n = PW(),
    r = PW(),
    i = PW(),
    a = MW(false),
    o = MW(void 0);
  return xW(DW(LW(n, r), TW(([{
    scrollHeight: e,
    scrollTop: t,
    viewportHeight: n
  }, {
    offsetTop: r
  }]) => ({
    scrollHeight: e,
    scrollTop: Math.max(0, t - r),
    viewportHeight: n
  }))), e), xW(DW(t, jW(r), TW(([e, {
    offsetTop: t
  }]) => ({
    ...e,
    top: e.top + t
  }))), i), {
    customScrollParent: o,
    useWindowScroll: a,
    windowScrollContainerState: n,
    windowScrollTo: i,
    windowViewportRect: r
  };
}, _W(HW));
var jMn = IW(([{
  sizeRanges: e,
  sizes: t
}, {
  headerHeight: n,
  scrollTop: r
}, {
  initialTopMostItemIndex: i
}, {
  didMount: a
}, {
  useWindowScroll: o,
  windowScrollContainerState: s,
  windowViewportRect: c
}]) => {
  let l = PW(),
    u = MW(void 0),
    d = MW(null),
    f = MW(null);
  return xW(s, d), xW(c, f), vW(DW(l, jW(t, r, o, d, f, n)), ([e, t, n, r, i, a, o]) => {
    let s = Jjn(t.sizeTree);
    r && i !== null && a !== null && (n = i.scrollTop - a.offsetTop), n -= o, e({
      ranges: s,
      scrollTop: n
    });
  }), xW(DW(u, wW(ajn), TW(MMn)), i), xW(DW(a, jW(u), wW(([, e]) => e !== void 0), CW(), TW(([, e]) => e.ranges)), e), {
    getState: l,
    restoreStateFrom: u
  };
}, _W(rG, HW, oG, iG, AMn));
function MMn(e) {
  return {
    align: `start`,
    index: 0,
    offset: e.scrollTop
  };
}

var NMn = IW(([{
  topItemsIndexes: e
}]) => {
  let t = MW(0);
  return xW(DW(t, wW(e => e >= 0), TW(e => Array.from({
    length: e
  }).map((e, t) => t))), e), {
    topItemCount: t
  };
}, _W(pG));
function PMn(e) {
  let t = false,
    n;
  return () => (t || (t = true, n = e()), n);
}

var FMn = PMn(() => /iP(ad|od|hone)/i.test(navigator.userAgent) && /WebKit/i.test(navigator.userAgent));
var IMn = IW(([{
  data: e,
  defaultItemSize: t,
  firstItemIndex: n,
  fixedItemSize: r,
  gap: i,
  groupIndices: a,
  itemSize: o,
  sizeRanges: s,
  sizes: c,
  statefulTotalCount: l,
  totalCount: u,
  trackItemSizes: d
}, {
  initialItemFinalLocationReached: f,
  initialTopMostItemIndex: p,
  scrolledToInitialItem: m
}, h, g, _, {
  listState: v,
  topItemsIndexes: y,
  ...b
}, {
  scrollToIndex: x
}, S, {
  topItemCount: C
}, {
  groupCounts: w
}, T]) => (xW(b.rangeChanged, T.scrollSeekRangeChanged), xW(DW(T.windowViewportRect, TW(e => e.visibleHeight)), h.viewportHeight), {
  data: e,
  defaultItemHeight: t,
  firstItemIndex: n,
  fixedItemHeight: r,
  gap: i,
  groupCounts: w,
  initialItemFinalLocationReached: f,
  initialTopMostItemIndex: p,
  scrolledToInitialItem: m,
  sizeRanges: s,
  topItemCount: C,
  topItemsIndexes: y,
  totalCount: u,
  ..._,
  groupIndices: a,
  itemSize: o,
  listState: v,
  scrollToIndex: x,
  statefulTotalCount: l,
  trackItemSizes: d,
  ...b,
  ...T,
  ...h,
  sizes: c,
  ...g
}), _W(rG, oG, HW, jMn, EMn, pG, aG, IW(([{
  deviation: e,
  scrollBy: t,
  scrollingInProgress: n,
  scrollTop: r
}, {
  isAtBottom: i,
  isScrolling: a,
  lastJumpDueToItemResize: o,
  scrollDirection: s
}, {
  listState: c
}, {
  beforeUnshiftWith: l,
  gap: u,
  shiftWithOffset: d,
  sizes: f
}, {
  log: p
}, {
  recalcInProgress: m
}]) => {
  let h = FW(DW(c, jW(o), OW(([, e, t, n], [{
    bottom: r,
    items: i,
    offsetBottom: a,
    totalCount: o
  }, s]) => {
    let c = r + a,
      l = 0;
    return t === o && e.length > 0 && i.length > 0 && (i[0].originalIndex === 0 && e[0].originalIndex === 0 || (l = c - n, l !== 0 && (l += s))), [l, i, o, c];
  }, [0, [], 0, 0]), wW(([e]) => e !== 0), jW(r, s, n, i, p, m), wW(([, e, t, n,,, r]) => !r && !n && e !== 0 && t === sG), TW(([[e],,,,, t]) => (t(`Upward scrolling compensation`, {
    amount: e
  }, zW.DEBUG), e))));
  function g(n) {
    n > 0 ? (yW(t, {
      behavior: `auto`,
      top: -n
    }), yW(e, 0)) : (yW(e, 0), yW(t, {
      behavior: `auto`,
      top: -n
    }));
  }
  return vW(DW(h, jW(e, a)), ([t, n, r]) => {
    r && FMn() ? yW(e, n - t) : g(-t);
  }), vW(DW(LW(NW(a, false), e, m), wW(([e, t, n]) => !e && !n && t !== 0), TW(([e, t]) => t), AW(1)), g), xW(DW(d, TW(e => ({
    top: -e
  }))), t), vW(DW(l, jW(f, u), TW(([e, {
    groupIndices: t,
    lastSize: n,
    sizeTree: r
  }, i]) => {
    function a(e) {
      return e * (n + i);
    }
    if (t.length === 0) return a(e);
    {
      let n = 0,
        i = GW(r, 0),
        o = 0,
        s = 0;
      for (; o < e;) {
        o++, n += i;
        let r = t.length === s + 1 ? 1 / 0 : t[s + 1] - t[s] - 1;
        o + r > e && (n -= i, r = e - o + 1), o += r, n += a(r), s++;
      }
      return n;
    }
  })), n => {
    yW(e, n), requestAnimationFrame(() => {
      yW(t, {
        top: n
      }), requestAnimationFrame(() => {
        yW(e, 0), yW(m, false);
      });
    });
  }), {
    deviation: e
  };
}, _W(HW, lG, pG, rG, BW, Ijn)), NMn, tMn, IW(([e, t, n, r, i, a, o, s, c, l, u]) => ({
  ...e,
  ...t,
  ...n,
  ...r,
  ...i,
  ...a,
  ...o,
  ...s,
  ...c,
  ...l,
  ...u
}), _W(mMn, DMn, iG, kMn, yMn, OMn, bMn, AMn, CMn, BW, xMn))));
function LMn(e, t) {
  let n = {},
    r = {},
    i = 0,
    a = e.length;
  for (; i < a;) r[e[i]] = 1, i += 1;
  for (let e in t) Object.hasOwn(r, e) || (n[e] = t[e]);
  return n;
}

var mG = typeof document < `u` ? React.useLayoutEffect : React.useEffect;
function createVirtualList(e, t, n) {
  let r = Object.keys(t.required || {}),
    i = Object.keys(t.optional || {}),
    a = Object.keys(t.methods || {}),
    o = Object.keys(t.events || {}),
    s = React.createContext({});
  function c(e, n) {
    e.propsReady && yW(e.propsReady, false);
    for (let i of r) yW(e[t.required[i]], n[i]);
    for (let r of i) r in n && yW(e[t.optional[r]], n[r]);
    e.propsReady && yW(e.propsReady, true);
  }
  function l(e) {
    return a.reduce((n, r) => (n[r] = n => {
      yW(e[t.methods[r]], n);
    }, n), {});
  }
  function u(e) {
    return o.reduce((n, r) => (n[r] = fjn(e[t.events[r]]), n), {});
  }
  return {
    Component: React.forwardRef((t, a) => {
      let {
          children: d,
          ...f
        } = t,
        [p] = React.useState(() => gW(mjn(e), e => {
          c(e, f);
        })),
        [m] = React.useState(rjn(u, p));
      mG(() => {
        for (let e of o) e in f && vW(m[e], f[e]);
        return () => {
          Object.values(m).map(cjn);
        };
      }, [f, m, p]), mG(() => {
        c(p, f);
      }), React.useImperativeHandle(a, tjn(l(p)));
      let h = n;
      return <s.Provider value={p}>{n ? jsxRuntime.jsx(h, {
          ...LMn([...r, ...i, ...o], f),
          children: d
        }) : d}</s.Provider>;
    }),
    useEmitter: (e, t) => {
      let n = React.useContext(s)[e];
      mG(() => vW(n, t), [t, n]);
    },
    useEmitterValue: e => {
      let t = React.useContext(s)[e],
        [n, r] = React.useState(rjn(bW, t));
      return mG(() => vW(t, e => {
        e !== n && r(tjn(e));
      }), [t, n]), n;
    },
    usePublisher: e => {
      let t = React.useContext(s);
      return React.useCallback(n => {
        yW(t[e], n);
      }, [t, e]);
    }
  };
}

var hG = React.createContext(void 0);
var zMn = React.createContext(void 0);
var BMn = typeof document < `u` ? React.useLayoutEffect : React.useEffect;
function VMn(e) {
  return `self` in e;
}

function HMn(e) {
  return `body` in e;
}

function UMn(e, t, n, r = hW, i, a) {
  let o = React.useRef(null),
    s = React.useRef(null),
    c = React.useRef(null),
    l = React.useCallback(n => {
      let r,
        i,
        o,
        l = n.target;
      if (HMn(l) || VMn(l)) {
        let e = VMn(l) ? l : l.defaultView;
        o = a ? e.scrollX : e.scrollY, r = a ? e.document.documentElement.scrollWidth : e.document.documentElement.scrollHeight, i = a ? e.innerWidth : e.innerHeight;
      } else o = a ? l.scrollLeft : l.scrollTop, r = a ? l.scrollWidth : l.scrollHeight, i = a ? l.offsetWidth : l.offsetHeight;
      let u = () => {
        e({
          scrollHeight: r,
          scrollTop: Math.max(o, 0),
          viewportHeight: i
        });
      };
      n.suppressFlushSync ? u() : Dh.flushSync(u), s.current !== null && (o === s.current || o <= 0 || o === r - i) && (s.current = null, t(true), c.current &&= (clearTimeout(c.current), null));
    }, [e, t, a]);
  React.useEffect(() => {
    let e = i || o.current;
    return r(i || o.current), l({
      suppressFlushSync: true,
      target: e
    }), e.addEventListener(`scroll`, l, {
      passive: true
    }), () => {
      r(null), e.removeEventListener(`scroll`, l);
    };
  }, [o, l, n, r, i]);
  function u(n) {
    let r = o.current;
    if (!r || (a ? `offsetWidth` in r && r.offsetWidth === 0 : `offsetHeight` in r && r.offsetHeight === 0)) return;
    let i = n.behavior === `smooth`,
      l,
      u,
      d;
    VMn(r) ? (u = Math.max(eG(r.document.documentElement, a ? `width` : `height`), a ? r.document.documentElement.scrollWidth : r.document.documentElement.scrollHeight), l = a ? r.innerWidth : r.innerHeight, d = a ? window.scrollX : window.scrollY) : (u = r[a ? `scrollWidth` : `scrollHeight`], l = eG(r, a ? `width` : `height`), d = r[a ? `scrollLeft` : `scrollTop`]);
    let f = u - l;
    n.top = Math.ceil(Math.max(Math.min(f, n.top), 0)), sMn(l, u) || n.top === d ? (e({
      scrollHeight: u,
      scrollTop: d,
      viewportHeight: l
    }), i && t(true)) : (i ? (s.current = n.top, c.current && clearTimeout(c.current), c.current = setTimeout(() => {
      c.current = null, s.current = null, t(true);
    }, 1e3)) : s.current = null, a && (n = {
      behavior: n.behavior,
      left: n.top
    }), r.scrollTo(n));
  }
  function d(e) {
    a && (e = {
      behavior: e.behavior,
      left: e.top
    }), o.current.scrollBy(e);
  }
  return {
    scrollByCallback: d,
    scrollerRef: o,
    scrollToCallback: u
  };
}

var WMn = `-webkit-sticky`;
var GMn = `sticky`;
var KMn = PMn(() => {
  if (typeof document > `u`) return GMn;
  let e = document.createElement(`div`);
  return e.style.position = WMn, e.style.position === WMn ? WMn : GMn;
});
function qMn(e) {
  return e;
}

var JMn = IW(([e, t]) => ({
  ...e,
  ...t
}), _W(IMn, IW(() => {
  let e = MW(e => `Item ${e}`),
    t = MW(e => `Group ${e}`),
    n = MW({}),
    r = MW(qMn),
    i = MW(`div`),
    a = MW(hW),
    o = (e, t = null) => NW(DW(n, TW(t => t[e]), CW()), t);
  return {
    components: n,
    computeItemKey: r,
    EmptyPlaceholder: o(`EmptyPlaceholder`),
    FooterComponent: o(`Footer`),
    GroupComponent: o(`Group`, `div`),
    groupContent: t,
    HeaderComponent: o(`Header`),
    HeaderFooterTag: i,
    ItemComponent: o(`Item`, `div`),
    itemContent: e,
    ListComponent: o(`List`, `div`),
    ScrollerComponent: o(`Scroller`, `div`),
    scrollerRef: a,
    ScrollSeekPlaceholder: o(`ScrollSeekPlaceholder`),
    TopItemListComponent: o(`TopItemList`)
  };
})));
var VirtualSpacer = ({
  height: e
}) => <div style={{
  height: e
}} />;
var XMn = {
  overflowAnchor: `none`,
  position: KMn(),
  zIndex: 1
};
var ZMn = {
  overflowAnchor: `none`
};
var QMn = {
  ...ZMn,
  display: `inline-block`,
  height: `100%`
};
var VirtualItems = React.memo(function ({
  showTopList: e = false
}) {
  let t = vG(`listState`),
    n = yG(`sizeRanges`),
    r = vG(`useWindowScroll`),
    i = vG(`customScrollParent`),
    a = yG(`windowScrollContainerState`),
    o = yG(`scrollContainerState`),
    s = i || r ? a : o,
    c = vG(`itemContent`),
    l = vG(`context`),
    u = vG(`groupContent`),
    d = vG(`trackItemSizes`),
    f = vG(`itemSize`),
    p = vG(`log`),
    m = yG(`gap`),
    h = vG(`horizontalDirection`),
    {
      callbackRef: g
    } = yjn(n, f, d, e ? hW : s, p, m, i, h, vG(`skipAnimationFrameInResizeObserver`)),
    [_, v] = React.useState(0);
  fNn(`deviation`, e => {
    _ !== e && v(e);
  });
  let y = vG(`EmptyPlaceholder`),
    b = vG(`ScrollSeekPlaceholder`) || VirtualSpacer,
    x = vG(`ListComponent`),
    S = vG(`ItemComponent`),
    C = vG(`GroupComponent`),
    w = vG(`computeItemKey`),
    T = vG(`isSeeking`),
    E = vG(`groupIndices`).length > 0,
    D = vG(`alignToBottom`),
    O = vG(`initialItemFinalLocationReached`),
    k = e ? {} : {
      boxSizing: `border-box`,
      ...(h ? {
        display: `inline-block`,
        height: `100%`,
        marginLeft: _ === 0 ? D ? `auto` : 0 : _,
        paddingLeft: t.offsetTop,
        paddingRight: t.offsetBottom,
        whiteSpace: `nowrap`
      } : {
        marginTop: _ === 0 ? D ? `auto` : 0 : _,
        paddingBottom: t.offsetBottom,
        paddingTop: t.offsetTop
      }),
      ...(O ? {} : {
        visibility: `hidden`
      })
    };
  return !e && t.totalCount === 0 && y ? jsxRuntime.jsx(y, {
    ..._G(y, l)
  }) : jsxRuntime.jsx(x, {
    ..._G(x, l),
    "data-testid": e ? `virtuoso-top-item-list` : `virtuoso-item-list`,
    ref: g,
    style: k,
    children: (e ? t.topItems : t.items).map(e => {
      let n = e.originalIndex,
        r = w(n + t.firstItemIndex, e.data, l);
      return T ? (0, React.createElement)(b, {
        ..._G(b, l),
        height: e.size,
        index: e.index,
        key: r,
        type: e.type || `item`,
        ...(e.type === `group` ? {} : {
          groupIndex: e.groupIndex
        })
      }) : e.type === `group` ? (0, React.createElement)(C, {
        ..._G(C, l),
        "data-index": n,
        "data-item-index": e.index,
        "data-known-size": e.size,
        key: r,
        style: XMn
      }, u(e.index, l)) : (0, React.createElement)(S, {
        ..._G(S, l),
        ...rNn(S, e.data),
        "data-index": n,
        "data-item-group-index": e.groupIndex,
        "data-item-index": e.index,
        "data-known-size": e.size,
        key: r,
        style: h ? QMn : ZMn
      }, E ? c(e.index, e.groupIndex, e.data, l) : c(e.index, e.data, l));
    })
  });
});
var eNn = {
  height: `100%`,
  outline: `none`,
  overflowY: `auto`,
  position: `relative`,
  WebkitOverflowScrolling: `touch`
};
var tNn = {
  outline: `none`,
  overflowX: `auto`,
  position: `relative`
};
var gG = e => ({
  height: `100%`,
  position: `absolute`,
  top: 0,
  width: `100%`,
  ...(e ? {
    display: `flex`,
    flexDirection: `column`
  } : {})
});
var nNn = {
  position: KMn(),
  top: 0,
  width: `100%`,
  zIndex: 1
};
function _G(e, t) {
  if (typeof e != `string`) return {
    context: t
  };
}

function rNn(e, t) {
  return {
    item: typeof e == `string` ? void 0 : t
  };
}

var VirtualHeader = React.memo(function () {
  let e = vG(`HeaderComponent`),
    t = yG(`headerHeight`),
    n = vG(`HeaderFooterTag`),
    r = VW(React.useMemo(() => e => {
      t(eG(e, `height`));
    }, [t]), true, vG(`skipAnimationFrameInResizeObserver`)),
    i = vG(`context`);
  return e ? jsxRuntime.jsx(n, {
    ref: r,
    children: jsxRuntime.jsx(e, {
      ..._G(e, i)
    })
  }) : null;
});
var VirtualFooter = React.memo(function () {
  let e = vG(`FooterComponent`),
    t = yG(`footerHeight`),
    n = vG(`HeaderFooterTag`),
    r = VW(React.useMemo(() => e => {
      t(eG(e, `height`));
    }, [t]), true, vG(`skipAnimationFrameInResizeObserver`)),
    i = vG(`context`);
  return e ? jsxRuntime.jsx(n, {
    ref: r,
    children: jsxRuntime.jsx(e, {
      ..._G(e, i)
    })
  }) : null;
});
function VirtualScroller({
  useEmitter: e,
  useEmitterValue: t,
  usePublisher: n
}) {
  return React.memo(function ({
    children: r,
    style: i,
    context: a,
    ...o
  }) {
    let s = n(`scrollContainerState`),
      c = t(`ScrollerComponent`),
      l = n(`smoothScrollTargetReached`),
      u = t(`scrollerRef`),
      d = t(`horizontalDirection`) || false,
      {
        scrollByCallback: f,
        scrollerRef: p,
        scrollToCallback: m
      } = UMn(s, l, c, u, void 0, d);
    return e(`scrollTo`, m), e(`scrollBy`, f), jsxRuntime.jsx(c, {
      "data-testid": `virtuoso-scroller`,
      "data-virtuoso-scroller": true,
      ref: p,
      style: {
        ...(d ? tNn : eNn),
        ...i
      },
      tabIndex: 0,
      ...o,
      ..._G(c, a),
      children: r
    });
  });
}

function WindowScroller({
  useEmitter: e,
  useEmitterValue: t,
  usePublisher: n
}) {
  return React.memo(function ({
    children: r,
    style: i,
    context: a,
    ...o
  }) {
    let s = n(`windowScrollContainerState`),
      c = t(`ScrollerComponent`),
      l = n(`smoothScrollTargetReached`),
      u = t(`totalListHeight`),
      d = t(`deviation`),
      f = t(`customScrollParent`),
      p = React.useRef(null),
      {
        scrollByCallback: m,
        scrollerRef: h,
        scrollToCallback: g
      } = UMn(s, l, c, t(`scrollerRef`), f);
    return BMn(() => (h.current = f || p.current?.ownerDocument.defaultView, () => {
      h.current = null;
    }), [h, f]), e(`windowScrollTo`, g), e(`scrollBy`, m), jsxRuntime.jsx(c, {
      ref: p,
      "data-virtuoso-scroller": true,
      style: {
        position: `relative`,
        ...i,
        ...(u === 0 ? {} : {
          height: u + d
        })
      },
      ...o,
      ..._G(c, a),
      children: r
    });
  });
}

var ListViewport = ({
  children: e
}) => {
  let t = React.useContext(hG),
    n = yG(`viewportHeight`),
    r = yG(`fixedItemHeight`),
    i = vG(`alignToBottom`),
    a = vG(`horizontalDirection`),
    o = VW(React.useMemo(() => mW(n, e => eG(e, a ? `width` : `height`)), [n, a]), true, vG(`skipAnimationFrameInResizeObserver`));
  return React.useEffect(() => {
    t && (n(t.viewportHeight), r(t.itemHeight));
  }, [t, n, r]), <div data-viewport-type="element" ref={o} style={gG(i)}>{e}</div>;
};
var WindowViewport = ({
  children: e
}) => {
  let t = React.useContext(hG),
    n = yG(`windowViewportRect`),
    r = yG(`fixedItemHeight`),
    i = Sjn(n, vG(`customScrollParent`), vG(`skipAnimationFrameInResizeObserver`)),
    a = vG(`alignToBottom`);
  return React.useEffect(() => {
    t && (r(t.itemHeight), n({
      offsetTop: 0,
      visibleHeight: t.viewportHeight,
      visibleWidth: 100
    }));
  }, [t, n, r]), <div data-viewport-type="window" ref={i} style={gG(a)}>{e}</div>;
};
var ListWrapper = ({
  children: e
}) => {
  let t = vG(`TopItemListComponent`) || `div`,
    n = vG(`headerHeight`),
    r = {
      ...nNn,
      marginTop: `${n}px`
    },
    i = vG(`context`);
  return jsxRuntime.jsx(t, {
    style: r,
    ..._G(t, i),
    children: e
  });
};
var {
  Component: dNn,
  useEmitter: fNn,
  useEmitterValue: vG,
  usePublisher: yG
} = createVirtualList(JMn, {
  required: {},
  optional: {
    restoreStateFrom: `restoreStateFrom`,
    context: `context`,
    followOutput: `followOutput`,
    scrollIntoViewOnChange: `scrollIntoViewOnChange`,
    itemContent: `itemContent`,
    groupContent: `groupContent`,
    overscan: `overscan`,
    increaseViewportBy: `increaseViewportBy`,
    totalCount: `totalCount`,
    groupCounts: `groupCounts`,
    topItemCount: `topItemCount`,
    firstItemIndex: `firstItemIndex`,
    initialTopMostItemIndex: `initialTopMostItemIndex`,
    components: `components`,
    atBottomThreshold: `atBottomThreshold`,
    atTopThreshold: `atTopThreshold`,
    computeItemKey: `computeItemKey`,
    defaultItemHeight: `defaultItemHeight`,
    fixedItemHeight: `fixedItemHeight`,
    itemSize: `itemSize`,
    scrollSeekConfiguration: `scrollSeekConfiguration`,
    headerFooterTag: `HeaderFooterTag`,
    data: `data`,
    initialItemCount: `initialItemCount`,
    initialScrollTop: `initialScrollTop`,
    alignToBottom: `alignToBottom`,
    useWindowScroll: `useWindowScroll`,
    customScrollParent: `customScrollParent`,
    scrollerRef: `scrollerRef`,
    logLevel: `logLevel`,
    horizontalDirection: `horizontalDirection`,
    skipAnimationFrameInResizeObserver: `skipAnimationFrameInResizeObserver`
  },
  methods: {
    scrollToIndex: `scrollToIndex`,
    scrollIntoView: `scrollIntoView`,
    scrollTo: `scrollTo`,
    scrollBy: `scrollBy`,
    autoscrollToBottom: `autoscrollToBottom`,
    getState: `getState`
  },
  events: {
    isScrolling: `isScrolling`,
    endReached: `endReached`,
    startReached: `startReached`,
    rangeChanged: `rangeChanged`,
    atBottomStateChange: `atBottomStateChange`,
    atTopStateChange: `atTopStateChange`,
    totalListHeightChanged: `totalListHeightChanged`,
    itemsRendered: `itemsRendered`,
    groupIndices: `groupIndices`
  }
}, React.memo(function (e) {
  let t = vG(`useWindowScroll`),
    n = vG(`topItemsIndexes`).length > 0,
    r = vG(`customScrollParent`),
    i = vG(`context`);
  return jsxRuntime.jsxs(r || t ? mNn : pNn, {
    ...e,
    context: i,
    children: [n && <ListWrapper><VirtualItems showTopList /></ListWrapper>, jsxRuntime.jsxs(r || t ? WindowViewport : ListViewport, {
      children: [<VirtualHeader />, <VirtualItems />, <VirtualFooter />]
    })]
  });
}));
var pNn = VirtualScroller({
  useEmitter: fNn,
  useEmitterValue: vG,
  usePublisher: yG
});
var mNn = WindowScroller({
  useEmitter: fNn,
  useEmitterValue: vG,
  usePublisher: yG
});
var VirtualList = dNn;
var TableItems = IW(([e, t]) => ({
  ...e,
  ...t
}), _W(IMn, IW(() => {
  let e = MW(e => <td>{`Item $`}{e}</td>),
    t = MW(null),
    n = MW(e => <td colSpan={1e3}>{`Group `}{e}</td>),
    r = MW(null),
    i = MW(null),
    a = MW({}),
    o = MW(qMn),
    s = MW(hW),
    c = (e, t = null) => NW(DW(a, TW(t => t[e]), CW()), t);
  return {
    components: a,
    computeItemKey: o,
    context: t,
    EmptyPlaceholder: c(`EmptyPlaceholder`),
    FillerRow: c(`FillerRow`),
    fixedFooterContent: i,
    fixedHeaderContent: r,
    itemContent: e,
    groupContent: n,
    ScrollerComponent: c(`Scroller`, `div`),
    scrollerRef: s,
    ScrollSeekPlaceholder: c(`ScrollSeekPlaceholder`),
    TableBodyComponent: c(`TableBody`, `tbody`),
    TableComponent: c(`Table`, `table`),
    TableFooterComponent: c(`TableFoot`, `tfoot`),
    TableHeadComponent: c(`TableHead`, `thead`),
    TableRowComponent: c(`TableRow`, `tr`),
    GroupComponent: c(`Group`, `tr`)
  };
})));
var TableSpacer = ({
  height: e
}) => <tr><td style={{
    height: e
  }} /></tr>;
var TablePlaceholder = ({
  height: e
}) => <tr><td style={{
    border: 0,
    height: e,
    padding: 0
  }} /></tr>;
var yNn = {
  overflowAnchor: `none`
};
var bNn = {
  position: KMn(),
  zIndex: 2,
  overflowAnchor: `none`
};
var TableBody = React.memo(function ({
  showTopList: e = false
}) {
  let t = bG(`listState`),
    n = bG(`computeItemKey`),
    r = bG(`firstItemIndex`),
    i = bG(`context`),
    a = bG(`isSeeking`),
    o = bG(`fixedHeaderHeight`),
    s = bG(`groupIndices`).length > 0,
    c = bG(`itemContent`),
    l = bG(`groupContent`),
    u = bG(`ScrollSeekPlaceholder`) || TableSpacer,
    d = bG(`GroupComponent`),
    f = bG(`TableRowComponent`),
    p = (e ? t.topItems : []).reduce((e, t, n) => (n === 0 ? e.push(t.size) : e.push(e[n - 1] + t.size), e), []),
    m = (e ? t.topItems : t.items).map(t => {
      let m = t.originalIndex,
        h = n(m + r, t.data, i),
        g = e ? m === 0 ? 0 : p[m - 1] : 0;
      return a ? (0, React.createElement)(u, {
        ..._G(u, i),
        height: t.size,
        index: t.index,
        key: h,
        type: t.type || `item`
      }) : t.type === `group` ? (0, React.createElement)(d, {
        ..._G(d, i),
        "data-index": m,
        "data-item-index": t.index,
        "data-known-size": t.size,
        key: h,
        style: {
          ...bNn,
          top: o
        }
      }, l(t.index, i)) : (0, React.createElement)(f, {
        ..._G(f, i),
        ...rNn(f, t.data),
        "data-index": m,
        "data-item-index": t.index,
        "data-known-size": t.size,
        "data-item-group-index": t.groupIndex,
        key: h,
        style: e ? {
          ...bNn,
          top: o + g
        } : yNn
      }, s ? c(t.index, t.groupIndex, t.data, i) : c(t.index, t.data, i));
    });
  return <jsxRuntime.Fragment>{m}</jsxRuntime.Fragment>;
});
var TableScroller = React.memo(function () {
  let e = bG(`listState`),
    t = bG(`topItemsIndexes`).length > 0,
    n = xG(`sizeRanges`),
    r = bG(`useWindowScroll`),
    i = bG(`customScrollParent`),
    a = xG(`windowScrollContainerState`),
    o = xG(`scrollContainerState`),
    s = i || r ? a : o,
    c = bG(`trackItemSizes`),
    {
      callbackRef: l,
      ref: u
    } = yjn(n, bG(`itemSize`), c, s, bG(`log`), void 0, i, false, bG(`skipAnimationFrameInResizeObserver`)),
    [d, f] = React.useState(0);
  ENn(`deviation`, e => {
    d !== e && (u.current.style.marginTop = `${e}px`, f(e));
  });
  let p = bG(`EmptyPlaceholder`),
    m = bG(`FillerRow`) || TablePlaceholder,
    h = bG(`TableBodyComponent`),
    g = bG(`paddingTopAddition`),
    _ = bG(`statefulTotalCount`),
    v = bG(`context`);
  if (_ === 0 && p) return jsxRuntime.jsx(p, {
    ..._G(p, v)
  });
  let y = (t ? e.topItems : []).reduce((e, t) => e + t.size, 0),
    b = e.offsetTop + g + d - y,
    x = e.offsetBottom,
    S = b > 0 ? jsxRuntime.jsx(m, {
      context: v,
      height: b
    }, `padding-top`) : null,
    C = x > 0 ? jsxRuntime.jsx(m, {
      context: v,
      height: x
    }, `padding-bottom`) : null;
  return jsxRuntime.jsxs(h, {
    "data-testid": `virtuoso-item-list`,
    ref: l,
    ..._G(h, v),
    children: [S, t && <TableBody showTopList />, <TableBody />, C]
  });
});
var TableViewport = ({
  children: e
}) => {
  let t = React.useContext(hG),
    n = xG(`viewportHeight`),
    r = xG(`fixedItemHeight`),
    i = VW(React.useMemo(() => mW(n, e => eG(e, `height`)), [n]), true, bG(`skipAnimationFrameInResizeObserver`));
  return React.useEffect(() => {
    t && (n(t.viewportHeight), r(t.itemHeight));
  }, [t, n, r]), <div data-viewport-type="element" ref={i} style={gG(false)}>{e}</div>;
};
var WindowTableViewport = ({
  children: e
}) => {
  let t = React.useContext(hG),
    n = xG(`windowViewportRect`),
    r = xG(`fixedItemHeight`),
    i = Sjn(n, bG(`customScrollParent`), bG(`skipAnimationFrameInResizeObserver`));
  return React.useEffect(() => {
    t && (r(t.itemHeight), n({
      offsetTop: 0,
      visibleHeight: t.viewportHeight,
      visibleWidth: 100
    }));
  }, [t, n, r]), <div data-viewport-type="window" ref={i} style={gG(false)}>{e}</div>;
};
var {
  Component: TNn,
  useEmitter: ENn,
  useEmitterValue: bG,
  usePublisher: xG
} = createVirtualList(TableItems, {
  required: {},
  optional: {
    restoreStateFrom: `restoreStateFrom`,
    context: `context`,
    followOutput: `followOutput`,
    firstItemIndex: `firstItemIndex`,
    itemContent: `itemContent`,
    groupContent: `groupContent`,
    fixedHeaderContent: `fixedHeaderContent`,
    fixedFooterContent: `fixedFooterContent`,
    overscan: `overscan`,
    increaseViewportBy: `increaseViewportBy`,
    totalCount: `totalCount`,
    topItemCount: `topItemCount`,
    initialTopMostItemIndex: `initialTopMostItemIndex`,
    components: `components`,
    groupCounts: `groupCounts`,
    atBottomThreshold: `atBottomThreshold`,
    atTopThreshold: `atTopThreshold`,
    computeItemKey: `computeItemKey`,
    defaultItemHeight: `defaultItemHeight`,
    fixedItemHeight: `fixedItemHeight`,
    itemSize: `itemSize`,
    scrollSeekConfiguration: `scrollSeekConfiguration`,
    data: `data`,
    initialItemCount: `initialItemCount`,
    initialScrollTop: `initialScrollTop`,
    alignToBottom: `alignToBottom`,
    useWindowScroll: `useWindowScroll`,
    customScrollParent: `customScrollParent`,
    scrollerRef: `scrollerRef`,
    logLevel: `logLevel`
  },
  methods: {
    scrollToIndex: `scrollToIndex`,
    scrollIntoView: `scrollIntoView`,
    scrollTo: `scrollTo`,
    scrollBy: `scrollBy`,
    getState: `getState`
  },
  events: {
    isScrolling: `isScrolling`,
    endReached: `endReached`,
    startReached: `startReached`,
    rangeChanged: `rangeChanged`,
    atBottomStateChange: `atBottomStateChange`,
    atTopStateChange: `atTopStateChange`,
    totalListHeightChanged: `totalListHeightChanged`,
    itemsRendered: `itemsRendered`,
    groupIndices: `groupIndices`
  }
}, React.memo(function (e) {
  let t = bG(`useWindowScroll`),
    n = bG(`customScrollParent`),
    r = xG(`fixedHeaderHeight`),
    i = xG(`fixedFooterHeight`),
    a = bG(`fixedHeaderContent`),
    o = bG(`fixedFooterContent`),
    s = bG(`context`),
    c = VW(React.useMemo(() => mW(r, e => eG(e, `height`)), [r]), true, bG(`skipAnimationFrameInResizeObserver`)),
    l = VW(React.useMemo(() => mW(i, e => eG(e, `height`)), [i]), true, bG(`skipAnimationFrameInResizeObserver`)),
    u = n || t ? ONn : DNn,
    d = n || t ? WindowTableViewport : TableViewport,
    f = bG(`TableComponent`),
    p = bG(`TableHeadComponent`),
    m = bG(`TableFooterComponent`),
    h = a ? jsxRuntime.jsx(p, {
      ref: c,
      style: {
        position: `sticky`,
        top: 0,
        zIndex: 2
      },
      ..._G(p, s),
      children: a()
    }, `TableHead`) : null,
    g = o ? jsxRuntime.jsx(m, {
      ref: l,
      style: {
        bottom: 0,
        position: `sticky`,
        zIndex: 1
      },
      ..._G(m, s),
      children: o()
    }, `TableFoot`) : null;
  return jsxRuntime.jsx(u, {
    ...e,
    ..._G(u, s),
    children: jsxRuntime.jsx(d, {
      children: jsxRuntime.jsxs(f, {
        style: {
          borderSpacing: 0,
          overflowAnchor: `none`
        },
        ..._G(f, s),
        children: [h, <TableScroller key={`TableBody`} />, g]
      })
    })
  });
}));
var DNn = VirtualScroller({
  useEmitter: ENn,
  useEmitterValue: bG,
  usePublisher: xG
});
var ONn = WindowScroller({
  useEmitter: ENn,
  useEmitterValue: bG,
  usePublisher: xG
});
var kNn = {
  bottom: 0,
  itemHeight: 0,
  items: [],
  itemWidth: 0,
  offsetBottom: 0,
  offsetTop: 0,
  top: 0
};
var ANn = {
  bottom: 0,
  itemHeight: 0,
  items: [{
    index: 0
  }],
  itemWidth: 0,
  offsetBottom: 0,
  offsetTop: 0,
  top: 0
};
var {
  ceil: jNn,
  floor: SG,
  max: CG,
  min: MNn,
  round: NNn
} = Math;
function PNn(e, t, n) {
  return Array.from({
    length: t - e + 1
  }).map((t, r) => ({
    data: n === null ? null : n[r + e],
    index: r + e
  }));
}

function FNn(e) {
  return {
    ...ANn,
    items: e
  };
}

function wG(e, t) {
  return e && e.width === t.width && e.height === t.height;
}

function INn(e, t) {
  return e && e.column === t.column && e.row === t.row;
}

var LNn = IW(([{
  increaseViewportBy: e,
  listBoundary: t,
  overscan: n,
  visibleRange: r
}, {
  footerHeight: i,
  headerHeight: a,
  scrollBy: o,
  scrollContainerState: s,
  scrollTo: c,
  scrollTop: l,
  smoothScrollTargetReached: u,
  viewportHeight: d
}, f, p, {
  didMount: m,
  propsReady: h
}, {
  customScrollParent: g,
  useWindowScroll: _,
  windowScrollContainerState: v,
  windowScrollTo: y,
  windowViewportRect: b
}, x]) => {
  let S = MW(0),
    C = MW(0),
    w = MW(kNn),
    T = MW({
      height: 0,
      width: 0
    }),
    E = MW({
      height: 0,
      width: 0
    }),
    D = PW(),
    O = PW(),
    k = MW(0),
    A = MW(null),
    j = MW({
      column: 0,
      row: 0
    }),
    M = PW(),
    N = PW(),
    P = MW(false),
    F = MW(0),
    I = MW(true),
    L = MW(false),
    ee = MW(false);
  vW(DW(m, jW(F), wW(([e, t]) => !!t)), () => {
    yW(I, false);
  }), vW(DW(LW(m, I, E, T, F, L), wW(([e, t, n, r,, i]) => e && !t && n.height !== 0 && r.height !== 0 && !i)), ([,,,, e]) => {
    yW(L, true), aMn(1, () => {
      yW(D, e);
    }), SW(DW(l), () => {
      yW(t, [0, 0]), yW(I, true);
    });
  }), xW(DW(N, wW(e => e != null && e.scrollTop > 0), EW(0)), C), vW(DW(m, jW(N), wW(([, e]) => e != null)), ([, e]) => {
    e && (yW(T, e.viewport), yW(E, e.item), yW(j, e.gap), e.scrollTop > 0 && (yW(P, true), SW(DW(l, kW(1)), e => {
      yW(P, false);
    }), yW(c, {
      top: e.scrollTop
    })));
  }), xW(DW(T, TW(({
    height: e
  }) => e)), d), xW(DW(LW(RW(T, wG), RW(E, wG), RW(j, (e, t) => e && e.column === t.column && e.row === t.row), RW(l)), TW(([e, t, n, r]) => ({
    gap: n,
    item: t,
    scrollTop: r,
    viewport: e
  }))), M), xW(DW(LW(RW(S), r, RW(j, INn), RW(E, wG), RW(T, wG), RW(A), RW(C), RW(P), RW(I), RW(F)), wW(([,,,,,,, e]) => !e), TW(([e, [t, n], r, i, a, o, s,, c, l]) => {
    let {
        column: u,
        row: d
      } = r,
      {
        height: f,
        width: p
      } = i,
      {
        width: m
      } = a;
    if (s === 0 && (e === 0 || m === 0)) return kNn;
    if (p === 0) {
      let t = oMn(l, e);
      return FNn(PNn(t, t + Math.max(s - 1, 0), o));
    }
    let h = RNn(m, p, u),
      g,
      _;
    c ? t === 0 && n === 0 && s > 0 ? (g = 0, _ = s - 1) : (g = h * SG((t + d) / (f + d)), _ = h * jNn((n + d) / (f + d)) - 1, _ = MNn(e - 1, CG(_, h - 1)), g = MNn(_, CG(0, g))) : (g = 0, _ = -1);
    let v = PNn(g, _, o),
      {
        bottom: y,
        top: b
      } = zNn(a, r, i, v),
      x = jNn(e / h);
    return {
      bottom: y,
      itemHeight: f,
      items: v,
      itemWidth: p,
      offsetBottom: x * f + (x - 1) * d - y,
      offsetTop: b,
      top: b
    };
  })), w), xW(DW(A, wW(e => e !== null), TW(e => e.length)), S), xW(DW(LW(T, E, w, j), wW(([e, t, {
    items: n
  }]) => n.length > 0 && t.height !== 0 && e.height !== 0), TW(([e, t, {
    items: n
  }, r]) => {
    let {
      bottom: i,
      top: a
    } = zNn(e, r, t, n);
    return [a, i];
  }), CW(QW)), t);
  let te = MW(false);
  xW(DW(l, jW(te), TW(([e, t]) => t || e !== 0)), te);
  let R = FW(DW(LW(w, S), wW(([{
      items: e
    }]) => e.length > 0), jW(te), wW(([[e, t], n]) => {
      let r = e.items[e.items.length - 1].index === t - 1;
      return (n || e.bottom > 0 && e.itemHeight > 0 && e.offsetBottom === 0 && e.items.length === t) && r;
    }), TW(([[, e]]) => e - 1), CW())),
    ne = FW(DW(RW(w), wW(({
      items: e
    }) => e.length > 0 && e[0].index === 0), EW(0), CW())),
    re = FW(DW(RW(w), jW(P), wW(([{
      items: e
    }, t]) => e.length > 0 && !t), TW(([{
      items: e
    }]) => ({
      endIndex: e[e.length - 1].index,
      startIndex: e[0].index
    })), CW(Fjn), AW(0)));
  xW(re, p.scrollSeekRangeChanged), xW(DW(D, jW(T, E, S, j), TW(([e, t, n, r, i]) => {
    let a = rMn(e),
      {
        align: o,
        behavior: s,
        offset: c
      } = a,
      l = a.index;
    l === `LAST` && (l = r - 1), l = CG(0, l, MNn(r - 1, l));
    let u = BNn(t, i, n, l);
    return o === `end` ? u = NNn(u - t.height + n.height) : o === `center` && (u = NNn(u - t.height / 2 + n.height / 2)), c && (u += c), {
      behavior: s,
      top: u
    };
  })), c);
  let ie = NW(DW(w, TW(e => e.offsetBottom + e.bottom)), 0);
  return xW(DW(b, TW(e => ({
    height: e.visibleHeight,
    width: e.visibleWidth
  }))), T), {
    customScrollParent: g,
    data: A,
    deviation: k,
    footerHeight: i,
    gap: j,
    headerHeight: a,
    increaseViewportBy: e,
    initialItemCount: C,
    itemDimensions: E,
    overscan: n,
    restoreStateFrom: N,
    scrollBy: o,
    scrollContainerState: s,
    scrollHeight: O,
    scrollTo: c,
    scrollToIndex: D,
    scrollTop: l,
    smoothScrollTargetReached: u,
    totalCount: S,
    useWindowScroll: _,
    viewportDimensions: T,
    windowScrollContainerState: v,
    windowScrollTo: y,
    windowViewportRect: b,
    ...p,
    gridState: w,
    horizontalDirection: ee,
    initialTopMostItemIndex: F,
    totalListHeight: ie,
    ...f,
    endReached: R,
    propsReady: h,
    rangeChanged: re,
    startReached: ne,
    stateChanged: M,
    stateRestoreInProgress: P,
    ...x
  };
}, _W(mMn, HW, lG, kMn, iG, AMn, BW));
function RNn(e, t, n) {
  return CG(1, SG((e + n) / (SG(t) + n)));
}

function zNn(e, t, n, r) {
  let {
    height: i
  } = n;
  if (i === void 0 || r.length === 0) return {
    bottom: 0,
    top: 0
  };
  let a = BNn(e, t, n, r[0].index);
  return {
    bottom: BNn(e, t, n, r[r.length - 1].index) + i,
    top: a
  };
}

function BNn(e, t, n, r) {
  let i = SG(r / RNn(e.width, n.width, t.column)),
    a = i * n.height + CG(0, i - 1) * t.row;
  return a > 0 ? a + t.row : a;
}

var VNn = IW(([e, t]) => ({
  ...e,
  ...t
}), _W(LNn, IW(() => {
  let e = MW(e => `Item ${e}`),
    t = MW({}),
    n = MW(null),
    r = MW(`virtuoso-grid-item`),
    i = MW(`virtuoso-grid-list`),
    a = MW(qMn),
    o = MW(`div`),
    s = MW(hW),
    c = (e, n = null) => NW(DW(t, TW(t => t[e]), CW()), n),
    l = MW(false),
    u = MW(false);
  return xW(RW(u), l), {
    components: t,
    computeItemKey: a,
    context: n,
    FooterComponent: c(`Footer`),
    HeaderComponent: c(`Header`),
    headerFooterTag: o,
    itemClassName: r,
    ItemComponent: c(`Item`, `div`),
    itemContent: e,
    listClassName: i,
    ListComponent: c(`List`, `div`),
    readyStateChanged: l,
    reportReadyState: u,
    ScrollerComponent: c(`Scroller`, `div`),
    scrollerRef: s,
    ScrollSeekPlaceholder: c(`ScrollSeekPlaceholder`, `div`)
  };
})));
var GridItems = React.memo(function () {
  let e = TG(`gridState`),
    t = TG(`listClassName`),
    n = TG(`itemClassName`),
    r = TG(`itemContent`),
    i = TG(`computeItemKey`),
    a = TG(`isSeeking`),
    o = EG(`scrollHeight`),
    s = TG(`ItemComponent`),
    c = TG(`ListComponent`),
    l = TG(`ScrollSeekPlaceholder`),
    u = TG(`context`),
    d = EG(`itemDimensions`),
    f = EG(`gap`),
    p = TG(`log`),
    m = TG(`stateRestoreInProgress`),
    h = EG(`reportReadyState`),
    g = VW(React.useMemo(() => e => {
      let t = e.parentElement.parentElement.scrollHeight;
      o(t);
      let n = e.firstChild;
      if (n) {
        let {
          height: e,
          width: t
        } = n.getBoundingClientRect();
        d({
          height: e,
          width: t
        });
      }
      f({
        column: ZNn(`column-gap`, getComputedStyle(e).columnGap, p),
        row: ZNn(`row-gap`, getComputedStyle(e).rowGap, p)
      });
    }, [o, d, f, p]), true, false);
  return BMn(() => {
    e.itemHeight > 0 && e.itemWidth > 0 && h(true);
  }, [e]), m ? null : jsxRuntime.jsx(c, {
    className: t,
    ref: g,
    ..._G(c, u),
    "data-testid": `virtuoso-item-list`,
    style: {
      paddingBottom: e.offsetBottom,
      paddingTop: e.offsetTop
    },
    children: e.items.map(t => {
      let o = i(t.index, t.data, u);
      return a ? jsxRuntime.jsx(l, {
        ..._G(l, u),
        height: e.itemHeight,
        index: t.index,
        width: e.itemWidth
      }, o) : (0, React.createElement)(s, {
        ..._G(s, u),
        className: n,
        "data-index": t.index,
        key: o
      }, r(t.index, t.data, u));
    })
  });
});
var GridHeader = React.memo(function () {
  let e = TG(`HeaderComponent`),
    t = EG(`headerHeight`),
    n = TG(`headerFooterTag`),
    r = VW(React.useMemo(() => e => {
      t(eG(e, `height`));
    }, [t]), true, false),
    i = TG(`context`);
  return e ? jsxRuntime.jsx(n, {
    ref: r,
    children: jsxRuntime.jsx(e, {
      ..._G(e, i)
    })
  }) : null;
});
var GridFooter = React.memo(function () {
  let e = TG(`FooterComponent`),
    t = EG(`footerHeight`),
    n = TG(`headerFooterTag`),
    r = VW(React.useMemo(() => e => {
      t(eG(e, `height`));
    }, [t]), true, false),
    i = TG(`context`);
  return e ? jsxRuntime.jsx(n, {
    ref: r,
    children: jsxRuntime.jsx(e, {
      ..._G(e, i)
    })
  }) : null;
});
var GridViewport = ({
  children: e
}) => {
  let t = React.useContext(zMn),
    n = EG(`itemDimensions`),
    r = EG(`viewportDimensions`),
    i = VW(React.useMemo(() => e => {
      r(e.getBoundingClientRect());
    }, [r]), true, false);
  return React.useEffect(() => {
    t && (r({
      height: t.viewportHeight,
      width: t.viewportWidth
    }), n({
      height: t.itemHeight,
      width: t.itemWidth
    }));
  }, [t, r, n]), <div ref={i} style={gG(false)}>{e}</div>;
};
var WindowGridViewport = ({
  children: e
}) => {
  let t = React.useContext(zMn),
    n = EG(`windowViewportRect`),
    r = EG(`itemDimensions`),
    i = Sjn(n, TG(`customScrollParent`), false);
  return React.useEffect(() => {
    t && (r({
      height: t.itemHeight,
      width: t.itemWidth
    }), n({
      offsetTop: 0,
      visibleHeight: t.viewportHeight,
      visibleWidth: t.viewportWidth
    }));
  }, [t, n, r]), <div ref={i} style={gG(false)}>{e}</div>;
};
var {
  Component: qNn,
  useEmitter: JNn,
  useEmitterValue: TG,
  usePublisher: EG
} = createVirtualList(VNn, {
  optional: {
    context: `context`,
    totalCount: `totalCount`,
    overscan: `overscan`,
    itemContent: `itemContent`,
    components: `components`,
    computeItemKey: `computeItemKey`,
    data: `data`,
    initialItemCount: `initialItemCount`,
    scrollSeekConfiguration: `scrollSeekConfiguration`,
    headerFooterTag: `headerFooterTag`,
    listClassName: `listClassName`,
    itemClassName: `itemClassName`,
    useWindowScroll: `useWindowScroll`,
    customScrollParent: `customScrollParent`,
    scrollerRef: `scrollerRef`,
    logLevel: `logLevel`,
    restoreStateFrom: `restoreStateFrom`,
    initialTopMostItemIndex: `initialTopMostItemIndex`,
    increaseViewportBy: `increaseViewportBy`
  },
  methods: {
    scrollTo: `scrollTo`,
    scrollBy: `scrollBy`,
    scrollToIndex: `scrollToIndex`
  },
  events: {
    isScrolling: `isScrolling`,
    endReached: `endReached`,
    startReached: `startReached`,
    rangeChanged: `rangeChanged`,
    atBottomStateChange: `atBottomStateChange`,
    atTopStateChange: `atTopStateChange`,
    stateChanged: `stateChanged`,
    readyStateChanged: `readyStateChanged`
  }
}, React.memo(function ({
  ...e
}) {
  let t = TG(`useWindowScroll`),
    n = TG(`customScrollParent`),
    r = n || t ? XNn : YNn,
    i = n || t ? WindowGridViewport : GridViewport,
    a = TG(`context`);
  return jsxRuntime.jsx(r, {
    ...e,
    ..._G(r, a),
    children: jsxRuntime.jsxs(i, {
      children: [<GridHeader />, <GridItems />, <GridFooter />]
    })
  });
}));
var YNn = VirtualScroller({
  useEmitter: JNn,
  useEmitterValue: TG,
  usePublisher: EG
});
var XNn = WindowScroller({
  useEmitter: JNn,
  useEmitterValue: TG,
  usePublisher: EG
});
function ZNn(e, t, n) {
  return t !== `normal` && !(t != null && t.endsWith(`px`)) && n(`${e} was not resolved to pixel value correctly`, t, zW.WARN), t === `normal` ? 0 : parseInt(t ?? `0`, 10);
}

var VirtualGrid = qNn;

export { VirtualGrid, VirtualList, uW };
