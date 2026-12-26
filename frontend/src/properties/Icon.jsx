import {
  CheckIcon,
  FormattedMessage,
  J,
  JEn,
  KEn,
  Popover,
  PropertyGroup,
  PropertyLabel,
  PropertyPopover,
  PropertyRow,
  PropertySelect,
  React,
  SceneGraph,
  T6,
  ToolbarChoice,
  Tooltip,
  VirtualGrid,
  d3,
  lb,
  qEn,
  rw,
  uW,
  useIntl,
  useProperty,
  useSceneManager,
  zH,
} from "../runtime.js";

function IconPicker({ manager, family, onClick, selectedIconName }) {
  let intl = useIntl(),
    ref = React.useRef(null),
    [state, setState] = React.useState(``),
    [state2, setState2] = React.useState(-1),
    memo = React.useMemo(() => {
      let result = manager.iconManager.lookupIconSet(family);
      if (result)
        return new uW(result.list, {
          keys: [`name`],
          threshold: 0.4,
        });
    }, [family, manager]),
    memo2 = React.useMemo(
      () =>
        state
          ? (memo?.search(state).map((arg1) => arg1.item) ?? [])
          : (manager.iconManager.lookupIconSet(family)?.list ?? []),
      [memo, family, state, manager],
    ),
    memo3 = React.useMemo(() => {
      let result = manager.skiaRenderer.fontManager.matchFont(family, 200, false);
      result && manager.skiaRenderer.fontManager.loadFont(result);
      return result;
    }, [family, manager]),
    callback = React.useCallback(
      (arg1) => {
        if (arg1.code === `ArrowUp`) {
          arg1.preventDefault();
          let result = d3(0, state2 - 6, memo2.length - 1);
          setState2(result);
          ref.current?.scrollToIndex({
            index: result,
            behavior: `auto`,
          });
        } else if (arg1.code === `ArrowDown`) {
          arg1.preventDefault();
          let result = d3(0, state2 + 6, memo2.length - 1);
          setState2(result);
          ref.current?.scrollToIndex({
            index: result,
            behavior: `auto`,
          });
        } else if (arg1.code === `ArrowLeft`) {
          arg1.preventDefault();
          let result = d3(0, state2 - 1, memo2.length - 1);
          setState2(result);
          ref.current?.scrollToIndex({
            index: result,
            behavior: `auto`,
          });
        } else if (arg1.code === `ArrowRight`) {
          arg1.preventDefault();
          let result = d3(0, state2 + 1, memo2.length - 1);
          setState2(result);
          ref.current?.scrollToIndex({
            index: result,
            behavior: `auto`,
          });
        }
        if (arg1.code === `Enter` && state2 >= 0) {
          arg1.preventDefault();
          arg1.stopPropagation();
          let value = memo2[state2];
          value && onClick(value.name);
        }
      },
      [state2, memo2, onClick],
    ),
    callback2 = React.useCallback((arg1) => {
      (arg1.code === `ArrowUp` ||
        arg1.code === `ArrowDown` ||
        arg1.code === `ArrowLeft` ||
        arg1.code === `ArrowRight`) &&
        arg1.preventDefault();
    }, []);
  return memo3 ? (
    <div className="flex flex-col" onKeyDown={callback} role="listbox">
      <input
        ref={(element) => {
          element?.focus();
        }}
        type="text"
        placeholder={intl.formatMessage({
          id: `properties.icon.searchPlaceholder`,
          defaultMessage: `Search icons...`,
        })}
        className="h-8 shrink-0 px-3 text-xxs border-b border-border bg-transparent focus:outline-none"
        value={state}
        onChange={(event) => {
          setState2(0);
          ref.current?.scrollToIndex({
            index: 0,
            behavior: `auto`,
          });
          setState(event.target.value);
        }}
        onKeyDown={callback2}
      />
      <div className="text-xs text-muted-foreground px-3 py-1 border-b border-border">
        {memo2.length}
        {` `}
        {memo2.length === 1 ? `icon` : `icons`}
      </div>
      <VirtualGrid
        ref={ref}
        style={{
          height: `300px`,
          width: `320px`,
        }}
        totalCount={memo2.length}
        listClassName="grid grid-cols-6 gap-1 p-2"
        itemClassName="flex"
        itemContent={(arg1) => {
          let value = memo2[arg1],
            value2 = value.name === selectedIconName,
            value3 = arg1 === state2;
          return (
            <Tooltip content={value.name}>
              <button
                type="button"
                className={`relative w-10 h-10 flex items-center justify-center rounded-sm transition-colors ${value3 ? `bg-foreground/[0.08]` : `hover:bg-foreground/[0.04]`} ${value2 ? `ring-1 ring-accent-active` : ``}`}
                onClick={() => onClick(value.name)}
                onMouseEnter={() => setState2(arg1)}
              >
                <span
                  style={{
                    fontFamily: memo3.key,
                  }}
                  className="text-2xl leading-none"
                >
                  {value.codepoint == null ? value.name : String.fromCodePoint(value.codepoint)}
                </span>
                {value2 && <CheckIcon className="absolute top-0.5 right-0.5 w-3 h-3 text-blue-500" />}
              </button>
            </Tooltip>
          );
        }}
      />
    </div>
  ) : (
    <div className="p-4 text-sm text-red-500">
      <FormattedMessage
        id="properties.icon.loadFailed"
        defaultMessage="Failed to load {family}."
        values={{
          family,
        }}
      />
    </div>
  );
}

var ePn = [
  {
    value: `Material Symbols Outlined`,
    label: `Material Symbols Outlined`,
  },
  {
    value: `Material Symbols Rounded`,
    label: `Material Symbols Rounded`,
  },
  {
    value: `Material Symbols Sharp`,
    label: `Material Symbols Sharp`,
  },
  {
    value: `feather`,
    label: `feather`,
  },
  {
    value: `lucide`,
    label: `lucide`,
  },
  {
    value: `phosphor`,
    label: `phosphor`,
  },
];
function IconSection() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    [value, value2] = useProperty(KEn),
    [value3, value4] = useProperty(qEn),
    [value5, value6] = useProperty(JEn),
    value7 = value3 === rw ? void 0 : sceneManager.iconManager.lookupIconSet(value3);
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.icon.title`,
          defaultMessage: `Icon`,
        })}
      />
      <Popover>
        <PropertyLabel>
          {value === rw
            ? intl.formatMessage({
                id: `properties.icon.mixed`,
                defaultMessage: `Mixed`,
              })
            : value ||
              intl.formatMessage({
                id: `properties.icon.selectIcon`,
                defaultMessage: `Select icon...`,
              })}
        </PropertyLabel>
        <PropertyPopover className="w-auto p-0" side="right">
          {value3 !== rw && (
            <IconPicker
              manager={sceneManager}
              family={value3}
              onClick={value2}
              selectedIconName={value === rw ? void 0 : value}
            />
          )}
        </PropertyPopover>
      </Popover>
      <PropertySelect
        placeholder={intl.formatMessage({
          id: `properties.icon.font`,
          defaultMessage: `Font`,
          description: `Icon font family`,
        })}
        value={value3}
        options={ePn}
        onChange={value4}
      />
      {value7?.variableWeights && (
        <ToolbarChoice
          label={intl.formatMessage({
            id: `properties.icon.weight`,
            defaultMessage: `Weight`,
            description: `Icon stroke weight`,
          })}
          notches
          min={100}
          max={700}
          step={100}
          value={value5}
          onValueChange={value6}
          disabled={value5 === rw}
        />
      )}
    </PropertyGroup>
  );
}

function addIconToElement(sceneManager, node, family, iconName) {
  if (!node || node.destroyed || sceneManager.scenegraph.isReadonly) return;
  let bounds = node.localBounds(),
    size = 24,
    width = bounds?.width ?? 0,
    height = bounds?.height ?? 0,
    x = (width - size) / 2,
    y = (height - size) / 2,
    parent = node;
  if (node.type !== `frame`) {
    parent = node.parent ?? sceneManager.activePage;
    x += node.properties.resolved.x ?? 0;
    y += node.properties.resolved.y ?? 0;
  }
  let update = sceneManager.scenegraph.beginUpdate();
  if (!update) return;
  let icon = sceneManager.scenegraph.createAndInsertNode(
    update,
    SceneGraph.createUniqueID(),
    `icon`,
    lb(`icon`, {
      x,
      y,
      width: size,
      height: size,
      iconFontName: iconName,
      iconFontFamily: family,
      fills: [
        {
          type: T6.Color,
          enabled: true,
          color: `#18181b`,
        },
      ],
    }),
    parent,
  );
  sceneManager.trackCreatedNodes([icon], `inspector`);
  sceneManager.scenegraph.commitBlock(update, {
    undo: true,
  });
  sceneManager.selectionManager.selectNode(icon);
}
function useCanGiveElementIcon() {
  let sceneManager = useSceneManager(),
    [state, setState] = React.useState(false);
  React.useEffect(() => {
    let handleAction = () => {
      let node = sceneManager.selectionManager.getSingleSelectedNode();
      setState(
        !!node &&
          node.type !== `page` &&
          node.type !== `variants` &&
          !sceneManager.scenegraph.isReadonly,
      );
    };
    sceneManager.eventEmitter.on(`selectionChangeDebounced`, handleAction);
    handleAction();
    return () => {
      sceneManager.eventEmitter.off(`selectionChangeDebounced`, handleAction);
    };
  }, [sceneManager]);
  return state;
}
function ElementIconSection() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    [family, setFamily] = React.useState(`lucide`);
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.icon.title`,
          defaultMessage: `Icon`,
        })}
      />
      <Popover>
        <PropertyLabel>
          {intl.formatMessage({
            id: `properties.icon.selectIcon`,
            defaultMessage: `Select icon...`,
          })}
        </PropertyLabel>
        <PropertyPopover className="w-auto p-0" side="right">
          <IconPicker
            manager={sceneManager}
            family={family}
            onClick={(iconName) =>
              addIconToElement(
                sceneManager,
                sceneManager.selectionManager.getSingleSelectedNode(),
                family,
                iconName,
              )
            }
            selectedIconName=""
          />
        </PropertyPopover>
      </Popover>
      <PropertySelect
        placeholder={intl.formatMessage({
          id: `properties.icon.font`,
          defaultMessage: `Font`,
          description: `Icon font family`,
        })}
        value={family}
        options={ePn}
        onChange={setFamily}
      />
    </PropertyGroup>
  );
}
function IconSectionPanel() {
  let sceneManager = useSceneManager(),
    node = sceneManager.selectionManager.getSingleSelectedNode();
  return node?.type === `icon` ? <IconSection /> : <ElementIconSection />;
}
var nPn = {
  name: `Icon`,
  useAvailable() {
    let iconSupported = zH(J.iconFontName),
      canGiveElementIcon = useCanGiveElementIcon();
    return iconSupported || canGiveElementIcon;
  },
  Panel: IconSectionPanel,
};
var rPn = [
  [`top-left`, `top-center`, `top-right`],
  [`middle-left`, `middle-center`, `middle-right`],
  [`bottom-left`, `bottom-center`, `bottom-right`],
];

export { nPn, rPn };
