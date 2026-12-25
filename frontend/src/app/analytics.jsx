import { Logger, Lzt, React, wRe } from "../runtime.js";

var analyticsLogger = new Logger(`editor:analytics`);
function zzt(arg1) {
  let result = Lzt.init(arg1.apiKey, {
    api_host: arg1.apiHost,
    defaults: `2025-05-24`,
    capture_exceptions: true,
    loaded: (arg12) => {
      arg1.properties && arg12.register(arg1.properties);
    },
    opt_out_capturing_by_default: arg1.optOutByDefault ?? false,
    opt_out_persistence_by_default: arg1.optOutByDefault ?? false,
  });
  return {
    capture: (arg12, arg2) => {
      result.capture(arg12, arg2);
    },
    identify: (arg12, arg2) => {
      result.identify(arg12, arg2);
    },
    register: (arg12) => {
      result.register(arg12);
    },
    unregister: (arg12) => {
      result.unregister(arg12);
    },
    setPersonProperties: (arg12) => {
      result.setPersonProperties(arg12);
    },
    optIn: () => {
      result.opt_in_capturing();
    },
    restoreOptIn: () => {
      result.opt_in_capturing({
        captureEventName: null,
      });
    },
    optOut: () => {
      result.opt_out_capturing();
    },
    isFeatureEnabled: (arg12) => result.isFeatureEnabled(arg12) === true,
    reloadFeatureFlags: () => {
      result.reloadFeatureFlags();
    },
    onFeatureFlags: (event) => result.onFeatureFlags(() => event()),
  };
}

var Bzt = `[analytics]`;
function Vzt() {
  let handleAction = (arg1, ...value2) => {
      analyticsLogger.debug(Bzt, arg1, ...value2);
    },
    value = new Set();
  return {
    capture: (arg1, arg2) => handleAction(`capture`, arg1, arg2 ?? {}),
    identify: (arg1, arg2) => handleAction(`identify`, arg1, arg2 ?? {}),
    register: (arg1) => handleAction(`register`, arg1),
    unregister: (arg1) => handleAction(`unregister`, arg1),
    setPersonProperties: (arg1) => handleAction(`setPersonProperties`, arg1),
    optIn: () => handleAction(`optIn`),
    restoreOptIn: () => handleAction(`restoreOptIn`),
    optOut: () => handleAction(`optOut`),
    isFeatureEnabled: () => false,
    reloadFeatureFlags: () => {
      for (let value2 of value) value2();
    },
    onFeatureFlags: (event) => (
      value.add(event),
      event(),
      () => {
        value.delete(event);
      }
    ),
  };
}

function createAnalytics(arg1) {
  if (!arg1.isDev && arg1.apiKey)
    return zzt({
      ...arg1,
      apiKey: arg1.apiKey,
    });
  arg1.isDev || analyticsLogger.warn(Bzt, `no PostHog key configured, analytics are disabled`);
  let result = Vzt();
  arg1.properties && result.register(arg1.properties);
  return result;
}

function Uzt(arg1, arg2, value = Error) {
  if (!arg1) throw new value(arg2);
}

function Wzt(arg1) {
  Uzt(
    arg1,
    "[React Intl] Could not find required `intl` object. <IntlProvider> needs to exist in the component ancestry.",
  );
}

var Gzt = {
  ...wRe,
  textComponent: React.Fragment,
};

export { Gzt, Wzt, createAnalytics };
