import { $se, Dh, LN, MO, RN, React, _ce, classNames, dce, gce, hce, jsxRuntime, mce, pce, vce, yce } from "../runtime.js";

function createSlot(e) {
  let t = MXt(e),
    n = React.forwardRef((e, n) => {
      let {
          children: r,
          ...i
        } = e,
        a = React.Children.toArray(r),
        o = a.find(PXt);
      if (o) {
        let e = o.props.children,
          r = a.map(t => t === o ? React.Children.count(e) > 1 ? React.Children.only(null) : React.isValidElement(e) ? e.props.children : null : t);
        return jsxRuntime.jsx(t, {
          ...i,
          ref: n,
          children: React.isValidElement(e) ? React.cloneElement(e, void 0, r) : null
        });
      }
      return jsxRuntime.jsx(t, {
        ...i,
        ref: n,
        children: r
      });
    });
  return n.displayName = `${e}.Slot`, n;
}

var jXt = createSlot(`Slot`);
function MXt(e) {
  let t = React.forwardRef((e, t) => {
    let {
      children: n,
      ...r
    } = e;
    if (React.isValidElement(n)) {
      let e = IXt(n),
        i = FXt(r, n.props);
      return n.type !== React.Fragment && (i.ref = t ? LN(t, e) : e), React.cloneElement(n, i);
    }
    return React.Children.count(n) > 1 ? React.Children.only(null) : null;
  });
  return t.displayName = `${e}.SlotClone`, t;
}

var NXt = Symbol(`radix.slottable`);
function PXt(e) {
  return React.isValidElement(e) && typeof e.type == `function` && `__radixId` in e.type && e.type.__radixId === NXt;
}

function FXt(e, t) {
  let n = {
    ...t
  };
  for (let r in t) {
    let i = e[r],
      a = t[r];
    /^on[A-Z]/.test(r) ? i && a ? n[r] = (...e) => {
      let t = a(...e);
      return i(...e), t;
    } : i && (n[r] = i) : r === `style` ? n[r] = {
      ...i,
      ...a
    } : r === `className` && (n[r] = [i, a].filter(Boolean).join(` `));
  }
  return {
    ...e,
    ...n
  };
}

function IXt(e) {
  let t = Object.getOwnPropertyDescriptor(e.props, `ref`)?.get,
    n = t && `isReactWarning` in t && t.isReactWarning;
  return n ? e.ref : (t = Object.getOwnPropertyDescriptor(e, `ref`)?.get, n = t && `isReactWarning` in t && t.isReactWarning, n ? e.props.ref : e.props.ref || e.ref);
}

var LXt = e => typeof e == `boolean` ? `${e}` : e === 0 ? `0` : e;
var RXt = MO;
var zXt = ((e, t) => n => {
  if (t?.variants == null) return RXt(e, n?.class, n?.className);
  let {
      variants: r,
      defaultVariants: i
    } = t,
    a = Object.keys(r).map(e => {
      let t = n?.[e],
        a = i?.[e];
      if (t === null) return null;
      let o = LXt(t) || LXt(a);
      return r[e][o];
    }),
    o = n && Object.entries(n).reduce((e, t) => {
      let [n, r] = t;
      return r === void 0 || (e[n] = r), e;
    }, {});
  return RXt(e, a, t?.compoundVariants?.reduce((e, t) => {
    let {
      class: n,
      className: r,
      ...a
    } = t;
    return Object.entries(a).every(e => {
      let [t, n] = e;
      return Array.isArray(n) ? n.includes({
        ...i,
        ...o
      }[t]) : {
        ...i,
        ...o
      }[t] === n;
    }) ? [...e, n, r] : e;
  }, []), n?.class, n?.className);
})(`inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-md text-sm font-medium transition-all disabled:pointer-events-none disabled:opacity-50 [&_svg]:pointer-events-none [&_svg:not([class*='size-'])]:size-4 shrink-0 [&_svg]:shrink-0 outline-none focus-visible:border-ring focus-visible:ring-ring/50 focus-visible:ring-[3px] aria-invalid:ring-destructive/20 dark:aria-invalid:ring-destructive/40 aria-invalid:border-destructive`, {
  variants: {
    variant: {
      default: `bg-primary text-primary-foreground hover:bg-primary/90`,
      destructive: `bg-destructive text-white hover:bg-destructive/90 focus-visible:ring-destructive/20 dark:focus-visible:ring-destructive/40 dark:bg-destructive/60`,
      outline: `border bg-background hover:bg-accent hover:text-accent-foreground dark:bg-input/30 dark:border-input dark:hover:bg-input/50`,
      secondary: `bg-secondary text-foreground hover:bg-secondary/80`,
      ghost: `hover:bg-foreground/5 dark:hover:bg-foreground/10 dark:hover:text-accent-foreground`,
      link: `text-primary underline-offset-4 hover:underline`
    },
    size: {
      default: `h-9 px-4 py-2 has-[>svg]:px-3`,
      sm: `h-6 rounded-sm gap-1.5 px-2 has-[>svg]:px-2`,
      lg: `h-10 rounded-md px-6 has-[>svg]:px-4`,
      icon: `size-9 rounded-sm h-6`
    }
  },
  defaultVariants: {
    variant: `default`,
    size: `default`
  }
});
function Button({
  className: e,
  variant: t,
  size: n,
  asChild: r = false,
  ...i
}) {
  return jsxRuntime.jsx(r ? jXt : `button`, {
    "data-slot": `button`,
    className: classNames(zXt({
      variant: t,
      size: n,
      className: e
    })),
    ...i
  });
}

typeof window < `u` && window.document && window.document.createElement;
function VN(e, t, {
  checkForDefaultPrevented: n = true
} = {}) {
  return function (r) {
    if (e?.(r), n === false || !r.defaultPrevented) return t?.(r);
  };
}

function createRadixContext(e, t) {
  let n = React.createContext(t),
    r = e => {
      let {
          children: t,
          ...r
        } = e,
        i = React.useMemo(() => r, Object.values(r));
      return <n.Provider value={i}>{t}</n.Provider>;
    };
  r.displayName = e + `Provider`;
  function i(r) {
    let i = React.useContext(n);
    if (i) return i;
    if (t !== void 0) return t;
    throw Error(`\`${r}\` must be used within \`${e}\``);
  }
  return [r, i];
}

function createContextScope(e, t = []) {
  let n = [];
  function r(t, r) {
    let i = React.createContext(r),
      a = n.length;
    n = [...n, r];
    let o = t => {
      let {
          scope: n,
          children: r,
          ...o
        } = t,
        s = n?.[e]?.[a] || i,
        c = React.useMemo(() => o, Object.values(o));
      return <s.Provider value={c}>{r}</s.Provider>;
    };
    o.displayName = t + `Provider`;
    function s(n, o) {
      let s = o?.[e]?.[a] || i,
        c = React.useContext(s);
      if (c) return c;
      if (r !== void 0) return r;
      throw Error(`\`${n}\` must be used within \`${t}\``);
    }
    return [o, s];
  }
  let i = () => {
    let t = n.map(e => React.createContext(e));
    return function (n) {
      let r = n?.[e] || t;
      return React.useMemo(() => ({
        [`__scope${e}`]: {
          ...n,
          [e]: r
        }
      }), [n, r]);
    };
  };
  return i.scopeName = e, [r, VXt(i, ...t)];
}

function VXt(...e) {
  let t = e[0];
  if (e.length === 1) return t;
  let n = () => {
    let n = e.map(e => ({
      useScope: e(),
      scopeName: e.scopeName
    }));
    return function (e) {
      let r = n.reduce((t, {
        useScope: n,
        scopeName: r
      }) => {
        let i = n(e)[`__scope${r}`];
        return {
          ...t,
          ...i
        };
      }, {});
      return React.useMemo(() => ({
        [`__scope${t.scopeName}`]: r
      }), [r]);
    };
  };
  return n.scopeName = t.scopeName, n;
}

var UN = globalThis?.document ? React.useLayoutEffect : () => {};
var HXt = React.useInsertionEffect || UN;
function WN({
  prop: e,
  defaultProp: t,
  onChange: n = () => {},
  caller: r
}) {
  let [i, a, o] = UXt({
      defaultProp: t,
      onChange: n
    }),
    s = e !== void 0,
    c = s ? e : i;
  {
    let t = React.useRef(e !== void 0);
    React.useEffect(() => {
      let e = t.current;
      e !== s && console.warn(`${r} is changing from ${e ? `controlled` : `uncontrolled`} to ${s ? `controlled` : `uncontrolled`}. Components should not switch from controlled to uncontrolled (or vice versa). Decide between using a controlled or uncontrolled value for the lifetime of the component.`), t.current = s;
    }, [s, r]);
  }
  return [c, React.useCallback(t => {
    if (s) {
      let n = WXt(t) ? t(e) : t;
      n !== e && o.current?.(n);
    } else a(t);
  }, [s, e, a, o])];
}

function UXt({
  defaultProp: e,
  onChange: t
}) {
  let [n, r] = React.useState(e),
    i = React.useRef(n),
    a = React.useRef(t);
  return HXt(() => {
    a.current = t;
  }, [t]), React.useEffect(() => {
    i.current !== n && (a.current?.(n), i.current = n);
  }, [n, i]), [n, r, a];
}

function WXt(e) {
  return typeof e == `function`;
}

var Primitive = [`a`, `button`, `div`, `form`, `h2`, `h3`, `img`, `input`, `label`, `li`, `nav`, `ol`, `p`, `select`, `span`, `svg`, `ul`].reduce((e, t) => {
  let n = createSlot(`Primitive.${t}`),
    r = React.forwardRef((e, r) => {
      let {
          asChild: i,
          ...a
        } = e,
        o = i ? n : t;
      return typeof window < `u` && (window[Symbol.for(`radix-ui`)] = true), jsxRuntime.jsx(o, {
        ...a,
        ref: r
      });
    });
  return r.displayName = `Primitive.${t}`, {
    ...e,
    [t]: r
  };
}, {});
function GXt(e, t) {
  e && Dh.flushSync(() => e.dispatchEvent(t));
}

function createCollection(e) {
  let t = e + `CollectionProvider`,
    [n, r] = createContextScope(t),
    [i, a] = n(t, {
      collectionRef: {
        current: null
      },
      itemMap: new Map()
    }),
    o = e => {
      let {
          scope: t,
          children: n
        } = e,
        r = React.useRef(null),
        a = React.useRef(new Map()).current;
      return jsxRuntime.jsx(i, {
        scope: t,
        itemMap: a,
        collectionRef: r,
        children: n
      });
    };
  o.displayName = t;
  let s = e + `CollectionSlot`,
    c = createSlot(s),
    l = React.forwardRef((e, t) => {
      let {
          scope: n,
          children: r
        } = e,
        i = RN(t, a(s, n).collectionRef);
      return jsxRuntime.jsx(c, {
        ref: i,
        children: r
      });
    });
  l.displayName = s;
  let u = e + `CollectionItemSlot`,
    d = `data-radix-collection-item`,
    f = createSlot(u),
    p = React.forwardRef((e, t) => {
      let {
          scope: n,
          children: r,
          ...i
        } = e,
        o = React.useRef(null),
        s = RN(t, o),
        c = a(u, n);
      return React.useEffect(() => (c.itemMap.set(o, {
        ref: o,
        ...i
      }), () => void c.itemMap.delete(o))), jsxRuntime.jsx(f, {
        [d]: ``,
        ref: s,
        children: r
      });
    });
  p.displayName = u;
  function m(t) {
    let n = a(e + `CollectionConsumer`, t);
    return React.useCallback(() => {
      let e = n.collectionRef.current;
      if (!e) return [];
      let t = Array.from(e.querySelectorAll(`[${d}]`));
      return Array.from(n.itemMap.values()).sort((e, n) => t.indexOf(e.ref.current) - t.indexOf(n.ref.current));
    }, [n.collectionRef, n.itemMap]);
  }
  return [{
    Provider: o,
    Slot: l,
    ItemSlot: p
  }, m, r];
}

var qXt = React.createContext(void 0);
function KN(e) {
  let t = React.useContext(qXt);
  return e || t || `ltr`;
}

function qN(e) {
  let t = React.useRef(e);
  return React.useEffect(() => {
    t.current = e;
  }), React.useMemo(() => (...e) => t.current?.(...e), []);
}

function JXt(e, t = globalThis?.document) {
  let n = qN(e);
  React.useEffect(() => {
    let e = e => {
      e.key === `Escape` && n(e);
    };
    return t.addEventListener(`keydown`, e, {
      capture: true
    }), () => t.removeEventListener(`keydown`, e, {
      capture: true
    });
  }, [n, t]);
}

var YXt = `DismissableLayer`;
var XXt = `dismissableLayer.update`;
var ZXt = `dismissableLayer.pointerDownOutside`;
var QXt = `dismissableLayer.focusOutside`;
var $Xt;
var eZt = React.createContext({
  layers: new Set(),
  layersWithOutsidePointerEventsDisabled: new Set(),
  branches: new Set()
});
var DismissableLayer = React.forwardRef((e, t) => {
  let {
      disableOutsidePointerEvents: n = false,
      onEscapeKeyDown: r,
      onPointerDownOutside: i,
      onFocusOutside: a,
      onInteractOutside: o,
      onDismiss: s,
      ...c
    } = e,
    l = React.useContext(eZt),
    [u, d] = React.useState(null),
    f = u?.ownerDocument ?? globalThis?.document,
    [, p] = React.useState({}),
    m = RN(t, e => d(e)),
    h = Array.from(l.layers),
    [g] = [...l.layersWithOutsidePointerEventsDisabled].slice(-1),
    _ = h.indexOf(g),
    v = u ? h.indexOf(u) : -1,
    y = l.layersWithOutsidePointerEventsDisabled.size > 0,
    b = v >= _,
    x = rZt(e => {
      let t = e.target,
        n = [...l.branches].some(e => e.contains(t));
      b && !n && (i?.(e), o?.(e), e.defaultPrevented || s?.());
    }, f),
    S = iZt(e => {
      let t = e.target;
      [...l.branches].some(e => e.contains(t)) || (a?.(e), o?.(e), e.defaultPrevented || s?.());
    }, f);
  return JXt(e => {
    v === l.layers.size - 1 && (r?.(e), !e.defaultPrevented && s && (e.preventDefault(), s()));
  }, f), React.useEffect(() => {
    if (u) return n && (l.layersWithOutsidePointerEventsDisabled.size === 0 && ($Xt = f.body.style.pointerEvents, f.body.style.pointerEvents = `none`), l.layersWithOutsidePointerEventsDisabled.add(u)), l.layers.add(u), aZt(), () => {
      n && l.layersWithOutsidePointerEventsDisabled.size === 1 && (f.body.style.pointerEvents = $Xt);
    };
  }, [u, f, n, l]), React.useEffect(() => () => {
    u && (l.layers.delete(u), l.layersWithOutsidePointerEventsDisabled.delete(u), aZt());
  }, [u, l]), React.useEffect(() => {
    let e = () => p({});
    return document.addEventListener(XXt, e), () => document.removeEventListener(XXt, e);
  }, []), <Primitive.div {...c} ref={m} style={{
    pointerEvents: y ? b ? `auto` : `none` : void 0,
    ...e.style
  }} onFocusCapture={VN(e.onFocusCapture, S.onFocusCapture)} onBlurCapture={VN(e.onBlurCapture, S.onBlurCapture)} onPointerDownCapture={VN(e.onPointerDownCapture, x.onPointerDownCapture)} />;
});
DismissableLayer.displayName = YXt;
var tZt = `DismissableLayerBranch`;
var DismissableBranch = React.forwardRef((e, t) => {
  let n = React.useContext(eZt),
    r = React.useRef(null),
    i = RN(t, r);
  return React.useEffect(() => {
    let e = r.current;
    if (e) return n.branches.add(e), () => {
      n.branches.delete(e);
    };
  }, [n.branches]), <Primitive.div {...e} ref={i} />;
});
DismissableBranch.displayName = tZt;
function rZt(e, t = globalThis?.document) {
  let n = qN(e),
    r = React.useRef(false),
    i = React.useRef(() => {});
  return React.useEffect(() => {
    let e = e => {
        if (e.target && !r.current) {
          let r = function () {
              oZt(ZXt, n, a, {
                discrete: true
              });
            },
            a = {
              originalEvent: e
            };
          e.pointerType === `touch` ? (t.removeEventListener(`click`, i.current), i.current = r, t.addEventListener(`click`, i.current, {
            once: true
          })) : r();
        } else t.removeEventListener(`click`, i.current);
        r.current = false;
      },
      a = window.setTimeout(() => {
        t.addEventListener(`pointerdown`, e);
      }, 0);
    return () => {
      window.clearTimeout(a), t.removeEventListener(`pointerdown`, e), t.removeEventListener(`click`, i.current);
    };
  }, [t, n]), {
    onPointerDownCapture: () => r.current = true
  };
}

function iZt(e, t = globalThis?.document) {
  let n = qN(e),
    r = React.useRef(false);
  return React.useEffect(() => {
    let e = e => {
      e.target && !r.current && oZt(QXt, n, {
        originalEvent: e
      }, {
        discrete: false
      });
    };
    return t.addEventListener(`focusin`, e), () => t.removeEventListener(`focusin`, e);
  }, [t, n]), {
    onFocusCapture: () => r.current = true,
    onBlurCapture: () => r.current = false
  };
}

function aZt() {
  let e = new CustomEvent(XXt);
  document.dispatchEvent(e);
}

function oZt(e, t, n, {
  discrete: r
}) {
  let i = n.originalEvent.target,
    a = new CustomEvent(e, {
      bubbles: false,
      cancelable: true,
      detail: n
    });
  t && i.addEventListener(e, t, {
    once: true
  }), r ? GXt(i, a) : i.dispatchEvent(a);
}

var sZt = 0;
function cZt() {
  React.useEffect(() => {
    let e = document.querySelectorAll(`[data-radix-focus-guard]`);
    return document.body.insertAdjacentElement(`afterbegin`, e[0] ?? lZt()), document.body.insertAdjacentElement(`beforeend`, e[1] ?? lZt()), sZt++, () => {
      sZt === 1 && document.querySelectorAll(`[data-radix-focus-guard]`).forEach(e => e.remove()), sZt--;
    };
  }, []);
}

function lZt() {
  let e = document.createElement(`span`);
  return e.setAttribute(`data-radix-focus-guard`, ``), e.tabIndex = 0, e.style.outline = `none`, e.style.opacity = `0`, e.style.position = `fixed`, e.style.pointerEvents = `none`, e;
}

var uZt = `focusScope.autoFocusOnMount`;
var dZt = `focusScope.autoFocusOnUnmount`;
var fZt = {
  bubbles: false,
  cancelable: true
};
var pZt = `FocusScope`;
var FocusScope = React.forwardRef((e, t) => {
  let {
      loop: n = false,
      trapped: r = false,
      onMountAutoFocus: i,
      onUnmountAutoFocus: a,
      ...o
    } = e,
    [s, c] = React.useState(null),
    l = qN(i),
    u = qN(a),
    d = React.useRef(null),
    f = RN(t, e => c(e)),
    p = React.useRef({
      paused: false,
      pause() {
        this.paused = true;
      },
      resume() {
        this.paused = false;
      }
    }).current;
  React.useEffect(() => {
    if (r) {
      let e = function (e) {
          if (p.paused || !s) return;
          let t = e.target;
          s.contains(t) ? d.current = t : XN(d.current, {
            select: true
          });
        },
        t = function (e) {
          if (p.paused || !s) return;
          let t = e.relatedTarget;
          t !== null && (s.contains(t) || XN(d.current, {
            select: true
          }));
        },
        n = function (e) {
          if (document.activeElement === document.body) for (let t of e) t.removedNodes.length > 0 && XN(s);
        };
      document.addEventListener(`focusin`, e), document.addEventListener(`focusout`, t);
      let r = new MutationObserver(n);
      return s && r.observe(s, {
        childList: true,
        subtree: true
      }), () => {
        document.removeEventListener(`focusin`, e), document.removeEventListener(`focusout`, t), r.disconnect();
      };
    }
  }, [r, s, p.paused]), React.useEffect(() => {
    if (s) {
      bZt.add(p);
      let e = document.activeElement;
      if (!s.contains(e)) {
        let t = new CustomEvent(uZt, fZt);
        s.addEventListener(uZt, l), s.dispatchEvent(t), t.defaultPrevented || (mZt(CZt(gZt(s)), {
          select: true
        }), document.activeElement === e && XN(s));
      }
      return () => {
        s.removeEventListener(uZt, l), setTimeout(() => {
          let t = new CustomEvent(dZt, fZt);
          s.addEventListener(dZt, u), s.dispatchEvent(t), t.defaultPrevented || XN(e ?? document.body, {
            select: true
          }), s.removeEventListener(dZt, u), bZt.remove(p);
        }, 0);
      };
    }
  }, [s, l, u, p]);
  let m = React.useCallback(e => {
    if (!n && !r || p.paused) return;
    let t = e.key === `Tab` && !e.altKey && !e.ctrlKey && !e.metaKey,
      i = document.activeElement;
    if (t && i) {
      let t = e.currentTarget,
        [r, a] = hZt(t);
      r && a ? !e.shiftKey && i === a ? (e.preventDefault(), n && XN(r, {
        select: true
      })) : e.shiftKey && i === r && (e.preventDefault(), n && XN(a, {
        select: true
      })) : i === t && e.preventDefault();
    }
  }, [n, r, p.paused]);
  return <Primitive.div tabIndex={-1} {...o} ref={f} onKeyDown={m} />;
});
FocusScope.displayName = pZt;
function mZt(e, {
  select: t = false
} = {}) {
  let n = document.activeElement;
  for (let r of e) if (XN(r, {
    select: t
  }), document.activeElement !== n) return;
}

function hZt(e) {
  let t = gZt(e);
  return [_Zt(t, e), _Zt(t.reverse(), e)];
}

function gZt(e) {
  let t = [],
    n = document.createTreeWalker(e, NodeFilter.SHOW_ELEMENT, {
      acceptNode: e => {
        let t = e.tagName === `INPUT` && e.type === `hidden`;
        return e.disabled || e.hidden || t ? NodeFilter.FILTER_SKIP : e.tabIndex >= 0 ? NodeFilter.FILTER_ACCEPT : NodeFilter.FILTER_SKIP;
      }
    });
  for (; n.nextNode();) t.push(n.currentNode);
  return t;
}

function _Zt(e, t) {
  for (let n of e) if (!vZt(n, {
    upTo: t
  })) return n;
}

function vZt(e, {
  upTo: t
}) {
  if (getComputedStyle(e).visibility === `hidden`) return true;
  for (; e;) {
    if (t !== void 0 && e === t) return false;
    if (getComputedStyle(e).display === `none`) return true;
    e = e.parentElement;
  }
  return false;
}

function yZt(e) {
  return e instanceof HTMLInputElement && `select` in e;
}

function XN(e, {
  select: t = false
} = {}) {
  if (e && e.focus) {
    let n = document.activeElement;
    e.focus({
      preventScroll: true
    }), e !== n && yZt(e) && t && e.select();
  }
}

var bZt = xZt();
function xZt() {
  let e = [];
  return {
    add(t) {
      let n = e[0];
      t !== n && n?.pause(), e = SZt(e, t), e.unshift(t);
    },
    remove(t) {
      e = SZt(e, t), e[0]?.resume();
    }
  };
}

function SZt(e, t) {
  let n = [...e],
    r = n.indexOf(t);
  return r !== -1 && n.splice(r, 1), n;
}

function CZt(e) {
  return e.filter(e => e.tagName !== `A`);
}

var wZt = React.useId || (() => void 0);
var TZt = 0;
function ZN(e) {
  let [t, n] = React.useState(wZt());
  return UN(() => {
    e || n(e => e ?? String(TZt++));
  }, [e]), e || (t ? `radix-${t}` : ``);
}

var EZt = `Arrow`;
var ArrowPrimitive = React.forwardRef((e, t) => {
  let {
    children: n,
    width: r = 10,
    height: i = 5,
    ...a
  } = e;
  return <Primitive.svg {...a} ref={t} width={r} height={i} viewBox="0 0 30 10" preserveAspectRatio="none">{e.asChild ? n : <polygon points="0,0 30,0 15,10" />}</Primitive.svg>;
});
ArrowPrimitive.displayName = EZt;
var Arrow = ArrowPrimitive;
function kZt(e) {
  let [t, n] = React.useState(void 0);
  return UN(() => {
    if (e) {
      n({
        width: e.offsetWidth,
        height: e.offsetHeight
      });
      let t = new ResizeObserver(t => {
        if (!Array.isArray(t) || !t.length) return;
        let r = t[0],
          i,
          a;
        if (`borderBoxSize` in r) {
          let e = r.borderBoxSize,
            t = Array.isArray(e) ? e[0] : e;
          i = t.inlineSize, a = t.blockSize;
        } else i = e.offsetWidth, a = e.offsetHeight;
        n({
          width: i,
          height: a
        });
      });
      return t.observe(e, {
        box: `border-box`
      }), () => t.unobserve(e);
    }
    n(void 0);
  }, [e]), t;
}

var AZt = `Popper`;
var [jZt, QN] = createContextScope(AZt);
var [MZt, NZt] = jZt(AZt);
var PopperRoot = e => {
  let {
      __scopePopper: t,
      children: n
    } = e,
    [r, i] = React.useState(null);
  return <MZt scope={t} anchor={r} onAnchorChange={i}>{n}</MZt>;
};
PopperRoot.displayName = AZt;
var FZt = `PopperAnchor`;
var PopperAnchor = React.forwardRef((e, t) => {
  let {
      __scopePopper: n,
      virtualRef: r,
      ...i
    } = e,
    a = NZt(FZt, n),
    o = React.useRef(null),
    s = RN(t, o),
    c = React.useRef(null);
  return React.useEffect(() => {
    let e = c.current;
    c.current = r?.current || o.current, e !== c.current && a.onAnchorChange(c.current);
  }), r ? null : <Primitive.div {...i} ref={s} />;
});
PopperAnchor.displayName = FZt;
var LZt = `PopperContent`;
var [RZt, zZt] = jZt(LZt);
var PopperContent = React.forwardRef((e, t) => {
  let {
      __scopePopper: n,
      side: r = `bottom`,
      sideOffset: i = 0,
      align: a = `center`,
      alignOffset: o = 0,
      arrowPadding: s = 0,
      avoidCollisions: c = true,
      collisionBoundary: l = [],
      collisionPadding: u = 0,
      sticky: d = `partial`,
      hideWhenDetached: f = false,
      updatePositionStrategy: p = `optimized`,
      onPlaced: m,
      ...h
    } = e,
    g = NZt(LZt, n),
    [_, v] = React.useState(null),
    y = RN(t, e => v(e)),
    [b, x] = React.useState(null),
    S = kZt(b),
    C = S?.width ?? 0,
    w = S?.height ?? 0,
    T = r + (a === `center` ? `` : `-` + a),
    E = typeof u == `number` ? u : {
      top: 0,
      right: 0,
      bottom: 0,
      left: 0,
      ...u
    },
    D = Array.isArray(l) ? l : [l],
    O = D.length > 0,
    k = {
      padding: E,
      boundary: D.filter(WZt),
      altBoundary: O
    },
    {
      refs: A,
      floatingStyles: j,
      placement: M,
      isPositioned: N,
      middlewareData: P
    } = dce({
      strategy: `fixed`,
      placement: T,
      whileElementsMounted: (...e) => $se(...e, {
        animationFrame: p === `always`
      }),
      elements: {
        reference: g.anchor
      },
      middleware: [pce({
        mainAxis: i + w,
        alignmentAxis: o
      }), c && mce({
        mainAxis: true,
        crossAxis: false,
        limiter: d === `partial` ? hce() : void 0,
        ...k
      }), c && gce({
        ...k
      }), _ce({
        ...k,
        apply: ({
          elements: e,
          rects: t,
          availableWidth: n,
          availableHeight: r
        }) => {
          let {
              width: i,
              height: a
            } = t.reference,
            o = e.floating.style;
          o.setProperty(`--radix-popper-available-width`, `${n}px`), o.setProperty(`--radix-popper-available-height`, `${r}px`), o.setProperty(`--radix-popper-anchor-width`, `${i}px`), o.setProperty(`--radix-popper-anchor-height`, `${a}px`);
        }
      }), b && yce({
        element: b,
        padding: s
      }), GZt({
        arrowWidth: C,
        arrowHeight: w
      }), f && vce({
        strategy: `referenceHidden`,
        ...k
      })]
    }),
    [F, I] = KZt(M),
    L = qN(m);
  UN(() => {
    N && L?.();
  }, [N, L]);
  let ee = P.arrow?.x,
    te = P.arrow?.y,
    R = P.arrow?.centerOffset !== 0,
    [ne, re] = React.useState();
  return UN(() => {
    _ && re(window.getComputedStyle(_).zIndex);
  }, [_]), <div ref={A.setFloating} data-radix-popper-content-wrapper="" style={{
    ...j,
    transform: N ? j.transform : `translate(0, -200%)`,
    minWidth: `max-content`,
    zIndex: ne,
    "--radix-popper-transform-origin": [P.transformOrigin?.x, P.transformOrigin?.y].join(` `),
    ...(P.hide?.referenceHidden && {
      visibility: `hidden`,
      pointerEvents: `none`
    })
  }} dir={e.dir}><RZt scope={n} placedSide={F} onArrowChange={x} arrowX={ee} arrowY={te} shouldHideArrow={R}><Primitive.div data-side={F} data-align={I} {...h} ref={y} style={{
        ...h.style,
        animation: N ? void 0 : `none`
      }} /></RZt></div>;
});
PopperContent.displayName = LZt;
var VZt = `PopperArrow`;
var HZt = {
  top: `bottom`,
  right: `left`,
  bottom: `top`,
  left: `right`
};
var PopperArrow = React.forwardRef(function (e, t) {
  let {
      __scopePopper: n,
      ...r
    } = e,
    i = zZt(VZt, n),
    a = HZt[i.placedSide];
  return <span ref={i.onArrowChange} style={{
    position: `absolute`,
    left: i.arrowX,
    top: i.arrowY,
    [a]: 0,
    transformOrigin: {
      top: ``,
      right: `0 0`,
      bottom: `center 0`,
      left: `100% 0`
    }[i.placedSide],
    transform: {
      top: `translateY(100%)`,
      right: `translateY(50%) rotate(90deg) translateX(-50%)`,
      bottom: `rotate(180deg)`,
      left: `translateY(50%) rotate(-90deg) translateX(50%)`
    }[i.placedSide],
    visibility: i.shouldHideArrow ? `hidden` : void 0
  }}><Arrow {...r} ref={t} style={{
      ...r.style,
      display: `block`
    }} /></span>;
});
PopperArrow.displayName = VZt;
function WZt(e) {
  return e !== null;
}

var GZt = e => ({
  name: `transformOrigin`,
  options: e,
  fn(t) {
    let {
        placement: n,
        rects: r,
        middlewareData: i
      } = t,
      a = i.arrow?.centerOffset !== 0,
      o = a ? 0 : e.arrowWidth,
      s = a ? 0 : e.arrowHeight,
      [c, l] = KZt(n),
      u = {
        start: `0%`,
        center: `50%`,
        end: `100%`
      }[l],
      d = (i.arrow?.x ?? 0) + o / 2,
      f = (i.arrow?.y ?? 0) + s / 2,
      p = ``,
      m = ``;
    return c === `bottom` ? (p = a ? u : `${d}px`, m = `${-s}px`) : c === `top` ? (p = a ? u : `${d}px`, m = `${r.floating.height + s}px`) : c === `right` ? (p = `${-s}px`, m = a ? u : `${f}px`) : c === `left` && (p = `${r.floating.width + s}px`, m = a ? u : `${f}px`), {
      data: {
        x: p,
        y: m
      }
    };
  }
});
function KZt(e) {
  let [t, n = `center`] = e.split(`-`);
  return [t, n];
}

var Popper = PopperRoot;
var PopperAnchorSlot = PopperAnchor;
var PopperBody = PopperContent;
var PopperPointer = PopperArrow;
var ZZt = `Portal`;
var RadixPortal = React.forwardRef((e, t) => {
  let {
      container: n,
      ...r
    } = e,
    [i, a] = React.useState(false);
  UN(() => a(true), []);
  let o = n || i && globalThis?.document?.body;
  return o ? Dh.createPortal(<Primitive.div {...r} ref={t} />, o) : null;
});
RadixPortal.displayName = ZZt;
function QZt(e, t) {
  return React.useReducer((e, n) => t[e][n] ?? e, e);
}

var Presence = e => {
  let {
      present: t,
      children: n
    } = e,
    r = $Zt(t),
    i = typeof n == `function` ? n({
      present: r.isPresent
    }) : React.Children.only(n),
    a = RN(r.ref, eQt(i));
  return typeof n == `function` || r.isPresent ? React.cloneElement(i, {
    ref: a
  }) : null;
};
Presence.displayName = `Presence`;
function $Zt(e) {
  let [t, n] = React.useState(),
    r = React.useRef(null),
    i = React.useRef(e),
    a = React.useRef(`none`),
    [o, s] = QZt(e ? `mounted` : `unmounted`, {
      mounted: {
        UNMOUNT: `unmounted`,
        ANIMATION_OUT: `unmountSuspended`
      },
      unmountSuspended: {
        MOUNT: `mounted`,
        ANIMATION_END: `unmounted`
      },
      unmounted: {
        MOUNT: `mounted`
      }
    });
  return React.useEffect(() => {
    let e = tP(r.current);
    a.current = o === `mounted` ? e : `none`;
  }, [o]), UN(() => {
    let t = r.current,
      n = i.current;
    if (n !== e) {
      let r = a.current,
        o = tP(t);
      e ? s(`MOUNT`) : o === `none` || t?.display === `none` ? s(`UNMOUNT`) : s(n && r !== o ? `ANIMATION_OUT` : `UNMOUNT`), i.current = e;
    }
  }, [e, s]), UN(() => {
    if (t) {
      let e,
        n = t.ownerDocument.defaultView ?? window,
        o = a => {
          let o = tP(r.current).includes(CSS.escape(a.animationName));
          if (a.target === t && o && (s(`ANIMATION_END`), !i.current)) {
            let r = t.style.animationFillMode;
            t.style.animationFillMode = `forwards`, e = n.setTimeout(() => {
              t.style.animationFillMode === `forwards` && (t.style.animationFillMode = r);
            });
          }
        },
        c = e => {
          e.target === t && (a.current = tP(r.current));
        };
      return t.addEventListener(`animationstart`, c), t.addEventListener(`animationcancel`, o), t.addEventListener(`animationend`, o), () => {
        n.clearTimeout(e), t.removeEventListener(`animationstart`, c), t.removeEventListener(`animationcancel`, o), t.removeEventListener(`animationend`, o);
      };
    }
    s(`ANIMATION_END`);
  }, [t, s]), {
    isPresent: [`mounted`, `unmountSuspended`].includes(o),
    ref: React.useCallback(e => {
      r.current = e ? getComputedStyle(e) : null, n(e);
    }, [])
  };
}

function tP(e) {
  return e?.animationName || `none`;
}

function eQt(e) {
  let t = Object.getOwnPropertyDescriptor(e.props, `ref`)?.get,
    n = t && `isReactWarning` in t && t.isReactWarning;
  return n ? e.ref : (t = Object.getOwnPropertyDescriptor(e, `ref`)?.get, n = t && `isReactWarning` in t && t.isReactWarning, n ? e.props.ref : e.props.ref || e.ref);
}

var tQt = `rovingFocusGroup.onEntryFocus`;
var nQt = {
  bubbles: false,
  cancelable: true
};
var nP = `RovingFocusGroup`;
var [rQt, iQt, aQt] = createCollection(nP);
var [oQt, rP] = createContextScope(nP, [aQt]);
var [sQt, cQt] = oQt(nP);
var RovingFocusGroup = React.forwardRef((e, t) => <rQt.Provider scope={e.__scopeRovingFocusGroup}><rQt.Slot scope={e.__scopeRovingFocusGroup}><RovingFocusGroupImpl {...e} ref={t} /></rQt.Slot></rQt.Provider>);
RovingFocusGroup.displayName = nP;
var RovingFocusGroupImpl = React.forwardRef((e, t) => {
  let {
      __scopeRovingFocusGroup: n,
      orientation: r,
      loop: i = false,
      dir: a,
      currentTabStopId: o,
      defaultCurrentTabStopId: s,
      onCurrentTabStopIdChange: c,
      onEntryFocus: l,
      preventScrollOnEntryFocus: u = false,
      ...d
    } = e,
    f = React.useRef(null),
    p = RN(t, f),
    m = KN(a),
    [h, g] = WN({
      prop: o,
      defaultProp: s ?? null,
      onChange: c,
      caller: nP
    }),
    [_, v] = React.useState(false),
    y = qN(l),
    b = iQt(n),
    x = React.useRef(false),
    [S, C] = React.useState(0);
  return React.useEffect(() => {
    let e = f.current;
    if (e) return e.addEventListener(tQt, y), () => e.removeEventListener(tQt, y);
  }, [y]), jsxRuntime.jsx(sQt, {
    scope: n,
    orientation: r,
    dir: m,
    loop: i,
    currentTabStopId: h,
    onItemFocus: React.useCallback(e => g(e), [g]),
    onItemShiftTab: React.useCallback(() => v(true), []),
    onFocusableItemAdd: React.useCallback(() => C(e => e + 1), []),
    onFocusableItemRemove: React.useCallback(() => C(e => e - 1), []),
    children: <Primitive.div tabIndex={_ || S === 0 ? -1 : 0} data-orientation={r} {...d} ref={p} style={{
      outline: `none`,
      ...e.style
    }} onMouseDown={VN(e.onMouseDown, () => {
      x.current = true;
    })} onFocus={VN(e.onFocus, e => {
      let t = !x.current;
      if (e.target === e.currentTarget && t && !_) {
        let t = new CustomEvent(tQt, nQt);
        if (e.currentTarget.dispatchEvent(t), !t.defaultPrevented) {
          let e = b().filter(e => e.focusable);
          gQt([e.find(e => e.active), e.find(e => e.id === h), ...e].filter(Boolean).map(e => e.ref.current), u);
        }
      }
      x.current = false;
    })} onBlur={VN(e.onBlur, () => v(false))} />
  });
});
var dQt = `RovingFocusGroupItem`;
var RovingFocusItem = React.forwardRef((e, t) => {
  let {
      __scopeRovingFocusGroup: n,
      focusable: r = true,
      active: i = false,
      tabStopId: a,
      children: o,
      ...s
    } = e,
    c = ZN(),
    l = a || c,
    u = cQt(dQt, n),
    d = u.currentTabStopId === l,
    f = iQt(n),
    {
      onFocusableItemAdd: p,
      onFocusableItemRemove: m,
      currentTabStopId: h
    } = u;
  return React.useEffect(() => {
    if (r) return p(), () => m();
  }, [r, p, m]), <rQt.ItemSlot scope={n} id={l} focusable={r} active={i}><Primitive.span tabIndex={d ? 0 : -1} data-orientation={u.orientation} {...s} ref={t} onMouseDown={VN(e.onMouseDown, e => {
      r ? u.onItemFocus(l) : e.preventDefault();
    })} onFocus={VN(e.onFocus, () => u.onItemFocus(l))} onKeyDown={VN(e.onKeyDown, e => {
      if (e.key === `Tab` && e.shiftKey) {
        u.onItemShiftTab();
        return;
      }
      if (e.target !== e.currentTarget) return;
      let t = hQt(e, u.orientation, u.dir);
      if (t !== void 0) {
        if (e.metaKey || e.ctrlKey || e.altKey || e.shiftKey) return;
        e.preventDefault();
        let n = f().filter(e => e.focusable).map(e => e.ref.current);
        if (t === `last`) n.reverse();else if (t === `prev` || t === `next`) {
          t === `prev` && n.reverse();
          let r = n.indexOf(e.currentTarget);
          n = u.loop ? _Qt(n, r + 1) : n.slice(r + 1);
        }
        setTimeout(() => gQt(n));
      }
    })}>{typeof o == `function` ? o({
        isCurrentTabStop: d,
        hasTabStop: h != null
      }) : o}</Primitive.span></rQt.ItemSlot>;
});
RovingFocusItem.displayName = dQt;
var pQt = {
  ArrowLeft: `prev`,
  ArrowUp: `prev`,
  ArrowRight: `next`,
  ArrowDown: `next`,
  PageUp: `first`,
  Home: `first`,
  PageDown: `last`,
  End: `last`
};
function mQt(e, t) {
  return t === `rtl` ? e === `ArrowLeft` ? `ArrowRight` : e === `ArrowRight` ? `ArrowLeft` : e : e;
}

function hQt(e, t, n) {
  let r = mQt(e.key, n);
  if (!(t === `vertical` && [`ArrowLeft`, `ArrowRight`].includes(r)) && !(t === `horizontal` && [`ArrowUp`, `ArrowDown`].includes(r))) return pQt[r];
}

function gQt(e, t = false) {
  let n = document.activeElement;
  for (let r of e) if (r === n || (r.focus({
    preventScroll: t
  }), document.activeElement !== n)) return;
}

function _Qt(e, t) {
  return e.map((n, r) => e[(t + r) % e.length]);
}

var RovingGroup = RovingFocusGroup;
var RovingItem = RovingFocusItem;
var bQt = function (e) {
  return typeof document > `u` ? null : (Array.isArray(e) ? e[0] : e).ownerDocument.body;
};
var iP = new WeakMap();
var aP = new WeakMap();
var oP = {};
var xQt = 0;
var SQt = function (e) {
  return e && (e.host || SQt(e.parentNode));
};
var CQt = function (e, t) {
  return t.map(function (t) {
    if (e.contains(t)) return t;
    var n = SQt(t);
    return n && e.contains(n) ? n : (console.error(`aria-hidden`, t, `in not contained inside`, e, `. Doing nothing`), null);
  }).filter(function (e) {
    return !!e;
  });
};
var wQt = function (e, t, n, r) {
  var i = CQt(t, Array.isArray(e) ? e : [e]);
  oP[n] || (oP[n] = new WeakMap());
  var a = oP[n],
    o = [],
    s = new Set(),
    c = new Set(i),
    l = function (e) {
      e && !s.has(e) && (s.add(e), l(e.parentNode));
    };
  i.forEach(l);
  var u = function (e) {
    e && !c.has(e) && Array.prototype.forEach.call(e.children, function (e) {
      if (s.has(e)) u(e);else try {
        var t = e.getAttribute(r),
          i = t !== null && t !== `false`,
          c = (iP.get(e) || 0) + 1,
          l = (a.get(e) || 0) + 1;
        iP.set(e, c), a.set(e, l), o.push(e), c === 1 && i && aP.set(e, true), l === 1 && e.setAttribute(n, `true`), i || e.setAttribute(r, `true`);
      } catch (t) {
        console.error(`aria-hidden: cannot operate on `, e, t);
      }
    });
  };
  return u(t), s.clear(), xQt++, function () {
    o.forEach(function (e) {
      var t = iP.get(e) - 1,
        i = a.get(e) - 1;
      iP.set(e, t), a.set(e, i), t || (aP.has(e) || e.removeAttribute(r), aP.delete(e)), i || e.removeAttribute(n);
    }), xQt--, xQt || (iP = new WeakMap(), iP = new WeakMap(), aP = new WeakMap(), oP = {});
  };
};
var TQt = function (e, t, n) {
  n === void 0 && (n = `data-aria-hidden`);
  var r = Array.from(Array.isArray(e) ? e : [e]),
    i = t || bQt(e);
  return i ? (r.push.apply(r, Array.from(i.querySelectorAll(`[aria-live], script`))), wQt(r, i, n, `aria-hidden`)) : function () {
    return null;
  };
};
var sP = function () {
  return sP = Object.assign || function (e) {
    for (var t, n = 1, r = arguments.length; n < r; n++) for (var i in t = arguments[n], t) Object.prototype.hasOwnProperty.call(t, i) && (e[i] = t[i]);
    return e;
  }, sP.apply(this, arguments);
};
function EQt(e, t) {
  var n = {};
  for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && t.indexOf(r) < 0 && (n[r] = e[r]);
  if (e != null && typeof Object.getOwnPropertySymbols == `function`) for (var i = 0, r = Object.getOwnPropertySymbols(e); i < r.length; i++) t.indexOf(r[i]) < 0 && Object.prototype.propertyIsEnumerable.call(e, r[i]) && (n[r[i]] = e[r[i]]);
  return n;
}

function DQt(e, t, n) {
  if (n || arguments.length === 2) for (var r = 0, i = t.length, a; r < i; r++) (a || !(r in t)) && (a ||= Array.prototype.slice.call(t, 0, r), a[r] = t[r]);
  return e.concat(a || Array.prototype.slice.call(t));
}

var cP = `right-scroll-bar-position`;
var lP = `width-before-scroll-bar`;
var OQt = `with-scroll-bars-hidden`;
var kQt = `--removed-body-scroll-bar-size`;
function AQt(e, t) {
  return typeof e == `function` ? e(t) : e && (e.current = t), e;
}

function jQt(e, t) {
  var n = React.useState(function () {
    return {
      value: e,
      callback: t,
      facade: {
        get current() {
          return n.value;
        },
        set current(e) {
          var t = n.value;
          t !== e && (n.value = e, n.callback(e, t));
        }
      }
    };
  })[0];
  return n.callback = t, n.facade;
}

var MQt = typeof window < `u` ? React.useLayoutEffect : React.useEffect;
var NQt = new WeakMap();
function PQt(e, t) {
  var n = jQt(t || null, function (t) {
    return e.forEach(function (e) {
      return AQt(e, t);
    });
  });
  return MQt(function () {
    var t = NQt.get(n);
    if (t) {
      var r = new Set(t),
        i = new Set(e),
        a = n.current;
      r.forEach(function (e) {
        i.has(e) || AQt(e, null);
      }), i.forEach(function (e) {
        r.has(e) || AQt(e, a);
      });
    }
    NQt.set(n, e);
  }, [e]), n;
}

function FQt(e) {
  return e;
}

function IQt(e, t) {
  t === void 0 && (t = FQt);
  var n = [],
    r = false;
  return {
    read: function () {
      if (r) throw Error("Sidecar: could not `read` from an `assigned` medium. `read` could be used only with `useMedium`.");
      return n.length ? n[n.length - 1] : e;
    },
    useMedium: function (e) {
      var i = t(e, r);
      return n.push(i), function () {
        n = n.filter(function (e) {
          return e !== i;
        });
      };
    },
    assignSyncMedium: function (e) {
      for (r = true; n.length;) {
        var t = n;
        n = [], t.forEach(e);
      }
      n = {
        push: function (t) {
          return e(t);
        },
        filter: function () {
          return n;
        }
      };
    },
    assignMedium: function (e) {
      r = true;
      var t = [];
      if (n.length) {
        var i = n;
        n = [], i.forEach(e), t = n;
      }
      var a = function () {
          var n = t;
          t = [], n.forEach(e);
        },
        o = function () {
          return Promise.resolve().then(a);
        };
      o(), n = {
        push: function (e) {
          t.push(e), o();
        },
        filter: function (e) {
          return t = t.filter(e), n;
        }
      };
    }
  };
}

function LQt(e) {
  e === void 0 && (e = {});
  var t = IQt(null);
  return t.options = sP({
    async: true,
    ssr: false
  }, e), t;
}

var RQt = function (e) {
  var t = e.sideCar,
    n = EQt(e, [`sideCar`]);
  if (!t) throw Error("Sidecar: please provide `sideCar` property to import the right car");
  var r = t.read();
  if (!r) throw Error(`Sidecar medium not found`);
  return React.createElement(r, sP({}, n));
};
RQt.isSideCarExport = true;
function zQt(e, t) {
  return e.useMedium(t), RQt;
}

var BQt = LQt();
var VQt = function () {};
var uP = React.forwardRef(function (e, t) {
  var n = React.useRef(null),
    r = React.useState({
      onScrollCapture: VQt,
      onWheelCapture: VQt,
      onTouchMoveCapture: VQt
    }),
    i = r[0],
    a = r[1],
    o = e.forwardProps,
    s = e.children,
    c = e.className,
    l = e.removeScrollBar,
    u = e.enabled,
    d = e.shards,
    f = e.sideCar,
    p = e.noRelative,
    m = e.noIsolation,
    h = e.inert,
    g = e.allowPinchZoom,
    _ = e.as,
    v = _ === void 0 ? `div` : _,
    y = e.gapMode,
    b = EQt(e, [`forwardProps`, `children`, `className`, `removeScrollBar`, `enabled`, `shards`, `sideCar`, `noRelative`, `noIsolation`, `inert`, `allowPinchZoom`, `as`, `gapMode`]),
    x = f,
    S = PQt([n, t]),
    C = sP(sP({}, b), i);
  return React.createElement(React.Fragment, null, u && React.createElement(x, {
    sideCar: BQt,
    removeScrollBar: l,
    shards: d,
    noRelative: p,
    noIsolation: m,
    inert: h,
    setCallbacks: a,
    allowPinchZoom: !!g,
    lockRef: n,
    gapMode: y
  }), o ? React.cloneElement(React.Children.only(s), sP(sP({}, C), {
    ref: S
  })) : React.createElement(v, sP({}, C, {
    className: c,
    ref: S
  }), s));
});
uP.defaultProps = {
  enabled: true,
  removeScrollBar: true,
  inert: false
}, uP.classNames = {
  fullWidth: lP,
  zeroRight: cP
};
var HQt = function () {
  if (typeof __webpack_nonce__ < `u`) return __webpack_nonce__;
};
function UQt() {
  if (!document) return null;
  var e = document.createElement(`style`);
  e.type = `text/css`;
  var t = HQt();
  return t && e.setAttribute(`nonce`, t), e;
}

function WQt(e, t) {
  e.styleSheet ? e.styleSheet.cssText = t : e.appendChild(document.createTextNode(t));
}

function GQt(e) {
  (document.head || document.getElementsByTagName(`head`)[0]).appendChild(e);
}

var KQt = function () {
  var e = 0,
    t = null;
  return {
    add: function (n) {
      e == 0 && (t = UQt()) && (WQt(t, n), GQt(t)), e++;
    },
    remove: function () {
      e--, !e && t && (t.parentNode && t.parentNode.removeChild(t), t = null);
    }
  };
};
var qQt = function () {
  var e = KQt();
  return function (t, n) {
    React.useEffect(function () {
      return e.add(t), function () {
        e.remove();
      };
    }, [t && n]);
  };
};
var JQt = function () {
  var e = qQt();
  return function (t) {
    return e(t.styles, t.dynamic), null;
  };
};
var YQt = {
  left: 0,
  top: 0,
  right: 0,
  gap: 0
};
var XQt = function (e) {
  return parseInt(e || ``, 10) || 0;
};
var ZQt = function (e) {
  var t = window.getComputedStyle(document.body),
    n = t[e === `padding` ? `paddingLeft` : `marginLeft`],
    r = t[e === `padding` ? `paddingTop` : `marginTop`],
    i = t[e === `padding` ? `paddingRight` : `marginRight`];
  return [XQt(n), XQt(r), XQt(i)];
};
var QQt = function (e) {
  if (e === void 0 && (e = `margin`), typeof window > `u`) return YQt;
  var t = ZQt(e),
    n = document.documentElement.clientWidth,
    r = window.innerWidth;
  return {
    left: t[0],
    top: t[1],
    right: t[2],
    gap: Math.max(0, r - n + t[2] - t[0])
  };
};
var $Qt = JQt();
var dP = `data-scroll-locked`;
var e$t = function (e, t, n, r) {
  var i = e.left,
    a = e.top,
    o = e.right,
    s = e.gap;
  return n === void 0 && (n = `margin`), `
  .${OQt} {
   overflow: hidden ${r};
   padding-right: ${s}px ${r};
  }
  body[${dP}] {
    overflow: hidden ${r};
    overscroll-behavior: contain;
    ${[t && `position: relative ${r};`, n === `margin` && `
    padding-left: ${i}px;
    padding-top: ${a}px;
    padding-right: ${o}px;
    margin-left:0;
    margin-top:0;
    margin-right: ${s}px ${r};
    `, n === `padding` && `padding-right: ${s}px ${r};`].filter(Boolean).join(``)}
  }
  
  .${cP} {
    right: ${s}px ${r};
  }
  
  .${lP} {
    margin-right: ${s}px ${r};
  }
  
  .${cP} .${cP} {
    right: 0 ${r};
  }
  
  .${lP} .${lP} {
    margin-right: 0 ${r};
  }
  
  body[${dP}] {
    ${kQt}: ${s}px;
  }
`;
};
var t$t = function () {
  var e = parseInt(document.body.getAttribute(`data-scroll-locked`) || `0`, 10);
  return isFinite(e) ? e : 0;
};
var n$t = function () {
  React.useEffect(function () {
    return document.body.setAttribute(dP, (t$t() + 1).toString()), function () {
      var e = t$t() - 1;
      e <= 0 ? document.body.removeAttribute(dP) : document.body.setAttribute(dP, e.toString());
    };
  }, []);
};
var r$t = function (e) {
  var t = e.noRelative,
    n = e.noImportant,
    r = e.gapMode,
    i = r === void 0 ? `margin` : r;
  n$t();
  var a = React.useMemo(function () {
    return QQt(i);
  }, [i]);
  return React.createElement($Qt, {
    styles: e$t(a, !t, i, n ? `` : `!important`)
  });
};
var i$t = false;
if (typeof window < `u`) try {
  var fP = Object.defineProperty({}, "passive", {
    get: function () {
      return i$t = true, true;
    }
  });
  window.addEventListener(`test`, fP, fP), window.removeEventListener(`test`, fP, fP);
} catch {
  i$t = false;
}
var pP = i$t ? {
  passive: false
} : false;
var a$t = function (e) {
  return e.tagName === `TEXTAREA`;
};
var o$t = function (e, t) {
  if (!(e instanceof Element)) return false;
  var n = window.getComputedStyle(e);
  return n[t] !== `hidden` && !(n.overflowY === n.overflowX && !a$t(e) && n[t] === `visible`);
};
var s$t = function (e) {
  return o$t(e, `overflowY`);
};
var c$t = function (e) {
  return o$t(e, `overflowX`);
};
var l$t = function (e, t) {
  var n = t.ownerDocument,
    r = t;
  do {
    if (typeof ShadowRoot < `u` && r instanceof ShadowRoot && (r = r.host), f$t(e, r)) {
      var i = p$t(e, r);
      if (i[1] > i[2]) return true;
    }
    r = r.parentNode;
  } while (r && r !== n.body);
  return false;
};
var u$t = function (e) {
  return [e.scrollTop, e.scrollHeight, e.clientHeight];
};
var d$t = function (e) {
  return [e.scrollLeft, e.scrollWidth, e.clientWidth];
};
var f$t = function (e, t) {
  return e === `v` ? s$t(t) : c$t(t);
};
var p$t = function (e, t) {
  return e === `v` ? u$t(t) : d$t(t);
};
var m$t = function (e, t) {
  return e === `h` && t === `rtl` ? -1 : 1;
};
var h$t = function (e, t, n, r, i) {
  var a = m$t(e, window.getComputedStyle(t).direction),
    o = a * r,
    s = n.target,
    c = t.contains(s),
    l = false,
    u = o > 0,
    d = 0,
    f = 0;
  do {
    if (!s) break;
    var p = p$t(e, s),
      m = p[0],
      h = p[1] - p[2] - a * m;
    (m || h) && f$t(e, s) && (d += h, f += m);
    var g = s.parentNode;
    s = g && g.nodeType === Node.DOCUMENT_FRAGMENT_NODE ? g.host : g;
  } while (!c && s !== document.body || c && (t.contains(s) || t === s));
  return (u && (i && Math.abs(d) < 1 || !i && o > d) || !u && (i && Math.abs(f) < 1 || !i && -o > f)) && (l = true), l;
};
var mP = function (e) {
  return `changedTouches` in e ? [e.changedTouches[0].clientX, e.changedTouches[0].clientY] : [0, 0];
};
var g$t = function (e) {
  return [e.deltaX, e.deltaY];
};
var _$t = function (e) {
  return e && `current` in e ? e.current : e;
};
var v$t = function (e, t) {
  return e[0] === t[0] && e[1] === t[1];
};
var y$t = function (e) {
  return `
  .block-interactivity-${e} {pointer-events: none;}
  .allow-interactivity-${e} {pointer-events: all;}
`;
};
var b$t = 0;
var hP = [];
function x$t(e) {
  var t = React.useRef([]),
    n = React.useRef([0, 0]),
    r = React.useRef(),
    i = React.useState(b$t++)[0],
    a = React.useState(JQt)[0],
    o = React.useRef(e);
  React.useEffect(function () {
    o.current = e;
  }, [e]), React.useEffect(function () {
    if (e.inert) {
      document.body.classList.add(`block-interactivity-${i}`);
      var t = DQt([e.lockRef.current], (e.shards || []).map(_$t), true).filter(Boolean);
      return t.forEach(function (e) {
        return e.classList.add(`allow-interactivity-${i}`);
      }), function () {
        document.body.classList.remove(`block-interactivity-${i}`), t.forEach(function (e) {
          return e.classList.remove(`allow-interactivity-${i}`);
        });
      };
    }
  }, [e.inert, e.lockRef.current, e.shards]);
  var s = React.useCallback(function (e, t) {
      if (`touches` in e && e.touches.length === 2 || e.type === `wheel` && e.ctrlKey) return !o.current.allowPinchZoom;
      var i = mP(e),
        a = n.current,
        s = `deltaX` in e ? e.deltaX : a[0] - i[0],
        c = `deltaY` in e ? e.deltaY : a[1] - i[1],
        l,
        u = e.target,
        d = Math.abs(s) > Math.abs(c) ? `h` : `v`;
      if (`touches` in e && d === `h` && u.type === `range`) return false;
      var f = window.getSelection(),
        p = f && f.anchorNode;
      if (p && (p === u || p.contains(u))) return false;
      var m = l$t(d, u);
      if (!m) return true;
      if (m ? l = d : (l = d === `v` ? `h` : `v`, m = l$t(d, u)), !m) return false;
      if (!r.current && `changedTouches` in e && (s || c) && (r.current = l), !l) return true;
      var h = r.current || l;
      return h$t(h, t, e, h === `h` ? s : c, true);
    }, []),
    c = React.useCallback(function (e) {
      var n = e;
      if (hP.length && hP[hP.length - 1] === a) {
        var r = `deltaY` in n ? g$t(n) : mP(n),
          i = t.current.filter(function (e) {
            return e.name === n.type && (e.target === n.target || n.target === e.shadowParent) && v$t(e.delta, r);
          })[0];
        if (i && i.should) n.cancelable && n.preventDefault();else if (!i) {
          var c = (o.current.shards || []).map(_$t).filter(Boolean).filter(function (e) {
            return e.contains(n.target);
          });
          (c.length > 0 ? s(n, c[0]) : !o.current.noIsolation) && n.cancelable && n.preventDefault();
        }
      }
    }, []),
    l = React.useCallback(function (e, n, r, i) {
      var a = {
        name: e,
        delta: n,
        target: r,
        should: i,
        shadowParent: S$t(r)
      };
      t.current.push(a), setTimeout(function () {
        t.current = t.current.filter(function (e) {
          return e !== a;
        });
      }, 1);
    }, []),
    u = React.useCallback(function (e) {
      n.current = mP(e), r.current = void 0;
    }, []),
    d = React.useCallback(function (t) {
      l(t.type, g$t(t), t.target, s(t, e.lockRef.current));
    }, []),
    f = React.useCallback(function (t) {
      l(t.type, mP(t), t.target, s(t, e.lockRef.current));
    }, []);
  React.useEffect(function () {
    return hP.push(a), e.setCallbacks({
      onScrollCapture: d,
      onWheelCapture: d,
      onTouchMoveCapture: f
    }), document.addEventListener(`wheel`, c, pP), document.addEventListener(`touchmove`, c, pP), document.addEventListener(`touchstart`, u, pP), function () {
      hP = hP.filter(function (e) {
        return e !== a;
      }), document.removeEventListener(`wheel`, c, pP), document.removeEventListener(`touchmove`, c, pP), document.removeEventListener(`touchstart`, u, pP);
    };
  }, []);
  var p = e.removeScrollBar,
    m = e.inert;
  return React.createElement(React.Fragment, null, m ? React.createElement(a, {
    styles: y$t(i)
  }) : null, p ? React.createElement(r$t, {
    noRelative: e.noRelative,
    gapMode: e.gapMode
  }) : null);
}

function S$t(e) {
  for (var t = null; e !== null;) e instanceof ShadowRoot && (t = e.host, e = e.host), e = e.parentNode;
  return t;
}

var C$t = zQt(BQt, x$t);
var RemoveScroll = React.forwardRef(function (e, t) {
  return React.createElement(uP, sP({}, e, {
    ref: t,
    sideCar: C$t
  }));
});
RemoveScroll.classNames = uP.classNames;
var w$t = [`Enter`, ` `];
var T$t = [`ArrowDown`, `PageUp`, `Home`];
var E$t = [`ArrowUp`, `PageDown`, `End`];
var D$t = [...T$t, ...E$t];
var O$t = {
  ltr: [...w$t, `ArrowRight`],
  rtl: [...w$t, `ArrowLeft`]
};
var k$t = {
  ltr: [`ArrowLeft`],
  rtl: [`ArrowRight`]
};
var _P = `Menu`;
var [vP, A$t, j$t] = createCollection(_P);
var [yP, M$t] = createContextScope(_P, [j$t, QN, rP]);
var bP = QN();
var N$t = rP();
var [P$t, xP] = yP(_P);
var [F$t, SP] = yP(_P);
var RadixMenu = e => {
  let {
      __scopeMenu: t,
      open: n = false,
      children: r,
      dir: i,
      onOpenChange: a,
      modal: o = true
    } = e,
    s = bP(t),
    [c, l] = React.useState(null),
    u = React.useRef(false),
    d = qN(a),
    f = KN(i);
  return React.useEffect(() => {
    let e = () => {
        u.current = true, document.addEventListener(`pointerdown`, t, {
          capture: true,
          once: true
        }), document.addEventListener(`pointermove`, t, {
          capture: true,
          once: true
        });
      },
      t = () => u.current = false;
    return document.addEventListener(`keydown`, e, {
      capture: true
    }), () => {
      document.removeEventListener(`keydown`, e, {
        capture: true
      }), document.removeEventListener(`pointerdown`, t, {
        capture: true
      }), document.removeEventListener(`pointermove`, t, {
        capture: true
      });
    };
  }, []), <Popper {...s}><P$t scope={t} open={n} onOpenChange={d} content={c} onContentChange={l}><F$t scope={t} onClose={React.useCallback(() => d(false), [d])} isUsingKeyboardRef={u} dir={f} modal={o}>{r}</F$t></P$t></Popper>;
};
RadixMenu.displayName = _P;
var L$t = `MenuAnchor`;
var RadixMenuAnchor = React.forwardRef((e, t) => {
  let {
      __scopeMenu: n,
      ...r
    } = e,
    i = bP(n);
  return <PopperAnchorSlot {...i} {...r} ref={t} />;
});
RadixMenuAnchor.displayName = L$t;
var z$t = `MenuPortal`;
var [B$t, V$t] = yP(z$t, {
  forceMount: void 0
});
var RadixMenuPortal = e => {
  let {
      __scopeMenu: t,
      forceMount: n,
      children: r,
      container: i
    } = e,
    a = xP(z$t, t);
  return <B$t scope={t} forceMount={n}><Presence present={n || a.open}><RadixPortal asChild container={i}>{r}</RadixPortal></Presence></B$t>;
};
RadixMenuPortal.displayName = z$t;
var CP = `MenuContent`;
var [U$t, W$t] = yP(CP);
var RadixMenuContent = React.forwardRef((e, t) => {
  let n = V$t(CP, e.__scopeMenu),
    {
      forceMount: r = n.forceMount,
      ...i
    } = e,
    a = xP(CP, e.__scopeMenu),
    o = SP(CP, e.__scopeMenu);
  return <vP.Provider scope={e.__scopeMenu}><Presence present={r || a.open}><vP.Slot scope={e.__scopeMenu}>{o.modal ? <ModalMenuContent {...i} ref={t} /> : <NonModalMenuContent {...i} ref={t} />}</vP.Slot></Presence></vP.Provider>;
});
var ModalMenuContent = React.forwardRef((e, t) => {
  let n = xP(CP, e.__scopeMenu),
    r = React.useRef(null),
    i = RN(t, r);
  return React.useEffect(() => {
    let e = r.current;
    if (e) return TQt(e);
  }, []), <MenuContentImpl {...e} ref={i} trapFocus={n.open} disableOutsidePointerEvents={n.open} disableOutsideScroll onFocusOutside={VN(e.onFocusOutside, e => e.preventDefault(), {
    checkForDefaultPrevented: false
  })} onDismiss={() => n.onOpenChange(false)} />;
});
var NonModalMenuContent = React.forwardRef((e, t) => {
  let n = xP(CP, e.__scopeMenu);
  return <MenuContentImpl {...e} ref={t} trapFocus={false} disableOutsidePointerEvents={false} disableOutsideScroll={false} onDismiss={() => n.onOpenChange(false)} />;
});
var J$t = createSlot(`MenuContent.ScrollLock`);
var MenuContentImpl = React.forwardRef((e, t) => {
  let {
      __scopeMenu: n,
      loop: r = false,
      trapFocus: i,
      onOpenAutoFocus: a,
      onCloseAutoFocus: o,
      disableOutsidePointerEvents: s,
      onEntryFocus: c,
      onEscapeKeyDown: l,
      onPointerDownOutside: u,
      onFocusOutside: d,
      onInteractOutside: f,
      onDismiss: p,
      disableOutsideScroll: m,
      ...h
    } = e,
    g = xP(CP, n),
    _ = SP(CP, n),
    v = bP(n),
    y = N$t(n),
    b = A$t(n),
    [x, S] = React.useState(null),
    C = React.useRef(null),
    w = RN(t, C, g.onContentChange),
    T = React.useRef(0),
    E = React.useRef(``),
    D = React.useRef(0),
    O = React.useRef(null),
    k = React.useRef(`right`),
    A = React.useRef(0),
    j = m ? RemoveScroll : React.Fragment,
    M = m ? {
      as: J$t,
      allowPinchZoom: true
    } : void 0,
    N = e => {
      let t = E.current + e,
        n = b().filter(e => !e.disabled),
        r = document.activeElement,
        i = n.find(e => e.ref.current === r)?.textValue,
        a = ken(n.map(e => e.textValue), t, i),
        o = n.find(e => e.textValue === a)?.ref.current;
      (function e(t) {
        E.current = t, window.clearTimeout(T.current), t !== `` && (T.current = window.setTimeout(() => e(``), 1e3));
      })(t), o && setTimeout(() => o.focus());
    };
  React.useEffect(() => () => window.clearTimeout(T.current), []), cZt();
  let P = React.useCallback(e => k.current === O.current?.side && jen(e, O.current?.area), []);
  return <U$t scope={n} searchRef={E} onItemEnter={React.useCallback(e => {
    P(e) && e.preventDefault();
  }, [P])} onItemLeave={React.useCallback(e => {
    P(e) || (C.current?.focus(), S(null));
  }, [P])} onTriggerLeave={React.useCallback(e => {
    P(e) && e.preventDefault();
  }, [P])} pointerGraceTimerRef={D} onPointerGraceIntentChange={React.useCallback(e => {
    O.current = e;
  }, [])}>{jsxRuntime.jsx(j, {
      ...M,
      children: <FocusScope asChild trapped={i} onMountAutoFocus={VN(a, e => {
        e.preventDefault(), C.current?.focus({
          preventScroll: true
        });
      })} onUnmountAutoFocus={o}><DismissableLayer asChild disableOutsidePointerEvents={s} onEscapeKeyDown={l} onPointerDownOutside={u} onFocusOutside={d} onInteractOutside={f} onDismiss={p}><RovingGroup asChild {...y} dir={_.dir} orientation="vertical" loop={r} currentTabStopId={x} onCurrentTabStopIdChange={S} onEntryFocus={VN(c, e => {
            _.isUsingKeyboardRef.current || e.preventDefault();
          })} preventScrollOnEntryFocus><PopperBody role="menu" aria-orientation="vertical" data-state={Ten(g.open)} data-radix-menu-content="" dir={_.dir} {...v} {...h} ref={w} style={{
              outline: `none`,
              ...h.style
            }} onKeyDown={VN(h.onKeyDown, e => {
              let t = e.target.closest(`[data-radix-menu-content]`) === e.currentTarget,
                n = e.ctrlKey || e.altKey || e.metaKey,
                r = e.key.length === 1;
              t && (e.key === `Tab` && e.preventDefault(), !n && r && N(e.key));
              let i = C.current;
              if (e.target !== i || !D$t.includes(e.key)) return;
              e.preventDefault();
              let a = b().filter(e => !e.disabled).map(e => e.ref.current);
              E$t.includes(e.key) && a.reverse(), Den(a);
            })} onBlur={VN(e.onBlur, e => {
              e.currentTarget.contains(e.target) || (window.clearTimeout(T.current), E.current = ``);
            })} onPointerMove={VN(e.onPointerMove, OP(e => {
              let t = e.target,
                n = A.current !== e.clientX;
              if (e.currentTarget.contains(t) && n) {
                let t = e.clientX > A.current ? `right` : `left`;
                k.current = t, A.current = e.clientX;
              }
            }))} /></RovingGroup></DismissableLayer></FocusScope>
    })}</U$t>;
});
RadixMenuContent.displayName = CP;
var X$t = `MenuGroup`;
var RadixMenuGroup = React.forwardRef((e, t) => {
  let {
    __scopeMenu: n,
    ...r
  } = e;
  return <Primitive.div role="group" {...r} ref={t} />;
});
RadixMenuGroup.displayName = X$t;
var Q$t = `MenuLabel`;
var RadixMenuLabel = React.forwardRef((e, t) => {
  let {
    __scopeMenu: n,
    ...r
  } = e;
  return <Primitive.div {...r} ref={t} />;
});
RadixMenuLabel.displayName = Q$t;
var wP = `MenuItem`;
var een = `menu.itemSelect`;
var RadixMenuItem = React.forwardRef((e, t) => {
  let {
      disabled: n = false,
      onSelect: r,
      ...i
    } = e,
    a = React.useRef(null),
    o = SP(wP, e.__scopeMenu),
    s = W$t(wP, e.__scopeMenu),
    c = RN(t, a),
    l = React.useRef(false),
    u = () => {
      let e = a.current;
      if (!n && e) {
        let t = new CustomEvent(een, {
          bubbles: true,
          cancelable: true
        });
        e.addEventListener(een, e => r?.(e), {
          once: true
        }), GXt(e, t), t.defaultPrevented ? l.current = false : o.onClose();
      }
    };
  return <MenuItemImpl {...i} ref={c} disabled={n} onClick={VN(e.onClick, u)} onPointerDown={t => {
    e.onPointerDown?.(t), l.current = true;
  }} onPointerUp={VN(e.onPointerUp, e => {
    l.current || e.currentTarget?.click();
  })} onKeyDown={VN(e.onKeyDown, e => {
    let t = s.searchRef.current !== ``;
    n || t && e.key === ` ` || w$t.includes(e.key) && (e.currentTarget.click(), e.preventDefault());
  })} />;
});
RadixMenuItem.displayName = wP;
var MenuItemImpl = React.forwardRef((e, t) => {
  let {
      __scopeMenu: n,
      disabled: r = false,
      textValue: i,
      ...a
    } = e,
    o = W$t(wP, n),
    s = N$t(n),
    c = React.useRef(null),
    l = RN(t, c),
    [u, d] = React.useState(false),
    [f, p] = React.useState(``);
  return React.useEffect(() => {
    let e = c.current;
    e && p((e.textContent ?? ``).trim());
  }, [a.children]), <vP.ItemSlot scope={n} disabled={r} textValue={i ?? f}><RovingItem asChild {...s} focusable={!r}><Primitive.div role="menuitem" data-highlighted={u ? `` : void 0} aria-disabled={r || void 0} data-disabled={r ? `` : void 0} {...a} ref={l} onPointerMove={VN(e.onPointerMove, OP(e => {
        r ? o.onItemLeave(e) : (o.onItemEnter(e), e.defaultPrevented || e.currentTarget.focus({
          preventScroll: true
        }));
      }))} onPointerLeave={VN(e.onPointerLeave, OP(e => o.onItemLeave(e)))} onFocus={VN(e.onFocus, () => d(true))} onBlur={VN(e.onBlur, () => d(false))} /></RovingItem></vP.ItemSlot>;
});
var nen = `MenuCheckboxItem`;
var RadixMenuCheckbox = React.forwardRef((e, t) => {
  let {
    checked: n = false,
    onCheckedChange: r,
    ...i
  } = e;
  return jsxRuntime.jsx(den, {
    scope: e.__scopeMenu,
    checked: n,
    children: <RadixMenuItem role="menuitemcheckbox" aria-checked={DP(n) ? `mixed` : n} {...i} ref={t} data-state={Een(n)} onSelect={VN(i.onSelect, () => r?.(DP(n) ? true : !n), {
      checkForDefaultPrevented: false
    })} />
  });
});
RadixMenuCheckbox.displayName = nen;
var ien = `MenuRadioGroup`;
var [aen, oen] = yP(ien, {
  value: void 0,
  onValueChange: () => {}
});
var RadixMenuRadioGroup = React.forwardRef((e, t) => {
  let {
      value: n,
      onValueChange: r,
      ...i
    } = e,
    a = qN(r);
  return jsxRuntime.jsx(aen, {
    scope: e.__scopeMenu,
    value: n,
    onValueChange: a,
    children: <RadixMenuGroup {...i} ref={t} />
  });
});
RadixMenuRadioGroup.displayName = ien;
var cen = `MenuRadioItem`;
var RadixMenuRadio = React.forwardRef((e, t) => {
  let {
      value: n,
      ...r
    } = e,
    i = oen(cen, e.__scopeMenu),
    a = n === i.value;
  return jsxRuntime.jsx(den, {
    scope: e.__scopeMenu,
    checked: a,
    children: <RadixMenuItem role="menuitemradio" aria-checked={a} {...r} ref={t} data-state={Een(a)} onSelect={VN(r.onSelect, () => i.onValueChange?.(n), {
      checkForDefaultPrevented: false
    })} />
  });
});
RadixMenuRadio.displayName = cen;
var uen = `MenuItemIndicator`;
var [den, fen] = yP(uen, {
  checked: false
});
var RadixMenuIndicator = React.forwardRef((e, t) => {
  let {
      __scopeMenu: n,
      forceMount: r,
      ...i
    } = e,
    a = fen(uen, n);
  return <Presence present={r || DP(a.checked) || a.checked === true}><Primitive.span {...i} ref={t} data-state={Een(a.checked)} /></Presence>;
});
RadixMenuIndicator.displayName = uen;
var men = `MenuSeparator`;
var RadixMenuSeparator = React.forwardRef((e, t) => {
  let {
    __scopeMenu: n,
    ...r
  } = e;
  return <Primitive.div role="separator" aria-orientation="horizontal" {...r} ref={t} />;
});
RadixMenuSeparator.displayName = men;
var gen = `MenuArrow`;
var RadixMenuArrow = React.forwardRef((e, t) => {
  let {
      __scopeMenu: n,
      ...r
    } = e,
    i = bP(n);
  return <PopperPointer {...i} {...r} ref={t} />;
});
RadixMenuArrow.displayName = gen;
var ven = `MenuSub`;
var [yen, ben] = yP(ven);
var RadixMenuSub = e => {
  let {
      __scopeMenu: t,
      children: n,
      open: r = false,
      onOpenChange: i
    } = e,
    a = xP(ven, t),
    o = bP(t),
    [s, c] = React.useState(null),
    [l, u] = React.useState(null),
    d = qN(i);
  return React.useEffect(() => (a.open === false && d(false), () => d(false)), [a.open, d]), <Popper {...o}><P$t scope={t} open={r} onOpenChange={d} content={l} onContentChange={u}>{jsxRuntime.jsx(yen, {
        scope: t,
        contentId: ZN(),
        triggerId: ZN(),
        trigger: s,
        onTriggerChange: c,
        children: n
      })}</P$t></Popper>;
};
RadixMenuSub.displayName = ven;
var EP = `MenuSubTrigger`;
var RadixMenuSubTrigger = React.forwardRef((e, t) => {
  let n = xP(EP, e.__scopeMenu),
    r = SP(EP, e.__scopeMenu),
    i = ben(EP, e.__scopeMenu),
    a = W$t(EP, e.__scopeMenu),
    o = React.useRef(null),
    {
      pointerGraceTimerRef: s,
      onPointerGraceIntentChange: c
    } = a,
    l = {
      __scopeMenu: e.__scopeMenu
    },
    u = React.useCallback(() => {
      o.current && window.clearTimeout(o.current), o.current = null;
    }, []);
  return React.useEffect(() => u, [u]), React.useEffect(() => {
    let e = s.current;
    return () => {
      window.clearTimeout(e), c(null);
    };
  }, [s, c]), <RadixMenuAnchor asChild {...l}><MenuItemImpl id={i.triggerId} aria-haspopup="menu" aria-expanded={n.open} aria-controls={i.contentId} data-state={Ten(n.open)} {...e} ref={LN(t, i.onTriggerChange)} onClick={t => {
      e.onClick?.(t), e.disabled || t.defaultPrevented || (t.currentTarget.focus(), n.open || n.onOpenChange(true));
    }} onPointerMove={VN(e.onPointerMove, OP(t => {
      a.onItemEnter(t), t.defaultPrevented || e.disabled || n.open || o.current || (a.onPointerGraceIntentChange(null), o.current = window.setTimeout(() => {
        n.onOpenChange(true), u();
      }, 100));
    }))} onPointerLeave={VN(e.onPointerLeave, OP(e => {
      u();
      let t = n.content?.getBoundingClientRect();
      if (t) {
        let r = n.content?.dataset.side,
          i = r === `right`,
          o = i ? -5 : 5,
          c = t[i ? `left` : `right`],
          l = t[i ? `right` : `left`];
        a.onPointerGraceIntentChange({
          area: [{
            x: e.clientX + o,
            y: e.clientY
          }, {
            x: c,
            y: t.top
          }, {
            x: l,
            y: t.top
          }, {
            x: l,
            y: t.bottom
          }, {
            x: c,
            y: t.bottom
          }],
          side: r
        }), window.clearTimeout(s.current), s.current = window.setTimeout(() => a.onPointerGraceIntentChange(null), 300);
      } else {
        if (a.onTriggerLeave(e), e.defaultPrevented) return;
        a.onPointerGraceIntentChange(null);
      }
    }))} onKeyDown={VN(e.onKeyDown, t => {
      let i = a.searchRef.current !== ``;
      e.disabled || i && t.key === ` ` || O$t[r.dir].includes(t.key) && (n.onOpenChange(true), n.content?.focus(), t.preventDefault());
    })} /></RadixMenuAnchor>;
});
RadixMenuSubTrigger.displayName = EP;
var Cen = `MenuSubContent`;
var RadixMenuSubContent = React.forwardRef((e, t) => {
  let n = V$t(CP, e.__scopeMenu),
    {
      forceMount: r = n.forceMount,
      ...i
    } = e,
    a = xP(CP, e.__scopeMenu),
    o = SP(CP, e.__scopeMenu),
    s = ben(Cen, e.__scopeMenu),
    c = React.useRef(null),
    l = RN(t, c);
  return <vP.Provider scope={e.__scopeMenu}><Presence present={r || a.open}><vP.Slot scope={e.__scopeMenu}><MenuContentImpl id={s.contentId} aria-labelledby={s.triggerId} {...i} ref={l} align="start" side={o.dir === `rtl` ? `left` : `right`} disableOutsidePointerEvents={false} disableOutsideScroll={false} trapFocus={false} onOpenAutoFocus={e => {
          o.isUsingKeyboardRef.current && c.current?.focus(), e.preventDefault();
        }} onCloseAutoFocus={e => e.preventDefault()} onFocusOutside={VN(e.onFocusOutside, e => {
          e.target !== s.trigger && a.onOpenChange(false);
        })} onEscapeKeyDown={VN(e.onEscapeKeyDown, e => {
          o.onClose(), e.preventDefault();
        })} onKeyDown={VN(e.onKeyDown, e => {
          let t = e.currentTarget.contains(e.target),
            n = k$t[o.dir].includes(e.key);
          t && n && (a.onOpenChange(false), s.trigger?.focus(), e.preventDefault());
        })} /></vP.Slot></Presence></vP.Provider>;
});
RadixMenuSubContent.displayName = Cen;
function Ten(e) {
  return e ? `open` : `closed`;
}

function DP(e) {
  return e === `indeterminate`;
}

function Een(e) {
  return DP(e) ? `indeterminate` : e ? `checked` : `unchecked`;
}

function Den(e) {
  let t = document.activeElement;
  for (let n of e) if (n === t || (n.focus(), document.activeElement !== t)) return;
}

function Oen(e, t) {
  return e.map((n, r) => e[(t + r) % e.length]);
}

function ken(e, t, n) {
  let r = t.length > 1 && Array.from(t).every(e => e === t[0]) ? t[0] : t,
    i = n ? e.indexOf(n) : -1,
    a = Oen(e, Math.max(i, 0));
  r.length === 1 && (a = a.filter(e => e !== n));
  let o = a.find(e => e.toLowerCase().startsWith(r.toLowerCase()));
  return o === n ? void 0 : o;
}

function Aen(e, t) {
  let {
      x: n,
      y: r
    } = e,
    i = false;
  for (let e = 0, a = t.length - 1; e < t.length; a = e++) {
    let o = t[e],
      s = t[a],
      c = o.x,
      l = o.y,
      u = s.x,
      d = s.y;
    l > r != d > r && n < (u - c) * (r - l) / (d - l) + c && (i = !i);
  }
  return i;
}

function jen(e, t) {
  return t ? Aen({
    x: e.clientX,
    y: e.clientY
  }, t) : false;
}

function OP(e) {
  return t => t.pointerType === `mouse` ? e(t) : void 0;
}

var MenuPrimitive = RadixMenu;
var AnchorPrimitive = RadixMenuAnchor;
var PortalPrimitive = RadixMenuPortal;
var ContentPrimitive = RadixMenuContent;
var GroupPrimitive = RadixMenuGroup;
var LabelPrimitive = RadixMenuLabel;
var ItemPrimitive = RadixMenuItem;
var CheckboxPrimitive = RadixMenuCheckbox;
var RadioGroupPrimitive = RadixMenuRadioGroup;
var RadioPrimitive = RadixMenuRadio;
var IndicatorPrimitive = RadixMenuIndicator;
var SeparatorPrimitive = RadixMenuSeparator;
var ArrowSlot = RadixMenuArrow;
var SubPrimitive = RadixMenuSub;
var SubTriggerPrimitive = RadixMenuSubTrigger;
var SubContentPrimitive = RadixMenuSubContent;
var kP = `DropdownMenu`;
var [Jen, Yen] = createContextScope(kP, [M$t]);
var AP = M$t();
var [Xen, Zen] = Jen(kP);
var DropdownRoot = e => {
  let {
      __scopeDropdownMenu: t,
      children: n,
      dir: r,
      open: i,
      defaultOpen: a,
      onOpenChange: o,
      modal: s = true
    } = e,
    c = AP(t),
    l = React.useRef(null),
    [u, d] = WN({
      prop: i,
      defaultProp: a ?? false,
      onChange: o,
      caller: kP
    });
  return <Xen scope={t} triggerId={ZN()} triggerRef={l} contentId={ZN()} open={u} onOpenChange={d} onOpenToggle={React.useCallback(() => d(e => !e), [d])} modal={s}><MenuPrimitive {...c} open={u} onOpenChange={d} dir={r} modal={s}>{n}</MenuPrimitive></Xen>;
};
DropdownRoot.displayName = kP;
var $en = `DropdownMenuTrigger`;
var DropdownTrigger = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      disabled: r = false,
      ...i
    } = e,
    a = Zen($en, n),
    o = AP(n);
  return <AnchorPrimitive asChild {...o}><Primitive.button type="button" id={a.triggerId} aria-haspopup="menu" aria-expanded={a.open} aria-controls={a.open ? a.contentId : void 0} data-state={a.open ? `open` : `closed`} data-disabled={r ? `` : void 0} disabled={r} {...i} ref={LN(t, a.triggerRef)} onPointerDown={VN(e.onPointerDown, e => {
      !r && e.button === 0 && e.ctrlKey === false && (a.onOpenToggle(), a.open || e.preventDefault());
    })} onKeyDown={VN(e.onKeyDown, e => {
      r || ([`Enter`, ` `].includes(e.key) && a.onOpenToggle(), e.key === `ArrowDown` && a.onOpenChange(true), [`Enter`, ` `, `ArrowDown`].includes(e.key) && e.preventDefault());
    })} /></AnchorPrimitive>;
});
DropdownTrigger.displayName = $en;
var ttn = `DropdownMenuPortal`;
var DropdownPortal = e => {
  let {
      __scopeDropdownMenu: t,
      ...n
    } = e,
    r = AP(t);
  return <PortalPrimitive {...r} {...n} />;
};
DropdownPortal.displayName = ttn;
var rtn = `DropdownMenuContent`;
var DropdownContent = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = Zen(rtn, n),
    a = AP(n),
    o = React.useRef(false);
  return <ContentPrimitive id={i.contentId} aria-labelledby={i.triggerId} {...a} {...r} ref={t} onCloseAutoFocus={VN(e.onCloseAutoFocus, e => {
    o.current || i.triggerRef.current?.focus(), o.current = false, e.preventDefault();
  })} onInteractOutside={VN(e.onInteractOutside, e => {
    let t = e.detail.originalEvent,
      n = t.button === 0 && t.ctrlKey === true,
      r = t.button === 2 || n;
    (!i.modal || r) && (o.current = true);
  })} style={{
    ...e.style,
    "--radix-dropdown-menu-content-transform-origin": `var(--radix-popper-transform-origin)`,
    "--radix-dropdown-menu-content-available-width": `var(--radix-popper-available-width)`,
    "--radix-dropdown-menu-content-available-height": `var(--radix-popper-available-height)`,
    "--radix-dropdown-menu-trigger-width": `var(--radix-popper-anchor-width)`,
    "--radix-dropdown-menu-trigger-height": `var(--radix-popper-anchor-height)`
  }} />;
});
DropdownContent.displayName = rtn;
var atn = `DropdownMenuGroup`;
var DropdownGroup = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <GroupPrimitive {...i} {...r} ref={t} />;
});
DropdownGroup.displayName = atn;
var stn = `DropdownMenuLabel`;
var DropdownLabel = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <LabelPrimitive {...i} {...r} ref={t} />;
});
DropdownLabel.displayName = stn;
var ltn = `DropdownMenuItem`;
var DropdownItem = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <ItemPrimitive {...i} {...r} ref={t} />;
});
DropdownItem.displayName = ltn;
var dtn = `DropdownMenuCheckboxItem`;
var DropdownCheckbox = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <CheckboxPrimitive {...i} {...r} ref={t} />;
});
DropdownCheckbox.displayName = dtn;
var ptn = `DropdownMenuRadioGroup`;
var DropdownRadioGroup = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <RadioGroupPrimitive {...i} {...r} ref={t} />;
});
DropdownRadioGroup.displayName = ptn;
var htn = `DropdownMenuRadioItem`;
var DropdownRadioItem = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <RadioPrimitive {...i} {...r} ref={t} />;
});
DropdownRadioItem.displayName = htn;
var _tn = `DropdownMenuItemIndicator`;
var DropdownIndicator = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <IndicatorPrimitive {...i} {...r} ref={t} />;
});
DropdownIndicator.displayName = _tn;
var ytn = `DropdownMenuSeparator`;
var DropdownSeparator = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <SeparatorPrimitive {...i} {...r} ref={t} />;
});
DropdownSeparator.displayName = ytn;
var xtn = `DropdownMenuArrow`;
var DropdownArrow = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <ArrowSlot {...i} {...r} ref={t} />;
});
DropdownArrow.displayName = xtn;
var DropdownSub = e => {
  let {
      __scopeDropdownMenu: t,
      children: n,
      open: r,
      onOpenChange: i,
      defaultOpen: a
    } = e,
    o = AP(t),
    [s, c] = WN({
      prop: r,
      defaultProp: a ?? false,
      onChange: i,
      caller: `DropdownMenuSub`
    });
  return <SubPrimitive {...o} open={s} onOpenChange={c}>{n}</SubPrimitive>;
};
var wtn = `DropdownMenuSubTrigger`;
var DropdownSubTrigger = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <SubTriggerPrimitive {...i} {...r} ref={t} />;
});
DropdownSubTrigger.displayName = wtn;
var Etn = `DropdownMenuSubContent`;
var DropdownSubContent = React.forwardRef((e, t) => {
  let {
      __scopeDropdownMenu: n,
      ...r
    } = e,
    i = AP(n);
  return <SubContentPrimitive {...i} {...r} ref={t} style={{
    ...e.style,
    "--radix-dropdown-menu-content-transform-origin": `var(--radix-popper-transform-origin)`,
    "--radix-dropdown-menu-content-available-width": `var(--radix-popper-available-width)`,
    "--radix-dropdown-menu-content-available-height": `var(--radix-popper-available-height)`,
    "--radix-dropdown-menu-trigger-width": `var(--radix-popper-anchor-width)`,
    "--radix-dropdown-menu-trigger-height": `var(--radix-popper-anchor-height)`
  }} />;
});
DropdownSubContent.displayName = Etn;
var DropdownRootSlot = DropdownRoot;
var DropdownTriggerSlot = DropdownTrigger;
var DropdownPortalSlot = DropdownPortal;
var DropdownContentSlot = DropdownContent;
var DropdownLabelSlot = DropdownLabel;
var DropdownItemSlot = DropdownItem;
var DropdownRadioGroupSlot = DropdownRadioGroup;
var DropdownRadioItemSlot = DropdownRadioItem;
var DropdownIndicatorSlot = DropdownIndicator;
var DropdownSeparatorSlot = DropdownSeparator;
var DropdownSubSlot = DropdownSub;
var DropdownSubTriggerSlot = DropdownSubTrigger;
var DropdownSubContentSlot = DropdownSubContent;

export { Button, DismissableLayer, DropdownContentSlot, DropdownIndicatorSlot, DropdownItemSlot, DropdownLabelSlot, DropdownPortalSlot, DropdownRadioGroupSlot, DropdownRadioItemSlot, DropdownRootSlot, DropdownSeparatorSlot, DropdownSubContentSlot, DropdownSubSlot, DropdownSubTriggerSlot, DropdownTriggerSlot, FocusScope, KN, Popper, PopperAnchorSlot, PopperBody, PopperPointer, Presence, Primitive, QN, RadixPortal, RemoveScroll, RovingGroup, RovingItem, TQt, UN, VN, WN, ZN, cZt, createCollection, createContextScope, createRadixContext, createSlot, kZt, qN, rP };
