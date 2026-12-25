import { $ce, $g, Ah, Are, B_, Bce, Bre, C_, Ch, Dh, E_, Fh, FloatingFocusManager, FloatingHandle, FloatingNode, FloatingPortal, FloatingTree, FocusGuard, H_, Hce, Hg, Hoe, Jce, Jg, Jh, Kh, Nh, O_, Pce, Qg, Qoe, R_, React, Rh, S_, T_, Tie, U_, Ure, V_, Vh, Voe, W_, Wh, Wie, Wre, Xae, Yg, Yoe, Zae, __, _g, _h, bce, cg, ch, dh, dle, fg, fh, h_, hle, j_, jsxRuntime, lg, lh, m_, mg, mh, n_, o_, og, ph, qae, qh, rg, rle, s_, sg, t_, ug, uh, ule, v_, vh, w_, x_, xh, y_, yg, z_, zce } from "../runtime.js";

var MenuContext = React.createContext(void 0);
function uM(e) {
  let t = React.useContext(MenuContext);
  if (t === void 0 && !e) throw Error(mh(33));
  return t;
}

var MenuRootContext = React.createContext(void 0);
function dM(e) {
  let t = React.useContext(MenuRootContext);
  if (t === void 0 && !e) throw Error(mh(36));
  return t;
}

var MenuPositionContext = React.createContext(void 0);
function fM(e = true) {
  let t = React.useContext(MenuPositionContext);
  if (t === void 0 && !e) throw Error(mh(25));
  return t;
}

function pM({
  controlled: e,
  default: t,
  name: n,
  state: r = `value`
}) {
  let {
      current: i
    } = React.useRef(e !== void 0),
    [a, o] = React.useState(t);
  return [i && e !== void 0 ? e : a, React.useCallback(e => {
    i || o(e);
  }, [])];
}

var MenuSubContext = React.createContext(void 0);
function mVt() {
  let e = React.useContext(MenuSubContext);
  if (e === void 0) throw Error(mh(30));
  return e;
}

var hVt = React.createContext(void 0);
function gVt(e = false) {
  let t = React.useContext(hVt);
  if (t === void 0 && !e) throw Error(mh(16));
  return t;
}

function _Vt(e) {
  let {
      focusableWhenDisabled: t,
      disabled: n,
      composite: r = false,
      tabIndex: i = 0,
      isNativeButton: a
    } = e,
    o = r && t !== false,
    s = r && t === false;
  return {
    props: React.useMemo(() => {
      let e = {
        onKeyDown(e) {
          n && t && e.key !== `Tab` && e.preventDefault();
        }
      };
      return r || (e.tabIndex = i, !a && n && (e.tabIndex = t ? i : -1)), (a && (t || o) || !a && n) && (e[`aria-disabled`] = n), a && (!t || s) && (e.disabled = n), e;
    }, [r, n, t, o, s, a, i])
  };
}

function mM(e, t, {
  detail: n = 0
} = {}) {
  e.dispatchEvent(new (Ah(e).PointerEvent)(`click`, {
    bubbles: true,
    cancelable: true,
    composed: true,
    detail: n,
    shiftKey: t.shiftKey,
    ctrlKey: t.ctrlKey,
    altKey: t.altKey,
    metaKey: t.metaKey
  }));
}

function hM(e = {}) {
  let {
      disabled: t = false,
      focusableWhenDisabled: n,
      tabIndex: r = 0,
      native: i = true,
      composite: a
    } = e,
    o = React.useRef(null),
    s = gVt(true),
    c = a ?? s !== void 0,
    {
      props: l
    } = _Vt({
      focusableWhenDisabled: n,
      disabled: t,
      composite: c,
      tabIndex: r,
      isNativeButton: i
    }),
    u = React.useCallback(() => {
      let e = o.current;
      vVt(e) && c && t && l.disabled === void 0 && e.disabled && (e.disabled = false);
    }, [t, l.disabled, c]);
  return ph(u, [u]), {
    getButtonProps: React.useCallback((e = {}) => {
      let {
        onClick: n,
        onMouseDown: r,
        onKeyUp: a,
        onKeyDown: o,
        onPointerDown: s,
        ...u
      } = e;
      return Yg({
        onClick(e) {
          t ? e.preventDefault() : n?.(e);
        },
        onMouseDown(e) {
          t || r?.(e);
        },
        onKeyDown(e) {
          if (t || (Qg(e), o?.(e), e.baseUIHandlerPrevented)) return;
          let n = e.target === e.currentTarget,
            r = e.currentTarget,
            a = vVt(r),
            s = !i && yVt(r),
            l = n && (i ? a : !s),
            u = e.key === `Enter`,
            d = e.key === ` `,
            f = r.getAttribute(`role`),
            p = f?.startsWith(`menuitem`) || f === `option` || f === `gridcell`;
          if (n && c && d) {
            if (e.defaultPrevented && p) return;
            e.preventDefault(), (!i || a) && (e.preventBaseUIHandler(), mM(r, e));
          } else !l || i || !d && !u ? n && s && d && e.preventDefault() : e.defaultPrevented || (e.preventDefault(), u && (e.preventBaseUIHandler(), mM(r, e)));
        },
        onKeyUp(e) {
          t || (Qg(e), a?.(e), e.target === e.currentTarget && i && c && vVt(e.currentTarget) && e.key === ` ` ? e.preventDefault() : e.baseUIHandlerPrevented || e.target !== e.currentTarget || i || c || e.defaultPrevented || e.key !== ` ` || (e.preventBaseUIHandler(), mM(e.currentTarget, e)));
        },
        onPointerDown(e) {
          t ? e.preventDefault() : s?.(e);
        }
      }, i ? {
        type: `button`
      } : {
        role: `button`
      }, l, u);
    }, [t, l, c, i]),
    buttonRef: mg(e => {
      o.current = e, u();
    })
  };
}

function vVt(e) {
  return Nh(e) && e.tagName === `BUTTON`;
}

function yVt(e) {
  return Nh(e) && e.tagName === `A` && !!e.href;
}

function bVt(e) {
  let {
      closeOnClick: t,
      highlighted: n,
      id: r,
      nodeId: i,
      store: a,
      typingRef: o,
      itemRef: s,
      itemMetadata: c
    } = e,
    {
      events: l
    } = a.useState(`floatingTreeRoot`),
    u = a.useState(`open`),
    d = fM(true),
    f = d !== void 0;
  return React.useMemo(() => ({
    id: r,
    role: `menuitem`,
    tabIndex: u && n ? 0 : -1,
    onKeyDown(e) {
      e.key === ` ` && o?.current && e.preventDefault();
    },
    onMouseMove(e) {
      i && l.emit(`itemhover`, {
        nodeId: i,
        target: e.currentTarget
      });
    },
    onClick(e) {
      t && l.emit(`close`, {
        domEvent: e,
        reason: rg
      });
    },
    onMouseUp(e) {
      if (d) {
        let t = d.initialCursorPointRef.current;
        if (d.initialCursorPointRef.current = null, f && t && Math.abs(e.clientX - t.x) <= 1 && Math.abs(e.clientY - t.y) <= 1 || f && !Bre && e.button === 2) return;
      }
      s.current && a.context.allowMouseUpTriggerRef.current && (!f || e.button === 2) && c.type === `regular-item` && mM(s.current, e, {
        detail: 1
      });
    }
  }), [t, n, r, l, i, u, a, o, s, d, f, c]);
}

var xVt = {
  type: `regular-item`
};
function gM(e) {
  let {
      closeOnClick: t,
      disabled: n,
      highlighted: r,
      id: i,
      store: a,
      typingRef: o = a.context.typingRef,
      nativeButton: s,
      itemMetadata: c,
      nodeId: l
    } = e,
    u = React.useRef(null),
    {
      getButtonProps: d,
      buttonRef: f
    } = hM({
      disabled: n,
      focusableWhenDisabled: true,
      native: s,
      composite: true
    }),
    p = bVt({
      closeOnClick: t,
      highlighted: r,
      id: i,
      nodeId: l,
      store: a,
      typingRef: o,
      itemRef: u,
      itemMetadata: c
    }),
    m = React.useCallback(e => Yg(p, {
      onMouseEnter() {
        c.type === `submenu-trigger` && c.setActive();
      }
    }, e, d), [p, d, c]),
    h = fg(u, f);
  return React.useMemo(() => ({
    getItemProps: m,
    itemRef: h
  }), [m, h]);
}

var MenuCollectionContext = React.createContext({
  register: () => {},
  unregister: () => {},
  subscribeMapChange: () => () => {},
  nextIndexRef: {
    current: 0
  }
});
function CVt() {
  return React.useContext(MenuCollectionContext);
}

function _M(e = {}) {
  let {
      guess: t,
      label: n,
      metadata: r,
      textRef: i,
      index: a
    } = e,
    {
      register: o,
      unregister: s,
      subscribeMapChange: c,
      nextIndexRef: l
    } = CVt(),
    u = React.useRef(-1),
    [d, f] = React.useState(a == null && t ? () => {
      if (u.current === -1) {
        let e = l.current;
        l.current += 1, u.current = e;
      }
      return u.current;
    } : -1),
    p = a ?? d,
    m = React.useRef(null),
    h = React.useCallback(e => {
      let t = m.current;
      t && s(t), m.current = e, e && o(e, {
        metadata: r ?? null,
        index: a ?? null,
        label: n,
        textRef: i
      });
    }, [a, o, s, r, n, i]);
  return ph(() => {
    if (a == null) return c(e => {
      let t = m.current ? e.get(m.current)?.index : null;
      t != null && f(t);
    });
  }, [a, c]), {
    ref: h,
    index: p
  };
}

var wVt = `data-checked`;
var TVt = `data-unchecked`;
var vM = {
  checked(e) {
    return e ? {
      [wVt]: ``
    } : {
      [TVt]: ``
    };
  },
  ...Kh
};
var MenuCheckboxItem = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      id: i,
      label: a,
      nativeButton: o = false,
      disabled: s = false,
      closeOnClick: c = false,
      checked: l,
      defaultChecked: u,
      onCheckedChange: d,
      style: f,
      ...p
    } = e,
    m = _M({
      guess: true,
      label: a
    }),
    h = uM(true),
    g = z_(i),
    {
      store: _
    } = dM(),
    v = _.useState(`disabled`),
    y = s || v,
    b = _.useState(`isActive`, m.index),
    x = _.useState(`itemProps`),
    [S, C] = pM({
      controlled: l,
      default: u ?? false,
      name: `MenuCheckboxItem`,
      state: `checked`
    }),
    {
      getItemProps: w,
      itemRef: T
    } = gM({
      closeOnClick: c,
      disabled: y,
      highlighted: b,
      id: g,
      store: _,
      nativeButton: o,
      nodeId: h?.context.nodeId,
      itemMetadata: xVt
    }),
    E = React.useMemo(() => ({
      disabled: y,
      highlighted: b,
      checked: S
    }), [y, b, S]);
  function D(e) {
    let t = lg(rg, e.nativeEvent, void 0, {
      preventUnmountOnClose: uh
    });
    d?.(!S, t), t.isCanceled || C(e => !e);
  }
  let O = $g(`div`, e, {
    state: E,
    stateAttributesMapping: vM,
    props: [x, {
      role: `menuitemcheckbox`,
      "aria-checked": S,
      onClick: D
    }, p, w],
    ref: [T, t, m.ref]
  });
  return <MenuSubContext.Provider value={E}>{O}</MenuSubContext.Provider>;
});
var MenuCheckboxIndicator = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      keepMounted: a = false,
      ...o
    } = e,
    s = mVt(),
    c = React.useRef(null),
    {
      transitionStatus: l,
      mounted: u,
      setMounted: d
    } = h_(s.checked);
  return v_({
    batch: true,
    enabled: !s.checked,
    open: s.checked,
    ref: c,
    onComplete() {
      s.checked || d(false);
    }
  }), $g(`span`, e, {
    state: {
      checked: s.checked,
      disabled: s.disabled,
      highlighted: s.highlighted,
      transitionStatus: l
    },
    ref: [t, c],
    stateAttributesMapping: vM,
    props: {
      "aria-hidden": true,
      ...o
    },
    enabled: a || u
  });
});
var MenuGroupContext = React.createContext(void 0);
function kVt() {
  let e = React.useContext(MenuGroupContext);
  if (e === void 0) throw Error(mh(31));
  return e;
}

var MenuGroup = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      ...a
    } = e,
    [o, s] = React.useState(void 0),
    c = $g(`div`, e, {
      ref: t,
      props: {
        role: `group`,
        "aria-labelledby": o,
        ...a
      }
    });
  return <MenuGroupContext.Provider value={s}>{c}</MenuGroupContext.Provider>;
});
var MenuGroupLabel = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      id: a,
      ...o
    } = e,
    s = z_(a),
    c = kVt();
  return ph(() => (c(s), () => {
    c(e => e === s ? void 0 : e);
  }), [c, s]), $g(`div`, e, {
    ref: t,
    props: {
      id: s,
      "aria-hidden": true,
      ...o
    }
  });
});
var MenuItem = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      id: i,
      label: a,
      nativeButton: o = false,
      disabled: s = false,
      closeOnClick: c = true,
      style: l,
      ...u
    } = e,
    d = _M({
      guess: true,
      label: a
    }),
    f = uM(true),
    p = z_(i),
    {
      store: m
    } = dM(),
    h = m.useState(`disabled`),
    g = s || h,
    _ = m.useState(`isActive`, d.index),
    v = m.useState(`itemProps`),
    {
      getItemProps: y,
      itemRef: b
    } = gM({
      closeOnClick: c,
      disabled: g,
      highlighted: _,
      id: p,
      store: m,
      nativeButton: o,
      nodeId: f?.context.nodeId,
      itemMetadata: xVt
    });
  return $g(`div`, e, {
    state: {
      disabled: g,
      highlighted: _
    },
    props: [v, u, y],
    ref: [b, t, d.ref]
  });
});
var MVt = React.createContext(void 0);
function NVt(e) {
  let t = React.useContext(MVt);
  if (t === void 0 && !e) throw Error(mh(69));
  return t;
}

var bM = new Set([`ArrowUp`, `ArrowDown`, `ArrowLeft`, `ArrowRight`, `Home`, `End`]);
var MenuPopup = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      finalFocus: a,
      ...o
    } = e,
    {
      store: s
    } = dM(),
    {
      side: c,
      align: l
    } = uM(),
    u = NVt(true) != null,
    d = s.useState(`open`),
    f = s.useState(`transitionStatus`),
    p = s.useState(`popupProps`),
    m = s.useState(`mounted`),
    h = s.useState(`instantType`),
    g = s.useState(`activeTriggerElement`),
    _ = s.useState(`parent`),
    v = s.useState(`lastOpenChangeReason`),
    y = s.useState(`rootId`),
    b = s.useState(`floatingRootContext`),
    x = s.useState(`floatingTreeRoot`),
    S = s.useState(`closeDelay`),
    C = s.useState(`hoverEnabled`),
    w = s.useState(`disabled`),
    T = s.useState(`openMethod`),
    E = _.type === `context-menu`;
  v_({
    open: d,
    ref: s.context.popupRef,
    onComplete() {
      d && s.context.onOpenChangeComplete?.(true);
    }
  }), React.useEffect(() => {
    function e(e) {
      s.setOpen(false, lg(e.reason, e.domEvent));
    }
    return x.events.on(`close`, e), () => {
      x.events.off(`close`, e);
    };
  }, [x.events, s]), rle(b, {
    enabled: C && !w && !E && _.type !== `menubar`,
    closeDelay: S
  });
  let D = s.useStateSetter(`popupElement`),
    O = $g(`div`, e, {
      state: {
        transitionStatus: f,
        side: c,
        align: l,
        open: d,
        nested: _.type === `menu`,
        instant: h
      },
      ref: [t, s.context.popupRef, D],
      stateAttributesMapping: Tie,
      props: [p, {
        onKeyDown(e) {
          u && bM.has(e.key) && e.stopPropagation();
        }
      }, H_(f), o, {
        "data-rootownerid": y
      }]
    }),
    k = _.type === void 0 || E;
  return (g || _.type === `menubar` && v !== `outside-press`) && (k = true), <FloatingFocusManager context={b} openInteractionType={T} modal={E} disabled={!m} returnFocus={a === void 0 ? k : a} initialFocus={_.type !== `menu`} restoreFocus externalTree={_.type === `menubar` ? void 0 : x} previousFocusableElement={g} nextFocusableElement={_.type === void 0 ? s.context.triggerFocusTargetRef : void 0} beforeContentFocusGuardRef={_.type === void 0 ? s.context.beforeContentFocusGuardRef : void 0}>{O}</FloatingFocusManager>;
});
var MenuPortalContext = React.createContext(void 0);
function FVt() {
  let e = React.useContext(MenuPortalContext);
  if (e === void 0) throw Error(mh(32));
  return e;
}

var MenuPortal = React.forwardRef(function (e, t) {
  let {
      keepMounted: n = false,
      ...r
    } = e,
    {
      store: i,
      parent: a
    } = dM();
  if (!(i.useState(`mounted`) || n)) return null;
  let o = a.type === `menu` || a.type === `menubar` ? `group` : void 0;
  return <MenuPortalContext.Provider value={n}><FloatingPortal ref={t} {...r} portalOwnerRole={o} /></MenuPortalContext.Provider>;
});
function CompositeList(e) {
  let {
      children: t,
      elementsRef: n,
      labelsRef: r,
      onMapChange: i
    } = e,
    a = mg(i),
    [, o] = React.useState(false),
    s = ch(RVt).current,
    c = ch(LVt).current,
    l = React.useRef(0),
    u = React.useRef(true),
    d = React.useRef(null),
    f = React.useRef(null),
    p = mg(() => {
      u.current || (u.current = true, o(e => !e));
    }),
    m = mg((e, t) => {
      c.set(e, t), p();
    }),
    h = mg(e => {
      c.delete(e), p();
    }),
    g = mg(e => {
      let t = new Map();
      return n.current.length = 0, r && (r.current.length = 0), e.forEach(e => {
        t.set(e.element, {
          ...(e.registration.metadata ?? {}),
          index: e.index
        }), n.current[e.index] = e.element, r && (r.current[e.index] = e.registration.label === void 0 ? e.registration.textRef?.current?.textContent ?? e.element.textContent : e.registration.label);
      }), l.current = n.current.length, t;
    });
  function _(e) {
    if (f.current?.disconnect(), f.current = null, typeof MutationObserver != `function` || e.length < 2) return;
    let t = new MutationObserver(n => {
      if (!VVt(n)) return;
      let r = null;
      for (let n of e) if (n.isConnected) {
        if (r && HVt(r, n) > 0) {
          t.disconnect(), p();
          return;
        }
        r = n;
      }
    });
    f.current = t;
    let n = new Set();
    for (let t = 1; t < e.length; t += 1) {
      let r = BVt(e[t - 1], e[t]);
      r && n.add(r);
    }
    n.forEach(e => t.observe(e, {
      childList: true
    }));
  }
  let v = mg(() => {
    let [e, t] = zVt(c),
      n = g(e),
      r = d.current,
      i = !r || r.length !== e.length || e.some((e, t) => {
        let n = r[t];
        return e.index !== n.index || e.element !== n.element || e.registration.index !== n.registration.index || e.registration.metadata !== n.registration.metadata;
      });
    _(t), d.current = e, u.current = false, i && (s.forEach(e => e(n)), a(n));
  });
  ph(() => (!u.current && d.current && g(d.current), () => {
    n.current = [], r && (r.current = []);
  }), [n, r, g]), ph(() => {
    u.current && v();
  }), ph(() => () => {
    f.current?.disconnect(), u.current = true;
  }, []);
  let y = mg(e => (s.add(e), () => {
      s.delete(e);
    })),
    b = React.useMemo(() => ({
      register: m,
      unregister: h,
      subscribeMapChange: y,
      nextIndexRef: l
    }), [m, h, y, l]);
  return <MenuCollectionContext.Provider value={b}>{t}</MenuCollectionContext.Provider>;
}

function LVt() {
  return new Map();
}

function RVt() {
  return new Set();
}

function zVt(e) {
  let t = new Set(),
    n = [],
    r = [];
  e.forEach((e, i) => {
    if (!i.isConnected) return;
    let a = e.index,
      o = {
        index: a ?? -1,
        element: i,
        registration: e
      };
    a === null ? r.push(o) : a >= 0 && (t.add(a), n.push(o));
  });
  let i = 0;
  return r.sort((e, t) => HVt(e.element, t.element)), r.forEach(e => {
    for (; t.has(i);) i += 1;
    e.index = i, n.push(e), i += 1;
  }), t.size > 0 && n.sort((e, t) => e.index - t.index), [n, r.map(e => e.element)];
}

function BVt(e, t) {
  let n = e.parentElement;
  for (; n && !n.contains(t);) n = n.parentElement;
  return n;
}

function VVt(e) {
  for (let t of e) for (let e = 0; e < t.removedNodes.length; e += 1) if (t.removedNodes[e].isConnected) return true;
  return false;
}

function HVt(e, t) {
  return e.compareDocumentPosition(t) & Node.DOCUMENT_POSITION_FOLLOWING ? -1 : 1;
}

var InertBackdrop = React.forwardRef(function (e, t) {
  let {
      cutout: n,
      ...r
    } = e,
    i;
  if (n) {
    let e = n.getBoundingClientRect();
    i = `polygon(0% 0%,100% 0%,100% 100%,0% 100%,0% 0%,${e.left}px ${e.top}px,${e.left}px ${e.bottom}px,${e.right}px ${e.bottom}px,${e.right}px ${e.top}px,${e.left}px ${e.top}px)`;
  }
  return <div ref={t} role="presentation" data-base-ui-inert="" {...r} style={{
    position: `fixed`,
    inset: 0,
    userSelect: `none`,
    WebkitUserSelect: `none`,
    clipPath: i
  }} />;
});
var UVt = {};
var WVt = {};
var GVt = ``;
function wM(e, t) {
  return Fh(e) ? e : t;
}

function KVt(e, t, n) {
  return /hidden|clip/.test(e.getComputedStyle(wM(t, n)).overflowY);
}

function qVt(e) {
  if (typeof document > `u`) return false;
  let t = yg(e);
  return Ah(t).innerWidth - t.documentElement.clientWidth > 0;
}

function JVt(e) {
  if (!(typeof CSS < `u` && CSS.supports && CSS.supports(`scrollbar-gutter`, `stable`)) || typeof document > `u`) return false;
  let t = yg(e),
    n = t.documentElement,
    r = wM(n, t.body),
    i = r.style.overflowY,
    a = n.style.scrollbarGutter;
  n.style.scrollbarGutter = `stable`, r.style.overflowY = `scroll`;
  let o = r.offsetWidth;
  r.style.overflowY = `hidden`;
  let s = r.offsetWidth;
  return r.style.overflowY = i, n.style.scrollbarGutter = a, o === s;
}

function YVt(e) {
  let t = yg(e),
    n = wM(t.documentElement, t.body),
    r = {
      overflowY: n.style.overflowY,
      overflowX: n.style.overflowX
    };
  return Object.assign(n.style, {
    overflowY: `hidden`,
    overflowX: `hidden`
  }), () => {
    Object.assign(n.style, r);
  };
}

function XVt(e) {
  let t = yg(e),
    n = t.documentElement,
    r = t.body,
    i = Ah(n),
    a = 0,
    o = 0,
    s = false,
    c = _g.create();
  if (Ch && (i.visualViewport?.scale ?? 1) !== 1) return () => {};
  function l() {
    let t = i.getComputedStyle(n),
      c = i.getComputedStyle(r),
      l = (t.scrollbarGutter || ``).includes(`both-edges`) ? `stable both-edges` : `stable`;
    a = n.scrollTop, o = n.scrollLeft, UVt = {
      scrollbarGutter: n.style.scrollbarGutter,
      overflowY: n.style.overflowY,
      overflowX: n.style.overflowX
    }, GVt = n.style.scrollBehavior, WVt = {
      position: r.style.position,
      height: r.style.height,
      width: r.style.width,
      boxSizing: r.style.boxSizing,
      overflowY: r.style.overflowY,
      overflowX: r.style.overflowX,
      scrollBehavior: r.style.scrollBehavior
    };
    let u = n.scrollHeight > n.clientHeight,
      d = n.scrollWidth > n.clientWidth,
      f = t.overflowY === `scroll` || c.overflowY === `scroll`,
      p = t.overflowX === `scroll` || c.overflowX === `scroll`,
      m = Math.max(0, i.innerWidth - r.clientWidth),
      h = Math.max(0, i.innerHeight - r.clientHeight),
      g = parseFloat(c.marginTop) + parseFloat(c.marginBottom),
      _ = parseFloat(c.marginLeft) + parseFloat(c.marginRight),
      v = wM(n, r);
    s = JVt(e), s ? (n.style.scrollbarGutter = l, v.style.overflowY = `hidden`, v.style.overflowX = `hidden`) : (Object.assign(n.style, {
      scrollbarGutter: l,
      overflowY: `hidden`,
      overflowX: `hidden`
    }), (u || f) && (n.style.overflowY = `scroll`), (d || p) && (n.style.overflowX = `scroll`), Object.assign(r.style, {
      position: `relative`,
      height: g || h ? `calc(100dvh - ${g + h}px)` : `100dvh`,
      width: _ || m ? `calc(100vw - ${_ + m}px)` : `100vw`,
      boxSizing: `border-box`,
      overflowY: `hidden`,
      overflowX: `hidden`,
      scrollBehavior: `unset`
    }), r.scrollTop = a, r.scrollLeft = o, n.setAttribute(`data-base-ui-scroll-locked`, ``), n.style.scrollBehavior = `unset`);
  }
  function u() {
    Object.assign(n.style, UVt), Object.assign(r.style, WVt), s || (n.scrollTop = a, n.scrollLeft = o, n.removeAttribute(`data-base-ui-scroll-locked`), n.style.scrollBehavior = GVt);
  }
  function d() {
    u(), c.request(l);
  }
  l();
  let f = ug(i, `resize`, d);
  return () => {
    c.cancel(), u(), typeof i.removeEventListener == `function` && f();
  };
}

var ZVt = new class {
  lockCount = 0;
  restore = null;
  timeoutLock = _h.create();
  timeoutUnlock = _h.create();
  acquire(e) {
    return this.lockCount += 1, this.lockCount === 1 && this.restore === null && this.timeoutLock.start(0, () => this.lock(e)), this.release;
  }
  release = () => {
    --this.lockCount, this.lockCount === 0 && this.restore && this.timeoutUnlock.start(0, this.unlock);
  };
  unlock = () => {
    this.lockCount === 0 && this.restore && (this.restore?.(), this.restore = null);
  };
  lock(e) {
    if (this.lockCount === 0 || this.restore !== null) return;
    let t = yg(e),
      n = t.documentElement,
      r = t.body,
      i = Ah(n);
    if (KVt(i, n, r)) {
      let t = new i.MutationObserver(() => {
          KVt(i, n, r) || (t.disconnect(), this.restore = null, this.lock(e));
        }),
        a = {
          attributes: true
        };
      t.observe(n, a), t.observe(r, a), this.restore = () => t.disconnect();
      return;
    }
    let a = xh || !qVt(e);
    this.restore = a ? YVt(e) : XVt(e);
  }
}();
function QVt(e = true, t = null) {
  ph(() => {
    if (e) return ZVt.acquire(t);
  }, [e, t]);
}

var $Vt = 20;
function TM(e, t, n, r) {
  let [i, a] = React.useState(false);
  ph(() => {
    if (!e || !t || n == null) {
      a(false);
      return;
    }
    let r = yg(n).documentElement.clientWidth,
      i = n.offsetWidth;
    a(r > 0 && i > 0 && i >= r - $Vt);
  }, [e, t, n]), QVt(e && (!t || i), r);
}

var MenuPositioner = React.forwardRef(function (e, t) {
  let {
      anchor: n,
      positionMethod: r = `absolute`,
      className: i,
      render: a,
      side: o,
      align: s,
      sideOffset: c = 0,
      alignOffset: l = 0,
      collisionBoundary: u = `clipping-ancestors`,
      collisionPadding: d = 5,
      arrowPadding: f = 5,
      sticky: p = false,
      disableAnchorTracking: m = false,
      collisionAvoidance: h = Voe,
      style: g,
      ..._
    } = e,
    {
      store: v
    } = dM(),
    y = FVt(),
    b = fM(true),
    x = v.useState(`parent`),
    S = v.useState(`floatingRootContext`),
    C = v.useState(`floatingTreeRoot`),
    w = v.useState(`mounted`),
    T = v.useState(`open`),
    E = v.useState(`modal`),
    D = v.useState(`openMethod`),
    O = v.useState(`activeTriggerElement`),
    k = v.useState(`transitionStatus`),
    A = v.useState(`positionerElement`),
    j = v.useState(`instantType`),
    M = v.useState(`adaptiveOrigin`),
    N = v.useState(`lastOpenChangeReason`),
    P = v.useState(`floatingNodeId`),
    F = v.useState(`floatingParentNodeId`),
    I = S.useState(`domReferenceElement`),
    L = React.useRef(null),
    ee = __(A),
    te = n,
    R = c,
    ne = l,
    re = s,
    ie = h;
  x.type === `context-menu` && (te = n ?? x.context?.anchor, re ??= `start`, !o && re !== `center` && (ne = e.alignOffset ?? 2, R = e.sideOffset ?? -5));
  let ae = o,
    oe = re;
  x.type === `menu` ? (ae ??= `inline-end`, oe ??= `start`, ie = e.collisionAvoidance ?? Hoe) : x.type === `menubar` && (ae ??= x.context.orientation === `vertical` ? `inline-end` : `bottom`, oe ??= `start`);
  let se = x.type === `context-menu`,
    ce = V_({
      anchor: te,
      floatingRootContext: S,
      positionMethod: b ? `fixed` : r,
      mounted: w,
      side: ae,
      sideOffset: R,
      align: oe,
      alignOffset: ne,
      arrowPadding: se ? 0 : f,
      collisionBoundary: u,
      collisionPadding: d,
      sticky: p,
      nodeId: P,
      keepMounted: y,
      disableAnchorTracking: m,
      collisionAvoidance: ie,
      shift: se ? {
        crossAxis: !(`side` in ie && ie.side === `flip`),
        rootBoundary: `layoutViewport`
      } : void 0,
      externalTree: C,
      adaptiveOrigin: M
    });
  React.useEffect(() => {
    function e(e) {
      e.open && (e.parentNodeId === P && v.set(`hoverEnabled`, false), e.nodeId !== P && e.parentNodeId === v.select(`floatingParentNodeId`) && v.setOpen(false, lg(Wie)));
    }
    return C.events.on(`menuopenchange`, e), () => {
      C.events.off(`menuopenchange`, e);
    };
  }, [v, C.events, P]), React.useEffect(() => {
    if (v.select(`floatingParentNodeId`) == null) return;
    function e(e) {
      if (e.open || e.nodeId !== v.select(`floatingParentNodeId`)) return;
      let t = e.reason ?? `sibling-open`;
      v.setOpen(false, lg(t));
    }
    return C.events.on(`menuopenchange`, e), () => {
      C.events.off(`menuopenchange`, e);
    };
  }, [C.events, v]);
  let le = vh();
  React.useEffect(() => {
    T || le.clear();
  }, [T, le]), React.useEffect(() => {
    function e(e) {
      if (T && e.nodeId === v.select(`floatingParentNodeId`)) {
        if (e.target && O && O !== e.target) {
          let e = v.select(`closeDelay`);
          e > 0 ? le.isStarted() || le.start(e, () => {
            v.setOpen(false, lg(Wie));
          }) : v.setOpen(false, lg(Wie));
        } else le.clear();
      }
    }
    return C.events.on(`itemhover`, e), () => {
      C.events.off(`itemhover`, e);
    };
  }, [C.events, T, O, v, le]), React.useEffect(() => {
    let e = {
      open: T,
      nodeId: P,
      parentNodeId: F,
      reason: v.select(`lastOpenChangeReason`)
    };
    C.events.emit(`menuopenchange`, e);
  }, [C.events, T, v, P, F]), ph(() => {
    let e = I,
      t = L.current;
    if (e && (L.current = e), t && e && e !== t) {
      v.set(`instantType`, void 0);
      let e = new AbortController();
      return ee(() => {
        v.set(`instantType`, `trigger-change`);
      }, e.signal), () => {
        e.abort();
      };
    }
  }, [I, ee, v]);
  let ue = {
      open: T,
      side: ce.side,
      align: ce.align,
      anchorHidden: ce.anchorHidden,
      nested: x.type === `menu`,
      instant: j
    },
    de = x.type === `menubar` && x.context.modal;
  TM(T && (de || E && N !== `trigger-hover`), D === `touch`, A, O);
  let fe = U_(e, ue, {
      styles: ce.positionerStyles,
      transitionStatus: k,
      props: _,
      refs: [t, v.useStateSetter(`positionerElement`)],
      hidden: !w,
      inert: !T
    }),
    pe = w && x.type !== `menu` && (x.type !== `menubar` && E && N !== `trigger-hover` || x.type === `menubar` && x.context.modal),
    me = null;
  return x.type === `menubar` ? me = x.context.contentElement : x.type === void 0 && (me = O), <MenuContext.Provider value={ce}>{pe && <InertBackdrop ref={x.type === `context-menu` || x.type === `nested-context-menu` ? x.context.internalBackdropRef : null} inert={W_(!T)} cutout={me} />}<FloatingNode id={P}><CompositeList elementsRef={v.context.itemDomElements} labelsRef={v.context.itemLabels}>{fe}</CompositeList></FloatingNode></MenuContext.Provider>;
});
var RadioMenuContext = React.createContext(void 0);
function tHt() {
  let e = React.useContext(RadioMenuContext);
  if (e === void 0) throw Error(mh(34));
  return e;
}

var MenuRadioGroup = React.memo(React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      value: i,
      defaultValue: a,
      onValueChange: o,
      disabled: s = false,
      style: c,
      "aria-labelledby": l,
      ...u
    } = e,
    [d, f] = React.useState(void 0),
    [p, m] = pM({
      controlled: i,
      default: a,
      name: `MenuRadioGroup`
    }),
    h = mg((e, t) => {
      o?.(e, t), t.isCanceled || m(e);
    }),
    g = $g(`div`, e, {
      state: {
        disabled: s
      },
      ref: t,
      props: {
        role: `group`,
        "aria-labelledby": l ?? d,
        "aria-disabled": s || void 0,
        ...u
      }
    }),
    _ = React.useMemo(() => ({
      value: p,
      setValue: h,
      disabled: s
    }), [p, h, s]);
  return <MenuGroupContext.Provider value={f}><RadioMenuContext.Provider value={_}>{g}</RadioMenuContext.Provider></MenuGroupContext.Provider>;
}));
var RadioItemContext = React.createContext(void 0);
function iHt() {
  let e = React.useContext(RadioItemContext);
  if (e === void 0) throw Error(mh(35));
  return e;
}

var MenuRadioItem = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      id: i,
      label: a,
      nativeButton: o = false,
      disabled: s = false,
      closeOnClick: c = false,
      value: l,
      style: u,
      ...d
    } = e,
    f = _M({
      guess: true,
      label: a
    }),
    p = uM(true),
    m = z_(i),
    {
      store: h
    } = dM(),
    g = h.useState(`isActive`, f.index),
    _ = h.useState(`itemProps`),
    {
      value: v,
      setValue: y,
      disabled: b
    } = tHt(),
    x = h.useState(`disabled`),
    S = s || b || x,
    C = v === l,
    {
      getItemProps: w,
      itemRef: T
    } = gM({
      closeOnClick: c,
      disabled: S,
      highlighted: g,
      id: m,
      store: h,
      nativeButton: o,
      nodeId: p?.context.nodeId,
      itemMetadata: xVt
    }),
    E = React.useMemo(() => ({
      disabled: S,
      highlighted: g,
      checked: C
    }), [S, g, C]);
  function D(e) {
    let t = lg(rg, e.nativeEvent, void 0, {
      preventUnmountOnClose: uh
    });
    y(l, t);
  }
  let O = $g(`div`, e, {
    state: E,
    stateAttributesMapping: vM,
    props: [_, {
      role: `menuitemradio`,
      "aria-checked": C,
      onClick: D
    }, d, w],
    ref: [T, t, f.ref]
  });
  return <RadioItemContext.Provider value={E}>{O}</RadioItemContext.Provider>;
});
var RadioIndicator = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      keepMounted: a = false,
      ...o
    } = e,
    s = iHt(),
    c = React.useRef(null),
    {
      transitionStatus: l,
      mounted: u,
      setMounted: d
    } = h_(s.checked);
  return v_({
    batch: true,
    enabled: !s.checked,
    open: s.checked,
    ref: c,
    onComplete() {
      s.checked || d(false);
    }
  }), $g(`span`, e, {
    state: {
      checked: s.checked,
      disabled: s.disabled,
      highlighted: s.highlighted,
      transitionStatus: l
    },
    stateAttributesMapping: vM,
    ref: [t, c],
    props: {
      "aria-hidden": true,
      ...o
    },
    enabled: a || u
  });
});
var sHt = React.createContext(null);
function cHt(e) {
  let t = React.useContext(sHt);
  if (t === null && !e) throw Error(mh(5));
  return t;
}

function lHt(e) {
  let t = React.useRef(``),
    n = React.useCallback(n => {
      n.defaultPrevented || (t.current = n.pointerType, e(n, n.pointerType));
    }, [e]);
  return {
    onClick: React.useCallback(n => {
      n.detail === 0 ? e(n, `keyboard`) : (`pointerType` in n ? e(n, n.pointerType) : e(n, t.current), t.current = ``);
    }, [e]),
    onPointerDown: n
  };
}

function DM(e, t) {
  let n = React.useRef(e),
    r = mg(t);
  ph(() => {
    n.current !== e && r(n.current), n.current = e;
  }, [e, r]);
}

function uHt(e, t) {
  let {
    onClick: n,
    onPointerDown: r
  } = lHt(mg((n, r) => {
    (typeof e == `function` ? e() : e) || t(r || (xh ? `touch` : ``));
  }));
  return React.useMemo(() => ({
    onClick: n,
    onPointerDown: r
  }), [n, r]);
}

function dHt(e) {
  let [t, n] = React.useState(null),
    r = uHt(e, n);
  return DM(e, t => {
    t && !e && n(null);
  }), React.useMemo(() => ({
    openMethod: t,
    triggerProps: r
  }), [t, r]);
}

var fHt = {
  ...O_,
  disabled: e => e.parent.type === `menubar` && e.parent.context.disabled || e.disabled,
  modal: e => (e.parent.type === void 0 || e.parent.type === `context-menu`) && (e.modal ?? true),
  openMethod: e => e.openMethod,
  allowMouseEnter: e => e.allowMouseEnter,
  highlightItemOnHover: e => e.highlightItemOnHover,
  parent: e => e.parent,
  rootId: e => e.parent.type === `menu` ? e.parent.store.select(`rootId`) : e.parent.type === void 0 ? e.rootId : e.parent.context.rootId,
  activeIndex: e => e.activeIndex,
  isActive: (e, t) => e.activeIndex === t,
  hoverEnabled: e => e.hoverEnabled,
  instantType: e => e.instantType,
  lastOpenChangeReason: e => e.openChangeReason,
  floatingTreeRoot: e => e.parent.type === `menu` ? e.parent.store.select(`floatingTreeRoot`) : e.floatingTreeRoot,
  floatingNodeId: e => e.floatingNodeId,
  floatingParentNodeId: e => e.floatingParentNodeId,
  itemProps: e => e.itemProps,
  closeDelay: e => e.closeDelay,
  adaptiveOrigin: e => e.adaptiveOrigin,
  keyboardEventRelay: e => {
    if (e.keyboardEventRelay) return e.keyboardEventRelay;
    if (e.parent.type === `menu`) return e.parent.store.select(`keyboardEventRelay`);
  }
};
var pHt = class extends m_ {
  constructor(e, t, n = false) {
    let r = new T_(),
      i = gHt(r, t, n, e);
    super(i, hHt(r), fHt), this.unsubscribeParentListener = this.observe(`parent`, e => {
      if (this.unsubscribeParentListener?.(), e.type === `menu`) {
        let t = e.store.select(`rootId`),
          n = e.store.select(`floatingTreeRoot`),
          r = e.store.select(`keyboardEventRelay`);
        this.unsubscribeParentListener = e.store.subscribe(() => {
          let i = e.store.select(`rootId`),
            a = e.store.select(`floatingTreeRoot`),
            o = e.store.select(`keyboardEventRelay`);
          (t !== i || n !== a || r !== o) && (t = i, n = a, r = o, this.notifyAll());
        }), this.context.allowMouseUpTriggerRef = e.store.context.allowMouseUpTriggerRef;
      } else e.type !== void 0 && (this.context.allowMouseUpTriggerRef = e.context.allowMouseUpTriggerRef), this.unsubscribeParentListener = null;
    });
  }
  setOpen(e, t) {
    this.state.floatingRootContext.context.events.emit(`setOpen`, {
      open: e,
      eventDetails: t
    });
  }
  unsubscribeParentListener = null;
};
function mHt() {
  let e = new T_(),
    t = new hle(Object.freeze(gHt(e)), Object.freeze(hHt(e)), fHt);
  return Object.assign(t, {
    setOpen: uh
  });
}

function hHt(e) {
  return {
    positionerRef: React.createRef(),
    popupRef: React.createRef(),
    typingRef: {
      current: false
    },
    itemDomElements: {
      current: []
    },
    itemLabels: {
      current: []
    },
    allowMouseUpTriggerRef: {
      current: false
    },
    triggerFocusTargetRef: React.createRef(),
    beforeContentFocusGuardRef: React.createRef(),
    onOpenChangeComplete: void 0,
    triggerElements: e
  };
}

function gHt(e, t, n = false, r) {
  return {
    ...E_(e, t, n),
    disabled: false,
    modal: true,
    openMethod: null,
    allowMouseEnter: false,
    highlightItemOnHover: true,
    parent: {
      type: void 0
    },
    rootId: void 0,
    activeIndex: null,
    hoverEnabled: true,
    instantType: void 0,
    openChangeReason: null,
    floatingTreeRoot: new Yoe(),
    floatingNodeId: void 0,
    floatingParentNodeId: null,
    itemProps: fh,
    keyboardEventRelay: void 0,
    closeDelay: 0,
    adaptiveOrigin: void 0,
    ...r
  };
}

var SubmenuContext = React.createContext(void 0);
function vHt() {
  return React.useContext(SubmenuContext);
}

var MenuRoot = lh(function (e) {
  let {
      children: t,
      open: n,
      onOpenChange: r,
      onOpenChangeComplete: i,
      defaultOpen: a = false,
      disabled: o = false,
      modal: s,
      loopFocus: c = true,
      orientation: l = `vertical`,
      actionsRef: u,
      closeParentOnEsc: d = false,
      handle: f,
      triggerId: p,
      defaultTriggerId: m = null,
      highlightItemOnHover: h = true
    } = e,
    g = fM(true),
    _ = dM(true),
    v = cHt(true),
    y = vHt(),
    b = React.useMemo(() => y && _ ? {
      type: `menu`,
      store: _.store
    } : v ? {
      type: `menubar`,
      context: v
    } : g && !_ ? {
      type: `context-menu`,
      context: g
    } : {
      type: void 0
    }, [g, _, v, y]),
    x = Jg(),
    S = Jg(),
    C = t_(),
    w = b.type === `menu` ? b.store : void 0,
    T = (n ?? a) && w?.state.transitionStatus === `starting`,
    E = ch(() => T ? w?.state.instantType : void 0).current,
    D = yHt({
      open: a,
      openProp: n,
      activeTriggerId: m,
      triggerIdProp: p,
      parent: b,
      disabled: o,
      highlightItemOnHover: h,
      modal: b.type === void 0 ? s : void 0,
      rootId: x,
      instantType: E
    }, S, C != null);
  D.useControlledProp(`openProp`, n), D.useControlledProp(`triggerIdProp`, p), D.useContextCallback(`onOpenChangeComplete`, i);
  let O = D.useState(`floatingTreeRoot`),
    k = Qoe(O),
    A = D.useState(`open`),
    j = D.useState(`activeTriggerElement`),
    M = D.useState(`positionerElement`),
    N = D.useState(`hoverEnabled`),
    P = D.useState(`disabled`),
    F = D.useState(`lastOpenChangeReason`),
    I = D.useState(`parent`),
    L = D.useState(`activeIndex`),
    ee = D.useState(`payload`),
    te = D.useState(`floatingParentNodeId`),
    R = React.useRef(null),
    ne = React.useRef(I.type !== `context-menu`),
    re = vh(),
    ie = React.useRef(true),
    ae = vh(),
    oe = te != null,
    {
      openMethod: se,
      triggerProps: ce
    } = dHt(A);
  D.useSyncedValues({
    disabled: o,
    highlightItemOnHover: h,
    modal: I.type === void 0 ? s : void 0,
    openMethod: se,
    rootId: x
  }), S_(D);
  let {
      forceUnmount: le,
      transitionStatus: ue
    } = C_(A, D, () => {
      D.set(`allowMouseEnter`, false);
    }, T),
    de = __(D.context.popupRef);
  React.useEffect(() => {
    if (E === void 0) return;
    let e = () => {
      D.state.instantType === E && D.set(`instantType`, void 0);
    };
    if (!A) {
      e();
      return;
    }
    if (ue !== void 0) return;
    if (D.context.popupRef.current == null) {
      e();
      return;
    }
    let t = new AbortController();
    return de(e, t.signal), () => {
      t.abort();
    };
  }, [E, A, ue, de, D]), ph(() => {
    g && !_ ? D.update({
      parent: {
        type: `context-menu`,
        context: g
      },
      floatingNodeId: k,
      floatingParentNodeId: C
    }) : _ && D.update({
      floatingNodeId: k,
      floatingParentNodeId: C
    });
  }, [g, _, k, C, D]), React.useEffect(() => {
    A || (R.current = null), I.type === `context-menu` && (A ? re.start(500, () => {
      ne.current = true;
    }) : (re.clear(), ne.current = false));
  }, [re, A, I.type]), ph(() => {
    !A && !N && D.set(`hoverEnabled`, true);
  }, [A, N, D]);
  let fe = mg((e, t) => {
      let n = t.reason;
      if (!e && !D.select(`open`) || A === e && t.trigger === j && F === n) return;
      let i = Bce(t);
      if (!e && t.trigger == null && (t.trigger = j ?? void 0), r?.(e, t), t.isCanceled) return;
      D.state.floatingRootContext.dispatchOpenChange(e, t);
      let a = t.event;
      if (e === false && a?.type === `click` && a.pointerType === `touch` && !ie.current) return;
      e && n === `trigger-focus` ? (ie.current = false, ae.start(300, () => {
        ie.current = true;
      })) : (ie.current = true, ae.clear());
      let o = (n === `trigger-press` || n === `item-press`) && a.detail === 0,
        s = !e && (n === `escape-key` || n == null);
      R.current = t.event;
      let c = x_(D.state, e, t.trigger, i());
      c.openChangeReason = n, c.instantType = I.type === `menubar` && (n === `trigger-focus` || n === `focus-out` || n === `trigger-hover` || n === `list-navigation` || n === `sibling-open`) ? `group` : o || s ? o ? `click` : `dismiss` : void 0, D.update(c);
    }),
    pe = Pce({
      popupStore: D,
      floatingRootContext: D.state.floatingRootContext,
      floatingId: S,
      nested: C != null,
      onOpenChange: fe
    }),
    me = pe.context.events;
  ph(() => {
    let e = ({
      open: e,
      eventDetails: t
    }) => fe(e, t);
    return me.on(`setOpen`, e), () => {
      me?.off(`setOpen`, e);
    };
  }, [me, fe]);
  let he = React.useCallback(() => {
    D.setOpen(false, lg(cg));
  }, [D]);
  React.useImperativeHandle(u, () => ({
    unmount: le,
    close: he
  }), [le, he]);
  let ge;
  I.type === `context-menu` && (ge = I.context), React.useImperativeHandle(ge?.positionerRef, () => M, [M]), React.useImperativeHandle(ge?.actionsRef, () => ({
    setOpen: fe
  }), [fe]);
  let _e = s_(pe, {
      enabled: !P,
      bubbles: {
        escapeKey: d && I.type === `menu`
      },
      outsidePress() {
        return I.type !== `context-menu` || R.current?.type === `contextmenu` || ne.current;
      },
      externalTree: oe ? O : void 0
    }),
    ve = B_(),
    ye = React.useCallback(e => {
      D.select(`activeIndex`) !== e && D.set(`activeIndex`, e);
    }, [D]),
    be = ule(pe, {
      enabled: !P,
      listRef: D.context.itemDomElements,
      activeIndex: L,
      nested: I.type !== void 0,
      loopFocus: c,
      orientation: l,
      parentOrientation: I.type === `menubar` ? I.context.orientation : void 0,
      rtl: ve === `rtl`,
      disabledIndices: dh,
      onNavigate: ye,
      openOnArrowKeyDown: I.type !== `context-menu`,
      externalTree: oe ? O : void 0,
      focusItemOnHover: h
    }),
    xe = React.useCallback(e => {
      D.context.typingRef.current = e;
    }, [D]),
    Se = dle(pe, {
      enabled: !P,
      listRef: D.context.itemLabels,
      elementsRef: D.context.itemDomElements,
      activeIndex: L,
      resetMs: 500,
      onMatch: e => {
        A && e !== L && D.set(`activeIndex`, e);
      },
      onTyping: xe
    }),
    Ce = React.useMemo(() => {
      let e = Yg(Se.reference, be.reference, _e.reference, {
        onMouseMove() {
          D.set(`allowMouseEnter`, true);
        }
      }, ce);
      return e[`aria-haspopup`] = `menu`, e[`aria-expanded`] = A, e;
    }, [D, Se.reference, be.reference, _e.reference, ce, A]),
    we = React.useMemo(() => {
      let e = Yg(be.trigger, _e.trigger, ce);
      return e[`aria-haspopup`] = `menu`, e[`aria-expanded`] = false, e;
    }, [be.trigger, _e.trigger, ce]);
  ch(() => (D.update({
    inactiveTriggerProps: we
  }), null)), w_(D, {
    floatingRootContext: pe,
    activeTriggerProps: Ce,
    inactiveTriggerProps: we,
    popupProps: React.useMemo(() => Yg(y_, {
      id: S,
      role: `menu`,
      "aria-orientation": l === `horizontal` ? `horizontal` : void 0,
      "aria-labelledby": j?.id,
      onMouseMove() {
        D.set(`allowMouseEnter`, true), I.type === `menu` && D.set(`hoverEnabled`, false);
      },
      onClick() {
        D.select(`hoverEnabled`) && D.set(`hoverEnabled`, false);
      },
      onKeyDown(e) {
        let t = D.select(`keyboardEventRelay`);
        t && !e.isPropagationStopped() && t(e);
      }
    }, Se.floating, be.floating, _e.floating), [j, S, l, I.type, D, Se.floating, be.floating, _e.floating]),
    itemProps: be.item ?? fh
  });
  let Te = React.useMemo(() => ({
      store: D,
      parent: b
    }), [D, b]),
    Ee = <MenuRootContext.Provider value={Te}>{f && <FloatingHandle handle={f} store={D} />}{typeof t == `function` ? t({
        payload: ee
      }) : t}</MenuRootContext.Provider>;
  return I.type === void 0 || I.type === `context-menu` ? <FloatingTree externalTree={O}>{Ee}</FloatingTree> : Ee;
});
function yHt(e, t, n) {
  return ch(() => new pHt(e, t, n)).current;
}

function SubmenuRoot(e) {
  let t = dM().store,
    n = React.useMemo(() => ({
      parentMenu: t
    }), [t]);
  return <SubmenuContext.Provider value={n}><MenuRoot {...e} /></SubmenuContext.Provider>;
}

var kM = 5;
function xHt(e, t) {
  let n = SHt(t);
  return e.clientX >= n.left - kM && e.clientX <= n.right + kM && e.clientY >= n.top - kM && e.clientY <= n.bottom + kM;
}

function SHt(e) {
  let t = e.getBoundingClientRect(),
    n = Ah(e);
  if (Wre) return t;
  let r = n.getComputedStyle(e, `::before`),
    i = n.getComputedStyle(e, `::after`);
  if (r.content === `none` && i.content === `none`) return t;
  let a = parseFloat(r.width) || 0,
    o = parseFloat(r.height) || 0,
    s = parseFloat(i.width) || 0,
    c = parseFloat(i.height) || 0,
    l = Math.max(t.width, a, s),
    u = Math.max(t.height, o, c),
    d = l - t.width,
    f = u - t.height;
  return {
    left: t.left - d / 2,
    right: t.right + d / 2,
    top: t.top - f / 2,
    bottom: t.bottom + f / 2
  };
}

function CHt(e = {}) {
  let {
      highlightItemOnHover: t,
      highlightedIndex: n,
      onHighlightedIndexChange: r
    } = gVt(),
    {
      ref: i,
      index: a
    } = _M(e),
    o = n === a,
    s = React.useRef(null),
    c = fg(i, s);
  return {
    compositeProps: {
      tabIndex: o ? 0 : -1,
      onFocus() {
        r(a);
      },
      onMouseMove() {
        let e = s.current;
        if (!t || !e) return;
        let n = e.hasAttribute(`disabled`) || e.ariaDisabled === `true`;
        !o && !n && e.focus();
      }
    },
    compositeRef: c,
    index: a
  };
}

function MenuBackdrop(e) {
  let {
      render: t,
      className: n,
      style: r,
      state: i = fh,
      props: a = dh,
      refs: o = dh,
      metadata: s,
      stateAttributesMapping: c,
      tag: l = `div`,
      ...u
    } = e,
    {
      compositeProps: d,
      compositeRef: f
    } = CHt({
      metadata: s
    });
  return $g(l, e, {
    state: i,
    ref: [f, ...o],
    props: [d, ...a, u],
    stateAttributesMapping: c
  });
}

function THt(e) {
  if (Nh(e) && e.hasAttribute(`data-rootownerid`)) return e.getAttribute(`data-rootownerid`);
  if (!Rh(e)) return THt(Vh(e));
}

function EHt(e, t) {
  let n = React.useRef(null);
  function r(t) {
    Dh.flushSync(() => {
      e.setOpen(false, lg(og, t.nativeEvent, t.currentTarget));
    }), Zae(n.current)?.focus();
  }
  function i(n) {
    let r = e.select(`positionerElement`);
    if (r && Hg(n, r)) e.context.beforeContentFocusGuardRef.current?.focus();else {
      Dh.flushSync(() => {
        e.setOpen(false, lg(og, n.nativeEvent, n.currentTarget));
      });
      let i = Xae(e.context.triggerFocusTargetRef.current || t.current);
      for (; i !== null && Wh(r, i);) {
        let e = i;
        if (i = qae(i), i === e) break;
      }
      i?.focus();
    }
  }
  return {
    preFocusGuardRef: n,
    handlePreFocusGuardFocus: r,
    handleFocusTargetFocus: i
  };
}

function DHt(e) {
  let {
      enabled: t = true,
      mouseDownAction: n,
      open: r
    } = e,
    i = React.useRef(false);
  return React.useMemo(() => t ? {
    onMouseDown: e => {
      (n === `open` && !r || n === `close` && r) && (i.current = true, yg(e.currentTarget).addEventListener(`click`, () => {
        i.current = false;
      }, {
        once: true
      }));
    },
    onClick: e => {
      i.current && (i.current = false, e.preventBaseUIHandler());
    }
  } : fh, [t, n, r]);
}

var MenuTrigger = Are(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      disabled: a = false,
      nativeButton: o = true,
      id: s,
      openOnHover: c,
      delay: l = 100,
      closeDelay: u = 0,
      handle: d,
      payload: f,
      ...p
    } = e,
    m = dM(true),
    h = Jce(d) ?? m?.store;
  if (!h) throw Error(mh(85));
  let g = z_(s),
    _ = h.useState(`isTriggerActive`, g),
    v = h.useState(`floatingRootContext`),
    y = h.useState(`isOpenedByTrigger`, g),
    b = h.useState(`triggerPopupId`, g),
    x = React.useRef(null),
    S = kHt(),
    C = gVt(true),
    w = n_(),
    T = React.useMemo(() => w ?? new Yoe(), [w]),
    {
      registerTrigger: E,
      isMountedByThisTrigger: D
    } = Hce(g, x, h, {
      payload: f,
      closeDelay: u,
      parent: S,
      floatingTreeRoot: T,
      floatingNodeId: Qoe(T),
      floatingParentNodeId: t_(),
      keyboardEventRelay: C?.relayKeyboardEvent
    }),
    O = S.type === `menubar`,
    k = h.useState(`disabled`),
    A = a || k || O && S.context.disabled,
    {
      getButtonProps: j,
      buttonRef: M
    } = hM({
      disabled: A,
      native: o
    });
  React.useEffect(() => {
    !y && S.type === void 0 && (h.context.allowMouseUpTriggerRef.current = false);
  }, [h, y, S.type]);
  let N = React.useRef(null),
    P = vh(),
    F = mg(e => {
      if (!N.current) return;
      P.clear(), h.context.allowMouseUpTriggerRef.current = false;
      let t = e.target;
      Wh(N.current, t) || Wh(h.select(`positionerElement`), t) || t === N.current || t != null && THt(t) === h.select(`rootId`) || xHt(e, N.current) || T.events.emit(`close`, {
        domEvent: e,
        reason: sg
      });
    });
  React.useEffect(() => {
    y && h.select(`lastOpenChangeReason`) === `trigger-hover` && yg(N.current).addEventListener(`mouseup`, F, {
      once: true
    });
  }, [y, F, h]);
  let I = O && S.context.hasSubmenuOpen,
    L = j_(v, {
      enabled: (c ?? I) && !A && (!O || I && !D),
      handleClose: R_({
        blockPointerEvents: !O
      }),
      mouseOnly: true,
      move: false,
      restMs: S.type === void 0 ? l : void 0,
      delay: {
        close: u
      },
      triggerElementRef: x,
      externalTree: T,
      isActiveTrigger: _,
      isClosing: () => h.select(`transitionStatus`) === `ending`
    }),
    ee = OHt(y, h.select(`lastOpenChangeReason`)),
    te = o_(v, {
      enabled: !A,
      event: y && O ? `click` : `mousedown`,
      toggle: true,
      ignoreMouse: false,
      stickIfOpen: S.type === void 0 && ee
    }),
    R = $ce(v, {
      enabled: !A && I
    }),
    ne = DHt({
      open: y,
      enabled: O,
      mouseDownAction: `open`
    }),
    re = React.useMemo(() => Yg(R.reference, te.reference), [R.reference, te.reference]),
    ie = h.useState(`triggerProps`, D),
    {
      preFocusGuardRef: ae,
      handlePreFocusGuardFocus: oe,
      handleFocusTargetFocus: se
    } = EHt(h, x),
    ce = {
      disabled: A,
      open: y
    },
    le = [N, t, M, E, x],
    ue = [re, L ?? fh, ie, {
      "aria-haspopup": `menu`,
      "aria-controls": b,
      id: g,
      onMouseDown: e => {
        h.select(`open`) || (P.start(200, () => {
          h.context.allowMouseUpTriggerRef.current = true;
        }), yg(e.currentTarget).addEventListener(`mouseup`, F, {
          once: true
        }));
      }
    }, O ? {
      role: `menuitem`
    } : {}, ne, p, j],
    de = $g(`button`, e, {
      enabled: !O,
      stateAttributesMapping: Jh,
      state: ce,
      ref: le,
      props: ue
    });
  return O ? <MenuBackdrop tag="button" render={n} className={r} style={i} state={ce} refs={le} props={ue} stateAttributesMapping={Jh} /> : y ? <React.Fragment><FocusGuard ref={ae} onFocus={oe} key={`${g}-pre-focus-guard`} /><React.Fragment key={g}>{de}</React.Fragment><FocusGuard ref={h.context.triggerFocusTargetRef} onFocus={se} key={`${g}-post-focus-guard`} /></React.Fragment> : <React.Fragment key={g}>{de}</React.Fragment>;
});
function OHt(e, t) {
  let n = vh(),
    [r, i] = React.useState(false);
  return ph(() => {
    e && t === `trigger-hover` ? (i(true), n.start(500, () => {
      i(false);
    })) : e || (n.clear(), i(false));
  }, [e, t, n]), r;
}

function kHt() {
  let e = cHt(true);
  return React.useMemo(() => e ? {
    type: `menubar`,
    context: e
  } : {
    type: void 0
  }, [e]);
}

var MenuSeparator = React.forwardRef(function (e, t) {
  let {
    className: n,
    render: r,
    orientation: i = `horizontal`,
    style: a,
    ...o
  } = e;
  return $g(`div`, e, {
    state: {
      orientation: i
    },
    ref: t,
    props: [{
      role: `separator`,
      "aria-orientation": i
    }, o]
  });
});
function AHt(e) {
  return e == null || e.hasAttribute(`disabled`) || e.getAttribute(`aria-disabled`) === `true`;
}

var jHt = {
  "aria-expanded": void 0
};
var SubmenuTrigger = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      label: a,
      id: o,
      nativeButton: s = false,
      openOnHover: c = true,
      delay: l = 100,
      closeDelay: u = 0,
      disabled: d = false,
      ...f
    } = e,
    p = vHt();
  if (!p?.parentMenu) throw Error(mh(37));
  let m = _M({
      guess: true,
      label: a
    }),
    h = uM(),
    {
      store: g
    } = dM(),
    _ = z_(o),
    v = g.useState(`open`),
    y = g.useState(`floatingRootContext`),
    b = g.useState(`floatingTreeRoot`),
    x = g.useState(`triggerPopupId`, _),
    S = zce(_, g),
    C = mg(e => {
      S(e), e !== null && g.select(`open`) && g.select(`activeTriggerId`) == null && g.update({
        activeTriggerId: _ ?? null,
        activeTriggerElement: e,
        closeDelay: u
      });
    }),
    w = React.useRef(null),
    T = React.useCallback(e => {
      w.current = e, g.set(`activeTriggerElement`, e);
    }, [g]);
  ph(() => (C(w.current), () => C(null)), [C, _, g]), g.useSyncedValue(`closeDelay`, u);
  let E = p.parentMenu,
    D = g.useState(`disabled`),
    O = E.useState(`disabled`),
    k = d || D || O,
    A = E.useState(`itemProps`),
    j = E.useState(`isActive`, m.index),
    M = React.useMemo(() => ({
      type: `submenu-trigger`,
      setActive() {
        E.select(`highlightItemOnHover`) && E.set(`activeIndex`, m.index);
      }
    }), [E, m.index]),
    {
      getItemProps: N,
      itemRef: P
    } = gM({
      closeOnClick: false,
      disabled: k,
      highlighted: j,
      id: _,
      store: g,
      typingRef: E.context.typingRef,
      nativeButton: s,
      itemMetadata: M,
      nodeId: h?.context.nodeId
    }),
    F = j_(y, {
      enabled: g.useState(`hoverEnabled`) && c && !k,
      handleClose: R_({
        blockPointerEvents: true
      }),
      mouseOnly: true,
      move: true,
      restMs: l,
      delay: {
        open: l,
        close: u
      },
      shouldOpen: l > 0 ? () => E.select(`allowMouseEnter`) : void 0,
      triggerElementRef: w,
      externalTree: b,
      isClosing: () => g.select(`transitionStatus`) === `ending`,
      guardStaleOpen: true
    }),
    I = o_(y, {
      enabled: !k,
      event: `mousedown`,
      toggle: !c,
      ignoreMouse: c,
      stickIfOpen: false
    }).reference ?? fh,
    L = g.useState(`triggerProps`, true);
  delete L.id;
  let ee = {
      disabled: k,
      highlighted: j,
      open: v
    },
    te = g.useState(`openMethod`),
    R = g.useState(`lastOpenChangeReason`) === `list-navigation` || te === `keyboard`;
  return $g(`div`, e, {
    state: ee,
    stateAttributesMapping: qh,
    props: [I, F, L, A, v && R && Ure ? jHt : void 0, {
      "aria-controls": x,
      tabIndex: v || j ? 0 : -1,
      onBlur() {
        j && E.set(`activeIndex`, null);
      }
    }, f, N],
    ref: [t, m.ref, P, C, T]
  });
});
var NHt = class extends bce {
  constructor() {
    super(mHt(), `Menu`);
  }
  open(e) {
    this.openByTrigger(e);
  }
  close() {
    this.closePopup();
  }
  get isOpen() {
    return this.attachedStore?.select(`open`) ?? false;
  }
};
function PHt() {
  return new NHt();
}

var FHt = e => e?.replace(/([a-z0-9])([A-Z])/g, `$1-$2`).toLowerCase();
function IHt(e, t, n = []) {
  if (t == null) throw Error(`[lucide]: iconNode is required when icon name is used`);
  return {
    name: FHt(e),
    size: 24,
    node: t,
    ...(n.length > 0 ? {
      aliases: n
    } : {})
  };
}

var LHt = e => {
  let t = ``,
    n = false;
  for (let r of e) r === `-` || r === `_` || r <= ` ` ? n = t.length > 0 : (t.length === 0 ? t += r.toLowerCase() : t += n ? r.toUpperCase() : r, n = false);
  return t;
};
var RHt = e => {
  let t = LHt(e);
  return t.charAt(0).toUpperCase() + t.slice(1);
};
var zHt = (...e) => e.filter((e, t, n) => !!e && e.trim() !== `` && n.indexOf(e) === t).join(` `).trim();
var MM = {
  xmlns: `http://www.w3.org/2000/svg`,
  width: 24,
  height: 24,
  viewBox: `0 0 24 24`,
  fill: `none`,
  stroke: `currentColor`,
  "stroke-width": 2,
  "stroke-linecap": `round`,
  "stroke-linejoin": `round`
};
function BHt(e) {
  return e != null;
}

function VHt(e, t = {}) {
  let n = t.attributeNames ?? {},
    r = e => n[e] ?? e,
    i = e.size ?? e.width ?? MM.width,
    a = e.size ?? e.height ?? MM.height,
    o = e.aliases?.filter(e => typeof e == `string` && e.trim() !== ``).map(e => `lucide-${e}`) ?? [],
    s = [...(e.name ? [`lucide-${e.name}`] : []), ...o],
    c = t.className?.split(` `).filter(Boolean) ?? [],
    l = t.includeDefaultClasses === false ? zHt(...c) : zHt(`lucide`, ...s, ...c),
    u = t.absoluteStrokeWidth ? Number(t.strokeWidth ?? MM[`stroke-width`]) * Number(e.size ?? e.width ?? MM.width) / Number(t.size ?? t.width ?? MM.width) : t.strokeWidth ?? MM[`stroke-width`];
  return [`svg`, {
    ...Object.entries(MM).reduce((e, [t, n]) => (e[r(t)] = n, e), {}),
    ...(`color` in t && t.color && {
      [r(`stroke`)]: t.color
    }),
    ...(`size` in t && BHt(t.size) && {
      [r(`width`)]: t.size,
      [r(`height`)]: t.size
    }),
    ...(`width` in t && BHt(t.width) && {
      [r(`width`)]: t.width
    }),
    ...(`height` in t && BHt(t.height) && {
      [r(`height`)]: t.height
    }),
    [r(`stroke-width`)]: u,
    ...(l && {
      [r(`class`)]: l
    }),
    [r(`viewBox`)]: `0 0 ${i} ${a}`,
    ...(t.hasA11yProp === false ? {
      [r(`aria-hidden`)]: `true`
    } : {}),
    ...(`attributes` in t && t.attributes)
  }, e.node.map(e => {
    let [n, i, a] = e,
      o = t.nonScalingStroke ? {
        [r(`vector-effect`)]: `non-scaling-stroke`,
        ...i
      } : i;
    return a ? [n, o, a] : [n, o];
  })];
}

function HHt(e, t = {}) {
  return VHt(e, {
    ...t,
    attributeNames: {
      ...t.attributeNames,
      class: `className`,
      "stroke-width": `strokeWidth`,
      "stroke-linecap": `strokeLinecap`,
      "stroke-linejoin": `strokeLinejoin`,
      "vector-effect": `vectorEffect`
    }
  });
}

var UHt = e => {
  for (let t in e) if (t.startsWith(`aria-`) || t === `role` || t === `title`) return true;
  return false;
};
var WHt = (0, React.createContext)({});
var GHt = () => React.useContext(WHt);
var KHt = (0, React.forwardRef)(({
  color: e,
  size: t,
  width: n,
  height: r,
  strokeWidth: i,
  absoluteStrokeWidth: a,
  nonScalingStroke: o,
  className: s = ``,
  children: c,
  iconNode: l = [],
  icon: u = {
    node: l,
    aliases: [],
    size: 24
  },
  ...d
}, f) => {
  let {
      size: p = 24,
      strokeWidth: m = 2,
      absoluteStrokeWidth: h = false,
      nonScalingStroke: g = false,
      color: _ = `currentColor`,
      className: v = ``
    } = GHt() ?? {},
    y = !!c || UHt(d),
    [b, x, S = []] = HHt(u, {
      color: e ?? _,
      width: n ?? t ?? p,
      height: r ?? t ?? p,
      strokeWidth: i ?? m,
      absoluteStrokeWidth: a ?? h,
      nonScalingStroke: o ?? g,
      className: zHt(v, s),
      hasA11yProp: y,
      attributes: d
    });
  return (0, React.createElement)(b, {
    ref: f,
    ...x
  }, [...S.map(([e, t]) => (0, React.createElement)(e, t)), ...(Array.isArray(c) ? c : [c])]);
});
function createIcon(e, t = [], n = []) {
  let r = typeof e == `string` ? IHt(e, t, n) : e,
    i = (0, React.forwardRef)(({
      className: e,
      ...t
    }, n) => (0, React.createElement)(KHt, {
      ref: n,
      icon: r,
      className: e,
      ...t
    }));
  return r.name && (i.displayName = RHt(r.name)), i;
}

var ALargeSmallPaths = {
  name: `a-large-small`,
  size: 24,
  node: [[`path`, {
    d: `m15 16 2.536-7.328a1.02 1.02 1 0 1 1.928 0L22 16`,
    key: `xik6mr`
  }], [`path`, {
    d: `M15.697 14h5.606`,
    key: `1stdlc`
  }], [`path`, {
    d: `m2 16 4.039-9.69a.5.5 0 0 1 .923 0L11 16`,
    key: `d5nyq2`
  }], [`path`, {
    d: `M3.304 13h6.392`,
    key: `1q3zxz`
  }]]
};
ALargeSmallPaths.node;

export { AHt, ALargeSmallPaths, CompositeList, DM, EHt, InertBackdrop, MenuCheckboxIndicator, MenuCheckboxItem, MenuGroup, MenuGroupLabel, MenuItem, MenuPopup, MenuPortal, MenuPositionContext, MenuPositioner, MenuRadioGroup, MenuRadioItem, MenuRoot, MenuRootContext, MenuSeparator, MenuTrigger, NVt, PHt, QVt, RadioIndicator, SubmenuRoot, SubmenuTrigger, THt, TM, _M, bM, createIcon, dHt, dM, fM, hM, mM, pM, uHt, xHt };
