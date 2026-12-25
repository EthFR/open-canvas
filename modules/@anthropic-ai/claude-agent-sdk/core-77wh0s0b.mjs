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
import { k, O, T, h, S, D, ve, An, io, lt, Ln, Dt, Nn } from "./core-8et0tpj6.mjs";
var ko = 1e4;
async function Lt(e, n, t) {
  let r = Math.max(1, Math.floor(t?.maxPages ?? 1e4)),
    i;
  for (let o = 0; o < r; o++) {
    if (t?.budget !== void 0) {
      if (t.budget.pagesLeft < 1) return { status: "capped" };
      t.budget.pagesLeft--;
    }
    let s = await e(i);
    if (!s.ok) return { status: "error", error: s.error };
    if ((await n(s.value.items), t?.until?.())) return { status: "done" };
    if (((i = s.value.cursor), !i)) return { status: "done" };
  }
  return { status: "capped" };
}
import {
  closeSync as dn,
  constants as x,
  fstatSync as ln,
  lstatSync as fn,
  openSync as pn,
  readSync as gn,
} from "fs";
import {
  lstat as fe,
  open as pe,
  lstat as yn,
  readdir as L,
  realpath as ge,
  rename as hn,
  stat as me,
} from "fs/promises";
import { basename as ye, dirname as he, isAbsolute as wn, join as _ } from "path";
O();
h();
var Y =
  `

This is how Claude Code surfaces a prompt a plugin submits between ` +
  "turns — it starts this turn in the user's place. Address the message above.";
var z = (e) => `Prompt from the ${e} plugin`;
var X = (e) =>
    typeof e === "object" && e !== null && "text" in e && typeof e.text === "string" && e.text !== "",
  q = (e) =>
    e.length > 28 &&
    e.startsWith("The ") &&
    e.endsWith(` plugin sent a message:
`);
function Z(e, n) {
  let t = e.slice(
    0,
    e.indexOf(`
`) + 1,
  );
  return X(n) && q(t) && e === t + n.text + Y ? { label: t.slice(4, -24), text: n.text } : void 0;
}
function Q(e, n, t) {
  let r = Z(e, n);
  if (r === void 0) return e;
  return `${z(r.label)}${t}${r.text}`;
}
var I = (e, n) => Q(e, n, ": ");
var N = "pasted_content";
function ne(e) {
  return `</pasted_content id="${e}">
`;
}
function te(e) {
  if (e.length !== 4) return !1;
  for (let n = 0; n < e.length; n++) {
    let t = e.charCodeAt(n);
    if (!((t >= 48 && t <= 57) || (t >= 97 && t <= 102))) return !1;
  }
  return !0;
}
function re(e) {
  let n = [],
    t = 0,
    r = 0;
  for (;;) {
    let i = e.indexOf('<pasted_content id="', r);
    if (i === -1) break;
    let o = i + 20,
      s = e.slice(o, o + 4);
    if (
      !te(s) ||
      !e.startsWith(
        `">
`,
        o + 4,
      )
    ) {
      r = o;
      continue;
    }
    let c = o + 4 + 3,
      a = ne(s).slice(0, -1),
      p =
        e.indexOf(
          `
${a}`,
          c - 1,
        ) + 1;
    if (p === 0) break;
    let l = i;
    for (
      let d = 0;
      d < 2 &&
      l > t &&
      e[l - 1] ===
        `
`;
      d++
    )
      l--;
    if (l > t) n.push({ kind: "text", text: e.slice(t, l) });
    t = p + a.length;
    for (
      let d = 0;
      d < 2 &&
      e[t] ===
        `
`;
      d++
    )
      t++;
    (n.push({ kind: "block", id: s, body: e.slice(c, p - 1), raw: e.slice(l, t) }), (r = t));
  }
  if (t < e.length) n.push({ kind: "text", text: e.slice(t) });
  return n;
}
function B(e) {
  let n = re(e);
  if (n.length === 1 && n[0] !== void 0 && n[0].kind === "text") return e;
  return n.map((t) => (t.kind === "text" ? t.text : t.body)).join("");
}
var ie = new RegExp(`^([^\\n]*\\n)?<(?!${N} )`);
function se(e, n, t) {
  if (!Array.isArray(n)) return e;
  return n
    .filter((r) => typeof r?.text === "string" && r.text !== "")
    .reduce(
      (r, i) => r.replace(i.text, () => t(i.text) + (typeof i.shown === "string" ? i.shown : "")),
      e,
    );
}
function v(e, n) {
  if (!n) return e;
  let t = se(e, n, () => "").trim();
  return ie.test(t) && !e.startsWith("<") ? e : t;
}
var oe = /^(?:\s*<[a-z][\w-]*[\s>]|\[Request interrupted by user[^\]]*\])/,
  ae = /<command-name>(.*?)<\/command-name>/;
function jn(e, n, t = "stored") {
  if (e.type !== "user") return;
  if (e.isMeta === !0 || e.isCompactSummary === !0) return;
  let r = e.message;
  if (!r) return;
  let i = r.content,
    o = t === "shown" && typeof i === "string" ? I(i, e.pluginPrompt) : i,
    s = o !== i,
    c = [];
  if (typeof o === "string") c.push(o);
  else if (Array.isArray(i))
    for (let u of i) {
      if (!u || typeof u !== "object") continue;
      if (u.type === "tool_result") return;
      if (u.type === "text" && typeof u.text === "string") c.push(u.text);
    }
  for (let u of c) {
    let a = B(t === "shown" ? v(u, e.hostText) : u)
      .replaceAll(
        `
`,
        " ",
      )
      .trim();
    if (!a) continue;
    let p = s ? null : ae.exec(a);
    if (p?.[1] !== void 0) {
      if (!n.commandFallback) n.commandFallback = p[1];
      continue;
    }
    let l = s ? null : /<bash-input>([\s\S]*?)<\/bash-input>/.exec(a);
    if (l?.[1] !== void 0) return `! ${l[1].trim()}`;
    if (oe.test(a)) {
      let { origin: d } = e;
      if (
        e.entrypoint === "claude-vscode" &&
        typeof d === "object" &&
        d !== null &&
        "kind" in d &&
        d.kind === "human" &&
        u === c.at(-1)
      )
        n.commandFallback ||= C(a);
      continue;
    }
    return C(a);
  }
  return;
}
function C(e) {
  return e.length > 200 ? ve(e, 200).trim() + "…" : e;
}
var ce = "voice_call_talk_line_v1";
var Je = `${ce}:next`,
  M = '"subtype":"voice_call_talk"';
var E = 200;
var ue = /^\p{Cf}*?([\u200C\u200D])\p{Cf}*$/u,
  de = /[^\s\p{ASCII}]/u;
function Gn(e) {
  return [...e.trim().slice(0, 2 * E)]
    .slice(0, E)
    .join("")
    .replace(io, (t, r, i) => {
      let o = ue.exec(t)?.[1],
        s = i.charAt(r - 1) + i.charAt(r + t.length);
      return o && de.test(s) ? o : " ";
    })
    .trim();
}
var Se = /<cross-session-message\b[^>]*>(?:\\n)+(?!<\/)((?:[^"\\]|\\[^n])+)/,
  be = 65536;
function ee(e) {
  return typeof e === "string" ? e : e.latin1;
}
function Qe(e, n) {
  return typeof e === "string" ? n : e.decode(n);
}
function P(e) {
  if (!e.includes("\\")) return An(e);
  try {
    return JSON.parse(`"${e}"`);
  } catch {
    return An(e);
  }
}
function nn(e, n) {
  let t = ee(e),
    r = [`"${n}":"`, `"${n}": "`];
  for (let i of r) {
    let o = t.indexOf(i);
    if (o < 0) continue;
    let s = o + i.length,
      c = s;
    while (c < t.length) {
      if (t[c] === "\\") {
        c += 2;
        continue;
      }
      if (t[c] === '"') return P(Qe(e, t.slice(s, c)));
      c++;
    }
  }
  return;
}
var we = 8192;
function Lr(e, n) {
  let t = ee(e),
    r = `"${n}":"`,
    i = [r, `"${n}": "`],
    o = t.indexOf(`",${r}`, t.length - we),
    c = (o > 0 && t[o - 1] !== "\\" && !t.endsWith(r, o + 1) ? K(t, i, o + 2) : void 0) ?? K(t, i, 0);
  return c === void 0 ? void 0 : P(Qe(e, c));
}
function K(e, n, t) {
  let r,
    i = -1;
  for (let o of n) {
    let s = t;
    while (!0) {
      let c = e.indexOf(o, s);
      if (c < 0) break;
      let u = c + o.length,
        a = u;
      while (a < e.length) {
        if (e[a] === "\\") {
          a += 2;
          continue;
        }
        if (e[a] === '"') {
          if (c > i) ((r = e.slice(u, a)), (i = c));
          break;
        }
        a++;
      }
      s = a + 1;
    }
  }
  return r;
}
function Nr(e, n, t) {
  return A(e, t, n);
}
var Te = { "custom-title": "customTitle", "ai-title": "aiTitle", tag: "tag" };
function et(e, n, t = "older") {
  return A(e, Te[n], n, t);
}
function W(e, n, t) {
  try {
    let r = JSON.parse(e);
    if (D(r) && (t === void 0 || r.type === t)) {
      let i = r[n];
      if (typeof i === "string") return i;
    }
    return;
  } catch {
    return null;
  }
}
var H = 4096;
function A(e, n, t, r) {
  let i = typeof e === "string" || r === "none" ? ee(e) : e.upToLastLineWith(n),
    o = t === void 0 ? void 0 : r === void 0 ? [`"type":"${t}"`] : [`"type":"${t}"`, `"type": "${t}"`],
    s = `"${n}":`,
    c = r !== "none" && i.length > H,
    u = [],
    { length: a, length: p } = i;
  while (p > 0) {
    let l = p - 1;
    if (c) {
      a = Math.min(a, p);
      while (u.length === 0 && a >= s.length) {
        let w = Math.max(0, a - H),
          y = i.slice(w, a),
          b = y.indexOf(s);
        while (b >= 0) (u.push(w + b), (b = y.indexOf(s, b + 1)));
        a = w + s.length - 1;
      }
      let g = u.pop();
      if (g === void 0) break;
      if (g >= p) continue;
      l = g;
      let m = i.indexOf(
        `
`,
        l,
      );
      p = m < 0 ? i.length : m;
    }
    let d = i.lastIndexOf(
        `
`,
        l,
      ),
      f = i.slice(d + 1, p);
    if (((p = d), (f.includes(s) || r === "none") && (o === void 0 || o.some((g) => f.includes(g))))) {
      let g = Qe(e, f),
        m = W(g, n, t);
      if (m === null && r !== void 0) {
        let w = g.lastIndexOf(`{${o?.[0]}`);
        if (
          ((m = w > 0 && !":,[".includes(g.charAt(w - 1)) ? W(g.slice(w), n, t) : null),
          m === null && r === "none")
        )
          return;
      }
      if (typeof m === "string") return m;
    }
    if (d < 0) break;
  }
  return;
}
function _e(e, n) {
  let t = ee(e),
    r = `"${n}":`,
    i = 0;
  while (i < t.length) {
    let o = t.indexOf(
        `
`,
        i,
      ),
      s = o < 0 ? t.slice(i) : t.slice(i, o);
    if (((i = o < 0 ? t.length : o + 1), s.includes(r))) {
      let c = Qe(e, s);
      try {
        let u = JSON.parse(c);
        if (D(u)) {
          let a = u[n];
          if (typeof a === "string") return a;
        }
      } catch {}
    }
  }
  return;
}
function Mr(e, n) {
  return A(e, n);
}
function Kn(e, n) {
  return e?.realWorkspacePath === void 0 ? void 0 : { hoverRestOn: n, realPath: e.realWorkspacePath };
}
function Do(e, n = "stored") {
  let t = ee(e),
    r = 0,
    i = { commandFallback: "" };
  while (r < t.length) {
    let o = t.indexOf(
        `
`,
        r,
      ),
      s = o >= 0 ? t.slice(r, o) : t.slice(r);
    if (((r = o >= 0 ? o + 1 : t.length), !s.includes('"type":"user"') && !s.includes('"type": "user"')))
      continue;
    if (s.includes('"tool_result"')) continue;
    if (s.includes('"isMeta":true') || s.includes('"isMeta": true')) continue;
    if (s.includes('"isCompactSummary":true') || s.includes('"isCompactSummary": true')) continue;
    let c = Qe(e, s);
    try {
      let u = JSON.parse(c),
        a = jn(u, i, n);
      if (a !== void 0) return a;
    } catch {
      continue;
    }
  }
  return i.commandFallback;
}
function xo(e) {
  let n = 0;
  while (n < e.length) {
    let t = e.indexOf(
        `
`,
        n,
      ),
      r = t >= 0 ? e.slice(n, t) : e.slice(n);
    if (((n = t >= 0 ? t + 1 : e.length), !r.includes('"type":"user"') && !r.includes('"type": "user"')))
      continue;
    if (r.includes('"tool_result"')) continue;
    if (r.includes('"isMeta":true') || r.includes('"isMeta": true')) continue;
    if (r.includes('"type":"image"') || r.includes('"type": "image"')) return "Image";
    if (r.includes('"type":"document"') || r.includes('"type": "document"')) return "Document";
  }
  return "";
}
function Io(e) {
  for (let n of ee(e).split(`
`)) {
    if (!n.includes('"type":"user"') && !n.includes('"type": "user"')) continue;
    let t = Se.exec(n)?.[1];
    if (t && !n.includes('"tool_result"')) return Gn(P(Qe(e, t)));
  }
  return "";
}
var $n = process.platform === "win32" ? x.O_RDONLY : x.O_RDONLY | x.O_NOFOLLOW | x.O_NONBLOCK;
async function j(e, n, t) {
  let r = 0;
  while (r < be) {
    let { bytesRead: i } = await e.read(n, r, be - r, t + r);
    if (i <= 0) break;
    r += i;
  }
  return r;
}
async function xe(e) {
  let { backend: n, key: t } = e;
  try {
    let r = await n.read([
      { key: t, offset: 0, length: be },
      { key: t, tail: be },
    ]);
    if (!r.ok) return null;
    let [i, o] = r.value.items;
    if (!i.found || i.value.length === 0) return null;
    let s = G(i.value),
      c = o.found && o.value.length > 0 ? G(o.value) : s;
    return { head: s, tail: c, mtimeMs: i.mtimeMs, totalBytes: i.totalBytes };
  } catch {
    return null;
  }
}
function G(e) {
  return Buffer.from(e.buffer, e.byteOffset, e.byteLength).toString("utf8");
}
var vn = Buffer.from('"type":"user"'),
  Cn = Buffer.from('"type":"assistant"'),
  Mn = Buffer.from(M);
function gt(e, n) {
  if (
    e.kind !== "scope" ||
    e.scope.namespace !== "transcript" ||
    e.scope.projectKey === void 0 ||
    e.scope.sessionId !== void 0 ||
    !n(e.scope.projectKey)
  )
    return;
  return e.scope.projectKey;
}
function U(e) {
  return { skipScopeStats: !0, skipKeyStats: !0, ...(e !== void 0 && { cursor: e }) };
}
function Le(e) {
  let n = new Map(),
    t = new Proxy(e.backend, {
      get(r, i, o) {
        let s = Reflect.get(r, i, o);
        if (i !== "listEntries") return typeof s === "function" ? s.bind(r) : s;
        return (u, a) => {
          if (
            !(
              u.namespace === "transcript" &&
              !("projectKey" in u) &&
              Object.keys(a ?? {}).every(
                (f) => f === "cursor" || f === "skipScopeStats" || f === "skipKeyStats",
              )
            )
          )
            return r.listEntries(u, a);
          let l = [a?.cursor ?? "", a?.skipScopeStats, a?.skipKeyStats].map(String).join("\x00"),
            d = n.get(l);
          if (d === void 0) {
            ((d = r.listEntries(u, a)), n.set(l, d));
            let f = () => {
              n.delete(l);
            };
            d.then((g) => {
              if (!g.ok) f();
            }, f);
          }
          return d;
        };
      },
    });
  return { ...e, backend: t };
}
function vo(e) {
  return e.startsWith("ssh-");
}
var Ee = 600000;
function Pe(e) {
  return Date.now() - Math.max(e.mtimeMs, e.ctimeMs) > Ee
    ? `${e.ino}:${e.size}:${e.mtimeMs}:${e.ctimeMs}`
    : void 0;
}
async function rn(e, n, t, r) {
  if (n !== void 0 && n.hoverRestOn) return V(n.source);
  try {
    if ($n === x.O_RDONLY) {
      if (!(await fe(e)).isFile()) return null;
    }
    let i = await pe(e, $n);
    try {
      let o = await i.stat();
      if (!o.isFile()) return null;
      let s = t && Pe(o);
      if (t?.read !== void 0 && t.read.statKey === s) {
        let { bytesRead: g } = await i.read(Buffer.allocUnsafe(1), 0, 1, 0);
        return g === 0 ? null : t.read;
      }
      let c = Buffer.allocUnsafe(be),
        u = await j(i, c, 0);
      if (u === 0) return null;
      let a = r?.(c.subarray(0, u)) ?? c.toString("utf8", 0, u),
        p = Math.max(0, o.size - be),
        l = a,
        d = u;
      if (p > 0) ((d = await j(i, c, p)), (l = r?.(c.subarray(0, d)) ?? c.toString("utf8", 0, d)));
      let f = o.size - p;
      return {
        mtime: o.mtime.getTime(),
        size: o.size,
        head: a,
        tail: l,
        ...(s !== void 0 && u === f && d === f && { statKey: s }),
      };
    } finally {
      await i.close();
    }
  } catch {
    return null;
  }
}
async function V(e) {
  let n = await xe(e);
  if (n === null) return null;
  return { mtime: Math.trunc(n.mtimeMs), size: n.totalBytes, head: n.head, tail: n.tail };
}
function F() {
  return _(T(), "projects");
}
function R(e) {
  let n = Dt(e);
  return n === Nn(e) ? void 0 : n;
}
function Nt(e, n = F()) {
  return _(n, Nn(e));
}
function on(e, n) {
  let t = ye(e);
  return he(e) === F() && n(t) ? t : void 0;
}
async function zn(e, n) {
  try {
    if (n !== void 0 && n.hoverRestOn) {
      let t = await n.realPath(e);
      return k(t.ok && t.value.found ? t.value.path : e);
    }
    return k(await ge(e));
  } catch {
    return k(e);
  }
}
function ke(e, n) {
  if (process.platform !== "win32") return [n];
  let t = /^([A-Za-z]):[\\/]+(.*)$/s.exec(e);
  if (t === null) return /^\\\\[^\\]+\\[^\\]+$/.test(n) ? [n, `${n}\\`] : [n];
  let [, r = "", i = ""] = t,
    o = i.replace(/[\\/]+$/, ""),
    s = o === "" ? [] : o.split(/[\\/]+/),
    c = n.replace(/[\\/]+$/, "").split(/[\\/]+/),
    u = c.length - s.length,
    a = (p, l) =>
      p !== void 0 && l !== void 0 && p.length === l.length && p.toLowerCase() === l.toLowerCase();
  if (u < 1 || !s.every((p, l) => a(p, c[u + l])) || (u === 1 && a(c[0], `${r}:`))) return [n];
  return [n, `${r}:\\${s.join("\\")}`];
}
async function Vn(e, n, t, r) {
  let i = r !== void 0 && r.hoverRestOn ? r.source : void 0,
    o = i === void 0 ? void 0 : on(e, i.isKeySegment);
  if (i !== void 0 && o !== void 0) {
    let u = await Ae(o, n, t, i);
    if (u !== void 0) return u;
  }
  if (S()) return !1;
  let s = Ln(n),
    c;
  try {
    c = await L(e, { withFileTypes: !0 });
  } catch {
    return !1;
  }
  for (let u of c) {
    if (!u.isFile() || !u.name.endsWith(".jsonl")) continue;
    let a = await rn(_(e, u.name));
    if (a === null) continue;
    if (J(a, s, t)) return !0;
  }
  return !1;
}
function J(e, n, t) {
  let r = Nr(e.tail, "relocated", "relocatedCwd") ?? _e(e.head, "cwd");
  if (r === void 0) return !1;
  let i = Ln(k(r));
  return t ? i.toLowerCase() === n.toLowerCase() : i === n;
}
async function Ae(e, n, t, r) {
  let { backend: i, transcriptKey: o, isKeySegment: s } = r,
    c = Ln(n),
    u = !1,
    a = new Set();
  try {
    let p = await Lt(
      (l) => i.listEntries({ namespace: "transcript", projectKey: e }, U(l)),
      async (l) => {
        for (let d of l) {
          if (
            d.kind !== "key" ||
            d.key.namespace !== "transcript" ||
            d.key.projectKey !== e ||
            d.key.agentId !== void 0 ||
            !s(d.key.sessionId) ||
            a.has(d.key.sessionId)
          )
            continue;
          let f = d.key.sessionId,
            g = await V({ backend: i, key: o(e, f) });
          if (g === null) continue;
          if ((a.add(f), J(g, c, t))) {
            u = !0;
            return;
          }
        }
      },
      { until: () => u },
    );
    if (u) return !0;
    if (p.status !== "done") return;
  } catch {
    return;
  }
  return !1;
}
async function mt(e, n, t = F()) {
  if (n !== void 0 && n.hoverRestOn) return Oe(e, n);
  if (S()) return [];
  let r = Nt(e, t),
    i = [];
  try {
    (await L(r), i.push(r));
  } catch {}
  let o = R(e);
  if (o !== void 0) {
    let l = _(t, o);
    try {
      (await L(l), i.push(l));
    } catch {}
    return i;
  }
  let s = Dt(e);
  if (s.length <= lt) return i;
  let c = process.platform === "win32",
    u = (l) => (c ? l.toLowerCase() : l),
    a = u(s.slice(0, lt) + "-"),
    p = u(r);
  try {
    for (let l of await L(t, { withFileTypes: !0 })) {
      if (!l.isDirectory() || !u(l.name).startsWith(a)) continue;
      let d = _(t, l.name);
      if (u(d) !== p && (await Vn(d, e, c))) i.push(d);
    }
  } catch {}
  return i;
}
async function Oe(e, n) {
  let t = await Re(n.source);
  if (t === null) {
    let r = R(e);
    return [Nt(e), ...(r !== void 0 ? [_(F(), r)] : [])];
  }
  return Ie(e, t, process.platform === "win32", n);
}
async function Re(e) {
  let { backend: n, isKeySegment: t } = e,
    r = [],
    i = new Set(),
    o = 0;
  try {
    if (
      (
        await Lt(
          (c) => n.listEntries({ namespace: "transcript" }, U(c)),
          (c) => {
            for (let u of c) {
              let a = gt(u, t);
              if (a !== void 0 && !i.has(a)) (i.add(a), r.push(a));
            }
            o++;
          },
        )
      ).status === "error"
    )
      return o === 0 ? null : r;
  } catch {
    return o === 0 ? null : r;
  }
  return r;
}
async function Ie(e, n, t, r) {
  let i = Nn(e),
    o = Nt(e),
    s = R(e),
    c = s === void 0 && i.length > lt ? i.slice(0, lt) + "-" : void 0,
    u = F(),
    a = (y) => (t ? y.toLowerCase() : y),
    p = c !== void 0 ? a(c) : void 0,
    l = a(i),
    d = !1,
    f,
    g = [],
    m = new Set();
  for (let y of n)
    if (y === i) d = !0;
    else if (s !== void 0) {
      if (f === void 0 && a(y) === a(s)) f = _(u, y);
    } else if (p !== void 0 && a(y).startsWith(p) && a(y) !== l && !m.has(a(y)))
      (m.add(a(y)), g.push(y));
  let w = [];
  for (let y of g) {
    let b = _(u, y);
    if (await Vn(b, e, t, r)) w.push(b);
  }
  return [...(d ? [o] : []), ...(f !== void 0 ? [f] : []), ...w];
}
async function Ne(e, n, t = F()) {
  let r = [],
    { getWorktreePathsPortable: i } = await import("./core-rx4m4dp8.mjs");
  for (let o of await i(e)) {
    if (o === e) continue;
    let s = await mt(o, n, t);
    if (n !== void 0 && n.hoverRestOn) {
      let c = Nt(o);
      if (!s.includes(c)) s.push(c);
    }
    for (let c of s) r.push({ worktreePath: o, projectDir: c });
  }
  return r;
}
async function Po(...e) {
  for await (let n of Ur(...e)) return n;
  return;
}
async function* Ur(e, n, t, r, i = F()) {
  let o = `${e}.jsonl`,
    s = r && t !== void 0 && t.isKeySegment(e) ? Le(t) : void 0,
    c = s === void 0 ? void 0 : { source: s, hoverRestOn: r };
  async function u(p, l) {
    let d = _(p, o);
    if (s) {
      let f = on(p, s.isKeySegment);
      if (f !== void 0) {
        try {
          let g = await s.backend.stat(s.transcriptKey(f, e));
          if (g.ok) {
            let m = g.value.storedBytes ?? g.value.size;
            if (m > 0) return { filePath: d, projectPath: l, fileSize: m };
          }
        } catch {}
        return;
      }
    }
    try {
      let f = await me(d);
      if (f.size > 0) return { filePath: d, projectPath: l, fileSize: f.size };
    } catch {}
    return;
  }
  if (n) {
    let p = await zn(n, Kn(t, r)),
      l = new Set();
    for (let d of ke(n, p))
      for (let f of await mt(d, c, i)) {
        let g = process.platform === "win32" ? f.toLowerCase() : f;
        if (l.has(g)) continue;
        l.add(g);
        let m = await u(f, d);
        if (m) yield m;
      }
    for (let { worktreePath: d, projectDir: f } of await Ne(p, c, i)) {
      let g = await u(f, d);
      if (g) yield g;
    }
    return;
  }
  if (s) {
    let p = new Map();
    try {
      if (
        (
          await Lt(
            (f) =>
              s.backend.listEntries({ namespace: "transcript" }, f !== void 0 ? { cursor: f } : void 0),
            (f) => {
              for (let g of f) {
                let m = gt(g, s.isKeySegment);
                if (m === void 0) continue;
                let w =
                    g.kind === "scope" && g.mtimeMs !== void 0 ? g.mtimeMs : Number.NEGATIVE_INFINITY,
                  y = p.get(m);
                if (y === void 0) p.set(m, { projectKey: m, mtimeMs: w });
                else if (w > y.mtimeMs) y.mtimeMs = w;
              }
            },
          )
        ).status === "error"
      )
        return;
    } catch {
      return;
    }
    let l = [...p.values()];
    l.sort((d, f) =>
      d.mtimeMs !== f.mtimeMs
        ? f.mtimeMs - d.mtimeMs
        : d.projectKey < f.projectKey
          ? -1
          : d.projectKey > f.projectKey
            ? 1
            : 0,
    );
    for (let { projectKey: d } of l) {
      let f = await u(_(i, d), void 0);
      if (f) yield f;
    }
    return;
  }
  let a;
  try {
    a = await L(i);
  } catch {
    return;
  }
  for (let p of a) {
    let l = await u(_(i, p), void 0);
    if (l) yield l;
  }
}
var Dn = Buffer.from('"compact_boundary"');
var Fn = Buffer.from('{"type":"attribution-snapshot"'),
  Wn = Buffer.from('{"type":"system"'),
  Be = 10,
  Hn = Buffer.from([Be]);
var Lo = /^[0-9a-f]{16}(?:[0-9a-f]{48})?@v\d+$/;
export {
  ko,
  Lt,
  jn,
  Gn,
  be,
  ee,
  Qe,
  nn,
  Lr,
  Nr,
  et,
  Mr,
  Kn,
  Do,
  xo,
  Io,
  $n,
  gt,
  vo,
  rn,
  F,
  Nt,
  on,
  zn,
  Vn,
  mt,
  Po,
  Ur,
  Lo,
};
