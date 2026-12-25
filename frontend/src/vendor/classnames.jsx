import { Fi, Hi, Hx, createCommonJS, t6, toESModule } from "../runtime.js";

function Vjt(e) {
  var t,
    n,
    r = ``;
  if (typeof e == `string` || typeof e == `number`) r += e;else if (typeof e == `object`) {
    if (Array.isArray(e)) {
      var i = e.length;
      for (t = 0; t < i; t++) e[t] && (n = Vjt(e[t])) && (r && (r += ` `), r += n);
    } else for (n in e) e[n] && (r && (r += ` `), r += n);
  }
  return r;
}

function MO() {
  for (var e, t, n = 0, r = ``, i = arguments.length; n < i; n++) (e = arguments[n]) && (t = Vjt(e)) && (r && (r += ` `), r += t);
  return r;
}

var Hjt = (e, t) => {
  let n = Array(e.length + t.length);
  for (let t = 0; t < e.length; t++) n[t] = e[t];
  for (let r = 0; r < t.length; r++) n[e.length + r] = t[r];
  return n;
};
var Ujt = (e, t) => ({
  classGroupId: e,
  validator: t
});
var Wjt = (e = new Map(), t = null, n) => ({
  nextPart: e,
  validators: t,
  classGroupId: n
});
var NO = `-`;
var Gjt = [];
var Kjt = `arbitrary..`;
var qjt = e => {
  let t = Xjt(e),
    {
      conflictingClassGroups: n,
      conflictingClassGroupModifiers: r
    } = e;
  return {
    getClassGroupId: e => {
      if (e.startsWith(`[`) && e.endsWith(`]`)) return Yjt(e);
      let n = e.split(NO);
      return Jjt(n, +(n[0] === `` && n.length > 1), t);
    },
    getConflictingClassGroupIds: (e, t) => {
      if (t) {
        let t = r[e],
          i = n[e];
        return t ? i ? Hjt(i, t) : t : i || Gjt;
      }
      return n[e] || Gjt;
    }
  };
};
var Jjt = (e, t, n) => {
  if (e.length - t === 0) return n.classGroupId;
  let r = e[t],
    i = n.nextPart.get(r);
  if (i) {
    let n = Jjt(e, t + 1, i);
    if (n) return n;
  }
  let a = n.validators;
  if (a === null) return;
  let o = t === 0 ? e.join(NO) : e.slice(t).join(NO),
    s = a.length;
  for (let e = 0; e < s; e++) {
    let t = a[e];
    if (t.validator(o)) return t.classGroupId;
  }
};
var Yjt = e => e.slice(1, -1).indexOf(`:`) === -1 ? void 0 : (() => {
  let t = e.slice(1, -1),
    n = t.indexOf(`:`),
    r = t.slice(0, n);
  return r ? Kjt + r : void 0;
})();
var Xjt = e => {
  let {
    theme: t,
    classGroups: n
  } = e;
  return Zjt(n, t);
};
var Zjt = (e, t) => {
  let n = Wjt();
  for (let r in e) Qjt(e[r], n, r, t);
  return n;
};
var Qjt = (e, t, n, r) => {
  let i = e.length;
  for (let a = 0; a < i; a++) $jt(e[a], t, n, r);
};
var $jt = (e, t, n, r) => {
  typeof e == `string` ? eMt(e, t, n) : typeof e == `function` ? tMt(e, t, n, r) : nMt(e, t, n, r);
};
var eMt = (e, t, n) => {
  let r = e === `` ? t : rMt(t, e);
  r.classGroupId = n;
};
var tMt = (e, t, n, r) => {
  iMt(e) ? Qjt(e(r), t, n, r) : (t.validators === null && (t.validators = []), t.validators.push(Ujt(n, e)));
};
var nMt = (e, t, n, r) => {
  let i = Object.entries(e),
    a = i.length;
  for (let e = 0; e < a; e++) {
    let [a, o] = i[e];
    Qjt(o, rMt(t, a), n, r);
  }
};
var rMt = (e, t) => {
  let n = e,
    r = t.split(NO),
    i = r.length;
  for (let e = 0; e < i; e++) {
    let t = r[e],
      i = n.nextPart.get(t);
    i || (i = Wjt(), n.nextPart.set(t, i)), n = i;
  }
  return n;
};
var iMt = e => `isThemeGetter` in e && e.isThemeGetter === true;
var aMt = e => {
  if (e < 1) return {
    get: () => void 0,
    set: () => {}
  };
  let t = 0,
    n = Object.create(null),
    r = Object.create(null),
    i = (i, a) => {
      n[i] = a, t++, t > e && (t = 0, r = n, n = Object.create(null));
    };
  return {
    get(e) {
      let t = n[e];
      if (t !== void 0) return t;
      if ((t = r[e]) !== void 0) return i(e, t), t;
    },
    set(e, t) {
      e in n ? n[e] = t : i(e, t);
    }
  };
};
var oMt = `!`;
var sMt = `:`;
var cMt = [];
var lMt = (e, t, n, r, i) => ({
  modifiers: e,
  hasImportantModifier: t,
  baseClassName: n,
  maybePostfixModifierPosition: r,
  isExternal: i
});
var uMt = e => {
  let {
      prefix: t,
      experimentalParseClassName: n
    } = e,
    r = e => {
      let t = [],
        n = 0,
        r = 0,
        i = 0,
        a,
        o = e.length;
      for (let s = 0; s < o; s++) {
        let o = e[s];
        if (n === 0 && r === 0) {
          if (o === sMt) {
            t.push(e.slice(i, s)), i = s + 1;
            continue;
          }
          if (o === `/`) {
            a = s;
            continue;
          }
        }
        o === `[` ? n++ : o === `]` ? n-- : o === `(` ? r++ : o === `)` && r--;
      }
      let s = t.length === 0 ? e : e.slice(i),
        c = s,
        l = false;
      s.endsWith(oMt) ? (c = s.slice(0, -1), l = true) : s.startsWith(oMt) && (c = s.slice(1), l = true);
      let u = a && a > i ? a - i : void 0;
      return lMt(t, l, c, u);
    };
  if (t) {
    let e = t + sMt,
      n = r;
    r = t => t.startsWith(e) ? n(t.slice(e.length)) : lMt(cMt, false, t, void 0, true);
  }
  if (n) {
    let e = r;
    r = t => n({
      className: t,
      parseClassName: e
    });
  }
  return r;
};
var dMt = e => {
  let t = new Map();
  return e.orderSensitiveModifiers.forEach((e, n) => {
    t.set(e, 1e6 + n);
  }), e => {
    let n = [],
      r = [];
    for (let i = 0; i < e.length; i++) {
      let a = e[i],
        o = a[0] === `[`,
        s = t.has(a);
      o || s ? (r.length > 0 && (r.sort(), n.push(...r), r = []), n.push(a)) : r.push(a);
    }
    return r.length > 0 && (r.sort(), n.push(...r)), n;
  };
};
var fMt = e => ({
  cache: aMt(e.cacheSize),
  parseClassName: uMt(e),
  sortModifiers: dMt(e),
  postfixLookupClassGroupIds: pMt(e),
  ...qjt(e)
});
var pMt = e => {
  let t = Object.create(null),
    n = e.postfixLookupClassGroups;
  if (n) for (let e = 0; e < n.length; e++) t[n[e]] = true;
  return t;
};
var mMt = /\s+/;
var hMt = (e, t) => {
  let {
      parseClassName: n,
      getClassGroupId: r,
      getConflictingClassGroupIds: i,
      sortModifiers: a,
      postfixLookupClassGroupIds: o
    } = t,
    s = [],
    c = e.trim().split(mMt),
    l = ``;
  for (let e = c.length - 1; e >= 0; --e) {
    let t = c[e],
      {
        isExternal: u,
        modifiers: d,
        hasImportantModifier: f,
        baseClassName: p,
        maybePostfixModifierPosition: m
      } = n(t);
    if (u) {
      l = t + (l.length > 0 ? ` ` + l : l);
      continue;
    }
    let h = !!m,
      g;
    if (h) {
      g = r(p.substring(0, m));
      let e = g && o[g] ? r(p) : void 0;
      e && e !== g && (g = e, h = false);
    } else g = r(p);
    if (!g) {
      if (!h || (g = r(p), !g)) {
        l = t + (l.length > 0 ? ` ` + l : l);
        continue;
      }
      h = false;
    }
    let _ = d.length === 0 ? `` : d.length === 1 ? d[0] : a(d).join(`:`),
      v = f ? _ + oMt : _,
      y = v + g;
    if (s.indexOf(y) > -1) continue;
    s.push(y);
    let b = i(g, h);
    for (let e = 0; e < b.length; ++e) {
      let t = b[e];
      s.push(v + t);
    }
    l = t + (l.length > 0 ? ` ` + l : l);
  }
  return l;
};
var gMt = (...e) => {
  let t = 0,
    n,
    r,
    i = ``;
  for (; t < e.length;) (n = e[t++]) && (r = _Mt(n)) && (i && (i += ` `), i += r);
  return i;
};
var _Mt = e => {
  if (typeof e == `string`) return e;
  let t,
    n = ``;
  for (let r = 0; r < e.length; r++) e[r] && (t = _Mt(e[r])) && (n && (n += ` `), n += t);
  return n;
};
var vMt = (e, ...t) => {
  let n,
    r,
    i,
    a,
    o = o => (n = fMt(t.reduce((e, t) => t(e), e())), r = n.cache.get, i = n.cache.set, a = s, s(o)),
    s = e => {
      let t = r(e);
      if (t) return t;
      let a = hMt(e, n);
      return i(e, a), a;
    };
  return a = o, (...e) => a(gMt(...e));
};
var yMt = [];
var PO = e => {
  let t = t => t[e] || yMt;
  return t.isThemeGetter = true, t;
};
var bMt = /^\[(?:(\w[\w-]*):)?(.+)\]$/i;
var xMt = /^\((?:(\w[\w-]*):)?(.+)\)$/i;
var SMt = /^\d+(?:\.\d+)?\/\d+(?:\.\d+)?$/;
var CMt = /^(\d+(\.\d+)?)?(xs|sm|md|lg|xl)$/;
var wMt = /\d+(%|px|r?em|[sdl]?v([hwib]|min|max)|pt|pc|in|cm|mm|cap|ch|ex|r?lh|cq(w|h|i|b|min|max))|\b(calc|min|max|clamp)\(.+\)|^0$/;
var TMt = /^(rgba?|hsla?|hwb|(ok)?(lab|lch)|color-mix)\(.+\)$/;
var EMt = /^(inset_)?-?((\d+)?\.?(\d+)[a-z]+|0)_-?((\d+)?\.?(\d+)[a-z]+|0)/;
var DMt = /^(url|image|image-set|cross-fade|element|(repeating-)?(linear|radial|conic)-gradient)\(.+\)$/;
var FO = e => SMt.test(e);
var IO = e => !!e && !Number.isNaN(Number(e));
var LO = e => !!e && Number.isInteger(Number(e));
var OMt = e => e.endsWith(`%`) && IO(e.slice(0, -1));
var RO = e => CMt.test(e);
var kMt = () => true;
var AMt = e => wMt.test(e) && !TMt.test(e);
var jMt = () => false;
var MMt = e => EMt.test(e);
var NMt = e => DMt.test(e);
var PMt = e => !zO(e) && !HO(e);
var FMt = e => e.startsWith(`@container`) && (e[10] === `/` && e[11] !== void 0 || e[11] === `s` && e[16] !== void 0 && e.startsWith(`-size/`, 10) || e[11] === `n` && e[18] !== void 0 && e.startsWith(`-normal/`, 10));
var IMt = e => GO(e, YMt, jMt);
var zO = e => bMt.test(e);
var BO = e => GO(e, XMt, AMt);
var LMt = e => GO(e, ZMt, IO);
var RMt = e => GO(e, $Mt, kMt);
var zMt = e => GO(e, QMt, jMt);
var BMt = e => GO(e, qMt, jMt);
var VMt = e => GO(e, JMt, NMt);
var VO = e => GO(e, eNt, MMt);
var HO = e => xMt.test(e);
var UO = e => KO(e, XMt);
var HMt = e => KO(e, QMt);
var UMt = e => KO(e, qMt);
var WMt = e => KO(e, YMt);
var GMt = e => KO(e, JMt);
var WO = e => KO(e, eNt, true);
var KMt = e => KO(e, $Mt, true);
var GO = (e, t, n) => {
  let r = bMt.exec(e);
  return r ? r[1] ? t(r[1]) : n(r[2]) : false;
};
var KO = (e, t, n = false) => {
  let r = xMt.exec(e);
  return r ? r[1] ? t(r[1]) : n : false;
};
var qMt = e => e === `position` || e === `percentage`;
var JMt = e => e === `image` || e === `url`;
var YMt = e => e === `length` || e === `size` || e === `bg-size`;
var XMt = e => e === `length`;
var ZMt = e => e === `number`;
var QMt = e => e === `family-name`;
var $Mt = e => e === `number` || e === `weight`;
var eNt = e => e === `shadow`;
var tNt = () => {
  let e = PO(`color`),
    t = PO(`font`),
    n = PO(`text`),
    r = PO(`font-weight`),
    i = PO(`tracking`),
    a = PO(`leading`),
    o = PO(`breakpoint`),
    s = PO(`container`),
    c = PO(`spacing`),
    l = PO(`radius`),
    u = PO(`shadow`),
    d = PO(`inset-shadow`),
    f = PO(`text-shadow`),
    p = PO(`drop-shadow`),
    m = PO(`blur`),
    h = PO(`perspective`),
    g = PO(`aspect`),
    _ = PO(`ease`),
    v = PO(`animate`),
    y = () => [`auto`, `avoid`, `all`, `avoid-page`, `page`, `left`, `right`, `column`],
    b = () => [`center`, `top`, `bottom`, `left`, `right`, `top-left`, `left-top`, `top-right`, `right-top`, `bottom-right`, `right-bottom`, `bottom-left`, `left-bottom`],
    x = () => [...b(), HO, zO],
    S = () => [`auto`, `hidden`, `clip`, `visible`, `scroll`],
    C = () => [`auto`, `contain`, `none`],
    w = () => [HO, zO, c],
    T = () => [FO, `full`, `auto`, ...w()],
    E = () => [LO, `none`, `subgrid`, HO, zO],
    D = () => [`auto`, {
      span: [`full`, LO, HO, zO]
    }, LO, HO, zO],
    O = () => [LO, `auto`, HO, zO],
    k = () => [`auto`, `min`, `max`, `fr`, HO, zO],
    A = () => [`start`, `end`, `center`, `between`, `around`, `evenly`, `stretch`, `baseline`, `center-safe`, `end-safe`],
    j = () => [`start`, `end`, `center`, `stretch`, `center-safe`, `end-safe`],
    M = () => [`auto`, ...w()],
    N = () => [FO, `auto`, `full`, `dvw`, `dvh`, `lvw`, `lvh`, `svw`, `svh`, `min`, `max`, `fit`, ...w()],
    P = () => [FO, `screen`, `full`, `dvw`, `lvw`, `svw`, `min`, `max`, `fit`, ...w()],
    F = () => [FO, `screen`, `full`, `lh`, `dvh`, `lvh`, `svh`, `min`, `max`, `fit`, ...w()],
    I = () => [e, HO, zO],
    L = () => [...b(), UMt, BMt, {
      position: [HO, zO]
    }],
    ee = () => [`no-repeat`, {
      repeat: [``, `x`, `y`, `space`, `round`]
    }],
    te = () => [`auto`, `cover`, `contain`, WMt, IMt, {
      size: [HO, zO]
    }],
    R = () => [OMt, UO, BO],
    ne = () => [``, `none`, `full`, l, HO, zO],
    re = () => [``, IO, UO, BO],
    ie = () => [`solid`, `dashed`, `dotted`, `double`],
    ae = () => [`normal`, `multiply`, `screen`, `overlay`, `darken`, `lighten`, `color-dodge`, `color-burn`, `hard-light`, `soft-light`, `difference`, `exclusion`, `hue`, `saturation`, `color`, `luminosity`],
    oe = () => [IO, OMt, UMt, BMt],
    se = () => [``, `none`, m, HO, zO],
    ce = () => [`none`, IO, HO, zO],
    le = () => [`none`, IO, HO, zO],
    ue = () => [IO, HO, zO],
    de = () => [FO, `full`, ...w()];
  return {
    cacheSize: 500,
    theme: {
      animate: [`spin`, `ping`, `pulse`, `bounce`],
      aspect: [`video`],
      blur: [RO],
      breakpoint: [RO],
      color: [kMt],
      container: [RO],
      "drop-shadow": [RO],
      ease: [`in`, `out`, `in-out`],
      font: [PMt],
      "font-weight": [`thin`, `extralight`, `light`, `normal`, `medium`, `semibold`, `bold`, `extrabold`, `black`],
      "inset-shadow": [RO],
      leading: [`none`, `tight`, `snug`, `normal`, `relaxed`, `loose`],
      perspective: [`dramatic`, `near`, `normal`, `midrange`, `distant`, `none`],
      radius: [RO],
      shadow: [RO],
      spacing: [`px`, IO],
      text: [RO],
      "text-shadow": [RO],
      tracking: [`tighter`, `tight`, `normal`, `wide`, `wider`, `widest`]
    },
    classGroups: {
      aspect: [{
        aspect: [`auto`, `square`, FO, zO, HO, g]
      }],
      container: [`container`],
      "container-type": [{
        "@container": [``, `normal`, `size`, HO, zO]
      }],
      "container-named": [FMt],
      columns: [{
        columns: [IO, zO, HO, s]
      }],
      "break-after": [{
        "break-after": y()
      }],
      "break-before": [{
        "break-before": y()
      }],
      "break-inside": [{
        "break-inside": [`auto`, `avoid`, `avoid-page`, `avoid-column`]
      }],
      "box-decoration": [{
        "box-decoration": [`slice`, `clone`]
      }],
      box: [{
        box: [`border`, `content`]
      }],
      display: [`block`, `inline-block`, `inline`, `flex`, `inline-flex`, `table`, `inline-table`, `table-caption`, `table-cell`, `table-column`, `table-column-group`, `table-footer-group`, `table-header-group`, `table-row-group`, `table-row`, `flow-root`, `grid`, `inline-grid`, `contents`, `list-item`, `hidden`],
      sr: [`sr-only`, `not-sr-only`],
      float: [{
        float: [`right`, `left`, `none`, `start`, `end`]
      }],
      clear: [{
        clear: [`left`, `right`, `both`, `none`, `start`, `end`]
      }],
      isolation: [`isolate`, `isolation-auto`],
      "object-fit": [{
        object: [`contain`, `cover`, `fill`, `none`, `scale-down`]
      }],
      "object-position": [{
        object: x()
      }],
      overflow: [{
        overflow: S()
      }],
      "overflow-x": [{
        "overflow-x": S()
      }],
      "overflow-y": [{
        "overflow-y": S()
      }],
      overscroll: [{
        overscroll: C()
      }],
      "overscroll-x": [{
        "overscroll-x": C()
      }],
      "overscroll-y": [{
        "overscroll-y": C()
      }],
      position: [`static`, `fixed`, `absolute`, `relative`, `sticky`],
      inset: [{
        inset: T()
      }],
      "inset-x": [{
        "inset-x": T()
      }],
      "inset-y": [{
        "inset-y": T()
      }],
      start: [{
        "inset-s": T(),
        start: T()
      }],
      end: [{
        "inset-e": T(),
        end: T()
      }],
      "inset-bs": [{
        "inset-bs": T()
      }],
      "inset-be": [{
        "inset-be": T()
      }],
      top: [{
        top: T()
      }],
      right: [{
        right: T()
      }],
      bottom: [{
        bottom: T()
      }],
      left: [{
        left: T()
      }],
      visibility: [`visible`, `invisible`, `collapse`],
      z: [{
        z: [LO, `auto`, HO, zO]
      }],
      basis: [{
        basis: [FO, `full`, `auto`, s, ...w()]
      }],
      "flex-direction": [{
        flex: [`row`, `row-reverse`, `col`, `col-reverse`]
      }],
      "flex-wrap": [{
        flex: [`nowrap`, `wrap`, `wrap-reverse`]
      }],
      flex: [{
        flex: [IO, FO, `auto`, `initial`, `none`, zO]
      }],
      grow: [{
        grow: [``, IO, HO, zO]
      }],
      shrink: [{
        shrink: [``, IO, HO, zO]
      }],
      order: [{
        order: [LO, `first`, `last`, `none`, HO, zO]
      }],
      "grid-cols": [{
        "grid-cols": E()
      }],
      "col-start-end": [{
        col: D()
      }],
      "col-start": [{
        "col-start": O()
      }],
      "col-end": [{
        "col-end": O()
      }],
      "grid-rows": [{
        "grid-rows": E()
      }],
      "row-start-end": [{
        row: D()
      }],
      "row-start": [{
        "row-start": O()
      }],
      "row-end": [{
        "row-end": O()
      }],
      "grid-flow": [{
        "grid-flow": [`row`, `col`, `dense`, `row-dense`, `col-dense`]
      }],
      "auto-cols": [{
        "auto-cols": k()
      }],
      "auto-rows": [{
        "auto-rows": k()
      }],
      gap: [{
        gap: w()
      }],
      "gap-x": [{
        "gap-x": w()
      }],
      "gap-y": [{
        "gap-y": w()
      }],
      "justify-content": [{
        justify: [...A(), `normal`]
      }],
      "justify-items": [{
        "justify-items": [...j(), `normal`]
      }],
      "justify-self": [{
        "justify-self": [`auto`, ...j()]
      }],
      "align-content": [{
        content: [`normal`, ...A()]
      }],
      "align-items": [{
        items: [...j(), {
          baseline: [``, `last`]
        }]
      }],
      "align-self": [{
        self: [`auto`, ...j(), {
          baseline: [``, `last`]
        }]
      }],
      "place-content": [{
        "place-content": A()
      }],
      "place-items": [{
        "place-items": [...j(), `baseline`]
      }],
      "place-self": [{
        "place-self": [`auto`, ...j()]
      }],
      p: [{
        p: w()
      }],
      px: [{
        px: w()
      }],
      py: [{
        py: w()
      }],
      ps: [{
        ps: w()
      }],
      pe: [{
        pe: w()
      }],
      pbs: [{
        pbs: w()
      }],
      pbe: [{
        pbe: w()
      }],
      pt: [{
        pt: w()
      }],
      pr: [{
        pr: w()
      }],
      pb: [{
        pb: w()
      }],
      pl: [{
        pl: w()
      }],
      m: [{
        m: M()
      }],
      mx: [{
        mx: M()
      }],
      my: [{
        my: M()
      }],
      ms: [{
        ms: M()
      }],
      me: [{
        me: M()
      }],
      mbs: [{
        mbs: M()
      }],
      mbe: [{
        mbe: M()
      }],
      mt: [{
        mt: M()
      }],
      mr: [{
        mr: M()
      }],
      mb: [{
        mb: M()
      }],
      ml: [{
        ml: M()
      }],
      "space-x": [{
        "space-x": w()
      }],
      "space-x-reverse": [`space-x-reverse`],
      "space-y": [{
        "space-y": w()
      }],
      "space-y-reverse": [`space-y-reverse`],
      size: [{
        size: N()
      }],
      "inline-size": [{
        inline: [`auto`, ...P()]
      }],
      "min-inline-size": [{
        "min-inline": [`auto`, ...P()]
      }],
      "max-inline-size": [{
        "max-inline": [`none`, ...P()]
      }],
      "block-size": [{
        block: [`auto`, ...F()]
      }],
      "min-block-size": [{
        "min-block": [`auto`, ...F()]
      }],
      "max-block-size": [{
        "max-block": [`none`, ...F()]
      }],
      w: [{
        w: [s, `screen`, ...N()]
      }],
      "min-w": [{
        "min-w": [s, `screen`, `none`, ...N()]
      }],
      "max-w": [{
        "max-w": [s, `screen`, `none`, `prose`, {
          screen: [o]
        }, ...N()]
      }],
      h: [{
        h: [`screen`, `lh`, ...N()]
      }],
      "min-h": [{
        "min-h": [`screen`, `lh`, `none`, ...N()]
      }],
      "max-h": [{
        "max-h": [`screen`, `lh`, ...N()]
      }],
      "font-size": [{
        text: [`base`, n, UO, BO]
      }],
      "font-smoothing": [`antialiased`, `subpixel-antialiased`],
      "font-style": [`italic`, `not-italic`],
      "font-weight": [{
        font: [r, KMt, RMt]
      }],
      "font-stretch": [{
        "font-stretch": [`ultra-condensed`, `extra-condensed`, `condensed`, `semi-condensed`, `normal`, `semi-expanded`, `expanded`, `extra-expanded`, `ultra-expanded`, OMt, zO]
      }],
      "font-family": [{
        font: [HMt, zMt, t]
      }],
      "font-features": [{
        "font-features": [zO]
      }],
      "fvn-normal": [`normal-nums`],
      "fvn-ordinal": [`ordinal`],
      "fvn-slashed-zero": [`slashed-zero`],
      "fvn-figure": [`lining-nums`, `oldstyle-nums`],
      "fvn-spacing": [`proportional-nums`, `tabular-nums`],
      "fvn-fraction": [`diagonal-fractions`, `stacked-fractions`],
      tracking: [{
        tracking: [i, HO, zO]
      }],
      "line-clamp": [{
        "line-clamp": [IO, `none`, HO, LMt]
      }],
      leading: [{
        leading: [a, ...w()]
      }],
      "list-image": [{
        "list-image": [`none`, HO, zO]
      }],
      "list-style-position": [{
        list: [`inside`, `outside`]
      }],
      "list-style-type": [{
        list: [`disc`, `decimal`, `none`, HO, zO]
      }],
      "text-alignment": [{
        text: [`left`, `center`, `right`, `justify`, `start`, `end`]
      }],
      "placeholder-color": [{
        placeholder: I()
      }],
      "text-color": [{
        text: I()
      }],
      "text-decoration": [`underline`, `overline`, `line-through`, `no-underline`],
      "text-decoration-style": [{
        decoration: [...ie(), `wavy`]
      }],
      "text-decoration-thickness": [{
        decoration: [IO, `from-font`, `auto`, HO, BO]
      }],
      "text-decoration-color": [{
        decoration: I()
      }],
      "underline-offset": [{
        "underline-offset": [IO, `auto`, HO, zO]
      }],
      "text-transform": [`uppercase`, `lowercase`, `capitalize`, `normal-case`],
      "text-overflow": [`truncate`, `text-ellipsis`, `text-clip`],
      "text-wrap": [{
        text: [`wrap`, `nowrap`, `balance`, `pretty`]
      }],
      indent: [{
        indent: w()
      }],
      "tab-size": [{
        tab: [LO, HO, zO]
      }],
      "vertical-align": [{
        align: [`baseline`, `top`, `middle`, `bottom`, `text-top`, `text-bottom`, `sub`, `super`, HO, zO]
      }],
      whitespace: [{
        whitespace: [`normal`, `nowrap`, `pre`, `pre-line`, `pre-wrap`, `break-spaces`]
      }],
      break: [{
        break: [`normal`, `words`, `all`, `keep`]
      }],
      wrap: [{
        wrap: [`break-word`, `anywhere`, `normal`]
      }],
      hyphens: [{
        hyphens: [`none`, `manual`, `auto`]
      }],
      content: [{
        content: [`none`, HO, zO]
      }],
      "bg-attachment": [{
        bg: [`fixed`, `local`, `scroll`]
      }],
      "bg-clip": [{
        "bg-clip": [`border`, `padding`, `content`, `text`]
      }],
      "bg-origin": [{
        "bg-origin": [`border`, `padding`, `content`]
      }],
      "bg-position": [{
        bg: L()
      }],
      "bg-repeat": [{
        bg: ee()
      }],
      "bg-size": [{
        bg: te()
      }],
      "bg-image": [{
        bg: [`none`, {
          linear: [{
            to: [`t`, `tr`, `r`, `br`, `b`, `bl`, `l`, `tl`]
          }, LO, HO, zO],
          radial: [``, HO, zO],
          conic: [LO, HO, zO]
        }, GMt, VMt]
      }],
      "bg-color": [{
        bg: I()
      }],
      "gradient-from-pos": [{
        from: R()
      }],
      "gradient-via-pos": [{
        via: R()
      }],
      "gradient-to-pos": [{
        to: R()
      }],
      "gradient-from": [{
        from: I()
      }],
      "gradient-via": [{
        via: I()
      }],
      "gradient-to": [{
        to: I()
      }],
      rounded: [{
        rounded: ne()
      }],
      "rounded-s": [{
        "rounded-s": ne()
      }],
      "rounded-e": [{
        "rounded-e": ne()
      }],
      "rounded-t": [{
        "rounded-t": ne()
      }],
      "rounded-r": [{
        "rounded-r": ne()
      }],
      "rounded-b": [{
        "rounded-b": ne()
      }],
      "rounded-l": [{
        "rounded-l": ne()
      }],
      "rounded-ss": [{
        "rounded-ss": ne()
      }],
      "rounded-se": [{
        "rounded-se": ne()
      }],
      "rounded-ee": [{
        "rounded-ee": ne()
      }],
      "rounded-es": [{
        "rounded-es": ne()
      }],
      "rounded-tl": [{
        "rounded-tl": ne()
      }],
      "rounded-tr": [{
        "rounded-tr": ne()
      }],
      "rounded-br": [{
        "rounded-br": ne()
      }],
      "rounded-bl": [{
        "rounded-bl": ne()
      }],
      "border-w": [{
        border: re()
      }],
      "border-w-x": [{
        "border-x": re()
      }],
      "border-w-y": [{
        "border-y": re()
      }],
      "border-w-s": [{
        "border-s": re()
      }],
      "border-w-e": [{
        "border-e": re()
      }],
      "border-w-bs": [{
        "border-bs": re()
      }],
      "border-w-be": [{
        "border-be": re()
      }],
      "border-w-t": [{
        "border-t": re()
      }],
      "border-w-r": [{
        "border-r": re()
      }],
      "border-w-b": [{
        "border-b": re()
      }],
      "border-w-l": [{
        "border-l": re()
      }],
      "divide-x": [{
        "divide-x": re()
      }],
      "divide-x-reverse": [`divide-x-reverse`],
      "divide-y": [{
        "divide-y": re()
      }],
      "divide-y-reverse": [`divide-y-reverse`],
      "border-style": [{
        border: [...ie(), `hidden`, `none`]
      }],
      "divide-style": [{
        divide: [...ie(), `hidden`, `none`]
      }],
      "border-color": [{
        border: I()
      }],
      "border-color-x": [{
        "border-x": I()
      }],
      "border-color-y": [{
        "border-y": I()
      }],
      "border-color-s": [{
        "border-s": I()
      }],
      "border-color-e": [{
        "border-e": I()
      }],
      "border-color-bs": [{
        "border-bs": I()
      }],
      "border-color-be": [{
        "border-be": I()
      }],
      "border-color-t": [{
        "border-t": I()
      }],
      "border-color-r": [{
        "border-r": I()
      }],
      "border-color-b": [{
        "border-b": I()
      }],
      "border-color-l": [{
        "border-l": I()
      }],
      "divide-color": [{
        divide: I()
      }],
      "outline-style": [{
        outline: [...ie(), `none`, `hidden`]
      }],
      "outline-offset": [{
        "outline-offset": [IO, HO, zO]
      }],
      "outline-w": [{
        outline: [``, IO, UO, BO]
      }],
      "outline-color": [{
        outline: I()
      }],
      shadow: [{
        shadow: [``, `none`, u, WO, VO]
      }],
      "shadow-color": [{
        shadow: I()
      }],
      "inset-shadow": [{
        "inset-shadow": [`none`, d, WO, VO]
      }],
      "inset-shadow-color": [{
        "inset-shadow": I()
      }],
      "ring-w": [{
        ring: re()
      }],
      "ring-w-inset": [`ring-inset`],
      "ring-color": [{
        ring: I()
      }],
      "ring-offset-w": [{
        "ring-offset": [IO, BO]
      }],
      "ring-offset-color": [{
        "ring-offset": I()
      }],
      "inset-ring-w": [{
        "inset-ring": re()
      }],
      "inset-ring-color": [{
        "inset-ring": I()
      }],
      "text-shadow": [{
        "text-shadow": [`none`, f, WO, VO]
      }],
      "text-shadow-color": [{
        "text-shadow": I()
      }],
      opacity: [{
        opacity: [IO, HO, zO]
      }],
      "mix-blend": [{
        "mix-blend": [...ae(), `plus-darker`, `plus-lighter`]
      }],
      "bg-blend": [{
        "bg-blend": ae()
      }],
      "mask-clip": [{
        "mask-clip": [`border`, `padding`, `content`, `fill`, `stroke`, `view`]
      }, `mask-no-clip`],
      "mask-composite": [{
        mask: [`add`, `subtract`, `intersect`, `exclude`]
      }],
      "mask-image-linear-pos": [{
        "mask-linear": [IO]
      }],
      "mask-image-linear-from-pos": [{
        "mask-linear-from": oe()
      }],
      "mask-image-linear-to-pos": [{
        "mask-linear-to": oe()
      }],
      "mask-image-linear-from-color": [{
        "mask-linear-from": I()
      }],
      "mask-image-linear-to-color": [{
        "mask-linear-to": I()
      }],
      "mask-image-t-from-pos": [{
        "mask-t-from": oe()
      }],
      "mask-image-t-to-pos": [{
        "mask-t-to": oe()
      }],
      "mask-image-t-from-color": [{
        "mask-t-from": I()
      }],
      "mask-image-t-to-color": [{
        "mask-t-to": I()
      }],
      "mask-image-r-from-pos": [{
        "mask-r-from": oe()
      }],
      "mask-image-r-to-pos": [{
        "mask-r-to": oe()
      }],
      "mask-image-r-from-color": [{
        "mask-r-from": I()
      }],
      "mask-image-r-to-color": [{
        "mask-r-to": I()
      }],
      "mask-image-b-from-pos": [{
        "mask-b-from": oe()
      }],
      "mask-image-b-to-pos": [{
        "mask-b-to": oe()
      }],
      "mask-image-b-from-color": [{
        "mask-b-from": I()
      }],
      "mask-image-b-to-color": [{
        "mask-b-to": I()
      }],
      "mask-image-l-from-pos": [{
        "mask-l-from": oe()
      }],
      "mask-image-l-to-pos": [{
        "mask-l-to": oe()
      }],
      "mask-image-l-from-color": [{
        "mask-l-from": I()
      }],
      "mask-image-l-to-color": [{
        "mask-l-to": I()
      }],
      "mask-image-x-from-pos": [{
        "mask-x-from": oe()
      }],
      "mask-image-x-to-pos": [{
        "mask-x-to": oe()
      }],
      "mask-image-x-from-color": [{
        "mask-x-from": I()
      }],
      "mask-image-x-to-color": [{
        "mask-x-to": I()
      }],
      "mask-image-y-from-pos": [{
        "mask-y-from": oe()
      }],
      "mask-image-y-to-pos": [{
        "mask-y-to": oe()
      }],
      "mask-image-y-from-color": [{
        "mask-y-from": I()
      }],
      "mask-image-y-to-color": [{
        "mask-y-to": I()
      }],
      "mask-image-radial": [{
        "mask-radial": [HO, zO]
      }],
      "mask-image-radial-from-pos": [{
        "mask-radial-from": oe()
      }],
      "mask-image-radial-to-pos": [{
        "mask-radial-to": oe()
      }],
      "mask-image-radial-from-color": [{
        "mask-radial-from": I()
      }],
      "mask-image-radial-to-color": [{
        "mask-radial-to": I()
      }],
      "mask-image-radial-shape": [{
        "mask-radial": [`circle`, `ellipse`]
      }],
      "mask-image-radial-size": [{
        "mask-radial": [{
          closest: [`side`, `corner`],
          farthest: [`side`, `corner`]
        }]
      }],
      "mask-image-radial-pos": [{
        "mask-radial-at": b()
      }],
      "mask-image-conic-pos": [{
        "mask-conic": [IO]
      }],
      "mask-image-conic-from-pos": [{
        "mask-conic-from": oe()
      }],
      "mask-image-conic-to-pos": [{
        "mask-conic-to": oe()
      }],
      "mask-image-conic-from-color": [{
        "mask-conic-from": I()
      }],
      "mask-image-conic-to-color": [{
        "mask-conic-to": I()
      }],
      "mask-mode": [{
        mask: [`alpha`, `luminance`, `match`]
      }],
      "mask-origin": [{
        "mask-origin": [`border`, `padding`, `content`, `fill`, `stroke`, `view`]
      }],
      "mask-position": [{
        mask: L()
      }],
      "mask-repeat": [{
        mask: ee()
      }],
      "mask-size": [{
        mask: te()
      }],
      "mask-type": [{
        "mask-type": [`alpha`, `luminance`]
      }],
      "mask-image": [{
        mask: [`none`, HO, zO]
      }],
      filter: [{
        filter: [``, `none`, HO, zO]
      }],
      blur: [{
        blur: se()
      }],
      brightness: [{
        brightness: [IO, HO, zO]
      }],
      contrast: [{
        contrast: [IO, HO, zO]
      }],
      "drop-shadow": [{
        "drop-shadow": [``, `none`, p, WO, VO]
      }],
      "drop-shadow-color": [{
        "drop-shadow": I()
      }],
      grayscale: [{
        grayscale: [``, IO, HO, zO]
      }],
      "hue-rotate": [{
        "hue-rotate": [IO, HO, zO]
      }],
      invert: [{
        invert: [``, IO, HO, zO]
      }],
      saturate: [{
        saturate: [IO, HO, zO]
      }],
      sepia: [{
        sepia: [``, IO, HO, zO]
      }],
      "backdrop-filter": [{
        "backdrop-filter": [``, `none`, HO, zO]
      }],
      "backdrop-blur": [{
        "backdrop-blur": se()
      }],
      "backdrop-brightness": [{
        "backdrop-brightness": [IO, HO, zO]
      }],
      "backdrop-contrast": [{
        "backdrop-contrast": [IO, HO, zO]
      }],
      "backdrop-grayscale": [{
        "backdrop-grayscale": [``, IO, HO, zO]
      }],
      "backdrop-hue-rotate": [{
        "backdrop-hue-rotate": [IO, HO, zO]
      }],
      "backdrop-invert": [{
        "backdrop-invert": [``, IO, HO, zO]
      }],
      "backdrop-opacity": [{
        "backdrop-opacity": [IO, HO, zO]
      }],
      "backdrop-saturate": [{
        "backdrop-saturate": [IO, HO, zO]
      }],
      "backdrop-sepia": [{
        "backdrop-sepia": [``, IO, HO, zO]
      }],
      "border-collapse": [{
        border: [`collapse`, `separate`]
      }],
      "border-spacing": [{
        "border-spacing": w()
      }],
      "border-spacing-x": [{
        "border-spacing-x": w()
      }],
      "border-spacing-y": [{
        "border-spacing-y": w()
      }],
      "table-layout": [{
        table: [`auto`, `fixed`]
      }],
      caption: [{
        caption: [`top`, `bottom`]
      }],
      transition: [{
        transition: [``, `all`, `colors`, `opacity`, `shadow`, `transform`, `none`, HO, zO]
      }],
      "transition-behavior": [{
        transition: [`normal`, `discrete`]
      }],
      duration: [{
        duration: [IO, `initial`, HO, zO]
      }],
      ease: [{
        ease: [`linear`, `initial`, _, HO, zO]
      }],
      delay: [{
        delay: [IO, HO, zO]
      }],
      animate: [{
        animate: [`none`, v, HO, zO]
      }],
      backface: [{
        backface: [`hidden`, `visible`]
      }],
      perspective: [{
        perspective: [h, HO, zO]
      }],
      "perspective-origin": [{
        "perspective-origin": x()
      }],
      rotate: [{
        rotate: ce()
      }],
      "rotate-x": [{
        "rotate-x": ce()
      }],
      "rotate-y": [{
        "rotate-y": ce()
      }],
      "rotate-z": [{
        "rotate-z": ce()
      }],
      scale: [{
        scale: le()
      }],
      "scale-x": [{
        "scale-x": le()
      }],
      "scale-y": [{
        "scale-y": le()
      }],
      "scale-z": [{
        "scale-z": le()
      }],
      "scale-3d": [`scale-3d`],
      skew: [{
        skew: ue()
      }],
      "skew-x": [{
        "skew-x": ue()
      }],
      "skew-y": [{
        "skew-y": ue()
      }],
      transform: [{
        transform: [HO, zO, ``, `none`, `gpu`, `cpu`]
      }],
      "transform-origin": [{
        origin: x()
      }],
      "transform-style": [{
        transform: [`3d`, `flat`]
      }],
      translate: [{
        translate: de()
      }],
      "translate-x": [{
        "translate-x": de()
      }],
      "translate-y": [{
        "translate-y": de()
      }],
      "translate-z": [{
        "translate-z": de()
      }],
      "translate-none": [`translate-none`],
      zoom: [{
        zoom: [LO, HO, zO]
      }],
      accent: [{
        accent: I()
      }],
      appearance: [{
        appearance: [`none`, `auto`]
      }],
      "caret-color": [{
        caret: I()
      }],
      "color-scheme": [{
        scheme: [`normal`, `dark`, `light`, `light-dark`, `only-dark`, `only-light`]
      }],
      cursor: [{
        cursor: [`auto`, `default`, `pointer`, `wait`, `text`, `move`, `help`, `not-allowed`, `none`, `context-menu`, `progress`, `cell`, `crosshair`, `vertical-text`, `alias`, `copy`, `no-drop`, `grab`, `grabbing`, `all-scroll`, `col-resize`, `row-resize`, `n-resize`, `e-resize`, `s-resize`, `w-resize`, `ne-resize`, `nw-resize`, `se-resize`, `sw-resize`, `ew-resize`, `ns-resize`, `nesw-resize`, `nwse-resize`, `zoom-in`, `zoom-out`, HO, zO]
      }],
      "field-sizing": [{
        "field-sizing": [`fixed`, `content`]
      }],
      "pointer-events": [{
        "pointer-events": [`auto`, `none`]
      }],
      resize: [{
        resize: [`none`, ``, `y`, `x`]
      }],
      "scroll-behavior": [{
        scroll: [`auto`, `smooth`]
      }],
      "scrollbar-thumb-color": [{
        "scrollbar-thumb": I()
      }],
      "scrollbar-track-color": [{
        "scrollbar-track": I()
      }],
      "scrollbar-gutter": [{
        "scrollbar-gutter": [`auto`, `stable`, `both`]
      }],
      "scrollbar-w": [{
        scrollbar: [`auto`, `thin`, `none`]
      }],
      "scroll-m": [{
        "scroll-m": w()
      }],
      "scroll-mx": [{
        "scroll-mx": w()
      }],
      "scroll-my": [{
        "scroll-my": w()
      }],
      "scroll-ms": [{
        "scroll-ms": w()
      }],
      "scroll-me": [{
        "scroll-me": w()
      }],
      "scroll-mbs": [{
        "scroll-mbs": w()
      }],
      "scroll-mbe": [{
        "scroll-mbe": w()
      }],
      "scroll-mt": [{
        "scroll-mt": w()
      }],
      "scroll-mr": [{
        "scroll-mr": w()
      }],
      "scroll-mb": [{
        "scroll-mb": w()
      }],
      "scroll-ml": [{
        "scroll-ml": w()
      }],
      "scroll-p": [{
        "scroll-p": w()
      }],
      "scroll-px": [{
        "scroll-px": w()
      }],
      "scroll-py": [{
        "scroll-py": w()
      }],
      "scroll-ps": [{
        "scroll-ps": w()
      }],
      "scroll-pe": [{
        "scroll-pe": w()
      }],
      "scroll-pbs": [{
        "scroll-pbs": w()
      }],
      "scroll-pbe": [{
        "scroll-pbe": w()
      }],
      "scroll-pt": [{
        "scroll-pt": w()
      }],
      "scroll-pr": [{
        "scroll-pr": w()
      }],
      "scroll-pb": [{
        "scroll-pb": w()
      }],
      "scroll-pl": [{
        "scroll-pl": w()
      }],
      "snap-align": [{
        snap: [`start`, `end`, `center`, `align-none`]
      }],
      "snap-stop": [{
        snap: [`normal`, `always`]
      }],
      "snap-type": [{
        snap: [`none`, `x`, `y`, `both`]
      }],
      "snap-strictness": [{
        snap: [`mandatory`, `proximity`]
      }],
      touch: [{
        touch: [`auto`, `none`, `manipulation`]
      }],
      "touch-x": [{
        "touch-pan": [`x`, `left`, `right`]
      }],
      "touch-y": [{
        "touch-pan": [`y`, `up`, `down`]
      }],
      "touch-pz": [`touch-pinch-zoom`],
      select: [{
        select: [`none`, `text`, `all`, `auto`]
      }],
      "will-change": [{
        "will-change": [`auto`, `scroll`, `contents`, `transform`, HO, zO]
      }],
      fill: [{
        fill: [`none`, ...I()]
      }],
      "stroke-w": [{
        stroke: [IO, UO, BO, LMt]
      }],
      stroke: [{
        stroke: [`none`, ...I()]
      }],
      "forced-color-adjust": [{
        "forced-color-adjust": [`auto`, `none`]
      }]
    },
    conflictingClassGroups: {
      "container-named": [`container-type`],
      overflow: [`overflow-x`, `overflow-y`],
      overscroll: [`overscroll-x`, `overscroll-y`],
      inset: [`inset-x`, `inset-y`, `inset-bs`, `inset-be`, `start`, `end`, `top`, `right`, `bottom`, `left`],
      "inset-x": [`right`, `left`],
      "inset-y": [`top`, `bottom`],
      flex: [`basis`, `grow`, `shrink`],
      gap: [`gap-x`, `gap-y`],
      p: [`px`, `py`, `ps`, `pe`, `pbs`, `pbe`, `pt`, `pr`, `pb`, `pl`],
      px: [`pr`, `pl`],
      py: [`pt`, `pb`],
      m: [`mx`, `my`, `ms`, `me`, `mbs`, `mbe`, `mt`, `mr`, `mb`, `ml`],
      mx: [`mr`, `ml`],
      my: [`mt`, `mb`],
      size: [`w`, `h`],
      "font-size": [`leading`],
      "fvn-normal": [`fvn-ordinal`, `fvn-slashed-zero`, `fvn-figure`, `fvn-spacing`, `fvn-fraction`],
      "fvn-ordinal": [`fvn-normal`],
      "fvn-slashed-zero": [`fvn-normal`],
      "fvn-figure": [`fvn-normal`],
      "fvn-spacing": [`fvn-normal`],
      "fvn-fraction": [`fvn-normal`],
      "line-clamp": [`display`, `overflow`],
      rounded: [`rounded-s`, `rounded-e`, `rounded-t`, `rounded-r`, `rounded-b`, `rounded-l`, `rounded-ss`, `rounded-se`, `rounded-ee`, `rounded-es`, `rounded-tl`, `rounded-tr`, `rounded-br`, `rounded-bl`],
      "rounded-s": [`rounded-ss`, `rounded-es`],
      "rounded-e": [`rounded-se`, `rounded-ee`],
      "rounded-t": [`rounded-tl`, `rounded-tr`],
      "rounded-r": [`rounded-tr`, `rounded-br`],
      "rounded-b": [`rounded-br`, `rounded-bl`],
      "rounded-l": [`rounded-tl`, `rounded-bl`],
      "border-spacing": [`border-spacing-x`, `border-spacing-y`],
      "border-w": [`border-w-x`, `border-w-y`, `border-w-s`, `border-w-e`, `border-w-bs`, `border-w-be`, `border-w-t`, `border-w-r`, `border-w-b`, `border-w-l`],
      "border-w-x": [`border-w-r`, `border-w-l`],
      "border-w-y": [`border-w-t`, `border-w-b`],
      "border-color": [`border-color-x`, `border-color-y`, `border-color-s`, `border-color-e`, `border-color-bs`, `border-color-be`, `border-color-t`, `border-color-r`, `border-color-b`, `border-color-l`],
      "border-color-x": [`border-color-r`, `border-color-l`],
      "border-color-y": [`border-color-t`, `border-color-b`],
      translate: [`translate-x`, `translate-y`, `translate-none`],
      "translate-none": [`translate`, `translate-x`, `translate-y`, `translate-z`],
      "scroll-m": [`scroll-mx`, `scroll-my`, `scroll-ms`, `scroll-me`, `scroll-mbs`, `scroll-mbe`, `scroll-mt`, `scroll-mr`, `scroll-mb`, `scroll-ml`],
      "scroll-mx": [`scroll-mr`, `scroll-ml`],
      "scroll-my": [`scroll-mt`, `scroll-mb`],
      "scroll-p": [`scroll-px`, `scroll-py`, `scroll-ps`, `scroll-pe`, `scroll-pbs`, `scroll-pbe`, `scroll-pt`, `scroll-pr`, `scroll-pb`, `scroll-pl`],
      "scroll-px": [`scroll-pr`, `scroll-pl`],
      "scroll-py": [`scroll-pt`, `scroll-pb`],
      touch: [`touch-x`, `touch-y`, `touch-pz`],
      "touch-x": [`touch`],
      "touch-y": [`touch`],
      "touch-pz": [`touch`]
    },
    conflictingClassGroupModifiers: {
      "font-size": [`leading`]
    },
    postfixLookupClassGroups: [`container-type`],
    orderSensitiveModifiers: [`*`, `**`, `after`, `backdrop`, `before`, `details-content`, `file`, `first-letter`, `first-line`, `marker`, `placeholder`, `selection`]
  };
};
var nNt = (e, {
  cacheSize: t,
  prefix: n,
  experimentalParseClassName: r,
  extend: i = {},
  override: a = {}
}) => (qO(e, `cacheSize`, t), qO(e, `prefix`, n), qO(e, `experimentalParseClassName`, r), JO(e.theme, a.theme), JO(e.classGroups, a.classGroups), JO(e.conflictingClassGroups, a.conflictingClassGroups), JO(e.conflictingClassGroupModifiers, a.conflictingClassGroupModifiers), qO(e, `postfixLookupClassGroups`, a.postfixLookupClassGroups), qO(e, `orderSensitiveModifiers`, a.orderSensitiveModifiers), YO(e.theme, i.theme), YO(e.classGroups, i.classGroups), YO(e.conflictingClassGroups, i.conflictingClassGroups), YO(e.conflictingClassGroupModifiers, i.conflictingClassGroupModifiers), rNt(e, i, `postfixLookupClassGroups`), rNt(e, i, `orderSensitiveModifiers`), e);
var qO = (e, t, n) => {
  n !== void 0 && (e[t] = n);
};
var JO = (e, t) => {
  if (t) for (let n in t) qO(e, n, t[n]);
};
var YO = (e, t) => {
  if (t) for (let n in t) rNt(e, t, n);
};
var rNt = (e, t, n) => {
  let r = t[n];
  r !== void 0 && (e[n] = e[n] ? e[n].concat(r) : r);
};
var iNt = (e, ...t) => typeof e == `function` ? vMt(tNt, e, ...t) : vMt(() => nNt(tNt(), e), ...t);
var aNt = vMt(tNt);
var mergeClasses = iNt({
  extend: {
    theme: {
      text: [`xxs`]
    },
    classGroups: {
      "outline-style": [`focus-ring`]
    }
  }
});
function classNames(...e) {
  return mergeClasses(MO(e));
}

function XO() {
  if (typeof window < `u` && window.vscodeapi) {
    let e = document.getElementsByTagName(`script`);
    return Array.from(e).some(e => e.src.includes(`localhost:3000`)) ? `http://localhost:3000/` : window.VSCODE_WEBVIEW_BASE_URI ? window.VSCODE_WEBVIEW_BASE_URI : `./`;
  }
  return typeof window < `u` && (window.location.protocol === `file:` || window.location.protocol === `vscode-webview:`) ? `./` : `/`;
}

function sNt({
  multiple: e,
  accept: t
}) {
  return new Promise(n => {
    let r = document.createElement(`input`);
    r.type = `file`, r.accept = t, r.multiple = !!e, r.onchange = () => {
      n(r.files);
    }, r.oncancel = () => {
      n(null);
    }, r.click();
  });
}

function cNt(e) {
  return e.trim().toLowerCase().replace(/[^a-z0-9]+/g, `-`).replace(/^-+|-+$/g, ``);
}

var ZO = {
  backgroundImage: `
    linear-gradient(45deg, #ccc 25%, transparent 25%),
    linear-gradient(-45deg, #ccc 25%, transparent 25%),
    linear-gradient(45deg, transparent 75%, #ccc 75%),
    linear-gradient(-45deg, transparent 75%, #ccc 75%)
  `,
  backgroundSize: `8px 8px, 8px 8px, 8px 8px, 8px 8px`,
  backgroundPosition: `0 0, 0 4px, 4px -4px, -4px 0px`
};
function lNt(e) {
  let t = {
      backgroundColor: e
    },
    n = Hx(e);
  return n != null && n[3] < 1 && (t = {
    backgroundColor: `#ffffff`,
    backgroundImage: `linear-gradient(90deg, ${t6([n[0], n[1], n[2], 1])} 50%, ${t6(n)} 50%), ${ZO.backgroundImage}`,
    backgroundSize: `100% 100%, ${ZO.backgroundSize}`,
    backgroundPosition: `0 0, ${ZO.backgroundPosition}`
  }), t;
}

function uNt(e) {
  return e.startsWith(`http://`) || e.startsWith(`https://`) || e.startsWith(`file://`) ? Fi.from(e) : Hi(e);
}

var dNt = toESModule(createCommonJS((e, t, n) => {
  var r;
  (function (n, i) {
    typeof e == `object` && typeof t == `object` ? t.exports = i() : typeof r == `function` && r.amd ? r([], i) : typeof e == `object` ? e.bowser = i() : n.bowser = i();
  })(n, function () {
    return function (e) {
      var t = {};
      function n(r) {
        if (t[r]) return t[r].exports;
        var i = t[r] = {
          i: r,
          l: false,
          exports: {}
        };
        return e[r].call(i.exports, i, i.exports, n), i.l = true, i.exports;
      }
      return n.m = e, n.c = t, n.d = function (e, t, r) {
        n.o(e, t) || Object.defineProperty(e, t, {
          enumerable: true,
          get: r
        });
      }, n.r = function (e) {
        typeof Symbol < `u` && Symbol.toStringTag && Object.defineProperty(e, Symbol.toStringTag, {
          value: `Module`
        }), Object.defineProperty(e, "__esModule", {
          value: true
        });
      }, n.t = function (e, t) {
        if (1 & t && (e = n(e)), 8 & t || 4 & t && typeof e == `object` && e && e.__esModule) return e;
        var r = Object.create(null);
        if (n.r(r), Object.defineProperty(r, "default", {
          enumerable: true,
          value: e
        }), 2 & t && typeof e != `string`) for (var i in e) n.d(r, i, function (t) {
          return e[t];
        }.bind(null, i));
        return r;
      }, n.n = function (e) {
        var t = e && e.__esModule ? function () {
          return e.default;
        } : function () {
          return e;
        };
        return n.d(t, `a`, t), t;
      }, n.o = function (e, t) {
        return Object.prototype.hasOwnProperty.call(e, t);
      }, n.p = ``, n(n.s = 90);
    }({
      17: function (e, t, n) {
        t.__esModule = true, t.default = void 0;
        var r = n(18);
        t.default = function () {
          function e() {}
          return e.getFirstMatch = function (e, t) {
            var n = t.match(e);
            return n && n.length > 0 && n[1] || ``;
          }, e.getSecondMatch = function (e, t) {
            var n = t.match(e);
            return n && n.length > 1 && n[2] || ``;
          }, e.matchAndReturnConst = function (e, t, n) {
            if (e.test(t)) return n;
          }, e.getWindowsVersionName = function (e) {
            switch (e) {
              case `NT`:
                return `NT`;
              case `XP`:
                return `XP`;
              case `NT 5.0`:
                return `2000`;
              case `NT 5.1`:
                return `XP`;
              case `NT 5.2`:
                return `2003`;
              case `NT 6.0`:
                return `Vista`;
              case `NT 6.1`:
                return `7`;
              case `NT 6.2`:
                return `8`;
              case `NT 6.3`:
                return `8.1`;
              case `NT 10.0`:
                return `10`;
              default:
                return;
            }
          }, e.getMacOSVersionName = function (e) {
            var t = e.split(`.`).splice(0, 2).map(function (e) {
              return parseInt(e, 10) || 0;
            });
            t.push(0);
            var n = t[0],
              r = t[1];
            if (n === 10) switch (r) {
              case 5:
                return `Leopard`;
              case 6:
                return `Snow Leopard`;
              case 7:
                return `Lion`;
              case 8:
                return `Mountain Lion`;
              case 9:
                return `Mavericks`;
              case 10:
                return `Yosemite`;
              case 11:
                return `El Capitan`;
              case 12:
                return `Sierra`;
              case 13:
                return `High Sierra`;
              case 14:
                return `Mojave`;
              case 15:
                return `Catalina`;
              default:
                return;
            }
            switch (n) {
              case 11:
                return `Big Sur`;
              case 12:
                return `Monterey`;
              case 13:
                return `Ventura`;
              case 14:
                return `Sonoma`;
              case 15:
                return `Sequoia`;
              default:
                return;
            }
          }, e.getAndroidVersionName = function (e) {
            var t = e.split(`.`).splice(0, 2).map(function (e) {
              return parseInt(e, 10) || 0;
            });
            if (t.push(0), !(t[0] === 1 && t[1] < 5)) return t[0] === 1 && t[1] < 6 ? `Cupcake` : t[0] === 1 && t[1] >= 6 ? `Donut` : t[0] === 2 && t[1] < 2 ? `Eclair` : t[0] === 2 && t[1] === 2 ? `Froyo` : t[0] === 2 && t[1] > 2 ? `Gingerbread` : t[0] === 3 ? `Honeycomb` : t[0] === 4 && t[1] < 1 ? `Ice Cream Sandwich` : t[0] === 4 && t[1] < 4 ? `Jelly Bean` : t[0] === 4 && t[1] >= 4 ? `KitKat` : t[0] === 5 ? `Lollipop` : t[0] === 6 ? `Marshmallow` : t[0] === 7 ? `Nougat` : t[0] === 8 ? `Oreo` : t[0] === 9 ? `Pie` : void 0;
          }, e.getVersionPrecision = function (e) {
            return e.split(`.`).length;
          }, e.compareVersions = function (t, n, r) {
            r === void 0 && (r = false);
            var i = e.getVersionPrecision(t),
              a = e.getVersionPrecision(n),
              o = Math.max(i, a),
              s = 0,
              c = e.map([t, n], function (t) {
                var n = o - e.getVersionPrecision(t),
                  r = t + Array(n + 1).join(`.0`);
                return e.map(r.split(`.`), function (e) {
                  return Array(20 - e.length).join(`0`) + e;
                }).reverse();
              });
            for (r && (s = o - Math.min(i, a)), --o; o >= s;) {
              if (c[0][o] > c[1][o]) return 1;
              if (c[0][o] === c[1][o]) {
                if (o === s) return 0;
                --o;
              } else if (c[0][o] < c[1][o]) return -1;
            }
          }, e.map = function (e, t) {
            var n,
              r = [];
            if (Array.prototype.map) return Array.prototype.map.call(e, t);
            for (n = 0; n < e.length; n += 1) r.push(t(e[n]));
            return r;
          }, e.find = function (e, t) {
            var n, r;
            if (Array.prototype.find) return Array.prototype.find.call(e, t);
            for (n = 0, r = e.length; n < r; n += 1) {
              var i = e[n];
              if (t(i, n)) return i;
            }
          }, e.assign = function (e) {
            for (var t, n, r = e, i = arguments.length, a = Array(i > 1 ? i - 1 : 0), o = 1; o < i; o++) a[o - 1] = arguments[o];
            if (Object.assign) return Object.assign.apply(Object, [e].concat(a));
            var s = function () {
              var e = a[t];
              typeof e == `object` && e && Object.keys(e).forEach(function (t) {
                r[t] = e[t];
              });
            };
            for (t = 0, n = a.length; t < n; t += 1) s();
            return e;
          }, e.getBrowserAlias = function (e) {
            return r.BROWSER_ALIASES_MAP[e];
          }, e.getBrowserTypeByAlias = function (e) {
            return r.BROWSER_MAP[e] || ``;
          }, e;
        }(), e.exports = t.default;
      },
      18: function (e, t, n) {
        t.__esModule = true, t.ENGINE_MAP = t.OS_MAP = t.PLATFORMS_MAP = t.BROWSER_MAP = t.BROWSER_ALIASES_MAP = void 0, t.BROWSER_ALIASES_MAP = {
          AmazonBot: `amazonbot`,
          "Amazon Silk": `amazon_silk`,
          "Android Browser": `android`,
          BaiduSpider: `baiduspider`,
          Bada: `bada`,
          BingCrawler: `bingcrawler`,
          Brave: `brave`,
          BlackBerry: `blackberry`,
          "ChatGPT-User": `chatgpt_user`,
          Chrome: `chrome`,
          ClaudeBot: `claudebot`,
          Chromium: `chromium`,
          Diffbot: `diffbot`,
          DuckDuckBot: `duckduckbot`,
          DuckDuckGo: `duckduckgo`,
          Electron: `electron`,
          Epiphany: `epiphany`,
          FacebookExternalHit: `facebookexternalhit`,
          Firefox: `firefox`,
          Focus: `focus`,
          Generic: `generic`,
          "Google Search": `google_search`,
          Googlebot: `googlebot`,
          GPTBot: `gptbot`,
          "Internet Explorer": `ie`,
          InternetArchiveCrawler: `internetarchivecrawler`,
          "K-Meleon": `k_meleon`,
          LibreWolf: `librewolf`,
          Linespider: `linespider`,
          Maxthon: `maxthon`,
          "Meta-ExternalAds": `meta_externalads`,
          "Meta-ExternalAgent": `meta_externalagent`,
          "Meta-ExternalFetcher": `meta_externalfetcher`,
          "Meta-WebIndexer": `meta_webindexer`,
          "Microsoft Edge": `edge`,
          "MZ Browser": `mz`,
          "NAVER Whale Browser": `naver`,
          "OAI-SearchBot": `oai_searchbot`,
          Omgilibot: `omgilibot`,
          Opera: `opera`,
          "Opera Coast": `opera_coast`,
          "Pale Moon": `pale_moon`,
          PerplexityBot: `perplexitybot`,
          "Perplexity-User": `perplexity_user`,
          PhantomJS: `phantomjs`,
          PingdomBot: `pingdombot`,
          Puffin: `puffin`,
          QQ: `qq`,
          QQLite: `qqlite`,
          QupZilla: `qupzilla`,
          Roku: `roku`,
          Safari: `safari`,
          Sailfish: `sailfish`,
          "Samsung Internet for Android": `samsung_internet`,
          SlackBot: `slackbot`,
          SeaMonkey: `seamonkey`,
          Sleipnir: `sleipnir`,
          "Sogou Browser": `sogou`,
          Swing: `swing`,
          Tizen: `tizen`,
          "UC Browser": `uc`,
          Vivaldi: `vivaldi`,
          "WebOS Browser": `webos`,
          WeChat: `wechat`,
          YahooSlurp: `yahooslurp`,
          "Yandex Browser": `yandex`,
          YandexBot: `yandexbot`,
          YouBot: `youbot`
        }, t.BROWSER_MAP = {
          amazonbot: `AmazonBot`,
          amazon_silk: `Amazon Silk`,
          android: `Android Browser`,
          baiduspider: `BaiduSpider`,
          bada: `Bada`,
          bingcrawler: `BingCrawler`,
          blackberry: `BlackBerry`,
          brave: `Brave`,
          chatgpt_user: `ChatGPT-User`,
          chrome: `Chrome`,
          claudebot: `ClaudeBot`,
          chromium: `Chromium`,
          diffbot: `Diffbot`,
          duckduckbot: `DuckDuckBot`,
          duckduckgo: `DuckDuckGo`,
          edge: `Microsoft Edge`,
          electron: `Electron`,
          epiphany: `Epiphany`,
          facebookexternalhit: `FacebookExternalHit`,
          firefox: `Firefox`,
          focus: `Focus`,
          generic: `Generic`,
          google_search: `Google Search`,
          googlebot: `Googlebot`,
          gptbot: `GPTBot`,
          ie: `Internet Explorer`,
          internetarchivecrawler: `InternetArchiveCrawler`,
          k_meleon: `K-Meleon`,
          librewolf: `LibreWolf`,
          linespider: `Linespider`,
          maxthon: `Maxthon`,
          meta_externalads: `Meta-ExternalAds`,
          meta_externalagent: `Meta-ExternalAgent`,
          meta_externalfetcher: `Meta-ExternalFetcher`,
          meta_webindexer: `Meta-WebIndexer`,
          mz: `MZ Browser`,
          naver: `NAVER Whale Browser`,
          oai_searchbot: `OAI-SearchBot`,
          omgilibot: `Omgilibot`,
          opera: `Opera`,
          opera_coast: `Opera Coast`,
          pale_moon: `Pale Moon`,
          perplexitybot: `PerplexityBot`,
          perplexity_user: `Perplexity-User`,
          phantomjs: `PhantomJS`,
          pingdombot: `PingdomBot`,
          puffin: `Puffin`,
          qq: `QQ Browser`,
          qqlite: `QQ Browser Lite`,
          qupzilla: `QupZilla`,
          roku: `Roku`,
          safari: `Safari`,
          sailfish: `Sailfish`,
          samsung_internet: `Samsung Internet for Android`,
          seamonkey: `SeaMonkey`,
          slackbot: `SlackBot`,
          sleipnir: `Sleipnir`,
          sogou: `Sogou Browser`,
          swing: `Swing`,
          tizen: `Tizen`,
          uc: `UC Browser`,
          vivaldi: `Vivaldi`,
          webos: `WebOS Browser`,
          wechat: `WeChat`,
          yahooslurp: `YahooSlurp`,
          yandex: `Yandex Browser`,
          yandexbot: `YandexBot`,
          youbot: `YouBot`
        }, t.PLATFORMS_MAP = {
          bot: `bot`,
          desktop: `desktop`,
          mobile: `mobile`,
          tablet: `tablet`,
          tv: `tv`
        }, t.OS_MAP = {
          Android: `Android`,
          Bada: `Bada`,
          BlackBerry: `BlackBerry`,
          ChromeOS: `Chrome OS`,
          HarmonyOS: `HarmonyOS`,
          iOS: `iOS`,
          Linux: `Linux`,
          MacOS: `macOS`,
          PlayStation4: `PlayStation 4`,
          Roku: `Roku`,
          Tizen: `Tizen`,
          WebOS: `WebOS`,
          Windows: `Windows`,
          WindowsPhone: `Windows Phone`
        }, t.ENGINE_MAP = {
          Blink: `Blink`,
          EdgeHTML: `EdgeHTML`,
          Gecko: `Gecko`,
          Presto: `Presto`,
          Trident: `Trident`,
          WebKit: `WebKit`
        };
      },
      90: function (e, t, n) {
        t.__esModule = true, t.default = void 0;
        var r,
          i = (r = n(91)) && r.__esModule ? r : {
            default: r
          },
          a = n(18);
        function o(e, t) {
          for (var n = 0; n < t.length; n++) {
            var r = t[n];
            r.enumerable = r.enumerable || false, r.configurable = true, `value` in r && (r.writable = true), Object.defineProperty(e, r.key, r);
          }
        }
        t.default = function () {
          function e() {}
          var t, n, r;
          return e.getParser = function (e, t, n) {
            if (t === void 0 && (t = false), n === void 0 && (n = null), typeof e != `string`) throw Error(`UserAgent should be a string`);
            return new i.default(e, t, n);
          }, e.parse = function (e, t) {
            return t === void 0 && (t = null), new i.default(e, t).getResult();
          }, t = e, r = [{
            key: `BROWSER_MAP`,
            get: function () {
              return a.BROWSER_MAP;
            }
          }, {
            key: `ENGINE_MAP`,
            get: function () {
              return a.ENGINE_MAP;
            }
          }, {
            key: `OS_MAP`,
            get: function () {
              return a.OS_MAP;
            }
          }, {
            key: `PLATFORMS_MAP`,
            get: function () {
              return a.PLATFORMS_MAP;
            }
          }], (n = null) && o(t.prototype, n), r && o(t, r), e;
        }(), e.exports = t.default;
      },
      91: function (e, t, n) {
        t.__esModule = true, t.default = void 0;
        var r = c(n(92)),
          i = c(n(93)),
          a = c(n(94)),
          o = c(n(95)),
          s = c(n(17));
        function c(e) {
          return e && e.__esModule ? e : {
            default: e
          };
        }
        t.default = function () {
          function e(e, t, n) {
            if (t === void 0 && (t = false), n === void 0 && (n = null), e == null || e === ``) throw Error(`UserAgent parameter can't be empty`);
            this._ua = e;
            var r = false;
            typeof t == `boolean` ? (r = t, this._hints = n) : this._hints = typeof t == `object` && t ? t : null, this.parsedResult = {}, true !== r && this.parse();
          }
          var t = e.prototype;
          return t.getHints = function () {
            return this._hints;
          }, t.hasBrand = function (e) {
            if (!this._hints || !Array.isArray(this._hints.brands)) return false;
            var t = e.toLowerCase();
            return this._hints.brands.some(function (e) {
              return e.brand && e.brand.toLowerCase() === t;
            });
          }, t.getBrandVersion = function (e) {
            if (this._hints && Array.isArray(this._hints.brands)) {
              var t = e.toLowerCase(),
                n = this._hints.brands.find(function (e) {
                  return e.brand && e.brand.toLowerCase() === t;
                });
              return n ? n.version : void 0;
            }
          }, t.getUA = function () {
            return this._ua;
          }, t.test = function (e) {
            return e.test(this._ua);
          }, t.parseBrowser = function () {
            var e = this;
            this.parsedResult.browser = {};
            var t = s.default.find(r.default, function (t) {
              if (typeof t.test == `function`) return t.test(e);
              if (Array.isArray(t.test)) return t.test.some(function (t) {
                return e.test(t);
              });
              throw Error(`Browser's test function is not valid`);
            });
            return t && (this.parsedResult.browser = t.describe(this.getUA(), this)), this.parsedResult.browser;
          }, t.getBrowser = function () {
            return this.parsedResult.browser ? this.parsedResult.browser : this.parseBrowser();
          }, t.getBrowserName = function (e) {
            return e ? String(this.getBrowser().name).toLowerCase() || `` : this.getBrowser().name || ``;
          }, t.getBrowserVersion = function () {
            return this.getBrowser().version;
          }, t.getOS = function () {
            return this.parsedResult.os ? this.parsedResult.os : this.parseOS();
          }, t.parseOS = function () {
            var e = this;
            this.parsedResult.os = {};
            var t = s.default.find(i.default, function (t) {
              if (typeof t.test == `function`) return t.test(e);
              if (Array.isArray(t.test)) return t.test.some(function (t) {
                return e.test(t);
              });
              throw Error(`Browser's test function is not valid`);
            });
            return t && (this.parsedResult.os = t.describe(this.getUA())), this.parsedResult.os;
          }, t.getOSName = function (e) {
            var t = this.getOS().name;
            return e ? String(t).toLowerCase() || `` : t || ``;
          }, t.getOSVersion = function () {
            return this.getOS().version;
          }, t.getPlatform = function () {
            return this.parsedResult.platform ? this.parsedResult.platform : this.parsePlatform();
          }, t.getPlatformType = function (e) {
            e === void 0 && (e = false);
            var t = this.getPlatform().type;
            return e ? String(t).toLowerCase() || `` : t || ``;
          }, t.parsePlatform = function () {
            var e = this;
            this.parsedResult.platform = {};
            var t = s.default.find(a.default, function (t) {
              if (typeof t.test == `function`) return t.test(e);
              if (Array.isArray(t.test)) return t.test.some(function (t) {
                return e.test(t);
              });
              throw Error(`Browser's test function is not valid`);
            });
            return t && (this.parsedResult.platform = t.describe(this.getUA())), this.parsedResult.platform;
          }, t.getEngine = function () {
            return this.parsedResult.engine ? this.parsedResult.engine : this.parseEngine();
          }, t.getEngineName = function (e) {
            return e ? String(this.getEngine().name).toLowerCase() || `` : this.getEngine().name || ``;
          }, t.parseEngine = function () {
            var e = this;
            this.parsedResult.engine = {};
            var t = s.default.find(o.default, function (t) {
              if (typeof t.test == `function`) return t.test(e);
              if (Array.isArray(t.test)) return t.test.some(function (t) {
                return e.test(t);
              });
              throw Error(`Browser's test function is not valid`);
            });
            return t && (this.parsedResult.engine = t.describe(this.getUA())), this.parsedResult.engine;
          }, t.parse = function () {
            return this.parseBrowser(), this.parseOS(), this.parsePlatform(), this.parseEngine(), this;
          }, t.getResult = function () {
            return s.default.assign({}, this.parsedResult);
          }, t.satisfies = function (e) {
            var t = this,
              n = {},
              r = 0,
              i = {},
              a = 0;
            if (Object.keys(e).forEach(function (t) {
              var o = e[t];
              typeof o == `string` ? (i[t] = o, a += 1) : typeof o == `object` && (n[t] = o, r += 1);
            }), r > 0) {
              var o = Object.keys(n),
                c = s.default.find(o, function (e) {
                  return t.isOS(e);
                });
              if (c) {
                var l = this.satisfies(n[c]);
                if (l !== void 0) return l;
              }
              var u = s.default.find(o, function (e) {
                return t.isPlatform(e);
              });
              if (u) {
                var d = this.satisfies(n[u]);
                if (d !== void 0) return d;
              }
            }
            if (a > 0) {
              var f = Object.keys(i),
                p = s.default.find(f, function (e) {
                  return t.isBrowser(e, true);
                });
              if (p !== void 0) return this.compareVersion(i[p]);
            }
          }, t.isBrowser = function (e, t) {
            t === void 0 && (t = false);
            var n = this.getBrowserName().toLowerCase(),
              r = e.toLowerCase(),
              i = s.default.getBrowserTypeByAlias(r);
            return t && i && (r = i.toLowerCase()), r === n;
          }, t.compareVersion = function (e) {
            var t = [0],
              n = e,
              r = false,
              i = this.getBrowserVersion();
            if (typeof i == `string`) return e[0] === `>` || e[0] === `<` ? (n = e.substr(1), e[1] === `=` ? (r = true, n = e.substr(2)) : t = [], e[0] === `>` ? t.push(1) : t.push(-1)) : e[0] === `=` ? n = e.substr(1) : e[0] === `~` && (r = true, n = e.substr(1)), t.indexOf(s.default.compareVersions(i, n, r)) > -1;
          }, t.isOS = function (e) {
            return this.getOSName(true) === String(e).toLowerCase();
          }, t.isPlatform = function (e) {
            return this.getPlatformType(true) === String(e).toLowerCase();
          }, t.isEngine = function (e) {
            return this.getEngineName(true) === String(e).toLowerCase();
          }, t.is = function (e, t) {
            return t === void 0 && (t = false), this.isBrowser(e, t) || this.isOS(e) || this.isPlatform(e);
          }, t.some = function (e) {
            var t = this;
            return e === void 0 && (e = []), e.some(function (e) {
              return t.is(e);
            });
          }, e;
        }(), e.exports = t.default;
      },
      92: function (e, t, n) {
        t.__esModule = true, t.default = void 0;
        var r,
          i = (r = n(17)) && r.__esModule ? r : {
            default: r
          },
          a = /version\/(\d+(\.?_?\d+)+)/i;
        t.default = [{
          test: [/gptbot/i],
          describe: function (e) {
            var t = {
                name: `GPTBot`
              },
              n = i.default.getFirstMatch(/gptbot\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/chatgpt-user/i],
          describe: function (e) {
            var t = {
                name: `ChatGPT-User`
              },
              n = i.default.getFirstMatch(/chatgpt-user\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/oai-searchbot/i],
          describe: function (e) {
            var t = {
                name: `OAI-SearchBot`
              },
              n = i.default.getFirstMatch(/oai-searchbot\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/claudebot/i, /claude-web/i, /claude-user/i, /claude-searchbot/i],
          describe: function (e) {
            var t = {
                name: `ClaudeBot`
              },
              n = i.default.getFirstMatch(/(?:claudebot|claude-web|claude-user|claude-searchbot)\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/omgilibot/i, /webzio-extended/i],
          describe: function (e) {
            var t = {
                name: `Omgilibot`
              },
              n = i.default.getFirstMatch(/(?:omgilibot|webzio-extended)\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/diffbot/i],
          describe: function (e) {
            var t = {
                name: `Diffbot`
              },
              n = i.default.getFirstMatch(/diffbot\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/perplexitybot/i],
          describe: function (e) {
            var t = {
                name: `PerplexityBot`
              },
              n = i.default.getFirstMatch(/perplexitybot\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/perplexity-user/i],
          describe: function (e) {
            var t = {
                name: `Perplexity-User`
              },
              n = i.default.getFirstMatch(/perplexity-user\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/youbot/i],
          describe: function (e) {
            var t = {
                name: `YouBot`
              },
              n = i.default.getFirstMatch(/youbot\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/meta-webindexer/i],
          describe: function (e) {
            var t = {
                name: `Meta-WebIndexer`
              },
              n = i.default.getFirstMatch(/meta-webindexer\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/meta-externalads/i],
          describe: function (e) {
            var t = {
                name: `Meta-ExternalAds`
              },
              n = i.default.getFirstMatch(/meta-externalads\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/meta-externalagent/i],
          describe: function (e) {
            var t = {
                name: `Meta-ExternalAgent`
              },
              n = i.default.getFirstMatch(/meta-externalagent\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/meta-externalfetcher/i],
          describe: function (e) {
            var t = {
                name: `Meta-ExternalFetcher`
              },
              n = i.default.getFirstMatch(/meta-externalfetcher\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/googlebot/i],
          describe: function (e) {
            var t = {
                name: `Googlebot`
              },
              n = i.default.getFirstMatch(/googlebot\/(\d+(\.\d+))/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/linespider/i],
          describe: function (e) {
            var t = {
                name: `Linespider`
              },
              n = i.default.getFirstMatch(/(?:linespider)(?:-[-\w]+)?[\s/](\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/amazonbot/i],
          describe: function (e) {
            var t = {
                name: `AmazonBot`
              },
              n = i.default.getFirstMatch(/amazonbot\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/bingbot/i],
          describe: function (e) {
            var t = {
                name: `BingCrawler`
              },
              n = i.default.getFirstMatch(/bingbot\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/baiduspider/i],
          describe: function (e) {
            var t = {
                name: `BaiduSpider`
              },
              n = i.default.getFirstMatch(/baiduspider\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/duckduckbot/i],
          describe: function (e) {
            var t = {
                name: `DuckDuckBot`
              },
              n = i.default.getFirstMatch(/duckduckbot\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/ia_archiver/i],
          describe: function (e) {
            var t = {
                name: `InternetArchiveCrawler`
              },
              n = i.default.getFirstMatch(/ia_archiver\/(\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/facebookexternalhit/i, /facebookcatalog/i],
          describe: function () {
            return {
              name: `FacebookExternalHit`
            };
          }
        }, {
          test: [/slackbot/i, /slack-imgProxy/i],
          describe: function (e) {
            var t = {
                name: `SlackBot`
              },
              n = i.default.getFirstMatch(/(?:slackbot|slack-imgproxy)(?:-[-\w]+)?[\s/](\d+(\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/yahoo!?[\s/]*slurp/i],
          describe: function () {
            return {
              name: `YahooSlurp`
            };
          }
        }, {
          test: [/yandexbot/i, /yandexmobilebot/i],
          describe: function () {
            return {
              name: `YandexBot`
            };
          }
        }, {
          test: [/pingdom/i],
          describe: function () {
            return {
              name: `PingdomBot`
            };
          }
        }, {
          test: [/opera/i],
          describe: function (e) {
            var t = {
                name: `Opera`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:opera)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/opr\/|opios/i],
          describe: function (e) {
            var t = {
                name: `Opera`
              },
              n = i.default.getFirstMatch(/(?:opr|opios)[\s/](\S+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/SamsungBrowser/i],
          describe: function (e) {
            var t = {
                name: `Samsung Internet for Android`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:SamsungBrowser)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/Whale/i],
          describe: function (e) {
            var t = {
                name: `NAVER Whale Browser`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:whale)[\s/](\d+(?:\.\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/PaleMoon/i],
          describe: function (e) {
            var t = {
                name: `Pale Moon`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:PaleMoon)[\s/](\d+(?:\.\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/MZBrowser/i],
          describe: function (e) {
            var t = {
                name: `MZ Browser`
              },
              n = i.default.getFirstMatch(/(?:MZBrowser)[\s/](\d+(?:\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/focus/i],
          describe: function (e) {
            var t = {
                name: `Focus`
              },
              n = i.default.getFirstMatch(/(?:focus)[\s/](\d+(?:\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/swing/i],
          describe: function (e) {
            var t = {
                name: `Swing`
              },
              n = i.default.getFirstMatch(/(?:swing)[\s/](\d+(?:\.\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/coast/i],
          describe: function (e) {
            var t = {
                name: `Opera Coast`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:coast)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/opt\/\d+(?:.?_?\d+)+/i],
          describe: function (e) {
            var t = {
                name: `Opera Touch`
              },
              n = i.default.getFirstMatch(/(?:opt)[\s/](\d+(\.?_?\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/yabrowser/i],
          describe: function (e) {
            var t = {
                name: `Yandex Browser`
              },
              n = i.default.getFirstMatch(/(?:yabrowser)[\s/](\d+(\.?_?\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/ucbrowser/i],
          describe: function (e) {
            var t = {
                name: `UC Browser`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:ucbrowser)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/Maxthon|mxios/i],
          describe: function (e) {
            var t = {
                name: `Maxthon`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:Maxthon|mxios)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/epiphany/i],
          describe: function (e) {
            var t = {
                name: `Epiphany`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:epiphany)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/puffin/i],
          describe: function (e) {
            var t = {
                name: `Puffin`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:puffin)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/sleipnir/i],
          describe: function (e) {
            var t = {
                name: `Sleipnir`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:sleipnir)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/k-meleon/i],
          describe: function (e) {
            var t = {
                name: `K-Meleon`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/(?:k-meleon)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/micromessenger/i],
          describe: function (e) {
            var t = {
                name: `WeChat`
              },
              n = i.default.getFirstMatch(/(?:micromessenger)[\s/](\d+(\.?_?\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/qqbrowser/i],
          describe: function (e) {
            var t = {
                name: /qqbrowserlite/i.test(e) ? `QQ Browser Lite` : `QQ Browser`
              },
              n = i.default.getFirstMatch(/(?:qqbrowserlite|qqbrowser)[/](\d+(\.?_?\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/msie|trident/i],
          describe: function (e) {
            var t = {
                name: `Internet Explorer`
              },
              n = i.default.getFirstMatch(/(?:msie |rv:)(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/\sedg\//i],
          describe: function (e) {
            var t = {
                name: `Microsoft Edge`
              },
              n = i.default.getFirstMatch(/\sedg\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/edg([ea]|ios)/i],
          describe: function (e) {
            var t = {
                name: `Microsoft Edge`
              },
              n = i.default.getSecondMatch(/edg([ea]|ios)\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/vivaldi/i],
          describe: function (e) {
            var t = {
                name: `Vivaldi`
              },
              n = i.default.getFirstMatch(/vivaldi\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/seamonkey/i],
          describe: function (e) {
            var t = {
                name: `SeaMonkey`
              },
              n = i.default.getFirstMatch(/seamonkey\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/sailfish/i],
          describe: function (e) {
            var t = {
                name: `Sailfish`
              },
              n = i.default.getFirstMatch(/sailfish\s?browser\/(\d+(\.\d+)?)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/silk/i],
          describe: function (e) {
            var t = {
                name: `Amazon Silk`
              },
              n = i.default.getFirstMatch(/silk\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/phantom/i],
          describe: function (e) {
            var t = {
                name: `PhantomJS`
              },
              n = i.default.getFirstMatch(/phantomjs\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/slimerjs/i],
          describe: function (e) {
            var t = {
                name: `SlimerJS`
              },
              n = i.default.getFirstMatch(/slimerjs\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/blackberry|\bbb\d+/i, /rim\stablet/i],
          describe: function (e) {
            var t = {
                name: `BlackBerry`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/blackberry[\d]+\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/(web|hpw)[o0]s/i],
          describe: function (e) {
            var t = {
                name: `WebOS Browser`
              },
              n = i.default.getFirstMatch(a, e) || i.default.getFirstMatch(/w(?:eb)?[o0]sbrowser\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/bada/i],
          describe: function (e) {
            var t = {
                name: `Bada`
              },
              n = i.default.getFirstMatch(/dolfin\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/tizen/i],
          describe: function (e) {
            var t = {
                name: `Tizen`
              },
              n = i.default.getFirstMatch(/(?:tizen\s?)?browser\/(\d+(\.?_?\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/qupzilla/i],
          describe: function (e) {
            var t = {
                name: `QupZilla`
              },
              n = i.default.getFirstMatch(/(?:qupzilla)[\s/](\d+(\.?_?\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/librewolf/i],
          describe: function (e) {
            var t = {
                name: `LibreWolf`
              },
              n = i.default.getFirstMatch(/(?:librewolf)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/firefox|iceweasel|fxios/i],
          describe: function (e) {
            var t = {
                name: `Firefox`
              },
              n = i.default.getFirstMatch(/(?:firefox|iceweasel|fxios)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/electron/i],
          describe: function (e) {
            var t = {
                name: `Electron`
              },
              n = i.default.getFirstMatch(/(?:electron)\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/sogoumobilebrowser/i, /metasr/i, /se 2\.[x]/i],
          describe: function (e) {
            var t = {
                name: `Sogou Browser`
              },
              n = i.default.getFirstMatch(/(?:sogoumobilebrowser)[\s/](\d+(\.?_?\d+)+)/i, e),
              r = i.default.getFirstMatch(/(?:chrome|crios|crmo)\/(\d+(\.?_?\d+)+)/i, e),
              a = i.default.getFirstMatch(/se ([\d.]+)x/i, e),
              o = n || r || a;
            return o && (t.version = o), t;
          }
        }, {
          test: [/MiuiBrowser/i],
          describe: function (e) {
            var t = {
                name: `Miui`
              },
              n = i.default.getFirstMatch(/(?:MiuiBrowser)[\s/](\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: function (e) {
            return !!e.hasBrand(`DuckDuckGo`) || e.test(/\sDdg\/[\d.]+$/i);
          },
          describe: function (e, t) {
            var n = {
              name: `DuckDuckGo`
            };
            if (t) {
              var r = t.getBrandVersion(`DuckDuckGo`);
              if (r) return n.version = r, n;
            }
            var a = i.default.getFirstMatch(/\sDdg\/([\d.]+)$/i, e);
            return a && (n.version = a), n;
          }
        }, {
          test: function (e) {
            return e.hasBrand(`Brave`);
          },
          describe: function (e, t) {
            var n = {
              name: `Brave`
            };
            if (t) {
              var r = t.getBrandVersion(`Brave`);
              if (r) return n.version = r, n;
            }
            return n;
          }
        }, {
          test: [/chromium/i],
          describe: function (e) {
            var t = {
                name: `Chromium`
              },
              n = i.default.getFirstMatch(/(?:chromium)[\s/](\d+(\.?_?\d+)+)/i, e) || i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/chrome|crios|crmo/i],
          describe: function (e) {
            var t = {
                name: `Chrome`
              },
              n = i.default.getFirstMatch(/(?:chrome|crios|crmo)\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/GSA/i],
          describe: function (e) {
            var t = {
                name: `Google Search`
              },
              n = i.default.getFirstMatch(/(?:GSA)\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: function (e) {
            var t = !e.test(/like android/i),
              n = e.test(/android/i);
            return t && n;
          },
          describe: function (e) {
            var t = {
                name: `Android Browser`
              },
              n = i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/playstation 4/i],
          describe: function (e) {
            var t = {
                name: `PlayStation 4`
              },
              n = i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/safari|applewebkit/i],
          describe: function (e) {
            var t = {
                name: `Safari`
              },
              n = i.default.getFirstMatch(a, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/.*/i],
          describe: function (e) {
            var t = e.search(`\\(`) === -1 ? /^(.*)\/(.*) / : /^(.*)\/(.*)[ \t]\((.*)/;
            return {
              name: i.default.getFirstMatch(t, e),
              version: i.default.getSecondMatch(t, e)
            };
          }
        }], e.exports = t.default;
      },
      93: function (e, t, n) {
        t.__esModule = true, t.default = void 0;
        var r,
          i = (r = n(17)) && r.__esModule ? r : {
            default: r
          },
          a = n(18);
        t.default = [{
          test: [/Roku\/DVP/],
          describe: function (e) {
            var t = i.default.getFirstMatch(/Roku\/DVP-(\d+\.\d+)/i, e);
            return {
              name: a.OS_MAP.Roku,
              version: t
            };
          }
        }, {
          test: [/windows phone/i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/windows phone (?:os)?\s?(\d+(\.\d+)*)/i, e);
            return {
              name: a.OS_MAP.WindowsPhone,
              version: t
            };
          }
        }, {
          test: [/windows /i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/Windows ((NT|XP)( \d\d?.\d)?)/i, e),
              n = i.default.getWindowsVersionName(t);
            return {
              name: a.OS_MAP.Windows,
              version: t,
              versionName: n
            };
          }
        }, {
          test: [/Macintosh(.*?) FxiOS(.*?)\//],
          describe: function (e) {
            var t = {
                name: a.OS_MAP.iOS
              },
              n = i.default.getSecondMatch(/(Version\/)(\d[\d.]+)/, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/macintosh/i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/mac os x (\d+(\.?_?\d+)+)/i, e).replace(/[_\s]/g, `.`),
              n = i.default.getMacOSVersionName(t),
              r = {
                name: a.OS_MAP.MacOS,
                version: t
              };
            return n && (r.versionName = n), r;
          }
        }, {
          test: [/(ipod|iphone|ipad)/i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/os (\d+([_\s]\d+)*) like mac os x/i, e).replace(/[_\s]/g, `.`);
            return {
              name: a.OS_MAP.iOS,
              version: t
            };
          }
        }, {
          test: [/OpenHarmony/i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/OpenHarmony\s+(\d+(\.\d+)*)/i, e);
            return {
              name: a.OS_MAP.HarmonyOS,
              version: t
            };
          }
        }, {
          test: function (e) {
            var t = !e.test(/like android/i),
              n = e.test(/android/i);
            return t && n;
          },
          describe: function (e) {
            var t = i.default.getFirstMatch(/android[\s/-](\d+(\.\d+)*)/i, e),
              n = i.default.getAndroidVersionName(t),
              r = {
                name: a.OS_MAP.Android,
                version: t
              };
            return n && (r.versionName = n), r;
          }
        }, {
          test: [/(web|hpw)[o0]s/i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/(?:web|hpw)[o0]s\/(\d+(\.\d+)*)/i, e),
              n = {
                name: a.OS_MAP.WebOS
              };
            return t && t.length && (n.version = t), n;
          }
        }, {
          test: [/blackberry|\bbb\d+/i, /rim\stablet/i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/rim\stablet\sos\s(\d+(\.\d+)*)/i, e) || i.default.getFirstMatch(/blackberry\d+\/(\d+([_\s]\d+)*)/i, e) || i.default.getFirstMatch(/\bbb(\d+)/i, e);
            return {
              name: a.OS_MAP.BlackBerry,
              version: t
            };
          }
        }, {
          test: [/bada/i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/bada\/(\d+(\.\d+)*)/i, e);
            return {
              name: a.OS_MAP.Bada,
              version: t
            };
          }
        }, {
          test: [/tizen/i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/tizen[/\s](\d+(\.\d+)*)/i, e);
            return {
              name: a.OS_MAP.Tizen,
              version: t
            };
          }
        }, {
          test: [/linux/i],
          describe: function () {
            return {
              name: a.OS_MAP.Linux
            };
          }
        }, {
          test: [/CrOS/],
          describe: function () {
            return {
              name: a.OS_MAP.ChromeOS
            };
          }
        }, {
          test: [/PlayStation 4/],
          describe: function (e) {
            var t = i.default.getFirstMatch(/PlayStation 4[/\s](\d+(\.\d+)*)/i, e);
            return {
              name: a.OS_MAP.PlayStation4,
              version: t
            };
          }
        }], e.exports = t.default;
      },
      94: function (e, t, n) {
        t.__esModule = true, t.default = void 0;
        var r,
          i = (r = n(17)) && r.__esModule ? r : {
            default: r
          },
          a = n(18);
        t.default = [{
          test: [/googlebot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Google`
            };
          }
        }, {
          test: [/linespider/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Line`
            };
          }
        }, {
          test: [/amazonbot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Amazon`
            };
          }
        }, {
          test: [/gptbot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `OpenAI`
            };
          }
        }, {
          test: [/chatgpt-user/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `OpenAI`
            };
          }
        }, {
          test: [/oai-searchbot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `OpenAI`
            };
          }
        }, {
          test: [/baiduspider/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Baidu`
            };
          }
        }, {
          test: [/bingbot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Bing`
            };
          }
        }, {
          test: [/duckduckbot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `DuckDuckGo`
            };
          }
        }, {
          test: [/claudebot/i, /claude-web/i, /claude-user/i, /claude-searchbot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Anthropic`
            };
          }
        }, {
          test: [/omgilibot/i, /webzio-extended/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Webz.io`
            };
          }
        }, {
          test: [/diffbot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Diffbot`
            };
          }
        }, {
          test: [/perplexitybot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Perplexity AI`
            };
          }
        }, {
          test: [/perplexity-user/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Perplexity AI`
            };
          }
        }, {
          test: [/youbot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `You.com`
            };
          }
        }, {
          test: [/ia_archiver/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Internet Archive`
            };
          }
        }, {
          test: [/meta-webindexer/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Meta`
            };
          }
        }, {
          test: [/meta-externalads/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Meta`
            };
          }
        }, {
          test: [/meta-externalagent/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Meta`
            };
          }
        }, {
          test: [/meta-externalfetcher/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Meta`
            };
          }
        }, {
          test: [/facebookexternalhit/i, /facebookcatalog/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Meta`
            };
          }
        }, {
          test: [/slackbot/i, /slack-imgProxy/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Slack`
            };
          }
        }, {
          test: [/yahoo/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Yahoo`
            };
          }
        }, {
          test: [/yandexbot/i, /yandexmobilebot/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Yandex`
            };
          }
        }, {
          test: [/pingdom/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.bot,
              vendor: `Pingdom`
            };
          }
        }, {
          test: [/huawei/i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/(can-l01)/i, e) && `Nova`,
              n = {
                type: a.PLATFORMS_MAP.mobile,
                vendor: `Huawei`
              };
            return t && (n.model = t), n;
          }
        }, {
          test: [/nexus\s*(?:7|8|9|10).*/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tablet,
              vendor: `Nexus`
            };
          }
        }, {
          test: [/ipad/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tablet,
              vendor: `Apple`,
              model: `iPad`
            };
          }
        }, {
          test: [/Macintosh(.*?) FxiOS(.*?)\//],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tablet,
              vendor: `Apple`,
              model: `iPad`
            };
          }
        }, {
          test: [/kftt build/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tablet,
              vendor: `Amazon`,
              model: `Kindle Fire HD 7`
            };
          }
        }, {
          test: [/silk/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tablet,
              vendor: `Amazon`
            };
          }
        }, {
          test: [/tablet(?! pc)/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tablet
            };
          }
        }, {
          test: function (e) {
            var t = e.test(/ipod|iphone/i),
              n = e.test(/like (ipod|iphone)/i);
            return t && !n;
          },
          describe: function (e) {
            var t = i.default.getFirstMatch(/(ipod|iphone)/i, e);
            return {
              type: a.PLATFORMS_MAP.mobile,
              vendor: `Apple`,
              model: t
            };
          }
        }, {
          test: [/nexus\s*[0-6].*/i, /galaxy nexus/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.mobile,
              vendor: `Nexus`
            };
          }
        }, {
          test: [/Nokia/i],
          describe: function (e) {
            var t = i.default.getFirstMatch(/Nokia\s+([0-9]+(\.[0-9]+)?)/i, e),
              n = {
                type: a.PLATFORMS_MAP.mobile,
                vendor: `Nokia`
              };
            return t && (n.model = t), n;
          }
        }, {
          test: [/[^-]mobi/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.mobile
            };
          }
        }, {
          test: function (e) {
            return e.getBrowserName(true) === `blackberry`;
          },
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.mobile,
              vendor: `BlackBerry`
            };
          }
        }, {
          test: function (e) {
            return e.getBrowserName(true) === `bada`;
          },
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.mobile
            };
          }
        }, {
          test: function (e) {
            return e.getBrowserName() === `windows phone`;
          },
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.mobile,
              vendor: `Microsoft`
            };
          }
        }, {
          test: function (e) {
            var t = Number(String(e.getOSVersion()).split(`.`)[0]);
            return e.getOSName(true) === `android` && t >= 3;
          },
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tablet
            };
          }
        }, {
          test: function (e) {
            return e.getOSName(true) === `android`;
          },
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.mobile
            };
          }
        }, {
          test: [/smart-?tv|smarttv/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tv
            };
          }
        }, {
          test: [/netcast/i],
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tv
            };
          }
        }, {
          test: function (e) {
            return e.getOSName(true) === `macos`;
          },
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.desktop,
              vendor: `Apple`
            };
          }
        }, {
          test: function (e) {
            return e.getOSName(true) === `windows`;
          },
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.desktop
            };
          }
        }, {
          test: function (e) {
            return e.getOSName(true) === `linux`;
          },
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.desktop
            };
          }
        }, {
          test: function (e) {
            return e.getOSName(true) === `playstation 4`;
          },
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tv
            };
          }
        }, {
          test: function (e) {
            return e.getOSName(true) === `roku`;
          },
          describe: function () {
            return {
              type: a.PLATFORMS_MAP.tv
            };
          }
        }], e.exports = t.default;
      },
      95: function (e, t, n) {
        t.__esModule = true, t.default = void 0;
        var r,
          i = (r = n(17)) && r.__esModule ? r : {
            default: r
          },
          a = n(18);
        t.default = [{
          test: function (e) {
            return e.getBrowserName(true) === `microsoft edge`;
          },
          describe: function (e) {
            if (/\sedg\//i.test(e)) return {
              name: a.ENGINE_MAP.Blink
            };
            var t = i.default.getFirstMatch(/edge\/(\d+(\.?_?\d+)+)/i, e);
            return {
              name: a.ENGINE_MAP.EdgeHTML,
              version: t
            };
          }
        }, {
          test: [/trident/i],
          describe: function (e) {
            var t = {
                name: a.ENGINE_MAP.Trident
              },
              n = i.default.getFirstMatch(/trident\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: function (e) {
            return e.test(/presto/i);
          },
          describe: function (e) {
            var t = {
                name: a.ENGINE_MAP.Presto
              },
              n = i.default.getFirstMatch(/presto\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: function (e) {
            var t = e.test(/gecko/i),
              n = e.test(/like gecko/i);
            return t && !n;
          },
          describe: function (e) {
            var t = {
                name: a.ENGINE_MAP.Gecko
              },
              n = i.default.getFirstMatch(/gecko\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }, {
          test: [/(apple)?webkit\/537\.36/i],
          describe: function () {
            return {
              name: a.ENGINE_MAP.Blink
            };
          }
        }, {
          test: [/(apple)?webkit/i],
          describe: function (e) {
            var t = {
                name: a.ENGINE_MAP.WebKit
              },
              n = i.default.getFirstMatch(/webkit\/(\d+(\.?_?\d+)+)/i, e);
            return n && (t.version = n), t;
          }
        }], e.exports = t.default;
      }
    });
  });
})(), 1);

export { MO, XO, ZO, aNt, cNt, classNames, dNt, lNt, sNt, uNt };
