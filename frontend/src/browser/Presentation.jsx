import {
  $_,
  ArrowLeftIcon,
  ArrowRightIcon,
  Button,
  CH,
  ChevronLeftIcon,
  ChevronRightIcon,
  ContextMenu,
  DeviceIndicator,
  DeviceLoading,
  DeviceLoadingIcon,
  FI,
  Input,
  Maximize2Icon,
  Minimize2Icon,
  React,
  ScanIcon,
  TH,
  Tooltip,
  VS,
  XIcon,
  Y_t,
  ZoomInIcon,
  ZoomOutIcon,
  _C,
  ak,
  cM,
  classNames,
  createContextScope,
  defineMessages,
  e1,
  f5,
  jsxRuntime,
  lwn,
  p5,
  platform,
  useIntl,
  useSceneManager,
  vmn,
  wH,
} from "../runtime.js";

function PresentationBreadcrumb({ node, first }) {
  let sceneManager = useSceneManager(),
    intl = useIntl(),
    result = lwn(node),
    [state, setState] = React.useState(),
    ref = React.useRef(null),
    result2 = vmn();
  React.useEffect(() => {
    if (!first) return;
    let handleAction2 = (arg1) => {
      arg1 === VS.FocusBrowserUrl && ref.current?.focus();
    };
    sceneManager.eventEmitter.on(`uiCommand`, handleAction2);
    return () => {
      sceneManager.eventEmitter.off(`uiCommand`, handleAction2);
    };
  }, [sceneManager, first]);
  let value = first && platform.isElectron && platform.isMac && !result2,
    handleAction = () => {
      if (state === void 0) return;
      let result3 = $_(
        state.trim(),
        sceneManager.documentManager.document.uri,
        sceneManager.config.data.browserSearchEngine,
      );
      setState(void 0);
      result3 !== (node.properties.url ?? ``) &&
        FI(sceneManager, (arg1) => {
          arg1.update(node, {
            url: result3.length === 0 ? void 0 : result3,
          });
        });
    };
  return (
    <div
      className={classNames(ak, `no-drag flex min-w-0 flex-1 items-center gap-1 px-[7px]`)}
      style={{
        height: 40,
      }}
    >
      {value && (
        <div
          aria-hidden="true"
          className="h-full shrink-0"
          style={{
            width: 69,
          }}
        />
      )}
      <Tooltip
        side="bottom"
        content={intl.formatMessage({
          id: `browser.presentation.back`,
          defaultMessage: `Back`,
        })}
      >
        <Button
          variant="ghost"
          size="icon"
          aria-label={intl.formatMessage({
            id: `browser.presentation.back`,
            defaultMessage: `Back`,
          })}
          disabled={!result.canGoBack}
          onPointerDown={TH}
          onClick={() => sceneManager.eventEmitter.emit(`navigateBrowserNode`, node, `back`)}
          className={CH}
        >
          <ArrowLeftIcon className={wH} />
        </Button>
      </Tooltip>
      <Tooltip
        side="bottom"
        content={intl.formatMessage({
          id: `browser.presentation.forward`,
          defaultMessage: `Forward`,
        })}
      >
        <Button
          variant="ghost"
          size="icon"
          aria-label={intl.formatMessage({
            id: `browser.presentation.forward`,
            defaultMessage: `Forward`,
          })}
          disabled={!result.canGoForward}
          onPointerDown={TH}
          onClick={() => sceneManager.eventEmitter.emit(`navigateBrowserNode`, node, `forward`)}
          className={CH}
        >
          <ArrowRightIcon className={wH} />
        </Button>
      </Tooltip>
      <Tooltip
        side="bottom"
        content={intl.formatMessage({
          id: `browser.presentation.reload`,
          defaultMessage: `Reload`,
        })}
      >
        <Button
          variant="ghost"
          size="icon"
          aria-label={intl.formatMessage({
            id: `browser.presentation.reload`,
            defaultMessage: `Reload`,
          })}
          disabled={!result.hasPage}
          onPointerDown={TH}
          onClick={() => sceneManager.eventEmitter.emit(`reloadBrowserNode`, node)}
          className={CH}
        >
          <DeviceLoading loading={result.loading} />
        </Button>
      </Tooltip>
      <form
        className="relative mx-1 flex min-w-0 flex-1 items-center"
        onSubmit={(event) => {
          event.preventDefault();
          handleAction();
          ref.current?.blur();
        }}
      >
        <Input
          ref={ref}
          value={state ?? e1(result.url, false, sceneManager.documentManager.document.uri)}
          onChange={(event) => setState(event.target.value)}
          onFocus={(event) => {
            let result3 = e1(result.url, true, sceneManager.documentManager.document.uri);
            event.currentTarget.value = result3;
            setState(result3);
            event.currentTarget.select();
          }}
          onBlur={() => setState(void 0)}
          onKeyDown={(event) => {
            event.key === `Escape` && event.currentTarget.blur();
            event.stopPropagation();
          }}
          placeholder={intl.formatMessage({
            id: `browser.presentation.urlPlaceholder`,
            defaultMessage: `Search or enter a URL`,
          })}
          spellCheck={false}
          autoComplete="off"
          className="h-7 rounded-xl border-transparent bg-foreground/5 px-3 text-xs font-medium shadow-none hover:bg-foreground/[0.08] focus-visible:border-transparent focus-visible:ring-1 focus-visible:ring-foreground/20 dark:bg-foreground/15 dark:hover:bg-foreground/20 dark:focus-visible:ring-foreground/35 md:text-xs"
        />
        <DeviceLoadingIcon loading={result.loading && result.hasPage} />
      </form>
      <Tooltip side="bottom" content={intl.formatMessage(_C.changeDevice)}>
        <Button
          variant="ghost"
          size="icon"
          aria-label={intl.formatMessage({
            id: `browser.presentation.device`,
            defaultMessage: `Device`,
          })}
          onPointerDown={TH}
          onClick={() => FI(sceneManager, (arg1) => node.cycleViewportDevice(arg1))}
          className={CH}
        >
          <DeviceIndicator deviceId={result.deviceId} />
        </Button>
      </Tooltip>
    </div>
  );
}

function PresentationMenu({ presentation }) {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg1) => (
        sceneManager.eventEmitter.on(`afterUpdate`, arg1),
        () => {
          sceneManager.eventEmitter.off(`afterUpdate`, arg1);
        }
      ),
      [sceneManager],
    ),
    syncExternalStore = React.useSyncExternalStore(callback, () => presentation.progress > 0),
    syncExternalStore2 = React.useSyncExternalStore(callback, () => presentation.canToggleSize),
    intl = useIntl(),
    [value] = cM(`browserPresentationSize`),
    value2,
    value3;
  switch (value) {
    case p5.ActualSize:
      ((value2 = intl.formatMessage({
        id: `browser.presentation.fillWindow`,
        defaultMessage: `Fill Window`,
      })),
        (value3 = <Maximize2Icon className="w-4 h-4" />));
      break;
    case p5.Fill:
      ((value2 = intl.formatMessage({
        id: `browser.presentation.actualSize`,
        defaultMessage: `Actual Size`,
      })),
        (value3 = <Minimize2Icon className="w-4 h-4" />));
      break;
    default:
      throw Error(`Unhandled browser presentation size ${value}`);
  }
  let ref = React.useRef(null);
  React.useLayoutEffect(() => {
    let handleAction = () => {
      ref.current &&
        ((ref.current.style.opacity = String(presentation.progress)),
        (ref.current.inert = presentation.progress < 1));
    };
    handleAction();
    sceneManager.eventEmitter.on(`afterUpdate`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`afterUpdate`, handleAction);
    };
  }, [sceneManager, presentation]);
  return syncExternalStore ? (
    <div
      ref={ref}
      className="drag absolute inset-x-0 top-0 z-50 flex items-start gap-2 px-2 pt-2 text-foreground select-none pointer-events-auto"
      style={{
        height: 48,
        opacity: presentation.progress,
      }}
    >
      {presentation.nodes.map((item, index) => (
        <div className="flex min-w-0 flex-1 items-start gap-2" key={item.id}>
          <PresentationBreadcrumb node={item} first={index === 0} />
          {index === presentation.nodes.length - 1 && (
            <div
              className={classNames(
                `relative rounded-island island-shine bg-island shadow-island`,
                `flex shrink-0 items-center px-[7px]`,
              )}
              style={{
                height: 40,
              }}
            >
              {syncExternalStore2 && (
                <Tooltip side="bottom" content={value2}>
                  <Button
                    variant="ghost"
                    size="icon"
                    onClick={() => presentation.toggleSize()}
                    aria-label={value2}
                    onPointerDown={TH}
                    className="no-drag h-7 w-7 rounded-full"
                  >
                    {value3}
                  </Button>
                </Tooltip>
              )}
              <Tooltip
                side="bottom"
                content={intl.formatMessage({
                  id: `browser.presentation.stopPresenting`,
                  defaultMessage: `Stop Presenting`,
                })}
                shortcut="Esc"
              >
                <Button
                  variant="ghost"
                  size="icon"
                  onClick={() => presentation.stop()}
                  aria-label={intl.formatMessage({
                    id: `browser.presentation.stopPresenting`,
                    defaultMessage: `Stop Presenting`,
                  })}
                  onPointerDown={TH}
                  className="no-drag h-7 w-7 rounded-full"
                >
                  <XIcon className="w-4 h-4" />
                </Button>
              </Tooltip>
            </div>
          )}
        </div>
      ))}
    </div>
  ) : null;
}

var PresentationProvider = (0, React.memo)(function ({ manager, children }) {
  let [items, setItems] = React.useState([]),
    callback = React.useCallback(
      (arg1) => {
        if (manager == null) return;
        if (arg1.target.closest(`[data-pencil-canvas-overlay]`)) {
          arg1.stopPropagation();
          return;
        }
        let boundingClientRect = arg1.currentTarget.getBoundingClientRect(),
          value = arg1.clientX - boundingClientRect.left,
          value2 = arg1.clientY - boundingClientRect.top;
        manager.selectionManager.selectForContextMenu(value, value2);
        setItems(Y_t(manager, manager.camera.toWorld(value, value2)));
      },
      [manager],
    );
  return (
    <ContextMenu
      items={items}
      disabled={manager == null}
      className="h-full w-full"
      onContextMenuCapture={callback}
    >
      {children}
    </ContextMenu>
  );
});
var EH = `w-7 h-7 bg-background/60 backdrop-blur-xl backdrop-saturate-150 no-drag`;
var DH = defineMessages({
  stopPresenting: {
    id: `slides.presentation.stopPresenting`,
    defaultMessage: `Stop Presenting`,
  },
  zoomToActualSize: {
    id: `slides.presentation.zoomToActualSize`,
    defaultMessage: `Zoom to 100%`,
  },
  zoomToFit: {
    id: `slides.presentation.zoomToFit`,
    defaultMessage: `Zoom to Fit`,
  },
  previousSlide: {
    id: `slides.presentation.previousSlide`,
    defaultMessage: `Previous slide`,
  },
  nextSlide: {
    id: `slides.presentation.nextSlide`,
    defaultMessage: `Next slide`,
  },
});
function OH(arg1) {
  arg1.preventDefault();
}

function StopPresentation({ onStop }) {
  let result = useIntl().formatMessage(DH.stopPresenting);
  return (
    <div className="absolute top-3 right-3 z-50 pointer-events-auto">
      <Tooltip side="bottom" content={result} shortcut="Esc">
        <Button
          variant="ghost"
          size="icon"
          onClick={onStop}
          aria-label={result}
          onPointerDown={OH}
          className={EH}
          tabIndex={-1}
        >
          <ScanIcon className="w-4 h-4" />
        </Button>
      </Tooltip>
    </div>
  );
}

function PresentationControls({ presentation }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    [value] = cM(`presentationZoom`),
    callback = React.useCallback(
      (arg1) => (
        sceneManager.camera.on(`change`, arg1),
        () => {
          sceneManager.camera.off(`change`, arg1);
        }
      ),
      [sceneManager],
    ),
    syncExternalStore = React.useSyncExternalStore(callback, () => presentation.toggleZoomsIn),
    value2;
  switch (value) {
    case f5.Fit:
      value2 = intl.formatMessage(DH.zoomToActualSize);
      break;
    case f5.ActualSize:
      value2 = intl.formatMessage(DH.zoomToFit);
      break;
    default:
      throw Error(`Unhandled presentation zoom ${value}`);
  }
  let value3;
  value3 = syncExternalStore ? <ZoomInIcon className="w-4 h-4" /> : <ZoomOutIcon className="w-4 h-4" />;
  return (
    <jsxRuntime.Fragment>
      <StopPresentation onStop={() => presentation.stop()} />
      <div className="absolute bottom-3 right-3 z-50 flex items-center gap-1 pointer-events-auto">
        <Tooltip side="top" content={value2}>
          <Button
            variant="ghost"
            size="icon"
            onClick={() => presentation.toggleZoom()}
            aria-label={value2}
            onPointerDown={OH}
            className={EH}
            tabIndex={-1}
          >
            {value3}
          </Button>
        </Tooltip>
        <Button
          variant="ghost"
          size="icon"
          onClick={() => presentation.step(-1)}
          aria-label={intl.formatMessage(DH.previousSlide)}
          onPointerDown={OH}
          className={EH}
          tabIndex={-1}
        >
          <ChevronLeftIcon className="w-4 h-4" />
        </Button>
        <Button
          variant="ghost"
          size="icon"
          onClick={() => presentation.step(1)}
          aria-label={intl.formatMessage(DH.nextSlide)}
          onPointerDown={OH}
          className={EH}
          tabIndex={-1}
        >
          <ChevronRightIcon className="w-4 h-4" />
        </Button>
      </div>
    </jsxRuntime.Fragment>
  );
}

function _wn(arg1, [value, value2]) {
  return Math.min(value2, Math.max(value, arg1));
}

function vwn(arg1, arg2) {
  return React.useReducer((arg12, arg22) => arg2[arg12][arg22] ?? arg12, arg1);
}

var ywn = `ScrollArea`;
var [bwn, xwn] = createContextScope(ywn);
var [Swn, kH] = bwn(ywn);

export { PresentationControls, PresentationMenu, PresentationProvider, Swn, _wn, bwn, kH, vwn, ywn };
