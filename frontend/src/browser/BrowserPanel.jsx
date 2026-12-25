import {
  $_,
  $lr,
  AppMenuButton,
  ArrowLeftIcon,
  ArrowRightIcon,
  Button,
  CameraIcon,
  ChevronRightIcon,
  Cn,
  CodeXmlIcon,
  DeviceLoadingIcon,
  Dh,
  Dn,
  Ee,
  EllipsisIcon,
  En,
  FolderOpenIcon,
  FormattedMessage,
  GalleryVerticalEndIcon,
  GlobeIcon,
  GripHorizontalIcon,
  HSt,
  ImportIcon,
  Input,
  IpcSingleton,
  Jlr,
  LoaderCircleIcon,
  Logger,
  Maximize2Icon,
  MenuAnchor,
  Minimize2Icon,
  On,
  PanelRightIcon,
  PickedElements,
  QI,
  Q_,
  Qj,
  Qlr,
  R_t,
  React,
  RotateCwIcon,
  ScanIcon,
  SquareMousePointerIcon,
  StyleStrip,
  Tn,
  Tooltip,
  UX,
  VS,
  XIcon,
  Zlr,
  _C,
  classNames,
  d3,
  defineMessages,
  e1,
  edr,
  j4,
  jU,
  kn,
  ok,
  platform,
  qlr,
  sk,
  tur,
  useAnalytics,
  useConfig,
  useIntl,
  useOptionalSceneManager,
  wn,
  z,
} from "../runtime.js";

var browserViewPanelLogger = new Logger(`editor:browser-view-panel`);
var rur = 480;
var iur = 360;
var aur = 1200;
var our = 240;
var sur = 16;
var cur = `browser-view-width`;
var lur = 8;
var uur = `browser-view-height`;
var dur = `browser-view-zoom`;
var fur = `browser-view-responsive-zoom`;
var pur = `browser-view-device`;
var mur = `calc(max(0px, min(
  50cqw - 2rem - var(--browser-address-label-width, 0px) / 2,
  100cqw - 2rem - var(--browser-address-actions-width) - var(--browser-address-label-width, 0px)
)) * var(--browser-address-settle))`;
var hur = [`https://pen.dev`, `https://docs.pen.dev`, `http://localhost:8080`];
var gur = [Tn, 0.15, 0.2, En, 0.3, 0.5, 0.75, 0.9, 1, 1.25, Dn];
function _ur(arg1) {
  return gur.find((item) => Math.abs(item - arg1) < 0.005) ?? arg1;
}

function vur(arg1, arg2, arg3, arg4, arg5) {
  let result = [...new Set(arg3)].sort((left, right) => left - right);
  return arg2 > 0
    ? d3(arg4, result.find((item) => item > arg1 + 1e-6) ?? result[result.length - 1], arg5)
    : d3(arg4, [...result].reverse().find((item) => item < arg1 - 1e-6) ?? result[0], arg5);
}

var yur = `browser-view-import-all`;
var WX = `browser-view-import-test`;
function bur(arg1, arg2, arg3) {
  let value = arg2?.warnings ?? [];
  if (value.length === 0) {
    Qj.success(arg1, {
      id: arg3,
    });
    return;
  }
  let result = j4();
  Qj.warning(
    result.formatMessage(
      {
        id: `browser.panel.toast.importedWithWarnings`,
        defaultMessage: `{count, plural, one {Imported with # warning.} other {Imported with # warnings.}}`,
      },
      {
        count: value.length,
      },
    ),
    {
      id: arg3,
      action: {
        label: result.formatMessage({
          id: `browser.panel.toast.viewWarnings`,
          defaultMessage: `View`,
        }),
        onClick: () =>
          window.alert(
            `${result.formatMessage(
              {
                id: `browser.panel.importWarningsTitle`,
                defaultMessage: `{count, plural, one {Import warning (#):} other {Import warnings (#):}}`,
              },
              {
                count: value.length,
              },
            )}\n\n${value.join(`
`)}`,
          ),
      },
    },
  );
}

function GX(arg1) {
  return !!arg1 && arg1 !== `about:blank` && !arg1.startsWith(`about:`);
}

function xur() {
  let result = Number(localStorage.getItem(cur));
  return Number.isFinite(result) && result >= iur ? result : rur;
}

function Sur() {
  let item = localStorage.getItem(uur);
  if (item === null) return;
  let result = Number(item);
  return Number.isFinite(result) && result >= our ? result : void 0;
}

function Cur(arg1, arg2) {
  if (arg1 !== void 0) {
    if (!(arg2 > 0)) return arg1;
    if (!(arg1 >= arg2 - sur)) return Math.max(our, Math.min(arg1, arg2));
  }
}

function wur(arg1) {
  let value = arg1?.getBoundingClientRect();
  return {
    width: value?.width ?? 0,
    height: value?.height ?? 0,
  };
}

function Tur(arg1, arg2) {
  let boundingClientRect = arg1.getBoundingClientRect(),
    value = boundingClientRect.left - arg2.x,
    value2 = boundingClientRect.top - arg2.y,
    options = {
      x: Math.round(value) - value,
      y: Math.round(value2) - value2,
    };
  (options.x !== arg2.x || options.y !== arg2.y) &&
    ((arg1.style.left = options.x === 0 ? `` : `${options.x}px`),
    (arg1.style.top = options.y === 0 ? `` : `${options.y}px`));
  return options;
}

function Eur(arg1) {
  let item = localStorage.getItem(arg1),
    value = item === null ? NaN : Number(item);
  return Number.isFinite(value) ? value : void 0;
}

function Dur() {
  let id2 = Cn(localStorage.getItem(pur) ?? `responsive`).id,
    result = Eur(id2 === `responsive` ? fur : dur);
  return {
    deviceId: id2,
    zoom: kn(id2, result === void 0 ? wn : _ur(result)),
  };
}

function BrowserToolbar({
  onToggleBrowserView,
  isCodingMode = false,
  onToggleCodingMode,
  viewportRef,
  bottomChromeRef,
  contentHeight,
  onHeightResizeStart,
  onHeightResizeReset,
  isHeightResizing,
  initialViewport,
  initialUrl,
  panel,
  hidden = false,
  hasCanvas = true,
}) {
  let iPC = IpcSingleton.getIPC(),
    intl = useIntl(),
    ref = React.useRef(panel);
  ref.current = panel;
  let ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    ref4 = React.useRef(null),
    ref5 = React.useRef(null),
    ref6 = React.useRef({
      x: 0,
      y: 0,
    }),
    [state, setState] = React.useState(),
    syncExternalStore = React.useSyncExternalStore(qlr, Jlr),
    ref7 = React.useRef(``),
    ref8 = React.useRef(null),
    callback = React.useCallback((arg1) => {
      let parentElement = arg1?.parentElement;
      if (!arg1 || !parentElement) return;
      let handleAction11 = (arg12) => {
        parentElement.style.setProperty(`--browser-address-label-width`, `${arg12}px`);
      };
      handleAction11(arg1.getBoundingClientRect().width);
      let value18 = new ResizeObserver(([value19]) => {
        handleAction11(value19.contentRect.width);
      });
      value18.observe(arg1);
      return () => {
        value18.disconnect();
        parentElement.style.removeProperty(`--browser-address-label-width`);
      };
    }, []),
    optionalSceneManager = useOptionalSceneManager(),
    uri = optionalSceneManager?.documentManager.document.uri,
    config = useConfig();
  React.useEffect(() => {
    let handleAction11 = (arg1) => {
      arg1 === VS.FocusBrowserUrl && ref8.current?.focus();
    };
    optionalSceneManager?.eventEmitter.on(`uiCommand`, handleAction11);
    return () => {
      optionalSceneManager?.eventEmitter.off(`uiCommand`, handleAction11);
    };
  }, [optionalSceneManager]);
  let ref9 = React.useRef(false),
    [state2, setState2] = React.useState(initialUrl),
    [state3, setState3] = React.useState({
      url: ``,
      title: ``,
      canGoBack: false,
      canGoForward: false,
      loading: false,
      zoom: wn,
    }),
    [capture, setCapture] = React.useState(),
    [state4, setState4] = React.useState(),
    [state5, setState5] = React.useState(() =>
      initialViewport
        ? {
            deviceId: Cn(initialViewport.deviceId).id,
            zoom: kn(initialViewport.deviceId, initialViewport.zoom),
          }
        : Dur(),
    ),
    ref10 = React.useRef(state5);
  React.useEffect(() => {
    if (!initialViewport) return;
    let id2 = Cn(initialViewport.deviceId).id,
      result5 = kn(id2, initialViewport.zoom);
    setState5({
      deviceId: id2,
      zoom: result5,
    });
    ref.current?.setViewport(UX(id2, result5), id2);
  }, [initialViewport]);
  let { deviceId, zoom } = state5,
    result = Cn(deviceId),
    value = z(result) ? result : void 0,
    [state6, setState6] = React.useState(),
    memo = React.useMemo(() => {
      if (!value || !state6) return;
      let result5 = Math.min(state6.width / value.width, state6.height / value.height);
      return result5 > 0 && Number.isFinite(result5) ? result5 : void 0;
    }, [value, state6]),
    memo2 = React.useMemo(
      () => (value ? (memo ?? UX(deviceId, zoom)) : UX(deviceId, zoom)),
      [value, memo, deviceId, zoom],
    ),
    result2 = _ur(zoom),
    result3 = Kur(result),
    value2 = qX[(qX.indexOf(result3) + 1) % qX.length];
  React.useEffect(() => {
    let value18 = ref4.current;
    if (!value18) return;
    let handleAction11 = () =>
        setState6({
          width: Math.max(0, value18.clientWidth - 16),
          height: Math.max(0, value18.clientHeight - 16),
        }),
      value19 = new ResizeObserver(handleAction11);
    value19.observe(value18);
    handleAction11();
    return () => value19.disconnect();
  }, []);
  React.useEffect(() => {
    value && memo && ref.current?.setViewport(memo, value.id);
  }, [value, memo]);
  let value3 = state2 !== void 0 || state3.loading,
    value4 = GX(state2 ?? ``) || GX(state3.url),
    value5 = state2 ?? state3.url,
    result4 = Q_(value5),
    value6 = value4 ? e1(value5, false, uri) : ``,
    value7 = state ?? value6,
    value8 = result4.startsWith(`file://`) ? result4 : void 0,
    value9 = value4 ? value : void 0,
    value10 = value9 !== void 0,
    memo3 = React.useMemo(() => (state3.pick ? HSt(state3.pick.element) : void 0), [state3.pick]),
    value11 = !!(state3.pickerActive || state3.pick),
    ref11 = React.useRef(state3.pick);
  state3.pick && (ref11.current = state3.pick);
  let value12 = state3.pick ?? ref11.current,
    analytics = useAnalytics(),
    [state7, setState7] = React.useState(false),
    [state8, setState8] = React.useState(false),
    [state9, setState9] = React.useState(false),
    [state10, setState10] = React.useState(),
    [state11, setState11] = React.useState([]),
    [state12, setState12] = React.useState(-1),
    ref12 = React.useRef(``),
    ref13 = React.useRef(value4),
    ref14 = React.useRef(hidden);
  ref14.current = hidden;
  let callback2 = React.useCallback(() => {
      let value18 = ref3.current,
        value19 = ref2.current;
      if (!value19 || ref14.current) return;
      let value20 = ref15.current;
      value18 && (ref6.current = Tur(value18, ref6.current));
      let boundingClientRect = value19.getBoundingClientRect(),
        value21 = ref4.current,
        value22 = value21?.getBoundingClientRect(),
        value23;
      if (value21 && value22) {
        let result6 = Math.max(boundingClientRect.left, value22.left),
          result7 = Math.max(boundingClientRect.top, value22.top),
          result8 = Math.min(boundingClientRect.right, value22.left + value21.clientWidth),
          result9 = Math.min(boundingClientRect.bottom, value22.top + value21.clientHeight);
        value23 = {
          x: result6,
          y: result7,
          width: Math.max(0, result8 - result6),
          height: Math.max(0, result9 - result7),
        };
      }
      let options = {
          x: boundingClientRect.left,
          y: boundingClientRect.top,
          width: Math.max(0, boundingClientRect.width),
          height: Math.max(0, boundingClientRect.height),
          clip: value23,
        },
        value24 =
          value20 && `zoom` in value20
            ? {
                width: options.width / value20.zoom,
                height: options.height / value20.zoom,
              }
            : value20,
        result5 = JSON.stringify({
          bounds: options,
          viewportCss: value24,
        });
      result5 !== ref12.current &&
        ((ref12.current = result5), ref.current?.setRect(options, value23, value24));
    }, []),
    ref15 = React.useRef(void 0);
  React.useLayoutEffect(() => {
    ref15.current = value9
      ? {
          width: value9.width,
          height: value9.height,
        }
      : {
          zoom: memo2,
        };
    ref12.current = ``;
    callback2();
  }, [value9, memo2, callback2]);
  React.useLayoutEffect(() => {
    ref12.current = ``;
    hidden ? ref.current?.setRect(void 0) : callback2();
  }, [hidden, callback2]);
  React.useLayoutEffect(() => {
    ref13.current = value4;
    ref12.current = ``;
    callback2();
  }, [value4, callback2]);
  React.useEffect(() => {
    if (panel)
      return panel.subscribePresenceNav((arg1) => {
        setState4((arg12) => ({
          color: arg1?.color ?? `#607dff`,
          id: (arg12?.id ?? 0) + 1,
        }));
      });
  }, [panel]);
  React.useLayoutEffect(() => {
    let value18 = ref10.current;
    ref.current?.setViewport(UX(value18.deviceId, value18.zoom), value18.deviceId);
    let value19 = ref2.current,
      value20 = ref4.current,
      value21 = ref5.current,
      value22;
    if (value19 || value20 || value21) {
      let handleAction11 = () => {
        ref12.current = ``;
        callback2();
      };
      value22 = new ResizeObserver(handleAction11);
      value19 && value22.observe(value19);
      value20 && value22.observe(value20);
      value21 && value22.observe(value21);
      let value23 = value19?.closest(`[data-browser-view-panel]`);
      value23 && value22.observe(value23);
      handleAction11();
    }
    value20?.addEventListener(`scroll`, callback2, {
      passive: true,
    });
    window.addEventListener(`resize`, callback2);
    return () => {
      value22?.disconnect();
      value20?.removeEventListener(`scroll`, callback2);
      window.removeEventListener(`resize`, callback2);
      ref.current?.setRect(void 0);
    };
  }, [callback2]);
  React.useEffect(() => {
    if (!panel) return;
    let handleAction11 = (arg1) => {
      arg1.webContentsId === panel.webContentsId() &&
        setState3((arg12) => ({
          ...arg12,
          pickerActive: arg1.picking,
          pick: arg1.pick,
        }));
    };
    iPC.on(`browser-node:picker-state`, handleAction11);
    return () => {
      iPC.off(`browser-node:picker-state`, handleAction11);
    };
  }, [iPC, panel]);
  React.useEffect(() => {
    if (panel)
      return panel.subscribe((arg1) => {
        let { capture: capture2, ...rest } = arg1;
        setState3((arg12) => ({
          ...arg12,
          ...rest,
        }));
        (0, Dh.flushSync)(() => setCapture(capture2));
        GX(arg1.url) && setState2(void 0);
        let result5 = e1(arg1.url);
        !arg1.loading &&
          GX(arg1.url) &&
          result5 !== ref7.current &&
          (Zlr(result5), (ref7.current = result5));
      });
  }, [panel]);
  React.useEffect(() => {
    let handleAction11 = () => ref8.current?.blur(),
      handleAction12 = (arg1) => {
        ref9.current && arg1.target !== ref8.current && handleAction11();
      };
    window.addEventListener(`blur`, handleAction11);
    window.addEventListener(`pointerdown`, handleAction12, true);
    return () => {
      window.removeEventListener(`blur`, handleAction11);
      window.removeEventListener(`pointerdown`, handleAction12, true);
    };
  }, []);
  React.useEffect(() => {
    state3.loadError && Qj.error(state3.loadError);
  }, [state3.loadError]);
  let callback3 = React.useCallback(() => {
      setState2(void 0);
      ref.current?.dismiss();
    }, []),
    callback4 = React.useCallback((arg1, arg2) => {
      setState5({
        deviceId: arg1,
        zoom: arg2,
      });
      localStorage.setItem(pur, arg1);
      localStorage.setItem(dur, String(arg2));
      arg1 === `responsive` && localStorage.setItem(fur, String(arg2));
      ref.current?.setViewport(UX(arg1, arg2), arg1);
    }, []),
    callback5 = React.useCallback(
      (arg1) => {
        callback4(deviceId, kn(deviceId, arg1));
      },
      [callback4, deviceId],
    ),
    callback6 = React.useCallback(
      (arg1) => {
        let result5 = Cn(arg1),
          value18 = result5.id === `responsive` ? (Eur(fur) ?? 0.5) : _ur(zoom),
          result6 = tur(result5.id, value18, wur(ref4.current));
        callback4(result5.id, result6);
        ref12.current = ``;
        requestAnimationFrame(callback2);
      },
      [callback4, callback2, zoom],
    ),
    handleAction = (arg1) => {
      arg1 && (setState2(arg1), ref.current?.load(arg1), setState10(void 0));
    },
    handleAction2 = () =>
      syncExternalStore.length === 0
        ? [
            {
              id: `history:empty`,
              label: intl.formatMessage({
                id: `browser.panel.menu.noHistory`,
                defaultMessage: `No History`,
              }),
              enabled: false,
            },
          ]
        : [
            ...syncExternalStore.map((item) => ({
              id: `history:open:${item.url}`,
              label: item.url,
            })),
            {
              type: `separator`,
            },
            {
              id: `history:clear`,
              label: intl.formatMessage({
                id: `browser.panel.menu.clearAllHistory`,
                defaultMessage: `Clear All History`,
              }),
              destructive: true,
            },
          ],
    handleAction3 = () => {
      let pick = state3.pick,
        text = `size-3.5 shrink-0 text-muted-foreground`,
        value18 = !state9 && !(pick && (state7 || state8)),
        items = [
          {
            id: `capture:import`,
            icon: <ImportIcon className={text} />,
            label: intl.formatMessage(_C.importEditableLayers),
            detail: pick ? sk(QI([`Enter`])) : void 0,
            enabled: value17,
          },
        ];
      if (pick) {
        let screenshotElement = _C.screenshotElement;
        items.push({
          id: `capture:screenshot-element`,
          icon: <SquareMousePointerIcon className={text} />,
          label: intl.formatMessage(screenshotElement, {
            name: R_t(pick),
          }),
          detail: sk(QI([`Mod`, `Enter`])),
          enabled: value18,
        });
      }
      items.push(
        {
          id: `capture:full-page`,
          icon: <CameraIcon className={text} />,
          label: intl.formatMessage(_C.screenshotFullPage),
          enabled: value18,
        },
        {
          id: `capture:visible-area`,
          icon: <ScanIcon className={text} />,
          label: intl.formatMessage(_C.screenshotVisibleArea),
          enabled: value18,
        },
      );
      return items;
    },
    handleAction4 = () => {
      let result5 = On(deviceId);
      return gur
        .filter((item) => item >= result5 && item <= 1.5)
        .map((item) => ({
          id: `zoom:${item}`,
          label: intl.formatNumber(item, {
            style: `percent`,
          }),
          checked: Math.abs(item - result2) < 1e-6,
        }));
    },
    [checked, setChecked] = React.useState(true),
    callback7 = React.useCallback(() => {
      iPC
        .request(`browser-get-ad-blocking`)
        .then(setChecked)
        .catch((error) => {
          browserViewPanelLogger.warn(`Failed to read the browser ad blocking setting`, error);
        });
    }, [iPC]);
  React.useEffect(callback7, [callback7]);
  let handleAction5 = () => {
      let result5 = On(deviceId),
        items = [
          {
            id: `overflow:zoom-in`,
            label: intl.formatMessage({
              id: `browser.panel.menu.zoomIn`,
              defaultMessage: `Zoom In`,
            }),
            enabled: !value && result2 < 1.499999,
          },
          {
            id: `overflow:zoom-out`,
            label: intl.formatMessage({
              id: `browser.panel.menu.zoomOut`,
              defaultMessage: `Zoom Out`,
            }),
            enabled: !value && result2 > result5 + 1e-6,
          },
          {
            id: `overflow:zoom`,
            label: intl.formatMessage(
              {
                id: `browser.panel.menu.zoom`,
                defaultMessage: `Zoom: {zoom, number, ::percent}`,
              },
              {
                zoom: result2,
              },
            ),
            enabled: !value,
            submenu: handleAction4(),
          },
          {
            id: `zoom:1`,
            label: intl.formatMessage({
              id: `browser.panel.menu.resetZoom`,
              defaultMessage: `Reset Zoom to 100%`,
            }),
            enabled: !value && Math.abs(result2 - 1) > 1e-6,
          },
          {
            type: `separator`,
          },
          {
            id: `overflow:block-ads`,
            label: intl.formatMessage({
              id: `browser.panel.menu.blockAds`,
              defaultMessage: `Block Ads and Cookie Banners`,
            }),
            checked,
          },
          {
            id: `overflow:clear-site-data`,
            label: intl.formatMessage({
              id: `browser.panel.menu.emptyCacheAndReload`,
              defaultMessage: `Empty Cache and Reload`,
            }),
            enabled: value4,
          },
        ];
      items.push(
        {
          type: `separator`,
        },
        {
          id: `overflow:open-external`,
          label: intl.formatMessage(_C.openInSystemBrowser),
          enabled: value4,
        },
      );
      return items;
    },
    callback8 = React.useCallback(
      (arg1) => {
        callback5(vur(result2, arg1, gur, On(deviceId), Dn));
      },
      [callback5, deviceId, result2],
    ),
    handleSubmit = (arg1) => {
      arg1.preventDefault();
      handleAction($_(value7.trim(), uri, config.data.browserSearchEngine));
      ref8.current?.blur();
    },
    value13 = state3.pick ? `element` : `full-page`,
    callback9 = React.useCallback(async () => {
      setState7(true);
      let value18 = false;
      try {
        let value19 = ref.current;
        if (!value19) throw Error(`The sidebar has no page.`);
        let value20 = optionalSceneManager?.activePage.id ?? ``,
          value21;
        await value19.withCaptureStaging(async () => {
          value21 = await iPC.request(
            `browser-node:import`,
            {
              webContentsId: value19.webContentsId() ?? -1,
              pageId: value20,
            },
            3e5,
          );
        });
        value18 = value21?.success ?? false;
        value21?.success
          ? bur(
              intl.formatMessage({
                id: `browser.panel.toast.imported`,
                defaultMessage: `Imported onto the canvas.`,
              }),
              value21.result,
            )
          : Qj.error(
              value21?.error ??
                intl.formatMessage({
                  id: `browser.panel.toast.importFailed`,
                  defaultMessage: `Import failed.`,
                }),
            );
      } catch (error) {
        Qj.error(
          error instanceof Error
            ? error.message
            : intl.formatMessage({
                id: `browser.panel.toast.importFailed`,
                defaultMessage: `Import failed.`,
              }),
        );
      } finally {
        setState7(false);
        analytics.capture(`browser-import-clicked`, {
          mode: value13,
          success: value18,
        });
      }
    }, [iPC, value13, analytics, intl, optionalSceneManager]),
    value14 = state7 || state8 || state9,
    value15 =
      hasCanvas || !value4
        ? void 0
        : intl.formatMessage({
            id: `browser.panel.canvasRequired`,
            defaultMessage: `Open a canvas to import to canvas`,
          }),
    value16 = hasCanvas && !!state3.pick && !state3.pickerActive && !value3 && !value14,
    value17 = hasCanvas && value4 && !value3 && !state7 && !state8 && !(state3.pick && state9),
    callback10 = React.useCallback(
      async (arg1) => {
        setState9(true);
        let value18 = false;
        try {
          let value19 = ref.current;
          if (!value19) throw Error(`The sidebar has no page.`);
          let value20 = optionalSceneManager?.activePage.id ?? ``,
            value21;
          await value19.withCaptureStaging(async (arg12) => {
            value21 = await iPC.request(
              `browser-node:screenshot`,
              {
                pageId: value20,
                webContentsId: value19.webContentsId() ?? -1,
                target: arg1,
                clipLimit: arg12,
              },
              6e4,
            );
          });
          value18 = value21?.success ?? false;
          value21?.success
            ? Qj.success(
                intl.formatMessage({
                  id: `browser.panel.toast.screenshotAdded`,
                  defaultMessage: `Screenshot added to the canvas.`,
                }),
              )
            : Qj.error(
                value21?.error ??
                  intl.formatMessage({
                    id: `browser.panel.toast.screenshotFailed`,
                    defaultMessage: `Screenshot failed.`,
                  }),
              );
        } catch (error) {
          Qj.error(
            error instanceof Error
              ? error.message
              : intl.formatMessage({
                  id: `browser.panel.toast.screenshotFailed`,
                  defaultMessage: `Screenshot failed.`,
                }),
          );
        } finally {
          setState9(false);
          analytics.capture(`browser-screenshot-clicked`, {
            mode: arg1,
            success: value18,
          });
        }
      },
      [iPC, analytics, intl, optionalSceneManager],
    ),
    handleAction6 = (arg1) => {
      if (arg1 === `history:clear`) $lr();
      else if (arg1.startsWith(`history:open:`)) handleAction(Q_(arg1.slice(13)));
      else if (arg1 === `capture:import`) callback9();
      else if (arg1 === `capture:screenshot-element`) callback10(`element`);
      else if (arg1 === `capture:full-page`) callback10(`full-page`);
      else if (arg1 === `capture:visible-area`) callback10(`viewport`);
      else if (arg1.startsWith(`zoom:`)) {
        let result5 = Number(arg1.slice(5));
        Number.isFinite(result5) && callback5(result5);
      } else if (arg1 === `overflow:zoom-in`) callback8(1);
      else if (arg1 === `overflow:zoom-out`) callback8(-1);
      else if (arg1 === `overflow:block-ads`) {
        let value18 = !checked;
        setChecked(value18);
        iPC
          .request(`browser-set-ad-blocking`, value18)
          .then(() => {
            ref13.current && ref.current?.navigate(`reload`);
          })
          .catch((error) => {
            browserViewPanelLogger.warn(`Failed to change the browser ad blocking setting`, error);
          });
      } else if (arg1 === `overflow:clear-site-data`) {
        let value18 = ref.current?.webContentsId();
        value18 != null &&
          iPC.notify(`browser-node:clear-site-data`, {
            webContentsId: value18,
          });
      } else if (arg1 === `overflow:open-external`) {
        let value18 = ref.current?.getState().url ?? ``;
        GX(value18) &&
          iPC.notify(`open-external-url`, {
            url: value18,
          });
      } else arg1 === `overflow:tests` && setState10((arg12) => (arg12 === `tests` ? void 0 : `tests`));
    };
  React.useEffect(() => {
    let handleAction11 = ({ webContentsId, action }) => {
        value16 &&
          webContentsId === panel?.webContentsId() &&
          (action === `screenshot` ? callback10(`element`) : callback9());
      },
      handleAction12 = (arg1) => {
        if (arg1.key !== `Enter` || arg1.repeat || !value16 || ref9.current) return;
        let target = arg1.target;
        if (target instanceof HTMLElement) {
          let tagName = target.tagName;
          if (
            tagName === `INPUT` ||
            tagName === `TEXTAREA` ||
            tagName === `SELECT` ||
            target.isContentEditable
          )
            return;
        }
        arg1.preventDefault();
        arg1.metaKey || arg1.ctrlKey ? callback10(`element`) : callback9();
      };
    iPC.on(`browser-node:picker-action`, handleAction11);
    window.addEventListener(`keydown`, handleAction12);
    return () => {
      iPC.off(`browser-node:picker-action`, handleAction11);
      window.removeEventListener(`keydown`, handleAction12);
    };
  }, [iPC, panel, value16, callback9, callback10]);
  React.useEffect(() => {}, [iPC]);
  let handleAction7 = async (arg1) => {
      let value18 = ref.current;
      if (!value18)
        return {
          success: false,
          error: `The sidebar has no page.`,
        };
      setState2(arg1.url);
      let value19 = await value18.loadAndWait(arg1.url);
      if (value19.error)
        return {
          success: false,
          error: value19.error,
        };
      let options = {
          success: false,
          error: `The import did not run.`,
        },
        value20 = optionalSceneManager?.activePage.id ?? ``;
      await value18.withCaptureStaging(async () => {
        options = await iPC.request(
          `browser-node:import`,
          {
            webContentsId: value18.webContentsId() ?? -1,
            pageId: value20,
          },
          3e5,
        );
      });
      return options;
    },
    handleAction8 = async () => {
      if (state7 || state8) return;
      setState8(true);
      let items = [],
        number = 0;
      try {
        for (let number2 = 0; number2 < state11.length; number2++) {
          let value18 = state11[number2];
          setState12(number2);
          Qj.loading(`Importing test ${number2 + 1}/${state11.length}: ${value18.name}`, {
            id: yur,
          });
          try {
            let value19 = await handleAction7(value18);
            value19.success
              ? number++
              : items.push(`${value18.name}: ${value19.error ?? `import failed`}`);
          } catch (error) {
            items.push(`${value18.name}: ${error instanceof Error ? error.message : String(error)}`);
          }
        }
      } finally {
        setState8(false);
      }
      items.length > 0
        ? Qj.warning(`Imported ${number}/${state11.length} tests (${items.length} failed).`, {
            id: yur,
          })
        : Qj.success(`Imported all ${number} import tests onto the canvas.`, {
            id: yur,
          });
    },
    handleAction9 = async (arg1) => {
      let value18 = state11[arg1];
      if (!(!value18 || state7 || state8)) {
        setState12(arg1);
        setState7(true);
        Qj.loading(`Importing ${value18.name}…`, {
          id: WX,
        });
        try {
          let value19 = await handleAction7(value18);
          value19.success
            ? bur(`${value18.name}: imported onto the canvas.`, value19.result, WX)
            : Qj.error(`${value18.name}: ${value19.error ?? `import failed.`}`, {
                id: WX,
              });
        } catch (error) {
          Qj.error(error instanceof Error ? error.message : `Import failed.`, {
            id: WX,
          });
        } finally {
          setState7(false);
        }
      }
    },
    handleAction10 = () => {
      state11.length !== 0 && handleAction9((state12 + 1) % state11.length);
    };
  return (
    <div
      className={classNames(
        `@container/browser-chrome flex h-full min-h-0 flex-col overflow-hidden text-card-foreground select-none`,
        value8
          ? `[--browser-address-actions-width:160px] @max-[560px]/browser-chrome:[--browser-address-actions-width:110px]`
          : `[--browser-address-actions-width:84px]`,
      )}
    >
      <div ref={ref5} className="flex shrink-0 flex-col">
        <div
          role="toolbar"
          aria-label={intl.formatMessage({
            id: `browser.panel.controls`,
            defaultMessage: `Browser View controls`,
          })}
          className={classNames(
            `relative shrink-0 items-center border-b px-2`,
            isCodingMode
              ? `grid grid-cols-[max-content_1fr] @min-[1024px]/browser-chrome:grid-cols-[1fr_clamp(480px,calc(50%-7.5rem),900px)_1fr]`
              : `box-content flex`,
          )}
          style={
            isCodingMode
              ? {
                  gridAutoRows: 36,
                }
              : {
                  height: 36,
                }
          }
        >
          <div className="flex shrink-0 items-center gap-0.5">
            <Button
              type="button"
              variant="ghost"
              size="icon"
              aria-label={
                value11
                  ? intl.formatMessage({
                      id: `browser.panel.stopSelecting`,
                      defaultMessage: `Stop selecting an element`,
                    })
                  : intl.formatMessage({
                      id: `browser.panel.selectElement`,
                      defaultMessage: `Select an element`,
                    })
              }
              title={
                value11
                  ? intl.formatMessage({
                      id: `browser.panel.stopSelecting`,
                      defaultMessage: `Stop selecting an element`,
                    })
                  : intl.formatMessage({
                      id: `browser.panel.selectElementInPage`,
                      defaultMessage: `Select an element in the page`,
                    })
              }
              tabIndex={-1}
              disabled={!value4 || value3}
              onClick={() => {
                let value18 = ref.current?.webContentsId();
                value18 != null &&
                  iPC.request(`browser-node:picker`, {
                    webContentsId: value18,
                    ...(value11
                      ? {
                          action: `stop`,
                        }
                      : {
                          action: `start`,
                          zoom: memo2,
                        }),
                  });
              }}
              className={classNames(
                `no-drag h-7 w-7 rounded-full`,
                value11 && edr,
                `disabled:opacity-30 dark:disabled:opacity-45`,
              )}
            >
              <SquareMousePointerIcon className="w-3.5 h-3.5" />
            </Button>
            <AppMenuButton
              icon
              disabled={!state3.canGoBack}
              onClick={() => ref.current?.navigate(`back`)}
              label={intl.formatMessage({
                id: `browser.panel.back`,
                defaultMessage: `Back`,
              })}
              className="@max-[400px]/browser-chrome:hidden"
            >
              <ArrowLeftIcon className="w-3.5 h-3.5" />
            </AppMenuButton>
            <AppMenuButton
              icon
              disabled={!state3.canGoForward}
              onClick={() => ref.current?.navigate(`forward`)}
              label={intl.formatMessage({
                id: `browser.panel.forward`,
                defaultMessage: `Forward`,
              })}
              className="@max-[400px]/browser-chrome:hidden"
            >
              <ArrowRightIcon className="w-3.5 h-3.5" />
            </AppMenuButton>
            <AppMenuButton
              icon
              disabled={!value4}
              onClick={() => ref.current?.navigate(`reload`)}
              label={intl.formatMessage({
                id: `browser.panel.reload`,
                defaultMessage: `Reload`,
              })}
              className="@max-[400px]/browser-chrome:hidden"
            >
              <RotateCwIcon className="w-3.5 h-3.5" />
            </AppMenuButton>
          </div>
          <form
            onSubmit={handleSubmit}
            className={classNames(
              `@container no-drag relative isolate flex min-w-0 items-center self-stretch`,
              isCodingMode
                ? `col-start-1 col-end-3 row-start-2 w-full max-w-[480px] justify-self-center @min-[1024px]/browser-chrome:col-start-2 @min-[1024px]/browser-chrome:row-start-1 @min-[1024px]/browser-chrome:max-w-none`
                : `mx-2 flex-1`,
              !isCodingMode &&
                (value8
                  ? `@max-[560px]/browser-chrome:[--browser-address-actions-width:80px]`
                  : `@max-[560px]/browser-chrome:[--browser-address-actions-width:56px]`),
              value6 &&
                `has-[>input:focus]:[--browser-address-settle:0] motion-safe:[transition:--browser-address-settle_320ms_ease-in-out]`,
            )}
          >
            <Input
              ref={ref8}
              value={value7}
              onChange={(event) => setState(event.target.value)}
              onFocus={(event) => {
                ref9.current = true;
                let value18 = value6 && e1(value5, true, uri);
                event.currentTarget.value = value18;
                setState(value18);
                event.currentTarget.select();
              }}
              onBlur={() => {
                ref9.current = false;
                setState(void 0);
              }}
              onKeyDown={(event) => {
                event.key === `Escape` && event.currentTarget.blur();
              }}
              placeholder={intl.formatMessage({
                id: `browser.panel.urlPlaceholder`,
                defaultMessage: `Search or enter a URL`,
              })}
              spellCheck={false}
              autoComplete="off"
              className={classNames(
                `peer no-drag h-7 w-full rounded-xl border-transparent bg-transparent pl-8 pr-[var(--browser-address-actions-width)] text-xs font-medium text-foreground shadow-none focus-visible:border-transparent focus-visible:ring-0 dark:bg-transparent md:text-xs`,
                value6 &&
                  `not-focus:text-transparent motion-safe:duration-150 motion-reduce:transition-none focus:transition-none`,
              )}
              style={{
                textIndent: value6 ? mur : void 0,
                maskImage: `linear-gradient(to right, black calc(100% - var(--browser-address-actions-width) - 20px), transparent calc(100% - var(--browser-address-actions-width)))`,
              }}
            />
            {value6 && (
              <span
                ref={callback}
                aria-hidden
                className="pointer-events-none absolute left-8 w-max max-w-[calc(100%-2rem-var(--browser-address-actions-width))] truncate text-xs font-medium motion-safe:transition-opacity motion-safe:duration-[140ms] motion-safe:ease-out peer-focus:opacity-0 peer-focus:transition-none"
                style={{
                  translate: mur,
                }}
              >
                {value6}
              </span>
            )}
            <div
              aria-hidden
              className="pointer-events-none absolute inset-x-0 top-1/2 -z-10 h-7 -translate-y-1/2 rounded-xl bg-foreground/5 ring-1 ring-transparent motion-safe:transition-[background-color,box-shadow] motion-safe:duration-[160ms] motion-safe:ease-in-out peer-hover:bg-foreground/[0.08] peer-focus-visible:bg-foreground/[0.08] peer-focus-visible:ring-foreground/20 dark:bg-foreground/15 dark:peer-hover:bg-foreground/20 dark:peer-focus-visible:bg-foreground/20 dark:peer-focus-visible:ring-foreground/35"
            />
            <MenuAnchor
              align="start"
              popupClassName="max-h-96 max-w-80 overflow-y-auto"
              render={
                <Button
                  type="button"
                  variant="ghost"
                  size="icon"
                  aria-label={intl.formatMessage({
                    id: `browser.panel.history`,
                    defaultMessage: `Browsing history`,
                  })}
                  tabIndex={-1}
                  className="no-drag absolute left-1.5 h-5 w-5 bg-transparent text-muted-foreground shadow-none hover:bg-transparent hover:text-foreground disabled:opacity-40"
                />
              }
              build={handleAction2}
              onAction={handleAction6}
            >
              <GalleryVerticalEndIcon className="w-3 h-3" />
            </MenuAnchor>
            <DeviceLoadingIcon loading={value3 && value4} />
            {state4 && <BrowserColor color={state4.color} key={state4.id} />}
            <div className="no-drag absolute right-1 flex items-center gap-1">
              {value8 && (
                <Button
                  type="button"
                  variant="ghost"
                  size="sm"
                  aria-label={intl.formatMessage({
                    id: `browser.panel.openFolder`,
                    defaultMessage: `Open Folder`,
                  })}
                  title={intl.formatMessage({
                    id: `browser.panel.openFolder`,
                    defaultMessage: `Open Folder`,
                  })}
                  tabIndex={-1}
                  onClick={() =>
                    iPC.notify(`open-external-url`, {
                      url: value8,
                      options: {
                        showInFolder: true,
                      },
                    })
                  }
                  className={`no-drag h-5 gap-1 rounded-full bg-foreground/[0.06] px-1.5 text-[10px] text-zinc-600 shadow-none hover:bg-foreground/10 hover:text-foreground has-[>svg]:px-1.5 dark:bg-foreground/15 dark:text-zinc-300 dark:hover:bg-foreground/25 @max-[560px]/browser-chrome:w-5 @max-[560px]/browser-chrome:gap-0 @max-[560px]/browser-chrome:px-0 @max-[560px]/browser-chrome:has-[>svg]:px-0`}
                >
                  <FolderOpenIcon className="hidden w-3 h-3 @max-[560px]/browser-chrome:block" />
                  <span className="@max-[560px]/browser-chrome:hidden">
                    <FormattedMessage id="browser.panel.openFolder" defaultMessage="Open Folder" />
                  </span>
                </Button>
              )}
              <Tooltip
                side="bottom"
                content={intl.formatMessage(
                  {
                    id: `browser.panel.viewportTooltip`,
                    defaultMessage: `{current} · next: {next}`,
                  },
                  {
                    current: intl.formatMessage(result3.label),
                    next: intl.formatMessage(value2.label),
                  },
                )}
              >
                <button
                  type="button"
                  tabIndex={-1}
                  aria-label={intl.formatMessage(
                    {
                      id: `browser.panel.viewportLabel`,
                      defaultMessage: `Viewport: {current}. Switch to {next}`,
                    },
                    {
                      current: intl.formatMessage(result3.label),
                      next: intl.formatMessage(value2.label),
                    },
                  )}
                  onClick={() => callback6(value2.id)}
                  className="no-drag flex h-5 w-7 items-center justify-center rounded-full bg-foreground/[0.06] text-zinc-600 shadow-none transition-transform duration-150 hover:bg-foreground/10 hover:text-foreground active:scale-90 dark:bg-foreground/15 dark:text-zinc-300 dark:hover:bg-foreground/25"
                >
                  <BrowserDevicePreview mode={result3.id} />
                </button>
              </Tooltip>
              {value4 && (
                <Button
                  type="button"
                  variant="ghost"
                  size="icon"
                  aria-label={intl.formatMessage({
                    id: `browser.panel.closePage`,
                    defaultMessage: `Close this page`,
                  })}
                  title={intl.formatMessage({
                    id: `browser.panel.closePage`,
                    defaultMessage: `Close this page`,
                  })}
                  tabIndex={-1}
                  onClick={callback3}
                  className="no-drag h-5 w-5 rounded-full bg-transparent text-muted-foreground shadow-none hover:bg-foreground/10 hover:text-foreground dark:hover:bg-foreground/25"
                >
                  <XIcon className="w-3 h-3" />
                </Button>
              )}
            </div>
          </form>
          <div
            className={classNames(
              `flex shrink-0 items-center`,
              isCodingMode &&
                `col-start-2 row-start-1 justify-self-end @min-[1024px]/browser-chrome:col-start-3`,
            )}
          >
            <Tooltip side="bottom" content={value15}>
              <span className="ml-1.5 inline-flex">
                <MenuAnchor
                  align="end"
                  disabled={!hasCanvas || !value4 || value3}
                  render={
                    <Button
                      type="button"
                      size="sm"
                      tabIndex={-1}
                      className={`no-drag h-7 gap-1.5 rounded-full px-3 has-[>svg]:px-3 disabled:opacity-25`}
                    />
                  }
                  build={handleAction3}
                  onAction={handleAction6}
                >
                  {(state7 || state9) && <LoaderCircleIcon className="w-3.5 h-3.5 animate-spin" />}
                  <span className="text-xs">
                    {intl.formatMessage(state3.pick ? _C.captureSelection : _C.capture)}
                  </span>
                </MenuAnchor>
              </span>
            </Tooltip>
            <div className="mx-2.5 h-4 w-px shrink-0 bg-foreground/[0.15] dark:bg-foreground/[0.25]" />
            {onToggleCodingMode ? (
              <AppMenuButton
                icon
                label={
                  isCodingMode
                    ? intl.formatMessage({
                        id: `browser.panel.exitCodingMode`,
                        defaultMessage: `Exit Coding Mode`,
                      })
                    : intl.formatMessage({
                        id: `browser.panel.codingMode`,
                        defaultMessage: `Coding Mode`,
                      })
                }
                title={
                  isCodingMode
                    ? intl.formatMessage({
                        id: `browser.panel.exitCodingModeHint`,
                        defaultMessage: `Exit coding mode and show the canvas`,
                      })
                    : intl.formatMessage({
                        id: `browser.panel.codingModeHint`,
                        defaultMessage: `Coding mode: expand the browser over the canvas`,
                      })
                }
                onClick={onToggleCodingMode}
                className="mr-1"
              >
                {isCodingMode ? (
                  <Minimize2Icon className="w-3.5 h-3.5" />
                ) : (
                  <Maximize2Icon className="w-3.5 h-3.5" />
                )}
              </AppMenuButton>
            ) : null}
            <MenuAnchor
              align="end"
              render={
                <AppMenuButton
                  icon
                  label={intl.formatMessage(_C.moreOptions)}
                  title={intl.formatMessage(_C.moreOptions)}
                  className="mr-1"
                />
              }
              build={handleAction5}
              onAction={handleAction6}
              onOpen={callback7}
            >
              <EllipsisIcon className="w-3.5 h-3.5" />
            </MenuAnchor>
            {onToggleBrowserView ? (
              <AppMenuButton
                icon
                label={intl.formatMessage({
                  id: `browser.panel.close`,
                  defaultMessage: `Close Browser View`,
                })}
                title={intl.formatMessage({
                  id: `browser.panel.close`,
                  defaultMessage: `Close Browser View`,
                })}
                onClick={onToggleBrowserView}
              >
                <PanelRightIcon className="w-3.5 h-3.5" />
              </AppMenuButton>
            ) : null}
          </div>
        </div>
        <div
          className={classNames(
            `grid transition-[grid-template-rows] duration-200 ease-out`,
            state3.pick ? `grid-rows-[1fr]` : `grid-rows-[0fr]`,
          )}
        >
          <div className="min-h-0 overflow-hidden">
            {value12 && (
              <BrowserScrollArea>
                <PickedElements
                  pick={value12}
                  onSelect={(event) => {
                    let value18 = ref.current?.webContentsId();
                    value18 != null &&
                      iPC.request(`browser-node:picker`, {
                        webContentsId: value18,
                        action: `select-path`,
                        index: event,
                      });
                  }}
                />
              </BrowserScrollArea>
            )}
          </div>
        </div>
      </div>
      <div
        ref={viewportRef}
        className={classNames(`relative flex min-h-0 flex-col`, contentHeight === void 0 && `flex-1`)}
        style={
          contentHeight === void 0
            ? void 0
            : {
                height: contentHeight,
              }
        }
      >
        <div
          ref={ref4}
          className={classNames(`relative flex min-h-0 flex-1`, value10 && `overflow-auto p-2`)}
        >
          <div
            ref={ref3}
            className={classNames(
              `relative min-h-0 min-w-0 overflow-hidden bg-white`,
              value10 ? `m-auto shrink-0 shadow-sm ring-1 ring-border` : `h-full w-full flex-1`,
            )}
            style={
              value9 && {
                width: value9.width * memo2,
                height: value9.height * memo2,
              }
            }
          >
            <div ref={ref2} className="absolute inset-0" />
            {capture && <BrowserCapture capture={capture} />}
            {!value4 && (
              <div className="absolute inset-0 overflow-y-auto border-x border-(--island-rim-color) bg-island">
                <BrowserHistory
                  history={syncExternalStore}
                  onSelect={(event) => handleAction(Q_(event))}
                  onRemove={Qlr}
                  onClearHistory={$lr}
                  onEnterUrl={() => ref8.current?.focus()}
                />
              </div>
            )}
          </div>
        </div>
      </div>
      <div
        className={classNames(
          `flex flex-col`,
          contentHeight === void 0 ? `shrink-0` : `min-h-0 flex-1 bg-canvas-bg`,
        )}
      >
        {onHeightResizeStart && (
          <div
            aria-hidden
            onMouseDown={onHeightResizeStart}
            onDoubleClick={onHeightResizeReset}
            title={intl.formatMessage({
              id: `browser.panel.heightHandle`,
              defaultMessage: `Drag to clip import height, double-click to import the full page`,
            })}
            className={classNames(
              `group/handle flex h-4 shrink-0 cursor-ns-resize items-center justify-center border-t border-border transition-colors hover:bg-foreground/[0.04] dark:hover:bg-foreground/[0.08]`,
              contentHeight !== void 0 &&
                `border-b border-b-foreground/[0.08] dark:border-b-foreground/[0.12]`,
              isHeightResizing && `bg-zinc-200 dark:bg-zinc-800`,
            )}
          >
            <GripHorizontalIcon
              aria-hidden
              className={classNames(
                `h-3.5 w-3.5 shrink-0 text-zinc-400/80 transition-colors group-hover/handle:text-zinc-500 dark:text-zinc-500/80 dark:group-hover/handle:text-zinc-400`,
                isHeightResizing && `text-zinc-500 dark:text-zinc-400`,
              )}
            />
          </div>
        )}
        {contentHeight !== void 0 && (
          <div
            className="min-h-0 flex-1 [--hatch:color-mix(in_srgb,var(--foreground)_8%,transparent)] dark:[--hatch:color-mix(in_srgb,var(--foreground)_12%,transparent)]"
            style={{
              backgroundImage: `repeating-linear-gradient(-45deg, var(--hatch) 0 1px, transparent 0 50%)`,
              backgroundSize: `6px 6px`,
            }}
          />
        )}
        <div
          ref={bottomChromeRef}
          className="mt-auto flex min-w-0 shrink-0 flex-col border-border not-empty:border-t"
        >
          {memo3 && <StyleStrip picked={memo3} />}
          {state10 === `tests` && (
            <BrowserScrollArea>
              <BrowserAction
                label="Run All"
                disabled={state7 || state8}
                onClick={() => {
                  handleAction8();
                }}
              />
              <BrowserAction
                label="Next"
                disabled={state7 || state8}
                onClick={() => {
                  handleAction10();
                }}
              />
              <div className="mx-1 h-4 w-px shrink-0 bg-border" />
              {state11.map((item, index) => (
                <BrowserAction
                  label={item.name}
                  active={index === state12}
                  disabled={state7 || state8}
                  onClick={() => {
                    handleAction9(index);
                  }}
                  key={item.url}
                />
              ))}
            </BrowserScrollArea>
          )}
        </div>
      </div>
    </div>
  );
}

function kur(arg1, arg2, arg3, arg4, arg5) {
  let ref = React.useRef(void 0),
    ref2 = React.useRef(void 0),
    callback = React.useCallback(() => {
      clearTimeout(ref.current);
      ref.current = void 0;
      let value = arg1.current;
      arg2 &&
        value &&
        Aur({
          width: value.getBoundingClientRect().width,
          animate: false,
        });
    }, [arg1, arg2]);
  React.useLayoutEffect(() => {
    let value = arg1.current,
      value2 = ref2.current !== arg3;
    if (
      ((ref2.current = arg3),
      !arg2 || !value2 || value == null || window.matchMedia(`(prefers-reduced-motion: reduce)`).matches)
    )
      return;
    let value3 = value.parentElement?.clientWidth ?? 1 / 0,
      value4 = arg3 ? Math.max(0, Math.min(arg4 + lur, value3 - arg5)) : 0;
    clearTimeout(ref.current);
    ref.current = setTimeout(callback, 350);
    Aur({
      width: value4,
      animate: true,
    });
  }, [arg1, arg2, arg3, arg4, arg5, callback]);
  React.useEffect(() => {
    let value = arg1.current;
    if (!arg2 || value == null) return;
    let value2 = new ResizeObserver(() => {
      ref.current ?? callback();
    });
    value2.observe(value);
    return () => {
      value2.disconnect();
      clearTimeout(ref.current);
      ref.current = void 0;
      Aur({
        width: 0,
        animate: false,
      });
    };
  }, [arg1, arg2, callback]);
  return callback;
}

function Aur(arg1) {
  IpcSingleton.getIPC().notify(`browser-inset`, arg1);
}

function BrowserView({ open, ...rest }) {
  let [state, setState] = React.useState(open);
  open && !state && setState(true);
  return !open && !state ? null : (
    <BrowserPanel
      {...rest}
      open={open}
      onClosed={() => {
        setState(false);
        rest.panel?.close();
      }}
    />
  );
}

function BrowserPanel({
  open,
  onClosed,
  onToggleBrowserView,
  isCodingMode = false,
  onToggleCodingMode,
  sidebarWidth = 0,
  initialViewport,
  initialUrl,
  panel,
  hidden = false,
  hasCanvas = true,
}) {
  let [width, setWidth] = React.useState(xur),
    [contentHeight, setContentHeight] = React.useState(Sur),
    [state, setState] = React.useState(null),
    ref = React.useRef(null);
  React.useEffect(() => {
    !open &&
      (isCodingMode ||
        window.matchMedia(`(prefers-reduced-motion: reduce)`).matches ||
        (ref.current?.getBoundingClientRect().width ?? 0) <= 1) &&
      onClosed();
  }, [open, isCodingMode, onClosed]);
  let value = platform.isElectron && !platform.isVSCode && !isCodingMode,
    value2 = value ? 8 : ok,
    result = kur(ref, value, open, width, sidebarWidth),
    ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    ref4 = React.useRef(null);
  React.useEffect(() => {
    localStorage.setItem(cur, String(width));
    contentHeight === void 0
      ? localStorage.removeItem(uur)
      : localStorage.setItem(uur, String(contentHeight));
  }, [width, contentHeight]);
  let callback = React.useCallback(() => {
      let value3 = ref2.current,
        value4 = ref3.current;
      if (!value3 || !value4) return window.innerHeight;
      let top = value3.getBoundingClientRect().top,
        top2 = value4.getBoundingClientRect().top;
      return Math.max(our, top2 - top - 8);
    }, []),
    callback2 = React.useCallback(() => {
      setContentHeight(void 0);
    }, []),
    callback3 = React.useCallback(() => {
      let result2 = callback(),
        height = ref2.current?.getBoundingClientRect().height;
      setContentHeight((arg1) => {
        let result3 = Cur(arg1, result2);
        if (!(result3 !== void 0 && height !== void 0 && height >= result2 - sur)) return result3;
      });
    }, [callback]);
  React.useEffect(
    () => (
      callback3(),
      window.addEventListener(`resize`, callback3),
      () => window.removeEventListener(`resize`, callback3)
    ),
    [callback3],
  );
  React.useEffect(() => {
    if (!state) return;
    let handleAction = (arg1) => {
        let value3 = ref4.current;
        if (value3) {
          if (value3.axis === `width`) {
            let value4 = value3.startSize + (value3.start - arg1.clientX),
              value5 = aur,
              parentElement = ref.current?.parentElement;
            if (parentElement) {
              let result2 = document.querySelector(`[data-left-sidebar]`),
                boundingClientRect = parentElement.getBoundingClientRect(),
                value6 = result2 ? result2.getBoundingClientRect().right : boundingClientRect.left;
              value5 = Math.min(value5, boundingClientRect.right - value6);
            }
            setWidth(Math.max(iur, Math.min(value5, value4)));
          } else {
            let value4 = arg1.clientY - value3.start;
            if (!value3.active && Math.abs(value4) < sur) return;
            value3.active = true;
            let result2 = callback();
            setContentHeight(Cur(value3.startSize + value4, result2));
          }
        }
      },
      handleAction2 = () => {
        ref4.current = null;
        setState(null);
        document.body.style.cursor = ``;
        callback3();
      };
    document.addEventListener(`mousemove`, handleAction);
    document.addEventListener(`mouseup`, handleAction2);
    return () => {
      document.removeEventListener(`mousemove`, handleAction);
      document.removeEventListener(`mouseup`, handleAction2);
    };
  }, [state, callback, callback3]);
  let handleMouseDown = (arg1) => {
      arg1.preventDefault();
      let value3 = ref.current?.getBoundingClientRect().width ?? width;
      ref4.current = {
        axis: `width`,
        start: arg1.clientX,
        startSize: value3,
      };
      setState(`width`);
      document.body.style.cursor = `ew-resize`;
    },
    handleHeightResizeStart = (arg1) => {
      if ((arg1.preventDefault(), arg1.detail > 1)) {
        ref4.current = null;
        setState(null);
        document.body.style.cursor = ``;
        callback2();
        return;
      }
      let value3 = ref2.current,
        result2 = callback(),
        value4 = value3?.getBoundingClientRect().height ?? result2;
      ref4.current = {
        axis: `height`,
        start: arg1.clientY,
        startSize: value4,
        maxSize: result2,
        active: contentHeight !== void 0,
      };
      setState(`height`);
      document.body.style.cursor = `ns-resize`;
    };
  return (
    <div
      ref={ref}
      data-browser-view-panel={isCodingMode ? void 0 : ``}
      data-resizing={state === `width` ? `` : void 0}
      inert={!open || hidden}
      onTransitionEnd={(event) => {
        event.target === event.currentTarget &&
          event.propertyName === `width` &&
          (result(), open || onClosed());
      }}
      className={classNames(
        `relative z-[26] flex h-full flex-col pr-2 pb-2 pointer-events-none`,
        isCodingMode ? `min-w-0 flex-1 pl-2` : `flex-shrink-0`,
      )}
      style={{
        paddingTop: value2,
        ...(hidden
          ? {
              opacity: 0,
              position: `absolute`,
              right: 0,
            }
          : void 0),
        ...(isCodingMode
          ? void 0
          : {
              "--browser-sidebar-width": `${open ? width + lur : 0}px`,
              maxWidth: `calc(100% - ${sidebarWidth}px)`,
            }),
      }}
    >
      {!isCodingMode && (
        <div
          aria-hidden
          data-resize-handle
          onMouseDown={handleMouseDown}
          className="absolute left-0 z-10 w-1.5 -translate-x-1/2 cursor-ew-resize pointer-events-auto"
          style={{
            top: value2,
            bottom: lur,
          }}
        />
      )}
      {state &&
        (0, Dh.createPortal)(
          <div
            aria-hidden
            className="fixed inset-0 z-[100]"
            style={{
              cursor: state === `width` ? `ew-resize` : `ns-resize`,
            }}
          />,
          document.body,
        )}
      <div
        className="relative min-h-0 flex-1 overflow-hidden rounded-island island-shine bg-island shadow-island pointer-events-auto"
        style={
          isCodingMode
            ? void 0
            : {
                width,
              }
        }
      >
        <BrowserToolbar
          initialViewport={initialViewport}
          initialUrl={initialUrl}
          panel={panel}
          hidden={hidden}
          hasCanvas={hasCanvas}
          onToggleBrowserView={onToggleBrowserView}
          isCodingMode={isCodingMode}
          onToggleCodingMode={onToggleCodingMode}
          viewportRef={ref2}
          bottomChromeRef={ref3}
          contentHeight={contentHeight}
          onHeightResizeStart={handleHeightResizeStart}
          onHeightResizeReset={callback2}
          isHeightResizing={state === `height`}
        />
      </div>
    </div>
  );
}

function Nur(arg1) {
  try {
    let value = new URL(arg1);
    if (value.protocol === `file:`) {
      let result2 = value.pathname.split(`/`).filter(Boolean);
      return {
        title: decodeURIComponent(result2.at(-1) ?? value.pathname),
        detail: decodeURIComponent(value.pathname),
      };
    }
    let result = value.hostname.replace(/^www\./, ``),
      text = `${value.pathname}${value.search}${value.hash}`;
    return {
      title: value.port ? `${result}:${value.port}` : result,
      detail: text === `/` ? void 0 : text,
    };
  } catch {
    return {
      title: arg1,
    };
  }
}

function BrowserHistory({ history, onSelect, onRemove, onClearHistory, onEnterUrl }) {
  let intl = useIntl(),
    value = history.length > 0,
    value2 = value
      ? history
      : hur.map((item) => ({
          url: item,
        }));
  return (
    <div
      className="flex min-h-full flex-col px-5 py-14"
      style={{
        justifyContent: `safe center`,
      }}
    >
      <div className="mx-auto w-full max-w-[680px]">
        <div className="flex flex-col items-center text-center">
          <span className="flex h-14 w-14 items-center justify-center rounded-2xl bg-foreground text-background">
            <GlobeIcon className="h-7 w-7" />
          </span>
          <h2 className="pt-4 text-lg font-semibold text-foreground">
            <FormattedMessage id="browser.panel.empty.title" defaultMessage="Import from the web" />
          </h2>
          <p className="max-w-[440px] pt-1 text-base leading-relaxed text-muted-foreground">
            <FormattedMessage
              id="browser.panel.empty.description"
              defaultMessage="Open a live site or your localhost dev server, then bring it onto the canvas as editable layers."
            />
          </p>
          <Button type="button" variant="outline" onClick={onEnterUrl} className="mt-6 h-8 px-4">
            <FormattedMessage id="browser.panel.empty.enterUrl" defaultMessage="Enter a URL" />
            <ChevronRightIcon className="h-3.5 w-3.5" />
          </Button>
        </div>
        <div className="grid grid-cols-3 gap-2 pt-12 @max-[380px]/browser-chrome:grid-cols-1">
          <BrowserEmptyState
            icon={<CodeXmlIcon className="h-5 w-5" />}
            title={intl.formatMessage({
              id: `browser.panel.empty.fullPageTitle`,
              defaultMessage: `Import the full page`,
            })}
            text={intl.formatMessage({
              id: `browser.panel.empty.fullPageText`,
              defaultMessage: `Reproduce it as frames, text, and images.`,
            })}
          />
          <BrowserEmptyState
            icon={<SquareMousePointerIcon className="h-5 w-5" />}
            title={intl.formatMessage({
              id: `browser.panel.empty.elementTitle`,
              defaultMessage: `Import an element`,
            })}
            text={intl.formatMessage({
              id: `browser.panel.empty.elementText`,
              defaultMessage: `Pick one element instead of the whole page.`,
            })}
          />
          <BrowserEmptyState
            icon={<CameraIcon className="h-5 w-5" />}
            title={intl.formatMessage({
              id: `browser.panel.empty.screenshotTitle`,
              defaultMessage: `Import a screenshot`,
            })}
            text={intl.formatMessage({
              id: `browser.panel.empty.screenshotText`,
              defaultMessage: `Drop a PNG onto the canvas or send it to the agent.`,
            })}
          />
        </div>
        <div className="flex items-center pt-6 pb-3">
          <p className="flex items-center gap-2.5 text-sm font-medium text-foreground">
            {value && <GalleryVerticalEndIcon className="h-4 w-4 text-muted-foreground" />}
            {value ? (
              <FormattedMessage id="browser.panel.empty.recent" defaultMessage="Recent" />
            ) : (
              <FormattedMessage id="browser.panel.empty.suggested" defaultMessage="Suggested" />
            )}
          </p>
          {value && (
            <button
              type="button"
              className="ml-auto text-xs text-muted-foreground transition-colors hover:text-foreground"
              onClick={onClearHistory}
            >
              <FormattedMessage id="browser.panel.empty.clearAll" defaultMessage="Clear All" />
            </button>
          )}
        </div>
        <BrowserHistoryList entries={value2} onSelect={onSelect} onRemove={value ? onRemove : void 0} />
        <div className="pt-6 text-center flex justify-center">
          <p className="max-w-[390px] text-xxs leading-relaxed text-muted-foreground/80">
            <FormattedMessage
              id="browser.panel.empty.privacy"
              defaultMessage="Privacy is our priority. We don't see your login credentials or session data. This is a Chromium-based browser running locally on your machine."
            />
          </p>
        </div>
      </div>
    </div>
  );
}

function BrowserEmptyState({ icon, title, text }) {
  return (
    <div className="flex flex-col items-center gap-3 px-2 py-2 text-center @max-[380px]/browser-chrome:flex-row @max-[380px]/browser-chrome:text-left">
      <span className="flex h-9 w-9 shrink-0 items-center justify-center rounded-md bg-foreground/[0.06] text-muted-foreground dark:bg-foreground/[0.12]">
        {icon}
      </span>
      <p className="min-w-0 text-sm leading-normal text-muted-foreground">
        <span className="mb-1 block text-sm font-medium text-foreground @max-[380px]/browser-chrome:inline">
          {title}
        </span>
        {` `}
        {text}
      </p>
    </div>
  );
}

function BrowserHistoryList({ entries, onSelect, onRemove }) {
  let intl = useIntl();
  return (
    <div className="flex flex-col gap-1.5">
      {entries.map((item) => {
        let { title, detail } = Nur(item.url);
        return (
          <div className="group/history relative" key={item.url}>
            <button
              type="button"
              title={item.url}
              onClick={() => onSelect(item.url)}
              className="flex w-full min-w-0 items-center gap-2 rounded-lg border border-foreground/[0.07] px-3 py-2.5 text-left transition-colors hover:border-foreground/[0.12] hover:bg-foreground/[0.04] dark:border-foreground/[0.12] dark:hover:border-foreground/[0.20]"
            >
              <GlobeIcon className="h-3.5 w-3.5 shrink-0 text-muted-foreground" />
              <span className="min-w-0 flex-1 truncate pr-6 text-sm">
                <span className="font-medium text-foreground">{title}</span>
                {detail && <span className="ml-0.5 text-muted-foreground">{detail}</span>}
              </span>
              <ArrowRightIcon className="h-3.5 w-3.5 shrink-0 text-foreground" />
            </button>
            {onRemove && (
              <button
                type="button"
                aria-label={intl.formatMessage(
                  {
                    id: `browser.panel.empty.removeFromHistory`,
                    defaultMessage: `Remove {url} from history`,
                  },
                  {
                    url: item.url,
                  },
                )}
                onClick={() => onRemove(item.url)}
                className="invisible absolute right-[34px] top-1/2 -translate-y-1/2 rounded-md p-1 text-muted-foreground/50 hover:bg-foreground/10 hover:text-foreground group-hover/history:visible group-hover/history:text-foreground"
              >
                <XIcon className="h-3.5 w-3.5" />
              </button>
            )}
          </div>
        );
      })}
    </div>
  );
}

function BrowserScrollArea({ children }) {
  return (
    <div
      className="flex flex-shrink-0 items-center gap-1 overflow-x-auto border-b border-border py-1 pl-3 pr-2"
      onWheel={jU}
    >
      {children}
    </div>
  );
}

function BrowserAction({ label, onClick, disabled, active = false }) {
  return (
    <Button
      type="button"
      variant="ghost"
      size="default"
      onClick={onClick}
      disabled={disabled}
      aria-label={label}
      tabIndex={-1}
      className={classNames(
        `no-drag h-7 shrink-0 px-2 text-muted-foreground hover:text-foreground`,
        active && `font-medium text-foreground`,
        disabled && `opacity-40`,
      )}
    >
      <span className="text-xxs">{label}</span>
    </Button>
  );
}

function BrowserColor({ color }) {
  let [state, setState] = React.useState(false),
    result = Ee({});
  React.useEffect(() => {
    setState(true);
    let result2 = window.setTimeout(() => setState(false), result.attackMs + result.holdMs);
    return () => window.clearTimeout(result2);
  }, [result.attackMs, result.holdMs]);
  return (
    <div
      aria-hidden
      className="pointer-events-none absolute inset-x-0 top-1/2 h-7 -translate-y-1/2 rounded-xl"
      style={{
        boxShadow: `inset 0 0 0 1.5px ${color}`,
        backgroundColor: `${color}1f`,
        opacity: +!!state,
        transition: state
          ? `opacity ${result.attackMs}ms ease-out`
          : `opacity ${result.releaseMs}ms ease-in`,
      }}
    />
  );
}

var KX = 44;
var Bur = 4;
var Vur = 20;
var Hur = 2 * Math.PI * Vur;
function BrowserSnapshot({ snapshot, region }) {
  let ref = React.useRef(null);
  React.useLayoutEffect(() => {
    let value = ref.current?.getContext(`2d`);
    value &&
      ((value.fillStyle = `#ffffff`),
      value.fillRect(0, 0, snapshot.width, snapshot.height),
      value.drawImage(snapshot, 0, 0));
  }, [snapshot]);
  return (
    <canvas
      ref={ref}
      width={snapshot.width}
      height={snapshot.height}
      className="absolute"
      style={{
        left: `${(region?.x ?? 0) * 100}%`,
        top: `${(region?.y ?? 0) * 100}%`,
        width: `${(region?.width ?? 1) * 100}%`,
        height: `${(region?.height ?? 1) * 100}%`,
      }}
    />
  );
}

function BrowserCapture({ capture }) {
  let { overlays, progress } = capture,
    value = React.useRef({
      map: new WeakMap(),
      next: 0,
    }).current;
  for (let value4 of overlays)
    value.map.has(value4.snapshot) || value.map.set(value4.snapshot, value.next++);
  let value2 = KX / 2,
    value3 = progress > 0;
  return (
    <div className="pointer-events-none absolute inset-0 overflow-hidden">
      {overlays.map((item) => (
        <BrowserSnapshot
          snapshot={item.snapshot}
          region={item.region}
          key={value.map.get(item.snapshot)}
        />
      ))}
      <div
        className="absolute inset-0"
        style={{
          backdropFilter: `blur(8px)`,
        }}
      />
      <div className="absolute left-1/2 top-1/2 flex h-14 w-14 -translate-x-1/2 -translate-y-1/2 items-center justify-center rounded-full bg-black/45">
        <svg
          width={KX}
          height={KX}
          viewBox={`0 0 ${KX} ${KX}`}
          className={classNames(!value3 && `animate-spin`)}
          aria-hidden="true"
        >
          <circle
            cx={value2}
            cy={value2}
            r={Vur}
            fill="none"
            stroke="rgba(255, 255, 255, 0.25)"
            strokeWidth={Bur}
          />
          <circle
            cx={value2}
            cy={value2}
            r={Vur}
            fill="none"
            stroke="#fff"
            strokeWidth={Bur}
            strokeLinecap="round"
            strokeDasharray={Hur}
            strokeDashoffset={Hur * (value3 ? 1 - progress : 0.75)}
            transform={`rotate(-90 ${value2} ${value2})`}
            style={{
              transition: `stroke-dashoffset 200ms ease-out`,
            }}
          />
        </svg>
      </div>
    </div>
  );
}

var Gur = defineMessages({
  desktop: {
    id: `browser.panel.viewport.desktop`,
    defaultMessage: `Desktop`,
  },
  phone: {
    id: `browser.panel.viewport.phone`,
    defaultMessage: `Phone`,
  },
  tablet: {
    id: `browser.panel.viewport.tablet`,
    defaultMessage: `Tablet`,
  },
});
var qX = [
  {
    id: `responsive`,
    label: Gur.desktop,
  },
  {
    id: `phone`,
    label: Gur.phone,
  },
  {
    id: `tablet-landscape`,
    label: Gur.tablet,
  },
];
function Kur(arg1) {
  return (
    qX.find((item) => item.id === arg1.id) ||
    (z(arg1) ? (Math.min(arg1.width, arg1.height) < 600 ? qX[1] : qX[2]) : qX[0])
  );
}

var qur = `520ms cubic-bezier(0.34, 1.56, 0.64, 1)`;
function BrowserDevicePreview({ mode }) {
  let value = mode === `responsive`;
  return (
    <svg
      aria-hidden="true"
      viewBox="0 0 16 16"
      className="h-3.5 w-3.5"
      fill="none"
      stroke="currentColor"
      strokeWidth={1.25}
      strokeLinecap="round"
    >
      <g
        style={{
          transform: mode === `tablet-landscape` ? `rotate(90deg)` : `none`,
          transformOrigin: `8px 8px`,
          transition: `transform ${qur}`,
        }}
      >
        <rect
          {...(value
            ? {
                x: 2,
                y: 3,
                width: 12,
                height: 8,
                rx: 1.5,
              }
            : mode === `phone`
              ? {
                  x: 4.5,
                  y: 1.5,
                  width: 7,
                  height: 13,
                  rx: 1.75,
                }
              : {
                  x: 2.5,
                  y: 1.5,
                  width: 11,
                  height: 13,
                  rx: 1.75,
                })}
          style={{
            transition: [`x`, `y`, `width`, `height`, `rx`].map((item) => `${item} ${qur}`).join(`, `),
          }}
        />
        <path
          d="M6.75 12.5h2.5"
          style={{
            opacity: +!value,
            transition: `opacity 200ms ease-out`,
          }}
        />
      </g>
      <path
        d="M1.25 13h13.5"
        style={{
          opacity: +!!value,
          transform: value ? `scaleX(1)` : `scaleX(0.4)`,
          transformOrigin: `8px 13px`,
          transition: `opacity 200ms ease-out, transform ${qur}`,
        }}
      />
    </svg>
  );
}

var Yur = `bg-popover text-popover-foreground min-w-[8rem] origin-[var(--transform-origin)] rounded-md border p-1 shadow-lg outline-none transition-[scale,opacity] data-[starting-style]:scale-95 data-[starting-style]:opacity-0 data-[ending-style]:scale-95 data-[ending-style]:opacity-0`;
var JX = `relative flex cursor-default select-none items-center gap-2 rounded-sm px-2 py-1.5 text-xxs font-medium outline-none data-[highlighted]:bg-accent data-[highlighted]:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50`;
var Xur = `${JX} text-destructive data-[highlighted]:bg-destructive/10 data-[highlighted]:text-destructive dark:data-[highlighted]:bg-destructive/20`;
var Zur = `-mx-1 my-1 h-px bg-zinc-200 dark:bg-zinc-700/40`;

export { BrowserView, GX, JX, Xur, Yur, Zur };
