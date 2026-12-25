import {
  CheckIcon,
  Checkbox,
  ColorSwatch,
  FI,
  FormattedMessage,
  Popover,
  PopoverAnchor,
  PopoverContent,
  PopoverTrigger,
  React,
  Tooltip,
  VariableMarker,
  bT,
  classNames,
  jsxRuntime,
  rw,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function ValuePicker({
  values,
  selectedValue,
  onFilter,
  onCommit,
  open,
  onOpenChange,
  valueKey,
  children,
  anchorRef,
  tooltip,
  searchPlaceholder,
  none,
  renderItem,
}) {
  let intl = useIntl(),
    [state, setState] = React.useState(``),
    memo = React.useMemo(() => {
      let value =
        state.length === 0 || !onFilter ? values : values.filter((item) => onFilter(state, item));
      return none ? [void 0, ...value] : value;
    }, [state, onFilter, values, none]);
  return (
    <Popover open={open} onOpenChange={onOpenChange}>
      {anchorRef && (
        <PopoverAnchor
          virtualRef={{
            current: {
              getBoundingClientRect: () => anchorRef.current.getBoundingClientRect(),
            },
          }}
        />
      )}
      <Tooltip content={tooltip}>
        <PopoverTrigger asChild>{children}</PopoverTrigger>
      </Tooltip>
      <PopoverContent
        className="w-60 p-0 overflow-auto bg-island"
        side="right"
        align="center"
        sideOffset={20}
      >
        {onFilter && (
          <input
            type="text"
            placeholder={
              searchPlaceholder ??
              intl.formatMessage({
                id: `properties.picker.search`,
                defaultMessage: `Search...`,
              })
            }
            className="w-full px-3 py-2 text-xs border-b border-border bg-transparent focus:outline-none"
            value={state}
            onChange={(event) => setState(event.target.value)}
          />
        )}
        <div className="max-h-[300px]">
          {memo.map((item, index) => {
            let value = item === selectedValue;
            return (
              <button
                type="button"
                className={classNames(
                  `w-full px-3 py-2 text-left text-xs flex items-center gap-1.5 overflow-hidden transition-colors`,
                  `hover:bg-foreground/[0.04]`,
                  none && index === 0 && `border-b border-border`,
                )}
                onClick={() => onCommit?.(item)}
                key={none && index === 0 ? `none` : `value-${valueKey(item)}`}
              >
                <CheckIcon className={classNames(`size-3.5`, !value && `invisible`)} />
                {renderItem(item)}
              </button>
            );
          })}
        </div>
      </PopoverContent>
    </Popover>
  );
}

function uun(arg1) {
  return new Set(
    arg1.variables
      .values()
      .filter((item) => item.document.isValid())
      .map((item) => item.type),
  );
}

function KI() {
  let sceneManager = useSceneManager(),
    [state, setState] = React.useState(uun(sceneManager.variableManager));
  React.useEffect(() => {
    let handleAction = () => {
      setState(uun(sceneManager.variableManager));
    };
    sceneManager.variableManager.addListener(handleAction);
    return () => sceneManager.variableManager.removeListener(handleAction);
  }, [sceneManager.variableManager]);
  return state;
}

function VariablePicker({
  variables,
  selectedVariable,
  onCommit,
  open,
  onOpenChange,
  children,
  theme,
  className,
  anchorRef,
}) {
  let intl = useIntl(),
    variableManager = useSceneManager().variableManager,
    memo = React.useMemo(() => {
      let result = Array.from(variableManager.variables.values()).filter(
        (item) => item.type === variables && item.document.isValid(),
      );
      result.sort((left, right) => left.name.localeCompare(right.name));
      return result;
    }, [variableManager, variables]);
  return (
    <ValuePicker
      selectedValue={selectedVariable}
      values={memo}
      valueKey={(arg1) => arg1.qualifiedName}
      renderItem={(arg1) =>
        arg1 ? (
          <VariablePreview variable={arg1} theme={theme} />
        ) : (
          <span>
            <FormattedMessage id="properties.variablePicker.none" defaultMessage="None" />
          </span>
        )
      }
      none
      tooltip={
        selectedVariable
          ? intl.formatMessage(
              {
                id: `properties.variablePicker.variable`,
                defaultMessage: `Variable: {name}`,
              },
              {
                name: selectedVariable.name,
              },
            )
          : intl.formatMessage({
              id: `properties.variablePicker.apply`,
              defaultMessage: `Apply variable`,
            })
      }
      onFilter={(event, arg2) => arg2.name.toLowerCase().includes(event.toLowerCase())}
      searchPlaceholder={intl.formatMessage({
        id: `properties.variablePicker.search`,
        defaultMessage: `Search variables...`,
      })}
      open={open}
      onOpenChange={onOpenChange}
      onCommit={onCommit}
      anchorRef={anchorRef}
    >
      <button className={classNames(`group/variable outline-none`, className)} type="button">
        {children}
      </button>
    </ValuePicker>
  );
}

function VariablePreview({ variable, theme }) {
  let variableManager = useSceneManager().variableManager,
    value = theme ? variable.resolveValue(theme) : pun(variable, variableManager);
  return value === void 0 ? (
    <span>{variable.name}</span>
  ) : (
    <span className="flex flex-row items-center justify-between flex-grow-1">
      <span>{variable.name}</span>
      <span className="text-xxs text-secondary-foreground">
        <TypedValue type={variable.type} value={value} />
      </span>
    </span>
  );
}

function TypedValue({ type, value }) {
  switch (type) {
    case `boolean`:
      return <jsxRuntime.Fragment>{value ? `on` : `off`}</jsxRuntime.Fragment>;
    case `string`:
      return <jsxRuntime.Fragment>{value}</jsxRuntime.Fragment>;
    case `number`:
      return <jsxRuntime.Fragment>{String(Number(value.toFixed(2)))}</jsxRuntime.Fragment>;
    case `color`:
      return <ColorSwatch color={value} className="size-4 rounded-[4px]" />;
  }
}

function pun(arg1, arg2) {
  if (arg1.values.length === 0) return arg1.defaultValue;
  let result = arg1.resolveValue(arg2.defaultTheme);
  for (let { value } of arg1.values) {
    if (value instanceof bT) {
      let result2 = pun(value, arg2);
      if (result2 === void 0) return;
      value = result2;
    }
    if (value !== result) return;
  }
  return result;
}

function VariableValue({ value, theme, className, readOnly, onPick, onOpenChange, children }) {
  let sceneManager = useSceneManager(),
    result = KI(),
    [open, setOpen] = React.useState(false),
    ref = React.useRef(null),
    value2 = value instanceof bT ? value : void 0,
    value3 = !readOnly && result.has(`boolean`);
  function handleAction(arg1) {
    setOpen(arg1);
    onOpenChange?.(arg1);
  }
  return (
    <div
      ref={ref}
      className={classNames(`group/bind inline-flex`, className)}
      data-open={open || void 0}
      onContextMenu={
        value3
          ? (arg1) => {
              arg1.preventDefault();
              arg1.stopPropagation();
              handleAction(true);
            }
          : void 0
      }
    >
      {value3 ? (
        <VariablePicker
          variables="boolean"
          theme={theme}
          selectedVariable={value2}
          open={open}
          onOpenChange={handleAction}
          anchorRef={ref}
          onCommit={(event) => FI(sceneManager, (arg1) => onPick(event, arg1))}
        >
          {children}
        </VariablePicker>
      ) : (
        children
      )}
    </div>
  );
}

function VariableField({
  value,
  theme,
  onCommit,
  className,
  checkboxClassName,
  pickerClassName,
  checkboxId,
  readOnly,
  children,
}) {
  let sceneManager = useSceneManager(),
    result = KI(),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(false),
    value2 = value !== rw && !(value instanceof bT) && typeof value == `object`,
    value3 = value2 ? value.value : value,
    value4 = value3 instanceof bT ? value3 : void 0,
    value5 = value2 ? value.resolved : value === rw || value instanceof bT ? void 0 : value,
    value6 = value5 === void 0 ? `indeterminate` : value5,
    value7 = !readOnly && result.has(`boolean`);
  return (
    <div
      className={classNames(`flex items-center`, className)}
      onMouseEnter={() => setState(true)}
      onMouseLeave={() => setState(false)}
    >
      <Checkbox
        id={checkboxId}
        checked={value6}
        disabled={readOnly}
        className={classNames(value4 && `border-purple`, checkboxClassName)}
        onCheckedChange={(event) => FI(sceneManager, (arg1) => onCommit(event === true, arg1))}
      />
      {children}
      {value7 && (
        <VariablePicker
          variables="boolean"
          theme={theme}
          selectedVariable={value4}
          onCommit={(event) => FI(sceneManager, (arg1) => onCommit(event, arg1))}
          onOpenChange={setState2}
          className={classNames(
            `w-5 h-6 flex items-center justify-center shrink-0`,
            !(state || state2) && `opacity-0 pointer-events-none`,
            pickerClassName,
          )}
        >
          <VariableMarker bound={value4 != null} highlighted />
        </VariablePicker>
      )}
    </div>
  );
}

function gun() {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg1) => (
        sceneManager.eventEmitter.on(`activePageChange`, arg1),
        () => {
          sceneManager.eventEmitter.off(`activePageChange`, arg1);
        }
      ),
      [sceneManager],
    );
  return React.useSyncExternalStore(callback, () => sceneManager.activePage);
}

function _un() {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg1) => (
        sceneManager.eventEmitter.on(`activePageChange`, arg1),
        sceneManager.scenegraph.on(`pagesChange`, arg1),
        () => {
          sceneManager.eventEmitter.off(`activePageChange`, arg1);
          sceneManager.scenegraph.off(`pagesChange`, arg1);
        }
      ),
      [sceneManager],
    );
  return React.useSyncExternalStore(callback, () => sceneManager.activePage.name);
}

export { KI, ValuePicker, VariableField, VariablePicker, VariableValue, _un, gun };
