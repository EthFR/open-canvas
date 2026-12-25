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
      (e._sentryDebugIds[t] = `f025baa4-1dfc-4753-8678-4d609e6e40cc`),
      (e._sentryDebugIdIdentifier = `sentry-dbid-f025baa4-1dfc-4753-8678-4d609e6e40cc`));
  } catch {}
})();
export { i as Mermaid } from "./index.js";
