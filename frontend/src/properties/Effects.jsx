import {
  AlignmentButton,
  BlendModePicker,
  ColorInput,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
  EffectGrip,
  FieldLabel,
  FormattedMessage,
  HCn,
  J,
  Logger,
  MinusIcon,
  Mu,
  Nln,
  OU,
  PenGlyph1,
  PenGlyph42,
  PenGlyph61,
  PenGlyph62,
  PenGlyph63,
  PenGlyph64,
  PenGlyph65,
  PlusIcon,
  Popover,
  PopoverAnchor,
  PropertyGroup,
  PropertyInput,
  PropertyPopover,
  PropertyRow,
  PropertySection,
  PropertySelect,
  Qj,
  React,
  RowActions,
  ShaderEditor,
  VH,
  VisibilityControl,
  W9,
  _U,
  bT,
  classNames,
  defineMessages,
  dpt,
  fpt,
  mpt,
  rw,
  t6,
  t7,
  useIntl,
  useProperty,
  useSceneManager,
  v6,
  zH,
} from "../runtime.js";

var effectsSectionLogger = new Logger(`editor:EffectsSection`);
var GU = defineMessages({
  dropShadow: {
    id: `properties.effects.dropShadow`,
    defaultMessage: `Drop Shadow`,
  },
  innerShadow: {
    id: `properties.effects.innerShadow`,
    defaultMessage: `Inner Shadow`,
  },
  layerBlur: {
    id: `properties.effects.layerBlur`,
    defaultMessage: `Layer Blur`,
  },
  backgroundBlur: {
    id: `properties.effects.backgroundBlur`,
    defaultMessage: `Background Blur`,
  },
  shader: {
    id: `properties.effects.shader`,
    defaultMessage: `Shader`,
  },
  glass: {
    id: `properties.effects.glass`,
    defaultMessage: `Glass`,
  },
  unknown: {
    id: `properties.effects.unknown`,
    defaultMessage: `Unknown`,
  },
});
function LOn(arg1) {
  switch (arg1) {
    case v6.DropShadow:
      return GU.dropShadow;
    case v6.InnerShadow:
      return GU.innerShadow;
    case v6.LayerBlur:
      return GU.layerBlur;
    case v6.BackgroundBlur:
      return GU.backgroundBlur;
    case v6.Shader:
      return GU.shader;
    case v6.Glass:
      return GU.glass;
    default: {
      let value = arg1;
      effectsSectionLogger.error(`Unknown effect type: "${value}"`);
      return GU.unknown;
    }
  }
}

function EffectIcon({ type }) {
  switch (type) {
    case v6.DropShadow:
      return <PenGlyph62 className="shrink-0" />;
    case v6.InnerShadow:
      return <PenGlyph63 className="shrink-0" />;
    case v6.LayerBlur:
      return <PenGlyph61 className="shrink-0" />;
    case v6.BackgroundBlur:
      return <PenGlyph64 className="shrink-0" />;
    case v6.Shader:
      return <PenGlyph42 className="shrink-0" />;
    case v6.Glass:
      return <PenGlyph65 className="shrink-0" />;
    default: {
      let value = type;
      effectsSectionLogger.error(`Unknown effect type: "${value}"`);
      return null;
    }
  }
}

function zOn(arg1, arg2) {
  let type = arg1.type;
  switch (type) {
    case v6.DropShadow:
    case v6.InnerShadow:
    case v6.LayerBlur:
    case v6.BackgroundBlur:
    case v6.Glass:
      return arg2.formatMessage(LOn(type));
    case v6.Shader:
      return t7(arg1.url);
    default: {
      let value = type;
      effectsSectionLogger.error(`Unknown effect type: "${value}"`);
      return arg2.formatMessage(GU.unknown);
    }
  }
}

var BOn = [v6.DropShadow, v6.InnerShadow, v6.LayerBlur, v6.BackgroundBlur, v6.Glass, v6.Shader];
function VOn(arg1, arg2, arg3) {
  if (arg2 === arg3) return false;
  switch (arg3) {
    case v6.DropShadow:
    case v6.InnerShadow:
    case v6.Shader:
      return false;
    case v6.LayerBlur:
    case v6.BackgroundBlur:
    case v6.Glass:
      return arg1.some((item) => item.type === arg3);
    default: {
      let value = arg3;
      effectsSectionLogger.error(`Unknown effect type: "${value}"`);
      return true;
    }
  }
}

function EffectSelector({ effects, effect, onValueChange }) {
  let intl = useIntl(),
    items = [];
  for (let value of BOn)
    items.push({
      value,
      label: intl.formatMessage(LOn(value)),
      icon: <EffectIcon type={value} />,
      disabled: VOn(effects, effect.type, value),
    });
  return <PropertySelect value={effect.type} options={items} onChange={onValueChange} />;
}

function UOn(arg1) {
  switch (arg1) {
    case v6.DropShadow:
      return {
        type: v6.DropShadow,
        enabled: true,
        color: t6([0, 0, 0, 0.25]),
        radius: 4,
        offsetX: 0,
        offsetY: 4,
        blendMode: `normal`,
      };
    case v6.InnerShadow:
      return {
        type: v6.InnerShadow,
        enabled: true,
        color: t6([0, 0, 0, 0.25]),
        radius: 4,
        offsetX: 0,
        offsetY: 4,
        blendMode: `normal`,
      };
    case v6.LayerBlur:
      return {
        type: v6.LayerBlur,
        enabled: true,
        radius: 4,
      };
    case v6.BackgroundBlur:
      return {
        type: v6.BackgroundBlur,
        enabled: true,
        radius: 4,
      };
    case v6.Shader:
      return {
        type: v6.Shader,
        enabled: true,
        url: ``,
      };
    case v6.Glass:
      return {
        type: v6.Glass,
        enabled: true,
        tint: `#00000000`,
        refraction: 60,
        depth: 20,
        radius: 2.4,
      };
    default:
      throw Error(`Unknown effect type: "${arg1}"`);
  }
}

function KU(arg1, arg2, value = -1 / 0) {
  if (arg1 instanceof bT) return arg1;
  if (arg1 == null) return Math.max(value, arg2);
  let result = VH(arg1);
  if (result != null) return Math.max(value, result);
}

function ShadowEditor({ effect, theme, onCommit }) {
  let intl = useIntl();
  return (
    <div className="flex flex-col gap-1.5">
      <FieldLabel
        label={intl.formatMessage({
          id: `properties.effects.color`,
          defaultMessage: `Color`,
        })}
      >
        <ColorInput
          theme={theme}
          value={{
            value: effect.value.color,
            resolved: effect.resolved.color,
          }}
          onChange={(event, arg2) => {
            onCommit(
              {
                ...effect.value,
                color: event,
              },
              arg2,
            );
          }}
        />
      </FieldLabel>
      <FieldLabel
        label={intl.formatMessage({
          id: `properties.effects.offset`,
          defaultMessage: `Offset`,
        })}
      >
        <PropertySection>
          <PropertyInput
            allowArrowKeysChange
            letter="X"
            variables="number"
            theme={theme}
            value={{
              value: effect.value.offsetX,
              resolved: effect.resolved.offsetX,
            }}
            onCommit={(event, arg2) => {
              let result = KU(event, effect.resolved.offsetX);
              result !== void 0 &&
                onCommit(
                  {
                    ...effect.value,
                    offsetX: result,
                  },
                  arg2,
                );
            }}
          />
          <PropertyInput
            allowArrowKeysChange
            letter="Y"
            variables="number"
            theme={theme}
            value={{
              value: effect.value.offsetY,
              resolved: effect.resolved.offsetY,
            }}
            onCommit={(event, arg2) => {
              let result = KU(event, effect.resolved.offsetY);
              result !== void 0 &&
                onCommit(
                  {
                    ...effect.value,
                    offsetY: result,
                  },
                  arg2,
                );
            }}
          />
        </PropertySection>
      </FieldLabel>
      <FieldLabel
        label={intl.formatMessage({
          id: `properties.effects.blur`,
          defaultMessage: `Blur`,
        })}
      >
        <PropertyInput
          allowArrowKeysChange
          icon={<PenGlyph61 />}
          variables="number"
          theme={theme}
          value={{
            value: effect.value.radius,
            resolved: effect.resolved.radius,
          }}
          step={0.1}
          stepDistance={1}
          onCommit={(event, arg2) => {
            let result = KU(event, effect.resolved.radius, 0);
            result !== void 0 &&
              onCommit(
                {
                  ...effect.value,
                  radius: result,
                },
                arg2,
              );
          }}
        />
      </FieldLabel>
    </div>
  );
}

function BlurEditor({ effect, onCommit, theme }) {
  let intl = useIntl();
  return (
    <FieldLabel
      label={intl.formatMessage({
        id: `properties.effects.blur`,
        defaultMessage: `Blur`,
      })}
    >
      <PropertyInput
        allowArrowKeysChange
        icon={<PenGlyph61 />}
        variables="number"
        theme={theme}
        value={{
          value: effect.value.radius,
          resolved: effect.resolved.radius,
        }}
        step={0.1}
        stepDistance={1}
        onCommit={(event, arg2) => {
          let result = KU(event, effect.resolved.radius, 0);
          result !== void 0 &&
            onCommit(
              {
                ...effect.value,
                radius: result,
              },
              arg2,
            );
        }}
      />
    </FieldLabel>
  );
}

function TintEditor({ effect, theme, onCommit }) {
  let intl = useIntl();
  return (
    <div className="flex flex-col gap-1.5">
      <FieldLabel
        label={intl.formatMessage({
          id: `properties.effects.tint`,
          defaultMessage: `Tint`,
        })}
      >
        <ColorInput
          theme={theme}
          value={{
            value: effect.value.tint,
            resolved: effect.resolved.tint,
          }}
          onChange={(event, arg2) => {
            onCommit(
              {
                ...effect.value,
                tint: event,
              },
              arg2,
            );
          }}
        />
      </FieldLabel>
      <FieldLabel
        label={intl.formatMessage({
          id: `properties.effects.refraction`,
          defaultMessage: `Refraction`,
        })}
      >
        <PropertyInput
          allowArrowKeysChange
          icon={<PenGlyph65 />}
          variables="number"
          theme={theme}
          value={{
            value: effect.value.refraction,
            resolved: effect.resolved.refraction,
          }}
          onCommit={(event, arg2) => {
            let result = KU(event, effect.resolved.refraction, 0);
            result !== void 0 &&
              onCommit(
                {
                  ...effect.value,
                  refraction: result,
                },
                arg2,
              );
          }}
        />
      </FieldLabel>
      <FieldLabel
        label={intl.formatMessage({
          id: `properties.effects.depth`,
          defaultMessage: `Depth`,
          description: `Width of the glass effect's curved rim`,
        })}
      >
        <PropertyInput
          allowArrowKeysChange
          icon={<PenGlyph1 />}
          variables="number"
          theme={theme}
          value={{
            value: effect.value.depth,
            resolved: effect.resolved.depth,
          }}
          onCommit={(event, arg2) => {
            let result = KU(event, effect.resolved.depth, 0);
            result !== void 0 &&
              onCommit(
                {
                  ...effect.value,
                  depth: result,
                },
                arg2,
              );
          }}
        />
      </FieldLabel>
      <FieldLabel
        label={intl.formatMessage({
          id: `properties.effects.blur`,
          defaultMessage: `Blur`,
        })}
      >
        <PropertyInput
          allowArrowKeysChange
          icon={<PenGlyph61 />}
          variables="number"
          theme={theme}
          value={{
            value: effect.value.radius,
            resolved: effect.resolved.radius,
          }}
          step={0.1}
          stepDistance={1}
          onCommit={(event, arg2) => {
            let result = KU(event, effect.resolved.radius, 0);
            result !== void 0 &&
              onCommit(
                {
                  ...effect.value,
                  radius: result,
                },
                arg2,
              );
          }}
        />
      </FieldLabel>
    </div>
  );
}

function EffectFields({ effect, theme, onCommit }) {
  let type = effect.resolved.type;
  switch (type) {
    case v6.DropShadow:
    case v6.InnerShadow:
      return <ShadowEditor effect={effect} theme={theme} onCommit={onCommit} />;
    case v6.LayerBlur:
    case v6.BackgroundBlur:
      return <BlurEditor effect={effect} theme={theme} onCommit={onCommit} />;
    case v6.Glass:
      return <TintEditor effect={effect} theme={theme} onCommit={onCommit} />;
    case v6.Shader: {
      let value = effect;
      return (
        <ShaderEditor
          shader={value}
          property="effects"
          onChange={(event, arg2) =>
            onCommit(
              {
                ...value.value,
                ...event,
              },
              arg2,
            )
          }
        />
      );
    }
    default: {
      let value = type;
      effectsSectionLogger.error(`Unknown effect type: "${value}"`);
      return (
        <div>
          <FormattedMessage {...GU.unknown} />
        </div>
      );
    }
  }
}

function EffectOptions({ effect, onCommit }) {
  let type = effect.resolved.type;
  switch (type) {
    case v6.DropShadow:
    case v6.InnerShadow: {
      let value = effect;
      return (
        <BlendModePicker
          blendMode={value.resolved.blendMode}
          onCommit={(event) => {
            onCommit({
              ...value.value,
              blendMode: event,
            });
          }}
        />
      );
    }
    case v6.LayerBlur:
    case v6.BackgroundBlur:
    case v6.Shader:
    case v6.Glass:
      return null;
    default: {
      let value = type;
      effectsSectionLogger.error(`Unknown effect type: "${value}"`);
      return null;
    }
  }
}

function EffectRow({
  effects,
  index,
  onCommit,
  openEffectEditor,
  closeEffectEditor,
  isEditing,
  isSelected,
  showGrip,
  isDragging,
  dropPosition,
  reorderItemProps,
  dragHandleProps,
}) {
  let intl = useIntl(),
    options = {
      value: effects.value[index],
      resolved: effects.resolved[index],
    };
  return (
    <EffectGrip
      className="items-center"
      isEditing={isEditing}
      isSelected={isSelected}
      showGrip={showGrip}
      isDragging={isDragging}
      dropPosition={dropPosition}
      itemProps={reorderItemProps}
      handleProps={dragHandleProps}
      closeEditor={closeEffectEditor}
    >
      <button
        type="button"
        onMouseDown={(event) => {
          event.metaKey || event.ctrlKey || event.shiftKey
            ? closeEffectEditor()
            : openEffectEditor(index);
        }}
        className={classNames(
          `relative z-10 flex flex-1 min-w-0 items-center gap-1 h-6 pl-1 pr-2 rounded-sm bg-control text-xxs text-left outline-none transition-colors`,
          isEditing || isSelected ? `ring-1 ring-accent-active` : `hover:bg-control-hover`,
          !options.resolved.enabled && `opacity-50`,
        )}
      >
        <EffectIcon type={options.resolved.type} />
        <span className="truncate">{zOn(options.resolved, intl)}</span>
      </button>
      <RowActions className="relative z-10">
        <VisibilityControl
          value={options.value.enabled ?? true}
          resolved={options.resolved.enabled}
          onCommit={(event, arg2) => {
            let items = [...effects.value];
            items[index] = {
              ...options.value,
              enabled: event ?? options.resolved.enabled,
            };
            onCommit(items, arg2);
          }}
        />
        <AlignmentButton
          icon={MinusIcon}
          tooltip={intl.formatMessage({
            id: `properties.effects.removeEffect`,
            defaultMessage: `Remove effect`,
          })}
          onClick={() => {
            let items = [...effects.value];
            items.splice(index, 1);
            onCommit(items);
          }}
        />
      </RowActions>
    </EffectGrip>
  );
}

function EffectsList({ effects, theme, onCommit, editingIndex, setEditingIndex }) {
  let sceneManager = useSceneManager(),
    intl = useIntl(),
    ref = React.useRef(null),
    value = effects === rw ? void 0 : effects.value,
    callback = React.useCallback(
      (arg1, arg2) =>
        fpt(
          arg2,
          W9(
            {
              effects: arg1,
            },
            sceneManager,
          ),
        ),
      [sceneManager],
    ),
    callback2 = React.useCallback(
      (arg1, arg2) => {
        if (effects === rw || !arg1.types.includes(`text/html`)) return;
        let value3;
        try {
          value3 = dpt(arg1.getData(`text/html`));
        } catch (error) {
          effectsSectionLogger.error(`Failed to read pasted effects:`, error);
          Mu(error);
          return;
        }
        if (value3 == null) return;
        let result2 = sceneManager.scenegraph.beginUpdate();
        if (result2)
          try {
            let effects2 = mpt(value3, sceneManager, result2).effects;
            if (effects2 == null || effects2.length === 0) {
              sceneManager.scenegraph.rollbackBlock(result2);
              return;
            }
            let items2 = [...effects.value];
            items2.splice(arg2, 0, ...effects2);
            onCommit(items2, result2);
            sceneManager.scenegraph.commitBlock(result2, {
              undo: true,
            });
            Nln(sceneManager, result2.changedProperties);
            return effects2.length;
          } catch (error) {
            sceneManager.scenegraph.rollbackBlock(result2);
            effectsSectionLogger.error(`Error during property paste operation:`, error);
            Qj.error(
              intl.formatMessage({
                id: `properties.effects.pasteFailed`,
                defaultMessage: `Failed to paste from clipboard.`,
              }),
            );
            Mu(error);
            return;
          }
      },
      [effects, sceneManager, onCommit, intl],
    ),
    result = HCn({
      containerRef: ref,
      items: value,
      reversed: true,
      onChange: React.useCallback(
        (arg1) => {
          setEditingIndex(null);
          onCommit(arg1);
        },
        [onCommit, setEditingIndex],
      ),
      onCopy: callback,
      onPaste: callback2,
    }),
    callback3 = React.useCallback(
      (arg1) => {
        effects !== rw &&
          (editingIndex === arg1
            ? setEditingIndex(null)
            : (result.selectIndex(arg1), setEditingIndex(arg1)));
      },
      [effects, result, editingIndex, setEditingIndex],
    ),
    callback4 = React.useCallback(() => {
      setEditingIndex(null);
    }, [setEditingIndex]),
    callback5 = React.useCallback(
      (arg1, arg2) => {
        if (effects === rw || editingIndex == null) return;
        let items2 = [...effects.value];
        items2[editingIndex] = arg1;
        onCommit(items2, arg2);
      },
      [effects, editingIndex, onCommit],
    );
  if (effects === rw)
    return (
      <div className="text-xxs text-center text-muted-foreground">
        <FormattedMessage id="properties.effects.mixed" defaultMessage="Mixed effects" />
      </div>
    );
  if (effects.value.length === 0) return null;
  let items = [];
  for (let value3 = effects.value.length - 1; value3 >= 0; value3--)
    items.push(
      <EffectRow
        effects={effects}
        index={value3}
        onCommit={onCommit}
        openEffectEditor={callback3}
        closeEffectEditor={callback4}
        isEditing={editingIndex === value3}
        isSelected={result.isSelected(value3)}
        showGrip={effects.value.length > 1}
        isDragging={result.isDragging(value3)}
        dropPosition={result.getDropPosition(value3)}
        reorderItemProps={result.getItemProps(value3)}
        dragHandleProps={result.getHandleProps(value3)}
        key={value3}
      />,
    );
  let value2 =
    editingIndex != null && editingIndex < effects.value.length
      ? {
          value: effects.value[editingIndex],
          resolved: effects.resolved[editingIndex],
        }
      : void 0;
  return (
    <Popover
      open={editingIndex != null}
      onOpenChange={(event) => {
        event || callback4();
      }}
      modal={false}
    >
      <PopoverAnchor asChild>
        <div ref={ref} tabIndex={-1} className="flex flex-col -my-0.5 outline-none">
          {items}
        </div>
      </PopoverAnchor>
      <PropertyPopover
        data-sortable-surface
        className="w-[264px] p-0 !animate-none"
        onOpenAutoFocus={(event) => event.preventDefault()}
        onFocusOutside={(event) => {
          event.preventDefault();
        }}
        onInteractOutside={(event) => {
          let target = event.detail.originalEvent.target;
          ((target != null && ref.current?.contains(target)) ||
            (event.currentTarget instanceof Element &&
              event.currentTarget.closest(`[data-pencil-canvas-container]`))) &&
            event.preventDefault();
        }}
      >
        {value2 && (
          <div className="flex flex-col max-h-[var(--radix-popover-content-available-height)]">
            <div className="border-b p-3 flex items-center gap-1 shrink-0">
              <div className="flex-1 min-w-0">
                <EffectSelector
                  effects={effects.resolved}
                  effect={value2.resolved}
                  onValueChange={(event) => {
                    event !== value2.resolved.type && callback5(UOn(event));
                  }}
                />
              </div>
              <EffectOptions effect={value2} onCommit={callback5} />
            </div>
            <div className="p-3 overflow-y-auto min-h-0">
              <EffectFields effect={value2} theme={theme} onCommit={callback5} />
            </div>
          </div>
        )}
      </PropertyPopover>
    </Popover>
  );
}

function AddEffect({ effects, onAdd }) {
  let intl = useIntl(),
    value = effects === rw ? [] : effects.resolved;
  return (
    <DropdownMenu>
      <DropdownMenuTrigger asChild>
        <AlignmentButton
          icon={PlusIcon}
          tooltip={intl.formatMessage({
            id: `properties.effects.addEffect`,
            defaultMessage: `Add effect`,
          })}
        />
      </DropdownMenuTrigger>
      <DropdownMenuContent
        align="end"
        className="min-w-40"
        onCloseAutoFocus={(event) => event.preventDefault()}
      >
        {BOn.map((item) => (
          <DropdownMenuItem
            className="text-xxs"
            disabled={VOn(value, void 0, item)}
            onSelect={() => onAdd(item)}
            key={item}
          >
            <EffectIcon type={item} />
            <FormattedMessage {...LOn(item)} />
          </DropdownMenuItem>
        ))}
      </DropdownMenuContent>
    </DropdownMenu>
  );
}

function EffectsSection() {
  let intl = useIntl(),
    result = OU(),
    [value, value2] = useProperty(_U),
    [editingIndex, setEditingIndex] = React.useState(null),
    callback = React.useCallback(
      (arg1) => {
        let value3 = value === rw ? [] : [...value.value];
        value3.push(UOn(arg1));
        value2(value3);
        setEditingIndex(value3.length - 1);
      },
      [value, value2],
    );
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.effects.title`,
          defaultMessage: `Effects`,
        })}
      >
        <AddEffect effects={value} onAdd={callback} />
      </PropertyRow>
      <EffectsList
        effects={value}
        theme={result}
        editingIndex={editingIndex}
        setEditingIndex={setEditingIndex}
        onCommit={value2}
      />
    </PropertyGroup>
  );
}

var $On = {
  name: `Effects`,
  useAvailable() {
    return zH(J.effects);
  },
  Panel: EffectsSection,
};

export { $On };
