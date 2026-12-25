import { Ffn, Ifn, KN, Lfn, Presence, Primitive, RN, React, UN, VN, WN, ZN, _L, createCollection, createContextScope, jsxRuntime } from "../runtime.js";

var CollapsibleRoot = React.forwardRef((e, t) => {
  let {
      __scopeCollapsible: n,
      open: r,
      defaultOpen: i,
      disabled: a,
      onOpenChange: o,
      ...s
    } = e,
    [c, l] = WN({
      prop: r,
      defaultProp: i ?? false,
      onChange: o,
      caller: _L
    });
  return <Ifn scope={n} disabled={a} contentId={ZN()} open={c} onOpenToggle={React.useCallback(() => l(e => !e), [l])}><Primitive.div data-state={Wfn(c)} data-disabled={a ? `` : void 0} {...s} ref={t} /></Ifn>;
});
CollapsibleRoot.displayName = _L;
var zfn = `CollapsibleTrigger`;
var CollapsibleTrigger = React.forwardRef((e, t) => {
  let {
      __scopeCollapsible: n,
      ...r
    } = e,
    i = Lfn(zfn, n);
  return <Primitive.button type="button" aria-controls={i.contentId} aria-expanded={i.open || false} data-state={Wfn(i.open)} data-disabled={i.disabled ? `` : void 0} disabled={i.disabled} {...r} ref={t} onClick={VN(e.onClick, i.onOpenToggle)} />;
});
CollapsibleTrigger.displayName = zfn;
var Vfn = `CollapsibleContent`;
var CollapsibleContent = React.forwardRef((e, t) => {
  let {
      forceMount: n,
      ...r
    } = e,
    i = Lfn(Vfn, e.__scopeCollapsible);
  return <Presence present={n || i.open}>{({
      present: e
    }) => <CollapsibleContentImpl {...r} ref={t} present={e} />}</Presence>;
});
CollapsibleContent.displayName = Vfn;
var CollapsibleContentImpl = React.forwardRef((e, t) => {
  let {
      __scopeCollapsible: n,
      present: r,
      children: i,
      ...a
    } = e,
    o = Lfn(Vfn, n),
    [s, c] = React.useState(r),
    l = React.useRef(null),
    u = RN(t, l),
    d = React.useRef(0),
    f = d.current,
    p = React.useRef(0),
    m = p.current,
    h = o.open || s,
    g = React.useRef(h),
    _ = React.useRef(void 0);
  return React.useEffect(() => {
    let e = requestAnimationFrame(() => g.current = false);
    return () => cancelAnimationFrame(e);
  }, []), UN(() => {
    let e = l.current;
    if (e) {
      _.current = _.current || {
        transitionDuration: e.style.transitionDuration,
        animationName: e.style.animationName
      }, e.style.transitionDuration = `0s`, e.style.animationName = `none`;
      let t = e.getBoundingClientRect();
      d.current = t.height, p.current = t.width, g.current || (e.style.transitionDuration = _.current.transitionDuration, e.style.animationName = _.current.animationName), c(r);
    }
  }, [o.open, r]), <Primitive.div data-state={Wfn(o.open)} data-disabled={o.disabled ? `` : void 0} id={o.contentId} hidden={!h} {...a} ref={u} style={{
    "--radix-collapsible-content-height": f ? `${f}px` : void 0,
    "--radix-collapsible-content-width": m ? `${m}px` : void 0,
    ...e.style
  }}>{h && i}</Primitive.div>;
});
function Wfn(e) {
  return e ? `open` : `closed`;
}

var Collapsible = CollapsibleRoot;
var CollapsibleButton = CollapsibleTrigger;
var CollapsibleBody = CollapsibleContent;
var vL = `Accordion`;
var Jfn = [`Home`, `End`, `ArrowDown`, `ArrowUp`, `ArrowLeft`, `ArrowRight`];
var [Yfn, Xfn, Zfn] = createCollection(vL);
var [yL, Qfn] = createContextScope(vL, [Zfn, Ffn]);
var $fn = Ffn();
var AccordionRoot = React.forwardRef((e, t) => {
  let {
      type: n,
      ...r
    } = e,
    i = r,
    a = r;
  return <Yfn.Provider scope={e.__scopeAccordion}>{n === `multiple` ? <AccordionMultiple {...a} ref={t} /> : <AccordionSingle {...i} ref={t} />}</Yfn.Provider>;
});
AccordionRoot.displayName = vL;
var [tpn, npn] = yL(vL);
var [rpn, ipn] = yL(vL, {
  collapsible: false
});
var AccordionSingle = React.forwardRef((e, t) => {
  let {
      value: n,
      defaultValue: r,
      onValueChange: i = () => {},
      collapsible: a = false,
      ...o
    } = e,
    [s, c] = WN({
      prop: n,
      defaultProp: r ?? ``,
      onChange: i,
      caller: vL
    });
  return jsxRuntime.jsx(tpn, {
    scope: e.__scopeAccordion,
    value: React.useMemo(() => s ? [s] : [], [s]),
    onItemOpen: c,
    onItemClose: React.useCallback(() => a && c(``), [a, c]),
    children: jsxRuntime.jsx(rpn, {
      scope: e.__scopeAccordion,
      collapsible: a,
      children: <AccordionImpl {...o} ref={t} />
    })
  });
});
var AccordionMultiple = React.forwardRef((e, t) => {
  let {
      value: n,
      defaultValue: r,
      onValueChange: i = () => {},
      ...a
    } = e,
    [o, s] = WN({
      prop: n,
      defaultProp: r ?? [],
      onChange: i,
      caller: vL
    }),
    c = React.useCallback(e => s((t = []) => [...t, e]), [s]),
    l = React.useCallback(e => s((t = []) => t.filter(t => t !== e)), [s]);
  return jsxRuntime.jsx(tpn, {
    scope: e.__scopeAccordion,
    value: o,
    onItemOpen: c,
    onItemClose: l,
    children: jsxRuntime.jsx(rpn, {
      scope: e.__scopeAccordion,
      collapsible: true,
      children: <AccordionImpl {...a} ref={t} />
    })
  });
});
var [spn, bL] = yL(vL);
var AccordionImpl = React.forwardRef((e, t) => {
  let {
      __scopeAccordion: n,
      disabled: r,
      dir: i,
      orientation: a = `vertical`,
      ...o
    } = e,
    s = RN(React.useRef(null), t),
    c = Xfn(n),
    l = KN(i) === `ltr`,
    u = VN(e.onKeyDown, e => {
      if (!Jfn.includes(e.key)) return;
      let t = e.target,
        n = c().filter(e => !e.ref.current?.disabled),
        r = n.findIndex(e => e.ref.current === t),
        i = n.length;
      if (r === -1) return;
      e.preventDefault();
      let o = r,
        s = i - 1,
        u = () => {
          o = r + 1, o > s && (o = 0);
        },
        d = () => {
          o = r - 1, o < 0 && (o = s);
        };
      switch (e.key) {
        case `Home`:
          o = 0;
          break;
        case `End`:
          o = s;
          break;
        case `ArrowRight`:
          a === `horizontal` && (l ? u() : d());
          break;
        case `ArrowDown`:
          a === `vertical` && u();
          break;
        case `ArrowLeft`:
          a === `horizontal` && (l ? d() : u());
          break;
        case `ArrowUp`:
          a === `vertical` && d();
      }
      n[o % i].ref.current?.focus();
    });
  return jsxRuntime.jsx(spn, {
    scope: n,
    disabled: r,
    direction: i,
    orientation: a,
    children: <Yfn.Slot scope={n}><Primitive.div {...o} data-orientation={a} ref={s} onKeyDown={r ? void 0 : u} /></Yfn.Slot>
  });
});
var xL = `AccordionItem`;
var [lpn, upn] = yL(xL);
var AccordionItemImpl = React.forwardRef((e, t) => {
  let {
      __scopeAccordion: n,
      value: r,
      ...i
    } = e,
    a = bL(xL, n),
    o = npn(xL, n),
    s = $fn(n),
    c = ZN(),
    l = r && o.value.includes(r) || false,
    u = a.disabled || e.disabled;
  return jsxRuntime.jsx(lpn, {
    scope: n,
    open: l,
    disabled: u,
    triggerId: c,
    children: <Collapsible data-orientation={a.orientation} data-state={vpn(l)} {...s} {...i} ref={t} disabled={u} open={l} onOpenChange={e => {
      e ? o.onItemOpen(r) : o.onItemClose(r);
    }} />
  });
});
AccordionItemImpl.displayName = xL;
var fpn = `AccordionHeader`;
var AccordionHeader = React.forwardRef((e, t) => {
  let {
      __scopeAccordion: n,
      ...r
    } = e,
    i = bL(vL, n),
    a = upn(fpn, n);
  return <Primitive.h3 data-orientation={i.orientation} data-state={vpn(a.open)} data-disabled={a.disabled ? `` : void 0} {...r} ref={t} />;
});
AccordionHeader.displayName = fpn;
var mpn = `AccordionTrigger`;
var AccordionTriggerImpl = React.forwardRef((e, t) => {
  let {
      __scopeAccordion: n,
      ...r
    } = e,
    i = bL(vL, n),
    a = upn(mpn, n),
    o = ipn(mpn, n),
    s = $fn(n);
  return <Yfn.ItemSlot scope={n}><CollapsibleButton aria-disabled={a.open && !o.collapsible || void 0} data-orientation={i.orientation} id={a.triggerId} {...s} {...r} ref={t} /></Yfn.ItemSlot>;
});
AccordionTriggerImpl.displayName = mpn;
var gpn = `AccordionContent`;
var AccordionContentImpl = React.forwardRef((e, t) => {
  let {
      __scopeAccordion: n,
      ...r
    } = e,
    i = bL(vL, n),
    a = upn(gpn, n),
    o = $fn(n);
  return <CollapsibleBody role="region" aria-labelledby={a.triggerId} data-orientation={i.orientation} {...o} {...r} ref={t} style={{
    "--radix-accordion-content-height": `var(--radix-collapsible-content-height)`,
    "--radix-accordion-content-width": `var(--radix-collapsible-content-width)`,
    ...e.style
  }} />;
});
AccordionContentImpl.displayName = gpn;
function vpn(e) {
  return e ? `open` : `closed`;
}

var AccordionPrimitive = AccordionRoot;
var AccordionItemSlot = AccordionItemImpl;
var AccordionHeaderSlot = AccordionHeader;
var AccordionTriggerSlot = AccordionTriggerImpl;
var AccordionContentSlot = AccordionContentImpl;

export { AccordionContentSlot, AccordionHeaderSlot, AccordionItemSlot, AccordionPrimitive, AccordionTriggerSlot };
