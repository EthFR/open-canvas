import { $h, Ah, Aie, Are, Bh, Bie, Bre, Ch, Dh, Die, Eh, Eie, Fh, Fie, Gh, Gie, Gre, Hh, Ih, Iie, Kre, Lie, Mh, Nh, Nie, Oie, Ore, Ph, Pie, Pre, Qh, React, Rh, RouterContext, Th, Uh, Ure, Vh, Vie, Wh, Xh, Xre, Yh, Yre, Zh, _h, aie, cg, ch, cie, createCommonJS, dh, die, eg, eie, fh, hh, iie, jh, jie, jsxRuntime, kh, kie, kre, lg, lh, lie, mh, ng, nie, og, ph, qh, qre, requireReact, sie, tg, tie, uh, uie, vh, wh, zh } from "../runtime.js";

var FloatingDelayContext = React.createContext({
  hasProvider: false,
  timeoutMs: 0,
  delayRef: {
    current: 0
  },
  initialDelayRef: {
    current: 0
  },
  timeout: new _h(),
  currentIdRef: {
    current: null
  },
  currentContextRef: {
    current: null
  }
});
function Zie(e, t) {
  e.current = t.current;
}

function FloatingDelayProvider(e) {
  let {
      children: t,
      delay: n,
      timeoutMs: r = 0
    } = e,
    i = React.useRef(n),
    a = React.useRef(n),
    o = React.useRef(null),
    s = React.useRef(null),
    c = vh();
  return ph(() => {
    a.current = n, o.current ? i.current = {
      open: $h(i.current, `open`),
      close: $h(n, `close`)
    } : i.current = n;
  }, [n, o, i, a]), <FloatingDelayContext.Provider value={React.useMemo(() => ({
    hasProvider: true,
    delayRef: i,
    initialDelayRef: a,
    currentIdRef: o,
    timeoutMs: r,
    currentContextRef: s,
    timeout: c
  }), [r, c])}>{t}</FloatingDelayContext.Provider>;
}

function $ie(e, t = {
  open: false
}) {
  let {
      open: n
    } = t,
    r = `rootStore` in e ? e.rootStore : e,
    i = r.useState(`floatingId`),
    {
      currentIdRef: a,
      delayRef: o,
      timeoutMs: s,
      initialDelayRef: c,
      currentContextRef: l,
      hasProvider: u,
      timeout: d
    } = React.useContext(FloatingDelayContext),
    [f, p] = React.useState(false),
    m = React.useRef(n);
  return ph(() => {
    m.current = n;
  }, [n]), ph(() => {
    function e() {
      l.current?.setIsInstantPhase(false), a.current = null, l.current = null, o.current = c.current, d.clear();
    }
    if (a.current && !n && a.current === i) {
      if (p(false), s) {
        let t = i;
        return d.start(s, () => {
          r.select(`open`) || a.current && a.current !== t || e();
        }), () => {
          (m.current || a.current !== t) && d.clear();
        };
      }
      e();
    }
  }, [n, i, a, o, s, c, l, d, r]), ph(() => {
    if (!n) return;
    let e = l.current,
      t = a.current;
    d.clear(), l.current = {
      onOpenChange: r.setOpen,
      setIsInstantPhase: p
    }, a.current = i, o.current = {
      open: 0,
      close: $h(c.current, `close`)
    }, t !== null && t !== i ? (p(true), e?.setIsInstantPhase(true), e?.onOpenChange(false, lg(eg))) : (p(false), e?.setIsInstantPhase(false));
  }, [n, i, r, a, o, c, l, d]), ph(() => () => {
    if (a.current === i) {
      if (l.current = null, !m.current) return;
      a.current = null, Zie(o, c), d.clear();
    }
  }, [l, a, o, i, c, d]), React.useMemo(() => ({
    activeIdRef: a,
    hasProvider: u,
    delayRef: o,
    isInstantPhase: f
  }), [a, u, o, f]);
}

function ug(e, t, n, r) {
  return e.addEventListener(t, n, r), () => {
    e.removeEventListener(t, n, r);
  };
}

function dg(...e) {
  return () => {
    for (let t = 0; t < e.length; t += 1) {
      let n = e[t];
      n && n();
    }
  };
}

function fg(e, t, n, r) {
  let i = ch(tae).current;
  return nae(i, e, t, n, r) && iae(i, [e, t, n, r]), i.callback;
}

function eae(e) {
  let t = ch(tae).current;
  return rae(t, e) && iae(t, e), t.callback;
}

function tae() {
  return {
    callback: null,
    cleanup: null,
    refs: []
  };
}

function nae(e, t, n, r, i) {
  return e.refs[0] !== t || e.refs[1] !== n || e.refs[2] !== r || e.refs[3] !== i;
}

function rae(e, t) {
  return e.refs.length !== t.length || e.refs.some((e, n) => e !== t[n]);
}

function iae(e, t) {
  e.refs = t, e.callback = t.every(e => e == null) ? null : n => {
    if (e.cleanup &&= (e.cleanup(), null), n != null) {
      let r = Array(t.length).fill(null);
      for (let e = 0; e < t.length; e += 1) {
        let i = t[e];
        if (i != null) switch (typeof i) {
          case `function`:
            {
              let t = i(n);
              typeof t == `function` && (r[e] = t);
              break;
            }
          case `object`:
            i.current = n;
        }
      }
      e.cleanup = () => {
        for (let e = 0; e < t.length; e += 1) {
          let n = t[e];
          if (n != null) switch (typeof n) {
            case `function`:
              {
                let t = r[e];
                typeof t == `function` ? t() : n(null);
                break;
              }
            case `object`:
              n.current = null;
          }
        }
      };
    }
  };
}

function pg(e) {
  let t = ch(aae, e).current;
  return t.next = e, ph(t.effect), t;
}

function aae(e) {
  let t = {
    current: e,
    next: e,
    effect: () => {
      t.current = t.next;
    }
  };
  return t;
}

var oae = {
  ...React
};
var sae = oae.useInsertionEffect;
var cae = sae && sae !== oae.useLayoutEffect ? sae : e => e();
function mg(e) {
  let t = ch(lae).current;
  return t.next = e, cae(t.effect), t.trampoline;
}

function lae() {
  let e = {
    next: void 0,
    callback: uae,
    trampoline: (...t) => e.callback?.(...t),
    effect: () => {
      e.callback = e.next;
    }
  };
  return e;
}

function uae() {}

var hg = null;
globalThis.requestAnimationFrame;
var gg = new class {
  callbacks = [];
  callbacksCount = 0;
  nextId = 1;
  startId = 1;
  isScheduled = false;
  tick = e => {
    this.isScheduled = false;
    let t = this.callbacks,
      n = this.callbacksCount;
    if (this.callbacks = [], this.callbacksCount = 0, this.startId = this.nextId, n > 0) for (let n = 0; n < t.length; n += 1) t[n]?.(e);
  };
  request(e) {
    let t = this.nextId;
    return this.nextId += 1, this.callbacks.push(e), this.callbacksCount += 1, this.isScheduled ||= (requestAnimationFrame(this.tick), true), t;
  }
  cancel(e) {
    let t = e - this.startId;
    t < 0 || t >= this.callbacks.length || this.callbacks[t] !== null && (this.callbacks[t] = null, --this.callbacksCount);
  }
}();
var _g = class e {
  static create() {
    return new e();
  }
  static request(e) {
    return gg.request(e);
  }
  static cancel(e) {
    return gg.cancel(e);
  }
  currentId = hg;
  request(e) {
    this.cancel(), this.currentId = gg.request(() => {
      this.currentId = hg, e();
    });
  }
  cancel = () => {
    this.currentId !== hg && (gg.cancel(this.currentId), this.currentId = hg);
  };
  disposeEffect = () => this.cancel;
};
function vg() {
  let e = ch(_g.create).current;
  return Pre(e.disposeEffect), e;
}

function yg(e) {
  return e?.ownerDocument || document;
}

var dae = {
  clipPath: `inset(50%)`,
  overflow: `hidden`,
  whiteSpace: `nowrap`,
  border: 0,
  padding: 0,
  width: 1,
  height: 1,
  margin: -1
};
var bg = {
  ...dae,
  position: `fixed`,
  top: 0,
  left: 0
};
var xg = {
  ...dae,
  position: `absolute`
};
var FocusGuard = React.forwardRef(function (e, t) {
  let [n, r] = React.useState();
  ph(() => {
    Ure && Ch && r(`button`);
  }, []);
  let i = {
    tabIndex: 0,
    role: n
  };
  return <span {...e} ref={t} style={bg} aria-hidden={!n || void 0} {...i} data-base-ui-focus-guard="" />;
});
var fae = [`top`, `right`, `bottom`, `left`];
var Cg = Math.min;
var wg = Math.max;
var Tg = Math.round;
var Eg = Math.floor;
var Dg = e => ({
  x: e,
  y: e
});
var pae = {
  left: `right`,
  right: `left`,
  bottom: `top`,
  top: `bottom`
};
function mae(e, t, n) {
  return wg(e, Cg(t, n));
}

function Og(e, t) {
  return typeof e == `function` ? e(t) : e;
}

function kg(e) {
  return e.split(`-`)[0];
}

function Ag(e) {
  return e.split(`-`)[1];
}

function hae(e) {
  return e === `x` ? `y` : `x`;
}

function jg(e) {
  return e === `y` ? `height` : `width`;
}

function Mg(e) {
  let t = e[0];
  return t === `t` || t === `b` ? `y` : `x`;
}

function Ng(e) {
  return hae(Mg(e));
}

function gae(e, t, n) {
  n === void 0 && (n = false);
  let r = Ag(e),
    i = Ng(e),
    a = jg(i),
    o = i === `x` ? r === (n ? `end` : `start`) ? `right` : `left` : r === `start` ? `bottom` : `top`;
  return t.reference[a] > t.floating[a] && (o = Pg(o)), [o, Pg(o)];
}

function _ae(e) {
  let t = Pg(e);
  return [vae(e), t, vae(t)];
}

function vae(e) {
  return e.includes(`start`) ? e.replace(`start`, `end`) : e.replace(`end`, `start`);
}

var yae = [`left`, `right`];
var bae = [`right`, `left`];
var xae = [`top`, `bottom`];
var Sae = [`bottom`, `top`];
function Cae(e, t, n) {
  switch (e) {
    case `top`:
    case `bottom`:
      return n ? t ? bae : yae : t ? yae : bae;
    case `left`:
    case `right`:
      return t ? xae : Sae;
    default:
      return [];
  }
}

function wae(e, t, n, r) {
  let i = Ag(e),
    a = Cae(kg(e), n === `start`, r);
  return i && (a = a.map(e => e + `-` + i), t && (a = a.concat(a.map(vae)))), a;
}

function Pg(e) {
  let t = kg(e);
  return pae[t] + e.slice(t.length);
}

function Tae(e) {
  return {
    top: e.top ?? 0,
    right: e.right ?? 0,
    bottom: e.bottom ?? 0,
    left: e.left ?? 0
  };
}

function Eae(e) {
  return typeof e == `number` ? {
    top: e,
    right: e,
    bottom: e,
    left: e
  } : Tae(e);
}

function Fg(e) {
  let {
    x: t,
    y: n,
    width: r,
    height: i
  } = e;
  return {
    width: r,
    height: i,
    top: n,
    left: t,
    right: t + r,
    bottom: n + i,
    x: t,
    y: n
  };
}

function Ig(e, t, n) {
  return Math.floor(e / t) !== n;
}

function Lg(e, t) {
  return t < 0 || t >= e.length;
}

function Dae(e, t) {
  return Rg(e.current, {
    disabledIndices: t
  });
}

function Oae(e, t) {
  return Rg(e.current, {
    decrement: true,
    startingIndex: e.current.length,
    disabledIndices: t
  });
}

function Rg(e, {
  startingIndex: t = -1,
  decrement: n = false,
  disabledIndices: r,
  amount: i = 1
} = {}) {
  let a = t;
  do a += n ? -i : i; while (a >= 0 && a <= e.length - 1 && zg(e, a, r));
  return a;
}

function kae(e, {
  event: t,
  orientation: n,
  loopFocus: r,
  onLoop: i,
  rtl: a,
  cols: o,
  disabledIndices: s,
  minIndex: c,
  maxIndex: l,
  prevIndex: u,
  stopEvent: d = false
}) {
  let f = u,
    p;
  if (t.key === `ArrowUp` ? p = `up` : t.key === `ArrowDown` && (p = `down`), p) {
    let n = [],
      a = [],
      m = false,
      h = 0;
    {
      let t = null,
        r = -1;
      e.forEach((e, i) => {
        if (e == null) return;
        h += 1;
        let o = e.closest(`[role="row"]`);
        o && (m = true), (o !== t || r === -1) && (t = o, r += 1, n[r] = []), n[r].push(i), a[i] = r;
      });
    }
    let g = false,
      _ = 0;
    if (m) for (let e of n) {
      let t = e.length;
      t > _ && (_ = t), t !== o && (g = true);
    }
    let v = g && h < e.length,
      y = _ || o,
      b = o => {
        if (!g || u === -1) return;
        let c = a[u];
        if (c == null) return;
        let l = n[c].indexOf(u),
          d = o === `up` ? -1 : 1;
        for (let o = c + d, f = 0; f < n.length; f += 1, o += d) {
          if (o < 0 || o >= n.length) {
            if (!r || v) return;
            if (o = o < 0 ? n.length - 1 : 0, i) {
              let e = Math.min(l, n[o].length - 1),
                r = i(t, u, n[o][e] ?? n[o][0]);
              o = a[r] ?? o;
            }
          }
          let c = n[o];
          for (let t = Math.min(l, c.length - 1); t >= 0; --t) {
            let n = c[t];
            if (!zg(e, n, s)) return n;
          }
        }
      },
      x = t => {
        if (!v || u === -1) return;
        let n = u % y,
          i = t === `up` ? -y : y,
          a = l - l % y,
          o = Eg(l / y) + 1;
        for (let t = u - n + i, c = 0; c < o; c += 1, t += i) {
          if (t < 0 || t > l) {
            if (!r) return;
            t = t < 0 ? a : 0;
          }
          let i = Math.min(t + y - 1, l);
          for (let r = Math.min(t + n, i); r >= t; --r) if (!zg(e, r, s)) return r;
        }
      };
    d && wh(t);
    let S = b(p) ?? x(p);
    if (S !== void 0) f = S;else if (u === -1) f = p === `up` ? l : c;else if (f = Rg(e, {
      startingIndex: u,
      amount: y,
      decrement: p === `up`,
      disabledIndices: s
    }), r) {
      if (p === `up` && (u - y < c || f < 0)) {
        let e = u % y,
          n = l % y,
          r = l - (n - e);
        f = n === e ? l : n > e ? r : r - y, i && (f = i(t, u, f));
      }
      p === `down` && u + y > l && (f = Rg(e, {
        startingIndex: u % y - y,
        amount: y,
        disabledIndices: s
      }), i && (f = i(t, u, f)));
    }
    Lg(e, f) && (f = u);
  }
  if (n === `both`) {
    let n = Eg(u / o);
    t.key === (a ? `ArrowLeft` : `ArrowRight`) && (d && wh(t), u % o === o - 1 ? r && (f = Rg(e, {
      startingIndex: u - u % o - 1,
      disabledIndices: s
    }), i && (f = i(t, u, f))) : (f = Rg(e, {
      startingIndex: u,
      disabledIndices: s
    }), r && Ig(f, o, n) && (f = Rg(e, {
      startingIndex: u - u % o - 1,
      disabledIndices: s
    }), i && (f = i(t, u, f)))), Ig(f, o, n) && (f = u)), t.key === (a ? `ArrowRight` : `ArrowLeft`) && (d && wh(t), u % o === 0 ? r && (f = Rg(e, {
      startingIndex: u + (o - u % o),
      decrement: true,
      disabledIndices: s
    }), i && (f = i(t, u, f))) : (f = Rg(e, {
      startingIndex: u,
      decrement: true,
      disabledIndices: s
    }), r && Ig(f, o, n) && (f = Rg(e, {
      startingIndex: u + (o - u % o),
      decrement: true,
      disabledIndices: s
    }), i && (f = i(t, u, f)))), Ig(f, o, n) && (f = u));
    let c = Eg(l / o) === n;
    Lg(e, f) && (r && c ? (f = t.key === (a ? `ArrowRight` : `ArrowLeft`) ? l : Rg(e, {
      startingIndex: u - u % o - 1,
      disabledIndices: s
    }), i && (f = i(t, u, f))) : f = u);
  }
  return f;
}

function zg(e, t, n) {
  if (typeof n == `function` ? n(t) : n?.includes(t) ?? false) return true;
  let r = e[t];
  return r ? !Bg(r) || r.matches(`:disabled`) ? true : !n && (r.hasAttribute(`disabled`) || r.getAttribute(`aria-disabled`) === `true`) : false;
}

function Aae(e) {
  return e.visibility === `hidden` || e.visibility === `collapse`;
}

function Bg(e, t = e ? zh(e) : null) {
  return !e || !e.isConnected || !t || Aae(t) ? false : typeof e.checkVisibility == `function` ? e.checkVisibility() : t.display !== `none` && t.display !== `contents`;
}

var jae = `a[href],button,input,select,textarea,summary,details,iframe,object,embed,[tabindex],[contenteditable]:not([contenteditable="false"]),audio[controls],video[controls]`;
function Mae(e) {
  let t = e.assignedSlot;
  if (t) return t;
  if (e.parentElement) return e.parentElement;
  let n = e.getRootNode();
  return Ph(n) ? n.host : null;
}

function Nae(e) {
  for (let t of Array.from(e.children)) if (kh(t) === `summary`) return t;
  return null;
}

function Pae(e, t) {
  let n = Nae(t);
  return !!n && (e === n || Wh(n, e));
}

function Fae(e) {
  let t = e ? kh(e) : ``;
  return e != null && e.matches(jae) && (t !== `summary` || e.parentElement != null && kh(e.parentElement) === `details` && Nae(e.parentElement) === e) && (t !== `details` || Nae(e) == null) && (t !== `input` || e.type !== `hidden`);
}

function Iae(e) {
  if (!Fae(e) || !e.isConnected || e.matches(`:disabled`)) return false;
  for (let t = e; t; t = Mae(t)) {
    let n = t !== e,
      r = kh(t) === `slot`;
    if (t.hasAttribute(`inert`) || n && kh(t) === `details` && !t.open && !Pae(e, t) || t.hasAttribute(`hidden`) || !r && !Lae(t, n)) return false;
  }
  return true;
}

function Lae(e, t) {
  let n = zh(e);
  return t ? n.display !== `none` : Bg(e, n);
}

function Rae(e) {
  let t = e.tabIndex;
  if (t < 0) {
    let t = kh(e);
    if (t === `details` || t === `audio` || t === `video` || Nh(e) && e.isContentEditable) return 0;
  }
  return t;
}

function zae(e) {
  if (kh(e) !== `input`) return null;
  let t = e;
  return t.type === `radio` && t.name !== `` ? t : null;
}

function Bae(e, t) {
  let n = zae(e);
  if (!n) return true;
  let r = t.find(e => {
    let t = zae(e);
    return t?.name === n.name && t.form === n.form && t.checked;
  });
  return r ? r === n : t.find(e => {
    let t = zae(e);
    return t?.name === n.name && t.form === n.form;
  }) === n;
}

function Vae(e) {
  if (Nh(e) && kh(e) === `slot`) {
    let t = e.assignedElements({
      flatten: true
    });
    if (t.length > 0) return t;
  }
  return Nh(e) && e.shadowRoot ? Array.from(e.shadowRoot.children) : Array.from(e.children);
}

function Hae(e, t) {
  Vae(e).forEach(e => {
    Fae(e) && t.push(e), Hae(e, t);
  });
}

function Uae(e, t, n) {
  Vae(e).forEach(e => {
    Nh(e) && e.matches(t) && n.push(e), Uae(e, t, n);
  });
}

function Wae(e) {
  return Iae(e) && Rae(e) >= 0;
}

function Gae(e) {
  let t = [];
  return Hae(e, t), t.filter(Iae);
}

function Vg(e) {
  let t = Gae(e);
  return t.filter(e => Rae(e) >= 0 && Bae(e, t));
}

function Kae(e, t) {
  let n = Vg(e),
    r = n.length;
  if (r === 0) return;
  let i = Uh(yg(e)),
    a = n.indexOf(i);
  return n[a === -1 ? t === 1 ? 0 : r - 1 : a + t];
}

function qae(e) {
  return Kae(yg(e).body, 1) || e;
}

function Jae(e) {
  return Kae(yg(e).body, -1) || e;
}

function Yae(e, t) {
  if (!e) return null;
  let n = Vg(yg(e).body),
    r = n.length;
  if (r === 0) return null;
  let i = n.indexOf(e);
  return i === -1 ? null : n[(i + t + r) % r];
}

function Xae(e) {
  return Yae(e, 1);
}

function Zae(e) {
  return Yae(e, -1);
}

function Hg(e, t) {
  let n = t || e.currentTarget,
    r = e.relatedTarget;
  return !r || !Wh(n, r);
}

function Qae(e) {
  Vg(e).forEach(e => {
    e.dataset.tabindex = e.getAttribute(`tabindex`) || ``, e.setAttribute(`tabindex`, `-1`);
  });
}

function $ae(e) {
  let t = [];
  Uae(e, `[data-tabindex]`, t), t.forEach(e => {
    let t = e.dataset.tabindex;
    delete e.dataset.tabindex, t ? e.setAttribute(`tabindex`, t) : e.removeAttribute(`tabindex`);
  });
}

function Ug(e, t, n = true) {
  return e.filter(e => e.parentId === t).flatMap(t => [...(!n || t.context?.open ? [t] : []), ...Ug(e, t.id, n)]);
}

function eoe(e, t) {
  let n = [],
    r = e.find(e => e.id === t)?.parentId;
  for (; r;) {
    let t = e.find(e => e.id === r);
    r = t?.parentId, t && (n = n.concat(t));
  }
  return n;
}

function Wg(e) {
  return `data-base-ui-${e}`;
}

var Gg = 0;
function Kg(e, t = {}) {
  let {
    preventScroll: n = false,
    sync: r = false,
    shouldFocus: i
  } = t;
  cancelAnimationFrame(Gg);
  function a() {
    (!i || i()) && e?.focus({
      preventScroll: n
    });
  }
  if (r) return a(), uh;
  let o = requestAnimationFrame(a);
  return Gg = o, () => {
    Gg === o && (cancelAnimationFrame(o), Gg = 0);
  };
}

var toe = {
  inert: new WeakMap(),
  "aria-hidden": new WeakMap()
};
var noe = `data-base-ui-inert`;
var roe = {
  inert: new WeakSet(),
  "aria-hidden": new WeakSet()
};
var qg = new WeakMap();
var ioe = 0;
function aoe(e) {
  return roe[e];
}

function ooe(e) {
  return e ? Ph(e) ? e.host : ooe(e.parentNode) : null;
}

var soe = (e, t) => t.map(t => {
  if (e.contains(t)) return t;
  let n = ooe(t);
  return e.contains(n) ? n : null;
}).filter(e => e != null);
var coe = e => {
  let t = new Set();
  return e.forEach(e => {
    let n = e;
    for (; n && !t.has(n);) t.add(n), n = n.parentNode;
  }), t;
};
var loe = (e, t, n) => {
  let r = [],
    i = e => {
      e && !n.has(e) && Array.from(e.children).forEach(e => {
        kh(e) !== `script` && (t.has(e) ? i(e) : r.push(e));
      });
    };
  return i(e), r;
};
function uoe(e, t, n, r, {
  mark: i = true
}) {
  let a = null;
  r ? a = `inert` : n && (a = `aria-hidden`);
  let o = null,
    s = null,
    c = soe(t, e),
    l = i ? loe(t, coe(c), new Set(c)) : [],
    u = [],
    d = [];
  if (a) {
    let e = toe[a],
      n = aoe(a);
    s = n, o = e;
    let r = soe(t, Array.from(t.querySelectorAll(`[aria-live]`))),
      i = c.concat(r);
    loe(t, coe(i), new Set(i)).forEach(t => {
      let r = t.getAttribute(a),
        i = r !== null && r !== `false`,
        o = (e.get(t) || 0) + 1;
      e.set(t, o), u.push(t), o === 1 && i && n.add(t), i || t.setAttribute(a, a === `inert` ? `` : `true`);
    });
  }
  return i && l.forEach(e => {
    let t = (qg.get(e) || 0) + 1;
    qg.set(e, t), d.push(e), t === 1 && e.setAttribute(noe, ``);
  }), ioe += 1, () => {
    o && u.forEach(e => {
      let t = (o.get(e) || 0) - 1;
      o.set(e, t), t || (!s?.has(e) && a && e.removeAttribute(a), s?.delete(e));
    }), i && d.forEach(e => {
      let t = (qg.get(e) || 0) - 1;
      qg.set(e, t), t || e.removeAttribute(noe);
    }), --ioe, ioe || (toe.inert = new WeakMap(), toe[`aria-hidden`] = new WeakMap(), roe.inert = new WeakSet(), roe[`aria-hidden`] = new WeakSet(), qg = new WeakMap());
  };
}

function doe(e, t = {}) {
  let {
    ariaHidden: n = false,
    inert: r = false,
    mark: i = true
  } = t;
  return uoe(e, yg(e[0]).body, n, r, {
    mark: i
  });
}

var foe = 0;
function poe(e, t = `mui`) {
  let [n, r] = React.useState(e),
    i = e || n;
  return React.useEffect(() => {
    n ?? (foe += 1, r(`${t}-${foe}`));
  }, [n, t]), i;
}

var moe = oae.useId;
function Jg(e, t) {
  if (moe !== void 0) {
    let n = moe();
    return e ?? (t ? `${t}-${n}` : n);
  }
  return poe(e, t);
}

var hoe = 19;
function goe(e) {
  return hoe >= e;
}

function _oe(e) {
  if (!React.isValidElement(e)) return null;
  let t = e,
    n = t.props;
  return (goe(19) ? n?.ref : t.ref) ?? null;
}

function voe(e, t) {
  if (e && !t) return e;
  if (!e && t) return t;
  if (e || t) return {
    ...e,
    ...t
  };
}

function yoe(e, t) {
  let n = {};
  for (let r in e) {
    let i = e[r];
    if (t?.hasOwnProperty(r)) {
      let e = t[r](i);
      e != null && Object.assign(n, e);
    } else i === true ? n[`data-${r.toLowerCase()}`] = `` : i && (n[`data-${r.toLowerCase()}`] = i.toString());
  }
  return n;
}

function boe(e, t) {
  return typeof e == `function` ? e(t) : e;
}

function xoe(e, t) {
  return typeof e == `function` ? e(t) : e;
}

var Soe = {};
function Yg(e, t, n, r, i) {
  if (!n && !r && !i && !e) return Xg(t);
  let a = Xg(e);
  return t && (a = Zg(a, t)), n && (a = Zg(a, n)), r && (a = Zg(a, r)), i && (a = Zg(a, i)), a;
}

function Coe(e) {
  if (e.length === 0) return Soe;
  if (e.length === 1) return Xg(e[0]);
  let t = Xg(e[0]);
  for (let n = 1; n < e.length; n += 1) t = Zg(t, e[n]);
  return t;
}

function Xg(e) {
  return Doe(e) ? {
    ...Ooe(e, Soe)
  } : woe(e);
}

function Zg(e, t) {
  return Doe(t) ? Ooe(t, e) : Toe(e, t);
}

function woe(e) {
  let t = {
    ...e
  };
  for (let e in t) {
    let n = t[e];
    Eoe(e, n) && (t[e] = Aoe(n));
  }
  return t;
}

function Toe(e, t) {
  if (!t) return e;
  for (let n in t) {
    let r = t[n];
    switch (n) {
      case `style`:
        e[n] = voe(e.style, r);
        break;
      case `className`:
        e[n] = joe(e.className, r);
        break;
      default:
        e[n] = Eoe(n, r) ? koe(e[n], r) : r;
    }
  }
  return e;
}

function Eoe(e, t) {
  let n = e.charCodeAt(0),
    r = e.charCodeAt(1),
    i = e.charCodeAt(2);
  return n === 111 && r === 110 && i >= 65 && i <= 90 && (typeof t == `function` || t === void 0);
}

function Doe(e) {
  return typeof e == `function`;
}

function Ooe(e, t) {
  return Doe(e) ? e(t) : e ?? Soe;
}

function koe(e, t) {
  return t ? e ? (...n) => {
    let r = n[0];
    if (Moe(r)) {
      let i = r;
      Qg(i);
      let a = t(...n);
      return i.baseUIHandlerPrevented || e?.(...n), a;
    }
    let i = t(...n);
    return e?.(...n), i;
  } : Aoe(t) : e;
}

function Aoe(e) {
  return e && ((...t) => {
    let n = t[0];
    return Moe(n) && Qg(n), e(...t);
  });
}

function Qg(e) {
  return e.preventBaseUIHandler = () => {
    e.baseUIHandlerPrevented = true;
  }, e;
}

function joe(e, t) {
  return t ? e ? t + ` ` + e : t : e;
}

function Moe(e) {
  return typeof e == `object` && !!e && `nativeEvent` in e;
}

function $g(e, t, n = {}) {
  let r = t.render;
  n.enabled !== false && (r = Ioe(r));
  let i = Noe(t, n, r);
  if (n.enabled === false) return null;
  let a = n.state ?? fh;
  return Loe(e, r, i, a);
}

function Noe(e, t, n) {
  let {
      className: r,
      style: i
    } = e,
    {
      state: a = fh,
      ref: o,
      props: s,
      stateAttributesMapping: c,
      enabled: l = true
    } = t,
    u = l ? boe(r, a) : void 0,
    d = l ? xoe(i, a) : void 0,
    f = l ? yoe(a, c) : fh,
    p = l && s ? Poe(s) : void 0,
    m = l ? voe(f, p) ?? {} : fh;
  return typeof document < `u` && (l ? m.ref = Array.isArray(o) ? eae([m.ref, _oe(n), ...o]) : fg(m.ref, _oe(n), o) : fg(null, null)), l ? (u !== void 0 && (m.className = joe(m.className, u)), d !== void 0 && (m.style = voe(m.style, d)), m) : fh;
}

function Poe(e) {
  return Array.isArray(e) ? Coe(e) : Yg(void 0, e);
}

var Foe = Symbol.for(`react.lazy`);
function Ioe(e) {
  if (e?.$$typeof !== Foe) return e;
  let t = React.Children.toArray(e)[0];
  return React.isValidElement(t) ? t : e;
}

function Loe(e, t, n, r) {
  if (t) {
    if (typeof t == `function`) return t(n, r);
    let e = Yg(n, t.props);
    return e.ref = n.ref, React.cloneElement(t, e);
  }
  if (e && typeof e == `string`) return Roe(e, n);
  throw Error(mh(8));
}

function Roe(e, t) {
  return e === `button` ? (0, React.createElement)(`button`, {
    type: `button`,
    ...t,
    key: t.key
  }) : e === `img` ? (0, React.createElement)(`img`, {
    alt: ``,
    ...t,
    key: t.key
  }) : React.createElement(e, t);
}

var zoe = {
  style: {
    transition: `none`
  }
};
var Boe = `data-base-ui-click-trigger`;
var Voe = {
  fallbackAxisSide: `none`
};
var Hoe = {
  fallbackAxisSide: `end`
};
var Uoe = {
  clipPath: `inset(50%)`,
  position: `fixed`,
  top: 0,
  left: 0
};
var FloatingPortalContext = React.createContext(null);
var Goe = () => React.useContext(FloatingPortalContext);
var Koe = Wg(`portal`);
function qoe(e = {}) {
  let {
      ref: t,
      container: n,
      componentProps: r = fh,
      elementProps: i
    } = e,
    a = Jg(),
    o = Goe()?.portalNode,
    [s, c] = React.useState(null),
    [l, u] = React.useState(null),
    d = mg(e => {
      e !== null && u(e);
    }),
    f = React.useRef(null);
  ph(() => {
    if (n === null) {
      f.current && (f.current = null, u(null), c(null));
      return;
    }
    let e = (n && (Yre(n) ? n : n.current)) ?? o ?? document.body;
    e == null ? f.current && (f.current = null, u(null), c(null)) : f.current !== e && (f.current = e, u(null), c(e));
  }, [n, o]);
  let p = $g(`div`, r, {
      ref: [t, d],
      props: [{
        id: a,
        [Koe]: ``
      }, i]
    }),
    m = s && p ? Dh.createPortal(p, s) : null;
  return {
    node: l,
    nodeId: React.isValidElement(p) ? p.props.id : void 0,
    subtree: m
  };
}

var FloatingPortal = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      children: a,
      container: o,
      portalOwnerRole: s,
      ...c
    } = e,
    {
      node: l,
      nodeId: u,
      subtree: d
    } = qoe({
      container: o,
      ref: t,
      componentProps: e,
      elementProps: c
    }),
    f = React.useRef(null),
    p = React.useRef(null),
    m = React.useRef(null),
    h = React.useRef(null),
    [g, _] = React.useState(null),
    v = React.useRef(false),
    y = g?.modal,
    b = g?.open,
    x = !!g && !g.modal && g.open && !!l;
  React.useEffect(() => {
    if (!l || y) return;
    function e(e) {
      l && e.relatedTarget && Hg(e) && (e.type === `focusin` ? v.current &&= ($ae(l), false) : (Qae(l), v.current = true));
    }
    return dg(ug(l, `focusin`, e, true), ug(l, `focusout`, e, true));
  }, [l, y]), ph(() => {
    l && b === true && v.current && ($ae(l), v.current = false);
  }, [b, l]);
  let S = React.useMemo(() => ({
    beforeOutsideRef: f,
    afterOutsideRef: p,
    beforeInsideRef: m,
    afterInsideRef: h,
    portalNode: l,
    setFocusManagerState: _
  }), [l]);
  return <React.Fragment>{d}<FloatingPortalContext.Provider value={S}>{x && l && <FocusGuard data-type="outside" ref={f} onFocus={e => {
        Hg(e, l) ? m.current?.focus() : Jae(g ? g.domReference : null)?.focus();
      }} />}{x && l && <span role={s} aria-owns={u} style={Uoe} />}{l && Dh.createPortal(a, l)}{x && l && <FocusGuard data-type="outside" ref={p} onFocus={e => {
        Hg(e, l) ? h.current?.focus() : (qae(g ? g.domReference : null)?.focus(), g?.closeOnFocusOut && g?.onOpenChange(false, lg(`focus-out`, e.nativeEvent)));
      }} />}</FloatingPortalContext.Provider></React.Fragment>;
});
function Joe() {
  let e = new Map();
  return {
    emit(t, n) {
      e.get(t)?.forEach(e => e(n));
    },
    on(t, n) {
      e.has(t) || e.set(t, new Set()), e.get(t).add(n);
    },
    off(t, n) {
      e.get(t)?.delete(n);
    }
  };
}

var Yoe = class {
  nodesRef = {
    current: []
  };
  events = Joe();
  addNode(e) {
    this.nodesRef.current.push(e);
  }
  removeNode(e) {
    let t = this.nodesRef.current.findIndex(t => t === e);
    t !== -1 && this.nodesRef.current.splice(t, 1);
  }
};
var FloatingNodeContext = React.createContext(null);
var FloatingTreeContext = React.createContext(null);
var t_ = () => React.useContext(FloatingNodeContext)?.id || null;
var n_ = e => {
  let t = React.useContext(FloatingTreeContext);
  return e ?? t;
};
function Qoe(e) {
  let t = Jg(),
    n = n_(e),
    r = t_();
  return ph(() => {
    if (!t) return;
    let e = {
      id: t,
      parentId: r
    };
    return n?.addNode(e), () => {
      n?.removeNode(e);
    };
  }, [n, t, r]), t;
}

function FloatingNode(e) {
  let {
      children: t,
      id: n
    } = e,
    r = t_();
  return <FloatingNodeContext.Provider value={React.useMemo(() => ({
    id: n,
    parentId: r
  }), [n, r])}>{t}</FloatingNodeContext.Provider>;
}

function FloatingTree(e) {
  let {
      children: t,
      externalTree: n
    } = e,
    r = ch(() => n ?? new Yoe()).current;
  return <FloatingTreeContext.Provider value={r}>{t}</FloatingTreeContext.Provider>;
}

function r_(e) {
  return e == null ? e : `current` in e ? e.current : e;
}

function tse(e, t) {
  let n = Ah(Gh(e));
  return e instanceof n.KeyboardEvent ? `keyboard` : e instanceof n.FocusEvent ? t || `keyboard` : `pointerType` in e ? e.pointerType || `keyboard` : `touches` in e ? `touch` : e instanceof n.MouseEvent ? t || (e.detail === 0 ? `keyboard` : `mouse`) : ``;
}

var nse = 20;
var i_ = [];
function rse() {
  i_ = i_.filter(e => e.deref()?.isConnected);
}

function ise(e) {
  rse(), e && kh(e) !== `body` && (i_.push(new WeakRef(e)), i_.length > nse && (i_ = i_.slice(-20)));
}

function ase() {
  return rse(), i_[i_.length - 1]?.deref();
}

function ose(e) {
  return e ? Wae(e) ? e : Vg(e)[0] || e : null;
}

function sse(e) {
  if (e.hasAttribute(`tabindex`) && !e.hasAttribute(`data-tabindex`) || !e.getAttribute(`role`)?.includes(`dialog`)) return;
  let t = Gae(e).filter(e => {
      let t = e.getAttribute(`data-tabindex`) || ``;
      return Wae(e) || e.hasAttribute(`data-tabindex`) && !t.startsWith(`-`);
    }),
    n = e.getAttribute(`tabindex`);
  t.length === 0 ? n !== `0` && (e.setAttribute(`tabindex`, `0`), e.setAttribute(`data-tabindex`, `0`)) : (n !== `-1` || e.hasAttribute(`data-tabindex`) && e.getAttribute(`data-tabindex`) !== `-1`) && (e.setAttribute(`tabindex`, `-1`), e.setAttribute(`data-tabindex`, `-1`));
}

function FloatingFocusManager(e) {
  let {
      context: t,
      children: n,
      disabled: r = false,
      initialFocus: i = true,
      returnFocus: a = true,
      restoreFocus: o = false,
      modal: s = true,
      closeOnFocusOut: c = true,
      openInteractionType: l = ``,
      nextFocusableElement: u,
      previousFocusableElement: d,
      beforeContentFocusGuardRef: f,
      externalTree: p,
      getInsideElements: m
    } = e,
    h = `rootStore` in t ? t.rootStore : t,
    g = h.useState(`open`),
    _ = h.useState(`domReferenceElement`),
    v = h.useState(`floatingElement`),
    {
      events: y,
      dataRef: b
    } = h.context,
    x = mg(() => b.current.floatingContext?.nodeId),
    S = i === false,
    C = Aie(_) && S,
    w = pg(i),
    T = pg(a),
    E = pg(l),
    D = pg(g),
    O = n_(p),
    k = Goe(),
    A = React.useRef(false),
    j = React.useRef(false),
    M = React.useRef(false),
    N = React.useRef(null),
    P = React.useRef(``),
    F = React.useRef(``),
    I = React.useRef(null),
    L = React.useRef(null),
    ee = fg(I, f, k?.beforeInsideRef),
    te = fg(L, k?.afterInsideRef),
    R = vh(),
    ne = vh(),
    re = vg(),
    ie = k != null,
    ae = Qh(v),
    oe = mg((e = ae) => e ? Vg(e) : []),
    se = mg(() => m?.().filter(e => e != null) ?? []);
  React.useEffect(() => {
    if (r || !s) return;
    function e(e) {
      e.key === `Tab` && Wh(ae, Uh(yg(ae))) && oe().length === 0 && !C && wh(e);
    }
    return ug(yg(ae), `keydown`, e);
  }, [r, ae, s, C, oe]), React.useEffect(() => {
    if (r || !g) return;
    let e = yg(ae);
    function t() {
      M.current = false;
    }
    function n(e) {
      let t = Gh(e),
        n = se(),
        r = Wh(v, t) || Wh(_, t) || Wh(k?.portalNode, t) || n.some(e => e === t || Wh(e, t));
      M.current = !r, F.current = e.pointerType || `keyboard`, t?.closest(`[data-base-ui-click-trigger]`) && (j.current = true, ne.start(0, () => {
        j.current = false;
      }));
    }
    function i() {
      F.current = `keyboard`;
    }
    return dg(ug(e, `pointerdown`, n, true), ug(e, `pointerup`, t, true), ug(e, `pointercancel`, t, true), ug(e, `keydown`, i, true), t);
  }, [r, v, _, ae, g, k, ne, se]), React.useEffect(() => {
    if (r || !c) return;
    let e = yg(ae);
    function t() {
      j.current = true, ne.start(0, () => {
        j.current = false;
      });
    }
    function n(e) {
      let t = Gh(e);
      Wae(t) && (N.current = t);
    }
    function i(t) {
      let n = t.relatedTarget,
        r = t.currentTarget,
        i = Gh(t);
      s && n == null && i != null && Wh(v, i) && ise(i), queueMicrotask(() => {
        let a = x(),
          c = h.context.triggerElements,
          l = se(),
          f = n?.hasAttribute(Wg(`focus-guard`)) && [I.current, L.current, k?.beforeInsideRef.current, k?.afterInsideRef.current, k?.beforeOutsideRef.current, k?.afterOutsideRef.current, r_(d), r_(u)].includes(n),
          p = !(Wh(_, n) || Wh(v, n) || Wh(n, v) || Wh(k?.portalNode, n) || l.some(e => e === n || Wh(e, n)) || c.hasMatchingElement(e => Wh(e, n)) || f || O && (Ug(O.nodesRef.current, a).find(e => Wh(e.context?.elements.floating, n) || Wh(e.context?.elements.domReference, n)) || eoe(O.nodesRef.current, a).find(e => [e.context?.elements.floating, Qh(e.context?.elements.floating)].includes(n) || e.context?.elements.domReference === n)));
        if (r === _ && ae && sse(ae), o && r !== _ && !Bg(i) && Uh(e) === e.body) {
          if (Nh(ae) && (ae.focus(), o === `popup`)) {
            re.request(() => {
              ae.focus();
            });
            return;
          }
          let e = oe(),
            t = N.current,
            n = (t && e.includes(t) ? t : null) || e[e.length - 1] || ae;
          Nh(n) && n.focus();
        }
        b.current.insideReactTree ? b.current.insideReactTree = false : (C || !s) && n && p && !j.current && (C || n !== ase()) && (A.current = true, h.setOpen(false, lg(og, t)));
      });
    }
    function a() {
      M.current || (b.current.insideReactTree = true, R.start(0, () => {
        b.current.insideReactTree = false;
      }));
    }
    let l = Nh(_) ? _ : null;
    if (v || l) return dg(l && ug(l, `focusout`, i), l && ug(l, `pointerdown`, t), v && ug(v, `focusin`, n), v && ug(v, `focusout`, i), v && k && ug(v, `focusout`, a, true));
  }, [r, _, v, ae, s, O, k, h, c, o, oe, C, x, b, R, ne, re, u, d, se]), React.useEffect(() => {
    if (r || !v || !g) return;
    let e = Array.from(k?.portalNode?.querySelectorAll(`[${Wg(`portal`)}]`) || []),
      t = (O ? eoe(O.nodesRef.current, x()) : []).find(e => Aie(e.context?.elements.domReference || null))?.context?.elements.domReference,
      n = doe([v, ...e, I.current, L.current, k?.beforeOutsideRef.current, k?.afterOutsideRef.current, ...se(), t, r_(d), r_(u), C ? _ : null].filter(e => e != null), {
        ariaHidden: s || C,
        mark: false
      }),
      i = doe([v, ...e].filter(e => e != null));
    return () => {
      i(), n();
    };
  }, [g, r, _, v, s, k, C, O, x, u, d, se]), ph(() => {
    if (!g || r || !Nh(ae)) return;
    P.current = ``, F.current = ``;
    let e = yg(ae),
      t = Uh(e);
    queueMicrotask(() => {
      let n = w.current,
        r = typeof n == `function` ? n(E.current || ``) : n;
      if (r === void 0 || r === false || Wh(ae, t)) return;
      let i = null,
        a = () => (i ??= oe(ae), i[0] || ae),
        o;
      o = r === true || r === null ? a() : r_(r), o ||= a();
      let s = Wh(ae, Uh(e));
      Kg(o, {
        preventScroll: o === ae,
        shouldFocus() {
          if (!D.current) return false;
          if (s) return true;
          let t = Uh(e);
          return !(t !== o && Wh(ae, t));
        }
      });
    });
  }, [r, g, ae, oe, w, E, D]), ph(() => {
    if (r || !ae) return;
    let e = yg(ae),
      t = Uh(e),
      n = E.current == null;
    ise(t);
    function i(e) {
      if (e.open || (P.current = tse(e.nativeEvent, F.current)), e.reason === `trigger-hover` && e.nativeEvent.type === `mouseleave` && (A.current = true), e.reason === `outside-press`) {
        if (e.nested) A.current = false;else if (Th(e.nativeEvent) || Kre(e.nativeEvent)) A.current = false;else {
          let e = false;
          yg(ae).createElement(`div`).focus({
            get preventScroll() {
              return e = true, false;
            }
          }), e ? A.current = false : A.current = true;
        }
      }
    }
    y.on(`openchange`, i);
    function a(e) {
      let r = T.current,
        i = typeof r == `function` ? r(e) : r;
      if (i === void 0 || i === false) return null;
      i === null && (i = true);
      let a = _?.isConnected ? _ : null,
        o = t?.isConnected && kh(t) !== `body` ? t : null,
        s = n ? o || a : a || o;
      return s ||= ase() || null, typeof i == `boolean` ? s : r_(i) || s || null;
    }
    return () => {
      y.off(`openchange`, i);
      let t = Uh(e),
        n = se(),
        r = Wh(v, t) || n.some(e => e === t || Wh(e, t)) || O && Ug(O.nodesRef.current, x(), false).some(e => Wh(e.context?.elements.floating, t)),
        o = T.current,
        s = P.current,
        c = a(s);
      queueMicrotask(() => {
        let n = ose(c),
          i = typeof o != `boolean`;
        if (o && !A.current && Nh(n) && (i || n === t || t === e.body || r)) {
          let e = {
            preventScroll: true
          };
          s === `keyboard` && (e.focusVisible = true), n.focus(e);
        }
        A.current = false;
      });
    };
  }, [r, v, ae, T, E, y, O, _, x, se]), ph(() => {
    if (!Ch || g || !v) return;
    let e = Uh(yg(v));
    Nh(e) && Zh(e) && Wh(v, e) && e.blur();
  }, [g, v]), ph(() => {
    if (!r && k) return k.setFocusManagerState({
      modal: s,
      closeOnFocusOut: c,
      open: g,
      onOpenChange: h.setOpen,
      domReference: _
    }), () => {
      k.setFocusManagerState(null);
    };
  }, [r, k, s, g, h, c, _]), ph(() => {
    if (!r && ae) return sse(ae), () => {
      queueMicrotask(rse);
    };
  }, [r, ae]);
  let ce = !r && (!s || !C) && (ie || s);
  return <React.Fragment>{ce && <FocusGuard data-type="inside" ref={ee} onFocus={e => {
      if (s) {
        let e = oe();
        Kg(e[e.length - 1]);
      } else k?.portalNode && (A.current = false, Hg(e, k.portalNode) ? qae(_)?.focus() : r_(d ?? k.beforeOutsideRef)?.focus());
    }} />}{n}{ce && <FocusGuard data-type="inside" ref={te} onFocus={e => {
      s ? Kg(oe()[0]) : k?.portalNode && (c && (A.current = true), Hg(e, k.portalNode) ? Jae(_)?.focus() : r_(u ?? k.afterOutsideRef)?.focus());
    }} />}</React.Fragment>;
}

function o_(e, t = {}) {
  let {
      enabled: n = true,
      event: r = `click`,
      toggle: i = true,
      ignoreMouse: a = false,
      stickIfOpen: o = true,
      touchOpenDelay: s = 0,
      reason: c = tg
    } = t,
    l = `rootStore` in e ? e.rootStore : e,
    u = l.context.dataRef,
    d = React.useRef(void 0),
    f = vg(),
    p = vh(),
    m = React.useMemo(() => {
      function e(e, t, n, r) {
        let i = lg(c, t, n);
        e && r === `touch` && s > 0 ? p.start(s, () => {
          l.setOpen(true, i);
        }) : l.setOpen(e, i);
      }
      function t(e, t, n) {
        let r = u.current.openEvent,
          a = l.select(`domReferenceElement`) !== t;
        return e && a || !e || !i ? true : r && o ? !n(r.type) : false;
      }
      return {
        onPointerDown(e) {
          d.current = Eh(e.pointerType, true) && Kre(e.nativeEvent) ? `virtual` : e.pointerType;
        },
        onMouseDown(n) {
          let i = d.current,
            o = n.nativeEvent,
            s = l.select(`open`);
          if (n.button !== 0 || r === `click` || Eh(i, true) && a) return;
          let c = t(s, n.currentTarget, e => e === `click` || e === `mousedown`),
            u = Gh(o);
          if (Zh(u)) {
            e(c, o, u, i);
            return;
          }
          let p = n.currentTarget;
          f.request(() => {
            e(c, o, p, i);
          });
        },
        onClick(n) {
          if (r === `mousedown-only`) return;
          let i = d.current;
          r === `mousedown` && i ? d.current = void 0 : Eh(i, true) && a || e(t(l.select(`open`), n.currentTarget, e => e === `click` || e === `mousedown` || e === `keydown` || e === `keyup`), n.nativeEvent, n.currentTarget, i);
        },
        onKeyDown() {
          d.current = void 0;
        }
      };
    }, [u, r, a, c, l, o, i, f, p, s]);
  return React.useMemo(() => n ? {
    reference: m
  } : fh, [n, m]);
}

function cse(e, t) {
  let n = null,
    r = null,
    i = false;
  return {
    contextElement: e || void 0,
    getBoundingClientRect() {
      let a = e?.getBoundingClientRect() || {
          width: 0,
          height: 0,
          x: 0,
          y: 0
        },
        o = t.axis === `x` || t.axis === `both`,
        s = t.axis === `y` || t.axis === `both`,
        c = [`mouseenter`, `mousemove`].includes(t.dataRef.current.openEvent?.type || ``) && t.pointerType !== `touch`,
        l = a.width,
        u = a.height,
        d = a.x,
        f = a.y;
      return n == null && t.x && o && (n = a.x - t.x), r == null && t.y && s && (r = a.y - t.y), d -= n || 0, f -= r || 0, l = 0, u = 0, !i || c ? (l = t.axis === `y` ? a.width : 0, u = t.axis === `x` ? a.height : 0, d = o && t.x != null ? t.x : d, f = s && t.y != null ? t.y : f) : i && !c && (u = t.axis === `x` ? a.height : u, l = t.axis === `y` ? a.width : l), i = true, {
        width: l,
        height: u,
        x: d,
        y: f,
        top: f,
        right: d + l,
        bottom: f + u,
        left: d
      };
    }
  };
}

function lse(e) {
  return e != null && e.clientX != null;
}

function use(e, t = {}) {
  let {
      enabled: n = true,
      axis: r = `both`
    } = t,
    i = `rootStore` in e ? e.rootStore : e,
    a = i.useState(`open`),
    o = i.useState(`floatingElement`),
    s = i.useState(`domReferenceElement`),
    c = i.context.dataRef,
    l = React.useRef(false),
    u = React.useRef(null),
    [d, f] = React.useState(),
    [p, m] = React.useState([]),
    h = mg(e => {
      i.set(`positionReference`, e);
    }),
    g = mg((e, t, n) => {
      l.current || (!c.current.openEvent || lse(c.current.openEvent)) && i.set(`positionReference`, cse(n ?? s, {
        x: e,
        y: t,
        axis: r,
        dataRef: c,
        pointerType: d
      }));
    }),
    _ = mg(e => {
      a ? u.current || (g(e.clientX, e.clientY, e.currentTarget), m([])) : g(e.clientX, e.clientY, e.currentTarget);
    }),
    v = Eh(d) ? o : a;
  React.useEffect(() => {
    if (!n) {
      h(s);
      return;
    }
    if (!v) return;
    function e() {
      u.current?.(), u.current = null;
    }
    let t = Ah(o);
    function r(t) {
      let n = Gh(t);
      Wh(o, n) ? e() : g(t.clientX, t.clientY);
    }
    return !c.current.openEvent || lse(c.current.openEvent) ? u.current = ug(t, `mousemove`, r) : h(s), e;
  }, [v, n, o, c, s, i, g, h, p]), React.useEffect(() => () => {
    i.set(`positionReference`, null);
  }, [i]), React.useEffect(() => {
    n && !o && (l.current = false);
  }, [n, o]), React.useEffect(() => {
    !n && a && (l.current = true);
  }, [n, a]);
  let y = React.useMemo(() => {
    function e(e) {
      f(e.pointerType);
    }
    return {
      onPointerDown: e,
      onPointerEnter: e,
      onMouseMove: _,
      onMouseEnter: _
    };
  }, [_]);
  return React.useMemo(() => n ? {
    reference: y,
    trigger: y
  } : {}, [n, y]);
}

function dse() {
  return false;
}

function fse(e) {
  return {
    escapeKey: typeof e == `boolean` ? e : e?.escapeKey ?? false,
    outsidePress: typeof e == `boolean` ? e : e?.outsidePress ?? true
  };
}

function s_(e, t = {}) {
  let {
      enabled: n = true,
      escapeKey: r = true,
      outsidePress: i = true,
      outsidePressEvent: a = `sloppy`,
      referencePress: o = dse,
      bubbles: s,
      externalTree: c
    } = t,
    l = `rootStore` in e ? e.rootStore : e,
    u = l.useState(`open`),
    d = l.useState(`floatingElement`),
    {
      dataRef: f,
      events: p
    } = l.context,
    m = n_(c),
    h = mg(typeof i == `function` ? i : () => false),
    g = typeof i == `function` ? h : i,
    _ = g !== false,
    v = mg(() => a),
    {
      escapeKey: y,
      outsidePress: b
    } = fse(s),
    x = React.useRef(false),
    S = React.useRef(false),
    C = React.useRef(false),
    w = React.useRef(false),
    T = React.useRef(false),
    E = React.useRef(``),
    D = React.useRef(null),
    O = vh(),
    k = vh(),
    A = mg(() => {
      k.clear(), f.current.insideReactTree = false;
    }),
    j = mg(e => {
      let t = f.current.floatingContext?.nodeId;
      return (m ? Ug(m.nodesRef.current, t) : []).some(t => t.context?.open && !t.context.dataRef.current[e]);
    }),
    M = mg(e => Die(e, l.select(`floatingElement`)) || Die(e, l.select(`domReferenceElement`))),
    N = mg(e => {
      o() && l.setOpen(false, lg(tg, e.nativeEvent));
    }),
    P = mg(e => {
      if (!u || !n || !r || e.key !== `Escape` || T.current || !y && j(`__escapeKeyBubbles`)) return;
      let t = lg(Bie, Gre(e) ? e.nativeEvent : e);
      l.setOpen(false, t), t.isCanceled || e.preventDefault(), !y && !t.isPropagationAllowed && e.stopPropagation();
    }),
    F = mg(() => {
      f.current.insideReactTree = true, k.start(0, A);
    }),
    I = mg(e => {
      if (!u || !n || e.button !== 0) return;
      let t = Gh(e.nativeEvent);
      Wh(l.select(`floatingElement`), t) && (x.current || (x.current = true, S.current = false));
    }),
    L = mg(e => {
      u && n && (e.defaultPrevented || e.nativeEvent.defaultPrevented) && x.current && (S.current = true);
    });
  React.useEffect(() => {
    function e(e) {
      e.open || (w.current = false);
    }
    return p.on(`openchange`, e), () => {
      p.off(`openchange`, e);
    };
  }, [p]), React.useEffect(() => {
    if (!u || !n) return u || (w.current = false), A;
    f.current.__escapeKeyBubbles = y, f.current.__outsidePressBubbles = b;
    let e = new _h(),
      t = new _h(),
      i = yg(d);
    function a() {
      e.clear(), T.current = true;
    }
    function o() {
      e.start(Ch ? 5 : 0, () => {
        T.current = false;
      });
    }
    function s() {
      C.current = true, t.start(0, () => {
        C.current = false;
      });
    }
    function c() {
      x.current = false, S.current = false;
    }
    function p() {
      let e = E.current,
        t = e === `pen` || !e ? `mouse` : e,
        n = v(),
        r = typeof n == `function` ? n() : n;
      return typeof r == `string` ? r : r[t];
    }
    function h(e) {
      let t = p();
      return t === `intentional` && e.type !== `click` || t === `sloppy` && e.type === `click`;
    }
    function k(e) {
      let t = f.current.floatingContext?.nodeId,
        n = m && Ug(m.nodesRef.current, t).some(t => Die(e, t.context?.elements.floating));
      return M(e) || n;
    }
    function N(e) {
      if (h(e)) {
        e.type !== `click` && !M(e) && (t.clear(), C.current = false), A();
        return;
      }
      if (f.current.insideReactTree) {
        A();
        return;
      }
      let n = Gh(e),
        r = `[${Wg(`inert`)}]`,
        i = Mh(n) ? n.getRootNode() : null,
        a = Array.from((Ph(i) ? i : yg(l.select(`floatingElement`))).querySelectorAll(r)),
        o = l.context.triggerElements;
      if (n && (o.hasElement(n) || o.hasMatchingElement(e => Wh(e, n)))) return;
      let s = Mh(n) ? n : null;
      for (; s && !Rh(s);) {
        let e = Vh(s);
        if (Rh(e) || !Mh(e)) break;
        s = e;
      }
      if (!(a.length && Mh(n) && !Oie(n) && !Wh(n, l.select(`floatingElement`)) && a.every(e => !Wh(s, e)))) {
        if (Nh(n) && !(`touches` in e)) {
          let t = Rh(n),
            r = zh(n),
            i = /auto|scroll/,
            a = t || i.test(r.overflowX),
            o = t || i.test(r.overflowY),
            s = a && n.clientWidth > 0 && n.scrollWidth > n.clientWidth,
            c = o && n.clientHeight > 0 && n.scrollHeight > n.clientHeight,
            l = r.direction === `rtl`,
            u = c && (l ? e.offsetX <= n.offsetWidth - n.clientWidth : e.offsetX > n.clientWidth),
            d = s && e.offsetY > n.clientHeight;
          if (u || d) return;
        }
        if (!k(e)) {
          if (p() === `intentional`) {
            if (e.detail !== 0 && !Th(e) && !w.current) return;
            if (C.current) {
              t.clear(), C.current = false;
              return;
            }
          }
          typeof g == `function` && !g(e) || j(`__outsidePressBubbles`) || (l.setOpen(false, lg(Lie, e)), A());
        }
      }
    }
    function F(e) {
      p() === `sloppy` && e.pointerType !== `touch` && l.select(`open`) && n && !M(e) && N(e);
    }
    function I(e) {
      if (p() !== `sloppy` || !l.select(`open`) || !n || M(e)) return;
      let t = e.touches[0];
      t && (D.current = {
        startTime: Date.now(),
        startX: t.clientX,
        startY: t.clientY,
        dismissOnTouchEnd: false,
        dismissOnMouseDown: true
      }, O.start(1e3, () => {
        D.current && (D.current.dismissOnTouchEnd = false, D.current.dismissOnMouseDown = false);
      }));
    }
    function L(e, t) {
      let n = Gh(e);
      if (!n) return;
      let r = ug(n, e.type, () => {
        t(e), r();
      });
    }
    function ee(e) {
      E.current = `touch`, L(e, I);
    }
    function te(e) {
      O.clear(), e.type === `pointerdown` && (e.button === 0 && (w.current = true), E.current = e.pointerType), (e.type !== `mousedown` || !D.current || D.current.dismissOnMouseDown) && L(e, e => {
        e.type === `pointerdown` ? F(e) : N(e);
      });
    }
    function R(e) {
      if (e.type === `pointercancel` && (w.current = false), !x.current) return;
      let n = S.current;
      c(), p() === `intentional` && (e.type === `pointercancel` ? n && s() : k(e) || (n ? s() : (typeof g != `function` || g(e)) && (t.clear(), C.current = true, A())));
    }
    function ne(e) {
      if (p() !== `sloppy` || !D.current || M(e)) return;
      let t = e.touches[0];
      if (!t) return;
      let n = Math.abs(t.clientX - D.current.startX),
        r = Math.abs(t.clientY - D.current.startY),
        i = Math.sqrt(n * n + r * r);
      i > 5 && (D.current.dismissOnTouchEnd = true), i > 10 && (N(e), O.clear(), D.current = null);
    }
    function re(e) {
      L(e, ne);
    }
    function ie(e) {
      p() === `sloppy` && D.current && !M(e) && (D.current.dismissOnTouchEnd && N(e), O.clear(), D.current = null);
    }
    function ae(e) {
      L(e, ie);
    }
    let oe = dg(r && dg(ug(i, `keydown`, P), ug(i, `compositionstart`, a), ug(i, `compositionend`, o)), _ && dg(ug(i, `click`, te, true), ug(i, `pointerdown`, te, true), ug(i, `pointerup`, R, true), ug(i, `pointercancel`, R, true), ug(i, `mousedown`, te, true), ug(i, `mouseup`, R, true), ug(i, `touchstart`, ee, {
      capture: true,
      passive: true
    }), ug(i, `touchmove`, re, {
      capture: true,
      passive: true
    }), ug(i, `touchend`, ae, {
      capture: true,
      passive: true
    })));
    return () => {
      oe(), e.clear(), t.clear(), c(), C.current = false, A();
    };
  }, [f, d, r, _, g, u, n, y, b, P, A, v, j, M, m, l, O]);
  let ee = React.useMemo(() => ({
      onKeyDown: P,
      onPointerDown: N,
      onClick: N
    }), [P, N]),
    te = React.useMemo(() => ({
      onKeyDown: P,
      onPointerDown: L,
      onMouseDown: L,
      onClickCapture: F,
      onMouseDownCapture(e) {
        F(), I(e);
      },
      onPointerDownCapture(e) {
        F(), I(e);
      },
      onMouseUpCapture: F,
      onTouchEndCapture: F,
      onTouchMoveCapture: F
    }), [P, F, I, L]);
  return React.useMemo(() => n ? {
    reference: ee,
    floating: te,
    trigger: ee
  } : {}, [n, ee, te]);
}

function pse(e, t, n) {
  let {
      reference: r,
      floating: i
    } = e,
    a = Mg(t),
    o = Ng(t),
    s = jg(o),
    c = kg(t),
    l = a === `y`,
    u = r.x + r.width / 2 - i.width / 2,
    d = r.y + r.height / 2 - i.height / 2,
    f = r[s] / 2 - i[s] / 2,
    p;
  switch (c) {
    case `top`:
      p = {
        x: u,
        y: r.y - i.height
      };
      break;
    case `bottom`:
      p = {
        x: u,
        y: r.y + r.height
      };
      break;
    case `right`:
      p = {
        x: r.x + r.width,
        y: d
      };
      break;
    case `left`:
      p = {
        x: r.x - i.width,
        y: d
      };
      break;
    default:
      p = {
        x: r.x,
        y: r.y
      };
  }
  let m = Ag(t);
  return m && (p[o] += f * (m === `end` ? 1 : -1) * (n && l ? -1 : 1)), p;
}

async function mse(e, t) {
  t === void 0 && (t = {});
  let {
      x: n,
      y: r,
      platform: i,
      rects: a,
      elements: o,
      strategy: s
    } = e,
    {
      boundary: c = `clippingAncestors`,
      rootBoundary: l = `viewport`,
      elementContext: u = `floating`,
      altBoundary: d = false,
      padding: f = 0
    } = Og(t, e),
    p = Eae(f),
    m = o[d ? u === `floating` ? `reference` : `floating` : u],
    h = Fg(await i.getClippingRect({
      element: (await (i.isElement == null ? void 0 : i.isElement(m))) ?? true ? m : m.contextElement || (await (i.getDocumentElement == null ? void 0 : i.getDocumentElement(o.floating))),
      boundary: c,
      rootBoundary: l,
      strategy: s
    })),
    g = u === `floating` ? {
      x: n,
      y: r,
      width: a.floating.width,
      height: a.floating.height
    } : a.reference,
    _ = await (i.getOffsetParent == null ? void 0 : i.getOffsetParent(o.floating)),
    v = (await (i.isElement == null ? void 0 : i.isElement(_))) && (await (i.getScale == null ? void 0 : i.getScale(_))) || {
      x: 1,
      y: 1
    },
    y = Fg(i.convertOffsetParentRelativeRectToViewportRelativeRect ? await i.convertOffsetParentRelativeRectToViewportRelativeRect({
      elements: o,
      rect: g,
      offsetParent: _,
      strategy: s
    }) : g);
  return {
    top: (h.top - y.top + p.top) / v.y,
    bottom: (y.bottom - h.bottom + p.bottom) / v.y,
    left: (h.left - y.left + p.left) / v.x,
    right: (y.right - h.right + p.right) / v.x
  };
}

var hse = 50;
var gse = async (e, t, n) => {
  let {
      placement: r = `bottom`,
      strategy: i = `absolute`,
      middleware: a = [],
      platform: o
    } = n,
    s = o.detectOverflow ? o : {
      ...o,
      detectOverflow: mse
    },
    c = await (o.isRTL == null ? void 0 : o.isRTL(t)),
    l = await o.getElementRects({
      reference: e,
      floating: t,
      strategy: i
    }),
    {
      x: u,
      y: d
    } = pse(l, r, c),
    f = r,
    p = 0,
    m = {};
  for (let n = 0; n < a.length; n++) {
    let h = a[n];
    if (!h) continue;
    let {
        name: g,
        fn: _
      } = h,
      {
        x: v,
        y,
        data: b,
        reset: x
      } = await _({
        x: u,
        y: d,
        initialPlacement: r,
        placement: f,
        strategy: i,
        middlewareData: m,
        rects: l,
        platform: s,
        elements: {
          reference: e,
          floating: t
        }
      });
    u = v ?? u, d = y ?? d, m[g] = {
      ...m[g],
      ...b
    }, x && p < hse && (p++, typeof x == `object` && (x.placement && (f = x.placement), x.rects && (l = x.rects === true ? await o.getElementRects({
      reference: e,
      floating: t,
      strategy: i
    }) : x.rects), {
      x: u,
      y: d
    } = pse(l, f, c)), n = -1);
  }
  return {
    x: u,
    y: d,
    placement: f,
    strategy: i,
    middlewareData: m
  };
};
var _se = e => ({
  name: `arrow`,
  options: e,
  async fn(t) {
    let {
        x: n,
        y: r,
        placement: i,
        rects: a,
        platform: o,
        elements: s,
        middlewareData: c
      } = t,
      {
        element: l,
        padding: u = 0
      } = Og(e, t) || {};
    if (l == null) return {};
    let d = Eae(u),
      f = {
        x: n,
        y: r
      },
      p = Ng(i),
      m = jg(p),
      h = await o.getDimensions(l),
      g = p === `y`,
      _ = g ? `top` : `left`,
      v = g ? `bottom` : `right`,
      y = g ? `clientHeight` : `clientWidth`,
      b = a.reference[m] + a.reference[p] - f[p] - a.floating[m],
      x = f[p] - a.reference[p],
      S = await (o.getOffsetParent == null ? void 0 : o.getOffsetParent(l)),
      C = S ? S[y] : 0;
    C && (await (o.isElement == null ? void 0 : o.isElement(S))) || (C = s.floating[y] || a.floating[m]);
    let w = b / 2 - x / 2,
      T = C / 2 - h[m] / 2 - 1,
      E = Cg(d[_], T),
      D = Cg(d[v], T),
      O = C - h[m] - D,
      k = C / 2 - h[m] / 2 + w,
      A = mae(E, k, O),
      j = !c.arrow && Ag(i) != null && k !== A && a.reference[m] / 2 - (k < E ? E : D) - h[m] / 2 < 0,
      M = j ? k < E ? k - E : k - O : 0;
    return {
      [p]: f[p] + M,
      data: {
        [p]: A,
        centerOffset: k - A - M,
        ...(j && {
          alignmentOffset: M
        })
      },
      reset: j
    };
  }
});
var vse = function (e) {
  return e === void 0 && (e = {}), {
    name: `flip`,
    options: e,
    async fn(t) {
      var n;
      let {
          placement: r,
          middlewareData: i,
          rects: a,
          initialPlacement: o,
          platform: s,
          elements: c
        } = t,
        {
          mainAxis: l = true,
          crossAxis: u = true,
          fallbackPlacements: d,
          fallbackStrategy: f = `bestFit`,
          fallbackAxisSideDirection: p = `none`,
          flipAlignment: m = true,
          ...h
        } = Og(e, t);
      if ((n = i.arrow) != null && n.alignmentOffset) return {};
      let g = kg(r),
        _ = Mg(o),
        v = kg(o) === o,
        y = await (s.isRTL == null ? void 0 : s.isRTL(c.floating)),
        b = d || (v || !m ? [Pg(o)] : _ae(o)),
        x = p !== `none`;
      !d && x && b.push(...wae(o, m, p, y));
      let S = [o, ...b],
        C = await s.detectOverflow(t, h),
        w = [],
        T = i.flip?.overflows || [];
      if (l && w.push(C[g]), u) {
        let e = gae(r, a, y);
        w.push(C[e[0]], C[e[1]]);
      }
      if (T = [...T, {
        placement: r,
        overflows: w
      }], !w.every(e => e <= 0)) {
        let e = (i.flip?.index || 0) + 1,
          t = S[e];
        if (t && (u !== `alignment` || _ === Mg(t) || T.every(e => Mg(e.placement) !== _ || e.overflows[0] > 0))) return {
          data: {
            index: e,
            overflows: T
          },
          reset: {
            placement: t
          }
        };
        let n = T.filter(e => e.overflows[0] <= 0).sort((e, t) => e.overflows[1] - t.overflows[1])[0]?.placement;
        if (!n) switch (f) {
          case `bestFit`:
            {
              let e = T.filter(e => {
                if (x) {
                  let t = Mg(e.placement);
                  return t === _ || t === `y`;
                }
                return true;
              }).map(e => [e.placement, e.overflows.filter(e => e > 0).reduce((e, t) => e + t, 0)]).sort((e, t) => e[1] - t[1])[0]?.[0];
              e && (n = e);
              break;
            }
          case `initialPlacement`:
            n = o;
        }
        if (r !== n) return {
          reset: {
            placement: n
          }
        };
      }
      return {};
    }
  };
};
function yse(e, t) {
  return {
    top: e.top - t.height,
    right: e.right - t.width,
    bottom: e.bottom - t.height,
    left: e.left - t.width
  };
}

function bse(e) {
  return fae.some(t => e[t] >= 0);
}

var xse = function (e) {
  return e === void 0 && (e = {}), {
    name: `hide`,
    options: e,
    async fn(t) {
      let {
          rects: n,
          platform: r
        } = t,
        {
          strategy: i = `referenceHidden`,
          ...a
        } = Og(e, t);
      switch (i) {
        case `referenceHidden`:
          {
            let e = yse(await r.detectOverflow(t, {
              ...a,
              elementContext: `reference`
            }), n.reference);
            return {
              data: {
                referenceHiddenOffsets: e,
                referenceHidden: bse(e)
              }
            };
          }
        case `escaped`:
          {
            let e = yse(await r.detectOverflow(t, {
              ...a,
              altBoundary: true
            }), n.floating);
            return {
              data: {
                escapedOffsets: e,
                escaped: bse(e)
              }
            };
          }
        default:
          return {};
      }
    }
  };
};
var Sse = new Set([`left`, `top`]);
async function Cse(e, t) {
  let {
      placement: n,
      platform: r,
      elements: i
    } = e,
    a = await (r.isRTL == null ? void 0 : r.isRTL(i.floating)),
    o = kg(n),
    s = Ag(n),
    c = Mg(n) === `y`,
    l = Sse.has(o) ? -1 : 1,
    u = a && c ? -1 : 1,
    d = Og(t, e),
    {
      mainAxis: f,
      crossAxis: p,
      alignmentAxis: m
    } = typeof d == `number` ? {
      mainAxis: d,
      crossAxis: 0,
      alignmentAxis: null
    } : {
      mainAxis: d.mainAxis || 0,
      crossAxis: d.crossAxis || 0,
      alignmentAxis: d.alignmentAxis
    };
  return s && typeof m == `number` && (p = s === `end` ? m * -1 : m), c ? {
    x: p * u,
    y: f * l
  } : {
    x: f * l,
    y: p * u
  };
}

var wse = function (e) {
  return e === void 0 && (e = 0), {
    name: `offset`,
    options: e,
    async fn(t) {
      var n;
      let {
          x: r,
          y: i,
          placement: a,
          middlewareData: o
        } = t,
        s = await Cse(t, e);
      return a === o.offset?.placement && (n = o.arrow) != null && n.alignmentOffset ? {} : {
        x: r + s.x,
        y: i + s.y,
        data: {
          ...s,
          placement: a
        }
      };
    }
  };
};
var Tse = function (e) {
  return e === void 0 && (e = {}), {
    name: `shift`,
    options: e,
    async fn(t) {
      let {
          x: n,
          y: r,
          placement: i,
          platform: a
        } = t,
        {
          mainAxis: o = true,
          crossAxis: s = false,
          limiter: c = {
            fn: e => {
              let {
                x: t,
                y: n
              } = e;
              return {
                x: t,
                y: n
              };
            }
          },
          ...l
        } = Og(e, t),
        u = {
          x: n,
          y: r
        },
        d = await a.detectOverflow(t, l),
        f = Mg(i),
        p = hae(f),
        m = u[p],
        h = u[f],
        g = (e, t) => mae(t + d[e === `y` ? `top` : `left`], t, t - d[e === `y` ? `bottom` : `right`]);
      o && (m = g(p, m)), s && (h = g(f, h));
      let _ = c.fn({
        ...t,
        [p]: m,
        [f]: h
      });
      return {
        ..._,
        data: {
          x: _.x - n,
          y: _.y - r,
          enabled: {
            [p]: o,
            [f]: s
          }
        }
      };
    }
  };
};
var Ese = function (e) {
  return e === void 0 && (e = {}), {
    options: e,
    fn(t) {
      let {
          x: n,
          y: r,
          placement: i,
          rects: a,
          middlewareData: o
        } = t,
        {
          offset: s = 0,
          mainAxis: c = true,
          crossAxis: l = true
        } = Og(e, t),
        u = {
          x: n,
          y: r
        },
        d = Mg(i),
        f = hae(d),
        p = u[f],
        m = u[d],
        h = Og(s, t),
        g = typeof h == `number` ? {
          mainAxis: h,
          crossAxis: 0
        } : {
          mainAxis: h.mainAxis ?? 0,
          crossAxis: h.crossAxis ?? 0
        };
      if (c) {
        let e = f === `y` ? `height` : `width`,
          t = a.reference[f] - a.floating[e] + g.mainAxis,
          n = a.reference[f] + a.reference[e] - g.mainAxis;
        p < t ? p = t : p > n && (p = n);
      }
      if (l) {
        let e = f === `y` ? `width` : `height`,
          t = Sse.has(kg(i)),
          n = a.reference[d] - a.floating[e] + (t && o.offset?.[d] || 0) + (t ? 0 : g.crossAxis),
          r = a.reference[d] + a.reference[e] + (t ? 0 : o.offset?.[d] || 0) - (t ? g.crossAxis : 0);
        m < n ? m = n : m > r && (m = r);
      }
      return {
        [f]: p,
        [d]: m
      };
    }
  };
};
var Dse = function (e) {
  return e === void 0 && (e = {}), {
    name: `size`,
    options: e,
    async fn(t) {
      let {
          placement: n,
          rects: r,
          platform: i,
          elements: a
        } = t,
        {
          apply: o = () => {},
          ...s
        } = Og(e, t),
        c = await i.detectOverflow(t, s),
        l = kg(n),
        u = Ag(n),
        d = Mg(n) === `y`,
        {
          width: f,
          height: p
        } = r.floating,
        m,
        h;
      l === `top` || l === `bottom` ? (m = l, h = u === ((await (i.isRTL == null ? void 0 : i.isRTL(a.floating))) ? `start` : `end`) ? `left` : `right`) : (h = l, m = u === `end` ? `top` : `bottom`);
      let g = p - c.top - c.bottom,
        _ = f - c.left - c.right,
        v = Cg(p - c[m], g),
        y = Cg(f - c[h], _),
        b = t.middlewareData.shift,
        x = !b,
        S = v,
        C = y;
      b != null && b.enabled.x && (C = _), b != null && b.enabled.y && (S = g), x && !u && (d ? C = f - 2 * wg(c.left, c.right) : S = p - 2 * wg(c.top, c.bottom)), await o({
        ...t,
        availableWidth: C,
        availableHeight: S
      });
      let w = await i.getDimensions(a.floating);
      return f !== w.width || p !== w.height ? {
        reset: {
          rects: true
        }
      } : {};
    }
  };
};
function Ose(e) {
  let t = zh(e),
    n = parseFloat(t.width) || 0,
    r = parseFloat(t.height) || 0,
    i = Nh(e),
    a = i ? e.offsetWidth : n,
    o = i ? e.offsetHeight : r,
    s = Tg(n) !== a || Tg(r) !== o;
  return s && (n = a, r = o), {
    width: n,
    height: r,
    $: s
  };
}

function kse(e) {
  return Mh(e) ? e : e.contextElement;
}

function c_(e) {
  let t = kse(e);
  if (!Nh(t)) return Dg(1);
  let n = t.getBoundingClientRect(),
    {
      width: r,
      height: i,
      $: a
    } = Ose(t),
    o = (a ? Tg(n.width) : n.width) / r,
    s = (a ? Tg(n.height) : n.height) / i;
  return o && Number.isFinite(o) || (o = 1), s && Number.isFinite(s) || (s = 1), {
    x: o,
    y: s
  };
}

var Ase = Dg(0);
function jse(e) {
  let t = Ah(e);
  return !nie() || !t.visualViewport ? Ase : {
    x: t.visualViewport.offsetLeft,
    y: t.visualViewport.offsetTop
  };
}

function Mse(e, t, n) {
  return t === void 0 && (t = false), !!n && t && n === Ah(e);
}

function l_(e, t, n, r) {
  t === void 0 && (t = false), n === void 0 && (n = false);
  let i = e.getBoundingClientRect(),
    a = kse(e),
    o = Dg(1);
  t && (r ? Mh(r) && (o = c_(r)) : o = c_(e));
  let s = Mse(a, n, r) ? jse(a) : Dg(0),
    c = (i.left + s.x) / o.x,
    l = (i.top + s.y) / o.y,
    u = i.width / o.x,
    d = i.height / o.y;
  if (a && r) {
    let e = Ah(a),
      t = Mh(r) ? Ah(r) : r,
      n = e,
      i = iie(n);
    for (; i && t !== n;) {
      let e = c_(i),
        t = i.getBoundingClientRect(),
        r = zh(i),
        a = t.left + (i.clientLeft + parseFloat(r.paddingLeft)) * e.x,
        o = t.top + (i.clientTop + parseFloat(r.paddingTop)) * e.y;
      c *= e.x, l *= e.y, u *= e.x, d *= e.y, c += a, l += o, n = Ah(i), i = iie(n);
    }
  }
  return Fg({
    width: u,
    height: d,
    x: c,
    y: l
  });
}

function u_(e, t) {
  let n = Bh(e).scrollLeft;
  return t ? t.left + n : l_(jh(e)).left + n;
}

function Nse(e, t) {
  let n = e.getBoundingClientRect();
  return {
    x: n.left + t.scrollLeft - u_(e, n),
    y: n.top + t.scrollTop
  };
}

function Pse(e) {
  let {
      elements: t,
      rect: n,
      offsetParent: r,
      strategy: i
    } = e,
    a = i === `fixed`,
    o = jh(r),
    s = t ? Ih(t.floating) : false;
  if (r === o || s && a) return n;
  let c = {
      scrollLeft: 0,
      scrollTop: 0
    },
    l = Dg(1),
    u = Dg(0),
    d = Nh(r);
  if ((d || !a) && ((kh(r) !== `body` || Fh(o)) && (c = Bh(r)), d)) {
    let e = l_(r);
    l = c_(r), u.x = e.x + r.clientLeft, u.y = e.y + r.clientTop;
  }
  let f = o && !d && !a ? Nse(o, c) : Dg(0);
  return {
    width: n.width * l.x,
    height: n.height * l.y,
    x: n.x * l.x - c.scrollLeft * l.x + u.x + f.x,
    y: n.y * l.y - c.scrollTop * l.y + u.y + f.y
  };
}

function Fse(e) {
  return e.getClientRects ? Array.from(e.getClientRects()) : [];
}

function Ise(e) {
  let t = Bh(e),
    n = e.ownerDocument.body,
    r = wg(e.scrollWidth, e.clientWidth, n.scrollWidth, n.clientWidth),
    i = wg(e.scrollHeight, e.clientHeight, n.scrollHeight, n.clientHeight),
    a = -t.scrollLeft + u_(e),
    o = -t.scrollTop;
  return zh(n).direction === `rtl` && (a += wg(e.clientWidth, n.clientWidth) - r), {
    width: r,
    height: i,
    x: a,
    y: o
  };
}

var Lse = 25;
function Rse(e, t, n) {
  n === void 0 && (n = `viewport`);
  let r = n === `layoutViewport`,
    i = Ah(e),
    a = jh(e),
    o = i.visualViewport,
    s = a.clientWidth,
    c = a.clientHeight,
    l = 0,
    u = 0;
  if (o) {
    let e = !nie() || t === `fixed`;
    r ? e || (l = -o.offsetLeft, u = -o.offsetTop) : (s = o.width, c = o.height, e && (l = o.offsetLeft, u = o.offsetTop));
  }
  if (u_(a) <= 0) {
    let e = a.ownerDocument,
      t = e.body,
      n = getComputedStyle(t),
      r = e.compatMode === `CSS1Compat` && parseFloat(n.marginLeft) + parseFloat(n.marginRight) || 0,
      i = Math.abs(a.clientWidth - t.clientWidth - r),
      o = getComputedStyle(a).scrollbarGutter === `stable both-edges` ? i / 2 : i;
    o <= Lse && (s -= o);
  }
  return {
    width: s,
    height: c,
    x: l,
    y: u
  };
}

function zse(e, t) {
  let n = l_(e, true, t === `fixed`),
    r = n.top + e.clientTop,
    i = n.left + e.clientLeft,
    a = c_(e);
  return {
    width: e.clientWidth * a.x,
    height: e.clientHeight * a.y,
    x: i * a.x,
    y: r * a.y
  };
}

function Bse(e, t, n) {
  let r;
  if (t === `viewport` || t === `layoutViewport`) r = Rse(e, n, t);else if (t === `document`) r = Ise(jh(e));else if (Mh(t)) r = zse(t, n);else {
    let n = jse(e);
    r = {
      x: t.x - n.x,
      y: t.y - n.y,
      width: t.width,
      height: t.height
    };
  }
  return Fg(r);
}

function Vse(e, t) {
  let n = t.get(e);
  if (n) return n;
  let r = Hh(e, [], false).filter(e => Mh(e) && kh(e) !== `body`),
    i = null,
    a = zh(e).position === `fixed`,
    o = a ? Vh(e) : e;
  for (; Mh(o) && !Rh(o);) {
    let e = zh(o),
      t = eie(o),
      n = i ? i.position : a ? `fixed` : ``;
    !t && (n === `fixed` || n === `absolute` && e.position === `static`) ? r = r.filter(e => e !== o) : i = e, o = Vh(o);
  }
  return t.set(e, r), r;
}

function Hse(e) {
  let {
      element: t,
      boundary: n,
      rootBoundary: r,
      strategy: i
    } = e,
    a = [...(n === `clippingAncestors` ? Ih(t) ? [] : Vse(t, this._c) : [].concat(n)), r],
    o = Bse(t, a[0], i),
    s = o.top,
    c = o.right,
    l = o.bottom,
    u = o.left;
  for (let e = 1; e < a.length; e++) {
    let n = Bse(t, a[e], i);
    s = wg(n.top, s), c = Cg(n.right, c), l = Cg(n.bottom, l), u = wg(n.left, u);
  }
  return {
    width: c - u,
    height: l - s,
    x: u,
    y: s
  };
}

function Use(e) {
  let {
    width: t,
    height: n
  } = Ose(e);
  return {
    width: t,
    height: n
  };
}

function Wse(e, t, n) {
  let r = Nh(t),
    i = jh(t),
    a = n === `fixed`,
    o = l_(e, true, a, t),
    s = {
      scrollLeft: 0,
      scrollTop: 0
    },
    c = Dg(0);
  if ((r || !a) && ((kh(t) !== `body` || Fh(i)) && (s = Bh(t)), r)) {
    let e = l_(t, true, a, t);
    c.x = e.x + t.clientLeft, c.y = e.y + t.clientTop;
  }
  !r && i && (c.x = u_(i));
  let l = i && !r && !a ? Nse(i, s) : Dg(0);
  return {
    x: o.left + s.scrollLeft - c.x - l.x,
    y: o.top + s.scrollTop - c.y - l.y,
    width: o.width,
    height: o.height
  };
}

function Gse(e) {
  return zh(e).position === `static`;
}

function Kse(e, t) {
  if (!Nh(e) || zh(e).position === `fixed`) return null;
  if (t) return t(e);
  let n = e.offsetParent;
  return jh(e) === n && (n = n.ownerDocument.body), n;
}

function qse(e, t) {
  let n = Ah(e);
  if (Ih(e)) return n;
  if (!Nh(e)) {
    let t = Vh(e);
    for (; t && !Rh(t);) {
      if (Mh(t) && !Gse(t)) return t;
      t = Vh(t);
    }
    return n;
  }
  let r = Kse(e, t);
  for (; r && Xre(r) && Gse(r);) r = Kse(r, t);
  return r && Rh(r) && Gse(r) && !eie(r) ? n : r || tie(e) || n;
}

var Jse = async function (e) {
  let t = this.getOffsetParent || qse,
    n = await (0, this.getDimensions)(e.floating);
  return {
    reference: Wse(e.reference, await t(e.floating), e.strategy),
    floating: {
      x: 0,
      y: 0,
      width: n.width,
      height: n.height
    }
  };
};
function Yse(e) {
  return zh(e).direction === `rtl`;
}

var Xse = {
  convertOffsetParentRelativeRectToViewportRelativeRect: Pse,
  getDocumentElement: jh,
  getClippingRect: Hse,
  getOffsetParent: qse,
  getElementRects: Jse,
  getClientRects: Fse,
  getDimensions: Use,
  getScale: c_,
  isElement: Mh,
  isRTL: Yse
};
function Zse(e, t) {
  return e.x === t.x && e.y === t.y && e.width === t.width && e.height === t.height;
}

function Qse(e, t, n) {
  let r = null,
    i,
    a = jh(e);
  function o() {
    var e;
    clearTimeout(i), (e = r) == null || e.disconnect(), r = null;
  }
  function s(n, c) {
    n === void 0 && (n = false), c === void 0 && (c = 1), o();
    let l = e.getBoundingClientRect(),
      {
        left: u,
        top: d,
        width: f,
        height: p
      } = l;
    if (n || t(), !f || !p) return;
    let m = Eg(d),
      h = Eg(a.clientWidth - (u + f)),
      g = Eg(a.clientHeight - (d + p)),
      _ = Eg(u),
      v = {
        rootMargin: -m + `px ` + -h + `px ` + -g + `px ` + -_ + `px`,
        threshold: wg(0, Cg(1, c)) || 1
      },
      y = true;
    function b(t) {
      let n = t[0].intersectionRatio;
      if (!Zse(l, e.getBoundingClientRect())) return s();
      if (n !== c) {
        if (!y) return s();
        n ? s(false, n) : i = setTimeout(() => {
          s(false, 1e-7);
        }, 1e3);
      }
      y = false;
    }
    try {
      r = new IntersectionObserver(b, {
        ...v,
        root: a.ownerDocument
      });
    } catch {
      r = new IntersectionObserver(b, v);
    }
    r.observe(e);
  }
  let c = Ah(e),
    l = () => s(n);
  return c.addEventListener(`resize`, l), s(true), () => {
    c.removeEventListener(`resize`, l), o();
  };
}

function $se(e, t, n, r) {
  r === void 0 && (r = {});
  let {
      ancestorScroll: i = true,
      ancestorResize: a = true,
      elementResize: o = typeof ResizeObserver == `function`,
      layoutShift: s = typeof IntersectionObserver == `function`,
      animationFrame: c = false
    } = r,
    l = kse(e),
    u = i || a ? [...(l ? Hh(l) : []), ...(t ? Hh(t) : [])] : [];
  u.forEach(e => {
    i && e.addEventListener(`scroll`, n), a && e.addEventListener(`resize`, n);
  });
  let d = l && s ? Qse(l, n, a) : null,
    f = -1,
    p = null;
  o && (p = new ResizeObserver(e => {
    let [r] = e;
    r && r.target === l && p && t && (p.unobserve(t), cancelAnimationFrame(f), f = requestAnimationFrame(() => {
      var e;
      (e = p) == null || e.observe(t);
    })), n();
  }), l && !c && p.observe(l), t && p.observe(t));
  let m,
    h = c ? l_(e) : null;
  c && g();
  function g() {
    let t = l_(e);
    h && !Zse(h, t) && n(), h = t, m = requestAnimationFrame(g);
  }
  return n(), () => {
    var e;
    u.forEach(e => {
      i && e.removeEventListener(`scroll`, n), a && e.removeEventListener(`resize`, n);
    }), d?.(), (e = p) == null || e.disconnect(), p = null, c && cancelAnimationFrame(m);
  };
}

var ece = wse;
var tce = Tse;
var nce = vse;
var rce = Dse;
var ice = xse;
var ace = _se;
var oce = Ese;
var sce = (e, t, n) => {
  let r = new Map(),
    i = n ?? {},
    a = {
      ...Xse,
      ...i.platform,
      _c: r
    };
  return gse(e, t, {
    ...i,
    platform: a
  });
};
var d_ = typeof document < `u` ? React.useLayoutEffect : function () {};
function f_(e, t) {
  if (e === t) return true;
  if (typeof e != typeof t) return false;
  if (typeof e == `function` && e.toString() === t.toString()) return true;
  let n, r, i;
  if (e && t && typeof e == `object`) {
    if (Array.isArray(e)) {
      if (n = e.length, n !== t.length) return false;
      for (r = n; r-- !== 0;) if (!f_(e[r], t[r])) return false;
      return true;
    }
    if (i = Object.keys(e), n = i.length, n !== Object.keys(t).length) return false;
    for (r = n; r-- !== 0;) if (!{}.hasOwnProperty.call(t, i[r])) return false;
    for (r = n; r-- !== 0;) {
      let n = i[r];
      if (!(n === `_owner` && e.$$typeof) && !f_(e[n], t[n])) return false;
    }
    return true;
  }
  return e !== e && t !== t;
}

function cce(e) {
  return typeof window > `u` ? 1 : (e.ownerDocument.defaultView || window).devicePixelRatio || 1;
}

function lce(e, t) {
  let n = cce(e);
  return Math.round(t * n) / n;
}

function uce(e) {
  let t = React.useRef(e);
  return d_(() => {
    t.current = e;
  }), t;
}

function dce(e) {
  e === void 0 && (e = {});
  let {
      placement: t = `bottom`,
      strategy: n = `absolute`,
      middleware: r = [],
      platform: i,
      elements: {
        reference: a,
        floating: o
      } = {},
      transform: s = true,
      whileElementsMounted: c,
      open: l
    } = e,
    [u, d] = React.useState({
      x: 0,
      y: 0,
      strategy: n,
      placement: t,
      middlewareData: {},
      isPositioned: false
    }),
    [f, p] = React.useState(r);
  f_(f, r) || p(r);
  let [m, h] = React.useState(null),
    [g, _] = React.useState(null),
    v = React.useCallback(e => {
      e !== S.current && (S.current = e, h(e));
    }, []),
    y = React.useCallback(e => {
      e !== C.current && (C.current = e, _(e));
    }, []),
    b = a || m,
    x = o || g,
    S = React.useRef(null),
    C = React.useRef(null),
    w = React.useRef(u),
    T = c != null,
    E = uce(c),
    D = uce(i),
    O = uce(l),
    k = React.useCallback(() => {
      if (!S.current || !C.current) return;
      let e = {
        placement: t,
        strategy: n,
        middleware: f
      };
      D.current && (e.platform = D.current), sce(S.current, C.current, e).then(e => {
        let t = {
          ...e,
          isPositioned: O.current !== false
        };
        A.current && !f_(w.current, t) && (w.current = t, Dh.flushSync(() => {
          d(t);
        }));
      });
    }, [f, t, n, D, O]);
  d_(() => {
    l === false && w.current.isPositioned && (w.current.isPositioned = false, d(e => ({
      ...e,
      isPositioned: false
    })));
  }, [l]);
  let A = React.useRef(false);
  d_(() => (A.current = true, () => {
    A.current = false;
  }), []), d_(() => {
    if (b && (S.current = b), x && (C.current = x), b && x) {
      if (E.current) return E.current(b, x, k);
      k();
    }
  }, [b, x, k, E, T]);
  let j = React.useMemo(() => ({
      reference: S,
      floating: C,
      setReference: v,
      setFloating: y
    }), [v, y]),
    M = React.useMemo(() => ({
      reference: b,
      floating: x
    }), [b, x]),
    N = React.useMemo(() => {
      let e = {
        position: n,
        left: 0,
        top: 0
      };
      if (!M.floating) return e;
      let t = lce(M.floating, u.x),
        r = lce(M.floating, u.y);
      return s ? {
        ...e,
        transform: `translate(` + t + `px, ` + r + `px)`,
        ...(cce(M.floating) >= 1.5 && {
          willChange: `transform`
        })
      } : {
        position: n,
        left: t,
        top: r
      };
    }, [n, s, M.floating, u.x, u.y]);
  return React.useMemo(() => ({
    ...u,
    update: k,
    refs: j,
    elements: M,
    floatingStyles: N
  }), [u, k, j, M, N]);
}

var fce = e => {
  function t(e) {
    return {}.hasOwnProperty.call(e, `current`);
  }
  return {
    name: `arrow`,
    options: e,
    fn(n) {
      let {
        element: r,
        padding: i
      } = typeof e == `function` ? e(n) : e;
      return r && t(r) ? r.current == null ? {} : ace({
        element: r.current,
        padding: i
      }).fn(n) : r ? ace({
        element: r,
        padding: i
      }).fn(n) : {};
    }
  };
};
var pce = (e, t) => {
  let n = ece(e);
  return {
    name: n.name,
    fn: n.fn,
    options: [e, t]
  };
};
var mce = (e, t) => {
  let n = tce(e);
  return {
    name: n.name,
    fn: n.fn,
    options: [e, t]
  };
};
var hce = (e, t) => ({
  fn: oce(e).fn,
  options: [e, t]
});
var gce = (e, t) => {
  let n = nce(e);
  return {
    name: n.name,
    fn: n.fn,
    options: [e, t]
  };
};
var _ce = (e, t) => {
  let n = rce(e);
  return {
    name: n.name,
    fn: n.fn,
    options: [e, t]
  };
};
var vce = (e, t) => {
  let n = ice(e);
  return {
    name: n.name,
    fn: n.fn,
    options: [e, t]
  };
};
var yce = (e, t) => {
  let n = fce(e);
  return {
    name: n.name,
    fn: n.fn,
    options: [e, t]
  };
};
var bce = class {
  attachedStores = [];
  attachedStoreValue = null;
  storeListeners = new Set();
  constructor(e, t, n = true) {
    this.fallbackStore = e, this.componentName = t, this.throwOnMissingTrigger = n;
  }
  get attachedStore() {
    return this.attachedStoreValue;
  }
  get store() {
    return this.attachedStoreValue ?? this.fallbackStore;
  }
  get serverStore() {
    return this.fallbackStore;
  }
  subscribeStore(e) {
    return this.storeListeners.add(e), () => {
      this.storeListeners.delete(e);
    };
  }
  attachStore(e) {
    return this.attachedStores.push(e), this.setActiveStore(e), () => {
      let t = this.attachedStores.lastIndexOf(e);
      t !== -1 && this.attachedStores.splice(t, 1), this.setActiveStore(this.attachedStores[this.attachedStores.length - 1] ?? null);
    };
  }
  setActiveStore(e) {
    this.attachedStoreValue !== e && (this.attachedStoreValue = e, this.storeListeners.forEach(e => {
      e();
    }));
  }
  openByTrigger(e) {
    let t = this.attachedStore;
    if (t === null) return;
    let n;
    if (e) {
      for (let t = this.attachedStores.length - 1; t >= 0 && !n; --t) n = this.attachedStores[t].context.triggerElements.getById(e);
      n ??= this.fallbackStore.context.triggerElements.getById(e);
    }
    if (e && !n && this.throwOnMissingTrigger) throw Error(mh(99, this.componentName, e, this.componentName));
    t.setOpen(true, lg(cg, void 0, n));
  }
  closePopup() {
    let e = this.attachedStore;
    e !== null && e.setOpen(false, lg(cg));
  }
};
var xce = createCommonJS(e => {
  var t = requireReact();
  function n(e, t) {
    return e === t && (e !== 0 || 1 / e == 1 / t) || e !== e && t !== t;
  }
  var r = typeof Object.is == `function` ? Object.is : n,
    i = t.useState,
    a = t.useEffect,
    o = t.useLayoutEffect,
    s = t.useDebugValue;
  function c(e, t) {
    var n = t(),
      r = i({
        inst: {
          value: n,
          getSnapshot: t
        }
      }),
      c = r[0].inst,
      u = r[1];
    return o(function () {
      c.value = n, c.getSnapshot = t, l(c) && u({
        inst: c
      });
    }, [e, n, t]), a(function () {
      return l(c) && u({
        inst: c
      }), e(function () {
        l(c) && u({
          inst: c
        });
      });
    }, [e]), s(n), n;
  }
  function l(e) {
    var t = e.getSnapshot;
    e = e.value;
    try {
      var n = t();
      return !r(e, n);
    } catch {
      return true;
    }
  }
  function u(e, t) {
    return t();
  }
  var d = typeof window > `u` || window.document === void 0 || window.document.createElement === void 0 ? u : c;
  e.useSyncExternalStore = t.useSyncExternalStore === void 0 ? d : t.useSyncExternalStore;
});
var Sce = createCommonJS((e, t) => {
  t.exports = xce();
});
var Cce = createCommonJS(e => {
  var t = requireReact(),
    n = Sce();
  function r(e, t) {
    return e === t && (e !== 0 || 1 / e == 1 / t) || e !== e && t !== t;
  }
  var i = typeof Object.is == `function` ? Object.is : r,
    a = n.useSyncExternalStore,
    o = t.useRef,
    s = t.useEffect,
    c = t.useMemo,
    l = t.useDebugValue;
  e.useSyncExternalStoreWithSelector = function (e, t, n, r, u) {
    var d = o(null);
    if (d.current === null) {
      var f = {
        hasValue: false,
        value: null
      };
      d.current = f;
    } else f = d.current;
    d = c(function () {
      function e(e) {
        if (!a) {
          if (a = true, o = e, e = r(e), u !== void 0 && f.hasValue) {
            var t = f.value;
            if (u(t, e)) return s = t;
          }
          return s = e;
        }
        if (t = s, i(o, e)) return t;
        var n = r(e);
        return u !== void 0 && u(t, n) ? (o = e, t) : (o = e, s = n);
      }
      var a = false,
        o,
        s,
        c = n === void 0 ? null : n;
      return [function () {
        return e(t());
      }, c === null ? void 0 : function () {
        return e(c());
      }];
    }, [t, n, r, u]);
    var p = a(e, d[0], d[1]);
    return s(function () {
      f.hasValue = true, f.value = p;
    }, [p]), l(p), p;
  };
});
var wce = createCommonJS((e, t) => {
  t.exports = Cce();
});
var p_ = Sce();
var Tce = wce();
var Ece = goe(19) ? kce : Ace;
function Dce(e, t, n, r, i) {
  return Ece(e, t, n, r, i);
}

function Oce(e, t, n, r, i) {
  let a = React.useCallback(() => t(e.getSnapshot(), n, r, i), [e, t, n, r, i]);
  return (0, p_.useSyncExternalStore)(e.subscribe, a, a);
}

kre({
  before(e) {
    e.syncIndex = 0, e.didInitialize || (e.syncTick = 1, e.syncHooks = [], e.didChangeStore = true, e.getSnapshot = () => {
      let t = false;
      for (let n = 0; n < e.syncHooks.length; n += 1) {
        let r = e.syncHooks[n],
          i = r.selector(r.store.state, r.a1, r.a2, r.a3);
        Object.is(r.value, i) || (t = true, r.value = i);
      }
      return t && (e.syncTick += 1), e.syncTick;
    });
  },
  after(e) {
    e.syncHooks.length > 0 && (e.didChangeStore && (e.didChangeStore = false, e.subscribe = t => {
      let n = new Set();
      for (let t of e.syncHooks) n.add(t.store);
      let r = [];
      for (let e of n) r.push(e.subscribe(t));
      return () => {
        for (let e of r) e();
      };
    }), (0, p_.useSyncExternalStore)(e.subscribe, e.getSnapshot, e.getSnapshot));
  }
});
function kce(e, t, n, r, i) {
  let a = Ore();
  if (!a) return Oce(e, t, n, r, i);
  let o = a.syncIndex;
  a.syncIndex += 1;
  let s;
  return a.didInitialize ? (s = a.syncHooks[o], s.store === e && s.selector === t && Object.is(s.a1, n) && Object.is(s.a2, r) && Object.is(s.a3, i) || (s.store !== e && (a.didChangeStore = true), s.store = e, s.selector = t, s.a1 = n, s.a2 = r, s.a3 = i, s.value = t(e.getSnapshot(), n, r, i))) : (s = {
    store: e,
    selector: t,
    a1: n,
    a2: r,
    a3: i,
    value: t(e.getSnapshot(), n, r, i)
  }, a.syncHooks.push(s)), s.value;
}

function Ace(e, t, n, r, i) {
  return (0, Tce.useSyncExternalStoreWithSelector)(e.subscribe, e.getSnapshot, e.getSnapshot, e => t(e, n, r, i));
}

var jce = class {
  static create(e) {
    return new this(e);
  }
  constructor(e) {
    this.state = e, this.listeners = new Set(), this.updateTick = 0;
  }
  subscribe = e => (this.listeners.add(e), () => {
    this.listeners.delete(e);
  });
  getSnapshot = () => this.state;
  setState(e) {
    if (this.state === e) return;
    this.state = e, this.updateTick += 1;
    let t = this.updateTick;
    for (let n of this.listeners) {
      if (t !== this.updateTick) return;
      n(e);
    }
  }
  update(e) {
    for (let t in e) if (!Object.is(this.state[t], e[t])) {
      this.setState({
        ...this.state,
        ...e
      });
      return;
    }
  }
  set(e, t) {
    Object.is(this.state[e], t) || this.setState({
      ...this.state,
      [e]: t
    });
  }
  notifyAll() {
    let e = {
      ...this.state
    };
    this.setState(e);
  }
  use(e, t, n, r) {
    return Dce(this, e, t, n, r);
  }
};
var m_ = class extends jce {
  constructor(e, t = {}, n) {
    super(e), this.context = t, this.selectors = n;
  }
  useSyncedValue(e, t) {
    React.useDebugValue(e);
    let n = this;
    ph(() => {
      n.state[e] !== t && n.set(e, t);
    }, [n, e, t]);
  }
  useSyncedValueWithCleanup(e, t) {
    let n = this;
    ph(() => (n.state[e] !== t && n.set(e, t), () => {
      n.set(e, void 0);
    }), [n, e, t]);
  }
  useSyncedValues(e) {
    let t = this;
    ph(() => {
      t.update(e);
    }, [t, ...Object.values(e)]);
  }
  useControlledProp(e, t) {
    React.useDebugValue(e);
    let n = this,
      r = t !== void 0;
    ph(() => {
      r && !Object.is(n.state[e], t) && n.setState({
        ...n.state,
        [e]: t
      });
    }, [n, e, t, r]);
  }
  select(e, t, n, r) {
    return (0, this.selectors[e])(this.state, t, n, r);
  }
  useState(e, t, n, r) {
    return React.useDebugValue(e), Dce(this, this.selectors[e], t, n, r);
  }
  useContextCallback(e, t) {
    React.useDebugValue(e);
    let n = mg(t ?? uh);
    this.context[e] = n;
  }
  useStateSetter(e) {
    let t = React.useRef(void 0);
    return t.current === void 0 && (t.current = t => {
      this.set(e, t);
    }), t.current;
  }
  observe(e, t) {
    let n;
    n = typeof e == `function` ? e : this.selectors[e];
    let r = n(this.state);
    return t(r, r, this), this.subscribe(e => {
      let i = n(e);
      if (!Object.is(r, i)) {
        let e = r;
        r = i, t(i, e, this);
      }
    });
  }
};
var Mce = {
  open: e => e.open,
  transitionStatus: e => e.transitionStatus,
  domReferenceElement: e => e.domReferenceElement,
  referenceElement: e => e.positionReference ?? e.referenceElement,
  floatingElement: e => e.floatingElement,
  floatingId: e => e.floatingId
};
var Nce = class extends m_ {
  constructor(e) {
    let {
      syncOnly: t,
      nested: n,
      onOpenChange: r,
      triggerElements: i,
      ...a
    } = e;
    super({
      ...a,
      positionReference: a.referenceElement,
      domReferenceElement: a.referenceElement
    }, {
      onOpenChange: r,
      dataRef: {
        current: {}
      },
      events: Joe(),
      nested: n,
      triggerElements: i
    }, Mce), this.syncOnly = t;
  }
  syncOpenEvent = (e, t) => {
    (!e || !this.state.open || t != null && qre(t)) && (this.context.dataRef.current.openEvent = e ? t : void 0);
  };
  dispatchOpenChange = (e, t) => {
    this.syncOpenEvent(e, t.event);
    let n = {
      open: e,
      reason: t.reason,
      nativeEvent: t.event,
      nested: this.context.nested,
      triggerElement: t.trigger
    };
    this.context.events.emit(`openchange`, n);
  };
  setOpen = (e, t) => {
    this.syncOnly || this.dispatchOpenChange(e, t), this.context.onOpenChange?.(e, t);
  };
};
function Pce(e) {
  let {
      popupStore: t,
      treatPopupAsFloatingElement: n = false,
      floatingRootContext: r,
      floatingId: i,
      nested: a,
      onOpenChange: o
    } = e,
    s = t.useState(`open`),
    c = t.useState(`activeTriggerElement`),
    l = t.useState(n ? `popupElement` : `positionerElement`),
    u = t.context.triggerElements,
    d = o,
    f = React.useRef(null);
  r === void 0 && f.current === null && (f.current = new Nce({
    open: s,
    transitionStatus: void 0,
    referenceElement: c,
    floatingElement: l,
    triggerElements: u,
    onOpenChange: d,
    floatingId: i,
    syncOnly: true,
    nested: a
  }));
  let p = r ?? f.current;
  return t.useSyncedValue(`floatingId`, i), ph(() => {
    let e = {
      open: s,
      floatingId: i,
      referenceElement: c,
      floatingElement: l
    };
    Mh(c) && (e.domReferenceElement = c), p.state.positionReference === p.state.referenceElement && (e.positionReference = c), p.update(e);
  }, [s, i, c, l, p]), p.context.onOpenChange = d, p.context.nested = a, p;
}

function h_(e, t = false, n = false, r = false) {
  let [i, a] = React.useState(e && t ? `idle` : void 0),
    [o, s] = React.useState(e && !r);
  return e && !o && (s(true), a(`starting`)), !e && o && i !== `ending` && !n && a(`ending`), !e && !o && i === `ending` && a(void 0), ph(() => {
    if (!e && o && i !== `ending` && n) {
      let e = _g.request(() => {
        a(`ending`);
      });
      return () => {
        _g.cancel(e);
      };
    }
  }, [e, o, i, n]), ph(() => {
    if (!e || t) return;
    let n = _g.request(() => {
      a(void 0);
    });
    return () => {
      _g.cancel(n);
    };
  }, [t, e]), ph(() => {
    if (!e || !t) return;
    e && o && i !== `idle` && a(`starting`);
    let n = _g.request(() => {
      a(`idle`);
    });
    return () => {
      _g.cancel(n);
    };
  }, [t, e, o, i]), {
    mounted: o,
    setMounted: s,
    transitionStatus: i
  };
}

var g_ = null;
function Fce(e) {
  if (!g_) {
    let e = [];
    g_ = e, queueMicrotask(() => {
      g_ = null, Dh.flushSync(() => {
        for (let t of e) t();
      });
    });
  }
  g_.push(e);
}

function __(e, t = false, n = false) {
  let r = vg();
  return mg((i, a = null) => {
    r.cancel();
    let o = r_(e);
    if (o == null) return;
    let s = o,
      c = () => {
        n ? Fce(() => {
          a?.aborted || i();
        }) : Dh.flushSync(i);
      };
    if (typeof s.getAnimations != `function` || globalThis.BASE_UI_ANIMATIONS_DISABLED) {
      i();
      return;
    }
    function l() {
      Promise.all(s.getAnimations().map(e => e.finished)).then(() => {
        a?.aborted || c();
      }, () => {
        a?.aborted || (s.getAnimations().some(e => e.pending || e.playState !== `finished`) ? l() : c());
      });
    }
    if (t) {
      let e = die;
      if (!s.hasAttribute(e)) {
        r.request(l);
        return;
      }
      let t = new MutationObserver(() => {
        s.hasAttribute(e) || (t.disconnect(), l());
      });
      t.observe(s, {
        attributes: true,
        attributeFilter: [e]
      }), a?.addEventListener(`abort`, () => t.disconnect(), {
        once: true
      });
    } else r.request(l);
  });
}

function v_(e) {
  let {
      enabled: t = true,
      open: n,
      ref: r,
      batch: i = false,
      onComplete: a
    } = e,
    o = mg(a),
    s = __(r, n, i);
  React.useEffect(() => {
    if (!t) return;
    let e = new AbortController();
    return s(o, e.signal), () => {
      e.abort();
    };
  }, [t, n, o, s]);
}

var y_ = {
  tabIndex: -1,
  [aie]: ``
};
function Ice(e) {
  return t => t !== `touch` || e.current;
}

function Lce(e, t = false) {
  let n = Jg(),
    r = t_() != null,
    i = ch(() => e(n, r)).current;
  return Pce({
    popupStore: i,
    treatPopupAsFloatingElement: t,
    floatingRootContext: i.state.floatingRootContext,
    floatingId: n,
    nested: r,
    onOpenChange: i.setOpen
  }), i;
}

function FloatingHandle({
  handle: e,
  store: t
}) {
  return ph(() => e.attachStore(t), [e, t]), null;
}

function Rce(e) {
  let t = e.context.triggerElements.size;
  e.select(`open`) && e.state.triggerCount !== t && e.set(`triggerCount`, t);
}

function zce(e, t) {
  let n = React.useRef(null);
  return mg(r => {
    let i = n.current;
    if (i !== null) {
      if (i.element === r && i.store === t && i.id === e) return;
      n.current = null;
      let a = i.store;
      a.context.triggerElements.getById(i.id) === i.element && (a.context.triggerElements.delete(i.id), Rce(a));
    }
    r !== null && e !== void 0 && (n.current = {
      store: t,
      id: e,
      element: r
    }, t.context.triggerElements.add(e, r), Rce(t));
  });
}

function x_(e, t, n, r = false) {
  let i = e.preventUnmountingOnClose;
  t ? i = false : r && (i = true);
  let a = n?.id ?? null,
    o = e.activeTriggerId,
    s = e.activeTriggerElement;
  return (a || t) && (o = a, s = n ?? null), {
    open: t,
    preventUnmountingOnClose: i,
    activeTriggerId: o,
    activeTriggerElement: s
  };
}

function Bce(e) {
  let t = false;
  return e.preventUnmountOnClose = () => {
    t = true;
  }, () => t;
}

function Vce(e, t, n, r = {}) {
  let i = n.reason,
    a = i === ng,
    o = t && i === `trigger-focus`,
    s = !t && (i === `trigger-press` || i === `escape-key`),
    c = Bce(n);
  if (e.context.onOpenChange?.(t, n), n.isCanceled) return;
  r.onBeforeDispatch?.(), e.state.floatingRootContext.dispatchOpenChange(t, n);
  let l = () => {
    let i = x_(e.state, t, n.trigger, c()),
      l = {
        ...r.extraState,
        ...i
      };
    o ? l.instantType = `focus` : s ? l.instantType = `dismiss` : a && (l.instantType = void 0), e.update(l);
  };
  a ? Dh.flushSync(l) : l();
}

function Hce(e, t, n, r) {
  let i = n.useState(`isMountedByTrigger`, e),
    a = zce(e, n),
    o = mg(t => {
      let i = n.select(`open`),
        a = n.select(`activeTriggerId`);
      if (a === e) {
        let e = {
          activeTriggerElement: t,
          ...(i ? r : null)
        };
        n.update(e);
      } else if (a == null && i) {
        let i = {
          activeTriggerId: e ?? null,
          activeTriggerElement: t,
          ...r
        };
        n.update(i);
      }
    }),
    s = mg(e => {
      a(e), e && o(e);
    });
  return ph(() => (s(t.current), () => s(null)), [s, t, n, e]), ph(() => {
    if (i) {
      let e = {
        activeTriggerElement: t.current,
        ...r
      };
      n.update(e);
    }
  }, [i, n, t, ...Object.values(r)]), {
    registerTrigger: s,
    isMountedByThisTrigger: i
  };
}

function S_(e, t = {}) {
  let {
      closeOnActiveTriggerUnmount: n = false
    } = t,
    r = React.useRef(null),
    i = e.useState(`open`);
  ph(() => {
    if (!i) {
      r.current = null, e.state.triggerCount !== 0 && e.set(`triggerCount`, 0);
      return;
    }
    let t = e.context.triggerElements.size,
      a = {};
    e.state.triggerCount !== t && (a.triggerCount = t);
    let o = e.select(`activeTriggerId`),
      s = null;
    if (o) {
      let t = e.context.triggerElements.getById(o);
      if (t) r.current = o, t !== e.state.activeTriggerElement && (a.activeTriggerElement = t);else {
        for (let [t, n] of e.context.triggerElements.entries()) if (n === e.state.activeTriggerElement) {
          a.activeTriggerId = t, a.activeTriggerElement = n, r.current = t;
          break;
        }
        a.activeTriggerId === void 0 && (r.current === o ? s = o : r.current = null);
      }
    } else r.current = null;
    if (!s && !o && t === 1) {
      let t = e.context.triggerElements.entries().next();
      if (!t.done) {
        let [e, n] = t.value;
        a.activeTriggerId = e, a.activeTriggerElement = n, r.current = e;
      }
    }
    (a.triggerCount !== void 0 || a.activeTriggerId !== void 0 || a.activeTriggerElement !== void 0) && e.update(a), s && n && queueMicrotask(() => {
      if (e.select(`open`) && e.select(`activeTriggerId`) === s && !e.context.triggerElements.getById(s)) {
        let t = lg(eg);
        e.setOpen(false, t), t.isCanceled || e.update({
          activeTriggerId: null,
          activeTriggerElement: null
        });
      }
    });
  }, [i, e, e.useState(`triggerCount`), e.useState(`activeTriggerId`), e.useState(`activeTriggerElement`), n]);
}

function C_(e, t, n, r) {
  let {
      mounted: i,
      setMounted: a,
      transitionStatus: o
    } = h_(e, false, false, r),
    s = t.useState(`preventUnmountingOnClose`),
    c = !e && s;
  t.useSyncedValues({
    mounted: i,
    transitionStatus: o,
    preventUnmountingOnClose: c
  });
  let l = mg(() => {
    a(false), t.update({
      activeTriggerId: null,
      activeTriggerElement: null,
      mounted: false,
      preventUnmountingOnClose: false
    }), n?.(), t.context.onOpenChangeComplete?.(false);
  });
  return v_({
    enabled: i && !e && !c,
    open: e,
    ref: t.context.popupRef,
    onComplete() {
      e || l();
    }
  }), {
    forceUnmount: l,
    transitionStatus: o
  };
}

function w_(e, t) {
  e.useSyncedValues(t), ph(() => () => {
    e.update({
      activeTriggerProps: fh,
      inactiveTriggerProps: fh,
      popupProps: fh
    });
  }, [e]);
}

function Uce(e, t) {
  ph(() => {
    !t && e.state.openMethod !== null && e.set(`openMethod`, null);
  }, [t, e]), ph(() => () => {
    e.state.openMethod !== null && e.set(`openMethod`, null);
  }, [e]);
}

var T_ = class {
  constructor() {
    this.idMap = new Map();
  }
  add(e, t) {
    this.idMap.set(e, t);
  }
  delete(e) {
    this.idMap.delete(e);
  }
  hasElement(e) {
    for (let t of this.idMap.values()) if (t === e) return true;
    return false;
  }
  hasMatchingElement(e) {
    for (let t of this.idMap.values()) if (e(t)) return true;
    return false;
  }
  getById(e) {
    return this.idMap.get(e);
  }
  entries() {
    return this.idMap.entries();
  }
  elements() {
    return this.idMap.values();
  }
  get size() {
    return this.idMap.size;
  }
};
function E_(e, t, n = false) {
  return {
    open: false,
    openProp: void 0,
    mounted: false,
    transitionStatus: void 0,
    floatingRootContext: new Nce({
      open: false,
      transitionStatus: void 0,
      floatingElement: null,
      referenceElement: null,
      triggerElements: e,
      floatingId: t,
      syncOnly: true,
      nested: n,
      onOpenChange: void 0
    }),
    floatingId: t,
    triggerCount: 0,
    preventUnmountingOnClose: false,
    payload: void 0,
    activeTriggerId: null,
    activeTriggerElement: null,
    triggerIdProp: void 0,
    popupElement: null,
    positionerElement: null,
    activeTriggerProps: fh,
    inactiveTriggerProps: fh,
    popupProps: fh
  };
}

var D_ = e => e.triggerIdProp ?? e.activeTriggerId;
var Wce = e => e.openProp ?? e.open;
var Gce = e => (e.popupElement?.id ?? e.floatingId) || void 0;
function Kce(e, t) {
  return t !== void 0 && Wce(e) && D_(e) === t;
}

function qce(e, t) {
  return Kce(e, t) ? true : t !== void 0 && Wce(e) && D_(e) == null && e.triggerCount === 1;
}

var O_ = {
  open: Wce,
  mounted: e => e.mounted,
  transitionStatus: e => e.transitionStatus,
  floatingRootContext: e => e.floatingRootContext,
  triggerCount: e => e.triggerCount,
  preventUnmountingOnClose: e => e.preventUnmountingOnClose,
  payload: e => e.payload,
  activeTriggerId: D_,
  activeTriggerElement: e => e.mounted ? e.activeTriggerElement : null,
  popupId: Gce,
  isTriggerActive: (e, t) => t !== void 0 && D_(e) === t,
  isOpenedByTrigger: (e, t) => Kce(e, t),
  isMountedByTrigger: (e, t) => t !== void 0 && D_(e) === t && e.mounted,
  triggerProps: (e, t) => t ? e.activeTriggerProps : e.inactiveTriggerProps,
  triggerPopupId: (e, t) => qce(e, t) ? Gce(e) : void 0,
  popupProps: e => e.popupProps,
  popupElement: e => e.popupElement,
  positionerElement: e => e.positionerElement
};
function Jce(e) {
  let t = React.useCallback(t => e === void 0 ? uh : e.subscribeStore(t), [e]),
    n = React.useCallback(() => e === void 0 ? void 0 : e.store, [e]);
  return (0, p_.useSyncExternalStore)(t, n, () => e?.serverStore);
}

function Yce(e) {
  let {
      open: t = false,
      onOpenChange: n,
      elements: r = {}
    } = e,
    i = Jg(),
    a = t_() != null,
    o = ch(() => new Nce({
      open: t,
      transitionStatus: void 0,
      onOpenChange: n,
      referenceElement: r.reference ?? null,
      floatingElement: r.floating ?? null,
      triggerElements: new T_(),
      floatingId: i,
      syncOnly: false,
      nested: a
    })).current;
  return ph(() => {
    let e = {
      open: t,
      floatingId: i
    };
    r.reference !== void 0 && (e.referenceElement = r.reference, e.domReferenceElement = Mh(r.reference) ? r.reference : null), r.floating !== void 0 && (e.floatingElement = r.floating), o.update(e);
  }, [t, i, r.reference, r.floating, o]), o.context.onOpenChange = n, o.context.nested = a, o;
}

function Xce(e) {
  return Zce(e, e.rootContext);
}

function Zce(e, t) {
  let {
      nodeId: n,
      externalTree: r
    } = e,
    i = t.useState(`referenceElement`),
    a = t.useState(`floatingElement`),
    o = t.useState(`domReferenceElement`),
    s = t.useState(`open`),
    c = t.useState(`floatingId`),
    [l, u] = React.useState(null),
    [d, f] = React.useState(void 0),
    [p, m] = React.useState(void 0),
    h = React.useRef(null),
    g = n_(r),
    _ = React.useMemo(() => ({
      reference: i,
      floating: a,
      domReference: o
    }), [i, a, o]),
    v = dce({
      ...e,
      elements: {
        ..._,
        ...(l && {
          reference: l
        })
      }
    }),
    y = Mh(d) ? d : null,
    b = p === void 0 ? t.state.floatingElement : p;
  t.useSyncedValue(`referenceElement`, d ?? null), t.useSyncedValue(`domReferenceElement`, d === void 0 ? o : y), t.useSyncedValue(`floatingElement`, b);
  let x = React.useCallback(e => {
      let t = Mh(e) ? {
        getBoundingClientRect: () => e.getBoundingClientRect(),
        getClientRects: () => e.getClientRects(),
        contextElement: e
      } : e;
      u(t), v.refs.setReference(t);
    }, [v.refs]),
    S = React.useCallback(e => {
      (Mh(e) || e === null) && (h.current = e, f(e)), (Mh(v.refs.reference.current) || v.refs.reference.current === null || e !== null && !Mh(e)) && v.refs.setReference(e);
    }, [v.refs, f]),
    C = React.useCallback(e => {
      m(e), v.refs.setFloating(e);
    }, [v.refs]),
    w = React.useMemo(() => ({
      ...v.refs,
      setReference: S,
      setFloating: C,
      setPositionReference: x,
      domReference: h
    }), [v.refs, S, C, x]),
    T = React.useMemo(() => ({
      ...v.elements,
      domReference: o
    }), [v.elements, o]),
    E = React.useMemo(() => ({
      ...v,
      dataRef: t.context.dataRef,
      open: s,
      onOpenChange: t.setOpen,
      events: t.context.events,
      floatingId: c,
      refs: w,
      elements: T,
      nodeId: n,
      rootStore: t
    }), [v, w, T, n, t, s, c]);
  return ph(() => {
    o && (h.current = o);
  }, [o]), ph(() => {
    t.context.dataRef.current.floatingContext = E;
    let e = g?.nodesRef.current.find(e => e.id === n);
    e && (e.context = E);
  }), React.useMemo(() => ({
    ...v,
    context: E,
    refs: w,
    elements: T,
    rootStore: t
  }), [v, w, T, E, t]);
}

var Qce = Bre && Ch;
function $ce(e, t = {}) {
  let {
      enabled: n = true,
      delay: r
    } = t,
    i = `rootStore` in e ? e.rootStore : e,
    {
      events: a,
      dataRef: o
    } = i.context,
    s = React.useRef(false),
    c = React.useRef(null),
    l = React.useRef(true),
    u = vh();
  React.useEffect(() => {
    let e = i.select(`domReferenceElement`);
    if (!n) return;
    let t = Ah(e);
    function r() {
      let e = i.select(`domReferenceElement`);
      !i.select(`open`) && Nh(e) && e === Uh(yg(e)) && (s.current = true, c.current = e);
    }
    function a() {
      l.current = true;
    }
    function o() {
      l.current = false;
    }
    return dg(ug(t, `blur`, r), Qce && ug(t, `keydown`, a, true), Qce && ug(t, `pointerdown`, o, true));
  }, [i, n]), React.useEffect(() => {
    if (!n) return;
    function e(e) {
      if (e.reason === `trigger-press` || e.reason === `escape-key`) {
        let e = i.select(`domReferenceElement`);
        Mh(e) && (c.current = e, s.current = true);
      }
    }
    return a.on(`openchange`, e), () => {
      a.off(`openchange`, e);
    };
  }, [a, n, i]);
  let d = React.useMemo(() => {
    function e() {
      s.current = false, c.current = null;
    }
    return {
      onMouseLeave() {
        e();
      },
      onFocus(t) {
        let n = t.currentTarget;
        if (s.current) {
          if (c.current === n) return;
          e();
        }
        let a = Gh(t.nativeEvent);
        if (Mh(a)) {
          if (Qce && !t.relatedTarget) {
            if (!l.current && !Zh(a)) return;
          } else if (!jie(a)) return;
        }
        let o = Xh(t.relatedTarget, i.context.triggerElements),
          {
            nativeEvent: d,
            currentTarget: f
          } = t,
          p = typeof r == `function` ? r() : r;
        i.select(`open`) && o || p === 0 || p === void 0 ? i.setOpen(true, lg(Iie, d, f)) : u.start(p, () => {
          s.current || i.setOpen(true, lg(Iie, d, f));
        });
      },
      onBlur(t) {
        e();
        let n = t.relatedTarget,
          r = t.nativeEvent,
          a = Mh(n) && n.hasAttribute(Wg(`focus-guard`)) && n.getAttribute(`data-type`) === `outside`;
        u.start(0, () => {
          let e = i.select(`domReferenceElement`),
            t = Uh(yg(e));
          !n && t === e || Wh(o.current.floatingContext?.refs.floating.current, t) || Wh(e, t) || a || Xh(n ?? t, i.context.triggerElements) || i.setOpen(false, lg(Iie, r));
        });
      }
    };
  }, [o, r, i, u]);
  return React.useMemo(() => n ? {
    reference: d,
    trigger: d
  } : {}, [n, d]);
}

var ele = class e {
  constructor() {
    this.pointerType = void 0, this.interactedInside = false, this.handler = void 0, this.blockMouseMove = true, this.performedPointerEventsMutation = false, this.pointerEventsScopeElement = null, this.pointerEventsReferenceElement = null, this.pointerEventsFloatingElement = null, this.restTimeoutPending = false, this.openChangeTimeout = new _h(), this.restTimeout = new _h(), this.handleCloseOptions = void 0;
  }
  static create() {
    return new e();
  }
  dispose = () => {
    this.openChangeTimeout.clear(), this.restTimeout.clear();
  };
  disposeEffect = () => this.dispose;
};
var k_ = new WeakMap();
function A_(e) {
  if (!e.performedPointerEventsMutation) return;
  let t = e.pointerEventsScopeElement;
  t && k_.get(t) === e && (e.pointerEventsScopeElement?.style.removeProperty(`pointer-events`), e.pointerEventsReferenceElement?.style.removeProperty(`pointer-events`), e.pointerEventsFloatingElement?.style.removeProperty(`pointer-events`), k_.delete(t)), e.performedPointerEventsMutation = false, e.pointerEventsScopeElement = null, e.pointerEventsReferenceElement = null, e.pointerEventsFloatingElement = null;
}

function tle(e, t) {
  let {
      scopeElement: n,
      referenceElement: r,
      floatingElement: i
    } = t,
    a = k_.get(n);
  a && a !== e && A_(a), A_(e), e.performedPointerEventsMutation = true, e.pointerEventsScopeElement = n, e.pointerEventsReferenceElement = r, e.pointerEventsFloatingElement = i, k_.set(n, e), n.style.pointerEvents = `none`, r.style.pointerEvents = `auto`, i.style.pointerEvents = `auto`;
}

function nle(e) {
  let t = e.context.dataRef.current,
    n = ch(() => t.hoverInteractionState ?? ele.create()).current;
  return t.hoverInteractionState ||= n, Pre(t.hoverInteractionState.disposeEffect), t.hoverInteractionState;
}

function rle(e, t = {}) {
  let {
      enabled: n = true,
      closeDelay: r = 0,
      nodeId: i
    } = t,
    a = `rootStore` in e ? e.rootStore : e,
    o = a.useState(`open`),
    s = a.useState(`floatingElement`),
    c = a.useState(`domReferenceElement`),
    {
      dataRef: l
    } = a.context,
    u = n_(),
    d = t_(),
    f = nle(a),
    p = vh(),
    m = mg(() => Pie(l.current.openEvent?.type, f.interactedInside)),
    h = mg(() => Fie(l.current.openEvent?.type)),
    g = mg(() => {
      A_(f);
    });
  ph(() => {
    o || (f.pointerType = void 0, f.restTimeoutPending = false, f.interactedInside = false, g());
  }, [o, f, g]), React.useEffect(() => g, [g]), ph(() => {
    if (n && o && f.handleCloseOptions?.blockPointerEvents && h() && Mh(c) && s) {
      let e = c,
        t = s,
        n = yg(s),
        r = u?.nodesRef.current.find(e => e.id === d)?.context?.elements.floating;
      r && (r.style.pointerEvents = ``);
      let i = f.pointerEventsScopeElement === t ? null : f.pointerEventsScopeElement,
        a = r === t ? null : r,
        o = f.handleCloseOptions?.getScope?.() ?? i ?? a ?? e.closest(`[data-rootownerid]`) ?? n.body;
      return tle(f, {
        scopeElement: o,
        referenceElement: e,
        floatingElement: t
      }), () => {
        g();
      };
    }
  }, [n, o, c, s, f, h, u, d, g]), React.useEffect(() => {
    if (!n) return;
    function e() {
      return !!(u && d && Ug(u.nodesRef.current, d).length > 0);
    }
    function t(e) {
      let t = $h(r, `close`, f.pointerType),
        n = () => {
          a.setOpen(false, lg(ng, e)), u?.events.emit(`floating.closed`, e);
        };
      t ? f.openChangeTimeout.start(t, n) : (f.openChangeTimeout.clear(), n());
    }
    function o(e) {
      let t = Gh(e);
      kie(t) ? f.interactedInside = t?.closest(`[aria-haspopup]`) != null : f.interactedInside = false;
    }
    function c() {
      f.openChangeTimeout.clear(), p.clear(), u?.events.off(`floating.closed`, v), g();
    }
    function _(n) {
      if (e() && u) {
        u.events.on(`floating.closed`, v);
        return;
      }
      if (Xh(n.relatedTarget, a.context.triggerElements)) return;
      let r = l.current.floatingContext?.nodeId ?? i,
        o = n.relatedTarget;
      u && r && Mh(o) && Ug(u.nodesRef.current, r, false).some(e => Wh(e.context?.elements.floating, o)) || (f.handler ? f.handler(n) : (g(), h() && !m() && t(n)));
    }
    function v(t) {
      u && d && !e() && p.start(0, () => {
        u.events.off(`floating.closed`, v), a.setOpen(false, lg(ng, t)), u.events.emit(`floating.closed`, t);
      });
    }
    let y = s;
    return dg(y && ug(y, `mouseenter`, c), y && ug(y, `mouseleave`, _), y && ug(y, `pointerdown`, o, true), () => {
      u?.events.off(`floating.closed`, v);
    });
  }, [n, s, a, l, r, i, h, m, g, f, u, d, p]);
}

var ile = {
  current: null
};
function j_(e, t = {}) {
  let {
      enabled: n = true,
      delay: r = 0,
      handleClose: i = null,
      mouseOnly: a = false,
      restMs: o = 0,
      move: s = true,
      triggerElementRef: c = ile,
      externalTree: l,
      isActiveTrigger: u = true,
      getHandleCloseContext: d,
      isClosing: f,
      shouldOpen: p,
      guardStaleOpen: m = false
    } = t,
    h = `rootStore` in e ? e.rootStore : e,
    {
      dataRef: g,
      events: _
    } = h.context,
    v = n_(l),
    y = nle(h),
    b = React.useRef(false),
    x = pg(i),
    S = pg(r),
    C = pg(o),
    w = pg(n),
    T = pg(p),
    E = pg(f),
    D = mg(() => Pie(g.current.openEvent?.type, y.interactedInside)),
    O = mg(() => T.current?.() !== false),
    k = mg((e, t, n) => {
      let r = h.context.triggerElements;
      if (r.hasElement(t)) return !e || !Wh(e, t);
      if (!Mh(n)) return false;
      let i = n;
      return r.hasMatchingElement(e => Wh(e, i)) && (!e || !Wh(e, i));
    }),
    A = mg(() => {
      y.handler &&= (yg(h.select(`domReferenceElement`)).removeEventListener(`mousemove`, y.handler), void 0);
    }),
    j = mg(() => {
      A_(y);
    });
  return u && (y.handleCloseOptions = i?.__options), React.useEffect(() => A, [A]), React.useEffect(() => {
    if (!n) return;
    function e(e) {
      e.open ? b.current = false : (b.current = e.reason === ng, A(), y.openChangeTimeout.clear(), y.restTimeout.clear(), y.blockMouseMove = true, y.restTimeoutPending = false);
    }
    return _.on(`openchange`, e), () => {
      _.off(`openchange`, e);
    };
  }, [n, _, y, A]), React.useEffect(() => {
    if (!n) return;
    function e(e, t = true) {
      let n = $h(S.current, `close`, y.pointerType);
      n ? y.openChangeTimeout.start(n, () => {
        h.setOpen(false, lg(ng, e)), v?.events.emit(`floating.closed`, e);
      }) : t && (y.openChangeTimeout.clear(), h.setOpen(false, lg(ng, e)), v?.events.emit(`floating.closed`, e));
    }
    let t = c.current ?? (u ? h.select(`domReferenceElement`) : null);
    if (!Mh(t)) return;
    function r(e) {
      if (y.openChangeTimeout.clear(), y.blockMouseMove = false, a && !Eh(y.pointerType)) return;
      let t = Nie(C.current),
        n = $h(S.current, `open`, y.pointerType),
        r = Gh(e),
        i = e.currentTarget ?? null,
        o = h.select(`domReferenceElement`),
        s = i;
      if (Mh(r) && !h.context.triggerElements.hasElement(r)) {
        for (let e of h.context.triggerElements.elements()) if (Wh(e, r)) {
          s = e;
          break;
        }
      }
      Mh(i) && Mh(o) && !h.context.triggerElements.hasElement(i) && Wh(i, o) && (s = o);
      let c = s != null && k(o, s, r),
        l = h.select(`open`),
        u = E.current?.() ?? h.select(`transitionStatus`) === `ending`,
        d = !l && u && b.current,
        f = !c && Mh(s) && Mh(o) && Wh(o, s) && d,
        p = t > 0 && !n,
        m = c && (l || d) || f,
        g = !l || c;
      m ? O() && h.setOpen(true, lg(ng, e, s)) : p || (n ? y.openChangeTimeout.start(n, () => {
        g && O() && h.setOpen(true, lg(ng, e, s));
      }) : g && O() && h.setOpen(true, lg(ng, e, s)));
    }
    function i(t) {
      if (D()) {
        j();
        return;
      }
      A();
      let n = yg(h.select(`domReferenceElement`));
      y.restTimeout.clear(), y.restTimeoutPending = false;
      let r = g.current.floatingContext ?? d?.();
      if (!Xh(t.relatedTarget, h.context.triggerElements)) {
        if (x.current && r) {
          h.select(`open`) || y.openChangeTimeout.clear();
          let i = c.current;
          y.handler = x.current({
            ...r,
            tree: v,
            x: t.clientX,
            y: t.clientY,
            onClose() {
              j(), A(), w.current && !D() && i === h.select(`domReferenceElement`) && e(t, true);
            }
          }), n.addEventListener(`mousemove`, y.handler), y.handler(t);
        } else y.pointerType === `touch` && Wh(h.select(`floatingElement`), t.relatedTarget) || e(t);
      }
    }
    function o(e) {
      Wh(t, e.relatedTarget) || (y.openChangeTimeout.clear(), y.restTimeout.clear(), y.restTimeoutPending = false);
    }
    let l = m ? ug(t, `mouseout`, o) : void 0;
    return s ? dg(ug(t, `mousemove`, r, {
      once: true
    }), ug(t, `mouseenter`, r), ug(t, `mouseleave`, i), l) : dg(ug(t, `mouseenter`, r), ug(t, `mouseleave`, i), l);
  }, [A, j, g, S, h, n, x, y, u, k, D, a, s, C, c, v, w, d, E, O, m]), React.useMemo(() => {
    if (!n) return;
    function e(e) {
      y.pointerType = e.pointerType;
    }
    return {
      onPointerDown: e,
      onPointerEnter: e,
      onMouseMove(e) {
        let {
            nativeEvent: t
          } = e,
          n = e.currentTarget,
          r = h.select(`domReferenceElement`),
          i = h.select(`open`),
          o = k(r, n, e.target);
        if (a && !Eh(y.pointerType)) return;
        if (i && o && y.handleCloseOptions?.blockPointerEvents) {
          let e = h.select(`floatingElement`);
          if (e) {
            let t = y.handleCloseOptions?.getScope?.() ?? n.ownerDocument.body;
            tle(y, {
              scopeElement: t,
              referenceElement: n,
              floatingElement: e
            });
          }
        }
        let s = Nie(C.current);
        if (i && !o || s === 0 || !o && y.restTimeoutPending && e.movementX ** 2 + e.movementY ** 2 < 2) return;
        y.restTimeout.clear();
        function c() {
          if (y.restTimeoutPending = false, D()) return;
          let e = h.select(`open`);
          !y.blockMouseMove && (!e || o) && O() && h.setOpen(true, lg(ng, t, n));
        }
        y.pointerType === `touch` ? Dh.flushSync(() => {
          c();
        }) : o && i ? c() : (y.restTimeoutPending = true, y.restTimeout.start(s, c));
      }
    };
  }, [n, y, D, k, a, h, C, O]);
}

var ale = `Escape`;
function ole(e) {
  return Ch && e.movementX === 0 && e.movementY === 0;
}

function M_(e, t, n) {
  switch (e) {
    case `vertical`:
      return t;
    case `horizontal`:
      return n;
    default:
      return t || n;
  }
}

function N_(e, t) {
  return M_(t, e === `ArrowUp` || e === `ArrowDown`, e === `ArrowLeft` || e === `ArrowRight`);
}

function sle(e, t, n) {
  return M_(t, e === `ArrowDown`, n ? e === `ArrowLeft` : e === `ArrowRight`) || e === `Enter` || e === ` ` || e === ``;
}

function cle(e, t, n) {
  return M_(t, n ? e === sie : e === cie, e === uie);
}

function lle(e, t, n, r) {
  return t === `both` || t === `horizontal` && r ? e === ale : M_(t, n ? e === cie : e === sie, e === lie);
}

function ule(e, t) {
  let {
      listRef: n,
      activeIndex: r,
      onNavigate: i = () => {},
      enabled: a = true,
      selectedIndex: o = null,
      allowEscape: s = false,
      loopFocus: c = false,
      nested: l = false,
      rtl: u = false,
      virtual: d = false,
      focusItemOnOpen: f = `auto`,
      focusItemOnHover: p = true,
      openOnArrowKeyDown: m = true,
      disabledIndices: h = void 0,
      orientation: g = `vertical`,
      parentOrientation: _,
      id: v,
      resetOnPointerLeave: y = true,
      externalTree: b,
      grid: x
    } = t,
    S = x != null,
    C = `rootStore` in e ? e.rootStore : e,
    w = C.useState(`open`),
    T = C.useState(`floatingElement`),
    E = C.useState(`domReferenceElement`),
    D = C.context.dataRef,
    O = Qh(T),
    k = Aie(E),
    A = pg(O),
    j = t_(),
    M = n_(b),
    N = React.useRef(f),
    P = React.useRef(o ?? -1),
    F = React.useRef(null),
    I = React.useRef(true),
    L = mg(e => {
      i(P.current === -1 ? null : P.current, e);
    }),
    ee = React.useRef(!!T),
    te = React.useRef(w),
    R = React.useRef(false),
    ne = React.useRef(false),
    re = React.useRef(null),
    ie = pg(h),
    ae = pg(w),
    oe = pg(o),
    se = pg(y),
    ce = vg(),
    le = vg(),
    ue = mg(() => {
      function e(e) {
        d ? M?.events.emit(`virtualfocus`, e) : re.current = Kg(e, {
          sync: R.current,
          preventScroll: true
        });
      }
      let t = n.current[P.current],
        r = ne.current;
      t && e(t), (R.current ? e => e() : e => ce.request(e))(() => {
        let i = n.current[P.current] || t;
        i && (t || e(i), ge && (r || !I.current) && i.scrollIntoView?.({
          block: `nearest`,
          inline: `nearest`
        }));
      });
    });
  ph(() => {
    D.current.orientation = g;
  }, [D, g]), ph(() => {
    a && (w && T ? (P.current = o ?? -1, N.current && o != null && (ne.current = true, L())) : ee.current && (P.current = -1, L()));
  }, [a, w, T, o, L]), ph(() => {
    if (a) {
      if (!w) R.current = false;else if (T) {
        if (r == null) {
          if (R.current = false, oe.current != null) return;
          if (ee.current && (P.current = -1, ue()), (!te.current || !ee.current) && N.current && (F.current != null || N.current === true && F.current == null)) {
            let e = 0,
              t = () => {
                n.current[0] == null ? (e < 2 && (e ? e => le.request(e) : queueMicrotask)(t), e += 1) : (P.current = F.current == null || sle(F.current, g, u) || l ? Dae(n) : Oae(n), F.current = null, L());
              };
            t();
          }
        } else Lg(n.current, r) || (P.current = r, ue(), ne.current = false);
      }
    }
  }, [a, w, T, r, oe, l, n, g, u, L, ue, le]), ph(() => {
    if (!a || T || !M || d || !ee.current) return;
    let e = M.nodesRef.current,
      t = e.find(e => e.id === j)?.context?.elements.floating,
      n = Uh(yg(E ?? t ?? null)),
      r = e.some(e => e.context && Wh(e.context.elements.floating, n));
    t && !r && I.current && t.focus({
      preventScroll: true
    });
  }, [a, T, E, M, j, d]), ph(() => {
    te.current = w, ee.current = !!T;
  }), ph(() => {
    w || (F.current = null, N.current = f);
  }, [w, f]);
  let de = r != null,
    fe = mg(e => {
      if (!ae.current) return;
      let t = n.current.indexOf(e.currentTarget);
      t !== -1 && (P.current !== t || r !== t) && (P.current = t, L(e));
    }),
    pe = mg(() => _ ?? M?.nodesRef.current.find(e => e.id === j)?.context?.dataRef?.current.orientation),
    me = mg(() => Dae(n, ie.current)),
    he = mg(e => {
      if (I.current = false, R.current = true, e.which === 229 || !ae.current && e.currentTarget === A.current) return;
      if (l && lle(e.key, g, u, S)) {
        N_(e.key, pe()) || wh(e), C.setOpen(false, lg(Vie, e.nativeEvent)), Nh(E) && (d ? M?.events.emit(`virtualfocus`, E) : E.focus());
        return;
      }
      let t = P.current,
        r = Dae(n, h),
        i = Oae(n, h);
      if (k || (e.key === `Home` && (wh(e), P.current = r, L(e)), e.key === `End` && (wh(e), P.current = i, L(e))), x != null) {
        let t = x(e, P.current, n, g, c, u, h, r, i);
        if (t != null && (P.current = t, L(e)), g === `both`) return;
      }
      if (N_(e.key, g)) {
        if (wh(e), w && !d && Uh(e.currentTarget.ownerDocument) === e.currentTarget) {
          P.current = sle(e.key, g, u) ? r : i, L(e);
          return;
        }
        sle(e.key, g, u) ? c ? t >= i ? s && t !== n.current.length ? P.current = -1 : (R.current = false, P.current = r) : P.current = Rg(n.current, {
          startingIndex: t,
          disabledIndices: h
        }) : P.current = Math.min(i, Rg(n.current, {
          startingIndex: t,
          disabledIndices: h
        })) : c ? t <= r ? s && t !== -1 ? P.current = n.current.length : (R.current = false, P.current = i) : P.current = Rg(n.current, {
          startingIndex: t,
          decrement: true,
          disabledIndices: h
        }) : P.current = Math.max(r, Rg(n.current, {
          startingIndex: t,
          decrement: true,
          disabledIndices: h
        })), Lg(n.current, P.current) && (P.current = -1), L(e);
      }
    }),
    ge = React.useMemo(() => ({
      onFocus(e) {
        R.current = true, fe(e);
      },
      onClick: ({
        currentTarget: e
      }) => e.focus({
        preventScroll: true
      }),
      onMouseMove(e) {
        ole(e) || (R.current = true, ne.current = false, p && fe(e));
      },
      onPointerLeave(e) {
        if (!ae.current || !I.current || e.pointerType === `touch`) return;
        R.current = true;
        let t = e.relatedTarget;
        if (p && !n.current.includes(t) && se.current && (re.current?.(), re.current = null, P.current = -1, L(e), !d)) {
          let e = A.current,
            t = Uh(yg(e));
          e && Wh(e, t) && e.focus({
            preventScroll: true
          });
        }
      }
    }), [fe, ae, A, p, n, L, se, d]),
    _e = React.useMemo(() => d && w && de && {
      "aria-activedescendant": `${v}-${r}`
    }, [d, w, de, v, r]),
    ve = React.useMemo(() => ({
      ...(k ? {} : _e),
      onKeyDown(e) {
        if (e.key === `Tab` && e.shiftKey && w && !d) {
          let t = Gh(e.nativeEvent);
          if (t && !Wh(A.current, t)) return;
          wh(e), C.setOpen(false, lg(og, e.nativeEvent)), Nh(E) && E.focus();
        } else he(e);
      },
      onPointerMove(e) {
        ole(e) || (I.current = true);
      }
    }), [_e, he, A, k, C, w, d, E]),
    ye = React.useMemo(() => {
      function e(e) {
        C.setOpen(true, lg(Vie, e.nativeEvent, e.currentTarget));
      }
      function t(e) {
        f === `auto` && Th(e.nativeEvent) && (N.current = !d);
      }
      function n(e) {
        N.current = f, f === `auto` && Kre(e.nativeEvent) && (N.current = true);
      }
      return {
        onKeyDown(t) {
          let n = C.select(`open`);
          I.current = false;
          let r = t.key.startsWith(`Arrow`),
            i = cle(t.key, pe(), u),
            a = N_(t.key, g),
            o = (l ? i : a) || t.key === `Enter` || t.key.trim() === ``;
          if (d && n) return he(t);
          if (n || m || !r) {
            if (o) {
              let e = N_(t.key, pe());
              F.current = l && e ? null : t.key;
            }
            l ? i && (wh(t), n ? (P.current = me(), L(t)) : e(t)) : a && (oe.current != null && (P.current = oe.current), wh(t), !n && m ? e(t) : he(t), n && L(t));
          }
        },
        onFocus(e) {
          C.select(`open`) && !d && (P.current = -1, L(e));
        },
        onPointerDown: n,
        onPointerEnter: n,
        onMouseDown: t,
        onClick: t
      };
    }, [he, f, me, l, L, C, m, g, pe, u, oe, d]),
    be = React.useMemo(() => ({
      ..._e,
      ...ye
    }), [_e, ye]);
  return React.useMemo(() => a ? {
    reference: be,
    floating: ve,
    item: ge,
    trigger: ye
  } : {}, [a, be, ve, ye, ge]);
}

function dle(e, t) {
  let {
      listRef: n,
      elementsRef: r,
      activeIndex: i,
      onMatch: a,
      disabledIndices: o,
      onTyping: s,
      enabled: c = true,
      resetMs: l = 750,
      selectedIndex: u = null
    } = t,
    d = `rootStore` in e ? e.rootStore : e,
    f = d.useState(`open`),
    p = vh(),
    m = React.useRef(``),
    h = React.useRef(u ?? i ?? -1),
    g = React.useRef(null),
    _ = mg(e => {
      function t(e) {
        return r?.current[e];
      }
      function c(e) {
        let n = t(e);
        return n && !Bg(n) || n?.matches(`:disabled`) ? false : o == null || !zg(dh, e, o);
      }
      function d(e, t, n = 0) {
        if (e.length === 0) return -1;
        let r = (n % e.length + e.length) % e.length,
          i = t.toLowerCase();
        for (let t = 0; t < e.length; t += 1) {
          let n = (r + t) % e.length;
          if (e[n]?.toLowerCase().startsWith(i) && c(n)) return n;
        }
        return -1;
      }
      let _ = n.current;
      if (m.current.length > 0 && e.key === ` ` && (wh(e), s?.(true)), m.current.length > 0 && m.current[0] !== ` ` && d(_, m.current) === -1 && e.key !== ` ` && s?.(false), _ == null || e.key.length !== 1 || e.ctrlKey || e.metaKey || e.altKey) return;
      f && e.key !== ` ` && (wh(e), s?.(true));
      let v = m.current === ``;
      v && (h.current = u ?? i ?? -1), _.every((e, t) => e && c(t) ? e[0]?.toLowerCase() !== e[1]?.toLowerCase() : true) && m.current === e.key && (m.current = ``, h.current = g.current), m.current += e.key, p.start(l, () => {
        m.current = ``, h.current = g.current, s?.(false);
      });
      let y = ((v ? u ?? i ?? -1 : h.current) ?? 0) + 1,
        b = d(_, m.current, y);
      b === -1 ? e.key !== ` ` && (m.current = ``, s?.(false)) : (a?.(b), g.current = b);
    }),
    v = mg(e => {
      let t = e.relatedTarget,
        n = d.select(`domReferenceElement`),
        r = d.select(`floatingElement`);
      Wh(n, t) || Wh(r, t) || (p.clear(), m.current = ``, h.current = g.current, s?.(false));
    });
  ph(() => {
    (f || u === null) && (p.clear(), g.current = null, m.current !== `` && (m.current = ``));
  }, [f, u, p]);
  let y = React.useMemo(() => ({
    onKeyDown: _,
    onBlur: v
  }), [_, v]);
  return React.useMemo(() => c ? {
    reference: y,
    floating: y
  } : {}, [c, y]);
}

var fle = .1;
var ple = fle * fle;
var P_ = .5;
function F_(e, t, n, r, i, a) {
  return r >= t != a >= t && e <= (i - n) * (t - r) / (a - r) + n;
}

function I_(e, t, n, r, i, a, o, s, c, l) {
  let u = false;
  return F_(e, t, n, r, i, a) && (u = !u), F_(e, t, i, a, o, s) && (u = !u), F_(e, t, o, s, c, l) && (u = !u), F_(e, t, c, l, n, r) && (u = !u), u;
}

function mle(e, t, n) {
  return e >= n.x && e <= n.x + n.width && t >= n.y && t <= n.y + n.height;
}

function L_(e, t, n, r, i, a) {
  return e >= Math.min(n, i) && e <= Math.max(n, i) && t >= Math.min(r, a) && t <= Math.max(r, a);
}

function R_(e = {}) {
  let {
      blockPointerEvents: t = false
    } = e,
    n = new _h(),
    r = ({
      x: e,
      y: t,
      placement: r,
      elements: i,
      onClose: a,
      nodeId: o,
      tree: s
    }) => {
      let c = r?.split(`-`)[0],
        l = false,
        u = null,
        d = null,
        f = typeof performance < `u` ? performance.now() : 0;
      function p(e, t) {
        let n = performance.now(),
          r = n - f;
        if (u === null || d === null || r === 0) return u = e, d = t, f = n, false;
        let i = e - u,
          a = t - d,
          o = i * i + a * a,
          s = r * r * ple;
        return u = e, d = t, f = n, o < s;
      }
      function m() {
        n.clear(), a();
      }
      return function (r) {
        n.clear();
        let a = i.domReference,
          u = i.floating;
        if (!a || !u || c == null || e == null || t == null) return;
        let {
            clientX: d,
            clientY: f
          } = r,
          h = Gh(r),
          g = r.type === `mouseleave`,
          _ = Wh(u, h),
          v = Wh(a, h);
        if (_ && (l = true, !g)) return;
        if (v && (l = false, !g)) {
          l = true;
          return;
        }
        if (g && Mh(r.relatedTarget) && Wh(u, r.relatedTarget)) return;
        function y() {
          return !!(s && Ug(s.nodesRef.current, o).length > 0);
        }
        function b() {
          y() || m();
        }
        if (y()) return;
        let x = a.getBoundingClientRect(),
          S = u.getBoundingClientRect(),
          C = e > S.right - S.width / 2,
          w = t > S.bottom - S.height / 2,
          T = S.width > x.width,
          E = S.height > x.height,
          D = (T ? x : S).left,
          O = (T ? x : S).right,
          k = (E ? x : S).top,
          A = (E ? x : S).bottom;
        if (c === `top` && t >= x.bottom - 1 || c === `bottom` && t <= x.top + 1 || c === `left` && e >= x.right - 1 || c === `right` && e <= x.left + 1) {
          b();
          return;
        }
        let j = false;
        switch (c) {
          case `top`:
            j = L_(d, f, D, x.top + 1, O, S.bottom - 1);
            break;
          case `bottom`:
            j = L_(d, f, D, S.top + 1, O, x.bottom - 1);
            break;
          case `left`:
            j = L_(d, f, S.right - 1, A, x.left + 1, k);
            break;
          case `right`:
            j = L_(d, f, x.right - 1, A, S.left + 1, k);
        }
        if (j) return;
        if (l && !mle(d, f, x) || !g && p(d, f)) {
          b();
          return;
        }
        let M = false;
        switch (c) {
          case `top`:
            {
              let n = T ? P_ / 2 : P_ * 4,
                r = T || C ? e + n : e - n,
                i = T ? e - n : C ? e + n : e - n,
                a = t + P_ + 1,
                o = C || T ? S.bottom - P_ : S.top,
                s = C ? T ? S.bottom - P_ : S.top : S.bottom - P_;
              M = I_(d, f, r, a, i, a, S.left, o, S.right, s);
              break;
            }
          case `bottom`:
            {
              let n = T ? P_ / 2 : P_ * 4,
                r = T || C ? e + n : e - n,
                i = T ? e - n : C ? e + n : e - n,
                a = t - P_,
                o = C || T ? S.top + P_ : S.bottom,
                s = C ? T ? S.top + P_ : S.bottom : S.top + P_;
              M = I_(d, f, r, a, i, a, S.left, o, S.right, s);
              break;
            }
          case `left`:
            {
              let n = E ? P_ / 2 : P_ * 4,
                r = E || w ? t + n : t - n,
                i = E ? t - n : w ? t + n : t - n,
                a = e + P_ + 1,
                o = w || E ? S.right - P_ : S.left,
                s = w ? E ? S.right - P_ : S.left : S.right - P_;
              M = I_(d, f, o, S.top, s, S.bottom, a, r, a, i);
              break;
            }
          case `right`:
            {
              let n = E ? P_ / 2 : P_ * 4,
                r = E || w ? t + n : t - n,
                i = E ? t - n : w ? t + n : t - n,
                a = e - P_,
                o = w || E ? S.left + P_ : S.right,
                s = w ? E ? S.left + P_ : S.right : S.left + P_;
              M = I_(d, f, a, r, a, i, o, S.top, s, S.bottom);
              break;
            }
        }
        M ? l || n.start(40, b) : b();
      };
    };
  return r.__options = {
    ...e,
    blockPointerEvents: t
  }, r;
}

var hle = class extends m_ {
  setState(e) {}
  update(e) {}
  set(e, t) {}
  notifyAll() {}
};
var gle = {
  ...O_,
  disabled: e => e.disabled,
  instantType: e => e.instantType,
  isInstantPhase: e => e.isInstantPhase,
  trackCursorAxis: e => e.trackCursorAxis,
  disableHoverablePopup: e => e.disableHoverablePopup,
  lastOpenChangeReason: e => e.openChangeReason,
  closeOnClick: e => e.closeOnClick,
  closeDelay: e => e.closeDelay,
  adaptiveOrigin: e => e.adaptiveOrigin
};
var _le = class extends m_ {
  constructor(e, t, n) {
    let r = new T_();
    super(vle(e, r, t, n), yle(r), gle);
  }
  setOpen = (e, t) => {
    Vce(this, e, t, {
      extraState: {
        openChangeReason: t.reason
      }
    });
  };
  cancelPendingOpen(e) {
    this.state.floatingRootContext.dispatchOpenChange(false, lg(tg, e));
  }
};
function vle(e, t, n, r = false) {
  return {
    ...E_(t, n, r),
    disabled: false,
    instantType: void 0,
    isInstantPhase: false,
    trackCursorAxis: `none`,
    disableHoverablePopup: false,
    openChangeReason: null,
    closeOnClick: true,
    closeDelay: 0,
    adaptiveOrigin: void 0,
    ...e
  };
}

function yle(e) {
  return {
    popupRef: React.createRef(),
    onOpenChange: void 0,
    onOpenChangeComplete: void 0,
    triggerElements: e
  };
}

var TooltipRoot = lh(function (e) {
  let {
      disabled: t = false,
      defaultOpen: n = false,
      open: r,
      disableHoverablePopup: i = false,
      trackCursorAxis: a = `none`,
      actionsRef: o,
      onOpenChange: s,
      onOpenChangeComplete: c,
      handle: l,
      triggerId: u,
      defaultTriggerId: d = null,
      children: f
    } = e,
    p = Lce((e, t) => new _le({
      open: n,
      openProp: r,
      activeTriggerId: d,
      triggerIdProp: u
    }, e, t));
  p.useControlledProp(`openProp`, r), p.useControlledProp(`triggerIdProp`, u), p.useContextCallback(`onOpenChange`, s), p.useContextCallback(`onOpenChangeComplete`, c);
  let m = p.useState(`open`),
    h = !t && m,
    g = p.useState(`activeTriggerId`),
    _ = p.useState(`mounted`),
    v = p.useState(`payload`);
  p.useSyncedValues({
    trackCursorAxis: a,
    disableHoverablePopup: i,
    disabled: t
  }), S_(p, {
    closeOnActiveTriggerUnmount: true
  });
  let {
      forceUnmount: y,
      transitionStatus: b
    } = C_(h, p),
    x = p.useState(`isInstantPhase`),
    S = p.useState(`instantType`),
    C = p.useState(`lastOpenChangeReason`),
    w = React.useRef(null);
  ph(() => {
    m && t && p.setOpen(false, lg(Gie));
  }, [m, t, p]), ph(() => {
    b === `ending` && C === `none` || b !== `ending` && x ? (S !== `delay` && (w.current = S), p.set(`instantType`, `delay`)) : w.current !== null && (p.set(`instantType`, w.current), w.current = null);
  }, [b, x, C, S, p]), ph(() => {
    h && (g ?? p.set(`payload`, void 0));
  }, [p, g, h]), React.useImperativeHandle(o, () => ({
    unmount: y,
    close: () => p.setOpen(false, lg(cg))
  }), [y, p]);
  let T = h || _ || !t && a !== `none`;
  return <RouterContext.Provider value={p}>{l && <FloatingHandle handle={l} store={p} />}{T && <TooltipStore store={p} disabled={t} trackCursorAxis={a} />}{typeof f == `function` ? f({
      payload: v
    }) : f}</RouterContext.Provider>;
});
function TooltipStore({
  store: e,
  disabled: t,
  trackCursorAxis: n
}) {
  let r = e.useState(`floatingRootContext`),
    i = s_(r, {
      enabled: !t,
      referencePress: () => e.select(`closeOnClick`)
    }),
    a = use(r, {
      enabled: !t && n !== `none`,
      axis: n === `none` ? void 0 : n
    }),
    o = React.useMemo(() => Yg(a.reference, i.reference), [a.reference, i.reference]);
  return w_(e, {
    activeTriggerProps: o,
    inactiveTriggerProps: o,
    popupProps: i.floating ?? fh
  }), null;
}

function z_(e) {
  return Jg(e, `base-ui`);
}

var TooltipTriggerContext = React.createContext(void 0);
function Cle() {
  return React.useContext(TooltipTriggerContext);
}

var wle = `data-base-ui-tooltip-trigger`;
function Tle(e) {
  if (`composedPath` in e) {
    let t = e.composedPath();
    for (let e = 0; e < t.length; e += 1) {
      let n = t[e];
      if (Mh(n)) return n;
    }
  }
  let t = e.target;
  return Mh(t) ? t : null;
}

function Ele(e) {
  let t = e;
  for (; t;) {
    let e = t.closest(`[${wle}]`);
    if (e) return e;
    let n = t.getRootNode();
    t = `host` in n && Mh(n.host) ? n.host : null;
  }
  return null;
}

var TooltipTrigger = Are(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      handle: a,
      payload: o,
      disabled: s,
      delay: c,
      closeOnClick: l = true,
      closeDelay: u,
      id: d,
      ...f
    } = e,
    p = hh(true),
    m = Jce(a) ?? p;
  if (!m) throw Error(mh(82));
  let h = z_(d),
    g = m.useState(`isTriggerActive`, h),
    _ = m.useState(`isOpenedByTrigger`, h),
    v = m.useState(`floatingRootContext`),
    y = React.useRef(null),
    b = u ?? 0,
    {
      registerTrigger: x,
      isMountedByThisTrigger: S
    } = Hce(h, y, m, {
      payload: o,
      closeOnClick: l,
      closeDelay: b
    }),
    C = Cle(),
    {
      activeIdRef: w,
      delayRef: T,
      isInstantPhase: E,
      hasProvider: D
    } = $ie(v, {
      open: _
    }),
    O = nle(v);
  m.useSyncedValue(`isInstantPhase`, E);
  let k = m.useState(`disabled`),
    A = s ?? k,
    j = pg(A),
    M = m.useState(`trackCursorAxis`),
    N = m.useState(`disableHoverablePopup`),
    P = React.useRef(false),
    F = vh(),
    I = React.useRef(void 0);
  function L() {
    return D && w.current != null ? 0 : c ?? C ?? 600;
  }
  function ee(e) {
    let t = y.current;
    if (!t || !e) return false;
    let n = Ele(e);
    return n !== null && n !== t && Wh(t, n);
  }
  function te(e) {
    let t = ee(e);
    return P.current = t, t && (O.openChangeTimeout.clear(), O.restTimeout.clear(), O.restTimeoutPending = false, F.clear()), t;
  }
  let R = j_(v, {
      enabled: !A,
      mouseOnly: true,
      move: false,
      handleClose: !N && M !== `both` ? R_() : null,
      restMs: L,
      delay() {
        return u == null && D ? {
          close: $h(T.current, `close`)
        } : {
          close: b
        };
      },
      triggerElementRef: y,
      isActiveTrigger: g,
      isClosing: () => m.select(`transitionStatus`) === `ending`,
      shouldOpen() {
        return !P.current;
      }
    }),
    ne = $ce(v, {
      enabled: !A
    }).reference,
    re = e => {
      let t = P.current,
        n = Tle(e),
        r = te(n),
        i = y.current,
        a = i && n && Wh(i, n);
      if (r && m.select(`open`) && m.select(`lastOpenChangeReason`) === `trigger-hover`) m.setOpen(false, lg(ng, e));else if (t && !r && a && !j.current && !m.select(`open`) && i && Eh(I.current)) {
        let t = () => {
            P.current || j.current || m.select(`open`) || m.setOpen(true, lg(ng, e, i));
          },
          n = L();
        n === 0 ? (F.clear(), t()) : F.start(n, t);
      }
    },
    ie = m.useState(`triggerProps`, S);
  return $g(`button`, e, {
    state: {
      open: _
    },
    ref: [t, x, y],
    props: [R, ne, S || M !== `none` ? ie : void 0, {
      onMouseOver(e) {
        re(e.nativeEvent);
      },
      onFocus(e) {
        ee(Tle(e.nativeEvent)) && e.preventBaseUIHandler();
      },
      onMouseLeave() {
        P.current = false, F.clear(), I.current = void 0;
      },
      onPointerEnter(e) {
        I.current = e.pointerType;
      },
      onPointerDown(e) {
        I.current = e.pointerType, m.set(`closeOnClick`, l), l && !m.select(`open`) && m.cancelPendingOpen(e.nativeEvent);
      },
      onClick(e) {
        l && !m.select(`open`) && m.cancelPendingOpen(e.nativeEvent);
      },
      id: h,
      [Eie]: A ? `` : void 0,
      [wle]: A ? void 0 : ``
    }, f],
    stateAttributesMapping: qh
  });
});
var PortalContext = React.createContext(void 0);
function kle() {
  let e = React.useContext(PortalContext);
  if (e === void 0) throw Error(mh(70));
  return e;
}

var Portal = React.forwardRef(function (e, t) {
  let {
      children: n,
      container: r,
      className: i,
      render: a,
      style: o,
      ...s
    } = e,
    {
      node: c,
      subtree: l
    } = qoe({
      container: r,
      ref: t,
      componentProps: e,
      elementProps: s
    });
  return !l && !c ? null : <React.Fragment>{l}{c && Dh.createPortal(n, c)}</React.Fragment>;
});
var TooltipPortal = React.forwardRef(function (e, t) {
  let {
    keepMounted: n = false,
    ...r
  } = e;
  return hh().useState(`mounted`) || n ? <PortalContext.Provider value={n}><Portal ref={t} {...r} /></PortalContext.Provider> : null;
});
var TooltipPositionContext = React.createContext(void 0);
function Nle() {
  let e = React.useContext(TooltipPositionContext);
  if (e === void 0) throw Error(mh(71));
  return e;
}

var Ple = React.createContext(void 0);
function B_() {
  return React.useContext(Ple)?.direction ?? `ltr`;
}

var Fle = e => ({
  name: `arrow`,
  options: e,
  async fn(t) {
    let {
        x: n,
        y: r,
        placement: i,
        rects: a,
        platform: o,
        elements: s,
        middlewareData: c
      } = t,
      {
        element: l,
        padding: u = 0,
        offsetParent: d = `real`
      } = Og(e, t) || {};
    if (l == null) return {};
    let f = Eae(u),
      p = {
        x: n,
        y: r
      },
      m = Ng(i),
      h = jg(m),
      g = await o.getDimensions(l),
      _ = m === `y`,
      v = _ ? `top` : `left`,
      y = _ ? `bottom` : `right`,
      b = _ ? `clientHeight` : `clientWidth`,
      x = a.reference[h] + a.reference[m] - p[m] - a.floating[h],
      S = p[m] - a.reference[m],
      C = d === `real` ? await o.getOffsetParent?.(l) : s.floating,
      w = s.floating[b] || a.floating[h];
    w && (await o.isElement?.(C)) || (w = s.floating[b] || a.floating[h]);
    let T = x / 2 - S / 2,
      E = w / 2 - g[h] / 2 - 1,
      D = Math.min(f[v], E),
      O = Math.min(f[y], E),
      k = D,
      A = w - g[h] - O,
      j = w / 2 - g[h] / 2 + T,
      M = mae(k, j, A),
      N = !c.arrow && Ag(i) != null && j !== M && a.reference[h] / 2 - (j < k ? D : O) - g[h] / 2 < 0,
      P = N ? j < k ? j - k : j - A : 0;
    return {
      [m]: p[m] + P,
      data: {
        [m]: M,
        centerOffset: j - M - P,
        ...(N && {
          alignmentOffset: P
        })
      },
      reset: N
    };
  }
});
var Ile = (e, t) => {
  let {
    name: n,
    fn: r
  } = Fle(e);
  return {
    name: n,
    fn: r,
    options: [e, t]
  };
};
var Lle = {
  name: `hide`,
  async fn(e) {
    let {
        width: t,
        height: n,
        x: r,
        y: i
      } = e.rects.reference,
      a = t === 0 && n === 0 && r === 0 && i === 0,
      o = await e.platform.detectOverflow(e, {
        elementContext: `reference`
      });
    return {
      data: {
        referenceHidden: o.top - n >= 0 || o.right - t >= 0 || o.bottom - n >= 0 || o.left - t >= 0 || a
      }
    };
  }
};
var Rle = {
  sideX: `left`,
  sideY: `top`
};
var zle = `--available-width`;
var Ble = `--available-height`;
var Vle = `--anchor-width`;
var Hle = `--anchor-height`;
var Ule = `--transform-origin`;
var Wle = zle;
var Gle = Ble;
function Kle(e, t, n) {
  let r = e === `inline-start` || e === `inline-end`;
  return {
    top: `top`,
    right: r ? n ? `inline-start` : `inline-end` : `right`,
    bottom: `bottom`,
    left: r ? n ? `inline-end` : `inline-start` : `left`
  }[t];
}

function qle(e, t, n) {
  let {
    rects: r,
    placement: i
  } = e;
  return {
    side: Kle(t, kg(i), n),
    align: Ag(i) || `center`,
    anchor: {
      width: r.reference.width,
      height: r.reference.height
    },
    positioner: {
      width: r.floating.width,
      height: r.floating.height
    }
  };
}

function V_(e) {
  return Jle(e, Xce);
}

function Jle(e, t) {
  let {
      anchor: n,
      positionMethod: r = `absolute`,
      side: i = `bottom`,
      sideOffset: a = 0,
      align: o = `center`,
      alignOffset: s = 0,
      collisionBoundary: c,
      collisionPadding: l = 5,
      sticky: u = false,
      arrowPadding: d = 5,
      disableAnchorTracking: f = false,
      inline: p,
      keepMounted: m = false,
      floatingRootContext: h,
      mounted: g,
      collisionAvoidance: _,
      shift: v,
      nodeId: y,
      adaptiveOrigin: b,
      lazyFlip: x = false,
      externalTree: S
    } = e,
    [C, w] = React.useState(null);
  !g && C !== null && w(null);
  let T = _.side || `flip`,
    E = _.align || `flip`,
    D = _.fallbackAxisSide || `end`,
    O = v?.crossAxis ?? false,
    k = v?.rootBoundary,
    A = typeof n == `function` ? n : void 0,
    j = mg(A),
    M = A ? j : n,
    N = pg(n),
    P = pg(g),
    F = B_() === `rtl`,
    I = C || {
      top: `top`,
      right: `right`,
      bottom: `bottom`,
      left: `left`,
      "inline-end": F ? `left` : `right`,
      "inline-start": F ? `right` : `left`
    }[i],
    L = o === `center` ? I : `${I}-${o}`,
    ee = l;
  typeof ee == `number` ? ee = {
    top: ee,
    right: ee,
    bottom: ee,
    left: ee
  } : ee &&= {
    top: ee.top || 0,
    right: ee.right || 0,
    bottom: ee.bottom || 0,
    left: ee.left || 0
  };
  let te = +(i === `bottom`),
    R = +(i === `top`),
    ne = +(i === `right`),
    re = +(i === `left`),
    ie = {
      boundary: c === `clipping-ancestors` ? `clippingAncestors` : c,
      padding: ee
    },
    ae = React.useRef(null),
    oe = pg(a),
    se = pg(s),
    ce = typeof a == `function` ? 0 : a,
    le = typeof s == `function` ? 0 : s,
    ue = [];
  p && ue.push(p), ue.push(pce(e => {
    let t = qle(e, i, F),
      n = typeof oe.current == `function` ? oe.current(t) : oe.current,
      r = typeof se.current == `function` ? se.current(t) : se.current;
    return {
      mainAxis: n,
      crossAxis: r,
      alignmentAxis: r
    };
  }, [ce, le, F, i]));
  let de = E === `none` && T !== `shift`,
    fe = !de && (u || O || T === `shift`),
    pe = T === `none` ? null : gce({
      ...ie,
      padding: {
        top: ee.top + 1 + te,
        right: ee.right + 1 + re,
        bottom: ee.bottom + 1 + R,
        left: ee.left + 1 + ne
      },
      mainAxis: !O && T === `flip`,
      crossAxis: E === `flip` && `alignment`,
      fallbackAxisSideDirection: D
    }),
    me = de ? null : mce({
      ...ie,
      rootBoundary: k,
      mainAxis: E !== `none`,
      crossAxis: fe,
      limiter: u || O ? void 0 : hce(e => {
        if (!ae.current) return {};
        let {
            width: t,
            height: n
          } = ae.current.getBoundingClientRect(),
          r = Mg(kg(e.placement)),
          i = r === `y` ? t : n,
          a = r === `y` ? ee.left + ee.right : ee.top + ee.bottom;
        return {
          offset: i / 2 + a / 2
        };
      })
    }, [ie, u, O, k, ee, E]);
  T === `shift` || E === `shift` || o === `center` ? ue.push(me, pe) : ue.push(pe, me), ue.push(_ce({
    ...ie,
    apply({
      elements: {
        floating: e
      },
      availableWidth: t,
      availableHeight: n,
      rects: r
    }) {
      if (!P.current) return;
      let i = e.style;
      i.setProperty(Wle, `${t}px`), i.setProperty(Gle, `${n}px`);
      let a = Ah(e).devicePixelRatio || 1,
        {
          x: o,
          y: s,
          width: c,
          height: l
        } = r.reference,
        u = (Math.round((o + c) * a) - Math.round(o * a)) / a,
        d = (Math.round((s + l) * a) - Math.round(s * a)) / a;
      i.setProperty(Vle, `${u}px`), i.setProperty(Hle, `${d}px`);
    }
  }), Ile(e => ({
    element: ae.current || yg(e.elements.floating).createElement(`div`),
    padding: ae.current ? d : 0,
    offsetParent: `floating`
  }), [d]), {
    name: `transformOrigin`,
    fn(e) {
      let {
          elements: {
            floating: t
          },
          middlewareData: n,
          placement: r,
          platform: o,
          rects: s,
          y: c
        } = e,
        l = kg(r),
        u = Ag(r),
        d = Mg(l) === `y`,
        f = ae.current,
        p = typeof a == `function` ? a(qle(e, i, F)) : a,
        m;
      m = !f && u && Math.abs(d ? n.shift?.x || 0 : n.shift?.y || 0) <= 1 ? u === `start` === (d && o.isRTL?.(t) === true) ? `100%` : `0%` : `${(d ? n.arrow?.x || 0 : n.arrow?.y || 0) + (d ? f?.clientWidth || 0 : f?.clientHeight || 0) / 2}px`;
      let h = l === `top` || l === `left` ? `calc(100% + ${p}px)` : `${-p}px`;
      return fe && d && Math.abs(n.shift?.y || 0) > p && (h = `${s.reference.y + s.reference.height / 2 - c}px`), t.style.setProperty(Ule, d ? `${m} ${h}` : `${h} ${m}`), {};
    }
  }, Lle, b), ph(() => {
    !g && h && h.update({
      referenceElement: null,
      floatingElement: null,
      domReferenceElement: null,
      positionReference: null
    });
  }, [g, h]);
  let he = React.useMemo(() => ({
      ancestorScroll: !f,
      elementResize: !f && typeof ResizeObserver < `u`,
      layoutShift: !f && typeof IntersectionObserver < `u`
    }), [f]),
    {
      refs: ge,
      elements: _e,
      x: ve,
      y: ye,
      middlewareData: be,
      update: xe,
      placement: Se,
      context: Ce,
      isPositioned: we,
      floatingStyles: Te
    } = t({
      rootContext: h,
      open: m ? g : void 0,
      placement: L,
      middleware: ue,
      strategy: r,
      whileElementsMounted: m ? void 0 : (...e) => $se(...e, he),
      nodeId: y,
      externalTree: S
    }),
    {
      sideX: Ee,
      sideY: De
    } = be.adaptiveOrigin || Rle,
    Oe = we ? r : `fixed`,
    ke = React.useMemo(() => {
      let e;
      return e = we ? b ? {
        position: Oe,
        [Ee]: ve,
        [De]: ye
      } : {
        ...Te,
        position: Oe
      } : {
        position: Oe,
        top: 0,
        left: 0
      }, e[Wle] = `100vw`, e[Gle] = `100vh`, we || (e.opacity = 0), e;
    }, [b, Oe, Ee, ve, De, ye, Te, we]),
    Ae = React.useRef(null);
  ph(() => {
    if (!g) return;
    let e = N.current,
      t = typeof e == `function` ? e() : e,
      n = (Yle(t) ? t.current : t) || null;
    n !== Ae.current && (ge.setPositionReference(n), Ae.current = n);
  }, [g, ge, M, N]), React.useEffect(() => {
    if (!g) return;
    let e = N.current;
    typeof e != `function` && Yle(e) && e.current !== Ae.current && (ge.setPositionReference(e.current), Ae.current = e.current);
  }, [g, ge, M, N]), React.useEffect(() => {
    if (m && g && _e.reference && _e.floating) return $se(_e.reference, _e.floating, xe, he);
  }, [m, g, _e, xe, he]);
  let je = kg(Se),
    Me = Kle(i, je, F),
    Ne = Ag(Se) || `center`,
    Pe = !!be.hide?.referenceHidden;
  ph(() => {
    x && g && we && je !== I && w(je);
  }, [x, g, we, je, I]);
  let Fe = React.useMemo(() => ({
      position: `absolute`,
      top: be.arrow?.y,
      left: be.arrow?.x
    }), [be.arrow]),
    Ie = be.arrow?.centerOffset !== 0;
  return React.useMemo(() => ({
    positionerStyles: ke,
    arrowStyles: Fe,
    arrowRef: ae,
    arrowUncentered: Ie,
    side: Me,
    align: Ne,
    physicalSide: je,
    anchorHidden: Pe,
    refs: ge,
    context: Ce,
    isPositioned: we,
    update: xe
  }), [ke, Fe, ae, Ie, Me, Ne, je, Pe, ge, Ce, we, xe]);
}

function Yle(e) {
  return e != null && `current` in e;
}

function H_(e) {
  return e === `starting` ? zoe : fh;
}

function U_(e, t, {
  styles: n,
  transitionStatus: r,
  props: i,
  refs: a,
  hidden: o,
  inert: s = false
}) {
  let c = {
    ...n
  };
  return s && (c.pointerEvents = `none`), $g(`div`, e, {
    state: t,
    ref: a,
    props: [{
      role: `presentation`,
      hidden: o,
      style: c
    }, H_(r), i],
    stateAttributesMapping: Yh
  });
}

var TooltipPositioner = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      anchor: i,
      positionMethod: a = `absolute`,
      side: o = `top`,
      align: s = `center`,
      sideOffset: c = 0,
      alignOffset: l = 0,
      collisionBoundary: u = `clipping-ancestors`,
      collisionPadding: d = 5,
      arrowPadding: f = 5,
      sticky: p = false,
      disableAnchorTracking: m = false,
      collisionAvoidance: h = Hoe,
      style: g,
      ..._
    } = e,
    v = hh(),
    y = kle(),
    b = v.useState(`open`),
    x = v.useState(`mounted`),
    S = v.useState(`trackCursorAxis`),
    C = v.useState(`disableHoverablePopup`),
    w = v.useState(`floatingRootContext`),
    T = v.useState(`instantType`),
    E = v.useState(`transitionStatus`),
    D = V_({
      anchor: i,
      positionMethod: a,
      floatingRootContext: w,
      mounted: x,
      side: o,
      sideOffset: c,
      align: s,
      alignOffset: l,
      collisionBoundary: u,
      collisionPadding: d,
      sticky: p,
      arrowPadding: f,
      disableAnchorTracking: m,
      keepMounted: y,
      collisionAvoidance: h,
      adaptiveOrigin: v.useState(`adaptiveOrigin`)
    }),
    O = U_(e, React.useMemo(() => ({
      open: b,
      side: D.side,
      align: D.align,
      anchorHidden: D.anchorHidden,
      instant: S === `none` ? T : `tracking-cursor`
    }), [b, D.side, D.align, D.anchorHidden, S, T]), {
      styles: D.positionerStyles,
      transitionStatus: E,
      props: _,
      refs: [t, v.useStateSetter(`positionerElement`)],
      hidden: !x,
      inert: !b || S === `both` || C
    });
  return <TooltipPositionContext.Provider value={D}>{O}</TooltipPositionContext.Provider>;
});

export { $ce, $g, $se, B_, Bce, Boe, C_, E_, Fg, FloatingDelayProvider, FloatingFocusManager, FloatingHandle, FloatingNode, FloatingPortal, FloatingTree, FocusGuard, H_, Hce, Hg, Hoe, Ice, Jce, Jg, Lce, Lg, Nle, O_, Pce, Qg, Qoe, R_, S_, T_, Tce, TooltipPortal, TooltipPositioner, TooltipRoot, TooltipTrigger, TooltipTriggerContext, U_, Uce, V_, Voe, Xae, Xse, Yce, Yg, Yoe, Zae, __, _ce, _g, bce, bg, dce, dle, fg, gce, goe, h_, hce, hle, j_, kae, m_, mce, mg, n_, o_, p_, pce, pg, qae, rle, s_, t_, ug, ule, v_, vce, vg, w_, x_, xg, xoe, y_, yce, yg, z_, zce };
