import {
  Ann,
  DismissableLayer,
  FocusScope,
  FormattedMessage,
  JP,
  Mnn,
  Presence,
  Primitive,
  RN,
  RadixPortal,
  React,
  RemoveScroll,
  TQt,
  VN,
  WN,
  XIcon,
  YP,
  ZN,
  cZt,
  classNames,
  createRadixContext,
  createSlot,
  jsxRuntime,
  vnn,
  zP,
} from "../runtime.js";

var DialogRoot = (arg1) => {
  let { __scopeDialog, children, open, defaultOpen, onOpenChange, modal = true } = arg1,
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    [value, value2] = WN({
      prop: open,
      defaultProp: defaultOpen ?? false,
      onChange: onOpenChange,
      caller: JP,
    });
  return (
    <Mnn
      scope={__scopeDialog}
      triggerRef={ref}
      contentRef={ref2}
      contentId={ZN()}
      titleId={ZN()}
      descriptionId={ZN()}
      open={value}
      onOpenChange={value2}
      onOpenToggle={React.useCallback(() => value2((arg12) => !arg12), [value2])}
      modal={modal}
    >
      {children}
    </Mnn>
  );
};
DialogRoot.displayName = JP;
var Pnn = `DialogTrigger`;
var DialogTrigger = React.forwardRef((value, ref) => {
  let { __scopeDialog, ...rest } = value,
    result = YP(Pnn, __scopeDialog),
    result2 = RN(ref, result.triggerRef);
  return (
    <Primitive.button
      type="button"
      aria-haspopup="dialog"
      aria-expanded={result.open}
      aria-controls={result.contentId}
      data-state={$nn(result.open)}
      {...rest}
      ref={result2}
      onClick={VN(value.onClick, result.onOpenToggle)}
    />
  );
});
DialogTrigger.displayName = Pnn;
var Inn = `DialogPortal`;
var [Lnn, Rnn] = Ann(Inn, {
  forceMount: void 0,
});
var DialogPortal = (arg1) => {
  let { __scopeDialog, forceMount, children, container } = arg1,
    result = YP(Inn, __scopeDialog);
  return (
    <Lnn scope={__scopeDialog} forceMount={forceMount}>
      {React.Children.map(children, (item) => (
        <Presence present={forceMount || result.open}>
          <RadixPortal asChild container={container}>
            {item}
          </RadixPortal>
        </Presence>
      ))}
    </Lnn>
  );
};
DialogPortal.displayName = Inn;
var XP = `DialogOverlay`;
var DialogOverlay = React.forwardRef((value, ref) => {
  let result = Rnn(XP, value.__scopeDialog),
    { forceMount = result.forceMount, ...rest } = value,
    result2 = YP(XP, value.__scopeDialog);
  return result2.modal ? (
    <Presence present={forceMount || result2.open}>
      <DialogOverlayImpl {...rest} ref={ref} />
    </Presence>
  ) : null;
});
DialogOverlay.displayName = XP;
var Vnn = createSlot(`DialogOverlay.RemoveScroll`);
var DialogOverlayImpl = React.forwardRef((value, ref) => {
  let { __scopeDialog, ...rest } = value,
    result = YP(XP, __scopeDialog);
  return (
    <RemoveScroll as={Vnn} allowPinchZoom shards={[result.contentRef]}>
      <Primitive.div
        data-state={$nn(result.open)}
        {...rest}
        ref={ref}
        style={{
          pointerEvents: `auto`,
          ...rest.style,
        }}
      />
    </RemoveScroll>
  );
});
var ZP = `DialogContent`;
var DialogContent = React.forwardRef((value, ref) => {
  let result = Rnn(ZP, value.__scopeDialog),
    { forceMount = result.forceMount, ...rest } = value,
    result2 = YP(ZP, value.__scopeDialog);
  return (
    <Presence present={forceMount || result2.open}>
      {result2.modal ? (
        <DialogModalContent {...rest} ref={ref} />
      ) : (
        <DialogNonModalContent {...rest} ref={ref} />
      )}
    </Presence>
  );
});
DialogContent.displayName = ZP;
var DialogModalContent = React.forwardRef((value, ref) => {
  let result = YP(ZP, value.__scopeDialog),
    ref2 = React.useRef(null),
    result2 = RN(ref, result.contentRef, ref2);
  React.useEffect(() => {
    let value2 = ref2.current;
    if (value2) return TQt(value2);
  }, []);
  return (
    <DialogContentImpl
      {...value}
      ref={result2}
      trapFocus={result.open}
      disableOutsidePointerEvents
      onCloseAutoFocus={VN(value.onCloseAutoFocus, (arg1) => {
        arg1.preventDefault();
        result.triggerRef.current?.focus();
      })}
      onPointerDownOutside={VN(value.onPointerDownOutside, (arg1) => {
        let originalEvent = arg1.detail.originalEvent,
          value2 = originalEvent.button === 0 && originalEvent.ctrlKey === true;
        (originalEvent.button === 2 || value2) && arg1.preventDefault();
      })}
      onFocusOutside={VN(value.onFocusOutside, (arg1) => arg1.preventDefault())}
    />
  );
});
var DialogNonModalContent = React.forwardRef((value, ref) => {
  let result = YP(ZP, value.__scopeDialog),
    ref2 = React.useRef(false),
    ref3 = React.useRef(false);
  return (
    <DialogContentImpl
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
var DialogContentImpl = React.forwardRef((value, ref) => {
  let { __scopeDialog, trapFocus, onOpenAutoFocus, onCloseAutoFocus, ...rest } = value,
    result = YP(ZP, __scopeDialog),
    ref2 = React.useRef(null),
    result2 = RN(ref, ref2);
  cZt();
  return (
    <jsxRuntime.Fragment>
      <FocusScope
        asChild
        loop
        trapped={trapFocus}
        onMountAutoFocus={onOpenAutoFocus}
        onUnmountAutoFocus={onCloseAutoFocus}
      >
        <DismissableLayer
          role="dialog"
          id={result.contentId}
          aria-describedby={result.descriptionId}
          aria-labelledby={result.titleId}
          data-state={$nn(result.open)}
          {...rest}
          ref={result2}
          onDismiss={() => result.onOpenChange(false)}
        />
      </FocusScope>
      <jsxRuntime.Fragment>
        <TitleWarning titleId={result.titleId} />
        <DescriptionWarning contentRef={ref2} descriptionId={result.descriptionId} />
      </jsxRuntime.Fragment>
    </jsxRuntime.Fragment>
  );
});
var qnn = `DialogTitle`;
var DialogTitle = React.forwardRef((value, ref) => {
  let { __scopeDialog, ...rest } = value,
    result = YP(qnn, __scopeDialog);
  return <Primitive.h2 id={result.titleId} {...rest} ref={ref} />;
});
DialogTitle.displayName = qnn;
var Ynn = `DialogDescription`;
var DialogDescription = React.forwardRef((value, ref) => {
  let { __scopeDialog, ...rest } = value,
    result = YP(Ynn, __scopeDialog);
  return <Primitive.p id={result.descriptionId} {...rest} ref={ref} />;
});
DialogDescription.displayName = Ynn;
var Znn = `DialogClose`;
var DialogClose = React.forwardRef((value, ref) => {
  let { __scopeDialog, ...rest } = value,
    result = YP(Znn, __scopeDialog);
  return (
    <Primitive.button
      type="button"
      {...rest}
      ref={ref}
      onClick={VN(value.onClick, () => result.onOpenChange(false))}
    />
  );
});
DialogClose.displayName = Znn;
function $nn(arg1) {
  return arg1 ? `open` : `closed`;
}

var ern = `DialogTitleWarning`;
var [trn, nrn] = createRadixContext(ern, {
  contentName: ZP,
  titleName: qnn,
  docsSlug: `dialog`,
});
var TitleWarning = ({ titleId }) => {
  let result = nrn(ern),
    text = `\`${result.contentName}\` requires a \`${result.titleName}\` for the component to be accessible for screen reader users.

If you want to hide the \`${result.titleName}\`, you can wrap it with our VisuallyHidden component.

For more information, see https://radix-ui.com/primitives/docs/components/${result.docsSlug}`;
  React.useEffect(() => {
    titleId && (document.getElementById(titleId) || console.error(text));
  }, [text, titleId]);
  return null;
};
var irn = `DialogDescriptionWarning`;
var DescriptionWarning = ({ contentRef, descriptionId }) => {
  let text = `Warning: Missing \`Description\` or \`aria-describedby={undefined}\` for {${nrn(irn).contentName}}.`;
  React.useEffect(() => {
    let value = contentRef.current?.getAttribute(`aria-describedby`);
    descriptionId && value && (document.getElementById(descriptionId) || console.warn(text));
  }, [text, contentRef, descriptionId]);
  return null;
};
var orn = DialogRoot;
var srn = DialogPortal;
var Dialog = DialogOverlay;
var DialogPortalSlot = DialogContent;
var DialogOverlaySlot = DialogTitle;
var DialogContentSlot = DialogDescription;
var DialogTitleSlot = DialogClose;
var DialogHostContext = (0, React.createContext)(null);
function useDialogHost() {
  return React.useContext(DialogHostContext);
}

var DialogDescriptionSlot = orn;
var DialogCloseSlot = srn;
var ModalOverlay = React.forwardRef(({ className, ...rest }, ref) => {
  let dialogHost = useDialogHost(),
    [state, setState] = React.useState(null),
    result = prn(state);
  vnn(zP.Dialog, result ? null : state);
  let callback = React.useCallback(
    (arg1) => {
      setState(arg1);
      typeof ref == `function` ? ref(arg1) : ref && (ref.current = arg1);
    },
    [ref],
  );
  return (
    <Dialog
      ref={callback}
      className={classNames(
        dialogHost ? `absolute pointer-events-auto` : `fixed`,
        `inset-0 z-50 bg-black/60 data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0`,
        className,
      )}
      {...rest}
    />
  );
});
ModalOverlay.displayName = Dialog.displayName;
function prn(arg1) {
  let [state, setState] = React.useState(false);
  React.useLayoutEffect(() => {
    if (arg1 == null) return;
    let handleAction = () => setState(arg1.dataset.state === `closed`);
    handleAction();
    let value = new MutationObserver(handleAction);
    value.observe(arg1, {
      attributes: true,
      attributeFilter: [`data-state`],
    });
    return () => value.disconnect();
  }, [arg1]);
  return state;
}

var ModalContent = React.forwardRef(
  ({ className, children, closeButtonClassName, instant, ...rest }, ref) => {
    let dialogHost = useDialogHost();
    return (
      <DialogCloseSlot container={dialogHost ?? void 0}>
        <ModalOverlay className={instant ? `!animate-none !duration-0` : void 0} />
        <DialogPortalSlot
          ref={ref}
          className={classNames(
            dialogHost ? `absolute pointer-events-auto` : `fixed`,
            dialogHost ? `w-full max-w-[min(calc(100%-2rem),32rem)]` : `w-full max-w-lg`,
            `left-[50%] top-[50%] z-50 grid translate-x-[-50%] translate-y-[-50%] gap-4 border bg-background p-6 shadow-lg duration-200 data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 sm:rounded-lg`,
            instant && `!animate-none !duration-0`,
            className,
          )}
          {...rest}
        >
          {children}
          <DialogTitleSlot
            className={classNames(
              `absolute right-4 top-4 rounded-sm opacity-70 ring-offset-background transition-opacity hover:opacity-100 focus:outline-none focus:ring-2 focus:ring-ring focus:ring-offset-2 disabled:pointer-events-none data-[state=open]:bg-accent data-[state=open]:text-muted-foreground`,
              closeButtonClassName,
            )}
          >
            <XIcon className="h-4 w-4" />
            <span className="sr-only">
              <FormattedMessage id="dialog.close" defaultMessage="Close" />
            </span>
          </DialogTitleSlot>
        </DialogPortalSlot>
      </DialogCloseSlot>
    );
  },
);
ModalContent.displayName = DialogPortalSlot.displayName;
var ModalHeader = ({ className, ...rest }) => (
  <div
    className={classNames(`flex flex-col space-y-1.5 text-center sm:text-left`, className)}
    {...rest}
  />
);
ModalHeader.displayName = `DialogHeader`;
var ModalFooter = ({ className, ...rest }) => (
  <div
    className={classNames(`flex flex-col-reverse sm:flex-row sm:justify-end sm:space-x-2`, className)}
    {...rest}
  />
);
ModalFooter.displayName = `DialogFooter`;
var ModalTitle = React.forwardRef(({ className, ...rest }, ref) => (
  <DialogOverlaySlot
    ref={ref}
    className={classNames(`text-lg font-semibold leading-none tracking-tight`, className)}
    {...rest}
  />
));
ModalTitle.displayName = DialogOverlaySlot.displayName;
var ModalDescription = React.forwardRef(({ className, ...rest }, ref) => (
  <DialogContentSlot
    ref={ref}
    className={classNames(`text-sm text-muted-foreground`, className)}
    {...rest}
  />
));
ModalDescription.displayName = DialogContentSlot.displayName;

export {
  Dialog,
  DialogCloseSlot,
  DialogDescriptionSlot,
  DialogHostContext,
  DialogPortalSlot,
  DialogTitleSlot,
  ModalContent,
  ModalDescription,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  useDialogHost,
};
