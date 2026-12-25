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
function Hn(n) {
  if (!pt(n) || tn(n) !== "Object") return !1;
  let e = Object.getPrototypeOf(n);
  return e === null || (Object.hasOwn(e, "constructor") && c(e.constructor));
}
function ct(n) {
  let e = Object(n),
    t = tn(n);
  if (t === "Map" || t === "Set") return e.size === 0;
  if (t === "Array" || t === "String") return e.length === 0;
  for (let o in e) if (Object.hasOwn(e, o)) return !1;
  return !0;
}
function tn(n) {
  return Object.prototype.toString.call(n).slice(8, -1);
}
function fe(n) {
  return n === null || n === void 0;
}
function pt(n) {
  return typeof n === "object" && n !== null;
}
function Pt(n) {
  return pt(n) || typeof n === "function";
}
function Bn(n) {
  return typeof n === "function" && n instanceof n;
}
function ft(n, e) {
  return n === e || Object.is(n, e);
}
function c(n) {
  let e = Function.prototype.toString;
  return n === Object || (Bn(n) && e.call(n) === e.call(Object));
}
function xr(n) {
  let e = [];
  for (let t in Object(n)) e.push(t);
  return e;
}
function Ir(n) {
  return u(Object.keys(n), n);
}
function Wn(n) {
  let e = xr(n);
  for (let t = n; t && t !== Object.prototype; t = Object.getPrototypeOf(t)) u(e, Object(t));
  return e;
}
function qe(n, e, t) {
  if (e === "__proto__")
    Object.defineProperty(n, e, { configurable: !0, enumerable: !0, value: t, writable: !0 });
  else n[e] = t;
}
function vr(n, e, t) {
  if (!(Object.hasOwn(n, e) && ft(n[e], t))) qe(n, e, t);
}
function u(n, e) {
  for (let t of Object.getOwnPropertySymbols(e))
    if (Object.prototype.propertyIsEnumerable.call(e, t)) n.push(t);
  return n;
}
function Ze(n, e) {
  let t = Object(n),
    o = {};
  for (let r of Object.keys(t)) qe(o, r, e(t[r], r, t));
  return o;
}
function ge(n, e) {
  let t = Object(n),
    o = {};
  for (let r of Wn(n)) {
    let i = t[r];
    if (e(i, r) && !Pr(r)) o[r] = i;
  }
  return o;
}
function Z(n, e) {
  return ge(n, (t, o) => !e(t, o));
}
function Pr(n) {
  return n === "__proto__" || n === "constructor" || n === "prototype";
}
export { Hn, ct, tn, fe, pt, Pt, Bn, ft, xr, Ir, Wn, qe, vr, Ze, ge, Z, Pr };
