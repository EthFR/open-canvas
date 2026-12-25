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
import { he, c, A } from "./core-8et0tpj6.mjs";
import { Bo } from "./core-nq7qyrq6.mjs";
A();
function h(e, t, n) {
  if (e === t) return 0;
  let a = e.length,
    r = t.length,
    o = n + 1;
  if (Math.abs(a - r) > n) return o;
  let s = new Int32Array(r + 2).fill(o),
    i = new Int32Array(r + 2).fill(o),
    l = new Int32Array(r + 2).fill(o);
  for (let d = 0; d <= Math.min(r, n); d++) i[d] = d;
  for (let d = 1; d <= a; d++) {
    let f = Math.max(1, d - n),
      S = Math.min(r, d + n);
    l[f - 1] = f === 1 ? Math.min(d, o) : o;
    let M = l[f - 1];
    for (let u = f; u <= S; u++) {
      let g = Math.min(i[u] + 1, l[u - 1] + 1, i[u - 1] + (e[d - 1] === t[u - 1] ? 0 : 1), o);
      if (d > 1 && u > 1 && e[d - 1] === t[u - 2] && e[d - 2] === t[u - 1])
        g = Math.min(g, s[u - 2] + 1);
      ((l[u] = g), (M = Math.min(M, g)));
    }
    if (((l[S + 1] = o), M > n)) return o;
    [s, i, l] = [i, l, s];
  }
  return i[r];
}
var Uo = [
    "claude-3-5-haiku",
    "claude-3-5-sonnet",
    "claude-3-7-sonnet",
    "claude-fable-5",
    "claude-fable-5-1",
    "claude-fable-5-2",
    "claude-haiku-4-5",
    "claude-haiku-5-5",
    "claude-mythos-5",
    "claude-mythos-5-1",
    "claude-mythos-5-2",
    "claude-opus-4-0",
    "claude-opus-4-1",
    "claude-opus-4-5",
    "claude-opus-4-6",
    "claude-opus-4-7",
    "claude-opus-4-8",
    "claude-opus-5",
    "claude-opus-5-5",
    "claude-opus-5-6",
    "claude-sonnet-4-0",
    "claude-sonnet-4-5",
    "claude-sonnet-4-6",
    "claude-sonnet-5",
    "claude-sonnet-5-5",
    "claude-sonnet-5-6",
  ],
  b = ["sonnet", "opus", "haiku", "fable", "best", "sonnet[1m]", "opus[1m]", "fable[1m]", "opusplan"],
  tt = ["sonnet", "opus", "haiku", "fable"];
import * as p from "zod/v4";
function ke(e) {
  let t = e.trim().toLowerCase();
  if (t === "" || /\s/.test(t)) return null;
  t = t.replace(/\[[12]m\]$/, "");
  let n = t.lastIndexOf("/");
  if (n !== -1) t = t.slice(n + 1);
  let a = /^(?:([a-z-]+)\.)?anthropic\.(claude-.*)$/.exec(t);
  if (a) {
    let [, i, l = ""] = a;
    if (i !== void 0 && !Bo.includes(i)) return null;
    t = l;
  }
  let r = C(t);
  if (!r) return null;
  let o = t.slice(r.base.length);
  if (o !== "" && !/^[-@]/.test(o)) return null;
  let s = { family: r.family, major: r.major, legacyVersionFirst: r.legacyVersionFirst, base: r.base };
  if (r.minor !== void 0) s.minor = r.minor;
  if (!v(o)) s.trailer = o;
  else {
    let i = /(?:-v\d+@|[-@])(\d{8})/.exec(o)?.[1];
    if (i !== void 0) s.date = i;
  }
  return s;
}
function v(e) {
  return /^(?:-fast|-latest)?(?:-v\d{1,3}@\d{8}|[-@]\d{8})?(?:-v\d{1,3}(?::\d{1,3})?)?$/.test(e);
}
function Fo(e, t) {
  return e.major - t.major || (e.minor ?? 0) - (t.minor ?? 0);
}
function C(e) {
  let t = /^claude-([a-z]+)-(\d{1,2})(?!\d)(?:-(\d{1,2})(?!\d))?/.exec(e);
  if (t) {
    let [a, r = "", o = "", s] = t;
    return {
      family: r,
      major: Number(o),
      minor: s === void 0 ? void 0 : Number(s),
      legacyVersionFirst: !1,
      base: a,
    };
  }
  let n = /^claude-(\d{1,2})(?!\d)(?:-(\d{1,2})(?!\d))?-([a-z]+)/.exec(e);
  if (n) {
    let [a, r = "", o, s = ""] = n;
    return {
      family: s,
      major: Number(r),
      minor: o === void 0 ? void 0 : Number(o),
      legacyVersionFirst: !0,
      base: a,
    };
  }
  return null;
}
he();
function Yn(e) {
  return b.includes(e);
}
function Hr(e) {
  return e.replace(/\[1m\]$/i, "");
}
function y(e) {
  return e.replace(/\[(1|2)m\]/gi, "");
}
function ht(e) {
  return tt.includes(e);
}
function te(e) {
  let t = e.replace(/[\u0000-\u001f\u007f-\u009f]/g, "?");
  return t.length > 128 ? `${t.slice(0, 128)}…` : t;
}
function R() {
  let e = [...tt],
    t = e.pop();
  return e.length === 0 ? (t ?? "") : `${e.join(", ")} or ${t}`;
}
function m(e) {
  return e.charAt(0).toUpperCase() + e.slice(1);
}
function ln(e) {
  let t = e.trim().toLowerCase(),
    n = y(t).trim(),
    a =
      n !== t
        ? " Context-size tags such as [1m] are ignored: the entry blocks the model at every context size."
        : "";
  if (n === "") return { entry: null, warning: "An empty deniedModels entry was ignored." };
  if (ht(n))
    return {
      entry: { kind: "family", family: n },
      ...(a !== "" && { warning: `"${te(e)}" blocks every ${m(n)} model.${a}` }),
    };
  if (Yn(n) || n === "default")
    return {
      entry: null,
      warning: `"${te(e)}" was ignored: it names a different model depending on the release and settings. Name the model instead, for example "claude-opus-5-5".`,
    };
  let r = ke(n),
    o = r !== null || n.startsWith("claude-") ? n : `claude-${n}`,
    s = r ?? (o !== n ? ke(o) : null);
  if (s) {
    let i = o.lastIndexOf(s.base),
      l = i === -1 ? "" : o.slice(i + s.base.length),
      d = s.trailer === void 0 && l !== "" ? ` "${te(l)}" is ignored.` : "";
    return {
      entry: { kind: "model", id: s },
      ...((a !== "" || d !== "") && { warning: `"${te(e)}" blocks ${w(s)}.${d}${a}` }),
    };
  }
  return { entry: { kind: "literal", value: n }, warning: x(e, n) };
}
function w(e) {
  let t = m(e.family);
  return e.minor === void 0
    ? `every ${t} ${e.major}.x model`
    : `${t} ${e.major}.${e.minor} in every spelling and snapshot`;
}
function x(e, t) {
  let n = `"${te(e)}" blocks only the exact model name "${te(t)}"; other spellings of the same model are not blocked.`,
    a = t.replace(/(\d)\.(\d)/g, "$1-$2");
  if (a !== t) {
    let o = a.startsWith("claude-") ? a : `claude-${a}`;
    if (ke(o) !== null) return `${n} To block a version, write it with a hyphen: "${te(o)}".`;
  }
  let r = new RegExp(`^(${tt.join("|")})\\s+(\\d+)(?:\\.(\\d+))?$`).exec(t);
  if (r) {
    let [, o, s, i] = r;
    return i !== void 0
      ? `${n} To block a version, write its model ID, for example "claude-${o}-${s}-${i}".`
      : `${n} To block only version ${s}, write "claude-${o}-${s}-0"; "claude-${o}-${s}" blocks every ${m(o)} ${s}.x model.`;
  }
  if (/^[a-z]+$/.test(t)) {
    let o = tt.find((s) => h(t, s, 1) === 1);
    return o !== void 0
      ? `${n} If you meant the ${m(o)} family, write "${o}".`
      : `${n} To block a model family other than ${R()}, list its versioned IDs.`;
  }
  return n;
}
function k(e, t) {
  if (e.family !== t.family || e.major !== t.major) return !1;
  if (e.minor !== void 0 && (t.minor ?? 0) !== e.minor) return !1;
  if (e.trailer === void 0) return !0;
  let n = t.trailer ?? "";
  return n === e.trailer || n.startsWith(`${e.trailer}-`);
}
function D(e, t) {
  for (let n = e.indexOf(t); n !== -1; n = e.indexOf(t, n + 1)) {
    let a = n === 0 || !/[a-z0-9]/i.test(e[n - 1]),
      r = n + t.length,
      o = r === e.length || !/[a-z0-9]/i.test(e[r]);
    if (a && o) return !0;
  }
  return !1;
}
function P(e, t, n) {
  switch (e.kind) {
    case "literal":
      return t === e.value;
    case "family":
      return n?.family === e.family || D(t, e.family);
    case "model":
      return n !== null && k(e.id, n);
  }
}
function I(e, t) {
  let n = y(e.trim()).toLowerCase(),
    a = ke(n);
  return t.some((r) => {
    let { entry: o } = ln(r);
    return o !== null && P(o, n, a);
  });
}
var Jn =
  '"deniedModels" was present but is not a list of model names, so it was ignored and blocks no models until it is fixed.';
function Xn(e) {
  let t = [],
    n = [];
  for (let a of e)
    if (typeof a === "string") t.push(a);
    else
      n.push(
        `"deniedModels" contained a non-string entry (${a === null ? "null" : typeof a}); the entry was ignored.`,
      );
  return { entries: t, notes: n };
}
function Hs(e, t) {
  let n = Array.isArray(e) ? e : [],
    a = Array.isArray(e)
      ? n.flatMap((i) =>
          typeof i === "string"
            ? []
            : `"models" contained a non-string entry (${i === null ? "null" : typeof i}), which is not a model name, so it cannot be matched.`,
        )
      : ['"models" is not a list of model names, so nothing was matched.'],
    r = t ?? [];
  if (!Array.isArray(r)) return { denied: n.map(() => !1), warnings: c([Jn, ...a]) };
  let { entries: o, notes: s } = Xn(r);
  return {
    denied: n.map((i) => typeof i === "string" && I(i, o)),
    warnings: c([...s, ...o.flatMap((i) => ln(i).warning ?? []), ...a]),
  };
}
export { Uo, tt, ke, Fo, Yn, Hr, ht, te, ln, Jn, Xn, Hs };
