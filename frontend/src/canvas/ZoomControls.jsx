import {
  $I,
  Button,
  Cn,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRoot,
  MenuTrigger,
  MinusIcon,
  MonitorIcon,
  PlusIcon,
  React,
  RotateCwIcon,
  SmartphoneIcon,
  TabletIcon,
  classNames,
  e_t,
  i_t,
  iwn,
  n_t,
  nwn,
  r_t,
  rwn,
  t_t,
  useDialogHost,
  useIntl,
  useSceneManager,
  z,
} from "../runtime.js";

function ShortcutLabel({ label, labelValues, shortcut, onSelect }) {
  let intl = useIntl();
  return (
    <MenuItem className={iwn} onClick={onSelect}>
      <span className="relative">{intl.formatMessage(label, labelValues)}</span>
      {shortcut ? (
        <span className="relative ml-auto pl-4 text-xxs tracking-widest text-muted-foreground">
          {shortcut.join(``)}
        </span>
      ) : null}
    </MenuItem>
  );
}

function ZoomControls() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    dialogHost = useDialogHost(),
    ref = React.useRef(null);
  React.useLayoutEffect(() => {
    let handleAction = () => {
      let value = ref.current;
      if (!value) return;
      let result = Math.round(sceneManager.camera.zoom * 100);
      value.textContent = `${result}%`;
      value.toggleAttribute(`data-long`, result >= 1e4);
    };
    handleAction();
    sceneManager.eventEmitter.on(`cameraChangeDebounced`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`cameraChangeDebounced`, handleAction);
    };
  }, [sceneManager]);
  let handleSelect = () => {
      sceneManager.actions.run(e_t);
    },
    handleClick = () => {
      sceneManager.actions.run(t_t);
    },
    handleSelect2 = () => {
      sceneManager.actions.run(r_t);
    },
    handleSelect3 = () => {
      sceneManager.actions.run(i_t);
    },
    handleSelect4 = () => {
      sceneManager.camera.setZoom(0.5, true);
    },
    handleSelect5 = () => {
      sceneManager.actions.run(n_t);
    },
    handleSelect6 = () => {
      sceneManager.camera.setZoom(2, true);
    },
    handleMouseDown = (arg1) => {
      arg1.preventDefault();
    };
  return (
    <div className="zoom-controls relative flex items-center gap-px rounded-island island-shine bg-island p-0.5 shadow-island select-none pointer-events-auto">
      <Button
        type="button"
        variant="ghost"
        size="icon"
        className="h-7 w-7"
        aria-label={intl.formatMessage({
          id: `zoom.zoomOut`,
          defaultMessage: `Zoom Out`,
        })}
        onMouseDown={handleMouseDown}
        onClick={handleClick}
        tabIndex={-1}
      >
        <MinusIcon className="h-4 w-4 text-zinc-800 dark:text-zinc-100" />
      </Button>
      <MenuRoot modal={false}>
        <MenuTrigger
          ref={ref}
          aria-label={intl.formatMessage({
            id: `zoom.zoomLevel`,
            defaultMessage: `Zoom level`,
          })}
          className="h-7 w-[50px] text-center font-mono text-xs text-zinc-800 data-[long]:text-[10px] outline-none hover:bg-foreground/5 data-[popup-open]:bg-foreground/5 dark:text-zinc-100 dark:hover:bg-foreground/10 dark:data-[popup-open]:bg-foreground/10"
          tabIndex={-1}
          onMouseDown={handleMouseDown}
        />
        <MenuPortal container={dialogHost ?? void 0}>
          <MenuPositioner
            side="top"
            align="center"
            sideOffset={8}
            collisionPadding={8}
            className="z-50 outline-none"
          >
            <MenuPopup className={rwn} finalFocus={false}>
              <ShortcutLabel label={e_t.label} shortcut={$I(e_t)} onSelect={handleSelect} />
              <ShortcutLabel label={t_t.label} shortcut={$I(t_t)} onSelect={handleClick} />
              <ShortcutLabel label={r_t.label} shortcut={$I(r_t)} onSelect={handleSelect2} />
              <ShortcutLabel label={i_t.label} shortcut={$I(i_t)} onSelect={handleSelect3} />
              <ShortcutLabel
                label={nwn.zoomTo}
                labelValues={{
                  percent: 0.5,
                }}
                onSelect={handleSelect4}
              />
              <ShortcutLabel label={n_t.label} shortcut={$I(n_t)} onSelect={handleSelect5} />
              <ShortcutLabel
                label={nwn.zoomTo}
                labelValues={{
                  percent: 2,
                }}
                onSelect={handleSelect6}
              />
            </MenuPopup>
          </MenuPositioner>
        </MenuPortal>
      </MenuRoot>
      <Button
        type="button"
        variant="ghost"
        size="icon"
        className="h-7 w-7"
        aria-label={intl.formatMessage({
          id: `zoom.zoomIn`,
          defaultMessage: `Zoom In`,
        })}
        onMouseDown={handleMouseDown}
        onClick={handleSelect}
        tabIndex={-1}
      >
        <PlusIcon className="h-4 w-4 text-zinc-800 dark:text-zinc-100" />
      </Button>
    </div>
  );
}

function ZoomDivider({ clearance }) {
  return (
    <div
      data-canvas-bottom-control
      style={{ "--composer-clearance": clearance ? clearance + "px" : undefined }}
      className="absolute right-2 bottom-2 z-10 flex items-center gap-2"
    >
      <ZoomControls />
    </div>
  );
}

function DeviceLoadingIcon({ loading }) {
  let [state, setState] = React.useState(`idle`),
    [state2, setState2] = React.useState(0),
    ref = React.useRef(false);
  React.useEffect(() => {
    if (loading) {
      ref.current = true;
      setState(`loading`);
      setState2(0.08);
      let result2 = window.setInterval(() => {
        setState2((arg1) => arg1 + (0.9 - arg1) * 0.15);
      }, 250);
      return () => window.clearInterval(result2);
    }
    if (!ref.current) return;
    ref.current = false;
    setState(`finishing`);
    setState2(1);
    let result = window.setTimeout(() => {
      setState(`idle`);
      setState2(0);
    }, 600);
    return () => window.clearTimeout(result);
  }, [loading]);
  return state === `idle` ? null : (
    <div
      aria-hidden
      className="pointer-events-none absolute inset-x-0 top-1/2 h-7 -translate-y-1/2 overflow-hidden rounded-full"
    >
      <div
        className="absolute bottom-0 left-0 h-0.5 rounded-full bg-sky-400"
        style={{
          width: `${state2 * 100}%`,
          opacity: state === `finishing` ? 0 : 1,
          transition: `width 250ms ease-out, opacity 200ms ease-out 300ms`,
        }}
      />
    </div>
  );
}

var CH = `no-drag h-7 w-7 rounded-full disabled:opacity-30 dark:disabled:opacity-45`;
var wH = `w-3.5 h-3.5`;
function TH(arg1) {
  arg1.preventDefault();
}

function cwn(arg1) {
  return {
    url: arg1.properties.resolved.url ?? ``,
    hasPage: arg1.hasPage,
    loading: arg1.isLoading,
    canGoBack: arg1.canGoBack,
    canGoForward: arg1.canGoForward,
    deviceId: arg1.properties.resolved.deviceId ?? `responsive`,
  };
}

function lwn(arg1) {
  let sceneManager = useSceneManager(),
    ref = React.useRef(void 0),
    callback = React.useCallback(
      (arg12) => (
        sceneManager.eventEmitter.on(`afterUpdate`, arg12),
        () => {
          sceneManager.eventEmitter.off(`afterUpdate`, arg12);
        }
      ),
      [sceneManager],
    );
  return React.useSyncExternalStore(callback, () => {
    let result = cwn(arg1),
      value = ref.current;
    return value &&
      value.url === result.url &&
      value.hasPage === result.hasPage &&
      value.loading === result.loading &&
      value.canGoBack === result.canGoBack &&
      value.canGoForward === result.canGoForward &&
      value.deviceId === result.deviceId
      ? value
      : ((ref.current = result), result);
  });
}

function DeviceLoading({ loading }) {
  let [state, setState] = React.useState(loading);
  loading && !state && setState(true);
  return (
    <RotateCwIcon
      className={classNames(wH, state && `animate-spin [animation-duration:900ms]`)}
      onAnimationIteration={() => {
        loading || setState(false);
      }}
    />
  );
}

function DeviceIndicator({ deviceId }) {
  let result = Cn(deviceId);
  return z(result) ? (
    Math.min(result.width, result.height) < 600 ? (
      <SmartphoneIcon className={wH} />
    ) : (
      <TabletIcon className={wH} />
    )
  ) : (
    <MonitorIcon className={wH} />
  );
}

export { CH, DeviceIndicator, DeviceLoading, DeviceLoadingIcon, TH, ZoomDivider, lwn, wH };
