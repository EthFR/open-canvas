import {
  AlignHorizontalJustifyEndIcon,
  AlignHorizontalJustifyStartIcon,
  AlignHorizontalSpaceAroundIcon,
  AlignVerticalJustifyEndIcon,
  AlignVerticalJustifyStartIcon,
  AlignVerticalSpaceAroundIcon,
  AlignmentAction,
  AlignmentButton,
  B6,
  Button,
  CEn,
  DEn,
  DU,
  EEn,
  FormattedMessage,
  GJt,
  ITn,
  J,
  NumericProperty,
  PenGlyph47,
  PenGlyph48,
  PenGlyph66,
  PenGlyph67,
  PenGlyph68,
  PropertyAction,
  PropertyCheckbox,
  PropertyGroup,
  PropertyRow,
  PropertySection,
  PropertySpacer,
  R6,
  RangeProperty,
  React,
  SEn,
  SeparatorVerticalIcon,
  SquareIcon,
  TEn,
  TextAlignJustifyIcon,
  ToggleGroup,
  ToolbarToggle,
  Tooltip,
  V6,
  VUt,
  _En,
  bEn,
  classNames,
  defineMessages,
  gEn,
  hEn,
  hU,
  jsxRuntime,
  ogt,
  rPn,
  rw,
  sgt,
  useIntl,
  useProperty,
  useSceneManager,
  vEn,
  wEn,
  xEn,
  yEn,
  z6,
  zH,
} from "../runtime.js";

var LayoutAlignment = React.memo(function ({
  selected,
  onSelect,
  className,
  spaceBetweenOrAround,
  direction,
}) {
  let result = rPn.flat(),
    options = {
      unselected: `w-0.5 h-0.5`,
      exactMatch: `w-2 h-2 rounded-[2px]`,
      horizontalEdge: `w-0.5 h-2.5 rounded-[2px]`,
      horizontalCenter: `w-0.5 h-1.5 rounded-[2px]`,
      verticalEdge: `w-2.5 h-0.5 rounded-[2px]`,
      verticalCenter: `w-1.5 h-0.5 rounded-[2px]`,
    },
    handleAction = (arg1) => {
      let [value, value2] = arg1.split(`-`);
      return {
        row: value,
        column: value2,
      };
    },
    handleAction2 = (arg1) => {
      let value = selected === arg1;
      if (!spaceBetweenOrAround) return value ? options.exactMatch : options.unselected;
      if (!selected) return options.unselected;
      let result2 = handleAction(selected),
        result3 = handleAction(arg1);
      return (
        direction === R6.Horizontal
          ? result2.row === result3.row
          : direction === R6.Vertical && result2.column === result3.column
      )
        ? direction === R6.Horizontal
          ? arg1.includes(`left`) || arg1.includes(`right`)
            ? options.horizontalEdge
            : options.horizontalCenter
          : direction === R6.Vertical
            ? arg1.includes(`top`) || arg1.includes(`bottom`)
              ? options.verticalEdge
              : options.verticalCenter
            : options.unselected
        : options.unselected;
    };
  return (
    <div className={classNames(`grid gap-1`, `grid-cols-3 grid-rows-3`, className)}>
      {result.map((item) => {
        let result2 = handleAction2(item);
        return (
          <Tooltip
            content={item
              .split(`-`)
              .map((item2) => item2.charAt(0).toUpperCase() + item2.slice(1))
              .join(` `)}
            key={item}
          >
            <Button
              variant="ghost"
              size="icon"
              className={classNames(
                `rounded-[1px] hover:bg-zinc-200 dark:hover:bg-accent/50`,
                `w-6.5 h-5`,
              )}
              onClick={() => onSelect?.(item)}
            >
              <div className="flex items-center justify-center w-full h-full">
                <div
                  className={classNames(
                    `transition-all`,
                    result2,
                    result2 === options.unselected ? `bg-current` : `bg-light-blue`,
                  )}
                />
              </div>
            </Button>
          </Tooltip>
        );
      })}
    </div>
  );
});
var aPn = defineMessages({
  autoWidth: {
    id: `properties.layout.autoWidth`,
    defaultMessage: `Auto width`,
  },
  autoHeight: {
    id: `properties.layout.autoHeight`,
    defaultMessage: `Auto height`,
  },
  fixedSize: {
    id: `properties.layout.fixedSize`,
    defaultMessage: `Fixed size`,
  },
});
var oPn = [
  {
    value: `auto`,
    icon: VUt,
    label: aPn.autoWidth,
  },
  {
    value: `fixed-width`,
    icon: TextAlignJustifyIcon,
    label: aPn.autoHeight,
  },
  {
    value: `fixed-width-height`,
    icon: GJt,
    label: aPn.fixedSize,
  },
];
var sPn = `size-3.5 shrink-0 border border-foreground/30 rounded-full appearance-none checked:border-foreground checked:bg-foreground checked:bg-[radial-gradient(circle,var(--background)_2px,transparent_2px)]`;
function LayoutSides() {
  let intl = useIntl(),
    [value, value2] = useProperty(xEn),
    value3 = value === rw ? hU.Dual : value,
    value4,
    value5,
    value6;
  switch (value3) {
    case hU.Dual:
      ((value5 = hU.Quad),
        (value6 = intl.formatMessage({
          id: `properties.layout.editSidesIndividually`,
          defaultMessage: `Edit sides individually`,
        })),
        (value4 = (
          <jsxRuntime.Fragment>
            <RangeProperty property={CEn} min={0} icon={<AlignVerticalSpaceAroundIcon />} />
            <RangeProperty property={SEn} min={0} icon={<AlignHorizontalSpaceAroundIcon />} />
          </jsxRuntime.Fragment>
        )));
      break;
    case hU.Quad:
      ((value5 = hU.Dual),
        (value6 = intl.formatMessage({
          id: `properties.layout.editSidesInPairs`,
          defaultMessage: `Edit sides in pairs`,
        })),
        (value4 = (
          <jsxRuntime.Fragment>
            <RangeProperty property={DEn} min={0} icon={<AlignHorizontalJustifyStartIcon />} />
            <RangeProperty property={TEn} min={0} icon={<AlignHorizontalJustifyEndIcon />} />
            <RangeProperty property={wEn} min={0} icon={<AlignVerticalJustifyStartIcon />} />
            <RangeProperty property={EEn} min={0} icon={<AlignVerticalJustifyEndIcon />} />
          </jsxRuntime.Fragment>
        )));
      break;
    default:
      throw Error(`Unhandled padding mode: ${value3}`);
  }
  return (
    <div>
      <PropertySpacer
        text={intl.formatMessage({
          id: `properties.layout.padding`,
          defaultMessage: `Padding`,
        })}
      />
      <PropertyAction
        action={
          <AlignmentButton
            icon={SquareIcon}
            tooltip={value6}
            active={value3 === hU.Quad}
            onClick={() => {
              value2(value5);
            }}
          />
        }
      >
        <PropertySection>{value4}</PropertySection>
      </PropertyAction>
    </div>
  );
}

function LayoutOption({ value, checked, onSelect, children }) {
  return (
    <label className="flex h-6 items-center gap-1 text-[10px]">
      <input
        type="radio"
        name="childSpacingMode"
        value={value}
        checked={checked}
        onChange={(event) => {
          event.currentTarget.blur();
          onSelect();
        }}
        className={sPn}
      />
      {children}
    </label>
  );
}

function LayoutSection() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    [value, value2] = useProperty(_En),
    [value3, value4] = useProperty(vEn),
    [value5, value6] = useProperty(J.layoutMode),
    result = zH(J.layoutMode),
    value7 = value5 === rw ? void 0 : value5.resolved,
    value8 = value7 === z6.Horizontal || value7 === z6.Vertical,
    [value9, value10] = useProperty(J.layoutJustifyContent),
    result2 = DU(value9, V6.Start),
    [value11, value12] = useProperty(bEn),
    result3 = zH(J.textGrowth),
    [value13, value14] = useProperty(yEn),
    result4 = ITn(),
    value15 = result4.selectionCount > 0,
    flexLayoutActive = result4.flexLayoutActive,
    value16 = result2 !== V6.SpaceBetween && result2 !== V6.SpaceAround,
    value17 = ogt;
  flexLayoutActive && (value17 = sgt);
  return (
    <PropertyGroup>
      <PropertyRow
        title={
          value8
            ? intl.formatMessage({
                id: `properties.layout.flexTitle`,
                defaultMessage: `Flex Layout`,
              })
            : intl.formatMessage({
                id: `properties.layout.title`,
                defaultMessage: `Layout`,
              })
        }
      >
        {value15 && !sceneManager.scenegraph.isReadonly && (
          <AlignmentAction
            action={value17}
            icon={flexLayoutActive ? PenGlyph48 : PenGlyph47}
            active={flexLayoutActive}
          />
        )}
      </PropertyRow>
      <div className="grid gap-1.5">
        {result && (
          <jsxRuntime.Fragment>
            <ToggleGroup>
              <ToolbarToggle
                tooltip={intl.formatMessage({
                  id: `properties.layout.freeform`,
                  defaultMessage: `Freeform`,
                })}
                active={value7 === z6.None}
                onClick={() => value6(z6.None)}
              >
                <PenGlyph66 />
              </ToolbarToggle>
              <ToolbarToggle
                tooltip={intl.formatMessage({
                  id: `properties.layout.vertical`,
                  defaultMessage: `Vertical`,
                })}
                active={value7 === z6.Vertical}
                onClick={() => value6(z6.Vertical)}
              >
                <PenGlyph67 />
              </ToolbarToggle>
              <ToolbarToggle
                tooltip={intl.formatMessage({
                  id: `properties.layout.horizontal`,
                  defaultMessage: `Horizontal`,
                })}
                active={value7 === z6.Horizontal}
                onClick={() => value6(z6.Horizontal)}
              >
                <PenGlyph68 />
              </ToolbarToggle>
            </ToggleGroup>
            <div className="grid gap-1.5">
              {value7 !== z6.None && (
                <PropertySection>
                  <div>
                    <PropertySpacer
                      text={intl.formatMessage({
                        id: `properties.layout.alignment`,
                        defaultMessage: `Alignment`,
                      })}
                    />
                    <LayoutAlignment
                      selected={value11 === rw ? void 0 : value11}
                      onSelect={value12}
                      className="bg-control rounded-sm py-0.5"
                      spaceBetweenOrAround={result2 === V6.SpaceAround || result2 === V6.SpaceBetween}
                      direction={value7 === z6.Horizontal ? R6.Horizontal : R6.Vertical}
                    />
                  </div>
                  <div>
                    <PropertySpacer
                      text={intl.formatMessage({
                        id: `properties.layout.gap`,
                        defaultMessage: `Gap`,
                      })}
                    />
                    <LayoutOption
                      value="childSpacing"
                      checked={value16}
                      onSelect={() => value10(V6.Start)}
                    >
                      <RangeProperty
                        property={J.layoutChildSpacing}
                        min={0}
                        icon={<SeparatorVerticalIcon />}
                        wrapperClassName="flex-1"
                        disabled={!value16}
                      />
                    </LayoutOption>
                    <LayoutOption
                      value="space-between"
                      checked={result2 === V6.SpaceBetween}
                      onSelect={() => value10(V6.SpaceBetween)}
                    >
                      <FormattedMessage
                        id="properties.layout.spaceBetween"
                        defaultMessage="Space Between"
                      />
                    </LayoutOption>
                    <LayoutOption
                      value="space-around"
                      checked={result2 === V6.SpaceAround}
                      onSelect={() => value10(V6.SpaceAround)}
                    >
                      <FormattedMessage
                        id="properties.layout.spaceAround"
                        defaultMessage="Space Around"
                      />
                    </LayoutOption>
                  </div>
                </PropertySection>
              )}
              {value8 && <LayoutSides />}
            </div>
          </jsxRuntime.Fragment>
        )}
        {result3 && (
          <div>
            <PropertySpacer
              text={intl.formatMessage({
                id: `properties.layout.resizing`,
                defaultMessage: `Resizing`,
              })}
            />
            <ToggleGroup>
              {oPn.map((item) => (
                <ToolbarToggle
                  tooltip={intl.formatMessage(item.label)}
                  active={value13 === item.value}
                  onClick={() => {
                    value14(item.value);
                  }}
                  key={item.value}
                >
                  <item.icon />
                </ToolbarToggle>
              ))}
            </ToggleGroup>
          </div>
        )}
        <div>
          <PropertySpacer
            text={intl.formatMessage({
              id: `properties.layout.dimensions`,
              defaultMessage: `Dimensions`,
            })}
          />
          <PropertySection>
            <NumericProperty property={hEn} min={0} letter="W" disabled={value13 === `auto`} />
            <NumericProperty
              property={gEn}
              min={0}
              letter="H"
              disabled={value13 === `auto` || value13 === `fixed-width`}
            />
          </PropertySection>
          <PropertySection className="mt-1.5">
            <PropertyCheckbox
              id="fill_container_width"
              label={intl.formatMessage({
                id: `properties.layout.fillWidth`,
                defaultMessage: `Fill Width`,
              })}
              checked={value === rw ? rw : value === B6.FillContainer}
              disabled={value13 === `auto`}
              onChange={(event) => {
                value2(event ? B6.FillContainer : B6.Fixed);
              }}
            />
            <PropertyCheckbox
              id="fill_container_height"
              label={intl.formatMessage({
                id: `properties.layout.fillHeight`,
                defaultMessage: `Fill Height`,
              })}
              checked={value3 === rw ? rw : value3 === B6.FillContainer}
              disabled={value13 === `auto` || value13 === `fixed-width`}
              onChange={(event) => {
                value4(event ? B6.FillContainer : B6.Fixed);
              }}
            />
          </PropertySection>
          {result && value7 !== z6.None && (
            <PropertySection className="mt-1.5">
              <PropertyCheckbox
                id="hug_width"
                label={intl.formatMessage({
                  id: `properties.layout.hugWidth`,
                  defaultMessage: `Hug Width`,
                })}
                checked={value === rw ? rw : value === B6.FitContent}
                onChange={(event) => {
                  value2(event ? B6.FitContent : B6.Fixed);
                }}
              />
              <PropertyCheckbox
                id="hug_height"
                label={intl.formatMessage({
                  id: `properties.layout.hugHeight`,
                  defaultMessage: `Hug Height`,
                })}
                checked={value3 === rw ? rw : value3 === B6.FitContent}
                onChange={(event) => {
                  value4(event ? B6.FitContent : B6.Fixed);
                }}
              />
            </PropertySection>
          )}
        </div>
      </div>
    </PropertyGroup>
  );
}

var dPn = {
  name: `Layout`,
  useAvailable() {
    return true;
  },
  Panel: LayoutSection,
};

export { LayoutAlignment, dPn };
