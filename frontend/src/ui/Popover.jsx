import {
  BI,
  DismissableLayer,
  FocusScope,
  Iln,
  Popper,
  PopperAnchorSlot,
  PopperBody,
  PopperPointer,
  Presence,
  Primitive,
  RI,
  RN,
  RadixPortal,
  React,
  RemoveScroll,
  Rln,
  TQt,
  VN,
  WN,
  ZN,
  cZt,
  classNames,
  createSlot,
  useDialogHost,
  zI,
} from "../runtime.js";

var PopoverRoot = (arg1) => {
  let { __scopePopover, children, open, defaultOpen, onOpenChange, modal = false } = arg1,
    result = zI(__scopePopover),
    ref = React.useRef(null),
    [hasCustomAnchor, setHasCustomAnchor] = React.useState(false),
    [value, value2] = WN({
      prop: open,
      defaultProp: defaultOpen ?? false,
      onChange: onOpenChange,
      caller: RI,
    });
  return (
    <Popper {...result}>
      <Rln
        scope={__scopePopover}
        contentId={ZN()}
        triggerRef={ref}
        open={value}
        onOpenChange={value2}
        onOpenToggle={React.useCallback(() => value2((arg12) => !arg12), [value2])}
        hasCustomAnchor={hasCustomAnchor}
        onCustomAnchorAdd={React.useCallback(() => setHasCustomAnchor(true), [])}
        onCustomAnchorRemove={React.useCallback(() => setHasCustomAnchor(false), [])}
        modal={modal}
      >
        {children}
      </Rln>
    </Popper>
  );
};
PopoverRoot.displayName = RI;
var Bln = `PopoverAnchor`;
var PopoverAnchorImpl = React.forwardRef((value, ref) => {
  let { __scopePopover, ...rest } = value,
    result = BI(Bln, __scopePopover),
    result2 = zI(__scopePopover),
    { onCustomAnchorAdd, onCustomAnchorRemove } = result;
  React.useEffect(
    () => (onCustomAnchorAdd(), () => onCustomAnchorRemove()),
    [onCustomAnchorAdd, onCustomAnchorRemove],
  );
  return <PopperAnchorSlot {...result2} {...rest} ref={ref} />;
});
PopoverAnchorImpl.displayName = Bln;
var Hln = `PopoverTrigger`;
var PopoverTriggerImpl = React.forwardRef((value, ref) => {
  let { __scopePopover, ...rest } = value,
    result = BI(Hln, __scopePopover),
    result2 = zI(__scopePopover),
    result3 = RN(ref, result.triggerRef),
    result4 = (
      <Primitive.button
        type="button"
        aria-haspopup="dialog"
        aria-expanded={result.open}
        aria-controls={result.contentId}
        data-state={run(result.open)}
        {...rest}
        ref={result3}
        onClick={VN(value.onClick, result.onOpenToggle)}
      />
    );
  return result.hasCustomAnchor ? (
    result4
  ) : (
    <PopperAnchorSlot asChild {...result2}>
      {result4}
    </PopperAnchorSlot>
  );
});
PopoverTriggerImpl.displayName = Hln;
var Wln = `PopoverPortal`;
var [Gln, Kln] = Iln(Wln, {
  forceMount: void 0,
});
var PopoverPortal = (arg1) => {
  let { __scopePopover, forceMount, children, container } = arg1,
    result = BI(Wln, __scopePopover);
  return (
    <Gln scope={__scopePopover} forceMount={forceMount}>
      <Presence present={forceMount || result.open}>
        <RadixPortal asChild container={container}>
          {children}
        </RadixPortal>
      </Presence>
    </Gln>
  );
};
PopoverPortal.displayName = Wln;
var VI = `PopoverContent`;
var PopoverContentImpl = React.forwardRef((value, ref) => {
  let result = Kln(VI, value.__scopePopover),
    { forceMount = result.forceMount, ...rest } = value,
    result2 = BI(VI, value.__scopePopover);
  return (
    <Presence present={forceMount || result2.open}>
      {result2.modal ? (
        <PopoverModalContent {...rest} ref={ref} />
      ) : (
        <PopoverNonModalContent {...rest} ref={ref} />
      )}
    </Presence>
  );
});
PopoverContentImpl.displayName = VI;
var Yln = createSlot(`PopoverContent.RemoveScroll`);
var PopoverModalContent = React.forwardRef((value, ref) => {
  let result = BI(VI, value.__scopePopover),
    ref2 = React.useRef(null),
    result2 = RN(ref, ref2),
    ref3 = React.useRef(false);
  React.useEffect(() => {
    let value2 = ref2.current;
    if (value2) return TQt(value2);
  }, []);
  return (
    <RemoveScroll as={Yln} allowPinchZoom>
      <PopoverContentBody
        {...value}
        ref={result2}
        trapFocus={result.open}
        disableOutsidePointerEvents
        onCloseAutoFocus={VN(value.onCloseAutoFocus, (arg1) => {
          arg1.preventDefault();
          ref3.current || result.triggerRef.current?.focus();
        })}
        onPointerDownOutside={VN(
          value.onPointerDownOutside,
          (arg1) => {
            let originalEvent = arg1.detail.originalEvent,
              value2 = originalEvent.button === 0 && originalEvent.ctrlKey === true,
              value3 = originalEvent.button === 2 || value2;
            ref3.current = value3;
          },
          {
            checkForDefaultPrevented: false,
          },
        )}
        onFocusOutside={VN(value.onFocusOutside, (arg1) => arg1.preventDefault(), {
          checkForDefaultPrevented: false,
        })}
      />
    </RemoveScroll>
  );
});
var PopoverNonModalContent = React.forwardRef((value, ref) => {
  let result = BI(VI, value.__scopePopover),
    ref2 = React.useRef(false),
    ref3 = React.useRef(false);
  return (
    <PopoverContentBody
      {...value}
      ref={ref}
      trapFocus={false}
      disableOutsidePointerEvents={false}
      onCloseAutoFocus={(event) => {
        value.onCloseAutoFocus?.(event);
        event.defaultPrevented ||
          (ref2.current || result.triggerRef.current?.focus(), event.preventDefault());
        ref2.current = false;
        ref3.current = false;
      }}
      onInteractOutside={(event) => {
        value.onInteractOutside?.(event);
        event.defaultPrevented ||
          ((ref2.current = true),
          event.detail.originalEvent.type === `pointerdown` && (ref3.current = true));
        let target = event.target;
        result.triggerRef.current?.contains(target) && event.preventDefault();
        event.detail.originalEvent.type === `focusin` && ref3.current && event.preventDefault();
      }}
    />
  );
});
var PopoverContentBody = React.forwardRef((value, ref) => {
  let {
      __scopePopover,
      trapFocus,
      onOpenAutoFocus,
      onCloseAutoFocus,
      disableOutsidePointerEvents,
      onEscapeKeyDown,
      onPointerDownOutside,
      onFocusOutside,
      onInteractOutside,
      ...rest
    } = value,
    result = BI(VI, __scopePopover),
    result2 = zI(__scopePopover);
  cZt();
  return (
    <FocusScope
      asChild
      loop
      trapped={trapFocus}
      onMountAutoFocus={onOpenAutoFocus}
      onUnmountAutoFocus={onCloseAutoFocus}
    >
      <DismissableLayer
        asChild
        disableOutsidePointerEvents={disableOutsidePointerEvents}
        onInteractOutside={onInteractOutside}
        onEscapeKeyDown={onEscapeKeyDown}
        onPointerDownOutside={onPointerDownOutside}
        onFocusOutside={onFocusOutside}
        onDismiss={() => result.onOpenChange(false)}
      >
        <PopperBody
          data-state={run(result.open)}
          role="dialog"
          id={result.contentId}
          {...result2}
          {...rest}
          ref={ref}
          style={{
            ...rest.style,
            "--radix-popover-content-transform-origin": `var(--radix-popper-transform-origin)`,
            "--radix-popover-content-available-width": `var(--radix-popper-available-width)`,
            "--radix-popover-content-available-height": `var(--radix-popper-available-height)`,
            "--radix-popover-trigger-width": `var(--radix-popper-anchor-width)`,
            "--radix-popover-trigger-height": `var(--radix-popper-anchor-height)`,
          }}
        />
      </DismissableLayer>
    </FocusScope>
  );
});
var $ln = `PopoverClose`;
var PopoverClose = React.forwardRef((value, ref) => {
  let { __scopePopover, ...rest } = value,
    result = BI($ln, __scopePopover);
  return (
    <Primitive.button
      type="button"
      {...rest}
      ref={ref}
      onClick={VN(value.onClick, () => result.onOpenChange(false))}
    />
  );
});
PopoverClose.displayName = $ln;
var tun = `PopoverArrow`;
var PopoverArrow = React.forwardRef((value, ref) => {
  let { __scopePopover, ...rest } = value,
    result = zI(__scopePopover);
  return <PopperPointer {...result} {...rest} ref={ref} />;
});
PopoverArrow.displayName = tun;
function run(arg1) {
  return arg1 ? `open` : `closed`;
}

var PopoverSlot = PopoverRoot;
var PopoverAnchorSlot = PopoverAnchorImpl;
var PopoverTriggerSlot = PopoverTriggerImpl;
var PopoverPortalSlot = PopoverPortal;
var PopoverContentSlot = PopoverContentImpl;
function Popover({ ...rest }) {
  return <PopoverSlot data-slot="popover" {...rest} />;
}

function PopoverTrigger({ ...rest }) {
  return <PopoverTriggerSlot data-slot="popover-trigger" {...rest} />;
}

function PopoverContent({ className, align = `center`, sideOffset = 4, ...rest }) {
  let dialogHost = useDialogHost();
  return (
    <PopoverPortalSlot container={dialogHost}>
      <PopoverContentSlot
        data-slot="popover-content"
        align={align}
        sideOffset={sideOffset}
        className={classNames(
          `bg-popover text-popover-foreground data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 pointer-events-auto z-50 w-72 origin-(--radix-popover-content-transform-origin) rounded-md border p-4 shadow-md outline-hidden`,
          className,
        )}
        {...rest}
      />
    </PopoverPortalSlot>
  );
}

function PopoverAnchor({ ...rest }) {
  return <PopoverAnchorSlot data-slot="popover-anchor" {...rest} />;
}

export { Popover, PopoverAnchor, PopoverContent, PopoverTrigger };
