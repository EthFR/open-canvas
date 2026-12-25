// (c) Anthropic PBC. All rights reserved. Use is subject to the Legal Agreements outlined here: https://code.claude.com/docs/en/legal-and-compliance.

// Version: 0.3.354

//! symbol-dispose-prelude: defines Symbol.dispose and Symbol.asyncDispose if missing, for this bundle's `using`.
if (typeof Symbol.dispose !== "symbol") {
  try {
    Symbol.dispose = Symbol.for("Symbol.dispose");
  } catch {}
}
if (typeof Symbol.asyncDispose !== "symbol") {
  try {
    Symbol.asyncDispose = Symbol.for("Symbol.asyncDispose");
  } catch {}
}
var n = /^[a-zA-Z0-9_-]+$/;
function Fn(s) {
  return s !== "" && n.test(s);
}
function ut(s, t) {
  if (!Fn(s)) throw Error(`Invalid ${t}: contains unsafe characters`);
  return s;
}
function Co(s) {
  if (!s.startsWith("session_")) return s;
  return "cse_" + s.slice(8);
}
function r(s) {
  return s.replace(/^(?:session|cse)_/, "");
}
function bo(s) {
  return (s.startsWith("session_") || s.startsWith("cse_")) && Fn(s) && r(s) !== "";
}
export { Fn, ut, Co, bo };
