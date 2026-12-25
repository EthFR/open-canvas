import {
  $g,
  Are,
  Bce,
  Boe,
  C_,
  Dh,
  EHt,
  E_,
  FloatingFocusManager,
  FloatingHandle,
  FloatingNode,
  FloatingPortal,
  FloatingTree,
  FocusGuard,
  H_,
  Hce,
  Hoe,
  Ice,
  InertBackdrop,
  Jce,
  Jh,
  Lce,
  NVt,
  Nh,
  O_,
  Qoe,
  R_,
  React,
  S_,
  TM,
  T_,
  Tie,
  U_,
  Uce,
  V_,
  W_,
  __,
  _h,
  bM,
  cg,
  hM,
  j_,
  lg,
  lh,
  m_,
  mg,
  mh,
  ng,
  o_,
  ph,
  qh,
  rle,
  s_,
  uHt,
  v_,
  w_,
  x_,
  y_,
  z_,
} from "../runtime.js";

var BasePopoverContext = React.createContext(void 0);
function QF(arg1) {
  let context = React.useContext(BasePopoverContext);
  if (context === void 0 && !arg1) throw Error(mh(47));
  return context;
}

var kon = {
  ...O_,
  disabled: (arg1) => arg1.disabled,
  instantType: (arg1) => arg1.instantType,
  openMethod: (arg1) => arg1.openMethod,
  openChangeReason: (arg1) => arg1.openChangeReason,
  modal: (arg1) => arg1.modal,
  focusManagerModal: (arg1) => arg1.focusManagerModal,
  stickIfOpen: (arg1) => arg1.stickIfOpen,
  titleElementId: (arg1) => arg1.titleElementId,
  descriptionElementId: (arg1) => arg1.descriptionElementId,
  openOnHover: (arg1) => arg1.openOnHover,
  closeDelay: (arg1) => arg1.closeDelay,
  adaptiveOrigin: (arg1) => arg1.adaptiveOrigin,
};
var Aon = class extends m_ {
  constructor(arg1, arg2, arg3) {
    let value = new T_();
    super(jon(arg1, value, arg2, arg3), Mon(value), kon);
  }
  setOpen = (arg1, arg2) => {
    let value = arg2.reason === ng,
      value2 = arg2.reason === `trigger-press` && arg2.event.detail === 0,
      value3 = !arg1 && (arg2.reason === `escape-key` || arg2.reason == null),
      result = Bce(arg2),
      result2 = this.select(`activeTriggerId`);
    if (
      (!arg1 &&
        arg2.reason === `close-press` &&
        arg2.trigger == null &&
        result2 != null &&
        (arg2.trigger =
          this.context.triggerElements.getById(result2) ??
          this.select(`activeTriggerElement`) ??
          void 0),
      this.context.onOpenChange?.(arg1, arg2),
      arg2.isCanceled)
    )
      return;
    this.state.floatingRootContext.dispatchOpenChange(arg1, arg2);
    let handleAction = () => {
      let result3 = x_(this.state, arg1, arg2.trigger, result());
      result3.openChangeReason = arg2.reason;
      this.update(result3);
    };
    value
      ? (this.set(`stickIfOpen`, true),
        this.context.stickIfOpenTimeout.start(500, () => {
          this.set(`stickIfOpen`, false);
        }),
        Dh.flushSync(handleAction))
      : handleAction();
    let value4;
    value2
      ? (value4 = `click`)
      : value3
        ? (value4 = `dismiss`)
        : arg2.reason === `focus-out` && (value4 = `focus`);
    this.set(`instantType`, value4);
  };
};
function jon(arg1, arg2, arg3, value = false) {
  let options = {
    ...E_(arg2, arg3, value),
    disabled: false,
    modal: false,
    focusManagerModal: false,
    instantType: void 0,
    openMethod: null,
    openChangeReason: null,
    titleElementId: void 0,
    descriptionElementId: void 0,
    stickIfOpen: true,
    openOnHover: false,
    closeDelay: 0,
    adaptiveOrigin: void 0,
    ...arg1,
  };
  options.open && arg1?.mounted === void 0 && (options.mounted = true);
  return options;
}

function Mon(arg1) {
  return {
    popupRef: React.createRef(),
    onOpenChange: void 0,
    onOpenChangeComplete: void 0,
    triggerFocusTargetRef: React.createRef(),
    beforeContentFocusGuardRef: React.createRef(),
    stickIfOpenTimeout: new _h(),
    triggerElements: arg1,
  };
}

var BasePopoverRoot = lh(function ({ props: value }) {
  let {
      children,
      open,
      defaultOpen = false,
      onOpenChange,
      onOpenChangeComplete,
      modal = false,
      handle,
      triggerId,
      defaultTriggerId = null,
    } = value,
    result = Fon(handle, {
      modal,
      open: defaultOpen,
      openProp: open,
      activeTriggerId: defaultTriggerId,
      triggerIdProp: triggerId,
    });
  result.useControlledProp(`openProp`, open);
  result.useControlledProp(`triggerIdProp`, triggerId);
  let state = result.useState(`open`),
    state2 = result.useState(`mounted`),
    state3 = result.useState(`payload`);
  result.useContextCallback(`onOpenChange`, onOpenChange);
  result.useContextCallback(`onOpenChangeComplete`, onOpenChangeComplete);
  Uce(result, state);
  S_(result);
  let { forceUnmount } = C_(state, result, () => {
    result.update({
      stickIfOpen: true,
      openChangeReason: null,
    });
  });
  result.useSyncedValues({
    modal,
  });
  React.useEffect(() => {
    state || result.context.stickIfOpenTimeout.clear();
  }, [result, state]);
  React.useImperativeHandle(
    value.actionsRef,
    () => ({
      unmount: forceUnmount,
      close: () => result.setOpen(false, lg(cg)),
    }),
    [forceUnmount, result],
  );
  let value2 = state || state2;
  return (
    <BasePopoverContext.Provider value={result}>
      {handle && <FloatingHandle handle={handle} store={result} />}
      {value2 && <BasePopoverStore store={result} modal={modal} />}
      {typeof children == `function`
        ? children({
            payload: state3,
          })
        : children}
    </BasePopoverContext.Provider>
  );
});
function BasePopoverHandle(value) {
  return QF(true) ? (
    <BasePopoverRoot props={value} />
  ) : (
    <FloatingTree>
      <BasePopoverRoot props={value} />
    </FloatingTree>
  );
}

function Fon(arg1, arg2) {
  let result = Lce((arg12, arg22) => new Aon(arg2, arg12, arg22));
  React.useEffect(() => result.context.stickIfOpenTimeout.disposeEffect(), [result]);
  return result;
}

function BasePopoverStore({ store, modal }) {
  let result = s_(store.useState(`floatingRootContext`), {
      outsidePressEvent: {
        mouse: modal === `trap-focus` ? `sloppy` : `intentional`,
        touch: `sloppy`,
      },
    }),
    reference = result.reference;
  w_(store, {
    activeTriggerProps: reference,
    inactiveTriggerProps: reference,
    popupProps: result.floating,
  });
  return null;
}

var BasePopoverTrigger = Are(function (arg1, arg2) {
  let {
      render,
      className,
      style,
      disabled = false,
      nativeButton = true,
      handle,
      payload,
      openOnHover = false,
      delay = 300,
      closeDelay = 0,
      id: id2,
      ...rest
    } = arg1,
    result = QF(true),
    value = Jce(handle) ?? result;
  if (!value) throw Error(mh(74));
  let result2 = z_(id2),
    state = value.useState(`isTriggerActive`, result2),
    state2 = value.useState(`floatingRootContext`),
    state3 = value.useState(`isOpenedByTrigger`, result2),
    state4 = value.useState(`triggerPopupId`, result2),
    ref = React.useRef(null),
    { registerTrigger, isMountedByThisTrigger } = Hce(result2, ref, value, {
      payload,
      disabled,
      openOnHover,
      closeDelay,
    }),
    state5 = value.useState(`openChangeReason`),
    state6 = value.useState(`stickIfOpen`),
    state7 = value.useState(`openMethod`),
    state8 = value.useState(`focusManagerModal`),
    result3 = j_(state2, {
      enabled: !disabled && openOnHover && (state7 !== `touch` || state5 !== `trigger-press`),
      mouseOnly: true,
      move: false,
      handleClose: R_(),
      restMs: delay,
      delay: {
        close: closeDelay,
      },
      triggerElementRef: ref,
      isActiveTrigger: state,
      isClosing: () => value.select(`transitionStatus`) === `ending`,
    }),
    result4 = o_(state2, {
      stickIfOpen: state6,
    }),
    result5 = uHt(
      () => value.select(`open`),
      (arg12) => {
        value.set(`openMethod`, arg12);
      },
    ),
    state9 = value.useState(`triggerProps`, isMountedByThisTrigger),
    { getButtonProps, buttonRef } = hM({
      disabled,
      native: nativeButton,
    }),
    options = {
      open(arg12) {
        return arg12 && state5 === `trigger-press` ? Jh.open(arg12) : qh.open(arg12);
      },
    },
    { preFocusGuardRef, handlePreFocusGuardFocus, handleFocusTargetFocus } = EHt(value, ref),
    result6 = $g(`button`, arg1, {
      state: {
        disabled,
        open: state3,
      },
      ref: [buttonRef, arg2, registerTrigger, ref],
      props: [
        result4.reference,
        result3,
        state9,
        result5,
        {
          [Boe]: ``,
          id: result2,
          "aria-haspopup": `dialog`,
          "aria-expanded": state3,
          "aria-controls": state4,
        },
        rest,
        getButtonProps,
      ],
      stateAttributesMapping: options,
    }),
    result7 = <React.Fragment key={result2}>{result6}</React.Fragment>;
  return isMountedByThisTrigger && !state8 ? (
    <React.Fragment>
      <FocusGuard ref={preFocusGuardRef} onFocus={handlePreFocusGuardFocus} />
      {result7}
      <FocusGuard ref={value.context.triggerFocusTargetRef} onFocus={handleFocusTargetFocus} />
    </React.Fragment>
  ) : (
    result7
  );
});
var BasePortalContext = React.createContext(void 0);
function zon() {
  let context = React.useContext(BasePortalContext);
  if (context === void 0) throw Error(mh(45));
  return context;
}

var BasePopoverPortal = React.forwardRef(function (value, ref) {
  let { keepMounted = false, ...rest } = value;
  return QF().useState(`mounted`) || keepMounted ? (
    <BasePortalContext.Provider value={keepMounted}>
      <FloatingPortal ref={ref} {...rest} />
    </BasePortalContext.Provider>
  ) : null;
});
var BasePositionerContext = React.createContext(void 0);
function Von() {
  let context = React.useContext(BasePositionerContext);
  if (!context) throw Error(mh(46));
  return context;
}

var BasePopoverPositioner = React.forwardRef(function (value, ref) {
  let {
      render,
      className,
      style,
      anchor,
      positionMethod,
      side,
      align,
      sideOffset,
      alignOffset,
      collisionBoundary = `clipping-ancestors`,
      collisionPadding,
      arrowPadding,
      sticky,
      disableAnchorTracking = false,
      collisionAvoidance = Hoe,
      ...rest
    } = value,
    result = QF(),
    result2 = zon(),
    result3 = Qoe(),
    state = result.useState(`floatingRootContext`),
    state2 = result.useState(`mounted`),
    state3 = result.useState(`open`),
    state4 = result.useState(`openChangeReason`),
    state5 = result.useState(`activeTriggerElement`),
    state6 = result.useState(`modal`),
    state7 = result.useState(`openMethod`),
    state8 = result.useState(`positionerElement`),
    state9 = result.useState(`instantType`),
    state10 = result.useState(`transitionStatus`),
    state11 = result.useState(`adaptiveOrigin`),
    ref2 = React.useRef(null),
    result4 = __(state8),
    result5 = V_({
      anchor,
      floatingRootContext: state,
      positionMethod,
      mounted: state2,
      side,
      sideOffset,
      align,
      alignOffset,
      arrowPadding,
      collisionBoundary,
      collisionPadding,
      sticky,
      disableAnchorTracking,
      keepMounted: result2,
      nodeId: result3,
      collisionAvoidance,
      adaptiveOrigin: state11,
    }),
    state12 = state.useState(`domReferenceElement`);
  ph(() => {
    let value3 = state12,
      value4 = ref2.current;
    if ((value3 && (ref2.current = value3), value4 && value3 && value3 !== value4)) {
      result.set(`instantType`, void 0);
      let value5 = new AbortController();
      result4(() => {
        result.set(`instantType`, `trigger-change`);
      }, value5.signal);
      return () => {
        value5.abort();
      };
    }
  }, [state12, result4, result]);
  let value2 = state6 === true && state4 !== `trigger-hover`;
  TM(state3 && value2, state7 === `touch`, state8, state5);
  let stateSetter = result.useStateSetter(`positionerElement`),
    result6 = U_(
      value,
      {
        open: state3,
        side: result5.side,
        align: result5.align,
        anchorHidden: result5.anchorHidden,
        instant: state9,
      },
      {
        styles: result5.positionerStyles,
        transitionStatus: state10,
        props: rest,
        refs: [ref, stateSetter],
        hidden: !state2,
        inert: !state3,
      },
    );
  return (
    <BasePositionerContext.Provider value={result5}>
      {state2 && value2 && <InertBackdrop inert={W_(!state3)} cutout={state5} />}
      <FloatingNode id={result3}>{result6}</FloatingNode>
    </BasePositionerContext.Provider>
  );
});
var BasePopupContext = React.createContext(void 0);
function Uon() {
  let [state, setState] = React.useState(0),
    result = mg(
      () => (
        setState((arg1) => arg1 + 1),
        () => {
          setState((arg1) => Math.max(0, arg1 - 1));
        }
      ),
    );
  return {
    context: React.useMemo(
      () => ({
        register: result,
      }),
      [result],
    ),
    hasClosePart: state > 0,
  };
}

var BasePopoverPopup = React.forwardRef(function (value, ref) {
  let { render, className, style, initialFocus, finalFocus, ...rest } = value,
    result = QF(),
    result2 = Von(),
    value2 = NVt(true) != null,
    { context, hasClosePart } = Uon(),
    state = result.useState(`open`),
    state2 = result.useState(`openMethod`),
    state3 = result.useState(`instantType`),
    state4 = result.useState(`transitionStatus`),
    state5 = result.useState(`popupProps`),
    state6 = result.useState(`titleElementId`),
    state7 = result.useState(`descriptionElementId`),
    state8 = result.useState(`modal`),
    state9 = result.useState(`mounted`),
    state10 = result.useState(`openChangeReason`),
    state11 = result.useState(`activeTriggerElement`),
    state12 = result.useState(`floatingRootContext`),
    state13 = state12.useState(`floatingId`),
    state14 = result.useState(`disabled`),
    state15 = result.useState(`openOnHover`),
    state16 = result.useState(`closeDelay`);
  v_({
    open: state,
    ref: result.context.popupRef,
    onComplete() {
      state && result.context.onOpenChangeComplete?.(true);
    },
  });
  rle(state12, {
    enabled: state15 && !state14,
    closeDelay: state16,
  });
  let value3 = initialFocus === void 0 ? Ice(result.context.popupRef) : initialFocus,
    value4 = state8 !== false && hasClosePart;
  result.useSyncedValue(`focusManagerModal`, value4);
  let stateSetter = result.useStateSetter(`popupElement`),
    result3 = $g(`div`, value, {
      state: {
        open: state,
        side: result2.side,
        align: result2.align,
        instant: state3,
        transitionStatus: state4,
      },
      ref: [ref, result.context.popupRef, stateSetter],
      props: [
        state5,
        {
          id: state13,
          role: `dialog`,
          ...y_,
          "aria-labelledby": state6,
          "aria-describedby": state7,
          onKeyDown(arg1) {
            value2 && bM.has(arg1.key) && arg1.stopPropagation();
          },
        },
        H_(state4),
        rest,
      ],
      stateAttributesMapping: Tie,
    });
  return (
    <FloatingFocusManager
      context={state12}
      openInteractionType={state2}
      modal={value4}
      disabled={!state9 || state10 === `trigger-hover`}
      initialFocus={value3}
      returnFocus={finalFocus}
      restoreFocus="popup"
      previousFocusableElement={Nh(state11) ? state11 : void 0}
      nextFocusableElement={result.context.triggerFocusTargetRef}
      beforeContentFocusGuardRef={result.context.beforeContentFocusGuardRef}
    >
      <BasePopupContext.Provider value={context}>{result3}</BasePopupContext.Provider>
    </FloatingFocusManager>
  );
});

export {
  BasePopoverHandle,
  BasePopoverPopup,
  BasePopoverPortal,
  BasePopoverPositioner,
  BasePopoverTrigger,
};
