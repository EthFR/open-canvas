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
      (e._sentryDebugIds[t] = `b2ffaf69-b99e-4866-8828-86492be8cbf6`),
      (e._sentryDebugIdIdentifier = `sentry-dbid-b2ffaf69-b99e-4866-8828-86492be8cbf6`));
  } catch {}
})();
import { a as e, n as t, o as n, r, s as i, t as a } from "./index.js";
var o = i(n(), 1),
  s = e(),
  c = ({ code: e, language: n, raw: i, className: c, startLine: l, lineNumbers: u, ...d }) => {
    let { shikiTheme: f } = (0, o.useContext)(r),
      p = t(),
      [m, h] = (0, o.useState)(i);
    return (
      (0, o.useEffect)(() => {
        if (!p) {
          h(i);
          return;
        }
        let t = p.highlight({ code: e, language: n, themes: f }, (e) => {
          h(e);
        });
        t && h(t);
      }, [e, n, f, p, i]),
      (0, s.jsx)(a, { className: c, language: n, lineNumbers: u, result: m, startLine: l, ...d })
    );
  };
export { c as HighlightedCodeBlockBody };
