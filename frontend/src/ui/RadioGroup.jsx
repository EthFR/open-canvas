import {
  CircleIcon,
  E6r,
  KN,
  Presence,
  Primitive,
  RN,
  React,
  RovingGroup,
  RovingItem,
  S6r,
  T6r,
  VN,
  WN,
  classNames,
  createContextScope,
  kZt,
  rP,
  w6r,
  wrn,
} from "../runtime.js";

var RadioButton = React.forwardRef((value, ref) => {
  let {
      __scopeRadio,
      name,
      checked = false,
      required,
      disabled,
      value: value2 = `on`,
      onCheck,
      form,
      ...rest
    } = value,
    [control, setControl] = React.useState(null),
    result = RN(ref, (arg1) => setControl(arg1)),
    ref2 = React.useRef(false),
    value3 = !control || form || !!control.closest(`form`);
  return (
    <T6r scope={__scopeRadio} checked={checked} disabled={disabled}>
      <Primitive.button
        type="button"
        role="radio"
        aria-checked={checked}
        data-state={M6r(checked)}
        data-disabled={disabled ? `` : void 0}
        disabled={disabled}
        value={value2}
        {...rest}
        ref={result}
        onClick={VN(value.onClick, (arg1) => {
          checked || onCheck?.();
          value3 &&
            ((ref2.current = arg1.isPropagationStopped()), ref2.current || arg1.stopPropagation());
        })}
      />
      {value3 && (
        <RadioBubbleInput
          control={control}
          bubbles={!ref2.current}
          name={name}
          value={value2}
          checked={checked}
          required={required}
          disabled={disabled}
          form={form}
          style={{
            transform: `translateX(-100%)`,
          }}
        />
      )}
    </T6r>
  );
});
RadioButton.displayName = S6r;
var O6r = `RadioIndicator`;
var RadioIndicatorImpl = React.forwardRef((value, ref) => {
  let { __scopeRadio, forceMount, ...rest } = value,
    result = E6r(O6r, __scopeRadio);
  return (
    <Presence present={forceMount || result.checked}>
      <Primitive.span
        data-state={M6r(result.checked)}
        data-disabled={result.disabled ? `` : void 0}
        {...rest}
        ref={ref}
      />
    </Presence>
  );
});
RadioIndicatorImpl.displayName = O6r;
var A6r = `RadioBubbleInput`;
var RadioBubbleInput = React.forwardRef(
  ({ __scopeRadio, control, checked, bubbles = true, ...rest }, ref) => {
    let ref2 = React.useRef(null),
      result = RN(ref2, ref),
      result2 = wrn(checked),
      result3 = kZt(control);
    React.useEffect(() => {
      let value = ref2.current;
      if (!value) return;
      let value2 = window.HTMLInputElement.prototype,
        set2 = Object.getOwnPropertyDescriptor(value2, `checked`).set;
      if (result2 !== checked && set2) {
        let value3 = new Event(`click`, {
          bubbles,
        });
        set2.call(value, checked);
        value.dispatchEvent(value3);
      }
    }, [result2, checked, bubbles]);
    return (
      <Primitive.input
        type="radio"
        aria-hidden
        defaultChecked={checked}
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
        }}
      />
    );
  },
);
RadioBubbleInput.displayName = A6r;
function M6r(arg1) {
  return arg1 ? `checked` : `unchecked`;
}

var N6r = [`ArrowUp`, `ArrowDown`, `ArrowLeft`, `ArrowRight`];
var T$ = `RadioGroup`;
var [P6r, F6r] = createContextScope(T$, [rP, w6r]);
var I6r = rP();
var L6r = w6r();
var [R6r, z6r] = P6r(T$);
var RadioGroupRoot = React.forwardRef((value, ref) => {
  let {
      __scopeRadioGroup,
      name,
      defaultValue,
      value: value2,
      required = false,
      disabled = false,
      orientation,
      dir: dir2,
      loop = true,
      onValueChange,
      ...rest
    } = value,
    result = I6r(__scopeRadioGroup),
    result2 = KN(dir2),
    [value3, value4] = WN({
      prop: value2,
      defaultProp: defaultValue ?? null,
      onChange: onValueChange,
      caller: T$,
    });
  return (
    <R6r
      scope={__scopeRadioGroup}
      name={name}
      required={required}
      disabled={disabled}
      value={value3}
      onValueChange={value4}
    >
      <RovingGroup asChild {...result} orientation={orientation} dir={result2} loop={loop}>
        <Primitive.div
          role="radiogroup"
          aria-required={required}
          aria-orientation={orientation}
          data-disabled={disabled ? `` : void 0}
          dir={result2}
          {...rest}
          ref={ref}
        />
      </RovingGroup>
    </R6r>
  );
});
RadioGroupRoot.displayName = T$;
var V6r = `RadioGroupItem`;
var RadioGroupItemImpl = React.forwardRef((value, ref) => {
  let { __scopeRadioGroup, disabled, ...rest } = value,
    result = z6r(V6r, __scopeRadioGroup),
    value2 = result.disabled || disabled,
    result2 = I6r(__scopeRadioGroup),
    result3 = L6r(__scopeRadioGroup),
    ref2 = React.useRef(null),
    result4 = RN(ref, ref2),
    value3 = result.value === rest.value,
    ref3 = React.useRef(false);
  React.useEffect(() => {
    let handleAction = (arg1) => {
        N6r.includes(arg1.key) && (ref3.current = true);
      },
      handleAction2 = () => (ref3.current = false);
    document.addEventListener(`keydown`, handleAction);
    document.addEventListener(`keyup`, handleAction2);
    return () => {
      document.removeEventListener(`keydown`, handleAction);
      document.removeEventListener(`keyup`, handleAction2);
    };
  }, []);
  return (
    <RovingItem asChild {...result2} focusable={!value2} active={value3}>
      <RadioButton
        disabled={value2}
        required={result.required}
        checked={value3}
        {...result3}
        {...rest}
        name={result.name}
        ref={result4}
        onCheck={() => result.onValueChange(rest.value)}
        onKeyDown={VN((arg1) => {
          arg1.key === `Enter` && arg1.preventDefault();
        })}
        onFocus={VN(rest.onFocus, () => {
          ref3.current && ref2.current?.click();
        })}
      />
    </RovingItem>
  );
});
RadioGroupItemImpl.displayName = V6r;
var U6r = `RadioGroupIndicator`;
var RadioGroupIndicator = React.forwardRef((value, ref) => {
  let { __scopeRadioGroup, ...rest } = value,
    result = L6r(__scopeRadioGroup);
  return <RadioIndicatorImpl {...result} {...rest} ref={ref} />;
});
RadioGroupIndicator.displayName = U6r;
var RadioGroupSlot = RadioGroupRoot;
var RadioGroupItemSlot = RadioGroupItemImpl;
var RadioGroupIndicatorSlot = RadioGroupIndicator;
function RadioGroup({ className, ...rest }) {
  return (
    <RadioGroupSlot data-slot="radio-group" className={classNames(`grid gap-3`, className)} {...rest} />
  );
}

function RadioGroupItem({ className, ...rest }) {
  return (
    <RadioGroupItemSlot
      data-slot="radio-group-item"
      className={classNames(
        `aspect-square size-4 shrink-0 rounded-full border border-input text-primary shadow-xs transition-[color,box-shadow] outline-none focus-visible:border-ring focus-visible:ring-[3px] focus-visible:ring-ring/50 disabled:cursor-not-allowed disabled:opacity-50 aria-invalid:border-destructive aria-invalid:ring-destructive/20 dark:bg-input/30 dark:aria-invalid:ring-destructive/40`,
        className,
      )}
      {...rest}
    >
      <RadioGroupIndicatorSlot
        data-slot="radio-group-indicator"
        className="relative flex items-center justify-center"
      >
        <CircleIcon className="absolute top-1/2 left-1/2 size-2 -translate-x-1/2 -translate-y-1/2 fill-primary" />
      </RadioGroupIndicatorSlot>
    </RadioGroupItemSlot>
  );
}

function SettingsRadio({ id: id2, checked, disabled, onCheckedChange }) {
  return (
    <button
      id={id2}
      type="button"
      role="switch"
      aria-checked={checked}
      disabled={disabled}
      className={classNames(
        `relative inline-flex h-4 w-7 shrink-0 cursor-pointer rounded-full border-2 border-transparent transition-colors disabled:cursor-default disabled:opacity-40`,
        checked ? `bg-foreground` : `bg-foreground/15`,
      )}
      onClick={() => onCheckedChange(!checked)}
    >
      <span
        className={classNames(
          `pointer-events-none block size-3 rounded-full bg-background ring-0 transition-transform`,
          checked ? `translate-x-3` : `translate-x-0`,
        )}
      />
    </button>
  );
}

export { RadioGroup, RadioGroupItem, SettingsRadio };
