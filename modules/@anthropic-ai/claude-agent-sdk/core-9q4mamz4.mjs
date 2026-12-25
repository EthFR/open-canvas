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
import { c, A, n, Y, i, We, Vr, Yr, tr, nr, O, Re, h, d, B, at } from "./core-8et0tpj6.mjs";
import { lstatSync as C, statSync as x } from "fs";
import {
  delimiter as ee,
  dirname as te,
  extname as ne,
  isAbsolute as se,
  join as re,
  resolve as ie,
} from "path";
A();
O();
h();
i();
function oe() {
  return process.platform === "win32";
}
class W {
  resolved = new Map();
  envKey = void 0;
  cwdKey = void 0;
  skippedFolders;
  foldersReadFailed;
  namesMaybeMissed = new Set();
  vettedFolders = new Map();
  constructor(e) {
    ((this.skippedFolders = e?.skippedFolders ?? new Map()),
      (this.foldersReadFailed = e?.foldersReadFailed ?? new Map()));
  }
  lookup(e) {
    return this.resolved.get(e);
  }
  remember(e, s) {
    this.resolved.set(e, s);
  }
  forget(e) {
    this.resolved.delete(e);
  }
}
var K = new d(() => new W()),
  b = [".com", ".exe", ".bat", ".cmd"],
  M = 5000;
function v(e) {
  return T(e, process.hrtime.bigint());
}
function T(e, s) {
  return Number(s - e) / 1e6;
}
var D = new Set(["EACCES", "EPERM", "ENOTDIR", "ELOOP", "ENAMETOOLONG", "EINVAL"]),
  U = 600000,
  de = 250;
function ae(e, s = process.platform) {
  return s === "win32" ? e.replaceAll('"', "") : e;
}
function le(e) {
  if (!se(e)) return !1;
  return process.platform !== "win32" || /^(?:[a-zA-Z]:[\\/]|[\\/]{2})/.test(e);
}
function ue(e) {
  let s = ae(e, "win32").trim();
  if (!le(s) || We(s)) return null;
  let t = ie(s);
  return We(t) ? null : t;
}
function ce(e) {
  return e.split(ee).flatMap((s) => {
    let t = ue(s);
    return t === null ? [] : [t];
  });
}
function fe(e, s, t) {
  return { eisdirIsFolder: "onAnyDrive", allowLocalWsl: tr(e), report: s, singleTry: t };
}
var pe = 512;
function ge(e, s, t) {
  let o = s.get(e);
  if (o === void 0) return !1;
  for (let r of o) {
    if (t.has(r.path)) continue;
    let a;
    try {
      a = C(r.path, { bigint: !0, throwIfNoEntry: !1 });
    } catch {}
    if (!a?.isDirectory() || a.dev !== r.dev || a.ino !== r.ino) return (s.delete(e), !1);
    t.add(r.path);
  }
  return !0;
}
function he(e, s) {
  let t = s.chain;
  return t !== void 0 &&
    !s.metLink &&
    t.length > 0 &&
    t.at(-1)?.path === e &&
    t.every((o) => o.ino !== 0n)
    ? t
    : void 0;
}
function X(e, s, t, o) {
  let r = process.hrtime.bigint(),
    a = s.get(e),
    l = T(t, r),
    m = (a?.spentMs ?? 0) + (l > de ? l : 0),
    p = o || (a !== void 0 && a.stands && T(a.lastAt, r) <= U);
  return (
    s.set(e, { lastAt: r, spentMs: m, stands: p }),
    m > M ? { verdict: "stalled", missing: !1, settled: !0 } : { verdict: "unreadable" }
  );
}
function q(e, s, t, o) {
  let r = process.hrtime.bigint(),
    a = () => v(r) > M;
  if (ge(e, s, t)) return (o.delete(e), { verdict: "pass", plainDir: !0 });
  let l = o.get(e),
    m = l !== void 0 && l.stands && v(l.lastAt) <= U,
    p = {};
  if (nr(e, fe(e, p, m))) {
    let g = p.unclassifiable;
    if (g === void 0) return { verdict: "refused" };
    if (a()) return { verdict: "stalled", missing: !1, settled: D.has(g) };
    if (D.has(g)) return X(e, o, r, !m && (g === "EACCES" || g === "EPERM"));
    return { verdict: "unsure", code: g };
  }
  if (p.endedMissing === !0 && a()) return { verdict: "stalled", missing: !0, settled: !1 };
  let y = p.chain?.at(-1)?.path === e;
  if (y) o.delete(e);
  let f = he(e, p);
  if (f !== void 0) {
    if (s.size >= pe) s.clear();
    s.set(e, f);
    for (let g of f) t.add(g.path);
  }
  return { verdict: "pass", plainDir: y };
}
function z(e, s, t, o) {
  let r = `${s ?? ""}\x00${t ?? ""}`;
  if (e.envKey !== r)
    ((e.envKey = r),
      e.resolved.clear(),
      e.skippedFolders.clear(),
      e.foldersReadFailed.clear(),
      e.namesMaybeMissed.clear());
  if (e.cwdKey !== o) ((e.cwdKey = o), e.resolved.clear(), e.namesMaybeMissed.clear());
}
function me(e, s = !1) {
  let t = K.of(B().host),
    o = Re("PATH"),
    r = Re("PATHEXT"),
    a;
  try {
    a = process.cwd();
  } catch {
    return (t.namesMaybeMissed.add(e), null);
  }
  z(t, o, r, a);
  let l = t.lookup(e);
  if (l !== void 0)
    if (l !== null) {
      let m = te(l),
        p =
          t.skippedFolders.get(m) === "denied"
            ? { verdict: "refused" }
            : q(m, t.vettedFolders, new Set(), new Map());
      switch (p.verdict) {
        case "stalled":
          if ((t.skippedFolders.set(m, "unreachable"), p.missing)) return l;
          if (p.settled) t.forget(e);
          break;
        case "pass": {
          let S;
          try {
            S = C(l, { throwIfNoEntry: !1 });
          } catch (y) {
            let f = n(y),
              g = (f === "EACCES" || f === "EPERM") && !Yr(m);
            if (!Y(y) && !g) return l;
          }
          if (p.plainDir) {
            if ((t.foldersReadFailed.delete(m), t.skippedFolders.get(m) === "unreachable"))
              t.skippedFolders.delete(m);
          }
          if (S !== void 0 && (S.isFile() || S.isSymbolicLink()) && !Vr(l, a, S)) return l;
          t.forget(e);
          break;
        }
        case "refused":
        case "unreadable":
        case "unsure":
          t.forget(e);
          break;
        default:
      }
    } else {
      if (!s) return l;
      t.forget(e);
    }
  if (s) (t.skippedFolders.clear(), t.foldersReadFailed.clear());
  return j(e, o, r, a, t, t.vettedFolders, Fe);
}
function Wo(e, s) {
  let t;
  try {
    t = process.cwd();
  } catch {
    return null;
  }
  let o = K.of(B().host),
    r = Re("PATH"),
    a = Re("PATHEXT"),
    l = s === r;
  if (l) z(o, r, a, t);
  return j(e, s, a, t, new W(l ? o : void 0), o.vettedFolders, Se);
}
var Fe = { searchCwdFirst: !0 },
  Se = { searchCwdFirst: !1 };
function j(e, s, t, o, r, a, l) {
  if ((r.namesMaybeMissed.delete(e), e === "" || /[*?"<>|:\\/]/.test(e)))
    return (r.remember(e, null), null);
  try {
    let m = [...(l.searchCwdFirst ? [o] : []), ...ce(s ?? "")],
      p = t?.split(";").map((u) => u.trim().toLowerCase()),
      S = p === void 0 ? b : c(p).filter((u) => b.includes(u)),
      y = [...(b.includes(ne(e).toLowerCase()) ? [e] : []), ...S.map((u) => e + u)],
      f = !1,
      g = S.length < b.length || s === void 0,
      F = !1,
      Z = new Set();
    for (let u of m) {
      if (r.skippedFolders.has(u)) {
        if (r.skippedFolders.get(u) === "denied") g = !0;
        else f = F = !0;
        continue;
      }
      let w = q(u, a, Z, r.foldersReadFailed);
      switch (w.verdict) {
        case "pass":
          break;
        case "stalled":
          (r.skippedFolders.set(u, "unreachable"), (f = F = !0));
          continue;
        case "refused":
          (r.skippedFolders.set(u, "denied"), (g = !0));
          continue;
        case "unreadable":
          g = !0;
          continue;
        case "unsure":
          f = F = !0;
          continue;
        default:
      }
      let _,
        P,
        I = process.hrtime.bigint();
      if (!w.plainDir)
        try {
          _ = x(u, { throwIfNoEntry: !1 });
        } catch (R) {
          P = n(R) ?? "UNKNOWN";
        }
      if (!w.plainDir && !_?.isDirectory()) {
        if (v(I) > M) (r.skippedFolders.set(u, "unreachable"), (f = F = !0));
        else if (P !== void 0)
          if (D.has(P))
            if (X(u, r.foldersReadFailed, I, !1).verdict === "stalled")
              (r.skippedFolders.set(u, "unreachable"), (f = F = !0));
            else g = !0;
          else f = F = !0;
        continue;
      }
      if (!w.plainDir) r.foldersReadFailed.delete(u);
      let N = u
          .toLowerCase()
          .split(/[\\/]+/)
          .filter(Boolean),
        G = N.at(-1) === "windowsapps" && N.at(-2) === "microsoft";
      for (let R of y) {
        let E = re(u, R),
          k,
          L = !1,
          J = process.hrtime.bigint();
        try {
          k = C(E, { throwIfNoEntry: !1 });
        } catch (Q) {
          let V = n(Q),
            H = (V === "EACCES" || V === "EPERM") && G;
          if (!H) f = F = !0;
          L = H;
        }
        if (!L && k === void 0) {
          if (v(J) > M) {
            (r.skippedFolders.set(u, "unreachable"), (f = F = !0));
            break;
          }
          continue;
        }
        if (!L && !(k?.isFile() || k?.isSymbolicLink())) continue;
        if (Vr(E, o, k ?? null)) {
          f = !0;
          continue;
        }
        if (!F) r.remember(e, E);
        return E;
      }
    }
    if (f || g) r.namesMaybeMissed.add(e);
    if (!f) r.remember(e, null);
    return null;
  } catch {
    return (r.namesMaybeMissed.add(e), null);
  }
}
function cn(e, s = !1) {
  if (!oe()) return at(e);
  if (e.includes("/") || e.includes("\\")) return e;
  return me(e, s);
}
export { Wo, cn };
