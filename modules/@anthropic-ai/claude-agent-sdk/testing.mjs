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
import { strict as h } from "node:assert";
function I(n) {
  return typeof n === "object" && n !== null;
}
function _(n, { omitCacheControl: e = !1 } = {}) {
  let t = [];
  return (T(n, t, e), t.join(""));
}
var O = 65536;
var lt = Symbol("not copied");
function T(n, e, t, r) {
  if (typeof n === "string" && e.pushStandIn?.(n) === !0) return;
  if (typeof n === "string" && n.length > O) {
    e.push('"');
    for (let a = 0; a < n.length; ) {
      let i = Math.min(a + O, n.length),
        u = n.charCodeAt(i - 1);
      if (i < n.length && u >= 55296 && u <= 56319) i--;
      (e.push(JSON.stringify(n.slice(a, i)).slice(1, -1)), (a = i));
    }
    e.push('"');
    return;
  }
  if (!I(n)) {
    e.push(JSON.stringify(n) ?? "null");
    return;
  }
  if (Array.isArray(n)) {
    (e.push("["),
      n.forEach((a, i) => {
        if (i > 0) e.push(",");
        T(a, e, t, r);
      }),
      e.push("]"));
    return;
  }
  let s = "{";
  for (let a of Object.keys(n).sort()) {
    let i = n[a];
    if (a === "cache_control" && r !== void 0) r.cacheControl = !0;
    if (i === void 0 || (t && a === "cache_control")) continue;
    (e.push(`${s}${JSON.stringify(a)}:`), (s = ","), T(i, e, t, r));
  }
  e.push(s === "{" ? "{}" : "}");
}
class N {
  get monotonicCountsSleep() {
    return process.platform === "win32";
  }
  now() {
    return Date.now();
  }
  monotonicNow() {
    return performance.now();
  }
  setTimeout(n, e, t) {
    let r = setTimeout(n, e);
    if (t?.unref) r.unref();
    if (t?.onRestartable && typeof r?.refresh === "function") t.onRestartable(() => r.refresh());
    return () => clearTimeout(r);
  }
}
var R = new N();
function A(n, e, t) {
  return new Promise((r, s) => {
    if (e?.aborted) {
      if (t?.throwOnAbort || t?.abortError) s(t.abortError?.() ?? Error("aborted"));
      else r();
      return;
    }
    let a = (t?.clock ?? R).setTimeout(
      () => {
        (e?.removeEventListener("abort", i), r());
      },
      n,
      { unref: t?.unref },
    );
    function i() {
      if ((a(), t?.throwOnAbort || t?.abortError)) s(t.abortError?.() ?? Error("aborted"));
      else r();
    }
    e?.addEventListener("abort", i, { once: !0 });
  });
}
var U =
  `

This is how Claude Code surfaces a prompt a plugin submits between ` +
  "turns — it starts this turn in the user's place. Address the message above.";
var H = (n) => `Prompt from the ${n} plugin`;
var v = (n) =>
    typeof n === "object" && n !== null && "text" in n && typeof n.text === "string" && n.text !== "",
  z = (n) =>
    n.length > 28 &&
    n.startsWith("The ") &&
    n.endsWith(` plugin sent a message:
`);
function J(n, e) {
  let t = n.slice(
    0,
    n.indexOf(`
`) + 1,
  );
  return v(e) && z(t) && n === t + e.text + U ? { label: t.slice(4, -24), text: e.text } : void 0;
}
function q(n, e, t) {
  let r = J(n, e);
  if (r === void 0) return n;
  return `${H(r.label)}${t}${r.text}`;
}
var D = (n, e) => q(n, e, ": ");
var L = "pasted_content";
function Z(n) {
  return `</pasted_content id="${n}">
`;
}
function V(n) {
  if (n.length !== 4) return !1;
  for (let e = 0; e < n.length; e++) {
    let t = n.charCodeAt(e);
    if (!((t >= 48 && t <= 57) || (t >= 97 && t <= 102))) return !1;
  }
  return !0;
}
function X(n) {
  let e = [],
    t = 0,
    r = 0;
  for (;;) {
    let s = n.indexOf('<pasted_content id="', r);
    if (s === -1) break;
    let a = s + 20,
      i = n.slice(a, a + 4);
    if (
      !V(i) ||
      !n.startsWith(
        `">
`,
        a + 4,
      )
    ) {
      r = a;
      continue;
    }
    let u = a + 4 + 3,
      c = Z(i).slice(0, -1),
      b =
        n.indexOf(
          `
${c}`,
          u - 1,
        ) + 1;
    if (b === 0) break;
    let d = s;
    for (
      let g = 0;
      g < 2 &&
      d > t &&
      n[d - 1] ===
        `
`;
      g++
    )
      d--;
    if (d > t) e.push({ kind: "text", text: n.slice(t, d) });
    t = b + c.length;
    for (
      let g = 0;
      g < 2 &&
      n[t] ===
        `
`;
      g++
    )
      t++;
    (e.push({ kind: "block", id: i, body: n.slice(u, b - 1), raw: n.slice(d, t) }), (r = t));
  }
  if (t < n.length) e.push({ kind: "text", text: n.slice(t) });
  return e;
}
function F(n) {
  let e = X(n);
  if (e.length === 1 && e[0] !== void 0 && e[0].kind === "text") return n;
  return e.map((t) => (t.kind === "text" ? t.text : t.body)).join("");
}
function j(n, e) {
  if (e <= 0) return "";
  if (n.length <= e) return n;
  let t = n.slice(0, e),
    r = t.charCodeAt(e - 1);
  return Y(r >= 55296 && r <= 56319 ? t.slice(0, -1) : t);
}
function Y(n) {
  if (typeof Buffer < "u") return Buffer.from(n, "utf16le").toString("utf16le");
  return Q(n);
}
function Q(n) {
  let t = [];
  for (let r = 0; r < n.length; r += 8192) {
    let s = Math.min(r + 8192, n.length),
      a = new Uint16Array(s - r);
    for (let i = r; i < s; i++) a[i - r] = n.charCodeAt(i);
    t.push(String.fromCharCode(...a));
  }
  return t.join("");
}
var St =
    typeof String.prototype.isWellFormed === "function"
      ? Function.prototype.call.bind(String.prototype.isWellFormed)
      : void 0,
  Et =
    typeof String.prototype.toWellFormed === "function"
      ? Function.prototype.call.bind(String.prototype.toWellFormed)
      : void 0;
var tt = /[\x00-\x08\x0E-\x1F\x7F-\x9F]/g;
var nt = /[\t\n\v\f\r\u2028\u2029]/g,
  Tt = new RegExp(`${tt.source}|${nt.source}`);
var et = new RegExp(`^([^\\n]*\\n)?<(?!${L} )`);
function rt(n, e, t) {
  if (!Array.isArray(e)) return n;
  return e
    .filter((r) => typeof r?.text === "string" && r.text !== "")
    .reduce(
      (r, s) => r.replace(s.text, () => t(s.text) + (typeof s.shown === "string" ? s.shown : "")),
      n,
    );
}
function M(n, e) {
  if (!e) return n;
  let t = rt(n, e, () => "").trim();
  return et.test(t) && !n.startsWith("<") ? n : t;
}
var ot = /^(?:\s*<[a-z][\w-]*[\s>]|\[Request interrupted by user[^\]]*\])/,
  it = /<command-name>(.*?)<\/command-name>/;
function B(n, e, t = "stored") {
  if (n.type !== "user") return;
  if (n.isMeta === !0 || n.isCompactSummary === !0) return;
  let r = n.message;
  if (!r) return;
  let s = r.content,
    a = t === "shown" && typeof s === "string" ? D(s, n.pluginPrompt) : s,
    i = a !== s,
    u = [];
  if (typeof a === "string") u.push(a);
  else if (Array.isArray(s))
    for (let l of s) {
      if (!l || typeof l !== "object") continue;
      if (l.type === "tool_result") return;
      if (l.type === "text" && typeof l.text === "string") u.push(l.text);
    }
  for (let l of u) {
    let c = F(t === "shown" ? M(l, n.hostText) : l)
      .replaceAll(
        `
`,
        " ",
      )
      .trim();
    if (!c) continue;
    let b = i ? null : it.exec(c);
    if (b?.[1] !== void 0) {
      if (!e.commandFallback) e.commandFallback = b[1];
      continue;
    }
    let d = i ? null : /<bash-input>([\s\S]*?)<\/bash-input>/.exec(c);
    if (d?.[1] !== void 0) return `! ${d[1].trim()}`;
    if (ot.test(c)) {
      let { origin: g } = n;
      if (
        n.entrypoint === "claude-vscode" &&
        typeof g === "object" &&
        g !== null &&
        "kind" in g &&
        g.kind === "human" &&
        l === u.at(-1)
      )
        e.commandFallback ||= W(c);
      continue;
    }
    return W(c);
  }
  return;
}
function W(n) {
  return n.length > 200 ? j(n, 200).trim() + "…" : n;
}
var st = {
  customTitle: "customTitle",
  aiTitle: "aiTitle",
  lastPrompt: "lastPrompt",
  summary: "summaryHint",
  gitBranch: "gitBranch",
};
function k(n, e, t, r) {
  let s = r?.mtime ?? n?.mtime ?? 0,
    a =
      n !== void 0
        ? { sessionId: n.sessionId, mtime: s, data: { ...n.data } }
        : { sessionId: e.sessionId, mtime: s, data: {} },
    i = a.data;
  for (let u of t) {
    let l = at(u.timestamp);
    if (i.isSidechain === void 0) i.isSidechain = u.isSidechain === !0;
    if (i.createdAt === void 0 && l !== void 0) i.createdAt = l;
    if (i.cwd === void 0) {
      let c = u.cwd;
      if (typeof c === "string" && c) i.cwd = c;
    }
    ut(i, u);
    for (let [c, b] of Object.entries(st)) {
      let d = u[c];
      if (typeof d === "string") i[b] = d;
    }
    if (u.type === "tag") {
      let c = u.tag;
      if (typeof c === "string" && c) i.tag = c;
      else delete i.tag;
    }
    if (u.type === "relocated") {
      let c = u.relocatedCwd;
      if (typeof c === "string" && c) i.cwd = c;
    }
  }
  return a;
}
function at(n) {
  if (typeof n !== "string") return;
  let e = Date.parse(n);
  return Number.isNaN(e) ? void 0 : e;
}
function ut(n, e) {
  if (n.firstPromptLocked) return;
  let t = { commandFallback: n.commandFallback ?? "" },
    r = B(e, t);
  if (t.commandFallback && !n.commandFallback) n.commandFallback = t.commandFallback;
  if (r !== void 0) ((n.firstPrompt = r), (n.firstPromptLocked = !0));
}
var [y, m, E, G] = [
    "10000000-0000-4000-8000-000000000000",
    "20000000-0000-4000-8000-000000000000",
    "30000000-0000-4000-8000-000000000000",
    "40000000-0000-4000-8000-000000000000",
  ],
  o = { projectKey: "proj", sessionId: y },
  S = { ...o, sessionId: m },
  P = { ...o, sessionId: E },
  x = { ...o, projectKey: "other-proj" },
  p = { ...o, subpath: "subagents/agent-1" },
  w = { ...o, subpath: "subagents/agent-2" };
function $t(n, { test: e }) {
  (e("append then load returns same entries in same order", async () => {
    let t = await n();
    (await t.append(o, [
      { type: "x", uuid: m, n: 1, nested: { list: [1, 2] } },
      { type: "x", uuid: y, n: 2 },
    ]),
      f(await t.load(o), [
        { type: "x", uuid: m, n: 1, nested: { list: [1, 2] } },
        { type: "x", uuid: y, n: 2 },
      ]));
  }),
    e("load unknown key returns null", async () => {
      let t = await n();
      (h.equal(await t.load(P), null),
        await t.append(o, [{ type: "x", n: 1 }]),
        h.equal(await t.load({ ...o, subpath: "nope" }), null));
    }),
    e("multiple append calls preserve call order", async () => {
      let t = await n();
      (await t.append(o, [{ type: "x", uuid: G }]),
        await t.append(o, [
          { type: "x", uuid: y },
          { type: "x", uuid: E },
        ]),
        await t.append(o, [{ type: "x", uuid: m }]),
        f(await t.load(o), [
          { type: "x", uuid: G },
          { type: "x", uuid: y },
          { type: "x", uuid: E },
          { type: "x", uuid: m },
        ]));
    }),
    e("append([]) is a no-op", async () => {
      let t = await n();
      (await t.append(o, []),
        f((await t.load(o)) ?? [], []),
        await t.append(o, [{ type: "x", uuid: y }]),
        await t.append(o, []),
        f(await t.load(o), [{ type: "x", uuid: y }]));
    }),
    e("subpath keys are stored independently of main", async () => {
      let t = await n();
      (await t.append(o, [{ type: "x", uuid: E }]),
        await t.append(p, [{ type: "x", uuid: m }]),
        f(await t.load(o), [{ type: "x", uuid: E }]),
        f(await t.load(p), [{ type: "x", uuid: m }]));
    }),
    e("projectKey isolation", async () => {
      let t = await n();
      if (
        (await t.append(o, [{ type: "x", from: "A" }]),
        await t.append(x, [{ type: "x", from: "B" }]),
        f(await t.load(o), [{ type: "x", from: "A" }]),
        f(await t.load(x), [{ type: "x", from: "B" }]),
        t.listSessions)
      )
        for (let { projectKey: r } of [o, x]) h.equal((await t.listSessions(r)).length, 1);
    }),
    e("listSessions returns sessionIds for project", async () => {
      let t = await n();
      if (!t.listSessions) return;
      for (let u of [o, S, x]) await t.append(u, [{ type: "x" }]);
      let r = await t.listSessions(o.projectKey);
      f(r.map((u) => u.sessionId).sort(), [y, m]);
      for (let u of r) K(u.mtime);
      f(await t.listSessions("never-appended-project"), []);
      let s = Math.max(...r.map((u) => u.mtime)),
        a = Date.now() + 2000,
        i;
      do
        (await A(20),
          await t.append(o, [{ type: "x" }]),
          (i = (await t.listSessions(o.projectKey)).find((u) => u.sessionId === o.sessionId)?.mtime));
      while (i === s && Date.now() < a);
      h.ok(
        i !== void 0 && i > s,
        `appending to a session must raise its listSessions mtime, or the SDK resumes the wrong session, but it went from ${s} to ${i}`,
      );
    }),
    e("listSessions excludes subagent subpaths", async () => {
      let t = await n();
      if (!t.listSessions) return;
      (await t.append(o, [{ type: "x" }]),
        await t.append(p, [{ type: "x" }]),
        await t.append({ ...p, sessionId: m }, [{ type: "x" }]));
      let r = await t.listSessions(o.projectKey);
      f(
        r.map((s) => s.sessionId),
        [o.sessionId],
      );
    }),
    e("listSessionSummaries reflects incremental fold across appends", async () => {
      let t = await n();
      if (!t.listSessionSummaries) return;
      let r = [
          { type: "x", timestamp: "2024-01-01T00:00:00.000Z", customTitle: "first" },
          { type: "x", timestamp: "2024-01-01T00:00:01.000Z" },
        ],
        s = [{ type: "x", timestamp: "2024-01-01T00:00:02.000Z", customTitle: "second" }];
      (await t.append(o, r),
        await A(5),
        await t.append(o, s),
        await t.append(S, r),
        await t.append(x, r));
      let a = k(void 0, o, r),
        i = k(a, o, s),
        u = { [y]: i.data, [m]: a.data };
      if (
        (await C(t, u),
        await t.append(p, [{ type: "x", timestamp: "2024-01-01T00:00:09.000Z", customTitle: "sub" }]),
        await C(t, u),
        f(await t.listSessionSummaries("never-appended-project"), []),
        t.delete)
      )
        (await t.delete(o), await C(t, { [m]: a.data }));
    }),
    e("delete main then load returns null", async () => {
      let t = await n();
      if (!t.delete) return;
      (await t.delete(P),
        await t.append(o, [{ type: "x" }]),
        await t.delete(o),
        h.equal(await t.load(o), null));
    }),
    e("delete main cascades to subkeys", async () => {
      let t = await n();
      if (!t.delete) return;
      for (let r of [o, p, w, S, x]) await t.append(r, [{ type: "x" }]);
      await t.delete(o);
      for (let r of [o, p, w]) h.equal(await t.load(r), null);
      for (let r of [S, x]) f(await t.load(r), [{ type: "x" }]);
      if (t.listSubkeys) f(await t.listSubkeys(o), []);
      if (t.listSessions) {
        let r = await t.listSessions(o.projectKey);
        f(
          r.map((s) => s.sessionId),
          [m],
        );
      }
    }),
    e("delete with subpath removes only that subkey", async () => {
      let t = await n();
      if (!t.delete) return;
      for (let r of [o, p, w]) await t.append(r, [{ type: "x" }]);
      if (
        (await t.delete(p),
        h.equal(await t.load(p), null),
        f(await t.load(w), [{ type: "x" }]),
        f(await t.load(o), [{ type: "x" }]),
        t.listSubkeys)
      )
        f(await t.listSubkeys(o), [w.subpath]);
    }),
    e("listSubkeys returns subpaths", async () => {
      let t = await n();
      if (!t.listSubkeys) return;
      for (let s of [o, p, w]) await t.append(s, [{ type: "x" }]);
      await t.append({ ...S, subpath: "subagents/agent-x" }, [{ type: "x" }]);
      let r = await t.listSubkeys(o);
      f([...r].sort(), [p.subpath, w.subpath]);
    }),
    e("listSubkeys excludes main transcript", async () => {
      let t = await n();
      if (!t.listSubkeys) return;
      (await t.append(o, [{ type: "x" }]), f(await t.listSubkeys(o), []), f(await t.listSubkeys(P), []));
    }));
}
async function C(n, e) {
  let t = (await n.listSessionSummaries?.(o.projectKey)) ?? [];
  f(t.map((s) => s.sessionId).sort(), Object.keys(e).sort());
  let r = (await n.listSessions?.(o.projectKey)) ?? [];
  for (let { sessionId: s, mtime: a, data: i } of t) {
    (f(i, e[s]), K(a));
    for (let u of r)
      h.ok(
        u.sessionId !== s || a >= u.mtime,
        `summary mtime ${a} is older than listSessions mtime ${u.mtime}, so the SDK would ignore the summary as stale. Stamp both from one clock on every append.`,
      );
  }
}
function f(n, e) {
  h.equal(_(n), _(e));
}
function K(n) {
  h.ok(
    Number.isFinite(n) && Number(n) > 1000000000000,
    `mtime must be a number of milliseconds since 1970, got the ${typeof n} ${String(n)}`,
  );
}
export { $t as runSessionStoreConformance };
