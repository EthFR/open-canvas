import {
  AlignmentButton,
  BEn,
  DU,
  FEn,
  FillsList,
  FormattedMessage,
  G6,
  HEn,
  IEn,
  J,
  K6,
  LEn,
  LH,
  MG,
  NEn,
  NumericProperty,
  OU,
  PEn,
  PenGlyph5,
  PenGlyph6,
  PenGlyph7,
  PenGlyph8,
  PlusIcon,
  PropertyAction,
  PropertyDivider,
  PropertyGroup,
  PropertyRow,
  PropertySection,
  PropertySelect,
  PropertySpacer,
  RangeProperty,
  React,
  Select,
  SelectContent,
  SelectItem,
  SelectPopupWrapper,
  SelectValue,
  SquareIcon,
  StrokeValue,
  T6,
  VEn,
  W6,
  aEn,
  iFn,
  jsxRuntime,
  rw,
  useIntl,
  useProperty,
  vU,
  zEn,
} from "../runtime.js";

function StrokeJoinIcon({ join }) {
  let id2 = React.useId(),
    value,
    value2;
  switch (join) {
    case G6.Miter:
      ((value = `M1.5 16 L1.5 1.5 L16 1.5`), (value2 = `M3 16 L3 3 L16 3 L16 10 L10 10 L10 16 Z`));
      break;
    case G6.Round:
      ((value = `M1.5 16 L1.5 9.5 A8 8 0 0 1 9.5 1.5 L16 1.5`),
        (value2 = `M3 16 L3 9.5 A6.5 6.5 0 0 1 9.5 3 L16 3 L16 10 L10 10 L10 16 Z`));
      break;
    case G6.Bevel:
      ((value = `M1.5 16 L1.5 9.5 L9.5 1.5 L16 1.5`),
        (value2 = `M3 16 L3 10.1 L10.1 3 L16 3 L16 10 L10 10 L10 16 Z`));
      break;
    default:
      throw Error(`Unhandled line join: ${join}`);
  }
  return (
    <svg
      width="16"
      height="16"
      viewBox="0 0 16 16"
      fill="none"
      role="presentation"
      className="size-4 shrink-0 text-foreground"
    >
      <defs>
        <pattern
          id={id2}
          width="3"
          height="3"
          patternUnits="userSpaceOnUse"
          patternTransform="rotate(-45)"
        >
          <line x1="0.5" y1="0" x2="0.5" y2="3" stroke="currentColor" strokeWidth="1" opacity="0.45" />
        </pattern>
      </defs>
      <path d={value2} fill={`url(#${id2})`} />
      <path d={value} stroke="currentColor" strokeWidth="1" />
    </svg>
  );
}

function StrokeCapIcon({ cap }) {
  let id2 = React.useId(),
    value;
  switch (cap) {
    case K6.Butt:
      value = `M26 1.5 L8.5 1.5 L8.5 11.5 L26 11.5`;
      break;
    case K6.Round:
      value = `M26 1.5 L8.5 1.5 A5 5 0 0 0 8.5 11.5 L26 11.5`;
      break;
    case K6.Square:
      value = `M26 1.5 L3.5 1.5 L3.5 11.5 L26 11.5`;
      break;
    default:
      throw Error(`Unhandled line cap: ${cap}`);
  }
  return (
    <svg
      width="26"
      height="13"
      viewBox="0 0 26 13"
      fill="none"
      role="presentation"
      className="size-[13px] w-[26px] shrink-0 text-foreground"
    >
      <mask id={id2}>
        <rect x="0" y="0" width="26" height="13" fill="white" />
        <circle cx="8.5" cy="6.5" r="2" fill="black" />
      </mask>
      <g mask={`url(#${id2})`}>
        <path d={value} stroke="currentColor" strokeWidth="1" />
        <path d="M26 6.5 L8.5 6.5" stroke="currentColor" strokeWidth="1" />
      </g>
      <circle cx="8.5" cy="6.5" r="2" stroke="currentColor" strokeWidth="1" />
    </svg>
  );
}

var sFn = [
  {
    value: G6.Miter,
    label: MG.joinMiter,
  },
  {
    value: G6.Round,
    label: MG.joinRound,
  },
  {
    value: G6.Bevel,
    label: MG.joinBevel,
  },
];
var cFn = [
  {
    value: K6.Butt,
    label: MG.capNone,
  },
  {
    value: K6.Round,
    label: MG.capRound,
  },
  {
    value: K6.Square,
    label: MG.capSquare,
  },
];
var lFn = [
  {
    value: vU.Solid,
    label: MG.dashSolid,
  },
  {
    value: vU.Dashed,
    label: MG.dashDashed,
  },
  {
    value: vU.Custom,
    label: MG.dashCustom,
  },
];
function StrokeJoin({ value }) {
  return value === rw ? (
    <FormattedMessage id="properties.stroke.mixed" defaultMessage="Mixed" />
  ) : (
    <span className="flex w-full items-center justify-center">
      <StrokeJoinIcon join={value} />
    </span>
  );
}

function StrokeCap({ value }) {
  return value === rw ? (
    <FormattedMessage id="properties.stroke.mixed" defaultMessage="Mixed" />
  ) : (
    <span className="flex w-full items-center justify-center">
      <StrokeCapIcon cap={value} />
    </span>
  );
}

function StrokeSection() {
  let intl = useIntl(),
    result = OU(),
    [value, value2] = useProperty(NEn),
    [value3, value4] = useProperty(J.strokeAlignment),
    [value5, value6] = useProperty(J.lineJoin),
    [value7, value8] = useProperty(J.lineCap),
    [value9, value10] = useProperty(FEn),
    result2 = DU(value3, W6.Center),
    result3 = DU(value5, G6.Miter),
    result4 = DU(value7, K6.Butt),
    [active, setActive] = React.useState(false),
    value11 = LH(aEn) !== false,
    value12 = value === rw || value.value.length > 0;
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.stroke.title`,
          defaultMessage: `Stroke`,
        })}
      >
        <AlignmentButton
          icon={PlusIcon}
          tooltip={intl.formatMessage({
            id: `properties.stroke.add`,
            defaultMessage: `Add stroke`,
          })}
          onClick={() => {
            let value13 = value === rw ? [] : [...value.value];
            value13.push({
              type: T6.Color,
              enabled: true,
              color: value === rw || value13.length === 0 ? `#000000ff` : `#00000033`,
            });
            value2(value13);
          }}
        />
      </PropertyRow>
      {value12 && (
        <div className="grid gap-1.5 min-w-0">
          <FillsList fills={value} property="strokeFills" theme={result} onCommit={value2} />
          <PropertyAction
            subtitled
            action={
              value11 ? (
                <AlignmentButton
                  icon={SquareIcon}
                  tooltip={intl.formatMessage({
                    id: `properties.stroke.editSidesIndividually`,
                    defaultMessage: `Edit sides individually`,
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
              <div>
                <PropertySpacer
                  text={intl.formatMessage({
                    id: `properties.stroke.position`,
                    defaultMessage: `Position`,
                  })}
                />
                <PropertySelect
                  placeholder={intl.formatMessage({
                    id: `properties.stroke.alignment`,
                    defaultMessage: `Alignment`,
                  })}
                  value={result2}
                  options={iFn.map((item) => ({
                    value: item.value,
                    label: intl.formatMessage(item.label),
                  }))}
                  onChange={value4}
                />
              </div>
              <div>
                <PropertySpacer
                  text={intl.formatMessage({
                    id: `properties.stroke.weight`,
                    defaultMessage: `Weight`,
                    description: `Stroke thickness`,
                  })}
                />
                <RangeProperty property={PEn} min={0} letter="W" />
              </div>
              {value11 && active && (
                <jsxRuntime.Fragment>
                  <RangeProperty property={HEn} min={0} icon={<PenGlyph8 />} />
                  <RangeProperty property={zEn} min={0} icon={<PenGlyph5 />} />
                  <RangeProperty property={BEn} min={0} icon={<PenGlyph6 />} />
                  <RangeProperty property={VEn} min={0} icon={<PenGlyph7 />} />
                </jsxRuntime.Fragment>
              )}
              <div>
                <PropertySpacer
                  text={intl.formatMessage({
                    id: `properties.stroke.join`,
                    defaultMessage: `Join`,
                    description: `How stroke corners are drawn`,
                  })}
                />
                <Select
                  value={result3 === rw ? `Mixed` : String(result3)}
                  onValueChange={(event) => {
                    event != null && event !== `Mixed` && value6(parseInt(event, 10));
                  }}
                >
                  <PropertyDivider>
                    <SelectValue
                      placeholder={intl.formatMessage({
                        id: `properties.stroke.join`,
                        defaultMessage: `Join`,
                        description: `How stroke corners are drawn`,
                      })}
                      className={result3 === rw ? void 0 : `flex-1`}
                    >
                      <StrokeJoin value={result3} />
                    </SelectValue>
                  </PropertyDivider>
                  <SelectPopupWrapper>
                    <SelectContent>
                      {sFn.map((item) => (
                        <SelectItem value={item.value.toString()} key={item.value}>
                          <span className="flex items-center gap-2">
                            <StrokeJoinIcon join={item.value} />
                            {intl.formatMessage(item.label)}
                          </span>
                        </SelectItem>
                      ))}
                    </SelectContent>
                  </SelectPopupWrapper>
                </Select>
              </div>
              <div>
                <PropertySpacer
                  text={intl.formatMessage({
                    id: `properties.stroke.cap`,
                    defaultMessage: `Cap`,
                    description: `How stroke ends are drawn`,
                  })}
                />
                <Select
                  value={result4 === rw ? `Mixed` : String(result4)}
                  onValueChange={(event) => {
                    event != null && event !== `Mixed` && value8(parseInt(event, 10));
                  }}
                >
                  <PropertyDivider>
                    <SelectValue
                      placeholder={intl.formatMessage({
                        id: `properties.stroke.cap`,
                        defaultMessage: `Cap`,
                        description: `How stroke ends are drawn`,
                      })}
                      className={result4 === rw ? void 0 : `flex-1`}
                    >
                      <StrokeCap value={result4} />
                    </SelectValue>
                  </PropertyDivider>
                  <SelectPopupWrapper>
                    <SelectContent>
                      {cFn.map((item) => (
                        <SelectItem value={item.value.toString()} key={item.value}>
                          <span className="flex items-center gap-2">
                            <StrokeCapIcon cap={item.value} />
                            {intl.formatMessage(item.label)}
                          </span>
                        </SelectItem>
                      ))}
                    </SelectContent>
                  </SelectPopupWrapper>
                </Select>
              </div>
              <div className="col-span-2">
                <PropertySpacer
                  text={intl.formatMessage({
                    id: `properties.stroke.style`,
                    defaultMessage: `Style`,
                    description: `Whether the stroke is solid or dashed`,
                  })}
                />
                <PropertySelect
                  placeholder={intl.formatMessage({
                    id: `properties.stroke.style`,
                    defaultMessage: `Style`,
                    description: `Whether the stroke is solid or dashed`,
                  })}
                  value={value9}
                  options={lFn.map((item) => ({
                    value: item.value,
                    label: intl.formatMessage(item.label),
                  }))}
                  onChange={value10}
                />
              </div>
              <StrokeDash style={value9} />
            </PropertySection>
          </PropertyAction>
        </div>
      )}
    </PropertyGroup>
  );
}

function StrokeDash({ style }) {
  let intl = useIntl();
  if (style === rw) return null;
  switch (style) {
    case vU.Solid:
      return null;
    case vU.Dashed:
      return (
        <jsxRuntime.Fragment>
          <div>
            <PropertySpacer
              text={intl.formatMessage({
                id: `properties.stroke.dash`,
                defaultMessage: `Dash`,
                description: `Length of each dash in a dashed stroke`,
              })}
            />
            <NumericProperty property={IEn} min={0} letter="D" />
          </div>
          <div>
            <PropertySpacer
              text={intl.formatMessage({
                id: `properties.stroke.gap`,
                defaultMessage: `Gap`,
                description: `Space between the dashes of a dashed stroke`,
              })}
            />
            <NumericProperty property={LEn} min={0} letter="G" />
          </div>
        </jsxRuntime.Fragment>
      );
    case vU.Custom:
      return (
        <div className="col-span-2">
          <PropertySpacer
            text={intl.formatMessage({
              id: `properties.stroke.pattern`,
              defaultMessage: `Dashes and gaps`,
              description: `Comma separated lengths of the dashes and gaps of a stroke`,
            })}
          />
          <StrokeValue />
        </div>
      );
    default:
      throw Error(`Unhandled dash style: ${style}`);
  }
}

export { StrokeSection };
