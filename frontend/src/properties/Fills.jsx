import {
  AlignmentButton,
  ColorSwatch,
  EffectGrip,
  FillFields,
  Fkn,
  FormattedMessage,
  HCn,
  J,
  J4,
  LoaderCircleIcon,
  Logger,
  MinusIcon,
  Mu,
  Nln,
  OU,
  PlusIcon,
  Popover,
  PopoverAnchor,
  PropertyGroup,
  PropertyInput,
  PropertyPopover,
  PropertyRow,
  Qj,
  React,
  RowActions,
  T6,
  VH,
  VisibilityControl,
  W9,
  bT,
  classNames,
  d3,
  dQe,
  defineMessages,
  dpt,
  fpt,
  gU,
  mpt,
  n6,
  rw,
  t6,
  t7,
  u6,
  useIntl,
  useProperty,
  useSceneManager,
  zH,
} from "../runtime.js";

var fillSectionLogger = new Logger(`editor:FillSection`);
function Ikn(arg1) {
  let result = arg1.stops
      .toSorted((arg12, arg2) => arg12.position - arg2.position)
      .map((item) => `${item.color} ${d3(0, item.position * 100, 100).toFixed(1)}%`)
      .join(`, `),
    value = arg1.center[0] * 100,
    value2 = arg1.center[1] * 100,
    value3 = arg1.rotationDegrees * -1;
  switch (arg1.type) {
    case T6.LinearGradient:
      return `linear-gradient(${value3}deg, ${result})`;
    case T6.RadialGradient:
      return `radial-gradient(circle at ${value}% ${value2}%, ${result})`;
    case T6.AngularGradient:
      return `conic-gradient(from ${value3}deg at ${value}% ${value2}%, ${result})`;
    default: {
      let type = arg1.type;
      fillSectionLogger.error(`Unknown gradient type: "${type}"`);
      return ``;
    }
  }
}

function Lkn(arg1) {
  if (arg1.points.length === 0) return ``;
  if (arg1.points.length === 1) return arg1.points[0].color;
  let items = [...new Set(arg1.points.map((item) => item.color))];
  return `linear-gradient(90deg, ${items.map((item, index) => `${item} ${((index / (items.length - 1)) * 100).toFixed(1)}%`).join(`, `)})`;
}

function FillSwatch({ fill, onMouseDown }) {
  let sceneManager = useSceneManager(),
    type = fill.type,
    value;
  switch (type) {
    case T6.Color:
      value = <ColorSwatch color={fill.color} className="size-full rounded-[4px]" />;
      break;
    case T6.LinearGradient:
    case T6.RadialGradient:
    case T6.AngularGradient:
      value = (
        <div
          className="size-full rounded-[4px] ring-1 ring-inset ring-foreground/[0.08]"
          style={{
            background: Ikn(fill),
          }}
        />
      );
      break;
    case T6.MeshGradient:
      value = (
        <div
          className="size-full rounded-[4px] ring-1 ring-inset ring-foreground/[0.08]"
          style={{
            background: Lkn(fill),
          }}
        />
      );
      break;
    case T6.Image:
      value = J4(fill.url) ? (
        <div className="size-full flex items-center justify-center rounded-[4px] ring-1 ring-inset ring-foreground/[0.08]">
          <span className="size-1.5 rounded-full bg-amber-500" />
        </div>
      ) : sceneManager.assetManager.producerFor(fill.url) == null ? (
        <div className="size-full rounded-[4px] ring-1 ring-inset ring-foreground/[0.08]" />
      ) : (
        <div className="size-full flex items-center justify-center">
          <LoaderCircleIcon className="size-3 animate-spin text-muted-foreground" />
        </div>
      );
      break;
    case T6.Shader:
      value = <div className="size-full rounded-[4px] ring-1 ring-inset ring-foreground/[0.08]" />;
  }
  return (
    <div
      onMouseDown={(event) => {
        event.preventDefault();
        event.stopPropagation();
        onMouseDown?.();
      }}
      className="w-4 h-4"
    >
      {value}
    </div>
  );
}

var $U = defineMessages({
  linear: {
    id: `properties.fill.linear`,
    defaultMessage: `Linear`,
  },
  radial: {
    id: `properties.fill.radial`,
    defaultMessage: `Radial`,
  },
  angular: {
    id: `properties.fill.angular`,
    defaultMessage: `Angular`,
  },
  image: {
    id: `properties.fill.image`,
    defaultMessage: `Image`,
  },
  waiting: {
    id: `properties.fill.waiting`,
    defaultMessage: `Waiting`,
    description: `Image fill whose generation is waiting for quota`,
  },
  mesh: {
    id: `properties.fill.mesh`,
    defaultMessage: `Mesh`,
  },
  unknown: {
    id: `properties.fill.unknown`,
    defaultMessage: `Unknown`,
  },
});
function zkn(arg1, arg2) {
  let type = arg1.type;
  switch (type) {
    case T6.Color:
      return arg1.color;
    case T6.LinearGradient:
      return arg2.formatMessage($U.linear);
    case T6.RadialGradient:
      return arg2.formatMessage($U.radial);
    case T6.AngularGradient:
      return arg2.formatMessage($U.angular);
    case T6.Image:
      return arg2.formatMessage(J4(arg1.url) ? $U.waiting : $U.image);
    case T6.MeshGradient:
      return arg2.formatMessage($U.mesh);
    case T6.Shader:
      return t7(arg1.url);
    default: {
      let value = type;
      fillSectionLogger.error(`Unknown fill type: "${value}"`);
      return arg2.formatMessage($U.unknown);
    }
  }
}

function Bkn(arg1) {
  let type = arg1.type;
  switch (type) {
    case T6.Color:
      return Math.round(u6(arg1.color)[3] * 100);
    case T6.LinearGradient:
    case T6.RadialGradient:
    case T6.AngularGradient:
    case T6.Image:
    case T6.MeshGradient:
    case T6.Shader:
      return arg1.opacityPercent;
    default: {
      let value = type;
      fillSectionLogger.error(`Unknown fill type: "${value}"`);
      return 100;
    }
  }
}

function FillRow({
  fills,
  index,
  onCommit,
  openFillEditor,
  closeFillEditor,
  isEditing,
  theme,
  isSelected,
  showGrip,
  isDragging,
  dropPosition,
  reorderItemProps,
  dragHandleProps,
}) {
  let intl = useIntl(),
    memo = React.useMemo(
      () => ({
        value: fills.value[index],
        resolved: fills.resolved[index],
      }),
      [fills, index],
    ),
    callback = React.useCallback(
      (arg1, arg2) => {
        let items = [...fills.value];
        items[index] = arg1;
        onCommit(items, arg2);
      },
      [fills, index, onCommit],
    ),
    callback2 = React.useCallback(() => {
      let items = [...fills.value];
      items.splice(index, 1);
      onCommit(items);
    }, [fills, index, onCommit]),
    memo2 = React.useMemo(
      () => (
        <FillSwatch
          fill={memo.resolved}
          onMouseDown={() => {
            openFillEditor(index);
          }}
        />
      ),
      [memo, openFillEditor, index],
    ),
    value = memo.value.type === T6.Color && memo.value.color instanceof bT;
  return (
    <EffectGrip
      isEditing={isEditing}
      isSelected={isSelected}
      showGrip={showGrip}
      isDragging={isDragging}
      dropPosition={dropPosition}
      itemProps={reorderItemProps}
      handleProps={dragHandleProps}
      closeEditor={closeFillEditor}
    >
      <div
        className={classNames(
          `flex-1 flex min-w-0 relative z-10 rounded-sm has-[[data-slot=input]:focus-visible]:focus-ring`,
          !memo.resolved.enabled && `opacity-40`,
        )}
      >
        {memo.value.type === T6.Color ? (
          <PropertyInput
            draggable={false}
            wrapperClassName="w-full min-w-0"
            className={classNames(
              `pr-4 focus-visible:outline-none`,
              value ? `rounded-sm` : `rounded-l-sm rounded-r-none`,
            )}
            readOnly={memo.resolved.type !== T6.Color}
            icon={memo2}
            displayVariableName
            value={{
              value: memo.value.color,
              resolved: n6(memo.resolved.color),
            }}
            variables="color"
            theme={theme}
            onCommit={(event, arg2) => {
              let color = memo.resolved.color,
                value2;
              value2 = typeof event == `string` ? dQe(event, color) : (event ?? color);
              value2 != null &&
                callback(
                  {
                    ...memo.value,
                    color: value2,
                  },
                  arg2,
                );
            }}
          />
        ) : (
          <PropertyInput
            draggable={false}
            wrapperClassName="w-full min-w-0"
            className={value ? `rounded-sm` : `rounded-l-sm rounded-r-none`}
            onMouseDown={() => {
              openFillEditor(index);
            }}
            readOnly
            icon={memo2}
            value={zkn(memo.resolved, intl)}
          />
        )}
        {!value && (
          <PropertyInput
            wrapperClassName="border-l border-control-separator"
            className="w-12 pl-1.5 pr-5 rounded-r-sm rounded-l-none focus-visible:outline-none"
            allowArrowKeysChange
            stepDistance={10}
            letter="%"
            iconPosition="right"
            value={Bkn(memo.resolved)}
            onCommit={(event, arg2) => {
              let result = VH(event);
              if (result != null) {
                let type = memo.value.type;
                switch (type) {
                  case T6.LinearGradient:
                  case T6.RadialGradient:
                  case T6.AngularGradient:
                  case T6.Image:
                  case T6.MeshGradient:
                  case T6.Shader: {
                    let options = {
                      ...memo.value,
                    };
                    options.opacityPercent = d3(0, result, 100);
                    callback(options, arg2);
                    break;
                  }
                  case T6.Color: {
                    let result2 = u6(memo.resolved.color);
                    result2[3] = d3(0, result / 100, 1);
                    callback(
                      {
                        ...memo.value,
                        color: t6(result2),
                      },
                      arg2,
                    );
                    break;
                  }
                  default: {
                    let value2 = type;
                    fillSectionLogger.error(`Unknown fill type: "${value2}"`);
                    break;
                  }
                }
              }
            }}
          />
        )}
      </div>
      <RowActions className="relative z-10">
        <VisibilityControl
          value={memo.value.enabled ?? true}
          resolved={memo.resolved.enabled}
          onCommit={(event, arg2) => {
            callback(
              {
                ...memo.value,
                enabled: event ?? memo.resolved.enabled,
              },
              arg2,
            );
          }}
        />
        <AlignmentButton
          icon={MinusIcon}
          tooltip={intl.formatMessage({
            id: `properties.fill.removeFill`,
            defaultMessage: `Remove fill`,
          })}
          onClick={callback2}
        />
      </RowActions>
    </EffectGrip>
  );
}

function FillsList({ fills, property, theme, onCommit }) {
  let sceneManager = useSceneManager(),
    intl = useIntl(),
    ref = React.useRef(null),
    [index, setIndex] = React.useState(null),
    value = fills === rw ? void 0 : fills.value,
    callback = React.useCallback(
      (arg1, arg2) =>
        fpt(
          arg2,
          W9(
            {
              fills: arg1,
            },
            sceneManager,
          ),
        ),
      [sceneManager],
    ),
    callback2 = React.useCallback(
      (arg1, arg2) => {
        if (fills === rw || !arg1.types.includes(`text/html`)) return;
        let value3;
        try {
          value3 = dpt(arg1.getData(`text/html`));
        } catch (error) {
          fillSectionLogger.error(`Failed to read pasted fills:`, error);
          Mu(error);
          return;
        }
        if (value3 == null) return;
        let result2 = sceneManager.scenegraph.beginUpdate();
        if (result2)
          try {
            let fills2 = mpt(value3, sceneManager, result2).fills;
            if (fills2 == null || fills2.length === 0) {
              sceneManager.scenegraph.rollbackBlock(result2);
              return;
            }
            let items = [...fills.value];
            items.splice(arg2, 0, ...fills2);
            onCommit(items, result2);
            sceneManager.scenegraph.commitBlock(result2, {
              undo: true,
            });
            Nln(sceneManager, result2.changedProperties);
            return fills2.length;
          } catch (error) {
            sceneManager.scenegraph.rollbackBlock(result2);
            fillSectionLogger.error(`Error during property paste operation:`, error);
            Qj.error(
              intl.formatMessage({
                id: `properties.fill.pasteFailed`,
                defaultMessage: `Failed to paste from clipboard.`,
              }),
            );
            Mu(error);
            return;
          }
      },
      [fills, sceneManager, onCommit, intl],
    ),
    result = HCn({
      containerRef: ref,
      items: value,
      reversed: true,
      onChange: React.useCallback(
        (arg1) => {
          setIndex(null);
          onCommit(arg1);
        },
        [onCommit],
      ),
      onCopy: callback,
      onPaste: callback2,
    }),
    callback3 = React.useCallback(
      (arg1) => {
        fills !== rw && (index === arg1 ? setIndex(null) : (result.selectIndex(arg1), setIndex(arg1)));
      },
      [fills, result, index],
    ),
    callback4 = React.useCallback(() => {
      setIndex(null);
    }, []),
    callback5 = React.useCallback(() => {
      index != null && Fkn(sceneManager, index) && setIndex(null);
    }, [sceneManager, index]),
    callback6 = React.useCallback(
      (arg1, arg2, arg3) => {
        if (fills === rw || index == null) return;
        let items = [...fills.value];
        items[index] = arg1;
        onCommit(items, arg2, arg3);
      },
      [fills, index, onCommit],
    ),
    memo = React.useMemo(() => {
      if (!(fills === rw || index == null || index >= fills.value.length))
        return {
          value: fills.value[index],
          resolved: fills.resolved[index],
        };
    }, [fills, index]),
    value2;
  if (fills === rw)
    value2 = (
      <div className="text-xxs text-center text-muted-foreground py-0.5">
        <FormattedMessage id="properties.fill.mixed" defaultMessage="Mixed fills" />
      </div>
    );
  else if (fills.value.length > 0) {
    value2 = [];
    for (let value3 = fills.value.length - 1; value3 >= 0; value3--)
      value2.push(
        <FillRow
          isEditing={index === value3}
          isSelected={result.isSelected(value3)}
          showGrip={fills.value.length > 1}
          isDragging={result.isDragging(value3)}
          dropPosition={result.getDropPosition(value3)}
          reorderItemProps={result.getItemProps(value3)}
          dragHandleProps={result.getHandleProps(value3)}
          fills={fills}
          index={value3}
          onCommit={onCommit}
          openFillEditor={callback3}
          closeFillEditor={callback4}
          theme={theme}
          key={value3}
        />,
      );
  }
  return value2 ? (
    <Popover
      open={index != null}
      onOpenChange={(event) => {
        event || callback4();
      }}
      modal={false}
    >
      <PopoverAnchor asChild>
        <div ref={ref} tabIndex={-1} className="flex flex-col min-w-0 -my-0.5 outline-none">
          {value2}
        </div>
      </PopoverAnchor>
      <PropertyPopover
        data-sortable-surface
        className="w-[264px] p-0 !animate-none"
        onOpenAutoFocus={(event) => event.preventDefault()}
        onInteractOutside={(event) => {
          let target = event.detail.originalEvent.target;
          ((target != null && ref.current?.contains(target)) ||
            (event.currentTarget instanceof Element &&
              event.currentTarget.closest(`[data-pencil-canvas-container]`))) &&
            event.preventDefault();
        }}
      >
        {memo && index != null && (
          <FillFields
            fill={memo}
            property={property}
            index={index}
            theme={theme}
            onCommit={callback6}
            onUseAsEffect={property === `fills` ? callback5 : void 0}
          />
        )}
      </PropertyPopover>
    </Popover>
  ) : null;
}

function FillSection() {
  let intl = useIntl(),
    result = OU(),
    [value, value2] = useProperty(gU),
    callback = React.useCallback(() => {
      let value3 = value === rw ? [] : [...value.value];
      value3.push({
        type: T6.Color,
        enabled: true,
        color: value === rw || value3.length === 0 ? `#d9d9d9ff` : `#00000033`,
      });
      value2(value3);
    }, [value, value2]);
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.fill.title`,
          defaultMessage: `Fill`,
        })}
      >
        <AlignmentButton
          icon={PlusIcon}
          tooltip={intl.formatMessage({
            id: `properties.fill.addFill`,
            defaultMessage: `Add fill`,
          })}
          onClick={callback}
        />
      </PropertyRow>
      <FillsList fills={value} property="fills" theme={result} onCommit={value2} />
    </PropertyGroup>
  );
}

var Wkn = {
  name: `Fill`,
  useAvailable() {
    return zH(J.fills);
  },
  Panel: FillSection,
};

export { FillsList, Wkn };
