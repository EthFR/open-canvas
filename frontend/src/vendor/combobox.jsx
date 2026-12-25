import { $g, BL, B_, Bie, CheckContext, CompositeList, DM, Dh, FloatingFocusManager, FloatingPortal, Fmn, Gh, HL, H_, Hh, Hie, Hre, InertBackdrop, Jh, Kh, LL, Lmn, ML, NL, Nh, Oi, PL, RL, React, Rie, Sh, TM, UL, U_, Uie, VL, V_, Vie, Vmn, Voe, WL, W_, Wh, Yce, Yg, Yh, Zmn, _M, ag, ahn, bg, ch, dHt, defineMessages, dh, dle, eg, fg, fh, hM, h_, hhn, ig, jmn, jsxRuntime, kmn, lg, lhn, m_, mg, mh, o_, ohn, pM, pg, ph, q5n, qie, rg, rhn, s_, sg, uh, uhn, ule, v_, vh, wh, xHt, xg, xh, y_, yg, zL, z_, zh, zie } from "../runtime.js";

var ComboboxContext = React.createContext(void 0);
var ComboboxListContext = React.createContext(void 0);
var ComboboxItemContext = React.createContext(void 0);
var ComboboxInputContext = React.createContext(false);
var ComboboxTextContext = React.createContext(``);
function JV() {
  let e = React.useContext(ComboboxContext);
  if (!e) throw Error(mh(22));
  return e;
}

function YV() {
  let e = React.useContext(ComboboxListContext);
  if (!e) throw Error(mh(23));
  return e;
}

function XV() {
  let e = React.useContext(ComboboxItemContext);
  if (!e) throw Error(mh(24));
  return e;
}

function $5n() {
  return React.useContext(ComboboxTextContext);
}

function e7n() {
  return React.useContext(ComboboxInputContext);
}

var t7n = {
  id: e => e.id,
  labelId: e => e.labelId,
  items: e => e.items,
  selectedValue: e => e.selectedValue,
  hasSelectionChips: e => {
    let t = e.selectedValue;
    return Array.isArray(t) && t.length > 0;
  },
  hasSelectedValue: e => {
    let {
      selectedValue: t,
      selectionMode: n
    } = e;
    return t == null ? false : n === `multiple` && Array.isArray(t) ? t.length > 0 : true;
  },
  hasNullItemLabel: (e, t) => t ? uhn(e.items) : false,
  open: e => e.open,
  mounted: e => e.mounted,
  forceMounted: e => e.forceMounted,
  inline: e => e.inline,
  activeIndex: e => e.activeIndex,
  selectedIndex: e => e.selectedIndex,
  isActive: (e, t) => e.activeIndex === t,
  isSelected: (e, t) => {
    let n = e.isItemEqualToValue,
      r = e.selectedValue;
    return Array.isArray(r) ? r.some(e => RL(t, e, n)) : RL(t, r, n);
  },
  transitionStatus: e => e.transitionStatus,
  popupProps: e => e.popupProps,
  listProps: e => e.listProps,
  inputProps: e => e.inputProps,
  triggerProps: e => e.triggerProps,
  itemProps: e => e.itemProps,
  positionerElement: e => e.positionerElement,
  listElement: e => e.listElement,
  popupId: e => e.popupId,
  triggerElement: e => e.triggerElement,
  inputElement: e => e.inputElement,
  inputGroupElement: e => e.inputGroupElement,
  popupSide: e => e.popupSide,
  openMethod: e => e.openMethod,
  inputInsidePopup: e => e.inputInsidePopup,
  inputOwnsFormValue: e => e.inputOwnsFormValue,
  selectionMode: e => e.selectionMode,
  name: e => e.name,
  form: e => e.form,
  disabled: e => e.disabled,
  readOnly: e => e.readOnly,
  required: e => e.required,
  grid: e => e.grid,
  virtualized: e => e.virtualized,
  itemToStringLabel: e => e.itemToStringLabel,
  isItemEqualToValue: e => e.isItemEqualToValue,
  modal: e => e.modal,
  autoHighlight: e => e.autoHighlight
};
function n7n(e) {
  return e == null ? void 0 : `${e}-popup`;
}

function r7n(e, t) {
  return (n, r) => n != null && e.contains(n, r, t);
}

function i7n(e) {
  return Array.isArray(e) ? e.map(e => i7n(e)).join(`,`) : e == null ? `` : String(e);
}

var a7n = new Map();
function o7n(e = {}) {
  let t = {
      usage: `search`,
      sensitivity: `base`,
      ignorePunctuation: true,
      ...e
    },
    n = `${i7n(e.locale)}|${JSON.stringify(t)}`,
    r = a7n.get(n);
  if (r) return r;
  let i = new Intl.Collator(e.locale, t),
    a = {
      contains(e, t, n) {
        if (!t) return true;
        let r = UL(e, n);
        for (let e = 0; e <= r.length - t.length; e += 1) if (i.compare(r.slice(e, e + t.length), t) === 0) return true;
        return false;
      },
      startsWith(e, t, n) {
        if (!t) return true;
        let r = UL(e, n);
        return i.compare(r.slice(0, t.length), t) === 0;
      },
      endsWith(e, t, n) {
        if (!t) return true;
        let r = UL(e, n),
          a = t.length;
        return r.length >= a && i.compare(r.slice(r.length - a), t) === 0;
      }
    };
  return a7n.set(n, a), a;
}

var s7n = o7n;
function c7n(e, t = false) {
  let {
    overflowY: n
  } = zh(e);
  return n !== `auto` && n !== `scroll` ? false : t ? e.clientHeight > 0 : e.scrollHeight > e.clientHeight;
}

var l7n = Symbol(`none`);
var u7n = {
  value: l7n,
  index: -1
};
function d7n(e, t, n) {
  let r = e.get(t);
  if (r !== void 0 || n === LL) return r;
  for (let [r, i] of e) if (RL(r, t, n)) return i;
}

function ComboboxRoot(e) {
  let {
      id: t,
      onOpenChangeComplete: n,
      defaultSelectedValue: r = null,
      selectedValue: i,
      onSelectedValueChange: a,
      defaultInputValue: o,
      inputValue: s,
      open: c,
      defaultOpen: l = false,
      selectionMode: u,
      onItemHighlighted: d,
      name: f,
      form: p,
      disabled: m = false,
      readOnly: h = false,
      required: g = false,
      inputRef: _,
      grid: v = false,
      items: y,
      filteredItems: b,
      filter: x,
      filterQuery: S,
      openOnInputClick: C = true,
      autoHighlight: w = false,
      keepHighlight: T = false,
      highlightItemOnHover: E = true,
      loopFocus: D = true,
      itemToStringLabel: O,
      itemToStringValue: k,
      isItemEqualToValue: A = LL,
      virtualized: j = false,
      inline: M = false,
      fillInputOnItemPress: N = true,
      modal: P = false,
      limit: F = -1,
      autoComplete: I = `list`,
      formAutoComplete: L,
      locale: ee,
      submitOnItemClick: te = false
    } = e,
    {
      clearErrors: R
    } = Vmn(),
    {
      setDirty: ne,
      validityData: re,
      setFilled: ie,
      name: ae,
      disabled: oe,
      setTouched: se,
      setFocused: ce,
      validationMode: le,
      validation: ue
    } = ML(),
    de = B_(),
    fe = PL({
      id: t
    }),
    pe = s7n({
      locale: ee
    }),
    me = Array.isArray(y) ? null : y;
  if (me && typeof me.label != `function`) throw Error(mh(100));
  let he = me ? me.data : y,
    ge = me?.value,
    _e = ge ? void 0 : he,
    ve = React.useMemo(() => {
      if (!b || !ge) return;
      let e = HL(b),
        t = e.map(ge),
        n;
      return {
        values: t,
        findItem(r, i) {
          if (!n) {
            n = new Map();
            for (let r = 0; r < t.length; r += 1) n.has(t[r]) || n.set(t[r], e[r]);
          }
          return d7n(n, r, i);
        }
      };
    }, [b, ge]),
    ye = React.useMemo(() => me ? e => me.label(e, A, e => {
      let t = ve?.findItem(e, A);
      return t == null ? UL(e, O) : me.itemLabel(t);
    }) : O, [me, O, ve, A]),
    be = React.useMemo(() => me ? Object.assign(e => me.itemLabel(e), {
      selected: e => UL(e, ye)
    }) : O, [me, ye, O]);
  function xe(e) {
    return UL(e, ye);
  }
  let [Se, Ce] = React.useState(false),
    [we, Te] = React.useState(null),
    Ee = React.useRef(we),
    De = React.useRef([]),
    Oe = React.useRef([]),
    ke = React.useRef(null),
    Ae = React.useRef(null),
    je = React.useRef(null),
    Me = React.useRef(null),
    Ne = React.useRef(null),
    Pe = React.useRef(true),
    Fe = React.useRef(false),
    Ie = React.useRef(null),
    Le = React.useRef(null),
    Re = React.useRef(null),
    ze = React.useRef(u7n),
    Be = React.useRef(null),
    Ve = React.useRef([]),
    He = React.useRef(null),
    Ue = oe || m,
    We = ae ?? f,
    Ge = u === `multiple`,
    Ke = u === `single`,
    qe = s !== void 0 || o !== void 0,
    Je = he !== void 0,
    Ye = b !== void 0,
    Xe;
  Xe = w === `always` ? `always` : w ? `input-change` : false;
  let [Ze, Qe] = pM({
      controlled: i,
      default: Ge ? r ?? dh : r,
      name: `Combobox`,
      state: `selectedValue`
    }),
    $e = React.useMemo(() => x === null ? () => true : x === void 0 ? r7n(pe, be) : x, [x, pe, be]),
    et = ch(() => qe ? o ?? `` : Ke ? xe(Ze) : ``).current,
    [tt, nt] = pM({
      controlled: s,
      default: et,
      name: `Combobox`,
      state: `inputValue`
    }),
    [rt, it] = pM({
      controlled: c,
      default: l,
      name: `Combobox`,
      state: `open`
    }),
    at = lhn(he),
    ot = !rt && we !== null ? we : String(tt).trim(),
    st = Ke ? xe(Ze) : ``,
    ct = Ke && !Se && ot !== `` && st.length === ot.length && pe.contains(st, ot),
    lt = ct ? `` : S ?? ot,
    ut = Je && Ye && ct && (!me || me.hasValue(Ze, A)),
    dt = React.useMemo(() => he ? HL(he) : dh, [he]),
    ft = React.useMemo(() => {
      if (b && !ut) return b;
      if (!he) return dh;
      if (at) {
        let e = he,
          t = [],
          n = 0;
        for (let r of e) {
          if (F > -1 && n >= F) break;
          let e = F > -1 ? F - n : 1 / 0,
            i = lt === `` ? r.items.slice(0, e) : [];
          if (lt !== ``) for (let t of r.items) {
            if (i.length >= e) break;
            $e(t, lt, be) && i.push(t);
          }
          if (i.length > 0) {
            let e = {
              ...r,
              items: i
            };
            t.push(e), n += i.length;
          }
        }
        return t;
      }
      if (lt === ``) return F > -1 ? dt.slice(0, F) : dt;
      let e = [];
      for (let t of dt) {
        if (F > -1 && e.length >= F) break;
        $e(t, lt, be) && e.push(t);
      }
      return e;
    }, [b, ut, he, at, lt, F, $e, be, dt]),
    pt = React.useMemo(() => {
      if (ve && ft === b) return ve.values;
      let e = HL(ft);
      return ge ? e.map(e => ge(e)) : e;
    }, [ft, b, ve, ge]),
    mt = ch(() => {
      let e = null;
      return M && rt && Je && u !== `none` && (e = VL(pt, Ze, A, Ge)), new m_({
        id: fe,
        labelId: void 0,
        selectedValue: Ze,
        open: rt,
        items: _e,
        selectionMode: u,
        name: We,
        form: p,
        disabled: Ue,
        readOnly: h,
        required: g,
        grid: v,
        virtualized: j,
        openOnInputClick: C,
        itemToStringLabel: ye,
        isItemEqualToValue: A,
        modal: P,
        autoHighlight: Xe,
        submitOnItemClick: te,
        hasInputValue: qe,
        mounted: false,
        forceMounted: false,
        transitionStatus: `idle`,
        inline: M,
        activeIndex: null,
        selectedIndex: e,
        popupProps: {},
        listProps: {},
        inputProps: {},
        triggerProps: {},
        itemProps: fh,
        positionerElement: null,
        listElement: null,
        popupId: void 0,
        triggerElement: null,
        inputElement: null,
        inputGroupElement: null,
        popupSide: null,
        openMethod: null,
        inputInsidePopup: true,
        inputOwnsFormValue: u === `none`
      }, {
        onOpenChangeComplete: uh,
        setOpen: uh,
        setInputValue: uh,
        setSelectedValue: uh,
        setIndices: uh,
        handleSelection: uh,
        forceMount: uh,
        requestSubmit: uh,
        listRef: De,
        labelsRef: Oe,
        popupRef: ke,
        emptyRef: Ne,
        inputRef: Ae,
        startDismissRef: je,
        endDismissRef: Me,
        keyboardActiveRef: Pe,
        chipsContainerRef: Ie,
        clearRef: Le,
        valuesRef: Ve,
        pointerDownItemRef: He,
        selectionEventRef: Re
      }, t7n);
    }).current,
    ht = u === `none` ? tt : Ze,
    gt = React.useMemo(() => u === `none` ? ht : Array.isArray(Ze) ? Ze.map(e => WL(e, k)) : WL(Ze, k), [ht, k, u, Ze]),
    _t = mg(d),
    vt = mg(n),
    yt = mt.useState(`activeIndex`),
    bt = mt.useState(`selectedIndex`),
    xt = mt.useState(`positionerElement`),
    St = mt.useState(`listElement`),
    Ct = mt.useState(`triggerElement`),
    wt = mt.useState(`inputElement`),
    Tt = mt.useState(`inputGroupElement`),
    Et = mt.useState(`inline`),
    Dt = mt.useState(`inputInsidePopup`),
    Ot = mt.useState(`inputOwnsFormValue`),
    kt = Ke && !Dt && tt === st,
    At = pg(Ct),
    {
      mounted: jt,
      setMounted: Mt,
      transitionStatus: Nt
    } = h_(rt),
    {
      openMethod: Pt,
      triggerProps: Ft
    } = dHt(rt),
    It = mg(() => gt);
  Lmn(Dt ? At : Ae, fe, ht, It, !Ue, f);
  let Lt = mg(() => {
      he ? Oe.current = pt.map(xe) : mt.set(`forceMounted`, true);
    }),
    Rt = mg((e, t, n) => {
      if (t === -1) {
        if (ze.current === u7n) return;
        ze.current = u7n;
      } else ze.current = {
        value: e,
        index: t
      };
      _t(e, qie(n, void 0, {
        index: t
      }));
    }),
    zt = mg(e => {
      let t = {};
      e.activeIndex !== void 0 && (t.activeIndex = e.activeIndex), e.selectedIndex !== void 0 && (t.selectedIndex = e.selectedIndex), mt.update(t);
      let n = e.activeIndex;
      if (n === void 0) return;
      let r = e.type || `none`;
      n === null ? Rt(void 0, -1, r) : Rt(Ve.current[n], n, r);
    }),
    Bt = mg((t, n) => {
      if (e.onInputValueChange?.(t, n), !n.isCanceled) {
        if (Fe.current = n.reason === ag, n.reason === `input-change`) {
          rt && we !== null && Te(null);
          let e = n.event,
            r = e.inputType;
          if (e.type === `compositionend` || r != null && r !== `` && r !== `insertReplacementText`) {
            let e = t.trim() !== ``;
            e && Ce(true), Be.current = {
              hasQuery: e
            };
            let n = mt.state.listElement;
            if (!mt.state.virtualized && n) {
              let e = ke.current;
              for (let t of Hh(n.firstElementChild ?? n)) {
                if (!Nh(t) || (e ? !Wh(e, t) : t.getAttribute(`role`) === `dialog`)) break;
                if (c7n(t)) {
                  t.scrollTop = 0;
                  break;
                }
              }
            }
            e && Xe && mt.state.activeIndex == null && (rt || Et) && mt.set(`activeIndex`, 0);
          }
        } else n.reason === `input-clear` && t === `` && mt.state.inputInsidePopup && (Be.current = {
          hasQuery: false,
          selection: true
        });
        nt(t);
      }
    }),
    Vt = mg(e => {
      let t = !e && Dt && !Et && tt !== `` && (String(tt).trim() === we || tt === st);
      !e && (t || tt === `` || kt) && Ce(false), Te(null), t && Bt(``, lg(ag));
    }),
    Ht = mg((t, n) => {
      if (rt !== t && (n.reason === `escape-key` && Je && pt.length === 0 && !Ne.current && n.allowPropagation(), e.onOpenChange?.(t, n), !n.isCanceled && (t && we !== null && Vt(n.reason === ig), !t && Se && (Ke ? (Et || Te(ot), ot === `` && Ce(false)) : Ge && (Et || Te(ot), Dt && zt({
        activeIndex: null
      }), (!Dt || Et) && Bt(``, lg(ag, n.event, void 0, {
        isItemPress: n.reason === rg
      })))), it(t), !t && Dt && (n.reason === `focus-out` || n.reason === `outside-press`) && (se(true), ce(false), le === `onBlur`)))) {
        let e = u === `none` ? tt : Ze;
        ue.commit(e);
      }
    }),
    Ut = mg((e, t) => {
      a?.(e, t), t.isCanceled || (Qe(e), (u === `none` && ke.current && N || Ke && !mt.state.inputInsidePopup) && Bt(xe(e), lg(t.reason, t.event)));
    }),
    Wt = mg((e, t) => {
      let n = Gh(e),
        r = Re.current ?? e;
      Re.current = null;
      let i = lg(rg, r),
        a = n?.closest(`a`)?.getAttribute(`href`);
      if (a) a.startsWith(`#`) && Ht(false, i);else if (Ge) {
        let e = Array.isArray(Ze) ? Ze : [],
          n = zL(e, t, A),
          r = n ? ohn(e, t, A) : [...e, t];
        if (Ut(r, i), i.isCanceled || !(Ae.current && Ae.current.value.trim() !== ``)) return;
        if (mt.state.inputInsidePopup) {
          Bt(``, lg(ag, i.event, void 0, {
            isItemPress: true
          }));
          let e = Be.current;
          e && !n && (e.toggledValue = t);
        } else Ht(false, i);
      } else {
        if (Ut(t, i), i.isCanceled) return;
        Ht(false, i);
      }
    }),
    Gt = mg(() => {
      let e = ue.inputRef.current?.form ?? mt.state.inputElement?.form;
      e && typeof e.requestSubmit == `function` && e.requestSubmit();
    }),
    Kt = mg(() => {
      if (Mt(false), vt?.(false), Ce(false), Te(null), zt(u === `none` ? {
        activeIndex: null,
        selectedIndex: null
      } : {
        activeIndex: null
      }), Ge && Ae.current && Ae.current.value !== `` && !Fe.current && Bt(``, lg(ag)), Ke) {
        if (mt.state.inputInsidePopup) Ae.current && Ae.current.value !== `` && Bt(``, lg(ag));else {
          let e = xe(Ze);
          Ae.current && Ae.current.value !== e && Bt(e, lg(e === `` ? ag : eg));
        }
      }
    }),
    qt = React.useMemo(() => Et && xt ? {
      current: xt.closest(`[role="dialog"]`)
    } : ke, [Et, xt]);
  v_({
    enabled: !e.actionsRef,
    open: rt,
    ref: qt,
    onComplete() {
      rt || Kt();
    }
  }), React.useImperativeHandle(e.actionsRef, () => ({
    unmount: Kt
  }), [Kt]), ph(function () {
    let e = Ee.current !== null && we === null;
    if (Ee.current = we, rt && (!e || !Je) || (rt || (He.current = null), u === `none`)) return;
    let t = Je ? pt : Ve.current;
    zt({
      selectedIndex: VL(t, Ze, A, Ge)
    });
  }, [rt, we, Ze, u, Ge, Je, pt, A, zt]), ph(() => {
    he && (Ve.current = pt, De.current.length = pt.length);
  }, [he, pt]), ph(() => {
    let e = Be.current;
    if (e) {
      let t = rt || Et || mt.state.positionerElement?.hidden === false;
      if (e.hasQuery) Xe && t && mt.set(`activeIndex`, 0), Be.current = null;else if (String(tt).trim() === `` && (Be.current = null, t)) {
        let t = e.selection;
        Xe === `always` && !t && mt.state.selectionMode === `none` && mt.set(`activeIndex`, 0), queueMicrotask(() => {
          if (!mt.state.open && !mt.state.inline || Ae.current && Ae.current.value.trim() !== ``) return;
          let n = mt.state.selectedValue,
            r = mt.state.selectionMode === `multiple`;
          if (r && Array.isArray(n) ? n.length > 0 : mt.state.selectionMode !== `none` && n != null) {
            let t = Je || Ye ? pt : Ve.current,
              i = BL(t, e.toggledValue, mt.state.isItemEqualToValue);
            mt.set(`activeIndex`, i === -1 ? VL(t, n, mt.state.isItemEqualToValue, r) : i);
          } else t ? mt.set(`activeIndex`, null) : Xe === `always` && mt.set(`activeIndex`, 0);
        });
      }
    }
    if (!rt && !Et) return;
    let t = Je || Ye ? pt : Ve.current,
      n = mt.state.activeIndex;
    if (n == null) {
      if (Xe === `always` && t.length > 0) {
        mt.set(`activeIndex`, 0);
        return;
      }
      Rt(void 0, -1, eg);
      return;
    }
    if (n >= t.length) {
      Rt(void 0, -1, eg), mt.set(`activeIndex`, null);
      return;
    }
    let r = t[n],
      i = ze.current.value,
      a = i !== l7n && RL(r, i, mt.state.isItemEqualToValue);
    ze.current.index === n && a || Rt(r, n, eg);
  }, [yt, Xe, Rt, Ye, Je, pt, Et, rt, mt, tt]), ph(() => {
    ie(u === `none` ? String(tt) !== `` : Ge ? Array.isArray(Ze) && Ze.length > 0 : Ze != null);
  }, [ie, u, tt, Ze, Ge]), React.useEffect(() => {
    Je && Xe && pt.length === 0 && zt({
      activeIndex: null
    });
  }, [Je, Xe, pt.length, zt]);
  function Jt() {
    rt && ot !== `` && ot !== String(et) && !kt && Ce(true);
  }
  function Yt() {
    rt && we !== null && Vt(false);
  }
  let Xt = false;
  function Zt() {
    !Xt && tt !== st && (Xt = true, Bt(st, lg(eg)));
  }
  function Qt() {
    u !== `none` && (R(We), ne(rhn(Ze, re.initialValue, A)), ue.change(Ze), Ke && !qe && !Dt && Zt());
  }
  function $t() {
    Ke && !qe && !Dt && !Se && Zt();
  }
  function en() {
    u === `none` && (R(We), ne(tt !== re.initialValue), ue.change(tt));
  }
  DM(ot, Jt), DM(rt, Yt), DM(Ze, Qt), DM(st, $t), DM(he, $t), DM(tt, en);
  let tn = Yce({
      open: Et ? true : rt,
      onOpenChange: Ht,
      elements: {
        reference: Dt ? Ct : wt,
        floating: xt
      }
    }),
    nn = v ? `grid` : `listbox`,
    rn = rt || Et,
    an = rn ? `true` : `false`,
    on = React.useMemo(() => {
      let e = wt?.tagName === `INPUT`,
        t = wt == null || e,
        n = t || rn,
        r = t ? {
          autoComplete: `off`,
          spellCheck: `false`,
          autoCorrect: `off`,
          autoCapitalize: `none`
        } : {};
      return n && (r.role = `combobox`, r[`aria-expanded`] = an, r[`aria-haspopup`] = nn, r[`aria-controls`] = rn ? St?.id : void 0, r[`aria-autocomplete`] = h ? `none` : I), {
        reference: r,
        floating: {
          role: `presentation`
        }
      };
    }, [wt, rn, an, nn, St?.id, I, h]),
    sn = o_(tn, {
      enabled: !Ue && C,
      event: `mousedown-only`,
      toggle: false,
      touchOpenDelay: Dt ? 0 : 100,
      reason: zie
    }),
    cn = s_(tn, {
      enabled: !Ue && !Et,
      outsidePressEvent: {
        mouse: `sloppy`,
        touch: `intentional`
      },
      bubbles: Et ? true : void 0,
      outsidePress(e) {
        let t = Gh(e);
        return !Wh(Ct, t) && !Wh(Le.current, t) && !Wh(Ie.current, t) && !Wh(Tt, t);
      }
    }),
    ln = ule(tn, {
      enabled: !Ue,
      id: fe,
      listRef: De,
      activeIndex: yt,
      selectedIndex: bt,
      virtual: true,
      loopFocus: D,
      allowEscape: D && !Xe,
      focusItemOnOpen: Se || u === `none` && !Xe ? false : `auto`,
      focusItemOnHover: E,
      resetOnPointerLeave: !T,
      orientation: v ? `horizontal` : void 0,
      rtl: de === `rtl`,
      disabledIndices: dh,
      grid: v ? q5n : void 0,
      onNavigate(e, t) {
        (t || rt) && Nt !== `ending` && zt(t ? {
          activeIndex: e,
          type: Pe.current ? Hie : Uie
        } : {
          activeIndex: e
        });
      }
    }),
    un = React.useMemo(() => Yg(ln.reference, {
      onKeyDown(e) {
        v && mt.state.activeIndex == null && (e.key === `ArrowLeft` || e.key === `ArrowRight`) && e.preventBaseUIHandler();
      }
    }, cn.reference, sn.reference, on.reference), [ln.reference, cn.reference, sn.reference, on.reference, v, mt]),
    dn = React.useMemo(() => Yg(y_, cn.floating), [cn.floating]),
    fn = React.useMemo(() => Yg(ln.floating, on.floating), [ln.floating, on.floating]),
    pn = React.useMemo(() => {
      let e = ln.item;
      return e ? {
        ...e,
        onFocus: void 0
      } : fh;
    }, [ln.item]);
  mt.useContextCallback(`setOpen`, Ht), mt.useContextCallback(`setInputValue`, Bt), mt.useContextCallback(`setSelectedValue`, Ut), mt.useContextCallback(`setIndices`, zt), mt.useContextCallback(`handleSelection`, Wt), mt.useContextCallback(`forceMount`, Lt), mt.useContextCallback(`requestSubmit`, Gt), mt.useContextCallback(`onOpenChangeComplete`, n), Zmn(() => {
    mt.update({
      inline: M,
      popupProps: dn,
      listProps: fn,
      inputProps: un,
      triggerProps: Ft,
      itemProps: pn
    });
  });
  let mn = {
    id: fe,
    selectedValue: Ze,
    open: rt,
    mounted: jt,
    transitionStatus: Nt,
    items: _e,
    inline: M,
    popupProps: dn,
    listProps: fn,
    inputProps: un,
    triggerProps: Ft,
    itemProps: pn,
    openMethod: Pt,
    selectionMode: u,
    name: We,
    form: p,
    disabled: Ue,
    readOnly: h,
    required: g,
    grid: v,
    virtualized: j,
    openOnInputClick: C,
    itemToStringLabel: ye,
    modal: P,
    autoHighlight: Xe,
    isItemEqualToValue: A,
    submitOnItemClick: te,
    hasInputValue: qe
  };
  ph(() => {
    mt.update({
      ...mn,
      inputOwnsFormValue: u === `none` && (M || !mt.state.inputInsidePopup)
    });
  }, [mt, ...Object.values(mn)]);
  let hn = fg(_, ue.inputRef),
    gn = React.useMemo(() => ({
      query: ot,
      hasItems: Je,
      filteredItems: ft,
      flatFilteredValues: pt
    }), [ot, Je, ft, pt]),
    _n = React.useMemo(() => Array.isArray(ht) ? `` : WL(ht, k), [ht, k]),
    vn = Ge && Array.isArray(Ze) && Ze.length > 0,
    yn = Ge || u === `none` && Ot ? void 0 : We,
    bn = React.useMemo(() => !Ge || !Array.isArray(Ze) || !We ? null : Ze.map(e => {
      let t = WL(e, k);
      return <input type="hidden" form={p} name={We} value={t} disabled={Ue} key={t} />;
    }), [Ge, Ze, p, We, k, Ue]),
    xn = <React.Fragment>{e.children}<input {...ue.getValidationProps(Ue, {
        onFocus() {
          Dt ? Ct?.focus() : (Ae.current || Ct)?.focus();
        },
        onChange(e) {
          if (e.nativeEvent.defaultPrevented || Ue || h) return;
          let t = e.currentTarget.value,
            n = t.toLowerCase(),
            r = lg(eg, e.nativeEvent),
            i = () => Ve.current.findIndex(e => WL(e, k).toLowerCase() === n || xe(e).toLowerCase() === n);
          function a() {
            if (Ge) return;
            if (u === `none`) {
              Bt(t, r);
              return;
            }
            let e = i();
            e === -1 && (e = Ve.current.findIndex((e, t) => {
              let r = Oe.current[t];
              return r != null && r.toLowerCase() === n;
            }));
            let a = e === -1 ? void 0 : Ve.current[e];
            a != null && Ut?.(a, r);
          }
          Ke && (Lt(), he && i() === -1 && mt.set(`forceMounted`, true)), queueMicrotask(a);
        }
      })} id={fe && yn == null ? `${fe}-hidden-input` : void 0} form={p} name={yn} autoComplete={L} disabled={Ue} required={g && !vn} readOnly={h} value={_n} ref={hn} style={yn ? xg : bg} tabIndex={-1} aria-hidden suppressHydrationWarning />{bn}</React.Fragment>;
  return <ComboboxContext.Provider value={mt}><ComboboxListContext.Provider value={tn}><ComboboxInputContext.Provider value={Je}><ComboboxItemContext.Provider value={gn}><ComboboxTextContext.Provider value={tt}>{xn}</ComboboxTextContext.Provider></ComboboxItemContext.Provider></ComboboxInputContext.Provider></ComboboxListContext.Provider></ComboboxContext.Provider>;
}

function ComboboxValues(e) {
  let {
    multiple: t = false,
    defaultValue: n,
    value: r,
    onValueChange: i,
    autoComplete: a,
    ...o
  } = e;
  return <ComboboxRoot {...o} selectionMode={t ? `multiple` : `single`} selectedValue={r} defaultSelectedValue={n} onSelectedValueChange={i} formAutoComplete={a} />;
}

var m7n = `data-popup-side`;
var h7n = `data-list-empty`;
var g7n = {
  ...Jh,
  ...jmn,
  popupSide: e => e ? {
    [m7n]: e
  } : null,
  listEmpty: e => e ? {
    [h7n]: ``
  } : null
};
var _7n = React.createContext(void 0);
function v7n() {
  return React.useContext(_7n);
}

var ComboboxButtonContext = React.createContext(void 0);
function b7n(e) {
  let t = React.useContext(ComboboxButtonContext);
  if (t === void 0 && !e) throw Error(mh(21));
  return t;
}

var ComboboxButton = React.forwardRef(function (e, t) {
  let n = JV(),
    {
      buttonRef: r,
      getButtonProps: i
    } = hM({
      native: false
    }),
    a = fg(t, r);
  function o(e) {
    n.context.setOpen(false, lg(Rie, e.nativeEvent, e.currentTarget));
  }
  let s = i({
    onClick: o
  });
  return <span ref={a} {...s} aria-label="Dismiss" tabIndex={void 0} style={xg} />;
});
function S7n(e) {
  let t = e.useState(`mounted`),
    n = e.useState(`popupSide`),
    r = e.useState(`positionerElement`);
  return t && r ? n : null;
}

function ZV() {
  return XV().filteredItems.length === 0;
}

function C7n(e) {
  return e === `rtl` ? [`ArrowRight`, `ArrowLeft`] : [`ArrowLeft`, `ArrowRight`];
}

function w7n(e, t) {
  let n = e >= t - 1 ? t - 2 : e;
  return n >= 0 ? n : void 0;
}

function T7n(e, t, n) {
  let r = e.context.listRef.current[t];
  r && (e.context.selectionEventRef.current = n, r.click(), e.context.selectionEventRef.current = null);
}

var ComboboxInput = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      disabled: i = false,
      id: a,
      style: o,
      ...s
    } = e,
    {
      state: c,
      disabled: l,
      setTouched: u,
      setFocused: d,
      validationMode: f,
      validation: p
    } = ML(),
    {
      labelId: m
    } = NL(),
    h = v7n(),
    g = !!b7n(true),
    _ = JV(),
    v = $5n(),
    y = B_(),
    b = _.useState(`required`),
    x = _.useState(`disabled`),
    S = _.useState(`readOnly`),
    C = _.useState(`name`),
    w = _.useState(`form`),
    T = _.useState(`selectionMode`),
    E = _.useState(`autoHighlight`),
    D = _.useState(`inputProps`),
    O = _.useState(`triggerProps`),
    k = _.useState(`open`),
    A = _.useState(`mounted`),
    j = _.useState(`selectedValue`),
    M = _.useState(`id`),
    N = _.useState(`inline`),
    P = _.useState(`modal`),
    F = !!E,
    I = S7n(_),
    L = l || x || i,
    ee = ZV(),
    te = g || N,
    R = !te || P,
    ne = z_(a ?? (te ? void 0 : M)),
    re = g ? kmn : c,
    [ie, ae] = React.useState(null),
    oe = React.useRef(false),
    se = React.useRef(null),
    ce = React.useRef(false),
    le = T === `none` && !g,
    ue = mg(e => {
      let t = g || _.state.inline;
      t && !_.state.hasInputValue && _.context.setInputValue(``, lg(eg)), _.update({
        inputElement: e,
        inputInsidePopup: t,
        inputOwnsFormValue: le
      });
    }),
    de = g ? s : p.getValidationProps(L, s);
  function fe() {
    _.context.setIndices({
      activeIndex: null,
      selectedIndex: null,
      type: _.context.keyboardActiveRef.current ? Hie : Uie
    });
  }
  function pe() {
    _.context.keyboardActiveRef.current = false;
  }
  let me = {
    ...re,
    open: k,
    disabled: L,
    readOnly: S,
    popupSide: I,
    listEmpty: ee
  };
  function he(e) {
    if (!h) return;
    let t,
      {
        highlightedChipIndex: n
      } = h,
      r = h.chipsRef.current.length,
      [i, a] = C7n(y);
    return n === void 0 ? (e.key === i && (e.currentTarget.selectionStart ?? 0) === 0 && j.length > 0 && (e.preventDefault(), t = r > 0 ? r - 1 : void 0), t) : (e.key === i ? (e.preventDefault(), t = n > 0 ? n - 1 : void 0) : e.key === a ? (e.preventDefault(), t = n < r - 1 ? n + 1 : void 0) : (e.key === `Backspace` || e.key === `Delete`) && (e.preventDefault(), t = w7n(n, j.length), fe()), t);
  }
  let ge = $g(`input`, e, {
      state: me,
      ref: [t, _.context.inputRef, ue],
      props: [D, O, {
        value: ie ?? v,
        "aria-readonly": S || void 0,
        "aria-required": b || void 0,
        "aria-labelledby": m,
        disabled: L,
        readOnly: S,
        required: T === `none` ? b : void 0,
        form: w,
        ...(le && C && {
          name: C
        }),
        id: ne,
        onFocus() {
          if (d(true), !N || !ce.current) return;
          ce.current = false;
          let e = se.current;
          e != null && Object.hasOwn(_.context.valuesRef.current, e) && _.context.setIndices({
            activeIndex: e
          });
        },
        onBlur() {
          u(true), d(false);
          let e = _.state.activeIndex;
          if (N && e !== null && E !== `always` && (se.current = e, ce.current = true, _.context.setIndices({
            activeIndex: null
          })), f === `onBlur`) {
            let e = T === `none` ? v : j;
            p.commit(e);
          }
        },
        onCompositionStart(e) {
          Sh || (oe.current = true, ae(e.currentTarget.value));
        },
        onCompositionEnd(e) {
          oe.current = false;
          let t = e.currentTarget.value;
          ae(null), _.context.setInputValue(t, lg(ig, e.nativeEvent));
        },
        onChange(e) {
          let t = e.nativeEvent,
            n = t.inputType,
            r = !n || n === `insertReplacementText`,
            i = oe.current || !r;
          function a(e) {
            !S && !L && e && i && (_.context.setOpen(true, lg(ig, t)), F || fe());
          }
          if (oe.current) {
            let n = e.currentTarget.value;
            ae(n), n === `` && !_.state.openOnInputClick && !_.state.inputInsidePopup && _.context.setOpen(false, lg(ag, t));
            let r = n.trim(),
              i = F && r !== ``;
            a(r), k && _.state.activeIndex !== null && !i && fe();
            return;
          }
          let o = lg(ig, t);
          if (_.context.setInputValue(e.currentTarget.value, o), o.isCanceled) return;
          let s = e.currentTarget.value === ``,
            c = lg(ag, t);
          s && !_.state.inputInsidePopup && (T === `single` && _.context.setSelectedValue(null, c), _.state.openOnInputClick || _.context.setOpen(false, c)), a(e.currentTarget.value.trim()), k && _.state.activeIndex !== null && !F && fe();
        },
        onKeyDown(e) {
          if (e.ctrlKey || e.shiftKey || e.altKey || e.metaKey) return;
          if (_.context.keyboardActiveRef.current = true, L || S) {
            S && e.key === `Enter` && k && _.state.activeIndex !== null && wh(e);
            return;
          }
          let t = e.currentTarget,
            n = t.scrollWidth - t.clientWidth,
            r = y === `rtl`;
          if (e.key === `Home`) {
            wh(e);
            let n = Hre && r ? t.value.length : 0;
            t.setSelectionRange(n, n), t.scrollLeft = 0;
            return;
          }
          if (e.key === `End`) {
            wh(e);
            let i = Hre && r ? 0 : t.value.length;
            t.setSelectionRange(i, i), t.scrollLeft = r ? -n : n;
            return;
          }
          if (!A && e.key === `Escape`) {
            let t = T === `multiple` && Array.isArray(j) ? j.length === 0 : j === null,
              n = lg(Bie, e.nativeEvent),
              r = T === `multiple` ? [] : null;
            _.context.setInputValue(``, n), _.context.setSelectedValue(r, n), t || _.state.inline || n.isPropagationAllowed || e.stopPropagation();
            return;
          }
          if (h && e.key === `Backspace` && t.value === `` && h.highlightedChipIndex === void 0 && Array.isArray(j) && j.length > 0) {
            let t = h.chipsRef.current.length,
              n = t > 0 ? t - 1 : j.length - 1,
              r = j.filter((e, t) => t !== n);
            fe(), _.context.setSelectedValue(r, lg(eg, e.nativeEvent));
            return;
          }
          let i = h?.highlightedChipIndex !== void 0,
            a = he(e);
          if (h?.setHighlightedChipIndex(a), a === void 0 ? i && _.context.inputRef.current?.focus() : h?.chipsRef.current[a]?.focus(), e.which !== 229 && e.key === `Enter` && k) {
            let t = _.state.activeIndex,
              n = e.nativeEvent;
            if (t === null) {
              if (N) return;
              _.context.setOpen(false, lg(eg, n));
              return;
            }
            wh(e), T7n(_, t, n);
          }
        },
        onPointerMove: pe,
        onPointerDown: pe
      }, de],
      stateAttributesMapping: g7n
    }),
    _e = g ? <CheckContext.Provider value={Fmn}>{ge}</CheckContext.Provider> : ge;
  return <React.Fragment>{k && R && <ComboboxButton ref={_.context.startDismissRef} />}{_e}</React.Fragment>;
});
var ComboboxTrigger = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      nativeButton: i = true,
      disabled: a = false,
      id: o,
      style: s,
      ...c
    } = e,
    {
      state: l,
      disabled: u,
      setTouched: d,
      setFocused: f,
      validationMode: p,
      validation: m
    } = ML(),
    {
      labelId: h
    } = NL(),
    g = JV(),
    _ = g.useState(`selectionMode`),
    v = g.useState(`disabled`),
    y = g.useState(`readOnly`),
    b = g.useState(`required`),
    x = g.useState(`positionerElement`),
    S = g.useState(`listElement`),
    C = g.useState(`popupId`),
    w = g.useState(`triggerProps`),
    T = g.useState(`inputInsidePopup`),
    E = g.useState(`id`),
    D = g.useState(`labelId`),
    O = g.useState(`open`),
    k = g.useState(`selectedValue`),
    A = g.useState(`activeIndex`),
    j = g.useState(`selectedIndex`),
    M = g.useState(`hasSelectedValue`),
    N = YV(),
    P = $5n(),
    F = vh(),
    I = u || v || a,
    L = ZV(),
    ee = S7n(g);
  PL({
    id: T ? o : void 0
  });
  let te = T ? o ?? E : o,
    R = hhn(h, D),
    ne;
  O && T ? ne = C ?? n7n(E) : O && (ne = S?.id);
  let re = React.useRef(``);
  function ie(e) {
    re.current = e.pointerType;
  }
  let {
      reference: ae
    } = dle(N, {
      enabled: !O && !y && !v && _ === `single`,
      listRef: g.context.labelsRef,
      activeIndex: A,
      selectedIndex: j,
      onMatch(e) {
        let t = g.context.valuesRef.current[e];
        t !== void 0 && g.context.setSelectedValue(t, lg(eg));
      }
    }),
    {
      reference: oe
    } = o_(N, {
      enabled: !v,
      event: `mousedown`
    }),
    {
      buttonRef: se,
      getButtonProps: ce
    } = hM({
      native: i,
      disabled: I
    }),
    le = {
      ...l,
      readOnly: y,
      open: O,
      disabled: I,
      popupSide: ee,
      listEmpty: L,
      placeholder: _ !== `none` && !M
    };
  return $g(`button`, e, {
    ref: [t, se, mg(e => {
      g.set(`triggerElement`, e);
    })],
    state: le,
    props: [w, oe, ae, {
      id: te,
      tabIndex: T ? 0 : -1,
      role: T ? `combobox` : void 0,
      "aria-expanded": O,
      "aria-haspopup": T ? `dialog` : `listbox`,
      "aria-controls": ne,
      "aria-required": T && b || void 0,
      "aria-readonly": T && y || void 0,
      "aria-labelledby": R,
      onPointerDown: ie,
      onPointerEnter: ie,
      onFocus() {
        f(true), I || F.start(0, g.context.forceMount);
      },
      onBlur(e) {
        if (!Wh(x, e.relatedTarget) && (d(true), f(false), p === `onBlur`)) {
          let e = _ === `none` ? P : k;
          m.commit(e);
        }
      },
      onMouseDown(e) {
        if (I || (T || N.set(`domReferenceElement`, e.currentTarget), g.context.forceMount(), re.current !== `touch` && (g.context.inputRef.current?.focus(), T || e.preventDefault()), O)) return;
        let t = yg(e.currentTarget);
        function n(e) {
          let t = g.state.triggerElement;
          if (!t) return;
          let n = Gh(e),
            r = g.state.positionerElement,
            i = g.state.listElement;
          Wh(t, n) || Wh(r, n) || Wh(i, n) || xHt(e, t) || g.context.setOpen(false, lg(sg, e));
        }
        T && t.addEventListener(`mouseup`, n, {
          once: true
        });
      },
      onKeyDown(e) {
        (e.key === `ArrowDown` || e.key === `ArrowUp`) && (wh(e), g.context.setOpen(true, lg(Vie, e.nativeEvent)), g.context.inputRef.current?.focus());
      }
    }, m.getValidationProps(I, c), ce],
    stateAttributesMapping: g7n
  });
});
var O7n = React.createContext(null);
function k7n() {
  return React.useContext(O7n);
}

function ComboboxCollection(e) {
  let {
      children: t
    } = e,
    {
      filteredItems: n
    } = XV(),
    r = k7n(),
    i = r ? r.items : n;
  return <React.Fragment>{i.map(t)}</React.Fragment>;
}

var ComboboxList = React.forwardRef(function (e, t) {
  var n;
  let {
      render: r,
      className: i,
      style: a,
      children: o,
      ...s
    } = e,
    c = JV(),
    l = YV(),
    u = !!b7n(true),
    {
      filteredItems: d,
      hasItems: f
    } = XV(),
    p = c.useState(`selectionMode`),
    m = c.useState(`grid`),
    h = c.useState(`readOnly`),
    g = c.useState(`listProps`),
    _ = c.useState(`virtualized`),
    v = c.useState(`forceMounted`),
    y = p === `multiple`,
    b = d.length === 0,
    x = mg(e => {
      c.set(`positionerElement`, e);
    }),
    S = mg(e => {
      c.set(`listElement`, e);
    }),
    C = React.useMemo(() => typeof o == `function` ? n ||= <ComboboxCollection>{o}</ComboboxCollection> : o, [o]),
    w = {
      empty: b
    },
    T = l.useState(`floatingId`),
    E = $g(`div`, e, {
      state: w,
      ref: [t, S, u ? null : x],
      props: [g, {
        children: C,
        tabIndex: -1,
        id: T,
        role: m ? `grid` : `listbox`,
        "aria-multiselectable": y ? `true` : void 0,
        "aria-readonly": !m && h ? true : void 0,
        onKeyDown(e) {
          if (!(c.state.disabled || c.state.readOnly) && e.key === `Enter`) {
            let t = c.state.activeIndex;
            if (t == null) return;
            wh(e), T7n(c, t, e.nativeEvent);
          }
        },
        onKeyDownCapture() {
          c.context.keyboardActiveRef.current = true;
        },
        onPointerMoveCapture() {
          c.context.keyboardActiveRef.current = false;
        }
      }, s]
    });
  if (_) return E;
  let D = f && !v ? void 0 : c.context.labelsRef;
  return <CompositeList elementsRef={c.context.listRef} labelsRef={D}>{E}</CompositeList>;
});
var M7n = `⁠`;
function N7n(e) {
  let t = e.ownerDocument.createTreeWalker(e, NodeFilter.SHOW_TEXT),
    n = null;
  for (; t.nextNode();) {
    let e = t.currentNode;
    e.nodeValue !== `` && (n = e);
  }
  return n;
}

function P7n() {
  let e = vh(),
    t = React.useRef(null);
  return React.useEffect(() => {
    if (xh) return;
    let n = t.current;
    if (n == null) return;
    let r = N7n(n);
    if (r == null) return;
    let i = r.data,
      a = `${i}${M7n}`;
    return r.nodeValue = a, e.start(200, () => {
      r.nodeValue === a && (r.nodeValue = i);
    }), () => {
      e.clear(), r.nodeValue === a && (r.nodeValue = i);
    };
  }, [t, e]), t;
}

var ComboboxPortalContext = React.createContext(void 0);
function I7n() {
  let e = React.useContext(ComboboxPortalContext);
  if (e === void 0) throw Error(mh(20));
  return e;
}

var ComboboxPortal = React.forwardRef(function (e, t) {
  let {
      keepMounted: n = false,
      ...r
    } = e,
    i = JV(),
    a = i.useState(`mounted`),
    o = i.useState(`forceMounted`);
  return a || n || o ? <ComboboxPortalContext.Provider value={n}><FloatingPortal ref={t} {...r} /></ComboboxPortalContext.Provider> : null;
});
var ComboboxPositioner = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      anchor: i,
      positionMethod: a,
      side: o,
      align: s,
      sideOffset: c,
      alignOffset: l,
      collisionBoundary: u = `clipping-ancestors`,
      collisionPadding: d,
      arrowPadding: f,
      sticky: p,
      disableAnchorTracking: m = false,
      collisionAvoidance: h = Voe,
      style: g,
      ..._
    } = e,
    v = JV(),
    y = YV(),
    b = I7n(),
    x = v.useState(`modal`),
    S = v.useState(`open`),
    C = v.useState(`mounted`),
    w = v.useState(`openMethod`),
    T = v.useState(`positionerElement`),
    E = v.useState(`triggerElement`),
    D = v.useState(`inputElement`),
    O = v.useState(`inputGroupElement`),
    k = v.useState(`inputInsidePopup`),
    A = v.useState(`transitionStatus`),
    j = ZV(),
    M = V_({
      anchor: i ?? (k ? E : O ?? D),
      floatingRootContext: y,
      positionMethod: a,
      mounted: C,
      side: o,
      sideOffset: c,
      align: s,
      alignOffset: l,
      arrowPadding: f,
      collisionBoundary: u,
      collisionPadding: d,
      sticky: p,
      disableAnchorTracking: m,
      keepMounted: b,
      collisionAvoidance: h,
      lazyFlip: true
    });
  TM(S && x, w === `touch`, T, E);
  let N = {
    open: S,
    side: M.side,
    align: M.align,
    anchorHidden: M.anchorHidden,
    empty: j
  };
  ph(() => {
    v.set(`popupSide`, M.side);
  }, [v, M.side]);
  let P = mg(e => {
      v.set(`positionerElement`, e);
    }),
    F = U_(e, N, {
      styles: M.positionerStyles,
      transitionStatus: A,
      props: _,
      refs: [t, P],
      hidden: !C,
      inert: !S
    });
  return <ComboboxButtonContext.Provider value={M}>{C && x && <InertBackdrop inert={W_(!S)} cutout={O ?? D ?? E} />}{F}</ComboboxButtonContext.Provider>;
});
var z7n = {
  ...Yh,
  ...Kh
};
var ComboboxPopup = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      initialFocus: a,
      finalFocus: o,
      ...s
    } = e,
    c = JV(),
    l = b7n(),
    u = YV(),
    d = c.useState(`mounted`),
    f = c.useState(`open`),
    p = c.useState(`openMethod`),
    m = c.useState(`popupProps`),
    h = c.useState(`transitionStatus`),
    g = c.useState(`inputInsidePopup`),
    _ = c.useState(`inputElement`),
    v = c.useState(`modal`),
    y = c.useState(`id`),
    b = ZV(),
    x = s.id ?? (g ? n7n(y) : void 0);
  ph(() => (c.set(`popupId`, c.context.popupRef.current?.id || x), () => {
    c.set(`popupId`, void 0);
  }), [c, x]), v_({
    open: f,
    ref: c.context.popupRef,
    onComplete() {
      f && c.context.onOpenChangeComplete(true);
    }
  });
  let S = $g(`div`, e, {
      state: {
        open: f,
        side: l.side,
        align: l.align,
        anchorHidden: l.anchorHidden,
        transitionStatus: h,
        empty: b
      },
      ref: [t, c.context.popupRef],
      props: [m, {
        id: x,
        role: g ? `dialog` : `presentation`,
        onFocus(e) {
          let t = Gh(e.nativeEvent);
          p !== `touch` && (Wh(c.state.listElement, t) || t === e.currentTarget) && c.context.inputRef.current?.focus();
        }
      }, H_(h), s],
      stateAttributesMapping: z7n
    }),
    C = a === void 0 ? g ? e => e === `touch` ? c.context.popupRef.current : _ : false : a,
    w;
  w = o ?? (g ? void 0 : false);
  let T = !g || v;
  return <FloatingFocusManager context={u} disabled={!d} modal={T} openInteractionType={p} initialFocus={C} returnFocus={w} getInsideElements={() => [c.context.startDismissRef.current, c.context.endDismissRef.current]}><React.Fragment>{S}{T && <ComboboxButton ref={c.context.endDismissRef} />}</React.Fragment></FloatingFocusManager>;
});
var ComboboxOptionContext = React.createContext(void 0);
var H7n = React.createContext(false);
function U7n() {
  return React.useContext(H7n);
}

function ComboboxItem(e) {
  let {
      componentProps: t,
      forwardedRef: n,
      virtualized: r,
      indexFromFilter: i
    } = e,
    {
      render: a,
      className: o,
      style: s,
      value: c = null,
      index: l,
      disabled: u = false,
      nativeButton: d = false,
      ...f
    } = t,
    p = React.useRef(null),
    m = _M({
      guess: true,
      index: l,
      textRef: p
    }),
    h = JV(),
    g = U7n(),
    _ = e7n(),
    v = h.useState(`selectionMode`),
    y = h.useState(`disabled`),
    b = h.useState(`readOnly`),
    x = h.useState(`isItemEqualToValue`),
    S = y || u,
    C = v !== `none`,
    w = l ?? i ?? m.index,
    T = w !== -1,
    E = h.useState(`id`),
    D = h.useState(`isActive`, w),
    O = h.useState(`isSelected`, c),
    k = h.useState(`itemProps`),
    A = React.useRef(null),
    j = E != null && T ? `${E}-${w}` : void 0,
    M = O && C;
  ph(() => {
    if (!T || !r && l == null) return;
    let e = h.context.listRef.current;
    return e[w] = A.current, () => {
      delete e[w];
    };
  }, [T, r, w, l, h]), ph(() => {
    if (!T || _) return;
    let e = h.context.valuesRef.current;
    return e[w] = c, () => {
      delete e[w];
    };
  }, [T, _, w, c, h]), ph(() => {
    if (!T || _) return;
    let e = h.state.selectedValue,
      t = h.state.selectedIndex;
    h.state.selectionMode === `multiple` && Array.isArray(e) ? t = ahn(w, c, h.context.valuesRef.current, e, x, t) : RL(c, e, x) && (t = w), h.set(`selectedIndex`, t);
  }, [T, _, h, w, c, x]);
  let {
      getButtonProps: N,
      buttonRef: P
    } = hM({
      disabled: S,
      focusableWhenDisabled: true,
      native: d,
      composite: true
    }),
    F = {
      disabled: S,
      selected: M,
      highlighted: D
    };
  function I(e) {
    function t() {
      h.context.handleSelection(e, c);
    }
    h.state.submitOnItemClick ? (Dh.flushSync(t), h.context.requestSubmit()) : t();
  }
  let L = {
      id: j,
      role: g ? `gridcell` : `option`,
      "aria-selected": C ? M : void 0,
      tabIndex: void 0,
      onPointerDownCapture(e) {
        e.isPrimary && (h.context.pointerDownItemRef.current = e.currentTarget), e.preventDefault();
      },
      onMouseDown(e) {
        e.preventDefault();
      },
      onClick(e) {
        S || b || I(e.nativeEvent);
      },
      onMouseUp(e) {
        let t = h.context.pointerDownItemRef.current === e.currentTarget;
        h.context.pointerDownItemRef.current = null, S || b || e.button !== 0 || t || !D || I(e.nativeEvent);
      }
    },
    ee = $g(`div`, t, {
      ref: [P, n, m.ref, A],
      state: F,
      props: [k, L, f, N]
    }),
    te = React.useMemo(() => ({
      selected: M,
      textRef: p
    }), [M, p]);
  return <ComboboxOptionContext.Provider value={te}>{ee}</ComboboxOptionContext.Provider>;
}

function ComboboxItemImpl(e) {
  let {
      componentProps: t,
      forwardedRef: n
    } = e,
    r = JV().useState(`isItemEqualToValue`),
    {
      flatFilteredValues: i
    } = XV(),
    a = BL(i, t.value ?? null, r);
  return <ComboboxItem componentProps={t} forwardedRef={n} virtualized indexFromFilter={a} />;
}

var ComboboxVirtualItem = React.memo(React.forwardRef(function (e, t) {
  let n = JV().useState(`virtualized`);
  return n && e.index == null ? <ComboboxItemImpl componentProps={e} forwardedRef={t} /> : <ComboboxItem componentProps={e} forwardedRef={t} virtualized={n} indexFromFilter={void 0} />;
}));
var ComboboxStatus = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      children: a,
      ...o
    } = e,
    {
      filteredItems: s
    } = XV(),
    c = JV(),
    l = P7n(),
    u = s.length === 0 ? a : null;
  return $g(`div`, e, {
    ref: [t, c.context.emptyRef, l],
    props: [{
      children: u,
      role: `status`,
      "aria-live": `polite`,
      "aria-atomic": true
    }, o]
  });
});
var J7n = 200;
var Y7n = `flex cursor-default items-center gap-2 rounded-sm px-2 py-2 outline-none select-none`;
var X7n = `${Y7n} transition-opacity data-[disabled]:opacity-50 data-[disabled]:delay-150 data-[highlighted]:bg-accent data-[highlighted]:text-accent-foreground`;
var QV = defineMessages({
  current: {
    id: `agent.gitRef.badge.current`,
    defaultMessage: `current`,
    description: `Label beside the git branch that is checked out.`
  },
  default: {
    id: `agent.gitRef.badge.default`,
    defaultMessage: `default`,
    description: `Label beside the default git branch of the repository.`
  },
  remote: {
    id: `agent.gitRef.badge.remote`,
    defaultMessage: `remote`,
    description: `Label beside a git branch that only exists on a remote.`
  },
  tag: {
    id: `agent.gitRef.badge.tag`,
    defaultMessage: `tag`,
    description: `Label beside a git tag.`
  }
});
var Z7n = defineMessages({
  switch: {
    id: `agent.gitRef.switchFailed`,
    defaultMessage: `Couldn't switch to {ref}`,
    description: `Error shown when git could not check out a branch or tag. {ref} is its name.`
  },
  create: {
    id: `agent.gitRef.createFailed`,
    defaultMessage: `Couldn't create branch {ref}`,
    description: `Error shown when git could not create a branch. {ref} is its name.`
  }
});
function Q7n(e) {
  if (e.current) return QV.current;
  switch (e.kind) {
    case Oi.Branch:
      return e.isDefault ? QV.default : void 0;
    case Oi.RemoteBranch:
      return QV.remote;
    case Oi.Tag:
      return QV.tag;
    default:
      {
        let t = e.kind;
        throw Error(`Unhandled git ref kind: ${t}`);
      }
  }
}

function $7n(e, t) {
  return e.kind === 1 || t.kind === 1 ? e.kind === t.kind : e.ref.kind === t.ref.kind && e.ref.name === t.ref.name;
}

function e9n(e) {
  switch (e.kind) {
    case 0:
      return e.ref.name;
    case 1:
      return e.name;
    default:
      throw Error(`Unhandled picker item: ${JSON.stringify(e)}`);
  }
}


export { $7n, ComboboxInput, ComboboxList, ComboboxPopup, ComboboxPortal, ComboboxPositioner, ComboboxStatus, ComboboxTrigger, ComboboxValues, ComboboxVirtualItem, J7n, Q7n, X7n, Y7n, Z7n, e9n };
