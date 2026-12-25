import {
  CheckIcon,
  Drn,
  EllipsisIcon,
  Orn,
  Presence,
  Primitive,
  RN,
  React,
  VN,
  WN,
  cF,
  classNames,
  jsxRuntime,
  kZt,
  wrn,
} from "../runtime.js";

function CheckboxProvider(value) {
  let {
      __scopeCheckbox,
      checked,
      children,
      defaultChecked,
      disabled,
      form,
      name,
      onCheckedChange,
      required,
      value: value2 = `on`,
      internal_do_not_use_render,
    } = value,
    [value3, value4] = WN({
      prop: checked,
      defaultProp: defaultChecked ?? false,
      onChange: onCheckedChange,
      caller: cF,
    }),
    [control, setControl] = React.useState(null),
    [bubbleInput, setBubbleInput] = React.useState(null),
    ref = React.useRef(false),
    value5 = !control || !!form || !!control.closest(`form`),
    options = {
      checked: value3,
      disabled,
      setChecked: value4,
      control,
      setControl,
      name,
      form,
      value: value2,
      hasConsumerStoppedPropagationRef: ref,
      required,
      defaultChecked: !lF(defaultChecked) && defaultChecked,
      isFormControl: value5,
      bubbleInput,
      setBubbleInput,
    };
  return (
    <Drn scope={__scopeCheckbox} {...options}>
      {Lrn(internal_do_not_use_render) ? internal_do_not_use_render(options) : children}
    </Drn>
  );
}

var Arn = `CheckboxTrigger`;
var CheckboxButton = React.forwardRef(({ __scopeCheckbox, onKeyDown, onClick, ...rest }, ref) => {
  let {
      control,
      value,
      disabled,
      checked,
      required,
      setControl,
      setChecked,
      hasConsumerStoppedPropagationRef,
      isFormControl,
      bubbleInput,
    } = Orn(Arn, __scopeCheckbox),
    result = RN(ref, setControl),
    ref2 = React.useRef(checked);
  React.useEffect(() => {
    let form = control?.form;
    if (form) {
      let handleAction = () => setChecked(ref2.current);
      form.addEventListener(`reset`, handleAction);
      return () => form.removeEventListener(`reset`, handleAction);
    }
  }, [control, setChecked]);
  return (
    <Primitive.button
      type="button"
      role="checkbox"
      aria-checked={lF(checked) ? `mixed` : checked}
      aria-required={required}
      data-state={Rrn(checked)}
      data-disabled={disabled ? `` : void 0}
      disabled={disabled}
      value={value}
      {...rest}
      ref={result}
      onKeyDown={VN(onKeyDown, (arg1) => {
        arg1.key === `Enter` && arg1.preventDefault();
      })}
      onClick={VN(onClick, (arg1) => {
        setChecked((arg12) => (lF(arg12) ? true : !arg12));
        bubbleInput &&
          isFormControl &&
          ((hasConsumerStoppedPropagationRef.current = arg1.isPropagationStopped()),
          hasConsumerStoppedPropagationRef.current || arg1.stopPropagation());
      })}
    />
  );
});
CheckboxButton.displayName = Arn;
var CheckboxRoot = React.forwardRef((value, ref) => {
  let {
    __scopeCheckbox,
    name,
    checked,
    defaultChecked,
    required,
    disabled,
    value: value2,
    onCheckedChange,
    form,
    ...rest
  } = value;
  return (
    <CheckboxProvider
      __scopeCheckbox={__scopeCheckbox}
      checked={checked}
      defaultChecked={defaultChecked}
      disabled={disabled}
      required={required}
      onCheckedChange={onCheckedChange}
      name={name}
      form={form}
      value={value2}
      internal_do_not_use_render={({ isFormControl }) => (
        <jsxRuntime.Fragment>
          <CheckboxButton {...rest} ref={ref} __scopeCheckbox={__scopeCheckbox} />
          {isFormControl && <CheckboxBubbleInput __scopeCheckbox={__scopeCheckbox} />}
        </jsxRuntime.Fragment>
      )}
    />
  );
});
CheckboxRoot.displayName = cF;
var Nrn = `CheckboxIndicator`;
var CheckboxIndicator = React.forwardRef((value, ref) => {
  let { __scopeCheckbox, forceMount, ...rest } = value,
    result = Orn(Nrn, __scopeCheckbox);
  return (
    <Presence present={forceMount || lF(result.checked) || result.checked === true}>
      <Primitive.span
        data-state={Rrn(result.checked)}
        data-disabled={result.disabled ? `` : void 0}
        {...rest}
        ref={ref}
        style={{
          pointerEvents: `none`,
          ...value.style,
        }}
      />
    </Presence>
  );
});
CheckboxIndicator.displayName = Nrn;
var Frn = `CheckboxBubbleInput`;
var CheckboxBubbleInput = React.forwardRef(({ __scopeCheckbox, ...rest }, ref) => {
  let {
      control,
      hasConsumerStoppedPropagationRef,
      checked,
      defaultChecked,
      required,
      disabled,
      name,
      value,
      form,
      bubbleInput,
      setBubbleInput,
    } = Orn(Frn, __scopeCheckbox),
    result = RN(ref, setBubbleInput),
    result2 = wrn(checked),
    result3 = kZt(control);
  React.useEffect(() => {
    let value2 = bubbleInput;
    if (!value2) return;
    let value3 = window.HTMLInputElement.prototype,
      set2 = Object.getOwnPropertyDescriptor(value3, `checked`).set,
      value4 = !hasConsumerStoppedPropagationRef.current;
    if (result2 !== checked && set2) {
      let value5 = new Event(`click`, {
        bubbles: value4,
      });
      value2.indeterminate = lF(checked);
      set2.call(value2, !lF(checked) && checked);
      value2.dispatchEvent(value5);
    }
  }, [bubbleInput, result2, checked, hasConsumerStoppedPropagationRef]);
  let ref2 = React.useRef(!lF(checked) && checked);
  return (
    <Primitive.input
      type="checkbox"
      aria-hidden
      defaultChecked={defaultChecked ?? ref2.current}
      required={required}
      disabled={disabled}
      name={name}
      value={value}
      form={form}
      {...rest}
      tabIndex={-1}
      ref={result}
      style={{
        ...rest.style,
        ...result3,
        position: `absolute`,
        pointerEvents: `none`,
        opacity: 0,
        margin: 0,
        transform: `translateX(-100%)`,
      }}
    />
  );
});
CheckboxBubbleInput.displayName = Frn;
function Lrn(arg1) {
  return typeof arg1 == `function`;
}

function lF(arg1) {
  return arg1 === `indeterminate`;
}

function Rrn(arg1) {
  return lF(arg1) ? `indeterminate` : arg1 ? `checked` : `unchecked`;
}

function Checkbox({ className, ...rest }) {
  return (
    <CheckboxRoot
      data-slot="checkbox"
      className={classNames(
        `peer border-input dark:bg-input/30 data-[state=checked]:bg-primary data-[state=checked]:text-primary-foreground dark:data-[state=checked]:bg-primary data-[state=checked]:border-primary focus-visible:border-ring focus-visible:ring-ring/50 aria-invalid:ring-destructive/20 dark:aria-invalid:ring-destructive/40 aria-invalid:border-destructive size-4 shrink-0 rounded-[4px] border shadow-xs transition-shadow outline-none focus-visible:ring-[3px] disabled:cursor-not-allowed disabled:opacity-50`,
        className,
      )}
      {...rest}
    >
      <CheckboxIndicator
        data-slot="checkbox-indicator"
        className="flex items-center justify-center text-current transition-none"
      >
        {rest.checked === `indeterminate` ? (
          <EllipsisIcon className="size-3.5" />
        ) : (
          <CheckIcon className="size-3.5" />
        )}
      </CheckboxIndicator>
    </CheckboxRoot>
  );
}

export { Checkbox };
