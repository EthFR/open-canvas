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
import { te, ln, Jn, Xn, Hs } from "./core-edyrpd8a.mjs";
import "./core-nq7qyrq6.mjs";
import "./core-j7zpwb3c.mjs";
import "./core-9q4mamz4.mjs";
import "./core-58bhf36n.mjs";
import "./core-8et0tpj6.mjs";
export {
  Jn as DENIED_MODELS_NOT_A_LIST_NOTE,
  Hs as matchDeniedModelsForSdk,
  ln as parseDeniedModelsEntry,
  te as quoted,
  Xn as stringDeniedModelsEntries,
};
