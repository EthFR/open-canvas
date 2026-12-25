import {
  AlignmentButton,
  B6,
  CT,
  ColorSwatch,
  Dh,
  EyeIcon,
  EyeOffIcon,
  FI,
  FormattedMessage,
  G6,
  H6,
  HH,
  J,
  K6,
  KBe,
  KH,
  KI,
  LH,
  Label,
  PenGlyph1,
  PenGlyph2,
  PenGlyph3,
  PenGlyph4,
  PenGlyph56,
  PenGlyph57,
  PenGlyph58,
  PenGlyph60,
  PentagonIcon,
  PropertyAction,
  PropertyGroup,
  PropertyRow,
  PropertySection,
  PropertySpacer,
  React,
  ScanIcon,
  V6,
  VH,
  VariableField,
  VariableMarker,
  VariablePicker,
  VariableValue,
  VisualInput,
  W6,
  WBe,
  Z8t,
  bT,
  classNames,
  cw,
  d3,
  defineMessages,
  definePropertySelector,
  f3,
  h5,
  i3,
  iw,
  jdn,
  jsxRuntime,
  o3,
  q,
  rw,
  tQe,
  useIntl,
  useProperty,
  useSceneManager,
  xT,
  xx,
  z6,
  zH,
  zx,
} from "../runtime.js";

function NumericInput(value) {
  let {
      value: value2,
      onCommit,
      onCommitDelta,
      onDraggingChange,
      onClickWithoutDrag,
      step = 1,
      stepMultiplier = 10,
      stepDistance = 2,
      draggable = true,
      children,
      className,
      suffix,
    } = value,
    result = KH(),
    ref = React.useRef(void 0),
    ref2 = React.useRef(null),
    ref3 = React.useRef(0),
    ref4 = React.useRef(0),
    ref5 = React.useRef(false),
    ref6 = React.useRef(0),
    ref7 = React.useRef(0),
    ref8 = React.useRef(0),
    ref9 = React.useRef(0),
    ref10 = React.useRef(false),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState({
      x: 0,
      y: 0,
    });
  React.useEffect(() => {
    if (!draggable) return;
    let handleAction = (arg1) => {
        if (arg1.pointerId !== ref.current) return;
        if (ref10.current) {
          (arg1.movementX !== 0 || arg1.movementY !== 0) && (ref5.current = true);
          ref4.current += arg1.movementX;
          ref6.current += arg1.movementX;
          ref7.current += arg1.movementY;
          let innerWidth = window.innerWidth,
            innerHeight2 = window.innerHeight;
          ref6.current = ((ref6.current % innerWidth) + innerWidth) % innerWidth;
          ref7.current = ((ref7.current % innerHeight2) + innerHeight2) % innerHeight2;
          setState2({
            x: ref6.current,
            y: ref7.current,
          });
        } else {
          if (!ref5.current) {
            let value7 = arg1.clientX - ref8.current,
              value8 = arg1.clientY - ref9.current;
            if (value7 * value7 + value8 * value8 <= 36) return;
            ref5.current = true;
            ref8.current = arg1.clientX;
          }
          ref4.current = arg1.clientX - ref8.current;
        }
        let value3 = arg1.shiftKey ? step * stepMultiplier : step,
          value4 = arg1.shiftKey ? stepDistance * stepMultiplier : stepDistance,
          value5 = Math.round(ref4.current / value4) * value3,
          value6 = arg1.shiftKey ? value3 : 0;
        if (onCommitDelta && value5 !== ref3.current) {
          let value7 = value5 - ref3.current;
          ref3.current = value5;
          onCommitDelta(value7, value6, result);
        }
        onCommitDelta == null &&
          ref2.current != null &&
          onCommit?.(String(HH(ref2.current, value5, value6)) + (suffix ?? ``), result);
      },
      handleAction2 = (arg1) => {
        arg1.pointerId === ref.current &&
          (result.end(),
          onDraggingChange?.(false),
          (ref.current = void 0),
          ref10.current &&
            ((ref10.current = false),
            (document.body.style.cursor = ``),
            document.exitPointerLock(),
            setState(false)),
          ref5.current || onClickWithoutDrag?.());
      };
    document.addEventListener(`pointermove`, handleAction);
    document.addEventListener(`pointerup`, handleAction2);
    document.addEventListener(`pointercancel`, handleAction2);
    return () => {
      document.removeEventListener(`pointermove`, handleAction);
      document.removeEventListener(`pointerup`, handleAction2);
      document.removeEventListener(`pointercancel`, handleAction2);
    };
  }, [
    draggable,
    step,
    onCommit,
    onCommitDelta,
    onDraggingChange,
    stepMultiplier,
    stepDistance,
    suffix,
    result,
    onClickWithoutDrag,
  ]);
  return (
    <jsxRuntime.Fragment>
      <button
        type="button"
        tabIndex={-1}
        onPointerDown={(event) => {
          draggable &&
            event.button === 0 &&
            (event.stopPropagation(),
            event.preventDefault(),
            document.activeElement instanceof HTMLElement && document.activeElement.blur(),
            (ref.current = event.pointerId),
            (ref4.current = 0),
            (ref5.current = false),
            (ref8.current = event.clientX),
            (ref9.current = event.clientY),
            (ref6.current = event.clientX),
            (ref7.current = event.clientY),
            (ref2.current = VH(value2) ?? null),
            (ref3.current = 0),
            event.pointerType === `mouse` && document.body.requestPointerLock != null
              ? ((ref10.current = true),
                (document.body.style.cursor = `none`),
                document.body.requestPointerLock(),
                setState(true),
                setState2({
                  x: event.clientX,
                  y: event.clientY,
                }))
              : ((ref10.current = false), event.currentTarget.setPointerCapture(event.pointerId)),
            onDraggingChange?.(true));
        }}
        className={classNames(
          `w-full h-full flex items-center justify-center select-none`,
          draggable ? `cursor-ew-resize touch-none` : `pointer-events-none`,
          className,
        )}
        data-slot="visual-adornment"
      >
        {children}
      </button>
      {state &&
        (0, Dh.createPortal)(
          <div
            className="fixed pointer-events-none z-[9999]"
            style={{
              left: state2.x + 1,
              top: state2.y + 1,
              transform: `translate(-50%, -50%)`,
            }}
          >
            <img
              className="select-none"
              src="data:image/svg+xml,%3csvg%20width='24'%20height='24'%20viewBox='0%200%2024%2024'%20fill='none'%20xmlns='http://www.w3.org/2000/svg'%3e%3cmask%20id='path-1-outside-1_19_316'%20maskUnits='userSpaceOnUse'%20x='1.75'%20y='6.46973'%20width='20'%20height='12'%20fill='black'%3e%3crect%20fill='white'%20x='1.75'%20y='6.46973'%20width='20'%20height='12'/%3e%3cpath%20d='M20.75%2012C20.75%2012.1989%2020.6709%2012.3896%2020.5303%2012.5303L16.5303%2016.5303L15.4697%2015.4697L18.1895%2012.75L5.81055%2012.75L8.53027%2015.4697L7.46973%2016.5303L3.46973%2012.5303C3.32908%2012.3896%203.25001%2012.1989%203.25%2012C3.25%2011.8011%203.32908%2011.6104%203.46973%2011.4697L7.46973%207.46973L8.53027%208.53027L5.81055%2011.25L18.1895%2011.25L15.4697%208.53027L16.5303%207.46973L20.5303%2011.4697C20.6709%2011.6104%2020.75%2011.8011%2020.75%2012Z'/%3e%3c/mask%3e%3cpath%20d='M20.75%2012C20.75%2012.1989%2020.6709%2012.3896%2020.5303%2012.5303L16.5303%2016.5303L15.4697%2015.4697L18.1895%2012.75L5.81055%2012.75L8.53027%2015.4697L7.46973%2016.5303L3.46973%2012.5303C3.32908%2012.3896%203.25001%2012.1989%203.25%2012C3.25%2011.8011%203.32908%2011.6104%203.46973%2011.4697L7.46973%207.46973L8.53027%208.53027L5.81055%2011.25L18.1895%2011.25L15.4697%208.53027L16.5303%207.46973L20.5303%2011.4697C20.6709%2011.6104%2020.75%2011.8011%2020.75%2012Z'%20fill='black'/%3e%3cpath%20d='M20.75%2012L21.75%2012L21.75%2012L20.75%2012ZM20.5303%2012.5303L21.2374%2013.2374L21.2374%2013.2374L20.5303%2012.5303ZM16.5303%2016.5303L15.8232%2017.2374C16.2137%2017.6279%2016.8469%2017.6279%2017.2374%2017.2374L16.5303%2016.5303ZM15.4697%2015.4697L14.7626%2014.7626C14.3721%2015.1531%2014.3721%2015.7863%2014.7626%2016.1768L15.4697%2015.4697ZM18.1895%2012.75L18.8966%2013.4571C19.1826%2013.1711%2019.2681%2012.741%2019.1133%2012.3673C18.9586%2011.9936%2018.5939%2011.75%2018.1895%2011.75L18.1895%2012.75ZM5.81055%2012.75L5.81055%2011.75C5.40608%2011.75%205.04145%2011.9936%204.88667%2012.3673C4.73189%2012.741%204.81744%2013.1711%205.10344%2013.4571L5.81055%2012.75ZM8.53027%2015.4697L9.23738%2016.1768C9.6279%2015.7863%209.6279%2015.1531%209.23738%2014.7626L8.53027%2015.4697ZM7.46973%2016.5303L6.76262%2017.2374C7.15314%2017.6279%207.78631%2017.6279%208.17683%2017.2374L7.46973%2016.5303ZM3.46973%2012.5303L2.76262%2013.2374L2.76262%2013.2374L3.46973%2012.5303ZM3.25%2012L2.25%2012L2.25%2012L3.25%2012ZM3.46973%2011.4697L2.76262%2010.7626L2.76261%2010.7626L3.46973%2011.4697ZM7.46973%207.46973L8.17683%206.76262C7.78631%206.37209%207.15314%206.37209%206.76262%206.76262L7.46973%207.46973ZM8.53027%208.53027L9.23738%209.23738C9.6279%208.84686%209.6279%208.21369%209.23738%207.82317L8.53027%208.53027ZM5.81055%2011.25L5.10344%2010.5429C4.81744%2010.8289%204.73189%2011.259%204.88667%2011.6327C5.04145%2012.0064%205.40608%2012.25%205.81055%2012.25L5.81055%2011.25ZM18.1895%2011.25L18.1895%2012.25C18.5939%2012.25%2018.9586%2012.0064%2019.1133%2011.6327C19.2681%2011.259%2019.1826%2010.8289%2018.8966%2010.5429L18.1895%2011.25ZM15.4697%208.53027L14.7626%207.82317C14.3721%208.21369%2014.3721%208.84686%2014.7626%209.23738L15.4697%208.53027ZM16.5303%207.46973L17.2374%206.76262C16.8469%206.3721%2016.2137%206.3721%2015.8232%206.76262L16.5303%207.46973ZM20.5303%2011.4697L21.2374%2010.7626L21.2374%2010.7626L20.5303%2011.4697ZM20.75%2012L19.75%2012C19.75%2011.9334%2019.7765%2011.8699%2019.8232%2011.8232L20.5303%2012.5303L21.2374%2013.2374C21.5654%2012.9094%2021.75%2012.4644%2021.75%2012L20.75%2012ZM20.5303%2012.5303L19.8232%2011.8232L15.8232%2015.8232L16.5303%2016.5303L17.2374%2017.2374L21.2374%2013.2374L20.5303%2012.5303ZM16.5303%2016.5303L17.2374%2015.8232L16.1768%2014.7626L15.4697%2015.4697L14.7626%2016.1768L15.8232%2017.2374L16.5303%2016.5303ZM15.4697%2015.4697L16.1768%2016.1768L18.8966%2013.4571L18.1895%2012.75L17.4823%2012.0429L14.7626%2014.7626L15.4697%2015.4697ZM18.1895%2012.75L18.1895%2011.75L5.81055%2011.75L5.81055%2012.75L5.81055%2013.75L18.1895%2013.75L18.1895%2012.75ZM5.81055%2012.75L5.10344%2013.4571L7.82317%2016.1768L8.53027%2015.4697L9.23738%2014.7626L6.51765%2012.0429L5.81055%2012.75ZM8.53027%2015.4697L7.82317%2014.7626L6.76262%2015.8232L7.46973%2016.5303L8.17683%2017.2374L9.23738%2016.1768L8.53027%2015.4697ZM7.46973%2016.5303L8.17683%2015.8232L4.17683%2011.8232L3.46973%2012.5303L2.76262%2013.2374L6.76262%2017.2374L7.46973%2016.5303ZM3.46973%2012.5303L4.17683%2011.8232C4.22354%2011.8699%204.25%2011.9334%204.25%2012L3.25%2012L2.25%2012C2.25001%2012.4644%202.43462%2012.9094%202.76262%2013.2374L3.46973%2012.5303ZM3.25%2012L4.25%2012C4.25%2012.0666%204.22352%2012.1301%204.17685%2012.1768L3.46973%2011.4697L2.76261%2010.7626C2.43464%2011.0906%202.25%2011.5356%202.25%2012L3.25%2012ZM3.46973%2011.4697L4.17683%2012.1768L8.17683%208.17683L7.46973%207.46973L6.76262%206.76262L2.76262%2010.7626L3.46973%2011.4697ZM7.46973%207.46973L6.76262%208.17683L7.82317%209.23738L8.53027%208.53027L9.23738%207.82317L8.17683%206.76262L7.46973%207.46973ZM8.53027%208.53027L7.82317%207.82317L5.10344%2010.5429L5.81055%2011.25L6.51765%2011.9571L9.23738%209.23738L8.53027%208.53027ZM5.81055%2011.25L5.81055%2012.25L18.1895%2012.25L18.1895%2011.25L18.1895%2010.25L5.81055%2010.25L5.81055%2011.25ZM18.1895%2011.25L18.8966%2010.5429L16.1768%207.82317L15.4697%208.53027L14.7626%209.23738L17.4823%2011.9571L18.1895%2011.25ZM15.4697%208.53027L16.1768%209.23738L17.2374%208.17683L16.5303%207.46973L15.8232%206.76262L14.7626%207.82317L15.4697%208.53027ZM16.5303%207.46973L15.8232%208.17683L19.8232%2012.1768L20.5303%2011.4697L21.2374%2010.7626L17.2374%206.76262L16.5303%207.46973ZM20.5303%2011.4697L19.8232%2012.1768C19.7765%2012.1301%2019.75%2012.0666%2019.75%2012L20.75%2012L21.75%2012C21.75%2011.5356%2021.5654%2011.0906%2021.2374%2010.7626L20.5303%2011.4697Z'%20fill='white'%20mask='url(%23path-1-outside-1_19_316)'/%3e%3c/svg%3e"
              alt=""
              width={24}
              height={24}
            />
          </div>,
          document.body,
        )}
    </jsxRuntime.Fragment>
  );
}

function PropertyInput(value) {
  let {
      icon,
      letter,
      isSwatch,
      swatchColor,
      onSwatchCommit,
      swatchShowAlpha,
      iconPosition = `left`,
      iconClassName,
      wrapperClassName,
      variables,
      theme,
      value: value2,
      onCommit,
      onCommitDelta,
      onSubmit,
      step = 1,
      stepMultiplier = 10,
      stepDistance = 2,
      suffix,
      multiline = false,
      inputRef,
      draggable = true,
      displayVariableName,
      transparent,
      readOnly,
      onMouseDown,
      placeholder,
    } = value,
    intl = useIntl(),
    sceneManager = useSceneManager(),
    result = KH(),
    value3 =
      value2 === rw
        ? intl.formatMessage({
            id: `properties.input.mixed`,
            defaultMessage: `Mixed`,
          })
        : typeof value2 == `string` || typeof value2 == `number`
          ? value2
          : value2 instanceof bT
            ? void 0
            : value2.resolved,
    value4 =
      value2 instanceof bT
        ? value2
        : typeof value2 == `object` && value2.value instanceof bT
          ? value2.value
          : void 0,
    value5;
  typeof value3 == `number`
    ? ((value5 = String(Number(value3.toFixed(2)))), suffix && (value5 += suffix))
    : (value5 = value3 == null ? `` : String(value3));
  let ref = React.useRef(false),
    ref2 = React.useRef(false),
    [state, setState] = React.useState(value5),
    [state2, setState2] = React.useState(value5);
  state2 !== value5 && (setState2(value5), setState(value5));
  let result2 = KI(),
    [state3, setState3] = React.useState(false),
    callback = React.useCallback(() => setState3(true), []),
    callback2 = React.useCallback(() => setState3(false), []),
    [state4, setState4] = React.useState(false),
    [state5, setState5] = React.useState(false),
    ref3 = React.useRef(null),
    callback3 = React.useCallback(
      (arg1) => {
        ref3.current = arg1;
        typeof inputRef == `function` ? inputRef(arg1) : inputRef != null && (inputRef.current = arg1);
      },
      [inputRef],
    ),
    value6 = isSwatch ? (
      <ColorSwatch color={swatchColor ?? rw} className="w-4 h-4 rounded-[4px]" />
    ) : null,
    value7 =
      letter && !icon && !value6 ? (
        <span className="w-4 h-4 flex items-center justify-center font-medium select-none">
          {letter.slice(0, 1)}
        </span>
      ) : null,
    value8 = value6 || value7 || icon,
    value9 = !!value8,
    result3 = (
      <div
        className={classNames(
          `absolute inset-y-0 w-6 flex items-center justify-center text-xxs text-muted-foreground [&_svg:not([class*='size-'])]:size-3`,
          iconPosition === `left` ? `left-0` : `right-0`,
        )}
      >
        {isSwatch ? (
          readOnly ? (
            value8
          ) : (
            <VisualInput
              value={swatchColor ?? rw}
              onCommit={onSwatchCommit}
              showAlpha={swatchShowAlpha}
              className={iconClassName}
            >
              {value8}
            </VisualInput>
          )
        ) : draggable ? (
          <NumericInput
            value={state}
            onCommit={onCommit}
            onCommitDelta={onCommitDelta}
            onDraggingChange={setState5}
            onClickWithoutDrag={() => {
              let value12 = ref3.current;
              value12 != null && (value12.focus(), value12.select());
            }}
            suffix={suffix}
            step={step}
            stepMultiplier={stepMultiplier}
            stepDistance={stepDistance}
            draggable={value.allowArrowKeysChange === true && !value.disabled && !readOnly}
            className={iconClassName}
          >
            {value8}
          </NumericInput>
        ) : (
          value8
        )}
      </div>
    ),
    ref4 = React.useRef(null),
    value10 = !readOnly && variables != null && result2.has(variables),
    value11 =
      value10 && (state3 || state4 || value4 != null) ? (
        <VariablePicker
          variables={variables}
          theme={theme}
          selectedVariable={value4}
          onCommit={(event) => {
            FI(sceneManager, (arg1) => onCommit?.(event, arg1));
          }}
          onOpenChange={setState4}
          className={classNames(
            `absolute inset-y-0 w-5 flex items-center justify-center`,
            iconPosition === `left` ? `right-0` : `left-0`,
          )}
          anchorRef={ref4}
        >
          <VariableMarker bound={value4 != null} highlighted={state3 || state4} />
        </VariablePicker>
      ) : null,
    handleChange = (arg1) => {
      setState(arg1.target.value);
    },
    handleBlur = (arg1) => {
      let value12 = ref2.current;
      ref2.current = false;
      !value12 && arg1.target.value !== value5 && onCommit?.(arg1.target.value, result);
      setState(value5);
      result.end();
      ref.current = false;
    },
    handleMouseDown = (arg1) => {
      ref.current = document.activeElement !== arg1.currentTarget;
      onMouseDown?.();
    },
    handleClick = (arg1) => {
      ref.current &&
        arg1.currentTarget.selectionStart === arg1.currentTarget.selectionEnd &&
        arg1.currentTarget.select();
    },
    handleKeyDown = (arg1) => {
      arg1.key === `Escape` &&
        (arg1.preventDefault(),
        arg1.stopPropagation(),
        (ref2.current = true),
        arg1.currentTarget.blur());
      let value12 = multiline && arg1.shiftKey;
      if (
        (arg1.key === `Enter` &&
          !value12 &&
          (arg1.preventDefault(), arg1.stopPropagation(), arg1.currentTarget.blur(), onSubmit?.()),
        value.allowArrowKeysChange && (arg1.key === `ArrowUp` || arg1.key === `ArrowDown`))
      ) {
        arg1.preventDefault();
        let value13 = (arg1.key === `ArrowUp` ? 1 : -1) * step * (arg1.shiftKey ? stepMultiplier : 1);
        if (onCommitDelta) onCommitDelta(value13, 0, result);
        else {
          let result5 = VH(state);
          result5 !== void 0 && onCommit?.(String(HH(result5, value13, 0)) + (suffix ?? ``), result);
        }
      }
    },
    text = `bg-control`;
  transparent ? (text = `bg-transparent`) : state5 && (text = `bg-control-hover`);
  let result4 = classNames(
    `tabular-nums`,
    `placeholder:text-muted-foreground flex w-full min-w-0 items-center h-6 text-xxs rounded-sm outline-none disabled:pointer-events-none disabled:cursor-not-allowed disabled:opacity-50`,
    `focus-visible:focus-ring`,
    `aria-invalid:ring-destructive/20 dark:aria-invalid:ring-destructive/40 aria-invalid:border-destructive`,
    `px-2`,
    multiline && `resize-none`,
    text,
    value9 && (iconPosition === `left` ? `pl-6` : `pr-6`),
    value10 && (iconPosition === `left` ? `pr-5` : `pl-5`),
    value.className,
  );
  return (
    <div
      ref={ref4}
      className={classNames(`relative`, wrapperClassName)}
      onMouseEnter={callback}
      onMouseLeave={callback2}
    >
      {value9 ? result3 : null}
      {(displayVariableName || value2 instanceof bT) && value4 ? (
        <div className={result4} onMouseDown={onMouseDown}>
          <span className="whitespace-nowrap overflow-hidden text-ellipsis">{value4.name}</span>
        </div>
      ) : readOnly ? (
        <div className={result4} onMouseDown={onMouseDown}>
          <span className="whitespace-nowrap overflow-hidden text-ellipsis">{value5}</span>
        </div>
      ) : multiline ? (
        <textarea
          ref={callback3}
          placeholder={placeholder}
          value={state}
          onChange={handleChange}
          onBlur={handleBlur}
          onClick={handleClick}
          onPointerDown={(event) => event.stopPropagation()}
          onMouseDown={handleMouseDown}
          onKeyDown={handleKeyDown}
          data-slot="input"
          className={result4}
          disabled={value.disabled}
        />
      ) : (
        <input
          ref={callback3}
          type="text"
          placeholder={placeholder}
          value={state}
          onChange={handleChange}
          onBlur={handleBlur}
          onClick={handleClick}
          onPointerDown={(event) => event.stopPropagation()}
          onMouseDown={handleMouseDown}
          onKeyDown={handleKeyDown}
          data-slot="input"
          className={result4}
          disabled={value.disabled}
        />
      )}
      {value11}
    </div>
  );
}

function VisibilityControl({ value, resolved, onCommit, size, active }) {
  let sceneManager = useSceneManager(),
    intl = useIntl(),
    value2 = value instanceof bT ? value : void 0;
  return (
    <VariableValue value={value} onPick={onCommit}>
      <AlignmentButton
        icon={resolved ? EyeIcon : EyeOffIcon}
        size={size}
        active={active}
        tooltip={
          resolved
            ? intl.formatMessage({
                id: `properties.visibility.hide`,
                defaultMessage: `Hide`,
              })
            : intl.formatMessage({
                id: `properties.visibility.show`,
                defaultMessage: `Show`,
              })
        }
        className={classNames(value2 && `text-purple`)}
        onMouseDown={(event) => {
          event.stopPropagation();
        }}
        onClick={(event) => {
          event.stopPropagation();
          FI(sceneManager, (arg1) => onCommit(!resolved, arg1));
        }}
      />
    </VariableValue>
  );
}

var GTn = (arg1, arg2, arg3) => {
  let value, value2;
  if (arg3 === z6.Vertical) {
    switch (arg1) {
      case V6.Start:
        value = `top`;
        break;
      case V6.Center:
        value = `middle`;
        break;
      case V6.End:
        value = `bottom`;
        break;
      default:
        value = `top`;
    }
    switch (arg2) {
      case H6.Start:
        value2 = `left`;
        break;
      case H6.Center:
        value2 = `center`;
        break;
      case H6.End:
        value2 = `right`;
        break;
      default:
        value2 = `left`;
    }
  } else {
    switch (arg1) {
      case V6.Start:
        value2 = `left`;
        break;
      case V6.Center:
        value2 = `center`;
        break;
      case V6.End:
        value2 = `right`;
        break;
      default:
        value2 = `left`;
    }
    switch (arg2) {
      case H6.Start:
        value = `top`;
        break;
      case H6.Center:
        value = `middle`;
        break;
      case H6.End:
        value = `bottom`;
        break;
      default:
        value = `top`;
    }
  }
  return `${value}-${value2}`;
};
var KTn = (arg1, arg2) => {
  let [value, value2] = arg1.split(`-`),
    value3,
    value4;
  if (arg2 === z6.Horizontal) {
    switch (value2) {
      case `left`:
        value3 = V6.Start;
        break;
      case `center`:
        value3 = V6.Center;
        break;
      case `right`:
        value3 = V6.End;
    }
    switch (value) {
      case `top`:
        value4 = H6.Start;
        break;
      case `middle`:
        value4 = H6.Center;
        break;
      case `bottom`:
        value4 = H6.End;
    }
  } else if (arg2 === z6.Vertical) {
    switch (value) {
      case `top`:
        value3 = V6.Start;
        break;
      case `middle`:
        value3 = V6.Center;
        break;
      case `bottom`:
        value3 = V6.End;
    }
    switch (value2) {
      case `left`:
        value4 = H6.Start;
        break;
      case `center`:
        value4 = H6.Center;
        break;
      case `right`:
        value4 = H6.End;
    }
  } else {
    switch (value2) {
      case `left`:
        value3 = V6.Start;
        break;
      case `center`:
        value3 = V6.Center;
        break;
      case `right`:
        value3 = V6.End;
    }
    switch (value) {
      case `top`:
        value4 = H6.Start;
        break;
      case `middle`:
        value4 = H6.Center;
        break;
      case `bottom`:
        value4 = H6.End;
    }
  }
  return {
    justifyContent: value3,
    alignItems: value4,
  };
};
function qTn(arg1) {
  switch (arg1) {
    case `top-left`:
      return cw.TopLeft;
    case `top-center`:
      return cw.TopCenter;
    case `top-right`:
      return cw.TopRight;
    case `middle-left`:
      return cw.MiddleLeft;
    case `middle-center`:
      return cw.MiddleCenter;
    case `middle-right`:
      return cw.MiddleRight;
    case `bottom-left`:
      return cw.BottomLeft;
    case `bottom-center`:
      return cw.BottomCenter;
    case `bottom-right`:
      return cw.BottomRight;
    default:
      throw Error(`Unknown alignment position: ${arg1}`);
  }
}

function JTn(arg1) {
  switch (arg1) {
    case cw.TopLeft:
      return `top-left`;
    case cw.TopCenter:
      return `top-center`;
    case cw.TopRight:
      return `top-right`;
    case cw.MiddleLeft:
      return `middle-left`;
    case cw.MiddleCenter:
      return `middle-center`;
    case cw.MiddleRight:
      return `middle-right`;
    case cw.BottomLeft:
      return `bottom-left`;
    case cw.BottomCenter:
      return `bottom-center`;
    case cw.BottomRight:
      return `bottom-right`;
    default:
      throw Error(`Unknown scale anchor: ${arg1}`);
  }
}

function YTn(arg1, arg2) {
  let result = q.Typeface.MakeFromData(arg1);
  if (!result) return;
  let familyName = result.getFamilyName(),
    result2 = result.fontStyle(),
    variationDesignParameters = result.getVariationDesignParameters();
  result.delete();
  return {
    name: familyName,
    styles: [
      {
        url: arg2,
        weight: result2.weight,
        italic: result2.slant === q.FontSlant.Italic,
        axes: variationDesignParameters
          .filter((item) => !item.isHidden)
          .map((item) => ({
            tag: String.fromCharCode(
              (item.tag >> 24) & 255,
              (item.tag >> 16) & 255,
              (item.tag >> 8) & 255,
              item.tag & 255,
            ),
            start: item.min,
            end: item.max,
          })),
      },
    ],
  };
}

var XTn = [100, 200, 300, 400, 500, 600, 700, 800, 900, 950];
var fU = defineMessages({
  thin: {
    id: `properties.fontWeight.thin`,
    defaultMessage: `Thin`,
  },
  extraLight: {
    id: `properties.fontWeight.extraLight`,
    defaultMessage: `Extra Light`,
  },
  light: {
    id: `properties.fontWeight.light`,
    defaultMessage: `Light`,
  },
  regular: {
    id: `properties.fontWeight.regular`,
    defaultMessage: `Regular`,
  },
  medium: {
    id: `properties.fontWeight.medium`,
    defaultMessage: `Medium`,
  },
  semiBold: {
    id: `properties.fontWeight.semiBold`,
    defaultMessage: `Semi Bold`,
  },
  bold: {
    id: `properties.fontWeight.bold`,
    defaultMessage: `Bold`,
  },
  extraBold: {
    id: `properties.fontWeight.extraBold`,
    defaultMessage: `Extra Bold`,
  },
  black: {
    id: `properties.fontWeight.black`,
    defaultMessage: `Black`,
  },
  heavy: {
    id: `properties.fontWeight.heavy`,
    defaultMessage: `Heavy`,
  },
});
var pU = defineMessages({
  thin: {
    id: `properties.fontWeight.thinItalic`,
    defaultMessage: `Thin Italic`,
  },
  extraLight: {
    id: `properties.fontWeight.extraLightItalic`,
    defaultMessage: `Extra Light Italic`,
  },
  light: {
    id: `properties.fontWeight.lightItalic`,
    defaultMessage: `Light Italic`,
  },
  regular: {
    id: `properties.fontWeight.regularItalic`,
    defaultMessage: `Italic`,
  },
  medium: {
    id: `properties.fontWeight.mediumItalic`,
    defaultMessage: `Medium Italic`,
  },
  semiBold: {
    id: `properties.fontWeight.semiBoldItalic`,
    defaultMessage: `Semi Bold Italic`,
  },
  bold: {
    id: `properties.fontWeight.boldItalic`,
    defaultMessage: `Bold Italic`,
  },
  extraBold: {
    id: `properties.fontWeight.extraBoldItalic`,
    defaultMessage: `Extra Bold Italic`,
  },
  black: {
    id: `properties.fontWeight.blackItalic`,
    defaultMessage: `Black Italic`,
  },
  heavy: {
    id: `properties.fontWeight.heavyItalic`,
    defaultMessage: `Heavy Italic`,
  },
});
var ZTn = {
  normal: {
    100: fU.thin,
    200: fU.extraLight,
    300: fU.light,
    400: fU.regular,
    500: fU.medium,
    600: fU.semiBold,
    700: fU.bold,
    800: fU.extraBold,
    900: fU.black,
    950: fU.heavy,
  },
  italic: {
    100: pU.thin,
    200: pU.extraLight,
    300: pU.light,
    400: pU.regular,
    500: pU.medium,
    600: pU.semiBold,
    700: pU.bold,
    800: pU.extraBold,
    900: pU.black,
    950: pU.heavy,
  },
};
var QTn = defineMessages({
  wght: {
    id: `properties.fontAxis.weight`,
    defaultMessage: `Weight`,
  },
  wdth: {
    id: `properties.fontAxis.width`,
    defaultMessage: `Width`,
  },
  opsz: {
    id: `properties.fontAxis.opticalSize`,
    defaultMessage: `Optical Size`,
  },
  slnt: {
    id: `properties.fontAxis.slant`,
    defaultMessage: `Slant`,
  },
  ital: {
    id: `properties.fontAxis.italic`,
    defaultMessage: `Italic`,
  },
  GRAD: {
    id: `properties.fontAxis.grade`,
    defaultMessage: `Grade`,
  },
  XTRA: {
    id: `properties.fontAxis.xTransparent`,
    defaultMessage: `X Transparent`,
  },
  YOPQ: {
    id: `properties.fontAxis.yOpaque`,
    defaultMessage: `Y Opaque`,
  },
  XOPQ: {
    id: `properties.fontAxis.xOpaque`,
    defaultMessage: `X Opaque`,
  },
  YTLC: {
    id: `properties.fontAxis.yTransparentLowercase`,
    defaultMessage: `Y Transparent LC`,
  },
  YTUC: {
    id: `properties.fontAxis.yTransparentUppercase`,
    defaultMessage: `Y Transparent UC`,
  },
  YTAS: {
    id: `properties.fontAxis.yTransparentAscender`,
    defaultMessage: `Y Transparent Asc`,
  },
  YTDE: {
    id: `properties.fontAxis.yTransparentDescender`,
    defaultMessage: `Y Transparent Desc`,
  },
  YTFI: {
    id: `properties.fontAxis.yTransparentFigure`,
    defaultMessage: `Y Transparent Fig`,
  },
  FILL: {
    id: `properties.fontAxis.fill`,
    defaultMessage: `Fill`,
  },
  SOFT: {
    id: `properties.fontAxis.softness`,
    defaultMessage: `Softness`,
  },
  WONK: {
    id: `properties.fontAxis.wonky`,
    defaultMessage: `Wonky`,
  },
  CASL: {
    id: `properties.fontAxis.casual`,
    defaultMessage: `Casual`,
  },
  CRSV: {
    id: `properties.fontAxis.cursive`,
    defaultMessage: `Cursive`,
  },
  MONO: {
    id: `properties.fontAxis.monospace`,
    defaultMessage: `Monospace`,
  },
});
function $Tn(arg1, arg2) {
  let value = QTn[arg2];
  return value == null ? arg2 : arg1.formatMessage(value);
}

function eEn(arg1) {
  return arg1 === `normal` ? 400 : arg1 === `bold` ? 700 : Number(arg1);
}

function mU(arg1, arg2, arg3) {
  let value = ZTn[arg3]?.[eEn(arg2)];
  return value == null ? `${arg2}` : arg1.formatMessage(value);
}

var hU = (function (arg1) {
  arg1[(arg1.Dual = 0)] = `Dual`;
  arg1[(arg1.Quad = 1)] = `Quad`;
  return arg1;
})({});
var tEn = (function (arg1) {
  arg1[(arg1.Percent = 0)] = `Percent`;
  arg1[(arg1.Pixels = 1)] = `Pixels`;
  return arg1;
})({});
var nEn = (function (arg1) {
  arg1[(arg1.Add = 0)] = `Add`;
  arg1[(arg1.Remove = 1)] = `Remove`;
  arg1[(arg1.Insert = 2)] = `Insert`;
  return arg1;
})({});
var rEn = definePropertySelector({
  dependencies: {
    self: [J.name],
  },
  read(arg1) {
    return arg1.properties.name ?? ``;
  },
  equal: xU,
  write(arg1, arg2, arg3) {
    arg1.update(arg2, {
      name: arg3,
    });
  },
});
var iEn = definePropertySelector({
  read(arg1) {
    return arg1.type;
  },
  equal: xU,
});
var aEn = definePropertySelector({
  read(arg1) {
    return zx(arg1.type);
  },
  equal: xU,
});
var oEn = definePropertySelector({
  dependencies: {
    self: [`reusable`, `prototype`],
    anyNode: [J.layoutMode, J.fills],
  },
  read(arg1) {
    return jdn(arg1);
  },
  equal: xU,
});
var sEn = definePropertySelector({
  nodeTypes: [`browser`],
  read(arg1) {
    return arg1;
  },
  equal: xU,
});
var cEn = definePropertySelector({
  nodeTypes: [`browser`],
  dependencies: {
    self: [`browserPick`],
  },
  read(arg1) {
    return arg1.pick;
  },
  equal: xU,
});
var lEn = definePropertySelector({
  dependencies: {
    self: [J.fills, J.strokeFills, `deferredGenerationPick`],
  },
  read(arg1, arg2) {
    return {
      urls: arg2.generations.readableUrlsFor(arg1),
      shownUrl: arg2.generations.shownUrlFor(arg1),
    };
  },
  equal(arg1, arg2) {
    return (
      arg1.shownUrl === arg2.shownUrl &&
      arg1.urls.length === arg2.urls.length &&
      arg1.urls.every((item, index) => item === arg2.urls[index])
    );
  },
});
var uEn = definePropertySelector({
  dependencies: {
    anyNode: [J.theme, `parent`],
  },
  read(arg1) {
    return arg1.properties.effectiveTheme;
  },
  equal: Z8t,
});
var dEn = definePropertySelector({
  dependencies: {
    self: [`parent`],
    anyNode: [`bounds`],
  },
  read(arg1) {
    let left = arg1.getWorldBounds().left,
      parent = arg1.parent;
    parent != null && (left -= parent.getWorldBounds().left);
    return left;
  },
  equal: tDn,
  write(arg1, arg2, arg3) {
    let value = arg3,
      parent = arg2.parent;
    parent != null && !parent.isPage && (value += parent.getWorldBounds().left);
    nDn(arg1, arg2, value - arg2.getWorldBounds().left, 0);
  },
});
var fEn = definePropertySelector({
  dependencies: {
    self: [`parent`],
    anyNode: [`bounds`],
  },
  read(arg1) {
    let top = arg1.getWorldBounds().top,
      parent = arg1.parent;
    parent != null && (top -= parent.getWorldBounds().top);
    return top;
  },
  equal: tDn,
  write(arg1, arg2, arg3) {
    let value = arg3,
      parent = arg2.parent;
    parent != null && !parent.isPage && (value += parent.getWorldBounds().top);
    nDn(arg1, arg2, 0, value - arg2.getWorldBounds().top);
  },
});
var pEn = definePropertySelector({
  dependencies: {
    self: [`parent`],
    anyNode: [`bounds`],
  },
  read(arg1) {
    let worldMatrix = arg1.getWorldMatrix();
    return Math.atan2(worldMatrix.b, worldMatrix.a);
  },
  equal(arg1, arg2) {
    return f3(arg1, arg2, 1e-4);
  },
  write(arg1, arg2, arg3) {
    let parentSpaceBounds = arg2.getParentSpaceBounds(),
      centerX = parentSpaceBounds.centerX,
      centerY = parentSpaceBounds.centerY,
      worldMatrix = arg2.getWorldMatrix(),
      result = KBe(Math.atan2(worldMatrix.b, worldMatrix.a), arg3);
    arg1.update(arg2, {
      rotation: WBe(arg2.properties.resolved.rotation + result),
    });
    let parentSpaceBounds2 = arg2.getParentSpaceBounds();
    arg1.update(arg2, {
      x: arg2.properties.resolved.x + (centerX - parentSpaceBounds2.centerX),
      y: arg2.properties.resolved.y + (centerY - parentSpaceBounds2.centerY),
    });
  },
});
var mEn = definePropertySelector({
  dependencies: {
    self: [`parent`],
    anyNode: [J.layoutMode],
  },
  read(arg1) {
    return arg1.parent?.hasLayout() === true;
  },
  equal: xU,
});
var hEn = definePropertySelector({
  dependencies: {
    anyNode: [`bounds`],
  },
  read(arg1) {
    return arg1.localBounds().width;
  },
  equal: f3,
  write(arg1, arg2, arg3) {
    h5(arg1, arg2, !f3(arg2.localBounds().width, arg3), false);
    arg1.update(arg2, {
      width: arg3,
    });
  },
});
var gEn = definePropertySelector({
  dependencies: {
    anyNode: [`bounds`],
  },
  read(arg1) {
    return arg1.localBounds().height;
  },
  equal: f3,
  write(arg1, arg2, arg3) {
    h5(arg1, arg2, false, !f3(arg2.localBounds().height, arg3));
    arg1.update(arg2, {
      height: arg3,
    });
  },
});
var _En = definePropertySelector({
  dependencies: {
    self: [J.horizontalSizing],
  },
  read(arg1) {
    return arg1.properties.resolved.horizontalSizing ?? B6.Fixed;
  },
  equal: xU,
  write(arg1, arg2, arg3) {
    arg1.update(arg2, {
      horizontalSizing: arg3,
    });
    rDn(arg1, arg2, true, false);
  },
});
var vEn = definePropertySelector({
  dependencies: {
    self: [J.verticalSizing],
  },
  read(arg1) {
    return arg1.properties.resolved.verticalSizing ?? B6.Fixed;
  },
  equal: xU,
  write(arg1, arg2, arg3) {
    arg1.update(arg2, {
      verticalSizing: arg3,
    });
    rDn(arg1, arg2, false, true);
  },
});
var yEn = definePropertySelector({
  dependencies: {
    self: [J.textGrowth],
  },
  read(arg1) {
    return arg1.properties.resolved.textGrowth;
  },
  equal: xU,
  write(arg1, arg2, arg3) {
    let result = arg2.localBounds();
    switch (
      (arg1.update(arg2, {
        width: result.width,
        height: result.height,
        textGrowth: arg3,
      }),
      arg3)
    ) {
      case `auto`:
        arg1.update(arg2, {
          horizontalSizing: B6.FitContent,
          verticalSizing: B6.FitContent,
        });
        break;
      case `fixed-width`:
        arg1.update(arg2, {
          verticalSizing: B6.FitContent,
        });
        break;
      case `fixed-width-height`:
        break;
      default:
        throw Error(`Unhandled text growth: ${arg3}`);
    }
  },
});
var bEn = definePropertySelector({
  dependencies: {
    self: [J.layoutMode, J.layoutJustifyContent, J.layoutAlignItems],
  },
  read(arg1) {
    return GTn(
      arg1.properties.resolved.layoutJustifyContent,
      arg1.properties.resolved.layoutAlignItems,
      arg1.properties.resolved.layoutMode,
    );
  },
  equal: xU,
  write(arg1, arg2, arg3) {
    let layoutJustifyContent = arg2.properties.resolved.layoutJustifyContent,
      { justifyContent, alignItems } = KTn(arg3, arg2.properties.resolved.layoutMode);
    layoutJustifyContent === V6.SpaceBetween || layoutJustifyContent === V6.SpaceAround
      ? arg1.update(arg2, {
          layoutAlignItems: alignItems,
        })
      : arg1.update(arg2, {
          layoutJustifyContent: justifyContent,
          layoutAlignItems: alignItems,
        });
  },
});
var xEn = definePropertySelector({
  dependencies: {
    self: [J.layoutPadding],
  },
  read(arg1) {
    let layoutPadding = arg1.properties.layoutPadding,
      number = 0;
    Array.isArray(layoutPadding) && layoutPadding.length === 4 && (number = 1);
    return number;
  },
  equal: xU,
  write(arg1, arg2, arg3) {
    let value = arg2.properties.layoutPadding ?? 0,
      value2,
      value3,
      value4,
      value5;
    switch (
      (Array.isArray(value)
        ? value.length === 2
          ? ((value2 = value[0]), (value3 = value[1]), (value4 = value[0]), (value5 = value[1]))
          : ((value2 = value[0]), (value3 = value[1]), (value4 = value[2]), (value5 = value[3]))
        : ((value2 = value), (value3 = value), (value4 = value), (value5 = value)),
      arg3)
    ) {
      case 0:
        arg1.update(arg2, {
          layoutPadding: [value2, value3],
        });
        break;
      case 1:
        arg1.update(arg2, {
          layoutPadding: [value2, value3, value4, value5],
        });
        break;
      default:
        throw Error(`Unhandled padding mode: ${arg3}`);
    }
  },
});
var SEn = CU(0);
var CEn = CU(1);
var wEn = CU(2);
var TEn = CU(3);
var EEn = CU(4);
var DEn = CU(5);
var OEn = iDn(J.cornerRadius);
var kEn = wU(J.cornerRadius, 0);
var AEn = wU(J.cornerRadius, 1);
var jEn = wU(J.cornerRadius, 2);
var MEn = wU(J.cornerRadius, 3);
var gU = definePropertySelector({
  dependencies: {
    self: [J.fills],
  },
  read(arg1) {
    return {
      value: arg1.properties.fills ?? bU,
      resolved: arg1.properties.resolved.fills ?? bU,
    };
  },
  equal: xT,
  write(arg1, arg2, arg3) {
    arg1.update(arg2, {
      fills: arg3,
    });
  },
});
var _U = definePropertySelector({
  dependencies: {
    self: [J.effects],
  },
  read(arg1) {
    return {
      value: arg1.properties.effects ?? bU,
      resolved: arg1.properties.resolved.effects ?? bU,
    };
  },
  equal: xT,
  write(arg1, arg2, arg3) {
    arg1.update(arg2, {
      effects: arg3,
    });
  },
});
var NEn = definePropertySelector({
  dependencies: {
    self: [J.strokeFills],
  },
  read(arg1) {
    return {
      value: arg1.properties.strokeFills ?? bU,
      resolved: arg1.properties.resolved.strokeFills ?? bU,
    };
  },
  equal: xT,
  write(arg1, arg2, arg3) {
    let options = {
      strokeFills: arg3,
    };
    (arg2.properties.resolved.strokeFills == null ||
      arg2.properties.resolved.strokeFills.length === 0) &&
      ((options.lineCap = K6.Butt),
      (options.lineJoin = G6.Miter),
      (options.lineDash = void 0),
      (options.strokeWidth = [1, 1, 1, 1]),
      (options.strokeAlignment = W6.Inside));
    arg1.update(arg2, options);
  },
});
var PEn = definePropertySelector({
  dependencies: {
    self: [J.strokeWidth],
  },
  read(arg1) {
    let value = arg1.properties.strokeWidth ?? yU,
      value2 = arg1.properties.resolved.strokeWidth ?? yU;
    return zx(arg1.type) && (value[0] !== value[1] || value[0] !== value[2] || value[0] !== value[3])
      ? rw
      : {
          value: value[0],
          resolved: value2[0],
        };
  },
  equal: SU,
  write(arg1, arg2, arg3) {
    if (arg3 === iw) {
      let value = arg2.properties.resolved.strokeWidth ?? yU;
      arg1.update(arg2, {
        strokeWidth: [value[0], value[1], value[2], value[3]],
      });
    } else
      arg1.update(arg2, {
        strokeWidth: [arg3, arg3, arg3, arg3],
      });
  },
  adjust(arg1, arg2, arg3) {
    let value = arg2.properties.resolved.strokeWidth ?? yU;
    arg1.update(arg2, {
      strokeWidth: [
        arg3({
          value: value[0],
          resolved: value[0],
        }),
        arg3({
          value: value[1],
          resolved: value[1],
        }),
        arg3({
          value: value[2],
          resolved: value[2],
        }),
        arg3({
          value: value[3],
          resolved: value[3],
        }),
      ],
    });
  },
});
var vU = (function (arg1) {
  arg1[(arg1.Solid = 0)] = `Solid`;
  arg1[(arg1.Dashed = 1)] = `Dashed`;
  arg1[(arg1.Custom = 2)] = `Custom`;
  return arg1;
})({});
var FEn = definePropertySelector({
  dependencies: {
    self: [J.lineDash],
  },
  read(arg1) {
    return aDn(arg1.properties.resolved.lineDash);
  },
  equal: (arg1, arg2) => arg1 === arg2,
  write(arg1, arg2, arg3) {
    if (aDn(arg2.properties.resolved.lineDash) === arg3) return;
    let strokeWidth = arg2.properties.resolved.strokeWidth,
      number = 1;
    switch (
      (strokeWidth != null &&
        (number = Math.max(1, strokeWidth[0], strokeWidth[1], strokeWidth[2], strokeWidth[3])),
      arg3)
    ) {
      case 0:
        arg1.update(arg2, {
          lineDash: void 0,
        });
        break;
      case 1:
        arg1.update(arg2, {
          lineDash: [EU(number * 4), EU(number * 2)],
        });
        break;
      case 2:
        arg1.update(arg2, {
          lineDash: [EU(number * 4), EU(number * 2), EU(number), EU(number * 2)],
        });
        break;
      default:
        throw Error(`Unhandled dash style: ${arg3}`);
    }
  },
});
var IEn = sDn(0);
var LEn = sDn(1);
var REn = definePropertySelector({
  dependencies: {
    self: [J.lineDash],
  },
  read(arg1) {
    return arg1.properties.resolved.lineDash ?? [];
  },
  equal: oDn,
  write(arg1, arg2, arg3) {
    let value;
    if (arg3.length > 0) {
      value = [];
      for (let value2 of arg3) value.push(value2);
    }
    arg1.update(arg2, {
      lineDash: value,
    });
  },
});
var zEn = TU(0);
var BEn = TU(1);
var VEn = TU(2);
var HEn = TU(3);
var UEn = definePropertySelector({
  nodeTypes: [`text`],
  dependencies: {
    self: [J.lineHeight],
  },
  read(arg1) {
    return {
      value: arg1.properties.lineHeight,
      resolved: arg1.properties.resolved.lineHeight,
    };
  },
  equal: SU,
  write(arg1, arg2, arg3) {
    let value;
    if (arg3 === iw) value = arg2.properties.resolved.lineHeight;
    else if (arg3 instanceof bT) value = arg3;
    else
      switch (arg3.unit) {
        case 0:
          value = arg3.amount / 100;
          break;
        case 1:
          value = o3(arg3.amount, arg2.properties.resolved.fontSize);
          break;
        default: {
          let unit = arg3.unit;
          throw Error(`Unhandled text length unit: ${unit}`);
        }
      }
    arg1.update(arg2, {
      lineHeight: value,
    });
  },
});
var WEn = definePropertySelector({
  nodeTypes: [`text`],
  dependencies: {
    self: [J.letterSpacing],
  },
  read(arg1) {
    return {
      value: arg1.properties.letterSpacing,
      resolved: arg1.properties.resolved.letterSpacing,
    };
  },
  equal: SU,
  write(arg1, arg2, arg3) {
    let value;
    if (arg3 === iw) value = arg2.properties.resolved.letterSpacing;
    else if (arg3 instanceof bT) value = arg3;
    else
      switch (arg3.unit) {
        case 0:
          value = (arg3.amount / 100) * arg2.properties.resolved.fontSize;
          break;
        case 1:
          value = arg3.amount;
          break;
        default: {
          let unit = arg3.unit;
          throw Error(`Unhandled text length unit: ${unit}`);
        }
      }
    arg1.update(arg2, {
      letterSpacing: value,
    });
  },
});
var GEn = definePropertySelector({
  dependencies: {
    self: [J.fontStyle, J.fontWeight],
  },
  read(arg1) {
    return {
      style: arg1.properties.resolved.fontStyle,
      weight: String(eEn(arg1.properties.resolved.fontWeight)),
    };
  },
  equal: xT,
  write(arg1, arg2, arg3) {
    arg1.update(arg2, {
      fontStyle: arg3.style,
      fontWeight: arg3.weight,
    });
  },
});
var KEn = definePropertySelector({
  nodeTypes: [`icon`],
  dependencies: {
    self: [J.iconFontName],
  },
  read(arg1) {
    return arg1.properties.resolved.iconFontName ?? ``;
  },
  equal: xU,
  write(arg1, arg2, arg3) {
    arg1.update(arg2, {
      iconFontFamily: arg2.properties.iconFontFamily ?? QEn,
      iconFontName: arg3,
    });
  },
});
var qEn = definePropertySelector({
  nodeTypes: [`icon`],
  dependencies: {
    self: [J.iconFontFamily],
  },
  read(arg1) {
    return arg1.properties.resolved.iconFontFamily ?? QEn;
  },
  equal: xU,
  write(arg1, arg2, arg3, arg4) {
    let result = arg4.iconManager.lookupIconSet(arg3);
    if (result != null) {
      let iconFontName = arg2.properties.resolved.iconFontName;
      if (iconFontName == null || result.map.get(iconFontName) == null) {
        let value = result.map.get(`square`) ?? result.list[0];
        arg1.update(arg2, {
          iconFontFamily: arg3,
          iconFontName: value?.name ?? iconFontName,
        });
      } else
        arg1.update(arg2, {
          iconFontFamily: arg3,
        });
    }
  },
});
var JEn = definePropertySelector({
  nodeTypes: [`icon`],
  dependencies: {
    self: [J.iconFontWeight],
  },
  read(arg1) {
    return arg1.properties.resolved.iconFontWeight ?? $En;
  },
  equal: xU,
  write(arg1, arg2, arg3, arg4) {
    arg4.iconManager.lookupIconSet(arg2.properties.resolved.iconFontFamily ?? QEn)?.variableWeights &&
      arg1.update(arg2, {
        iconFontWeight: arg3,
      });
  },
});
var YEn = definePropertySelector({
  nodeTypes: [`script`],
  dependencies: {
    self: [J.scriptInputs],
  },
  read(arg1) {
    let value = arg1.properties.scriptInputs ?? {},
      value2 = arg1.properties.resolved.scriptInputs ?? {},
      result = Object.create(null);
    for (let value3 of Object.keys(value))
      result[value3] = {
        value: value[value3],
        resolved: value2[value3],
      };
    return result;
  },
  equal: xT,
  write(arg1, arg2, arg3) {
    let result = Object.create(null),
      scriptInputs = arg2.properties.scriptInputs,
      parameters = arg2.compiledScript?.parameters;
    if (scriptInputs != null && parameters != null)
      for (let value in scriptInputs) parameters.has(value) && (result[value] = scriptInputs[value]);
    result[arg3.name] = arg3.value;
    arg1.update(arg2, {
      scriptInputs: result,
    });
  },
});
var XEn = definePropertySelector({
  nodeTypes: [`script`],
  dependencies: {
    self: [J.scriptUri, `scriptParameters`],
  },
  read(arg1) {
    return arg1.compiledScript?.parameters ?? eDn;
  },
  equal: xU,
});
var ZEn = definePropertySelector({
  nodeTypes: [`frame`],
  dependencies: {
    anyNode: [`slot`, `reusable`, `prototype`, `instances`, `children`],
  },
  read(arg1, arg2) {
    let isSlotInstance = arg1.isSlotInstance,
      value = new Set();
    if (isSlotInstance) {
      let value5 = new Set(),
        items = [arg1];
      for (; items.length > 0; ) {
        let result = items.pop();
        if (!value5.has(result)) {
          value5.add(result);
          result.reusable && value.add(result);
          result.parent != null && items.push(result.parent);
          for (let value6 of result.instances) value6.isUnique && items.push(value6);
        }
      }
    }
    let value2,
      value3 = arg1;
    for (; value3 != null && value2 == null; ) {
      let slot = value3.slot;
      if (slot != null) {
        value2 = [];
        for (let value5 of slot) {
          let nodeByPath = arg2.documentManager.getNodeByPath(value5);
          nodeByPath?.reusable && !value.has(nodeByPath) && value2.push(nodeByPath);
        }
      }
      value3 = value3.prototype?.node;
    }
    let value4 =
      arg1.children.length === 0 || (isSlotInstance && arg1.prototype?.childrenOverridden === true);
    return {
      slot: value2,
      isSlotInstance,
      hasDefaultContent: value4,
    };
  },
  equal(arg1, arg2) {
    return (
      arg1.isSlotInstance === arg2.isSlotInstance &&
      arg1.hasDefaultContent === arg2.hasDefaultContent &&
      lDn(arg1.slot, arg2.slot)
    );
  },
  write(arg1, arg2, arg3, arg4) {
    switch (arg3.kind) {
      case 0: {
        let value = arg2.slot == null ? [] : arg2.slot.slice();
        value.push(arg3.component.id);
        arg1.setSlot(arg2, value);
        break;
      }
      case 1:
        if (arg2.slot != null) {
          let result = arg2.slot.indexOf(arg3.component.id);
          if (result !== -1) {
            let result2 = arg2.slot.slice();
            result2.splice(result, 1);
            arg1.setSlot(arg2, result2);
          }
        }
        break;
      case 2: {
        let result = arg4.scenegraph.components.instantiate(arg3.component);
        if (!result) break;
        arg1.addNode(result, arg2);
        arg4.trackCreatedNodes([result], `component`);
        break;
      }
      default:
        throw Error(`Unhandled slot edit: ${arg3}`);
    }
  },
});
var yU = [0, 0, 0, 0];
var bU = [];
var QEn = `Material Symbols Rounded`;
var $En = 200;
var eDn = new Map();
function xU(arg1, arg2) {
  return arg1 === arg2;
}

function SU(arg1, arg2) {
  let result = f3(arg1.resolved, arg2.resolved, 0.01);
  (arg1.value instanceof bT || arg2.value instanceof bT) && (result &&= arg1.value === arg2.value);
  return result;
}

function tDn(arg1, arg2) {
  return f3(arg1, arg2, 0.001);
}

function nDn(arg1, arg2, arg3, arg4) {
  let worldPosition = arg2.getWorldPosition(),
    result = arg2.worldToParent(worldPosition.x + arg3, worldPosition.y + arg4);
  arg1.update(arg2, {
    x: result.x,
    y: result.y,
  });
}

function rDn(arg1, arg2, arg3, arg4) {
  if (arg2.supportsProperty(J.textGrowth) && (arg3 || arg4)) {
    let result = arg2.localBounds(),
      value = arg2.properties.textGrowth ?? `auto`;
    switch (value) {
      case `auto`:
        arg1.update(arg2, {
          textGrowth: arg4 ? `fixed-width-height` : `fixed-width`,
          width: result.width,
          height: result.height,
        });
        break;
      case `fixed-width`:
        arg4 &&
          arg1.update(arg2, {
            textGrowth: `fixed-width-height`,
            width: result.width,
            height: result.height,
          });
        break;
      case `fixed-width-height`:
        break;
      default:
        throw Error(`Unhandled text growth: ${value}`);
    }
  }
}

function CU(arg1) {
  function handleAction(arg12, arg2, arg3) {
    let value = arg3 === iw ? void 0 : arg3,
      value2 = arg2.properties.layoutPadding ?? 0,
      value3 = arg2.properties.resolved.layoutPadding ?? 0,
      value4,
      value5;
    if (Array.isArray(value2) && Array.isArray(value3))
      value2.length === 2
        ? ((value4 = [value2[0], value2[1], value2[0], value2[1]]),
          (value5 = [value3[0], value3[1], value3[0], value3[1]]))
        : ((value4 = [value2[0], value2[1], value2[2], value2[3]]),
          (value5 = [value3[0], value3[1], value3[2] ?? 0, value3[3] ?? 0]));
    else {
      let value6 = value2,
        value7 = value3;
      value4 = [value6, value6, value6, value6];
      value5 = [value7, value7, value7, value7];
    }
    switch (arg1) {
      case 0:
        arg12.update(arg2, {
          layoutPadding: [value4[0], value ?? value5[1]],
        });
        break;
      case 1:
        arg12.update(arg2, {
          layoutPadding: [value ?? value5[0], value4[1]],
        });
        break;
      case 2:
        ((value4[0] = value ?? value5[0]),
          arg12.update(arg2, {
            layoutPadding: value4,
          }));
        break;
      case 3:
        ((value4[1] = value ?? value5[1]),
          arg12.update(arg2, {
            layoutPadding: value4,
          }));
        break;
      case 4:
        ((value4[2] = value ?? value5[2]),
          arg12.update(arg2, {
            layoutPadding: value4,
          }));
        break;
      case 5:
        ((value4[3] = value ?? value5[3]),
          arg12.update(arg2, {
            layoutPadding: value4,
          }));
        break;
      default:
        throw Error(`Unhandled padding target: ${arg1}`);
    }
  }
  return definePropertySelector({
    dependencies: {
      self: [J.layoutPadding],
    },
    read(arg12) {
      let value = arg12.properties.layoutPadding ?? 0,
        value2 = arg12.properties.resolved.layoutPadding ?? 0;
      if (!Array.isArray(value) || !Array.isArray(value2))
        return {
          value,
          resolved: value2,
        };
      let number = 0;
      switch (arg1) {
        case 1:
        case 2:
          number = 0;
          break;
        case 0:
        case 3:
          number = 1;
          break;
        case 4:
          number = value.length === 2 ? 0 : 2;
          break;
        case 5:
          number = value.length === 2 ? 1 : 3;
          break;
        default:
          throw Error(`Unhandled padding target: ${arg1}`);
      }
      return {
        value: value[number],
        resolved: value2[number],
      };
    },
    equal: SU,
    write: handleAction,
  });
}

function iDn(arg1) {
  let value = CT[arg1];
  return definePropertySelector({
    dependencies: {
      self: [arg1],
    },
    read(arg12) {
      let value2 = arg12.properties[value] ?? yU,
        value3 = arg12.properties.resolved[value] ?? yU;
      return value2[0] !== value2[1] || value2[0] !== value2[2] || value2[0] !== value2[3]
        ? rw
        : {
            value: value2[0],
            resolved: value3[0],
          };
    },
    equal: SU,
    write(arg12, arg2, arg3) {
      if (arg3 === iw) {
        let value2 = arg2.properties.resolved[value] ?? yU;
        arg12.update(arg2, {
          [value]: [value2[0], value2[1], value2[2], value2[3]],
        });
      } else
        arg12.update(arg2, {
          [value]: [arg3, arg3, arg3, arg3],
        });
    },
    adjust(arg12, arg2, arg3) {
      let value2 = arg2.properties.resolved[value] ?? yU;
      arg12.update(arg2, {
        [value]: [
          arg3({
            value: value2[0],
            resolved: value2[0],
          }),
          arg3({
            value: value2[1],
            resolved: value2[1],
          }),
          arg3({
            value: value2[2],
            resolved: value2[2],
          }),
          arg3({
            value: value2[3],
            resolved: value2[3],
          }),
        ],
      });
    },
  });
}

function wU(arg1, arg2) {
  let value = CT[arg1];
  return definePropertySelector({
    dependencies: {
      self: [arg1],
    },
    read(arg12) {
      let value2 = arg12.properties[value] ?? yU,
        value3 = arg12.properties.resolved[value] ?? yU;
      return {
        value: value2[arg2],
        resolved: value3[arg2],
      };
    },
    equal: SU,
    write(arg12, arg22, arg3) {
      let value2 = arg22.properties[value] ?? yU,
        value3 = arg22.properties.resolved[value] ?? yU,
        items = [value2[0], value2[1], value2[2], value2[3]];
      items[arg2] = arg3 === iw ? value3[arg2] : arg3;
      arg12.update(arg22, {
        [value]: items,
      });
    },
  });
}

function TU(arg1) {
  return definePropertySelector({
    nodeTypes: tQe,
    dependencies: {
      self: [J.strokeWidth],
    },
    read(arg12) {
      let value = arg12.properties.strokeWidth ?? yU,
        value2 = arg12.properties.resolved.strokeWidth ?? yU;
      return {
        value: value[arg1],
        resolved: value2[arg1],
      };
    },
    equal: SU,
    write(arg12, arg2, arg3) {
      let value = arg2.properties.strokeWidth ?? yU,
        value2 = arg2.properties.resolved.strokeWidth ?? yU,
        items = [value[0], value[1], value[2], value[3]];
      items[arg1] = arg3 === iw ? value2[arg1] : arg3;
      arg12.update(arg2, {
        strokeWidth: items,
      });
    },
  });
}

function aDn(arg1) {
  let value = xx(arg1).length;
  return value === 0 ? 0 : value > 2 ? 2 : 1;
}

function EU(arg1) {
  return Math.round(arg1 * 10) / 10;
}

function oDn(arg1, arg2) {
  let value = arg1.length === arg2.length;
  for (let number = 0; value && number < arg1.length; number++) value = arg1[number] === arg2[number];
  return value;
}

function sDn(arg1) {
  return definePropertySelector({
    dependencies: {
      self: [J.lineDash],
    },
    read(arg12) {
      return xx(arg12.properties.resolved.lineDash)[arg1] ?? 0;
    },
    equal: tDn,
    write(arg12, arg2, arg3) {
      arg12.update(arg2, {
        lineDash: cDn(arg2.properties.resolved.lineDash, arg1, arg3),
      });
    },
  });
}

function cDn(arg1, arg2, arg3) {
  let result = xx(arg1);
  for (; result.length <= arg2 || result.length % 2 == 1; ) result.push(0);
  result[arg2] = arg3;
  return result;
}

function lDn(arg1, arg2) {
  let value = arg1 === arg2;
  if (!value && arg1 != null && arg2 != null && arg1.length === arg2.length) {
    value = true;
    for (let number = 0; number < arg1.length; number++)
      arg1[number] !== arg2[number] && (value = false);
  }
  return value;
}

function uDn(arg1, arg2, arg3) {
  return (arg1.value instanceof bT || arg2.value instanceof bT) && arg1.value !== arg2.value
    ? false
    : arg3(arg1.resolved, arg2.resolved);
}

function DU(arg1, arg2) {
  let value = arg2;
  arg1 === rw ? (value = rw) : arg1.resolved != null && (value = arg1.resolved);
  return value;
}

function dDn(arg1, arg2) {
  let value;
  value =
    arg1 === rw
      ? rw
      : arg1.value === void 0
        ? {
            value: arg2,
            resolved: arg2,
          }
        : arg1;
  return value;
}

var fDn = {
  value: 0,
  resolved: 0,
};
function OU() {
  let result = LH(uEn);
  return result === rw ? void 0 : result;
}

function pDn(arg1, arg2, arg3, arg4, arg5) {
  let selectionProperties = arg1.selectionProperties;
  if (arg4 == null) selectionProperties.write(arg5, arg2, iw);
  else if (typeof arg4 == `string`) {
    let result = VH(arg4);
    if (result != null) {
      let result2 = d3(arg3.min ?? -1 / 0, result, arg3.max ?? 1 / 0);
      arg3.fromDisplay != null && (result2 = arg3.fromDisplay(result2));
      selectionProperties.write(arg5, arg2, result2);
    }
  } else selectionProperties.write(arg5, arg2, arg4);
}

function mDn(arg1, arg2, arg3, arg4, arg5, arg6) {
  arg1.selectionProperties.adjust(arg6, arg2, (arg12) => {
    let value = arg3.fallback ?? 0;
    typeof arg12 == `number`
      ? (value = arg12)
      : arg12 != null && typeof arg12.resolved == `number` && (value = arg12.resolved);
    arg3.toDisplay != null && (value = arg3.toDisplay(value));
    value = d3(arg3.min ?? -1 / 0, HH(value, arg4, arg5), arg3.max ?? 1 / 0);
    arg3.fromDisplay != null && (value = arg3.fromDisplay(value));
    return value;
  });
}

function NumericProperty({ property, min: min2, max, fallback, toDisplay, fromDisplay, ...rest }) {
  let options = {
      min: min2,
      max,
      fallback,
      toDisplay,
      fromDisplay,
    },
    sceneManager = useSceneManager(),
    result = LH(property),
    value = result;
  result !== rw && toDisplay != null && (value = toDisplay(result));
  return (
    <PropertyInput
      {...rest}
      allowArrowKeysChange
      value={value}
      onCommit={(event, arg2) => {
        pDn(sceneManager, property, options, event, arg2);
      }}
      onCommitDelta={(event, arg2, arg3) => {
        mDn(sceneManager, property, options, event, arg2, arg3);
      }}
    />
  );
}

function RangeProperty({ property, min: min2, max, fallback = 0, toDisplay, fromDisplay, ...rest }) {
  let options = {
      min: min2,
      max,
      fallback,
      toDisplay,
      fromDisplay,
    },
    result = OU(),
    sceneManager = useSceneManager(),
    result2 = LH(property),
    value = rw;
  if (result2 !== rw) {
    let value2 = result2.value ?? fallback,
      value3 = result2.resolved ?? fallback;
    toDisplay != null &&
      ((value3 = toDisplay(value3)), typeof value2 == `number` && (value2 = toDisplay(value2)));
    value = {
      value: value2,
      resolved: value3,
    };
  }
  return (
    <PropertyInput
      {...rest}
      allowArrowKeysChange
      variables="number"
      theme={result}
      value={value}
      onCommit={(event, arg2) => {
        pDn(sceneManager, property, options, event, arg2);
      }}
      onCommitDelta={(event, arg2, arg3) => {
        mDn(sceneManager, property, options, event, arg2, arg3);
      }}
    />
  );
}

function hDn(arg1) {
  return arg1 * 100;
}

function gDn(arg1) {
  return arg1 / 100;
}

function OpacityField() {
  let result = OU(),
    [value, value2] = useProperty(J.clip),
    result2 = dDn(value, false),
    value3 = result2 !== rw && result2.value instanceof bT ? result2.value : void 0;
  return (
    <VariableField
      value={result2}
      theme={result}
      checkboxId="clip_content"
      checkboxClassName="size-4 shadow-none focus-visible:ring-0 focus-visible:!border-light-blue"
      onCommit={(event, arg2) => {
        value2(event ?? iw, arg2);
      }}
    >
      <Label
        htmlFor="clip_content"
        className={classNames(`text-[10px] font-normal ml-1`, value3 != null && `text-purple`)}
      >
        <FormattedMessage id="properties.appearance.clipContent" defaultMessage="Clip Content" />
      </Label>
    </VariableField>
  );
}

function AppearanceRow() {
  let [value, value2] = useProperty(J.enabled),
    result = dDn(value, true),
    value3 = true,
    value4 = true;
  result !== rw && ((value3 = result.value), (value4 = result.resolved));
  return (
    <VisibilityControl
      value={value3}
      resolved={value4}
      active={!value4 && !(value3 instanceof bT)}
      onCommit={(event, arg2) => {
        value2(event ?? iw, arg2);
      }}
    />
  );
}

function AppearanceSection() {
  let intl = useIntl(),
    result = zH(J.cornerRadius),
    result2 = zH(J.ellipseStartAngle),
    result3 = zH(J.polygonCount),
    result4 = zH(J.clip),
    value = result && !result3,
    [active, setActive] = React.useState(false);
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.appearance.title`,
          defaultMessage: `Appearance`,
        })}
      >
        <AppearanceRow />
      </PropertyRow>
      <PropertyAction
        action={
          value ? (
            <AlignmentButton
              icon={ScanIcon}
              tooltip={intl.formatMessage({
                id: `properties.appearance.editCornersIndividually`,
                defaultMessage: `Edit corners individually`,
              })}
              active={active}
              onClick={() => {
                setActive(!active);
              }}
            />
          ) : (
            void 0
          )
        }
      >
        <PropertySection>
          <RangeProperty
            property={J.opacity}
            fallback={1}
            min={0}
            max={100}
            toDisplay={hDn}
            fromDisplay={gDn}
            icon={<PenGlyph60 />}
            stepDistance={10}
          />
          {result ? (
            <RangeProperty property={OEn} min={0} icon={<ScanIcon />} />
          ) : (
            <PropertyInput disabled value={fDn} icon={<ScanIcon />} />
          )}
          {value && active && (
            <jsxRuntime.Fragment>
              <RangeProperty property={kEn} min={0} icon={<PenGlyph1 />} />
              <RangeProperty property={AEn} min={0} icon={<PenGlyph2 />} />
              <RangeProperty property={MEn} min={0} icon={<PenGlyph4 />} />
              <RangeProperty property={jEn} min={0} icon={<PenGlyph3 />} />
            </jsxRuntime.Fragment>
          )}
        </PropertySection>
      </PropertyAction>
      {result2 && (
        <div>
          <PropertySpacer
            text={intl.formatMessage({
              id: `properties.appearance.ellipse`,
              defaultMessage: `Ellipse`,
            })}
          />
          <PropertyAction>
            <PropertySection>
              <RangeProperty
                property={J.ellipseStartAngle}
                toDisplay={i3}
                icon={<PenGlyph56 />}
                suffix="°"
              />
              <RangeProperty
                property={J.ellipseSweep}
                fallback={360}
                min={-360}
                max={360}
                icon={<PenGlyph57 />}
                suffix="°"
              />
              <RangeProperty
                property={J.ellipseInnerRadius}
                min={0}
                max={100}
                toDisplay={hDn}
                fromDisplay={gDn}
                icon={<PenGlyph58 />}
                stepDistance={10}
                suffix="%"
              />
            </PropertySection>
          </PropertyAction>
        </div>
      )}
      {result3 && (
        <div>
          <PropertySpacer
            text={intl.formatMessage({
              id: `properties.appearance.polygon`,
              defaultMessage: `Polygon`,
            })}
          />
          <PropertyAction>
            <PropertySection>
              <RangeProperty
                property={J.polygonCount}
                fallback={3}
                min={3}
                max={60}
                fromDisplay={Math.floor}
                icon={<PentagonIcon />}
                stepDistance={40}
              />
            </PropertySection>
          </PropertyAction>
        </div>
      )}
      {result4 && <OpacityField />}
    </PropertyGroup>
  );
}

var bDn = {
  name: `Appearance`,
  useAvailable() {
    return true;
  },
  Panel: AppearanceSection,
};
function jU(arg1) {
  let currentTarget = arg1.currentTarget;
  if (currentTarget.scrollWidth <= currentTarget.clientWidth) return;
  let value = Math.abs(arg1.deltaX) > Math.abs(arg1.deltaY) ? arg1.deltaX : arg1.deltaY;
  value !== 0 && (arg1.preventDefault(), arg1.stopPropagation(), (currentTarget.scrollLeft += value));
}

var MU = defineMessages({
  width: {
    id: `browser.styleStrip.label.width`,
    defaultMessage: `Width`,
  },
  height: {
    id: `browser.styleStrip.label.height`,
    defaultMessage: `Height`,
  },
  display: {
    id: `browser.styleStrip.label.display`,
    defaultMessage: `Display`,
  },
  flexDirection: {
    id: `browser.styleStrip.label.flexDirection`,
    defaultMessage: `Flex direction`,
  },
  justifyContent: {
    id: `browser.styleStrip.label.justifyContent`,
    defaultMessage: `Justify content`,
  },
  alignItems: {
    id: `browser.styleStrip.label.alignItems`,
    defaultMessage: `Align items`,
  },
  gap: {
    id: `browser.styleStrip.label.gap`,
    defaultMessage: `Gap`,
  },
  flex: {
    id: `browser.styleStrip.label.flex`,
    defaultMessage: `Flex`,
  },
  flexGrow: {
    id: `browser.styleStrip.label.flexGrow`,
    defaultMessage: `Flex grow`,
  },
  flexShrink: {
    id: `browser.styleStrip.label.flexShrink`,
    defaultMessage: `Flex shrink`,
  },
  flexBasis: {
    id: `browser.styleStrip.label.flexBasis`,
    defaultMessage: `Flex basis`,
  },
  layout: {
    id: `browser.styleStrip.label.layout`,
    defaultMessage: `Layout`,
  },
  x: {
    id: `browser.styleStrip.label.x`,
    defaultMessage: `X`,
  },
  y: {
    id: `browser.styleStrip.label.y`,
    defaultMessage: `Y`,
  },
  position: {
    id: `browser.styleStrip.label.position`,
    defaultMessage: `Position`,
  },
  top: {
    id: `browser.styleStrip.label.top`,
    defaultMessage: `Top`,
  },
  right: {
    id: `browser.styleStrip.label.right`,
    defaultMessage: `Right`,
  },
  bottom: {
    id: `browser.styleStrip.label.bottom`,
    defaultMessage: `Bottom`,
  },
  left: {
    id: `browser.styleStrip.label.left`,
    defaultMessage: `Left`,
  },
  zIndex: {
    id: `browser.styleStrip.label.zIndex`,
    defaultMessage: `Z-index`,
  },
  fill: {
    id: `browser.styleStrip.label.fill`,
    defaultMessage: `Fill`,
  },
  border: {
    id: `browser.styleStrip.label.border`,
    defaultMessage: `Border`,
  },
  borderColor: {
    id: `browser.styleStrip.label.borderColor`,
    defaultMessage: `Border color`,
  },
  radius: {
    id: `browser.styleStrip.label.radius`,
    defaultMessage: `Radius`,
  },
  padding: {
    id: `browser.styleStrip.label.padding`,
    defaultMessage: `Padding`,
  },
  paddingTop: {
    id: `browser.styleStrip.label.paddingTop`,
    defaultMessage: `Padding top`,
  },
  paddingRight: {
    id: `browser.styleStrip.label.paddingRight`,
    defaultMessage: `Padding right`,
  },
  paddingBottom: {
    id: `browser.styleStrip.label.paddingBottom`,
    defaultMessage: `Padding bottom`,
  },
  paddingLeft: {
    id: `browser.styleStrip.label.paddingLeft`,
    defaultMessage: `Padding left`,
  },
  margin: {
    id: `browser.styleStrip.label.margin`,
    defaultMessage: `Margin`,
  },
  marginTop: {
    id: `browser.styleStrip.label.marginTop`,
    defaultMessage: `Margin top`,
  },
  marginRight: {
    id: `browser.styleStrip.label.marginRight`,
    defaultMessage: `Margin right`,
  },
  marginBottom: {
    id: `browser.styleStrip.label.marginBottom`,
    defaultMessage: `Margin bottom`,
  },
  marginLeft: {
    id: `browser.styleStrip.label.marginLeft`,
    defaultMessage: `Margin left`,
  },
  fontFamily: {
    id: `browser.styleStrip.label.fontFamily`,
    defaultMessage: `Font family`,
  },
  color: {
    id: `browser.styleStrip.label.color`,
    defaultMessage: `Color`,
  },
  fontSize: {
    id: `browser.styleStrip.label.fontSize`,
    defaultMessage: `Font size`,
  },
  fontWeight: {
    id: `browser.styleStrip.label.fontWeight`,
    defaultMessage: `Font weight`,
  },
  lineHeight: {
    id: `browser.styleStrip.label.lineHeight`,
    defaultMessage: `Line height`,
  },
  typography: {
    id: `browser.styleStrip.label.typography`,
    defaultMessage: `Typography`,
  },
  opacity: {
    id: `browser.styleStrip.label.opacity`,
    defaultMessage: `Opacity`,
  },
  shadow: {
    id: `browser.styleStrip.label.shadow`,
    defaultMessage: `Shadow`,
  },
  styles: {
    id: `browser.styleStrip.label.styles`,
    defaultMessage: `Styles`,
  },
  className: {
    id: `browser.styleStrip.label.className`,
    defaultMessage: `Class`,
  },
});
var xDn = {
  Padding: {
    name: MU.padding,
    top: MU.paddingTop,
    right: MU.paddingRight,
    bottom: MU.paddingBottom,
    left: MU.paddingLeft,
  },
  Margin: {
    name: MU.margin,
    top: MU.marginTop,
    right: MU.marginRight,
    bottom: MU.marginBottom,
    left: MU.marginLeft,
  },
};
var NU = `h-3 w-3 shrink-0 text-muted-foreground`;
function SDn(arg1) {
  let result = /[\w-]*gradient\(/i.exec(arg1);
  if (!result) return;
  let number = 0;
  for (let index = result.index; index < arg1.length; index++) {
    let value = arg1[index];
    if (value === `(`) number++;
    else if (value === `)` && --number === 0) return arg1.slice(result.index, index + 1);
  }
}

export {
  $Tn,
  BEn,
  CEn,
  DEn,
  DU,
  EEn,
  FEn,
  GEn,
  HEn,
  IEn,
  JEn,
  JTn,
  KEn,
  LEn,
  MU,
  NEn,
  NU,
  NumericProperty,
  OU,
  PEn,
  PropertyInput,
  REn,
  RangeProperty,
  SDn,
  SEn,
  TEn,
  UEn,
  VEn,
  VisibilityControl,
  WEn,
  XEn,
  XTn,
  YEn,
  YTn,
  ZEn,
  _En,
  _U,
  aEn,
  bDn,
  bEn,
  cEn,
  dEn,
  fEn,
  gEn,
  gU,
  hEn,
  hU,
  iEn,
  jU,
  lEn,
  mEn,
  mU,
  nEn,
  oEn,
  pEn,
  qEn,
  qTn,
  rEn,
  sEn,
  tEn,
  uDn,
  vEn,
  vU,
  wEn,
  xDn,
  xEn,
  yEn,
  zEn,
};
