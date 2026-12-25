import {
  $I,
  BS,
  BaseDialogPopup,
  BaseDialogPortal,
  BaseDialogRoot,
  ContextMenuIcon,
  FormattedMessage,
  I_t,
  IpcSingleton,
  M_t,
  Mu,
  Qj,
  React,
  ScrollContent,
  ScrollRoot,
  ScrollThumb,
  ScrollViewport,
  Scrollbar,
  SearchIcon,
  SearchXIcon,
  VS,
  Xht,
  Yht,
  Zht,
  c8r,
  classNames,
  d5,
  d8r,
  fC,
  h7,
  j4,
  jsxRuntime,
  l8r,
  lC,
  lh,
  pC,
  platform,
  u8r,
  useDialogHost,
  useIntl,
  useSceneManager,
} from "../runtime.js";

var filterCommands = lh(function (arg1) {
  return BaseDialogRoot(`dialog`, arg1);
});
var ZX = (function (arg1) {
  arg1[(arg1.Action = 0)] = `Action`;
  arg1[(arg1.Setting = 1)] = `Setting`;
  return arg1;
})({});
var Sdr = 3;
var Cdr = 0.5;
function wdr(arg1, arg2, arg3, arg4) {
  let items = [],
    result = Adr(arg3);
  for (let value of arg2) {
    let result2 = kdr(value, result);
    if (result2 == null || !Ddr(arg1, value)) continue;
    let items2 = [];
    kdr(value, result, items2);
    let result3 = Odr(arg1, value);
    result3 !== pC.Available && (result2 -= Sdr);
    let result4 = arg4.indexOf(value.id);
    result4 !== -1 && (result2 += (arg4.length - result4) * Cdr);
    items.push({
      entry: value,
      availability: result3,
      labelMatches: items2,
      score: result2,
    });
  }
  items.sort(Fdr);
  return items;
}

function Tdr(arg1) {
  let items = [],
    value = new Set();
  for (let value2 of M_t()) {
    if ((value2.flags & Yht.HiddenFromCommandPalette) !== 0) continue;
    value2.setting != null && value.add(value2.setting);
    let items2 = [];
    if (value2.keywords != null) for (let value3 of value2.keywords) items2.push(value3.toLowerCase());
    if (value2.activeLabel != null) {
      let result3 = arg1.formatMessage(value2.activeLabel.label);
      items2.push(result3.toLowerCase());
      Pdr(items2, value2.activeLabel.label, result3);
    }
    let result = arg1.formatMessage(Zht(value2.category)),
      result2 = arg1.formatMessage(value2.label);
    Pdr(items2, value2.label, result2);
    items.push({
      kind: 0,
      id: value2.id,
      category: value2.category,
      categoryLabel: result,
      categoryLabelLowerCase: result.toLowerCase(),
      label: result2,
      labelLowerCase: result2.toLowerCase(),
      keywords: items2,
      action: value2,
    });
  }
  eZ(arg1, items, value, l8r);
  platform.isVSCode &&
    eZ(arg1, items, value, {
      ...l8r,
      options: [c8r],
    });
  for (let value2 of u8r) eZ(arg1, items, value, value2);
  eZ(arg1, items, value, d8r, BS.AgentChat);
  items.sort((left, right) => left.category - right.category);
  return items;
}

function Edr(arg1, arg2) {
  for (let value of arg1) if (value.id === arg2) return value;
}

function Ddr(arg1, arg2) {
  switch (arg2.kind) {
    case 0:
      return arg1.actions.isOffered(arg2.action);
    case 1:
      return arg1.config.isAvailable(arg2.setting)
        ? arg2.requiresUi == null || arg1.actions.hasUiFlag(arg2.requiresUi)
        : false;
    default:
      throw Error(`Unknown search entry: ${arg2}`);
  }
}

function Odr(arg1, arg2) {
  switch (arg2.kind) {
    case 0:
      return arg1.actions.getAvailability(arg2.action);
    case 1:
      return pC.Available;
    default:
      throw Error(`Unknown search entry: ${arg2}`);
  }
}

function kdr(arg1, arg2, arg3) {
  let number = 0;
  for (let value of arg2) {
    let result = QX(arg1.labelLowerCase, value),
      value2 = result !== -1;
    for (let value3 of arg1.keywords) {
      let result3 = QX(value3, value);
      result3 !== -1 && result3 * 0.5 > result && ((result = result3 * 0.5), (value2 = false));
    }
    let result2 = QX(arg1.categoryLabelLowerCase, value);
    if (
      (result2 !== -1 && result2 * 0.25 > result && ((result = result2 * 0.25), (value2 = false)),
      result === -1)
    )
      return;
    number += result;
    arg3 != null && value2 && QX(arg1.labelLowerCase, value, arg3);
  }
  arg3?.sort(Idr);
  return number - arg1.label.length * 0.01;
}

function Adr(arg1) {
  let items = [];
  for (let value of arg1.toLowerCase().split(` `)) value.length > 0 && items.push(value);
  return items;
}

function QX(arg1, arg2, arg3) {
  let value = arg2[0];
  if (arg2.length === 1) {
    let result = arg1.indexOf(value);
    if (result === -1) return -1;
    let number = 1;
    for (let value5 = result; value5 !== -1; value5 = arg1.indexOf(value, value5 + 1))
      if ($X(arg1, value5)) {
        result = value5;
        number = 4;
        break;
      }
    arg3 != null && !arg3.includes(result) && arg3.push(result);
    return number;
  }
  let value2 = arg2.length * 6 - 2,
    value3 = -1,
    value4 = -1;
  for (let result = arg1.indexOf(value); result !== -1; result = arg1.indexOf(value, result + 1))
    if ($X(arg1, result) || arg1.startsWith(arg2, result)) {
      let result2 = jdr(arg1, arg2, result);
      if (result2 > value3 && ((value3 = result2), (value4 = result), result2 === value2)) break;
    }
  arg3 != null && value4 !== -1 && jdr(arg1, arg2, value4, arg3);
  return value3;
}

function jdr(arg1, arg2, arg3, arg4) {
  let number = 0,
    value = arg3 - 2,
    value2 = false,
    value3 = arg3;
  for (let number2 = 0; number2 < arg2.length; number2++) {
    let result = arg1.indexOf(arg2[number2], value3);
    for (; result !== -1 && number2 > 0 && !Mdr(arg1, value, result, value2); )
      result = arg1.indexOf(arg2[number2], result + 1);
    if (result === -1) return -1;
    let value4 = result === value + 1,
      result2 = $X(arg1, result);
    number += 1;
    value4 && (number += 2);
    result2 && (number += 3);
    arg4 != null && !arg4.includes(result) && arg4.push(result);
    value2 = number2 > 0 && !value4 && !result2;
    value = result;
    value3 = result + 1;
  }
  return number;
}

function $X(arg1, arg2) {
  if (arg2 === 0) return true;
  let result = arg1.charCodeAt(arg2 - 1);
  return !(result >= 97 && result <= 122) && !(result >= 48 && result <= 57);
}

function Mdr(arg1, arg2, arg3, arg4) {
  return arg3 === arg2 + 1 ? true : $X(arg1, arg3) ? !arg4 : Ndr(arg1, arg2, arg3);
}

function Ndr(arg1, arg2, arg3) {
  for (let value = arg2 + 1; value <= arg3; value++) if ($X(arg1, value)) return false;
  return true;
}

function eZ(arg1, arg2, arg3, arg4, arg5) {
  let result = arg1.formatMessage(Zht(Xht.Settings)),
    result2 = arg1.formatMessage(arg4.title);
  for (let value of arg4.options)
    switch (value.type) {
      case `checkbox`: {
        let id2 = value.id;
        if (arg3.has(id2)) break;
        let result3 = arg1.formatMessage(value.label);
        arg2.push({
          kind: 1,
          id: `setting-${id2}`,
          category: Xht.Settings,
          categoryLabel: result,
          categoryLabelLowerCase: result.toLowerCase(),
          label: result3,
          labelLowerCase: result3.toLowerCase(),
          keywords: [`toggle`, `preference`, result2.toLowerCase()],
          setting: id2,
          icon: value.icon,
          requiresUi: arg5,
        });
        break;
      }
      case `select`:
      case `number`:
        break;
      default:
        throw Error(`Unknown setting option: ${value}`);
    }
}

function Pdr(arg1, arg2, arg3) {
  typeof arg2.defaultMessage == `string` &&
    arg2.defaultMessage !== arg3 &&
    arg1.push(arg2.defaultMessage.toLowerCase());
}

function Fdr(arg1, arg2) {
  return arg2.score - arg1.score;
}

function Idr(arg1, arg2) {
  return arg1 - arg2;
}

var Ldr = `pen-command-palette-recent`;
var Rdr = 5;
function CommandPalette() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    dialogHost = useDialogHost(),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    [open, setOpen] = React.useState(false);
  React.useEffect(() => {
    let handleAction = (arg1) => {
      arg1 === VS.ToggleCommandPalette && setOpen((arg12) => !arg12);
    };
    sceneManager.eventEmitter.on(`uiCommand`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`uiCommand`, handleAction);
    };
  }, [sceneManager]);
  React.useEffect(() => {
    let iPC = IpcSingleton.getIPC(),
      handleAction = () => {
        sceneManager.actions.run(lC, {
          source: fC.Shortcut,
        });
      };
    iPC.on(`toggle-command-palette`, handleAction);
    return () => {
      iPC.off(`toggle-command-palette`, handleAction);
    };
  }, [sceneManager]);
  React.useEffect(() => {
    if (platform.isVSCode) return;
    let handleAction = (arg1) => {
      arg1.keyCode === h7.P &&
        (platform.isMac ? arg1.metaKey : arg1.ctrlKey) &&
        !arg1.altKey &&
        (sceneManager.input?.enabled() ?? d5.None) & d5.Shortcuts &&
        (arg1.preventDefault(),
        arg1.stopPropagation(),
        sceneManager.actions.run(lC, {
          source: fC.Shortcut,
        }));
    };
    window.addEventListener(`keydown`, handleAction, {
      capture: true,
    });
    return () => {
      window.removeEventListener(`keydown`, handleAction, {
        capture: true,
      });
    };
  }, [sceneManager]);
  React.useEffect(() => {
    if (!open) return;
    let handleAction = (arg1) => {
      let target = arg1.target;
      target instanceof Element &&
        ref2.current?.contains(target) !== true &&
        target.closest(`[data-command-palette-trigger]`) == null &&
        setOpen(false);
    };
    window.addEventListener(`pointerdown`, handleAction, {
      capture: true,
    });
    return () => {
      window.removeEventListener(`pointerdown`, handleAction, {
        capture: true,
      });
    };
  }, [open]);
  return jsxRuntime.jsx(filterCommands, {
    open,
    onOpenChange: setOpen,
    modal: false,
    disablePointerDismissal: true,
    children: (
      <BaseDialogPortal container={dialogHost}>
        <BaseDialogPopup
          ref={ref2}
          aria-label={intl.formatMessage({
            id: `commandPalette.label`,
            defaultMessage: `Command palette`,
          })}
          initialFocus={ref}
          finalFocus={false}
          onMouseDown={(event) => {
            event.target !== ref.current && event.preventDefault();
          }}
          className={classNames(
            dialogHost ? `absolute pointer-events-auto` : `fixed`,
            `left-1/2 top-[14%] z-50 flex w-[min(560px,calc(100%-32px))] -translate-x-1/2 flex-col overflow-hidden rounded-xl bg-popover text-popover-foreground shadow-2xl ring-1 ring-black/5 outline-none dark:ring-white/10`,
            `origin-top transition-[opacity,scale] duration-100 ease-out data-[starting-style]:scale-[0.98] data-[starting-style]:opacity-0 data-[ending-style]:scale-[0.98] data-[ending-style]:opacity-0`,
          )}
        >
          <CommandList inputRef={ref} setOpen={setOpen} />
        </BaseDialogPopup>
      </BaseDialogPortal>
    ),
  });
}

function CommandList({ inputRef, setOpen }) {
  let sceneManager = useSceneManager(),
    id2 = React.useId(),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    ref3 = React.useRef({
      x: -1,
      y: -1,
    }),
    [state] = React.useState(Ydr),
    intl = useIntl(),
    memo = React.useMemo(() => Tdr(intl), [intl]),
    [state2, setState] = React.useState(() => {
      let result2 = Wdr(sceneManager, memo, ``, state);
      return {
        query: ``,
        rows: result2,
        highlightedIndex: qdr(result2),
        revealHighlight: true,
      };
    }),
    [state3, setState2] = React.useState(memo);
  state3 !== memo && (setState2(memo), setState(Gdr(sceneManager, memo, state, state2)));
  React.useEffect(() => {
    let handleAction = () => {
      setState((arg1) => Gdr(sceneManager, memo, state, arg1));
    };
    sceneManager.eventEmitter.on(`actionStateChangeDebounced`, handleAction);
    sceneManager.config.on(`change`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`actionStateChangeDebounced`, handleAction);
      sceneManager.config.off(`change`, handleAction);
    };
  }, [sceneManager, memo, state]);
  React.useLayoutEffect(() => {
    let value3 = ref2.current;
    value3 != null &&
      state2.revealHighlight &&
      value3.children[state2.highlightedIndex]?.scrollIntoView({
        block: `nearest`,
      });
  }, [state2]);
  let callback = React.useCallback(
      (arg1) => {
        Jdr(sceneManager, arg1, setOpen);
      },
      [sceneManager, setOpen],
    ),
    handleChange = (arg1) => {
      let value3 = arg1.target.value,
        result2 = Wdr(sceneManager, memo, value3, state),
        value4 = ref.current;
      value4 != null && (value4.scrollTop = 0);
      setState({
        query: value3,
        rows: result2,
        highlightedIndex: qdr(result2),
        revealHighlight: true,
      });
    },
    handleKeyDown = (arg1) => {
      if (!arg1.nativeEvent.isComposing)
        switch (arg1.keyCode) {
          case h7.ArrowDown:
            (arg1.preventDefault(), setState(Kdr(state2, 1)));
            break;
          case h7.ArrowUp:
            (arg1.preventDefault(), setState(Kdr(state2, -1)));
            break;
          case h7.Escape:
            (arg1.preventDefault(), arg1.stopPropagation(), setOpen(false));
            break;
          case h7.Tab:
            arg1.preventDefault();
            break;
          case h7.Enter: {
            arg1.preventDefault();
            let value3 = state2.rows[state2.highlightedIndex];
            value3 != null && callback(value3);
            break;
          }
        }
    },
    callback2 = React.useCallback((arg1, arg2) => {
      let value3 = ref3.current;
      (value3.x !== arg2.clientX || value3.y !== arg2.clientY) &&
        ((value3.x = arg2.clientX),
        (value3.y = arg2.clientY),
        setState((arg12) =>
          arg12.highlightedIndex === arg1
            ? arg12
            : {
                query: arg12.query,
                rows: arg12.rows,
                highlightedIndex: arg1,
                revealHighlight: false,
              },
        ));
    }, []),
    value = state2.rows[state2.highlightedIndex],
    value2;
  value != null && (value2 = `${id2}-${state2.highlightedIndex}`);
  let result = state2.query.trim();
  return (
    <jsxRuntime.Fragment>
      <div className="flex h-12 shrink-0 items-center gap-2.5 border-b border-border px-4">
        <SearchIcon className="size-4 shrink-0 text-muted-foreground" />
        <input
          ref={inputRef}
          type="text"
          role="combobox"
          aria-expanded
          aria-controls={id2}
          aria-autocomplete="list"
          aria-activedescendant={value2}
          autoComplete="off"
          spellCheck={false}
          placeholder={intl.formatMessage({
            id: `commandPalette.searchPlaceholder`,
            defaultMessage: `Search actions…`,
          })}
          className="h-full min-w-0 flex-1 bg-transparent text-sm outline-none placeholder:text-muted-foreground"
          value={state2.query}
          onChange={handleChange}
          onKeyDown={handleKeyDown}
        />
      </div>
      {state2.rows.length > 0 ? (
        <ScrollRoot className="relative min-h-0">
          <ScrollViewport ref={ref} className="max-h-[min(400px,55vh)] scroll-py-1.5 overscroll-contain">
            <ScrollContent>
              <div
                ref={ref2}
                id={id2}
                role="listbox"
                aria-label={intl.formatMessage({
                  id: `commandPalette.actions`,
                  defaultMessage: `Actions`,
                })}
                className="p-1.5"
              >
                {state2.rows.map((item, index) => (
                  <CommandRow
                    id={`${id2}-${index}`}
                    row={item}
                    index={index}
                    highlighted={index === state2.highlightedIndex}
                    onPointerMove={callback2}
                    onRun={callback}
                    key={item.key}
                  />
                ))}
              </div>
            </ScrollContent>
          </ScrollViewport>
          <Scrollbar
            orientation="vertical"
            className="my-1.5 flex w-[var(--scrollbar-size)] touch-none select-none p-[var(--scrollbar-thumb-inset)] opacity-0 transition-opacity data-[hovering]:opacity-100 data-[scrolling]:opacity-100"
          >
            <ScrollThumb className="w-full rounded-full bg-[var(--scrollbar-thumb)] hover:bg-[var(--scrollbar-thumb-active)] active:bg-[var(--scrollbar-thumb-active)]" />
          </Scrollbar>
        </ScrollRoot>
      ) : (
        <div className="flex flex-col items-center gap-2 px-4 py-10 text-center text-xs text-muted-foreground">
          <SearchXIcon className="size-5" />
          <span>
            <FormattedMessage
              id="commandPalette.noMatches"
              defaultMessage="No actions match “{query}”"
              values={{
                query: result,
              }}
            />
          </span>
        </div>
      )}
    </jsxRuntime.Fragment>
  );
}

var CommandRow = (0, React.memo)(function ({ id: id2, row, index, highlighted, onPointerMove, onRun }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    entry = row.entry,
    value = row.availability === pC.Available,
    value2 = highlighted && value,
    result = classNames(
      `size-4 shrink-0`,
      value2 ? `text-white` : `text-muted-foreground`,
      !value && `opacity-50`,
    ),
    value3,
    label = entry.label,
    value4,
    value5,
    value6;
  switch (entry.kind) {
    case ZX.Action: {
      let action = entry.action;
      switch (
        ((label = intl.formatMessage(sceneManager.actions.getLabel(action))),
        (value3 = <ContextMenuIcon icon={action.icon} className={result} />),
        (value4 = $I(action)),
        action.setting != null && (value5 = sceneManager.config.data[action.setting]),
        row.availability)
      ) {
        case pC.Available:
          value6 = void 0;
          break;
        case pC.ReadOnly:
          value6 = intl.formatMessage({
            id: `commandPalette.viewOnly`,
            defaultMessage: `View only`,
            description: `Hint on an action that can't run in a read-only file`,
          });
          break;
        case pC.Unavailable:
          value6 = action.unavailableHint == null ? void 0 : intl.formatMessage(action.unavailableHint);
          break;
        default: {
          let availability = row.availability;
          throw Error(`Unknown action availability: ${availability}`);
        }
      }
      break;
    }
    case ZX.Setting: {
      let icon = entry.icon;
      value3 = jsxRuntime.jsx(icon, {
        className: result,
      });
      value5 = sceneManager.config.data[entry.setting];
      break;
    }
    default:
      throw Error(`Unknown search entry: ${entry}`);
  }
  return (
    <div role="presentation">
      {row.section == null ? null : (
        <div
          role="presentation"
          className={classNames(
            `px-2.5 pb-1 text-xxs font-medium text-muted-foreground`,
            index === 0 ? `pt-1` : `pt-3`,
          )}
        >
          {row.section}
        </div>
      )}
      <div
        id={id2}
        role="option"
        tabIndex={-1}
        aria-selected={highlighted}
        aria-disabled={!value}
        className={classNames(
          `flex h-9 cursor-default select-none items-center gap-2.5 rounded-md px-2.5 text-[13px]`,
          value2 && `bg-accent-active text-white`,
          highlighted && !value && `bg-accent`,
        )}
        onPointerMove={(event) => onPointerMove(index, event)}
        onClick={() => onRun(row)}
      >
        {value3}
        <span className={classNames(`min-w-0 flex-1 truncate`, !value && `text-muted-foreground`)}>
          <CommandMatch label={label} matches={label === entry.label ? row.labelMatches : void 0} />
        </span>
        {value6 == null ? null : (
          <span className="shrink-0 text-xxs text-muted-foreground">{value6}</span>
        )}
        {value4 == null ? null : (
          <span
            className={classNames(
              `flex shrink-0 items-center gap-0.5`,
              !value && !highlighted && `opacity-50`,
            )}
          >
            {value4.map((item) => (
              <kbd
                className={classNames(
                  `inline-flex h-[18px] min-w-[18px] items-center justify-center rounded px-1 font-sans text-xxs leading-none`,
                  value2 && `bg-white/20 text-white`,
                  highlighted && !value && `bg-black/[0.07] text-muted-foreground dark:bg-white/10`,
                  !highlighted && `bg-black/5 text-muted-foreground dark:bg-white/10`,
                )}
                key={item}
              >
                {item}
              </kbd>
            ))}
          </span>
        )}
        {value5 == null ? null : <CommandToggle checked={value5} active={value2} />}
      </div>
    </div>
  );
});
function CommandToggle({ checked, active }) {
  return (
    <span
      className={classNames(
        `relative inline-flex h-3.5 w-6 shrink-0 rounded-full p-0.5 transition-colors duration-100 ease-out`,
        checked && active && `bg-white`,
        checked && !active && `bg-[#77CC66]`,
        !checked && active && `bg-white/30`,
        !checked && !active && `bg-input`,
      )}
    >
      <span
        className={classNames(
          `block size-2.5 rounded-full shadow-sm transition-transform duration-100 ease-out`,
          checked && active ? `bg-accent-active` : `bg-white`,
          checked ? `translate-x-2.5` : `translate-x-0`,
        )}
      />
    </span>
  );
}

function CommandMatch({ label, matches }) {
  if (matches == null) return label;
  let items = [],
    number = 0,
    number2 = 0;
  for (; number2 < matches.length; ) {
    let value = matches[number2],
      value2 = value;
    for (; number2 + 1 < matches.length && matches[number2 + 1] === value2 + 1; ) (value2++, number2++);
    number2++;
    value > number && items.push(label.slice(number, value));
    items.push(
      <span className="underline decoration-current/50 underline-offset-2" key={value}>
        {label.slice(value, value2 + 1)}
      </span>,
    );
    number = value2 + 1;
  }
  number < label.length && items.push(label.slice(number));
  return items;
}

function Wdr(arg1, arg2, arg3, arg4) {
  let items = [],
    result = arg3.trim();
  if (result.length === 0) {
    for (let value2 of arg4) {
      let result2 = Edr(arg2, value2);
      result2 != null &&
        Ddr(arg1, result2) &&
        items.push({
          key: `recent-${value2}`,
          entry: result2,
          availability: Odr(arg1, result2),
          section:
            items.length === 0
              ? j4().formatMessage({
                  id: `commandPalette.recent`,
                  defaultMessage: `Recent`,
                  description: `Section of recently used actions`,
                })
              : void 0,
        });
    }
    let value;
    for (let value2 of arg2) {
      if (!Ddr(arg1, value2)) continue;
      let value3;
      value2.category !== value && ((value3 = value2.categoryLabel), (value = value2.category));
      items.push({
        key: value2.id,
        entry: value2,
        availability: Odr(arg1, value2),
        section: value3,
      });
    }
  } else
    for (let value of wdr(arg1, arg2, result, arg4))
      items.push({
        key: value.entry.id,
        entry: value.entry,
        availability: value.availability,
        labelMatches: value.labelMatches,
      });
  return items;
}

function Gdr(arg1, arg2, arg3, arg4) {
  let result = Wdr(arg1, arg2, arg4.query, arg3),
    value = -1,
    value2 = arg4.rows[arg4.highlightedIndex];
  if (value2 != null) {
    for (let number = 0; number < result.length; number++)
      if (result[number].key === value2.key) {
        value = number;
        break;
      }
  }
  value === -1 && (value = qdr(result));
  return {
    query: arg4.query,
    rows: result,
    highlightedIndex: value,
    revealHighlight: false,
  };
}

function Kdr(arg1, arg2) {
  let value = arg1.rows.length;
  return value === 0
    ? arg1
    : {
        query: arg1.query,
        rows: arg1.rows,
        highlightedIndex: (arg1.highlightedIndex + arg2 + value) % value,
        revealHighlight: true,
      };
}

function qdr(arg1) {
  for (let number = 0; number < arg1.length; number++)
    if (arg1[number].availability === pC.Available) return number;
  return arg1.length > 0 ? 0 : -1;
}

function Jdr(arg1, arg2, arg3) {
  let entry = arg2.entry;
  switch (arg2.availability) {
    case pC.Available:
      Xdr(entry.id);
      break;
    case pC.ReadOnly:
      break;
    case pC.Unavailable:
      return;
    default: {
      let availability = arg2.availability;
      throw Error(`Unknown action availability: ${availability}`);
    }
  }
  switch (entry.kind) {
    case ZX.Action:
      entry.action.setting ?? arg3(false);
      try {
        arg1.actions.run(entry.action, {
          source: fC.CommandPalette,
        });
      } catch (error) {
        Mu(error);
        Qj.error(
          j4().formatMessage(
            {
              id: `commandPalette.runFailed`,
              defaultMessage: `Couldn't run “{action}”`,
            },
            {
              action: entry.label,
            },
          ),
        );
      }
      break;
    case ZX.Setting: {
      let value = !arg1.config.data[entry.setting];
      arg1.config.set(entry.setting, value);
      arg1.telemetry(`document-action`, {
        action: `toggle-setting`,
        setting: entry.setting,
        value,
        source: I_t(fC.CommandPalette),
      });
      break;
    }
    default:
      throw Error(`Unknown search entry: ${entry}`);
  }
}

function Ydr() {
  let items = [];
  try {
    let item = localStorage.getItem(Ldr);
    if (item != null) {
      let result = JSON.parse(item);
      if (Array.isArray(result))
        for (let value of result) typeof value == `string` && items.length < Rdr && items.push(value);
    }
  } catch {}
  return items;
}

function Xdr(arg1) {
  let items = [arg1];
  for (let value of Ydr()) value !== arg1 && items.length < Rdr && items.push(value);
  try {
    localStorage.setItem(Ldr, JSON.stringify(items));
  } catch {}
}

async function Zdr(arg1, arg2) {
  try {
    await IpcSingleton.getIPC().request(`rename-file`, {
      uri: arg1,
      name: arg2,
    });
    return true;
  } catch (error) {
    Mu(error);
    Qj.error(
      error instanceof Error
        ? error.message
        : j4().formatMessage({
            id: `files.toast.renameFailed`,
            defaultMessage: `Failed to rename`,
          }),
    );
    return false;
  }
}

export { CommandPalette, Zdr };
