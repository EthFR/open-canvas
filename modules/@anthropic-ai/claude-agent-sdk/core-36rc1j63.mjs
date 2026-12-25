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
import { F } from "./core-77wh0s0b.mjs";
import { join as i, sep as o } from "path";
var Rr = "remote-control";
function Zt(t) {
  let r = F() + o,
    [e = "", , n, ...s] = t.startsWith(r) ? t.slice(r.length).split(o) : [];
  return n === Rr ? i(r, e, ...s) : t;
}
export { Rr, Zt };
