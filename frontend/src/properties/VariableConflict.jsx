import {
  C5,
  ColorSwatch,
  FormattedMessage,
  Hx,
  Logger,
  ModalContent,
  ModalHeader,
  ModalTitle,
  PenGlyph12,
  PenGlyph13,
  PenGlyph14,
  PropertyButton,
  Qft,
  React,
  ST,
  SquareCheckIcon,
  TriangleAlertIcon,
  bTn,
  classNames,
  jsxRuntime,
  useIntl,
  useModal,
  useSceneManager,
  w5,
  yTn,
} from "../runtime.js";

var variableConflictModalLogger = new Logger(`editor:VariableConflictModal`);
function Ipr(arg1, arg2, arg3) {
  switch (arg2) {
    case `boolean`:
      return typeof arg3 == `boolean`
        ? arg3
          ? arg1.formatMessage({
              id: `properties.variableConflict.on`,
              defaultMessage: `On`,
              description: `Boolean variable value`,
            })
          : arg1.formatMessage({
              id: `properties.variableConflict.off`,
              defaultMessage: `Off`,
              description: `Boolean variable value`,
            })
        : String(arg3);
    case `number`:
    case `string`:
    case `color`:
      return String(arg3);
    default: {
      let value = arg2;
      variableConflictModalLogger.error(`Unknown variable type: "${value}"`);
      return String(arg3);
    }
  }
}

function ConflictValue({ type, value }) {
  switch (type) {
    case `string`:
      return <PenGlyph12 className="size-4 shrink-0" />;
    case `number`:
      return <PenGlyph13 className="size-4 shrink-0" />;
    case `color`:
      return typeof value == `string` && Hx(value) != null ? (
        <ColorSwatch color={value} className="size-4 rounded-sm shrink-0" />
      ) : (
        <PenGlyph14 className="size-4 shrink-0" />
      );
    case `boolean`:
      return <SquareCheckIcon className="size-4 shrink-0" />;
    default: {
      let value2 = type;
      variableConflictModalLogger.error(`Unknown variable type: "${value2}"`);
      return null;
    }
  }
}

function ConflictPreview({ type, value }) {
  let intl = useIntl();
  return (
    <span className="flex items-center gap-1 min-w-0 text-foreground">
      <ConflictValue type={type} value={value} />
      <span className="truncate min-w-0 font-mono text-xs">{Ipr(intl, type, value)}</span>
    </span>
  );
}

function ConflictData({ data }) {
  let value = Array.isArray(data.value)
    ? data.value
    : [
        {
          value: data.value,
        },
      ];
  return (
    <span className="flex max-w-full flex-wrap items-center gap-x-2 gap-y-1 min-w-0">
      {value.map((item) => (
        <ConflictPreview type={data.type} value={item.value} key={JSON.stringify(item)} />
      ))}
    </span>
  );
}

function ConflictGroup({ children }) {
  return (
    <span className="inline-block max-w-full truncate rounded-sm bg-purple-100 px-1 py-px align-bottom font-mono text-xs text-purple-700 dark:bg-purple-400/20 dark:text-purple-300">
      {children}
    </span>
  );
}

function ConflictOption({ selected, onClick, name, data }) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={classNames(
        `flex w-full min-w-0 flex-col items-start gap-1.5 rounded-sm border p-2.5 text-left transition-colors`,
        selected ? `border-accent-active bg-accent-active/10` : `border-input hover:bg-muted`,
      )}
    >
      <ConflictGroup>{name}</ConflictGroup>
      <ConflictData data={data} />
    </button>
  );
}

function VariableConflictDialog({ conflicts, onResolve }) {
  let sceneManager = useSceneManager(),
    { closeModal } = useModal(),
    [state, setState] = React.useState(() => {
      let document2 = sceneManager.documentManager.document,
        value = new Set();
      return conflicts.map((item) => {
        let result = C5(
          w5(item.name),
          (arg1) => sceneManager.variableManager.variables.has(ST(arg1, document2)) || value.has(arg1),
        );
        value.add(result);
        return {
          newName: result,
          mode: 1,
        };
      });
    });
  function handleAction(arg1, arg2) {
    setState((arg12) => {
      let items = [...arg12];
      items[arg1] = {
        ...items[arg1],
        mode: arg2,
      };
      return items;
    });
  }
  function handleAction2() {
    let items = [];
    for (let number = 0; number < state.length; number++) {
      let value = state[number],
        value2 = conflicts[number];
      switch (value.mode) {
        case 0:
          items.push({
            name: value2.name,
            action: Qft.MapToExisting,
            targetName: value2.name,
          });
          break;
        case 1:
          items.push({
            name: value2.name,
            action: Qft.ImportAsNew,
            newName: value.newName,
            value: value2.incoming,
          });
          break;
        default: {
          let mode = value.mode;
          variableConflictModalLogger.error(`Unknown conflict mode: "${mode}"`);
          break;
        }
      }
    }
    onResolve(items);
    closeModal();
  }
  return (
    <ModalContent
      className="max-w-[440px] max-h-[80vh] flex flex-col !animate-none !duration-0"
      onOpenAutoFocus={(event) => event.preventDefault()}
    >
      <ModalHeader className="text-left">
        <ModalTitle className="flex items-center gap-1.5">
          <TriangleAlertIcon className="size-4 shrink-0 text-amber-600 dark:text-amber-400" />
          <FormattedMessage id="properties.variableConflict.title" defaultMessage="Variable conflicts" />
        </ModalTitle>
        <p className="text-xs text-muted-foreground">
          <FormattedMessage
            id="properties.variableConflict.description"
            defaultMessage="These variables already exist in this document with a different value. Choose which value to keep for each."
          />
        </p>
      </ModalHeader>
      <div className="flex flex-col overflow-y-auto flex-1 p-px">
        <div className="sticky top-0 z-10 grid grid-cols-2 gap-2 bg-background pb-2 text-xxs font-medium uppercase tracking-wide text-muted-foreground">
          <span>
            <FormattedMessage
              id="properties.variableConflict.useExisting"
              defaultMessage="Use existing"
            />
          </span>
          <span>
            <FormattedMessage id="properties.variableConflict.addRenamed" defaultMessage="Add renamed" />
          </span>
        </div>
        <div className="flex flex-col gap-3">
          {state.map((item, index) => {
            let value = conflicts[index];
            return (
              <div className="grid grid-cols-2 gap-2" key={value.name}>
                <ConflictOption
                  selected={item.mode === 0}
                  onClick={() => handleAction(index, 0)}
                  name={value.name}
                  data={value.existing}
                />
                <ConflictOption
                  selected={item.mode === 1}
                  onClick={() => handleAction(index, 1)}
                  name={item.newName}
                  data={value.incoming}
                />
              </div>
            );
          })}
        </div>
      </div>
      <div className="flex flex-col gap-1.5">
        <PropertyButton
          variant={yTn.Primary}
          size={bTn.Large}
          className="w-full"
          onClick={handleAction2}
        >
          <FormattedMessage id="properties.variableConflict.paste" defaultMessage="Paste" />
        </PropertyButton>
        <PropertyButton size={bTn.Large} className="w-full" onClick={closeModal}>
          <FormattedMessage id="properties.variableConflict.cancel" defaultMessage="Cancel" />
        </PropertyButton>
      </div>
    </ModalContent>
  );
}

function Upr() {
  let options = {
      gpuContextKind: `none`,
      gpuNoPerformanceCaveat: false,
    },
    result = document.createElement(`canvas`);
  result.addEventListener(`webglcontextcreationerror`, (arg1) => {
    arg1 instanceof WebGLContextEvent && (options.gpuContextCreationError = arg1.statusMessage);
  });
  let context = result.getContext(`webgl2`);
  if (
    (context
      ? ((options.gpuContextKind = `webgl2`),
        (options.gpuMaxSamples = context.getParameter(WebGL2RenderingContext.MAX_SAMPLES)))
      : ((context = result.getContext(`webgl`)), context && (options.gpuContextKind = `webgl`)),
    context)
  ) {
    options.gpuVendor = context.getParameter(context.VENDOR);
    options.gpuRenderer = context.getParameter(context.RENDERER);
    options.gpuVersion = context.getParameter(context.VERSION);
    options.gpuShadingLanguageVersion = context.getParameter(context.SHADING_LANGUAGE_VERSION);
    options.gpuMaxTextureSize = context.getParameter(context.MAX_TEXTURE_SIZE);
    let extension = context.getExtension(`WEBGL_debug_renderer_info`);
    extension &&
      ((options.gpuUnmaskedVendor = context.getParameter(extension.UNMASKED_VENDOR_WEBGL)),
      (options.gpuUnmaskedRenderer = context.getParameter(extension.UNMASKED_RENDERER_WEBGL)));
    context.getExtension(`WEBGL_lose_context`)?.loseContext();
  }
  let context2 = document.createElement(`canvas`).getContext(`webgl2`, {
    failIfMajorPerformanceCaveat: true,
  });
  context2 &&
    ((options.gpuNoPerformanceCaveat = true),
    context2.getExtension(`WEBGL_lose_context`)?.loseContext());
  return options;
}

var Wpr = (function (arg1) {
  arg1[(arg1.HardwareAcceleration = 0)] = `HardwareAcceleration`;
  arg1[(arg1.Unknown = 1)] = `Unknown`;
  return arg1;
})({});
function StartupError({ kind }) {
  return (
    <div className="w-full h-full fixed top-0 left-0 z-40 flex items-center justify-center bg-background p-6">
      <div
        className="absolute top-0 left-0 right-0 drag"
        style={{
          height: 36,
        }}
      />
      <div className="max-w-2xl text-center">
        <TriangleAlertIcon className="mx-auto h-10 w-10 text-red-500 mb-3 stroke-[1.5]" />
        {kind === 0 ? (
          <jsxRuntime.Fragment>
            <h1 className="text-lg font-semibold mb-2">
              <FormattedMessage
                id="startupError.gpu.title"
                defaultMessage="Hardware acceleration unavailable"
              />
            </h1>
            <p className="text-sm text-muted-foreground text-balance">
              <FormattedMessage
                id="startupError.gpu.description"
                defaultMessage="OpenCanvas couldn't access the GPU on this machine. Make sure your device has hardware acceleration enabled."
              />
            </p>
            <p className="mt-3 text-sm text-muted-foreground text-balance">
              <FormattedMessage
                id="startupError.restart"
                defaultMessage="Please restart the app and try again."
              />
            </p>
          </jsxRuntime.Fragment>
        ) : (
          <jsxRuntime.Fragment>
            <h1 className="text-lg font-semibold mb-2">
              <FormattedMessage
                id="startupError.unknown.title"
                defaultMessage="Failed to start OpenCanvas"
              />
            </h1>
            <p className="text-sm text-muted-foreground text-balance">
              <FormattedMessage
                id="startupError.unknown.description"
                defaultMessage="Something went wrong while starting OpenCanvas."
              />
            </p>
            <p className="mt-3 text-sm text-muted-foreground text-balance">
              <FormattedMessage
                id="startupError.restart"
                defaultMessage="Please restart the app and try again."
              />
            </p>
          </jsxRuntime.Fragment>
        )}
      </div>
    </div>
  );
}

export { StartupError, Upr, VariableConflictDialog, Wpr };
