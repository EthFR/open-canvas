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
import { E, S, f, cr, b, re, a, ye, fo, Pn, Ye, z } from "./core-8et0tpj6.mjs";
import { jn, ee, Qe, F, Lo } from "./core-77wh0s0b.mjs";
import { Tr, wr } from "./core-q7c749fn.mjs";
import { r } from "./core-j7zpwb3c.mjs";
import { Zt } from "./core-36rc1j63.mjs";
import { isAbsolute as B, sep as k } from "path";
function J(e) {
  let n = process.cwd();
  return n.endsWith(k) ? n + e : n + k + e;
}
function C(e) {
  return (n) => e.hostFiles.realPath(cr.workspace(n === "" || B(n) ? n : J(n)), { native: !0 });
}
import {
  basename as G,
  dirname as H,
  isAbsolute as Hn,
  join as nn,
  relative as Vn,
  sep as Wn,
} from "path";
function q(e) {
  return f(
    e,
    "expected a segment that is not empty or made only of dots and spaces, with no path separator, NUL or set-aside shape",
  );
}
function g(e) {
  if (typeof e !== "object" || e === null) return f("key", "expected a key object");
  let n = le(e);
  if (n !== void 0) return n;
  let i = en(e);
  if (i === void 0) return f("key", `${e.namespace} is not a storage namespace`);
  return X("key", i);
}
function X(e, n) {
  for (let [i, s, o] of n) {
    let c = `${e}.${i}`;
    if (s === void 0) {
      if (o !== "optional") return f(c, "required");
    } else if (Z(i)) {
      if (
        !(e === "scope" && i === "agentRelPath" && Array.isArray(s) && s.length === 0) &&
        (!Array.isArray(s) || !fo(s))
      )
        return f(
          c,
          "expected a non-empty array of segments, none empty or made only of dots and spaces, with no path separator, NUL or set-aside shape",
        );
    } else if (typeof s !== "string" || !ye(s)) return q(c);
  }
  return;
}
function Z(e) {
  return e === "relPath" || e === "agentRelPath";
}
var K = [
  "commands",
  "agents",
  "output-styles",
  "skills",
  "workflows",
  "routines",
  "themes",
  "rules",
  "session-env",
  "uploads",
  "mcp-skill-archives",
  "usage-data",
  "mcp-discovery-cache",
];
var Q = new Set(K),
  ne = `must be one of the userConfigDir directory names (${K.join(", ")})`,
  A = ["installed", "marketplaces", "flagged", "catalog", "inUseSweep"];
var te = new Set(A),
  ae = `must be one of the pluginRegistry files (${A.join(", ")})`,
  L = ["manifest", "catalog"];
var se = new Set(L),
  ie = `must be one of the marketplaceCache forms (${L.join(", ")})`;
var x = ["world"];
var oe = new Set(x),
  ce = `must be one of the session journal names (${x.join(", ")})`;
function de(e) {
  return oe.has(e);
}
function ue(e) {
  return typeof e === "string" && /^[0-9a-f]{64}$/.test(e);
}
function le(e) {
  if (e.namespace === "transcript") return Se(e);
  if (e.namespace === "pluginAssetCache" && !ue(e.digest))
    return f("key.digest", "must be a SHA-256 digest: 64 lowercase hexadecimal characters");
  if (e.namespace === "globalConfig" && "kind" in e) {
    if (!he(e.kind)) return f("key.kind", ge);
    if (typeof e.stamp !== "string") return f("key.stamp", "a recovery copy key carries its stamp");
  }
  if (e.namespace === "task") return $e(e);
  if (e.namespace === "sidecar") {
    let n = j("key.sessionId", e.sessionId);
    if (n !== void 0) return n;
    if (N(e.relPath)) return f("key.relPath", I);
    return Re(e.relPath) ? f("key.relPath", Pe) : void 0;
  }
  if (e.namespace === "recording")
    return j("key.sessionId", e.sessionId) ?? (M(e.stamp) ? void 0 : f("key.stamp", Ee));
  if (e.namespace === "jobsRoot") return He(e);
  if (e.namespace === "userConfigDir" && !Q.has(e.dir)) return f("key.dir", ne);
  if (e.namespace === "fileHistory") return fe(e);
  if (e.namespace === "settings" && !Ne(e.layer))
    return f("key.layer", "must be user, project or local");
  if (e.namespace === "log") return Ge(e);
  if (e.namespace === "job" && We(e.relPath)) return f("key.relPath", Ve);
  if (e.namespace === "sessionLog")
    return (
      Xe("key", e) ??
      (qe(e.logName)
        ? void 0
        : f(
            "key.logName",
            "must be the session-log stem <sessionId8>[-<title-slug>]: up to eight word characters, then lower-case a-z / 0-9 runs joined by single hyphens; not a bare device name",
          ))
    );
  if (e.namespace === "pluginRegistry" && !te.has(e.file)) return f("key.file", ae);
  if (e.namespace === "marketplaceCache") {
    if (!("relPath" in e)) return se.has(e.form) ? void 0 : f("key.form", ie);
    return e.form === void 0 ? void 0 : f("key.form", "a tree file key carries relPath, not form");
  }
  if (e.namespace !== "agentMemory") return;
  if (!pe(e.layer)) return f("key.layer", "must be user, project or local");
  if (e.layer === "user" && "projectKey" in e)
    return f("key.projectKey", "the user layer is not keyed by project");
  if (e.layer !== "user" && typeof e.projectKey !== "string")
    return f("key.projectKey", "required for the project and local layers");
  return typeof e.agentType === "string"
    ? void 0
    : f("key.agentType", "an agent memory key names its agent");
}
function fe(e) {
  return typeof e.backupFileName !== "string" || !Lo.test(e.backupFileName)
    ? f(
        "key.backupFileName",
        "must be a backup file name the engine has ever written (hex hash @v version)",
      )
    : void 0;
}
function pe(e) {
  return e === "user" || e === "project" || e === "local";
}
var w = ["backup", "corrupted"];
var me = new Set(w),
  ge = `must be one of the global-config copy kinds (${w.join(", ")})`;
function he(e) {
  return me.has(e);
}
function Se(e) {
  let n = j("key.sessionId", e.sessionId);
  if (n !== void 0) return n;
  if (N(e.agentRelPath)) return f("key.agentRelPath", I);
  if ("sessionJournal" in e) {
    if (typeof e.sessionJournal !== "string" || !de(e.sessionJournal))
      return f("key.sessionJournal", ce);
    return e.agentId === void 0 && e.agentRelPath === void 0 && !("journal" in e)
      ? void 0
      : f(
          "key.sessionJournal",
          "a session journal key names the session's own journal: no agentId, agentRelPath or run journal",
        );
  }
  if ("journal" in e) {
    if (e.journal !== !0) return f("key.journal", "must be true");
    if (!Array.isArray(e.agentRelPath))
      return f("key.agentRelPath", "a run journal key carries its run directory");
    return e.agentId === void 0
      ? void 0
      : f("key.agentId", "a transcript key names an agent transcript or the run journal, never both");
  }
  return e.agentRelPath !== void 0 && e.agentId === void 0
    ? f("key.agentRelPath", "requires agentId or journal")
    : void 0;
}
var be = "cloud-snapshots";
var je = "memory-review",
  v = new Set([
    "memory",
    "tiny_memory",
    je,
    "bagel",
    be,
    "connector-downloads",
    "bridge-pointer.json",
    "bridge-pointer.host.json",
    ".session-aliases",
  ]),
  Ie = /^[0-9]{1,16}$/,
  Ee = "must be the recording stamp: 1 to 16 decimal digits (epoch milliseconds)",
  m = ".cast",
  Pe = `<stamp>${m} inside a session's folder is that session's terminal recording stream: address it as keys.recording(projectKey, sessionId, stamp)`;
function M(e) {
  return typeof e === "string" && Ie.test(e);
}
function Re(e) {
  return Array.isArray(e) && typeof e[0] === "string" && Ye(e[0]).some((n) => ke(n) !== void 0);
}
function ke(e) {
  if (!e.endsWith(m)) return;
  let n = e.slice(0, -m.length);
  return M(n) ? n : void 0;
}
var T = [".ccr-tip.json", ".precompact.json", m],
  Ce = `must not end with ${T.join(", ")}: those name a session's project-level sibling files`;
function _e(e) {
  return Ye(e).some((n) => T.some((i) => n.endsWith(i)));
}
var O = ".dir-sync.json",
  Ke = `must not end with ${O}: that name is reserved for a cloud session's record at the project level`;
function Ae(e) {
  return Ye(e).some((n) => n.endsWith(O));
}
var xe = `${[...v].join(", ")} are reserved: they name project-level entries, not sessions`;
function we(e) {
  return Ye(e).some((n) => v.has(n));
}
function j(e, n) {
  if (typeof n !== "string") return;
  if (we(n)) return f(e, xe);
  if (_e(n)) return f(e, Ce);
  if (Ae(n)) return f(e, Ke);
  return Pn(n) ? f(e, I) : void 0;
}
var ve = ".meta.json",
  Me = ".meta is reserved for the list metadata key, under every spelling that opens its file";
function Te(e) {
  return Oe(`${e}.json`);
}
function Oe(e) {
  return Ye(e).includes(ve);
}
var I = "names a .jsonl stream, which only a transcript key addresses";
function N(e) {
  return Array.isArray(e) && e.some((n) => typeof n === "string" && Pn(n));
}
function Ne(e) {
  return e === "user" || e === "project" || e === "local";
}
var Fe = "must be debug, telemetry or apiDump";
function De(e) {
  return e === "debug" || e === "telemetry" || e === "apiDump";
}
function Ge(e) {
  if (!De(e.channel)) return f("key.channel", Fe);
  if (e.channel !== "apiDump") return;
  for (let n of ["agentId", "runId"])
    if (n in e && e[n] !== void 0)
      return f(
        `key.${n}`,
        "an apiDump key names its dump by one id — the agent's for a subagent's requests, else the session's (today's dump-prompts/<id>.jsonl); agentId and runId nest nothing on this channel",
      );
  return;
}
function $e(e) {
  if ("taskId" in e && ("meta" in e || "highWaterMark" in e))
    return f(
      "key.taskId",
      "a task key names an item, the list metadata or the list high-water mark, never more than one",
    );
  if ("meta" in e && "highWaterMark" in e)
    return f(
      "key.highWaterMark",
      "a task key names an item, the list metadata or the list high-water mark, never more than one",
    );
  if ("meta" in e && e.meta !== !0) return f("key.meta", "must be true");
  if ("highWaterMark" in e && e.highWaterMark !== !0) return f("key.highWaterMark", "must be true");
  if (typeof e.listId !== "string") return f("key.listId", "a task key carries its listId");
  if ("meta" in e || "highWaterMark" in e) return;
  if (typeof e.taskId !== "string") return f("key.taskId", "a task item key carries its taskId");
  if (Te(e.taskId)) return f("key.taskId", Me);
  return;
}
function He(e) {
  if ("file" in e && "draftKey" in e)
    return f("key.draftKey", "a jobs-root key names the pins file or one draft, never both");
  if ("file" in e) return e.file === "pins" ? void 0 : f("key.file", "must be pins");
  if (typeof e.draftKey !== "string")
    return f("key.draftKey", "a jobs-root draft key carries its draftKey");
  return Ze.test(e.draftKey) ? void 0 : f("key.draftKey", "must be 8 lowercase hex characters");
}
var D = "timeline.jsonl",
  Ve = `${D} is the job's timeline stream: address it as keys.jobTimeline(jobId)`;
function We(e) {
  return Array.isArray(e) && typeof e[0] === "string" && Ye(e[0]).includes(D);
}
var Ue = /^\d{4}$/,
  _ = /^\d{2}$/,
  Be = /^[A-Za-z0-9_-]{1,8}(?:-[a-z0-9]+)*$/,
  Je = 128,
  ze = /^(?:con|prn|aux|nul|com\d|lpt\d)$/i;
function qe(e) {
  return typeof e === "string" && e.length <= Je && Be.test(e) && !ze.test(e);
}
function Xe(e, n) {
  if (n.year !== void 0 && !y(Ue, n.year)) return f(`${e}.year`, "must be four digits (YYYY)");
  if (n.month !== void 0 && !y(_, n.month)) return f(`${e}.month`, "must be two digits (MM)");
  if (n.day !== void 0 && !y(_, n.day)) return f(`${e}.day`, "must be two digits (DD)");
  return;
}
function y(e, n) {
  return typeof n === "string" && e.test(n);
}
var Ze = /^[0-9a-f]{8}$/;
function en(e) {
  switch (e.namespace) {
    case "transcript":
      return [
        ["projectKey", e.projectKey],
        ["sessionId", e.sessionId],
        ["agentId", e.agentId, "optional"],
        ["agentRelPath", e.agentRelPath, "optional"],
      ];
    case "history":
    case "identity":
      return [];
    case "globalConfig":
      return "kind" in e ? [["stamp", e.stamp]] : [];
    case "settings":
      return e.layer === "user"
        ? []
        : e.layer === "project"
          ? [["projectKey", e.projectKey]]
          : [["consentRootKey", e.consentRootKey]];
    case "task":
      return "taskId" in e
        ? [
            ["listId", e.listId],
            ["taskId", e.taskId],
          ]
        : [["listId", e.listId]];
    case "memory":
      return [
        ["projectKey", e.projectKey],
        ["relPath", e.relPath],
      ];
    case "pluginRegistry":
      return [];
    case "marketplaceCache":
      return "relPath" in e
        ? [
            ["marketplace", e.marketplace],
            ["relPath", e.relPath],
          ]
        : [["marketplace", e.marketplace]];
    case "pluginCache":
      return [
        ["marketplace", e.marketplace],
        ["plugin", e.plugin],
        ["version", e.version],
        ["relPath", e.relPath],
      ];
    case "cache":
      return [
        ["store", e.store],
        ["id", e.id],
      ];
    case "paste":
      return [["id", e.id]];
    case "pluginAssetCache":
      return [["digest", e.digest]];
    case "state":
      return [["id", e.id]];
    case "plan":
      return [["name", e.name]];
    case "feedbackDraft":
      return [["draftId", e.draftId]];
    case "agentMemory":
      return [
        ...(e.layer === "user" ? [] : [["projectKey", e.projectKey]]),
        ["agentType", e.agentType],
        ["relPath", e.relPath],
      ];
    case "team":
      return [["team", e.team]];
    case "sidecar":
      return [
        ["projectKey", e.projectKey],
        ["sessionId", e.sessionId],
        ["relPath", e.relPath],
      ];
    case "scratch":
      return [
        ["sessionId", e.sessionId],
        ["relPath", e.relPath],
      ];
    case "userConfigDir":
      return [["relPath", e.relPath]];
    case "fileHistory":
      return [
        ["sessionId", e.sessionId],
        ["backupFileName", e.backupFileName],
      ];
    case "job":
      return [
        ["jobId", e.jobId],
        ["relPath", e.relPath],
      ];
    case "daemon":
      return [["relPath", e.relPath]];
    case "jobsRoot":
      return "file" in e ? [] : [["draftKey", e.draftKey]];
    case "session":
      return [["file", e.file]];
    case "bridgePointer":
    case "sessionAliases":
      return [["projectKey", e.projectKey]];
    case "dirSyncRecord":
      return [
        ["projectKey", e.projectKey],
        ["sessionId", e.sessionId],
      ];
    case "mailbox":
      return [
        ["team", e.team],
        ["teammate", e.teammate],
      ];
    case "log":
      return [
        ["sessionId", e.sessionId],
        ["agentId", e.agentId, "optional"],
        ["runId", e.runId, "optional"],
      ];
    case "jobTimeline":
      return [["jobId", e.jobId]];
    case "recording":
      return [
        ["projectKey", e.projectKey],
        ["sessionId", e.sessionId],
        ["stamp", e.stamp],
      ];
    case "sessionLog":
      return [
        ["projectKey", e.projectKey],
        ["year", e.year],
        ["month", e.month],
        ["day", e.day],
        ["logName", e.logName],
      ];
  }
  return;
}
function tn(e) {
  return e.namespace !== "transcript" || e.journal !== void 0 || e.sessionJournal !== void 0
    ? void 0
    : (e.agentId ?? null);
}
function Mn(e, n) {
  if (!E() || n === void 0) return;
  if (typeof e !== "string") return tn(e.key) === null ? { backend: n, key: e.key } : void 0;
  if (!e.endsWith(".jsonl")) return;
  let i = H(e);
  if (H(i) !== F()) return;
  let s = G(i),
    o = G(e, ".jsonl");
  if (e !== nn(F(), s, `${o}.jsonl`)) return;
  let c = z.transcript(s, o);
  return g(c) === void 0 ? { backend: n, key: c } : void 0;
}
function xt(e) {
  if (!E() || e === void 0) return;
  return { backend: e, transcriptKey: z.transcript, isKeySegment: ye, realWorkspacePath: C(e) };
}
function Le(e) {
  return e === void 0 ? void 0 : { source: e, hoverRestOn: E() };
}
import { dirname as an, join as sn } from "path";
import * as t from "zod/v4";
import { basename as V, dirname as W } from "path";
var rn = 6;
function dt(e) {
  let n = V(e);
  if (Pn(n)) return;
  let i = F(),
    s = [n],
    o = W(e);
  while (o !== i && s.length <= rn + 1) {
    let h = W(o);
    if (h === o) return;
    (s.unshift(V(o)), (o = h));
  }
  let [c, l, ...d] = s;
  if (o !== i || c === void 0 || l === void 0 || !ye(c) || !ye(l) || d.length === 0 || !d.every(ye))
    return;
  let p = z.sidecar(c, l, d);
  return g(p) === void 0 ? p : void 0;
}
var on = r(() => t.object({ archived: t.boolean(), at: t.iso.datetime({ offset: !0 }) })),
  P = 4096;
function Or(e, n) {
  return sn(an(Zt(e)), n, "archived.json");
}
async function Ar(e, n, i) {
  try {
    let s = Or(e, n),
      o = E() && i !== void 0 ? dt(s) : void 0,
      c;
    if (o !== void 0 && i !== void 0) {
      let d = await i.readText([{ key: o, offset: 0, length: P + 1 }]),
        p = d.ok ? d.value.items[0] : void 0;
      if (!p?.found || p.totalBytes > P) return;
      c = p.value;
    } else if (S()) return;
    else {
      let d = await a().readFileFdGated(s, P);
      if (d === null) return;
      c = d.content;
    }
    let l = on().safeParse(b(c));
    return l.success ? { archived: l.data.archived, atMs: Date.parse(l.data.at) } : void 0;
  } catch {
    return;
  }
}
function yo(e, n) {
  if (!e?.archived) return e?.archived;
  return !(Y(n.tail, e.atMs) || (n.head !== n.tail && Y(n.head, e.atMs)));
}
function Y(e, n) {
  return ee(e)
    .split(
      `
`,
    )
    .some((i) => {
      if (!(i.includes('"user"') || i.includes('"queued_command"')) || i.includes('"tool_result"'))
        return !1;
      let s = Qe(e, i),
        o;
      try {
        o = re(s);
      } catch {
        return !1;
      }
      let c = ln(o);
      return c !== void 0 && c > n;
    });
}
var cn = ["human", "sdk", "unknown"],
  dn = r(() => {
    let e = t.object({ kind: t.string() }).optional(),
      n = t.literal(!1).optional();
    return t.discriminatedUnion("type", [
      t.object({
        type: t.literal("user"),
        timestamp: t.string(),
        message: t.object({ content: t.unknown() }),
        origin: e,
        promptSource: t.string().optional(),
        persist: t.undefined().optional(),
        turnOrigin: t.enum(cn).optional(),
        toolUseResult: t.null().optional(),
        isCompactSummary: n,
        isSidechain: n,
        isVirtual: n,
        isVisibleInTranscriptOnly: n,
        isMeta: n,
        textNotTyped: n,
        handedOff: n,
        queueSkipAttachments: n,
        wakeupSource: t.undefined().optional(),
        scheduledTaskId: t.undefined().optional(),
      }),
      t.object({
        type: t.literal("attachment"),
        timestamp: t.string(),
        isSidechain: n,
        attachment: t.object({
          type: t.literal("queued_command"),
          prompt: t.unknown(),
          origin: e,
          commandMode: t.enum(["prompt", "bash"]).optional(),
          isMeta: n,
        }),
      }),
    ]);
  }),
  un = r(() => t.array(t.looseObject({ type: t.string() })));
function ln(e, n = !1) {
  let i = dn().safeParse(e);
  if (!i.success) return;
  let { data: s } = i,
    [o, c] =
      s.type === "user" ? [s.message.content, s.origin] : [s.attachment.prompt, s.attachment.origin];
  if (c !== void 0 && c.kind !== "human") return;
  let l = typeof o === "string" ? [{ type: "text", text: o }] : (un().safeParse(o).data ?? []);
  if (l.some((u) => u.type === "tool_result")) return;
  let d = l.map((u) => (typeof u.text === "string" ? u.text.trimStart() : "")),
    U =
      (c !== void 0 || (n && s.type === "user" && s.promptSource !== void 0)
        ? d.some((u) => u !== "") && !d.some((u) => u.startsWith(`<${Tr}>`))
        : jn({ type: "user", message: { content: o } }, { commandFallback: "" }) !== void 0 ||
          d.some((u) => u.startsWith(`<${wr}>`))) ||
      l.some((u) => u.type === "image" || u.type === "document"),
    R = Date.parse(s.timestamp);
  return U && !Number.isNaN(R) ? R : void 0;
}
export { Mn, xt, Le, dt, Or, Ar, yo };
