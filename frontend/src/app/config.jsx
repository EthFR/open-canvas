import {
  Ai,
  Ea,
  Ei,
  H$e,
  IpcSingleton,
  Logger,
  Mu,
  Or,
  Qe,
  Qj,
  React,
  Ta,
  U$e,
  Yt,
  Za,
  f5,
  j4,
  p5,
  platform,
  wa,
} from "../runtime.js";

var configLogger = new Logger(`editor:config`);
var oM = {
  snapToObjects: {
    kind: 0,
    defaultValue: true,
  },
  roundToPixels: {
    kind: 0,
    defaultValue: true,
  },
  showPixelGrid: {
    kind: 0,
    defaultValue: true,
  },
  showCommentMarkers: {
    kind: 0,
    defaultValue: true,
  },
  scrollWheelZoom: {
    kind: 0,
    defaultValue: false,
  },
  invertZoomDirection: {
    kind: 0,
    defaultValue: false,
  },
  canvasMomentum: {
    kind: 0,
    defaultValue: true,
  },
  panAndZoomToBrowserOnActivation: {
    kind: 0,
    defaultValue: true,
  },
  smallNudge: {
    kind: 1,
    defaultValue: 1,
  },
  bigNudge: {
    kind: 1,
    defaultValue: 10,
  },
  agentCursorSize: {
    kind: 2,
    defaultValue: `small`,
    allowedValues: Ai,
  },
  agentCursorLabel: {
    kind: 2,
    defaultValue: `agent`,
    allowedValues: H$e,
  },
  presentationZoom: {
    kind: 2,
    defaultValue: f5.Fit,
    allowedValues: [f5.Fit, f5.ActualSize],
  },
  browserPresentationSize: {
    kind: 2,
    defaultValue: p5.ActualSize,
    allowedValues: [p5.ActualSize, p5.Fill],
  },
  browserSearchEngine: {
    kind: 2,
    defaultValue: `google`,
    allowedValues: U$e,
  },
  newCanvasLocation: {
    kind: 2,
    defaultValue: Ei.Cloud,
    allowedValues: [Ei.Local, Ei.Cloud],
  },
  sidebarWidth: {
    kind: 1,
    defaultValue: 378,
  },
  hideSidebarWhenLayersAreOpen: {
    kind: 0,
    defaultValue: false,
  },
  animationsAndEffectsEnabled: {
    kind: 0,
    defaultValue: true,
  },
  canvasEngine: {
    kind: 2,
    defaultValue: `legacy`,
    allowedValues: [`legacy`, `experimental`],
  },
  appTheme: {
    kind: 2,
    defaultValue: `default`,
    allowedValues: [`default`, `ocean`, `forest`, `sunset`, `violet`],
  },
  squareSidebar: {
    kind: 0,
    defaultValue: false,
  },
  agentTextSize: {
    kind: 2,
    defaultValue: `small`,
    allowedValues: [`small`, `medium`, `large`],
  },
  hideAgentTopBar: {
    kind: 0,
    defaultValue: true,
  },
  alwaysSteerMessages: {
    kind: 0,
    defaultValue: false,
  },
  claudeAutoPermissionMode: {
    kind: 0,
    defaultValue: false,
  },
  computerUse: {
    kind: 0,
    defaultValue: false,
  },
  imageGeneratorProvider: {
    kind: 2,
    defaultValue: Ea,
    allowedValues: Ta,
    legacyValueReplacements: {
      openai: `openai_gpt_image_2_6_sunburst`,
      openai_gpt_image_2: `openai_gpt_image_2_6_sunburst`,
      openai_gpt_image_sunburst: `openai_gpt_image_2_6_sunburst`,
      openai_gpt_image_flare: `openai_gpt_image_2_6_flare`,
    },
  },
  svgGeneratorProvider: {
    kind: 2,
    defaultValue: void 0,
    allowedValues: Za,
  },
  examplePromptsDismissed: {
    kind: 0,
    defaultValue: false,
  },
  desktopDownloadClicked: {
    kind: 0,
    defaultValue: false,
  },
  billingAnnouncementDismissedUserIds: {
    kind: 3,
    defaultValue: [],
  },
  designCount: {
    kind: 1,
    defaultValue: 1,
  },
  surpriseMe: {
    kind: 0,
    defaultValue: false,
  },
  iterateMode: {
    kind: 2,
    defaultValue: `layout`,
    allowedValues: Yt,
  },
  codeExportFormatter: {
    kind: 2,
    defaultValue: `html-tailwind`,
    allowedValues: [`html-tailwind`, `html-css`],
  },
  codeExportAssetMode: {
    kind: 2,
    defaultValue: `embed`,
    allowedValues: [`relative`, `absolute`, `embed`],
  },
  codeExportCenterHtmlBodyContents: {
    kind: 0,
    defaultValue: true,
  },
  codeExportAskUserWhereToExport: {
    kind: 0,
    defaultValue: false,
  },
  codeExportOpenInBrowserAfterExport: {
    kind: 0,
    defaultValue: true,
  },
  codeExportIncludeHtmlScaffold: {
    kind: 0,
    defaultValue: true,
  },
  codeExportIncludeLayerNames: {
    kind: 0,
    defaultValue: true,
  },
  codeExportIncludeLayerIds: {
    kind: 0,
    defaultValue: false,
  },
  browserImportIncludeMetadata: {
    kind: 0,
    defaultValue: false,
  },
  isHostedMCPAllowed: {
    kind: 0,
    defaultValue: false,
  },
};
function YBt(arg1, arg2) {
  switch (arg1.kind) {
    case 0:
      return typeof arg2 == `boolean`;
    case 1:
      return typeof arg2 == `number` && Number.isFinite(arg2);
    case 2:
      return arg1.allowedValues.includes(arg2);
    case 3:
      return Array.isArray(arg2) && arg2.every((item) => typeof item == `string`);
    default: {
      let value = arg1;
      configLogger.error(`Unhandled config field kind`, value);
      return false;
    }
  }
}

function XBt(arg1, arg2) {
  if (arg1.kind === 2 && typeof arg2 == `string`) return arg1.legacyValueReplacements?.[arg2];
}

function ZBt() {
  let options = {};
  for (let value in oM) options[value] = oM[value].defaultValue;
  return options;
}

var QBt = `pencil-config`;
function $Bt(arg1) {
  let item = localStorage.getItem(QBt);
  if (item)
    try {
      let result = JSON.parse(item);
      for (let value in oM) {
        let value2 = oM[value],
          value3 = XBt(value2, result[value]) ?? result[value];
        YBt(value2, value3) && (arg1[value] = value3);
      }
    } catch (error) {
      configLogger.error(`Failed to parse config from localStorage:`, error);
    }
}

var ConfigManager = class extends Qe.default {
  constructor() {
    super();
    this._data = ZBt();
    this.host = void 0;
    this.hostKeys = new Set();
    this.applyHostSettings = (arg1) => {
      this.hostKeys.clear();
      for (let value in arg1) {
        let value2 = value;
        this.hostKeys.add(value2);
        let value3 = this._data[value2],
          value4 = arg1[value2];
        value3 !== value4 &&
          ((this._data[value2] = value4), this.emit(`change`, value2, value3, value4));
      }
    };
    $Bt(this._data);
    typeof window < `u` &&
      window.addEventListener(`storage`, (arg1) => {
        arg1.key === QBt && this.reload();
      });
  }
  get data() {
    return this._data;
  }
  connectHost(arg1) {
    this.host = arg1;
    arg1.on(`host-settings`, this.applyHostSettings);
    arg1.request(`get-host-settings`).then(
      (result) => {
        this.host === arg1 && this.applyHostSettings(result);
      },
      (result) => {
        this.host === arg1 &&
          (configLogger.error(`Failed to read the host settings`, result), Mu(result));
      },
    );
    return () => {
      arg1.off(`host-settings`, this.applyHostSettings);
      this.host = void 0;
      this.hostKeys.clear();
    };
  }
  isAvailable(arg1) {
    return !wa(arg1) || this.hostKeys.has(arg1);
  }
  set(arg1, arg2) {
    if (wa(arg1)) {
      this.setHostSetting({
        [arg1]: arg2,
      });
      return;
    }
    this.reload();
    let value = this._data[arg1];
    this._data[arg1] = arg2;
    let options = {};
    for (let value2 in oM) options[value2] = this._data[value2];
    localStorage.setItem(QBt, JSON.stringify(options));
    this.emit(`change`, arg1, value, arg2);
  }
  setHostSetting(arg1) {
    if (this.host == null) {
      let result = Error(`No host to keep the setting`);
      configLogger.error(result.message, arg1);
      Mu(result);
    } else
      this.host.request(`set-host-settings`, arg1).catch((error) => {
        configLogger.error(`Failed to change the host settings`, error);
        Mu(error);
        Qj.error(
          j4().formatMessage({
            id: `settings.hostSettingFailed`,
            defaultMessage: `Couldn't change the setting`,
          }),
        );
      });
  }
  reload() {
    let result = ZBt();
    $Bt(result);
    for (let value in oM) {
      let value2 = value,
        value3 = this._data[value2],
        value4 = result[value2];
      JSON.stringify(value3) !== JSON.stringify(value4) &&
        ((this._data[value2] = value4), this.emit(`change`, value2, value3, value4));
    }
  }
};
var ConfigContext = (0, React.createContext)(void 0);
function useConfig() {
  let context = React.useContext(ConfigContext);
  if (!context) throw Error(`useConfig must be used within a ConfigProvider`);
  return context;
}

function ConfigProvider({ children }) {
  let [state] = React.useState(() => new ConfigManager());
  React.useEffect(() => state.connectHost(IpcSingleton.getIPC()), [state]);
  return <ConfigContext.Provider value={state}>{children}</ConfigContext.Provider>;
}

function cM(arg1) {
  let config = useConfig(),
    callback = React.useCallback(
      (arg12) => {
        let handleAction = (arg13) => {
          arg13 === arg1 && arg12();
        };
        config.on(`change`, handleAction);
        return () => config.removeListener(`change`, handleAction);
      },
      [config, arg1],
    ),
    callback2 = React.useCallback(() => config.data[arg1], [config, arg1]);
  return [
    React.useSyncExternalStore(callback, callback2),
    React.useCallback(
      (arg12) => {
        let value = typeof arg12 == `function` ? arg12(config.data[arg1]) : arg12;
        value !== config.data[arg1] && config.set(arg1, value);
      },
      [config, arg1],
    ),
  ];
}

var useConnectivityLogger = new Logger(`editor:use-connectivity`);
var iVt = 3e3;
var aVt = 2e4;
function oVt(arg1, arg2) {
  let [isOffline, setIsOffline] = React.useState(false),
    ref = React.useRef(void 0),
    ref2 = React.useRef(void 0),
    ref3 = React.useRef(arg1);
  ref3.current = arg1;
  let ref4 = React.useRef(true),
    callback = React.useCallback((arg12) => {
      ref3.current?.notify(`set-last-online-at`, {
        timestamp: arg12 ?? 0,
      });
    }, []),
    callback2 = React.useCallback(async () => {
      if (!arg2 || platform.isBrowser) return false;
      try {
        await fetch(arg2, {
          method: `GET`,
          cache: `no-store`,
        });
        return true;
      } catch {
        return false;
      }
    }, [arg2]),
    callback3 = React.useCallback(() => {
      ref4.current ||
        ((ref2.current &&= (clearTimeout(ref2.current), void 0)),
        (ref.current = void 0),
        callback(void 0),
        setIsOffline(false));
    }, [callback]),
    callback4 = React.useCallback(() => {
      ref2.current ||= setTimeout(() => {
        ref2.current = void 0;
        ref.current === void 0 && ((ref.current = Date.now()), callback(ref.current));
        setIsOffline(true);
      }, iVt);
    }, [callback]),
    callback5 = React.useCallback(() => {
      ref2.current ||= setTimeout(async () => {
        ref2.current = void 0;
        (await callback2())
          ? (ref.current !== void 0 && ((ref.current = void 0), callback(void 0)), setIsOffline(false))
          : (ref.current === void 0 && ((ref.current = Date.now()), callback(ref.current)),
            setIsOffline(true));
      }, iVt);
    }, [callback, callback2]),
    ref5 = React.useRef(callback2);
  ref5.current = callback2;
  let callback6 = React.useCallback(
    async (arg12) =>
      (await ref5.current()) ||
      (await new Promise((arg13) => setTimeout(arg13, aVt)), arg12?.()) ||
      (await ref5.current())
        ? false
        : (useConnectivityLogger.warn(
            `Offline for more than ${Or / 36e5} hours and backend still unreachable after ${aVt / 1e3}s grace recheck, forcing sign-out`,
          ),
          ref3.current?.notify(`sign-out`),
          true),
    [],
  );
  React.useEffect(() => {
    if (!arg1 || !arg2 || platform.isBrowser) return;
    let value = false;
    (async () => {
      try {
        let timestamp = (await arg1.request(`get-last-online-at`))?.timestamp;
        !value && timestamp && timestamp > 0 && ((ref.current = timestamp), setIsOffline(true));
      } catch {
        useConnectivityLogger.warn(`Failed to read offlineSince`);
      }
      if (value) return;
      let value2 = false;
      try {
        await fetch(arg2, {
          method: `GET`,
          cache: `no-store`,
        });
        value2 = true;
      } catch {}
      value ||
        ((ref4.current = false),
        value2
          ? ((ref.current = void 0), callback(void 0), setIsOffline(false))
          : (ref.current === void 0 && ((ref.current = Date.now()), callback(ref.current)),
            setIsOffline(true)));
    })();
    return () => {
      value = true;
    };
  }, [arg1, callback6, arg2, callback]);
  React.useEffect(() => {
    let handleAction = () => callback3(),
      handleAction2 = () => callback5();
    window.addEventListener(`online`, handleAction);
    window.addEventListener(`offline`, handleAction2);
    return () => {
      window.removeEventListener(`online`, handleAction);
      window.removeEventListener(`offline`, handleAction2);
    };
  }, [callback5, callback3]);
  React.useEffect(() => {}, [isOffline, callback6, callback]);
  return {
    isOffline,
    markOffline: callback4,
    markOnline: callback3,
  };
}

export { ConfigProvider, cM, oVt, useConfig };
