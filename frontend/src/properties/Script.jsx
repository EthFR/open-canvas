import {
  Checkbox,
  CircleQuestionMarkIcon,
  ColorInput,
  DU,
  FormattedMessage,
  GoodiesDialog,
  HH,
  HashIcon,
  Hi,
  IPn,
  ImportButton,
  J,
  LH,
  Logger,
  Mu,
  Nw,
  Popover,
  PropertyButton,
  PropertyGroup,
  PropertyInput,
  PropertyLabel,
  PropertyPopover,
  PropertyRow,
  PropertySection,
  PropertySelect,
  React,
  ShaderProperty,
  ShaderValue,
  VH,
  VU,
  Vi,
  XEn,
  Xj,
  Y6,
  YEn,
  Zgt,
  bT,
  classNames,
  d3,
  eTn,
  jsxRuntime,
  rw,
  useIntl,
  useProperty,
  useSceneManager,
  wL,
  zH,
} from "../runtime.js";

var scriptSectionLogger = new Logger(`editor:ScriptSection`);
var HPn = {};
function ScriptSection() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = intl.formatMessage({
      id: `properties.script.mixed`,
      defaultMessage: `Mixed`,
    }),
    [value, value2] = useProperty(J.scriptUri),
    result2 = DU(value, ``),
    result3 = LH(YEn),
    result4 = LH(XEn),
    value3 = HPn,
    value4;
  result2 !== rw && (result3 !== rw && (value3 = result3), result4 !== rw && (value4 = result4));
  let value5 = result2 === rw ? result : Vi(result2, sceneManager.documentManager.document.uri),
    value6 = result2 === rw ? void 0 : VU(result2),
    value7 = result2 !== rw && result2.length > 0;
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.script.title`,
          defaultMessage: `Script`,
        })}
      />
      <ImportButton
        value={value5}
        onCommit={(event) => {
          value2(Y6(Hi(event).toString(), sceneManager.documentManager.document.uri));
        }}
        placeholder={
          result2 === rw
            ? result
            : intl.formatMessage({
                id: `properties.script.pathPlaceholder`,
                defaultMessage: `path to .js file`,
              })
        }
        accept=".js,.mjs,.cjs,text/javascript"
        kind="script"
        tooltip={intl.formatMessage({
          id: `properties.script.import`,
          defaultMessage: `Import script file`,
        })}
        onImport={value2}
        externalOpen={value6}
      />
      {value4 && value4.size > 0 && (
        <div className="grid grid-cols-[auto_minmax(0,1fr)] items-start gap-x-2 gap-y-1.5">
          {Array.from(value4).map(([value8, value9]) => (
            <ScriptParameter name={value8} def={value9} value={value3[value8]} key={value8} />
          ))}
        </div>
      )}
      <PropertyButton
        onClick={() => {
          sceneManager.actions.run(Zgt);
        }}
        className="w-full"
      >
        <FormattedMessage id="properties.script.convertToLayers" defaultMessage="Convert to layers" />
      </PropertyButton>
      {!value7 && (
        <jsxRuntime.Fragment>
          <div className="flex items-start gap-1.5 text-xxs text-muted-foreground mt-2 mb-2">
            <CircleQuestionMarkIcon className="size-3 shrink-0 mt-px" />
            <span>
              <FormattedMessage
                id="properties.script.tip"
                defaultMessage="Tip: You can ask agent to generate a script for you based on your description or find more scripts in Goodies..."
              />
            </span>
          </div>
          <PropertyButton
            onClick={() => {
              wL.emit(`openModal`, <GoodiesDialog initialSection="scripts" />);
            }}
            className="w-full"
          >
            <FormattedMessage id="properties.script.gallery" defaultMessage="Script Gallery..." />
          </PropertyButton>
        </jsxRuntime.Fragment>
      )}
    </PropertyGroup>
  );
}

var WPn = {
  name: `Script`,
  useAvailable() {
    return zH(J.scriptUri);
  },
  Panel: ScriptSection,
};
function ScriptParameter({ name, def, value }) {
  let value2 = value?.value ?? def.defaultValue,
    value3 = value?.resolved ?? def.defaultValue,
    [, value4] = useProperty(YEn),
    handleChange = (arg1, arg2) => {
      value4(
        {
          name,
          value: arg1,
        },
        arg2,
      );
    },
    result = (
      <span className="flex h-6 max-w-20 items-center text-xxs text-muted-foreground">
        <span className="truncate">{def.label}</span>
      </span>
    ),
    type = def.type;
  switch (type) {
    case `number`: {
      let value5 = def.min ?? -1 / 0,
        value6 = def.max ?? 1 / 0;
      return (
        <jsxRuntime.Fragment>
          {result}
          <PropertyInput
            variables="number"
            displayVariableName
            icon={<HashIcon />}
            value={{
              value: value2 instanceof bT || typeof value2 == `number` ? value2 : 0,
              resolved: typeof value3 == `number` ? value3 : 0,
            }}
            allowArrowKeysChange
            draggable
            step={0.1}
            stepMultiplier={10}
            onCommit={(event, arg2) => {
              if (typeof event == `string`) {
                let result2 = VH(event);
                result2 != null && handleChange(d3(value5, result2, value6), arg2);
              } else handleChange(event ?? (typeof value3 == `number` ? value3 : (def.min ?? 0)), arg2);
            }}
            onCommitDelta={(event, arg2, arg3) => {
              handleChange(
                d3(value5, HH(typeof value3 == `number` ? value3 : 0, event, arg2), value6),
                arg3,
              );
            }}
            wrapperClassName="min-w-0"
          />
        </jsxRuntime.Fragment>
      );
    }
    case `color`:
      return (
        <jsxRuntime.Fragment>
          {result}
          <ColorInput
            value={{
              value: value2 instanceof bT || typeof value2 == `string` ? value2 : `#000000`,
              resolved: typeof value3 == `string` ? value3 : `#000000`,
            }}
            onChange={(event, arg2) => handleChange(event, arg2)}
          />
        </jsxRuntime.Fragment>
      );
    case `ref`:
      return (
        <jsxRuntime.Fragment>
          {result}
          <ScriptReference
            value={typeof value3 == `string` ? value3 : ``}
            onChange={(event) => handleChange(event)}
          />
        </jsxRuntime.Fragment>
      );
    case `boolean`:
      return (
        <jsxRuntime.Fragment>
          {result}
          <div className="flex h-6 items-center">
            <Checkbox
              className="size-4 shadow-none"
              checked={value3 === true}
              onCheckedChange={(event) => handleChange(event === true)}
            />
          </div>
        </jsxRuntime.Fragment>
      );
    case `string`:
      return (
        <jsxRuntime.Fragment>
          {result}
          <PropertyInput
            variables="string"
            displayVariableName
            value={{
              value: value2 instanceof bT || typeof value2 == `string` ? value2 : ``,
              resolved: typeof value3 == `string` ? value3 : ``,
            }}
            onCommit={(event, arg2) => {
              handleChange(event ?? (typeof value3 == `string` ? value3 : ``), arg2);
            }}
            draggable={false}
            className="h-auto min-h-6 max-h-24 py-1 [field-sizing:content]"
            wrapperClassName="min-w-0 flex"
            multiline
          />
        </jsxRuntime.Fragment>
      );
    case `enum`: {
      let value5 = typeof value3 == `string` ? value3 : def.defaultValue,
        items = [];
      if (def.options != null)
        for (let value6 of def.options)
          items.push({
            value: value6,
            label: value6,
          });
      return (
        <jsxRuntime.Fragment>
          {result}
          <PropertySelect value={String(value5)} options={items} onChange={handleChange} />
        </jsxRuntime.Fragment>
      );
    }
    default:
      throw Error(`Unhandled input type: ${type}`);
  }
}

function ScriptReference({ value, onChange }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    [open, setOpen] = React.useState(false),
    value2 = value.length > 0 ? sceneManager.scenegraph.getNodeByPath(value) : void 0,
    value3 = value2
      ? (value2.properties.name ?? intl.formatMessage(Nw(value2.type)))
      : value.length > 0
        ? value
        : intl.formatMessage({
            id: `properties.script.referenceNone`,
            defaultMessage: `None`,
            description: `No component selected for a script input`,
          }),
    memo = React.useMemo(
      () => (open ? IPn(sceneManager.documentManager) : []),
      [open, sceneManager.documentManager],
    );
  return (
    <Popover open={open} onOpenChange={setOpen}>
      <PropertyLabel>{value3}</PropertyLabel>
      <PropertyPopover className="w-60 p-3 max-h-64 overflow-y-auto" align="start">
        <PropertySection>
          {memo.map((item) => (
            <ScriptNode
              node={item}
              selected={item.id === value}
              onSelect={() => {
                onChange(item.id);
                setOpen(false);
              }}
              key={item.localID}
            />
          ))}
        </PropertySection>
        {memo.length === 0 && (
          <div className="text-xxs text-muted-foreground text-center py-4">
            <FormattedMessage id="properties.script.noComponents" defaultMessage="No components found" />
          </div>
        )}
      </PropertyPopover>
    </Popover>
  );
}

function ScriptNode({ node, selected, onSelect }) {
  let intl = useIntl(),
    [src, setSrc] = React.useState();
  React.useEffect(() => {
    let value2 = false,
      value3;
    node
      .getThumbnail()
      .then((result) => {
        !value2 && result != null && ((value3 = URL.createObjectURL(result.blob)), setSrc(value3));
      })
      .catch((error) => {
        scriptSectionLogger.error(`Failed to render component thumbnail`, error);
        Mu(error);
      });
    return () => {
      value2 = true;
      value3 != null && URL.revokeObjectURL(value3);
    };
  }, [node]);
  let value = node.properties.name ?? intl.formatMessage(Nw(node.type));
  return (
    <button
      type="button"
      className={classNames(
        `flex flex-col gap-1 rounded-sm p-1 hover:bg-foreground/[0.06] transition-colors`,
        selected && `ring-1 ring-primary`,
      )}
      onClick={onSelect}
    >
      <img
        className={classNames(
          `aspect-square object-contain rounded-sm bg-sidebar w-full`,
          !src && `opacity-0`,
        )}
        src={src}
        alt={value}
      />
      <span className="text-[9px] text-foreground truncate w-full text-left">{value}</span>
    </button>
  );
}

var JPn = Xj({
  id: `properties.shaderEdit.title`,
  defaultMessage: `Shader`,
});
function ScriptProperties() {
  let result = eTn();
  if (result == null) return null;
  switch (result.property) {
    case `fills`:
    case `strokeFills`:
      return <ShaderProperty property={result.property} index={result.index} />;
    case `effects`:
      return <ShaderValue index={result.index} />;
    default: {
      let property = result.property;
      throw Error(`Unhandled shader binding property: ${property}`);
    }
  }
}

export { JPn, ScriptProperties, WPn };
