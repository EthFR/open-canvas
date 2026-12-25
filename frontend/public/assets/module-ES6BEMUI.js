(function () {
  try {
    var e =
      typeof window < `u`
        ? window
        : typeof global < `u`
          ? global
          : typeof globalThis < `u`
            ? globalThis
            : typeof self < `u`
              ? self
              : {};
    e.SENTRY_RELEASE = { id: `desktop@2.0.6` };
    var t = new e.Error().stack;
    t &&
      ((e._sentryDebugIds = e._sentryDebugIds || {}),
      (e._sentryDebugIds[t] = `fbeec8f3-598f-4c09-a805-3dfdcaf94049`),
      (e._sentryDebugIdIdentifier = `sentry-dbid-fbeec8f3-598f-4c09-a805-3dfdcaf94049`));
  } catch {}
})();
export {
  r as QuickJSModuleCallbacks,
  o as QuickJSWASMModule,
  c as applyBaseRuntimeOptions,
  l as applyModuleEvalRuntimeOptions,
} from "./chunk-V2S4ZYJR.js";
