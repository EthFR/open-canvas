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
import {
  qo,
  Oe,
  Qo,
  A,
  C,
  _,
  Y,
  i,
  M,
  L,
  T,
  h,
  E,
  ar,
  ds,
  S,
  dr,
  e,
  s,
  b,
  re,
  a,
  J,
  t,
  ye,
  z,
} from "./core-8et0tpj6.mjs";
import "./core-58bhf36n.mjs";
import { ko, Lt, gt, vo } from "./core-77wh0s0b.mjs";
import { br, Eo } from "./core-0ra482sy.mjs";
import "./core-ayx7fzcv.mjs";
import "./core-71mfk7xy.mjs";
import { qt } from "./core-2wdkmekj.mjs";
import "./core-36rc1j63.mjs";
import { Ze } from "./core-wnzg7nkg.mjs";
import { open as on, stat as rn } from "fs/promises";
import { basename as ge, dirname as ct, join as j, sep as dt } from "path";
A();
var He = "msg_";
L();
function Ke() {
  if (typeof setImmediate === "function") return new Promise((n) => setImmediate(n));
  if (typeof MessageChannel === "function")
    return new Promise((n) => {
      let o = new MessageChannel();
      ((o.port1.onmessage = () => {
        (o.port1.close(), n());
      }),
        o.port2.postMessage(null));
    });
  return M(0);
}
var Ot = 200;
function qe(n = {}) {
  let o = n.yieldBudgetMs ?? Ot,
    u = n.maxConcurrent,
    f = performance.now();
  async function l() {
    if (performance.now() - f <= o) return;
    (await Ke(), (f = performance.now()));
  }
  let m = 0,
    c = [],
    p = 0;
  function d() {
    if (u === void 0 || m < u) return (m++, Promise.resolve());
    return new Promise((r) => {
      c.push(() => {
        (m++, r());
      });
    });
  }
  function g() {
    if ((m--, p >= c.length)) return;
    let r = c[p];
    if ((p++, p === c.length)) ((c.length = 0), (p = 0));
    r();
  }
  async function k(r) {
    await d();
    let y;
    try {
      y = await r();
    } finally {
      g();
    }
    return (await l(), y);
  }
  return { maybeYield: l, runBounded: k };
}
A();
var Nt = new Set(["user", "assistant", "attachment", "system"]);
function Ve(n) {
  return e(n) && typeof n.type === "string" && Nt.has(n.type);
}
i();
import * as me from "buffer";
import { randomUUID as Ft } from "crypto";
import { StringDecoder as jt } from "string_decoder";
var $t = 65536,
  Wt = 16777216,
  Yt = 16384,
  Me = 1024,
  Ht = ["data", "base64"].map(tt),
  Kt = ["content", "text", "thinking", "signature", "stdout", "stderr", "originalFile"].map(tt),
  De = Buffer.from('":"'),
  Vt = new Uint8Array(256).map((n, o) => Number('"\\bfnrt'.includes(String.fromCharCode(o)))),
  Gt = new Set(
    Array.from({ length: 32 }, (n, o) => o)
      .filter(
        (n) =>
          !`\b\f
\r	`.includes(String.fromCharCode(n)),
      )
      .map((n) => Buffer.from(n.toString(16).padStart(2, "0")).readUInt16BE()),
  ),
  Ge = 10,
  Ie = 34,
  Ae = 92,
  Xt = 117,
  Xe = 48,
  zt = `stand-in:${Ft()}:`;
async function* Je(n, { start: o, end: u }, f = Math.min($t, u - o), l = 1 / 0) {
  if (o >= u) return;
  let m = Buffer.allocUnsafe(2 * f),
    c = 0,
    p = o;
  while (p < u) {
    if (c + f > m.length) {
      let y = Buffer.allocUnsafe(2 * m.length);
      (m.copy(y, 0, 0, c), (m = y));
    }
    let { bytesRead: d } = await n.read(m, c, Math.min(f, u - p), p);
    if (d === 0) break;
    p += d;
    let g = m.subarray(0, c + d),
      k = [],
      r = 0;
    for (let y = g.indexOf(Ge, c); y !== -1; y = g.indexOf(Ge, r))
      (k.push(g.subarray(r, y)), (r = y + 1));
    if ((yield k, (c = g.length - r), c > l)) c = 0;
    if (m.length > Wt && c <= f) ((m = Buffer.allocUnsafe(2 * f)), g.copy(m, 0, r));
    else if (r > 0) m.copyWithin(0, r, g.length);
  }
  if (c > 0) yield [m.subarray(0, c)];
}
function et(n) {
  let o = [],
    u = !1,
    f = n.length < Me ? -1 : n.indexOf(De);
  while (f !== -1) {
    let p = f + De.length,
      d = n.indexOf(Ie, p),
      g = -1;
    if (d - p >= Me || n[d - 1] === Ae) {
      let k = ze(n, p, Ht);
      if (k || ze(n, p, Kt)) {
        let y = o.at(-1),
          D = y ? p + y.end - y.start : -1;
        g = y && D < n.length && n[D] === Ie && n.compare(n, y.start, y.end, p, D) === 0 ? D : Zt(n, p);
      }
      let r = n.subarray(p, Math.max(p, g));
      if (r.length >= (k ? Yt : Me) && me.isUtf8(r))
        (o.push({ start: p, end: g }), (u ||= k && me.isAscii?.(r) === !0 && !r.includes(Ae)));
    }
    f = n.indexOf(De, Math.max(p, g));
  }
  if (o.length === 0) return { text: Qe(n), standIns: void 0, hasPicture: u };
  let l = new Map(),
    m = [],
    c = 0;
  for (let { start: p, end: d } of o) {
    let g = `${zt}${l.size}`;
    (l.set(g, n.subarray(p, d)), m.push(n.subarray(c, p), Buffer.from(g)), (c = d));
  }
  return (m.push(n.subarray(c)), { text: Qe(Buffer.concat(m)), standIns: l, hasPicture: u });
}
function Zt(n, o) {
  let u = -n.byteOffset & 3,
    f = new Int32Array(n.buffer, n.byteOffset + u, (n.length - u) >>> 2),
    l = new Uint8Array(n.buffer, n.byteOffset, n.length),
    m = f.length,
    c = o;
  while (c < l.length) {
    let p = (c - u) >>> 2,
      d = 0;
    if (p < m) {
      d = we(f[p]) & (-1 << (((c - u) & 3) * 8));
      while (d === 0 && p + 2 < m) {
        d = we(f[p + 1]);
        let k = we(f[p + 2]);
        if ((d | k) === 0) p += 2;
        else if (d !== 0) p += 1;
        else ((p += 2), (d = k));
      }
    }
    if (d !== 0) c = u + p * 4 + ((31 - Math.clz32(d & -d)) >>> 3);
    else if (p < m) c = u + (p + 1) * 4;
    if (c >= l.length) return -1;
    let g = J(l, c);
    if (g === Ie) return c;
    if (g < 32) return -1;
    if (g !== Ae) c++;
    else if (c + 1 < l.length && Vt[l[c + 1]] === 1) c += 2;
    else if (
      c + 6 <= l.length &&
      l[c + 1] === Xt &&
      l[c + 2] === Xe &&
      l[c + 3] === Xe &&
      Gt.has((l[c + 4] << 8) | l[c + 5])
    )
      c += 6;
    else return -1;
  }
  return -1;
}
function we(n) {
  return (
    ((((n - 538976288) | ((n ^ 572662306) - 16843009) | ((n ^ 1549556828) - 16843009)) & ~n) >>> 7) &
    16843009
  );
}
function tt(n) {
  return Buffer.from(`"${n}":"`);
}
function ze(n, o, u) {
  for (let f of u) {
    let l = 0;
    while (l < f.length && o >= f.length && n[o - f.length + l] === f[l]) l++;
    if (l === f.length) return !0;
  }
  return !1;
}
function Qe(n) {
  let o = new jt("utf8");
  return o.write(n) + o.end();
}
function _e(n, o = []) {
  if (!Array.isArray(o)) return n;
  let u = (f, l) => (f ?? 0) + (typeof l === "number" ? l : 0);
  return o.reduce(
    (f, l) => ({
      ...f,
      input_tokens: u(f.input_tokens, l?.usage?.input_tokens),
      output_tokens: u(f.output_tokens, l?.usage?.output_tokens),
      cache_read_input_tokens: u(f.cache_read_input_tokens, l?.usage?.cache_read_input_tokens),
      cache_creation_input_tokens: u(
        f.cache_creation_input_tokens,
        l?.usage?.cache_creation_input_tokens,
      ),
    }),
    n,
  );
}
import { join as Qt } from "path";
h();
i();
var X = 5,
  Jt = 1,
  Ee = 6,
  en = "stats-cache.json";
function ot() {
  return Qt(T(), en);
}
function G() {
  return {
    version: X,
    lastComputedDate: null,
    countedBefore: null,
    dailyActivity: [],
    dailyModelTokens: [],
    dailyModelTokensVersion: Ee,
    modelUsage: {},
    totalSessions: 0,
    totalMessages: 0,
    longestSession: null,
    firstSessionDate: null,
    hourCounts: {},
  };
}
function tn(n) {
  if (typeof n.version !== "number" || n.version < Jt || n.version > X) return null;
  if (
    !Array.isArray(n.dailyActivity) ||
    !Array.isArray(n.dailyModelTokens) ||
    typeof n.totalSessions !== "number" ||
    typeof n.totalMessages !== "number"
  )
    return null;
  return {
    version: X,
    lastComputedDate: n.lastComputedDate ?? null,
    countedBefore: n.countedBefore ?? null,
    dailyActivity: n.dailyActivity,
    dailyModelTokens: n.dailyModelTokens,
    dailyModelTokensVersion: n.dailyModelTokensVersion,
    modelUsage: n.modelUsage ?? {},
    totalSessions: n.totalSessions,
    totalMessages: n.totalMessages,
    longestSession: n.longestSession ?? null,
    firstSessionDate: n.firstSessionDate ?? null,
    hourCounts: n.hourCounts ?? {},
  };
}
async function rt(n, { saveMigrated: o = !0 } = {}) {
  try {
    let u;
    if (n !== void 0) {
      let l = await n.read([z.state("stats-cache")]);
      if (!l.ok) return (t(`Failed to load stats cache: ${dr(l.error)}`), G());
      if (!l.value.items[0].found) return (t("Failed to load stats cache: not found"), G());
      u = Buffer.from(l.value.items[0].value).toString("utf8");
    } else {
      if (S()) return G();
      u = await qt().read(ot());
    }
    let f = b(u);
    if (f.version !== X) {
      let l = tn(f);
      if (!l)
        return (
          t(`Stats cache version ${f.version} not migratable (expected ${X}), returning empty cache`),
          G()
        );
      t(`Migrated stats cache from v${f.version} to v${X}`);
      let m = st(l);
      if (o) await at(m, n);
      return m;
    }
    if (
      !Array.isArray(f.dailyActivity) ||
      !Array.isArray(f.dailyModelTokens) ||
      typeof f.totalSessions !== "number" ||
      typeof f.totalMessages !== "number"
    )
      return (t("Stats cache has invalid structure, returning empty cache"), G());
    return st(f);
  } catch (u) {
    return (t(`Failed to load stats cache: ${C(u)}`), G());
  }
}
async function at(n, o) {
  try {
    let u = s({ ...n, shotDistribution: {} }, null, 2);
    if (o !== void 0) {
      let l = await o.write(z.state("stats-cache"), u, { mode: 384, publishDiscipline: "atomic" });
      if (!l.ok) {
        t(`Failed to save stats cache: ${dr(l.error)}`, { level: "error" });
        return;
      }
      t(`Stats cache saved successfully (lastComputedDate: ${n.lastComputedDate})`);
      return;
    }
    if (S()) return;
    let f = T();
    (await qt().mkdir(f),
      await qt().atomicWrite(ot(), u, 384),
      t(`Stats cache saved successfully (lastComputedDate: ${n.lastComputedDate})`));
  } catch (u) {
    t(`Failed to save stats cache: ${C(u)}`, { level: "error" });
  }
}
function it(n, o, u) {
  let f = new Map();
  for (let r of n.dailyActivity) f.set(r.date, { ...r });
  for (let r of o.dailyActivity) {
    let y = f.get(r.date);
    if (y)
      ((y.messageCount += r.messageCount),
        (y.sessionCount += r.sessionCount),
        (y.toolCallCount += r.toolCallCount));
    else f.set(r.date, { ...r });
  }
  let l = new Map();
  for (let r of n.dailyModelTokens) l.set(r.date, { ...r.tokensByModel });
  for (let r of o.dailyModelTokens) {
    let y = l.get(r.date);
    if (y) for (let [D, I] of Object.entries(r.tokensByModel)) y[D] = (y[D] || 0) + I;
    else l.set(r.date, { ...r.tokensByModel });
  }
  let m = { ...n.modelUsage };
  for (let [r, y] of Object.entries(o.modelUsage))
    if (m[r])
      m[r] = {
        inputTokens: m[r].inputTokens + y.inputTokens,
        outputTokens: m[r].outputTokens + y.outputTokens,
        cacheReadInputTokens: m[r].cacheReadInputTokens + y.cacheReadInputTokens,
        cacheCreationInputTokens: m[r].cacheCreationInputTokens + y.cacheCreationInputTokens,
        webSearchRequests: m[r].webSearchRequests + y.webSearchRequests,
        costUSD: m[r].costUSD + y.costUSD,
        contextWindow: Math.max(m[r].contextWindow, y.contextWindow),
        maxOutputTokens: Math.max(m[r].maxOutputTokens, y.maxOutputTokens),
      };
    else m[r] = { ...y };
  let c = { ...n.hourCounts };
  for (let [r, y] of Object.entries(o.hourCounts)) {
    let D = parseInt(r, 10);
    c[D] = (c[D] || 0) + y;
  }
  let p = n.totalSessions + o.sessionStats.length,
    d = n.totalMessages + o.totalMessages,
    g = n.longestSession;
  for (let r of o.sessionStats) if (!g || r.duration > g.duration) g = r;
  let k = n.firstSessionDate;
  for (let r of o.sessionStats) if (!k || r.timestamp < k) k = r.timestamp;
  return {
    version: X,
    lastComputedDate: u,
    countedBefore: ut(u).toISOString(),
    dailyActivity: Array.from(f.values()).sort((r, y) => r.date.localeCompare(y.date)),
    dailyModelTokens: Array.from(l.entries())
      .map(([r, y]) => ({ date: r, tokensByModel: y }))
      .sort((r, y) => r.date.localeCompare(y.date)),
    dailyModelTokensVersion: n.dailyModelTokensVersion,
    modelUsage: m,
    totalSessions: p,
    totalMessages: d,
    longestSession: g,
    firstSessionDate: k,
    hourCounts: c,
  };
}
function ve(n) {
  let u = n.toISOString().split("T")[0];
  if (!u) throw Error("Invalid ISO date string");
  return u;
}
function Q(n) {
  let o = String(n.getFullYear()).padStart(4, "0"),
    u = String(n.getMonth() + 1).padStart(2, "0"),
    f = String(n.getDate()).padStart(2, "0");
  return `${o}-${u}-${f}`;
}
function Be() {
  return Q(new Date());
}
function ut(n) {
  let [o = NaN, u = NaN, f = NaN] = n.split("-").map(Number);
  return new Date(o, u - 1, f + 1);
}
function lt(n) {
  if (n.lastComputedDate === null) return null;
  if (n.countedBefore !== null) return new Date(n.countedBefore);
  let o = new Date(`${n.lastComputedDate}T00:00:00.000Z`);
  return (o.setUTCDate(o.getUTCDate() + 1), o);
}
function w(n) {
  return typeof n === "number" && Number.isFinite(n) ? n : void 0;
}
function ae(n) {
  return typeof n === "object" && n !== null && !Array.isArray(n);
}
function pe(n) {
  return n in Object.prototype;
}
var nn = /^\d{4}-\d{2}-\d{2}/,
  sn = /^\d{4}-\d{2}-\d{2}$/;
function Re(n) {
  if (typeof n !== "string" || !sn.test(n)) return null;
  let o = new Date(n);
  return Number.isFinite(o.getTime()) && o.toISOString().startsWith(n) ? n : null;
}
function nt(n) {
  return typeof n === "string" && nn.test(n) && Number.isFinite(Date.parse(n)) ? n : null;
}
var Pe = 3600000;
function st(n) {
  let o = {};
  for (let [d, g] of Object.entries(ae(n.modelUsage) ? n.modelUsage : {})) {
    if (pe(d)) continue;
    let k = ae(g) ? g : void 0;
    o[d] = {
      ...k,
      inputTokens: w(k?.inputTokens) ?? 0,
      outputTokens: w(k?.outputTokens) ?? 0,
      cacheReadInputTokens: w(k?.cacheReadInputTokens) ?? 0,
      cacheCreationInputTokens: w(k?.cacheCreationInputTokens) ?? 0,
      webSearchRequests: w(k?.webSearchRequests) ?? 0,
      costUSD: w(k?.costUSD) ?? 0,
      contextWindow: w(k?.contextWindow) ?? 0,
      maxOutputTokens: w(k?.maxOutputTokens) ?? 0,
    };
  }
  let u = {};
  for (let [d, g] of Object.entries(ae(n.hourCounts) ? n.hourCounts : {})) {
    let k = parseInt(d, 10);
    if (Number.isNaN(k)) continue;
    u[k] = w(g) ?? 0;
  }
  let f = [];
  for (let d of n.dailyModelTokens) {
    let g = Re(d?.date);
    if (g === null) continue;
    let k = {};
    for (let [r, y] of Object.entries(ae(d.tokensByModel) ? d.tokensByModel : {})) {
      if (pe(r)) continue;
      k[r] = w(y) ?? 0;
    }
    f.push({ date: g, tokensByModel: k });
  }
  let l = [];
  for (let d of n.dailyActivity) {
    let g = Re(d?.date);
    if (g === null) continue;
    l.push({
      date: g,
      messageCount: w(d.messageCount) ?? 0,
      sessionCount: w(d.sessionCount) ?? 0,
      toolCallCount: w(d.toolCallCount) ?? 0,
    });
  }
  let m = ae(n.longestSession)
      ? {
          sessionId: typeof n.longestSession.sessionId === "string" ? n.longestSession.sessionId : "",
          timestamp: nt(n.longestSession.timestamp) ?? "",
          duration: w(n.longestSession.duration) ?? 0,
          messageCount: w(n.longestSession.messageCount) ?? 0,
        }
      : null,
    c = Re(n.lastComputedDate),
    p = null;
  if (c !== null && typeof n.countedBefore === "string") {
    let d = Date.parse(n.countedBefore),
      g = Date.parse(`${c}T00:00:00.000Z`) + 24 * Pe;
    if (d >= g - 14 * Pe && d <= g + 12 * Pe) p = new Date(d).toISOString();
  }
  if (c === null) {
    for (let d of [l, f]) for (let g of d) if (c === null || c < g.date) c = g.date;
  }
  if (c === null)
    return (
      t(
        `Stats cache has no usable date (lastComputedDate: ${String(n.lastComputedDate)}); resetting aggregates for a full rescan`,
      ),
      { ...G(), version: n.version, dailyModelTokensVersion: w(n.dailyModelTokensVersion) }
    );
  return {
    version: n.version,
    lastComputedDate: c,
    countedBefore: p,
    firstSessionDate: nt(n.firstSessionDate),
    dailyModelTokensVersion: w(n.dailyModelTokensVersion),
    dailyModelTokens: f,
    dailyActivity: l,
    modelUsage: o,
    hourCounts: u,
    totalSessions: w(n.totalSessions) ?? 0,
    totalMessages: w(n.totalMessages) ?? 0,
    longestSession: m,
  };
}
function bt(n) {
  return (
    (n.inputTokens || 0) +
    (n.outputTokens || 0) +
    (n.cacheReadInputTokens || 0) +
    (n.cacheCreationInputTokens || 0)
  );
}
var xe = ["inputTokens", "outputTokens", "cacheReadInputTokens", "cacheCreationInputTokens"],
  ft = 500000,
  an = /^(?:workflow-)?agent-[A-Za-z0-9_-]+\.jsonl$/,
  mt = `${He}cut_`,
  pt = 1048576,
  un = 1073741824,
  ln = 67108864,
  cn = 20;
async function dn(n, o = {}, u, f) {
  let {
      from: l,
      before: m,
      withPerRowSums: c,
      countForkCopies: p = !l,
      entrypoint: d,
      excludeInternal: g,
    } = o,
    k = a(),
    r = new Map(),
    y = new Map(),
    D = [],
    I = new Map(),
    x = 0,
    q = !1,
    W = {},
    O = { byId: new Map(), capLogged: !1 },
    R = new Map(),
    N = { byUtcDay: new Map(), byLocalDay: new Map(), byEitherDay: new Map(), byBothDay: new Map() },
    { maybeYield: Ne } = qe({ yieldBudgetMs: cn }),
    Rt = (v) => {
      if (
        !Ve(v) ||
        typeof v.timestamp !== "string" ||
        isNaN(Date.parse(v.timestamp)) ||
        v.version === ds ||
        (d !== void 0 && v.entrypoint !== d)
      )
        return;
      if (g && v.userType === "ant") {
        q = !0;
        return;
      }
      return kn(v);
    },
    Fe = 4;
  for (let v = 0; v < n.length; v += Fe) {
    let ee = n.slice(v, v + Fe),
      le = await Promise.all(
        ee.map(async (B) => {
          try {
            let H = l?.getTime() ?? -1 / 0,
              te = E() && u !== void 0 ? f?.get(B) : void 0;
            if (te !== void 0 && te < H) return { sessionFile: B, messages: [] };
            let Se = await k.stat(B);
            if (te === void 0 && Se.mtimeMs < H) return { sessionFile: B, messages: [] };
            return { sessionFile: B, messages: await It(B, Se, Rt, Ne) };
          } catch (H) {
            return (t(`Failed to read session file ${B}: ${C(H)}`), { sessionFile: B, messages: [] });
          }
        }),
      );
    for (let { sessionFile: B, messages: H } of le) {
      let te = ge(B, ".jsonl");
      if (H.length === 0) continue;
      let ne = B.includes(`${dt}subagents${dt}`) || (vo(ge(ct(B))) && an.test(ge(B))),
        Pt = c && (!ne || ge(ct(B)) === "subagents"),
        se = ne ? H : H.filter((P) => !P.isSidechain);
      if (se[0] === void 0) continue;
      let je = se[0],
        Et = se.at(-1),
        oe = new Date(je.timestamp),
        vt = new Date(Et.timestamp),
        ke = Q(oe);
      if (m && oe >= m) continue;
      let Bt = !l || oe >= l;
      if (!ne && Bt) {
        let P = vt.getTime() - oe.getTime();
        D.push({ sessionId: te, duration: P, messageCount: se.length, timestamp: je.timestamp });
        let F = r.get(ke);
        if (!F) ((F = { date: ke, messageCount: 0, sessionCount: 0, toolCallCount: 0 }), r.set(ke, F));
        F.sessionCount++;
        let U = oe.getHours();
        I.set(U, (I.get(U) || 0) + 1);
      }
      for (let P of se) {
        await Ne();
        let F = new Date(P.timestamp);
        if (m && F >= m) continue;
        if (l && F < l) {
          if (P.reply) {
            let V = ht(P);
            if (V !== void 0 && Tt(P.reply.model))
              Ct(O, V, ue(_e(P.reply.usage, P.reply.pausedResponses)));
          }
          continue;
        }
        let U = Q(F),
          Z = r.get(U);
        if (!Z && !ne)
          ((Z = { date: U, messageCount: 0, sessionCount: 0, toolCallCount: 0 }), r.set(U, Z));
        if (ne) R.set(U, (R.get(U) ?? 0) + P.toolCalls);
        else if ((x++, Z)) (Z.messageCount++, (Z.toolCallCount += P.toolCalls));
        if (P.reply) {
          let { model: V } = P.reply;
          if (!Tt(V)) continue;
          let ce = ht(P),
            Le = P.reply.usage,
            he = _e(Le, P.reply.pausedResponses);
          if (Pt) {
            let de = ce !== void 0 && O.byId.has(ce) ? Le : he,
              Ce = ue(de),
              K = ve(F),
              be = [
                [N.byUtcDay, K],
                [N.byLocalDay, U],
                [N.byEitherDay, K],
              ];
            if (U === K) be.push([N.byBothDay, U]);
            else be.push([N.byEitherDay, U]);
            for (let [$e, We] of be) {
              let fe = $e.get(We);
              if (!fe) ((fe = {}), $e.set(We, fe));
              let xt = (fe[V] ??= {
                inputTokens: 0,
                outputTokens: 0,
                cacheReadInputTokens: 0,
                cacheCreationInputTokens: 0,
              });
              for (let Ye of xe) xt[Ye] += Ce[Ye];
            }
          }
          if ((P.isUnmetered && At(P) === void 0) || (!p && P.forkedFrom !== void 0)) continue;
          let Te = ce === void 0 ? ue(he) : Ct(O, ce, ue(he)),
            Ut = (W[V] ??= {
              inputTokens: 0,
              outputTokens: 0,
              cacheReadInputTokens: 0,
              cacheCreationInputTokens: 0,
              webSearchRequests: 0,
              costUSD: 0,
              contextWindow: 0,
              maxOutputTokens: 0,
            });
          if (bt(Te) > 0) {
            let de = y.get(U) ?? {};
            y.set(U, de);
            let Ce = (de[V] ??= ue({}));
            for (let K of xe) ((Ut[K] += Te[K]), (Ce[K] += Te[K]));
          }
        }
      }
    }
  }
  for (let [v, ee] of R) {
    let le = r.get(v);
    if (le) le.toolCallCount += ee;
  }
  return {
    dailyActivity: Array.from(r.values()).sort((v, ee) => v.date.localeCompare(ee.date)),
    dailyModelTokens: Sn(y),
    usageByDay: y,
    modelUsage: W,
    sessionStats: D,
    hourCounts: Object.fromEntries(I),
    totalMessages: x,
    skippedInternal: q,
    ...(c && { perRowSums: N }),
  };
}
async function fn(n) {
  let o = Eo();
  if (E() && n !== void 0) return mn(n, o);
  let u = a(),
    f;
  try {
    f = await u.readdir(o);
  } catch (c) {
    if (_(c)) return { files: [] };
    throw c;
  }
  let l = f.filter((c) => c.isDirectory()).map((c) => j(o, c.name));
  return {
    files: (
      await Promise.all(
        l.map(async (c) => {
          try {
            let p = await u.readdir(c),
              d = p
                .filter((r) => r.isFile() && r.name.endsWith(".jsonl") && !_t(r.name.slice(0, -6)))
                .map((r) => j(c, r.name)),
              g = p.filter((r) => r.isDirectory()),
              k = await Promise.all(g.map((r) => wt(u, j(c, r.name, "subagents"))));
            return [...d, ...k.flat()];
          } catch (p) {
            return (t(`Failed to read project directory ${c}: ${C(p)}`), []);
          }
        }),
      )
    ).flat(),
  };
}
async function mn(n, o) {
  let u = new Map(),
    f = new Set(),
    l = (k) => {
      if (ye(k)) return !0;
      if (!f.has(k))
        (f.add(k), t(`stats: skipped listed transcript name ${s(k)}: not a single path segment`));
      return !1;
    },
    m = (k, r, y) =>
      Lt((D) => n.listEntries(k, { skipScopeStats: !0, ...(D !== void 0 && { cursor: D }) }), r, {
        ...(y !== void 0 && { budget: y }),
      }),
    c = new Set(),
    p = await m({ namespace: "transcript" }, (k) => {
      for (let r of k) {
        let y = gt(r, l);
        if (y !== void 0) c.add(y);
      }
    });
  if (p.status === "error") throw Error("stats: transcript project listing failed");
  if (p.status === "capped") throw Error("stats: transcript project listing unfinished at the page cap");
  let d = { pagesLeft: ko + c.size };
  return {
    files: (
      await Promise.all(
        [...c].map(async (k) => {
          let r = j(o, k),
            y = [],
            D = new Set(),
            I = new Set(),
            x = await m(
              { namespace: "transcript", projectKey: k },
              (O) => {
                for (let R of O)
                  if (
                    R.kind === "key" &&
                    R.key.namespace === "transcript" &&
                    R.key.agentId === void 0 &&
                    R.key.journal !== !0 &&
                    !D.has(R.key.sessionId) &&
                    l(R.key.sessionId) &&
                    !_t(R.key.sessionId)
                  ) {
                    D.add(R.key.sessionId);
                    let N = j(r, `${R.key.sessionId}.jsonl`);
                    if ((y.push(N), R.mtimeMs !== void 0)) u.set(N, R.mtimeMs);
                  } else if (
                    R.kind === "scope" &&
                    R.scope.namespace === "transcript" &&
                    R.scope.sessionId !== void 0 &&
                    l(R.scope.sessionId)
                  )
                    I.add(R.scope.sessionId);
              },
              d,
            );
          if (x.status === "error")
            return (t(`Failed to read project directory ${r}: storage listing failed`), []);
          if (x.status === "capped")
            t(
              `stats: transcript listing of ${r} cut short at the page cap or budget; keeping what was listed`,
            );
          let q = a(),
            W = await Promise.all([...I].map((O) => wt(q, j(r, O, "subagents"))));
          return [...y, ...W.flat()];
        }),
      )
    ).flat(),
    mtimeMsByFile: u,
  };
}
function pn(n, o) {
  let {
      dailyActivity: u,
      dailyModelTokens: f,
      modelUsage: l,
      totalSessions: m,
      totalMessages: c,
      longestSession: p,
    } = it(n, o, Be()),
    d = new Map();
  for (let [r, y] of Object.entries(n.hourCounts)) d.set(parseInt(r, 10), y);
  for (let [r, y] of Object.entries(o.hourCounts)) {
    let D = parseInt(r, 10);
    d.set(D, (d.get(D) || 0) + y);
  }
  let g = u.length > 0 ? u.reduce((r, y) => (y.messageCount > r.messageCount ? y : r)).date : null,
    k = d.size > 0 ? Array.from(d.entries()).reduce((r, [y, D]) => (D > r[1] ? [y, D] : r))[0] : null;
  return {
    totalSessions: m,
    totalMessages: c,
    totalDays: Mt(u),
    activeDays: u.length,
    streaks: Dt(u),
    dailyActivity: u,
    dailyModelTokens: f,
    longestSession: p,
    modelUsage: l,
    peakActivityDay: g,
    peakActivityHour: k,
  };
}
var yt = 182,
  yn = 30;
async function ys({ recent: n = !1, ...o } = {}) {
  let { files: u } = await fn(),
    f = ie(-1),
    l = o.entrypoint === void 0 ? await rt(void 0, { saveMigrated: !1 }) : null,
    m = l?.dailyModelTokensVersion === Ee ? lt(l) : null,
    c = (I) => dn(u, { from: I < f ? I : ie(0), before: f, countForkCopies: !m, ...o }),
    p = m ?? ie(yt),
    d = await c(p);
  if (m && d.skippedInternal) ((m = null), (p = ie(yt)), (d = await c(p)));
  let g = l && m ? pn(l, d) : gn(d);
  if (!n) return g;
  let k = ie(yn - 1);
  if (p > k) d = await c(k);
  let r = Q(k),
    y = new Map();
  for (let [I, x] of d.usageByDay) y.set(I, { date: I, usageByModel: x });
  let { longestSession: D } = g;
  for (let I of d.sessionStats) {
    let { timestamp: x, duration: q } = I,
      W = Q(new Date(x)),
      O = y.get(W) ?? { date: W, usageByModel: {} };
    if (((O.longestSessionMs = Math.max(O.longestSessionMs ?? 0, q)), y.set(W, O), !D || q > D.duration))
      D = I;
  }
  return {
    ...g,
    longestSession: D,
    recent: {
      fromDate: r,
      days: Array.from(y.values())
        .filter((I) => I.date >= r)
        .sort((I, x) => I.date.localeCompare(x.date)),
    },
  };
}
function ie(n) {
  let o = new Date();
  return (o.setDate(o.getDate() - n), o.setHours(0, 0, 0, 0), o);
}
function gn(n) {
  let o = n.dailyActivity.slice().sort((d, g) => d.date.localeCompare(g.date)),
    u = n.dailyModelTokens.slice().sort((d, g) => d.date.localeCompare(g.date)),
    f = Dt(o),
    l = null;
  for (let d of n.sessionStats) if (!l || d.duration > l.duration) l = d;
  let m = o.length > 0 ? o.reduce((d, g) => (g.messageCount > d.messageCount ? g : d)).date : null,
    c = Object.entries(n.hourCounts),
    p =
      c.length > 0
        ? parseInt(c.reduce((d, [g, k]) => (k > parseInt(d[1].toString()) ? [g, k] : d))[0], 10)
        : null;
  return {
    totalSessions: n.sessionStats.length,
    totalMessages: n.totalMessages,
    totalDays: Mt(o),
    activeDays: n.dailyActivity.length,
    streaks: f,
    dailyActivity: o,
    dailyModelTokens: u,
    longestSession: l,
    modelUsage: n.modelUsage,
    peakActivityDay: m,
    peakActivityHour: p,
  };
}
function Sn(n) {
  return Array.from(n, ([o, u]) => ({ date: o, tokensByModel: Ze(u, bt) })).sort((o, u) =>
    o.date.localeCompare(u.date),
  );
}
function Mt(n) {
  let o = n[0],
    u = n.at(-1);
  if (!o || !u) return 0;
  let f = 86400000;
  return (Date.parse(u.date) - Date.parse(o.date)) / f + 1;
}
function St(n, o) {
  let u = new Date(n);
  return (u.setUTCDate(u.getUTCDate() + o), ve(u));
}
function Dt(n) {
  if (n.length === 0) return { currentStreak: 0, longestStreak: 0 };
  let o = new Set(n.map((p) => p.date)),
    u = Be(),
    f = o.has(u) ? u : St(u, -1),
    l = 0;
  while (o.has(f)) (l++, (f = St(f, -1)));
  let m = 0,
    c = Array.from(o).sort();
  if (c.length > 0) {
    let p = 1;
    for (let [d, g] of Qo(c, 1)) {
      let k = new Date(c[d - 1]),
        r = new Date(g);
      if (Math.round((r.getTime() - k.getTime()) / 86400000) === 1) p++;
      else {
        if (p > m) m = p;
        p = 1;
      }
    }
    if (p > m) m = p;
  }
  return { currentStreak: l, longestStreak: m };
}
async function wt(n, o) {
  let u = await Ue(n, o),
    f = kt(o, u);
  if (!u.some((p) => p.isDirectory() && p.name === br)) return f;
  let l = j(o, br),
    m = await Ue(n, l),
    c = await Promise.all(
      m
        .filter((p) => p.isDirectory())
        .map(async (p) => {
          let d = j(l, p.name);
          return kt(d, await Ue(n, d));
        }),
    );
  return [...f, ...c.flat()];
}
async function Ue(n, o) {
  try {
    return await n.readdir(o);
  } catch (u) {
    if (!Y(u))
      t(
        `stats: cannot list ${o}, so any agent transcripts in it are left out of the token totals: ${C(u)}`,
      );
    return [];
  }
}
function kt(n, o) {
  return o
    .filter((u) => u.isFile() && u.name.startsWith("agent-") && u.name.endsWith(".jsonl") && !qo(u.name))
    .map((u) => j(n, u.name));
}
function ue(n) {
  return {
    inputTokens: w(n.input_tokens) ?? 0,
    outputTokens: w(n.output_tokens) ?? 0,
    cacheReadInputTokens: w(n.cache_read_input_tokens) ?? 0,
    cacheCreationInputTokens: w(n.cache_creation_input_tokens) ?? 0,
  };
}
async function It(n, { size: o, ino: u }, f, l, m = !0) {
  let c = [],
    p = {
      async read(d, g, k, r) {
        let y = await on(n, "r");
        try {
          return await y.read(d, g, k, r);
        } finally {
          await y.close();
        }
      },
    };
  for await (let d of Je(p, { start: Math.max(0, o - un), end: o }, Math.min(pt, o), ln))
    for (let g of d) {
      try {
        let k = f(re(et(g).text));
        if (k) c.push(k);
      } catch {}
      await l();
    }
  if (m && o > pt) {
    let d = await rn(n);
    if (d.ino !== u || d.size < o) return It(n, d, f, l, !1);
  }
  return c;
}
function kn(n) {
  let o = n.type === "assistant" ? n.message : void 0;
  return {
    uuid: n.uuid,
    timestamp: n.timestamp,
    isSidechain: Boolean(n.isSidechain),
    isUnmetered: n.isUnmetered === !0,
    forkedFrom: n.forkedFrom,
    toolCalls: Array.isArray(o?.content) ? Oe(o.content, (u) => u?.type === "tool_use") : 0,
    ...(o?.usage && {
      reply: {
        id: o.id,
        model: typeof o.model === "string" && o.model ? o.model : "unknown",
        usage: o.usage,
        pausedResponses: o.pausedResponses,
      },
    }),
  };
}
function ht(n) {
  return (
    At(n) ??
    (typeof n.reply?.id === "string" && n.reply.id
      ? n.reply.id
      : typeof n.uuid === "string" && n.uuid
        ? n.uuid
        : void 0)
  );
}
function At(n) {
  let o = n.reply?.id;
  return n.isUnmetered && typeof o === "string" && o.startsWith(mt) ? o.slice(mt.length) : void 0;
}
function Tt(n) {
  return n !== ar && !pe(n);
}
function Ct(n, o, u) {
  let f = n.byId.get(o);
  if (!f) {
    if (n.byId.size >= ft) {
      n.evictionCursor ??= n.byId.keys();
      let m = n.evictionCursor.next().value;
      if (m !== void 0) n.byId.delete(m);
      if (!n.capLogged)
        ((n.capLogged = !0),
          t(
            `stats: over ${ft} API responses in one scan; a response seen again later in the scan (for example in a forked session) may have its tokens counted twice`,
          ));
    }
    ((f = { inputTokens: 0, outputTokens: 0, cacheReadInputTokens: 0, cacheCreationInputTokens: 0 }),
      n.byId.set(o, f));
  }
  let l = { inputTokens: 0, outputTokens: 0, cacheReadInputTokens: 0, cacheCreationInputTokens: 0 };
  for (let m of xe) ((l[m] = Math.max(0, u[m] - f[m])), (f[m] += l[m]));
  return l;
}
function _t(n) {
  return n.includes(".superseded-") || n.endsWith(".filling");
}
export { ys as readUsageStatsForSdk };
