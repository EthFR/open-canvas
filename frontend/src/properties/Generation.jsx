import {
  FormattedMessage,
  LBe,
  LH,
  PropertyButton,
  PropertyGroup,
  PropertyRow,
  React,
  TextArea,
  Vi,
  classNames,
  defineMessages,
  jsxRuntime,
  lEn,
  oOn,
  q4,
  rw,
  useIntl,
  useSceneManager,
  xet,
  yTn,
} from "../runtime.js";

function GenerationStatus({ generation }) {
  let result = useIntl().formatMessage(oOn(generation.operation));
  return (
    <div className="flex items-center gap-1.5 text-xxs">
      <span className="size-1.5 shrink-0 rounded-full bg-amber-500" />
      <span>
        <FormattedMessage
          id="properties.deferredGeneration.waiting"
          defaultMessage={`<muted>Waiting:</muted> {operation}`}
          description="Label of an image generation that waits for quota, followed by its operation"
          values={{
            muted: (arg1) => <span className="text-muted-foreground">{arg1}</span>,
            operation: <span className="font-medium">{result}</span>,
          }}
        />
      </span>
    </div>
  );
}

function GenerationRow({ url, generation, isLabelShown = true }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    [state, setState] = React.useState(LBe(generation)),
    isReadonly = sceneManager.scenegraph.isReadonly,
    value = state == null || state.trim().length > 0,
    handleClick = () => {
      value && sceneManager.generations.generate(url, state?.trim());
    },
    handleClick2 = () => {
      sceneManager.generations.discard(url, sceneManager.selectionManager.selectedNodes);
    };
  return (
    <div className="flex flex-col gap-2">
      {isLabelShown && <GenerationStatus generation={generation} />}
      {state != null && (
        <TextArea
          aria-label={intl.formatMessage({
            id: `properties.deferredGeneration.prompt`,
            defaultMessage: `Prompt`,
          })}
          value={state}
          disabled={isReadonly}
          onChange={(event) => setState(event.target.value)}
          onKeyDown={(event) => {
            event.key !== `Enter` ||
              event.shiftKey ||
              event.nativeEvent.isComposing ||
              (event.preventDefault(), handleClick());
          }}
          className="!text-xxs !leading-4 min-h-24 max-h-40 resize-none rounded-sm border-0 bg-control px-2 py-[3px] shadow-none transition-colors hover:bg-control-hover focus-visible:ring-0 focus-visible:focus-ring dark:bg-control"
        />
      )}
      {!isReadonly && (
        <div className="flex gap-1.5">
          <PropertyButton
            variant={yTn.Primary}
            disabled={!value}
            onClick={handleClick}
            className="flex-1"
          >
            <FormattedMessage {...xet} />
          </PropertyButton>
          <PropertyButton onClick={handleClick2}>
            <FormattedMessage id="properties.deferredGeneration.discard" defaultMessage="Discard" />
          </PropertyButton>
        </div>
      )}
    </div>
  );
}

function lOn(arg1, arg2) {
  switch (arg1.operation) {
    case q4.GenerateImage:
    case q4.GenerateSvg:
    case q4.GenerateIcon:
    case q4.ReplaceBackground:
      return arg1.prompt;
    case q4.RemoveBackground:
    case q4.VectorizeImage:
      return Vi(arg1.source, arg2);
    default:
      throw Error(`Unhandled deferred generation ${arg1}`);
  }
}

function GenerationChoice({ rowUrl, isShown, onPick }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = sceneManager.generations.generationFor(rowUrl);
  if (result == null) return null;
  let result2 = lOn(result, sceneManager.documentManager.document.uri);
  return (
    <button
      type="button"
      aria-pressed={isShown}
      onClick={onPick}
      className={classNames(
        `-ml-4 -mr-3.5 flex h-6 min-w-0 items-center gap-1.5 pl-4 pr-3.5 text-left text-xxs outline-none transition-colors focus-visible:focus-ring`,
        isShown ? `bg-accent-active/20` : `hover:bg-accent`,
      )}
    >
      <span className="size-1.5 shrink-0 rounded-full bg-amber-500" />
      <span className="shrink-0 font-medium">{intl.formatMessage(oOn(result.operation))}</span>
      <span className="min-w-0 truncate text-muted-foreground">{result2}</span>
    </button>
  );
}

function DeferredGenerationList() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = LH(lEn);
  if (result === rw) return null;
  let { urls, shownUrl } = result,
    value = shownUrl == null ? void 0 : sceneManager.generations.generationFor(shownUrl);
  if (shownUrl == null || value == null) return null;
  let value2 = urls.length > 1;
  return (
    <PropertyGroup>
      {value2 && (
        <jsxRuntime.Fragment>
          <PropertyRow
            title={intl.formatMessage({
              id: `properties.deferredGeneration.listTitle`,
              defaultMessage: `Waiting generations`,
            })}
          />
          <div className="mb-1.5 flex flex-col">
            {urls.map((item, index) => (
              <GenerationChoice
                rowUrl={item}
                isShown={item === shownUrl}
                onPick={() => {
                  for (let value3 of sceneManager.selectionManager.selectedNodes)
                    sceneManager.generations.pick(value3, item);
                }}
                key={index}
              />
            ))}
          </div>
        </jsxRuntime.Fragment>
      )}
      <GenerationRow url={shownUrl} generation={value} isLabelShown={!value2} key={shownUrl} />
    </PropertyGroup>
  );
}

var fOn = {
  name: `Waiting generation`,
  useAvailable() {
    let result = LH(lEn);
    return result !== rw && result.urls.length > 0;
  },
  Panel: DeferredGenerationList,
};
var zU = defineMessages({
  normal: {
    id: `properties.blendMode.normal`,
    defaultMessage: `Normal`,
  },
  darken: {
    id: `properties.blendMode.darken`,
    defaultMessage: `Darken`,
  },
  multiply: {
    id: `properties.blendMode.multiply`,
    defaultMessage: `Multiply`,
  },
  colorBurn: {
    id: `properties.blendMode.colorBurn`,
    defaultMessage: `Color Burn`,
  },
  linearBurn: {
    id: `properties.blendMode.linearBurn`,
    defaultMessage: `Linear Burn`,
  },
  light: {
    id: `properties.blendMode.light`,
    defaultMessage: `Lighten`,
  },
  screen: {
    id: `properties.blendMode.screen`,
    defaultMessage: `Screen`,
  },
  colorDodge: {
    id: `properties.blendMode.colorDodge`,
    defaultMessage: `Color Dodge`,
  },
  linearDodge: {
    id: `properties.blendMode.linearDodge`,
    defaultMessage: `Linear Dodge`,
  },
  overlay: {
    id: `properties.blendMode.overlay`,
    defaultMessage: `Overlay`,
  },
  softLight: {
    id: `properties.blendMode.softLight`,
    defaultMessage: `Soft Light`,
  },
  hardLight: {
    id: `properties.blendMode.hardLight`,
    defaultMessage: `Hard Light`,
  },
  difference: {
    id: `properties.blendMode.difference`,
    defaultMessage: `Difference`,
  },
  exclusion: {
    id: `properties.blendMode.exclusion`,
    defaultMessage: `Exclusion`,
  },
  hue: {
    id: `properties.blendMode.hue`,
    defaultMessage: `Hue`,
  },
  saturation: {
    id: `properties.blendMode.saturation`,
    defaultMessage: `Saturation`,
  },
  color: {
    id: `properties.blendMode.color`,
    defaultMessage: `Color`,
  },
  luminosity: {
    id: `properties.blendMode.luminosity`,
    defaultMessage: `Luminosity`,
  },
});
var pOn = [
  [
    {
      value: `normal`,
      label: zU.normal,
    },
  ],
  [
    {
      value: `darken`,
      label: zU.darken,
    },
    {
      value: `multiply`,
      label: zU.multiply,
    },
    {
      value: `colorBurn`,
      label: zU.colorBurn,
    },
    {
      value: `linearBurn`,
      label: zU.linearBurn,
    },
  ],
  [
    {
      value: `light`,
      label: zU.light,
    },
    {
      value: `screen`,
      label: zU.screen,
    },
    {
      value: `colorDodge`,
      label: zU.colorDodge,
    },
    {
      value: `linearDodge`,
      label: zU.linearDodge,
    },
  ],
  [
    {
      value: `overlay`,
      label: zU.overlay,
    },
    {
      value: `softLight`,
      label: zU.softLight,
    },
    {
      value: `hardLight`,
      label: zU.hardLight,
    },
  ],
  [
    {
      value: `difference`,
      label: zU.difference,
    },
    {
      value: `exclusion`,
      label: zU.exclusion,
    },
  ],
  [
    {
      value: `hue`,
      label: zU.hue,
    },
    {
      value: `saturation`,
      label: zU.saturation,
    },
    {
      value: `color`,
      label: zU.color,
    },
    {
      value: `luminosity`,
      label: zU.luminosity,
    },
  ],
];

export { GenerationRow, fOn, pOn };
