import { $g, C_, E_, FloatingFocusManager, FloatingHandle, FloatingPortal, Gh, Ice, InertBackdrop, Kh, Lce, O_, QVt, React, S_, T_, Uce, W_, Wh, Yh, bM, cg, jsxRuntime, lg, m_, mh, ph, s_, v_, w_, x_, y_ } from "../runtime.js";

var BaseDialogContext = React.createContext(void 0);
function sdr(e) {
  let t = React.useContext(BaseDialogContext);
  if (!e && t === void 0) throw Error(mh(27));
  return t;
}

var BaseDialogPortalContext = React.createContext(void 0);
function ldr() {
  let e = React.useContext(BaseDialogPortalContext);
  if (e === void 0) throw Error(mh(26));
  return e;
}

var udr = `--nested-dialogs`;
var ddr = `data-nested-dialog-open`;
var fdr = {
  ...Yh,
  ...Kh,
  nestedDialogOpen(e) {
    return e ? {
      [ddr]: ``
    } : null;
  }
};
var BaseDialogPopup = React.forwardRef(function (e, t) {
  let {
      render: n,
      className: r,
      style: i,
      finalFocus: a,
      initialFocus: o,
      ...s
    } = e,
    c = sdr(),
    l = c.useState(`descriptionElementId`),
    u = c.useState(`disablePointerDismissal`),
    d = c.useState(`floatingRootContext`),
    f = c.useState(`popupProps`),
    p = c.useState(`modal`),
    m = c.useState(`mounted`),
    h = c.useState(`nested`),
    g = c.useState(`nestedOpenDialogCount`),
    _ = c.useState(`open`),
    v = c.useState(`openMethod`),
    y = c.useState(`titleElementId`),
    b = c.useState(`transitionStatus`),
    x = c.useState(`role`),
    S = d.useState(`floatingId`);
  ldr(), v_({
    open: _,
    ref: c.context.popupRef,
    onComplete() {
      _ && c.context.onOpenChangeComplete?.(true);
    }
  });
  let C = o === void 0 ? Ice(c.context.popupRef) : o,
    w = g > 0,
    T = c.useStateSetter(`popupElement`),
    E = $g(`div`, e, {
      state: {
        open: _,
        nested: h,
        transitionStatus: b,
        nestedDialogOpen: w
      },
      props: [f, {
        id: S,
        "aria-labelledby": y,
        "aria-describedby": l,
        role: x,
        ...y_,
        hidden: !m,
        onKeyDown(e) {
          bM.has(e.key) && e.stopPropagation();
        },
        style: {
          [udr]: g
        }
      }, s],
      ref: [t, c.context.popupRef, T],
      stateAttributesMapping: fdr
    });
  return <FloatingFocusManager context={d} openInteractionType={v} disabled={!m} closeOnFocusOut={!u} initialFocus={C} returnFocus={a} modal={p !== false} restoreFocus="popup">{E}</FloatingFocusManager>;
});
var BaseDialogPortal = React.forwardRef(function (e, t) {
  let {
      keepMounted: n = false,
      ...r
    } = e,
    i = sdr(),
    a = i.useState(`mounted`),
    o = i.useState(`modal`),
    s = i.useState(`open`);
  return a || n ? <BaseDialogPortalContext.Provider value={n}><FloatingPortal ref={t} {...r}>{a && o === true && <InertBackdrop ref={i.context.internalBackdropRef} inert={W_(!s)} />}{e.children}</FloatingPortal></BaseDialogPortalContext.Provider> : null;
});
function BaseDialogStore({
  store: e,
  parentContext: t,
  isDrawer: n
}) {
  let r = e.useState(`open`),
    i = e.useState(`disablePointerDismissal`),
    a = e.useState(`modal`),
    o = e.useState(`popupElement`),
    s = e.useState(`floatingRootContext`),
    [c, l] = React.useState(0),
    [u, d] = React.useState(0),
    f = c === 0,
    p = s_(s, {
      outsidePressEvent() {
        return e.context.internalBackdropRef.current || e.context.backdropRef.current ? `intentional` : {
          mouse: a === `trap-focus` ? `sloppy` : `intentional`,
          touch: `sloppy`
        };
      },
      outsidePress(t) {
        if (!e.context.outsidePressEnabledRef.current || `button` in t && t.button !== 0) return false;
        if (`touches` in t) {
          if (t.type === `touchend`) {
            if (t.changedTouches.length !== 1 || t.touches.length !== 0) return false;
          } else if (t.touches.length !== 1) return false;
        }
        let n = Gh(t);
        if (f && !i) {
          if (a) {
            let t = e.context.internalBackdropRef.current,
              r = e.context.backdropRef.current;
            return t || r ? t === n || r === n || Wh(n, o) && !n?.hasAttribute(`data-base-ui-portal`) : true;
          }
          return true;
        }
        return false;
      },
      escapeKey: f
    });
  return QVt(r && a === true, o), e.useContextCallback(`onNestedDialogOpen`, (e, t) => {
    l(e), d(t);
  }), ph(() => (t?.onNestedDialogOpen && (r ? t.onNestedDialogOpen(c + 1, u + +!!n) : t.onNestedDialogOpen(0, 0)), () => {
    t?.onNestedDialogOpen && r && t.onNestedDialogOpen(0, 0);
  }), [n, r, c, u, t]), w_(e, {
    activeTriggerProps: p.reference,
    inactiveTriggerProps: p.trigger,
    popupProps: p.floating,
    nestedOpenDialogCount: c,
    nestedOpenDrawerCount: u
  }), null;
}

var gdr = {
  ...O_,
  modal: e => e.modal,
  nested: e => e.nested,
  nestedOpenDialogCount: e => e.nestedOpenDialogCount,
  nestedOpenDrawerCount: e => e.nestedOpenDrawerCount,
  disablePointerDismissal: e => e.disablePointerDismissal,
  openMethod: e => e.openMethod,
  descriptionElementId: e => e.descriptionElementId,
  titleElementId: e => e.titleElementId,
  viewportElement: e => e.viewportElement,
  role: e => e.role
};
var _dr = class extends m_ {
  constructor(e, t, n) {
    let r = new T_(),
      i = vdr(e, r, t, n);
    super(i, ydr(r), gdr);
  }
  setOpen = (e, t) => {
    t.preventUnmountOnClose = () => {
      this.set(`preventUnmountingOnClose`, true);
    }, !e && t.trigger == null && this.state.activeTriggerId != null && (t.trigger = this.state.activeTriggerElement ?? void 0), this.context.onOpenChange?.(e, t), t.isCanceled || (this.state.floatingRootContext.dispatchOpenChange(e, t), this.update(x_(this.state, e, t.trigger)));
  };
};
function vdr(e, t, n, r = false) {
  return {
    ...E_(t, n, r),
    modal: true,
    disablePointerDismissal: false,
    viewportElement: null,
    descriptionElementId: void 0,
    titleElementId: void 0,
    openMethod: null,
    nested: false,
    nestedOpenDialogCount: 0,
    nestedOpenDrawerCount: 0,
    role: `dialog`,
    ...e
  };
}

function ydr(e) {
  return {
    popupRef: React.createRef(),
    backdropRef: React.createRef(),
    internalBackdropRef: React.createRef(),
    outsidePressEnabledRef: {
      current: true
    },
    triggerElements: e,
    onOpenChange: void 0,
    onOpenChangeComplete: void 0
  };
}

function BaseDialogRoot(e, t) {
  let {
      children: n,
      open: r,
      defaultOpen: i = false,
      onOpenChange: a,
      onOpenChangeComplete: o,
      disablePointerDismissal: s = false,
      modal: c = true,
      actionsRef: l,
      handle: u,
      triggerId: d,
      defaultTriggerId: f = null
    } = t,
    p = e === `drawer`,
    m = e === `alert-dialog`,
    h = m ? true : c,
    g = m || s,
    _ = m ? `alertdialog` : `dialog`,
    v = sdr(true),
    y = {
      modal: h,
      disablePointerDismissal: g,
      nested: v != null,
      role: _
    },
    b = Lce((e, t) => new _dr({
      open: i,
      openProp: r,
      activeTriggerId: f,
      triggerIdProp: d,
      ...y
    }, e, t), true);
  b.useControlledProp(`openProp`, r), b.useControlledProp(`triggerIdProp`, d), b.useSyncedValues(y), b.useContextCallback(`onOpenChange`, a), b.useContextCallback(`onOpenChangeComplete`, o);
  let x = b.useState(`open`),
    S = b.useState(`mounted`),
    C = b.useState(`payload`);
  Uce(b, x), S_(b);
  let {
    forceUnmount: w
  } = C_(x, b);
  React.useImperativeHandle(l, () => ({
    unmount: w,
    close: () => b.setOpen(false, lg(cg))
  }), [w, b]);
  let T = x || S;
  return <BaseDialogContext.Provider value={b}>{u && <FloatingHandle handle={u} store={b} />}{T && <BaseDialogStore store={b} parentContext={v?.context} isDrawer={p} />}{typeof n == `function` ? n({
      payload: C
    }) : n}</BaseDialogContext.Provider>;
}


export { BaseDialogPopup, BaseDialogPortal, BaseDialogRoot };
