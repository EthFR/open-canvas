import {
  AlignmentAction,
  AlignmentButton,
  AngleIcon,
  ButtonGroup,
  C2t,
  ChevronDownIcon,
  EPn,
  FI,
  J,
  JTn,
  LH,
  LayoutAlignment,
  NumericProperty,
  PenGlyph49,
  PropertyCheckbox,
  PropertyGroup,
  PropertyInput,
  PropertyRow,
  PropertySection,
  React,
  ScalingIcon,
  Select,
  SelectContent,
  SelectItem,
  SelectPopupWrapper,
  SelectTrigger,
  TPn,
  TrianglesCenterlineDashedHorizontalIcon,
  TrianglesCenterlineDashedVerticalIcon,
  U6,
  VH,
  XIcon,
  bgt,
  cU,
  classNames,
  d3,
  dEn,
  fEn,
  mEn,
  pEn,
  qTn,
  rw,
  useIntl,
  useProperty,
  useSceneManager,
  xgt,
  ygt,
} from "../runtime.js";

function AbsolutePositionToggle() {
  let intl = useIntl(),
    result = LH(mEn),
    [value, value2] = useProperty(J.layoutPosition);
  return result === true ? (
    <PropertyCheckbox
      id="absolute-position"
      label={intl.formatMessage({
        id: `properties.position.absolute`,
        defaultMessage: `Absolute Position`,
      })}
      checked={value === rw ? rw : value.resolved === U6.Absolute}
      onChange={(event) => {
        value2(event ? U6.Absolute : U6.Auto);
      }}
    />
  ) : null;
}

function PositionSection() {
  let intl = useIntl();
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.position.title`,
          defaultMessage: `Position`,
        })}
      />
      <PropertySection>
        <NumericProperty property={dEn} letter="X" />
        <NumericProperty property={fEn} letter="Y" />
        <NumericProperty
          property={pEn}
          toDisplay={TPn}
          fromDisplay={EPn}
          icon={<AngleIcon />}
          suffix="°"
          stepMultiplier={15}
        />
        <ButtonGroup>
          <AlignmentAction action={xgt} icon={PenGlyph49} size={cU.Fill} />
          <AlignmentAction action={ygt} icon={TrianglesCenterlineDashedVerticalIcon} size={cU.Fill} />
          <AlignmentAction action={bgt} icon={TrianglesCenterlineDashedHorizontalIcon} size={cU.Fill} />
        </ButtonGroup>
      </PropertySection>
      <AbsolutePositionToggle />
    </PropertyGroup>
  );
}

var kPn = {
  name: `Position`,
  useAvailable() {
    return true;
  },
  Panel: PositionSection,
};
function PresetPicker({ presets, containerClassName, className, wrapperClassName, ...rest }) {
  let intl = useIntl(),
    sceneManager = useSceneManager();
  return (
    <div
      className={classNames(
        `flex min-w-0 items-center text-xxs rounded-sm has-[:focus-visible]:focus-ring`,
        containerClassName,
      )}
    >
      <PropertyInput
        {...rest}
        wrapperClassName={classNames(`min-w-0 flex-1`, wrapperClassName)}
        className={classNames(`rounded-l-sm rounded-r-none focus-visible:outline-none`, className)}
      />
      <div className="h-6 w-px shrink-0 bg-control-separator" />
      <Select
        value=""
        disabled={rest.disabled}
        onValueChange={(event) => {
          event != null &&
            FI(sceneManager, (arg1) => {
              rest.onCommit?.(event, arg1);
            });
        }}
      >
        <SelectTrigger
          noChevron
          size="sm"
          aria-label={intl.formatMessage({
            id: `properties.presets.label`,
            defaultMessage: `Presets`,
          })}
          className="w-5 shrink-0 justify-center rounded-l-none rounded-r-sm border border-transparent bg-control px-0 shadow-none focus-visible:ring-0 focus-visible:border-transparent"
        >
          <ChevronDownIcon className="size-2.5 text-foreground" />
        </SelectTrigger>
        <SelectPopupWrapper side="bottom" align="end" alignItemWithTrigger={false}>
          <SelectContent>
            {presets.map((item) => (
              <SelectItem value={item.value} className="text-xs" key={item.value}>
                {item.label}
              </SelectItem>
            ))}
          </SelectContent>
        </SelectPopupWrapper>
      </Select>
    </div>
  );
}

var jPn = [
  {
    label: `0.25x`,
    value: `0.25`,
  },
  {
    label: `0.5x`,
    value: `0.5`,
  },
  {
    label: `0.75x`,
    value: `0.75`,
  },
  {
    label: `1x`,
    value: `1`,
  },
  {
    label: `2x`,
    value: `2`,
  },
  {
    label: `3x`,
    value: `3`,
  },
  {
    label: `4x`,
    value: `4`,
  },
  {
    label: `5x`,
    value: `5`,
  },
  {
    label: `10x`,
    value: `10`,
  },
];
function kG(arg1) {
  return Number(arg1.toFixed(2));
}

function ScaleSection() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    isReadonly = sceneManager.scenegraph.isReadonly,
    scaleTool = sceneManager.stateManager.scaleTool,
    callback = React.useCallback(
      (arg1) => (
        scaleTool.on(`change`, arg1),
        () => {
          scaleTool.off(`change`, arg1);
        }
      ),
      [scaleTool],
    ),
    syncExternalStore = React.useSyncExternalStore(callback, () => scaleTool.factor),
    syncExternalStore2 = React.useSyncExternalStore(callback, () => scaleTool.anchor),
    syncExternalStore3 = React.useSyncExternalStore(callback, () => scaleTool.bounds),
    ref = React.useRef(null);
  React.useLayoutEffect(() => {
    let handleAction2 = () => {
      if (scaleTool.consumeInputFocus()) {
        let value = ref.current;
        value != null && (value.focus(), value.select());
      }
    };
    handleAction2();
    scaleTool.on(`focusInput`, handleAction2);
    return () => {
      scaleTool.off(`focusInput`, handleAction2);
    };
  }, [scaleTool]);
  let handleSelect = (arg1) => {
      scaleTool.setAnchor(qTn(arg1));
    },
    handleClick = () => {
      sceneManager.setActiveTool(sceneManager.defaultTool);
    },
    handleCommit = (arg1, arg2) => {
      let result = arg1.trim(),
        result2 = VH(result);
      if (result2 != null) {
        result.endsWith(`%`) && (result2 /= 100);
        let result3 = d3(C2t, result2, 100);
        kG(result3) !== kG(scaleTool.factor) && scaleTool.scaleSelectionTo(arg2, result3);
      }
    },
    handleAction = (arg1, arg2, arg3) => {
      let result = VH(arg2);
      result != null &&
        result > 0 &&
        arg1 > 0 &&
        kG(result) !== kG(arg1) &&
        scaleTool.scaleSelectionTo(arg3, (scaleTool.factor * result) / arg1);
    },
    number = 0,
    number2 = 0;
  syncExternalStore3 != null &&
    ((number = syncExternalStore3.width), (number2 = syncExternalStore3.height));
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.scale.title`,
          defaultMessage: `Scale`,
        })}
      >
        <AlignmentButton
          icon={XIcon}
          tooltip={intl.formatMessage({
            id: `properties.scale.done`,
            defaultMessage: `Done`,
          })}
          onClick={handleClick}
        />
      </PropertyRow>
      <PropertySection>
        <PropertyInput
          letter="W"
          value={number}
          onCommit={(event, arg2) => {
            handleAction(number, event, arg2);
          }}
          onSubmit={handleClick}
          disabled={isReadonly}
          allowArrowKeysChange
          step={1}
        />
        <PropertyInput
          letter="H"
          value={number2}
          onCommit={(event, arg2) => {
            handleAction(number2, event, arg2);
          }}
          onSubmit={handleClick}
          disabled={isReadonly}
          allowArrowKeysChange
          step={1}
        />
      </PropertySection>
      <div className="grid grid-cols-[1fr_auto] items-start gap-1.5">
        <PresetPicker
          inputRef={ref}
          icon={<ScalingIcon />}
          className="pl-5"
          suffix="x"
          step={0.1}
          allowArrowKeysChange
          value={syncExternalStore}
          disabled={isReadonly}
          presets={jPn}
          onCommit={handleCommit}
          onSubmit={handleClick}
        />
        <LayoutAlignment
          selected={JTn(syncExternalStore2)}
          onSelect={handleSelect}
          className="bg-control rounded-sm justify-self-end"
        />
      </div>
    </PropertyGroup>
  );
}

var NPn = {
  name: `Scale`,
  useAvailable() {
    return true;
  },
  Panel: ScaleSection,
};

export { NPn, kPn };
