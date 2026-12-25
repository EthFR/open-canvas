import htmlEntityTable from "../data/html-entities.json";
import { $g, Ah, Kh, LIn, React, __, _g, defineExports, die, eg, fg, hM, jsxRuntime, lg, mg, mh, pg, ph, ug, v_, xoe } from "../runtime.js";

var DisclosureContext = React.createContext(void 0);
function zIn() {
  let e = React.useContext(DisclosureContext);
  if (e === void 0) throw Error(mh(15));
  return e;
}

var BIn = `data-open`;
var VIn = `data-closed`;
var HIn = die;
var UIn = `data-panel-open`;
var WIn = {
  [BIn]: ``
};
var GIn = {
  [VIn]: ``
};
var KIn = {
  open(e) {
    return e ? {
      [UIn]: ``
    } : null;
  }
};
var qIn = {
  open(e) {
    return e ? WIn : GIn;
  },
  ...Kh
};
var DisclosureRoot = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      defaultOpen: i = false,
      disabled: a = false,
      onOpenChange: o,
      open: s,
      style: c,
      ...l
    } = e,
    u = mg(o),
    d = LIn({
      open: s,
      defaultOpen: i,
      onOpenChange: u,
      disabled: a
    }),
    f = React.useMemo(() => ({
      open: d.open,
      disabled: d.disabled,
      transitionStatus: d.transitionStatus
    }), [d.open, d.disabled, d.transitionStatus]),
    p = React.useMemo(() => ({
      ...d,
      onOpenChange: u,
      state: f
    }), [d, u, f]),
    m = $g(`div`, e, {
      state: f,
      ref: t,
      props: l,
      stateAttributesMapping: qIn
    });
  return <DisclosureContext.Provider value={p}>{m}</DisclosureContext.Provider>;
});
var YIn = {
  ...KIn,
  ...Kh
};
var DisclosureTrigger = React.forwardRef(function (e, t) {
  let {
      panelId: n,
      open: r,
      handleTrigger: i,
      state: a,
      disabled: o
    } = zIn(),
    {
      className: s,
      disabled: c = o,
      render: l,
      nativeButton: u = true,
      style: d,
      ...f
    } = e,
    {
      getButtonProps: p,
      buttonRef: m
    } = hM({
      disabled: c,
      focusableWhenDisabled: true,
      native: u
    });
  return $g(`button`, e, {
    state: a,
    ref: [t, m],
    props: [{
      "aria-controls": r ? n : void 0,
      "aria-expanded": r,
      onClick: i
    }, f, p],
    stateAttributesMapping: YIn
  });
});
var RG = {
  height: void 0,
  width: void 0
};
function ZIn(e) {
  let {
      externalRef: t,
      hiddenUntilFound: n,
      id: r,
      keepMounted: i,
      mounted: a,
      onOpenChange: o,
      open: s,
      setMounted: c,
      setOpen: l,
      transitionStatus: u
    } = e,
    d = React.useRef(null),
    f = React.useRef(null),
    [p, m] = React.useState(RG),
    h = React.useRef(RG),
    g = React.useRef(false),
    _ = React.useRef(s),
    v = React.useRef(false),
    [y, b] = React.useState(false),
    x = React.useRef(null),
    S = fg(t, d),
    C = pg(s),
    w = __(d),
    T = !s && !a,
    E = y ? `idle` : u,
    D = s && (_.current || v.current),
    O = !s && a && f.current === `css-animation` && p.height === void 0 && p.width === void 0 ? h.current : p,
    k = n && T && f.current !== `css-animation`,
    A = mg((e, t = true) => {
      t && (h.current = e), m(e);
    }),
    j = mg(() => {
      x.current?.(), x.current = null;
    }),
    M = mg(e => {
      j(), x.current = () => {
        x.current = null, e();
      };
    }),
    N = mg(() => {
      s && a && f.current === `css-animation` && (v.current = true);
    });
  ph(() => {
    y && u !== `starting` && b(false);
  }, [y, u]), React.useEffect(() => () => {
    N(), j();
  }, [N, j]), ph(() => {
    let e = d.current;
    if (!e) return;
    !s && x.current && j();
    let t = QIn(e, D);
    if (f.current = t, s && u === `idle` && _.current && t === `css-animation`) {
      h.current = zG(e);
      return;
    }
    if (s && u === `starting`) {
      let n = g.current;
      if (g.current = false, t === `none`) {
        A(zG(e)), b(true);
        return;
      }
      if (t === `css-transition`) {
        let t = eLn(e);
        if (A(zG(e)), !n) return t;
        let r = BG(e, `transition-duration`, `0s`);
        return M(r), b(true), t;
      }
      A(zG(e));
      let r = BG(e, `animation-name`, `none`);
      if (!n) {
        r();
        return;
      }
      let i = BG(e, `animation-duration`, `0s`);
      r(), M(i), b(true);
      return;
    }
    if (!s && a && (u === `idle` || u === `starting`)) {
      if (_.current = false, v.current = false, t === `none`) {
        A(RG, false), c(false);
        return;
      }
      A(zG(e));
      return;
    }
    if (u !== `ending`) return;
    if (t === `none`) {
      c(false);
      return;
    }
    let n = zG(e);
    n.height > 0 || n.width > 0 ? (A(n), t === `css-animation` && BG(e, `animation-name`, `none`)()) : c(false);
  }, [a, s, j, A, c, M, D, u]), v_({
    enabled: s && a && E === `idle`,
    open: true,
    ref: d,
    onComplete() {
      s && A(RG, false);
    }
  }), React.useEffect(() => {
    if (s || !a || E !== `ending` || !d.current) return;
    let e = new AbortController(),
      t = -1;
    function n() {
      C.current || (c(false), A(RG, false));
    }
    return t = _g.request(() => {
      w(n, e.signal);
    }), () => {
      _g.cancel(t), e.abort();
    };
  }, [C, a, s, E, w, A, c]), ph(() => {
    let e = d.current;
    e && n && T && e.setAttribute(`hidden`, `until-found`);
  }, [T, n]), React.useEffect(function () {
    let e = d.current;
    if (!e) return;
    function t(e) {
      let t = lg(eg, e);
      o(true, t), t.isCanceled || (g.current = true, l(true));
    }
    return ug(e, `beforematch`, t);
  }, [o, l]);
  let P = i || n || a || s;
  return {
    height: O.height,
    props: {
      ...(k ? {
        [HIn]: ``
      } : void 0),
      hidden: T,
      id: r
    },
    ref: S,
    shouldPreventOpenAnimation: D,
    shouldRender: P,
    transitionStatus: E,
    width: O.width
  };
}

function zG(e) {
  return {
    height: e.scrollHeight,
    width: e.scrollWidth
  };
}

function QIn(e, t) {
  let n = Ah(e).getComputedStyle(e),
    r = (n.animationName.split(`,`).map(e => e.trim()).some(e => e !== `` && e !== `none`) || t) && $In(n.animationDuration),
    i = $In(n.transitionDuration);
  return r && i || i ? `css-transition` : r ? `css-animation` : `none`;
}

function $In(e) {
  return e.split(`,`).map(e => e.trim()).some(e => e !== `` && Number.parseFloat(e) > 0);
}

function BG(e, t, n) {
  let r = e.style.getPropertyValue(t),
    i = e.style.getPropertyPriority(t);
  return e.style.setProperty(t, n), () => {
    r === `` ? e.style.removeProperty(t) : e.style.setProperty(t, r, i);
  };
}

function eLn(e) {
  let t = {
    "justify-content": e.style.justifyContent,
    "align-items": e.style.alignItems,
    "align-content": e.style.alignContent,
    "justify-items": e.style.justifyItems
  };
  Object.keys(t).forEach(t => {
    e.style.setProperty(t, `initial`, `important`);
  });
  function n() {
    Object.entries(t).forEach(([t, n]) => {
      n === `` ? e.style.removeProperty(t) : e.style.setProperty(t, n);
    });
  }
  let r = _g.request(n);
  return () => {
    _g.cancel(r), n();
  };
}

var tLn = `--collapsible-panel-height`;
var nLn = `--collapsible-panel-width`;
var DisclosurePanel = React.forwardRef(function (e, t) {
  let {
      className: n,
      hiddenUntilFound: r,
      keepMounted: i,
      render: a,
      id: o,
      style: s,
      ...c
    } = e,
    {
      defaultPanelId: l,
      mounted: u,
      onOpenChange: d,
      open: f,
      setMounted: p,
      setPanelIdState: m,
      setOpen: h,
      state: g,
      transitionStatus: _
    } = zIn(),
    v = r ?? false,
    y = i ?? false,
    b = o || void 0,
    x = b ?? l;
  ph(() => (m(e => b ?? (e === null ? void 0 : e)), () => {
    m(e => e === b ? null : e);
  }), [b, m]);
  let {
      height: S,
      props: C,
      ref: w,
      shouldPreventOpenAnimation: T,
      shouldRender: E,
      transitionStatus: D,
      width: O
    } = ZIn({
      externalRef: t,
      hiddenUntilFound: v,
      id: x,
      keepMounted: y,
      mounted: u,
      onOpenChange: d,
      open: f,
      setMounted: p,
      setOpen: h,
      transitionStatus: _
    }),
    k = {
      ...g,
      transitionStatus: D
    },
    A = xoe(s, k),
    j = $g(`div`, {
      ...e,
      style: void 0
    }, {
      state: k,
      ref: w,
      props: [C, {
        style: {
          [tLn]: S === void 0 ? `auto` : `${S}px`,
          [nLn]: O === void 0 ? `auto` : `${O}px`
        }
      }, c, A ? {
        style: A
      } : void 0, T ? {
        style: {
          animationName: `none`
        }
      } : void 0],
      stateAttributesMapping: qIn
    });
  return E ? j : null;
});
var VG = function (e) {
  if (e == null) return sLn;
  if (typeof e == `function`) return HG(e);
  if (typeof e == `object`) return Array.isArray(e) ? iLn(e) : aLn(e);
  if (typeof e == `string`) return oLn(e);
  throw Error(`Expected function, string, or object as test`);
};
function iLn(e) {
  let t = [],
    n = -1;
  for (; ++n < e.length;) t[n] = VG(e[n]);
  return HG(r);
  function r(...e) {
    let n = -1;
    for (; ++n < t.length;) if (t[n].apply(this, e)) return true;
    return false;
  }
}

function aLn(e) {
  let t = e;
  return HG(n);
  function n(n) {
    let r = n,
      i;
    for (i in e) if (r[i] !== t[i]) return false;
    return true;
  }
}

function oLn(e) {
  return HG(t);
  function t(t) {
    return t && t.type === e;
  }
}

function HG(e) {
  return t;
  function t(t, n, r) {
    return !!(cLn(t) && e.call(this, t, typeof n == `number` ? n : void 0, r || void 0));
  }
}

function sLn() {
  return true;
}

function cLn(e) {
  return typeof e == `object` && !!e && `type` in e;
}

function lLn(e) {
  return e;
}

var uLn = [];
var UG = `skip`;
function dLn(e, t, n, r) {
  let i;
  typeof t == `function` && typeof n != `function` ? (r = n, n = t) : i = t;
  let a = VG(i),
    o = r ? -1 : 1;
  s(e, void 0, [])();
  function s(e, i, c) {
    let l = e && typeof e == `object` ? e : {};
    if (typeof l.type == `string`) {
      let t = typeof l.tagName == `string` ? l.tagName : typeof l.name == `string` ? l.name : void 0;
      Object.defineProperty(u, "name", {
        value: `node (` + lLn(e.type + (t ? `<` + t + `>` : ``)) + `)`
      });
    }
    return u;
    function u() {
      let l = uLn,
        u,
        d,
        f;
      if ((!t || a(e, i, c[c.length - 1] || void 0)) && (l = fLn(n(e, c)), l[0] === false)) return l;
      if (`children` in e && e.children) {
        let t = e;
        if (t.children && l[0] !== `skip`) for (d = (r ? t.children.length : -1) + o, f = c.concat(t); d > -1 && d < t.children.length;) {
          if (u = s(t.children[d], d, f)(), u[0] === false) return u;
          d = typeof u[1] == `number` ? u[1] : d + o;
        }
      }
      return l;
    }
  }
}

function fLn(e) {
  return Array.isArray(e) ? e : typeof e == `number` ? [true, e] : e == null ? uLn : [e];
}

function WG(e, t, n, r) {
  let i, a, o;
  typeof t == `function` && typeof n != `function` ? (a = void 0, o = t, i = n) : (a = t, o = n, i = r), dLn(e, a, s, i);
  function s(e, t) {
    let n = t[t.length - 1],
      r = n ? n.children.indexOf(e) : void 0;
    return o(e, r, n);
  }
}

var GG = {
  indicator: `indicator`,
  textOnly: `text-only`,
  remove: `remove`
};
function pLn({
  defaultOrigin: e = ``,
  allowedLinkPrefixes: t = [],
  allowedImagePrefixes: n = [],
  allowDataImages: r = false,
  allowedProtocols: i = [],
  blockedImageClass: a = `inline-block bg-gray-200 dark:bg-gray-700 text-gray-600 dark:text-gray-400 px-3 py-1 rounded text-sm`,
  blockedLinkClass: o = `text-gray-500`,
  linkBlockPolicy: s = GG.indicator,
  imageBlockPolicy: c = GG.indicator
}) {
  let l = t.length && !t.every(e => e === `*`),
    u = n.length && !n.every(e => e === `*`);
  if (!e && (l || u)) throw Error(`defaultOrigin is required when allowedLinkPrefixes or allowedImagePrefixes are provided`);
  return l => {
    let u = CLn(e, t, n, r, i, a, o, s, c);
    yLn(l), WG(l, u);
  };
}

function mLn(e, t) {
  if (typeof e != `string`) return null;
  try {
    return new URL(e);
  } catch {
    if (t) try {
      return new URL(e, t);
    } catch {
      return null;
    }
    if (e.startsWith(`/`) || e.startsWith(`./`) || e.startsWith(`../`)) try {
      return new URL(e, `http://example.com`);
    } catch {
      return null;
    }
    return null;
  }
}

function hLn(e) {
  return typeof e == `string` ? e.startsWith(`/`) || e.startsWith(`./`) || e.startsWith(`../`) : false;
}

var gLn = new Set([`https:`, `http:`, `irc:`, `ircs:`, `mailto:`, `xmpp:`, `blob:`]);
var _Ln = new Set([`javascript:`, `data:`, `file:`, `vbscript:`]);
function vLn(e, t, n, r = false, i = false, a = []) {
  if (!e) return null;
  if (typeof e == `string` && e.startsWith(`#`) && !i) try {
    if (new URL(e, `http://example.com`).hash === e) return e;
  } catch {}
  if (typeof e == `string` && e.startsWith(`data:`)) return i && r && e.startsWith(`data:image/`) ? e : null;
  if (typeof e == `string` && e.startsWith(`blob:`)) {
    try {
      if (new URL(e).protocol === `blob:` && e.length > 5) {
        let t = e.substring(5);
        if (t && t.length > 0 && t !== `invalid`) return e;
      }
    } catch {
      return null;
    }
    return null;
  }
  let o = mLn(e, n);
  if (!o || _Ln.has(o.protocol) || !(gLn.has(o.protocol) || a.includes(o.protocol) || a.includes(`*`))) return null;
  if (o.protocol === `mailto:` || !o.protocol.match(/^https?:$/)) return o.href;
  let s = hLn(e);
  return o && t.some(e => {
    let t = mLn(e, n);
    return !t || t.origin !== o.origin ? false : o.href.startsWith(t.href);
  }) ? s ? o.pathname + o.search + o.hash : o.href : t.includes(`*`) ? o.protocol !== `https:` && o.protocol !== `http:` ? null : s ? o.pathname + o.search + o.hash : o.href : null;
}

function yLn(e) {
  if (`children` in e && Array.isArray(e.children)) {
    e.children = e.children.filter(e => e != null);
    for (let t of e.children) yLn(t);
  }
}

var bLn = Symbol(`node-seen`);
function xLn(e, t, n) {
  return t === GG.remove ? {
    type: `remove`
  } : t === GG.textOnly ? {
    type: `replace`,
    element: {
      type: `element`,
      tagName: `span`,
      properties: {},
      children: [...e.children]
    }
  } : {
    type: `replace`,
    element: {
      type: `element`,
      tagName: `span`,
      properties: {
        title: `Blocked URL: ` + String(e.properties.href),
        class: n
      },
      children: [...e.children, {
        type: `text`,
        value: ` [blocked]`
      }]
    }
  };
}

function SLn(e, t, n) {
  if (t === GG.remove) return {
    type: `remove`
  };
  if (t === GG.textOnly) {
    let t = String(e.properties.alt || ``);
    return t ? {
      type: `replace`,
      element: {
        type: `element`,
        tagName: `span`,
        properties: {},
        children: [{
          type: `text`,
          value: t
        }]
      }
    } : {
      type: `remove`
    };
  }
  return {
    type: `replace`,
    element: {
      type: `element`,
      tagName: `span`,
      properties: {
        class: n
      },
      children: [{
        type: `text`,
        value: `[Image blocked: ` + String(e.properties.alt || `No description`) + `]`
      }]
    }
  };
}

var CLn = (e, t, n, r, i, a, o, s, c) => {
  let l = (u, d, f) => {
    if (u.type !== `element` || u[bLn]) return true;
    if (u.tagName === `a`) {
      let n = vLn(u.properties.href, t, e, false, false, i);
      if (n === null) {
        if (u[bLn] = true, WG(u, l), f && typeof d == `number`) {
          let e = xLn(u, s, o);
          if (e.type === `remove`) return f.children.splice(d, 1), [UG, d];
          f.children[d] = e.element;
        }
        return UG;
      }
      return u.properties.href = n, u.properties.target = `_blank`, u.properties.rel = `noopener noreferrer`, true;
    }
    if (u.tagName === `img`) {
      let t = vLn(u.properties.src, n, e, r, true, i);
      if (t === null) {
        if (u[bLn] = true, WG(u, l), f && typeof d == `number`) {
          let e = SLn(u, c, a);
          if (e.type === `remove`) return f.children.splice(d, 1), [UG, d];
          f.children[d] = e.element;
        }
        return UG;
      }
      return u.properties.src = t, true;
    }
    return true;
  };
  return l;
};
var wLn = typeof self == `object` ? self : globalThis;
var TLn = (e, t) => {
  let n = (t, n) => (e.set(n, t), t),
    r = i => {
      if (e.has(i)) return e.get(i);
      let [a, o] = t[i];
      switch (a) {
        case 0:
        case -1:
          return n(o, i);
        case 1:
          {
            let e = n([], i);
            for (let t of o) e.push(r(t));
            return e;
          }
        case 2:
          {
            let e = n({}, i);
            for (let [t, n] of o) e[r(t)] = r(n);
            return e;
          }
        case 3:
          return n(new Date(o), i);
        case 4:
          {
            let {
              source: e,
              flags: t
            } = o;
            return n(new RegExp(e, t), i);
          }
        case 5:
          {
            let e = n(new Map(), i);
            for (let [t, n] of o) e.set(r(t), r(n));
            return e;
          }
        case 6:
          {
            let e = n(new Set(), i);
            for (let t of o) e.add(r(t));
            return e;
          }
        case 7:
          {
            let {
              name: e,
              message: t
            } = o;
            return n(new wLn[e](t), i);
          }
        case 8:
          return n(BigInt(o), i);
        case `BigInt`:
          return n(Object(BigInt(o)), i);
        case `ArrayBuffer`:
          return n(new Uint8Array(o).buffer, o);
        case `DataView`:
          {
            let {
              buffer: e
            } = new Uint8Array(o);
            return n(new DataView(e), o);
          }
      }
      return n(new wLn[a](o), i);
    };
  return r;
};
var ELn = e => TLn(new Map(), e)(0);
var KG = ``;
var {
  toString: DLn
} = {};
var {
  keys: OLn
} = Object;
var qG = e => {
  let t = typeof e;
  if (t !== `object` || !e) return [0, t];
  let n = DLn.call(e).slice(8, -1);
  switch (n) {
    case `Array`:
      return [1, KG];
    case `Object`:
      return [2, KG];
    case `Date`:
      return [3, KG];
    case `RegExp`:
      return [4, KG];
    case `Map`:
      return [5, KG];
    case `Set`:
      return [6, KG];
    case `DataView`:
      return [1, n];
  }
  return n.includes(`Array`) ? [1, n] : n.includes(`Error`) ? [7, n] : [2, n];
};
var JG = ([e, t]) => e === 0 && (t === `function` || t === `symbol`);
var kLn = (e, t, n, r) => {
  let i = (e, t) => {
      let i = r.push(e) - 1;
      return n.set(t, i), i;
    },
    a = r => {
      if (n.has(r)) return n.get(r);
      let [o, s] = qG(r);
      switch (o) {
        case 0:
          {
            let t = r;
            switch (s) {
              case `bigint`:
                o = 8, t = r.toString();
                break;
              case `function`:
              case `symbol`:
                if (e) throw TypeError(`unable to serialize ` + s);
                t = null;
                break;
              case `undefined`:
                return i([-1], r);
            }
            return i([o, t], r);
          }
        case 1:
          {
            if (s) {
              let e = r;
              return s === `DataView` ? e = new Uint8Array(r.buffer) : s === `ArrayBuffer` && (e = new Uint8Array(r)), i([s, [...e]], r);
            }
            let e = [],
              t = i([o, e], r);
            for (let t of r) e.push(a(t));
            return t;
          }
        case 2:
          {
            if (s) switch (s) {
              case `BigInt`:
                return i([s, r.toString()], r);
              case `Boolean`:
              case `Number`:
              case `String`:
                return i([s, r.valueOf()], r);
            }
            if (t && `toJSON` in r) return a(r.toJSON());
            let n = [],
              c = i([o, n], r);
            for (let t of OLn(r)) (e || !JG(qG(r[t]))) && n.push([a(t), a(r[t])]);
            return c;
          }
        case 3:
          return i([o, r.toISOString()], r);
        case 4:
          {
            let {
              source: e,
              flags: t
            } = r;
            return i([o, {
              source: e,
              flags: t
            }], r);
          }
        case 5:
          {
            let t = [],
              n = i([o, t], r);
            for (let [n, i] of r) (e || !(JG(qG(n)) || JG(qG(i)))) && t.push([a(n), a(i)]);
            return n;
          }
        case 6:
          {
            let t = [],
              n = i([o, t], r);
            for (let n of r) (e || !JG(qG(n))) && t.push(a(n));
            return n;
          }
      }
      let {
        message: c
      } = r;
      return i([o, {
        name: s,
        message: c
      }], r);
    };
  return a;
};
var ALn = (e, {
  json: t,
  lossy: n
} = {}) => {
  let r = [];
  return kLn(!(t || n), !!t, new Map(), r)(e), r;
};
var YG = typeof structuredClone == `function` ? (e, t) => t && (`json` in t || `lossy` in t) ? ELn(ALn(e, t)) : structuredClone(e) : (e, t) => ELn(ALn(e, t));
var XG = class {
  constructor(e, t, n) {
    this.normal = t, this.property = e, n && (this.space = n);
  }
};
XG.prototype.normal = {}, XG.prototype.property = {}, XG.prototype.space = void 0;
function jLn(e, t) {
  let n = {},
    r = {};
  for (let t of e) Object.assign(n, t.property), Object.assign(r, t.normal);
  return new XG(n, r, t);
}

function ZG(e) {
  return e.toLowerCase();
}

var QG = class {
  constructor(e, t) {
    this.attribute = t, this.property = e;
  }
};
QG.prototype.attribute = ``, QG.prototype.booleanish = false, QG.prototype.boolean = false, QG.prototype.commaOrSpaceSeparated = false, QG.prototype.commaSeparated = false, QG.prototype.defined = false, QG.prototype.mustUseProperty = false, QG.prototype.number = false, QG.prototype.overloadedBoolean = false, QG.prototype.property = ``, QG.prototype.spaceSeparated = false, QG.prototype.space = void 0;
var MLn = defineExports({
  boolean: () => $G,
  booleanish: () => eK,
  commaOrSpaceSeparated: () => iK,
  commaSeparated: () => rK,
  number: () => tK,
  overloadedBoolean: () => PLn,
  spaceSeparated: () => nK
});
var NLn = 0;
var $G = aK();
var eK = aK();
var PLn = aK();
var tK = aK();
var nK = aK();
var rK = aK();
var iK = aK();
function aK() {
  return 2 ** ++NLn;
}

var FLn = Object.keys(MLn);
var ILn = class extends QG {
  constructor(e, t, n, r) {
    let i = -1;
    if (super(e, t), LLn(this, `space`, r), typeof n == `number`) for (; ++i < FLn.length;) {
      let e = FLn[i];
      LLn(this, FLn[i], (n & MLn[e]) === MLn[e]);
    }
  }
};
ILn.prototype.defined = true;
function LLn(e, t, n) {
  n && (e[t] = n);
}

function oK(e) {
  let t = {},
    n = {};
  for (let [r, i] of Object.entries(e.properties)) {
    let a = new ILn(r, e.transform(e.attributes || {}, r), i, e.space);
    e.mustUseProperty && e.mustUseProperty.includes(r) && (a.mustUseProperty = true), t[r] = a, n[ZG(r)] = r, n[ZG(a.attribute)] = r;
  }
  return new XG(t, n, e.space);
}

var RLn = oK({
  properties: {
    ariaActiveDescendant: null,
    ariaAtomic: eK,
    ariaAutoComplete: null,
    ariaBusy: eK,
    ariaChecked: eK,
    ariaColCount: tK,
    ariaColIndex: tK,
    ariaColSpan: tK,
    ariaControls: nK,
    ariaCurrent: null,
    ariaDescribedBy: nK,
    ariaDetails: null,
    ariaDisabled: eK,
    ariaDropEffect: nK,
    ariaErrorMessage: null,
    ariaExpanded: eK,
    ariaFlowTo: nK,
    ariaGrabbed: eK,
    ariaHasPopup: null,
    ariaHidden: eK,
    ariaInvalid: null,
    ariaKeyShortcuts: null,
    ariaLabel: null,
    ariaLabelledBy: nK,
    ariaLevel: tK,
    ariaLive: null,
    ariaModal: eK,
    ariaMultiLine: eK,
    ariaMultiSelectable: eK,
    ariaOrientation: null,
    ariaOwns: nK,
    ariaPlaceholder: null,
    ariaPosInSet: tK,
    ariaPressed: eK,
    ariaReadOnly: eK,
    ariaRelevant: null,
    ariaRequired: eK,
    ariaRoleDescription: nK,
    ariaRowCount: tK,
    ariaRowIndex: tK,
    ariaRowSpan: tK,
    ariaSelected: eK,
    ariaSetSize: tK,
    ariaSort: null,
    ariaValueMax: tK,
    ariaValueMin: tK,
    ariaValueNow: tK,
    ariaValueText: null,
    role: null
  },
  transform(e, t) {
    return t === `role` ? t : `aria-` + t.slice(4).toLowerCase();
  }
});
function zLn(e, t) {
  return t in e ? e[t] : t;
}

function BLn(e, t) {
  return zLn(e, t.toLowerCase());
}

var VLn = oK({
  attributes: {
    acceptcharset: `accept-charset`,
    classname: `class`,
    htmlfor: `for`,
    httpequiv: `http-equiv`
  },
  mustUseProperty: [`checked`, `multiple`, `muted`, `selected`],
  properties: {
    abbr: null,
    accept: rK,
    acceptCharset: nK,
    accessKey: nK,
    action: null,
    allow: null,
    allowFullScreen: $G,
    allowPaymentRequest: $G,
    allowUserMedia: $G,
    alt: null,
    as: null,
    async: $G,
    autoCapitalize: null,
    autoComplete: nK,
    autoFocus: $G,
    autoPlay: $G,
    blocking: nK,
    capture: null,
    charSet: null,
    checked: $G,
    cite: null,
    className: nK,
    cols: tK,
    colSpan: null,
    content: null,
    contentEditable: eK,
    controls: $G,
    controlsList: nK,
    coords: tK | rK,
    crossOrigin: null,
    data: null,
    dateTime: null,
    decoding: null,
    default: $G,
    defer: $G,
    dir: null,
    dirName: null,
    disabled: $G,
    download: PLn,
    draggable: eK,
    encType: null,
    enterKeyHint: null,
    fetchPriority: null,
    form: null,
    formAction: null,
    formEncType: null,
    formMethod: null,
    formNoValidate: $G,
    formTarget: null,
    headers: nK,
    height: tK,
    hidden: PLn,
    high: tK,
    href: null,
    hrefLang: null,
    htmlFor: nK,
    httpEquiv: nK,
    id: null,
    imageSizes: null,
    imageSrcSet: null,
    inert: $G,
    inputMode: null,
    integrity: null,
    is: null,
    isMap: $G,
    itemId: null,
    itemProp: nK,
    itemRef: nK,
    itemScope: $G,
    itemType: nK,
    kind: null,
    label: null,
    lang: null,
    language: null,
    list: null,
    loading: null,
    loop: $G,
    low: tK,
    manifest: null,
    max: null,
    maxLength: tK,
    media: null,
    method: null,
    min: null,
    minLength: tK,
    multiple: $G,
    muted: $G,
    name: null,
    nonce: null,
    noModule: $G,
    noValidate: $G,
    onAbort: null,
    onAfterPrint: null,
    onAuxClick: null,
    onBeforeMatch: null,
    onBeforePrint: null,
    onBeforeToggle: null,
    onBeforeUnload: null,
    onBlur: null,
    onCancel: null,
    onCanPlay: null,
    onCanPlayThrough: null,
    onChange: null,
    onClick: null,
    onClose: null,
    onContextLost: null,
    onContextMenu: null,
    onContextRestored: null,
    onCopy: null,
    onCueChange: null,
    onCut: null,
    onDblClick: null,
    onDrag: null,
    onDragEnd: null,
    onDragEnter: null,
    onDragExit: null,
    onDragLeave: null,
    onDragOver: null,
    onDragStart: null,
    onDrop: null,
    onDurationChange: null,
    onEmptied: null,
    onEnded: null,
    onError: null,
    onFocus: null,
    onFormData: null,
    onHashChange: null,
    onInput: null,
    onInvalid: null,
    onKeyDown: null,
    onKeyPress: null,
    onKeyUp: null,
    onLanguageChange: null,
    onLoad: null,
    onLoadedData: null,
    onLoadedMetadata: null,
    onLoadEnd: null,
    onLoadStart: null,
    onMessage: null,
    onMessageError: null,
    onMouseDown: null,
    onMouseEnter: null,
    onMouseLeave: null,
    onMouseMove: null,
    onMouseOut: null,
    onMouseOver: null,
    onMouseUp: null,
    onOffline: null,
    onOnline: null,
    onPageHide: null,
    onPageShow: null,
    onPaste: null,
    onPause: null,
    onPlay: null,
    onPlaying: null,
    onPopState: null,
    onProgress: null,
    onRateChange: null,
    onRejectionHandled: null,
    onReset: null,
    onResize: null,
    onScroll: null,
    onScrollEnd: null,
    onSecurityPolicyViolation: null,
    onSeeked: null,
    onSeeking: null,
    onSelect: null,
    onSlotChange: null,
    onStalled: null,
    onStorage: null,
    onSubmit: null,
    onSuspend: null,
    onTimeUpdate: null,
    onToggle: null,
    onUnhandledRejection: null,
    onUnload: null,
    onVolumeChange: null,
    onWaiting: null,
    onWheel: null,
    open: $G,
    optimum: tK,
    pattern: null,
    ping: nK,
    placeholder: null,
    playsInline: $G,
    popover: null,
    popoverTarget: null,
    popoverTargetAction: null,
    poster: null,
    preload: null,
    readOnly: $G,
    referrerPolicy: null,
    rel: nK,
    required: $G,
    reversed: $G,
    rows: tK,
    rowSpan: tK,
    sandbox: nK,
    scope: null,
    scoped: $G,
    seamless: $G,
    selected: $G,
    shadowRootClonable: $G,
    shadowRootDelegatesFocus: $G,
    shadowRootMode: null,
    shape: null,
    size: tK,
    sizes: null,
    slot: null,
    span: tK,
    spellCheck: eK,
    src: null,
    srcDoc: null,
    srcLang: null,
    srcSet: null,
    start: tK,
    step: null,
    style: null,
    tabIndex: tK,
    target: null,
    title: null,
    translate: null,
    type: null,
    typeMustMatch: $G,
    useMap: null,
    value: eK,
    width: tK,
    wrap: null,
    writingSuggestions: null,
    align: null,
    aLink: null,
    archive: nK,
    axis: null,
    background: null,
    bgColor: null,
    border: tK,
    borderColor: null,
    bottomMargin: tK,
    cellPadding: null,
    cellSpacing: null,
    char: null,
    charOff: null,
    classId: null,
    clear: null,
    code: null,
    codeBase: null,
    codeType: null,
    color: null,
    compact: $G,
    declare: $G,
    event: null,
    face: null,
    frame: null,
    frameBorder: null,
    hSpace: tK,
    leftMargin: tK,
    link: null,
    longDesc: null,
    lowSrc: null,
    marginHeight: tK,
    marginWidth: tK,
    noResize: $G,
    noHref: $G,
    noShade: $G,
    noWrap: $G,
    object: null,
    profile: null,
    prompt: null,
    rev: null,
    rightMargin: tK,
    rules: null,
    scheme: null,
    scrolling: eK,
    standby: null,
    summary: null,
    text: null,
    topMargin: tK,
    valueType: null,
    version: null,
    vAlign: null,
    vLink: null,
    vSpace: tK,
    allowTransparency: null,
    autoCorrect: null,
    autoSave: null,
    disablePictureInPicture: $G,
    disableRemotePlayback: $G,
    prefix: null,
    property: null,
    results: tK,
    security: null,
    unselectable: null
  },
  space: `html`,
  transform: BLn
});
var HLn = oK({
  attributes: {
    accentHeight: `accent-height`,
    alignmentBaseline: `alignment-baseline`,
    arabicForm: `arabic-form`,
    baselineShift: `baseline-shift`,
    capHeight: `cap-height`,
    className: `class`,
    clipPath: `clip-path`,
    clipRule: `clip-rule`,
    colorInterpolation: `color-interpolation`,
    colorInterpolationFilters: `color-interpolation-filters`,
    colorProfile: `color-profile`,
    colorRendering: `color-rendering`,
    crossOrigin: `crossorigin`,
    dataType: `datatype`,
    dominantBaseline: `dominant-baseline`,
    enableBackground: `enable-background`,
    fillOpacity: `fill-opacity`,
    fillRule: `fill-rule`,
    floodColor: `flood-color`,
    floodOpacity: `flood-opacity`,
    fontFamily: `font-family`,
    fontSize: `font-size`,
    fontSizeAdjust: `font-size-adjust`,
    fontStretch: `font-stretch`,
    fontStyle: `font-style`,
    fontVariant: `font-variant`,
    fontWeight: `font-weight`,
    glyphName: `glyph-name`,
    glyphOrientationHorizontal: `glyph-orientation-horizontal`,
    glyphOrientationVertical: `glyph-orientation-vertical`,
    hrefLang: `hreflang`,
    horizAdvX: `horiz-adv-x`,
    horizOriginX: `horiz-origin-x`,
    horizOriginY: `horiz-origin-y`,
    imageRendering: `image-rendering`,
    letterSpacing: `letter-spacing`,
    lightingColor: `lighting-color`,
    markerEnd: `marker-end`,
    markerMid: `marker-mid`,
    markerStart: `marker-start`,
    navDown: `nav-down`,
    navDownLeft: `nav-down-left`,
    navDownRight: `nav-down-right`,
    navLeft: `nav-left`,
    navNext: `nav-next`,
    navPrev: `nav-prev`,
    navRight: `nav-right`,
    navUp: `nav-up`,
    navUpLeft: `nav-up-left`,
    navUpRight: `nav-up-right`,
    onAbort: `onabort`,
    onActivate: `onactivate`,
    onAfterPrint: `onafterprint`,
    onBeforePrint: `onbeforeprint`,
    onBegin: `onbegin`,
    onCancel: `oncancel`,
    onCanPlay: `oncanplay`,
    onCanPlayThrough: `oncanplaythrough`,
    onChange: `onchange`,
    onClick: `onclick`,
    onClose: `onclose`,
    onCopy: `oncopy`,
    onCueChange: `oncuechange`,
    onCut: `oncut`,
    onDblClick: `ondblclick`,
    onDrag: `ondrag`,
    onDragEnd: `ondragend`,
    onDragEnter: `ondragenter`,
    onDragExit: `ondragexit`,
    onDragLeave: `ondragleave`,
    onDragOver: `ondragover`,
    onDragStart: `ondragstart`,
    onDrop: `ondrop`,
    onDurationChange: `ondurationchange`,
    onEmptied: `onemptied`,
    onEnd: `onend`,
    onEnded: `onended`,
    onError: `onerror`,
    onFocus: `onfocus`,
    onFocusIn: `onfocusin`,
    onFocusOut: `onfocusout`,
    onHashChange: `onhashchange`,
    onInput: `oninput`,
    onInvalid: `oninvalid`,
    onKeyDown: `onkeydown`,
    onKeyPress: `onkeypress`,
    onKeyUp: `onkeyup`,
    onLoad: `onload`,
    onLoadedData: `onloadeddata`,
    onLoadedMetadata: `onloadedmetadata`,
    onLoadStart: `onloadstart`,
    onMessage: `onmessage`,
    onMouseDown: `onmousedown`,
    onMouseEnter: `onmouseenter`,
    onMouseLeave: `onmouseleave`,
    onMouseMove: `onmousemove`,
    onMouseOut: `onmouseout`,
    onMouseOver: `onmouseover`,
    onMouseUp: `onmouseup`,
    onMouseWheel: `onmousewheel`,
    onOffline: `onoffline`,
    onOnline: `ononline`,
    onPageHide: `onpagehide`,
    onPageShow: `onpageshow`,
    onPaste: `onpaste`,
    onPause: `onpause`,
    onPlay: `onplay`,
    onPlaying: `onplaying`,
    onPopState: `onpopstate`,
    onProgress: `onprogress`,
    onRateChange: `onratechange`,
    onRepeat: `onrepeat`,
    onReset: `onreset`,
    onResize: `onresize`,
    onScroll: `onscroll`,
    onSeeked: `onseeked`,
    onSeeking: `onseeking`,
    onSelect: `onselect`,
    onShow: `onshow`,
    onStalled: `onstalled`,
    onStorage: `onstorage`,
    onSubmit: `onsubmit`,
    onSuspend: `onsuspend`,
    onTimeUpdate: `ontimeupdate`,
    onToggle: `ontoggle`,
    onUnload: `onunload`,
    onVolumeChange: `onvolumechange`,
    onWaiting: `onwaiting`,
    onZoom: `onzoom`,
    overlinePosition: `overline-position`,
    overlineThickness: `overline-thickness`,
    paintOrder: `paint-order`,
    panose1: `panose-1`,
    pointerEvents: `pointer-events`,
    referrerPolicy: `referrerpolicy`,
    renderingIntent: `rendering-intent`,
    shapeRendering: `shape-rendering`,
    stopColor: `stop-color`,
    stopOpacity: `stop-opacity`,
    strikethroughPosition: `strikethrough-position`,
    strikethroughThickness: `strikethrough-thickness`,
    strokeDashArray: `stroke-dasharray`,
    strokeDashOffset: `stroke-dashoffset`,
    strokeLineCap: `stroke-linecap`,
    strokeLineJoin: `stroke-linejoin`,
    strokeMiterLimit: `stroke-miterlimit`,
    strokeOpacity: `stroke-opacity`,
    strokeWidth: `stroke-width`,
    tabIndex: `tabindex`,
    textAnchor: `text-anchor`,
    textDecoration: `text-decoration`,
    textRendering: `text-rendering`,
    transformOrigin: `transform-origin`,
    typeOf: `typeof`,
    underlinePosition: `underline-position`,
    underlineThickness: `underline-thickness`,
    unicodeBidi: `unicode-bidi`,
    unicodeRange: `unicode-range`,
    unitsPerEm: `units-per-em`,
    vAlphabetic: `v-alphabetic`,
    vHanging: `v-hanging`,
    vIdeographic: `v-ideographic`,
    vMathematical: `v-mathematical`,
    vectorEffect: `vector-effect`,
    vertAdvY: `vert-adv-y`,
    vertOriginX: `vert-origin-x`,
    vertOriginY: `vert-origin-y`,
    wordSpacing: `word-spacing`,
    writingMode: `writing-mode`,
    xHeight: `x-height`,
    playbackOrder: `playbackorder`,
    timelineBegin: `timelinebegin`
  },
  properties: {
    about: iK,
    accentHeight: tK,
    accumulate: null,
    additive: null,
    alignmentBaseline: null,
    alphabetic: tK,
    amplitude: tK,
    arabicForm: null,
    ascent: tK,
    attributeName: null,
    attributeType: null,
    azimuth: tK,
    bandwidth: null,
    baselineShift: null,
    baseFrequency: null,
    baseProfile: null,
    bbox: null,
    begin: null,
    bias: tK,
    by: null,
    calcMode: null,
    capHeight: tK,
    className: nK,
    clip: null,
    clipPath: null,
    clipPathUnits: null,
    clipRule: null,
    color: null,
    colorInterpolation: null,
    colorInterpolationFilters: null,
    colorProfile: null,
    colorRendering: null,
    content: null,
    contentScriptType: null,
    contentStyleType: null,
    crossOrigin: null,
    cursor: null,
    cx: null,
    cy: null,
    d: null,
    dataType: null,
    defaultAction: null,
    descent: tK,
    diffuseConstant: tK,
    direction: null,
    display: null,
    dur: null,
    divisor: tK,
    dominantBaseline: null,
    download: $G,
    dx: null,
    dy: null,
    edgeMode: null,
    editable: null,
    elevation: tK,
    enableBackground: null,
    end: null,
    event: null,
    exponent: tK,
    externalResourcesRequired: null,
    fill: null,
    fillOpacity: tK,
    fillRule: null,
    filter: null,
    filterRes: null,
    filterUnits: null,
    floodColor: null,
    floodOpacity: null,
    focusable: null,
    focusHighlight: null,
    fontFamily: null,
    fontSize: null,
    fontSizeAdjust: null,
    fontStretch: null,
    fontStyle: null,
    fontVariant: null,
    fontWeight: null,
    format: null,
    fr: null,
    from: null,
    fx: null,
    fy: null,
    g1: rK,
    g2: rK,
    glyphName: rK,
    glyphOrientationHorizontal: null,
    glyphOrientationVertical: null,
    glyphRef: null,
    gradientTransform: null,
    gradientUnits: null,
    handler: null,
    hanging: tK,
    hatchContentUnits: null,
    hatchUnits: null,
    height: null,
    href: null,
    hrefLang: null,
    horizAdvX: tK,
    horizOriginX: tK,
    horizOriginY: tK,
    id: null,
    ideographic: tK,
    imageRendering: null,
    initialVisibility: null,
    in: null,
    in2: null,
    intercept: tK,
    k: tK,
    k1: tK,
    k2: tK,
    k3: tK,
    k4: tK,
    kernelMatrix: iK,
    kernelUnitLength: null,
    keyPoints: null,
    keySplines: null,
    keyTimes: null,
    kerning: null,
    lang: null,
    lengthAdjust: null,
    letterSpacing: null,
    lightingColor: null,
    limitingConeAngle: tK,
    local: null,
    markerEnd: null,
    markerMid: null,
    markerStart: null,
    markerHeight: null,
    markerUnits: null,
    markerWidth: null,
    mask: null,
    maskContentUnits: null,
    maskUnits: null,
    mathematical: null,
    max: null,
    media: null,
    mediaCharacterEncoding: null,
    mediaContentEncodings: null,
    mediaSize: tK,
    mediaTime: null,
    method: null,
    min: null,
    mode: null,
    name: null,
    navDown: null,
    navDownLeft: null,
    navDownRight: null,
    navLeft: null,
    navNext: null,
    navPrev: null,
    navRight: null,
    navUp: null,
    navUpLeft: null,
    navUpRight: null,
    numOctaves: null,
    observer: null,
    offset: null,
    onAbort: null,
    onActivate: null,
    onAfterPrint: null,
    onBeforePrint: null,
    onBegin: null,
    onCancel: null,
    onCanPlay: null,
    onCanPlayThrough: null,
    onChange: null,
    onClick: null,
    onClose: null,
    onCopy: null,
    onCueChange: null,
    onCut: null,
    onDblClick: null,
    onDrag: null,
    onDragEnd: null,
    onDragEnter: null,
    onDragExit: null,
    onDragLeave: null,
    onDragOver: null,
    onDragStart: null,
    onDrop: null,
    onDurationChange: null,
    onEmptied: null,
    onEnd: null,
    onEnded: null,
    onError: null,
    onFocus: null,
    onFocusIn: null,
    onFocusOut: null,
    onHashChange: null,
    onInput: null,
    onInvalid: null,
    onKeyDown: null,
    onKeyPress: null,
    onKeyUp: null,
    onLoad: null,
    onLoadedData: null,
    onLoadedMetadata: null,
    onLoadStart: null,
    onMessage: null,
    onMouseDown: null,
    onMouseEnter: null,
    onMouseLeave: null,
    onMouseMove: null,
    onMouseOut: null,
    onMouseOver: null,
    onMouseUp: null,
    onMouseWheel: null,
    onOffline: null,
    onOnline: null,
    onPageHide: null,
    onPageShow: null,
    onPaste: null,
    onPause: null,
    onPlay: null,
    onPlaying: null,
    onPopState: null,
    onProgress: null,
    onRateChange: null,
    onRepeat: null,
    onReset: null,
    onResize: null,
    onScroll: null,
    onSeeked: null,
    onSeeking: null,
    onSelect: null,
    onShow: null,
    onStalled: null,
    onStorage: null,
    onSubmit: null,
    onSuspend: null,
    onTimeUpdate: null,
    onToggle: null,
    onUnload: null,
    onVolumeChange: null,
    onWaiting: null,
    onZoom: null,
    opacity: null,
    operator: null,
    order: null,
    orient: null,
    orientation: null,
    origin: null,
    overflow: null,
    overlay: null,
    overlinePosition: tK,
    overlineThickness: tK,
    paintOrder: null,
    panose1: null,
    path: null,
    pathLength: tK,
    patternContentUnits: null,
    patternTransform: null,
    patternUnits: null,
    phase: null,
    ping: nK,
    pitch: null,
    playbackOrder: null,
    pointerEvents: null,
    points: null,
    pointsAtX: tK,
    pointsAtY: tK,
    pointsAtZ: tK,
    preserveAlpha: null,
    preserveAspectRatio: null,
    primitiveUnits: null,
    propagate: null,
    property: iK,
    r: null,
    radius: null,
    referrerPolicy: null,
    refX: null,
    refY: null,
    rel: iK,
    rev: iK,
    renderingIntent: null,
    repeatCount: null,
    repeatDur: null,
    requiredExtensions: iK,
    requiredFeatures: iK,
    requiredFonts: iK,
    requiredFormats: iK,
    resource: null,
    restart: null,
    result: null,
    rotate: null,
    rx: null,
    ry: null,
    scale: null,
    seed: null,
    shapeRendering: null,
    side: null,
    slope: null,
    snapshotTime: null,
    specularConstant: tK,
    specularExponent: tK,
    spreadMethod: null,
    spacing: null,
    startOffset: null,
    stdDeviation: null,
    stemh: null,
    stemv: null,
    stitchTiles: null,
    stopColor: null,
    stopOpacity: null,
    strikethroughPosition: tK,
    strikethroughThickness: tK,
    string: null,
    stroke: null,
    strokeDashArray: iK,
    strokeDashOffset: null,
    strokeLineCap: null,
    strokeLineJoin: null,
    strokeMiterLimit: tK,
    strokeOpacity: tK,
    strokeWidth: null,
    style: null,
    surfaceScale: tK,
    syncBehavior: null,
    syncBehaviorDefault: null,
    syncMaster: null,
    syncTolerance: null,
    syncToleranceDefault: null,
    systemLanguage: iK,
    tabIndex: tK,
    tableValues: null,
    target: null,
    targetX: tK,
    targetY: tK,
    textAnchor: null,
    textDecoration: null,
    textRendering: null,
    textLength: null,
    timelineBegin: null,
    title: null,
    transformBehavior: null,
    type: null,
    typeOf: iK,
    to: null,
    transform: null,
    transformOrigin: null,
    u1: null,
    u2: null,
    underlinePosition: tK,
    underlineThickness: tK,
    unicode: null,
    unicodeBidi: null,
    unicodeRange: null,
    unitsPerEm: tK,
    values: null,
    vAlphabetic: tK,
    vMathematical: tK,
    vectorEffect: null,
    vHanging: tK,
    vIdeographic: tK,
    version: null,
    vertAdvY: tK,
    vertOriginX: tK,
    vertOriginY: tK,
    viewBox: null,
    viewTarget: null,
    visibility: null,
    width: null,
    widths: null,
    wordSpacing: null,
    writingMode: null,
    x: null,
    x1: null,
    x2: null,
    xChannelSelector: null,
    xHeight: tK,
    y: null,
    y1: null,
    y2: null,
    yChannelSelector: null,
    z: null,
    zoomAndPan: null
  },
  space: `svg`,
  transform: zLn
});
var ULn = oK({
  properties: {
    xLinkActuate: null,
    xLinkArcRole: null,
    xLinkHref: null,
    xLinkRole: null,
    xLinkShow: null,
    xLinkTitle: null,
    xLinkType: null
  },
  space: `xlink`,
  transform(e, t) {
    return `xlink:` + t.slice(5).toLowerCase();
  }
});
var WLn = oK({
  attributes: {
    xmlnsxlink: `xmlns:xlink`
  },
  properties: {
    xmlnsXLink: null,
    xmlns: null
  },
  space: `xmlns`,
  transform: BLn
});
var GLn = oK({
  properties: {
    xmlBase: null,
    xmlLang: null,
    xmlSpace: null
  },
  space: `xml`,
  transform(e, t) {
    return `xml:` + t.slice(3).toLowerCase();
  }
});
var KLn = {
  classId: `classID`,
  dataType: `datatype`,
  itemId: `itemID`,
  strokeDashArray: `strokeDasharray`,
  strokeDashOffset: `strokeDashoffset`,
  strokeLineCap: `strokeLinecap`,
  strokeLineJoin: `strokeLinejoin`,
  strokeMiterLimit: `strokeMiterlimit`,
  typeOf: `typeof`,
  xLinkActuate: `xlinkActuate`,
  xLinkArcRole: `xlinkArcrole`,
  xLinkHref: `xlinkHref`,
  xLinkRole: `xlinkRole`,
  xLinkShow: `xlinkShow`,
  xLinkTitle: `xlinkTitle`,
  xLinkType: `xlinkType`,
  xmlnsXLink: `xmlnsXlink`
};
var qLn = /[A-Z]/g;
var JLn = /-[a-z]/g;
var YLn = /^data[-\w.:]+$/i;
function sK(e, t) {
  let n = ZG(t),
    r = t,
    i = QG;
  if (n in e.normal) return e.property[e.normal[n]];
  if (n.length > 4 && n.slice(0, 4) === `data` && YLn.test(t)) {
    if (t.charAt(4) === `-`) {
      let e = t.slice(5).replace(JLn, ZLn);
      r = `data` + e.charAt(0).toUpperCase() + e.slice(1);
    } else {
      let e = t.slice(4);
      if (!JLn.test(e)) {
        let n = e.replace(qLn, XLn);
        n.charAt(0) !== `-` && (n = `-` + n), t = `data` + n;
      }
    }
    i = ILn;
  }
  return new i(r, t);
}

function XLn(e) {
  return `-` + e.toLowerCase();
}

function ZLn(e) {
  return e.charAt(1).toUpperCase();
}

var cK = jLn([RLn, VLn, ULn, WLn, GLn], `html`);
var lK = jLn([RLn, HLn, ULn, WLn, GLn], `svg`);
function QLn(e) {
  let t = [],
    n = String(e || ``),
    r = n.indexOf(`,`),
    i = 0,
    a = false;
  for (; !a;) {
    r === -1 && (r = n.length, a = true);
    let e = n.slice(i, r).trim();
    (e || !a) && t.push(e), i = r + 1, r = n.indexOf(`,`, i);
  }
  return t;
}

function $Ln(e, t) {
  let n = t || {};
  return (e[e.length - 1] === `` ? [...e, ``] : e).join((n.padRight ? ` ` : ``) + `,` + (n.padLeft === false ? `` : ` `)).trim();
}

var eRn = /[#.]/g;
function tRn(e, t) {
  let n = e || ``,
    r = {},
    i = 0,
    a,
    o;
  for (; i < n.length;) {
    eRn.lastIndex = i;
    let e = eRn.exec(n),
      t = n.slice(i, e ? e.index : n.length);
    t && (a ? a === `#` ? r.id = t : Array.isArray(r.className) ? r.className.push(t) : r.className = [t] : o = t, i += t.length), e && (a = e[0], i++);
  }
  return {
    type: `element`,
    tagName: o || t || `div`,
    properties: r,
    children: []
  };
}

function nRn(e) {
  let t = String(e || ``).trim();
  return t ? t.split(/[ \t\n\r\f]+/g) : [];
}

function rRn(e) {
  return e.join(` `).trim();
}

function iRn(e, t, n) {
  let r = n ? uRn(n) : void 0;
  function i(n, i, ...a) {
    let o;
    if (n == null) {
      o = {
        type: `root`,
        children: []
      };
      let e = i;
      a.unshift(e);
    } else {
      o = tRn(n, t);
      let s = o.tagName.toLowerCase(),
        c = r ? r.get(s) : void 0;
      if (o.tagName = c || s, aRn(i)) a.unshift(i);else for (let [t, n] of Object.entries(i)) oRn(e, o.properties, t, n);
    }
    for (let e of a) sRn(o.children, e);
    return o.type === `element` && o.tagName === `template` && (o.content = {
      type: `root`,
      children: o.children
    }, o.children = []), o;
  }
  return i;
}

function aRn(e) {
  if (typeof e != `object` || !e || Array.isArray(e)) return true;
  if (typeof e.type != `string`) return false;
  let t = e,
    n = Object.keys(e);
  for (let e of n) {
    let n = t[e];
    if (n && typeof n == `object`) {
      if (!Array.isArray(n)) return true;
      let e = n;
      for (let t of e) if (typeof t != `number` && typeof t != `string`) return true;
    }
  }
  return !!(`children` in e && Array.isArray(e.children));
}

function oRn(e, t, n, r) {
  let i = sK(e, n),
    a;
  if (r != null) {
    if (typeof r == `number`) {
      if (Number.isNaN(r)) return;
      a = r;
    } else a = typeof r == `boolean` ? r : typeof r == `string` ? i.spaceSeparated ? nRn(r) : i.commaSeparated ? QLn(r) : i.commaOrSpaceSeparated ? nRn(QLn(r).join(` `)) : cRn(i, i.property, r) : Array.isArray(r) ? [...r] : i.property === `style` ? lRn(r) : String(r);
    if (Array.isArray(a)) {
      let e = [];
      for (let t of a) e.push(cRn(i, i.property, t));
      a = e;
    }
    i.property === `className` && Array.isArray(t.className) && (a = t.className.concat(a)), t[i.property] = a;
  }
}

function sRn(e, t) {
  if (t != null) {
    if (typeof t == `number` || typeof t == `string`) e.push({
      type: `text`,
      value: String(t)
    });else if (Array.isArray(t)) for (let n of t) sRn(e, n);else if (typeof t == `object` && `type` in t) t.type === `root` ? sRn(e, t.children) : e.push(t);else throw Error("Expected node, nodes, or string, got `" + t + "`");
  }
}

function cRn(e, t, n) {
  if (typeof n == `string`) {
    if (e.number && n && !Number.isNaN(Number(n))) return Number(n);
    if ((e.boolean || e.overloadedBoolean) && (n === `` || ZG(n) === ZG(t))) return true;
  }
  return n;
}

function lRn(e) {
  let t = [];
  for (let [n, r] of Object.entries(e)) t.push([n, r].join(`: `));
  return t.join(`; `);
}

function uRn(e) {
  let t = new Map();
  for (let n of e) t.set(n.toLowerCase(), n);
  return t;
}

var dRn = `altGlyph.altGlyphDef.altGlyphItem.animateColor.animateMotion.animateTransform.clipPath.feBlend.feColorMatrix.feComponentTransfer.feComposite.feConvolveMatrix.feDiffuseLighting.feDisplacementMap.feDistantLight.feDropShadow.feFlood.feFuncA.feFuncB.feFuncG.feFuncR.feGaussianBlur.feImage.feMerge.feMergeNode.feMorphology.feOffset.fePointLight.feSpecularLighting.feSpotLight.feTile.feTurbulence.foreignObject.glyphRef.linearGradient.radialGradient.solidColor.textArea.textPath`.split(`.`);
var fRn = iRn(cK, `div`);
var pRn = iRn(lK, `g`, dRn);
function mRn(e) {
  let t = String(e),
    n = [];
  return {
    toOffset: i,
    toPoint: r
  };
  function r(e) {
    if (typeof e == `number` && e > -1 && e <= t.length) {
      let r = 0;
      for (;;) {
        let i = n[r];
        if (i === void 0) {
          let e = hRn(t, n[r - 1]);
          i = e === -1 ? t.length + 1 : e + 1, n[r] = i;
        }
        if (i > e) return {
          line: r + 1,
          column: e - (r > 0 ? n[r - 1] : 0) + 1,
          offset: e
        };
        r++;
      }
    }
  }
  function i(e) {
    if (e && typeof e.line == `number` && typeof e.column == `number` && !Number.isNaN(e.line) && !Number.isNaN(e.column)) {
      for (; n.length < e.line;) {
        let e = n[n.length - 1],
          r = hRn(t, e),
          i = r === -1 ? t.length + 1 : r + 1;
        if (e === i) break;
        n.push(i);
      }
      let r = (e.line > 1 ? n[e.line - 2] : 0) + e.column - 1;
      if (r < n[e.line - 1]) return r;
    }
  }
}

function hRn(e, t) {
  let n = e.indexOf(`\r`, t),
    r = e.indexOf(`
`, t);
  return r === -1 ? n : n === -1 || n + 1 === r ? r : n < r ? n : r;
}

var uK = {
  html: `http://www.w3.org/1999/xhtml`,
  mathml: `http://www.w3.org/1998/Math/MathML`,
  svg: `http://www.w3.org/2000/svg`,
  xlink: `http://www.w3.org/1999/xlink`,
  xml: `http://www.w3.org/XML/1998/namespace`,
  xmlns: `http://www.w3.org/2000/xmlns/`
};
var gRn = {}.hasOwnProperty;
var _Rn = Object.prototype;
function vRn(e, t) {
  let n = t || {};
  return yRn({
    file: n.file || void 0,
    location: false,
    schema: n.space === `svg` ? lK : cK,
    verbose: n.verbose || false
  }, e);
}

function yRn(e, t) {
  let n;
  switch (t.nodeName) {
    case `#comment`:
      {
        let r = t;
        return n = {
          type: `comment`,
          value: r.data
        }, dK(e, r, n), n;
      }
    case `#document`:
    case `#document-fragment`:
      {
        let r = t,
          i = `mode` in r ? r.mode === `quirks` || r.mode === `limited-quirks` : false;
        if (n = {
          type: `root`,
          children: bRn(e, t.childNodes),
          data: {
            quirksMode: i
          }
        }, e.file && e.location) {
          let t = String(e.file),
            r = mRn(t),
            i = r.toPoint(0),
            a = r.toPoint(t.length);
          n.position = {
            start: i,
            end: a
          };
        }
        return n;
      }
    case `#documentType`:
      {
        let r = t;
        return n = {
          type: `doctype`
        }, dK(e, r, n), n;
      }
    case `#text`:
      {
        let r = t;
        return n = {
          type: `text`,
          value: r.value
        }, dK(e, r, n), n;
      }
    default:
      return n = xRn(e, t), n;
  }
}

function bRn(e, t) {
  let n = -1,
    r = [];
  for (; ++n < t.length;) {
    let i = yRn(e, t[n]);
    r.push(i);
  }
  return r;
}

function xRn(e, t) {
  let n = e.schema;
  e.schema = t.namespaceURI === uK.svg ? lK : cK;
  let r = -1,
    i = {};
  for (; ++r < t.attrs.length;) {
    let e = t.attrs[r],
      n = (e.prefix ? e.prefix + `:` : ``) + e.name;
    gRn.call(_Rn, n) || (i[n] = e.value);
  }
  let a = (e.schema.space === `svg` ? pRn : fRn)(t.tagName, i, bRn(e, t.childNodes));
  if (dK(e, t, a), a.tagName === `template`) {
    let n = t,
      r = n.sourceCodeLocation,
      i = r && r.startTag && fK(r.startTag),
      o = r && r.endTag && fK(r.endTag),
      s = yRn(e, n.content);
    i && o && e.file && (s.position = {
      start: i.end,
      end: o.start
    }), a.content = s;
  }
  return e.schema = n, a;
}

function dK(e, t, n) {
  if (`sourceCodeLocation` in t && t.sourceCodeLocation && e.file) {
    let r = SRn(e, n, t.sourceCodeLocation);
    r && (e.location = true, n.position = r);
  }
}

function SRn(e, t, n) {
  let r = fK(n);
  if (t.type === `element`) {
    let i = t.children[t.children.length - 1];
    if (r && !n.endTag && i && i.position && i.position.end && (r.end = Object.assign({}, i.position.end)), e.verbose) {
      let r = {},
        i;
      if (n.attrs) for (i in n.attrs) gRn.call(n.attrs, i) && (r[sK(e.schema, i).property] = fK(n.attrs[i]));
      n.startTag;
      let a = fK(n.startTag),
        o = n.endTag ? fK(n.endTag) : void 0,
        s = {
          opening: a
        };
      o && (s.closing = o), s.properties = r, t.data = {
        position: s
      };
    }
  }
  return r;
}

function fK(e) {
  let t = CRn({
      line: e.startLine,
      column: e.startCol,
      offset: e.startOffset
    }),
    n = CRn({
      line: e.endLine,
      column: e.endCol,
      offset: e.endOffset
    });
  return t || n ? {
    start: t,
    end: n
  } : void 0;
}

function CRn(e) {
  return e.line && e.column ? e : void 0;
}

var wRn = {}.hasOwnProperty;
function TRn(e, t) {
  let n = t || {};
  function r(t, ...n) {
    let i = r.invalid,
      a = r.handlers;
    if (t && wRn.call(t, e)) {
      let n = String(t[e]);
      i = wRn.call(a, n) ? a[n] : r.unknown;
    }
    if (i) return i.call(this, t, ...n);
  }
  return r.handlers = n.handlers || {}, r.invalid = n.invalid, r.unknown = n.unknown, r;
}

var ERn = {};
var DRn = {}.hasOwnProperty;
var ORn = TRn(`type`, {
  handlers: {
    root: ARn,
    element: FRn,
    text: NRn,
    comment: PRn,
    doctype: MRn
  }
});
function kRn(e, t) {
  return ORn(e, (t || ERn).space === `svg` ? lK : cK);
}

function ARn(e, t) {
  let n = {
    nodeName: `#document`,
    mode: (e.data || {}).quirksMode ? `quirks` : `no-quirks`,
    childNodes: []
  };
  return n.childNodes = LRn(e.children, n, t), pK(e, n), n;
}

function jRn(e, t) {
  let n = {
    nodeName: `#document-fragment`,
    childNodes: []
  };
  return n.childNodes = LRn(e.children, n, t), pK(e, n), n;
}

function MRn(e) {
  let t = {
    nodeName: `#documentType`,
    name: `html`,
    publicId: ``,
    systemId: ``,
    parentNode: null
  };
  return pK(e, t), t;
}

function NRn(e) {
  let t = {
    nodeName: `#text`,
    value: e.value,
    parentNode: null
  };
  return pK(e, t), t;
}

function PRn(e) {
  let t = {
    nodeName: `#comment`,
    data: e.value,
    parentNode: null
  };
  return pK(e, t), t;
}

function FRn(e, t) {
  let n = t,
    r = n;
  e.type === `element` && e.tagName.toLowerCase() === `svg` && n.space === `html` && (r = lK);
  let i = [],
    a;
  if (e.properties) {
    for (a in e.properties) if (a !== `children` && DRn.call(e.properties, a)) {
      let t = IRn(r, a, e.properties[a]);
      t && i.push(t);
    }
  }
  let o = r.space,
    s = {
      nodeName: e.tagName,
      tagName: e.tagName,
      attrs: i,
      namespaceURI: uK[o],
      childNodes: [],
      parentNode: null
    };
  return s.childNodes = LRn(e.children, s, r), pK(e, s), e.tagName === `template` && e.content && (s.content = jRn(e.content, r)), s;
}

function IRn(e, t, n) {
  let r = sK(e, t);
  if (n === false || n == null || typeof n == `number` && Number.isNaN(n) || !n && r.boolean) return;
  Array.isArray(n) && (n = r.commaSeparated ? $Ln(n) : rRn(n));
  let i = {
    name: r.attribute,
    value: n === true ? `` : String(n)
  };
  if (r.space && r.space !== `html` && r.space !== `svg`) {
    let e = i.name.indexOf(`:`);
    e < 0 ? i.prefix = `` : (i.name = i.name.slice(e + 1), i.prefix = r.attribute.slice(0, e)), i.namespace = uK[r.space];
  }
  return i;
}

function LRn(e, t, n) {
  let r = -1,
    i = [];
  if (e) for (; ++r < e.length;) {
    let a = ORn(e[r], n);
    a.parentNode = t, i.push(a);
  }
  return i;
}

function pK(e, t) {
  let n = e.position;
  n && n.start && n.end && (n.start.offset, n.end.offset, t.sourceCodeLocation = {
    startLine: n.start.line,
    startCol: n.start.column,
    startOffset: n.start.offset,
    endLine: n.end.line,
    endCol: n.end.column,
    endOffset: n.end.offset
  });
}

var RRn = [`area`, `base`, `basefont`, `bgsound`, `br`, `col`, `command`, `embed`, `frame`, `hr`, `image`, `img`, `input`, `keygen`, `link`, `meta`, `param`, `source`, `track`, `wbr`];
var zRn = new Set([65534, 65535, 131070, 131071, 196606, 196607, 262142, 262143, 327678, 327679, 393214, 393215, 458750, 458751, 524286, 524287, 589822, 589823, 655358, 655359, 720894, 720895, 786430, 786431, 851966, 851967, 917502, 917503, 983038, 983039, 0xffffe, 0xfffff, 1114110, 1114111]);
var Q;
(function (e) {
  e[e.EOF = -1] = `EOF`, e[e.NULL = 0] = `NULL`, e[e.TABULATION = 9] = `TABULATION`, e[e.CARRIAGE_RETURN = 13] = `CARRIAGE_RETURN`, e[e.LINE_FEED = 10] = `LINE_FEED`, e[e.FORM_FEED = 12] = `FORM_FEED`, e[e.SPACE = 32] = `SPACE`, e[e.EXCLAMATION_MARK = 33] = `EXCLAMATION_MARK`, e[e.QUOTATION_MARK = 34] = `QUOTATION_MARK`, e[e.AMPERSAND = 38] = `AMPERSAND`, e[e.APOSTROPHE = 39] = `APOSTROPHE`, e[e.HYPHEN_MINUS = 45] = `HYPHEN_MINUS`, e[e.SOLIDUS = 47] = `SOLIDUS`, e[e.DIGIT_0 = 48] = `DIGIT_0`, e[e.DIGIT_9 = 57] = `DIGIT_9`, e[e.SEMICOLON = 59] = `SEMICOLON`, e[e.LESS_THAN_SIGN = 60] = `LESS_THAN_SIGN`, e[e.EQUALS_SIGN = 61] = `EQUALS_SIGN`, e[e.GREATER_THAN_SIGN = 62] = `GREATER_THAN_SIGN`, e[e.QUESTION_MARK = 63] = `QUESTION_MARK`, e[e.LATIN_CAPITAL_A = 65] = `LATIN_CAPITAL_A`, e[e.LATIN_CAPITAL_Z = 90] = `LATIN_CAPITAL_Z`, e[e.RIGHT_SQUARE_BRACKET = 93] = `RIGHT_SQUARE_BRACKET`, e[e.GRAVE_ACCENT = 96] = `GRAVE_ACCENT`, e[e.LATIN_SMALL_A = 97] = `LATIN_SMALL_A`, e[e.LATIN_SMALL_Z = 122] = `LATIN_SMALL_Z`;
})(Q ||= {});
var mK = {
  DASH_DASH: `--`,
  CDATA_START: `[CDATA[`,
  DOCTYPE: `doctype`,
  SCRIPT: `script`,
  PUBLIC: `public`,
  SYSTEM: `system`
};
function BRn(e) {
  return e >= 55296 && e <= 57343;
}

function VRn(e) {
  return e >= 56320 && e <= 57343;
}

function HRn(e, t) {
  return (e - 55296) * 1024 + 9216 + t;
}

function URn(e) {
  return e !== 32 && e !== 10 && e !== 13 && e !== 9 && e !== 12 && e >= 1 && e <= 31 || e >= 127 && e <= 159;
}

function WRn(e) {
  return e >= 64976 && e <= 65007 || zRn.has(e);
}

var hK;
(function (e) {
  e.controlCharacterInInputStream = `control-character-in-input-stream`, e.noncharacterInInputStream = `noncharacter-in-input-stream`, e.surrogateInInputStream = `surrogate-in-input-stream`, e.nonVoidHtmlElementStartTagWithTrailingSolidus = `non-void-html-element-start-tag-with-trailing-solidus`, e.endTagWithAttributes = `end-tag-with-attributes`, e.endTagWithTrailingSolidus = `end-tag-with-trailing-solidus`, e.unexpectedSolidusInTag = `unexpected-solidus-in-tag`, e.unexpectedNullCharacter = `unexpected-null-character`, e.unexpectedQuestionMarkInsteadOfTagName = `unexpected-question-mark-instead-of-tag-name`, e.invalidFirstCharacterOfTagName = `invalid-first-character-of-tag-name`, e.unexpectedEqualsSignBeforeAttributeName = `unexpected-equals-sign-before-attribute-name`, e.missingEndTagName = `missing-end-tag-name`, e.unexpectedCharacterInAttributeName = `unexpected-character-in-attribute-name`, e.unknownNamedCharacterReference = `unknown-named-character-reference`, e.missingSemicolonAfterCharacterReference = `missing-semicolon-after-character-reference`, e.unexpectedCharacterAfterDoctypeSystemIdentifier = `unexpected-character-after-doctype-system-identifier`, e.unexpectedCharacterInUnquotedAttributeValue = `unexpected-character-in-unquoted-attribute-value`, e.eofBeforeTagName = `eof-before-tag-name`, e.eofInTag = `eof-in-tag`, e.missingAttributeValue = `missing-attribute-value`, e.missingWhitespaceBetweenAttributes = `missing-whitespace-between-attributes`, e.missingWhitespaceAfterDoctypePublicKeyword = `missing-whitespace-after-doctype-public-keyword`, e.missingWhitespaceBetweenDoctypePublicAndSystemIdentifiers = `missing-whitespace-between-doctype-public-and-system-identifiers`, e.missingWhitespaceAfterDoctypeSystemKeyword = `missing-whitespace-after-doctype-system-keyword`, e.missingQuoteBeforeDoctypePublicIdentifier = `missing-quote-before-doctype-public-identifier`, e.missingQuoteBeforeDoctypeSystemIdentifier = `missing-quote-before-doctype-system-identifier`, e.missingDoctypePublicIdentifier = `missing-doctype-public-identifier`, e.missingDoctypeSystemIdentifier = `missing-doctype-system-identifier`, e.abruptDoctypePublicIdentifier = `abrupt-doctype-public-identifier`, e.abruptDoctypeSystemIdentifier = `abrupt-doctype-system-identifier`, e.cdataInHtmlContent = `cdata-in-html-content`, e.incorrectlyOpenedComment = `incorrectly-opened-comment`, e.eofInScriptHtmlCommentLikeText = `eof-in-script-html-comment-like-text`, e.eofInDoctype = `eof-in-doctype`, e.nestedComment = `nested-comment`, e.abruptClosingOfEmptyComment = `abrupt-closing-of-empty-comment`, e.eofInComment = `eof-in-comment`, e.incorrectlyClosedComment = `incorrectly-closed-comment`, e.eofInCdata = `eof-in-cdata`, e.absenceOfDigitsInNumericCharacterReference = `absence-of-digits-in-numeric-character-reference`, e.nullCharacterReference = `null-character-reference`, e.surrogateCharacterReference = `surrogate-character-reference`, e.characterReferenceOutsideUnicodeRange = `character-reference-outside-unicode-range`, e.controlCharacterReference = `control-character-reference`, e.noncharacterCharacterReference = `noncharacter-character-reference`, e.missingWhitespaceBeforeDoctypeName = `missing-whitespace-before-doctype-name`, e.missingDoctypeName = `missing-doctype-name`, e.invalidCharacterSequenceAfterDoctypeName = `invalid-character-sequence-after-doctype-name`, e.duplicateAttribute = `duplicate-attribute`, e.nonConformingDoctype = `non-conforming-doctype`, e.missingDoctype = `missing-doctype`, e.misplacedDoctype = `misplaced-doctype`, e.endTagWithoutMatchingOpenElement = `end-tag-without-matching-open-element`, e.closingOfElementWithOpenChildElements = `closing-of-element-with-open-child-elements`, e.disallowedContentInNoscriptInHead = `disallowed-content-in-noscript-in-head`, e.openElementsLeftAfterEof = `open-elements-left-after-eof`, e.abandonedHeadElementChild = `abandoned-head-element-child`, e.misplacedStartTagForHeadElement = `misplaced-start-tag-for-head-element`, e.nestedNoscriptInHead = `nested-noscript-in-head`, e.eofInElementThatCanContainOnlyText = `eof-in-element-that-can-contain-only-text`;
})(hK ||= {});
var GRn = 65536;
var KRn = class {
  constructor(e) {
    this.handler = e, this.html = ``, this.pos = -1, this.lastGapPos = -2, this.gapStack = [], this.skipNextNewLine = false, this.lastChunkWritten = false, this.endOfChunkHit = false, this.bufferWaterline = GRn, this.isEol = false, this.lineStartPos = 0, this.droppedBufferSize = 0, this.line = 1, this.lastErrOffset = -1;
  }
  get col() {
    return this.pos - this.lineStartPos + Number(this.lastGapPos !== this.pos);
  }
  get offset() {
    return this.droppedBufferSize + this.pos;
  }
  getError(e, t) {
    let {
        line: n,
        col: r,
        offset: i
      } = this,
      a = r + t,
      o = i + t;
    return {
      code: e,
      startLine: n,
      endLine: n,
      startCol: a,
      endCol: a,
      startOffset: o,
      endOffset: o
    };
  }
  _err(e) {
    this.handler.onParseError && this.lastErrOffset !== this.offset && (this.lastErrOffset = this.offset, this.handler.onParseError(this.getError(e, 0)));
  }
  _addGap() {
    this.gapStack.push(this.lastGapPos), this.lastGapPos = this.pos;
  }
  _processSurrogate(e) {
    if (this.pos !== this.html.length - 1) {
      let t = this.html.charCodeAt(this.pos + 1);
      if (VRn(t)) return this.pos++, this._addGap(), HRn(e, t);
    } else if (!this.lastChunkWritten) return this.endOfChunkHit = true, Q.EOF;
    return this._err(hK.surrogateInInputStream), e;
  }
  willDropParsedChunk() {
    return this.pos > this.bufferWaterline;
  }
  dropParsedChunk() {
    this.willDropParsedChunk() && (this.html = this.html.substring(this.pos), this.lineStartPos -= this.pos, this.droppedBufferSize += this.pos, this.pos = 0, this.lastGapPos = -2, this.gapStack.length = 0);
  }
  write(e, t) {
    this.html.length > 0 ? this.html += e : this.html = e, this.endOfChunkHit = false, this.lastChunkWritten = t;
  }
  insertHtmlAtCurrentPos(e) {
    this.html = this.html.substring(0, this.pos + 1) + e + this.html.substring(this.pos + 1), this.endOfChunkHit = false;
  }
  startsWith(e, t) {
    if (this.pos + e.length > this.html.length) return this.endOfChunkHit = !this.lastChunkWritten, false;
    if (t) return this.html.startsWith(e, this.pos);
    for (let t = 0; t < e.length; t++) if ((this.html.charCodeAt(this.pos + t) | 32) !== e.charCodeAt(t)) return false;
    return true;
  }
  peek(e) {
    let t = this.pos + e;
    if (t >= this.html.length) return this.endOfChunkHit = !this.lastChunkWritten, Q.EOF;
    let n = this.html.charCodeAt(t);
    return n === Q.CARRIAGE_RETURN ? Q.LINE_FEED : n;
  }
  advance() {
    if (this.pos++, this.isEol && (this.isEol = false, this.line++, this.lineStartPos = this.pos), this.pos >= this.html.length) return this.endOfChunkHit = !this.lastChunkWritten, Q.EOF;
    let e = this.html.charCodeAt(this.pos);
    return e === Q.CARRIAGE_RETURN ? (this.isEol = true, this.skipNextNewLine = true, Q.LINE_FEED) : e === Q.LINE_FEED && (this.isEol = true, this.skipNextNewLine) ? (this.line--, this.skipNextNewLine = false, this._addGap(), this.advance()) : (this.skipNextNewLine = false, BRn(e) && (e = this._processSurrogate(e)), this.handler.onParseError === null || e > 31 && e < 127 || e === Q.LINE_FEED || e === Q.CARRIAGE_RETURN || e > 159 && e < 64976 || this._checkForProblematicCharacters(e), e);
  }
  _checkForProblematicCharacters(e) {
    URn(e) ? this._err(hK.controlCharacterInInputStream) : WRn(e) && this._err(hK.noncharacterInInputStream);
  }
  retreat(e) {
    for (this.pos -= e; this.pos < this.lastGapPos;) this.lastGapPos = this.gapStack.pop(), this.pos--;
    this.isEol = false;
  }
};
var gK;
(function (e) {
  e[e.CHARACTER = 0] = `CHARACTER`, e[e.NULL_CHARACTER = 1] = `NULL_CHARACTER`, e[e.WHITESPACE_CHARACTER = 2] = `WHITESPACE_CHARACTER`, e[e.START_TAG = 3] = `START_TAG`, e[e.END_TAG = 4] = `END_TAG`, e[e.COMMENT = 5] = `COMMENT`, e[e.DOCTYPE = 6] = `DOCTYPE`, e[e.EOF = 7] = `EOF`, e[e.HIBERNATION = 8] = `HIBERNATION`;
})(gK ||= {});
function qRn(e, t) {
  for (let n = e.attrs.length - 1; n >= 0; n--) if (e.attrs[n].name === t) return e.attrs[n].value;
  return null;
}

var JRn = new Uint16Array(htmlEntityTable.join("").split(``).map(e => e.charCodeAt(0)));
var YRn = new Map([[0, 65533], [128, 8364], [130, 8218], [131, 402], [132, 8222], [133, 8230], [134, 8224], [135, 8225], [136, 710], [137, 8240], [138, 352], [139, 8249], [140, 338], [142, 381], [145, 8216], [146, 8217], [147, 8220], [148, 8221], [149, 8226], [150, 8211], [151, 8212], [152, 732], [153, 8482], [154, 353], [155, 8250], [156, 339], [158, 382], [159, 376]]);
String.fromCodePoint;
function XRn(e) {
  return e >= 55296 && e <= 57343 || e > 1114111 ? 65533 : YRn.get(e) ?? e;
}

var _K;
(function (e) {
  e[e.NUM = 35] = `NUM`, e[e.SEMI = 59] = `SEMI`, e[e.EQUALS = 61] = `EQUALS`, e[e.ZERO = 48] = `ZERO`, e[e.NINE = 57] = `NINE`, e[e.LOWER_A = 97] = `LOWER_A`, e[e.LOWER_F = 102] = `LOWER_F`, e[e.LOWER_X = 120] = `LOWER_X`, e[e.LOWER_Z = 122] = `LOWER_Z`, e[e.UPPER_A = 65] = `UPPER_A`, e[e.UPPER_F = 70] = `UPPER_F`, e[e.UPPER_Z = 90] = `UPPER_Z`;
})(_K ||= {});
var ZRn = 32;
var vK;
(function (e) {
  e[e.VALUE_LENGTH = 49152] = `VALUE_LENGTH`, e[e.BRANCH_LENGTH = 16256] = `BRANCH_LENGTH`, e[e.JUMP_TABLE = 127] = `JUMP_TABLE`;
})(vK ||= {});
function QRn(e) {
  return e >= _K.ZERO && e <= _K.NINE;
}

function $Rn(e) {
  return e >= _K.UPPER_A && e <= _K.UPPER_F || e >= _K.LOWER_A && e <= _K.LOWER_F;
}

function ezn(e) {
  return e >= _K.UPPER_A && e <= _K.UPPER_Z || e >= _K.LOWER_A && e <= _K.LOWER_Z || QRn(e);
}

function tzn(e) {
  return e === _K.EQUALS || ezn(e);
}

var yK;
(function (e) {
  e[e.EntityStart = 0] = `EntityStart`, e[e.NumericStart = 1] = `NumericStart`, e[e.NumericDecimal = 2] = `NumericDecimal`, e[e.NumericHex = 3] = `NumericHex`, e[e.NamedEntity = 4] = `NamedEntity`;
})(yK ||= {});

export { $Ln, $Rn, BRn, DisclosurePanel, DisclosureRoot, DisclosureTrigger, JRn, KLn, KRn, Q, QRn, RRn, TRn, UG, URn, VG, WG, WRn, XRn, YG, ZRn, _K, cK, dLn, gK, hK, kRn, lK, mK, pLn, qRn, rRn, sK, tzn, uK, vK, vRn, yK };
