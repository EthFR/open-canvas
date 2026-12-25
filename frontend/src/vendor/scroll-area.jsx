import { KN, Presence, Primitive, RN, React, Swn, UN, VN, _wn, bwn, jsxRuntime, kH, qN, vwn, ywn } from "../runtime.js";

var RadixScrollArea = React.forwardRef((e, t) => {
  let {
      __scopeScrollArea: n,
      type: r = `hover`,
      dir: i,
      scrollHideDelay: a = 600,
      ...o
    } = e,
    [s, c] = React.useState(null),
    [l, u] = React.useState(null),
    [d, f] = React.useState(null),
    [p, m] = React.useState(null),
    [h, g] = React.useState(null),
    [_, v] = React.useState(0),
    [y, b] = React.useState(0),
    [x, S] = React.useState(false),
    [C, w] = React.useState(false),
    T = RN(t, e => c(e)),
    E = KN(i);
  return <Swn scope={n} type={r} dir={E} scrollHideDelay={a} scrollArea={s} viewport={l} onViewportChange={u} content={d} onContentChange={f} scrollbarX={p} onScrollbarXChange={m} scrollbarXEnabled={x} onScrollbarXEnabledChange={S} scrollbarY={h} onScrollbarYChange={g} scrollbarYEnabled={C} onScrollbarYEnabledChange={w} onCornerWidthChange={v} onCornerHeightChange={b}><Primitive.div dir={E} {...o} ref={T} style={{
      position: `relative`,
      "--radix-scroll-area-corner-width": _ + `px`,
      "--radix-scroll-area-corner-height": y + `px`,
      ...e.style
    }} /></Swn>;
});
RadixScrollArea.displayName = ywn;
var wwn = `ScrollAreaViewport`;
var RadixViewport = React.forwardRef((e, t) => {
  let {
      __scopeScrollArea: n,
      children: r,
      nonce: i,
      ...a
    } = e,
    o = kH(wwn, n),
    s = RN(t, React.useRef(null), o.onViewportChange);
  return <jsxRuntime.Fragment><style dangerouslySetInnerHTML={{
      __html: `[data-radix-scroll-area-viewport]{scrollbar-width:none;-ms-overflow-style:none;-webkit-overflow-scrolling:touch;}[data-radix-scroll-area-viewport]::-webkit-scrollbar{display:none}`
    }} nonce={i} /><Primitive.div data-radix-scroll-area-viewport="" {...a} ref={s} style={{
      overflowX: o.scrollbarXEnabled ? `scroll` : `hidden`,
      overflowY: o.scrollbarYEnabled ? `scroll` : `hidden`,
      ...e.style
    }}><div ref={o.onContentChange} style={{
        minWidth: `100%`,
        display: `table`
      }}>{r}</div></Primitive.div></jsxRuntime.Fragment>;
});
RadixViewport.displayName = wwn;
var AH = `ScrollAreaScrollbar`;
var RadixScrollbar = React.forwardRef((e, t) => {
  let {
      forceMount: n,
      ...r
    } = e,
    i = kH(AH, e.__scopeScrollArea),
    {
      onScrollbarXEnabledChange: a,
      onScrollbarYEnabledChange: o
    } = i,
    s = e.orientation === `horizontal`;
  return React.useEffect(() => (s ? a(true) : o(true), () => {
    s ? a(false) : o(false);
  }), [s, a, o]), i.type === `hover` ? <ScrollbarHover {...r} ref={t} forceMount={n} /> : i.type === `scroll` ? <ScrollbarScroll {...r} ref={t} forceMount={n} /> : i.type === `auto` ? <ScrollbarAuto {...r} ref={t} forceMount={n} /> : i.type === `always` ? <ScrollbarVisible {...r} ref={t} /> : null;
});
RadixScrollbar.displayName = AH;
var ScrollbarHover = React.forwardRef((e, t) => {
  let {
      forceMount: n,
      ...r
    } = e,
    i = kH(AH, e.__scopeScrollArea),
    [a, o] = React.useState(false);
  return React.useEffect(() => {
    let e = i.scrollArea,
      t = 0;
    if (e) {
      let n = () => {
          window.clearTimeout(t), o(true);
        },
        r = () => {
          t = window.setTimeout(() => o(false), i.scrollHideDelay);
        };
      return e.addEventListener(`pointerenter`, n), e.addEventListener(`pointerleave`, r), () => {
        window.clearTimeout(t), e.removeEventListener(`pointerenter`, n), e.removeEventListener(`pointerleave`, r);
      };
    }
  }, [i.scrollArea, i.scrollHideDelay]), <Presence present={n || a}><ScrollbarAuto data-state={a ? `visible` : `hidden`} {...r} ref={t} /></Presence>;
});
var ScrollbarScroll = React.forwardRef((e, t) => {
  let {
      forceMount: n,
      ...r
    } = e,
    i = kH(AH, e.__scopeScrollArea),
    a = e.orientation === `horizontal`,
    o = PH(() => c(`SCROLL_END`), 100),
    [s, c] = vwn(`hidden`, {
      hidden: {
        SCROLL: `scrolling`
      },
      scrolling: {
        SCROLL_END: `idle`,
        POINTER_ENTER: `interacting`
      },
      interacting: {
        SCROLL: `interacting`,
        POINTER_LEAVE: `idle`
      },
      idle: {
        HIDE: `hidden`,
        SCROLL: `scrolling`,
        POINTER_ENTER: `interacting`
      }
    });
  return React.useEffect(() => {
    if (s === `idle`) {
      let e = window.setTimeout(() => c(`HIDE`), i.scrollHideDelay);
      return () => window.clearTimeout(e);
    }
  }, [s, i.scrollHideDelay, c]), React.useEffect(() => {
    let e = i.viewport,
      t = a ? `scrollLeft` : `scrollTop`;
    if (e) {
      let n = e[t],
        r = () => {
          let r = e[t];
          n !== r && (c(`SCROLL`), o()), n = r;
        };
      return e.addEventListener(`scroll`, r), () => e.removeEventListener(`scroll`, r);
    }
  }, [i.viewport, a, c, o]), <Presence present={n || s !== `hidden`}><ScrollbarVisible data-state={s === `hidden` ? `hidden` : `visible`} {...r} ref={t} onPointerEnter={VN(e.onPointerEnter, () => c(`POINTER_ENTER`))} onPointerLeave={VN(e.onPointerLeave, () => c(`POINTER_LEAVE`))} /></Presence>;
});
var ScrollbarAuto = React.forwardRef((e, t) => {
  let n = kH(AH, e.__scopeScrollArea),
    {
      forceMount: r,
      ...i
    } = e,
    [a, o] = React.useState(false),
    s = e.orientation === `horizontal`,
    c = PH(() => {
      if (n.viewport) {
        let e = n.viewport.offsetWidth < n.viewport.scrollWidth,
          t = n.viewport.offsetHeight < n.viewport.scrollHeight;
        o(s ? e : t);
      }
    }, 10);
  return FH(n.viewport, c), FH(n.content, c), <Presence present={r || a}><ScrollbarVisible data-state={a ? `visible` : `hidden`} {...i} ref={t} /></Presence>;
});
var ScrollbarVisible = React.forwardRef((e, t) => {
  let {
      orientation: n = `vertical`,
      ...r
    } = e,
    i = kH(AH, e.__scopeScrollArea),
    a = React.useRef(null),
    o = React.useRef(0),
    [s, c] = React.useState({
      content: 0,
      viewport: 0,
      scrollbar: {
        size: 0,
        paddingStart: 0,
        paddingEnd: 0
      }
    }),
    l = Vwn(s.viewport, s.content),
    u = {
      ...r,
      sizes: s,
      onSizesChange: c,
      hasThumb: l > 0 && l < 1,
      onThumbChange: e => a.current = e,
      onThumbPointerUp: () => o.current = 0,
      onThumbPointerDown: e => o.current = e
    };
  function d(e, t) {
    return Hwn(e, o.current, s, t);
  }
  return n === `horizontal` ? <ScrollbarHorizontal {...u} ref={t} onThumbPositionChange={() => {
    if (i.viewport && a.current) {
      let e = Uwn(i.viewport.scrollLeft, s, i.dir);
      a.current.style.transform = `translate3d(${e}px, 0, 0)`;
    }
  }} onWheelScroll={e => {
    i.viewport && (i.viewport.scrollLeft = e);
  }} onDragScroll={e => {
    i.viewport && (i.viewport.scrollLeft = d(e, i.dir));
  }} /> : n === `vertical` ? <ScrollbarVertical {...u} ref={t} onThumbPositionChange={() => {
    if (i.viewport && a.current) {
      let e = Uwn(i.viewport.scrollTop, s);
      a.current.style.transform = `translate3d(0, ${e}px, 0)`;
    }
  }} onWheelScroll={e => {
    i.viewport && (i.viewport.scrollTop = e);
  }} onDragScroll={e => {
    i.viewport && (i.viewport.scrollTop = d(e));
  }} /> : null;
});
var ScrollbarHorizontal = React.forwardRef((e, t) => {
  let {
      sizes: n,
      onSizesChange: r,
      ...i
    } = e,
    a = kH(AH, e.__scopeScrollArea),
    [o, s] = React.useState(),
    c = React.useRef(null),
    l = RN(t, c, a.onScrollbarXChange);
  return React.useEffect(() => {
    c.current && s(getComputedStyle(c.current));
  }, [c]), <ScrollbarImpl data-orientation="horizontal" {...i} ref={l} sizes={n} style={{
    bottom: 0,
    left: a.dir === `rtl` ? `var(--radix-scroll-area-corner-width)` : 0,
    right: a.dir === `ltr` ? `var(--radix-scroll-area-corner-width)` : 0,
    "--radix-scroll-area-thumb-width": NH(n) + `px`,
    ...e.style
  }} onThumbPointerDown={t => e.onThumbPointerDown(t.x)} onDragScroll={t => e.onDragScroll(t.x)} onWheelScroll={(t, n) => {
    if (a.viewport) {
      let r = a.viewport.scrollLeft + t.deltaX;
      e.onWheelScroll(r), Gwn(r, n) && t.preventDefault();
    }
  }} onResize={() => {
    c.current && a.viewport && o && r({
      content: a.viewport.scrollWidth,
      viewport: a.viewport.offsetWidth,
      scrollbar: {
        size: c.current.clientWidth,
        paddingStart: MH(o.paddingLeft),
        paddingEnd: MH(o.paddingRight)
      }
    });
  }} />;
});
var ScrollbarVertical = React.forwardRef((e, t) => {
  let {
      sizes: n,
      onSizesChange: r,
      ...i
    } = e,
    a = kH(AH, e.__scopeScrollArea),
    [o, s] = React.useState(),
    c = React.useRef(null),
    l = RN(t, c, a.onScrollbarYChange);
  return React.useEffect(() => {
    c.current && s(getComputedStyle(c.current));
  }, [c]), <ScrollbarImpl data-orientation="vertical" {...i} ref={l} sizes={n} style={{
    top: 0,
    right: a.dir === `ltr` ? 0 : void 0,
    left: a.dir === `rtl` ? 0 : void 0,
    bottom: `var(--radix-scroll-area-corner-height)`,
    "--radix-scroll-area-thumb-height": NH(n) + `px`,
    ...e.style
  }} onThumbPointerDown={t => e.onThumbPointerDown(t.y)} onDragScroll={t => e.onDragScroll(t.y)} onWheelScroll={(t, n) => {
    if (a.viewport) {
      let r = a.viewport.scrollTop + t.deltaY;
      e.onWheelScroll(r), Gwn(r, n) && t.preventDefault();
    }
  }} onResize={() => {
    c.current && a.viewport && o && r({
      content: a.viewport.scrollHeight,
      viewport: a.viewport.offsetHeight,
      scrollbar: {
        size: c.current.clientHeight,
        paddingStart: MH(o.paddingTop),
        paddingEnd: MH(o.paddingBottom)
      }
    });
  }} />;
});
var [Nwn, Pwn] = bwn(AH);
var ScrollbarImpl = React.forwardRef((e, t) => {
  let {
      __scopeScrollArea: n,
      sizes: r,
      hasThumb: i,
      onThumbChange: a,
      onThumbPointerUp: o,
      onThumbPointerDown: s,
      onThumbPositionChange: c,
      onDragScroll: l,
      onWheelScroll: u,
      onResize: d,
      ...f
    } = e,
    p = kH(AH, n),
    [m, h] = React.useState(null),
    g = RN(t, e => h(e)),
    _ = React.useRef(null),
    v = React.useRef(``),
    y = p.viewport,
    b = r.content - r.viewport,
    x = qN(u),
    S = qN(c),
    C = PH(d, 10);
  function w(e) {
    if (_.current) {
      let t = e.clientX - _.current.left,
        n = e.clientY - _.current.top;
      l({
        x: t,
        y: n
      });
    }
  }
  return React.useEffect(() => {
    let e = e => {
      let t = e.target;
      m?.contains(t) && x(e, b);
    };
    return document.addEventListener(`wheel`, e, {
      passive: false
    }), () => document.removeEventListener(`wheel`, e, {
      passive: false
    });
  }, [y, m, b, x]), React.useEffect(S, [r, S]), FH(m, C), FH(p.content, C), <Nwn scope={n} scrollbar={m} hasThumb={i} onThumbChange={qN(a)} onThumbPointerUp={qN(o)} onThumbPositionChange={S} onThumbPointerDown={qN(s)}><Primitive.div {...f} ref={g} style={{
      position: `absolute`,
      ...f.style
    }} onPointerDown={VN(e.onPointerDown, e => {
      e.button === 0 && (e.target.setPointerCapture(e.pointerId), _.current = m.getBoundingClientRect(), v.current = document.body.style.webkitUserSelect, document.body.style.webkitUserSelect = `none`, p.viewport && (p.viewport.style.scrollBehavior = `auto`), w(e));
    })} onPointerMove={VN(e.onPointerMove, w)} onPointerUp={VN(e.onPointerUp, e => {
      let t = e.target;
      t.hasPointerCapture(e.pointerId) && t.releasePointerCapture(e.pointerId), document.body.style.webkitUserSelect = v.current, p.viewport && (p.viewport.style.scrollBehavior = ``), _.current = null;
    })} /></Nwn>;
});
var jH = `ScrollAreaThumb`;
var RadixThumb = React.forwardRef((e, t) => {
  let {
      forceMount: n,
      ...r
    } = e,
    i = Pwn(jH, e.__scopeScrollArea);
  return <Presence present={n || i.hasThumb}><ThumbImpl ref={t} {...r} /></Presence>;
});
var ThumbImpl = React.forwardRef((e, t) => {
  let {
      __scopeScrollArea: n,
      style: r,
      ...i
    } = e,
    a = kH(jH, n),
    o = Pwn(jH, n),
    {
      onThumbPositionChange: s
    } = o,
    c = RN(t, e => o.onThumbChange(e)),
    l = React.useRef(void 0),
    u = PH(() => {
      l.current &&= (l.current(), void 0);
    }, 100);
  return React.useEffect(() => {
    let e = a.viewport;
    if (e) {
      let t = () => {
        if (u(), !l.current) {
          let t = Kwn(e, s);
          l.current = t, s();
        }
      };
      return s(), e.addEventListener(`scroll`, t), () => e.removeEventListener(`scroll`, t);
    }
  }, [a.viewport, u, s]), <Primitive.div data-state={o.hasThumb ? `visible` : `hidden`} {...i} ref={c} style={{
    width: `var(--radix-scroll-area-thumb-width)`,
    height: `var(--radix-scroll-area-thumb-height)`,
    ...r
  }} onPointerDownCapture={VN(e.onPointerDownCapture, e => {
    let t = e.target.getBoundingClientRect(),
      n = e.clientX - t.left,
      r = e.clientY - t.top;
    o.onThumbPointerDown({
      x: n,
      y: r
    });
  })} onPointerUp={VN(e.onPointerUp, o.onThumbPointerUp)} />;
});
RadixThumb.displayName = jH;
var Rwn = `ScrollAreaCorner`;
var RadixCorner = React.forwardRef((e, t) => {
  let n = kH(Rwn, e.__scopeScrollArea),
    r = !!(n.scrollbarX && n.scrollbarY);
  return n.type !== `scroll` && r ? <CornerImpl {...e} ref={t} /> : null;
});
RadixCorner.displayName = Rwn;
var CornerImpl = React.forwardRef((e, t) => {
  let {
      __scopeScrollArea: n,
      ...r
    } = e,
    i = kH(Rwn, n),
    [a, o] = React.useState(0),
    [s, c] = React.useState(0),
    l = !!(a && s);
  return FH(i.scrollbarX, () => {
    let e = i.scrollbarX?.offsetHeight || 0;
    i.onCornerHeightChange(e), c(e);
  }), FH(i.scrollbarY, () => {
    let e = i.scrollbarY?.offsetWidth || 0;
    i.onCornerWidthChange(e), o(e);
  }), l ? <Primitive.div {...r} ref={t} style={{
    width: a,
    height: s,
    position: `absolute`,
    right: i.dir === `ltr` ? 0 : void 0,
    left: i.dir === `rtl` ? 0 : void 0,
    bottom: 0,
    ...e.style
  }} /> : null;
});
function MH(e) {
  return e ? parseInt(e, 10) : 0;
}

function Vwn(e, t) {
  let n = e / t;
  return isNaN(n) ? 0 : n;
}

function NH(e) {
  let t = Vwn(e.viewport, e.content),
    n = e.scrollbar.paddingStart + e.scrollbar.paddingEnd,
    r = (e.scrollbar.size - n) * t;
  return Math.max(r, 18);
}

function Hwn(e, t, n, r = `ltr`) {
  let i = NH(n),
    a = i / 2,
    o = t || a,
    s = i - o,
    c = n.scrollbar.paddingStart + o,
    l = n.scrollbar.size - n.scrollbar.paddingEnd - s,
    u = n.content - n.viewport,
    d = r === `ltr` ? [0, u] : [u * -1, 0];
  return Wwn([c, l], d)(e);
}

function Uwn(e, t, n = `ltr`) {
  let r = NH(t),
    i = t.scrollbar.paddingStart + t.scrollbar.paddingEnd,
    a = t.scrollbar.size - i,
    o = t.content - t.viewport,
    s = a - r,
    c = _wn(e, n === `ltr` ? [0, o] : [o * -1, 0]);
  return Wwn([0, o], [0, s])(c);
}

function Wwn(e, t) {
  return n => {
    if (e[0] === e[1] || t[0] === t[1]) return t[0];
    let r = (t[1] - t[0]) / (e[1] - e[0]);
    return t[0] + r * (n - e[0]);
  };
}

function Gwn(e, t) {
  return e > 0 && e < t;
}

var Kwn = (e, t = () => {}) => {
  let n = {
      left: e.scrollLeft,
      top: e.scrollTop
    },
    r = 0;
  return function i() {
    let a = {
        left: e.scrollLeft,
        top: e.scrollTop
      },
      o = n.left !== a.left,
      s = n.top !== a.top;
    (o || s) && t(), n = a, r = window.requestAnimationFrame(i);
  }(), () => window.cancelAnimationFrame(r);
};
function PH(e, t) {
  let n = qN(e),
    r = React.useRef(0);
  return React.useEffect(() => () => window.clearTimeout(r.current), []), React.useCallback(() => {
    window.clearTimeout(r.current), r.current = window.setTimeout(n, t);
  }, [n, t]);
}

function FH(e, t) {
  let n = qN(t);
  UN(() => {
    let t = 0;
    if (e) {
      let r = new ResizeObserver(() => {
        cancelAnimationFrame(t), t = window.requestAnimationFrame(n);
      });
      return r.observe(e), () => {
        window.cancelAnimationFrame(t), r.unobserve(e);
      };
    }
  }, [e, n]);
}

var ScrollAreaRoot = RadixScrollArea;
var ScrollAreaViewport = RadixViewport;
var ScrollAreaScrollbar = RadixScrollbar;
var ScrollAreaThumb = RadixThumb;

export { ScrollAreaRoot, ScrollAreaScrollbar, ScrollAreaThumb, ScrollAreaViewport };
