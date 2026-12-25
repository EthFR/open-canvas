import { $g, AHt, Ah, B_, Ch, CompositeList, DM, Fg, FloatingFocusManager, FloatingPortal, Fmn, H_, InertBackdrop, Jh, Kh, Kie, NVt, Pmn, Qh, React, ScrollStyles, TM, Th, Tmn, U_, V_, Voe, W_, Wh, Xse, Yce, Yg, Yh, Ysn, _I, _M, bM, bg, ch, dHt, dh, dle, eg, eue, fg, fh, hM, h_, jmn, jsxRuntime, lg, mM, m_, mg, mh, o_, ocn, pM, pg, ph, qh, rg, s_, sg, ug, uh, ule, vI, v_, vg, vh, xHt, xg, y_, yg, z_ } from "../runtime.js";

var CheckContext = React.createContext(Fmn);
function ML(e = true) {
  let t = React.useContext(CheckContext);
  if (t.setValidityData === uh && !e) throw Error(mh(28));
  return t;
}

function Lmn(e, t, n, r, i = true, a) {
  let {
      registerFieldControl: o
    } = ML(),
    s = ch(() => Symbol());
  ph(() => {
    let c = s.current;
    i ? o(c, {
      controlRef: e,
      getValue: r,
      id: t,
      name: a,
      value: n
    }) : o(c, void 0);
  }, [e, i, r, t, a, o, s, n]), ph(() => {
    let e = s.current;
    return () => {
      o(e, void 0);
    };
  }, [o, s]);
}

var Rmn = React.createContext({
  disabled: false
});
function zmn() {
  return React.useContext(Rmn);
}

var Bmn = React.createContext({
  elementRef: {
    current: null
  },
  formRef: {
    current: {
      fields: new Map()
    }
  },
  errors: {},
  clearErrors: uh,
  validationMode: `onSubmit`,
  submitCountRef: {
    current: 0
  }
});
function Vmn() {
  return React.useContext(Bmn);
}

var Hmn = React.createContext({
  controlId: void 0,
  registerControlId: uh,
  resetControlId: uh,
  labelId: void 0,
  setLabelId: uh,
  messageIds: [],
  setMessageIds: uh,
  getDescriptionProps: e => e
});
function NL() {
  return React.useContext(Hmn);
}

function Umn(e, t, n, r = true, i) {
  let [a, o] = React.useState(),
    s = z_(i ? `${i}-label` : void 0),
    c = e ?? t ?? a;
  return ph(() => {
    let i = e || t || !r ? void 0 : Wmn(n.current, s);
    a !== i && o(i);
  }), c;
}

function Wmn(e, t) {
  let n = Gmn(e);
  if (n) return !n.id && t && (n.id = t), n.id || void 0;
}

function Gmn(e) {
  if (!e) return;
  let t = e.parentElement;
  if (t && t.tagName === `LABEL`) return t;
  let n = e.id;
  if (n) {
    let t = e.nextElementSibling;
    if (t && t.htmlFor === n) return t;
  }
  let r = e.labels;
  return r && r[0];
}

function PL(e = {}) {
  let {
      id: t,
      enabled: n = true
    } = e,
    {
      controlId: r,
      registerControlId: i,
      resetControlId: a
    } = NL(),
    o = z_(),
    s = ch(() => Symbol()),
    c = React.useRef(false),
    l = React.useRef(false),
    u = mg(() => {
      c.current && i !== uh && (c.current = false, i(s.current, void 0));
    });
  return ph(() => {
    if (!n || i === uh) {
      u();
      return;
    }
    let e;
    if (t !== void 0) l.current = true, e = t;else if (l.current) e = o;else {
      a();
      return;
    }
    e === void 0 ? u() : (c.current = true, i(s.current, e));
  }, [t, n, i, a, o, s, u]), ph(() => u, [u]), (n ? r : void 0) ?? t ?? o;
}

var Kmn = React.createContext(void 0);
function qmn() {
  return React.useContext(Kmn);
}

var CheckGroupContext = React.createContext(void 0);
var Ymn = `data-parent`;
var ToggleCheckbox = React.forwardRef(function (e, t) {
  let {
      checked: n,
      className: r,
      defaultChecked: i = false,
      "aria-labelledby": a,
      disabled: o = false,
      form: s,
      id: c,
      indeterminate: l = false,
      inputRef: u,
      name: d,
      onCheckedChange: f,
      parent: p = false,
      readOnly: m = false,
      render: h,
      required: g = false,
      uncheckedValue: _,
      value: v,
      nativeButton: y = false,
      style: b,
      ...x
    } = e,
    {
      clearErrors: S
    } = Vmn(),
    {
      disabled: C,
      name: w,
      setDirty: T,
      setFilled: E,
      setFocused: D,
      setTouched: O,
      state: k,
      validationMode: A,
      validityData: j,
      validation: M
    } = ML(),
    N = zmn(),
    {
      labelId: P,
      registerControlId: F,
      getDescriptionProps: I
    } = NL(),
    L = qmn(),
    ee = L?.allValues === void 0 ? void 0 : L.parent,
    te = ee !== void 0,
    R = C || N.disabled || L?.disabled || o,
    ne = w ?? d,
    re = v ?? ne,
    ie = z_(),
    ae = L?.registerControlId !== F,
    oe = PL({
      id: c || void 0,
      enabled: ae
    }),
    se = y ? oe : ie,
    ce = {};
  te && (p ? ce = ee.getParentProps() : re !== void 0 && (ce = ee.getChildProps(re)));
  let {
      checked: le = n,
      indeterminate: ue = l,
      onCheckedChange: de,
      ...fe
    } = ce,
    pe = L?.value,
    me = React.useRef(null),
    {
      getButtonProps: he,
      buttonRef: ge
    } = hM({
      disabled: R,
      native: y
    }),
    _e = L?.validation ?? M,
    [ve, ye] = pM({
      controlled: re !== void 0 && pe !== void 0 && !p ? pe.includes(re) : le,
      default: i,
      name: `Checkbox`,
      state: `checked`
    }),
    be = te ? !!le : ve,
    xe = te && ue || l;
  Lmn(me, ie, ve, void 0, !L && !R, d);
  let Se = ee?.registerChildId,
    Ce = React.useRef(null),
    we = _e.registerInput,
    Te = L ? re : void 0,
    Ee = React.useCallback(e => we(e, {
      controlRef: me,
      value: Te
    }), [we, Te]),
    De = fg(u, Ce, p ? void 0 : Ee),
    Oe = Umn(a, P, Ce, !y, oe);
  ph(() => {
    Ce.current && (Ce.current.indeterminate = xe), L || E(ve);
  }, [ve, xe, L, E]), DM(ve, () => {
    L || (S(ne), T(ve !== j.initialValue), _e.change(ve));
  });
  let ke = Yg({
    checked: ve,
    disabled: R,
    form: s,
    name: p ? void 0 : ne,
    id: y ? void 0 : oe,
    required: g,
    ref: De,
    style: ne ? xg : bg,
    tabIndex: -1,
    type: `checkbox`,
    "aria-hidden": true,
    onChange(e) {
      if (e.nativeEvent.defaultPrevented) return;
      if (m) {
        e.preventDefault();
        return;
      }
      let t = e.currentTarget.checked,
        n = lg(eg, e.nativeEvent);
      if (f?.(t, n), !n.isCanceled && (de?.(t, n), !n.isCanceled && (ye(t), re !== void 0 && L !== void 0 && !p && !te))) {
        let e = t ? [...L.value, re] : L.value.filter(e => e !== re);
        L.setValue(e, n);
      }
    },
    onClick(e) {
      e.stopPropagation();
    },
    onFocus() {
      me.current?.focus();
    }
  }, v === void 0 ? fh : {
    value: (L ? ve && v : v) || ``
  }, I, e => _e.getValidationProps(R, e));
  React.useEffect(() => {
    if (!ee || re === void 0) return;
    let e = ee.disabledStatesRef.current;
    return e.set(re, R), () => {
      e.delete(re);
    };
  }, [ee, R, re]);
  let Ae = React.useMemo(() => ({
      ...k,
      checked: be,
      disabled: R,
      readOnly: m,
      required: g,
      indeterminate: xe
    }), [k, be, R, m, g, xe]),
    je = Pmn(Ae),
    Me = $g(`span`, e, {
      state: Ae,
      ref: [ge, me, t],
      props: [{
        id: se,
        role: `checkbox`,
        "aria-checked": xe ? `mixed` : be,
        "aria-readonly": m || void 0,
        "aria-required": g || void 0,
        "aria-labelledby": Oe,
        [Ymn]: p ? `` : void 0,
        onFocus() {
          R || D(true);
        },
        onBlur() {
          let e = Ce.current;
          e && (O(true), D(false), A === `onBlur` && _e.commit(L ? pe : e.checked));
        },
        onKeyDown(e) {
          if (e.key !== `Enter` || (e.preventBaseUIHandler(), e.defaultPrevented)) return;
          let t = Ce.current?.form ?? null,
            n = e.currentTarget,
            r = e.nativeEvent,
            i = e.preventDefault,
            a = r.preventDefault,
            o = false;
          e.preventDefault = () => {
            o = true, i.call(e);
          }, r.preventDefault = () => {
            o = true, a.call(r);
          }, a.call(r), Ah(n).queueMicrotask(() => {
            e.preventDefault = i, r.preventDefault = a, o || Tmn(t)?.click();
          });
        },
        onClick(e) {
          if (m || R) return;
          e.preventDefault();
          let t = Ce.current;
          t && mM(t, e);
        }
      }, x, fe, he, I, e => _e.getValidationProps(R, e)],
      stateAttributesMapping: je
    }),
    Ne = Me.props.id;
  return ph(() => {
    if (Se && !p && re !== void 0 && Ne !== void 0) return Se(re, Ne);
  }, [Se, p, re, Ne]), <CheckGroupContext.Provider value={Ae}>{Me}{!ve && !L && ne && !p && _ !== void 0 && <input type="hidden" form={s} name={ne} value={_} disabled={R} />}<input {...ke} suppressHydrationWarning /></CheckGroupContext.Provider>;
});
function Zmn(e) {
  let t = React.useRef(true);
  t.current && (t.current = false, e());
}

var SelectContext = React.createContext(void 0);
var SelectListContext = React.createContext(void 0);
var SelectValueContext = React.createContext(void 0);
function FL() {
  let e = React.useContext(SelectContext);
  if (e === void 0) throw Error(mh(60));
  return e;
}

function IL() {
  let e = React.useContext(SelectListContext);
  if (e === void 0) throw Error(mh(101));
  return e;
}

function thn() {
  let e = React.useContext(SelectValueContext);
  if (e === void 0) throw Error(mh(61));
  return e;
}

function nhn(e, t, n = Object.is) {
  let {
    length: r
  } = e;
  if (r !== t.length) return false;
  for (let i = 0; i < r; i += 1) if (!n(e[i], t[i])) return false;
  return true;
}

var LL = (e, t) => Object.is(e, t);
function RL(e, t, n) {
  return e == null || t == null ? Object.is(e, t) : n(e, t);
}

function rhn(e, t, n) {
  return Array.isArray(e) && Array.isArray(t) ? !nhn(e, t, (e, t) => RL(e, t, n)) : e !== t;
}

function zL(e, t, n) {
  return e ? e.some(e => e !== void 0 && RL(t, e, n)) : false;
}

function BL(e, t, n) {
  return e ? e.findIndex(e => e !== void 0 && RL(e, t, n)) : -1;
}

function ihn(e, t) {
  if (t !== LL) return n => zL(e, n, t);
  let n = new Set(e);
  return n.delete(void 0), t => n.has(t) && (t !== 0 || e.some(e => Object.is(t, e)));
}

function VL(e, t, n, r) {
  let i = r && Array.isArray(t) ? e.findIndex(ihn(t, n)) : BL(e, t, n);
  return i === -1 ? null : i;
}

function ahn(e, t, n, r, i, a) {
  return zL(r, t, i) ? a != null && e > a && zL(r, n[a], i) ? a : e : e === a ? VL(n, r, i, true) : a;
}

function ohn(e, t, n) {
  return e.filter(e => !RL(t, e, n));
}

function shn(e) {
  if (e == null) return ``;
  if (typeof e == `string`) return e;
  try {
    return JSON.stringify(e);
  } catch {
    return String(e);
  }
}

function chn(e) {
  return typeof e == `object` && !!e && Array.isArray(e.items);
}

function lhn(e) {
  return chn(e?.[0]);
}

function HL(e) {
  return lhn(e) ? e.flatMap(e => e.items) : e;
}

function uhn(e) {
  if (!Array.isArray(e)) return e != null && `null` in e;
  let t = e;
  if (lhn(t)) {
    for (let e of t) for (let t of e.items) if (t && t.value == null && t.label != null) return true;
    return false;
  }
  for (let e of t) if (e && e.value == null && e.label != null) return true;
  return false;
}

function UL(e, t) {
  if (t && e != null) return t(e) ?? ``;
  if (e && typeof e == `object`) {
    if (`label` in e && e.label != null) return String(e.label);
    if (`value` in e) return String(e.value);
  }
  return shn(e);
}

function WL(e, t) {
  return t && e != null ? t(e) ?? `` : e && typeof e == `object` && `value` in e && `label` in e ? shn(e.value) : shn(e);
}

function dhn(e, t, n) {
  function r() {
    return UL(e, n);
  }
  if (n && e != null) return n(e);
  if (e && typeof e == `object` && `label` in e && e.label != null) return e.label;
  if (t && !Array.isArray(t)) return (Object.hasOwn(t, e) ? t[e] : void 0) ?? r();
  if (Array.isArray(t)) {
    let n = HL(t);
    if (typeof e != `object` || !e) {
      let t = n.find(t => t.value === e);
      return t && t.label != null ? t.label : r();
    }
    if (`value` in e) {
      let t = n.find(t => t && t.value === e.value);
      if (t && t.label != null) return t.label;
    }
  }
  return r();
}

function renderSelectItems(e, t, n) {
  return e.reduce((e, r, i) => (i > 0 && e.push(`, `), e.push(<React.Fragment key={i}>{dhn(r, t, n)}</React.Fragment>), e), []);
}

var phn = {
  id: e => e.id,
  labelId: e => e.labelId,
  modal: e => e.modal,
  items: e => e.items,
  itemToStringLabel: e => e.itemToStringLabel,
  isItemEqualToValue: e => e.isItemEqualToValue,
  value: e => e.value,
  hasSelectedValue: e => {
    let {
      value: t,
      multiple: n,
      itemToStringValue: r
    } = e;
    return t == null ? false : n && Array.isArray(t) ? t.length > 0 : WL(t, r) !== ``;
  },
  hasNullItemLabel: (e, t) => t ? uhn(e.items) : false,
  open: e => e.open,
  mounted: e => e.mounted,
  forceMount: e => e.forceMount,
  transitionStatus: e => e.transitionStatus,
  openMethod: e => e.openMethod,
  activeIndex: e => e.activeIndex,
  selectedIndex: e => e.selectedIndex,
  isActive: (e, t) => e.activeIndex === t,
  isSelected: (e, t) => {
    let n = e.isItemEqualToValue,
      r = e.value;
    return e.multiple ? Array.isArray(r) && r.some(e => RL(t, e, n)) : RL(t, r, n);
  },
  isSelectedByFocus: (e, t) => e.selectedIndex === t,
  popupProps: e => e.popupProps,
  triggerProps: e => e.triggerProps,
  triggerElement: e => e.triggerElement,
  positionerElement: e => e.positionerElement,
  listElement: e => e.listElement,
  popupSide: e => e.popupSide,
  scrollUpArrowVisible: e => e.scrollUpArrowVisible,
  scrollDownArrowVisible: e => e.scrollDownArrowVisible,
  hasScrollArrows: e => e.hasScrollArrows
};
function SelectRoot(e) {
  let {
      id: t,
      value: n,
      defaultValue: r = null,
      onValueChange: i,
      open: a,
      defaultOpen: o = false,
      onOpenChange: s,
      name: c,
      form: l,
      autoComplete: u,
      disabled: d = false,
      readOnly: f = false,
      required: p = false,
      modal: m = true,
      actionsRef: h,
      inputRef: g,
      onOpenChangeComplete: _,
      items: v,
      multiple: y = false,
      itemToStringLabel: b,
      itemToStringValue: x,
      isItemEqualToValue: S = LL,
      highlightItemOnHover: C = true,
      children: w
    } = e,
    {
      clearErrors: T
    } = Vmn(),
    {
      setDirty: E,
      setTouched: D,
      setFocused: O,
      validityData: k,
      setFilled: A,
      name: j,
      disabled: M,
      validation: N,
      validationMode: P
    } = ML(),
    F = PL({
      id: t
    }),
    I = M || d,
    L = j ?? c,
    [ee, te] = pM({
      controlled: n,
      default: y ? r ?? dh : r,
      name: `Select`,
      state: `value`
    }),
    [R, ne] = pM({
      controlled: a,
      default: o,
      name: `Select`,
      state: `open`
    }),
    re = React.useRef([]),
    ie = React.useRef([]),
    ae = React.useRef(null),
    oe = React.useRef(null),
    se = React.useRef(0),
    ce = React.useRef(null),
    le = React.useRef([]),
    ue = React.useRef(false),
    de = React.useRef(null),
    fe = React.useRef(null),
    pe = React.useRef({
      allowSelectedMouseUp: false,
      allowUnselectedMouseUp: false,
      dragY: 0
    }),
    me = React.useRef(false),
    he = React.useRef(ee),
    {
      mounted: ge,
      setMounted: _e,
      transitionStatus: ve
    } = h_(R),
    {
      openMethod: ye,
      triggerProps: be
    } = dHt(R),
    xe = ch(() => new m_({
      id: F,
      labelId: void 0,
      modal: m,
      multiple: y,
      itemToStringLabel: b,
      itemToStringValue: x,
      isItemEqualToValue: S,
      value: ee,
      open: R,
      mounted: ge,
      transitionStatus: ve,
      items: v,
      forceMount: false,
      openMethod: null,
      activeIndex: null,
      selectedIndex: null,
      popupProps: fh,
      triggerProps: fh,
      triggerElement: null,
      positionerElement: null,
      listElement: null,
      popupSide: null,
      scrollUpArrowVisible: false,
      scrollDownArrowVisible: false,
      hasScrollArrows: false
    }, {
      setValue: uh,
      setOpen: uh,
      handleScrollArrowVisibility: uh,
      onOpenChangeComplete: uh,
      listRef: re,
      popupRef: ae,
      scrollHandlerRef: oe,
      scrollArrowsMountedCountRef: se,
      valueRef: ce,
      valuesRef: le,
      labelsRef: ie,
      typingRef: ue,
      selectionRef: pe,
      firstItemTextRef: de,
      selectedItemTextRef: fe,
      alignItemWithTriggerActiveRef: me,
      initialValueRef: he
    }, phn)).current,
    Se = xe.useState(`activeIndex`),
    Ce = xe.useState(`selectedIndex`),
    we = xe.useState(`triggerElement`),
    Te = xe.useState(`positionerElement`),
    Ee = eue(ye),
    De = ye ?? Ee,
    Oe = React.useMemo(() => y ? `` : WL(ee, x), [y, ee, x]),
    ke = React.useMemo(() => y && Array.isArray(ee) ? ee.map(e => WL(e, x)) : WL(ee, x), [y, ee, x]);
  Lmn(pg(we), F, ee, mg(() => ke), !I, c);
  let Ae = y ? Array.isArray(ee) && ee.length > 0 : ee != null && Oe !== ``;
  ph(() => {
    A(Ae);
  }, [Ae, A]), ph(function () {
    let e = VL(le.current, ee, S, y);
    e === null && (fe.current = null), R || xe.set(`selectedIndex`, e);
  }, [y, R, ee, S, xe]), DM(ee, () => {
    T(L), E(rhn(ee, k.initialValue, S)), N.change(ee);
  });
  let je = mg((e, t) => {
      s?.(e, t), t.isCanceled || (ne(e), e || t.reason !== `focus-out` && t.reason !== `outside-press` || (D(true), O(false), P === `onBlur` && N.commit(ee)));
    }),
    Me = mg(() => {
      _e(false), xe.update({
        activeIndex: null,
        openMethod: null,
        scrollUpArrowVisible: false,
        scrollDownArrowVisible: false
      }), _?.(false);
    });
  v_({
    enabled: !h,
    open: R,
    ref: ae,
    onComplete() {
      R || Me();
    }
  }), React.useImperativeHandle(h, () => ({
    unmount: Me
  }), [Me]);
  let Ne = mg((e, t) => {
      i?.(e, t), t.isCanceled || te(e);
    }),
    Pe = mg(e => {
      let t = ocn(e.scrollHeight, e.clientHeight),
        n = vI(e.scrollTop, t),
        r = n > 0,
        i = n < t;
      xe.set(`scrollUpArrowVisible`, r), xe.set(`scrollDownArrowVisible`, i);
    }),
    Fe = Yce({
      open: R,
      onOpenChange: je,
      elements: {
        reference: we,
        floating: Te
      }
    }),
    Ie = o_(Fe, {
      enabled: !I,
      event: `mousedown`
    }),
    Le = s_(Fe),
    Re = ule(Fe, {
      enabled: !I,
      listRef: re,
      activeIndex: Se,
      selectedIndex: Ce,
      disabledIndices: dh,
      onNavigate(e) {
        (e !== null || R) && xe.set(`activeIndex`, e);
      },
      focusItemOnHover: C
    }),
    ze = dle(Fe, {
      enabled: !I && (R || !f && !y),
      listRef: ie,
      activeIndex: Se,
      selectedIndex: Ce,
      disabledIndices: e => AHt(re.current[e]),
      onMatch(e) {
        R ? xe.set(`activeIndex`, e) : Ne(le.current[e], lg(eg));
      },
      onTyping(e) {
        ue.current = e;
      }
    }),
    Be = React.useMemo(() => Yg(ze.reference, Re.reference, Le.reference, Ie.reference, be), [Ie.reference, ze.reference, Re.reference, Le.reference, be]),
    Ve = React.useMemo(() => Yg(y_, ze.floating, Re.floating, Le.floating), [ze.floating, Re.floating, Le.floating]),
    He = Re.item ?? fh;
  xe.useContextCallback(`setValue`, Ne), xe.useContextCallback(`setOpen`, je), xe.useContextCallback(`handleScrollArrowVisibility`, Pe), xe.useContextCallback(`onOpenChangeComplete`, _), Zmn(() => {
    xe.update({
      popupProps: Ve,
      triggerProps: Be
    });
  }), xe.useSyncedValues({
    id: F,
    modal: m,
    multiple: y,
    value: ee,
    open: R,
    mounted: ge,
    transitionStatus: ve,
    popupProps: Ve,
    triggerProps: Be,
    items: v,
    itemToStringLabel: b,
    itemToStringValue: x,
    isItemEqualToValue: S,
    openMethod: De
  });
  let Ue = React.useMemo(() => ({
      disabled: I,
      readOnly: f,
      required: p,
      multiple: y,
      highlightItemOnHover: C,
      itemProps: He
    }), [I, f, p, y, C, He]),
    We = fg(g, N.inputRef),
    Ge = y ? void 0 : L,
    Ke = React.useMemo(() => !y || !Array.isArray(ee) || !L ? null : ee.map(e => {
      let t = WL(e, x);
      return <input type="hidden" form={l} name={L} value={t} disabled={I} key={t} />;
    }), [y, ee, l, L, x, I]);
  return <SelectContext.Provider value={xe}><SelectListContext.Provider value={Ue}><SelectValueContext.Provider value={Fe}>{w}</SelectValueContext.Provider></SelectListContext.Provider><input {...N.getValidationProps(I, {
      onFocus() {
        xe.state.triggerElement?.focus({
          focusVisible: true
        });
      },
      onChange(e) {
        if (e.nativeEvent.defaultPrevented || I || f) return;
        let t = e.currentTarget.value,
          n = lg(eg, e.nativeEvent);
        function r() {
          if (y) return;
          let e = t.toLowerCase(),
            r = le.current.findIndex(t => WL(t, x).toLowerCase() === e || UL(t, b).toLowerCase() === e);
          r === -1 && (r = le.current.findIndex((t, n) => {
            let r = ie.current[n];
            return r != null && r.toLowerCase() === e;
          }));
          let i = le.current[r];
          i != null && Ne(i, n);
        }
        xe.set(`forceMount`, true), queueMicrotask(r);
      }
    })} id={F && Ge == null ? `${F}-hidden-input` : void 0} form={l} name={Ge} autoComplete={u} value={Oe} disabled={I} required={p && !(y && Ae)} readOnly={f} ref={We} style={L ? xg : bg} tabIndex={-1} aria-hidden suppressHydrationWarning />{Ke}</SelectContext.Provider>;
}

function hhn(e, t) {
  return e ?? t;
}

var ghn = `data-popup-side`;
var _hn = 400;
var vhn = {
  ...Jh,
  ...jmn,
  popupSide: e => e ? {
    [ghn]: e
  } : null,
  value: () => null
};
var SelectTriggerImpl = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      id: i,
      disabled: a = false,
      nativeButton: o = true,
      style: s,
      ...c
    } = e,
    {
      setTouched: l,
      setFocused: u,
      validationMode: d,
      validation: f,
      state: p,
      disabled: m
    } = ML(),
    {
      labelId: h
    } = NL(),
    g = FL(),
    {
      readOnly: _,
      required: v,
      disabled: y
    } = IL(),
    b = m || y || a,
    x = g.useState(`open`),
    S = g.useState(`mounted`),
    C = g.useState(`value`),
    w = g.useState(`triggerProps`),
    T = g.useState(`positionerElement`),
    E = g.useState(`listElement`),
    D = g.useState(`popupSide`),
    O = g.useState(`id`),
    k = g.useState(`labelId`),
    A = g.useState(`hasSelectedValue`),
    j = S && T ? D : null,
    M = i ?? O,
    N = hhn(h, k);
  PL({
    id: i
  });
  let P = pg(T),
    F = React.useRef(null),
    {
      getButtonProps: I,
      buttonRef: L
    } = hM({
      disabled: b,
      native: o
    }),
    ee = g.useStateSetter(`triggerElement`),
    te = vh(),
    R = vh(),
    ne = vh();
  React.useEffect(() => {
    if (x) return ne.start(_hn, () => {
      g.context.selectionRef.current.allowUnselectedMouseUp = true, g.context.selectionRef.current.allowSelectedMouseUp = true;
    }), () => {
      ne.clear();
    };
    g.context.selectionRef.current = {
      allowSelectedMouseUp: false,
      allowUnselectedMouseUp: false,
      dragY: 0
    }, R.clear();
  }, [x, g, R, ne]);
  let re = Yg(w, {
      id: M,
      role: `combobox`,
      "aria-expanded": x,
      "aria-haspopup": `listbox`,
      "aria-controls": x ? E?.id ?? Qh(T)?.id : void 0,
      "aria-labelledby": N,
      "aria-readonly": _ || void 0,
      "aria-required": v || void 0,
      tabIndex: b ? -1 : 0,
      onFocus(e) {
        u(true), x && g.context.alignItemWithTriggerActiveRef.current && g.context.setOpen(false, lg(eg, e.nativeEvent)), te.start(0, () => {
          g.set(`forceMount`, true);
        });
      },
      onBlur(e) {
        Wh(T, e.relatedTarget) || (l(true), u(false), d === `onBlur` && f.commit(C));
      },
      onMouseDown(e) {
        if (x) return;
        let t = yg(e.currentTarget);
        function n(e) {
          if (!F.current) return;
          let t = e.target;
          Wh(F.current, t) || Wh(P.current, t) || xHt(e, F.current) || g.context.setOpen(false, lg(sg, e));
        }
        R.start(0, () => {
          t.addEventListener(`mouseup`, n, {
            once: true
          });
        });
      }
    }, c, I),
    ie = f.getValidationProps(b, re);
  ie.role = `combobox`;
  let ae = {
    ...p,
    open: x,
    disabled: b,
    value: C,
    readOnly: _,
    popupSide: j,
    placeholder: !A
  };
  return $g(`button`, e, {
    ref: [t, F, L, ee],
    state: ae,
    stateAttributesMapping: vhn,
    props: ie
  });
});
var bhn = {
  value: () => null
};
var SelectValueImpl = React.forwardRef(function (e, t) {
  let {
      className: n,
      render: r,
      children: i,
      placeholder: a,
      style: o,
      ...s
    } = e,
    c = FL(),
    l = c.useState(`value`),
    u = c.useState(`items`),
    d = c.useState(`itemToStringLabel`),
    f = c.useState(`hasSelectedValue`),
    p = !f && a != null && i == null,
    m = c.useState(`hasNullItemLabel`, p),
    h = {
      value: l,
      placeholder: !f
    },
    g = null;
  return g = typeof i == `function` ? i(l) : i ?? (p && !m ? a : Array.isArray(l) ? renderSelectItems(l, u, d) : dhn(l, u, d)), $g(`span`, e, {
    state: h,
    ref: [t, c.context.valueRef],
    props: [{
      children: g
    }, s],
    stateAttributesMapping: bhn
  });
});
var SelectIcon = React.forwardRef(function (e, t) {
  let {
    render: n,
    className: r,
    style: i,
    ...a
  } = e;
  return $g(`span`, e, {
    state: {
      open: FL().useState(`open`)
    },
    ref: t,
    props: [{
      "aria-hidden": true,
      children: `▼`
    }, a],
    stateAttributesMapping: qh
  });
});
var SelectPortal = React.forwardRef(function (e, t) {
  let n = FL(),
    r = n.useState(`mounted`),
    i = n.useState(`forceMount`);
  return r || i ? <FloatingPortal ref={t} {...e} /> : null;
});
var SelectPositionContext = React.createContext(void 0);
function Thn() {
  let e = React.useContext(SelectPositionContext);
  if (!e) throw Error(mh(59));
  return e;
}

function GL(e, t) {
  e && Object.assign(e.style, t);
}

var Ehn = {
  position: `relative`,
  maxHeight: `100%`,
  overflowX: `hidden`,
  overflowY: `auto`
};
var Dhn = {
  position: `fixed`
};
var SelectPositioner = React.forwardRef(function (e, t) {
  let {
      anchor: n,
      className: r,
      render: i,
      positionMethod: a,
      side: o,
      align: s,
      sideOffset: c,
      alignOffset: l,
      collisionBoundary: u = `clipping-ancestors`,
      collisionPadding: d,
      arrowPadding: f,
      sticky: p,
      disableAnchorTracking: m,
      alignItemWithTrigger: h = true,
      collisionAvoidance: g = Voe,
      style: _,
      ...v
    } = e,
    y = FL(),
    b = thn(),
    x = y.useState(`open`),
    S = y.useState(`mounted`),
    C = y.useState(`modal`),
    w = y.useState(`value`),
    T = y.useState(`openMethod`),
    E = y.useState(`positionerElement`),
    D = y.useState(`triggerElement`),
    O = y.useState(`isItemEqualToValue`),
    k = y.useState(`transitionStatus`),
    A = React.useRef(null),
    j = React.useRef(null),
    [M, N] = React.useState(h),
    P = S && M && T !== `touch`;
  !S && M !== h && N(h), React.useImperativeHandle(y.context.alignItemWithTriggerActiveRef, () => P), TM((P || C) && x, T === `touch`, E, D);
  let F = V_({
      anchor: n,
      floatingRootContext: b,
      positionMethod: a,
      mounted: S,
      side: o,
      sideOffset: c,
      align: s,
      alignOffset: l,
      arrowPadding: f,
      collisionBoundary: u,
      collisionPadding: d,
      sticky: p,
      disableAnchorTracking: m ?? P,
      collisionAvoidance: g,
      keepMounted: true
    }),
    I = P ? `none` : F.side,
    L = P ? Dhn : F.positionerStyles,
    ee = {
      open: x,
      side: I,
      align: F.align,
      anchorHidden: F.anchorHidden
    };
  ph(() => {
    y.set(`popupSide`, F.side);
  }, [y, F.side]);
  let te = U_(e, ee, {
      styles: L,
      transitionStatus: k,
      props: v,
      refs: [t, y.useStateSetter(`positionerElement`)],
      hidden: !S,
      inert: !x
    }),
    R = React.useRef(0),
    ne = mg(e => {
      if (y.context.valuesRef.current.length === 0) return;
      let t = R.current;
      R.current = e.size;
      let n = lg(eg);
      if (t !== 0 && !y.state.multiple && w !== null && BL(y.context.valuesRef.current, w, O) === -1) {
        let e = y.context.initialValueRef.current,
          t = e != null && BL(y.context.valuesRef.current, e, O) !== -1 ? e : null;
        y.context.setValue(t, n), t === null && (y.set(`selectedIndex`, null), y.context.selectedItemTextRef.current = null);
      }
      if (t !== 0 && y.state.multiple && Array.isArray(w)) {
        let e = w.filter(e => BL(y.context.valuesRef.current, e, O) !== -1);
        e.length !== w.length && (y.context.setValue(e, n), e.length === 0 && (y.set(`selectedIndex`, null), y.context.selectedItemTextRef.current = null));
      }
      if (x && P) {
        y.update({
          scrollUpArrowVisible: false,
          scrollDownArrowVisible: false
        });
        let e = {
          height: ``
        };
        GL(E, e), GL(y.context.popupRef.current, e);
      }
    }),
    re = React.useMemo(() => ({
      ...F,
      side: I,
      alignItemWithTriggerActive: P,
      setControlledAlignItemWithTrigger: N,
      scrollUpArrowRef: A,
      scrollDownArrowRef: j
    }), [F, I, P, N]);
  return <CompositeList elementsRef={y.context.listRef} labelsRef={y.context.labelsRef} onMapChange={ne}><SelectPositionContext.Provider value={re}>{S && C && <InertBackdrop inert={W_(!x)} cutout={D} />}{te}</SelectPositionContext.Provider></CompositeList>;
});
var khn = `--transform-origin`;
var Ahn = {
  ...Yh,
  ...Kh
};
var SelectPopup = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      finalFocus: a,
      ...o
    } = e,
    s = FL(),
    {
      multiple: c,
      readOnly: l,
      highlightItemOnHover: u
    } = IL(),
    d = thn(),
    {
      side: f,
      align: p,
      alignItemWithTriggerActive: m,
      isPositioned: h,
      setControlledAlignItemWithTrigger: g
    } = Thn(),
    _ = NVt(true) != null,
    v = B_(),
    {
      nonce: y,
      disableStyleElements: b
    } = Ysn(),
    x = s.useState(`id`),
    S = s.useState(`open`),
    C = s.useState(`openMethod`),
    w = s.useState(`mounted`),
    T = s.useState(`popupProps`),
    E = s.useState(`transitionStatus`),
    D = s.useState(`triggerElement`),
    O = s.useState(`positionerElement`),
    k = s.useState(`listElement`),
    A = React.useRef(false),
    j = React.useRef(false),
    M = React.useRef({}),
    N = vg(),
    P = mg(e => {
      if (!O || !s.context.popupRef.current || !j.current) return;
      let t = O.style.top === `0px`,
        n = O.style.bottom === `0px`;
      if (A.current || !m || !t && !n) {
        s.context.handleScrollArrowVisibility(e);
        return;
      }
      let r = Nhn(O),
        i = qL(O.getBoundingClientRect().height, `y`, r),
        a = yg(O),
        o = Ah(O),
        c = o.getComputedStyle(O),
        l = parseFloat(c.marginTop),
        u = parseFloat(c.marginBottom),
        d = Mhn(o.getComputedStyle(s.context.popupRef.current)),
        f = Math.min(a.documentElement.clientHeight - l - u, d),
        p = e.scrollTop,
        h = KL(e),
        g = null,
        _ = e => {
          O.style.height = `${e}px`;
        },
        v = t ? h - p : p,
        y = Math.min(i + v, f);
      if (v <= 1) {
        let n = _I(v, 0, f - i);
        n > 0 && _(i + n), e.scrollTop = t ? h : 0, f - (i + n) <= 1 && (A.current = true), s.context.handleScrollArrowVisibility(e);
        return;
      }
      f - y > 1 ? g = t ? 1 / 0 : 0 : n && p < h && (g = p - (v - (i + v - f)));
      let b = Math.ceil(y);
      if (b !== 0 && _(b), g != null) {
        let t = _I(g, 0, KL(e));
        Math.abs(e.scrollTop - t) > 1 && (e.scrollTop = t);
      }
      b >= f - 1 && (A.current = true), s.context.handleScrollArrowVisibility(e);
    });
  React.useImperativeHandle(s.context.scrollHandlerRef, () => P, [P]), v_({
    open: S,
    ref: s.context.popupRef,
    onComplete() {
      S && s.context.onOpenChangeComplete(true);
    }
  });
  let F = {
    open: S,
    transitionStatus: E,
    side: f,
    align: p
  };
  ph(() => {
    O && s.context.popupRef.current && !Object.keys(M.current).length && (M.current = {
      top: O.style.top || `0`,
      left: O.style.left || `0`,
      right: O.style.right,
      height: O.style.height,
      bottom: O.style.bottom,
      minHeight: O.style.minHeight,
      maxHeight: O.style.maxHeight,
      marginTop: O.style.marginTop,
      marginBottom: O.style.marginBottom
    });
  }, [s, O]), ph(() => {
    S || m || (j.current = false, A.current = false, GL(O, M.current));
  }, [S, m, O]), ph(() => {
    let e = s.context.popupRef.current;
    if (!S || !D || !O || !e || m && !h || s.state.transitionStatus === `ending`) return;
    if (j.current = true, e.style.removeProperty(khn), !m) {
      N.request(() => s.context.handleScrollArrowVisibility(k || e));
      return;
    }
    let t = Fhn(e);
    try {
      let t = s.context.selectedItemTextRef.current;
      t?.isConnected || (t = !s.select(`hasSelectedValue`) && s.context.firstItemTextRef.current?.isConnected ? s.context.firstItemTextRef.current : null);
      let n = s.context.valueRef.current,
        r = Ah(O),
        i = r.getComputedStyle(O),
        a = r.getComputedStyle(e),
        o = yg(D),
        c = Nhn(D),
        l = JL(D.getBoundingClientRect(), c),
        d = JL(O.getBoundingClientRect(), c),
        f = l.height,
        p = k || e,
        m = p.scrollHeight,
        h = parseFloat(a.borderBottomWidth),
        _ = parseFloat(i.marginTop) || 10,
        y = parseFloat(i.marginBottom) || 10,
        b = parseFloat(i.minHeight) || 100,
        x = Mhn(a),
        S = o.documentElement.clientHeight - _ - y,
        C = o.documentElement.clientWidth,
        w = S - l.bottom + f,
        T,
        E = v === `rtl` ? l.right - d.width : l.left,
        j = 0;
      if (t && n) {
        let e = JL(n.getBoundingClientRect(), c);
        T = JL(t.getBoundingClientRect(), c), E = d.left + (v === `rtl` ? e.right - T.right : e.left - T.left);
        let r = e.top - l.top + e.height / 2;
        j = T.top - d.top + T.height / 2 - r;
      }
      let N = w + j + y + h,
        P = Math.min(S, N),
        F = S - _ - y,
        I = N - P,
        L = C - 5;
      O.style.left = `${_I(E, 5, L - d.width)}px`, O.style.height = `${P}px`, O.style.maxHeight = `none`, O.style.marginTop = `${_}px`, O.style.marginBottom = `${y}px`, e.style.height = `100%`;
      let ee = KL(p),
        te = I >= ee - 1;
      te && (P = Math.min(S, d.height) - (I - ee));
      let R = l.top < 20 || l.bottom > S - 20 || Math.ceil(P) + 1 < Math.min(m, b),
        ne = (r.visualViewport?.scale ?? 1) !== 1 && Ch;
      if (R || ne) {
        GL(O, M.current), g(false);
        return;
      }
      let re = Math.max(b, P);
      if (te) {
        let e = Math.max(0, S - N);
        O.style.top = d.height >= F ? `0` : `${e}px`, O.style.height = `${P}px`, p.scrollTop = KL(p);
      } else O.style.bottom = `0`, p.scrollTop = I;
      if (T) {
        let t = d.top,
          n = d.height,
          r = T.top + T.height / 2,
          i = _I(n > 0 ? (r - t) / n * 100 : 50, 0, 100);
        e.style.setProperty(khn, `50% ${i}%`);
      }
      (re === S || P >= x) && (A.current = true), s.context.handleScrollArrowVisibility(p), u && s.state.selectedIndex === null && s.state.activeIndex === null && s.context.listRef.current[0] != null && s.set(`activeIndex`, 0);
    } finally {
      t();
    }
  }, [s, S, O, D, m, g, N, k, u, v, h]), React.useEffect(() => {
    if (!m || !O || !S) return;
    let e = Ah(O);
    function t(e) {
      s.context.setOpen(false, lg(Kie, e));
    }
    return ug(e, `resize`, t);
  }, [s, m, O, S]);
  let I = {
      ...(k ? {
        role: `presentation`
      } : {
        role: `listbox`,
        "aria-multiselectable": c || void 0,
        "aria-readonly": l || void 0,
        id: `${x}-list`
      }),
      onKeyDown(e) {
        _ && bM.has(e.key) && e.stopPropagation();
      },
      onScroll(e) {
        k || P(e.currentTarget);
      },
      ...(m && {
        style: k ? {
          height: `100%`
        } : Ehn
      }),
      className: !k && m ? ScrollStyles.className : void 0
    },
    L = $g(`div`, e, {
      ref: [t, s.context.popupRef],
      state: F,
      stateAttributesMapping: Ahn,
      props: [T, I, H_(E), o]
    });
  return <React.Fragment>{!b && ScrollStyles.getElement(y)}<FloatingFocusManager context={d} modal={false} disabled={!w} openInteractionType={C} returnFocus={a} restoreFocus>{L}</FloatingFocusManager></React.Fragment>;
});
function Mhn(e) {
  let t = e.maxHeight;
  return t.endsWith(`px`) && parseFloat(t) || 1 / 0;
}

function KL(e) {
  return ocn(e.scrollHeight, e.clientHeight);
}

function Nhn(e) {
  return Xse.getScale(e);
}

function qL(e, t, n) {
  return e / n[t];
}

function JL(e, t) {
  return Fg({
    x: qL(e.x, `x`, t),
    y: qL(e.y, `y`, t),
    width: qL(e.width, `x`, t),
    height: qL(e.height, `y`, t)
  });
}

var Phn = [[`transform`, `none`], [`scale`, `1`], [`translate`, `0 0`]];
function Fhn(e) {
  let {
      style: t
    } = e,
    n = {};
  for (let [e, r] of Phn) n[e] = t.getPropertyValue(e), t.setProperty(e, r, `important`);
  return () => {
    for (let [e] of Phn) {
      let r = n[e];
      r ? t.setProperty(e, r) : t.removeProperty(e);
    }
  };
}

var SelectList = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      ...a
    } = e,
    o = FL(),
    {
      multiple: s,
      readOnly: c
    } = IL(),
    {
      alignItemWithTriggerActive: l
    } = Thn(),
    u = o.useState(`hasScrollArrows`),
    d = o.useState(`openMethod`),
    f = {
      id: `${o.useState(`id`)}-list`,
      role: `listbox`,
      "aria-multiselectable": s || void 0,
      "aria-readonly": c || void 0,
      onScroll(e) {
        o.context.scrollHandlerRef.current?.(e.currentTarget);
      },
      ...(l && {
        style: Ehn
      }),
      className: u && d !== `touch` ? ScrollStyles.className : void 0
    };
  return $g(`div`, e, {
    ref: [t, o.useStateSetter(`listElement`)],
    props: [f, a]
  });
});
var SelectItemContext = React.createContext(void 0);
function Rhn() {
  let e = React.useContext(SelectItemContext);
  if (!e) throw Error(mh(57));
  return e;
}

var SelectItemImpl = React.memo(React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      value: a = null,
      label: o,
      disabled: s = false,
      nativeButton: c = false,
      ...l
    } = e,
    u = React.useRef(null),
    d = _M({
      guess: true,
      label: o,
      textRef: u
    }),
    f = FL(),
    {
      itemProps: p,
      multiple: m,
      disabled: h,
      readOnly: g
    } = IL(),
    _ = h || s,
    v = f.useState(`isActive`, d.index),
    y = f.useState(`open`),
    b = f.useState(`isSelected`, a),
    x = f.useState(`isSelectedByFocus`, d.index),
    S = f.useState(`isItemEqualToValue`),
    C = d.index,
    w = React.useRef(null);
  ph(() => {
    let e = f.context.valuesRef.current;
    return e[C] = a, () => {
      delete e[C];
    };
  }, [C, a, f]), ph(() => {
    let e = f.state.value,
      t = f.state.selectedIndex,
      n = t,
      r;
    m && Array.isArray(e) ? (n = ahn(C, a, f.context.valuesRef.current, e, S, t), r = n === C, C === t && !r && (f.context.selectedItemTextRef.current = null)) : (r = e !== void 0 && RL(a, e, S), r && (n = C)), f.set(`selectedIndex`, n), r && u.current && (f.context.selectedItemTextRef.current = u.current);
  }, [C, m, S, f, a]);
  let T = React.useRef(`mouse`),
    E = React.useRef(false),
    {
      getButtonProps: D,
      buttonRef: O
    } = hM({
      disabled: _,
      focusableWhenDisabled: true,
      native: c,
      composite: true
    }),
    k = {
      disabled: _,
      selected: b,
      highlighted: v
    };
  function A(e) {
    if (h || g) return;
    let t = f.state.value;
    if (m) {
      let n = Array.isArray(t) ? t : [],
        r = b ? ohn(n, a, S) : [...n, a];
      f.context.setValue(r, lg(rg, e));
    } else f.context.setValue(a, lg(rg, e)), f.context.setOpen(false, lg(rg, e));
  }
  function j() {
    f.context.selectionRef.current.dragY = 0;
  }
  let M = {
      role: `option`,
      "aria-selected": b,
      tabIndex: y && v ? 0 : -1,
      onKeyDown(e) {
        f.set(`activeIndex`, C), e.key === ` ` && f.context.typingRef.current && e.preventDefault();
      },
      onClick(e) {
        let t = T.current !== `touch`,
          n = e.nativeEvent.pointerType,
          r = t && Th(e.nativeEvent) && (n !== void 0 || v),
          i = t && !r && !E.current;
        E.current = false, _ || i || A(e.nativeEvent);
      },
      onPointerEnter(e) {
        T.current = e.pointerType;
      },
      onPointerMove(e) {
        if (e.pointerType === `mouse` && e.buttons === 1) {
          let t = f.context.selectionRef.current;
          t.dragY += e.movementY, t.dragY ** 2 >= 64 && (t.allowUnselectedMouseUp = true);
        }
      },
      onPointerDown(e) {
        T.current = e.pointerType, E.current = true, j();
      },
      onMouseUp() {
        if (j(), _ || T.current === `touch` || E.current) return;
        let e = !f.context.selectionRef.current.allowSelectedMouseUp && b,
          t = !f.context.selectionRef.current.allowUnselectedMouseUp && !b;
        e || t || (E.current = true, w.current?.click(), E.current = false);
      }
    },
    N = $g(`div`, e, {
      ref: [O, t, d.ref, w],
      state: k,
      props: [p, M, l, D]
    }),
    P = React.useMemo(() => ({
      selected: b,
      index: C,
      textRef: u,
      selectedByFocus: x
    }), [b, C, u, x]);
  return <SelectItemContext.Provider value={P}>{N}</SelectItemContext.Provider>;
}));
var SelectItemIndicator = React.forwardRef(function (e, t) {
  let {
    selected: n
  } = Rhn();
  return e.keepMounted || n ? <SelectItemText {...e} ref={t} /> : null;
});
var SelectItemText = React.memo(React.forwardRef((e, t) => {
  let {
      render: n,
      className: r,
      style: i,
      keepMounted: a,
      ...o
    } = e,
    {
      selected: s
    } = Rhn(),
    c = React.useRef(null),
    {
      transitionStatus: l,
      setMounted: u
    } = h_(s),
    d = $g(`span`, e, {
      ref: [t, c],
      state: {
        selected: s,
        transitionStatus: l
      },
      props: [{
        "aria-hidden": true,
        children: `✔️`
      }, o],
      stateAttributesMapping: Kh
    });
  return v_({
    batch: true,
    enabled: !s,
    open: s,
    ref: c,
    onComplete() {
      s || u(false);
    }
  }), d;
}));
var SelectItemContent = React.memo(React.forwardRef(function (e, t) {
  let {
      index: n,
      textRef: r,
      selectedByFocus: i
    } = Rhn(),
    a = FL(),
    {
      render: o,
      className: s,
      style: c,
      ...l
    } = e;
  return $g(`div`, e, {
    ref: [React.useCallback(e => {
      e && (n === 0 && (a.context.firstItemTextRef.current = e), i && (a.context.selectedItemTextRef.current = e));
    }, [a, n, i]), t, r],
    props: l
  });
}));
var SelectScrollArrow = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      direction: a,
      keepMounted: o,
      ...s
    } = e,
    c = a === `up`,
    l = FL(),
    {
      side: u,
      scrollDownArrowRef: d,
      scrollUpArrowRef: f
    } = Thn(),
    p = c ? `scrollUpArrowVisible` : `scrollDownArrowVisible`,
    m = l.useState(p),
    h = l.useState(`openMethod`),
    g = m && h !== `touch`,
    _ = vh(),
    v = c ? f : d,
    {
      mounted: y,
      transitionStatus: b,
      setMounted: x
    } = h_(g);
  ph(() => (l.context.scrollArrowsMountedCountRef.current += 1, l.set(`hasScrollArrows`, true), () => {
    l.context.scrollArrowsMountedCountRef.current = Math.max(0, l.context.scrollArrowsMountedCountRef.current - 1), l.context.scrollArrowsMountedCountRef.current === 0 && l.set(`hasScrollArrows`, false);
  }), [l]), v_({
    open: g,
    ref: v,
    onComplete() {
      g || x(false);
    }
  });
  let S = $g(`div`, e, {
    ref: [t, v],
    state: {
      direction: a,
      visible: g,
      side: u,
      transitionStatus: b
    },
    props: [{
      "aria-hidden": true,
      children: c ? `▲` : `▼`,
      style: {
        position: `absolute`
      },
      onMouseMove(e) {
        if (e.movementX === 0 && e.movementY === 0 || _.isStarted()) return;
        l.set(`activeIndex`, null);
        function t() {
          let e = l.state.listElement ?? l.context.popupRef.current;
          if (!e) return;
          l.set(`activeIndex`, null), l.context.handleScrollArrowVisibility(e);
          let n = ocn(e.scrollHeight, e.clientHeight),
            r = vI(e.scrollTop, n),
            i = r === (c ? 0 : n),
            a = l.context.listRef.current;
          if (r !== e.scrollTop && (e.scrollTop = r), i) _.clear();else {
            if (a.length > 0) {
              let t = v.current?.offsetHeight || 0;
              e.scrollTop = Whn(a, c, r, e.clientHeight, t, n);
            }
            _.start(40, t);
          }
        }
        _.start(40, t);
      },
      onMouseLeave() {
        _.clear();
      }
    }, s],
    stateAttributesMapping: Kh
  });
  return y || o ? S : null;
});
function Whn(e, t, n, r, i, a) {
  if (t) {
    let t = 0,
      r = n + i - 1;
    for (let n = 0; n < e.length; n += 1) {
      let i = e[n];
      if (i && i.offsetTop >= r) {
        t = n;
        break;
      }
    }
    let o = Math.max(0, t - 1),
      s = e[o];
    return o < t && s ? vI(s.offsetTop - i, a) : 0;
  }
  let o = e.length - 1,
    s = n + r - i + 1;
  for (let t = 0; t < e.length; t += 1) {
    let n = e[t];
    if (n && n.offsetTop + n.offsetHeight > s) {
      o = Math.max(0, t - 1);
      break;
    }
  }
  let c = Math.min(e.length - 1, o + 1),
    l = e[c];
  return c > o && l ? vI(l.offsetTop + l.offsetHeight - r + i, a) : a;
}

var SelectScrollUp = React.forwardRef(function (e, t) {
  return <SelectScrollArrow {...e} ref={t} direction="down" />;
});
var SelectScrollDown = React.forwardRef(function (e, t) {
  return <SelectScrollArrow {...e} ref={t} direction="up" />;
});
var SelectGroupContext = React.createContext(void 0);
var SelectGroupImpl = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      ...a
    } = e,
    [o, s] = React.useState(),
    c = React.useMemo(() => ({
      labelId: o,
      setLabelId: s
    }), [o, s]),
    l = $g(`div`, e, {
      ref: t,
      props: [{
        role: `group`,
        "aria-labelledby": o
      }, a]
    });
  return <SelectGroupContext.Provider value={c}>{l}</SelectGroupContext.Provider>;
});
var SelectSeparatorImpl = React.forwardRef(function (e, t) {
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
      role: `presentation`
    }, o]
  });
});

export { BL, CheckContext, HL, LL, Lmn, ML, NL, PL, RL, SelectGroupImpl, SelectIcon, SelectItemContent, SelectItemImpl, SelectItemIndicator, SelectList, SelectPopup, SelectPortal, SelectPositioner, SelectRoot, SelectScrollDown, SelectScrollUp, SelectSeparatorImpl, SelectTriggerImpl, SelectValueImpl, ToggleCheckbox, UL, VL, Vmn, WL, Zmn, ahn, hhn, lhn, ohn, rhn, uhn, zL };
