import {
  AlignmentButton,
  B6,
  BH,
  BlendModePicker,
  ColorInput,
  ColorPicker,
  D5,
  E6,
  FI,
  FS,
  FormattedMessage,
  GenerationRow,
  ImportButton,
  IpcSingleton,
  KH,
  L6,
  LoaderCircleIcon,
  Logger,
  MeshGradientEditor,
  MinusIcon,
  Mu,
  O5,
  PenGlyph39,
  PenGlyph40,
  PenGlyph41,
  PenGlyph42,
  PlusIcon,
  PropertyButton,
  PropertyInput,
  PropertyRow,
  PropertySelect,
  Qj,
  React,
  ShaderEditor,
  ShaderLabel,
  SparklesIcon,
  T6,
  ToggleGroup,
  ToolbarToggle,
  Tooltip,
  TriangleAlertIcon,
  VH,
  VU,
  Vi,
  Y6,
  ZO,
  _U,
  bT,
  classNames,
  d3,
  defineMessages,
  gU,
  h3,
  jsxRuntime,
  k5,
  lNt,
  lb,
  ow,
  q4,
  rrt,
  rw,
  sNt,
  u3,
  uNt,
  useAppShell,
  useIntl,
  useSceneManager,
  v6,
  vKe,
  yOn,
  z6,
} from "../runtime.js";

var fillEditorLogger = new Logger(`editor:FillEditor`);
var hkn = 3;
function gkn(arg1, arg2) {
  let result = d3(0, u3(arg1 - arg2.left, 0, arg2.width, 0, 1), 1);
  return Math.round(result * 100) / 100;
}

function GradientPreview({ fill, selection, onSelectColorStop, onChange }) {
  let ref = React.useRef(null),
    ref2 = React.useRef(null),
    result = KH();
  function handleAction(arg1, arg2) {
    let value = ref.current;
    value != null &&
      ((ref2.current = {
        index: arg1,
        startX: arg2.clientX,
        started: false,
      }),
      value.setPointerCapture(arg2.pointerId));
  }
  function handleAction2(arg1, arg2) {
    arg2.preventDefault();
    arg2.stopPropagation();
    onSelectColorStop(arg1);
    handleAction(arg1, arg2);
  }
  function handleAction3(arg1) {
    arg1.preventDefault();
    let result2 = gkn(arg1.clientX, arg1.currentTarget.getBoundingClientRect()),
      value = fill.value.stops.length,
      items = [
        ...fill.value.stops,
        {
          position: result2,
          color: L6(fill.resolved.stops, result2),
        },
      ];
    onChange(
      {
        ...fill.value,
        stops: items,
      },
      result,
    );
    onSelectColorStop(value);
    handleAction(value, arg1);
  }
  function handleAction4(arg1) {
    let value = ref2.current,
      value2 = ref.current;
    if (value == null || value2 == null || value.index >= fill.value.stops.length) return;
    if (!value.started) {
      if (Math.abs(arg1.clientX - value.startX) < hkn) return;
      value.started = true;
    }
    let items = [...fill.value.stops];
    items[value.index] = {
      ...items[value.index],
      position: gkn(arg1.clientX, value2.getBoundingClientRect()),
    };
    onChange(
      {
        ...fill.value,
        stops: items,
      },
      result,
    );
  }
  function handleAction5() {
    ref2.current != null && ((ref2.current = null), result.end());
  }
  let memo = React.useMemo(
    () => ({
      backgroundImage: `linear-gradient(to right, ${fill.resolved.stops
        .toSorted((arg1, arg2) => arg1.position - arg2.position)
        .map((item) => `${item.color} ${(item.position * 100).toFixed(1)}%`)
        .join(`, `)}), ${ZO.backgroundImage}`,
      backgroundSize: `100% 100%, ${ZO.backgroundSize}`,
      backgroundPosition: `0 0, ${ZO.backgroundPosition}`,
      backgroundColor: `#fff`,
    }),
    [fill.resolved.stops],
  );
  return (
    <div className="relative pt-3">
      <div
        ref={ref}
        className="relative h-6 rounded-sm ring-1 ring-inset ring-foreground/[0.08]"
        style={memo}
        onPointerDown={handleAction3}
        onPointerMove={handleAction4}
        onLostPointerCapture={handleAction5}
      />
      {fill.resolved.stops.map((item, index) => (
        <div
          className="absolute"
          style={{
            left: `${item.position * 100}%`,
            top: `0`,
            transform: `translateX(-50%)`,
          }}
          onPointerDown={(event) => handleAction2(index, event)}
          key={index}
        >
          <div
            className={classNames(
              `w-5 h-5 rounded-sm border-2`,
              selection === index ? `border-accent-active ring-1 ring-accent-active` : `border-border`,
            )}
            style={lNt(item.color)}
          />
          <div
            className={classNames(
              `w-0 h-0 mx-auto border-l-[4px] border-r-[4px] border-t-[4px] border-l-transparent border-r-transparent`,
              selection === index ? `border-t-accent-active` : `border-t-border`,
            )}
          />
        </div>
      ))}
    </div>
  );
}

function GradientStopEditor({ fill, theme, selection, onSelectColorStop, onChange }) {
  let sceneManager = useSceneManager(),
    intl = useIntl(),
    memo = React.useMemo(() => {
      let result = Array(fill.resolved.stops.length)
        .fill(0)
        .map((item, index) => index);
      result.sort((left, right) => {
        let value = fill.resolved.stops[left],
          value2 = fill.resolved.stops[right];
        return value.position - value2.position;
      });
      return result;
    }, [fill.resolved]);
  function handleAction(arg1) {
    let value = fill.value.stops[arg1],
      value2 = fill.resolved.stops[arg1];
    return (
      <div
        className={classNames(
          `flex justify-between gap-1 -mx-3 px-3 py-0.5`,
          selection === arg1 && `bg-accent-active/20`,
        )}
        onMouseDown={() => onSelectColorStop(arg1)}
        key={arg1}
      >
        <PropertyInput
          wrapperClassName="w-14 shrink-0"
          allowArrowKeysChange
          stepDistance={10}
          suffix="%"
          variables="number"
          theme={theme}
          value={{
            value: typeof value.position == `number` ? Math.round(value.position * 100) : value.position,
            resolved: Math.round(value2.position * 100),
          }}
          onCommit={(event, arg2) => {
            let value3;
            if (typeof event == `string`) {
              let result = VH(event);
              value3 = result == null ? fill.value.stops[arg1].position : d3(0, result / 100, 1);
            } else value3 = event ?? fill.resolved.stops[arg1].position;
            let items = [...fill.value.stops];
            items[arg1] = {
              ...items[arg1],
              position: value3,
            };
            onChange(
              {
                ...fill.value,
                stops: items,
              },
              arg2,
            );
          }}
        />
        <ColorInput
          className="flex-1"
          value={{
            value: value.color,
            resolved: value2.color,
          }}
          theme={theme}
          onChange={(event, arg2) => {
            let items = [...fill.value.stops];
            items[arg1] = {
              ...items[arg1],
              color: event,
            };
            onChange(
              {
                ...fill.value,
                stops: items,
              },
              arg2,
            );
          }}
        />
        <AlignmentButton
          className={fill.resolved.stops.length <= 1 ? `opacity-0` : ``}
          disabled={fill.resolved.stops.length <= 1}
          icon={MinusIcon}
          tooltip={intl.formatMessage({
            id: `properties.fillEditor.removeColorStop`,
            defaultMessage: `Remove color stop`,
          })}
          onClick={() => {
            let result = fill.value.stops.filter((item, index) => index !== arg1);
            onChange({
              ...fill.value,
              stops: result,
            });
            let state = sceneManager.stateManager.state;
            state instanceof ow && state.selectColorStop(void 0);
          }}
        />
      </div>
    );
  }
  return <jsxRuntime.Fragment>{memo.map(handleAction)}</jsxRuntime.Fragment>;
}

function GradientEditor({ fill, theme, onChange }) {
  let sceneManager = useSceneManager(),
    intl = useIntl(),
    [selection, setSelection] = React.useState(void 0);
  React.useLayoutEffect(() => {
    let singleSelectedNode = sceneManager.selectionManager.getSingleSelectedNode();
    if (!singleSelectedNode) return;
    let state = sceneManager.stateManager.state;
    if (state instanceof ow) {
      state.setFill(singleSelectedNode, fill, onChange);
      return;
    }
    let value = new ow(sceneManager, singleSelectedNode, fill, onChange);
    sceneManager.stateManager.transitionTo(value);
    setSelection(value.selectedColorStop);
    value.setSelectionCallback(() => setSelection(value.selectedColorStop));
  }, [sceneManager, fill, onChange]);
  React.useLayoutEffect(
    () => () => {
      let state = sceneManager.stateManager.state;
      state instanceof ow &&
        (state.setSelectionCallback(void 0),
        sceneManager.stateManager.transitionTo(new FS(sceneManager)));
    },
    [sceneManager],
  );
  let callback = React.useCallback(
    (arg1) => {
      let state = sceneManager.stateManager.state;
      state instanceof ow && state.selectColorStop(arg1);
    },
    [sceneManager],
  );
  return (
    <jsxRuntime.Fragment>
      <GradientPreview
        fill={fill}
        selection={selection}
        onSelectColorStop={callback}
        onChange={onChange}
      />
      <div className="flex flex-col gap-1">
        <PropertyRow
          title={intl.formatMessage({
            id: `properties.fillEditor.stops`,
            defaultMessage: `Stops`,
          })}
        >
          <AlignmentButton
            icon={PlusIcon}
            tooltip={intl.formatMessage({
              id: `properties.fillEditor.addColorStop`,
              defaultMessage: `Add color stop`,
            })}
            onClick={() => {
              let stops = fill.resolved.stops,
                value;
              if (stops.length === 0) value = 0;
              else if (stops.length === 1) value = +(stops[0].position <= 0.5);
              else {
                let result = stops.toSorted((arg1, arg2) => arg1.position - arg2.position),
                  value2 = result[result.length - 2],
                  value3 = result[result.length - 1];
                value = Math.round(h3(value2.position, value3.position, 0.5) * 100) / 100;
              }
              let options = {
                  position: value,
                  color: L6(stops, value),
                },
                items = [...fill.value.stops, options];
              onChange({
                ...fill.value,
                stops: items,
              });
            }}
          />
        </PropertyRow>
        <div className="flex flex-col">
          <GradientStopEditor
            fill={fill}
            theme={theme}
            selection={selection}
            onSelectColorStop={callback}
            onChange={onChange}
          />
        </div>
      </div>
    </jsxRuntime.Fragment>
  );
}

function bkn(arg1) {
  switch (arg1) {
    case T6.LinearGradient:
    case T6.RadialGradient:
    case T6.AngularGradient:
      return 1;
    case T6.MeshGradient:
      return 2;
  }
  return 1;
}

function xkn() {
  return {
    type: T6.LinearGradient,
    enabled: true,
    opacityPercent: 100,
    rotationDegrees: 0,
    center: [0.5, 0.5],
    size: [1, 1],
    stops: [
      {
        position: 0,
        color: `#000000ff`,
      },
      {
        position: 1,
        color: `#ffffffff`,
      },
    ],
  };
}

function Skn() {
  return {
    type: T6.MeshGradient,
    enabled: true,
    opacityPercent: 100,
    columns: 3,
    rows: 3,
    points: jkn(3, 3),
  };
}

var XU = defineMessages({
  linear: {
    id: `properties.fillEditor.gradientLinear`,
    defaultMessage: `Linear`,
  },
  radial: {
    id: `properties.fillEditor.gradientRadial`,
    defaultMessage: `Radial`,
  },
  angular: {
    id: `properties.fillEditor.gradientAngular`,
    defaultMessage: `Angular`,
  },
  mesh: {
    id: `properties.fillEditor.gradientMesh`,
    defaultMessage: `Mesh`,
  },
});
var Ckn = [
  {
    value: T6.LinearGradient,
    label: XU.linear,
  },
  {
    value: T6.RadialGradient,
    label: XU.radial,
  },
  {
    value: T6.AngularGradient,
    label: XU.angular,
  },
  {
    value: T6.MeshGradient,
    label: XU.mesh,
  },
];
var wkn = defineMessages({
  stretch: {
    id: `properties.fillEditor.stretch`,
    defaultMessage: `Stretch`,
  },
  fill: {
    id: `properties.fillEditor.stretchFill`,
    defaultMessage: `Fill`,
    description: `Image scaling mode that covers the whole layer`,
  },
  fit: {
    id: `properties.fillEditor.stretchFit`,
    defaultMessage: `Fit`,
    description: `Image scaling mode that fits the image inside the layer`,
  },
});
var Tkn = [
  {
    value: E6.Stretch,
    label: wkn.stretch,
  },
  {
    value: E6.Cover,
    label: wkn.fill,
  },
  {
    value: E6.Contain,
    label: wkn.fit,
  },
];
function ColorFillEditor({ fill, theme, onChange }) {
  let intl = useIntl(),
    [state, setState] = React.useState(() => ({
      1: xkn(),
      2: Skn(),
    }));
  React.useEffect(() => {
    setState((arg1) => ({
      ...arg1,
      [bkn(fill.value.type)]: fill.value,
    }));
  }, [fill.value]);
  let callback = React.useCallback(
      (arg1) => {
        onChange({
          ...state[bkn(arg1)],
          type: arg1,
        });
      },
      [state, onChange],
    ),
    value,
    result = bkn(fill.value.type);
  switch (result) {
    case 2:
      value = <MeshGradientEditor fill={fill} theme={theme} onChange={onChange} />;
      break;
    case 1:
      value = <GradientEditor fill={fill} theme={theme} onChange={onChange} />;
      break;
    default: {
      let value2 = result;
      fillEditorLogger.error(`Unknown gradient category: ${value2}`);
    }
  }
  return (
    <div className="flex flex-col gap-2 w-full">
      <PropertySelect
        value={fill.resolved.type}
        options={Ckn.map((item) => ({
          value: item.value,
          label: intl.formatMessage(item.label),
        }))}
        onChange={callback}
      />
      {value}
    </div>
  );
}

function MediaFillEditor({ fill, property, index, onChange }) {
  let sceneManager = useSceneManager(),
    { runWhenSignedIn, openUpgradeDialog, premiumImageModelsEnabled } = useAppShell(),
    intl = useIntl(),
    [disabled, setDisabled] = React.useState(false),
    [loading, setLoading] = React.useState(false);
  React.useLayoutEffect(() => {
    let value6,
      singleSelectedNode = sceneManager.selectionManager.getSingleSelectedNode();
    singleSelectedNode && (value6 = rrt.enterForFill(sceneManager, singleSelectedNode, property, index));
    return () => {
      value6 != null &&
        sceneManager.stateManager.state === value6 &&
        sceneManager.stateManager.transitionTo(new FS(sceneManager));
    };
  }, [sceneManager, property, index]);
  let callback = React.useCallback(
      (arg1) => {
        onChange({
          ...fill.value,
          url: arg1,
        });
      },
      [fill, onChange],
    ),
    callback2 = React.useCallback(
      (arg1) => {
        let value6;
        value6 =
          arg1 == null
            ? fill.resolved.url
            : arg1 instanceof bT
              ? arg1
              : Y6(uNt(arg1)?.toString() ?? arg1, sceneManager.documentManager.document.uri);
        onChange({
          ...fill.value,
          url: value6,
        });
      },
      [sceneManager, fill, onChange],
    ),
    url = fill.resolved.url,
    result = sceneManager.assetManager.producerFor(url),
    value = result == null ? void 0 : yOn(result),
    result2 = sceneManager.generations.generationFor(url),
    result3 = VU(url),
    callback3 = React.useCallback(async () => {
      let result5 = Array.from(sceneManager.selectionManager.selectedNodes),
        value6 = (
          await sNt({
            multiple: false,
            accept: `.glsl,.frag,.fs,.vert,text/plain`,
          })
        )?.[0];
      if (value6) {
        setDisabled(true);
        try {
          let value7;
          try {
            let value10 = await value6.arrayBuffer(),
              iPC = IpcSingleton.getIPC();
            [value7] = await iPC.request(`import-files`, [
              {
                kind: `shader`,
                fileName: value6.name,
                fileContents: value10,
              },
            ]);
          } catch (error) {
            fillEditorLogger.error(error);
            Qj.error(
              intl.formatMessage({
                id: `properties.fillEditor.importShaderFailed`,
                defaultMessage: `Failed to import shader.`,
              }),
            );
            return;
          }
          let fileURI = value7.fileURI,
            options = {
              type: T6.Shader,
              enabled: fill.value.enabled,
              opacityPercent: fill.value.opacityPercent,
              url: fileURI,
              blendMode: fill.value.blendMode,
            },
            value8 = await sceneManager.shaderManager.loadAsset(fileURI);
          if (value8.state.status !== `loaded`) {
            Qj.error(
              intl.formatMessage({
                id: `properties.fillEditor.loadShaderFailed`,
                defaultMessage: `Couldn't load the shader.`,
              }),
            );
            return;
          }
          let value9;
          for (let value10 of value8.state.metadata.uniforms)
            if (value10.type === `sampler2D`) {
              value9 = value10.name;
              break;
            }
          if (value9 == null) {
            Qj.error(
              intl.formatMessage({
                id: `properties.fillEditor.shaderNoImageInput`,
                defaultMessage: `This shader has no image input.`,
              }),
            );
            return;
          }
          options.uniforms = {
            [value9]: url,
          };
          onChange(options, void 0, result5);
        } catch (error) {
          fillEditorLogger.error(error);
          Mu(error);
          Qj.error(
            intl.formatMessage({
              id: `properties.fillEditor.useShaderFailed`,
              defaultMessage: `Couldn't use this shader.`,
            }),
          );
        } finally {
          setDisabled(false);
        }
      }
    }, [sceneManager, fill, url, onChange, intl]),
    isReadonly = sceneManager.scenegraph.isReadonly,
    result4 = BH(),
    value2 = !isReadonly && result4 > 0,
    value3 = !loading && !isReadonly && result4 === 1,
    value4 = premiumImageModelsEnabled === false,
    value5 =
      result4 > 1
        ? intl.formatMessage({
            id: `properties.fillEditor.vectorizeMultiple`,
            defaultMessage: `Cannot vectorize images on multiple layers at once.`,
          })
        : void 0,
    callback4 = React.useCallback(async () => {
      if (!value2) return;
      let result5 = Array.from(sceneManager.selectionManager.selectedNodes);
      try {
        let value6 = await sceneManager.generations.requestImage({
          operation: q4.RemoveBackground,
          source: url,
        });
        onChange(
          {
            ...fill.value,
            url: value6,
          },
          void 0,
          result5,
        );
      } catch (error) {
        if (error instanceof O5) {
          Qj.error(
            intl.formatMessage(
              {
                id: `properties.fillEditor.removeBackgroundFailedWithReason`,
                defaultMessage: `Failed to remove image background - {reason}`,
              },
              {
                reason: error.message,
              },
            ),
          );
          return;
        }
        fillEditorLogger.error(`Failed to remove image background`, error);
        Mu(error);
        Qj.error(
          intl.formatMessage({
            id: `properties.fillEditor.removeBackgroundFailed`,
            defaultMessage: `Failed to remove image background`,
          }),
        );
      }
    }, [sceneManager, url, value2, onChange, fill, intl]),
    callback5 = React.useCallback(async () => {
      if (!value3) return;
      let [value6] = sceneManager.selectionManager.selectedNodes,
        value7 = !(await sceneManager.checkImageGenerationQuota()).allowed;
      if (value6 == null || value6.destroyed || value6.page == null) return;
      setLoading(true);
      let value8;
      for (let parent = value6.parent; parent != null && !parent.isPage; parent = parent.parent)
        value8 = parent;
      try {
        let result5 = sceneManager.scenegraph.findEmptySpaceOnCanvas(
            value8 ?? value6,
            value6.properties.width,
            value6.properties.height,
            10,
            `right`,
          ),
          result6 = sceneManager.scenegraph.beginUpdate();
        if (result6 == null) return;
        let result7 = sceneManager.scenegraph.createAndInsertNode(
          result6,
          void 0,
          `frame`,
          lb(`frame`, {
            placeholder: !value7,
            fills: value7
              ? [
                  vKe({
                    operation: q4.VectorizeImage,
                    source: url,
                  }),
                ]
              : void 0,
            name: `Frame ${sceneManager.scenegraph.getNextFrameNumber(value6.page)}`,
            x: result5.x,
            y: result5.y,
            width: value6.properties.width,
            height: value6.properties.height,
            layoutMode: z6.None,
            horizontalSizing: B6.Fixed,
            verticalSizing: B6.Fixed,
          }),
          result5.parent,
        );
        if (
          (sceneManager.scenegraph.commitBlock(result6, {
            undo: true,
          }),
          sceneManager.trackCreatedNodes([result7], `image-generation`),
          value7)
        )
          return;
        await sceneManager.generations.startChildren(
          {
            operation: q4.VectorizeImage,
            source: url,
          },
          [result7],
          D5.DeleteFrames,
        );
      } catch (error) {
        if (error instanceof k5) {
          Qj.error(error.message);
          return;
        }
        if (error instanceof O5) {
          Qj.error(
            intl.formatMessage(
              {
                id: `properties.fillEditor.vectorizeFailedWithReason`,
                defaultMessage: `Failed to vectorize image - {reason}`,
              },
              {
                reason: error.message,
              },
            ),
          );
          return;
        }
        fillEditorLogger.error(`Failed to vectorize image`, error);
        Mu(error);
        Qj.error(
          intl.formatMessage({
            id: `properties.fillEditor.vectorizeFailed`,
            defaultMessage: `Failed to vectorize image`,
          }),
        );
      } finally {
        setLoading(false);
      }
    }, [sceneManager, url, value3, intl]),
    memo = React.useMemo(() => {
      let url2 = fill.value.url,
        result5 = Vi(fill.resolved.url, sceneManager.documentManager.document.uri);
      return {
        value: url2 instanceof bT ? url2 : result5,
        resolved: result5,
      };
    }, [sceneManager, fill]);
  return (
    <div className="flex flex-col gap-2 w-full">
      <PropertySelect
        value={fill.resolved.mode}
        options={Tkn.map((item) => ({
          value: item.value,
          label: intl.formatMessage(item.label),
        }))}
        onChange={(event) => {
          onChange({
            ...fill.value,
            mode: event,
          });
        }}
      />
      {value == null ? (
        result2 == null ? (
          <jsxRuntime.Fragment>
            <ImportButton
              variables="string"
              value={memo}
              onCommit={callback2}
              placeholder={intl.formatMessage({
                id: `properties.fillEditor.imagePlaceholder`,
                defaultMessage: `Image path or URL`,
              })}
              accept="image/*"
              kind="image"
              tooltip={intl.formatMessage({
                id: `properties.fillEditor.importImageFile`,
                defaultMessage: `Import image file`,
              })}
              onImport={callback}
              externalOpen={result3}
            />
            {url.length > 0 && !isReadonly && (
              <jsxRuntime.Fragment>
                <PropertyButton onClick={callback3} disabled={disabled} className="w-full gap-1">
                  {disabled && <LoaderCircleIcon className="size-3 animate-spin" />}
                  <FormattedMessage
                    id="properties.fillEditor.applyShader"
                    defaultMessage="Apply shader"
                  />
                </PropertyButton>
                <MediaAction
                  label={intl.formatMessage({
                    id: `properties.fillEditor.removeBackground`,
                    defaultMessage: `Remove background`,
                  })}
                  disabled={!value2}
                  needsUpgrade={value4}
                  onClick={() => {
                    value4
                      ? openUpgradeDialog(`premium_image_models`)
                      : runWhenSignedIn(() => void callback4());
                  }}
                />
                <MediaAction
                  label={intl.formatMessage({
                    id: `properties.fillEditor.vectorizeImage`,
                    defaultMessage: `Vectorize image`,
                  })}
                  loading={loading}
                  disabled={loading || !value3}
                  disabledReason={value5}
                  needsUpgrade={value4}
                  onClick={() => {
                    value4
                      ? openUpgradeDialog(`premium_image_models`)
                      : runWhenSignedIn(() => void callback5());
                  }}
                />
              </jsxRuntime.Fragment>
            )}
          </jsxRuntime.Fragment>
        ) : (
          <GenerationRow url={url} generation={result2} key={url} />
        )
      ) : (
        <ShaderLabel label={value} />
      )}
    </div>
  );
}

function MediaAction({ label, loading, disabled, disabledReason, needsUpgrade, onClick }) {
  let value = disabled && disabledReason != null;
  return (
    <Tooltip content={value ? disabledReason : void 0}>
      <div className="flex">
        <PropertyButton
          onClick={onClick}
          disabled={disabled}
          className={classNames(`relative w-full gap-1`, needsUpgrade && `text-foreground/40`)}
        >
          {loading && <LoaderCircleIcon className="size-3 animate-spin" />}
          {value && <TriangleAlertIcon className="size-3 shrink-0 text-amber-600 dark:text-amber-400" />}
          {label}
          {needsUpgrade && (
            <SparklesIcon className="absolute right-2 top-1/2 size-3 -translate-y-1/2 text-amber-600 dark:text-amber-400" />
          )}
        </PropertyButton>
      </div>
    </Tooltip>
  );
}

function FillPreview({ fill, onChange }) {
  return (
    <ColorPicker
      size={238}
      value={fill.resolved.color}
      onChange={(event, arg2) => {
        onChange(
          {
            ...fill.value,
            color: event,
          },
          arg2,
        );
      }}
    />
  );
}

var Akn = [`#fa8f73`, `#8c5cd9`, `#47bad9`, `#f2c76b`];
function jkn(arg1, arg2, value = Akn) {
  let items = [],
    value2 = 0.25 / Math.max(arg1 - 1, 1),
    value3 = 0.25 / Math.max(arg2 - 1, 1);
  for (let number = 0; number < arg2; number++)
    for (let number2 = 0; number2 < arg1; number2++) {
      let value4 = number2 / (arg1 - 1),
        value5 = number / (arg2 - 1),
        value6 = (number * arg1 + number2) % value.length;
      items.push({
        position: [value4, value5],
        color: value[value6],
        leftHandle: [-value2, 0],
        rightHandle: [value2, 0],
        topHandle: [0, -value3],
        bottomHandle: [0, value3],
      });
    }
  return items;
}

var ZU = defineMessages({
  color: {
    id: `properties.fillEditor.color`,
    defaultMessage: `Color`,
  },
  gradient: {
    id: `properties.fillEditor.gradient`,
    defaultMessage: `Gradient`,
  },
  image: {
    id: `properties.fillEditor.image`,
    defaultMessage: `Image`,
  },
  shader: {
    id: `properties.fillEditor.shader`,
    defaultMessage: `Shader`,
  },
});
var Mkn = [
  {
    type: 1,
    label: ZU.color,
    icon: PenGlyph39,
  },
  {
    type: 2,
    label: ZU.gradient,
    icon: PenGlyph40,
  },
  {
    type: 3,
    label: ZU.image,
    icon: PenGlyph41,
  },
  {
    type: 4,
    label: ZU.shader,
    icon: PenGlyph42,
  },
];
var FillFields = React.memo(function ({ fill, property, index, theme, onCommit, onUseAsEffect }) {
  let intl = useIntl(),
    value,
    type = fill.resolved.type;
  switch (type) {
    case T6.Color:
      value = 1;
      break;
    case T6.LinearGradient:
    case T6.RadialGradient:
    case T6.AngularGradient:
    case T6.MeshGradient:
      value = 2;
      break;
    case T6.Image:
      value = 3;
      break;
    case T6.Shader:
      value = 4;
      break;
    default: {
      let value2 = type;
      fillEditorLogger.error(`Unknown fill type: "${value2}"`);
      value = 1;
      break;
    }
  }
  let [state, setState] = React.useState(() => ({
    1: {
      type: T6.Color,
      enabled: true,
      color: `#d9d9d9ff`,
    },
    2: {
      type: T6.LinearGradient,
      enabled: true,
      opacityPercent: 100,
      rotationDegrees: 0,
      center: [0.5, 0.5],
      size: [1, 1],
      stops: [
        {
          position: 0,
          color: `#000000ff`,
        },
        {
          position: 1,
          color: `#ffffffff`,
        },
      ],
    },
    3: {
      type: T6.Image,
      enabled: true,
      opacityPercent: 100,
      url: ``,
      mode: E6.Cover,
    },
    4: {
      type: T6.Shader,
      enabled: true,
      opacityPercent: 100,
      url: ``,
    },
  }));
  React.useEffect(() => {
    let type2 = fill.resolved.type;
    switch (type2) {
      case T6.Color:
        setState((arg1) => ({
          ...arg1,
          1: fill.value,
        }));
        break;
      case T6.LinearGradient:
      case T6.RadialGradient:
      case T6.AngularGradient:
      case T6.MeshGradient:
        setState((arg1) => ({
          ...arg1,
          2: fill.value,
        }));
        break;
      case T6.Image:
        setState((arg1) => ({
          ...arg1,
          3: fill.value,
        }));
        break;
      case T6.Shader:
        setState((arg1) => ({
          ...arg1,
          4: fill.value,
        }));
        break;
      default: {
        let value2 = type2;
        fillEditorLogger.error(`Unknown fill type: "${value2}"`);
        break;
      }
    }
  }, [fill]);
  return (
    <div className="flex flex-col max-h-[var(--radix-popover-content-available-height)]">
      <div className="flex items-center gap-1 border-b border-border p-3 shrink-0">
        <ToggleGroup className="flex-1">
          {Mkn.map((item) => (
            <ToolbarToggle
              tooltip={intl.formatMessage(item.label)}
              active={value === item.type}
              onClick={() => {
                onCommit(state[item.type]);
              }}
              key={item.type}
            >
              <item.icon />
            </ToolbarToggle>
          ))}
        </ToggleGroup>
        <BlendModePicker
          blendMode={fill.resolved.blendMode ?? `normal`}
          onCommit={(event) => {
            onCommit({
              ...fill.value,
              blendMode: event,
            });
          }}
        />
      </div>
      <div className="flex gap-1 p-3 overflow-y-auto min-h-0">
        <FillEditor
          fill={fill}
          property={property}
          index={index}
          theme={theme}
          onChange={onCommit}
          onUseAsEffect={onUseAsEffect}
        />
      </div>
    </div>
  );
});
function FillEditor({ fill, property, index, theme, onChange, onUseAsEffect }) {
  let type = fill.resolved.type;
  switch (type) {
    case T6.Color:
      return <FillPreview fill={fill} onChange={onChange} />;
    case T6.LinearGradient:
    case T6.RadialGradient:
    case T6.AngularGradient:
    case T6.MeshGradient:
      return <ColorFillEditor fill={fill} theme={theme} onChange={onChange} />;
    case T6.Image:
      return <MediaFillEditor fill={fill} property={property} index={index} onChange={onChange} />;
    case T6.Shader:
      return (
        <ShaderEditor
          shader={fill}
          property={property}
          onChange={(event, arg2) =>
            onChange(
              {
                ...fill.value,
                ...event,
              },
              arg2,
            )
          }
          onUseAsEffect={onUseAsEffect}
        />
      );
    default: {
      let value = type;
      fillEditorLogger.error(`Unknown fill section: "${value}"`);
      return null;
    }
  }
}

function Fkn(arg1, arg2) {
  let result = arg1.selectionProperties.read(gU),
    result2 = arg1.selectionProperties.read(_U);
  if (result === rw || result2 === rw) return false;
  let value = result.value[arg2];
  if (value.type !== T6.Shader) return false;
  let options = {
      type: v6.Shader,
      enabled: value.enabled,
      url: value.url,
      uniforms: value.uniforms,
    },
    state = arg1.stateManager.state,
    value2 =
      state instanceof FS &&
      state.shaderEditBinding?.property === `fills` &&
      state.shaderEditBinding.index === arg2;
  return FI(arg1, (arg12) => {
    arg1.selectionProperties.write(arg12, gU, result.value.toSpliced(arg2, 1));
    arg1.selectionProperties.write(arg12, _U, result2.value.toSpliced(result2.value.length, 0, options));
  })
    ? (value2 &&
        state.setShaderEditBinding({
          property: `effects`,
          index: result2.value.length,
        }),
      true)
    : false;
}

export { FillFields, Fkn, jkn };
