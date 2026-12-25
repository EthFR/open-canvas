import {
  Checkbox,
  ChevronDownIcon,
  GH,
  HH,
  Label,
  PopoverContent,
  PopoverTrigger,
  React,
  Select,
  SelectContent,
  SelectItem,
  SelectPopupWrapper,
  SelectTrigger,
  SelectValue,
  Tooltip,
  VH,
  WH,
  classNames,
  d3,
  defineMessages,
  gTn,
  hTn,
  mTn,
  o3,
  pTn,
  rw,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function PropertyToggle({
  className,
  value,
  label,
  notches = false,
  min: min2 = 0,
  max = 100,
  step = 1,
  disabled = false,
  trailing,
  readOnlyText,
  onValueChange,
  onValueCommitted,
}) {
  let number = 0;
  step > 0 && step < 1 && (number = Math.min(4, Math.ceil(-Math.log10(step) - 1e-9)));
  let value2 = min2,
    text = `Mixed`;
  value !== rw && ((value2 = value), (text = value.toFixed(number)));
  let result = d3(0, o3(value2 - min2, max - min2), 1),
    result2 = Math.max(min2.toFixed(number).length, max.toFixed(number).length, text.length),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    [state, setState] = React.useState(0),
    [state2, setState2] = React.useState(0);
  React.useLayoutEffect(() => {
    setState(ref.current?.offsetWidth ?? 0);
    setState2(ref2.current?.offsetWidth ?? 0);
  });
  let text2 = `linear-gradient(to left, ${hTn} ${GH + state2}px, black ${GH + state2 + mTn}px)`;
  state > 0 &&
    (text2 += `, linear-gradient(to right, ${hTn} ${GH + state}px, black ${GH + state + mTn}px)`);
  let text3 = `opacity-0 group-hover/slider:opacity-100 has-[[data-state=open]]:opacity-100`;
  readOnlyText != null && (text3 = `opacity-100`);
  let ref4 = React.useRef(0),
    ref5 = React.useRef(0),
    [state3, setState3] = React.useState(text),
    [state4, setState4] = React.useState(text),
    ref6 = React.useRef(false),
    ref7 = React.useRef(false);
  state4 !== text && (setState4(text), setState3(text));
  let handlePointerMove = (arg1) => {
      switch (
        (ref4.current === 1 &&
          (arg1.buttons === 0
            ? (ref4.current = 0)
            : Math.abs(arg1.clientX - ref5.current) > gTn &&
              ((ref4.current = 2), arg1.currentTarget.setPointerCapture(arg1.pointerId))),
        ref4.current)
      ) {
        case 0:
        case 1:
          break;
        case 2: {
          if (!arg1.currentTarget.hasPointerCapture(arg1.pointerId)) break;
          let boundingClientRect = arg1.currentTarget.getBoundingClientRect(),
            result3 = d3(
              0,
              o3(arg1.clientX - boundingClientRect.left - WH / 2, boundingClientRect.width - WH),
              1,
            ),
            result4 = d3(min2, HH(min2, Math.round(o3(result3 * (max - min2), step)) * step, 0), max);
          result4 !== value && onValueChange?.(result4);
          break;
        }
        default: {
          let value3 = ref4.current;
          throw Error(`Unknown drag state: "${value3}"`);
        }
      }
    },
    handlePointerDown = (arg1) => {
      let value3 = ref2.current,
        value4 = ref3.current;
      value3 != null &&
        value4 != null &&
        arg1.button === 0 &&
        arg1.target !== value4 &&
        arg1.target instanceof Node &&
        arg1.currentTarget.contains(arg1.target) &&
        ((ref5.current = arg1.clientX),
        arg1.clientX >= value3.getBoundingClientRect().left
          ? (ref4.current = 1)
          : ((ref4.current = 2), arg1.currentTarget.setPointerCapture(arg1.pointerId)),
        handlePointerMove(arg1));
    },
    handlePointerUp = () => {
      if (ref4.current !== 1) return;
      ref4.current = 0;
      let value3 = ref3.current;
      value3 != null &&
        ref5.current >= value3.getBoundingClientRect().left &&
        (value3.focus(), value3.select());
    },
    handleLostPointerCapture = () => {
      let value3 = ref4.current;
      switch (((ref4.current = 0), value3)) {
        case 0:
        case 1:
          break;
        case 2:
          onValueCommitted?.();
          break;
        default:
          throw Error(`Unknown drag state: "${value3}"`);
      }
    },
    handleBlur = (arg1) => {
      let value3 = ref6.current;
      if (((ref6.current = false), !value3 && arg1.target.value !== text)) {
        let result3 = VH(arg1.target.value);
        result3 != null &&
          (notches && (result3 = HH(min2, Math.round(o3(result3 - min2, step)) * step, 0)),
          (result3 = d3(min2, result3, max)),
          onValueChange?.(result3),
          (ref7.current = true));
      }
      ref7.current && ((ref7.current = false), onValueCommitted?.());
      setState3(text);
    },
    handleKeyDown = (arg1) => {
      switch (arg1.key) {
        case `Escape`:
          (arg1.preventDefault(),
            arg1.stopPropagation(),
            (ref6.current = true),
            arg1.currentTarget.blur());
          break;
        case `Enter`:
          (arg1.preventDefault(), arg1.stopPropagation(), arg1.currentTarget.blur());
          break;
        case `ArrowUp`:
        case `ArrowDown`: {
          arg1.preventDefault();
          let value3 = step;
          arg1.shiftKey && (value3 *= 10);
          arg1.key === `ArrowDown` && (value3 = -value3);
          let result3 = d3(min2, HH(VH(arg1.currentTarget.value) ?? value2, value3, 0), max);
          onValueChange?.(result3);
          ref7.current = true;
          setState3(result3.toFixed(number));
          break;
        }
      }
    },
    items = [];
  if (notches) {
    let result3 = Math.round(o3(max - min2, step));
    for (let number2 = 1; number2 < result3; number2++)
      items.push(
        <span
          className="absolute top-1/2 h-1.5 w-px -translate-y-1/2 bg-foreground/25"
          style={{
            left: `calc((100% - ${WH}px) * ${number2 / result3} + ${WH / 2 - 0.5}px)`,
          }}
          key={number2}
        />,
      );
  }
  return (
    <div
      data-slot="slider"
      className={classNames(
        `group/slider relative h-6 w-full touch-none overflow-hidden rounded-sm text-xxs select-none has-[:focus-visible]:focus-ring`,
        value === rw && `bg-card`,
        disabled && `pointer-events-none opacity-50`,
        className,
      )}
      onPointerDown={handlePointerDown}
      onPointerMove={handlePointerMove}
      onPointerUp={handlePointerUp}
      onLostPointerCapture={handleLostPointerCapture}
    >
      {value !== rw && (
        <span
          className="absolute inset-y-0 w-[100vw] rounded-r-sm bg-control shadow-[0_0_0_100vw_var(--card)]"
          style={{
            right: `calc((100% - ${WH}px) * ${1 - result})`,
          }}
        />
      )}
      <div
        className="absolute inset-0"
        style={{
          maskImage: text2,
          maskComposite: `intersect`,
        }}
      >
        {items}
        {value !== rw && value2 > min2 && value2 < max && (
          <span
            className="absolute top-1/2 h-3.5 -translate-y-1/2 rounded-full bg-foreground opacity-80 transition-opacity duration-150 group-hover/slider:opacity-90 group-active/slider:opacity-100"
            style={{
              width: pTn,
              left: `calc((100% - ${WH}px) * ${result} + 6.5px)`,
            }}
          />
        )}
      </div>
      <div
        className="pointer-events-none absolute inset-0 flex items-center gap-2"
        style={{
          paddingInline: GH,
        }}
      >
        <span ref={ref} className="min-w-0 truncate">
          {label}
        </span>
        <div ref={ref2} className="ml-auto flex h-full items-center">
          {trailing != null && (
            <div
              className={classNames(
                `flex h-full w-5 items-center justify-center`,
                !disabled && `pointer-events-auto`,
                text3,
              )}
            >
              {trailing}
            </div>
          )}
          {readOnlyText == null ? (
            <input
              ref={ref3}
              type="text"
              aria-label={label}
              data-slot="input"
              className="h-full bg-transparent text-right tabular-nums outline-none focus:pointer-events-auto"
              style={{
                width: `${result2}ch`,
              }}
              value={state3}
              disabled={disabled}
              onChange={(event) => {
                setState3(event.target.value);
              }}
              onFocus={(event) => {
                event.currentTarget.select();
              }}
              onBlur={handleBlur}
              onKeyDown={handleKeyDown}
            />
          ) : (
            <span className="max-w-[12ch] truncate">{readOnlyText}</span>
          )}
        </div>
      </div>
    </div>
  );
}

function KH() {
  let sceneManager = useSceneManager(),
    ref = React.useRef(void 0),
    value = ref.current;
  value ?? ((value = sceneManager.scenegraph.createUpdateBatch()), (ref.current = value));
  React.useEffect(
    () => () => {
      ref.current?.end();
    },
    [],
  );
  return value;
}

function PropertyLabel({ leading, className, children, ...rest }) {
  return (
    <PopoverTrigger
      className={classNames(
        `flex h-6 w-full items-center gap-2 rounded-sm bg-control pl-2 pr-1 text-xxs outline-none transition-colors hover:bg-control-hover focus-visible:focus-ring`,
        className,
      )}
      {...rest}
    >
      <span className="flex min-w-0 flex-1 items-center gap-1 text-left">
        {leading}
        <span className="truncate">{children}</span>
      </span>
      <ChevronDownIcon className="size-4 shrink-0 opacity-70" />
    </PopoverTrigger>
  );
}

var yTn = (function (arg1) {
  arg1[(arg1.Default = 0)] = `Default`;
  arg1[(arg1.Primary = 1)] = `Primary`;
  arg1[(arg1.Destructive = 2)] = `Destructive`;
  return arg1;
})({});
var bTn = (function (arg1) {
  arg1[(arg1.Small = 0)] = `Small`;
  arg1[(arg1.Large = 1)] = `Large`;
  return arg1;
})({});
function xTn(arg1) {
  switch (arg1) {
    case 0:
      return `bg-control hover:bg-control-hover`;
    case 1:
      return `bg-primary text-primary-foreground hover:bg-primary/90`;
    case 2:
      return `bg-red-500/15 text-red-600 hover:bg-red-500/25 dark:text-red-400`;
    default:
      throw Error(`Unknown panel button variant: "${arg1}"`);
  }
}

function STn(arg1) {
  switch (arg1) {
    case 0:
      return `h-6 px-2 text-xxs`;
    case 1:
      return `h-9 px-4 text-sm`;
    default:
      throw Error(`Unknown panel button size: "${arg1}"`);
  }
}

function PropertyButton({ variant = 0, size = 0, className, ...rest }) {
  return (
    <button
      type="button"
      className={classNames(
        `flex items-center justify-center gap-1 whitespace-nowrap rounded-sm outline-none transition-colors focus-visible:focus-ring disabled:opacity-50 disabled:pointer-events-none`,
        xTn(variant),
        STn(size),
        className,
      )}
      {...rest}
    />
  );
}

function PropertyDivider({ className, ...rest }) {
  return (
    <SelectTrigger
      size="sm"
      className={classNames(
        `h-6 min-w-0 gap-1 border-0 bg-control pl-2 pr-1 shadow-none transition-colors hover:bg-control-hover focus-visible:ring-0 focus-visible:focus-ring *:data-[slot=select-value]:truncate [&_svg:not([class*='text-'])]:text-foreground [&_svg]:opacity-70`,
        className,
      )}
      {...rest}
    />
  );
}

function PropertySelect({
  value,
  options,
  onChange,
  placeholder,
  disabled,
  className,
  "aria-label": value2,
}) {
  let intl = useIntl(),
    value3 = null,
    value4 = placeholder;
  value === rw
    ? (value4 = intl.formatMessage({
        id: `properties.select.mixed`,
        defaultMessage: `Mixed`,
      }))
    : value != null && (value3 = value);
  let value5;
  for (let value6 of options)
    if (value6.value === value3) {
      value5 = value6.icon;
      break;
    }
  return (
    <Select
      value={value3}
      items={options}
      disabled={disabled}
      onValueChange={(event) => {
        event != null && onChange(event);
      }}
    >
      <PropertyDivider aria-label={value2} className={className}>
        <span className="flex min-w-0 items-center gap-1.5">
          {value5}
          <SelectValue className="truncate" placeholder={value4} />
        </span>
      </PropertyDivider>
      <SelectPopupWrapper>
        <SelectContent>
          {options.map((item) => (
            <SelectItem value={item.value} disabled={item.disabled} key={item.value}>
              <span className="flex items-center gap-2">
                {item.icon}
                {item.label}
              </span>
            </SelectItem>
          ))}
        </SelectContent>
      </SelectPopupWrapper>
    </Select>
  );
}

function PropertyPopover({ className, side = `left`, sideOffset = 20, collisionPadding = 10, ...rest }) {
  return (
    <PopoverContent
      className={classNames(`bg-island`, className)}
      side={side}
      sideOffset={sideOffset}
      collisionPadding={collisionPadding}
      {...rest}
    />
  );
}

function PropertyGroup(value) {
  return (
    <div
      className={`group/section grid grid-cols-1 gap-1.5 pt-2 pb-2 has-[>:nth-child(2)]:pb-[15px] pl-4 pr-3.5 border-t border-foreground/[0.06]`}
    >
      {value.children}
    </div>
  );
}

function PropertyRow(value) {
  return (
    <div className="flex h-[22px] items-center justify-between gap-2">
      <div className="min-w-0 truncate text-xxs font-medium text-secondary-foreground dark:text-foreground">
        {value.title}
      </div>
      {value.children}
    </div>
  );
}

function PropertySpacer(value) {
  return <div className="text-[9px] leading-3 text-muted-foreground mb-1">{value.text}</div>;
}

function PropertySection({ className, children }) {
  return <div className={classNames(`grid grid-cols-2 gap-1.5`, className)}>{children}</div>;
}

function RowActions({ className, children }) {
  return (
    <div
      data-slot="row-actions"
      className={classNames(`ml-1 flex h-6 shrink-0 items-center`, className)}
    >
      {children}
    </div>
  );
}

function PropertyAction({ action, subtitled = false, children }) {
  return (
    <div className="flex">
      <div className="min-w-0 flex-1">{children}</div>
      <div className={`hidden shrink-0 group-has-[[data-slot=row-actions]>*]/section:block`}>
        {subtitled && <PropertySpacer text="\xA0" />}
        <RowActions className="min-w-6">{action}</RowActions>
      </div>
    </div>
  );
}

function FieldLabel({ label, children }) {
  return (
    <div className="grid grid-cols-[3.25rem_minmax(0,1fr)] items-center gap-x-2 text-xxs">
      <span className="text-muted-foreground">{label}</span>
      {children}
    </div>
  );
}

function PropertyCheckbox({ id: id2, label, checked, onChange, disabled }) {
  return (
    <div className="flex items-center">
      <Checkbox
        id={id2}
        className="size-4 shadow-none focus-visible:ring-0 focus-visible:!border-light-blue disabled:cursor-default"
        checked={checked === rw ? `indeterminate` : checked}
        disabled={disabled}
        onCheckedChange={(event) => {
          onChange(event === true);
        }}
      />
      <Label
        htmlFor={id2}
        className="text-[10px] font-normal ml-1 peer-disabled:cursor-default peer-disabled:opacity-50"
      >
        {label}
      </Label>
    </div>
  );
}

function ButtonGroup({ className, children }) {
  return (
    <div className={classNames(`flex h-6 items-stretch rounded-sm bg-control`, className)}>
      {children}
    </div>
  );
}

var TTn = `flex h-[22px] flex-1 items-center justify-center rounded-[5px] text-xxs outline-none [&_svg]:size-4 [&_svg]:shrink-0 focus-visible:focus-ring`;
function ToggleGroup({ className, children }) {
  return (
    <div className={classNames(`flex gap-px rounded-sm p-px bg-control`, className)}>{children}</div>
  );
}

function ToolbarToggle({ active, tooltip, shortcut, className, onClick, onMouseDown, children }) {
  return (
    <Tooltip content={tooltip} shortcut={shortcut}>
      <button
        type="button"
        aria-label={tooltip}
        aria-pressed={active}
        className={classNames(
          TTn,
          active
            ? `bg-white font-medium text-foreground shadow-[0_0_0_0.5px_rgb(0_0_0/0.08)] dark:bg-foreground/[0.16] dark:shadow-none`
            : `text-foreground opacity-70 hover:opacity-100 focus-visible:opacity-100`,
          className,
        )}
        onClick={onClick}
        onMouseDown={onMouseDown}
      >
        {children}
      </button>
    </Tooltip>
  );
}

function ToolbarChoice({ onValueChange, ...rest }) {
  let result = KH();
  return (
    <PropertyToggle
      {...rest}
      onValueChange={(event) => {
        onValueChange?.(event, result);
      }}
      onValueCommitted={() => {
        result.end();
      }}
    />
  );
}

var DTn = defineMessages({
  label: {
    id: `find.scope.label`,
    defaultMessage: `Search in`,
  },
  page: {
    id: `find.scope.page`,
    defaultMessage: `This page`,
    description: `Find option that searches only the page in view`,
  },
  document: {
    id: `find.scope.document`,
    defaultMessage: `All pages`,
    description: `Find option that searches every page of the document`,
  },
});
var OTn = 32;
var kTn = 8;
var oU = 6;
var ATn = 16;
var jTn = 120;
function MTn() {
  let documentSearch = useSceneManager().documentSearch;
  return React.useSyncExternalStore(documentSearch.subscribe, documentSearch.getOpenRequest);
}

export {
  ATn,
  ButtonGroup,
  DTn,
  FieldLabel,
  KH,
  MTn,
  OTn,
  PropertyAction,
  PropertyButton,
  PropertyCheckbox,
  PropertyDivider,
  PropertyGroup,
  PropertyLabel,
  PropertyPopover,
  PropertyRow,
  PropertySection,
  PropertySelect,
  PropertySpacer,
  RowActions,
  ToggleGroup,
  ToolbarChoice,
  ToolbarToggle,
  bTn,
  jTn,
  kTn,
  oU,
  yTn,
};
