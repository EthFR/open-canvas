import {
  $Tn,
  AlignmentButton,
  Button,
  CheckIcon,
  CircleAlertIcon,
  Fi,
  FormattedMessage,
  LoaderCircleIcon,
  ModalContent,
  ModalHeader,
  ModalTitle,
  Mu,
  PUt,
  PenGlyph11,
  PlusIcon,
  PropertyButton,
  PropertyInput,
  React,
  SFn,
  TXe,
  TextAlignCenterIcon,
  TextAlignEndIcon,
  TextAlignJustifyIcon,
  TextAlignStartIcon,
  ToggleGroup,
  ToolbarToggle,
  VH,
  VirtualList,
  XIcon,
  YTn,
  _gt,
  bT,
  classNames,
  d3,
  defineMessages,
  ggt,
  hgt,
  iw,
  mU,
  mgt,
  qUt,
  sNt,
  tEn,
  uW,
  useIntl,
  useModal,
  wL,
  xFn,
} from "../runtime.js";

function FontsDialog({ manager }) {
  let { closeModal } = useModal(),
    ref = React.useRef(0),
    [isDragging, setIsDragging] = React.useState(false),
    [state, setState] = React.useState(void 0),
    [state2, setState2] = React.useState(void 0),
    [state3, setState3] = React.useState(() => {
      let items3 = [],
        fonts = manager.documentManager.document.fonts;
      if (fonts != null)
        for (let value4 of fonts)
          for (let value5 of value4.styles)
            items3.push({
              status: 1,
              id: ref.current++,
              family: value4.name,
              style: value5,
            });
      return items3;
    });
  async function handleAction(arg1) {
    if (arg1.length === 0) return;
    let items3 = [],
      items4 = [];
    for (let value6 of arg1) {
      let value7 = ref.current++;
      items3.push(value7);
      items4.push({
        status: 0,
        id: value7,
        label: value6.name,
      });
    }
    setState3((arg12) => [...arg12, ...items4]);
    setState(items3[0]);
    let value4 = new Map(),
      items5 = [],
      items6 = [],
      items7 = [];
    for (let number = 0; number < arg1.length; number++) {
      let value6 = arg1[number],
        value7 = items3[number],
        value8;
      try {
        value8 = await value6.arrayBuffer();
      } catch (error) {
        Mu(error);
        value4.set(value7, {
          status: 2,
          id: value7,
          label: value6.name,
          message: SFn.readFailed,
        });
        continue;
      }
      let result = YTn(value8, value6.name);
      result == null
        ? value4.set(value7, {
            status: 2,
            id: value7,
            label: value6.name,
            message: SFn.invalidFont,
          })
        : (items5.push(value7),
          items6.push(result),
          items7.push({
            kind: `font`,
            fileName: value6.name,
            fileContents: value8,
          }));
    }
    if (items7.length > 0)
      try {
        let value6 = await manager.ipc.request(`import-files`, items7);
        for (let number = 0; number < items5.length; number++) {
          let value7 = items6[number],
            value8 = value7.styles[0];
          value8.url = value6[number].fileURI;
          value4.set(items5[number], {
            status: 1,
            id: items5[number],
            family: value7.name,
            style: value8,
          });
        }
      } catch (error) {
        Mu(error);
        for (let number = 0; number < items5.length; number++)
          value4.set(items5[number], {
            status: 2,
            id: items5[number],
            label: items7[number].fileName,
            message: SFn.importFailed,
          });
      }
    setState3((arg12) => {
      let value6 = new Set();
      for (let value7 of arg12) value7.status === 1 && value6.add(value7.style.url);
      let items8 = [];
      for (let value7 of arg12) {
        let result = value4.get(value7.id);
        result == null
          ? items8.push(value7)
          : result.status === 1
            ? value6.has(result.style.url) || (value6.add(result.style.url), items8.push(result))
            : items8.push(result);
      }
      return items8;
    });
    let value5;
    for (let value6 of items3) {
      let result = value4.get(value6);
      if (result?.status === 1) {
        setState(void 0);
        setState2(result.family);
        return;
      }
      value5 ??= value6;
    }
    setState(value5);
  }
  async function handleAction2() {
    let value4 = await sNt({
      multiple: true,
      accept: xFn,
    });
    value4 != null && handleAction(Array.from(value4));
  }
  function handleAction3(arg1) {
    setState3((arg12) => arg12.filter((item) => item.id !== arg1));
  }
  function handleAction4(arg1) {
    setState3((arg12) => arg12.filter((item) => item.status !== 1 || item.family !== arg1));
  }
  function handleAction5(arg1, arg2) {
    let result = arg2.trim();
    result !== `` &&
      result !== arg1 &&
      (setState2(result),
      setState3((arg12) => {
        let items3 = [];
        for (let value4 of arg12)
          value4.status === 1 && value4.family === arg1
            ? items3.push({
                ...value4,
                family: result,
              })
            : items3.push(value4);
        return items3;
      }));
  }
  function handleAction6() {
    let items3 = [],
      value4 = new Map();
    for (let value5 of state3) {
      if (value5.status !== 1) continue;
      let result = value4.get(value5.family);
      result ??
        ((result = {
          name: value5.family,
          styles: [],
        }),
        value4.set(value5.family, result),
        items3.push(result));
      result.styles.push(value5.style);
    }
    manager.documentManager.document.fonts = items3;
    closeModal();
  }
  function handleAction7(arg1) {
    arg1.dataTransfer.types.includes(`Files`) &&
      (arg1.preventDefault(), (arg1.dataTransfer.dropEffect = `copy`), setIsDragging(true));
  }
  function handleAction8(arg1) {
    (arg1.relatedTarget instanceof Node && arg1.currentTarget.contains(arg1.relatedTarget)) ||
      setIsDragging(false);
  }
  function handleAction9(arg1) {
    arg1.dataTransfer.types.includes(`Files`) &&
      (arg1.preventDefault(), setIsDragging(false), handleAction(Array.from(arg1.dataTransfer.files)));
  }
  let items = [],
    value = new Map(),
    items2 = [],
    value2 = false;
  for (let value4 of state3)
    switch (value4.status) {
      case 1: {
        let result = value.get(value4.family);
        result ??
          ((result = {
            name: value4.family,
            entries: [],
          }),
          value.set(value4.family, result),
          items.push(result));
        result.entries.push(value4);
        break;
      }
      case 0:
        ((value2 = true), items2.push(value4));
        break;
      case 2:
        items2.push(value4);
        break;
      default:
        throw Error(`Unknown font entry: "${value4}"`);
    }
  for (let value4 of items) value4.entries.sort(NFn);
  let value3 = items[0];
  for (let value4 of items) value4.name === state2 && (value3 = value4);
  let uri = manager.documentManager.document.uri;
  return (
    <ModalContent
      className="flex h-[min(600px,calc(100vh-16px))] max-w-[min(800px,calc(100vw-16px))] flex-col gap-0 overflow-hidden p-0 !animate-none !duration-0"
      onDragOver={handleAction7}
      onDragLeave={handleAction8}
      onDrop={handleAction9}
    >
      <ModalHeader className="gap-1 space-y-0 border-b border-border px-6 py-5 pr-12 text-left">
        <ModalTitle className="text-base">
          <FormattedMessage id="properties.fonts.dialogTitle" defaultMessage="Custom Fonts" />
        </ModalTitle>
        <p className="text-xs text-muted-foreground">
          <FormattedMessage
            id="properties.fonts.documentOnly"
            defaultMessage="Fonts added here are only available in this document."
          />
        </p>
      </ModalHeader>
      <div className="relative flex min-h-0 flex-1 flex-col">
        {state3.length === 0 ? (
          <div className="flex min-h-0 flex-1 flex-col p-6">
            <FontDropZone isDragging={isDragging} />
          </div>
        ) : (
          <div className="flex min-h-0 flex-1 flex-col sm:flex-row">
            <div className="flex max-h-40 shrink-0 flex-col gap-0.5 overflow-y-auto border-b border-border p-2 sm:max-h-none sm:w-52 sm:border-r sm:border-b-0">
              {items.map((item) => (
                <FontFamilyRow
                  family={item}
                  selected={item === value3}
                  onSelect={setState2}
                  onRemove={handleAction4}
                  key={item.name}
                />
              ))}
              {items2.map((item) => (
                <FontImportRow
                  entry={item}
                  reveal={item.id === state}
                  onRemove={handleAction3}
                  key={item.id}
                />
              ))}
            </div>
            {value3 == null ? (
              <div className="flex-1" />
            ) : (
              <FontFamilyName
                family={value3}
                documentURI={uri}
                onRename={handleAction5}
                onRemoveStyle={handleAction3}
                key={value3.name}
              />
            )}
          </div>
        )}
        {isDragging && state3.length > 0 ? (
          <div className="pointer-events-none absolute inset-3 flex items-center justify-center rounded-xl border-2 border-dashed border-accent-active bg-background/90">
            <span className="text-sm font-medium text-accent-active">
              <FormattedMessage id="properties.fonts.dropToImport" defaultMessage="Drop to import" />
            </span>
          </div>
        ) : (
          void 0
        )}
      </div>
      <div className="flex items-center gap-2 border-t border-border px-6 py-3">
        <Button variant="outline" onClick={handleAction2}>
          <PlusIcon />
          <FormattedMessage id="properties.fonts.importFonts" defaultMessage="Import fonts" />
        </Button>
        <Button variant="ghost" className="ml-auto" onClick={closeModal}>
          <FormattedMessage id="properties.fonts.cancel" defaultMessage="Cancel" />
        </Button>
        <Button autoFocus disabled={value2} onClick={handleAction6}>
          <FormattedMessage id="properties.fonts.save" defaultMessage="Save" />
        </Button>
      </div>
    </ModalContent>
  );
}

function FontDropZone({ isDragging }) {
  return (
    <div
      className={classNames(
        `flex flex-1 flex-col items-center justify-center gap-1 rounded-xl border-2 border-dashed p-8 text-center`,
        isDragging ? `border-accent-active bg-accent-active/5` : `border-border`,
      )}
    >
      <p className="text-sm font-medium">
        <FormattedMessage id="properties.fonts.dropHint" defaultMessage="Drop font files here" />
      </p>
      <p className="max-w-[320px] text-xs text-muted-foreground">
        <FormattedMessage
          id="properties.fonts.formats"
          defaultMessage="Import custom fonts in .ttf, .otf, .woff, or .woff2 format."
        />
        {` `}
        <FormattedMessage
          id="properties.fonts.copiedNextToFile"
          defaultMessage="Local font files will be automatically copied next to your pen file."
        />
      </p>
    </div>
  );
}

function FontFamilyRow({ family, selected, onSelect, onRemove }) {
  let intl = useIntl();
  function handleAction() {
    onSelect(family.name);
  }
  function handleAction2() {
    onRemove(family.name);
  }
  return (
    <div
      ref={selected ? MFn : void 0}
      className={classNames(
        `group flex h-9 shrink-0 items-center rounded-md pr-1.5 transition-colors`,
        selected ? `bg-foreground/[0.08]` : `hover:bg-foreground/[0.04]`,
      )}
    >
      <button
        type="button"
        aria-pressed={selected}
        className="h-full min-w-0 flex-1 truncate rounded-md pr-2 pl-2.5 text-left text-sm outline-none focus-visible:focus-ring"
        onClick={handleAction}
      >
        {family.name}
      </button>
      <AlignmentButton
        icon={XIcon}
        className={selected ? void 0 : `hidden group-hover:flex [@media(hover:none)]:flex`}
        tooltip={intl.formatMessage({
          id: `properties.fonts.removeFamily`,
          defaultMessage: `Remove family`,
        })}
        onClick={handleAction2}
      />
    </div>
  );
}

function FontImportRow({ entry, reveal, onRemove }) {
  let intl = useIntl();
  function handleAction() {
    onRemove(entry.id);
  }
  let value, value2;
  switch (entry.status) {
    case 0:
      ((value = <LoaderCircleIcon className="size-4 shrink-0 animate-spin text-muted-foreground" />),
        (value2 = (
          <span className="truncate text-xs text-muted-foreground">
            <FormattedMessage id="properties.fonts.importing" defaultMessage="Importing…" />
          </span>
        )));
      break;
    case 2:
      ((value = <CircleAlertIcon className="size-4 shrink-0 text-red-600 dark:text-red-400" />),
        (value2 = (
          <span className="truncate text-xs text-red-600 dark:text-red-400">
            {intl.formatMessage(entry.message)}
          </span>
        )));
      break;
    default:
      throw Error(`Unknown font entry: "${entry}"`);
  }
  return (
    <div
      ref={reveal ? MFn : void 0}
      className="flex shrink-0 items-center gap-2 rounded-md py-1.5 pr-1 pl-2.5"
      title={entry.label}
    >
      {value}
      <div className="flex min-w-0 flex-1 flex-col">
        <span className="truncate text-sm">{entry.label}</span>
        {value2}
      </div>
      <AlignmentButton
        icon={XIcon}
        tooltip={intl.formatMessage({
          id: `properties.fonts.dismiss`,
          defaultMessage: `Dismiss`,
        })}
        onClick={handleAction}
      />
    </div>
  );
}

function FontFamilyName({ family, documentURI, onRename, onRemoveStyle }) {
  function handleAction(arg1) {
    onRename(family.name, arg1);
  }
  return (
    <div className="flex min-h-0 min-w-0 flex-1 flex-col gap-4 overflow-y-auto p-6">
      <PropertyInput
        wrapperClassName="-mx-2"
        className="h-8 text-base font-semibold hover:bg-control focus:bg-control"
        transparent
        draggable={false}
        value={family.name}
        onCommit={handleAction}
      />
      <div className="-mt-1 flex flex-col">
        {family.entries.map((item) => (
          <FontStyleRow entry={item} documentURI={documentURI} onRemove={onRemoveStyle} key={item.id} />
        ))}
      </div>
    </div>
  );
}

function FontStyleRow({ entry, documentURI, onRemove }) {
  let intl = useIntl(),
    style = entry.style,
    result = jFn(style.url, documentURI);
  function handleAction() {
    onRemove(entry.id);
  }
  return (
    <div className="group flex items-center gap-2 py-2">
      <div className="flex min-w-0 flex-1 flex-col gap-0.5" title={AFn(intl, style, result)}>
        <span className="truncate text-sm">{kFn(intl, style)}</span>
        <span className="truncate text-xs text-muted-foreground">{result}</span>
      </div>
      <AlignmentButton
        icon={XIcon}
        className="opacity-0 focus-visible:opacity-100 group-hover:opacity-100 [@media(hover:none)]:opacity-100"
        tooltip={intl.formatMessage({
          id: `properties.fonts.removeStyle`,
          defaultMessage: `Remove`,
        })}
        onClick={handleAction}
      />
    </div>
  );
}

function kFn(arg1, arg2) {
  let value = false;
  if (arg2.axes != null) for (let value2 of arg2.axes) value2.tag === `wght` && (value = true);
  return value
    ? arg1.formatMessage(
        {
          id: `properties.fonts.variableStyle`,
          defaultMessage: `{italic, select, true {Variable Italic} other {Variable}}`,
          description: `A font with a variable weight axis`,
        },
        {
          italic: arg2.italic === true ? `true` : `false`,
        },
      )
    : mU(arg1, arg2.weight ?? 400, arg2.italic === true ? `italic` : `normal`);
}

function AFn(arg1, arg2, arg3) {
  let items = [arg3];
  if (arg2.axes != null)
    for (let value of arg2.axes)
      items.push(
        arg1.formatMessage(
          {
            id: `properties.fonts.axisRange`,
            defaultMessage: `{axis} {start, number, ::group-off}–{end, number, ::group-off}`,
            description: `Variable font axis with its range, like Weight 100–900`,
          },
          {
            axis: $Tn(arg1, value.tag),
            start: value.start ?? 0,
            end: value.end ?? 0,
          },
        ),
      );
  return items.join(` · `);
}

function jFn(arg1, arg2) {
  if (arg2 == null) return arg1;
  let value = Fi.from(arg1)?.relativeTo(arg2);
  return value?.path ? value.decodedPath : arg1;
}

function MFn(arg1) {
  arg1?.scrollIntoView({
    block: `nearest`,
  });
}

function NFn(arg1, arg2) {
  let value = (arg1.style.weight ?? 400) - (arg2.style.weight ?? 400);
  return value === 0 ? Number(arg1.style.italic === true) - Number(arg2.style.italic === true) : value;
}

function FontPicker({ manager, onSelect, onClose, selectedFont }) {
  let ref = React.useRef(null),
    intl = useIntl(),
    [state, setState] = React.useState(``),
    [state2, setState2] = React.useState(null),
    fontManager = manager.skiaRenderer.fontManager,
    [state3, setState3] = React.useState(() => fontManager.getSupportedFontNames());
  React.useEffect(() => {
    function handleAction() {
      setState3(fontManager.getSupportedFontNames());
    }
    fontManager.events.on(`fontLibraryChanged`, handleAction);
    return () => {
      fontManager.events.off(`fontLibraryChanged`, handleAction);
    };
  }, [fontManager]);
  let memo = React.useMemo(
      () =>
        state2 === null
          ? state3.flatMap((item) => item.fonts)
          : state3.filter((item) => item.type === state2).flatMap((item) => item.fonts),
      [state3, state2],
    ),
    [state4] = React.useState(() => (selectedFont == null ? -1 : memo.indexOf(selectedFont))),
    [state5, setState4] = React.useState(state4),
    value = state3.find((item) => item.type === TXe.Document)?.fonts.length ?? 0,
    memo2 = React.useMemo(
      () =>
        new uW(memo, {
          keys: [`name`],
          threshold: 0.4,
        }),
      [memo],
    ),
    memo3 = React.useMemo(
      () => (state ? memo2.search(state).map((item) => item.item) : memo),
      [memo, memo2, state],
    ),
    callback = React.useCallback(
      (arg1) => {
        if (arg1.code === `ArrowUp` || arg1.code === `ArrowDown`) {
          let result = d3(0, arg1.code === `ArrowUp` ? state5 - 1 : state5 + 1, memo3.length - 1);
          setState4(result);
          ref.current?.scrollIntoView({
            index: result,
          });
          let value2 = memo3[result];
          value2 && onSelect(value2);
        }
        if (arg1.code === `Enter`) {
          arg1.preventDefault();
          arg1.stopPropagation();
          let value2 = state5 >= 0 ? memo3[state5] : void 0;
          value2 && onSelect(value2);
          onClose();
        }
      },
      [state5, memo3, onSelect, onClose],
    ),
    callback2 = React.useCallback((arg1) => {
      arg1.preventDefault();
    }, []);
  return (
    <div className="flex flex-col h-[400px]" role="listbox">
      <input
        autoFocus
        type="text"
        placeholder={intl.formatMessage({
          id: `properties.fonts.searchPlaceholder`,
          defaultMessage: `Search fonts...`,
        })}
        className="h-8 shrink-0 px-3 text-xxs border-b border-border bg-transparent focus:outline-none"
        value={state}
        onChange={(event) => {
          setState4(0);
          ref.current?.scrollToIndex(0);
          setState(event.target.value);
        }}
        onKeyDown={callback}
      />
      <div className="px-3 py-1.5 border-b border-border">
        <ToggleGroup>
          <ToolbarToggle
            active={state2 === null}
            onMouseDown={callback2}
            onClick={() => {
              setState4(0);
              ref.current?.scrollToIndex(0);
              setState2(null);
            }}
          >
            <FormattedMessage id="properties.fonts.allFonts" defaultMessage="All Fonts" />
          </ToolbarToggle>
          <ToolbarToggle
            active={state2 === TXe.Document}
            onMouseDown={callback2}
            onClick={() => {
              setState4(0);
              ref.current?.scrollToIndex(0);
              setState2(TXe.Document);
            }}
          >
            <FormattedMessage id="properties.fonts.customFonts" defaultMessage="Custom Fonts" />
          </ToolbarToggle>
        </ToggleGroup>
      </div>
      <div className="px-3 pt-1.5 pb-1 flex gap-1">
        <PropertyButton
          className="flex-1"
          onMouseDown={callback2}
          onClick={() => {
            wL.emit(`openModal`, <FontsDialog manager={manager} />);
          }}
        >
          {value === 0 ? (
            <FormattedMessage id="properties.fonts.addCustomFonts" defaultMessage="Add custom fonts" />
          ) : (
            <FormattedMessage
              id="properties.fonts.manageCustomFonts"
              defaultMessage="Manage custom fonts"
            />
          )}
        </PropertyButton>
      </div>
      <VirtualList
        ref={ref}
        totalCount={memo3.length}
        initialTopMostItemIndex={Math.max(state4, 0)}
        itemContent={(arg1) => {
          let value2 = memo3[arg1],
            value3 = value2 === selectedFont;
          return (
            <button
              type="button"
              role="option"
              aria-selected={value3}
              className={`w-full h-7 px-3 text-left text-xxs transition-colors flex items-center justify-between ${arg1 === state5 ? `bg-foreground/[0.08]` : `hover:bg-foreground/[0.04]`}`}
              onMouseDown={callback2}
              onClick={() => {
                setState4(arg1);
                onSelect(value2);
              }}
            >
              <span>{value2.name}</span>
              <span className="flex items-center gap-1 ml-auto shrink-0">
                {value3 && <CheckIcon className="w-4 h-4" />}
              </span>
            </button>
          );
        }}
      />
    </div>
  );
}

var NG = defineMessages({
  left: {
    id: `properties.typography.alignLeft`,
    defaultMessage: `Align Left`,
  },
  center: {
    id: `properties.typography.alignCenter`,
    defaultMessage: `Align Center`,
  },
  right: {
    id: `properties.typography.alignRight`,
    defaultMessage: `Align Right`,
  },
  justify: {
    id: `properties.typography.justify`,
    defaultMessage: `Justify`,
  },
  top: {
    id: `properties.typography.alignTop`,
    defaultMessage: `Align Top`,
  },
  middle: {
    id: `properties.typography.alignMiddle`,
    defaultMessage: `Align Middle`,
  },
  bottom: {
    id: `properties.typography.alignBottom`,
    defaultMessage: `Align Bottom`,
  },
});
var FFn = [
  {
    value: `left`,
    icon: TextAlignStartIcon,
    label: NG.left,
    action: mgt,
  },
  {
    value: `center`,
    icon: TextAlignCenterIcon,
    label: NG.center,
    action: hgt,
  },
  {
    value: `right`,
    icon: TextAlignEndIcon,
    label: NG.right,
    action: ggt,
  },
  {
    value: `justify`,
    icon: TextAlignJustifyIcon,
    label: NG.justify,
    action: _gt,
  },
];
var IFn = [
  {
    value: `top`,
    icon: qUt,
    label: NG.top,
  },
  {
    value: `middle`,
    icon: PenGlyph11,
    label: NG.middle,
  },
  {
    value: `bottom`,
    icon: PUt,
    label: NG.bottom,
  },
];
function LFn(arg1) {
  return arg1 + 1;
}

function RFn(arg1) {
  let value;
  if (arg1 == null) value = iw;
  else if (arg1 instanceof bT) value = arg1;
  else {
    let result = VH(arg1);
    result != null &&
      (value = {
        amount: result,
        unit: arg1.endsWith(`%`) ? tEn.Percent : tEn.Pixels,
      });
  }
  return value;
}

export { FFn, FontPicker, FontsDialog, IFn, LFn, RFn };
