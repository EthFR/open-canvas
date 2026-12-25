import {
  $I,
  DU,
  FFn,
  FontPicker,
  FontsDialog,
  FormattedMessage,
  GEn,
  HFn,
  IFn,
  J,
  KI,
  LFn,
  OU,
  PenGlyph10,
  PenGlyph59,
  PenGlyph9,
  Popover,
  PropertyDivider,
  PropertyGroup,
  PropertyInput,
  PropertyLabel,
  PropertyPopover,
  PropertyRow,
  PropertySection,
  PropertySpacer,
  RFn,
  RangeProperty,
  React,
  Select,
  SelectContent,
  SelectItem,
  SelectPopupWrapper,
  SelectSeparator,
  SelectValue,
  ToggleGroup,
  ToolbarToggle,
  UEn,
  VariableMarker,
  VariablePicker,
  VariantButton,
  WEn,
  bT,
  iw,
  mU,
  rw,
  tEn,
  useIntl,
  useProperty,
  useSceneManager,
  wL,
  zH,
} from "../runtime.js";

function TypographySection() {
  let intl = useIntl(),
    result = OU(),
    [value, value2] = useProperty(J.fontFamily),
    [value3, value4] = useProperty(GEn),
    [value5, value6] = useProperty(UEn),
    [value7, value8] = useProperty(WEn),
    [value9, value10] = useProperty(J.textAlign),
    [value11, value12] = useProperty(J.textAlignVertical),
    result2 = DU(value9, `left`),
    result3 = DU(value11, `top`),
    sceneManager = useSceneManager(),
    result4 = KI(),
    [open, setOpen] = React.useState(false),
    value13 = value !== rw && value.value instanceof bT ? value.value : void 0,
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(false),
    value14 = (state || state2 || value13) && result4.has(`string`),
    ref = React.useRef(null),
    [, dispatchState] = React.useReducer(LFn, 0);
  React.useEffect(() => {
    let fontManager = sceneManager.skiaRenderer.fontManager;
    fontManager.events.on(`fontLibraryChanged`, dispatchState);
    return () => {
      fontManager.events.off(`fontLibraryChanged`, dispatchState);
    };
  }, [sceneManager]);
  let value15 =
      value === rw ? void 0 : sceneManager.skiaRenderer.fontManager.getFontForFamily(value.resolved),
    value16 = value15 == null ? void 0 : HFn(value15);
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.typography.title`,
          defaultMessage: `Typography`,
        })}
      />
      <div
        className="relative"
        onMouseEnter={() => setState(true)}
        onMouseLeave={() => setState(false)}
        ref={ref}
      >
        <Popover open={open} onOpenChange={setOpen}>
          <PropertyLabel
            className={value14 ? `pr-5` : void 0}
            leading={
              value !== rw && value15 == null ? (
                <VariantButton
                  onClick={() => {
                    wL.emit(`openModal`, <FontsDialog manager={sceneManager} />);
                  }}
                >
                  <FormattedMessage
                    id="properties.typography.fontNotFound"
                    defaultMessage="“{font}” font not found"
                    values={{
                      font: value.resolved,
                    }}
                  />
                </VariantButton>
              ) : (
                void 0
              )
            }
          >
            {value === rw
              ? intl.formatMessage({
                  id: `properties.typography.mixed`,
                  defaultMessage: `Mixed`,
                })
              : value15 == null
                ? value.resolved
                : value15.name}
          </PropertyLabel>
          <PropertyPopover
            className="w-60 p-0"
            align="start"
            onInteractOutside={(event) => {
              event.target?.closest(`[role=dialog]`) && event.preventDefault();
            }}
            onFocusOutside={(event) => event.preventDefault()}
          >
            <FontPicker
              manager={sceneManager}
              onSelect={(event) => {
                (value13 != null || value15 !== event) && value2(event.name);
              }}
              onClose={() => setOpen(false)}
              selectedFont={value15}
            />
          </PropertyPopover>
          {value14 && (
            <VariablePicker
              variables="string"
              selectedVariable={value13}
              onCommit={(event) => {
                value2(event ?? iw);
              }}
              onOpenChange={setState2}
              className="absolute size-4 flex items-center justify-center right-0.5 top-1"
              anchorRef={ref}
            >
              <VariableMarker bound={value13 != null} highlighted={state || state2} />
            </VariablePicker>
          )}
        </Popover>
      </div>
      <PropertySection>
        <Select
          value={value3 === rw ? `Mixed` : `${value3.style}-${value3.weight}`}
          disabled={value16 == null}
          onValueChange={(event) => {
            let value17 = event?.split(`-`);
            value17?.length === 2 &&
              value4({
                style: value17[0],
                weight: value17[1],
              });
          }}
        >
          <PropertyDivider>
            <SelectValue
              placeholder={intl.formatMessage({
                id: `properties.typography.weight`,
                defaultMessage: `Weight`,
              })}
            >
              {value3 === rw
                ? intl.formatMessage({
                    id: `properties.typography.mixed`,
                    defaultMessage: `Mixed`,
                  })
                : mU(intl, value3.weight, value3.style)}
            </SelectValue>
          </PropertyDivider>
          {value16 != null && (
            <SelectPopupWrapper alignItemWithTrigger>
              <SelectContent>
                {value16.normal.map((item) => (
                  <SelectItem value={`normal-${item}`} key={`normal-${item}`}>
                    {mU(intl, item, `normal`)}
                  </SelectItem>
                ))}
                {value16.italic.length > 0 && <SelectSeparator />}
                {value16.italic.map((item) => (
                  <SelectItem value={`italic-${item}`} key={`italic-${item}`}>
                    {mU(intl, item, `italic`)}
                  </SelectItem>
                ))}
              </SelectContent>
            </SelectPopupWrapper>
          )}
        </Select>
        <RangeProperty property={J.fontSize} min={0} icon={<PenGlyph59 />} />
      </PropertySection>
      <PropertySection>
        <div>
          <PropertySpacer
            text={intl.formatMessage({
              id: `properties.typography.lineHeight`,
              defaultMessage: `Line height`,
            })}
          />
          <PropertyInput
            allowArrowKeysChange
            icon={<PenGlyph10 />}
            stepDistance={10}
            suffix="%"
            variables="number"
            theme={result}
            value={
              value5 === rw
                ? rw
                : {
                    value: typeof value5.value == `number` ? value5.value * 100 : value5.value,
                    resolved: value5.resolved === 0 ? `Auto` : value5.resolved * 100,
                  }
            }
            onCommit={(event, arg2) => {
              if (typeof event == `string` && (event === `` || event.toLowerCase() === `auto`))
                value6(
                  {
                    amount: 0,
                    unit: tEn.Percent,
                  },
                  arg2,
                );
              else {
                let result5 = RFn(event);
                result5 != null && value6(result5, arg2);
              }
            }}
          />
        </div>
        <div>
          <PropertySpacer
            text={intl.formatMessage({
              id: `properties.typography.letterSpacing`,
              defaultMessage: `Letter spacing`,
            })}
          />
          <PropertyInput
            allowArrowKeysChange
            icon={<PenGlyph9 />}
            suffix={value7 !== rw && value7.resolved !== 0 ? `px` : ``}
            variables="number"
            theme={result}
            value={value7}
            onCommit={(event, arg2) => {
              let result5 = RFn(event);
              result5 != null && value8(result5, arg2);
            }}
          />
        </div>
      </PropertySection>
      <PropertySection>
        <div>
          <PropertySpacer
            text={intl.formatMessage({
              id: `properties.typography.horizontal`,
              defaultMessage: `Horizontal`,
              description: `Horizontal text alignment`,
            })}
          />
          <ToggleGroup>
            {FFn.map((item) => (
              <ToolbarToggle
                tooltip={intl.formatMessage(item.label)}
                shortcut={$I(item.action)}
                active={result2 === item.value}
                onClick={() => {
                  value10(item.value);
                }}
                key={item.value}
              >
                <item.icon />
              </ToolbarToggle>
            ))}
          </ToggleGroup>
        </div>
        <div>
          <PropertySpacer
            text={intl.formatMessage({
              id: `properties.typography.vertical`,
              defaultMessage: `Vertical`,
              description: `Vertical text alignment`,
            })}
          />
          <ToggleGroup>
            {IFn.map((item) => (
              <ToolbarToggle
                tooltip={intl.formatMessage(item.label)}
                active={result3 === item.value}
                onClick={() => {
                  value12(item.value);
                }}
                key={item.value}
              >
                <item.icon />
              </ToolbarToggle>
            ))}
          </ToggleGroup>
        </div>
      </PropertySection>
    </PropertyGroup>
  );
}

var BFn = {
  name: `Typography`,
  useAvailable() {
    return zH(J.fontFamily);
  },
  Panel: TypographySection,
};

export { BFn };
