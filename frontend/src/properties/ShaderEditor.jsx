import {
  AlignmentButton,
  Checkbox,
  CircleQuestionMarkIcon,
  ExternalLinkIcon,
  Fi,
  FormattedMessage,
  GoodiesDialog,
  GripVerticalIcon,
  HashIcon,
  IpcSingleton,
  J5,
  KGt,
  KI,
  LoaderCircleIcon,
  Logger,
  PropertyButton,
  PropertyInput,
  PropertySection,
  Qj,
  React,
  Select,
  SelectContent,
  SelectGroup,
  SelectItem,
  SelectPopupWrapper,
  SelectSeparator,
  SelectTriggerImpl,
  SelectValueImpl,
  ToggleGroup,
  ToolbarChoice,
  ToolbarToggle,
  Tooltip,
  UploadIcon,
  VH,
  VariableMarker,
  VariablePicker,
  Vi,
  Wtt,
  XO,
  Y6,
  bT,
  c4,
  c9n,
  classNames,
  d3,
  dQe,
  defineMessages,
  jsxRuntime,
  m9n,
  mGt,
  n6,
  o4,
  pOn,
  q5,
  rH,
  rw,
  sNt,
  t6,
  t7,
  u6,
  uNt,
  useIntl,
  useSceneManager,
  wL,
} from "../runtime.js";

function BlendModePicker({ blendMode, onCommit }) {
  let intl = useIntl(),
    value = blendMode !== `normal`;
  return (
    <Select
      value={blendMode === rw ? null : blendMode}
      onValueChange={(event) => {
        onCommit(event);
      }}
    >
      <SelectTriggerImpl
        render={
          <AlignmentButton
            icon={mGt}
            active={value}
            tooltip={intl.formatMessage({
              id: `properties.blendMode.tooltip`,
              defaultMessage: `Blend mode`,
            })}
            className="relative"
          />
        }
      >
        <SelectValueImpl className="pointer-events-none absolute inset-0 overflow-hidden opacity-0" />
      </SelectTriggerImpl>
      <SelectPopupWrapper alignItemWithTrigger>
        <SelectContent finalFocus={false}>
          {pOn.map((item, index) => (
            <SelectGroup key={item[0].value}>
              {index > 0 && <SelectSeparator />}
              {item.map((item2) => (
                <SelectItem value={item2.value} key={item2.value}>
                  {intl.formatMessage(item2.label)}
                </SelectItem>
              ))}
            </SelectGroup>
          ))}
        </SelectContent>
      </SelectPopupWrapper>
    </Select>
  );
}

var ColorInput = React.memo(function ({
  value,
  theme,
  onChange,
  className,
  readOnly,
  showAlpha = true,
}) {
  let value2 = !(value instanceof bT) && typeof value == `object`,
    value3 = value2 ? value.value instanceof bT : value instanceof bT,
    value4 = value === rw,
    value5 = value2 ? value.resolved : value instanceof bT || value === rw ? void 0 : value;
  if (!showAlpha && value5 !== void 0) {
    let result = u6(value5);
    result[3] = 1;
    value5 = t6(result);
  }
  let callback = React.useCallback(
      (arg1, arg2) => {
        if (showAlpha || arg1 instanceof bT) onChange(arg1, arg2);
        else {
          let result = u6(arg1);
          result[3] = 1;
          onChange(t6(result), arg2);
        }
      },
      [onChange, showAlpha],
    ),
    value6 = value;
  !value3 && value5 !== void 0 && (value6 = n6(value5));
  let callback2 = React.useCallback(
      (arg1, arg2) => {
        let value8 = value5 ?? `#000000`,
          value9;
        value9 = typeof arg1 == `string` ? dQe(arg1, value8) : (arg1 ?? value8);
        value9 != null && callback(value9, arg2);
      },
      [callback, value5],
    ),
    callback3 = React.useCallback(
      (arg1, arg2) => {
        let result = VH(arg1);
        if (result !== void 0) {
          let result2 = u6(value5 ?? `#000000`);
          result2[3] = d3(0, result / 100, 1);
          onChange(t6(result2), arg2);
        }
      },
      [onChange, value5],
    ),
    value7 = showAlpha && !value3 && !value4;
  return (
    <div
      className={classNames(
        `flex min-w-0 text-xxs rounded-sm has-[[data-slot=input]:focus-visible]:focus-ring`,
        className,
      )}
    >
      <PropertyInput
        wrapperClassName="w-full min-w-0"
        className={classNames(
          `focus-visible:outline-none`,
          value3 || !showAlpha ? `rounded-sm` : `rounded-l-sm rounded-r-none`,
        )}
        isSwatch
        swatchColor={value5}
        onSwatchCommit={callback}
        swatchShowAlpha={showAlpha}
        variables="color"
        theme={theme}
        displayVariableName
        value={value6}
        readOnly={readOnly}
        onCommit={callback2}
      />
      {value7 && (
        <PropertyInput
          wrapperClassName="border-l border-control-separator"
          className="w-14 rounded-r-sm rounded-l-none focus-visible:outline-none"
          allowArrowKeysChange
          stepDistance={10}
          letter="%"
          iconPosition="right"
          value={value5 ? Math.round(u6(value5)[3] * 100) : 100}
          readOnly={readOnly}
          onCommit={callback3}
        />
      )}
    </div>
  );
});
var importFileInputLogger = new Logger(`editor:import-file-input`);
var gOn = defineMessages({
  showInFolder: {
    id: `properties.importFile.showInFolder`,
    defaultMessage: `Show in folder`,
  },
  openInBrowser: {
    id: `properties.importFile.openInBrowser`,
    defaultMessage: `Open in browser`,
  },
});
function VU(arg1) {
  switch (Fi.from(arg1)?.scheme?.toLowerCase()) {
    case `file:`:
      return {
        url: arg1,
        showInFolder: true,
        tooltip: gOn.showInFolder,
        icon: KGt,
      };
    case `http:`:
    case `https:`:
      return {
        url: arg1,
        showInFolder: false,
        tooltip: gOn.openInBrowser,
        icon: ExternalLinkIcon,
      };
  }
}

function ImportButton({ accept, kind, tooltip, onImport, externalOpen, ...rest }) {
  let intl = useIntl(),
    icon = externalOpen?.icon,
    callback = React.useCallback(() => {
      externalOpen != null &&
        IpcSingleton.getIPC().notify(`open-external-url`, {
          url: externalOpen.url,
          options: {
            showInFolder: externalOpen.showInFolder,
          },
        });
    }, [externalOpen]),
    callback2 = React.useCallback(async () => {
      let value = (
        await sNt({
          multiple: false,
          accept,
        })
      )?.[0];
      if (value)
        try {
          let value2 = await value.arrayBuffer(),
            [value3] = await IpcSingleton.getIPC().request(`import-files`, [
              {
                kind,
                fileName: value.name,
                fileContents: value2,
              },
            ]);
          onImport(value3.fileURI);
        } catch (error) {
          importFileInputLogger.error(error);
          Qj.error(
            intl.formatMessage({
              id: `properties.importFile.failed`,
              defaultMessage: `Failed to import file.`,
            }),
          );
        }
    }, [accept, kind, onImport, intl]);
  return (
    <div className="flex items-center gap-1">
      <PropertyInput {...rest} wrapperClassName="flex-1 min-w-0" />
      {externalOpen != null && icon != null && (
        <Tooltip content={intl.formatMessage(externalOpen.tooltip)}>
          <PropertyButton
            className="w-6 shrink-0 px-0"
            onClick={callback}
            onMouseDown={(event) => event.preventDefault()}
          >
            {jsxRuntime.jsx(icon, {
              className: `size-3.5 opacity-70`,
            })}
          </PropertyButton>
        </Tooltip>
      )}
      <Tooltip content={tooltip}>
        <PropertyButton
          className="w-6 shrink-0 px-0"
          onClick={callback2}
          onMouseDown={(event) => event.preventDefault()}
        >
          <UploadIcon className="size-3.5 opacity-70" />
        </PropertyButton>
      </Tooltip>
    </div>
  );
}

var pendingImageLogger = new Logger(`editor:pending-image`);
var vOn = defineMessages({
  importing: {
    id: `properties.pendingImage.importing`,
    defaultMessage: `Importing…`,
  },
  generating: {
    id: `properties.pendingImage.generating`,
    defaultMessage: `Generating…`,
  },
  loading: {
    id: `properties.pendingImage.loading`,
    defaultMessage: `Loading…`,
  },
});
function yOn(arg1) {
  let value;
  switch (arg1) {
    case c4.Import:
      value = vOn.importing;
      break;
    case c4.Generate:
      value = vOn.generating;
      break;
    default: {
      let value2 = arg1;
      pendingImageLogger.error(`Unknown asset producer:`, value2);
      value = vOn.loading;
      break;
    }
  }
  return value;
}

function ShaderLabel({ label }) {
  let intl = useIntl();
  return (
    <div className="relative flex h-16 items-center justify-center overflow-hidden rounded-sm border border-input">
      <div className="absolute inset-0 bg-muted animate-pulse" />
      <div className="relative flex items-center gap-1.5 text-xxs text-muted-foreground">
        <LoaderCircleIcon className="size-3 shrink-0 animate-spin" />
        <span>{intl.formatMessage(label)}</span>
      </div>
    </div>
  );
}

function xOn(arg1, arg2) {
  let asset = arg1.getAsset(arg2);
  return (
    asset && {
      uriString: asset.uriString,
      state: asset.state,
    }
  );
}

function ShaderEditor({ shader, property, onChange, onUseAsEffect }) {
  let sceneManager = useSceneManager(),
    intl = useIntl(),
    shaderManager = sceneManager.shaderManager,
    [disabled, setDisabled] = React.useState(false),
    [state] = React.useState(() => m9n(6)),
    result = XO(),
    [state2, setState] = React.useState(() =>
      shaderManager.getShaders().filter((item) => item.length > 0),
    );
  React.useEffect(() => {
    let handleAction2 = () => setState(shaderManager.getShaders().filter((item) => item.length > 0));
    handleAction2();
    shaderManager.on(`shaders-changed`, handleAction2);
    return () => {
      shaderManager.off(`shaders-changed`, handleAction2);
    };
  }, [shaderManager]);
  let [state3, setState2] = React.useState(() => xOn(shaderManager, shader.resolved.url));
  React.useEffect(() => {
    let handleAction2 = () => setState2(xOn(shaderManager, shader.resolved.url));
    handleAction2();
    shaderManager.on(`shader-changed`, handleAction2);
    return () => {
      shaderManager.off(`shader-changed`, handleAction2);
    };
  }, [shaderManager, shader.resolved.url]);
  let callback = React.useCallback(
      (arg1) => {
        onChange({
          url: arg1,
          uniforms: void 0,
        });
      },
      [onChange],
    ),
    callback2 = React.useCallback(
      (arg1) => {
        arg1 == null
          ? onChange({
              url: shader.resolved.url,
              uniforms: shader.value.uniforms,
            })
          : arg1 instanceof bT
            ? onChange({
                url: arg1,
                uniforms: void 0,
              })
            : onChange({
                url: Y6(uNt(arg1)?.toString() ?? arg1, sceneManager.documentManager.document.uri),
                uniforms: void 0,
              });
      },
      [sceneManager, shader, onChange],
    ),
    callback3 = React.useCallback(
      (arg1, arg2, arg3) => {
        let options = {
          ...(shader.value.uniforms ?? {}),
        };
        arg2 === void 0 ? delete options[arg1] : (options[arg1] = arg2);
        onChange(
          {
            url: shader.value.url,
            uniforms: Object.keys(options).length > 0 ? options : void 0,
          },
          arg3,
        );
      },
      [shader, onChange],
    ),
    memo = React.useMemo(() => {
      let url = shader.value.url,
        result3 = Vi(shader.resolved.url, sceneManager.documentManager.document.uri);
      return {
        value: url instanceof bT ? url : result3,
        resolved: result3,
      };
    }, [sceneManager, shader]),
    value = state3?.state.status === `loaded` ? state3.state.metadata : void 0,
    memo2 = React.useMemo(
      () =>
        value?.uniforms.filter(
          (arg1) =>
            arg1.type !== `resolution` &&
            arg1.type !== `time` &&
            arg1.type !== `mouse` &&
            arg1.type !== `sdf`,
        ) ?? [],
      [value],
    ),
    result2 = VU(shader.resolved.url),
    value2 = shader.value.url instanceof bT || shader.resolved.url.length > 0,
    callback4 = React.useCallback(() => {
      wL.emit(`openModal`, <GoodiesDialog initialSection="shaders" />);
    }, []);
  async function handleAction(arg1) {
    if (!disabled) {
      setDisabled(true);
      try {
        let value3 = await c9n(arg1);
        value3 &&
          onChange({
            url: value3.url,
            uniforms: value3.uniforms,
          });
      } finally {
        setDisabled(false);
      }
    }
  }
  return (
    <div className="flex flex-col gap-2 w-full">
      <ImportButton
        variables="string"
        value={memo}
        onCommit={callback2}
        placeholder={intl.formatMessage({
          id: `properties.shader.pathPlaceholder`,
          defaultMessage: `Shader path or URL`,
        })}
        accept=".glsl,.frag,.fs,.vert,text/plain"
        kind="shader"
        tooltip={intl.formatMessage({
          id: `properties.shader.importShaderFile`,
          defaultMessage: `Import shader file`,
        })}
        onImport={callback}
        externalOpen={result2}
      />
      {state2.length > 0 && (
        <fieldset className="min-w-0" disabled={disabled}>
          <legend className="text-xxs text-muted-foreground mb-1.5">
            <FormattedMessage id="properties.shader.usedInFile" defaultMessage="Used in this file" />
          </legend>
          <div className="flex flex-col gap-1 max-h-36 overflow-y-auto">
            {state2.map((item) => (
              <Tooltip content={Vi(item, sceneManager.documentManager.document.uri)} key={item}>
                <PropertyButton
                  className="w-full min-w-0 justify-start"
                  onClick={() =>
                    onChange({
                      url: item,
                      uniforms: shaderManager.getShadersWithUniforms().get(item)?.[0],
                    })
                  }
                >
                  <span className="truncate">{t7(item)}</span>
                </PropertyButton>
              </Tooltip>
            ))}
          </div>
        </fieldset>
      )}
      {!value2 && (
        <jsxRuntime.Fragment>
          {state2.length === 0 && (
            <fieldset
              className="grid grid-cols-2 gap-1.5 min-w-0"
              aria-label={intl.formatMessage({
                id: `properties.shader.suggestions`,
                defaultMessage: `Shader suggestions`,
              })}
              aria-busy={disabled}
            >
              {state.map((item) => (
                <Tooltip content={item.name} key={item.id}>
                  <button
                    type="button"
                    aria-label={intl.formatMessage(
                      {
                        id: `properties.shader.applyNamed`,
                        defaultMessage: `Apply {name} shader`,
                      },
                      {
                        name: item.name,
                      },
                    )}
                    disabled={disabled}
                    onClick={() => void handleAction(item)}
                    className="relative aspect-video w-full min-w-0 overflow-hidden rounded-sm bg-control hover:ring-2 hover:ring-light-blue focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-light-blue disabled:opacity-50"
                  >
                    <ShaderGroup name={item.name} url={rH(item.thumbnail, result)} />
                  </button>
                </Tooltip>
              ))}
            </fieldset>
          )}
          <PropertyButton onClick={callback4} className="w-full">
            <FormattedMessage id="properties.shader.gallery" defaultMessage="Shader Gallery..." />
          </PropertyButton>
          {state2.length === 0 && (
            <div className="flex items-start gap-1.5 text-xxs text-muted-foreground mt-2 mb-2">
              <CircleQuestionMarkIcon className="size-3 shrink-0 mt-px" />
              <span>
                <FormattedMessage
                  id="properties.shader.tip"
                  defaultMessage="Tip: You can ask an agent to generate a shader for you based on your description or find more shaders in Goodies."
                />
              </span>
            </div>
          )}
        </jsxRuntime.Fragment>
      )}
      {state3?.state.status === `error` && state3.state.error && (
        <div className="text-xxs text-destructive">{state3.state.error}</div>
      )}
      {memo2.length > 0 && (
        <div className="flex flex-col gap-2 mt-1 pt-2 border-t border-border">
          {memo2.map((item) => (
            <ShaderNumberInput
              input={item}
              value={shader.value.uniforms?.[item.name]}
              resolved={shader.resolved.uniforms?.[item.name]}
              onChange={callback3}
              property={property}
              onUseAsEffect={onUseAsEffect}
              key={item.name}
            />
          ))}
        </div>
      )}
    </div>
  );
}

function ShaderGroup({ name, url }) {
  let [state, setState] = React.useState(false);
  return (
    <jsxRuntime.Fragment>
      <span className="absolute inset-0 flex items-center justify-center px-1 text-xxs text-foreground">
        <span className="truncate">{name}</span>
      </span>
      {!state && (
        <img
          src={url}
          alt=""
          draggable={false}
          className="absolute inset-0 size-full object-cover"
          onError={() => setState(true)}
        />
      )}
    </jsxRuntime.Fragment>
  );
}

function ShaderNumberInput({ input, value, resolved, onChange, property, onUseAsEffect }) {
  return (input.type === `float` || input.type === `int`) && input.min != null && input.max != null ? (
    <ShaderColorInput input={input} value={value} resolved={resolved} onChange={onChange} />
  ) : (
    <div className="flex flex-col gap-1">
      <Tooltip content={input.label ? input.name : void 0}>
        <div className="text-xxs text-muted-foreground">{input.label ?? input.name}</div>
      </Tooltip>
      <ShaderBooleanInput
        input={input}
        value={value}
        resolved={resolved}
        onChange={onChange}
        property={property}
        onUseAsEffect={onUseAsEffect}
      />
    </div>
  );
}

function ShaderBooleanInput({ input, value, resolved, onChange, property, onUseAsEffect }) {
  switch (input.type) {
    case `float`:
    case `int`:
      return <ShaderColorInput input={input} value={value} resolved={resolved} onChange={onChange} />;
    case `bool`:
      return (
        <Checkbox
          className="size-4 shadow-none"
          checked={typeof value == `boolean` ? value : input.defaultValue}
          onCheckedChange={(event) => onChange(input.name, event === true)}
        />
      );
    case `color`:
      return (
        <ColorInput
          value={typeof value == `string` || value instanceof bT ? value : input.defaultValue}
          showAlpha={input.alpha}
          onChange={(event, arg2) => onChange(input.name, event, arg2)}
        />
      );
    case `vec`:
      return <ShaderInput input={input} value={value} onChange={onChange} />;
    case `sampler2D`:
      return (
        <ShaderImageInput
          input={input}
          value={value}
          onChange={onChange}
          property={property}
          onUseAsEffect={onUseAsEffect}
        />
      );
    default:
      return null;
  }
}

function ShaderColorInput({ input, value, resolved, onChange }) {
  let value2 = value instanceof bT ? value : void 0,
    value3 = input.min != null && input.max != null,
    result = KI(),
    defaultValue = input.defaultValue;
  typeof resolved == `number` && (defaultValue = resolved);
  let callback = React.useCallback(
    (arg1, arg2) => {
      if (arg1 instanceof bT) {
        onChange(input.name, arg1, arg2);
        return;
      }
      let value4;
      if (arg1 == null) {
        if (value2 == null) return;
        value4 = defaultValue;
      } else value4 = VH(arg1);
      value4 != null &&
        ((value4 = d3(input.min ?? value4, value4, input.max ?? value4)),
        input.type === `int` && (value4 = Math.trunc(value4)),
        onChange(input.name, value4, arg2));
    },
    [input, value2, defaultValue, onChange],
  );
  return value3 ? (
    <ToolbarChoice
      label={input.label ?? input.name}
      readOnlyText={value2?.name}
      trailing={
        value2 != null || result.has(`number`) ? (
          <VariablePicker variables="number" selectedVariable={value2} onCommit={callback}>
            <VariableMarker bound={value2 != null} highlighted />
          </VariablePicker>
        ) : (
          void 0
        )
      }
      min={input.min}
      max={input.max}
      step={input.type === `int` ? 1 : (input.max - input.min) / 100}
      value={defaultValue}
      onValueChange={(event, arg2) => {
        let value4 = input.type === `int` ? Math.trunc(event) : event;
        onChange(input.name, value4, arg2);
      }}
    />
  ) : (
    <PropertyInput
      icon={<HashIcon />}
      variables="number"
      value={value2 ?? String(defaultValue)}
      onCommit={callback}
      allowArrowKeysChange
      step={input.type === `int` ? 1 : 0.1}
    />
  );
}

var EOn = defineMessages({
  image: {
    id: `properties.shader.textureImage`,
    defaultMessage: `Image`,
  },
  background: {
    id: `properties.shader.textureBackground`,
    defaultMessage: `Background`,
  },
  object: {
    id: `properties.shader.textureObject`,
    defaultMessage: `Object`,
  },
});
var DOn = [
  {
    source: 0,
    label: EOn.image,
  },
  {
    source: 1,
    label: EOn.background,
  },
  {
    source: 2,
    label: EOn.object,
  },
];
function OOn(arg1) {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg12) => (arg1 == null ? () => {} : sceneManager.assetManager.retainThumbnail(arg1, arg12)),
      [sceneManager, arg1],
    );
  return React.useSyncExternalStore(callback, () =>
    arg1 == null ? void 0 : sceneManager.assetManager.getThumbnail(arg1),
  );
}

function kOn(arg1, arg2, arg3) {
  switch (arg1) {
    case `fills`:
      return arg2
        ? arg3.formatMessage({
            id: `properties.shader.objectTextureFillsWithEffectHint`,
            defaultMessage: `The texture contains the fills below this one. To also process the children, you can use a Shader Effect.`,
          })
        : arg3.formatMessage({
            id: `properties.shader.objectTextureFills`,
            defaultMessage: `The texture contains the fills below this one.`,
          });
    case `strokeFills`:
      return arg3.formatMessage({
        id: `properties.shader.objectTextureStrokes`,
        defaultMessage: `The texture contains the object's fills and the strokes below this one.`,
      });
    case `effects`:
      return arg3.formatMessage({
        id: `properties.shader.objectTextureEffects`,
        defaultMessage: `The texture contains this object and its children.`,
      });
    default:
      throw Error(`Unknown shader binding property: ${arg1}`);
  }
}

function ShaderImageInput({ input, value, onChange, property, onUseAsEffect }) {
  let sceneManager = useSceneManager(),
    intl = useIntl(),
    result = Wtt(input, value),
    value2,
    value3;
  switch (result) {
    case q5:
      value2 = 1;
      break;
    case J5:
      value2 = 2;
      break;
    default:
      ((value2 = 0), (value3 = result));
  }
  let callback = React.useCallback(
      (arg1) => {
        onChange(input.name, arg1 === input.defaultValue ? void 0 : arg1);
      },
      [input, onChange],
    ),
    value4 = input.defaultValue == null ? void 0 : ``,
    callback2 = React.useCallback(
      (arg1) => {
        if (arg1 !== value2)
          switch (arg1) {
            case 0:
              onChange(input.name, value4);
              break;
            case 1:
              callback(q5);
              break;
            case 2:
              callback(J5);
              break;
            default:
              throw Error(`Unknown texture source: ${arg1}`);
          }
      },
      [input, onChange, callback, value4, value2],
    ),
    callback3 = React.useCallback(
      (arg1) => {
        onChange(input.name, arg1);
      },
      [input, onChange],
    ),
    callback4 = React.useCallback(
      (arg1) => {
        typeof arg1 == `string` &&
          (arg1.length === 0
            ? onChange(input.name, value4)
            : onChange(
                input.name,
                Y6(uNt(arg1)?.toString() ?? arg1, sceneManager.documentManager.document.uri),
              ));
      },
      [sceneManager, input, onChange, value4],
    ),
    memo = React.useMemo(
      () => (value3 == null ? `` : Vi(value3, sceneManager.documentManager.document.uri)),
      [value3, sceneManager],
    ),
    value5 = value3 == null ? void 0 : sceneManager.assetManager.producerFor(value3),
    result2 = OOn(value5 == null ? value3 : void 0),
    value6 = value3 == null ? void 0 : VU(value3),
    value7;
  switch (value2) {
    case 0:
      value7 = (
        <jsxRuntime.Fragment>
          {value5 == null ? (
            <ShaderThumbnail thumbnail={result2} />
          ) : (
            <ShaderLabel label={yOn(value5)} />
          )}
          <ImportButton
            value={memo}
            onCommit={callback4}
            placeholder={intl.formatMessage({
              id: `properties.shader.imagePlaceholder`,
              defaultMessage: `Image path or URL`,
            })}
            accept="image/*"
            kind="image"
            tooltip={intl.formatMessage({
              id: `properties.shader.importImage`,
              defaultMessage: `Import image`,
            })}
            onImport={callback3}
            externalOpen={value6}
          />
        </jsxRuntime.Fragment>
      );
      break;
    case 1:
      value7 = (
        <ShaderAction>
          <FormattedMessage
            id="properties.shader.backgroundTextureDescription"
            defaultMessage="The texture contains everything rendered behind this object. Common use case: background blur."
          />
        </ShaderAction>
      );
      break;
    case 2:
      value7 = (
        <ShaderAction
          action={
            onUseAsEffect != null && (
              <PropertyButton onClick={onUseAsEffect}>
                <FormattedMessage
                  id="properties.shader.useAsEffect"
                  defaultMessage="Use as shader effect"
                />
              </PropertyButton>
            )
          }
        >
          {kOn(property, onUseAsEffect != null, intl)}
        </ShaderAction>
      );
      break;
    default:
      throw Error(`Unknown texture source: ${value2}`);
  }
  return (
    <div className="flex flex-col gap-1 rounded-[calc(var(--radius-sm)+--spacing(1))] border border-input p-[calc(--spacing(1)-1px)]">
      <ToggleGroup>
        {DOn.map(({ source, label }) => (
          <ToolbarToggle
            active={value2 === source}
            className="flex-auto px-2 font-normal"
            onClick={() => callback2(source)}
            key={source}
          >
            <FormattedMessage {...label} />
          </ToolbarToggle>
        ))}
      </ToggleGroup>
      <div className="flex h-30 flex-col gap-1">{value7}</div>
    </div>
  );
}

var jOn = defineMessages({
  noImage: {
    id: `properties.shader.noImage`,
    defaultMessage: `No image`,
  },
  loading: {
    id: `properties.shader.imageLoading`,
    defaultMessage: `Loading…`,
  },
  unavailable: {
    id: `properties.shader.imageUnavailable`,
    defaultMessage: `Couldn't load image`,
  },
});
var MOn = `flex min-h-0 flex-1 items-center justify-center overflow-hidden rounded-sm`;
function ShaderThumbnail({ thumbnail }) {
  if (thumbnail?.status === o4.Ready)
    return (
      <div className={`${MOn} bg-control`}>
        <img className="size-full object-cover" src={thumbnail.url} alt="" />
      </div>
    );
  let value;
  switch (thumbnail?.status) {
    case void 0:
      value = jOn.noImage;
      break;
    case o4.Loading:
      value = jOn.loading;
      break;
    case o4.Unavailable:
      value = jOn.unavailable;
      break;
    default:
      throw Error(`Unknown thumbnail status: ${thumbnail}`);
  }
  return (
    <ShaderAction>
      <FormattedMessage {...value} />
    </ShaderAction>
  );
}

function ShaderAction({ action, children }) {
  return (
    <div
      className={`${MOn} flex-col gap-2 border border-input px-4 text-center text-xxs text-muted-foreground`}
    >
      <div>{children}</div>
      {action}
    </div>
  );
}

function ShaderInput({ input, value, onChange }) {
  let result = (Array.isArray(value) ? value : input.defaultValue).slice();
  for (; result.length < input.dimension; ) result.push(0);
  return (
    <PropertySection>
      {Array.from(
        {
          length: input.dimension,
        },
        (arg1, arg2) => (
          <PropertyInput
            value={String(result[arg2] ?? 0)}
            letter={`xyzw`[arg2]}
            allowArrowKeysChange
            step={0.1}
            onCommit={(event, arg22) => {
              let result2 = VH(event);
              result2 != null &&
                onChange(
                  input.name,
                  result.map((item, index) => (index === arg2 ? result2 : item)),
                  arg22,
                );
            }}
            key={arg2}
          />
        ),
      )}
    </PropertySection>
  );
}

function EffectGrip({
  isEditing,
  isSelected,
  showGrip,
  isDragging,
  dropPosition,
  itemProps,
  handleProps,
  closeEditor,
  className,
  children,
}) {
  return (
    <div
      {...itemProps}
      {...handleProps}
      onPointerDownCapture={() => {
        isEditing || closeEditor();
      }}
      className={classNames(
        `group flex relative touch-none py-0.5`,
        isDragging && `cursor-grabbing [&_*]:cursor-grabbing`,
        className,
      )}
    >
      {isEditing && <div className="absolute bg-accent left-[-16px] top-0 bottom-0 right-[-14px]" />}
      {isSelected && (
        <div className="absolute pointer-events-none left-[-16px] top-0 bottom-0 right-[-14px] bg-accent-active/20" />
      )}
      {dropPosition === `above` && (
        <div className="absolute pointer-events-none left-[-16px] right-[-14px] top-[-1px] h-0.5 bg-accent-active" />
      )}
      {dropPosition === `below` && (
        <div className="absolute pointer-events-none left-[-16px] right-[-14px] bottom-[-1px] h-0.5 bg-accent-active" />
      )}
      <div className="absolute left-[-16px] top-0 bottom-0 flex items-center touch-none">
        <div
          className={classNames(
            `w-4 flex items-center justify-center text-muted-foreground/40 group-hover:text-muted-foreground`,
            showGrip && `cursor-grab active:cursor-grabbing`,
          )}
        >
          {showGrip && (
            <GripVerticalIcon
              className={classNames(
                `w-3 h-3 transition-opacity group-hover:opacity-100`,
                isDragging ? `opacity-100` : `opacity-0`,
              )}
            />
          )}
        </div>
      </div>
      {children}
    </div>
  );
}

export { BlendModePicker, ColorInput, EffectGrip, ImportButton, ShaderEditor, ShaderLabel, VU, yOn };
