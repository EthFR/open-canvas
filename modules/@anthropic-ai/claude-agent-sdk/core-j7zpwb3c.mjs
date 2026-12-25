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
class i {
  built = [];
  lazy(t) {
    let e;
    return () => {
      if (e === void 0) {
        let n = t();
        (this.built.push(() => {
          e = void 0;
        }),
          (e = n));
      }
      return e;
    };
  }
  builtCount() {
    return this.built.length;
  }
  releaseBuiltSince(t) {
    for (let e of this.built.splice(t)) e();
  }
  reset() {
    this.releaseBuiltSince(0);
  }
}
var u = new i();
function r(t) {
  return u.lazy(t);
}
export { r };
