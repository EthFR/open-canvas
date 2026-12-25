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
import { createRequire as Fp } from "node:module";
var Lp = Object.defineProperty;
var Dp = (r) => r;
function Mp(r, l) {
  this[r] = Dp.bind(null, l);
}
var rt = (r, l) => {
  for (var m in l) Lp(r, m, { get: l[m], enumerable: !0, configurable: !0, set: Mp.bind(l, m) });
};
var R = (r, l, m) => () => {
  if (r)
    try {
      l = r((r = 0));
    } catch (F) {
      m = [F];
    }
  if (m) throw m[0];
  return l;
};
var Ms = Fp(import.meta.url),
  Np = Symbol.dispose || Symbol.for("Symbol.dispose"),
  Up = Symbol.asyncDispose || Symbol.for("Symbol.asyncDispose"),
  I = (r, l, m) => {
    if (l != null) {
      if (typeof l !== "object" && typeof l !== "function")
        throw TypeError('Object expected to be assigned to "using" declaration');
      var F;
      if (m) F = l[Up];
      if (F === void 0) F = l[Np];
      if (typeof F !== "function") throw TypeError("Object not disposable");
      r.push([m, F, l]);
    } else if (m) r.push([m]);
    return l;
  },
  v = (r, l, m) => {
    var F =
        typeof SuppressedError === "function"
          ? SuppressedError
          : function (ee, te, ge, fe) {
              return (
                (fe = Error(ge)),
                (fe.name = "SuppressedError"),
                (fe.error = ee),
                (fe.suppressed = te),
                fe
              );
            },
      Z = (ee) => (l = m ? new F(ee, l, "An error was suppressed during disposal") : ((m = !0), ee)),
      Q = (ee) => {
        while ((ee = r.pop()))
          try {
            var te = ee[1] && ee[1].call(ee[2]);
            if (ee[0]) return Promise.resolve(te).then(Q, (ge) => (Z(ge), Q()));
          } catch (ge) {
            Z(ge);
          }
        if (m) throw l;
      };
    return Q();
  };
function di(r) {
  return r;
}
function P(r) {
  return di(r);
}
function Ae(r) {
  return di(r);
}
function Ro(r) {
  return di(r);
}
var Me = () => {};
function ts(r) {
  try {
    if (
      r !== null &&
      typeof r === "object" &&
      "telemetryMessage" in r &&
      typeof r.telemetryMessage === "string"
    )
      return r.telemetryMessage;
  } catch {}
  return;
}
function ae(r) {
  if (r instanceof Error) return r;
  let l = Error(String(r));
  return (Bp.set(l, `a value that is not an Error (${typeof r}); its text is not reported`), l);
}
function C(r) {
  return r instanceof Error ? Ol(r) : String(r);
}
function Ol(r) {
  let { message: l } = r;
  return typeof l === "string" && l.includes(ui) && n(r) === "ERR_INVALID_ARG_VALUE" ? ci(l) : l;
}
function ci(r) {
  let l = r.indexOf(ui + ". Received ");
  if (l === -1) return r;
  let m = r.slice(0, l),
    F = m.indexOf("Command failed with ERR_INVALID_ARG_VALUE"),
    Z = m.lastIndexOf(`
`);
  if (F !== -1 && F < Z) m = m.slice(0, F) + m.slice(Z + 1);
  let Q = /The property 'options\.env\['(\w+)'\]'$/.exec(m);
  return Q === null ? m + ui : `${m.slice(0, Q.index)}Environment variable ${Q[1]} contains null bytes`;
}
function n(r) {
  if (r && typeof r === "object" && "code" in r && typeof r.code === "string") return r.code;
  return;
}
function Ue(r) {
  return Wp(n(r));
}
function Wp(r) {
  return r && /^[A-Z][A-Z0-9_]{0,63}$/.test(r) ? Ro(r) : void 0;
}
function Kp(r) {
  let l = r?.name;
  return typeof l === "string" && /^[A-Z][a-zA-Z]{0,63}$/.test(l) ? Ro(l) : void 0;
}
function ns(r) {
  return Ue(r) ?? Kp(r);
}
function pi(r) {
  if (typeof r !== "string") return;
  return /^[A-Za-z][A-Za-z0-9_-]{0,63}$/.test(r) ? Ro(r) : P("nonconforming");
}
function rs(r) {
  return r !== null && typeof r === "object" && "errno" in r && typeof r.errno === "number";
}
function _(r) {
  return n(r) === "ENOENT";
}
function Y(r) {
  let l = n(r);
  return l === "ENOENT" || l === "ENOTDIR";
}
function kr(r) {
  return n(r) === "EISDIR";
}
function os(r) {
  let l = Ol(r),
    m = l && r.name !== "" ? `${r.name}: ${l}` : l || r.name,
    F = l === r.message ? r.stack : r.stack?.replace(r.message, () => l);
  if (!F) return m;
  if (F.startsWith(m)) return F;
  let Z = F.split(`
`),
    Q = Z[0] ?? "",
    ee = Q === r.name || Q.startsWith(`${r.name}:`) ? Z.slice(1) : Z;
  return [m, ...ee].join(`
`);
}
function jr(r) {
  return Gp(n(r));
}
function Gp(r) {
  return r !== void 0 && jp.has(r);
}
var g,
  Wr,
  es = (r, l) => {
    try {
      if (r !== null && typeof r === "object" && !("telemetryMessage" in r) && Object.isExtensible(r))
        Object.assign(r, { telemetryMessage: l });
    } catch {}
    return r;
  },
  Hp,
  sy,
  W = (r, l) => {
    try {
      if (r !== null && typeof r === "object" && Object.isExtensible(r)) {
        let m = r,
          F = Object.entries(l).filter(([Z, Q]) => Q !== void 0 && !(Z in m));
        Object.assign(m, Object.fromEntries(F));
      }
    } catch {}
    return r;
  },
  iy,
  Bp,
  ui = " must be a string without null bytes",
  jp;
var i = R(() => {
  Me();
  g = class g extends Error {
    telemetryMessage;
    errorClass;
    constructor(r, l, m) {
      super(r);
      ((this.name = "TelemetrySafeError"), (this.telemetryMessage = l ?? r), (this.errorClass = m));
    }
  };
  Wr = class Wr extends g {};
  ((Hp = [
    "AggregateError",
    "Error",
    "EvalError",
    "RangeError",
    "ReferenceError",
    "SuppressedError",
    "SyntaxError",
    "TypeError",
    "URIError",
  ]),
    (sy = new Set(Hp)),
    (iy = Symbol("telemetryChildExitStatus")));
  Bp = new WeakMap();
  jp = new Set(["ENOENT", "EACCES", "EPERM", "ENOTDIR", "ELOOP", "ENAMETOOLONG", "EROFS"]);
});
function o(r, l) {
  return r;
}
var y = () => {};
var Pl, Mn;
var gi = R(() => {
  ((Pl = globalThis.process?.getBuiltinModule?.("async_hooks")),
    (Mn = Pl ? (r) => Pl.AsyncResource.bind(r) : (r) => r));
});
function u(r) {
  if (!r) return !1;
  if (typeof r === "boolean") return r;
  let l = String(r).toLowerCase().trim();
  return ["1", "true", "yes", "on"].includes(l);
}
function ie(r) {
  if (r === void 0) return !1;
  if (typeof r === "boolean") return !r;
  let l = String(r).toLowerCase().trim();
  return ["0", "false", "no", "off"].includes(l);
}
var Il = () => {};
var Ll = () => {};
function p() {
  let r = new Set();
  return {
    subscribe(l) {
      let m = Mn(l);
      return (
        r.add(m),
        () => {
          r.delete(m);
        }
      );
    },
    emit(...l) {
      let m;
      for (let F of r)
        try {
          F(...l);
        } catch (Z) {
          (m ??= []).push(Z);
        }
      if (m) throw m.length === 1 ? m[0] : AggregateError(m, "Signal listener(s) threw");
    },
    clear() {
      r.clear();
    },
  };
}
var Dl = R(() => {
  gi();
});
var Ml = () => {};
var he = R(() => {
  gi();
  Il();
  Ll();
  Dl();
  Ml();
});
function Oe(r, l) {
  let m = 0;
  for (let F of r) m += +!!l(F);
  return m;
}
function c(r) {
  return [...new Set(r)];
}
function Zo(r, l) {
  let m = new Set(),
    F = [];
  for (let Z of r) {
    let Q = l(Z);
    if (!m.has(Q)) (m.add(Q), F.push(Z));
  }
  return F;
}
function er(r) {
  if (!Array.isArray(r)) return [];
  return r.every((l) => typeof l === "string") ? r : r.filter((l) => typeof l === "string");
}
function* Qo(r, l) {
  for (let m = l; m < r.length; m++) yield [m, pg(r, m)];
}
function pg(r, l) {
  let m = r[l];
  if (m === void 0) throw TypeError("A scan reached an index that holds nothing");
  return m;
}
var A = () => {};
import { lstatSync as gg, readlinkSync as fg, realpathSync as $l } from "node:fs";
import { dirname as hg, join as Gl, parse as mg, resolve as Sg, sep as _g } from "node:path";
import { cwd as yg } from "node:process";
function vr(r) {
  return process.platform === "darwin" ? r.normalize("NFC") : r;
}
function bg(r) {
  if (process.platform === "linux" || r === "/") return r;
  return $l(r);
}
function mi() {
  let r = "";
  if (typeof process < "u" && typeof process.cwd === "function" && typeof $l === "function")
    try {
      let l = yg();
      try {
        r = vr(bg(l));
      } catch {
        r = vr(l);
      }
    } catch {}
  return r;
}
function St() {
  if (Kn === null) return null;
  let r = process.env.CLAUDE_CODE_SESSION_KIND;
  return r !== void 0 && String(r).trim() === "bg" ? null : Kn;
}
function kg(r, l) {
  let { root: m } = mg(r),
    F = [],
    Z = m,
    Q = m;
  for (let ee of r.slice(m.length).split(_g).filter(Boolean)) {
    ((Z = Gl(Z, ee)), (Q = Gl(Q, ee)));
    let te = l(Z);
    if (te !== void 0) {
      let ge = Sg(hg(Q), te);
      ((Q = ge.startsWith("\\\\?\\UNC\\")
        ? `\\\\${ge.slice(8)}`
        : /^\\\\\?\\[A-Za-z]:\\/.test(ge)
          ? ge.slice(4)
          : ge),
        F.push(Q));
    }
  }
  return F;
}
function Vl() {
  return Kn;
}
var fn, Kn, eb, tb;
var ot = R(() => {
  ((fn = mi()),
    (Kn = (() => {
      if (typeof process > "u" || typeof process.cwd !== "function") return null;
      try {
        return process.cwd();
      } catch {
        return null;
      }
    })()));
  eb = (() => {
    if (Kn === null || process.platform === "linux") return Object.freeze([]);
    try {
      return Object.freeze(
        kg(Kn, (r) => {
          try {
            if (!gg(r).isSymbolicLink()) return;
            return fg(r);
          } catch {
            return;
          }
        }),
      );
    } catch {
      return Object.freeze([]);
    }
  })();
  tb = Object.freeze([]);
});
class zl {
  port = null;
}
function Fe() {
  return vg.port;
}
var vg;
var gn = R(() => {
  vg = new zl();
});
function xg(r, l) {
  return r.value === !l && r.source === "payload" && r.defaultHost ? !l : l;
}
function w(r, l) {
  let m = Fe();
  if (!m) return l;
  try {
    return xg(m.protectionRead(r, l), l);
  } catch {
    return l;
  }
}
var N = R(() => {
  gn();
});
function Gr({
  attempt: r,
  baseMs: l,
  capMs: m = 1 / 0,
  factor: F = 2,
  jitter: Z = { kind: "symmetric", ratio: 0.25 },
  random: Q = Math.random,
}) {
  let ee = Math.min(m, l * F ** (r - 1));
  switch (Z.kind) {
    case "none":
      return ee;
    case "proportional":
      return ee + Q() * Z.ratio * ee;
    case "symmetric":
      return Math.max(0, ee + ee * Z.ratio * (2 * Q() - 1));
    case "full": {
      let te = Math.min(Z.floorMs, ee);
      return te + Q() * (ee - te);
    }
  }
}
var Kr = () => {};
class Ao {
  get monotonicCountsSleep() {
    return process.platform === "win32";
  }
  now() {
    return Date.now();
  }
  monotonicNow() {
    return performance.now();
  }
  setTimeout(r, l, m) {
    let F = setTimeout(r, l);
    if (m?.unref) F.unref();
    if (m?.onRestartable && typeof F?.refresh === "function") m.onRestartable(() => F.refresh());
    return () => clearTimeout(F);
  }
}
var Ht;
var mn = R(() => {
  Ht = new Ao();
});
function M(r, l, m) {
  return new Promise((F, Z) => {
    if (l?.aborted) {
      if (m?.throwOnAbort || m?.abortError) Z(m.abortError?.() ?? Error("aborted"));
      else F();
      return;
    }
    let Q = (m?.clock ?? Ht).setTimeout(
      () => {
        (l?.removeEventListener("abort", ee), F());
      },
      r,
      { unref: m?.unref },
    );
    function ee() {
      if ((Q(), m?.throwOnAbort || m?.abortError)) Z(m.abortError?.() ?? Error("aborted"));
      else F();
    }
    l?.addEventListener("abort", ee, { once: !0 });
  });
}
function Eg(r, l) {
  r(Error(l));
}
function _e(r, l, m) {
  let F,
    Z = new Promise((Q, ee) => {
      F = setTimeout(Eg, l, ee, m);
    });
  return Promise.race([r, Z]).finally(() => {
    if (F !== void 0) clearTimeout(F);
  });
}
function xe(r, l, m = Cg) {
  let F = () => {},
    Z = new Promise((Q) => {
      F = m(() => Q(void 0), l);
    });
  return Promise.race([r, Z]).finally(F);
}
var Cg = (r, l) => {
  let m = setTimeout(r, l);
  return () => clearTimeout(m);
};
var L = R(() => {
  Kr();
  mn();
});
function To(r) {
  let l = r.indexOf("."),
    m = l === -1 ? r.length : l;
  while (m > 0 && r.charCodeAt(m - 1) === 32) m--;
  return /^(con|prn|aux|nul|com[0-9¹²³]|lpt[0-9¹²³])$/i.test(r.slice(0, m));
}
function ql(r) {
  let l = r.length;
  for (let F of [".", ":"]) {
    let Z = r.indexOf(F);
    if (Z !== -1 && Z < l) l = Z;
  }
  let m = r.slice(0, l);
  return To(m) || /^con(?:in|out)\$ *$/i.test(m);
}
var Si = () => {};
function Oo(r, l) {
  return r !== l && (r + l).normalize("NFD") === l + r;
}
function Zl(r) {
  let l = _i.get(r);
  if (l !== void 0) return l;
  let m = String.fromCodePoint(r),
    F = null;
  if (m === "̴" || Oo(m, "̴") || Oo("ͅ", m)) {
    let Z = 0,
      Q = jn.length;
    while (Z < Q && F === null) {
      let ee = (Z + Q) >> 1,
        te = jn[ee];
      if (Oo(m, te.sample)) Z = ee + 1;
      else if (Oo(te.sample, m)) Q = ee;
      else F = te;
    }
    if (F === null) {
      ((F = { order: Z, sample: m }), jn.splice(Z, 0, F));
      for (let ee = Z + 1; ee < jn.length; ee++) jn[ee].order = ee;
    }
  }
  return (_i.set(r, F), F);
}
function Ql(r, l) {
  let m = yi[l].get(r);
  if (m === void 0)
    ((m = Array.from(String.fromCodePoint(r).normalize(l), (F) => F.codePointAt(0))), yi[l].set(r, m));
  return m;
}
function Tg(r, l) {
  let m = "";
  for (let F = 0; F < l; F += Jl) m += String.fromCodePoint(...r.subarray(F, Math.min(F + Jl, l)));
  return m;
}
function Og(r, l) {
  let m = new Int32Array(r.length + 16),
    F = 0;
  for (let te = 0; te < r.length; ) {
    let ge = r.codePointAt(te);
    te += ge > 65535 ? 2 : 1;
    for (let fe of Ql(ge, l)) {
      if (F === m.length) {
        let be = new Int32Array(m.length * 2);
        (be.set(m), (m = be));
      }
      ((m[F++] = fe), Zl(fe));
    }
  }
  let Z = new Int16Array(F);
  for (let te = 0; te < F; te++) Z[te] = _i.get(m[te])?.order ?? -1;
  let Q = m.slice(0, F),
    ee = new Int32Array(jn.length);
  for (let te = 0; te < F; ) {
    let ge = te,
      fe = !0;
    while (ge < F && Z[ge] >= 0) ((fe &&= ge === te || Z[ge - 1] <= Z[ge]), ge++);
    if (fe) {
      te = ge + 1;
      continue;
    }
    ee.fill(0);
    for (let me = te; me < ge; me++) ee[Z[me]]++;
    let be = te;
    for (let me = 0; me < ee.length; me++) {
      let qe = ee[me];
      ((ee[me] = be), (be += qe));
    }
    for (let me = te; me < ge; me++) Q[ee[Z[me]]++] = m[me];
    te = ge;
  }
  return Tg(Q, F);
}
function Pg(r, l) {
  return r.length < 32 ? r : r.replace(wg, (m) => Og(m, l));
}
function ed(r, l) {
  if (r < 768) return !0;
  let m = yi[l].get(r);
  if (m === void 0 && !Ag.test(String.fromCodePoint(r))) return !0;
  return Zl((m ?? Ql(r, l))[0]) === null;
}
function Ig(r, l, m) {
  let F = l;
  if (F < r.length && (r.charCodeAt(F) & 64512) === 56320 && (r.charCodeAt(F - 1) & 64512) === 55296)
    F++;
  while (F < r.length) {
    let Z = r.codePointAt(F);
    if (ed(Z, m)) break;
    F += Z > 65535 ? 2 : 1;
  }
  return Math.min(F, r.length);
}
function Lg(r, l) {
  let m = r.length;
  while (m > 0) {
    if ((m--, m > 0 && (r.charCodeAt(m) & 64512) === 56320 && (r.charCodeAt(m - 1) & 64512) === 55296))
      m--;
    if (ed(r.codePointAt(m), l)) return m;
  }
  return 0;
}
function td(r, l) {
  if (typeof Buffer < "u" && Buffer.byteLength(r) === r.length) return r;
  let m = l === "NFC" || l === "NFD" ? "NFD" : "NFKD",
    F = Pg(r, m);
  if (F.length <= Yl) return F.normalize(l);
  let Z = [],
    Q = "";
  for (let ee = 0; ee < F.length; ) {
    let te = Ig(F, ee + Yl, m),
      ge = (Q + F.slice(ee, te)).normalize(l),
      fe = te === F.length ? ge.length : Lg(ge, m);
    (Z.push(ge.slice(0, fe)), (Q = ge.slice(fe)), (ee = te));
  }
  return Z.join("");
}
function bi(r) {
  return td(r, "NFKC");
}
function Et(r) {
  return td(r, "NFC");
}
var Rg =
    "\\u05C8\\u05C9\\u1ADE\\u1ADF\\u1AEC-\\u1AF0\\u{10ECB}-\\u{10ECF}\\u{10EF0}-\\u{10EF9}\\u{1D127}\\u{1D128}\\u{1D250}-\\u{1D252}\\u{1D25B}\\u{1D25C}\\u{1D25F}\\u{1D280}\\u{1D281}",
  Xl,
  wg,
  Ag,
  _i,
  jn,
  yi,
  Jl = 4096,
  Yl = 128;
var yt = R(() => {
  ((Xl = `[\\p{M}\\uFF9E\\uFF9F${Rg}]`),
    (wg = new RegExp(`${Xl}{32,}`, "gu")),
    (Ag = new RegExp(Xl, "u")),
    (_i = new Map()),
    (jn = []),
    (yi = { NFD: new Map(), NFKD: new Map() }));
});
import {
  lstatSync as fd,
  readFileSync as Dg,
  readlinkSync as Oi,
  realpath as fb,
  realpathSync as hd,
  statSync as nd,
} from "fs";
import { readlink as Mg } from "fs/promises";
import { homedir as Pi } from "os";
import {
  basename as Fg,
  dirname as en,
  isAbsolute as sn,
  join as Ei,
  parse as rn,
  relative as Ci,
  resolve as vt,
  sep as ht,
} from "path";
import * as Do from "path";
function k(r) {
  return process.platform === "darwin" ? Et(r.valueOf()) : r;
}
function j(r) {
  return /^[\\/]{2}/.test(r) || No(r);
}
function hn(r) {
  return /(^|[\\/])\.\.([\\/]|$)/.test(r);
}
function md(r) {
  return Ng.test(r);
}
function Ii(r) {
  return /^[\\/]\?\?[\\/]/.test(r);
}
function rd(r) {
  if (/^[\\/]{2}[?.][\\/](?!unc[\\/])/i.test(r)) return null;
  return (
    r
      .match(/^[\\/]{2}(?:[?.][\\/]unc[\\/])?([^\\/]+)/i)?.[1]
      ?.replace(/[A-Z]/g, (l) => l.toLowerCase()) ?? null
  );
}
function mt(r) {
  return /(^|[\\/])\.{1,2}[. ]*([\\/]|$)/.test(r);
}
function Ug(r, l = process.platform) {
  return l === "win32" ? /(^|[\\/])\.{1,2}([\\/]|$)/.test(r) : /(^|\/)\.{1,2}(\/|$)/.test(r);
}
function $r(r) {
  return process.platform === "win32" ? mt(r) : Ug(r);
}
function He(r) {
  return /^[\\/]{2}[?.][\\/]/.test(r);
}
function Be(r) {
  if (!/\/\.(?:vol|file|nofollow|resolve)(?:\/|$)/i.test(r)) return !1;
  if (!r.startsWith("/")) return !1;
  let l = [];
  for (let m of r.split("/")) {
    if (m === "" || m === ".") continue;
    if (m === "..") {
      l.pop();
      continue;
    }
    if ((l.push(m), l.length === 1 && /^\.(?:vol|file|nofollow|resolve)$/i.test(m))) return !0;
  }
  return !1;
}
function Sd(r) {
  return /^[\\/](GLOBAL\?\?|GLOBALROOT|DosDevices|Device)[\\/]/i.test(r);
}
function _d(r, l) {
  if (!j(r)) return !1;
  if (He(r) || No(r)) return !0;
  if (mt(r)) return !0;
  let m = rd(r);
  return m === null || m !== rd(l);
}
function yd(r, l = bd) {
  return (
    (r.length === 2 && r[0] !== void 0 && l(r[0]) === "net") ||
    (r.length === 3 &&
      r[0] !== void 0 &&
      r[1] !== void 0 &&
      l(r[0]) === "network" &&
      l(r[1]) === "servers")
  );
}
function wr(r) {
  if (process.platform === "win32" || !r.startsWith("/")) return null;
  let l = [];
  for (let m of r.split("/")) {
    if (m === "" || m === ".") continue;
    if (m === "..") {
      l.pop();
      continue;
    }
    if ((l.push(m), yd(l))) return st(m);
  }
  return null;
}
function st(r) {
  return r.replace(/[A-Z]/g, (l) => l.toLowerCase());
}
function bd(r) {
  return r
    .replace(/[\u200c-\u200f\u202a-\u202e\u206a-\u206f\ufeff]/g, "")
    .toUpperCase()
    .toLowerCase();
}
function Li(r, l) {
  if (Be(r)) return !0;
  if (Pt(r)) {
    let m = wr(r);
    if (m === null || m !== wr(l)) return !0;
  }
  return Hg(r, l);
}
function Hg(r, l, m = process.platform, F = m === "darwin" && (process.platform !== "darwin" || kd())) {
  if (m !== "darwin" || !Kg(r, m, F)) return !1;
  let Z = Ri(l, m, F).complete[0] ?? null,
    { complete: Q, partial: ee } = Ri(r, m, F);
  if (Q.length === 0 && ee.length === 0) return !0;
  if (Z === null) return !0;
  return Q.some((te) => te !== Z) || ee.some((te) => !Z.startsWith(te));
}
function kd(r = od) {
  let l = r === od;
  if (l && ki.value !== void 0) return ki.value;
  let m;
  try {
    let F = !1;
    try {
      F = r
        .readAutoMaster()
        .split(
          `
`,
        )
        .some((Z) => {
          let Q = Z.replace(/#.*$/, "").trim().split(/\s+/);
          return Q.length >= 2 && Q[0] !== void 0 && Q[0].toLowerCase() === "/home";
        });
    } catch (Z) {
      if (!_(Z)) throw Z;
    }
    m = F || r.homeIsOwnMount();
  } catch {
    return !0;
  }
  if (l) ki.value = m;
  return m;
}
function Ri(r, l, m) {
  let F = [],
    Z = [];
  if (!r.startsWith("/")) return { complete: F, partial: Z };
  let Q = [];
  for (let ee of r.split("/")) {
    if (ee === "" || ee === ".") continue;
    if (ee === "..") {
      Q.pop();
      continue;
    }
    if ((Q.push(ee), Q.length > Bg)) continue;
    let te = "/" + Q.join("/"),
      fe = (l === "darwin" ? Dd(te) : te).split("/").filter((me) => me !== ""),
      be = fe[0]?.toLowerCase();
    if (be === "network") {
      if (fe.length === 1) Z.push("/network/");
      else if (fe.length === 2 && fe[1] !== void 0) Z.push(`/network/${st(fe[1])}/`);
      else if (fe.length === 3 && fe[1] !== void 0 && fe[2] !== void 0)
        F.push(`/network/${st(fe[1])}/${st(fe[2])}`);
    } else if (m && be === "home" && fe.length === 2) F.push(`/home/${fe[1]}`);
  }
  return { complete: F, partial: Z };
}
function Pt(r) {
  if (process.platform === "win32") return !1;
  return le(r);
}
function ss(r) {
  return j(r) || Pt(r) || Ar(r) || Be(r);
}
function le(r) {
  return Fo(r) !== null;
}
function Fo(r) {
  if (!r.startsWith("/")) return null;
  if (r.length > xd) return sd(r);
  let l = Po.get(r);
  if (l === void 0) {
    if (((l = sd(r)), Po.size >= vd)) Po.clear();
    Po.set(r, l);
  }
  return l;
}
function sd(r) {
  let l = [],
    m = [];
  for (let F of r.split("/")) {
    if (F === "" || F === ".") continue;
    if (F === "..") {
      (l.pop(), m.pop());
      continue;
    }
    if ((l.push(F), m.push(l.length <= 2 ? bd(F) : F), yd(m, (Z) => Z))) return "/" + l.join("/");
  }
  return null;
}
function ln(r) {
  if (!r.startsWith("/")) return !1;
  let l = [];
  for (let m of r.split("/")) {
    if (m === "" || m === ".") continue;
    if (m === "..") {
      l.pop();
      continue;
    }
    l.push(m);
  }
  return l.length === 1 && l[0] !== void 0 && l[0].toLowerCase() === "net";
}
function tn(r) {
  if (!r.startsWith("/")) return !1;
  if (r.length > xd) return id(r);
  let l = Io.get(r);
  if (l === void 0) {
    if (((l = id(r)), Io.size >= vd)) Io.clear();
    Io.set(r, l);
  }
  return l;
}
function id(r) {
  let l = [];
  for (let m of r.split("/")) {
    if (m === "" || m === ".") continue;
    if (m === "..") {
      l.pop();
      continue;
    }
    if ((l.push(m), l.length === 1 && l[0] !== void 0 && l[0].toLowerCase() === "network")) return !0;
  }
  return !1;
}
function Ar(r) {
  if (process.platform !== "darwin") return !1;
  return tn(r);
}
function Wg(r) {
  return le(r) || ln(r) || tn(r) || Be(r);
}
function Kg(r, l = process.platform, m = l === "darwin" && (process.platform !== "darwin" || kd())) {
  if (l !== "darwin") return !1;
  if (tn(r) || Be(r)) return !0;
  if (!r.startsWith("/")) return !1;
  let { complete: F, partial: Z } = Ri(r, l, m);
  if (Z.length > 0) return !0;
  if (F.some((ee) => ee.startsWith("/network/"))) return !0;
  let Q = F.filter((ee) => ee.startsWith("/home/"));
  if (Q.length > 0) {
    let ee = jg();
    if (Q.some((te) => te !== ee)) return !0;
  }
  return !1;
}
function jg() {
  let r;
  try {
    r = Pi();
  } catch {
    return null;
  }
  let l = /^\/home\/([^/]+)/.exec(Dd(r));
  return l ? `/home/${l[1]}` : null;
}
function We(r) {
  return Gg(r) || tn(r);
}
function Gg(r) {
  return _n(r) || le(r) || ln(r) || He(r) || No(r) || Sd(r) || Be(r);
}
function Se(r) {
  let l = Vg(r);
  return l !== void 0 && !(process.platform === "win32" && w($g, !0) && zr.isMissing(l));
}
function Vg(r) {
  let l = /^[\\/]{2}wsl(?:\$|\.localhost)[\\/]([^\\/]*)/i.exec(r)?.[1];
  return l === void 0 || /^\.{0,2}[. ]*$/.test(l) ? void 0 : st(l);
}
function _n(r) {
  return j(r) && !Se(r);
}
function Ed(r) {
  if (zg(r)) return Pi() + r.slice(1);
  return r;
}
function zg(r) {
  return r === "~" || r.startsWith("~/") || (process.platform === "win32" && r.startsWith("~\\"));
}
function je(r) {
  if (r.startsWith("\\\\?\\UNC\\")) return "\\\\" + r.slice(8);
  if (r.startsWith("\\\\?\\") && r.length >= 7 && r[5] === ":") return r.slice(4);
  return r;
}
function Cd(r) {
  if (/^\\\\\?\\volume\{/i.test(r)) return ad(r);
  if (No(r)) return !0;
  let l = je(r);
  if (l !== r && ad(l)) return !0;
  return j(l) && !Se(l);
}
function ad(r) {
  return mt(r) || r.includes("/");
}
function Ct(r) {
  try {
    return je(hd.native(r));
  } catch {
    return null;
  }
}
function $n(r) {
  return rf(r).real ?? null;
}
function qg(r, l) {
  let m = en(vt(r)).toLowerCase(),
    F = vt(l).toLowerCase();
  return wd(m, F, "lexical") || wi(m, F, "lexical");
}
function Vr(r, l, m, F) {
  if (qg(r, l)) return !0;
  if (Jg(r, m)) return !0;
  let Z = $n(en(vt(r)))?.toLowerCase();
  if (Z != null && We(Z) && Md(rn(vt(r)).root)) return !0;
  let Q = (F === void 0 ? $n(l) : F)?.toLowerCase();
  if (Q == null) return Z != null && wi(Z, void 0, "canonical");
  if (Z == null) return !0;
  return wd(Z, Q, "canonical") || wi(Z, Q, "canonical");
}
function Jg(r, l) {
  let m = vt(r);
  if (Yr(en(m))) return !1;
  let F = !1;
  if (l !== void 0) F = l?.isSymbolicLink() === !0;
  else {
    let Z = Vn(() => fd(m));
    if (Z.value === void 0) return Z.code !== "ENOENT" && Z.code !== "ENOTDIR";
    F = Z.value.isSymbolicLink();
  }
  return F && tf(m);
}
function Yr(r) {
  return Pd().includes(vt(r).toLowerCase());
}
function wd(r, l, m) {
  let F = an(r),
    Z = an(l);
  return F === Z || Ad(F, Z) || Zg(F, Z, m);
}
function Ad(r, l) {
  if (!r.startsWith(Mo(l) + ht)) return !1;
  return Td(r);
}
function Td(r) {
  return r.split(ht).some((l) => Yg.has(l));
}
function wi(r, l, m) {
  if (!Td(r)) return !1;
  let F = Vl(),
    Z = F === null ? void 0 : (m === "lexical" ? vt(F) : $n(F))?.toLowerCase(),
    Q = an(r),
    ee = Z && an(Z),
    te = l && an(l);
  return [ee, dd(ee), dd(te)].some((ge) => ge !== void 0 && (Q === ge || Ad(Q, ge))) && w(Xg, !0);
}
function dd(r) {
  let l = r?.indexOf(`${ht}.claude${ht}worktrees${ht}`) ?? -1;
  return l < 0 ? void 0 : r?.slice(0, l);
}
function Mo(r) {
  return r.endsWith(ht) ? r.slice(0, -1) : r;
}
function Zg(r, l, m) {
  let { rawHome: F, rawLocal: Z } = Od();
  if (m === "lexical") return xi(Pd(), r, l);
  let Q = F + "\x00" + Z;
  if (vi?.key === Q) return xi(vi.aliasDirs, r, l);
  let ee = !0,
    te = Id(F, Z, (ge) => {
      if (!Ld(ge)) return vt(ge).toLowerCase();
      let fe = $n(ge)?.toLowerCase();
      if (fe == null) return ((ee = !1), vt(ge).toLowerCase());
      return fe;
    });
  if (ee) vi = { key: Q, aliasDirs: te };
  return xi(te, r, l);
}
function Od() {
  let r = (process.env.LOCALAPPDATA ?? "").trim();
  return { rawHome: Pi(), rawLocal: r };
}
function Pd() {
  let { rawHome: r, rawLocal: l } = Od();
  return Id(r, l, (m) => vt(m).toLowerCase());
}
function Id(r, l, m) {
  let F = [];
  if (r) F.push(Mo(m(r)) + ht + ["appdata", "local", "microsoft", "windowsapps"].join(ht));
  if (l) {
    let Z = Mo(m(l)) + ht + ["microsoft", "windowsapps"].join(ht);
    if (!F.includes(Z)) F.push(Z);
  }
  return F;
}
function Ld(r) {
  return process.platform === "win32" ? Qg(r) : r.startsWith("/") && !j(r);
}
function Qg(r) {
  return /^[A-Za-z]:[\\/](?![\\/])/.test(r);
}
function xi(r, l, m) {
  let F = Mo(m);
  for (let Z of r) {
    if (!(Z === F || Z.startsWith(F + ht))) continue;
    if (l === Z || l.startsWith(Z + ht)) return !0;
  }
  return !1;
}
function Dd(r) {
  let l = r.split("/");
  if (
    l.length < 5 ||
    l[0] !== "" ||
    xr(l[1] ?? "") !== "system" ||
    xr(l[2] ?? "") !== "volumes" ||
    xr(l[3] ?? "") !== "data"
  )
    return r;
  let m = l.slice(4);
  for (let F of ef) {
    let Z = F.split("/");
    if (m.length < Z.length) continue;
    if (Z.every((Q, ee) => xr(m[ee] ?? "") === xr(Q))) return "/" + m.join("/");
  }
  return r;
}
function xr(r) {
  return r.toUpperCase().toLowerCase();
}
function tr(r) {
  if (process.platform !== "win32") return !1;
  let l = Ie(r);
  return Se(l) && !mt(l);
}
function an(r) {
  return process.platform === "win32" ? r.replace(/^([\\/]{2})wsl\$(?=[\\/])/i, "$1wsl.localhost") : r;
}
function Ai(r) {
  let l = Ie(r);
  return df(l) || Wg(l) || Sd(l);
}
function ud(r, { allowLocalWsl: l = !1, eisdirIsFolder: m = !1, report: F, singleTry: Z = !1 } = {}) {
  let Q = Ie(r);
  if (!sn(Q)) return !0;
  if (F !== void 0) ((F.chain = []), (F.metLink = !1), (F.endedMissing = !1));
  let { root: ee } = rn(Q);
  return Gn(ee, on(Q.slice(ee.length)), 0, l, { eisdirIsFolder: m, report: F, singleTry: Z });
}
function tf(r, l = en(r)) {
  let m = Vn(() => Oi(r));
  if (m.value === void 0) return m.code !== "ENOENT" && m.code !== "EINVAL";
  let F = process.platform === "win32" ? m.value : m.value.replace(/^\/{2,}/, "/");
  if (Fd(F)) return !0;
  let Z = process.platform === "win32" && /^[\\/](?![\\/])/.test(F);
  if (Z && mt(F)) return !0;
  let Q = Z ? Ei(rn(l).root, F) : F,
    ee = { trustedStart: !0, trustedRoot: l };
  if (sn(Q)) {
    let fe = Ci(l, Q);
    if (!mt(Q) && fe !== "" && !pd(fe) && !sn(fe)) return Gn(l, on(fe), 1, !1, ee);
    return Ai(Q) || nr(Q);
  }
  if (Ai(Q)) return !0;
  let te = Ci(l, en(r)),
    ge = !pd(te) && !sn(te);
  return Gn(ge ? l : en(r), [...(ge ? on(te) : []), ...on(Q)], 1, !1, ee);
}
function nr(r, l = {}) {
  return ud(r, l) || (mt(r) && ud(vt(r), l));
}
function Md(r) {
  let l = $n(r);
  return l !== null && !En(l);
}
function on(r) {
  return r.split(process.platform === "win32" ? /[\\/]+/ : /\/+/).filter(Boolean);
}
function Rr(r, l) {
  return Ai(r) && !(l && tr(r));
}
function pd(r) {
  return r === ".." || /^\.\.[\\/]/.test(r);
}
function Fd(r) {
  return process.platform === "win32" && /^[A-Za-z]:(?![\\/])/.test(r);
}
function Gn(
  r,
  l,
  m,
  F,
  {
    trustedStart: Z = !1,
    trustedRoot: Q = r,
    eisdirIsFolder: ee = !1,
    report: te,
    singleTry: ge = !1,
  } = {},
) {
  let fe = (nt) => {
      if (te !== void 0) te.unclassifiable = nt ?? "UNKNOWN";
      return !0;
    },
    be = (nt, ct) => {
      te?.chain?.push({ path: nt, dev: ct.dev, ino: ct.ino });
    },
    me = () => {
      if (te !== void 0) te.metLink = !0;
    },
    qe = Q.endsWith(ht) ? Q : Q + ht,
    Je = (nt) => Z && (nt === Q || nt.startsWith(qe)),
    ke = r;
  if (!Je(ke) && Rr(ke, F)) return !0;
  let Qe;
  for (let [nt, ct] of l.entries()) {
    if (ct === ".") continue;
    if (ct === "..") {
      ke = en(ke);
      continue;
    }
    let Le = Ei(ke, ct);
    if (!Je(Le) && Rr(Le, F)) return !0;
    let De = (ge ? Ti : Vn)(() => fd(Le, { bigint: !0 }));
    if (De.value === void 0) {
      if (De.code !== "ENOENT" && De.code !== "ENOTDIR") return fe(De.code);
      if (te !== void 0) te.endedMissing = !0;
      let pt = l.slice(nt + 1);
      if (process.platform !== "win32" && !Le.includes("??") && !pt.some((et) => et.includes("??"))) {
        let { root: et } = rn(Le),
          qt = on(Le.slice(et.length));
        for (let Lt of pt) {
          if (Lt === "..") qt.pop();
          else if (Lt !== ".") qt.push(Lt);
          if (Rr(et + qt.slice(0, nf).join(ht), F) && !Je(et + qt.join(ht))) return !0;
        }
        return !1;
      }
      let dt = Le;
      for (let et of pt)
        if (((dt = et === ".." ? en(dt) : et === "." ? dt : Ei(dt, et)), !Je(dt) && Rr(dt, F)))
          return !0;
      return !1;
    }
    let ut;
    if (De.value.isSymbolicLink()) {
      if ((me(), m >= cd)) return !0;
      let pt = (ge ? Ti : Vn)(() => Oi(Le));
      if (((ut = pt.value), ut === void 0)) return fe(pt.code);
    } else if (process.platform === "win32" && De.value.isDirectory()) {
      let pt = af(Le, ge);
      if (pt.kind === "junction") {
        if ((me(), m >= cd)) return !0;
        ut = pt.target;
      } else if (pt.kind === "directory") {
        (be(Le, De.value), (ke = Le));
        continue;
      } else if (
        ee !== !1 &&
        pt.kind === "error" &&
        pt.code === "EISDIR" &&
        (tr(Le)
          ? F && ee === "onAnyDrive"
          : (Qe ??= ee === "onAnyDrive" ? Ld(rn(Le).root) : Md(rn(Le).root)))
      ) {
        (be(Le, De.value), (ke = Le));
        continue;
      } else return fe(pt.kind === "absent" ? "ENOENT" : pt.code);
    } else {
      if (De.value.isDirectory()) be(Le, De.value);
      else if (te !== void 0 && !De.value.isFile()) te.special = Le;
      ke = Le;
      continue;
    }
    let gt = process.platform === "win32" ? ut : ut.replace(/^\/{2,}/, "/");
    if (!(Z && sn(gt) && !mt(gt) && Je(gt)) && Rr(gt, F)) return !0;
    let Ut = l.slice(nt + 1);
    if (Fd(gt)) return !0;
    if (sn(gt)) {
      if (Z && !mt(gt) && Je(gt))
        return Gn(Q, [...on(gt.slice(qe.length)), ...Ut], m + 1, F, {
          trustedStart: !0,
          trustedRoot: Q,
          eisdirIsFolder: ee,
          report: te,
          singleTry: ge,
        });
      let pt = rn(gt).root,
        dt = process.platform === "win32" && /^[\\/]$/.test(pt) ? rn(ke).root : pt;
      return Gn(dt, [...on(gt.slice(pt.length)), ...Ut], m + 1, F, {
        eisdirIsFolder: ee,
        report: te,
        singleTry: ge,
      });
    }
    return Gn(ke, [...on(gt), ...Ut], m + 1, F, {
      trustedStart: Je(ke),
      trustedRoot: Q,
      eisdirIsFolder: ee,
      report: te,
      singleTry: ge,
    });
  }
  return !1;
}
function rf(r) {
  let l = Vn(() => je(hd.native(r)));
  return { real: l.value, code: l.code };
}
function Tr(r) {
  return r != null && typeof r === "object" && "code" in r && typeof r.code === "string"
    ? r.code
    : void 0;
}
function Vn(r) {
  try {
    return { value: of(r) };
  } catch (l) {
    return { code: Tr(l) };
  }
}
function Ti(r) {
  try {
    return { value: r() };
  } catch (l) {
    return { code: Tr(l) };
  }
}
function of(r) {
  return sf(r, () => !0);
}
function sf(r, l) {
  for (let m = 0; ; m++)
    try {
      return r();
    } catch (F) {
      let Z = Tr(F);
      if (Z === void 0 || process.platform !== "win32" || !Rd.has(Z) || m >= Di - 1 || !l()) throw F;
      ((ld ??= new Int32Array(new SharedArrayBuffer(4))), Atomics.wait(ld, 0, 0, Mi));
    }
}
function Nd(r) {
  let l = Tr(r);
  return l === "EINVAL"
    ? { kind: "directory" }
    : l === "ENOENT"
      ? { kind: "absent" }
      : { kind: "error", code: l, error: r };
}
function af(r, l = !1) {
  let m,
    F = (l ? Ti : Vn)(() => {
      try {
        return Oi(r);
      } catch (Z) {
        throw ((m = Z), Z);
      }
    });
  return F.value !== void 0 ? { kind: "junction", target: F.value } : Nd(m);
}
async function Bt(r) {
  let l,
    m = await lf(async () => {
      try {
        return await Mg(r);
      } catch (F) {
        throw ((l = F), F);
      }
    });
  return m.value !== void 0 ? { kind: "junction", target: m.value } : Nd(l);
}
async function lf(r) {
  for (let l = 0; ; l++)
    try {
      return { value: await r() };
    } catch (m) {
      let F = Tr(m);
      if (F === void 0 || process.platform !== "win32" || !Rd.has(F) || l >= Di - 1) return { code: F };
      await M(Mi);
    }
}
function df(r) {
  return En(r) || le(r);
}
function uf(r) {
  return (
    mt(r) ||
    /[. :](?=[\\/]|$)/.test(r) ||
    r.split(/[\\/]/).some((l) => To(l) || To(l.slice(0, Math.max(0, l.indexOf(":")))))
  );
}
function Ie(r) {
  let l = (
    process.platform === "win32"
      ? /^(?:[\\/][\\/][?.][\\/]|[\\/]\?\?[\\/])(?=[A-Za-z]:[\\/])/
      : /^(?:\\\\[?.]\\|\\\?\?\\)(?=[A-Za-z]:[\\/])/
  ).exec(r);
  if (!l) return r;
  let m = r.slice(l[0].length),
    F = m.slice(2);
  return (l[0].includes("\\") && F.includes("/")) || uf(F) ? r : m;
}
function cf(r, l) {
  let m = Et(an(vt(an(r))));
  return l ? m.toLowerCase() : m;
}
function Lo(r, { foldCase: l, knownNotSuspect: m = !1, eisdirIsFolder: F, resolved: Z } = {}) {
  l ??= process.platform === "darwin" || process.platform === "win32";
  let Q = r,
    ee = Z?.get(Q);
  if (ee !== void 0) return l ? ee.toLowerCase() : ee;
  if (((r = Ie(r)), En(r) || le(r))) return cf(r, l);
  if (!m && nr(sn(r) ? r : vt(r), { eisdirIsFolder: F })) {
    let qe = Et(vt(r));
    return l ? qe.toLowerCase() : qe;
  }
  let te = vt(r),
    ge = [],
    fe = Ct(te),
    be = fe !== null;
  while (fe === null && en(te) !== te) (ge.unshift(Fg(te)), (te = en(te)), (fe = Ct(te)));
  fe = ge.length > 0 ? vt(fe ?? te, ...ge) : (fe ?? te);
  let me = Et(an(fe));
  if (be) Z?.set(Q, me);
  return l ? me.toLowerCase() : me;
}
function Sn(r, l, { alreadyComparable: m = !1, foldCase: F, resolved: Z } = {}) {
  let Q = m ? r : Lo(r, { foldCase: F, resolved: Z }),
    ee = m ? l : Lo(l, { foldCase: F, resolved: Z });
  if (Z?.has(r) && !Z.has(l)) Q = Lo(r, { foldCase: F });
  else if (Z?.has(l) && !Z.has(r)) ee = Lo(l, { foldCase: F });
  let te = Ci(Q, ee);
  return te === "" || (!sn(te) && te !== ".." && !te.startsWith(`..${ht}`));
}
function En(r) {
  return j(r);
}
function No(r) {
  return gd.test(r) || (r.includes("??") && gd.test(pf(r)));
}
function pf(r) {
  return Do.win32 ? Do.win32.normalize(r) : r;
}
var Ng,
  ki,
  od,
  Bg = 6,
  vd = 1024,
  xd = 4096,
  Po,
  Io,
  $g = "tengu_slate_plover",
  zr,
  Rd,
  Di = 4,
  Mi = 50,
  Cb,
  ld,
  Yg,
  Xg = "tengu_valiant_sparrow",
  vi,
  ef,
  Jr,
  cd = 40,
  nf = 3,
  gd;
var O = R(() => {
  ot();
  y();
  i();
  N();
  L();
  Si();
  yt();
  Ng =
    /^\/(?:dev\/fd|proc\/(?:self|thread-self|\d+)(?:\/task\/\d+)?\/(?:root|cwd|exe|fd|map_files))(?:\/|$)/i;
  ki = o({ value: void 0 }, (r) => {
    r.value = void 0;
  });
  od = {
    readAutoMaster: () => Dg("/etc/auto_master", "utf8"),
    homeIsOwnMount: () => {
      let r;
      try {
        r = nd("/home");
      } catch (l) {
        if (_(l)) return !0;
        throw l;
      }
      return r.dev !== nd("/Users").dev;
    },
  };
  ((Po = new Map()), (Io = new Map()));
  zr = {
    isMissing(r) {
      return !1;
    },
  };
  ((Rd = new Set(["EPERM", "EBUSY", "EACCES"])), (Cb = Mi * (Di - 1)));
  Yg = new Set([
    "node_modules",
    ".venv",
    "venv",
    "env",
    ".env",
    "virtualenv",
    ".tox",
    ".nox",
    ".direnv",
    "__pypackages__",
  ]);
  ef = [
    "usr/local",
    "usr/libexec/cups",
    "usr/share/snmp",
    "AppleInternal",
    "Applications",
    "Library",
    "Users",
    "Volumes",
    "cores",
    "home",
    "media",
    "mnt",
    "opt",
    "pkg",
    "private",
    "sw",
  ];
  Jr = /^\/mnt\/[a-z](?:\/|$)/i;
  gd = /^[\\/]\?\?[\\/]/;
});
var Ud = () => {};
function Hd(r) {
  Fi = r;
}
function Uo() {
  return Fi.isDiskless();
}
function Ni() {
  return Fi.isDisklessProcess();
}
function Xr(r) {
  try {
    return typeof r === "object" && r !== null && "name" in r && r.name === gf;
  } catch {
    return !1;
  }
}
var Fi,
  gf = "NoConfigHomeError";
var Wt = R(() => {
  Fi = { isDiskless: () => !1, isDisklessProcess: () => !1, reportBuilt: () => {} };
});
function qr(r) {
  if (r.length <= 32) {
    if (ff.test(r)) {
      let l = Number(r);
      return Number.isInteger(l) ? l : NaN;
    }
    if (hf.test(r)) return parseInt(r.replace(mf, ""), 10);
  }
  return;
}
function jt(r) {
  let l = String(r).trim();
  if (Sf.test(l)) return Math.round(parseFloat(l) * 1000);
  if (_f.test(l)) return NaN;
  return qr(l) ?? parseInt(l, 10);
}
var ff, hf, mf, Sf, _f;
var yn = R(() => {
  ((ff = /^[+-]?(\d+(\.\d*)?|\.\d+)[eE][+-]?\d+$/),
    (hf = /^[+-]?\d{1,3}([_,\u00A0\u202F ])\d{3}(?:\1\d{3})*$/),
    (mf = /[_,\u00A0\u202F ]/g),
    (Sf = /^\d+(\.\d+)?k$/i),
    (_f = /^[1-9]\d*(\.\d+)? ?(s|m|h|d|sec(ond)?s?|min(ute)?s?|h(ou)?rs?)$/i));
});
var Bd = () => {};
var rr;
var Zr = R(() => {
  rr = [
    ["claude-3-5-sonnet", "VERTEX_REGION_CLAUDE_3_5_SONNET"],
    ["claude-3-7-sonnet", "VERTEX_REGION_CLAUDE_3_7_SONNET"],
    ["claude-sonnet-4-5", "VERTEX_REGION_CLAUDE_4_5_SONNET"],
    ["claude-sonnet-4-6", "VERTEX_REGION_CLAUDE_4_6_SONNET"],
    ["claude-sonnet-5-5", "VERTEX_REGION_CLAUDE_5_5_SONNET"],
    ["claude-sonnet-5-6", "VERTEX_REGION_CLAUDE_5_6_SONNET"],
    ["claude-3-5-haiku", "VERTEX_REGION_CLAUDE_3_5_HAIKU"],
    ["claude-fable-5-1", "VERTEX_REGION_CLAUDE_FABLE_5_1"],
    ["claude-fable-5-2", "VERTEX_REGION_CLAUDE_FABLE_5_2"],
    ["claude-haiku-4-5", "VERTEX_REGION_CLAUDE_HAIKU_4_5"],
    ["claude-haiku-5-5", "VERTEX_REGION_CLAUDE_HAIKU_5_5"],
    ["claude-opus-4-1", "VERTEX_REGION_CLAUDE_4_1_OPUS"],
    ["claude-opus-4-5", "VERTEX_REGION_CLAUDE_4_5_OPUS"],
    ["claude-opus-4-6", "VERTEX_REGION_CLAUDE_4_6_OPUS"],
    ["claude-opus-4-7", "VERTEX_REGION_CLAUDE_4_7_OPUS"],
    ["claude-opus-4-8", "VERTEX_REGION_CLAUDE_4_8_OPUS"],
    ["claude-opus-5-5", "VERTEX_REGION_CLAUDE_5_5_OPUS"],
    ["claude-opus-5-6", "VERTEX_REGION_CLAUDE_5_6_OPUS"],
    ["claude-sonnet-4", "VERTEX_REGION_CLAUDE_4_0_SONNET"],
    ["claude-sonnet-5", "VERTEX_REGION_CLAUDE_5_SONNET"],
    ["claude-fable-5", "VERTEX_REGION_CLAUDE_FABLE_5"],
    ["claude-opus-4", "VERTEX_REGION_CLAUDE_4_0_OPUS"],
    ["claude-opus-5", "VERTEX_REGION_CLAUDE_5_OPUS"],
  ];
});
import { homedir as yf } from "os";
import { basename as Ub, dirname as Hb, join as bf, resolve as Wd } from "path";
function Fn() {
  return process.env.CLAUDE_CONFIG_DIR;
}
function or(r) {
  return process.env[r];
}
function Re(r) {
  let l = r === "CLAUDE_CONFIG_DIR" ? Fn() : process.env[r];
  if (l === void 0) return;
  let m = String(l).trim();
  return m ? m : void 0;
}
function sr(r) {
  return u(process.env[r]);
}
function Ho(r, l) {
  let m = o(new Map(), (Z) => Z.clear());
  function F() {
    let Z = l(),
      Q = m.get(Z);
    if (Q) return Q.value;
    let ee = r();
    return (m.set(Z, { value: ee }), ee);
  }
  return Object.assign(F, { cache: m });
}
function de() {
  return Uo() ? null : T();
}
function is(r) {
  let l = de();
  return l === null || r === null ? l === r : Wd(l) === Wd(r);
}
function Kd() {
  return process.env.CLAUDE_CODE_PROJECT_DIR_NAME;
}
function Ui(r) {
  if (!r || !kf.test(r) || vf.test(r)) return;
  return r;
}
function xf() {
  return `${Uo()}\x00${Fn() ?? ""}\x00${Kd() ?? ""}`;
}
function jd(r, l = process.argv) {
  let m = l.indexOf(r);
  if (m === -1) return !1;
  let F = l.indexOf("--");
  return F === -1 || m < F;
}
var T, kf, vf, Bo;
var h = R(() => {
  he();
  O();
  y();
  Ud();
  Wt();
  yn();
  Bd();
  Zr();
  he();
  T = Ho(() => (Fn() || bf(yf(), ".claude")).normalize("NFC"), Fn);
  ((kf = /^[A-Za-z0-9_-]{1,64}$/), (vf = /^(?:con|prn|aux|nul|com[0-9]|lpt[0-9])$/i));
  Bo = Ho(() => (Fn() || Uo() ? Ui(Kd()) : void 0), xf);
});
he();
import {
  appendFile as US,
  lstat as HS,
  mkdir as up,
  open as BS,
  rename as cp,
  stat as WS,
  symlink as KS,
  unlink as Sl,
} from "fs/promises";
import {
  basename as jS,
  dirname as Zn,
  isAbsolute as _p,
  join as cn,
  resolve as kl,
  sep as GS,
} from "path";
import { createHash as wo, randomBytes as $p, randomUUID as _t } from "crypto";
var Ko = 11,
  Ft = 12,
  Qn = 13;
function $o(r) {
  let l = new Set(
    (Array.isArray(r) ? r : []).map((m) => (Number.isInteger(m) && m >= 1 && m <= 255 ? m : 1)),
  );
  return l.size > 0 ? [...l] : [1];
}
var fi = "marker_only_not_a_tool_call",
  Vp = `s7vea2pk_${fi}`,
  Ny = `mcp__claude-device__cyejsg5p_${fi}`,
  zp = {
    financial_mcp: {
      name: `mcp__claude-device__cyejsg5p_inherited_${fi}`,
      event: "InheritedFinancialData",
    },
  },
  qp = "mcp__claude-device__map_display_v0",
  Uy = [
    Vp,
    "mcp__claude-device__s7vea2pk_tool",
    zp.financial_mcp.name,
    "mcp__claude-device__user_location_v0",
    qp,
    "mcp__claude-device__health_query_v0",
    "mcp__ehr__tool",
    "search_user_content",
  ];
var Fl = "refused.call";
var Nl = 0,
  Ul = 1,
  Jp = 2,
  Yp = 3,
  Xp = 4;
var Zp = 6,
  Qp = 7,
  eg = 8,
  tg = 9;
var ng = 1,
  rg = 2,
  og = 8;
function sg(r) {
  return Array.isArray(r) && r.length === 1 && [Zp, Qp, eg, tg].includes(r[0]);
}
function zo(r, l) {
  return Array.isArray(r) && r.length > 0 && r.length <= og && r.every((m) => ig(m) || (l && sg(m)))
    ? r
    : void 0;
}
function ig(r) {
  if (!Array.isArray(r)) return !1;
  let [l, m, F] = r;
  return r.length === 1
    ? [Nl, Ul, Jp, Yp, Xp].includes(l)
    : r.length === 3 && [Nl, Ul].includes(l) && m === 0 && [ng, rg].includes(F);
}
var ag = ["memory_preferences", "memory_profile", "memory_index", "memory"];
function Br(r) {
  return ag.some((l) => l === r);
}
function pn(r) {
  let l =
    r.tool_use_id !== void 0
      ? r.inner_call_index === void 0
        ? `call
${r.tool_use_id}
`
        : `call
${r.tool_use_id}
${r.inner_call_index}
${r.tool_name ?? ""}`
      : r.event_id !== void 0
        ? `event
${r.event_id}
${r.tool_name ?? ""}
${r.inner_call_index ?? ""}`
        : void 0;
  if (l === void 0) return;
  return [
    l,
    r.source?.type ?? "",
    r.source?.id ?? "",
    r.touched?.kind ?? "",
    r.touched?.id ?? "",
    r.touched?.action ?? "",
    r.touched?.to ?? "",
    ...(r.touched?.version !== void 0 ? [r.touched.version] : []),
    ...(r.touched?.previous_version !== void 0 ? [`previous ${r.touched.previous_version}`] : []),
    ...(r.touched?.created === !0 ? ["created"] : []),
    ...(r.touched?.resource_kind !== void 0 ? [r.touched.resource_kind] : []),
  ].join(`
`);
}
var Vo = [
    "clear",
    "fork",
    "branch",
    "background",
    "cloud",
    "teleport",
    "teammate",
    "launch",
    "subprocess",
    "resume",
    "import",
    "compact",
  ],
  Yo = ["claude_code_session", "unknown"];
function Jo(r) {
  return `${r.type}
${r.id ?? ""}
${r.via}
${r.started ?? ""}`;
}
function Xo(r, l) {
  return r.tool_name !== Fl && (l?.tool_name === Fl || (l?.carried === !0 && r.carried !== !0));
}
he();
function hi(r) {
  return r;
}
var Hl = "[\\w-]{1,63}",
  lg = new RegExp(`^${Hl}$`);
var By = new RegExp(`^a(?:${Hl}-)?[0-9a-f]{16}$`);
function qo(r) {
  return /^(?:agent-)?aside_chat-.*-history(?:\.jsonl)?$/.test(r);
}
var dg = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
function Bl(r, l) {
  let m = Buffer.from(l.replace(/-/g, ""), "hex"),
    F = wo("sha1").update(m).update(Buffer.from(r, "utf8")).digest();
  ((F[6] = (F[6] & 15) | 80), (F[8] = (F[8] & 63) | 128));
  let Z = F.subarray(0, 16).toString("hex");
  return `${Z.slice(0, 8)}-${Z.slice(8, 12)}-${Z.slice(12, 16)}-${Z.slice(16, 20)}-${Z.slice(20, 32)}`;
}
function Ne(r) {
  if (typeof r !== "string") return null;
  return dg.test(r) ? r : null;
}
var ug = "3ab19d7e-9f35-45c2-926e-75e271cc60b3";
function Wl() {
  let r = process.env.CLAUDE_CODE_REMOTE_SESSION_ID?.trim();
  return r ? Bl(r, ug) : null;
}
function cg() {
  return u(process.env.CLAUDE_CODE_CHILD_SESSION) && Wl() !== null && !Kl();
}
function Kl() {
  let r = process.argv ?? [],
    l = r.indexOf("--");
  return (
    r
      .slice(0, l === -1 ? void 0 : l)
      .some((F, Z) =>
        F === "--sdk-url" ? Boolean(r[Z + 1]) : F.startsWith("--sdk-url=") && F !== "--sdk-url=",
      ) ||
    (r[2] === "mcp" && r[3] === "serve")
  );
}
function jl() {
  let r = process.env.CLAUDE_CODE_REMOTE_ENVIRONMENT_TYPE?.trim() === "self_hosted" && !Kl();
  return (cg() || r) && !u(process.env.CLAUDE_CODE_DISABLE_NESTED_SESSION_ID) ? null : Wl();
}
A();
O();
h();
y();
var Vd = o(new Map(), (r) => r.clear()),
  Yb = o({}, (r) => {
    r.names = void 0;
  });
var zn = o({ isOpen: !1 }, (r) => {
    ((r.isOpen = !1), (r.putBack = void 0));
  }),
  Gd = o(new Map(), (r) => r.clear());
function Ef(r) {
  return process.env[r];
}
function $d(r, l) {
  if (l === void 0) {
    delete process.env[r];
    return;
  }
  process.env[r] = l;
}
function Cf(r) {
  return Ef(r.name) === r.theirs;
}
function Rf() {
  let r = [...Vd.values()];
  return zn.isOpen ? r : r.filter(Cf);
}
function bt(r, l) {
  if (zn.isOpen) return r();
  if (Vd.size === 0 && Gd.size === 0) return r();
  let m = Rf();
  if (m.length === 0 && Gd.size === 0) return r();
  let F = m.filter((Q) => Q.writer === void 0 || l === void 0 || !l(Q.writer)),
    Z = () => {
      for (let Q of F) $d(Q.name, Q.theirs);
    };
  ((zn.putBack = Z), (zn.isOpen = !0));
  try {
    for (let Q = F.length - 1; Q >= 0; Q--) $d(F[Q].name, F[Q].before);
    return r();
  } finally {
    try {
      Z();
    } finally {
      ((zn.isOpen = !1), (zn.putBack = void 0));
    }
  }
}
import { basename as Xd, dirname as Gi, join as Pf } from "path";
var wf;
function E() {
  return wf === !0;
}
class d {
  #e;
  #t;
  #n;
  #r;
  constructor(r) {
    this.#e = r;
  }
  of(r) {
    if (r === this.#n && this.#r !== void 0) return this.#r;
    let l = this.#t?.get(r);
    if (l === void 0) ((l = this.#e(r)), (this.#t ??= new WeakMap()), this.#t.set(r, l));
    if (r.livesWithProcess) ((this.#n = r), (this.#r = l));
    return l;
  }
}
A();
function zd(r) {
  return typeof r === "object" && r !== null;
}
function x(r, l) {
  return Af(r, l, Object.entries, !0);
}
function Af(r, l, m, F) {
  let Z = [];
  if (!Hi(r, l, Z)) return !1;
  let Q = new Map(),
    ee;
  while (Z.length > 0) {
    let te = Z.pop(),
      ge = Z.pop(),
      fe = Q.get(ge);
    if (fe === te) continue;
    if (fe === void 0) Q.set(ge, te);
    else {
      if (!F) return !1;
      ee ??= new Map();
      let ke = ee.get(ge) ?? new Set();
      if (ke.has(te)) continue;
      ee.set(ge, ke.add(te));
    }
    if (!Tf(ge, te)) return !1;
    let be = Object.keys(ge),
      me = Object.keys(te);
    if (be.length === me.length && be.every((ke, Qe) => ke === me[Qe])) {
      for (let ke of be) if (!Hi(Reflect.get(ge, ke), Reflect.get(te, ke), Z)) return !1;
      continue;
    }
    let qe = new Map(m(te)),
      Je = m(ge);
    if (Je.length !== qe.size) return !1;
    for (let [ke, Qe] of Je) if (!qe.has(ke) || !Hi(Qe, qe.get(ke), Z)) return !1;
  }
  return !0;
}
function Hi(r, l, m) {
  if (zd(r) && zd(l)) return (m.push(r, l), !0);
  return r === l;
}
function Tf(r, l) {
  if (Array.isArray(r) || Array.isArray(l))
    return Array.isArray(r) && Array.isArray(l) && r.length === l.length;
  return qd(r) && qd(l);
}
function qd(r) {
  let l = Object.getPrototypeOf(r);
  return l === Object.prototype || l === null;
}
he();
class Bi {
  walked = new Map();
  folderIsLink = new Map();
  managedMcp = null;
  clearWalk() {
    (this.walked.clear(), this.folderIsLink.clear());
  }
  noteWalked(r, l, m) {
    if (!this.walked.has(r)) {
      let F = m();
      this.walked.set(r, F === null ? null : { link: F, read: l });
    }
  }
  forgetWalked(r) {
    this.walked.delete(r);
  }
  linkOf(r) {
    return this.walked.get(r)?.link ?? null;
  }
  isLinked(r) {
    return this.linkOf(r) !== null;
  }
  all() {
    return [...this.walked.values(), this.managedMcp].filter((r) => r !== null);
  }
}
function as({ file: r, folder: l, linked: m, posix: F }) {
  if (!F) return "not_evaluated";
  if (r === void 0 || l === void 0) return m ? "symlinked" : "unknown";
  if (r.uid !== 0 || l.uid !== 0) return "not_admin_owned";
  let Z = r.mode | l.mode;
  if ((Z & 2) !== 0) return "other_writable";
  if ((Z & 16) !== 0) return "group_writable";
  return m ? "symlinked" : "protected";
}
function ls({ file: r, folder: l, euid: m, groups: F, posix: Z }) {
  if (!Z || m === void 0) return;
  if (m === 0) return !0;
  let Q = [r, l].filter((te) => te !== void 0),
    ee = Q.map((te) => {
      if (te.uid === m || (te.mode & 2) !== 0) return !0;
      if ((te.mode & 16) === 0) return !1;
      return te.gid === void 0 ? void 0 : F().includes(te.gid);
    });
  if (ee.includes(!0)) return !0;
  return Q.length < 2 || ee.includes(void 0) ? void 0 : !1;
}
class Wi {
  documents = new Map();
  folderOwners = new Map();
  siblingRecords = new Map();
  setsOrgPin = !1;
  clear() {
    (this.documents.clear(),
      this.folderOwners.clear(),
      this.siblingRecords.clear(),
      (this.setsOrgPin = !1));
  }
  note(r, l) {
    this.documents.set(r, l);
  }
  all() {
    return [...this.documents];
  }
}
function Jd() {
  return {
    answers: null,
    computed: null,
    pass: Promise.resolve(),
    queuedFor: void 0,
    isAnnouncing: !1,
    askedOf: "",
    askedAbout: null,
    visited: [],
    unsettled: new Set(),
  };
}
class ji {
  holders = 0;
  tiers;
  baseline;
  lingering;
  tier(r) {
    if (this.holders === 0 && this.lingering !== void 0) {
      let l = this.lingering();
      if (l === void 0) this.lingering = void 0;
      this.tiers = l;
    }
    return this.tiers?.get(r);
  }
  engage(r, l) {
    let m;
    if (this.holders === 0) {
      let Z = r(),
        Q = l?.() ?? Z;
      if (this.lingering !== void 0)
        ((m = { tiers: this.tiers, lingering: this.lingering }), (this.lingering = void 0));
      ((this.tiers = Z), (this.baseline = Q));
    }
    this.holders++;
    let F = !1;
    return {
      release: () => {
        if (F) return { last: !1 };
        if (((F = !0), this.holders--, this.holders > 0)) return { last: !1 };
        return (
          (this.tiers = void 0),
          (this.lingering = void 0),
          (this.baseline = void 0),
          { last: !0 }
        );
      },
      abandon: () => {
        if (F) return;
        if (((F = !0), this.holders--, this.holders === 0))
          ((this.tiers = m?.tiers), (this.lingering = m?.lingering), (this.baseline = void 0));
      },
    };
  }
  whileLive(r) {
    let l = this.tiers,
      m = this.lingering;
    ((this.tiers = void 0), (this.lingering = void 0));
    try {
      return r();
    } finally {
      ((this.tiers = l), (this.lingering = m));
    }
  }
  baselineTier(r) {
    return this.baseline?.get(r);
  }
  differingTiers(r) {
    return this.baseline === void 0 ? [] : Of(this.baseline, r);
  }
  rebaseline(r, l) {
    if (this.baseline === void 0) return;
    let m = new Map(this.baseline);
    for (let F of l) {
      let Z = r.get(F);
      if (Z === void 0) m.delete(F);
      else m.set(F, Z);
    }
    this.baseline = m;
  }
  linger(r, l) {
    if (this.holders === 0) ((this.tiers = r), (this.lingering = l), (this.baseline = void 0));
  }
  isHeld() {
    return this.holders > 0;
  }
}
function Ki(r) {
  return r !== null && Object.keys(r).length === 0 ? null : r;
}
function Yd(r) {
  return {
    ...r,
    settings: Ki(r.settings),
    unfiltered: Ki(r.unfiltered),
    ...(r.legacy !== void 0 && { legacy: Ki(r.legacy) }),
  };
}
function Of(r, l) {
  return [...r.keys(), ...[...l.keys()].filter((m) => !r.has(m))].filter((m) => {
    let F = r.get(m),
      Z = l.get(m);
    return !x(F && Yd(F), Z && Yd(Z));
  });
}
var ir = ["forceLoginOrgUUID", "forceLoginMethod", "forceLoginGatewayUrl"];
class Te {
  mergedSettings = null;
  perSource = new Map();
  resolvingPolicyForLegacyLocalSettings = !1;
  parsedFiles = new Map();
  lastParses = new Map();
  readBefore = new Set();
  failedAtFirstRead = new Set();
  lastReadSettings = new Map();
  settingsInForce = new Map();
  heldParses = new Map();
  keptCopiesServed = new Set();
  failedRereads;
  firstReads = new Map();
  ownWritesBeforeFirstCheck = new Map();
  firstReadsChecked = !1;
  hasGivenSettings = new Map();
  readsDisagreed = !1;
  comparison;
  namesLastListed = new Map();
  listingFailed = !1;
  isChangeNoticeWithheld = !1;
  hasStateSubscriber = !1;
  managedDocumentLinks = new Bi();
  managedFileProtections = new Wi();
  folderListings = new Map();
  rawFolderListings = new Map();
  frozenMembership = void 0;
  policyLayerEpoch = 0;
  managedReread = void 0;
  managedRereadGaveUp = !1;
  managedFileReads = new Map();
  primedFiles = new Set();
  policyWalks = 0;
  walkedFolders = new Map();
  policy = {};
  lastPolicyEnvComposition = null;
  lastLowerSourceLockNotices = [];
  isLoadingFromDisk = !1;
  autoModeUntrustedSourceWarned = !1;
  parentLeftOutReason = null;
  autoModeHostedSourcesWarned = new Set();
  changed = p();
  saveFailed = p();
  internalWrites = new Map();
  hookBlockedFiles = new Set();
  hookVerdictRuns = new Map();
  configChangeGate;
  enabledSources;
  inlineFlagParse;
  repoTierFreeze;
  isProjectFileSynced;
  projectHooksBeforeSync = new Map();
  pinnedSandboxes;
  projectTiersAtLaunch = new Map();
  rootHooksAtLaunch = new Map();
  folderSettingsOf;
  openedFolder = void 0;
  subfolders = new Map();
  subfolderOrigin;
  subfolderVariables = new Set();
  commitAtStart;
  watchedFolderSettings;
  wasThinClient = !1;
  mergeWithProjectAtLaunch;
  userEnvAtFirstRead;
  constructor(r) {
    ((this.repoTierFreeze = r?.repoTierFreeze ?? new ji()),
      (this.userEnvAtFirstRead = r?.userEnvAtFirstRead),
      (this.pinnedSandboxes = r?.pinnedSandboxes ?? new Map()));
  }
  hookedMerge = Jd();
  pluginBase;
  userBase = {};
  pluginAgentSettingProvider;
  subagentStatusLinePluginContext;
  epoch = 0;
  systemSpaceServingLogged = !1;
  systemAttestationContradicted = !1;
  backendReadResetTail = Promise.resolve();
  backgroundWorkTail = Promise.resolve();
  invalidated = p();
  pluginBaseLoaded = !1;
  primer;
  lastSeededUserLayer;
  localStoreProbes = new Zd();
  retained = new Map();
  retainedListings = new Map();
  noteRead(r, l, m) {
    let F = l.settings === null ? l.errors.find((Z) => Z.errorClass === "unreadable") : void 0;
    if (!this.hasStateSubscriber) {
      let Z = If(l),
        Q = !this.settingsInForce.has(r) || x(Z, this.settingsInForce.get(r));
      this.settingsInForce.set(r, Q ? Z : null);
    }
    if (F !== void 0) {
      let Z = !this.readBefore.has(r);
      if (!Z || !this.failedAtFirstRead.has(r)) this.failedRereads?.count(F, m, Z);
      if (Z) this.failedAtFirstRead.add(r);
      if (F.errno === "ERR_FILE_TOO_LARGE") this.lastReadSettings.delete(r);
      return;
    }
    if ((this.failedAtFirstRead.delete(r), this.keptCopiesServed.delete(r), l.settings === null))
      this.lastReadSettings.delete(r);
    else this.lastReadSettings.set(r, l.settings);
    if (l.loadState === "absent") this.readBefore.delete(r);
    else this.readBefore.add(r);
  }
  settingsAtLastRead(r) {
    return this.lastReadSettings.get(r);
  }
  noteSaved(r, l) {
    (this.keptCopiesServed.delete(r), this.lastReadSettings.set(r, l));
  }
  forgetLastRead(r) {
    return (this.lastReadSettings.delete(r), this.keptCopiesServed.delete(r));
  }
  noteKeptCopyServed(r) {
    this.keptCopiesServed.add(r);
  }
  noteFirstRead(r, l) {
    if (!this.firstReadsChecked && !this.firstReads.has(r)) this.firstReads.set(r, l);
  }
  noteReadFromDisk(r, l) {
    let m = this.hasGivenSettings.get(r);
    if (m === void 0 || l) ((this.readsDisagreed ||= m === !1), this.hasGivenSettings.set(r, l));
    else if (m)
      if (this.comparison === void 0) this.readsDisagreed = !0;
      else this.comparison.lostAFile = !0;
  }
  noteFolderListed(r, l) {
    let m = new Set(l === "failed" ? [] : l);
    for (let Z of this.hasGivenSettings.keys())
      if (Gi(Z) === r && !m.has(Xd(Z))) this.noteReadFromDisk(Z, !1);
    let F = this.namesLastListed.get(r);
    if (F !== void 0)
      for (let Z of m) {
        let Q = Pf(r, Z);
        if (!F.has(Z) && !this.hasGivenSettings.has(Q)) this.hasGivenSettings.set(Q, !1);
      }
    (this.namesLastListed.set(r, m), (this.listingFailed ||= l === "failed"));
  }
  takeMisread(r) {
    if (this.mergedSettings !== null && !this.readsDisagreed && !this.listingFailed) return !1;
    let l = { lostAFile: !1 };
    this.comparison = l;
    let m = this.listingFailed;
    this.listingFailed = !1;
    try {
      (this.invalidateAll(), r());
    } catch (Z) {
      throw ((this.listingFailed ||= m), Z);
    } finally {
      this.comparison = void 0;
    }
    if (l.lostAFile) return (this.invalidateAll(), !1);
    let F = this.readsDisagreed;
    if (((this.readsDisagreed = !1), this.listingFailed)) this.invalidateAll();
    return F;
  }
  managedRereadInFlight() {
    return this.managedReread;
  }
  beginManagedReread(r) {
    this.managedReread = r;
  }
  releaseManagedReread(r) {
    if (this.managedReread === r) this.managedReread = void 0;
  }
  giveUpManagedReread() {
    this.managedRereadGaveUp = !0;
  }
  managedRereadGivenUp() {
    return this.managedRereadGaveUp;
  }
  noteRawFolderListing(r, l) {
    let m = this.rawFolderListings.get(r),
      F = new Set(m?.names),
      Z = m?.common,
      Q = Z;
    if (l !== "failed") {
      let ee = l === "absent" ? [] : l;
      for (let te of ee) F.add(te);
      Q = new Set(Z === void 0 ? ee : ee.filter((te) => Z.has(te)));
    }
    this.rawFolderListings.set(r, { names: F, common: Q, failed: (m?.failed ?? !1) || l === "failed" });
  }
  rawFolderListing(r) {
    return this.rawFolderListings.get(r);
  }
  frozenFolderMembership(r) {
    let l = this.frozenMembership?.get(r);
    if (l === void 0) return;
    return c([...l, ...(this.rawFolderListings.get(r)?.names ?? [])]).sort();
  }
  freezeManagedFolderMembership(r) {
    let l = new Map();
    for (let m of c([...this.rawFolderListings.keys(), ...this.folderListings.keys(), ...r.keys()]))
      l.set(
        m,
        c([
          ...(this.rawFolderListings.get(m)?.names ?? []),
          ...(this.primedFolderListing(m) ?? []),
          ...(r.get(m) ?? []),
        ]).sort(),
      );
    ((this.frozenMembership = l), this.dropDerivedCaches("policySettings"));
  }
  installRereadPolicyDocument(r, l) {
    (this.parsedFiles.set(r, l),
      this.noteReadFromDisk(r, l.settings !== null),
      this.primedFiles.delete(r),
      this.managedDocumentLinks.forgetWalked(r),
      this.dropDerivedCaches("policySettings"));
  }
  noteOwnWrite(r, l) {
    if (!this.firstReadsChecked)
      this.ownWritesBeforeFirstCheck.set(r, {
        writes: (this.ownWritesBeforeFirstCheck.get(r)?.writes ?? 0) + 1,
        contentHash: l,
      });
  }
  withdrawOwnWrite(r) {
    let l = this.ownWritesBeforeFirstCheck.get(r);
    if (l !== void 0 && l.writes > 1)
      this.ownWritesBeforeFirstCheck.set(r, { ...l, writes: l.writes - 1 });
    else this.ownWritesBeforeFirstCheck.delete(r);
  }
  forgetFirstReads({ checkAgain: r = !1 } = {}) {
    if ((this.firstReads.clear(), this.ownWritesBeforeFirstCheck.clear(), r))
      ((this.firstReadsChecked = !1),
        this.hasGivenSettings.clear(),
        this.namesLastListed.clear(),
        (this.readsDisagreed = !1),
        (this.listingFailed = !1),
        (this.isChangeNoticeWithheld = !1),
        this.readBefore.clear(),
        this.failedAtFirstRead.clear(),
        this.lastReadSettings.clear(),
        this.settingsInForce.clear(),
        this.keptCopiesServed.clear(),
        this.projectTiersAtLaunch.clear(),
        this.rootHooksAtLaunch.clear());
  }
  setPluginBase(r) {
    ((this.pluginBase = r), (this.pluginBaseLoaded = !0));
  }
  setUserBase(r) {
    ((this.userBase = r), (this.mergedSettings = null));
  }
  clearPluginBase() {
    ((this.pluginBase = void 0),
      (this.pluginAgentSettingProvider = void 0),
      (this.subagentStatusLinePluginContext = void 0));
  }
  invalidateAll(r) {
    if (
      (this.epoch++,
      (this.mergedSettings = null),
      this.perSource.clear(),
      this.parsedFiles.clear(),
      this.managedDocumentLinks.clearWalk(),
      this.managedFileProtections.clear(),
      this.primedFiles.clear(),
      (this.policyWalks = 0),
      this.walkedFolders.clear(),
      this.folderListings.clear(),
      this.rawFolderListings.clear(),
      (this.frozenMembership = void 0),
      this.policyLayerEpoch++,
      (this.managedReread = void 0),
      (this.managedRereadGaveUp = !1),
      (this.policy = {}),
      r?.userLayer === "retain" && E() && this.primer !== void 0)
    ) {
      for (let [l, m] of this.retained) (this.parsedFiles.set(l, m.parsed), this.primedFiles.add(l));
      for (let [l, m] of this.retainedListings) this.folderListings.set(l, m.names);
    } else (this.retained.clear(), this.retainedListings.clear());
    for (let [l, m] of this.heldParses) this.parsedFiles.set(l, m);
    this.invalidated.emit();
  }
  withHeldParses(r, l) {
    let m = this.heldParses;
    this.heldParses = r;
    try {
      l();
    } finally {
      this.heldParses = m;
    }
  }
  invalidatePolicyLayer() {
    ((this.mergedSettings = null),
      this.perSource.delete("policySettings"),
      this.perSource.delete("localSettings"),
      (this.policy = {}),
      (this.frozenMembership = void 0),
      (this.managedReread = void 0),
      this.policyLayerEpoch++);
  }
  invalidateFlagSource() {
    this.perSource.delete("flagSettings");
  }
  invalidateProjectSources() {
    ((this.mergedSettings = null),
      this.perSource.delete("projectSettings"),
      this.perSource.delete("localSettings"));
  }
  onInvalidate(r) {
    return this.invalidated.subscribe(r);
  }
  seedParsedFile(r, l, m, F) {
    if (F !== this.epoch) return !1;
    let Z = this.parsedFiles.get(r),
      Q = Z !== void 0 && $i(Z, m),
      ee = !Q,
      te = Q ? Z : m;
    if (
      (this.parsedFiles.set(r, te), this.noteRead(r, te, l === "policySettings"), l === "userSettings")
    )
      this.lastSeededUserLayer = { path: r, parsed: te };
    if (ee || this.primedFiles.has(r)) this.primedFiles.add(r);
    let ge = this.retained.get(r);
    if (ge !== void 0) ge.parsed = te;
    if (ee) this.dropDerivedCaches(l);
    return !0;
  }
  walkReadDiffers(r, l) {
    let m = this.parsedFiles.get(r);
    return m !== void 0 && !this.primedFiles.has(r) && !x(m, l);
  }
  unseedParsedFile(r, l, m) {
    if (m !== this.epoch) return;
    if (
      (this.retained.delete(r),
      !this.primedFiles.has(r) || (l === "policySettings" && this.policyWalks > 0))
    )
      return;
    (this.primedFiles.delete(r), this.parsedFiles.delete(r), this.dropDerivedCaches(l));
  }
  dropDerivedCaches(r) {
    if ((this.perSource.delete(r), (this.mergedSettings = null), r === "policySettings"))
      ((this.policy = {}), this.perSource.delete("localSettings"));
  }
  primedFolderListing(r) {
    return E() ? this.folderListings.get(r) : void 0;
  }
  folderListingForPolicyWalk(r) {
    if (!E()) return;
    this.policyWalks++;
    let l = this.folderListings.get(r);
    if (!this.walkedFolders.has(r) || l !== void 0) this.walkedFolders.set(r, l ?? null);
    return l;
  }
  noteWalkListing(r, l) {
    if (!E()) return;
    this.walkedFolders.set(r, l);
  }
  get policyWalkCount() {
    return this.policyWalks;
  }
  policyInstallVerdict(r, l, m) {
    let F = this.parsedFiles.get(r);
    if (F === void 0 || $i(F, l)) return "install";
    if (!this.primedFiles.has(r)) return "raced";
    if (this.policyWalks === 0) return "install";
    return this.policyWalks > m ? "raced" : "deferred";
  }
  folderInstallVerdict(r, l, m) {
    if (!this.walkedFolders.has(r)) return this.hasParsedDropInOutside(r, l) ? "raced" : "install";
    let F = this.walkedFolders.get(r);
    if (F !== null && F !== void 0 && x(F, l)) return "install";
    return this.policyWalks > m ? "raced" : "deferred";
  }
  seedFolderListing(r, l, m) {
    if (m !== this.epoch) return !1;
    let F = this.folderListings.get(r);
    this.folderListings.set(r, l);
    let Z = this.retainedListings.get(r);
    if (Z !== void 0) Z.names = l;
    if (F !== void 0 && !x(F, l)) this.dropDerivedCaches("policySettings");
    return !0;
  }
  walkReadManagedFileIn(r, l) {
    for (let [m, F] of this.parsedFiles)
      if (
        !m.includes("\x00") &&
        !this.primedFiles.has(m) &&
        (F.settings !== null || F.errors.length > 0) &&
        (m === r || Gi(m) === l)
      )
        return !0;
    return !1;
  }
  walkRead(r) {
    return this.parsedFiles.has(r) && !this.primedFiles.has(r);
  }
  parsedDropInNames(r) {
    let l = [];
    for (let m of this.parsedFiles.keys())
      if (!m.includes("\x00") && !this.primedFiles.has(m) && Gi(m) === r) l.push(Xd(m));
    return l;
  }
  hasParsedDropInOutside(r, l) {
    let m = new Set(l);
    return this.parsedDropInNames(r).some((F) => !m.has(F));
  }
  clearFolderListing(r, l) {
    if (l !== this.epoch) return;
    if ((this.retainedListings.delete(r), !this.folderListings.has(r) || this.walkedFolders.has(r)))
      return;
    (this.folderListings.delete(r), this.dropDerivedCaches("policySettings"));
  }
  retainLayer(r, l) {
    let m = this.parsedFiles.get(r),
      F = { parsed: m !== void 0 && $i(m, l) ? m : l };
    return (
      this.retained.set(r, F),
      () => {
        if (this.retained.get(r) === F) this.retained.delete(r);
      }
    );
  }
  dropRetainedLayer(r) {
    this.retained.delete(r);
  }
  retainFolderListing(r, l) {
    let m = { names: l };
    return (
      this.retainedListings.set(r, m),
      () => {
        if (this.retainedListings.get(r) === m) this.retainedListings.delete(r);
      }
    );
  }
}
class Zd {
  ownerUidsByRoot = new Map();
  checkoutsByStart = new Map();
  realHomeDir = void 0;
  canonicalRootOwnerUids(r, l) {
    let m = this.ownerUidsByRoot.get(r);
    if (m !== void 0) return m;
    let F = l(r);
    return (this.ownerUidsByRoot.set(r, F), F);
  }
  hasCanonicalRootOwnerUids(r) {
    return this.ownerUidsByRoot.has(r);
  }
  primeCanonicalRootOwnerUids(r, l) {
    if (this.ownerUidsByRoot.has(r)) return !1;
    return (this.ownerUidsByRoot.set(r, l), !0);
  }
  clearCanonicalRootOwnerUids() {
    this.ownerUidsByRoot.clear();
  }
  rememberedCheckouts(r, l) {
    let m = this.checkoutsByStart.get(r) ?? l(r);
    if (m === void 0) return new Map();
    return (this.checkoutsByStart.set(r, m), m);
  }
  forgetRememberedCheckouts() {
    this.checkoutsByStart.clear();
  }
  normalizedRealHomeDir(r) {
    return ((this.realHomeDir ??= r()), this.realHomeDir);
  }
  clearNormalizedRealHomeDir() {
    this.realHomeDir = void 0;
  }
}
var Vi = new d(() => new Te());
function If(r) {
  return r.errors.some((l) => l.errorClass === "unreadable")
    ? null
    : { settings: r.settings ?? {}, errors: r.errors, privacyOptOuts: r.privacyOptOuts };
}
function $i(r, l) {
  return x(
    { ...r, fileOwner: void 0, ignoredValues: void 0 },
    { ...l, fileOwner: void 0, ignoredValues: void 0 },
  );
}
y();
var Lf = o({ value: !1 }, (r) => {
    r.value = !1;
  }),
  Df = o({ value: void 0 }, (r) => {
    r.value = void 0;
  }),
  Mf = o({ value: void 0 }, (r) => {
    r.value = void 0;
  }),
  Ff = o({ value: null }, (r) => {
    r.value = null;
  });
function Wo() {
  return {
    sent: new Set(),
    rejected: new Set(),
    declaredTools: void 0,
    noChannelTools: void 0,
    turnDeniedTools: void 0,
    declaredToolsDecided: !1,
    leadingTools: void 0,
    nameOnlyAnnouncements: new Set(),
    surfacedOnWire: new Set(),
    definedByValue: new Set(),
    modelsLoadingByValue: void 0,
    toolsToDefine: new Set(),
    browserToolDropsBan: !1,
    inlineToolsRefusal: { rejectedHeader: void 0, announcementsByName: new Set() },
    advisorHeld: void 0,
    heldRemoteDeviceTools: void 0,
    declaredLookups: new Set(),
    declaresWait: void 0,
    wireShapeSeed: void 0,
    webSearchHistoryRejected: !1,
    mediaItemCap: void 0,
    refusedToolSchemas: new Map(),
    offInPlainMode: new Set(),
    replayedThinkingAcceptedBy: new Set(),
    nameOnlyEntries: { held: new Set(), refused: !1, reported: void 0 },
    toolOffers: void 0,
  };
}
function Nf(r, l) {
  for (let m of l.sent) Bf(r, m);
  for (let m of l.rejected) qi(r, m);
  r.wireShapeSeed = l;
}
function zi(r) {
  let l = Wo();
  if (
    ((l.declaredTools = r.declaredTools),
    (l.noChannelTools = r.noChannelTools),
    (l.turnDeniedTools = r.turnDeniedTools),
    (l.declaredToolsDecided = r.declaredToolsDecided),
    (l.leadingTools = r.leadingTools),
    (l.modelsLoadingByValue = r.modelsLoadingByValue),
    (l.advisorHeld = r.advisorHeld),
    (l.heldRemoteDeviceTools = r.heldRemoteDeviceTools),
    (l.declaredLookups = new Set(r.declaredLookups)),
    (l.declaresWait = r.declaresWait),
    r.wireShapeSeed !== void 0)
  )
    Nf(l, r.wireShapeSeed);
  for (let Z of r.offInPlainMode) (qi(l, Z), l.offInPlainMode.add(Z));
  let { rejectedHeader: m, announcementsByName: F } = r.inlineToolsRefusal;
  if (m !== void 0) Uf(l, m);
  (Hf(l, F),
    (l.webSearchHistoryRejected = r.webSearchHistoryRejected),
    (l.mediaItemCap = r.mediaItemCap));
  for (let [Z, Q] of r.refusedToolSchemas) l.refusedToolSchemas.set(Z, Q);
  return (
    (l.nameOnlyEntries.refused = r.nameOnlyEntries.refused),
    (l.nameOnlyEntries.reported = r.nameOnlyEntries.reported),
    (l.toolOffers = r.toolOffers),
    l
  );
}
function Uf(r, l) {
  (qi(r, l), (r.inlineToolsRefusal.rejectedHeader = l));
}
function Hf(r, l) {
  for (let m of l) (r.inlineToolsRefusal.announcementsByName.add(m), r.nameOnlyAnnouncements.add(m));
}
function Bf(r, l) {
  if (!r.rejected.has(l)) r.sent.add(l);
}
function qi(r, l) {
  (r.sent.delete(l), r.rejected.add(l));
}
ot();
class Ji {
  judge;
  held = new Map();
  untrusted = new Map();
}
class Yi {
  spawner = void 0;
  pairings = new Map();
  mainEnsureInFlight = !1;
  mainSlotBlocked = !1;
  mainStopped = !1;
  notesByTool = void 0;
  mainPointers = new Map();
  mainBlockedTypes = new Set();
  mainAtGate = new Set();
  allPairings() {
    return [...this.pairings.values()].flat();
  }
}
class Xi {
  #e = Wo();
  #t = void 0;
  #n;
  toolsUsed = void 0;
  stickyBetas() {
    return this.#e;
  }
  unlatchStickyBetas() {
    this.#e = zi(this.#e);
  }
  atisLatch() {
    return this.#t;
  }
  replaceAtisLatch(r) {
    ((this.#t = r), this.#n?.(r));
  }
  watchAtisLatch(r) {
    this.#n = r;
  }
  reset() {
    ((this.#e = Wo()), (this.#t = void 0), this.toolsUsed?.clear());
  }
}
var Zi = { inputTokens: 0, outputTokens: 0, cacheReadInputTokens: 0, cacheCreationInputTokens: 0 };
function qn(r) {
  let l = Object.create(null);
  return Object.assign(l, r);
}
function Qd(r) {
  let l = qn();
  for (let [m, F] of Object.entries(r)) l[m] = { ...F };
  return l;
}
class Qi {
  #e = 0;
  #t = 0;
  #n = 0;
  #r = 0;
  #o = Date.now();
  #s = void 0;
  #i = 0;
  #a = 0;
  #l = 0;
  #f = Zi;
  #c = 0;
  #d = 0;
  #p = new Map();
  #u = Zi;
  #g = !1;
  #m = 0;
  #_ = 0;
  #h = qn();
  #S = void 0;
  #k = null;
  #y = null;
  #b = null;
  spendRecorded = p();
  safetyStopRecorded = p();
  totalCostUSD() {
    return this.#e;
  }
  restoredCostUSD() {
    return this.#l;
  }
  restoredTokens() {
    return this.#f;
  }
  sideQueryCostUSD() {
    return this.#c;
  }
  modelCallCostUSD() {
    return this.#d;
  }
  agentSpend(r) {
    return this.#p.get(r);
  }
  totalAPIDuration() {
    return this.#t;
  }
  totalAPIDurationWithoutRetries() {
    return this.#n;
  }
  totalToolDuration() {
    return this.#r;
  }
  totalDuration() {
    return Math.max(0, Date.now() - this.#o);
  }
  sessionStartTime() {
    return this.#s ?? this.#o;
  }
  totalLinesAdded() {
    return this.#i;
  }
  totalLinesRemoved() {
    return this.#a;
  }
  hasUnknownModelCost() {
    return this.#g;
  }
  safetyStops() {
    return this.#m;
  }
  safetyStopsEver() {
    return this.#_;
  }
  modelUsage() {
    return this.#h;
  }
  usageForModel(r) {
    return this.#h[r];
  }
  trackUsageSinceLastResult() {
    this.#S ??= qn();
  }
  usageSinceLastResult() {
    return this.#S;
  }
  takeUsageSinceLastResult() {
    let r = this.#S;
    if (r !== void 0) this.#S = qn();
    return r;
  }
  totalInputTokens() {
    return this.#v("inputTokens");
  }
  totalOutputTokens() {
    return this.#v("outputTokens");
  }
  totalCacheReadInputTokens() {
    return this.#v("cacheReadInputTokens");
  }
  totalCacheCreationInputTokens() {
    return this.#v("cacheCreationInputTokens");
  }
  totalWebSearchRequests() {
    return this.#v("webSearchRequests");
  }
  #v(r) {
    let l = 0;
    for (let m of Object.values(this.#h)) l += m[r];
    return l;
  }
  recordApiDuration(r, l) {
    ((this.#t += r), (this.#n += l));
  }
  spentTokens() {
    return this.#u;
  }
  recordSpentTokens(r) {
    let l = this.#u;
    ((this.#u = {
      inputTokens: l.inputTokens + r.inputTokens,
      outputTokens: l.outputTokens + r.outputTokens,
      cacheReadInputTokens: l.cacheReadInputTokens + r.cacheReadInputTokens,
      cacheCreationInputTokens: l.cacheCreationInputTokens + r.cacheCreationInputTokens,
    }),
      this.spendRecorded.emit());
  }
  recordCost(r, l, m) {
    ((this.#h[m] = l), (this.#e += r), this.spendRecorded.emit());
  }
  recordSideQueryCost(r) {
    if (Number.isFinite(r) && r >= 0) ((this.#c += r), this.spendRecorded.emit());
  }
  recordModelCallCost(r) {
    if (Number.isFinite(r) && r >= 0) this.#d += r;
  }
  replaceAgentSpend(r, l) {
    this.#p.set(r, l);
  }
  recordToolDuration(r) {
    this.#r += r;
  }
  recordLinesChanged(r, l) {
    ((this.#i += r), (this.#a += l));
  }
  markUnknownModelCost() {
    this.#g = !0;
  }
  recordSafetyStop() {
    ((this.#m += 1), (this.#_ += 1), this.safetyStopRecorded.emit());
  }
  zeroDurationsAndCostForTests() {
    ((this.#t = 0), (this.#n = 0), (this.#e = 0), (this.#l = 0), (this.#d = 0));
  }
  restartClock() {
    ((this.#o = Date.now()), this.anchorLogicalStart(void 0));
  }
  anchorLogicalStart(r) {
    this.#s = r === void 0 ? void 0 : Math.min(r, this.#o);
  }
  restore(
    {
      totalCostUSD: r,
      totalAPIDuration: l,
      totalAPIDurationWithoutRetries: m,
      totalToolDuration: F,
      totalLinesAdded: Z,
      totalLinesRemoved: Q,
      lastDuration: ee,
      startTime: te,
      modelUsage: ge,
      hasUnknownModelCost: fe,
      modelCallCostUSD: be,
    },
    me,
  ) {
    if (
      ((this.#b = me),
      (this.#e = r),
      (this.#l = r),
      (this.#t = l),
      (this.#n = m),
      (this.#r = F),
      (this.#i = Z),
      (this.#a = Q),
      (this.#g = fe ?? !1),
      (this.#d = be ?? 0),
      this.#p.clear(),
      ge)
    )
      this.#h = qn(ge);
    if (
      ((this.#f = {
        inputTokens: this.totalInputTokens(),
        outputTokens: this.totalOutputTokens(),
        cacheReadInputTokens: this.totalCacheReadInputTokens(),
        cacheCreationInputTokens: this.totalCacheCreationInputTokens(),
      }),
      ee !== void 0)
    )
      this.#o = Date.now() - ee;
    this.anchorLogicalStart(te);
  }
  registerSaver(r) {
    this.#k = r;
  }
  runSaver(r, l) {
    (this.#k ?? (l ? l.#k : null))?.(r);
  }
  registerTranscriptRecorder(r) {
    this.#y = r;
  }
  runTranscriptRecorder(r, l, m) {
    (this.#y ?? (m ? m.#y : null))?.(r, l);
  }
  snapshot() {
    return {
      ownerSessionId: this.#b,
      totalCostUSD: this.#e,
      totalAPIDuration: this.#t,
      totalAPIDurationWithoutRetries: this.#n,
      totalToolDuration: this.#r,
      startTime: this.#o,
      sessionLogicalStartTime: this.#s,
      totalLinesAdded: this.#i,
      totalLinesRemoved: this.#a,
      restoredCostUSD: this.#l,
      restoredTokens: this.#f,
      hasUnknownModelCost: this.#g,
      modelCallCostUSD: this.#d,
      safetyStops: this.#m,
      modelUsage: Qd(this.#h),
      agentSpend: new Map(this.#p),
    };
  }
  restoreSnapshot(r) {
    ((this.#b = r.ownerSessionId),
      (this.#e = r.totalCostUSD),
      (this.#t = r.totalAPIDuration),
      (this.#n = r.totalAPIDurationWithoutRetries),
      (this.#r = r.totalToolDuration),
      (this.#o = r.startTime),
      (this.#s = r.sessionLogicalStartTime),
      (this.#i = r.totalLinesAdded),
      (this.#a = r.totalLinesRemoved),
      (this.#l = r.restoredCostUSD),
      (this.#f = r.restoredTokens),
      (this.#g = r.hasUnknownModelCost),
      (this.#d = r.modelCallCostUSD),
      (this.#m = r.safetyStops),
      (this.#h = Qd(r.modelUsage)),
      (this.#p = new Map(r.agentSpend)));
  }
  claim(r) {
    this.#b ??= r;
  }
  scopeTo(r) {
    this.#b = r;
  }
  ownerSessionId() {
    return this.#b;
  }
  belongsTo(r) {
    return this.#b === r;
  }
  reset(r) {
    ((this.#b = r),
      (this.#e = 0),
      (this.#l = 0),
      (this.#f = Zi),
      (this.#t = 0),
      (this.#n = 0),
      (this.#r = 0),
      (this.#o = Date.now()),
      this.anchorLogicalStart(void 0),
      (this.#i = 0),
      (this.#a = 0),
      (this.#g = !1),
      (this.#d = 0),
      (this.#m = 0),
      (this.#h = qn()),
      this.#p.clear());
  }
}
class ea {
  #e = new Set();
  #t = new Map();
  openQuestion = new Map();
  lastSwitch = new Map();
  stoppedUnder = new Map();
  consentSessionFallback(r) {
    return this.#e.has(r);
  }
  replaceConsentSessionFallback(r, l) {
    if (l) this.#e.add(r);
    else this.#e.delete(r);
  }
  sessionConsentKey(r) {
    return this.#t.get(r) ?? null;
  }
  replaceSessionConsentKey(r, l) {
    if (l === null) this.#t.delete(r);
    else this.#t.set(r, l);
  }
  reset() {
    (this.#e.clear(),
      this.#t.clear(),
      this.openQuestion.clear(),
      this.lastSwitch.clear(),
      this.stoppedUnder.clear());
  }
}
class ta {
  #e = { registeredHooks: null };
  #t = void 0;
  #n = void 0;
  holder() {
    return this.#e;
  }
  mainThreadAgentType() {
    return this.#t;
  }
  replaceMainThreadAgentType(r) {
    this.#t = r;
  }
  mainThreadAgentHooks() {
    return this.#n;
  }
  replaceMainThreadAgentHooks(r) {
    this.#n = r;
  }
  reset() {
    ((this.#e = { registeredHooks: null }), (this.#t = void 0), (this.#n = void 0));
  }
}
class na {
  #e = new Map();
  #t = new WeakMap();
  skills() {
    return this.#e;
  }
  lookup(r) {
    return this.#e.get(r);
  }
  record(r, l) {
    this.#e.set(r, l);
  }
  forget(r) {
    this.#e.delete(r);
  }
  forgetUntilRecall(r, l) {
    let m = new Map();
    for (let F of r) {
      let Z = this.#e.get(F);
      if (Z !== void 0) (m.set(F, Z), this.#e.delete(F));
    }
    this.#t.set(l, m);
  }
  recall(r) {
    for (let [l, m] of this.#t.get(r) ?? []) this.#e.set(l, m);
    this.#t.delete(r);
  }
  forgetAll() {
    this.#e.clear();
  }
  reset() {
    this.#e = new Map();
  }
}
class ra {
  #e = [];
  #t;
  #n;
  #r;
  #o;
  #s;
  mainToolsAndModel;
  approvedServers() {
    return this.#e;
  }
  approveServers(r, l) {
    for (let m of l)
      if (!this.#e.some((F) => F.name === m && F.workspaceKey === r))
        this.#e.push({ name: m, workspaceKey: r });
  }
  registerClientsAccessor(r) {
    this.#t = r;
  }
  acquireClientsAccessor(r) {
    if (this.#t) return () => {};
    return (
      (this.#t = r),
      () => {
        if (this.#t === r) this.#t = void 0;
      }
    );
  }
  clientsFromAccessor() {
    return this.#t?.();
  }
  registerTenantClients(r) {
    this.#n = r;
  }
  clientsFromAccessorOrTenant() {
    return (this.#t ?? this.#n)?.();
  }
  registerConnectedClientWiring(r) {
    this.#r = r;
  }
  connectedClientWiring() {
    return this.#r;
  }
  registerToolsSwapper(r) {
    this.#o = r;
  }
  acquireToolsSwapper(r) {
    if (this.#o) return () => {};
    return (
      (this.#o = r),
      () => {
        if (this.#o === r) this.#o = void 0;
      }
    );
  }
  swapServerTools(r, l, m) {
    if (!this.#o) return !1;
    return this.#o(r, l, m);
  }
  registerConnections(r) {
    this.#s = r;
  }
  acquireConnections(r) {
    if (this.#s) return () => {};
    return (
      (this.#s = r),
      () => {
        if (this.#s === r) this.#s = void 0;
      }
    );
  }
  connections() {
    return this.#s;
  }
  reset() {
    ((this.#e = []), (this.#t = void 0));
  }
}
class oa {
  #e = void 0;
  #t = void 0;
  #n = void 0;
  #r = void 0;
  #o = void 0;
  #s = void 0;
  #i = void 0;
  #a = !1;
  #l = !1;
  #f = void 0;
  #c = !1;
  overrideOrLatchChanged = p();
  picked = p();
  #d = void 0;
  #p = void 0;
  #u = void 0;
  mainLoopModelOverride() {
    return this.#e;
  }
  overrideMainLoopModel(r) {
    ((this.#e = r), this.overrideOrLatchChanged.emit());
  }
  mainLoopEffortState() {
    return this.#t;
  }
  replaceMainLoopEffortState(r) {
    this.#t = r;
  }
  initialMainLoopModel() {
    return this.#n;
  }
  replaceInitialMainLoopModel(r) {
    this.#n = r;
  }
  initialModelSettingLayer() {
    return this.#r;
  }
  replaceInitialModelSettingLayer(r) {
    this.#r = r;
  }
  initialModelRequest() {
    return this.#o;
  }
  replaceInitialModelRequest(r) {
    this.#o = r;
  }
  resolvedOrgDefault() {
    return this.#s;
  }
  replaceResolvedOrgDefault(r) {
    this.#s = r;
  }
  initialEnvDefaultModel() {
    return this.#i;
  }
  replaceInitialEnvDefaultModel(r) {
    this.#i = r;
  }
  refusalFallbackOccurred() {
    return this.#a;
  }
  markRefusalFallbackOccurred(r) {
    ((this.#a = !0), (this.#f ??= r));
  }
  refusalFallbackHeaderArmed() {
    return this.#l;
  }
  armRefusalFallbackHeader(r) {
    ((this.#l = !0), (this.#f ??= r));
  }
  refusalFallbackLatchOriginRequestId() {
    return this.#f;
  }
  silentLaneServerArmed() {
    return this.#c;
  }
  armSilentLaneFromServer() {
    this.#c = !0;
  }
  forgetRefusalFallbackOccurred() {
    ((this.#a = !1), (this.#l = !1), (this.#c = !1), (this.#f = void 0));
  }
  refusalFallbackModelLatch() {
    return this.#d;
  }
  replaceRefusalFallbackModelLatch(r, l = "superseded") {
    if (this.#d?.carriedEffort !== void 0 && r?.carriedEffort === void 0) this.#p = l;
    ((this.#d = r), this.overrideOrLatchChanged.emit());
  }
  unlatchRefusalFallbackModel(r) {
    this.replaceRefusalFallbackModelLatch(void 0, r);
  }
  takeCarriedEffortEnd() {
    let r = this.#p;
    return ((this.#p = void 0), r);
  }
  availabilityFallbackChain() {
    return this.#u;
  }
  replaceAvailabilityFallbackChain(r) {
    this.#u = r;
  }
  reset() {
    ((this.#e = void 0),
      (this.#t = void 0),
      (this.#n = void 0),
      (this.#r = void 0),
      (this.#o = void 0),
      (this.#s = void 0),
      (this.#i = void 0),
      (this.#a = !1),
      (this.#l = !1),
      (this.#c = !1),
      (this.#f = void 0),
      (this.#d = void 0),
      (this.#p = void 0),
      (this.#u = void 0));
  }
}
class sa {
  #e = new Map();
  #t = 0;
  #n = void 0;
  #r = void 0;
  #o = 0;
  sections() {
    return this.#e;
  }
  recordSection(r, l) {
    this.#e.set(r, l);
  }
  forgetAllSections() {
    (this.#e.clear(), (this.#r = void 0));
  }
  fillFor(r, l) {
    if (l && (this.#r ?? r) !== r) (this.forgetAllSections(), (this.#o += 1));
    this.#r ??= r;
  }
  fillEpoch() {
    return this.#t + this.#o;
  }
  noteInvalidation(r = "other") {
    ((this.#t += 1), (this.#n = r));
  }
  epoch() {
    return this.#t;
  }
  lastInvalidationReason() {
    return this.#n;
  }
  reset() {
    ((this.#e = new Map()), (this.#r = void 0));
  }
}
class ia {
  #e = null;
  #t = null;
  #n = null;
  #r = void 0;
  #o = null;
  #s = null;
  #i = 0;
  #a = null;
  #l;
  #f = void 0;
  #c = 0;
  #d = void 0;
  #p = null;
  #u = null;
  #g = null;
  #m = null;
  #_ = !1;
  #h = null;
  #S = null;
  #k = !1;
  lastAPIRequest() {
    return this.#e;
  }
  replaceLastAPIRequest(r) {
    this.#e = r;
  }
  lastCancelledAPIMessageId() {
    return this.#t;
  }
  replaceLastCancelledAPIMessageId(r) {
    this.#t = r;
  }
  lastAPIRequestMessages() {
    return this.#n;
  }
  replaceLastAPIRequestMessages(r) {
    this.#n = r;
  }
  lastAPIRequestWithheld() {
    return this.#r;
  }
  replaceLastAPIRequestWithheld(r) {
    if (((this.#r = r), r !== void 0)) ((this.#e = null), (this.#n = null));
  }
  lastClassifierRequests() {
    return this.#o;
  }
  replaceLastClassifierRequests(r) {
    this.#o = r;
  }
  promptId() {
    return this.#s;
  }
  replacePromptId(r) {
    this.#s = r;
  }
  promptIndex() {
    return this.#i;
  }
  replacePromptIndex(r) {
    this.#i = r;
  }
  incrementPromptIndex() {
    return (this.#i++, this.#i);
  }
  lastPersonPrompt() {
    return this.#a;
  }
  replaceLastPersonPrompt(r) {
    ((this.#a = r), (this.#l = void 0));
  }
  lastHumanMessageUuid() {
    return this.#l ?? this.#a?.uuid;
  }
  noteRelayedPersonPrompt(r) {
    this.#l = r;
  }
  lastMainRequestId() {
    return this.#f;
  }
  replaceLastMainRequestId(r, l) {
    if (((this.#f = r), (this.#d = l), r === void 0)) this.#c += 1;
  }
  lastMainResponse() {
    return this.#d;
  }
  mainChainReleaseCount() {
    return this.#c;
  }
  lastMainThreadCacheTtlMs() {
    return this.#p;
  }
  lastMainThreadRequestedCacheTtlMs() {
    return this.#u;
  }
  replaceLastMainThreadCacheTtlMs(r) {
    ((this.#p = r), (this.#u = r), (this.#g = Date.now()), (this.#m = this.#g), (this.#_ = !0));
  }
  adjustLastMainThreadCacheTtlMs(r) {
    this.#p = r;
  }
  lastLiveMainThreadRequestAt() {
    return this.#m;
  }
  lastMainThreadRequestAt() {
    return this.#g;
  }
  mainThreadRequestedInProcess() {
    return this.#_;
  }
  recordMainThreadTurnStart() {
    this.#_ = !0;
  }
  replaceLastMainThreadRequest(r, l) {
    ((this.#g = r), (this.#p = l), (this.#u = l));
  }
  lastMainThreadContextTokens() {
    return this.#h;
  }
  replaceLastMainThreadContextTokens(r) {
    this.#h = r;
  }
  stageResumeSeed(r) {
    this.#y = r;
  }
  applyResumeSeed(r) {
    ((this.#y = null),
      (this.#p = r.ttlMs),
      (this.#u = r.ttlMs),
      (this.#g = r.requestAt),
      (this.#h = r.contextTokens));
  }
  #y = null;
  clearLastMainThreadRequest(r) {
    let l = r !== void 0 && this.#y?.sessionId === r ? this.#y : null;
    ((this.#y = null),
      (this.#p = l?.ttlMs ?? null),
      (this.#u = l?.ttlMs ?? null),
      (this.#g = l?.requestAt ?? null),
      (this.#h = l?.contextTokens ?? null),
      (this.#m = null),
      (this.#_ = !1));
  }
  lastApiCompletionTimestamp() {
    return this.#S;
  }
  replaceLastApiCompletionTimestamp(r) {
    this.#S = r;
  }
  pendingPostCompaction() {
    return this.#k;
  }
  replacePendingPostCompaction(r) {
    this.#k = r;
  }
  reset() {
    ((this.#e = null),
      (this.#t = null),
      (this.#n = null),
      (this.#r = void 0),
      (this.#o = null),
      (this.#s = null),
      (this.#i = 0),
      (this.#a = null),
      (this.#l = void 0),
      (this.#f = void 0),
      (this.#d = void 0),
      (this.#c += 1),
      (this.#p = null),
      (this.#u = null),
      (this.#g = null),
      (this.#m = null),
      (this.#_ = !1),
      (this.#h = null),
      (this.#y = null),
      (this.#S = null),
      (this.#k = !1));
  }
}
class aa {
  #e = [];
  #t = Object.create(null);
  #n = null;
  #r = void 0;
  #o = 0;
  #s = !1;
  #i = 0;
  changed = p();
  pendingLoopWakeup = p();
  changedIds = new Set();
  tasks() {
    return this.#e;
  }
  schedule(r) {
    this.#e.push(r);
  }
  replaceTasks(r) {
    this.#e = r;
  }
  chainStartedAt(r) {
    return this.#t[r];
  }
  recordChainStart(r, l) {
    this.#t[r] = l;
  }
  forgetChainStart(r) {
    delete this.#t[r];
  }
  tickInFlightPrompt() {
    return this.#n;
  }
  tickInFlightPlugin() {
    return this.#r;
  }
  replaceTickInFlightPrompt(r, l) {
    ((this.#n = r), (this.#r = r === null ? void 0 : l));
  }
  consecutiveKeepalives() {
    return this.#o;
  }
  replaceConsecutiveKeepalives(r) {
    this.#o = r;
  }
  ended() {
    return this.#s;
  }
  replaceEnded(r) {
    this.#s = r;
  }
  wakeFires() {
    return this.#i;
  }
  recordWakeFire() {
    this.#i++;
  }
  resetWakeFires() {
    this.#i = 0;
  }
  reset() {
    ((this.#e = []),
      (this.#t = Object.create(null)),
      (this.#n = null),
      (this.#r = void 0),
      (this.#o = 0),
      (this.#s = !1),
      (this.#i = 0));
  }
}
class la {
  #e = !1;
  #t = !1;
  #n = !1;
  #r = !1;
  #o = !1;
  #s = !1;
  #i = !1;
  #a = !1;
  #l = !1;
  #f = !1;
  #c = !1;
  #d = !1;
  accountMemorySessionModeChanged = p();
  #p = void 0;
  #u = !1;
  #g = void 0;
  #m = !1;
  #_ = !1;
  #h = null;
  #S = null;
  #k = null;
  #y = !1;
  #b = null;
  #v = !1;
  #x = !1;
  #R = !1;
  #E = !1;
  #w = !1;
  #C = void 0;
  #A = void 0;
  #T = void 0;
  #O = void 0;
  #P = null;
  #I = null;
  onboardingShownThisSession() {
    return this.#e;
  }
  replaceOnboardingShownThisSession(r) {
    this.#e = r;
  }
  lspRecommendationShownThisSession() {
    return this.#t;
  }
  replaceLspRecommendationShownThisSession(r) {
    this.#t = r;
  }
  sessionTrustAccepted() {
    return this.#n;
  }
  replaceSessionTrustAccepted(r) {
    this.#n = r;
  }
  homeTrustDialogAccepted() {
    return this.#r;
  }
  replaceHomeTrustDialogAccepted(r) {
    this.#r = r;
  }
  hasExitedPlanMode() {
    return this.#o;
  }
  replaceHasExitedPlanMode(r) {
    this.#o = r;
  }
  hasLeftPlanMode() {
    return this.#s;
  }
  noteLeftPlanMode() {
    this.#s = !0;
  }
  needsPlanModeExitAttachment() {
    return this.#i;
  }
  replaceNeedsPlanModeExitAttachment(r) {
    this.#i = r;
  }
  needsAutoModeExitAttachment() {
    return this.#a;
  }
  replaceNeedsAutoModeExitAttachment(r) {
    this.#a = r;
  }
  memoryToggledOff() {
    return this.#l;
  }
  replaceMemoryToggledOff(r) {
    this.#l = r;
  }
  autoMemoryOffThisSession() {
    return this.#f;
  }
  replaceAutoMemoryOffThisSession(r) {
    this.#f = r;
  }
  memoryPausedByCommand() {
    return this.#d;
  }
  replaceMemoryPausedByCommand(r) {
    this.#d = r;
  }
  accountMemorySessionMode() {
    return this.#p;
  }
  replaceAccountMemorySessionMode(r, l = !1) {
    ((this.#p = r), (this.#u = l && r !== void 0), this.accountMemorySessionModeChanged.emit());
  }
  accountMemorySessionModeRestored() {
    return this.#u;
  }
  accountMemoryLaunchMode() {
    return this.#g;
  }
  replaceAccountMemoryLaunchMode(r) {
    this.#g = r;
  }
  restoredMemoryPause() {
    return this.#m;
  }
  replaceRestoredMemoryPause(r) {
    this.#m = r;
  }
  restoredAutoMemoryOff() {
    return this.#c;
  }
  replaceRestoredAutoMemoryOff(r) {
    this.#c = r;
  }
  teardownUnwindRequested() {
    return this.#y;
  }
  replaceTeardownUnwindRequested(r) {
    this.#y = r;
  }
  backgroundAutoModeSetupInFlight() {
    return this.#_;
  }
  replaceBackgroundAutoModeSetupInFlight(r) {
    this.#_ = r;
  }
  deferredToolStubGateLatch() {
    return this.#h;
  }
  replaceDeferredToolStubGateLatch(r) {
    this.#h = r;
  }
  verifySkillRolloutGateLatch() {
    return this.#S;
  }
  replaceVerifySkillRolloutGateLatch(r) {
    this.#S = r;
  }
  commitSkillRolloutGateLatch() {
    return this.#k;
  }
  replaceCommitSkillRolloutGateLatch(r) {
    this.#k = r;
  }
  memoryToolsShapeLatch() {
    return this.#b;
  }
  replaceMemoryToolsShapeLatch(r) {
    this.#b = r;
  }
  proposeGoalAvailabilityLogged() {
    return this.#v;
  }
  markProposeGoalAvailabilityLogged() {
    this.#v = !0;
  }
  activeRoutine() {
    return this.#T;
  }
  replaceActiveRoutine(r) {
    this.#T = r;
  }
  inheritedTeamName() {
    return this.#O;
  }
  replaceInheritedTeamName(r) {
    this.#O = r;
  }
  teleportedSessionInfo() {
    return this.#P;
  }
  replaceTeleportedSessionInfo(r) {
    this.#P = r;
  }
  markFirstTeleportMessageLogged() {
    if (this.#P) this.#P.hasLoggedFirstMessage = !0;
  }
  cachedClaudeMdContent() {
    return this.#I;
  }
  replaceCachedClaudeMdContent(r) {
    this.#I = r;
  }
  accountSkillsSyncEnabled() {
    return this.#x;
  }
  replaceAccountSkillsSyncEnabled(r) {
    this.#x = r;
  }
  skillsSyncVetoed() {
    return this.#R;
  }
  replaceSkillsSyncVetoed(r) {
    this.#R = r;
  }
  accountPluginsSyncEnabled() {
    return this.#E;
  }
  replaceAccountPluginsSyncEnabled(r) {
    this.#E = r;
  }
  pluginsSyncVetoed() {
    return this.#w;
  }
  replacePluginsSyncVetoed(r) {
    this.#w = r;
  }
  armPendingContextCompacted(r, l) {
    ((this.#C = r), (this.#A = l));
  }
  consumePendingContextCompacted() {
    let r = this.#C;
    return ((this.#C = void 0), r);
  }
  forgetPendingContextCompacted() {
    ((this.#C = void 0), (this.#A = void 0));
  }
  responseBeforeCompaction() {
    return this.#A;
  }
  forgetResponseBeforeCompaction() {
    this.#A = void 0;
  }
  reset() {
    ((this.#x = !1),
      (this.#R = !1),
      (this.#E = !1),
      (this.#w = !1),
      (this.#e = !1),
      (this.#t = !1),
      (this.#n = !1),
      (this.#r = !1),
      (this.#o = !1),
      (this.#s = !1),
      (this.#i = !1),
      (this.#a = !1),
      (this.#l = !1),
      (this.#f = !1),
      (this.#d = !1),
      (this.#p = void 0),
      (this.#u = !1),
      (this.#g = void 0),
      (this.#m = !1),
      (this.#c = !1),
      (this.#y = !1),
      (this.#_ = !1),
      (this.#h = null),
      (this.#S = null),
      (this.#k = null),
      (this.#b = null),
      (this.#v = !1),
      (this.#T = void 0),
      (this.#O = void 0),
      (this.#P = null),
      (this.#I = null),
      (this.#C = void 0),
      (this.#A = void 0));
  }
}
function eu() {
  return {
    messagesArriving: 0,
    lastInLine: Promise.resolve(),
    gaveUpOn: void 0,
    besideLine: 0,
    lastBesideLine: Promise.resolve(),
    gaveUpOnBeside: void 0,
    pathsArrivingBeside: new Map(),
    toolCallsWaiting: 0,
    afterToolCallWait: void 0,
    pathsArriving: new Map(),
    messagesInLine: [],
  };
}
class da {
  #e = new Map();
  #t = new Map();
  #n = null;
  #r = new Map();
  #o = new Set();
  #s = new Set();
  #i = new Set();
  #a = new Set();
  #l = new Set();
  #f = new Set();
  #c = new Set();
  #d = new Set();
  #p = new Set();
  #u = new Map();
  #g = new Map();
  #m = new Map();
  #_;
  #h = { byFileUuid: new Map(), recentPrefetchStarts: [] };
  #S = eu();
  #k = new Set();
  #y = void 0;
  #b = void 0;
  #v = void 0;
  #x = void 0;
  #R = !1;
  #E = void 0;
  #w = void 0;
  #C = new Set();
  planSlugCache() {
    return this.#e;
  }
  forgetPlanSlug(r) {
    this.#e.delete(r);
  }
  pendingBranchLinks() {
    return this.#t;
  }
  replacePendingBranchLinks() {
    this.#t = new Map();
  }
  vimSharedState() {
    return this.#n;
  }
  replaceVimSharedState(r) {
    this.#n = r;
  }
  agentColorMap() {
    return this.#r;
  }
  sessionCreatedTeams() {
    return this.#o;
  }
  sessionSpawnedTeammatePanes() {
    return this.#s;
  }
  surfacedHookSpawnFailures() {
    return this.#i;
  }
  pendingConversationEditKinds() {
    return this.#a;
  }
  clientTruncatedAssistantIds() {
    return this.#l;
  }
  heldStatelessReplyIds() {
    return this.#f;
  }
  unsupportedThreadKeys() {
    return this.#c;
  }
  pendingPrLinks() {
    return this.#d;
  }
  policyPredicateTelemetryEmitted() {
    return this.#p;
  }
  humanAttachmentDigests() {
    return this.#u;
  }
  inboundAttachmentFiles() {
    return this.#g;
  }
  filesPlacedByName() {
    return this.#m;
  }
  filesPlacedByNameRead() {
    return this.#_;
  }
  setFilesPlacedByNameRead(r) {
    this.#_ = r;
  }
  inboundAttachmentDownloads() {
    return this.#h;
  }
  arrivingInboundFiles() {
    return this.#S;
  }
  chromeAvailabilityStagesLogged() {
    return this.#k;
  }
  replaceChromeAvailabilityStagesLogged(r) {
    if (((this.#k = new Set()), r)) this.#y = Date.now();
  }
  chromeAvailabilityAnchorMs() {
    return this.#y;
  }
  pendingGoalIdleCheckin() {
    return this.#b;
  }
  replacePendingGoalIdleCheckin(r) {
    this.#b = r;
  }
  pendingGoalReprompt() {
    return this.#v;
  }
  replacePendingGoalReprompt(r) {
    this.#v = r;
  }
  goalInterruptionStreak() {
    return this.#x;
  }
  replaceGoalInterruptionStreak(r) {
    this.#x = r;
  }
  lastTurnHitUsageLimit() {
    return this.#R;
  }
  replaceLastTurnHitUsageLimit(r) {
    this.#R = r;
  }
  workerCheckin() {
    return this.#E;
  }
  replaceWorkerCheckin(r) {
    this.#E = r;
  }
  earlierSessionIds(r) {
    return this.#w?.sessionId === r ? this.#w.ids : [];
  }
  sessionIdsHandedOnFrom(r) {
    return this.#C.has(r) ? [] : [...this.earlierSessionIds(r), r];
  }
  replaceEarlierSessionIds(r, l, m) {
    if (((this.#w = { sessionId: r, ids: l }), m)) this.#C.delete(r);
    else this.#C.add(r);
  }
  reset() {
    ((this.#e = new Map()),
      (this.#t = new Map()),
      (this.#n = null),
      (this.#r = new Map()),
      (this.#o = new Set()),
      (this.#s = new Set()),
      (this.#i = new Set()),
      (this.#a = new Set()),
      (this.#l = new Set()),
      (this.#f = new Set()),
      (this.#c = new Set()),
      (this.#d = new Set()),
      (this.#p = new Set()),
      (this.#u = new Map()),
      (this.#g = new Map()),
      (this.#m = new Map()),
      (this.#_ = void 0));
    for (let r of this.#h.byFileUuid.values())
      (clearTimeout(r.expiry), r.abort.abort(), r.modelCopy?.abort.abort());
    for (let r of this.#h.originalsStillDownloading?.keys() ?? []) r.abort();
    ((this.#h = { byFileUuid: new Map(), recentPrefetchStarts: [] }),
      (this.#S = eu()),
      (this.#k = new Set()),
      (this.#y = void 0),
      clearTimeout(this.#b),
      (this.#b = void 0),
      clearTimeout(this.#v),
      (this.#v = void 0),
      (this.#x = void 0),
      (this.#R = !1),
      clearInterval(this.#E?.timer),
      (this.#E = void 0),
      (this.#w = void 0),
      this.#C.clear());
  }
}
var tu = { workspace: "local", canDrive: !0, transcriptSource: "local-jsonl", remote: null };
class ua {
  #e = !1;
  #t = void 0;
  #n = void 0;
  #r = void 0;
  #o = void 0;
  #s = void 0;
  #i = void 0;
  #a = void 0;
  #l = void 0;
  #f = null;
  #c = !1;
  #d = { keep: "none" };
  #p = void 0;
  #u = tu;
  #g = !1;
  #m = !1;
  #_ = new Set();
  #h = "idle";
  #S = null;
  attachedClientCapabilitiesChanged = p();
  rvSupervisorLinkChanged = p();
  programStatusViewersChanged = p();
  cloudCwdChanged = p();
  capsChanged = p();
  sdkDialogHostActive() {
    return this.#e;
  }
  markSdkDialogHostActive(r) {
    this.#e = r;
  }
  sdkSupportedDialogKinds() {
    return this.#t;
  }
  sdkSupportedDialogKindsSource() {
    return this.#n;
  }
  declareDialogKinds(r, l) {
    ((this.#t = r), (this.#n = r === void 0 ? void 0 : l));
  }
  sdkPerTaskStopAffordance() {
    return this.#r;
  }
  declarePerTaskStopAffordance(r) {
    this.#r = r;
  }
  sdkRapidFollowupPreempt() {
    return this.#o;
  }
  declareRapidFollowupPreempt(r) {
    this.#o = r;
  }
  sdkForwardNestedSubagentToolCalls() {
    return this.#s;
  }
  declareForwardNestedSubagentToolCalls(r) {
    this.#s = r;
  }
  agentSdkVersion() {
    return this.#i;
  }
  declareAgentSdkVersion(r) {
    this.#i = r;
  }
  sdkAsksWhenAutoModeCannotCheck() {
    return this.#a;
  }
  declareAsksWhenAutoModeCannotCheck(r) {
    this.#a = r;
  }
  hostRendersChromeSetupOffer() {
    return this.#l;
  }
  declareHostRendersChromeSetupOffer(r) {
    this.#l = r;
  }
  attachedClientCapabilities() {
    return this.#f;
  }
  replaceAttachedClientCapabilities(r) {
    ((this.#f = r), this.attachedClientCapabilitiesChanged.emit());
  }
  rvSupervisorLinkLive() {
    return this.#c;
  }
  replaceRvSupervisorLinkLive(r) {
    if (this.#c === r) return;
    if (((this.#c = r), this.rvSupervisorLinkChanged.emit(), !r))
      this.replaceProgramStatusViewers({ keep: "none" });
  }
  programStatusViewers() {
    return this.#d;
  }
  replaceProgramStatusViewers(r) {
    ((this.#d = r), this.programStatusViewersChanged.emit());
  }
  sdkBetas() {
    return this.#p;
  }
  replaceSdkBetas(r) {
    this.#p = r;
  }
  caps() {
    return this.#u;
  }
  replaceCaps(r) {
    ((this.#u = r), this.capsChanged.emit());
  }
  markRemote(r) {
    this.replaceCaps({ ...this.#u, workspace: r ? "remote" : "local" });
  }
  cloudCwdOfSession(r) {
    return this.#u.workspace === "remote" && this.#S?.sessionId === r ? this.#S.cwd : null;
  }
  replaceCloudCwd(r) {
    ((this.#S = r), this.cloudCwdChanged.emit());
  }
  replBridgeActive() {
    return this.#g;
  }
  replBridgeWasActive() {
    return this.#m;
  }
  replaceReplBridgeActive(r) {
    if (((this.#m ||= r), this.#g === r)) return;
    this.#g = r;
  }
  replBridgeConnecting() {
    return this.#_.size > 0;
  }
  trackReplBridgeEnable(r) {
    (this.#_.add(r), r.finally(() => this.#_.delete(r)).catch(() => {}));
  }
  mainLoopBusy() {
    return this.#h !== "idle";
  }
  mainQueryRunning() {
    return this.#h === "running";
  }
  replaceMainLoopStatus(r) {
    this.#h = r;
  }
  reset() {
    ((this.#e = !1),
      (this.#t = void 0),
      (this.#n = void 0),
      (this.#r = void 0),
      (this.#o = void 0),
      (this.#s = void 0),
      (this.#i = void 0),
      (this.#a = void 0),
      (this.#l = void 0),
      (this.#f = null),
      (this.#p = void 0),
      (this.#u = tu),
      (this.#g = !1),
      (this.#m = !1),
      this.#_.clear(),
      (this.#h = "idle"),
      (this.#c = !1),
      (this.#d = { keep: "none" }),
      (this.#S = null),
      this.attachedClientCapabilitiesChanged.clear(),
      this.rvSupervisorLinkChanged.clear(),
      this.programStatusViewersChanged.clear(),
      this.cloudCwdChanged.clear(),
      this.capsChanged.clear());
  }
}
var nu = 150,
  Wf = 60000,
  Kf = 1800000;
class ca {
  #e = Date.now();
  #t = !1;
  #n = !1;
  #r = 0;
  #o = -1 / 0;
  #s = 0;
  #i = -1 / 0;
  #a = 0;
  #l = !1;
  interactionFired = p();
  terminalInputFired = p();
  submitFired = p();
  #f = void 0;
  terminalFocusFired = p();
  #c = !1;
  #d;
  lastInteractionTime() {
    return this.#e;
  }
  hasInteracted() {
    return this.#t;
  }
  lastSubmitTime() {
    return this.#r;
  }
  recordSubmit() {
    ((this.#r = Date.now()), this.submitFired.emit());
  }
  personWroteAt() {
    return this.#o;
  }
  personWroteTime() {
    return this.#s;
  }
  notePersonWrote() {
    ((this.#o = performance.now()), (this.#s = Date.now()), this.notePersonIsHere());
  }
  notePersonIsHere() {
    ((this.#i = performance.now()), (this.#a = Date.now()), (this.#l = !1));
  }
  personIsAway() {
    return Date.now() - this.#a >= Kf;
  }
  nobodyIsHere() {
    return this.#l;
  }
  noteWhoseTurn(r) {
    this.#l = r && performance.now() - this.#i >= Wf;
  }
  isRemoteDriven = !1;
  sentBehindTurn = {
    isPromptWaiting: !1,
    isCommandWaiting: !1,
    lastCommandAt: 0,
    lastPromptAt: 0,
    lastCheckWaitEndedAt: 0,
    checkDownSince: 1 / 0,
    sent: p(),
  };
  recordInteraction(r) {
    if (r) this.#p();
    else this.#n = !0;
  }
  flushIfDirty() {
    if (this.#n) this.#p();
  }
  #p() {
    ((this.#e = Date.now()), (this.#t = !0), (this.#n = !1), this.interactionFired.emit());
  }
  resetBaseline() {
    ((this.#e = Date.now()), (this.#n = !1));
  }
  terminalFocus() {
    return this.#f;
  }
  updateTerminalFocus(r) {
    ((this.#f = r), this.terminalFocusFired.emit());
  }
  scrollDraining() {
    return this.#c;
  }
  markScrollActivity() {
    if (((this.#c = !0), this.#d)) clearTimeout(this.#d);
    ((this.#d = setTimeout(() => {
      ((this.#c = !1), (this.#d = void 0));
    }, nu)),
      this.#d.unref?.());
  }
  async waitForScrollIdle() {
    while (this.#c) await new Promise((r) => setTimeout(r, nu));
  }
  reset() {
    ((this.#e = Date.now()),
      (this.#t = !1),
      (this.#r = 0),
      (this.#o = -1 / 0),
      (this.#s = 0),
      (this.#i = -1 / 0),
      (this.#a = 0),
      (this.#l = !1),
      (this.#f = void 0),
      this.interactionFired.clear(),
      this.terminalInputFired.clear(),
      this.submitFired.clear(),
      this.terminalFocusFired.clear());
  }
}
A();
var ar = "<synthetic>",
  ds = "claude-export-import";
var jf = [
    "plan_default_off",
    "sdk_single_prompt_gate",
    "subagent_estimate",
    "subagent_final_turn",
    "rows_unreadable",
    "main_cache_unknown",
    "main_cache_expired",
    "main_cache_cold",
  ],
  Gf = 8;
class pa {
  byAgent = new Map();
  attemptsByAgent = new Map();
  cappedFailuresByAgent = new Map();
  armGateEventEmitted = new Set();
  vetoedUnderPrompt = new Map();
  sidecarIo = Promise.resolve();
  rehydrateAttemptedSessions = new Set();
  precomputedSummaryRowReader;
  sidecarReadsAhead = new Map();
  goesInAtRest;
  skipsEarlySummary = !1;
  setSummaryGoesInAtRest(r) {
    this.goesInAtRest = r;
  }
  summaryReachesNextWorker() {
    return this.goesInAtRest?.() === !0;
  }
  get(r) {
    return this.byAgent.get(r);
  }
  has(r) {
    return this.byAgent.has(r);
  }
  put(r, l) {
    this.byAgent.set(r, l);
  }
  remove(r) {
    this.byAgent.delete(r);
  }
  nextAttemptNumber(r) {
    let l = (this.attemptsByAgent.get(r) ?? 0) + 1;
    return (this.attemptsByAgent.set(r, l), l);
  }
  consecutiveCountedFailures(r) {
    return this.cappedFailuresByAgent.get(r) ?? 0;
  }
  recordCountedFailure(r) {
    let l = (this.cappedFailuresByAgent.get(r) ?? 0) + 1;
    return (this.cappedFailuresByAgent.set(r, l), l);
  }
  clearCountedFailures(r) {
    this.cappedFailuresByAgent.delete(r);
  }
  recordVeto(r, l) {
    this.vetoedUnderPrompt.set(r, l);
  }
  isVetoedUnder(r, l) {
    return this.vetoedUnderPrompt.get(r) === l;
  }
  latchArmGateEvent(r) {
    if (this.armGateEventEmitted.has(r)) return !1;
    return (this.armGateEventEmitted.add(r), !0);
  }
  enqueueSidecarIo(r, l) {
    return ((this.sidecarIo = this.sidecarIo.then(r, r).catch(l)), this.sidecarIo);
  }
  sidecarIoSettled() {
    return this.sidecarIo;
  }
  hasAttemptedRehydrate(r) {
    return this.rehydrateAttemptedSessions.has(r);
  }
  markRehydrateAttempted(r) {
    this.rehydrateAttemptedSessions.add(r);
  }
  forgetRehydrateAttempt(r) {
    this.rehydrateAttemptedSessions.delete(r);
  }
  keepSidecarReadAhead(r, l) {
    this.sidecarReadsAhead.delete(r);
    while (this.sidecarReadsAhead.size >= Gf) {
      let m = this.sidecarReadsAhead.keys().next().value;
      if (m === void 0) break;
      this.sidecarReadsAhead.delete(m);
    }
    this.sidecarReadsAhead.set(r, l);
  }
  takeSidecarReadAhead(r) {
    let l = this.sidecarReadsAhead.get(r);
    return (this.sidecarReadsAhead.delete(r), l);
  }
  dropSidecarReadAhead(r) {
    this.sidecarReadsAhead.delete(r);
  }
  forgetSubagentTelemetry(r) {
    (this.attemptsByAgent.delete(r),
      this.cappedFailuresByAgent.delete(r),
      this.vetoedUnderPrompt.delete(r));
    for (let l of jf) this.armGateEventEmitted.delete(`${r}:${l}`);
  }
}
class ga {
  #e = void 0;
  get current() {
    return this.#e;
  }
  adopt(r) {
    this.#e = r;
  }
}
class fa {
  #e = null;
  #t = null;
  #n;
  mainAgentId(r) {
    return ((this.#e ??= hi(r)), this.#e);
  }
  projectDir() {
    return this.#t;
  }
  replaceProjectDir(r) {
    this.#t = r;
  }
  copysOwnId() {
    return this.#n;
  }
  recordCopysOwnId(r) {
    this.#n = r;
  }
}
class ha {
  granted = !1;
  isGranted() {
    return this.granted;
  }
  grant() {
    this.granted = !0;
  }
}
class ma {
  inFlight = null;
  startedForTurnEnd = !1;
  reset() {
    (this.inFlight?.abort(), (this.inFlight = null), (this.startedForTurnEnd = !1));
  }
}
class Sa {
  relay = null;
  namedBeforeOffer = new Set();
  isCalledByWorkerAlone = !1;
  firstSyncPromise = null;
  hasPluginSetChanged = !1;
  lastRoundNoChanges = void 0;
  accountListing = "pending";
  isRelistFutile = !1;
  asksAgainUntil = 0;
  requiredOwed = !1;
  registeredAhead = new Set();
  listedRows;
  storedFilesDelayMs = 30000;
  storedFilesPass = Promise.resolve();
  storedFileFailures = new Map();
  syncErrors = [];
  notServed = new Set();
  lastRoundListed = !1;
  idsNamedByLists = null;
  listedUpdateTimes;
  lastListAskedAt;
  listedStamp = null;
  changesLanded = 0;
  changesReloaded = 0;
  reloadsCompleted = 0;
  holdsSet = 0;
  reloadHeld = !1;
  lastCompleteList = null;
  lastSyncedLaneLoad = null;
  syncedLaneOpened = !1;
  syncedDirsLoadedHere = new Set();
  dirsNewHere = new Set();
  awaitsFirstRun = !1;
  removalsDeferredHere = new Set();
  pendingTrashRemovals = [];
  installedCopiesPass = Promise.resolve();
  ensureBucketRoot = null;
  deferredRelist = null;
  missingEntry = {
    resync: null,
    resyncAt: -1 / 0,
    swept: !1,
    sweptAhead: 0,
    longWaitSpent: !1,
    hookWait: null,
  };
  settingsInstall = {
    current: null,
    next: null,
    asked: 0,
    broughtIn: 0,
    loadsWorkflows: !1,
    loaded: null,
  };
  daemonStart = null;
  requiredAlone = !1;
  sessionRefs = null;
  listWaitsForVerdict = !1;
  listsLabeled = !1;
  holdReload() {
    ((this.reloadHeld = !0), this.holdsSet++);
  }
  endHoldSetBefore(r) {
    this.reloadHeld &&= this.holdsSet !== r;
  }
  reloaded(r) {
    ((this.changesReloaded = Math.max(this.changesReloaded, r)), this.reloadsCompleted++);
  }
}
class _a {
  abortController = null;
  eligibleTurns = 0;
  unusedInARow = 0;
  personSeenAt = 0;
  unattendedTurns = 0;
  droppedCommand = null;
  hintedCommands = new Set();
  askOnNextTurn() {
    this.eligibleTurns = 0;
  }
  reset() {
    (this.abortController?.abort(), (this.abortController = null));
  }
  arm() {
    let r = new AbortController();
    return ((this.abortController = r), r);
  }
}
class ya {
  #e = void 0;
  #t = void 0;
  ccrSessionID() {
    return this.#e;
  }
  latchCcrSessionID(r) {
    this.#e = r;
  }
  syncEnabled() {
    return this.#t;
  }
  latchSyncEnabled(r) {
    return ((this.#t = r), r);
  }
}
class ba {
  #e = new Map();
  expect(r, l, m) {
    this.#t(r);
    let F = () => {},
      Z = new Promise((te) => {
        F = te;
      }),
      Q = { conversationId: l, pending: { settled: Z, giveUp: m } };
    this.#e.set(r, Q);
    let [ee] = this.#e.keys();
    if (this.#e.size > 40 && ee !== void 0) this.#t(ee);
    return (te) => {
      ((Q.pending = void 0), (Q.said = te), F());
    };
  }
  pendingFor(r) {
    return r.flatMap((l) => this.#e.get(l)?.pending?.settled ?? []);
  }
  giveUpOn(r) {
    let l = r.filter((m) => this.#e.get(m)?.pending !== void 0);
    return (l.forEach((m) => this.#t(m)), l.length);
  }
  take(r, l) {
    return r.flatMap((m) => {
      let F = this.#t(m);
      return F?.conversationId === l ? (F.said ?? []) : [];
    });
  }
  #t(r) {
    let l = this.#e.get(r);
    return (this.#e.delete(r), l?.pending?.giveUp(), l);
  }
}
class ka {
  loopFileFailureTold = null;
  autonomousPreambleDelivered = !1;
  lastLoopFileDelivered = null;
  reset() {
    ((this.autonomousPreambleDelivered = !1),
      (this.lastLoopFileDelivered = null),
      (this.loopFileFailureTold = null));
  }
}
class va {
  exchanges = [];
  replace(r) {
    this.exchanges = r;
  }
  append(r, l, m, F, Z) {
    this.exchanges = [
      ...this.exchanges,
      {
        question: r,
        response: l,
        ...(m && { fallbackNotice: m }),
        ...(F && { agentId: F }),
        ...(Z && { madeOn: Z }),
      },
    ].slice(-20);
  }
  logged = [];
  noteLogged(r) {
    this.logged = [...this.logged, r].slice(-200);
  }
  pendingReopen = null;
  reopenAway = !1;
  get reopenPending() {
    return this.pendingReopen !== null;
  }
  armReopen(r, l) {
    if (this.pendingReopen) {
      this.pendingReopen.owners.add(r);
      return;
    }
    this.pendingReopen = { owners: new Set([r]), cancel: l() };
  }
  clearPendingReopen(r) {
    let l = this.pendingReopen;
    if (!l) {
      this.reopenAway = !1;
      return;
    }
    if (r !== void 0) {
      if ((l.owners.delete(r), l.owners.size > 0)) return;
    }
    (l.cancel(), (this.pendingReopen = null), (this.reopenAway = !1));
  }
  reopener = null;
  setReopener(r) {
    this.reopener = r;
  }
  get hasReopener() {
    return this.reopener !== null;
  }
  reopenNow() {
    return this.reopener?.() ?? !1;
  }
  inFlightQuestions = [];
  get inFlight() {
    return this.inFlightQuestions.at(-1) ?? null;
  }
  pendingBesidesTop() {
    return this.inFlightQuestions.slice(0, -1);
  }
  setInFlight(r) {
    if (!this.inFlightQuestions.includes(r)) this.inFlightQuestions = [...this.inFlightQuestions, r];
  }
  clearInFlight(r) {
    if (this.inFlightQuestions.includes(r))
      this.inFlightQuestions = this.inFlightQuestions.filter((l) => l !== r);
  }
}
O();
var $f = 16;
class xa {
  pending = null;
  shownThisSession = !1;
  changed = p();
  submitted = [];
  submittedChanged = p();
  subscribe = this.changed.subscribe;
  getSnapshot = () => this.pending;
  subscribeSubmitted = this.submittedChanged.subscribe;
  submit(r) {
    if (this.shownThisSession) return;
    if (this.submitted.length >= $f) this.submitted.shift();
    (this.submitted.push(r), this.submittedChanged.emit());
  }
  takeSubmitted() {
    let r = this.submitted;
    return ((this.submitted = []), r);
  }
  offer(r) {
    if (this.shownThisSession) return;
    ((this.pending = r), this.changed.emit());
  }
  dismiss() {
    if (this.pending !== null) ((this.pending = null), this.changed.emit());
  }
  markShown() {
    this.shownThisSession = !0;
  }
}
var Vf = Symbol("permission-stash-evicted");
class Ea {
  entriesCap;
  evictedKeysCap;
  lanes = { write: new Map(), read: new Map() };
  evicted = { write: new Set(), read: new Set() };
  poisoned = { write: !1, read: !1 };
  identities = new Map();
  identitiesEvicted = new Set();
  identitiesPoisoned = !1;
  constructor(r = 256, l = 1048576) {
    this.entriesCap = r;
    this.evictedKeysCap = l;
  }
  stash(r, l, m, F = "write") {
    if (r === void 0) return;
    let Z = this.lanes[F],
      Q = this.evicted[F],
      ee = Or(r, l);
    if (Q.has(ee)) return;
    let te = Z.get(ee);
    if (te !== void 0) {
      let ge = new Set(m);
      Z.set(
        ee,
        te.filter((fe) => ge.has(fe)),
      );
      return;
    }
    if (Z.size >= this.entriesCap) {
      let ge = Z.keys().next().value;
      if (ge !== void 0) {
        if ((Z.delete(ge), Q.add(ge), Q.size > this.evictedKeysCap)) {
          this.poisoned[F] = !0;
          let fe = Q.values().next().value;
          if (fe !== void 0) Q.delete(fe);
        }
      }
    }
    Z.set(ee, m);
  }
  holds(r, l, m = "write") {
    return r !== void 0 && this.lanes[m].has(Or(r, l));
  }
  spellings(r, l) {
    let m = Or(r, l);
    return this.lanes.write.get(m) ?? this.lanes.read.get(m);
  }
  heldFor(r) {
    let l = Or(r, ""),
      m = ["write", "read"];
    return {
      wasEvicted: m.some((F) => this.poisoned[F] || [...this.evicted[F]].some((Z) => Z.startsWith(l))),
      paths: m.flatMap((F) =>
        [...this.lanes[F]].filter(([Z]) => Z.startsWith(l)).map(([Z, Q]) => [F, Z.slice(l.length), Q]),
      ),
      files: [...(this.identities.get(r) ?? [])],
    };
  }
  stashIdentity(r, l, m) {
    if (r === void 0) return;
    let F = this.identities.get(r),
      Z = F?.get(l);
    if (F !== void 0 && Z !== void 0) {
      if (Z === null || m === null || Z.dev !== m.dev || Z.ino !== m.ino) F.set(l, null);
      return;
    }
    let Q = this.identitiesEvicted.has(r) || this.identitiesPoisoned;
    if (F === void 0) {
      if (!Q && this.identities.size >= this.entriesCap) {
        let ee = this.identities.keys().next().value;
        if (ee !== void 0) {
          if (
            (this.identities.delete(ee),
            this.identitiesEvicted.add(ee),
            this.identitiesEvicted.size > this.evictedKeysCap)
          ) {
            this.identitiesPoisoned = !0;
            let te = this.identitiesEvicted.values().next().value;
            if (te !== void 0) this.identitiesEvicted.delete(te);
          }
        }
      }
      ((F = new Map()), this.identities.set(r, F));
    }
    F.set(l, Q ? null : m);
  }
  takeIdentity(r, l) {
    if (r === void 0) return;
    let m = this.identities.get(r),
      F = m?.get(l);
    if (m?.delete(l) && m.size === 0) this.identities.delete(r);
    return F;
  }
  consume(r, l, m = "write") {
    if (r === void 0) return;
    let F = this.lanes[m],
      Z = Or(r, l),
      Q = F.get(Z),
      ee = Q === void 0 && (this.evicted[m].delete(Z) || this.poisoned[m]),
      te = `${r}\x00`;
    for (let ge of F.keys()) if (ge.startsWith(te)) F.delete(ge);
    if (m === "read") (this.identities.delete(r), this.identitiesEvicted.delete(r));
    if (ee) return Vf;
    return Q;
  }
}
function Or(r, l) {
  return `${r}\x00${l}`;
}
var zf = "NoProjectDirectoryError",
  ru = new d(() => ({}));
var ou = () => {};
function su(r) {
  ou = r;
}
class Cn extends Error {
  name = zf;
  constructor() {
    super("This session has no working directory.");
    try {
      ou(this);
    } catch {}
  }
}
function Pr(r) {
  let { project: l } = r;
  if (l === null) throw new Cn();
  return l;
}
function iu(r) {
  return au(
    {
      kind: "root",
      host: r.host,
      id: r.id,
      parentId: r.parentId,
      livesWithProcess: r.livesWithProcess === !0,
    },
    r.project,
    r.project?.isolationRoot,
  );
}
function jo(r, l) {
  let m = l.originalCwd ?? r?.originalCwd,
    F = l.projectRoot ?? r?.projectRoot,
    Z = l.cwd ?? r?.cwd;
  if (m === void 0 && F === void 0 && Z === void 0) return null;
  if (m === void 0 || F === void 0 || Z === void 0) throw new Cn();
  return { originalCwd: k(m), projectRoot: k(F), cwd: k(Z) };
}
function au(r, l, m) {
  let F = { project: l === null ? null : jo(null, l) },
    Z = m,
    Q = p(),
    ee = r.kind === "fork" ? r.root.observers : new Yi(),
    te = r.kind === "fork" ? r.root.autonomousLoopPreamble : new ka(),
    ge = r.kind === "fork" ? r.root.precompute : new pa(),
    fe = {
      get originalCwd() {
        return Pr(F).originalCwd;
      },
      get projectRoot() {
        return Pr(F).projectRoot;
      },
      get cwd() {
        return Pr(F).cwd;
      },
      get isolationRoot() {
        return Z;
      },
    },
    be = {
      host: r.kind === "fork" ? r.root.host : r.host,
      get id() {
        return r.kind === "fork" ? r.root.id : r.id;
      },
      get parentId() {
        return r.kind === "fork" ? r.root.parentId : r.parentId;
      },
      get root() {
        return r.kind === "fork" ? r.root : be;
      },
      livesWithProcess: r.kind === "root" && r.livesWithProcess,
      get project() {
        return F.project === null ? null : fe;
      },
      observers: ee,
      autonomousLoopPreamble: te,
      btwHistory: r.kind === "fork" ? r.root.btwHistory : new va(),
      ccrRecap: r.kind === "fork" ? r.root.ccrRecap : new ma(),
      sideAnswers: r.kind === "fork" ? r.root.sideAnswers : new ba(),
      conversationLatches: r.kind === "fork" ? r.root.conversationLatches : new Xi(),
      costLedger: r.kind === "fork" ? r.root.costLedger : new Qi(),
      engineStore: r.kind === "fork" ? r.root.engineStore : new ga(),
      usageCreditsOnlyModelConsentSlots:
        r.kind === "fork" ? r.root.usageCreditsOnlyModelConsentSlots : new ea(),
      hookRegistry: r.kind === "fork" ? r.root.hookRegistry : new ta(),
      identity: r.kind === "fork" ? r.root.identity : new fa(),
      invokedSkills: r.kind === "fork" ? r.root.invokedSkills : new na(),
      mcpSessionWiring: r.kind === "fork" ? r.root.mcpSessionWiring : new ra(),
      modelSelection: r.kind === "fork" ? r.root.modelSelection : new oa(),
      promptAssembly: r.kind === "fork" ? r.root.promptAssembly : new sa(),
      promptSuggestion: r.kind === "fork" ? r.root.promptSuggestion : new _a(),
      pendingHint: r.kind === "fork" ? r.root.pendingHint : new xa(),
      pluginsSync: r.kind === "fork" ? r.root.pluginsSync : new Sa(),
      precompute: ge,
      requestJournal: r.kind === "fork" ? r.root.requestJournal : new ia(),
      sessionCron: r.kind === "fork" ? r.root.sessionCron : new aa(),
      sessionFlags: r.kind === "fork" ? r.root.sessionFlags : new la(),
      sessionRefsGate: r.kind === "fork" ? r.root.sessionRefsGate : new ya(),
      sessionScratch: r.kind === "fork" ? r.root.sessionScratch : new da(),
      surfaceCapabilities: r.kind === "fork" ? r.root.surfaceCapabilities : new ua(),
      userPresence: r.kind === "fork" ? r.root.userPresence : new ca(),
      workflowUsageConsent: r.kind === "fork" ? r.root.workflowUsageConsent : new ha(),
      writePermissionStash: r.kind === "fork" ? r.root.writePermissionStash : new Ea(),
      subscribe(me) {
        let qe = Q.subscribe(me);
        if (r.kind !== "fork") return qe;
        let Je = r.root,
          { id: ke, parentId: Qe } = Je,
          nt = Je.subscribe(() => {
            if (Je.id === ke && Je.parentId === Qe) return;
            ((ke = Je.id), (Qe = Je.parentId), me());
          });
        return () => {
          (qe(), nt());
        };
      },
      setCwd(me) {
        be.update({ project: { cwd: me } });
      },
      setIsolationRoot(me) {
        if (me !== Z) ((Z = me), Q.emit());
      },
      withProject(me) {
        return au({ kind: "fork", root: be.root }, jo(F.project, me), me.isolationRoot ?? Z);
      },
      update(me) {
        let qe =
            me.project === void 0 ? F.project : me.project === null ? null : jo(F.project, me.project),
          Je = !1;
        if (me.id !== void 0 || "parentId" in me) {
          if (r.kind === "fork")
            throw Error(
              "A withProject fork cannot re-identify the session — update the root session instead",
            );
          if (me.id !== void 0 && me.id !== r.id) ((r.id = me.id), (Je = !0));
          if ("parentId" in me && me.parentId !== r.parentId) ((r.parentId = me.parentId), (Je = !0));
        }
        if (
          qe?.originalCwd !== F.project?.originalCwd ||
          qe?.projectRoot !== F.project?.projectRoot ||
          qe?.cwd !== F.project?.cwd
        )
          ((F.project = qe), (Je = !0));
        let ke = me.project?.isolationRoot;
        if (ke !== void 0 && ke !== Z) ((Z = ke), (Je = !0));
        if (Je) Q.emit();
      },
    };
  return be;
}
class Un {
  #e;
  #t;
  #n;
  #r;
  constructor(r) {
    this.#e = r;
  }
  peek(r) {
    let l = r.root;
    return this.#t?.get(l);
  }
  of(r) {
    if (r === this.#n && this.#r !== void 0) return this.#r;
    let l = r.root,
      m = this.#t?.get(l);
    if (m === void 0) ((m = this.#e()), (this.#t ??= new WeakMap()), this.#t.set(l, m));
    if (l.livesWithProcess) ((this.#n = l), (this.#r = m));
    return m;
  }
  drop(r) {
    let l = r.root;
    if ((this.#t?.delete(l), l === this.#n)) ((this.#n = void 0), (this.#r = void 0));
  }
}
Wt();
var qf = "resumed";
class Ca {
  #e = !1;
  #t = !1;
  #n = !1;
  #r = !1;
  #o = void 0;
  #s = null;
  #i = !1;
  #a = !1;
  #l = void 0;
  #f = !1;
  #c = !1;
  #d = !1;
  #p = void 0;
  #u = !1;
  #g = !1;
  #m = !1;
  #_ = "";
  #h = null;
  #S = null;
  #k = new Map();
  #y = "cli";
  #b = "fresh";
  #v = void 0;
  #x = !1;
  #R = !1;
  #E = [];
  #w = !1;
  #C = !1;
  #A = !1;
  #T = new Set();
  #O = new Map();
  #P = !1;
  #I = !1;
  #B = !1;
  #W = !1;
  #L = !1;
  #K = "none";
  #j = !1;
  #G = !1;
  #D = !1;
  #$ = !1;
  #M = !1;
  #ee = void 0;
  #te = void 0;
  #X = !1;
  #F = void 0;
  #N = void 0;
  #V = void 0;
  #ne = !1;
  #ie = !1;
  #z = !1;
  #U = [];
  #q = !1;
  #J = !1;
  #re = !1;
  #oe = void 0;
  #se = void 0;
  #Y = void 0;
  #Z = void 0;
  #Q = !1;
  #ce = void 0;
  #pe = void 0;
  #ge = !1;
  #fe = !1;
  #he = !1;
  #me = void 0;
  #Se = !1;
  #_e = !1;
  #ye = !1;
  #be = !1;
  #ke = !1;
  #ae = void 0;
  #ve = void 0;
  #xe = new Set();
  #H = new Map();
  #Ee = !1;
  #Ce = !1;
  #Re = !1;
  #we = null;
  #Ae = null;
  #Te = null;
  #Oe = !0;
  #Pe = null;
  #le = !1;
  #Qe = p();
  #Ie = null;
  #Le = !1;
  #De = !1;
  #Me = !1;
  #Fe = [];
  #Ne = !1;
  #Ue = {};
  #He = void 0;
  #Be = null;
  #We = [];
  #de = [];
  #Ke = !1;
  #je;
  #Ge = "none";
  #$e = !1;
  #Ve = !1;
  #ze = !1;
  #qe = !1;
  #Je = void 0;
  #ue = new Set();
  #Ye = !1;
  #Xe = void 0;
  #Ze = {};
  isInteractive() {
    return this.#e;
  }
  isInteractivityDecided() {
    return this.#t;
  }
  isNoDialogLaunch() {
    return this.#n;
  }
  markNoDialogLaunch() {
    this.#n = !0;
  }
  honorsApiKeyApproval() {
    return this.#r;
  }
  markHonorsApiKeyApproval() {
    this.#r = !0;
  }
  classicHooksLeaveOut() {
    return this.#o;
  }
  leaveOutOfClassicHooks(r) {
    this.#o = r;
  }
  replaceIsInteractive(r) {
    ((this.#e = r), (this.#t = !0));
  }
  printOutputFormat() {
    return this.#s;
  }
  replacePrintOutputFormat(r) {
    this.#s = r;
  }
  isNewResultOnlyPrint() {
    return this.#i;
  }
  replaceIsNewResultOnlyPrint(r) {
    this.#i = r;
  }
  thinkingDisplayExplicit() {
    return this.#a;
  }
  replaceThinkingDisplayExplicit(r) {
    this.#a = r;
  }
  permissionPromptToolName() {
    return this.#l;
  }
  replacePermissionPromptToolName(r) {
    this.#l = r;
  }
  hasStreamingInput() {
    return this.#f;
  }
  replaceHasStreamingInput(r) {
    this.#f = r;
  }
  singleShotPrintSession() {
    return this.#c;
  }
  replaceSingleShotPrintSession(r) {
    this.#c = r;
  }
  printInputClosed() {
    return this.#d;
  }
  markPrintInputClosed() {
    this.#d = !0;
  }
  rendererMode() {
    return this.#p;
  }
  replaceRendererMode(r) {
    this.#p = r;
  }
  strictToolResultPairing() {
    return this.#u;
  }
  replaceStrictToolResultPairing(r) {
    this.#u = r;
  }
  restrictedSession() {
    return this.#g;
  }
  replaceRestrictedSession(r) {
    this.#g = r;
  }
  startedInPickedFolder() {
    return this.#m;
  }
  replaceStartedInPickedFolder(r) {
    this.#m = r;
  }
  antLaunchKind() {
    return this.#_;
  }
  replaceAntLaunchKind(r) {
    this.#_ = r;
  }
  workspaceRestrictionState() {
    return this.#h;
  }
  replaceWorkspaceRestrictionState(r) {
    this.#h = r;
  }
  replaceWorkspaceRestrictionUnsubscribe(r) {
    (this.#S?.(), (this.#S = r));
  }
  restrictedWorkspaceRoots() {
    return this.#k;
  }
  addRestrictedWorkspaceRoot(r, l) {
    this.#k.set(r, l);
  }
  clearRestrictedWorkspaceRoots() {
    this.#k = new Map();
  }
  clientType() {
    return this.#y;
  }
  replaceClientType(r) {
    this.#y = r;
  }
  sessionStartType() {
    return this.#b;
  }
  replaceSessionStartType(r) {
    this.#b = r;
  }
  questionPreviewFormat() {
    return this.#v;
  }
  replaceQuestionPreviewFormat(r) {
    this.#v = r;
  }
  extendedQuestionsEnabled() {
    return this.#x;
  }
  replaceExtendedQuestionsEnabled(r) {
    this.#x = r;
  }
  questionOptionDescriptionsOptional() {
    return this.#R;
  }
  replaceQuestionOptionDescriptionsOptional(r) {
    this.#R = r;
  }
  replConfigArgv() {
    return this.#E;
  }
  replaceReplConfigArgv(r) {
    this.#E = r;
  }
  userMsgOptIn() {
    return this.#w;
  }
  replaceUserMsgOptIn(r) {
    this.#w = r;
  }
  searchToolsOptIn() {
    return this.#C;
  }
  replaceSearchToolsOptIn(r) {
    this.#C = r;
  }
  todoToolsOptIn() {
    return this.#A;
  }
  replaceTodoToolsOptIn(r) {
    this.#A = r;
  }
  toolsOmittedByLaunchList() {
    return this.#T;
  }
  replaceToolsOmittedByLaunchList(r) {
    this.#T = r;
  }
  searchToolsForAgents() {
    return this.#O;
  }
  replaceSearchToolsForAgents(r) {
    this.#O = r;
  }
  wizardOperatorToolsEnabled() {
    return this.#P;
  }
  replaceWizardOperatorToolsEnabled(r) {
    this.#P = r;
  }
  runnerDeclaredNestedRepositoryDiff() {
    return this.#I;
  }
  replaceRunnerDeclaredNestedRepositoryDiff(r) {
    this.#I = r;
  }
  runnerDeclaredNoRepositoryCheckedOut() {
    return this.#B;
  }
  replaceRunnerDeclaredNoRepositoryCheckedOut(r) {
    this.#B = r;
  }
  runnerDeclaredFreshMachinePerSession() {
    return this.#W;
  }
  replaceRunnerDeclaredFreshMachinePerSession(r) {
    this.#W = r;
  }
  runnerDeclaredBuiltInGh() {
    return this.#L;
  }
  replaceRunnerDeclaredBuiltInGh(r) {
    this.#L = r;
  }
  pollEventIngress() {
    return this.#K;
  }
  markPollEventIngress(r) {
    this.#K = r;
  }
  ownEventDeliveryRequested() {
    return this.#j && !this.#G;
  }
  replaceOwnEventDeliveryHeld(r) {
    this.#G = r;
  }
  markOwnEventDeliveryRequested() {
    this.#j = !0;
  }
  sdkAgentProgressSummariesEnabled() {
    return this.#D;
  }
  replaceSdkAgentProgressSummariesEnabled(r) {
    this.#D = r;
  }
  sessionPersistenceDisabled() {
    return this.#$;
  }
  replaceSessionPersistenceDisabled(r) {
    this.#$ = r;
  }
  diskless() {
    return this.#M;
  }
  replaceDiskless(r) {
    this.#M = r;
  }
  organizationRestrictionsDue() {
    return this.#X;
  }
  markOrganizationRestrictionsDue() {
    this.#X = !0;
  }
  ccrSessionUrl() {
    return this.#ee;
  }
  replaceCcrSessionUrl(r) {
    this.#ee = r;
  }
  hostApiBaseUrl() {
    return this.#te;
  }
  replaceHostApiBaseUrl(r) {
    this.#te = r;
  }
  ccrDerivedSurface() {
    return this.#F;
  }
  replaceCcrDerivedSurface(r) {
    this.#F = r;
  }
  ccrClaudeCodeSurface() {
    return this.#N;
  }
  replaceCcrClaudeCodeSurface(r) {
    this.#N = r;
  }
  ccrCodeSessionSurface() {
    return this.#V;
  }
  replaceCcrCodeSessionSurface(r) {
    this.#V = r;
  }
  codeSessionOnToolContainer() {
    return this.#ne;
  }
  replaceCodeSessionOnToolContainer(r) {
    this.#ne = r;
  }
  tenantListsWebAgents() {
    return this.#ie;
  }
  replaceTenantListsWebAgents(r) {
    this.#ie = r;
  }
  tenantHoldsPersonHeldConnectors() {
    return this.#z;
  }
  replaceTenantHoldsPersonHeldConnectors(r) {
    this.#z = r;
  }
  tenantCheckedMcpTools() {
    return this.#U;
  }
  replaceTenantCheckedMcpTools(r) {
    this.#U = r;
  }
  desktopAppHostsTenant() {
    return this.#q;
  }
  replaceDesktopAppHostsTenant(r) {
    this.#q = r;
  }
  autoCompactWindowSurface() {
    return this.#se;
  }
  replaceAutoCompactWindowSurface(r) {
    this.#se = r;
  }
  wrapUpOffered() {
    return this.#J;
  }
  replaceWrapUpOffered(r) {
    this.#J = r;
  }
  wrapUpFromPhone() {
    return this.#re;
  }
  replaceWrapUpFromPhone(r) {
    this.#re = r;
  }
  entrypointOnRequests() {
    return this.#oe;
  }
  replaceEntrypointOnRequests(r) {
    this.#oe = r;
  }
  coworkEnrollment() {
    return this.#Y;
  }
  replaceCoworkEnrollment(r) {
    this.#Y = r;
  }
  chatConversationUuid() {
    return this.#Z;
  }
  replaceChatConversationUuid(r) {
    this.#Z = r;
  }
  historyTrusted() {
    return this.#Q;
  }
  replaceHistoryTrusted(r) {
    this.#Q = r;
  }
  scheduledTaskId() {
    return this.#ce;
  }
  replaceScheduledTaskId(r) {
    this.#ce = r;
  }
  trafficLabel() {
    return this.#pe;
  }
  replaceTrafficLabel(r) {
    this.#pe = r;
  }
  ccrSessionLimited() {
    return this.#ge;
  }
  replaceCcrSessionLimited(r) {
    this.#ge = r;
  }
  ccrRunByService() {
    return this.#fe;
  }
  replaceCcrRunByService(r) {
    this.#fe = r;
  }
  ccrCheckFirst() {
    return this.#he;
  }
  ccrCheckFirstVersion() {
    return this.#me;
  }
  replaceCcrCheckFirst(r, l) {
    ((this.#he = r), (this.#me = r ? l : void 0));
  }
  chatAtCcr() {
    return this.#Se;
  }
  replaceChatAtCcr(r) {
    this.#Se = r;
  }
  toolsMayBeOnHost() {
    return this.#ye;
  }
  replaceToolsMayBeOnHost(r) {
    this.#ye = r;
  }
  toolsConfirmedOnHost() {
    return this.#be;
  }
  replaceToolsConfirmedOnHost(r) {
    this.#be = r;
  }
  waitsForContainerClone() {
    return this.#ke;
  }
  replaceWaitsForContainerClone(r) {
    this.#ke = r;
  }
  toolsMachine(r) {
    let l = this.#ae,
      m = this.#H.get(r ?? ""),
      F = l?.said && !l.keepsAgentShells;
    return l && m?.mark !== void 0 && !F
      ? { ...l, shell: m.shell === void 0 ? l.directory?.path : m.shell, shellNotNamed: m.shellNotNamed }
      : l;
  }
  requireOwnFolder(r) {
    this.#xe.add(r);
  }
  needsOwnFolder(r) {
    return this.#xe.has(r ?? "");
  }
  keepAgentShell(r, l) {
    if (this.needsOwnFolder(l)) this.requireOwnFolder(r);
    if (this.#ae === void 0 || this.#H.has(r)) return;
    let m = this.#H.get(l ?? ""),
      { shell: F, shellNotNamed: Z } = m ?? this.#ae,
      Q = m ? m.mark : this.#ve;
    this.#H.set(r, { shell: F, shellNotNamed: Z, mark: Q });
  }
  restoreAgentShell(r, l) {
    if (this.#ae !== void 0 && !this.#H.has(r)) this.#H.set(r, { ...l, mark: qf });
  }
  agentShell(r) {
    let l = this.#H.get(r ?? "");
    if (r === void 0 || l === void 0) return;
    let { mark: m } = l,
      F = m === void 0 ? void 0 : this.toolsMachine(r),
      Z = F?.shell ?? F?.shellNotNamed;
    return { mark: m, directory: Z };
  }
  replaceShellMark(r, l, m) {
    for (let F of this.#H.values()) if (F.mark === void 0 && r !== void 0) ((F.mark = r), (F.shell = l));
    this.#ve = m;
  }
  moveAgentShell(r, l, m) {
    this.#H.set(r, { mark: l, shell: m });
  }
  replaceToolsMachine(r) {
    this.#ae = r;
  }
  sessionBypassPermissionsMode() {
    return this.#Ee;
  }
  replaceSessionBypassPermissionsMode(r) {
    this.#Ee = r;
  }
  disableSlashCommands() {
    return this.#Ce;
  }
  replaceDisableSlashCommands(r) {
    this.#Ce = r;
  }
  disableFileMentions() {
    return this.#Re;
  }
  replaceDisableFileMentions(r) {
    this.#Re = r;
  }
  holdsPersonHeldConnectors() {
    return this.#_e;
  }
  replaceHoldsPersonHeldConnectors(r) {
    this.#_e = r;
  }
  sessionUploadsDir() {
    return this.#we;
  }
  replaceSessionUploadsDir(r) {
    this.#we = r;
  }
  localUploadsRoot() {
    return this.#Ae;
  }
  replaceLocalUploadsRoot(r) {
    this.#Ae = r;
  }
  uploadsKeptIn() {
    return this.#Te;
  }
  replaceUploadsKeptIn(r) {
    this.#Te = r;
  }
  mayForwardHomeSettings() {
    return this.#Oe;
  }
  replaceMayForwardHomeSettings(r) {
    this.#Oe = r;
  }
  homeSettingsHostConsent() {
    return this.#Pe;
  }
  replaceHomeSettingsHostConsent(r) {
    this.#Pe = r;
  }
  scheduledTasksEnabled() {
    return this.#le;
  }
  replaceScheduledTasksEnabled(r) {
    let l = r && !this.#le;
    if (((this.#le = r), l)) this.#Qe.emit();
  }
  onScheduledTasksEnabled(r) {
    return this.#Qe.subscribe(r);
  }
  initJsonSchema() {
    return this.#Ie;
  }
  replaceInitJsonSchema(r) {
    this.#Ie = r;
  }
  cliSessionConfigCarried() {
    return this.#Le;
  }
  replaceCliSessionConfigCarried(r) {
    this.#Le = r;
  }
  cloudLaunchCarriesOnlyModel() {
    return this.#De;
  }
  replaceCloudLaunchCarriesOnlyModel(r) {
    this.#De = r;
  }
  cloudReopenDropsConfig() {
    return this.#Me;
  }
  replaceCloudReopenDropsConfig(r) {
    this.#Me = r;
  }
  givenFlags() {
    return this.#Fe;
  }
  replaceGivenFlags(r) {
    this.#Fe = r;
  }
  forkRestrictedLaunchConfig() {
    return this.#Ne;
  }
  replaceForkRestrictedLaunchConfig(r) {
    this.#Ne = r;
  }
  forkReplayLaunchConfig() {
    return this.#Ue;
  }
  spareClaimState() {
    return this.#Ge;
  }
  replaceSpareClaimState(r) {
    this.#Ge = r;
  }
  spareRelocated() {
    return this.#$e;
  }
  replaceSpareRelocated(r) {
    this.#$e = r;
  }
  leavesStartingFolderAlone() {
    return this.#Ve;
  }
  markLeavesStartingFolderAlone() {
    this.#Ve = !0;
  }
  runsSubcommand() {
    return this.#ze;
  }
  markRunsSubcommand() {
    this.#ze = !0;
  }
  setsUpExtensions() {
    return this.#qe;
  }
  markSetsUpExtensions() {
    this.#qe = !0;
  }
  spareHeldSettingsAgent() {
    return this.#Je;
  }
  replaceSpareHeldSettingsAgent(r) {
    this.#Je = r;
  }
  spareHeldPluginIds() {
    return this.#ue;
  }
  spareHeldRequiredPlugin() {
    return this.#Ye;
  }
  replaceSpareHeldRequiredPlugin(r) {
    this.#Ye = r;
  }
  addSpareHeldPluginId(r) {
    this.#ue = new Set([...this.#ue, r]);
  }
  spareParkedAtMs() {
    return this.#Xe;
  }
  replaceSpareParkedAtMs(r) {
    this.#Xe = r;
  }
  spareHeldMcpServers() {
    return this.#Ze;
  }
  replaceSpareHeldMcpServers(r) {
    this.#Ze = r;
  }
  replaceForkReplayLaunchConfig(r) {
    this.#Ue = r;
  }
  spareClaim() {
    return this.#He;
  }
  replaceSpareClaim(r) {
    this.#He = r;
  }
  projectConfigRoot() {
    return this.#Be;
  }
  replaceProjectConfigRoot(r) {
    this.#Be = r;
  }
  checkoutStandIns() {
    return this.#We;
  }
  namedCheckouts() {
    return this.#de;
  }
  standInRulesFromCheckout() {
    return this.#Ke;
  }
  markStandInRulesFromCheckout() {
    this.#Ke = !0;
  }
  keptCheckoutsLocalSettingsStoreRoot() {
    return this.#je;
  }
  replaceKeptCheckoutsLocalSettingsStoreRoot(r) {
    this.#je = r;
  }
  replaceCheckoutStandIns(r) {
    ((this.#de = [...r].sort((l, m) => m.checkout.length - l.checkout.length)),
      (this.#We = this.#de.filter(({ isKept: l }) => !l)));
  }
  reset() {
    ((this.#e = !1),
      (this.#t = !1),
      (this.#n = !1),
      (this.#r = !1),
      (this.#o = void 0),
      (this.#s = null),
      (this.#i = !1),
      (this.#Ge = "none"),
      (this.#$e = !1),
      (this.#Ve = !1),
      (this.#ze = !1),
      (this.#qe = !1),
      (this.#Je = void 0),
      (this.#ue = new Set()),
      (this.#Ye = !1),
      (this.#Xe = void 0),
      (this.#Ze = {}),
      (this.#a = !1),
      (this.#l = void 0),
      (this.#f = !1),
      (this.#He = void 0),
      (this.#c = !1),
      (this.#d = !1),
      (this.#p = void 0),
      (this.#u = !1),
      (this.#g = !1),
      (this.#m = !1),
      (this.#_ = ""),
      (this.#h = null),
      this.replaceWorkspaceRestrictionUnsubscribe(null),
      (this.#k = new Map()),
      (this.#y = "cli"),
      (this.#b = "fresh"),
      (this.#v = void 0),
      (this.#x = !1),
      (this.#R = !1),
      (this.#E = []),
      (this.#w = !1),
      (this.#C = !1),
      (this.#A = !1),
      (this.#T = new Set()),
      (this.#O = new Map()),
      (this.#P = !1),
      (this.#I = !1),
      (this.#B = !1),
      (this.#W = !1),
      (this.#L = !1),
      (this.#K = "none"),
      (this.#j = !1),
      (this.#G = !1),
      (this.#D = !1),
      (this.#$ = !1),
      (this.#M = !1),
      (this.#ee = void 0),
      (this.#te = void 0),
      (this.#F = void 0),
      (this.#N = void 0),
      (this.#V = void 0),
      (this.#ne = !1),
      (this.#ie = !1),
      (this.#z = !1),
      (this.#U = []),
      (this.#q = !1),
      (this.#se = void 0),
      (this.#J = !1),
      (this.#re = !1),
      (this.#oe = void 0),
      (this.#Y = void 0),
      (this.#Z = void 0),
      (this.#Q = !1),
      (this.#ce = void 0),
      (this.#pe = void 0),
      (this.#ge = !1),
      (this.#fe = !1),
      (this.#he = !1),
      (this.#me = void 0),
      (this.#Se = !1),
      (this.#ye = !1),
      (this.#be = !1),
      (this.#ke = !1),
      (this.#ae = void 0),
      (this.#ve = void 0),
      this.#H.clear(),
      this.#xe.clear(),
      (this.#Ee = !1),
      (this.#Ce = !1),
      (this.#Re = !1),
      (this.#_e = !1),
      (this.#we = null),
      (this.#Ae = null),
      (this.#Te = null),
      (this.#Oe = !0),
      (this.#Pe = null),
      (this.#le = !1),
      (this.#Ie = null),
      (this.#Le = !1),
      (this.#De = !1),
      (this.#Me = !1),
      (this.#Fe = []),
      (this.#Ne = !1),
      (this.#Ue = {}),
      (this.#Be = null),
      (this.#We = []),
      (this.#de = []),
      (this.#Ke = !1),
      (this.#je = void 0));
  }
}
class Ra {
  #e = void 0;
  #t = [];
  #n = [];
  #r = void 0;
  #o = void 0;
  #s = null;
  #i = null;
  #a = !1;
  #l = null;
  #f;
  #c = lu();
  #d = null;
  #p = !0;
  #u = !1;
  flagSettingsPath() {
    return this.#e;
  }
  replaceFlagSettingsPath(r) {
    this.#e = r;
  }
  flagAgentsFilePaths() {
    return this.#t;
  }
  replaceFlagAgentsFilePaths(r) {
    this.#t = r;
  }
  flagMcpConfigFilePaths() {
    return this.#n;
  }
  replaceFlagMcpConfigFilePaths(r) {
    this.#n = r;
  }
  flagSettingsExpectedContent() {
    return this.#r;
  }
  replaceFlagSettingsExpectedContent(r) {
    this.#r = r;
  }
  flagSettingsFilePinnedContent() {
    return this.#o;
  }
  replaceFlagSettingsFilePinnedContent(r) {
    this.#o = r;
  }
  flagSettingsInline() {
    return this.#s;
  }
  replaceFlagSettingsInline(r) {
    this.#s = r;
  }
  parentManagedSettings() {
    return this.#i;
  }
  replaceParentManagedSettings(r, l = null, m) {
    ((this.#i = r), (this.#l = l), (this.#f = m));
  }
  desktopProfileSettings() {
    return this.#f;
  }
  parentManagedSettingsInvalid() {
    return this.#a;
  }
  replaceParentManagedSettingsInvalid(r) {
    this.#a = r;
  }
  parentOrganizationSettings() {
    return this.#l;
  }
  allowedSettingSources() {
    return this.#c;
  }
  replaceAllowedSettingSources(r) {
    this.#c = r;
  }
  allowedSettingSourcesWithoutRepoDirSources() {
    let r = this.#c;
    if (this.#d?.of !== r)
      this.#d = { of: r, result: r.filter((l) => l !== "projectSettings" && l !== "localSettings") };
    return this.#d.result;
  }
  chatStartFolderHoldOn() {
    return this.#p;
  }
  replaceChatStartFolderHoldOn(r) {
    this.#p = r;
  }
  useCoworkPlugins() {
    return this.#u;
  }
  replaceUseCoworkPlugins(r) {
    this.#u = r;
  }
  reset() {
    ((this.#e = void 0),
      (this.#t = []),
      (this.#n = []),
      (this.#r = void 0),
      (this.#o = void 0),
      (this.#s = null),
      (this.#i = null),
      (this.#a = !1),
      (this.#l = null),
      (this.#f = void 0),
      (this.#c = lu()),
      (this.#d = null),
      (this.#p = !0),
      (this.#u = !1));
  }
}
function lu() {
  return ["userSettings", "projectSettings", "localSettings", "flagSettings", "policySettings"];
}
ot();
function Ir(r) {
  return vr(r).toUpperCase().toLowerCase();
}
class wa {
  #e = [];
  #t = [];
  #n = new Set();
  #r = [];
  #o = void 0;
  #s = new Map();
  #i = new Map();
  #a = new Map();
  #l = new Map();
  #f = new Map();
  #c = new Map();
  #d = new Map();
  #p = [];
  #u = new Set();
  #g = new Map();
  #m = new Set();
  #_ = new Map();
  #h = new Map();
  #S = new Map();
  #k = void 0;
  #y = [];
  #b = [];
  #v = !1;
  #x = void 0;
  #R = void 0;
  #E = void 0;
  inlinePlugins() {
    return this.#e;
  }
  replaceInlinePlugins(r) {
    this.#e = r;
  }
  inlinePluginsNoMcp() {
    return this.#t;
  }
  replaceInlinePluginsNoMcp(r) {
    this.#t = r;
  }
  organizationPluginKeys() {
    return this.#n;
  }
  replaceOrganizationPluginKeys(r) {
    this.#n = r;
  }
  inlinePluginUrls() {
    return this.#r;
  }
  replaceInlinePluginUrls(r) {
    this.#r = r;
  }
  syncedPluginDirs() {
    return this.#o ?? [];
  }
  syncedPluginDirsRegistered() {
    return this.#o !== void 0;
  }
  syncedPluginAttestation(r) {
    return this.#s.get(r);
  }
  syncedPluginRowId(r) {
    return this.#i.get(r);
  }
  replaceSyncedPluginDirs(r, l = new Map(), m = new Map()) {
    ((this.#o = r), (this.#s = l), (this.#i = m), (this.#a = this.#C(this.#a)));
  }
  clearSyncedPluginDirs() {
    ((this.#o = void 0),
      (this.#s = new Map()),
      (this.#i = new Map()),
      (this.#a = new Map()),
      (this.#l = new Map()));
  }
  attestedOfficialPluginMarketplace(r) {
    return this.#a.get(r);
  }
  isOfficiallyPublishedPlugin(r, l) {
    let m = this.#f.get(r);
    if (m !== void 0) return l === void 0 || l === m;
    let F = this.#c.get(r);
    if (F !== void 0) {
      let Q = this.#d.get(F.rowId);
      return (
        (l === void 0 || l === F.dir) &&
        F.digest !== void 0 &&
        F.digest === Q?.contentDigest &&
        Q.pluginName === r.slice(0, r.lastIndexOf("@"))
      );
    }
    let Z = this.#l.get(r);
    return Z !== void 0 && (l === void 0 || l === Z.dir) && this.#w(r, Z) === void 0;
  }
  syncedCopyRefusals() {
    return new Map([...this.#l].map(([r, l]) => [r, this.#w(r, l)]));
  }
  #w(r, l) {
    let m = this.#s.get(l.dir);
    if (m?.fromAccountList !== !0) return "not_vouched";
    if (l.digest === void 0) return "not_hashed";
    if (l.digest !== m.contentDigest) return "digest_differs";
    if (m.pluginName !== r.slice(0, r.lastIndexOf("@"))) return "other_name";
    return this.#i.get(l.dir) === l.rowId ? void 0 : "other_row";
  }
  replaceOfficialPublicationCopies(r, l, m) {
    ((this.#l = r), (this.#f = l), (this.#c = m));
  }
  mountedCopies() {
    return this.#c;
  }
  replacePublishedRows(r) {
    this.#d = r;
  }
  replaceAttestedOfficialPluginIds(r) {
    this.#a = this.#C(r);
  }
  #C(r) {
    let l = new Set(
      [...this.#s.values()].flatMap((m) =>
        m.fromAccountList ? [] : [`${m.pluginName}@${m.marketplace}`],
      ),
    );
    return new Map([...r].filter(([m, F]) => l.has(`${m.slice(0, m.lastIndexOf("@"))}@${F}`)));
  }
  additionalDirectoriesForClaudeMd() {
    return this.#p;
  }
  hasAdditionalDirectoryForClaudeMd(r) {
    return this.#u.has(r);
  }
  replaceAdditionalDirectoriesForClaudeMd(r) {
    ((this.#p = r), (this.#u = new Set(r)));
  }
  directoriesListedWithNoGrant(r) {
    return this.#g.get(Ir(r)) ?? new Set();
  }
  allDirectoriesListedWithNoGrant() {
    return new Set([...this.#g.values()].flatMap((r) => [...r]));
  }
  noteDirectoryListedWithNoGrant(r, l) {
    let m = new Map(this.#g);
    for (let F of [Ir(l), Ir(r)]) m.set(F, new Set([...(m.get(F) ?? []), r]));
    if (((this.#g = m), [...this.#m].some((F) => Ir(F) === Ir(l))))
      this.noteDirectoryAttachedMidSession(r);
  }
  directoriesAttachedMidSession() {
    return this.#m;
  }
  noteDirectoryAttachedMidSession(r) {
    this.#m = new Set([...this.#m, r]);
  }
  addedFolderConfigRoots() {
    return this.#_;
  }
  withheldFolderRealPaths() {
    return this.#h;
  }
  retiredConfigRoots() {
    return this.#S;
  }
  claudeMdAdditionalDirectoriesAsked() {
    return this.#k;
  }
  askClaudeMdAdditionalDirectories(r) {
    this.#k = r;
  }
  instructionDirectories() {
    return this.#y;
  }
  replaceInstructionDirectories(r) {
    this.#y = r;
  }
  allowedChannels() {
    return this.#b;
  }
  replaceAllowedChannels(r) {
    this.#b = r;
  }
  hasDevChannels() {
    return this.#v;
  }
  replaceHasDevChannels(r) {
    this.#v = r;
  }
  sessionSkillAllowlist() {
    return this.#x;
  }
  replaceSessionSkillAllowlist(r) {
    this.#x = r;
  }
  chromeFlagOverride() {
    return this.#R;
  }
  replaceChromeFlagOverride(r) {
    this.#R = r;
  }
  teammateAgentId() {
    return this.#E;
  }
  replaceTeammateAgentId(r) {
    this.#E = r;
  }
  reset() {
    ((this.#e = []),
      (this.#t = []),
      (this.#n = new Set()),
      (this.#r = []),
      this.clearSyncedPluginDirs(),
      (this.#f = new Map()),
      (this.#c = new Map()),
      (this.#d = new Map()),
      (this.#p = []),
      (this.#u = new Set()),
      (this.#g = new Map()),
      (this.#m = new Set()),
      (this.#_ = new Map()),
      (this.#h = new Map()),
      (this.#S = new Map()),
      (this.#k = void 0),
      (this.#y = []),
      (this.#b = []),
      (this.#v = !1),
      (this.#x = void 0),
      (this.#R = void 0),
      (this.#E = void 0));
  }
}
class Aa {
  #e = null;
  #t = null;
  #n = new Set();
  modelStrings() {
    return this.#e;
  }
  replaceModelStrings(r) {
    this.#e = r;
  }
  invalidate() {
    ((this.#e = null), (this.#n = new Set()));
  }
  admin3PSteeringSnapshot() {
    return this.#t;
  }
  recordAdmin3PSteeringSnapshot(r) {
    this.#t = r;
  }
  probeRefutedDocumentDefaults() {
    return this.#n;
  }
  recordProbeRefutedDocumentDefault(r) {
    this.#n.add(r);
  }
  reset() {
    ((this.#e = null), (this.#t = null), (this.#n = new Set()));
  }
}
var du = [];
class Ta {
  #e = [];
  #t = [];
  #n = void 0;
  errorLog() {
    return this.#e;
  }
  recordError(r) {
    if (this.#e.length >= 100) this.#e.shift();
    this.#e.push(r);
  }
  recordSlowOperation(r, l) {
    return;
  }
  slowOperations() {
    if (this.#t.length === 0) return du;
    let r = Date.now();
    if (this.#t.some((l) => r - l.timestamp >= 1e4)) {
      if (((this.#t = this.#t.filter((l) => r - l.timestamp < 1e4)), this.#t.length === 0)) return du;
    }
    return this.#t;
  }
  recordDevBarAlert(r) {
    return;
  }
  devBarAlert() {
    let r = this.#n;
    if (r && Date.now() - r.timestamp >= 60000) {
      this.#n = void 0;
      return;
    }
    return r;
  }
  reset() {
    ((this.#e = []), (this.#t = []), (this.#n = void 0));
  }
}
function uu() {
  return { direct: { strict: null, customer: null }, proxied: { strict: null, customer: null } };
}
function cu() {
  return {
    rateTokens: null,
    rateLastRefillMs: null,
    featureOkLogged: !1,
    reportedDropReasons: new Set(),
  };
}
class Oa {
  #e = null;
  #t = null;
  #n = null;
  #r = null;
  #o = null;
  #s = null;
  #i = null;
  #a = null;
  #l = null;
  #f = null;
  #c = null;
  #d = null;
  #p = null;
  #u = [];
  #g = [];
  #m = !1;
  #_ = null;
  #h = cu();
  #S = null;
  #k = null;
  #y = null;
  #b = uu();
  #v = null;
  #x = null;
  installMeter(r, l, { omitUnits: m = !1 } = {}) {
    this.#e = r;
    let F = (Z) => (m ? void 0 : Z);
    ((this.#t = l("claude_code.session.count", { description: "Count of CLI sessions started" })),
      (this.#n = l("claude_code.lines_of_code.count", {
        description:
          "Count of lines of code modified, with the 'type' attribute indicating whether lines were added or removed and the 'model' attribute indicating which model made the change",
      })),
      (this.#r = l("claude_code.pull_request.count", {
        description: "Number of pull requests created",
      })),
      (this.#o = l("claude_code.commit.count", { description: "Number of git commits created" })),
      (this.#s = l("claude_code.cost.usage", {
        description: "Cost of the Claude Code session",
        unit: F("USD"),
      })),
      (this.#i = l("claude_code.token.usage", {
        description: "Number of tokens used",
        unit: F("tokens"),
      })),
      (this.#a = l("claude_code.code_edit_tool.decision", {
        description:
          "Count of code editing tool permission decisions (accept/reject) for Edit, Write, and NotebookEdit tools",
      })),
      (this.#l = l("claude_code.active_time.total", {
        description: "Total active time in seconds",
        unit: F("s"),
      })));
  }
  meter() {
    return this.#e;
  }
  sessionCounter() {
    return this.#t;
  }
  locCounter() {
    return this.#n;
  }
  prCounter() {
    return this.#r;
  }
  commitCounter() {
    return this.#o;
  }
  costCounter() {
    return this.#s;
  }
  tokenCounter() {
    return this.#i;
  }
  codeEditToolDecisionCounter() {
    return this.#a;
  }
  activeTimeCounter() {
    return this.#l;
  }
  statsStore() {
    return this.#f;
  }
  replaceStatsStore(r) {
    this.#f = r;
  }
  loggerProvider() {
    return this.#c;
  }
  replaceLoggerProvider(r) {
    this.#c = r;
  }
  eventLogger() {
    return this.#d;
  }
  eventLoggerOwner() {
    return this.#p;
  }
  attachEventLogger(r, l, m = !1) {
    if (((this.#d = r), (this.#m = m), (this.#p = r ? l : null), !r)) return;
    let F = this.#u;
    if (((this.#u = null), F)) for (let Z of F) r.emit(Z);
    for (let Z of this.#g.splice(0)) this.emitPluginRecord(Z);
  }
  emitPluginRecord(r) {
    if (this.#d !== null) {
      if (this.#m) this.#d.emit(r());
    } else if (this.isWindowOpen() && this.#g.length < 1500) this.#g.push(r);
  }
  bufferPendingEvent(r) {
    if (this.#u === null || this.#u.length >= 100) return !1;
    return (this.#u.push(r), !0);
  }
  closeWindow(r) {
    ((this.#u = null), (this.#g = []), (this.#_ = r));
  }
  windowCloseCause() {
    return this.#_;
  }
  isWindowOpen() {
    return this.#u !== null;
  }
  hostOtel() {
    return this.#h;
  }
  meterProvider() {
    return this.#S;
  }
  replaceMeterProvider(r) {
    this.#S = r;
  }
  tracerProvider() {
    return this.#k;
  }
  replaceTracerProvider(r) {
    this.#k = r;
  }
  cachedTelemetryResource() {
    return this.#y;
  }
  replaceCachedTelemetryResource(r) {
    this.#y = r;
  }
  cachedOtlpHttpAgentFactory(r, l) {
    return this.#b[r ? "proxied" : "direct"][l];
  }
  replaceCachedOtlpHttpAgentFactory(r, l, m) {
    this.#b[r ? "proxied" : "direct"][l] = m;
  }
  inClusterOtlpTrustRoots() {
    return this.#v;
  }
  replaceInClusterOtlpTrustRoots(r) {
    this.#v = r;
  }
  inClusterOtlpAgentFactory() {
    return this.#x;
  }
  replaceInClusterOtlpAgentFactory(r) {
    this.#x = r;
  }
  reset() {
    ((this.#e = null),
      (this.#t = null),
      (this.#n = null),
      (this.#r = null),
      (this.#o = null),
      (this.#s = null),
      (this.#i = null),
      (this.#a = null),
      (this.#l = null),
      (this.#f = null),
      (this.#c = null),
      (this.#d = null),
      (this.#p = null),
      (this.#u = []),
      (this.#g = []),
      (this.#_ = null),
      (this.#h = cu()),
      (this.#S = null),
      (this.#k = null),
      (this.#y = null),
      (this.#b = uu()),
      (this.#v = null),
      (this.#x = null));
  }
}
function pu(r, l) {
  return (
    r.accountUuid === l.accountUuid &&
    r.emailAddress === l.emailAddress &&
    r.organizationUuid === l.organizationUuid
  );
}
class Pa {
  #e = void 0;
  #t = null;
  #n = void 0;
  #r = new Set();
  #o = !1;
  #s = null;
  #i = null;
  #a = void 0;
  #l = void 0;
  #f = new Set();
  #c = new Map();
  #d = void 0;
  #p = null;
  #u = new Set();
  #g = null;
  #m = 0;
  #_ = null;
  bearerPlanRecorded = p();
  #h = null;
  #S = null;
  #k = !1;
  #y = [];
  #b = "single";
  #v = null;
  #x = !1;
  #R = !1;
  #E = () => !1;
  #w = null;
  #C = void 0;
  #A = null;
  #T = null;
  sessionIngressToken() {
    return this.#e;
  }
  replaceSessionIngressToken(r) {
    this.#e = r;
  }
  inferenceRequestToken() {
    return this.#t;
  }
  replaceInferenceRequestToken(r) {
    this.#t = r;
  }
  oauthTokenFromFd() {
    return this.#n;
  }
  replaceOauthTokenFromFd(r) {
    this.#n = r;
  }
  oauthTokensFromHost() {
    return this.#r;
  }
  noteOauthTokenFromHost(r) {
    this.#r.add(r);
  }
  oauthTokenFromBackgroundSnapshot() {
    return this.#o;
  }
  replaceOauthTokenFromBackgroundSnapshot(r) {
    this.#o = r;
  }
  loginStashedInTokenSlot() {
    return this.#s;
  }
  replaceLoginStashedInTokenSlot(r) {
    this.#s = r;
  }
  oauthOrgFromBackgroundSnapshot() {
    return this.#i;
  }
  replaceOauthOrgFromBackgroundSnapshot(r) {
    this.#i = r;
  }
  oauthScopesFromFd() {
    return this.#a;
  }
  replaceOauthScopesFromFd(r) {
    this.#a = r;
  }
  apiKeyFromFd() {
    return this.#l;
  }
  replaceApiKeyFromFd(r) {
    this.#l = r;
  }
  descriptorAnnouncementConsumed(r) {
    return this.#f.has(r);
  }
  markDescriptorAnnouncementConsumed(r) {
    this.#f.add(r);
  }
  credentialRoad(r) {
    return this.#c.get(r);
  }
  noteCredentialRoad(r, l, m) {
    if (m !== null && !this.#c.has(r)) this.#c.set(r, l);
  }
  gatewayTokenFromDescriptor() {
    return this.#d;
  }
  replaceGatewayTokenFromDescriptor(r) {
    this.#d = r;
  }
  resetFdCredentialState() {
    ((this.#e = void 0),
      (this.#n = void 0),
      this.#r.clear(),
      (this.#o = !1),
      (this.#s = null),
      (this.#i = null),
      (this.#a = void 0),
      (this.#l = void 0));
  }
  gatewayAuth() {
    return this.#p;
  }
  replaceGatewayAuth(r) {
    this.#p = r;
  }
  isGatewayHostHeldStrict(r) {
    return this.#u.has(r);
  }
  holdGatewayHostStrict(r) {
    this.#u.add(r);
  }
  releaseGatewayHost(r) {
    this.#u.delete(r);
  }
  gatewayServerProcess() {
    return this.#R;
  }
  replaceGatewayServerProcess(r) {
    this.#R = r;
  }
  gatewayRequiredByHostPolicy(r) {
    return this.#E(r);
  }
  replaceGatewayRequiredByHostPolicyReader(r) {
    this.#E = r;
  }
  authenticatedAccount() {
    return this.#g;
  }
  authenticatedAccountEpoch() {
    return this.#m;
  }
  stampAuthenticatedAccount(r) {
    let l = this.#g;
    if (r !== null && l !== null && pu(r, l)) {
      if (r.seatTier !== l.seatTier) this.#g = r;
      return;
    }
    ((this.#m += 1), (this.#g = r), (this.#_ = null));
    let m = r !== null && this.#S !== null && pu(r, this.#S);
    if (((this.#S = null), (this.#k = !1), (this.#x = !1), !m))
      ((this.#h = null), (this.#y = []), (this.#b = "single"), (this.#v = null));
  }
  dropAuthenticatedAccountForNewToken(r) {
    let l = this.#g ?? this.#S,
      m = !r || (this.#g === null && this.#k),
      F = this.#h,
      Z = this.#y,
      Q = this.#b,
      ee = this.#v;
    (this.stampAuthenticatedAccount(null),
      (this.#S = l),
      (this.#k = m),
      (this.#h = F),
      (this.#y = Z),
      (this.#b = Q),
      (this.#v = ee),
      (this.#x = !0));
  }
  tokenAdoptedSinceStamp() {
    return this.#x;
  }
  programUseCaseOwner() {
    return this.#k ? null : this.#S;
  }
  programUseCaseAwaitsAccount() {
    return this.#k;
  }
  bearerPlan() {
    return this.#_;
  }
  replaceBearerPlan(r) {
    ((this.#_ = r), this.bearerPlanRecorded.emit());
  }
  programUseCaseId() {
    return this.#h;
  }
  replaceProgramUseCaseId(r) {
    this.#h = r;
  }
  programUseCaseChoices() {
    return this.#y;
  }
  replaceProgramUseCaseChoices(r) {
    this.#y = r;
  }
  programUseCaseChoiceMode() {
    return this.#b;
  }
  replaceProgramUseCaseChoiceMode(r) {
    this.#b = r;
  }
  programUseCaseRefusal() {
    return this.#v;
  }
  replaceProgramUseCaseRefusal(r) {
    this.#v = r;
  }
  startupPolicySnapshot() {
    return this.#C;
  }
  replaceStartupPolicySnapshot(r) {
    this.#C = r;
  }
  gatewayRefreshInFlight() {
    return this.#w;
  }
  replaceGatewayRefreshInFlight(r) {
    this.#w = r;
  }
  sdkOAuthTokenRefreshCallback() {
    return this.#A;
  }
  replaceSdkOAuthTokenRefreshCallback(r) {
    this.#A = r;
  }
  hostAuthTokenRefreshCallback() {
    return this.#T;
  }
  replaceHostAuthTokenRefreshCallback(r) {
    this.#T = r;
  }
  resetForTests() {
    ((this.#e = null),
      (this.#t = null),
      (this.#n = null),
      this.#r.clear(),
      (this.#o = !1),
      (this.#s = null),
      (this.#a = void 0),
      (this.#l = null),
      this.#f.clear(),
      this.#c.clear(),
      (this.#d = void 0),
      (this.#p = null),
      this.#u.clear(),
      (this.#g = null),
      (this.#m = 0),
      (this.#_ = null),
      this.bearerPlanRecorded.clear(),
      (this.#S = null),
      (this.#k = !1),
      (this.#h = null),
      (this.#y = []),
      (this.#b = "single"),
      (this.#v = null),
      (this.#x = !1),
      (this.#R = !1),
      (this.#E = () => !1),
      (this.#w = null),
      (this.#C = void 0),
      (this.#A = null),
      (this.#T = null));
  }
}
class Ia {
  #e = void 0;
  #t = !1;
  #n = !1;
  #r;
  directConnectServerUrl() {
    return this.#e;
  }
  replaceDirectConnectServerUrl(r) {
    this.#e = r;
  }
  connectNonBlocking() {
    return this.#t;
  }
  replaceConnectNonBlocking(r) {
    this.#t = r;
  }
  strictConfig() {
    return this.#n;
  }
  replaceStrictConfig(r) {
    this.#n = r;
  }
  registerEnsureConnectedClient(r) {
    this.#r = r;
  }
  ensureConnectedClient() {
    return this.#r;
  }
  reset() {
    ((this.#e = void 0), (this.#t = !1), (this.#n = !1));
  }
}
class Go {
  ofServingFork;
  #e = null;
  #t = new Map();
  #n = new Map();
  #r = new Set();
  #o = new Set();
  #s = new Set();
  #i = new Set();
  #a = new Set();
  #l = new Set();
  #f = new Map();
  #c = new Map();
  #d = new Map();
  #p = new Map();
  #u = !1;
  #g = !1;
  #m = !1;
  #_ = !1;
  #h = !1;
  #S = !1;
  #k = !1;
  #y = !1;
  #b = !1;
  #v = !1;
  #x = !1;
  #R = !1;
  #E = new Set();
  #w = !1;
  #C = new Set();
  #A = !1;
  #T = !1;
  #O = !1;
  #P = new Set();
  #I = !1;
  #B = !1;
  #W = !1;
  #L = new Map();
  #K = void 0;
  #j = void 0;
  #G = !1;
  #D = void 0;
  #$ = !1;
  #M = !1;
  #ee = void 0;
  #te = void 0;
  #X = void 0;
  #F = !1;
  #N = !1;
  blockLimitStopChanged = p();
  #V = !1;
  #ne = void 0;
  #ie = void 0;
  #z = void 0;
  #U = void 0;
  #q = void 0;
  #J = !1;
  #re = 0;
  #oe = !1;
  #se = 0;
  #Y = new Map();
  #Z = new Map();
  #Q = new Map();
  forkCopy() {
    let r = new Go();
    return (
      (r.#e = Xe(this.#e)),
      (r.#t = Xe(this.#t)),
      (r.#n = Xe(this.#n)),
      (r.#r = Xe(this.#r)),
      (r.#o = Xe(this.#o)),
      (r.#s = Xe(this.#s)),
      (r.#i = Xe(this.#i)),
      (r.#a = Xe(this.#a)),
      (r.#l = Xe(this.#l)),
      (r.#f = Xe(this.#f)),
      (r.#c = Xe(this.#c)),
      (r.#d = Xe(this.#d)),
      (r.#p = Xe(this.#p)),
      (r.#u = Xe(this.#u)),
      (r.#g = Xe(this.#g)),
      (r.#m = Xe(this.#m)),
      (r.#_ = Xe(this.#_)),
      (r.#h = Xe(this.#h)),
      (r.#S = Xe(this.#S)),
      (r.#k = Xe(this.#k)),
      (r.#y = Xe(this.#y)),
      (r.#b = Xe(this.#b)),
      (r.#v = Xe(this.#v)),
      (r.#R = Xe(this.#R)),
      (r.#E = Xe(this.#E)),
      (r.#w = Xe(this.#w)),
      (r.#C = Xe(this.#C)),
      (r.#A = Xe(this.#A)),
      (r.#T = Xe(this.#T)),
      (r.#O = Xe(this.#O)),
      (r.#P = Xe(this.#P)),
      (r.#I = Xe(this.#I)),
      (r.#B = Xe(this.#B)),
      (r.#W = Xe(this.#W)),
      (r.#L = Xe(this.#L)),
      (r.#K = Xe(this.#K)),
      (r.#j = Xe(this.#j)),
      (r.#G = Xe(this.#G)),
      (r.#D = Xe(this.#D)),
      (r.#$ = Xe(this.#$)),
      (r.#M = Xe(this.#M)),
      (r.#X = Xe(this.#X)),
      (r.#F = Xe(this.#F)),
      (r.#N = Xe(this.#N)),
      (r.#V = Xe(this.#V)),
      (r.#z = Xe(this.#z)),
      (r.#U = Xe(this.#U)),
      (r.#q = Xe(this.#q)),
      (r.#J = Xe(this.#J)),
      (r.#Y = Xe(this.#Y)),
      (r.#Z = Xe(this.#Z)),
      (r.#Q = Xe(this.#Q)),
      r
    );
  }
  promptCache1hAllowlist() {
    return this.#e;
  }
  replacePromptCache1hAllowlist(r) {
    this.#e = r;
  }
  thinkingTypeOverrides() {
    return this.#t;
  }
  recordThinkingTypeOverride(r, l) {
    this.#t.set(r, l);
  }
  servedModelsByRequestedModel() {
    return this.#n;
  }
  recordServedModels(r, l) {
    this.#n.set(r, l);
  }
  effortUnsupportedModels() {
    return this.#r;
  }
  markEffortUnsupported(r) {
    this.#r.add(r);
  }
  disabledThinkingRefusedModels() {
    return this.#o;
  }
  markDisabledThinkingRefused(r) {
    this.#o.add(r);
  }
  clearDisabledThinkingRefused() {
    this.#o = new Set();
  }
  temperatureRefusedModels() {
    return this.#s;
  }
  markTemperatureRefused(r) {
    this.#s.add(r);
  }
  clearTemperatureRefused() {
    this.#s = new Set();
  }
  structuredOutputsUnsupportedModels() {
    return this.#i;
  }
  markStructuredOutputsUnsupported(r) {
    this.#i.add(r);
  }
  clearStructuredOutputsUnsupported() {
    this.#i = new Set();
  }
  eagerInputStreamingRefusedModels() {
    return this.#a;
  }
  markEagerInputStreamingRefused(r) {
    this.#a.add(r);
  }
  clearEagerInputStreamingRefused() {
    this.#a = new Set();
  }
  context1mRefusedModels() {
    return this.#l;
  }
  markContext1mRefused(r) {
    this.#l.add(r);
  }
  clearContext1mRefused() {
    this.#l = new Set();
  }
  learnedMaxTokens() {
    return this.#f;
  }
  betasDroppedInPlainMode() {
    return this.#d;
  }
  refusedBetas(r) {
    return this.#c.get(r) ?? [];
  }
  markBetaRefused(r, l) {
    let m = this.#c.get(r);
    if (m) m.add(l);
    else this.#c.set(r, new Set([l]));
  }
  learnedEffortCaps() {
    return this.#p;
  }
  midConvCachePromotionRejected() {
    return this.#u;
  }
  markMidConvCachePromotionRejected() {
    this.#u = !0;
  }
  toolProvenanceServerUrlRefused() {
    return this.#g;
  }
  markToolProvenanceServerUrlRefused() {
    this.#g = !0;
  }
  perTurnEffortOkEmitted() {
    return this.#m;
  }
  markPerTurnEffortOkEmitted() {
    this.#m = !0;
  }
  lateToolAdditionsOkEmitted() {
    return this.#_;
  }
  markLateToolAdditionsOkEmitted() {
    this.#_ = !0;
  }
  toolResultScreeningOkEmitted() {
    return this.#h;
  }
  markToolResultScreeningOkEmitted() {
    this.#h = !0;
  }
  toolChangeHeaderRefused() {
    return this.#S;
  }
  markToolChangeHeaderRefused() {
    this.#S = !0;
  }
  inlineToolsRefused() {
    return this.#k;
  }
  markInlineToolsRefused() {
    this.#k = !0;
  }
  inlineToolsOkEmitted() {
    return this.#y;
  }
  markInlineToolsOkEmitted() {
    this.#y = !0;
  }
  thinkingResumptionRefused() {
    return this.#b;
  }
  markThinkingResumptionRefused() {
    this.#b = !0;
  }
  toolSearchNotAllowed() {
    return this.#v;
  }
  markToolSearchNotAllowed() {
    this.#v = !0;
  }
  webFetchRefusedByApi() {
    return this.#x;
  }
  markWebFetchRefusedByApi() {
    this.#x = !0;
  }
  everyTurnDenyHolds() {
    return this.#R;
  }
  markEveryTurnDenyHolds() {
    this.#R = !0;
  }
  refusedBetaHeaders() {
    return this.#E;
  }
  markBetaHeaderRefused(r) {
    this.#E.add(r);
  }
  unmarkBetaHeaderRefused(r) {
    this.#E.delete(r);
  }
  thinkingHighlightsRefused() {
    return this.#w;
  }
  markThinkingHighlightsRefused() {
    this.#w = !0;
  }
  toolChangeUnsupportedModels() {
    return this.#C;
  }
  markToolChangeUnsupportedModel(r) {
    this.#C.add(r);
  }
  internalModelFieldsRefused() {
    return this.#A;
  }
  markInternalModelFieldsRefused() {
    this.#A = !0;
  }
  internalModelFieldsRefusalAnnounced() {
    return this.#T;
  }
  markInternalModelFieldsRefusalAnnounced() {
    this.#T = !0;
  }
  thirdPartyServerClassifierRefused() {
    return this.#O;
  }
  markThirdPartyServerClassifierRefused() {
    this.#O = !0;
  }
  releaseThirdPartyServerClassifierRefusal() {
    this.#O = !1;
  }
  serverCheckEntryAnsweredModels() {
    return this.#P;
  }
  markServerCheckEntryAnswered(r) {
    (this.#P.add(r), (this.#I = !1));
  }
  serverCheckRefusalSuspected() {
    return this.#I;
  }
  markServerCheckRefusalSuspected() {
    this.#I = !0;
  }
  addedCheckKeysRefused() {
    return this.#B;
  }
  markAddedCheckKeysRefused() {
    this.#B = !0;
  }
  threadsHeldForServerClassifier() {
    return this.#W;
  }
  markThreadsHeldForServerClassifier() {
    this.#W = !0;
  }
  autoModeUnavailableResponse(r) {
    return this.#L.get(r);
  }
  autoModeUnavailableResponsesInARow(
    r,
    { noCheckOnly: l = !1, stoppedOnly: m = !1, exceptOutage: F = !1 } = {},
  ) {
    let Z = 0;
    for (let Q of this.#L.values())
      if (Q.runKey === r && (!l || Q.noCheck) && (!m || Q.stopped) && (!F || !Q.outage)) Z++;
    return Z;
  }
  dropAutoModeUnavailableResponsesOfOtherTurns(r, l) {
    for (let [m, F] of this.#L)
      if (F.runKey === r && F.turn !== void 0 && F.turn !== l) this.#L.delete(m);
  }
  noteAutoModeUnavailableResponse(r, l) {
    this.#L.set(r, l);
  }
  clearAutoModeUnavailableResponses(r) {
    for (let [l, m] of this.#L) if (m.runKey === r) this.#L.delete(l);
  }
  setAutoModeUnavailableStopNotice(r) {
    this.#K = r;
  }
  autoModeUnavailableStopNotice() {
    return this.#K;
  }
  setLocalCommandExitCode(r) {
    this.#j = r;
  }
  localCommandExitCode() {
    return this.#j;
  }
  observedGateway() {
    return this.#z;
  }
  serverClassifierFallbackChoice() {
    return this.#U;
  }
  setServerClassifierFallbackChoice(r) {
    this.#U = r;
  }
  clearServerClassifierFallbackChoice() {
    this.#U = void 0;
  }
  openAutoModeEndOffer() {
    return this.#q;
  }
  setOpenAutoModeEndOffer(r) {
    this.#q = r;
  }
  keepsLocalClassifierFallback() {
    return this.#J;
  }
  keepLocalClassifierFallback() {
    this.#J = !0;
  }
  isLocalFallbackRetired() {
    return Date.now() < this.#re;
  }
  retireLocalFallback(r) {
    this.#re = Date.now() + r;
  }
  isLocalFallbackMarkDropped() {
    return this.#oe;
  }
  noteLocalFallbackMarkFailure() {
    return ((this.#se += 1), this.#se);
  }
  dropLocalFallbackMark() {
    this.#oe = !0;
  }
  noteObservedGateway(r) {
    this.#z ??= r;
  }
  takeServerClassifierFallbackAnnouncement() {
    if (!this.#O || this.#G) return !1;
    return ((this.#G = !0), !0);
  }
  takeFallbackUnacknowledgedAnnouncement() {
    if (!this.#O || this.#V) return !1;
    return ((this.#V = !0), !0);
  }
  noteNoServerCheck(r) {
    if (((this.#te = r), this.#D !== void 0)) return !1;
    return ((this.#D = r), !0);
  }
  setServerCheckLostAt(r) {
    this.#ee = r;
  }
  serverCheckLostAt() {
    let r = this.#te;
    return r === void 0 ||
      r === "check_refused" ||
      r === "context_too_large" ||
      r === "not_requested" ||
      r === "not_served" ||
      r === "repository_provider"
      ? this.#ee
      : void 0;
  }
  noteNoServerCheckStoppedTurn() {
    this.#M = !0;
  }
  takeNoServerCheckStoppedTurn() {
    let r = this.#M;
    return ((this.#M = !1), r);
  }
  serverCheckProblem() {
    return this.#X;
  }
  setServerCheckProblem(r) {
    this.#X = r;
  }
  noteRefusedStreakStoppedTurn() {
    this.#F = !0;
  }
  takeRefusedStreakStoppedTurn() {
    let r = this.#F;
    return ((this.#F = !1), r);
  }
  blockLimitStopHeld() {
    return this.#N;
  }
  setBlockLimitStopHeld(r) {
    if (this.#N !== r) ((this.#N = r), this.blockLimitStopChanged.emit());
  }
  takeNoServerCheckAnnouncement() {
    if (this.#$ || this.#D === void 0) return;
    return ((this.#$ = !0), this.#D);
  }
  noteBuiltInCheckJudged(r) {
    ((this.#ne ??= "due"), (this.#ie ??= r));
  }
  builtInCheckSideCall() {
    return this.#ie;
  }
  isBuiltInCheckEndWarningDue() {
    return this.#ne === "due";
  }
  markBuiltInCheckEndWarningSettled() {
    this.#ne = "settled";
  }
  inferenceProfileBackingModels() {
    return this.#Y;
  }
  recordInferenceProfileBackingModel(r, l) {
    this.#Y.set(r, l);
  }
  foundryDeploymentCapabilities() {
    return this.#Z;
  }
  foundryCatalogNames() {
    return this.#Q;
  }
  reset() {
    ((this.#e = null),
      (this.#t = new Map()),
      (this.#n = new Map()),
      (this.#r = new Set()),
      (this.#o = new Set()),
      (this.#s = new Set()),
      (this.#i = new Set()),
      (this.#a = new Set()),
      (this.#l = new Set()),
      (this.#f = new Map()),
      (this.#c = new Map()),
      (this.#d = new Map()),
      (this.#p = new Map()),
      (this.#u = !1),
      (this.#g = !1),
      (this.#m = !1),
      (this.#_ = !1),
      (this.#h = !1),
      (this.#S = !1),
      (this.#k = !1),
      (this.#y = !1),
      (this.#b = !1),
      (this.#v = !1),
      (this.#x = !1),
      (this.#R = !1),
      (this.#E = new Set()),
      (this.#w = !1),
      (this.#C = new Set()),
      (this.#A = !1),
      (this.#T = !1),
      (this.#O = !1),
      (this.#P = new Set()),
      (this.#I = !1),
      (this.#B = !1),
      (this.#W = !1),
      this.#L.clear(),
      (this.#K = void 0),
      (this.#j = void 0),
      (this.#G = !1),
      (this.#V = !1),
      (this.#D = void 0),
      (this.#$ = !1),
      (this.#ee = void 0),
      (this.#te = void 0),
      (this.#M = !1),
      (this.#X = void 0),
      (this.#F = !1),
      (this.#N = !1),
      (this.#z = void 0),
      (this.#U = void 0),
      (this.#q = void 0),
      (this.#J = !1),
      (this.#re = 0),
      (this.#oe = !1),
      (this.#se = 0),
      (this.#Y = new Map()),
      (this.#Z = new Map()),
      (this.#Q = new Map()));
  }
}
function Xe(r) {
  if (r instanceof Map) return new Map([...r].map(([l, m]) => [l, m instanceof Set ? new Set(m) : m]));
  if (r instanceof Set) return new Set(r);
  if (Array.isArray(r)) return [...r];
  return r;
}
class La {
  #e = !1;
  #t = !1;
  longContext1mCreditsBlocked() {
    return this.#e;
  }
  replaceLongContext1mCreditsBlocked(r) {
    this.#e = r;
  }
  usageCreditsRequired() {
    return this.#t;
  }
  replaceUsageCreditsRequired(r) {
    this.#t = r;
  }
  reset() {
    ((this.#e = !1), (this.#t = !1));
  }
}
class Da {
  #e = !1;
  #t = !1;
  #n = gu;
  #r = p();
  selectorGate() {
    return this.#e;
  }
  selectorGateEverOn() {
    return this.#t;
  }
  replaceSelectorGate(r) {
    ((this.#e = r), (this.#t ||= r));
  }
  inheritSelectorGateEverOn() {
    this.#t = !0;
  }
  resampleSelectorGate(r) {
    let l = this.#e;
    if (((this.#e = r), (this.#t ||= r), l !== r)) this.#r.emit(r);
  }
  subscribeSelectorGateChanged(r) {
    return this.#r.subscribe(r);
  }
  replaceHostGateSubscription(r) {
    let l = this.#n;
    ((this.#n = r), l());
  }
  dropHostGateSubscription() {
    this.replaceHostGateSubscription(gu);
  }
}
function gu() {}
class Ma {
  started = !1;
  stagingFilesRemoved = !1;
  claim() {
    if (this.started) return !1;
    return ((this.started = !0), !0);
  }
  claimStagingFilesRemoval() {
    if (this.stagingFilesRemoved) return !1;
    return ((this.stagingFilesRemoved = !0), !0);
  }
}
mn();
class Fa {
  clock;
  backgroundHousekeeping;
  launchOptions;
  settingsSource;
  extensionsConfig;
  modelStringsCache;
  diagnostics;
  telemetryHandles;
  credentialSlots;
  mcpProcessWiring;
  requestLatches;
  accountCreditLatches;
  proactivity;
  livesWithProcess;
  constructor(r) {
    ((this.clock = r.clock),
      (this.backgroundHousekeeping = r.backgroundHousekeeping),
      (this.launchOptions = r.launchOptions),
      (this.settingsSource = r.settingsSource),
      (this.extensionsConfig = r.extensionsConfig),
      (this.modelStringsCache = r.modelStringsCache),
      (this.diagnostics = r.diagnostics),
      (this.telemetryHandles = r.telemetryHandles),
      (this.credentialSlots = r.credentialSlots),
      (this.mcpProcessWiring = r.mcpProcessWiring),
      (this.requestLatches = r.requestLatches),
      (this.accountCreditLatches = r.accountCreditLatches),
      (this.livesWithProcess = r.livesWithProcess),
      (this.proactivity = r.proactivity));
  }
}
function fu(r = !1) {
  return new Fa({
    clock: new Ao(),
    backgroundHousekeeping: new Ma(),
    launchOptions: new Ca(),
    settingsSource: new Ra(),
    extensionsConfig: new wa(),
    modelStringsCache: new Aa(),
    diagnostics: new Ta(),
    telemetryHandles: new Oa(),
    credentialSlots: new Pa(),
    mcpProcessWiring: new Ia(),
    requestLatches: new Go(),
    accountCreditLatches: new La(),
    proactivity: new Da(),
    livesWithProcess: r,
  });
}
function Jf(r = mi(), l = !1) {
  return iu({
    host: fu(l),
    livesWithProcess: l,
    id: jl() ?? _t(),
    project: { originalCwd: r, projectRoot: r, cwd: r },
  });
}
var Hs = Jf(fn, !0);
function B() {
  return It();
}
function It() {
  return Na?.()?.session ?? Hs;
}
function ne(r) {
  return r.of(Hs.host);
}
function hu() {
  let r = Na?.();
  return r?.session ? void 0 : r;
}
var Na;
var Jx = new d(() => ({}));
su((r) => ru.of(It().host).reporter?.(r));
var Yf = new d(() => ({}));
Hd({
  isDiskless: () => S(),
  isDisklessProcess: () => On(),
  reportBuilt: (r) => Yf.of(It().host).reporter?.(r),
});
function mu() {
  let r = Na?.();
  if (r?.session) return r.session.id;
  return r?.sessionId ?? Hs.id;
}
var Yx = new Un(() => p());
function Xf() {
  return hu()?.originalCwd ?? Pr(It()).originalCwd;
}
function us() {
  if (hu()?.originalCwd === void 0 && It().project === null) return null;
  return Xf();
}
var Xx = new Un(() => new Ji());
var Zx = new Un(() => p());
function cs() {
  return It().host.launchOptions.isInteractive();
}
function ps() {
  return It().host.launchOptions.isInteractivityDecided();
}
function fs() {
  return It().host.launchOptions.isNoDialogLaunch();
}
var Qx = new Un(() => p());
var eE = new Un(() => p());
function gs() {
  return It().host.settingsSource.desktopProfileSettings();
}
function bn() {
  return It().host.credentialSlots.gatewayAuth();
}
function S() {
  return lr();
}
function lr() {
  return It().host.launchOptions.diskless();
}
function On() {
  return Hs.host.launchOptions.diskless();
}
function ms() {
  return It().host.launchOptions.organizationRestrictionsDue();
}
function hs() {
  return It().host.launchOptions.ccrDerivedSurface();
}
var tE = new d(() => p());
var nE = new d(() => p());
i();
function f(r, l) {
  return { code: "InvalidArgument", argument: r, ...(l !== void 0 && { reason: l }) };
}
var it = "OtherNames";
var Qr = "LeafMoved",
  eo = "HardeningUnavailable";
function dr(r) {
  return (
    r.code +
    ("failureClass" in r ? ` ${r.failureClass}` : "") +
    ("telemetryCode" in r && r.telemetryCode ? ` ${r.telemetryCode}` : "") +
    ("cause" in r && r.cause ? `: ${Zf(r.cause)}` : "")
  );
}
function Zf(r) {
  return r instanceof Error ? r.message : String(r);
}
function ur(r) {
  return { ok: !0, value: r };
}
function Ge(r) {
  return { ok: !1, error: r };
}
var cr = {
  home: (r) => ({ space: "home", path: r }),
  workspace: (r) => ({ space: "workspace", path: r }),
  system: (r) => ({ space: "system", path: r }),
  userNamed: (r) => ({ space: "userNamed", path: r }),
};
var Ua = globalThis.process?.getBuiltinModule?.("async_hooks"),
  Su = Ua !== void 0,
  Ha = Ua
    ? new Ua.AsyncLocalStorage()
    : {
        run: (r, l) => l(),
        getStore: () => {
          return;
        },
      };
function _u({
  writeBatch: r,
  sizeOf: l,
  flushIntervalMs: m = 1000,
  maxBufferSize: F = 100,
  maxBufferBytes: Z = 1 / 0,
  immediateMode: Q = !1,
}) {
  let ee = [],
    te = 0,
    ge = null,
    fe = null;
  function be() {
    if (ge) (clearTimeout(ge), (ge = null));
  }
  function me(Qe) {
    try {
      r(Qe);
    } catch {}
  }
  function qe() {
    if (fe) (me(fe), (fe = null));
    if (ee.length === 0) return;
    (me(ee), (ee = []), (te = 0), be());
  }
  function Je() {
    if (!ge) ge = setTimeout(qe, m);
  }
  function ke() {
    if (fe) {
      (fe.push(...ee), (ee = []), (te = 0), be());
      return;
    }
    let Qe = ee;
    ((ee = []),
      (te = 0),
      be(),
      (fe = Qe),
      setImmediate(() => {
        let nt = fe;
        if (((fe = null), nt)) me(nt);
      }));
  }
  return {
    write(Qe) {
      if (Q) {
        me([Qe]);
        return;
      }
      if ((ee.push(Qe), (te += l(Qe)), Je(), ee.length >= F || te >= Z)) ke();
    },
    flush: qe,
    dispose() {
      qe();
    },
  };
}
O();
L();
function Qf(r) {
  if (typeof r === "function") return r;
  if (Symbol.asyncDispose in r) return () => r[Symbol.asyncDispose]();
  return () => r[Symbol.dispose]();
}
class Lr {
  #e = new Set();
  #t = !1;
  get drainStarted() {
    return this.#t;
  }
  register(r) {
    let l = Qf(r);
    this.#e.add(l);
    let m = () => {
      this.#e.delete(l);
    };
    return Object.assign(m, { [Symbol.dispose]: m });
  }
  async drain() {
    this.#t = !0;
    let r = Array.from(this.#e);
    this.#e.clear();
    let m = (await Promise.allSettled(r.map(async (F) => F()))).find((F) => F.status === "rejected");
    if (m !== void 0) throw m.reason;
  }
  async [Symbol.asyncDispose]() {
    await this.drain();
  }
  get sizeForTesting() {
    return this.#e.size;
  }
}
class yu {
  cleanup = new Lr();
  preExitFlush = new Lr();
  preExitFlushWaits = new Map();
  beforeCleanups = new Lr();
  sends = new Lr();
  sendsInFlight = Promise.resolve();
  refusedSessionExit;
  refusedSessionExitStarted = !1;
  streamRefusedEarly;
}
var eh = new d(() => new yu());
function th() {
  return ne(eh);
}
function pr(r) {
  return th().cleanup.register(r);
}
y();
var nh = o({ read: void 0 }, (r) => {
  r.read = void 0;
});
function bu() {
  return nh.read;
}
N();
var rh = "bot_protected_tengu_vivid_rainbow";
class ku {
  reading = !1;
  read() {
    if (this.reading) return !0;
    this.reading = !0;
    try {
      return w(rh, !0);
    } finally {
      this.reading = !1;
    }
  }
}
var oh = new ku();
function vu() {
  return oh.read();
}
i();
import {
  appendFileSync as sh,
  closeSync as ih,
  constants as Jn,
  fstatSync as ah,
  lstatSync as lh,
  openSync as dh,
  realpathSync as Ws,
  statSync as Au,
} from "fs";
import { lstat as xu, open as uh, realpath as Ks, stat as Tu, unlink as ch } from "fs/promises";
import { basename as Ou, dirname as Hn, isAbsolute as Pu, join as Iu, resolve as Eu } from "path";
var nn = { bigint: !0 };
class dn extends Error {}
var Ba =
  "a link, a hard-linked file, a folder or a pipe is at that path. To keep a log, restart with --debug-file <another path>.";
function Lu(r, l) {
  if (!["ENOENT", "EACCES", "EPERM"].includes(n(r) ?? "")) throw r;
  return `${l.dev}:${l.ino}`;
}
async function Bs(r) {
  return Ks(r).catch(async (l) => Lu(l, await Tu(r, nn)));
}
async function ph(r) {
  let l = await Ks(Hn(r)).then(
      (Z) => Iu(Z, Ou(r)),
      () => {
        return;
      },
    ),
    m = await Bs(r),
    F = Pu(m) ? m : await Ks(r).catch(() => m);
  return F === l ? F : m;
}
function Ka(r) {
  try {
    return Ws.native(r);
  } catch (l) {
    return Lu(l, Au(r, nn));
  }
}
function gh(r) {
  let l;
  try {
    l = Iu(Ws.native(Hn(r)), Ou(r));
  } catch {}
  let m = Ka(r);
  try {
    let F = Pu(m) ? m : Ws.native(r);
    return F === l ? F : m;
  } catch {
    return m;
  }
}
function fh(r, l) {
  try {
    return Hn(Ws.native(`/proc/self/fd/${r}`));
  } catch {
    return Ka(l);
  }
}
function Cu(r, l) {
  return (
    r.ino === l.ino &&
    (r.birthtimeNs === l.birthtimeNs || (r.birthtimeNs === r.ctimeNs && l.birthtimeNs === l.ctimeNs))
  );
}
function Wa(r) {
  return r.isFile() && r.nlink <= 1n;
}
function Ru(r, l) {
  return l === 1 && (r instanceof dn || _(r));
}
function wu(r, l) {
  return (
    (l === "read"
      ? Jn.O_RDONLY
      : Jn.O_WRONLY | Jn.O_APPEND | (r?.isAppendedTo || r?.file.isDirectory() ? 0 : Jn.O_CREAT)) |
    (r === null ? Jn.O_NOFOLLOW : 0) |
    (l === "read" || r === null || r?.file.isFile() || r?.file.isDirectory() ? Jn.O_NONBLOCK : 0)
  );
}
class ja {
  tell;
  folders = new Map();
  userNamed = new Map();
  toldPaths = new Set();
  constructor(r) {
    this.tell = r;
  }
  nameByUser(r) {
    if (!this.userNamed.has(r)) this.userNamed.set(r, void 0);
  }
  async append(r, l, m = 1) {
    try {
      let F = await this.open(r, "append");
      try {
        await F.appendFile(l);
      } finally {
        await F.close();
      }
    } catch (F) {
      if (!Ru(F, m) && !(m === 2 && F instanceof dn && (await this.removePlanted(r))))
        throw this.told(r, F);
      await this.append(r, l, m + 1);
    }
  }
  async open(r, l) {
    let m = Hn(r),
      F = this.folders.get(m) ?? (await ph(m));
    this.folders.set(m, F);
    let Z = this.heldTo(r),
      Q = Z === void 0;
    if (Q) {
      Z = await Tu(r, nn).then(
        (ge) => ({ file: ge, isAppendedTo: !1 }),
        () => {
          return;
        },
      );
      let te = Z?.file.isDirectory();
      if (te) {
        let ge = Eu(r);
        await Bs(ge).then(
          (fe) => this.folders.set(ge, fe),
          () => {
            return;
          },
        );
      }
      if (te || l === "append") this.userNamed.set(r, Z);
    }
    let ee = await uh(r, wu(Z, l)).catch((te) => this.notOpened(r, Z, l, te));
    try {
      let te = await ee.stat(nn);
      if (!this.isHeld(r, Z, te, l, Q))
        this.checkPlain(
          r,
          te,
          await xu(r, nn),
          F,
          await Ks(`/proc/self/fd/${ee.fd}`)
            .then(Hn)
            .catch(() => Bs(m)),
        );
      return ee;
    } catch (te) {
      throw (await ee.close(), te);
    }
  }
  appendSync(r, l, m = 1) {
    try {
      let F = Hn(r),
        Z = this.folders.get(F) ?? gh(F);
      this.folders.set(F, Z);
      let Q = this.heldTo(r),
        ee = Q === void 0;
      if (ee) {
        try {
          Q = { file: Au(r, nn), isAppendedTo: !1 };
        } catch {}
        if ((this.userNamed.set(r, Q), Q?.file.isDirectory()))
          try {
            let ge = Eu(r);
            this.folders.set(ge, Ka(ge));
          } catch {}
      }
      let te;
      try {
        te = dh(r, wu(Q, "append"));
      } catch (ge) {
        return this.notOpened(r, Q, "append", ge);
      }
      try {
        let ge = ah(te, nn);
        if (!this.isHeld(r, Q, ge, "append", ee)) this.checkPlain(r, ge, lh(r, nn), Z, fh(te, F));
        sh(te, l);
      } finally {
        ih(te);
      }
    } catch (F) {
      if (!Ru(F, m)) throw this.told(r, F);
      this.appendSync(r, l, m + 1);
    }
  }
  async isFolderMoved(r) {
    let l = Hn(r),
      m = this.folders.get(l);
    return (
      m !== void 0 &&
      m !==
        (await Bs(l).catch(() => {
          return;
        }))
    );
  }
  async removePlanted(r) {
    try {
      if (this.userNamed.has(r) || Wa(await xu(r, nn)) || (await this.isFolderMoved(r))) return !1;
      return (await ch(r), !0);
    } catch {
      return !1;
    }
  }
  heldTo(r) {
    return this.userNamed.has(r) ? this.userNamed.get(r) : null;
  }
  acceptOnlyPlain(r) {
    if (this.userNamed.has(r)) this.userNamed.set(r, null);
  }
  notOpened(r, l, m, F) {
    if (kr(F) && (l === void 0 || l?.file.isDirectory())) throw F;
    if (m === "append" && (l === void 0 || _(F))) this.acceptOnlyPlain(r);
    throw ["EISDIR", "ELOOP", "ENXIO"].includes(n(F) ?? "") ? new dn(Ba) : F;
  }
  isHeld(r, l, m, F, Z) {
    if (l === null) return !1;
    let Q = Z && !l?.file.isDirectory();
    if (l && !Q && (l.file.dev !== m.dev || !Cu(l.file, m))) {
      if (F === "append") throw (this.acceptOnlyPlain(r), new dn(Ba));
      return !1;
    }
    if (F === "append") this.userNamed.set(r, { file: m, isAppendedTo: !0 });
    return !0;
  }
  checkPlain(r, l, m, F, Z) {
    if (!Wa(l) || !Wa(m) || !Cu(l, m)) throw new dn(Ba);
    if (Z !== F)
      throw new dn(
        "the log's folder was moved or replaced by a link after logging started. To log there again, restart Claude Code.",
      );
    this.acceptOnlyPlain(r);
  }
  told(r, l) {
    if (l instanceof dn && !this.toldPaths.has(r)) (this.toldPaths.add(r), this.tell(r, l.message));
    return l;
  }
}
class Mu {
  parsed = new Map();
  lookup(r) {
    return this.parsed.get(r);
  }
  remember(r, l) {
    this.parsed.set(r, l);
  }
  reset() {
    this.parsed.clear();
  }
}
var Du = new Mu();
function Fu(r) {
  let l = Du.lookup(r);
  if (l !== void 0) return l;
  let m = hh(r);
  return (Du.remember(r, m), m);
}
function hh(r) {
  if (!r || r.trim() === "") return null;
  let l = r
    .split(",")
    .map((Q) => Q.trim())
    .filter(Boolean);
  if (l.length === 0) return null;
  let m = l.some((Q) => Q.startsWith("!")),
    F = l.some((Q) => !Q.startsWith("!"));
  if (m && F) return null;
  let Z = l.map((Q) => Q.replace(/^!/, "").toLowerCase());
  return { include: m ? [] : Z, exclude: m ? Z : [], isExclusive: m };
}
function mh(r) {
  let l = [],
    m = r.match(/^MCP server ["']([^"']+)["']/);
  if (m && m[1]) (l.push("mcp"), l.push(m[1].toLowerCase()));
  else {
    let Q = r.match(/^([^:[]+):/);
    if (Q && Q[1]) l.push(Q[1].trim().toLowerCase());
  }
  let F = r.match(/^\[([^\]]+)]/);
  if (F && F[1]) l.push(F[1].trim().toLowerCase());
  if (r.toLowerCase().includes("1p event:")) l.push("1p");
  let Z = r.match(/:([^:]+):/);
  if (Z && Z[1]) {
    let Q = Z[1]
      .trimStart()
      .replace(/\s(?:type|mode|status|event)$/, "")
      .trimEnd()
      .toLowerCase();
    if (Q.length < 30 && !Q.includes(" ")) l.push(Q);
  }
  return Array.from(new Set(l));
}
function Sh(r, l) {
  if (!l) return !0;
  if (l.isExclusive) return !r.some((m) => l.exclude.includes(m));
  else return r.some((m) => l.include.includes(m));
}
function Nu(r, l) {
  if (!l) return !0;
  let m = mh(r);
  return Sh(m, l);
}
h();
i();
import * as Ze from "fs";
import {
  appendFile as Mh,
  copyFile as Fh,
  link as Nh,
  lstat as Ja,
  mkdir as Uh,
  open as Gs,
  readdir as Hh,
  readFile as $u,
  readlink as Bh,
  realpath as Wh,
  rename as Kh,
  rmdir as jh,
  rm as Gh,
  stat as Vu,
  unlink as $h,
} from "fs/promises";
import * as tt from "path";
O();
ot();
A();
y();
function ue() {
  return process.versions?.bun !== void 0;
}
i();
function e(r) {
  return typeof r === "object" && r !== null && !Array.isArray(r);
}
function D(r) {
  return typeof r === "object" && r !== null;
}
function Kt(r) {
  return Array.isArray(r);
}
function Ot(r, l) {
  return r === void 0 || r === null ? void 0 : Reflect.get(Object(r), l, r);
}
N();
var _h = 0xffffffffffffffffn,
  yh = "tengu_sorted_snowflake",
  Ga = 0x0000ffff00000000n;
function Ke(r) {
  let l = BigInt(r);
  return l === 0n || l === -1n || l === _h || l === 1n << 64n;
}
function $t(r, l) {
  return !Ke(r.ino) && !Ke(l.ino) && !bh(r.ino, l.ino);
}
function bh(r, l) {
  return r === l || (process.platform === "win32" && kh(r, l) && w(yh, !0));
}
function kh(r, l) {
  return (r | l) >> 60n === 0n && ((r ^ l) & ~Ga) === 0n && ((r & Ga) === 0n || (l & Ga) === 0n);
}
Si();
N();
var $a = [];
function Va() {
  return $a.pop() ?? Buffer.allocUnsafeSlow(65536);
}
function za(r, l) {
  if ((r.fill(0, 0, Math.min(l, r.length)), $a.length < 2)) $a.push(r);
}
y();
function _s(r) {
  return r.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}
function zt(r) {
  return r.charAt(0).toUpperCase() + r.slice(1);
}
function Ee(r, l, m = l + "s") {
  return r === 1 ? l : m;
}
function to(r) {
  let l = 0;
  for (let m = 0; m < r.length; m++) {
    let F = r.charCodeAt(m);
    if (F >= 55296 && F <= 56319 && m + 1 < r.length) {
      let Z = r.charCodeAt(m + 1);
      if (Z >= 56320 && Z <= 57343) m++;
    }
    l++;
  }
  return l;
}
function ve(r, l) {
  if (l <= 0) return "";
  if (r.length <= l) return r;
  let m = r.slice(0, l),
    F = m.charCodeAt(l - 1);
  return An(F >= 55296 && F <= 56319 ? m.slice(0, -1) : m);
}
function no(r, l) {
  if (l <= 0) return "";
  if (r.length <= l) return r;
  let m = r.slice(-l),
    F = m.charCodeAt(0);
  return An(F >= 56320 && F <= 57343 ? m.slice(1) : m);
}
function An(r) {
  if (typeof Buffer < "u") return Buffer.from(r, "utf16le").toString("utf16le");
  return vh(r);
}
function vh(r) {
  let m = [];
  for (let F = 0; F < r.length; F += 8192) {
    let Z = Math.min(F + 8192, r.length),
      Q = new Uint16Array(Z - F);
    for (let ee = F; ee < Z; ee++) Q[ee - F] = r.charCodeAt(ee);
    m.push(String.fromCharCode(...Q));
  }
  return m.join("");
}
var xh = /[\uD800-\uDBFF](?![\uDC00-\uDFFF])|(?<![\uD800-\uDBFF])[\uDC00-\uDFFF]/,
  Bu = /[\uD800-\uDBFF](?![\uDC00-\uDFFF])|(?<![\uD800-\uDBFF])[\uDC00-\uDFFF]/g,
  js =
    typeof String.prototype.isWellFormed === "function"
      ? Function.prototype.call.bind(String.prototype.isWellFormed)
      : void 0,
  Hu =
    typeof String.prototype.toWellFormed === "function"
      ? Function.prototype.call.bind(String.prototype.toWellFormed)
      : void 0;
function $e(r) {
  if (js) return js(r);
  return !xh.test(r);
}
function Rn(r) {
  if (Hu) return Hu(r);
  return r.replace(Bu, "�");
}
var Eh = /\\u[dD]([89a-fA-F])[\da-fA-F]{2}(\\u[dD][c-fC-F][\da-fA-F]{2})?/g;
function qa(r) {
  if (!r.includes("\\ud") && !r.includes("\\uD")) return r;
  return r.replace(Eh, (l, m, F, Z) => {
    let Q = 0;
    while (r[Z - Q - 1] === "\\") Q++;
    let ee = Q % 2 === 1;
    if (!ee && F !== void 0 && "89abAB".includes(m)) return l;
    return (ee ? l.slice(0, 6) : "\\ufffd") + (F ? "\\ufffd" : "");
  });
}
function Tn(r) {
  if (js && js(r)) return r;
  return r.replace(Bu, "");
}
function Vt(r, l) {
  let m = r.indexOf(l);
  return m === -1 ? r : r.slice(0, m);
}
function fr(r, l) {
  let m = r.length;
  while (m > 0 && l.includes(r[m - 1])) m--;
  return r.slice(0, m);
}
function Ss(r) {
  let l = Math.max(
      r.lastIndexOf(`
`),
      r.lastIndexOf("\r"),
      r.lastIndexOf("\u2028"),
      r.lastIndexOf("\u2029"),
    ),
    m = r.indexOf(":", l + 1);
  return m === -1 ? r : r.slice(0, m);
}
function At(r, l) {
  return r.endsWith(l) ? r.slice(0, r.length - l.length) : r;
}
function Es(r, l, m = 0) {
  let F = 0,
    Z = r.indexOf(l, m);
  while (Z !== -1) (F++, (Z = r.indexOf(l, Z + 1)));
  return F;
}
var Wu = /[\x00-\x08\x0E-\x1F\x7F-\x9F]/g;
function Ku(r) {
  return r.replace(Wu, "").replace(/\s+/g, " ").trim();
}
var Ch = /[\t\n\v\f\r\u2028\u2029]/g,
  DE = new RegExp(`${Wu.source}|${Ch.source}`);
function Rh(r) {
  return r.replace(/[\p{Cc}\p{Cf}\p{Cs}\p{Default_Ignorable_Code_Point}\u2028\u2029]/gu, "");
}
var wh =
  /[\u001B\u009B][[\]()#;?]*(?:(?:(?:(?:;[-a-zA-Z\d/#&.:=?%@~_]+)*|[a-zA-Z\d]+(?:;[-a-zA-Z\d/#&.:=?%@~_]*)*)?(?:\u0007|\u001B\u005C|\u009C))|(?:(?:\d{1,4}(?:;\d{0,4})*)?[\dA-PR-TZcf-nq-uy=><~]))/g;
function Ah(r) {
  if (!/[\p{Cc}\p{Cf}\p{Default_Ignorable_Code_Point}\u2028\u2029]/gu.test(r)) return r;
  let m =
      /(^\u{1F3F4}\u{E0067}\u{E0062}(?:\u{E0065}\u{E006E}\u{E0067}|\u{E0073}\u{E0063}\u{E0074}|\u{E0077}\u{E006C}\u{E0073})\u{E007F}$|\p{Extended_Pictographic}(?:\uFE0E|[\uFE0F\u{1F3FB}-\u{1F3FF}]?(?:\u200D(?=\p{Extended_Pictographic}))?)|^[#*0-9]\uFE0F(?=\u20E3$))|[\p{Cc}\p{Cf}\p{Default_Ignorable_Code_Point}\u2028\u2029]/gu,
    F = "";
  for (let { segment: Z } of new Intl.Segmenter(void 0, { granularity: "grapheme" }).segment(r))
    F += Z.replace(m, (Q, ee) => {
      if (
        ee !== void 0 ||
        Q ===
          `
` ||
        Q === "\t"
      )
        return Q;
      let te = Q.codePointAt(0) ?? 0;
      if (te === 27) return "␛";
      if (te < 32) return String.fromCodePoint(9216 + te);
      if (te === 127) return "␡";
      return `\\u{${te.toString(16).toUpperCase()}}`;
    });
  return F;
}
function gr(r) {
  return Ah(r).replace(/\n/g, "␤").replace(/\t/g, "␉");
}
function ys(r, l) {
  return ve(G(r), l);
}
function G(r) {
  return Rh(Ku(r.replace(wh, ""))).trim();
}
var Th = 8;
function mr(r, l = 0) {
  if (typeof r === "string") return r;
  if (typeof r === "number" || typeof r === "boolean") return String(r);
  if (Array.isArray(r)) {
    if (l >= Th) return;
    let m = [];
    for (let F of r) {
      let Z = F === null || F === void 0 ? "" : mr(F, l + 1);
      if (Z === void 0) return;
      m.push(Z);
    }
    return m.join(",");
  }
  return typeof r === "object" &&
    r !== null &&
    Object.getPrototypeOf(r) === Object.prototype &&
    !Object.hasOwn(r, "toString")
    ? "[object Object]"
    : void 0;
}
var Oh = o({}, (r) => delete r.copy);
function Yn(r, l) {
  let m = qa(r);
  if (m === r) return r;
  try {
    return JSON.stringify(Ph(l) ?? JSON.parse(r, ju));
  } catch {
    return m;
  }
}
function Cs(r) {
  return qa(r) === r
    ? r
    : r
        .split(
          `
`,
        )
        .map((l) => Yn(l)).join(`
`);
}
function Ph(r) {
  let l = Oh.copy;
  return l?.(l(r), ju);
}
function ju(r, l) {
  if (typeof l === "string") return Rn(l);
  if (!e(l) || Object.keys(l).every($e)) return l;
  let m = new Set(Object.keys(l));
  return Object.fromEntries(
    Object.entries(l).map(([F, Z]) => {
      if ($e(F)) return [F, Z];
      let Q = Rn(F);
      while (m.has(Q)) Q += `�${m.size}`;
      return (m.add(Q), [Q, Z]);
    }),
  );
}
var zE = (() => {
  let r = process.env.CLAUDE_CODE_SLOW_OPERATION_THRESHOLD_MS;
  if (r !== void 0) {
    let l = Number(r);
    if (!Number.isNaN(l) && l >= 0) return l;
  }
  return 1 / 0;
})();
var Lh = { [Symbol.dispose]() {} };
function Dh() {
  return Lh;
}
var U = Dh;
function s(r, l, m) {
  return JSON.stringify(r, l, m);
}
function bs(r) {
  return (
    Yn(String(JSON.stringify(r)), r) +
    `
`
  );
}
var b = (r, l) => {
  let F = [];
  try {
    const m = I(F, U`JSON.parse(${Gu(r)})`, 0);
    return typeof l > "u" ? JSON.parse(r) : JSON.parse(r, l);
  } catch (Z) {
    var Q = Z,
      ee = 1;
  } finally {
    v(F, Q, ee);
  }
};
function re(r) {
  return JSON.parse(r);
}
function oe(r, l) {
  let F = [];
  try {
    const m = I(F, U`structuredClone(${Gu(r)})`, 0);
    return structuredClone(r, l);
  } catch (Z) {
    var Q = Z,
      ee = 1;
  } finally {
    v(F, Q, ee);
  }
}
function Gu(r) {
  return typeof r === "string" ? r.length : r;
}
var Vh = "→";
function zh() {
  return process.platform === "win32" ? 0 : Ze.constants.O_NOFOLLOW | Ze.constants.O_NONBLOCK;
}
function hr() {
  return process.platform === "win32"
    ? "r"
    : Ze.constants.O_RDONLY | Ze.constants.O_NONBLOCK | Ze.constants.O_NOCTTY;
}
var Bn = process.platform === "win32" ? /[\\/]+/ : /\/+/,
  qh = 32;
function ro(r, l) {
  let m = (te) => te.split(Bn).filter(Boolean),
    F = tt.resolve(r),
    Z = tt.resolve(l),
    Q = m(F),
    ee = m(Z);
  return (
    tt.parse(F).root === tt.parse(Z).root && Q.length < ee.length && Q.every((te, ge) => te === ee[ge])
  );
}
function Ya(r) {
  let l = "";
  for (let F of r.split(/([\\/]+)/)) {
    if (F === "." || F === "..") break;
    l += F;
  }
  let m = l.replace(/(?<=[^\\/])[\\/]+$/, "");
  return m === "" ? r : m;
}
function Jh(r, l) {
  if (process.platform === "win32" || l?.surfaceNetworkRaw === !0 || !ue() || r.includes("�")) return r;
  let m = [];
  for (let F of r.split(tt.sep)) {
    if (F === ".." && m.length > 1) break;
    if (F === "..") m.pop();
    else if (F !== "" && F !== ".") m.push(F);
  }
  return tt.sep + m.join(tt.sep);
}
function Yh(r) {
  let l = tt.join(r).replace(/(?<=[^\\/])[\\/]+$/, "");
  if (j(l) && !Se(l)) return l;
  return Ya(r);
}
function Xh(r) {
  if (r.startsWith("\\\\")) return Ya(r);
  let l = r.replace(/^\/+/, "/"),
    m = Fo(l);
  if (m !== null) return m;
  return Ya(r);
}
var Xu = process.platform === "win32" ? Yh : Xh;
function Vs(r, l, m) {
  let F = mt(r);
  if (l.length === 0 || F || l.some((Z) => Z === "." || Z === "..")) {
    if (m !== void 0 && (l.length > 0 || F)) m(tt.join(r, ...l));
    return F ? Xu(r) : r;
  }
  return tt.join(r, ...l);
}
var we = "\x00unverified-ancestry";
var Rt = "\x00opaque-link-text";
function Zh(r, l = process.platform === "win32") {
  return hn(
    tt.isAbsolute(r) ? r : r.replace(l ? /^(?:\.\.?(?:[\\/]+|$))+/ : /^(?:\.\.?(?:\/+|$))+/, ""),
  );
}
function Qh(r, l = process.platform === "win32", m = !0) {
  return (
    r.includes("�") ||
    Zh(r, l) ||
    (l &&
      (/^(?:[A-Za-z]:(?![\\/])|[\\/](?![\\/]))/.test(r) ||
        (/^[\\/]{2}\?[\\/]/.test(r) && !/^[\\/]{2}\?[\\/](?:[A-Za-z]:[\\/]|UNC[\\/])/i.test(r)) ||
        r.split(/[\\/]/).some((F) => F !== "." && F !== ".." && (/[. ]$/.test(F) || (m && ql(F))))))
  );
}
function em(r, l) {
  return (
    /\\\.\.(?:[\\/]|$)/.test(r.slice(r.search(/\/|[^\\]\\\\|$/))) ||
    (!Se(l) && r.replace(/^(?:[\\/]{2}\?[\\/])?[A-Za-z]:/, "").includes(":"))
  );
}
function zu(r, l, m = !1, F = !1, Z = !1) {
  if (l?.unreadableAncestry !== "unverified") return;
  let Q = r !== void 0 && typeof r === "object" && "errno" in r ? r.errno : void 0;
  if (Q === "ENOENT" || Q === "ENOTDIR") return;
  if (Q === "ENAMETOOLONG" && !m && !F && !Z) return;
  return we;
}
function Fr(r) {
  return tn(r);
}
function $s(r, l) {
  return l !== void 0 && l.some((m) => tn(m) && !Li(r, m) && (Za(r, m) || Pt(r)));
}
function qu(r, l) {
  return l !== void 0 && l.some((m) => tn(m) && Za(m, r));
}
function Za(r, l) {
  let m = (Q) => (Q.length > 1 ? Q.replace(/\/+$/, "") : Q),
    [F, Z] = [m(r), m(l)];
  return F === Z || F.startsWith(Z === "/" ? Z : Z + "/");
}
function Dr(r, l) {
  return l === void 0 || l.every((m) => Li(r, m));
}
function Ju(r, l) {
  return l === void 0 || l.every((m) => _d(r, m));
}
function Yu(r, l, m) {
  let F = Pt(r) ? Fo(r) : null;
  if (F === null || !Dr(F, l)) return;
  let Z = tt.join(r);
  if (Pt(Z) && wr(Z) === wr(F)) return Z;
  return Vs(r, [], m);
}
function tm(r) {
  if (r?.anchors !== void 0 && r.anchors.length > 0) return r.anchors;
  return r?.anchor !== void 0 ? [r.anchor] : void 0;
}
async function oo(r, l = rc) {
  return hn(r) || _n(r) || le(r) || ln(r) || (await _r(l, r, Zu())) !== void 0;
}
function Zu() {
  return { surfaceNetworkRaw: !0, unreadableAncestry: "unverified", ...Qu() };
}
function Qu() {
  return { literalLinkText: process.platform === "win32" ? "opaque" : "undecodable" };
}
function wn(r, l, m, F) {
  return rm(ec(l, m), (Z) => {
    if (Z.kind === "lstat") return (F?.(Z.path), r.lstatSync(Z.path, nm) ?? Xa);
    if (Z.kind === "opendirNofollow") return (r.openDirNoFollowSync(Z.path), "ok");
    return r.readlinkSync(Z.path);
  });
}
function _r(r, l, m, F, Z) {
  return om(ec(l, m), F, async (Q) => {
    if (Q.kind === "lstat") {
      if (Z === void 0) return r.lstat(Q.path);
      let ee;
      try {
        ee = await r.lstatBigint(Q.path);
      } catch (te) {
        throw (Z(Q.path, void 0), te);
      }
      return (Z(Q.path, ee), ee);
    }
    if (Q.kind === "opendirNofollow") return (await r.openDirNoFollow(Q.path), "ok");
    return r.readlink(Q.path);
  });
}
var nm = { throwIfNoEntry: !1 },
  Xa = { errno: "ENOENT" };
function rm(r, l, m) {
  let F;
  for (;;) {
    let Z = r.next(F);
    if (Z.done) return Z.value;
    try {
      F = l(Z.value);
    } catch (Q) {
      (m?.(Z.value, Q), (F = { errno: n(Q) }));
      continue;
    }
    m?.(Z.value, F === Xa ? { code: Xa.errno } : void 0);
  }
}
async function om(r, l, m) {
  let F;
  for (;;) {
    let Z = r.next(F);
    if (Z.done) return Z.value;
    if (l?.aborted === !0) return we;
    try {
      F = await m(Z.value);
    } catch (Q) {
      F = { errno: n(Q) };
    }
  }
}
function* ec(r, l) {
  let m = tm(l),
    F = (Le) => Fr(Le) && (l?.surfaceNetworkRaw === !0 || m !== void 0 || Ar(Le) || Pt(Le));
  if (F(r) && !$s(r, m)) return r;
  if ((j(r) && !Se(r) && Ju(r, m)) || (Pt(r) && Dr(r, m))) return;
  let Z = tt.resolve(r),
    Q = tt.parse(Z).root,
    ee = Q,
    te = Z.slice(Q.length).split(Bn).filter(Boolean),
    ge = 0,
    fe,
    be = te.length,
    me = !1,
    qe = !1,
    Je,
    ke = 64,
    Qe = () => te.some((Le) => mt(Le)),
    nt = () => /[. ]$/.test(te[0]),
    ct = l?.onSpelledName !== void 0;
  while (te[0] !== void 0 && ge < ke) {
    if (ct && te.length <= be) l?.onSpelledName?.({ at: ee, namesLeft: te.length });
    if (me && mt(te[0])) return we;
    let Le = tt.join(ee, te[0]);
    if ((Pt(Le) && Dr(Le, m)) || (F(Le) && !($s(Le, m) || qu(Le, m))))
      return Vs(Le, te.slice(1), l?.onCollapsedLanding);
    if (Be(Le)) {
      if (l?.surfaceNetworkRaw === !0 || l?.unreadableAncestry === "unverified") return we;
      return Vs(Le, te.slice(1), l?.onCollapsedLanding);
    }
    let De = process.platform === "darwin" && Le !== "/dev/fd" && Za(Le, "/dev/fd");
    if (
      De &&
      tt.dirname(Le) === "/dev/fd" &&
      te.some((xt, Qt) => Qt > 0 && (xt === ".." || xt === "."))
    ) {
      te.shift();
      while (te[0] === "." && te.length > 1) te.shift();
      ee = Le;
      continue;
    }
    let ut = De ? { errno: "ENOENT" } : yield { kind: "lstat", path: Le };
    if (ut === void 0 || typeof ut === "string" || "errno" in ut) {
      if (
        process.platform !== "win32" &&
        typeof ut === "object" &&
        "errno" in ut &&
        ut.errno !== void 0 &&
        ut.errno !== "ENOENT" &&
        ut.errno !== "ENOTDIR" &&
        ut.errno !== "ENAMETOOLONG"
      ) {
        if (typeof (yield { kind: "opendirNofollow", path: Le }) === "string") {
          ((qe = !0), te.shift(), (ee = Le));
          continue;
        }
      }
      if (
        l?.launchAncestry &&
        !qe &&
        typeof ut === "object" &&
        "errno" in ut &&
        (ut.errno === "EPERM" || ut.errno === "EACCES") &&
        ro(Le, l.launchAncestry)
      ) {
        ((me = !0), te.shift(), (ee = Le));
        continue;
      }
      if (typeof ut === "object" && "errno" in ut && (ut.errno === "ENOENT" || ut.errno === "ENOTDIR"))
        l?.onOutcome?.({
          kind: "absent",
          at: ee,
          remaining: [...te],
          fromLinkTarget: te.length > be,
          ...(ut.errno === "ENOTDIR" && { notAFolder: !0 }),
        });
      return zu(ut, l, ge > 0, Qe(), nt());
    }
    let gt = ut;
    if (((qe = !0), !gt.isSymbolicLink())) {
      (te.shift(), (ee = Le));
      continue;
    }
    ge++;
    let Ut = Le + "\x00" + te.join("\x00");
    if ((Je ??= new Set()).has(Ut)) return;
    Je.add(Ut);
    let pt = yield { kind: "readlink", path: Le };
    if (typeof pt !== "string") return zu(pt, l, ge > 0, Qe(), nt());
    let dt = pt;
    if (ct) {
      let xt = dt.split(Bn).filter(Boolean),
        Qt = xt.findIndex((Tl) => Tl !== "." && Tl !== "..");
      ct = ge <= qh && !dt.includes("�") && (Qt < 0 || !xt.slice(Qt + 1).some(mt));
    }
    if (
      (l?.literalLinkText !== void 0 &&
        (l.literalLinkText === "undecodable"
          ? dt.includes("�")
          : Qh(dt, void 0, l.literalLinkText === "opaque"))) ||
      (l?.refusesMisreadText && process.platform === "win32" && em(dt, tt.resolve(ee, dt)))
    )
      return Rt;
    if (fe !== void 0 && dt.includes("�")) return fe;
    if (!tt.isAbsolute(dt)) {
      let xt = dt.split(Bn).filter(Boolean);
      if (l?.surfaceNetworkRaw === !0) {
        let Qt = Yu(
          (ee.endsWith(tt.sep) ? ee : ee + tt.sep) + [...xt, ...te.slice(1)].join(tt.sep),
          m,
          l?.onCollapsedLanding,
        );
        if (Qt !== void 0) return Qt;
      }
      (te.shift(),
        l?.onHop?.({ composed: tt.resolve(ee, dt, ...te), leaf: te.length === 0, text: dt, link: Le }),
        (be = Math.min(be, te.length)),
        (te = [...xt, ...te]));
      continue;
    }
    let et = dt;
    if (l?.surfaceNetworkRaw === !0 && te.length > 1 && ln(et)) {
      let xt = Yu([et, ...te.slice(1)].join(tt.sep), m, l?.onCollapsedLanding);
      if (xt !== void 0) return xt;
    }
    if (
      (j(et) && !Se(et) && Ju(et, m)) ||
      (Pt(Jh(et, l)) && Dr(et, m)) ||
      (!mt(et) && F(et) && !($s(et, m) || (te.length > 1 && qu(et, m))))
    )
      return (te.shift(), Vs(et, te, l?.onCollapsedLanding));
    if (Pt(et) || Fr(et)) l?.onCollapsedLanding?.(tt.join(et, ...te.slice(1)));
    if (Pt(et) && Dr(et, m)) fe ??= Xu(et);
    else if (Ar(et)) fe ??= "/Network";
    if (fe !== void 0 && dt.includes("�")) return fe;
    if (l?.surfaceNetworkRaw === !0 && mt(et) && (j(et) || le(et) || tn(et) || ln(et)))
      return (te.shift(), te.length === 0 ? et : et + tt.sep + te.join(tt.sep));
    te.shift();
    let Lt = tt.parse(et).root || tt.sep,
      Wn = tt.parse(Le).root,
      Co = /^[\\/]$/.test(Lt) && Wn !== "" && !/^[\\/]$/.test(Wn);
    if (Co && (l?.surfaceNetworkRaw === !0 || l?.unreadableAncestry === "unverified")) return we;
    (l?.onHop?.({
      composed: te.length === 0 ? et : tt.resolve(et, ...te),
      leaf: te.length === 0,
      text: dt,
      link: Le,
    }),
      (ee = Co ? Wn : Lt),
      (qe = !1),
      (be = Math.min(be, te.length)),
      (te = [...et.slice(Lt.length).split(Bn).filter(Boolean), ...te]));
  }
  if (
    te.length > 0 &&
    (l?.literalLinkText === "opaque" || l?.literalLinkText === "opaque-except-devices")
  )
    return Rt;
  if (te.length > 0) return we;
  if (ge > 0 && ln(ee)) return ee;
  if (F(ee) && !$s(ee, m)) return ee;
  if (ct) l?.onSpelledName?.({ at: ee, namesLeft: 0 });
  l?.onOutcome?.({ kind: "resolved", path: ee });
  return;
}
function se(r, l, m) {
  if ((j(l) && !Se(l)) || Pt(l) || Ar(l)) return { resolvedPath: l, isSymlink: !1, isCanonical: !1 };
  let F = !1,
    Z = !1,
    Q = !1,
    ee,
    te = wn(
      r,
      l,
      m?.judged
        ? {
            literalLinkText: process.platform === "win32" || !ue() ? "opaque" : "undecodable",
            onHop: ({ link: ge }) => {
              ((F = !0), (Z ||= md(ge)));
            },
            onOutcome: (ge) => {
              ((Q = !Z && (ge.kind === "resolved" || !ge.fromLinkTarget)),
                (ee = ge.kind === "resolved" ? ge.path : void 0));
            },
          }
        : void 0,
    );
  if (te === we) return { resolvedPath: l, isSymlink: m?.judged === !0, isCanonical: !1 };
  if (te === Rt || (te === void 0 && F && !Q))
    return { resolvedPath: l, isSymlink: !0, isCanonical: !1 };
  if (te !== void 0) return { resolvedPath: te, isSymlink: !0, isCanonical: !1 };
  if (process.platform === "win32" && ee !== void 0 && !F && r.realpathSync === nc)
    return { resolvedPath: ee, isSymlink: ee !== l, isCanonical: !0 };
  try {
    let ge = sm(r, l);
    return { resolvedPath: ge, isSymlink: ge !== l, isCanonical: !0 };
  } catch (ge) {
    let fe = n(ge);
    return {
      resolvedPath: l,
      isSymlink: m?.judged === !0 && fe !== "ENOENT" && fe !== "ENOTDIR" && (F || !Q),
      isCanonical: !1,
    };
  }
}
function tc(r) {
  let l = St();
  if (l === null) return null;
  try {
    let m = tt.resolve(l),
      F = tt.resolve(r.cwd()),
      Z = tt.parse(m).root;
    if (Z !== tt.parse(F).root) return null;
    let Q = m.slice(Z.length).split(Bn).filter(Boolean),
      ee = F.slice(Z.length).split(Bn).filter(Boolean),
      te = 0;
    while (te < Q.length && te < ee.length && Q[te] === ee[te]) te++;
    return te > 0 ? tt.join(Z, ...Q.slice(0, te)) : null;
  } catch {
    return null;
  }
}
function sm(r, l) {
  try {
    return r.realpathSync(l);
  } catch (m) {
    let F = n(m);
    if (F !== "EPERM" && F !== "EACCES") throw m;
    let Z,
      Q = tc(r);
    if (
      wn(r, l, {
        ...Zu(),
        launchAncestry: Q,
        onOutcome: (te) => {
          Z = te;
        },
      }) !== void 0 ||
      Z === void 0
    )
      throw m;
    if (Z.kind === "absent")
      throw Object.assign(Error("ENOENT: no such file or directory"), {
        code: "ENOENT",
        syscall: "realpath",
        path: l,
      });
    return k(Z.path);
  }
}
var Mr = "ERR_SYMLINK_TO_NETWORK_PATH";
function Yt(r, l, m) {
  let { asWritten: F, opts: Z } = lm(r, l, m),
    Q,
    ee;
  return (
    um(
      wn(r, F, {
        ...Z,
        onOutcome: (te) => {
          ((Q = im(te)), (ee = am(te)));
        },
      }),
      l,
      F,
    ),
    { ...dm(F), linksResolvedPath: Q, absentAt: ee }
  );
}
function im(r) {
  return r.kind === "resolved" ? k(r.path) : void 0;
}
function am(r) {
  return r.kind === "absent"
    ? {
        at: r.at,
        remaining: r.remaining,
        fromLinkTarget: r.fromLinkTarget,
        ...(r.notAFolder && { notAFolder: !0 }),
      }
    : void 0;
}
function lm(r, l, m) {
  let F = je(l);
  if (He(F) || Ii(F))
    throw Object.assign(
      Error(
        "Refusing to read a file whose path could not be vetted (a device-namespace spelling; use the plain drive or share path)",
      ),
      { code: Mr, path: l, reason: "unexamined" },
    );
  let Z = tt.isAbsolute(F) ? tt.resolve(F) : tt.resolve(process.cwd(), F),
    Q = je(Z);
  if (He(Q) || Ii(Q))
    throw Object.assign(
      Error(
        "Refusing to read a file whose path could not be vetted (a device-namespace spelling; use the plain drive or share path)",
      ),
      { code: Mr, path: l, reason: "unexamined" },
    );
  let ee = Fr(Q) || Pt(Q) || (j(Q) && !Se(Q));
  return {
    asWritten: Q,
    ownHost: ee,
    opts: {
      ...(ee && { anchors: [Q] }),
      surfaceNetworkRaw: !0,
      ...Qu(),
      refusesMisreadText: m?.refusesMisreadText,
      ...((!ee || m?.failClosed) && { unreadableAncestry: "unverified", launchAncestry: tc(r) }),
    },
  };
}
function dm(r) {
  return { resolvedPath: r, isSymlink: !1, isCanonical: !1 };
}
function um(r, l, m) {
  if (r === void 0) return;
  let F = (Q) =>
    Object.assign(
      Error(
        "Refusing to read a file whose path could not be vetted (a component that could not be examined, or a symbolic link chain too long to follow)",
      ),
      { code: Mr, path: l, reason: Q },
    );
  if (r === we) throw F("unexamined");
  if (r === Rt)
    throw Object.assign(
      Error(
        'Refusing to read a file whose path could not be vetted: a symbolic link on its path has a target that may lead to a different folder than the one that was checked (such as a target that is not valid UTF-8, or, on Windows, one with ".." after a folder name), or the path runs through too many links. Replace that link, or the chain of links, with a regular folder or file.',
      ),
      { code: Mr, path: l, reason: "unexamined" },
    );
  if (Fr(m) && r === m) return;
  if (!(j(r) || le(r) || Fr(r) || ln(r))) throw F("unexamined");
  throw Object.assign(
    Error(
      "Refusing to read a file through a symbolic link that leads onto a network share or automount path; replace the link with a regular file to use it",
    ),
    { code: Mr, path: l, reason: "network" },
  );
}
function nc(r) {
  let m = [];
  try {
    const l = I(m, U`fs.realpathSync(${r})`, 0);
    return k(Ze.realpathSync(r));
  } catch (F) {
    var Z = F,
      Q = 1;
  } finally {
    v(m, Z, Q);
  }
}
var rc = {
  cwd() {
    return process.cwd();
  },
  existsSync(r) {
    let m = [];
    try {
      const l = I(m, U`fs.existsSync(${r})`, 0);
      return Ze.existsSync(r);
    } catch (F) {
      var Z = F,
        Q = 1;
    } finally {
      v(m, Z, Q);
    }
  },
  async stat(r) {
    return Vu(r);
  },
  async lstat(r) {
    return Ja(r);
  },
  async openDirNoFollow(r) {
    if (process.platform === "win32") throw Error("openDirNoFollow is a POSIX-only examination probe");
    await (await Gs(r, Ze.constants.O_DIRECTORY | Ze.constants.O_NOFOLLOW)).close();
  },
  openDirNoFollowSync(r) {
    if (process.platform === "win32")
      throw Error("openDirNoFollowSync is a POSIX-only examination probe");
    let l = Ze.openSync(r, Ze.constants.O_DIRECTORY | Ze.constants.O_NOFOLLOW);
    Ze.closeSync(l);
  },
  async lstatBigint(r) {
    return Ja(r, { bigint: !0 });
  },
  async statBigint(r) {
    return Vu(r, { bigint: !0 });
  },
  async readdir(r) {
    return Hh(r, { withFileTypes: !0 });
  },
  async unlink(r) {
    return $h(r);
  },
  async rmdir(r) {
    return jh(r);
  },
  async rm(r, l) {
    return Gh(r, l);
  },
  async mkdir(r, l) {
    try {
      await Uh(r, { recursive: !0, ...l });
    } catch (m) {
      if (n(m) !== "EEXIST") throw m;
    }
  },
  async readFile(r, l) {
    return $u(r, { encoding: l.encoding });
  },
  async rename(r, l) {
    return Kh(r, l);
  },
  async realpath(r) {
    return k(await Wh(r));
  },
  async readlink(r) {
    return Bh(r);
  },
  async copyFile(r, l) {
    return Fh(r, l);
  },
  async appendFile(r, l, m) {
    if (m?.mode !== void 0)
      try {
        let F = await Gs(r, "ax", m.mode);
        try {
          await F.appendFile(l);
        } finally {
          await F.close();
        }
        return;
      } catch (F) {
        if (n(F) !== "EEXIST") throw F;
      }
    return Mh(r, l);
  },
  async link(r, l) {
    return Nh(r, l);
  },
  statSync(r) {
    let m = [];
    try {
      const l = I(m, U`fs.statSync(${r})`, 0);
      return Ze.statSync(r);
    } catch (F) {
      var Z = F,
        Q = 1;
    } finally {
      v(m, Z, Q);
    }
  },
  lstatSync: pm,
  lstatBigintSync(r) {
    let m = [];
    try {
      const l = I(m, U`fs.lstatSync(${r})`, 0);
      return Ze.lstatSync(r, { bigint: !0 });
    } catch (F) {
      var Z = F,
        Q = 1;
    } finally {
      v(m, Z, Q);
    }
  },
  readFileSync(r, l) {
    let F = [];
    try {
      const m = I(F, U`fs.readFileSync(${r})`, 0);
      return Ze.readFileSync(r, { encoding: l.encoding });
    } catch (Z) {
      var Q = Z,
        ee = 1;
    } finally {
      v(F, Q, ee);
    }
  },
  readSync(r, l) {
    let Z = [];
    try {
      const m = I(Z, U`fs.readSync(${r}, ${l.length} bytes)`, 0);
      let F = Ze.openSync(r, "r");
      try {
        let ge = so(F, l.length, "file");
        return { buffer: ge, bytesRead: ge.length };
      } finally {
        Ze.closeSync(F);
      }
    } catch (Q) {
      var ee = Q,
        te = 1;
    } finally {
      v(Z, ee, te);
    }
  },
  appendFileSync(r, l, m) {
    let Z = [];
    try {
      const F = I(Z, U`fs.appendFileSync(${r}, ${l.length} chars)`, 0);
      if (m?.mode !== void 0)
        try {
          let ge = Ze.openSync(r, "ax", m.mode);
          try {
            Ze.appendFileSync(ge, l);
          } finally {
            Ze.closeSync(ge);
          }
          return;
        } catch (ge) {
          if (n(ge) !== "EEXIST") throw ge;
        }
      Ze.appendFileSync(r, l);
    } catch (Q) {
      var ee = Q,
        te = 1;
    } finally {
      v(Z, ee, te);
    }
  },
  unlinkSync(r) {
    let m = [];
    try {
      const l = I(m, U`fs.unlinkSync(${r})`, 0);
      Ze.unlinkSync(r);
    } catch (F) {
      var Z = F,
        Q = 1;
    } finally {
      v(m, Z, Q);
    }
  },
  renameSync(r, l) {
    let F = [];
    try {
      const m = I(F, U`fs.renameSync(${r} ${Vh} ${l})`, 0);
      Ze.renameSync(r, l);
    } catch (Z) {
      var Q = Z,
        ee = 1;
    } finally {
      v(F, Q, ee);
    }
  },
  readlinkSync(r) {
    let m = [];
    try {
      const l = I(m, U`fs.readlinkSync(${r})`, 0);
      return Ze.readlinkSync(r);
    } catch (F) {
      var Z = F,
        Q = 1;
    } finally {
      v(m, Z, Q);
    }
  },
  realpathSync: nc,
  mkdirSync(r, l) {
    let Z = [];
    try {
      const m = I(Z, U`fs.mkdirSync(${r})`, 0);
      let F = { recursive: !0 };
      if (l?.mode !== void 0) F.mode = l.mode;
      try {
        Ze.mkdirSync(r, F);
      } catch (ge) {
        if (n(ge) !== "EEXIST") throw ge;
      }
    } catch (Q) {
      var ee = Q,
        te = 1;
    } finally {
      v(Z, ee, te);
    }
  },
  readdirSync(r) {
    let m = [];
    try {
      const l = I(m, U`fs.readdirSync(${r})`, 0);
      return Ze.readdirSync(r, { withFileTypes: !0 });
    } catch (F) {
      var Z = F,
        Q = 1;
    } finally {
      v(m, Z, Q);
    }
  },
  rmSync(r, l) {
    let F = [];
    try {
      const m = I(F, U`fs.rmSync(${r})`, 0);
      Ze.rmSync(r, l);
    } catch (Z) {
      var Q = Z,
        ee = 1;
    } finally {
      v(F, Q, ee);
    }
  },
  createWriteStream(r) {
    return Ze.createWriteStream(r);
  },
  async readFileHead(r, l) {
    return Buffer.from(await Bun.file(r).slice(0, l).arrayBuffer());
  },
  async readFileBytes(r, l) {
    if (l === void 0) return $u(r);
    let m = await Gs(r, hr());
    try {
      if (!(await m.stat()).isFile()) return Buffer.alloc(0);
      return await kn(m, l, "file");
    } finally {
      await m.close();
    }
  },
  async readFileFdGated(r, l) {
    try {
      let m = zh();
      if (m === 0) {
        if (!(await Ja(r)).isFile()) return null;
      }
      let F = await Gs(r, Ze.constants.O_RDONLY | m);
      try {
        let Z = await F.stat();
        if (!Z.isFile() || Z.size > l) return null;
        let Q = Number(Z.size),
          ee = Buffer.allocUnsafe(Q),
          te = 0;
        while (te < Q) {
          let { bytesRead: ge } = await F.read(ee, te, Q - te, te);
          if (ge === 0) break;
          te += ge;
        }
        return { content: (te < Q ? ee.subarray(0, te) : ee).toString("utf8"), stats: Z };
      } finally {
        await F.close();
      }
    } catch {
      return null;
    }
  },
};
function a() {
  return rc;
}
var gC = o({ hasThrown: !1 }, (r) => {
    r.hasThrown = !1;
  }),
  fC = o({}, (r) => {
    r.directory = void 0;
  });
var cm = 524288;
async function kn(r, l, m, F = 0) {
  let Z = m !== void 0 ? m === "file" : (await r.stat()).isFile(),
    Q = [],
    ee = 0,
    te = Va();
  try {
    let ge = Z && F > te.length ? Buffer.alloc(Math.min(F, l)) : void 0;
    while (ee < l) {
      let fe = ge !== void 0 && ee < ge.length,
        be = fe ? ge.subarray(ee, ee + cm) : te.subarray(0, l - ee),
        { bytesRead: me } = await r.read(be, 0, be.length, Z ? ee : null);
      if (me === 0) break;
      if (!fe) Q.push(Buffer.from(be.subarray(0, me)));
      ee += me;
    }
    if (ge !== void 0) {
      if (Q.length === 0) return ge.subarray(0, ee);
      Q.unshift(ge);
    }
  } finally {
    za(te, ee);
  }
  return Buffer.concat(Q, ee);
}
function so(r, l, m) {
  let F = [],
    Z = 0,
    Q = Va();
  try {
    while (Z < l) {
      let ee = Q.subarray(0, l - Z),
        te = Ze.readSync(r, ee, 0, ee.length, m === "file" ? Z : null);
      if (te === 0) break;
      (F.push(Buffer.from(ee.subarray(0, te))), (Z += te));
    }
  } finally {
    za(Q, Z);
  }
  return Buffer.concat(F, Z);
}
function pm(r, l) {
  let F = [];
  try {
    const m = I(F, U`fs.lstatSync(${r})`, 0);
    return l ? Ze.lstatSync(r, l) : Ze.lstatSync(r);
  } catch (Z) {
    var Q = Z,
      ee = 1;
  } finally {
    v(F, Q, ee);
  }
}
he();
y();
Wt();
L();
var gm = new Set(["EPIPE", "EIO", "ENXIO", "EBADF"]),
  fm = new Set(["ENOTCONN", "ENOTSOCK", "ECONNRESET", "EUNKNOWN"]),
  EC = new Set(["EISDIR", ...fm]),
  CC = new Set([...gm, "ECONNABORTED", "ECONNRESET", "ENOTCONN", "EOF"]);
function hm(r, l, m) {
  if (r.destroyed || r.writableEnded) return "dropped";
  return r.write(l, m) === !1 ? "backed-up" : "accepted";
}
var oc = 1048576,
  mm = 1e4,
  Sm = Mn((r) => r());
class Qa {
  unflushed = { length: 0, since: 0 };
  droppedCount = 0;
  droppedTotal = 0;
  write(r, l) {
    let m = this.unflushed;
    if (l && m.length >= oc && (this.droppedCount > 0 || Date.now() - m.since >= mm)) {
      (this.droppedCount++, this.droppedTotal++);
      return;
    }
    let F = "writing",
      Z = () => {
        let ee = F === "unflushed";
        if (((F = "flushed"), ee)) ((m.length -= r.length), this.reportDropped());
      };
    if (Sm(() => hm(process.stderr, r, Z)) === "backed-up" && F === "writing") {
      if (((F = "unflushed"), m.length === 0)) m.since = Date.now();
      m.length += r.length;
    }
  }
  giveUpOnUnflushed() {
    ((this.unflushed = { length: 0, since: 0 }), this.reportDropped());
  }
  getDroppedTotal() {
    return this.droppedTotal;
  }
  reset() {
    Object.assign(this, new Qa());
  }
  reportDropped() {
    if (this.droppedCount > 0 && this.unflushed.length < oc) {
      let r = this.droppedCount;
      ((this.droppedCount = 0),
        this.write(
          `[stderr messages dropped before this line: ${r}. Whatever reads this stderr had not caught up for over 10 s and 1 MiB of output.]
`,
          !1,
        ));
    }
  }
}
var _m = o(new Qa(), (r) => r.reset());
function sc(r, { mayDrop: l = !1 } = {}) {
  _m.write(r, l);
}
y();
Wt();
var ym = /hooks\.slack\.com\/(?:services|workflows|triggers)\/[A-Za-z0-9/_-]+/gi;
var zs = {
    bearer: [
      /\bBearer\s+(?=[A-Za-z0-9._~+/=-](?:[A-Za-z0-9._~+/=-]|%[0-9A-Fa-f]{2}){7})[A-Za-z0-9._~+/=-](?:[A-Za-z0-9._~+/=-]+|%[0-9A-Fa-f]{2})*/gi,
      "Bearer <token>",
    ],
    basic: [/(:\s*)Basic\s+[A-Za-z0-9+/=]{8,}/gi, "$1Basic <token>"],
    sk: [/\bsk-[A-Za-z0-9_-]{20,}/g, "<token>"],
  },
  bm = [
    /\bBearer\s{1,512}(?=[A-Za-z0-9._~+/=-](?:[A-Za-z0-9._~+/=-]|%(?!20)[0-9A-Fa-f]{2}){15})(?:eyJ|(?=(?:[A-Za-z0-9._~+/=-]|%(?!20)[0-9A-Fa-f]{2}){0,64}[0-9=]))/i,
    /:\s{0,512}Basic\s{1,512}(?=[A-Za-z0-9+/=]{16})(?=[A-Za-z0-9+/=]{0,64}[0-9=])/i,
    /\bsk-(?=[A-Za-z0-9_-]{20})(?=[A-Za-z0-9_-]{0,64}[0-9])/,
  ];
var wC = new RegExp(
    `(?:\\b(?:xox[abe-z](?:\\.xox[a-z])?|xapp|xwfp)-${Xn("[A-Za-z0-9+/=%_-]")}|\\bxox[cd]-|(?:xox[abe-z](?:\\.xox[a-z])?|xapp|xwfp)-(?=[0-9])|xox[cd]-${Xn("[A-Za-z0-9+/=%_-]")}(?=[A-Za-z0-9+/=%_-]{16}))`,
    "i",
  ),
  ic = [Nr("sk-ant-", "[A-Za-z0-9_-]", 8, tl(8)), "<token>"],
  ac = [ic, [Nr("sk-(?:proj|svcacct|admin)-", "[A-Za-z0-9_-]", 20, tl(20)), "<token>"]],
  lc = ["AKIA", "ASIA", "ABIA", "ACCA", "A3T[A-Z0-9]"],
  km = `(?:${lc.join("|")})`,
  dc = [[new RegExp(`(^|[^A-Za-z0-9+])${km}[A-Z0-9]{16}(?![A-Za-z0-9+=])`, "g"), "$1<token>"]],
  uc = [
    [Nr("gh[opusr]_", "[A-Za-z0-9]", 20, Xn("[A-Za-z0-9]")), "<token>"],
    [/github_pat_[A-Za-z0-9_]{82,}/g, "<token>"],
    [/sq0(?:atp|csp)-[A-Za-z0-9_-]{22,}/g, "<token>"],
    [/(^|[^A-Za-z0-9+/])EAAA[A-Za-z0-9+/=%_-]{56,}/g, "$1<token>"],
    [
      Nr(
        "gl(?:pat|dt|rt|ft|soat|oas|agent|ptt|cbt|imt|ffct)-",
        "[A-Za-z0-9_=-]",
        20,
        Xn("[A-Za-z0-9_=-]"),
        "(?:\\.[0-9a-z]{9})?",
      ),
      "<token>",
    ],
    [
      Nr(
        "(?:xox[abe-z](?:\\.xox[a-z])?|xapp|xwfp)-",
        "[A-Za-z0-9+/=%_-]",
        10,
        "(?=[0-9])",
        "",
        Xn("[A-Za-z0-9+/=%_-]"),
        "gi",
      ),
      "<token>",
    ],
    [
      new RegExp(
        `(?:\\bxox[cd]-[A-Za-z0-9+/=%_-]{10,}|xox[cd]-${Xn("[A-Za-z0-9+/=%_-]")}[A-Za-z0-9+/=%_-]{16,})`,
        "gi",
      ),
      "<token>",
    ],
    [ym, "hooks.slack.com/<redacted>"],
  ];
var cc =
    "gh[opusr]_(?:[0-9A-Za-z]{1,20}(?:\\.[0-9A-Za-z]{1,20})?_)?eyJ[A-Za-z0-9_-]{16,256}\\.[A-Za-z0-9_-]{10}[A-Za-z0-9_-]*\\.(?:[A-Za-z0-9]|_(?!arn:)|-(?!----|arn:)){10,1024}",
  el =
    "gh[opusr]_(?:[0-9A-Za-z]{1,20}(?:\\.[0-9A-Za-z]{1,20})?_)?eyJ[A-Za-z0-9_-]{16,256}(?:\\.[A-Za-z0-9_-]{10}[A-Za-z0-9_-]*\\.(?:[A-Za-z0-9]|_(?!arn:)|-(?!----|arn:)){10,1024}|\\.eyJ(?:[A-Za-z0-9]|_(?!arn:)|-(?!----|arn:)){10,1024})",
  pc = [
    new RegExp(
      "gh[opusr]_(?:[0-9A-Za-z]{1,20}(?:\\.[0-9A-Za-z]{1,20})?_)?eyJ[A-Za-z0-9_-]{16,256}(?:\\.[A-Za-z0-9_-]{10}[A-Za-z0-9_-]*\\.(?:[A-Za-z0-9]|_(?!arn:)|-(?!----|arn:)){10,1024}|\\.eyJ(?:[A-Za-z0-9]|_(?!arn:)|-(?!----|arn:)){10,1024})",
      "g",
    ),
    "<token>",
  ],
  vm = [
    new RegExp(
      "<token>(?=\\.eyJ)(?:\\.[A-Za-z0-9_-]{10}[A-Za-z0-9_-]*\\.(?:[A-Za-z0-9]|_(?!arn:)|-(?!----|arn:)){10,1024}|\\.eyJ(?:[A-Za-z0-9]|_(?!arn:)|-(?!----|arn:)){10,1024})",
      "g",
    ),
    "<token>",
  ],
  xm = [
    new RegExp(
      "(?<![A-Za-z0-9_-])(?=[A-Za-z0-9_-]+\\.[A-Za-z0-9_-]{10}[A-Za-z0-9_-]*\\.[A-Za-z0-9_-]{10}[A-Za-z0-9_-]*)((?:[A-Za-z0-9_-]*?-)??)ey[A-Za-z0-9_-]{10}[A-Za-z0-9_-]*\\.[A-Za-z0-9_-]{10}[A-Za-z0-9_-]*\\.[A-Za-z0-9_-]{10}[A-Za-z0-9_-]*",
      "g",
    ),
    "$1<jwt>",
  ],
  Em = /\beyJ(?:[A-Za-z0-9_-]{256}|[A-Za-z0-9_-]{8,2048}\.[A-Za-z0-9_-]{10})/,
  gc = [
    [/(^|[^A-Za-z0-9+_-])AIza[A-Za-z0-9_-]{35}(?![A-Za-z0-9+=_-])/g, "$1<token>"],
    [/(^|[^A-Za-z0-9+_-])GOCSPX-[A-Za-z0-9_-]{28}(?![A-Za-z0-9+=_-])/g, "$1<token>"],
  ],
  fc = [
    [
      /(^|[^A-Za-z0-9+_-])[sr]k_(?:live|test|prod)_(?=[A-Za-z0-9]{0,64}[0-9])[A-Za-z0-9]{24,}(?![A-Za-z0-9+=_-])/g,
      "$1<token>",
    ],
  ],
  Cm = [zs.bearer, zs.basic, ...ac, zs.sk, ...dc],
  Rm = [...uc, xm, ...gc, ...fc],
  AC = [
    [new RegExp(`sk-${tl(20)}[A-Za-z0-9_-]{20,}`, "g"), "<token>"],
    ...lc.map((r) => [new RegExp(`${r}[A-Z2-7]{16}`, "g"), "<token>"]),
    [/AIza[\w-]{35}/g, "<token>"],
    [/GOCSPX-[\w-]{28,}/g, "<token>"],
    [/[sr]k_(?:live|test|prod)_[A-Za-z0-9]{24,}/g, "<token>"],
  ];
function Gt(r) {
  return [zs.bearer, pc, ic, vm, ...Cm, ...Rm].reduce((l, [m, F]) => l.replace(m, F), String(r));
}
var TC = [
  ...bm,
  ...[pc, ...ac, ...dc, ...uc, ...gc, ...fc].map(
    ([r]) => new RegExp(r.source, r.flags.replaceAll("g", "")),
  ),
  Em,
];
function Nr(r, l, m, F, Z = "", Q = "", ee = "g") {
  let te = `${l}{${m},}${Z}`;
  return new RegExp(`(?:\\b${r}${Q}${te}|${r}${F}${te})`, ee);
}
function Xn(r) {
  return `(?=${r}{0,64}[0-9])`;
}
function tl(r) {
  return `(?=[A-Za-z0-9_-]{0,64}?(?=[A-Za-z0-9]{${r}})(?=[A-Za-z0-9]{0,64}[0-9])(?=[A-Za-z0-9]{0,64}[A-Za-z]))`;
}
y();
function hc(r) {
  return /^(?:0|[1-9]\d{0,9})$/.test(r) && Number(r) < 4294967295;
}
var wm = 16,
  LC = 6 * wm;
var mc = o({}, (r) => {
  r.limits = void 0;
});
function Am() {
  return mc.limits !== void 0;
}
function Sc(r) {
  return (mc.limits?.onPast(r), Am());
}
yt();
var _c = "˹-˼⌌-⌏⌜-⌟⎛-⏌⏜-⏡⸀-⸍⸜⸝─-╿",
  Tm = new Map([
    ["˂", "<"],
    ["˃", ">"],
    ["ᐳ", ">"],
    ["ᐸ", "<"],
    ["ᚲ", "<"],
    ["‹", "<"],
    ["›", ">"],
    ["≮", "<"],
    ["≯", ">"],
    ["≺", "<"],
    ["≻", ">"],
    ["⊀", "<"],
    ["⊁", ">"],
    ["⋖", "<"],
    ["⋗", ">"],
    ["〈", "<"],
    ["〉", ">"],
    ["❬", "<"],
    ["❭", ">"],
    ["❮", "<"],
    ["❯", ">"],
    ["❰", "<"],
    ["❱", ">"],
    ["⟨", "<"],
    ["⟩", ">"],
    ["⦑", "<"],
    ["⦒", ">"],
    ["⦓", "<"],
    ["⦔", ">"],
    ["⧼", "<"],
    ["⧽", ">"],
    ["⩹", "<"],
    ["⩺", ">"],
    ["⪦", "<"],
    ["⪧", ">"],
    ["〈", "<"],
    ["〉", ">"],
    ["︿", "<"],
    ["﹀", ">"],
    ["﹤", "<"],
    ["﹥", ">"],
    ["＜", "<"],
    ["＞", ">"],
    ["\uD81B\uDF3F", ">"],
    ["\uD834\uDE36", "<"],
    ["\uD834\uDE37", ">"],
  ]);
var nl = new Map([
    ...Tm,
    ...Array.from("≪⋘⪡⫷⟪︽", (r) => [r, "<"]),
    ...Array.from("≫⋙⪢⫸⟫︾", (r) => [r, ">"]),
  ]),
  Om = new Map([...nl, ["《", "<"], ["》", ">"]]),
  HC = new Set(`⦒⦔⩺⪧${"≫⋙⪢⫸⟫︾"}`);
function Os(r) {
  let l = r;
  for (let [m, F] of Om) if (F === r) l += m;
  return l;
}
yt();
var jC = new RegExp(`[${_c}]|(?![\\x00-\\x7f])[\\p{Sm}\\p{Sk}\\p{So}]`, "gu"),
  GC = new RegExp(`[${[...nl.keys()].join("")}]`, "gu");
var Pm = [
    [173, 173],
    [847, 847],
    [1564, 1564],
    [4447, 4448],
    [6068, 6069],
    [6155, 6159],
    [8203, 8207],
    [8234, 8238],
    [8288, 8303],
    [12644, 12644],
    [65024, 65039],
    [65279, 65279],
    [65440, 65440],
    [65520, 65531],
    [69759, 69759],
    [78896, 78911],
    [94180, 94180],
    [113824, 113827],
    [119155, 119162],
    [917504, 921599],
  ],
  Sr = Pm.map(([r, l]) =>
    r === l ? `\\u{${r.toString(16)}}` : `\\u{${r.toString(16)}}-\\u{${l.toString(16)}}`,
  ).join("");
A();
var yc = `${Sr}\\u2800`,
  ce = `\\p{Cc}\\p{Cf}\\p{Cs}\\p{Co}\\p{Cn}\\u2028\\u2029${yc}`,
  qs = String.raw`\u00ad\u034f\u061c\u115f\u1160\u17b4\u17b5\u180b-\u180f\u200b-\u200f\u202a-\u202e\u2060-\u206f\u2800\u3164\ufe00-\ufe0f\uffa0\ufff0-\ufffb\uDC00-\uDFFF\uDB40-\uDB43`,
  bc = String.raw`\u0600-\u0605\u06dd\u070f\u0890\u0891\u08e2`,
  rl = `[${qs}${bc}\\ufeff]*`,
  kc = new RegExp(`[${qs}${bc}\\ufeff]`);
function Hr(r, l = rl) {
  return r.replace(/([a-z)])(?=[a-z(\[])/gi, `$1${l}`).replace(/\[_-\]\?/g, `(?:[_-]${l})?`);
}
var lR = new RegExp(`[${ce}]+`, "gu"),
  ol = "\\u200D\\uFE0E\\uFE0F",
  dR = new RegExp(`(?:(?![${ol}])[${ce}])+`, "gu"),
  uR = new RegExp(`(?:(?![${ol}\\n])[${ce}])+`, "gu"),
  cR = new RegExp(`(?<!\\S)[${ol}]+`, "gu");
var pR = new RegExp(`[${ce}]`, "u");
var Ur = "[\\p{M}\\u1160-\\u11FF\\uD7B0-\\uD7FF]",
  gR = new RegExp(
    `(?<![\\p{L}\\p{N}\\p{M}])${Ur}|${Ur}{9}|\\p{Soft_Dotted}\\p{M}*\\u0307|[\\u0131\\u0237]\\p{M}|(?<=[\\p{sc=Latin}\\p{sc=Common}]${Ur}*)(?!\\p{sc=Inherited})${Ur}`,
    "u",
  );
var fR = new RegExp(`\\u20E3|\\u263A${Ur}`, "u");
var Im = new RegExp(`[\\p{Cf}\\p{Co}\\p{Cn}\\u2028\\u2029\\u007F-\\u009F${yc}]`, "gu");
function Lm(r) {
  let l = r.replace(/[\p{Cf}\p{Co}\p{Cn}]/gu, "");
  return (
    (l = l
      .replace(/[\u200B-\u200F]/g, "")
      .replace(/[\u202A-\u202E]/g, "")
      .replace(/[\u2066-\u2069]/g, "")
      .replace(/[\uFEFF]/g, "")
      .replace(/[\uE000-\uF8FF]/g, "")),
    l
  );
}
function Dm(r) {
  let l = Tn(r);
  for (let m = 0; m < 10; m++) {
    let F = Lm(l);
    if (F === l) return l;
    l = F;
  }
  return l;
}
function Mm(r) {
  return !/[^\0-\x7f]/.test(r);
}
function Fm(r) {
  if (Mm(r)) return r;
  let l = r,
    m = "",
    F = 0,
    Z = 10;
  while (l !== m && F < Z) ((m = l), (l = bi(l)), (l = Dm(l)), F++);
  if (F >= Z)
    throw Error(`Unicode sanitization reached maximum iterations (${Z}) for input: ${r.slice(0, 100)}`);
  return l;
}
function Tt(r) {
  if (typeof r === "string") return Fm(r);
  if (Array.isArray(r)) return r.map(Tt);
  if (r !== null && typeof r === "object") {
    let l = {};
    for (let [m, F] of Object.entries(r)) {
      let Z = Tt(m);
      if (Z !== "__proto__" && (Z === m || !hc(Z) || Number(Z) < 64 || !Sc("cleaned_key"))) l[Z] = Tt(F);
    }
    return l;
  }
  return r;
}
var hR = String.raw`[\p{Basic_Emoji}\p{Emoji_Keycap_Sequence}\p{RGI_Emoji_Modifier_Sequence}\p{RGI_Emoji_Flag_Sequence}]`;
var io = /[\p{Cc}\p{Cf}\u2028\u2029]+/gu;
function As(r) {
  return r.replace(io, " ");
}
function vc(r) {
  return r.replace(Im, (l) =>
    Array.from(
      { length: l.length },
      (m, F) => `\\u${l.charCodeAt(F).toString(16).padStart(4, "0")}`,
    ).join(""),
  );
}
function sl(r) {
  return r
    .split("")
    .map((l) => "\\u" + l.charCodeAt(0).toString(16).padStart(4, "0"))
    .join("");
}
function xc(r) {
  let l = new Int32Array(r.length);
  for (let m = 0; m < r.length; m++) l[m] = m;
  return { text: r, origin: l };
}
function Ec(r, l, m) {
  let F = [];
  for (let Z of r.text.matchAll(l)) {
    let { keep: Q, insert: ee, keepEnd: te = 0 } = m(Z),
      ge = Z.index ?? 0,
      fe = Z[0].length,
      be = Math.min(Math.max(Q | 0, 0), fe),
      me = Math.min(Math.max(te | 0, 0), fe - be);
    F.push([ge + be, ge + fe - me, ee]);
  }
  return Js(r, F);
}
function Js(r, l) {
  if (l.length === 0) return r;
  let { text: m, origin: F } = r,
    Z = m.length;
  for (let [fe, be, me] of l) Z += me.length - (be - fe);
  let Q = new Int32Array(Z),
    ee = [],
    te = 0,
    ge = 0;
  for (let [fe, be, me] of l)
    (ee.push(m.slice(te, fe)),
      Q.set(F.subarray(te, fe), ge),
      (ge += fe - te),
      ee.push(me),
      Q.fill(-1, ge, ge + me.length),
      (ge += me.length),
      (te = be));
  return (ee.push(m.slice(te)), Q.set(F.subarray(te), ge), { text: ee.join(""), origin: Q });
}
function J(r, l) {
  let m = r[l];
  if (m === void 0) {
    let F = TypeError("Read an index that holds nothing");
    throw (Error.captureStackTrace?.(F, J), F);
  }
  return m;
}
function Nm(r) {
  return J(r, r.length - 1);
}
function Cc(r) {
  let l = Nm(r);
  return (r.pop(), l);
}
function Jt(r) {
  let l = 0;
  while (l < r.length && r.charCodeAt(l) <= 32) l++;
  let m = r.slice(l),
    F = /^([A-Za-z0-9][A-Za-z0-9+.-]*):\/\//.exec(m),
    Z = F?.[1]?.toLowerCase(),
    Q = F ? m.slice(F[0].length) : m,
    ee = Q.indexOf(":"),
    te = Q.indexOf("/");
  if (!(Z !== void 0 ? Z !== "file" : ee !== -1 && (te === -1 || ee < te) && !/^[A-Za-z]:/.test(Q))) {
    let qe = F ? yo(Q) : Q;
    return qe.includes("@[") || qe.startsWith("[");
  }
  let fe = yo(Q),
    be = F
      ? /^(?:[^@/?#\\[\]]+@)?(\[[0-9A-Fa-f:.]+\])(?::\d*)?(?=\/|$)/.exec(fe)
      : /^[^@:/[\]]+@(\[[0-9A-Fa-f:.]+\])(?=:)/.exec(fe),
    me = be !== null && !!ze(`ssh://${be[1]}/`)?.hostname;
  return /[[\]]/.test(fe.slice(me ? be[0].length : 0));
}
function ze(r) {
  try {
    return new URL(r);
  } catch {
    return null;
  }
}
function yo(r) {
  return r.replace(/%([0-9A-Fa-f]{2})/g, (l, m) => {
    let F = parseInt(m, 16);
    return F === 0 ? l : String.fromCharCode(F);
  });
}
function Xt(r, { asRewritten: l = !1 } = {}) {
  let m = r.trimStart(),
    F = /^([A-Za-z][A-Za-z0-9+.-]*):\/\//.exec(m);
  if (F) {
    let Z = F[1]?.toLowerCase();
    if (Z === "file") return null;
    if (Z === "http" || Z === "https") {
      let Q = ze(m);
      return Q?.hostname ? { host: Q.hostname, path: Q.pathname } : null;
    }
    return Rc(Dn(m.slice(F[0].length)), "/");
  }
  return Rc(l ? Dn(m) : m, ":");
}
function Ac(r, l) {
  let m = r.indexOf("@["),
    F = m === -1 ? 0 : m + 1,
    Z = r[F] === "[" ? F : -1,
    Q = Z === -1 ? -1 : r.indexOf("]", Z + 1),
    ee = r.indexOf(l, Q === -1 ? 0 : Q + 1);
  return { open: Z, close: Q, cut: ee };
}
function Rc(r, l) {
  let { open: m, close: F, cut: Z } = Ac(r, l),
    Q = m === -1 ? 0 : m,
    ee = r.indexOf("/");
  if (l === ":" && (Z === -1 || (ee !== -1 && ee < r.indexOf(":")))) return null;
  let te = Z === -1 ? "" : r.slice(l === ":" ? Z + 1 : Z);
  if (F !== -1) {
    let me = r.slice(F + 1, Z === -1 ? r.length : Z),
      qe = r.slice(0, Q) + r.slice(Q + 1, F),
      Je = wc(me) !== me ? qe : wc(qe),
      ke = Je.slice(Je.lastIndexOf("@") + 1),
      Qe = ze(`ssh://[${ke}]/`)?.hostname;
    return ke ? { host: Qe || ke, path: te } : null;
  }
  let ge = Z === -1 ? r : r.slice(0, Z),
    fe = ge.slice(ge.lastIndexOf("@") + 1);
  if (fe.startsWith("[")) return null;
  let be = l === "/" ? fe.replace(/:\d*$/, "") : fe;
  return be ? { host: be, path: te } : null;
}
function Tc(r) {
  let { text: l, from: m } = Um(r),
    { close: F, cut: Z } = Ac(l, "/"),
    Q = Z === -1 ? l.length : Z,
    ee = [],
    te = (ge, fe) => {
      let be = l.lastIndexOf("@", fe - 1);
      if (be >= ge) ee.push([m(ge), m(be)]);
    };
  if (F === -1) te(0, Q);
  else (te(0, F), te(F + 1, Q));
  return ee;
}
function Dn(r) {
  return r.replace(/(?:%(?!00)[0-9A-Fa-f]{2})+/g, (l) => {
    try {
      return decodeURIComponent(l);
    } catch {
      return yo(l);
    }
  });
}
function Um(r) {
  if (!r.includes("%")) return { text: r, from: (Z) => Z };
  let l = [],
    m = "",
    F = 0;
  for (let Z of r.matchAll(/(?:%(?!00)[0-9A-Fa-f]{2})+/g)) {
    for (let fe = F; fe < Z.index; fe++) l.push(fe);
    m += r.slice(F, Z.index);
    let Q, ee;
    try {
      ((Q = decodeURIComponent(Z[0])),
        (ee = Array.from(Q, (fe) => {
          let be = fe.codePointAt(0);
          return be < 128 ? 1 : be < 2048 ? 2 : be < 65536 ? 3 : 4;
        })));
    } catch {
      ((Q = yo(Z[0])), (ee = Array.from(Q, () => 1)));
    }
    let te = Z.index,
      ge = 0;
    for (let fe of ee) {
      let be = Q.codePointAt(ge) > 65535 ? 2 : 1;
      for (let me = 0; me < be; me++) l.push(te);
      ((ge += be), (te += 3 * fe));
    }
    ((m += Q), (F = Z.index + Z[0].length));
  }
  for (let Z = F; Z <= r.length; Z++) l.push(Z);
  return { text: m + r.slice(F), from: (Z) => l[Z] };
}
function wc(r) {
  let l = r.indexOf(":"),
    m = r.slice(l + 1);
  if (l === -1 || !/^[ \t\n\v\f\r]*[+-]?\d+$/.test(m)) return r;
  let F = Number.parseInt(m.trim(), 10);
  return F >= 0 && F < 65536 ? r.slice(0, l) : r;
}
var Hm = /\s/g,
  Bm = /[\n\r\u2028\u2029]/g,
  Wm = /(?:@|%40)(?:\[|%5B)/gi,
  Km = /^(?:\[|%5B)/i,
  jm = /\]|%5D/gi,
  Gm = /(?:^|[^A-Za-z0-9+.-])(?:https?|wss?|ftps?)$/i,
  Lc = /(?:^|[^A-Za-z0-9+.-])(?:ssh|git|git\+ssh|ssh\+git)$/i,
  $m = /[,;|&]/g,
  Vm = /(?:^|[^A-Za-z0-9+.-])[A-Za-z][A-Za-z0-9+.-]{0,31}$/,
  zm = /["'`|,;&<>()[\]\\@/?#]|%40|%5B/i,
  qm = /["'`]/,
  Jm = /[;|&\n]/g,
  Dc = /\[REDACTED|\*\*\*:\*\*\*/g,
  Mc = `@|%40|${Dc.source}`,
  Ym = 64,
  Xm = 2048,
  Zm = /[\s"'`]/g;
function Fc(r) {
  let l = [],
    m = ft(r, Zm),
    F = 0;
  for (let Z = r.indexOf("://"); Z !== -1; ) {
    let Q = Z + 3;
    if (Z >= F && Lc.test(r.slice(Math.max(0, Z - 8), Z))) {
      F = Math.min(m(Q), Q + Xm);
      for (let [ee, te] of Tc(r.slice(Q, F))) l.push([Q + ee, Q + te]);
    }
    Z = r.indexOf("://", Q);
  }
  return l;
}
function Qm(r) {
  let l = [],
    m = [];
  if (!r.includes("://")) return { spans: l, hostParts: m };
  let F = ft(r, Hm),
    Z = ft(r, /\//g),
    Q = il(r, Wm),
    ee = ft(r, jm),
    te = ft(r, /\//g),
    ge = ft(r, Jm),
    fe = ft(r, /[/?#]/g),
    be = ft(r, $m),
    me = ft(r, /@/g),
    qe = ft(r, /%40/gi),
    Je = ft(r, Dc),
    ke = ft(r, /[:%]/g),
    Qe = ft(r, /["'`,;|&<>{}()]/g),
    nt = Ic(r, !1),
    ct = Ic(r, !0);
  for (let Le = r.indexOf("://"); Le !== -1; ) {
    let De = Le + 3,
      ut = r.indexOf("://", De),
      gt = F(De),
      Ut = me(De),
      pt;
    if (Gm.test(r.slice(Math.max(0, Le - 8), Le))) {
      let dt = Math.min(fe(De), gt),
        et = Math.min(be(De), dt);
      if (
        ((pt =
          Ut < dt
            ? Math.max(nt(De, dt), ct(Ut, dt))
            : Math.max(nt(De, Math.min(Z(De), gt)), ct(De, et))),
        pt <= De)
      ) {
        let qt = Math.min(dt, ge(De));
        m.push({ start: De, fieldEnd: Math.min(et, qt), lastEncodedAt: ct(De, qt) });
      }
    } else {
      let dt = Math.min(Z(De), gt),
        et = Math.min(gt, ut === -1 ? r.length : ut),
        qt = Lc.test(r.slice(Math.max(0, Le - 8), Le)),
        Lt = qt ? Q(De) : null,
        Wn = qt ? Km.exec(r.slice(De, De + 3)) : null,
        Co = [
          [Wn !== null ? De + Wn[0].length : -1, et],
          [Lt !== null && Lt.index < et ? Lt.index + Lt[0].length : -1, gt],
        ];
      for (let [li, xt] of Co) {
        let Qt = li === -1 ? gt : ee(li);
        if (Qt < xt) dt = Math.max(dt, Math.min(te(Qt), gt));
      }
      pt = Math.max(nt(De, dt), ct(De, dt));
    }
    if (pt > De)
      l.push({
        start: De,
        end: pt,
        separatorEnd: pt + (r[pt] === "@" ? 1 : 3),
        loginEnd: Ut <= pt ? Ut : Math.min(qe(De), pt),
      });
    else {
      let dt = Je(De);
      if (dt > De && dt < Math.min(gt, Z(De), Qe(De)) && ke(De) < dt)
        l.push({ start: De, end: dt, separatorEnd: dt, loginEnd: dt });
    }
    Le = ut;
  }
  return { spans: l, hostParts: m };
}
function Nc(r, l) {
  let { spans: m, hostParts: F } = Qm(r);
  if (m.length === 0 && F.length === 0) return [];
  let Z = l(),
    Q = ft(r, /[\s"'>}|,;&`)\]]/g),
    ee = ft(r, /\s/g),
    te = [],
    ge = [];
  for (let ke of m)
    (te.push({ start: ke.start, end: ke.end, loginEnd: ke.loginEnd }), ge.push({ ...ke, userinfo: ke }));
  let fe = Ys(r, Z);
  for (let ke of F) {
    let Qe = fe(ke.start)[0];
    if (Qe && Qe.keyStart < ke.fieldEnd && r.slice(ke.start, Qe.keyStart).includes("%")) {
      let nt = ke.lastEncodedAt > Qe.keyStart ? ke.lastEncodedAt : Qe.valueStart;
      (te.push({ start: ke.start, end: nt, loginEnd: nt }),
        ge.push(
          nt > Qe.valueStart
            ? {
                start: ke.start,
                end: nt,
                userinfo: { start: ke.start, end: nt, separatorEnd: nt + 3, loginEnd: nt },
              }
            : { start: ke.start, end: nt },
        ));
    }
  }
  if (ge.length === 0) return [];
  te.sort((ke, Qe) => ke.start - Qe.start);
  let be = Ys(r, Z),
    me = 0;
  for (let ke = 0, Qe = be(ke); Qe[0] !== void 0; ) {
    let nt,
      ct = null;
    for (let De of Qe)
      if (((ct = De.valueEnd()), ct !== null)) {
        nt = De;
        break;
      }
    if (nt === void 0 || ct === null) {
      ((ke = Qe[0].keyStart + 1), (Qe = be(ke)));
      continue;
    }
    while (me < te.length && J(te, me).start <= nt.keyStart) me++;
    let Le = te[me];
    if (Le !== void 0 && Le.start < ct) {
      let De = r[nt.valueStart] ?? "",
        gt =
          (De === '"' || De === "'") && ct - 1 > nt.valueStart && r[ct - 1] === De
            ? Math.max(ct, Le.end)
            : ee(Math.max(ct, Le.end, Q(Le.loginEnd + 1)));
      ge.push({ start: nt.valueStart, end: gt });
    }
    ((ke = ct), (Qe = be(ke)));
  }
  let qe = {
      nextKey: Ys(r, Z),
      plainKeys: Ys(r, Z),
      nextLineEnd: ft(r, Bm),
      span: 0,
      lineEnd: -1,
      resumeAt: 0,
      overflowEnd: nS(r, () => qe.lineEnd),
    },
    Je = [];
  for (let ke of oS(ge)) {
    let Qe = Je.at(-1);
    Je.push(
      Qe !== void 0 && ke.start < Qe.end
        ? Pc(r, { start: Cc(Je).start, end: Math.max(Qe.end, ke.end) }, qe)
        : Pc(r, ke, qe),
    );
  }
  return Je.map((ke) => (ke.userinfo ? ke : rS(r, ke)));
}
var Oc = new WeakMap();
function eS(r) {
  let l = Oc.get(r);
  if (!l)
    ((l = {
      word: new RegExp(r.word, "gi"),
      notTail: new RegExp(`(?!${r.tail})[^]`, "gi"),
      separator: new RegExp(r.separator, "iy"),
      value: new RegExp(r.value, "iy"),
    }),
      Oc.set(r, l));
  return l;
}
function Ys(r, l) {
  let m = l.map((F) => {
    let { word: Z, notTail: Q, separator: ee, value: te } = eS(F),
      ge = il(r, Z),
      fe = ft(r, Q),
      be = -1,
      me = -1,
      qe = -1,
      Je = null,
      ke = (Le) => {
        if (Le !== qe) ((qe = Le), (te.lastIndex = Le), (Je = te.test(r) ? te.lastIndex : null));
        return Je;
      },
      Qe = (Le) => {
        if (Le !== be) ((be = Le), (ee.lastIndex = Le), (me = ee.test(r) ? ee.lastIndex : -1));
        return me;
      },
      nt = -1,
      ct = null;
    return (Le) => {
      if (nt !== -1 && Le >= nt && (ct === null || Le <= ct.keyStart)) return ct;
      ((nt = Le), (ct = null));
      for (let De = ge(Le); De !== null; ) {
        let ut = De.index + De[0].length,
          gt = Qe(F.tail ? fe(ut) : ut);
        if (gt !== -1) {
          ct = { keyStart: De.index, valueStart: gt, valueEnd: () => ke(gt) };
          break;
        }
        De = ge(De.index + 1);
      }
      return ct;
    };
  });
  return (F) => {
    let Z = [];
    for (let Q of m) {
      let ee = Q(F);
      if (ee && (!Z[0] || ee.keyStart <= Z[0].keyStart))
        Z = Z[0] && ee.keyStart === Z[0].keyStart ? [...Z, ee] : [ee];
    }
    return Z;
  };
}
function Pc(r, l, m) {
  if (l.userinfo && tS(r, l.userinfo, m)) return l;
  let F = l.end;
  m.resumeAt = Math.max(m.resumeAt, l.start);
  for (let Z = m.nextKey(m.resumeAt); Z[0] !== void 0 && Z[0].keyStart < F; ) {
    let Q = Z[0].keyStart;
    if (Q > m.lineEnd) {
      let fe = m.nextLineEnd(Q);
      ((m.span = Ym * (fe - m.lineEnd)), (m.lineEnd = fe));
    }
    let ee = null,
      te = Z[0];
    for (let fe of Z)
      if (((ee = fe.valueEnd()), ee !== null)) {
        te = fe;
        break;
      }
    let ge = ee ?? te.valueStart;
    if (((m.span -= ge - Q), m.span < 0))
      return { start: l.start, end: Math.max(F, m.overflowEnd(l.start)) };
    ((F = Math.max(F, ge)), (m.resumeAt = te.valueStart), (Z = m.nextKey(m.resumeAt)));
  }
  return F === l.end ? l : { start: l.start, end: F };
}
function tS(r, l, m) {
  if (
    r[l.end] !== "@" ||
    zm.test(r.slice(l.start, l.end)) ||
    !Vm.test(r.slice(Math.max(0, l.start - 36), l.start - 3))
  )
    return !1;
  for (
    let F = m.plainKeys(l.start);
    F[0] !== void 0 && F[0].keyStart < l.end;
    F = m.plainKeys(F[0].keyStart + 1)
  )
    if (F.some((Z) => Z.valueStart === l.end)) return !1;
  return !0;
}
function nS(r, l) {
  let m = ft(r, /["'`]/g),
    F = -1,
    Z = r.length;
  return (Q) => {
    if (l() !== F) ((F = l()), (Z = m(Q) < F ? r.length : F));
    return Z;
  };
}
function rS(r, l) {
  let m = r[l.end - 1];
  if (m === void 0 || !qm.test(m)) return l;
  return (r.slice(l.start, l.end).split(m).length - 1) % 2 === 1
    ? { start: l.start, end: l.end - 1 }
    : l;
}
function oS(r) {
  r.sort((m, F) => m.start - F.start || F.end - m.end);
  let l = [];
  for (let m of r) {
    let F = l.at(-1);
    if (F === void 0 || m.start >= F.end) l.push(m);
    else l[l.length - 1] = { start: F.start, end: Math.max(F.end, m.end) };
  }
  return l;
}
function ft(r, l) {
  let m = il(r, l);
  return (F) => m(F)?.index ?? r.length;
}
function il(r, l) {
  let m = -1,
    F = null;
  return (Z) => {
    if (m === -1 || Z < m || (F !== null && Z > F.index)) ((l.lastIndex = Z), (F = l.exec(r)), (m = Z));
    return F;
  };
}
function Ic(r, l) {
  let m = l ? "%40" : "@",
    F = new Int32Array(16),
    Z = 0,
    Q = 0;
  return (ee, te) => {
    let ge = Math.min(te, r.length) - m.length;
    while (Q <= ge) {
      let qe = r.indexOf(m, Q);
      if (qe === -1) {
        Q = r.length;
        break;
      }
      if (Z === F.length) {
        let Je = new Int32Array(Z * 2);
        (Je.set(F), (F = Je));
      }
      ((F[Z++] = qe), (Q = qe + 1));
    }
    let fe = 0,
      be = Z;
    while (fe < be) {
      let qe = (fe + be) >>> 1;
      if (F[qe] <= ge) fe = qe + 1;
      else be = qe;
    }
    let me = fe === 0 ? -1 : F[fe - 1];
    return me >= ee ? me : -1;
  };
}
class al {
  heads = new Uint32Array(1024);
  rows = Array(1024);
  takesEveryText = !1;
  constructor(r, l) {
    for (let [m, F] of [
      [r, !1],
      [l, !0],
    ])
      for (let Z of m) {
        let Q = sS(Z);
        this.takesEveryText ||= Q === null;
        for (let ee of Q ?? []) {
          let te = ((ee.charCodeAt(0) & 31) << 5) | (ee.charCodeAt(1) & 31);
          ((this.heads[te] |= ee.length === 2 ? 4294967295 : 1 << (ee.charCodeAt(2) & 31)),
            (this.rows[te] ??= []).push({ text: F ? ee.toLowerCase() : ee, isAnyCase: F }));
        }
      }
  }
  test(r) {
    if (this.takesEveryText) return !0;
    let { heads: l } = this,
      { length: m } = r,
      F = 0;
    for (let Z = 0; Z < m; Z++) {
      let Q = r.charCodeAt(Z);
      if (Q > 127 || (((l[F] >>> (Q & 31)) & 1) !== 0 && this.standsAt(F, r, Z - 2))) return !0;
      F = ((F << 5) | (Q & 31)) & 1023;
    }
    return l[F] === 4294967295 && this.standsAt(F, r, m - 2);
  }
  standsAt(r, l, m) {
    for (let F of this.rows[r]) {
      let Z = F.text.length - 1;
      while (Z >= 0) {
        let Q = l.charCodeAt(m + Z);
        if ((F.isAnyCase && Q >= 65 && Q <= 90 ? Q + 32 : Q) !== F.text.charCodeAt(Z)) break;
        Z--;
      }
      if (Z < 0) return !0;
    }
    return !1;
  }
}
function sS(r) {
  let l = { source: r, at: 0 },
    m = Uc(l);
  return m !== null && l.at === r.length && m.every((F) => F.length >= 2) ? m : null;
}
function Uc(r) {
  let l = [],
    m = [""];
  for (;;) {
    let F = r.source[r.at];
    if (F === void 0 || F === ")" || F === "|") {
      if ((l.push(...m), F !== "|")) return l;
      (r.at++, (m = [""]));
      continue;
    }
    let Z = iS(r);
    if (Z === null) return null;
    if (r.source[r.at] === "?") (r.at++, Z.push(""));
    m = m.flatMap((Q) => Z.map((ee) => Q + ee));
  }
}
function iS(r) {
  let { source: l } = r;
  if (l.startsWith("(?:", r.at)) {
    r.at += 3;
    let Z = Uc(r);
    return l[r.at++] === ")" ? Z : null;
  }
  if (l[r.at] === "[") {
    let Z = l.indexOf("]", r.at),
      Q = [];
    for (let ee = r.at + 1; ee < Z; ee++) {
      let te = l.charCodeAt(ee);
      if (l[ee + 1] === "-" && ee + 2 < Z) ee += 2;
      for (let ge = te; ge <= l.charCodeAt(ee); ge++) Q.push(String.fromCharCode(ge));
      if ("\\^[".includes(String.fromCharCode(te)) || "\\^[".includes(l[ee]) || l.charCodeAt(ee) > 127)
        return null;
    }
    return ((r.at = Z + 1), Q.length > 0 ? Q : null);
  }
  let m = r.at;
  while (m < l.length && !"\\^$.*+?()[]{}|".includes(l.charAt(m)) && l.charCodeAt(m) <= 127) m++;
  if (l[m] === "?" && m - r.at > 1) m--;
  if (m > r.at) {
    let Z = l.slice(r.at, m);
    return ((r.at = m), [Z]);
  }
  let F = l[r.at + 1] ?? "";
  if (l[r.at] !== "\\" || !"\\^$.*+?()[]{}|/-".includes(F)) return null;
  return ((r.at += 2), F === "" ? null : [F]);
}
function Hc(r) {
  let l = r.keys().next();
  if (!l.done) r.delete(l.value);
}
var ei = String.raw`api[_-]?key|secret|token|password|passwd|credential|bearer|authorization|auth[_-]?header|memory[_-]?request[_-]?mac|cookie|session[_-]?(?:id|key)|connection[_-]?string|(?:private|ssh|encryption|signing|access|deploy|master|license)[_-]?key|client[_-]?secret`,
  cl = "Bearer|Basic",
  Bc = { operations: 192, code: 16605 },
  aS = [176, 192],
  lS = 2097152,
  Qc = {
    run: rl,
    members: qs,
    room: { operations: 2187, code: 425553 },
    roomForEscapedKeys: { operations: 3280, code: 638329 },
  },
  dS = {
    run: "",
    members: "",
    room: { operations: 648, code: 24907 },
    roomForEscapedKeys: { operations: 972, code: 37360 },
  },
  uS = new RegExp(`[\\x00-\\x7f\\s\\u0085]${kc.source}`);
class Nt {
  build;
  roomOf;
  withoutInvisibles;
  withInvisibles;
  static thisRun;
  constructor(r, l = (m) => m.room) {
    this.build = r;
    this.roomOf = l;
  }
  for(r) {
    return uS.test(r)
      ? (this.withInvisibles ??= this.make(Qc))
      : (this.withoutInvisibles ??= this.make(dS));
  }
  make(r) {
    let l = this.roomOf(r);
    if (l === void 0 || typeof Bun > "u" || !("transfer" in ArrayBuffer.prototype) || Ni())
      return this.build(r);
    if (Nt.thisRun?.refusal !== void 0) throw Nt.thisRun.refusal;
    let m = this.build(r),
      F = [],
      Z;
    try {
      for (let [Q, ee, te] of [
        ...aS.map((ge) => [Bc.operations, l.operations, ge]),
        [Bc.code, l.code, 1],
      ])
        for (let ge = Q; ; ge = Math.floor(ge * 1.5))
          if ((F.push(new ArrayBuffer(Math.min(ge, ee) * te)), ge >= ee)) break;
      if (Nt.thisRun === void 0) F.push(new ArrayBuffer(lS));
    } catch (Q) {
      Z = Q;
    }
    for (let Q of F) Q.transfer(0);
    if (Nt.thisRun === void 0)
      queueMicrotask(() => {
        Nt.thisRun = void 0;
      });
    if (((Nt.thisRun = { refusal: Z }), Z !== void 0)) throw Z;
    return m;
  }
}
function ep({ members: r }) {
  return `[\\s\\u0085${r}]`;
}
var Wc = "[^\\s\\u0085,;&}\\])]+",
  Kc = "(?![\\w\\[({$/+=~!@%^?\\\\-])",
  ti = "\\n\\r\\x0b\\x0c\\u0085\\u2028\\u2029",
  un = "[\\s\\u0085]",
  jR = new RegExp(ep(Qc)),
  GR = new RegExp(`(?:[=:]|["']|\\b(?:${Hr("bearer|basic")}))$`, "i"),
  cS = `\\\\+(?:"[^"${ti}]*(?<!\\\\)(?=\\\\+")|'[^'${ti}]*(?<!\\\\)(?=\\\\+'))`,
  jc = `[^\\s\\u0085,;&})"'\\\\]+`,
  pl = "AWS|GOOGLE|GCP|GCLOUD|AZURE",
  Mt = "[\\w=-]",
  Zt = `${Mt}{20,}(?:\\.[0-9a-z]{9})?`,
  pS = "[\\w.-]{0,256}(?![\\w.-])",
  Gc = `${un}*(?!${un})`;
function vo(r) {
  let { run: l, members: m } = r,
    F = Hr(ei, l),
    Z = ep(r),
    Q = `(?:${Hr(cl, l)})${m && `[${m}]*`}[\\s\\u0085]+`,
    ee = `"[^"${ti}]*"|'[^'${ti}]*'|"[^"]*"${Kc}|'[^']*'${Kc}|[^\\s-]{0,4}\\[REDACTED\\]['"\`]?|${Q}(?:\\[REDACTED\\]|${Wc})|${Wc}`,
    te = `(?:${F})${pS}`,
    ge = `\\b(?:${Hr(pl, l)})${l}_\\w+`,
    fe = `[^\\s\\u0085,;&}\\])"']{0,64}?(?:${te}|${ge})`;
  return {
    sensitiveKeyWord: F,
    authScheme: Q,
    sensitiveAssign: `${te}(?:${l}["'])?${Z}*[=:]${Gc}(${ee})`,
    cloudEnvVar: `${ge}${Z}*[=:]${un}*(${ee})`,
    sensitiveAssignEscaped: `${te}${l}\\\\+["']${Z}*[=:]${Gc}(${cS}|${Q}${jc}|${jc}|\\\\+["'][^\\s\\u0085,;&})"'\\\\]*)`,
    nextKey: `(?:${Q})?(?:[{[(]{0,8}(?:"${fe}"|'${fe}')|${fe})${Z}*[=:]`,
    nextKeyOrEscaped: `(?:${Q})?(?:[{[(]{0,8}(?:"${fe}"|'${fe}'|\\\\+"${fe}\\\\+"|\\\\+'${fe}\\\\+')|${fe})${Z}*[=:]`,
    urlKeyRules: [
      { word: `(?:${F})`, tail: "[\\w.-]", separator: `["']?${un}*[=:]${un}*`, value: ee },
      { word: `\\b(?:${pl})_\\w`, tail: "\\w", separator: `${un}*[=:]${un}*`, value: ee },
      { word: `\\b(?:${cl})`, tail: "", separator: `${un}+`, value: "[A-Za-z0-9+/=._~-]{20,}" },
    ],
  };
}
var tp = /\\["']/,
  np = "\\][^\\s\"'>}|,;&`)\\]]*",
  xo = "[A-Za-z0-9_-]",
  gl = `${xo}{10}${xo}*`,
  $c = `\\.${gl}\\.${gl}`,
  ml = `(?<!${xo})(?=${xo}+${$c})(?:${xo}*?-)??(eyJ${gl}${$c})`,
  rp = `(?:${pl})_`,
  bo = "\\[REDACTED\\]",
  ni = [
    {
      id: "url-userinfo",
      needs: "@",
      needsUrl: !0,
      source: `:\\/\\/((["'])[^/@\\s]*\\2(?=@)|(?:[^/@\\s"'|,;&\`]+(?=@))|[^/@\\s"'|,;&\`]*["'|,;&\`][^/@\\s]*@)@?`,
      confidence: "low",
    },
    {
      id: "gcp-service-account",
      needs: "\\.iam\\.gserviceaccount\\.com",
      source: "\\b([a-z0-9-]{1,64}@[a-z0-9-]+\\.iam\\.gserviceaccount\\.com)\\b",
      flags: "i",
      confidence: "low",
    },
    { id: "loose-anthropic-key", needs: "sk-", source: "\\b(sk-ant-?[\\w-]{10,})", confidence: "low" },
    {
      id: "http-auth-scheme",
      needs: cl,
      source: (r) => `\\b${r.authScheme}([A-Za-z0-9+/=._~-]{20,})`,
      flags: "i",
      confidence: "low",
    },
    { id: "loose-jwt", needs: "eyJ", prefilter: /eyJ/, source: ml, confidence: "low" },
    {
      id: "sensitive-assign",
      needs: ei,
      source: (r) => r.sensitiveAssign,
      flags: "i",
      confidence: "low",
    },
    { id: "cloud-env-var", needs: rp, source: (r) => r.cloudEnvVar, flags: "i", confidence: "low" },
    {
      id: "url-userinfo-tail",
      needs: bo,
      source:
        ":\\/\\/(\\[REDACTED\\](?!@|%40[^\\s\"'>}|,;&`)\\]@/]*(?:[\\s\"'>}|,;&`)\\]/]|$))[^\\s\"'>}|,;&`)\\]]*?(?=[\\s\"'>}|,;&`)\\]]|:\\/\\/|$))",
      confidence: "low",
    },
    {
      id: "url-userinfo-later-at",
      needs: bo,
      source: ":\\/\\/(\\[REDACTED\\]@(?:[^\\s:/?#\"'>}|,;&`)\\]]|:(?!\\/\\/)){0,256})(?=@|%40)",
      confidence: "low",
    },
    {
      id: "url-userinfo-encoded",
      needs: `%40|${bo}`,
      needsUrl: !0,
      source:
        ":\\/\\/((?:\\[REDACTED\\]@)?(?:(?:[^/?#@\\s\"',;&<>|)\\]{}`[]*[\"'`<>{}[\\]][^/?#@\\s,;&|{}\"'`<>[\\]()]*(?=%40))|[^/?#@\\s\"',;&<>|)\\]}`[]+(?=%40)|(?=[^/?#@\\s\"',;&<>|)\\]}`[]*?(?:%|:[^/?#@\\s\"',;&<>|)\\]}`[]))[^/?#@\\s\"',;&<>|)\\]}`[]+(?=\\[REDACTED\\])))",
      confidence: "low",
    },
    { id: "masked-value-rest", needs: bo, source: `\\[REDACTED\\](${np})`, confidence: "low" },
    {
      id: "anthropic-signed-key-rest",
      needs: bo,
      redactOnly: !0,
      prefilter: /\[REDACTED\]\.eyJ/,
      source: "\\[REDACTED\\]\\.(eyJ[\\w-]+\\.[\\w-]+)",
      confidence: "low",
    },
    {
      id: "sensitive-assign-escaped",
      needs: ei,
      redactOnly: !0,
      prefilter: tp,
      source: (r) => r.sensitiveAssignEscaped,
      flags: "i",
      confidence: "low",
    },
    {
      id: "github-jwt-token-or-cut",
      needs: "gh[opusr]_",
      redactOnly: !0,
      source: el,
      confidence: "low",
    },
    { id: "github-jwt-token", needs: "gh[opusr]_", source: cc, confidence: "high" },
    {
      id: "aws-access-token",
      needs: "A3T|AKIA|ASIA|ABIA|ACCA",
      source: "\\b((?:A3T[A-Z0-9]|AKIA|ASIA|ABIA|ACCA)[A-Z2-7]{16})\\b",
      confidence: "high",
    },
    { id: "gcp-api-key", needs: "AIza", source: "\\b(AIza[\\w-]{35})(?![\\w-])", confidence: "high" },
    {
      id: "google-oauth-client-secret",
      needs: "GOCSPX-",
      source: "\\bGOCSPX-[\\w-]{28}(?![\\w-])",
      confidence: "high",
    },
    {
      id: "azure-ad-client-secret",
      needs: "Q~",
      source: `(?:^|[\\\\'"\\x60\\s>=:(,)])([a-zA-Z0-9_~.]{3}\\dQ~[a-zA-Z0-9_~.-]{31,34})(?:$|[\\\\'"\\x60\\s<),])`,
      confidence: "high",
    },
    {
      id: "digitalocean-pat",
      needs: "dop_v1_",
      source: `\\b(dop_v1_[a-f0-9]{64})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "digitalocean-access-token",
      needs: "doo_v1_",
      source: `\\b(doo_v1_[a-f0-9]{64})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "anthropic-api-key",
      needs: "sk-",
      source: `\\b(sk[-]ant[-]api03-[a-zA-Z0-9_\\-]{93}AA)(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "anthropic-admin-api-key",
      needs: "sk-",
      source: `\\b(sk-ant-admin01-[a-zA-Z0-9_\\-]{93}AA)(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "anthropic-oauth-token",
      needs: "sk-",
      source: `\\b(sk-ant-(?:oat|ort)\\d{2}-[\\w-]{20,})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      run: "[\\w-]",
      confidence: "high",
    },
    {
      id: "anthropic-key",
      needs: "sk-",
      source: "\\b(sk-ant-[\\w-]{97}AA)(?![\\w-])",
      confidence: "high",
    },
    {
      id: "openai-api-key",
      needs: "sk-",
      source: "sk-[A-Za-z0-9_-]{8,200}T3BlbkFJ[A-Za-z0-9_-]{8,200}",
      confidence: "high",
    },
    {
      id: "openai-legacy-api-key",
      needs: "sk-",
      source: "\\bsk-[a-zA-Z0-9]{48}(?![a-zA-Z0-9])",
      confidence: "high",
    },
    {
      id: "huggingface-access-token",
      needs: "hf_",
      source: `\\b(hf_[a-zA-Z]{34})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "supabase-secret-key",
      needs: "sb_secret_",
      source: "\\bsb_secret_[A-Za-z0-9_-]{20,}",
      confidence: "high",
    },
    { id: "supabase-access-token", needs: "sbp_", source: "\\bsbp_[a-z0-9]{40,}", confidence: "high" },
    { id: "github-pat", needs: "ghp_", source: "ghp_[0-9a-zA-Z]{36}", confidence: "high" },
    {
      id: "github-fine-grained-pat",
      needs: "github_pat_",
      source: "github_pat_\\w{82}",
      confidence: "high",
    },
    {
      id: "github-app-token",
      needs: "ghu_|ghs_",
      source: "(?:ghu|ghs)_[0-9a-zA-Z]{36}",
      confidence: "high",
    },
    { id: "github-oauth", needs: "gho_", source: "gho_[0-9a-zA-Z]{36}", confidence: "high" },
    { id: "github-refresh-token", needs: "ghr_", source: "ghr_[0-9a-zA-Z]{36}", confidence: "high" },
    { id: "gitlab-pat", needs: "glpat-", source: `glpat-${Zt}`, displayRun: Mt, confidence: "high" },
    {
      id: "gitlab-deploy-token",
      needs: "gldt-",
      source: `gldt-${Zt}`,
      displayRun: Mt,
      confidence: "high",
    },
    {
      id: "gitlab-runner-authentication-token",
      needs: "glrt-",
      source: `glrt-${Zt}`,
      displayRun: Mt,
      confidence: "high",
    },
    {
      id: "gitlab-oauth-app-secret",
      needs: "gloas-",
      source: `gloas-${Zt}`,
      displayRun: Mt,
      confidence: "high",
    },
    {
      id: "gitlab-pipeline-trigger-token",
      needs: "glptt-",
      source: `glptt-${Zt}`,
      displayRun: Mt,
      confidence: "high",
    },
    {
      id: "gitlab-kubernetes-agent-token",
      needs: "glagent-",
      source: `glagent-${Zt}`,
      displayRun: Mt,
      confidence: "high",
    },
    {
      id: "gitlab-incoming-mail-token",
      needs: "glimt-",
      source: `glimt-${Zt}`,
      displayRun: Mt,
      confidence: "high",
    },
    {
      id: "gitlab-scim-oauth-token",
      needs: "glsoat-",
      source: `glsoat-${Zt}`,
      displayRun: Mt,
      confidence: "high",
    },
    {
      id: "gitlab-ci-build-token",
      needs: "glcbt-",
      source: `glcbt-${Zt}`,
      displayRun: Mt,
      confidence: "high",
    },
    {
      id: "gitlab-feed-token",
      needs: "glft-",
      source: `glft-${Zt}`,
      displayRun: Mt,
      confidence: "high",
    },
    {
      id: "gitlab-feature-flag-client-token",
      needs: "glffct-",
      source: `glffct-${Zt}`,
      displayRun: Mt,
      confidence: "high",
    },
    {
      id: "slack-bot-token",
      needs: "xox",
      source: "xoxb-[0-9]{10,13}-[0-9]{10,13}[a-zA-Z0-9-]*",
      confidence: "high",
    },
    {
      id: "slack-user-token",
      needs: "xox",
      source: "xox[a-z](?:-[0-9]{10,13}){3}-[a-zA-Z0-9-]{28,34}",
      confidence: "high",
    },
    {
      id: "slack-rotation-token",
      needs: "xox",
      source: "xoxe(?:\\.xox[a-z])?-[0-9]-[A-Za-z0-9-]{28,}",
      confidence: "high",
    },
    {
      id: "slack-app-token",
      needs: "xapp-",
      source: "xapp-\\d-[A-Z0-9]+-\\d+-[a-z0-9]+",
      flags: "i",
      confidence: "high",
    },
    {
      id: "slack-workflow-token",
      needs: "xwfp-",
      source: "\\bxwfp-[a-zA-Z0-9-]{20,}",
      confidence: "high",
    },
    {
      id: "slack-webhook-url",
      needs: "hooks\\.slack\\.com/",
      source: "(?:https?://)?hooks\\.slack\\.com/(?:services|workflows|triggers)/[A-Za-z0-9+/_-]{40,}",
      flags: "i",
      confidence: "high",
    },
    { id: "twilio-api-key", needs: "SK[0-9a-fA-F]", source: "SK[0-9a-fA-F]{32}", confidence: "high" },
    {
      id: "sendgrid-api-token",
      needs: "SG\\.",
      source: `\\b(SG\\.[a-zA-Z0-9=_\\-.]{66})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "npm-access-token",
      needs: "npm_",
      source: `\\b(npm_[a-zA-Z0-9]{36})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "pypi-upload-token",
      needs: "pypi-AgEIcHlwaS5vcmc",
      source: "pypi-AgEIcHlwaS5vcmc[\\w-]{50,1000}",
      confidence: "high",
    },
    {
      id: "databricks-api-token",
      needs: "dapi[a-f0-9]",
      source: `\\b(dapi[a-f0-9]{32}(?:-\\d)?)(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "hashicorp-tf-api-token",
      needs: "\\.atlasv1\\.",
      source: "[a-zA-Z0-9]{14}\\.atlasv1\\.[a-zA-Z0-9\\-_=]{60,70}",
      confidence: "high",
    },
    {
      id: "pulumi-api-token",
      needs: "pul-",
      source: `\\b(pul-[a-f0-9]{40})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "postman-api-token",
      needs: "PMAK-",
      source: `\\b(PMAK-[a-fA-F0-9]{24}-[a-fA-F0-9]{34})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "grafana-api-key",
      needs: "eyJ",
      source: `\\b(eyJrIjoi[A-Za-z0-9+/]{70,400}={0,3})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "grafana-cloud-api-token",
      needs: "glc_",
      source: `\\b(glc_[A-Za-z0-9+/]{32,400}={0,3})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "grafana-service-account-token",
      needs: "glsa_",
      source: `\\b(glsa_[A-Za-z0-9]{32}_[A-Fa-f0-9]{8})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "sentry-user-token",
      needs: "sntryu_",
      source: `\\b(sntryu_[a-f0-9]{64})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    {
      id: "sentry-org-token",
      needs: "sntrys_",
      source:
        "\\bsntrys_eyJpYXQiO[a-zA-Z0-9+/]{10,200}(?:LCJyZWdpb25fdXJs|InJlZ2lvbl91cmwi|cmVnaW9uX3VybCI6)[a-zA-Z0-9+/]{10,200}={0,2}_[a-zA-Z0-9+/]{43}",
      confidence: "high",
    },
    {
      id: "stripe-access-token",
      needs: "(?:sk|rk)_(?:test|live|prod)_",
      source: `\\b((?:sk|rk)_(?:test|live|prod)_[a-zA-Z0-9]{10,99})(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
      confidence: "high",
    },
    { id: "shopify-access-token", needs: "shpat_", source: "shpat_[a-fA-F0-9]{32}", confidence: "high" },
    {
      id: "shopify-shared-secret",
      needs: "shpss_",
      source: "shpss_[a-fA-F0-9]{32}",
      confidence: "high",
    },
    {
      id: "anthropic-legacy-api-key",
      needs: "sk-",
      source: "(?<![\\w-])sk-(?![a-z\\d]+-[a-z\\d-]+(?![\\w-]))[\\w-]{86}(?![\\w-])",
      confidence: "high",
    },
  ],
  gS = 64,
  Xs = "-----",
  Zs = "BEGIN";
function fl(r, l, m) {
  let F = m
      ? /(?:-----BEGIN[ A-Z0-9_-]{0,100}?|\[REDACTED(?:-[A-Z]{1,20})?\](?:-{1,4}BEGIN)?([ A-Z0-9_-]{0,100}?))PRIVATE KEY(?: BLOCK)?-----/gi
      : /-----BEGIN[ A-Z0-9_-]{0,100}?PRIVATE KEY(?: BLOCK)?-----/gi,
    Z = m
      ? /(?:-----END[ A-Z0-9_-]{0,100}?|\[REDACTED(?:-[A-Z]{1,20})?\](?:-{1,4}END)?([ A-Z0-9_-]{0,100}?))PRIVATE KEY(?: BLOCK)?-----/gi
      : /-----END[ A-Z0-9_-]{0,100}?PRIVATE KEY(?: BLOCK)?-----/gi;
  F.lastIndex = l;
  let Q = ll(F, r);
  if (!Q) return null;
  Z.lastIndex = Q.index + Q[0].length + gS;
  let ee = ll(Z, r);
  if (!ee) return null;
  while (ee[0].startsWith("[")) {
    let te = ll(Z, r);
    if (!te) break;
    ee = te;
  }
  return { start: Q.index, end: ee.index + ee[0].length };
}
function ll(r, l) {
  let m = r.exec(l);
  while (m?.[1] !== void 0 && /^-|--/.test(m[1])) ((r.lastIndex = m.index + 1), (m = r.exec(l)));
  return m;
}
function fS(r) {
  return fl(r, 0, !0) !== null;
}
function hS(r) {
  let l = op(r);
  if (l.length === 0) return r;
  let m = "",
    F = 0;
  for (let Z of l) ((m += r.slice(F, Z.start) + "[REDACTED]"), (F = Z.end));
  return m + r.slice(F);
}
function mS(r) {
  let l = [];
  if (!/\[REDACTED/i.test(r)) return l;
  for (let { start: m, end: F } of sp(r, 0, !0)) {
    let Z = m;
    for (let Q of r
      .slice(m, F)
      .matchAll(/-----(?:BEGIN|END)[ A-Z0-9_-]{0,100}?PRIVATE KEY(?: BLOCK)?-----/gi))
      (l.push({ start: Z, end: m + Q.index }), (Z = m + Q.index + Q[0].length));
    l.push({ start: Z, end: F });
  }
  return l.filter((m) => m.end - m.start >= 10);
}
function op(r) {
  let l = Xs.length,
    m = r.indexOf(Xs);
  while (m !== -1) {
    while (r.charCodeAt(m + l) === 45) m++;
    let F = 0;
    while (F < Zs.length && (r.charCodeAt(m + l + F) | 32) === (Zs.charCodeAt(F) | 32)) F++;
    if (F === Zs.length) break;
    m = r.indexOf(Xs, m + l);
  }
  return m === -1 ? [] : sp(r, m, !1);
}
function sp(r, l, m) {
  let F = [];
  for (let Z = fl(r, l, m); Z; Z = fl(r, Z.end, m)) F.push(Z);
  return F;
}
function Vc(r) {
  return Js(
    xc(r),
    op(r).map(({ start: l, end: m }) => [l, m, "[REDACTED]"]),
  );
}
var hl = `(?:[\\x60'"\\s;]|\\\\[nr]|$)`,
  dl = "(?=[^a-zA-Z0-9_\\-+=]|$)",
  zc = "(?<![a-zA-Z0-9_\\-])";
function SS() {
  return ni.map(({ id: r, confidence: l, source: m, flags: F = "", displayRun: Z }) => {
    let Q = { id: r, confidence: l },
      ee = F.replace("g", "") + "g";
    if (l !== "high" || typeof m !== "string") return { ...Q, regexFor: Eo(m, ee) };
    let te = ip(m);
    if (Z === void 0) return { ...Q, regexFor: Eo(zc + te + dl, ee) };
    return {
      ...Q,
      prefilter: new RegExp(te, F.replace("g", "")),
      regexFor: Eo(`(?<!${Z})(?=${Z}+${dl})${Z}*?${zc}(${te})${dl}`, ee),
    };
  });
}
function ko(r) {
  return ni.map((l) => {
    let m = (l.flags ?? "").replace("g", ""),
      F = {
        id: l.id,
        confidence: l.confidence,
        ...(l.redactOnly === !0 && { redactOnly: l.redactOnly }),
        ...(l.prefilter !== void 0 && { prefilter: l.prefilter }),
      };
    if (l.run === void 0 || typeof l.source !== "string")
      return { ...F, regexFor: Eo(l.source, r ? m + "g" : (l.flags ?? "")) };
    return {
      ...F,
      prefilter: new RegExp(ip(l.source), m),
      regexFor: Eo(
        `(?:(?<!${l.run})|(?<=\\\\[nr]))(?=${l.run}+${hl})${l.run}*?${l.source}`,
        r ? m + "g" : m,
      ),
    };
  });
}
function Eo(r, l) {
  if (typeof r === "string") {
    let F;
    return () => (F ??= new RegExp(r, l));
  }
  let m = new Nt(
    (F) => new RegExp(r(vo(F)), l),
    () => {
      return;
    },
  );
  return (F) => m.for(F);
}
function ip(r) {
  return r.endsWith(hl) ? r.slice(0, -hl.length) : r;
}
function Qs(r, l) {
  if (typeof l !== "string") return "[REDACTED]";
  let m = l.length >= 2 && (l[0] === '"' || l[0] === "'") && l.at(-1) === l[0] ? l[0] : "",
    F = r.lastIndexOf(l);
  return `${r.slice(0, F)}${m}[REDACTED]${m}${r.slice(F + l.length)}`;
}
function _S(r) {
  let l = r[1];
  if (typeof l !== "string") return { keep: 0, insert: "[REDACTED]" };
  let m = l.length >= 2 && (l[0] === '"' || l[0] === "'") && l.at(-1) === l[0] ? 1 : 0,
    F = r[0].lastIndexOf(l);
  return { keep: F + m, insert: "[REDACTED]", keepEnd: r[0].length - F - l.length + m };
}
function qc(r, l) {
  let m = kS(r, l),
    F = Nc(r, () => l.urlKeyRules.for(r)).map(({ start: ee, end: te }) => {
      let ge = /^(["'])[^]*\1$/.test(r.slice(ee, te)) ? 1 : 0;
      return [ee + ge, te - ge];
    }),
    Z = Fc(r),
    Q = mS(r).map(({ start: ee, end: te }) => [ee, te]);
  return Z.length === 0 && m.length === 0 && Q.length === 0 ? F : vS([...F, ...Z, ...m, ...Q]);
}
var yS = new RegExp(np, "y"),
  bS = 512;
function kS(r, { emptyKeys: l, escapedEmptyKeys: m }) {
  let F = Jc(r, l.for(r));
  return tp.test(r) ? [...F, ...Jc(r, m.for(r))] : F;
}
function Jc(r, { assign: l, nextKey: m, valueWithWhitespace: F, skipsStrays: Z }) {
  let Q = [],
    ee,
    te = 0,
    ge = yS;
  l.lastIndex = 0;
  for (let fe = l.exec(r); fe !== null; fe = l.exec(r)) {
    let be = fe[1] ?? fe[2] ?? fe[3],
      me = fe.index + fe[0].length,
      qe = me - be.length;
    m.lastIndex = qe;
    let Je = be.length <= bS && m.test(r) ? m.lastIndex : void 0;
    if (Je !== void 0 && Je < me) {
      if (((F.lastIndex = Je), !F.test(r))) Je = void 0;
    }
    if (Z && ee !== void 0 && fe.index >= ee && fe.index < te && Je === void 0) {
      ((ee = void 0), (l.lastIndex = te));
      continue;
    }
    if (ee !== void 0 && fe.index < ee) {
      let ke = /^(["'])[^]*\1$/.test(be),
        Qe = ke && te <= qe ? 1 : 0;
      ((ge.lastIndex = me), Q.push([qe + Qe, !ke && ge.test(r) ? ge.lastIndex : me - Qe]));
    }
    if (((te = me), (ee = Je), ee !== void 0)) l.lastIndex = qe;
  }
  return Q;
}
function vS(r) {
  let l = r.filter(([F, Z]) => Z > F).sort((F, Z) => F[0] - Z[0]),
    m = [];
  for (let [F, Z] of l) {
    let Q = m.at(-1);
    if (Q !== void 0 && F <= Q[1]) Q[1] = Math.max(Q[1], Z);
    else m.push([F, Z]);
  }
  return m;
}
function Yc(r, l) {
  let { text: m, origin: F } = r,
    Z = [],
    Q = 0;
  for (let ee = 0; ee < m.length; ) {
    let te = F[ee];
    while (Q < l.length && l[Q][1] <= te) Q++;
    let ge = l[Q];
    if (te < 0 || ge === void 0 || te < ge[0]) {
      ee++;
      continue;
    }
    let fe = ee;
    while (fe > 0 && F[fe - 1] < 0) fe--;
    while (ee < m.length && (F[ee] < 0 || (F[ee] >= ge[0] && F[ee] < ge[1]))) ee++;
    let be = Z.at(-1);
    if (be !== void 0 && be[1] >= fe) be[1] = ee;
    else Z.push([fe, ee, "[REDACTED]"]);
  }
  return Js(r, Z);
}
var xS = 512,
  ES = 512,
  CS = [
    { needs: Mc, needsUrl: !0 },
    { needs: `${Xs}${Zs}|\\[REDACTED`, flags: "i" },
    { needs: ei, flags: "i" },
    { needs: rp, flags: "i" },
  ],
  RS = 1e4;
function Xc(r) {
  let l = new Set(),
    m = new Set(),
    F = new Set();
  for (let { needs: Z, needsUrl: Q, flags: ee } of r)
    if (Q === !0) F.add(Z);
    else if (ee?.includes("i") === !0) m.add(Z);
    else l.add(Z);
  return { anywhere: new al(l, m), inUrl: F.size > 0 ? new RegExp([...F].join("|"), "i") : null };
}
function Zc(r, l) {
  return (
    typeof l !== "string" ||
    l.length > RS ||
    r.anywhere.test(l) ||
    (l.includes("://") && r.inUrl?.test(l) === !0)
  );
}
class ap {
  testRules = null;
  redactRules = null;
  displayRules = null;
  keyScans = {
    urlKeyRules: new Nt((r) => vo(r).urlKeyRules),
    emptyKeys: new Nt((r) => {
      let l = vo(r);
      return {
        assign: new RegExp(`${l.sensitiveAssign}|${l.cloudEnvVar}`, "gi"),
        nextKey: new RegExp(l.nextKey, "iy"),
        valueWithWhitespace: new RegExp(`["']|${l.authScheme}`, "iy"),
        skipsStrays: !1,
      };
    }),
    escapedEmptyKeys: new Nt(
      (r) => {
        let l = vo(r);
        return {
          assign: new RegExp(`${l.sensitiveAssign}|${l.cloudEnvVar}|${l.sensitiveAssignEscaped}`, "gi"),
          nextKey: new RegExp(l.nextKeyOrEscaped, "iy"),
          valueWithWhitespace: new RegExp(`\\\\*["']|${l.authScheme}`, "iy"),
          skipsStrays: !0,
        };
      },
      (r) => r.roomForEscapedKeys,
    ),
  };
  sensitiveKeyWord = new Nt(
    (r) => new RegExp(vo(r).sensitiveKeyWord, "i"),
    () => {
      return;
    },
  );
  needs = null;
  tokenNeeds = null;
  resultCache = new Map();
  mayHoldSecret(r) {
    return ((this.needs ??= Xc([...ni, ...CS])), Zc(this.needs, r));
  }
  mayHoldToken(r) {
    return ((this.tokenNeeds ??= Xc(ni.filter((l) => l.confidence === "high"))), Zc(this.tokenNeeds, r));
  }
  scan(r) {
    this.testRules ??= ko(!1);
    let l = [];
    for (let m of this.testRules)
      if (m.confidence === "high" && m.prefilter?.test(r) !== !1 && m.regexFor(r).test(r))
        l.push({
          ruleId: m.id,
          label: m.id
            .split("-")
            .map((F) => NS[F] ?? zt(F))
            .join(" "),
        });
    if (fS(r)) l.push({ ruleId: "private-key", label: "Private Key" });
    return l;
  }
  redactContext(r, l = !1) {
    this.redactRules ??= ko(!0);
    let m = hS(r);
    for (let F of this.redactRules)
      if (F.confidence === "low" && ul(F, l, m)) m = m.replace(F.regexFor(m), Qs);
    return m;
  }
  redactTokens(r) {
    this.redactRules ??= ko(!0);
    let l = r;
    for (let m of this.redactRules)
      if (m.confidence === "high" && m.prefilter?.test(l) !== !1) l = l.replace(m.regexFor(l), Qs);
    return l;
  }
  trackedByRules(r, l = !1) {
    return this.trackedTokens(this.trackedContext(r, l));
  }
  trackedContext(r, l = !1) {
    return this.trackedRules(Vc(r), "low", l);
  }
  trackedKeyBlocksAndTokens(r) {
    return this.trackedTokens(Vc(r));
  }
  redactOnlyRules(r) {
    this.redactRules ??= ko(!0);
    let l = r;
    for (let m of this.redactRules)
      if (m.redactOnly === !0 && ul(m, !0, l)) l = l.replace(m.regexFor(l), Qs);
    return l;
  }
  trackedTokens(r) {
    return this.trackedRules(r, "high");
  }
  trackedRules(r, l, m = !1) {
    this.redactRules ??= ko(!0);
    let F = r;
    for (let Z of this.redactRules)
      if (Z.confidence === l && ul(Z, m, F.text)) {
        let Q = Z.regexFor(F.text);
        ((Q.lastIndex = 0), (F = Ec(F, Q, _S)));
      }
    return F;
  }
  redactWithUrlRanges(r) {
    let l = qc(r, this.keyScans);
    if (l.length > 0) return Yc(this.trackedByRules(r, !0), l).text;
    let m = this.redactContext(r, !0);
    return this.mayHoldToken(m) ? this.redactTokens(m) : m;
  }
  redactTracked(r) {
    return Yc(this.trackedByRules(r, !0), qc(r, this.keyScans));
  }
  redact(r) {
    if (!this.mayHoldSecret(r)) return r;
    let l = r.length <= xS;
    if (l) {
      let F = this.resultCache.get(r);
      if (F !== void 0) return F;
    }
    let m = this.redactWithUrlRanges(r);
    if (l) {
      if (this.resultCache.size >= ES) Hc(this.resultCache);
      this.resultCache.set(r, m);
    }
    return m;
  }
  redactForDisplay(r) {
    this.displayRules ??= SS();
    let l = r;
    for (let m of this.displayRules) {
      if (m.confidence !== "high" || m.prefilter?.test(l) === !1) continue;
      l = l.replace(m.regexFor(l), MS);
    }
    return l;
  }
}
var wS = new ap();
var AS = "[hidden for privacy]",
  TS = o({ reporter: void 0 }, (r) => {
    r.reporter = void 0;
  });
function OS(r) {
  try {
    TS.reporter?.(r);
  } catch {}
}
function PS(r) {
  try {
    return wS.redact(r);
  } catch (l) {
    OS(l);
    return;
  }
}
function lp(r) {
  return PS(r) ?? AS;
}
var si = String.raw`(?![\t-\r\u0085\u2028\u2029])[${ce}\uFFFC\u{1D159}\u{13441}\u{13442}\u{16910}]`,
  $R = new RegExp(si, "u"),
  VR = new RegExp(`(?:${si})+`, "gu"),
  ri = String.raw`(?:\x1b\[|\x9b)[=?]?`,
  IS = String.raw`${ri}(?:\d*[A-Za-z~]|(?:\d|[;:](?=[;:\d]))*[mHA-Dhl~])`,
  zR = new RegExp(ri, "u"),
  qR = [IS, String.raw`${ri}\d*`, ri].map((r) => new RegExp(`(?:${r}|${si})+`, "gu")),
  JR = new RegExp(String.raw`:\/\/\[REDACTED\](?=(?:${si}|\uFFFD)*[.-])`, "gu");
var YR = new RegExp(ml),
  XR = new RegExp(ml, "g");
var LS = /[$\x60|;&<>()\s]/,
  DS = /[/.@:~*?\\]/;
function MS(r, l) {
  let m = typeof l === "string" ? l : r;
  if (LS.test(m) || DS.test(m)) return r;
  return Qs(r, l);
}
var ZR = new RegExp(el);
var oi = "(^|[^a-z0-9+.-]|%[0-9a-f]{2})",
  FS = "https?|wss?|ftps?",
  dp = "ssh\\+git|git\\+ssh|ssh|git",
  QR = new RegExp(
    `[a-z](?:[a-z0-9+.-]{1,31}:\\/+|:\\/\\/)|(?:https?|ftps?):(?!\\/)|${oi}(?:wss?|file):(?!\\/)|${oi}(?:${dp}):(?!\\/)(?=[^@/?#\\s]*?(?::|%3a))`,
    "i",
  );
var ew = new RegExp(`${oi}(?:${FS}):(?!\\/\\/)|${oi}(?:${dp}):(?!\\/\\/)`, "gi");
function ul(r, l, m) {
  return (l || r.redactOnly !== !0) && (r.prefilter === void 0 || r.prefilter.test(m));
}
var NS = {
  aws: "AWS",
  gcp: "GCP",
  api: "API",
  pat: "PAT",
  ad: "AD",
  tf: "TF",
  oauth: "OAuth",
  npm: "NPM",
  pypi: "PyPI",
  jwt: "JWT",
  ci: "CI",
  scim: "SCIM",
  github: "GitHub",
  gitlab: "GitLab",
  openai: "OpenAI",
  digitalocean: "DigitalOcean",
  huggingface: "HuggingFace",
  hashicorp: "HashiCorp",
  sendgrid: "SendGrid",
};
L();
var bl = { verbose: 0, debug: 1, info: 2, warn: 3, error: 4 },
  pp = new RegExp(`(?!\\t)[${ce}]`, "gu"),
  $S = 10485760,
  gp = 1048576,
  VS = 1e4,
  zS = 262144,
  qS = 5000,
  fp = 100,
  JS = Mn((r) => r());
function YS(r) {
  return Object.hasOwn(bl, r);
}
function hp(r) {
  let l = Ed(r);
  return Cd(l) ? null : kl(l);
}
function mp() {}
var XS = { arm: "v5", target: null };
function ZS(r, l) {
  r.stuck = r.appendSince === l ? "yes" : "no";
}
var QS = { sessionId: "", fromBackend: !1 };
function Sp(r, l, m, F) {
  let Z = cn(l, "debug"),
    Q = cn(Z, `${r.sessionId}.txt`),
    ee;
  if (m === null) ee = Q;
  else if (F !== null && m === F) ee = cn(F, `${r.sessionId}.txt`);
  else ee = m;
  let te = !r.fromBackend && ee === Q ? "v5" : "raw";
  return {
    target: ee,
    arm: te,
    configHome: l,
    rotate: te === "raw" && !(Zn(ee) === Z && ee.endsWith(".txt")),
    pointLatest: te === "raw" && ee !== Q,
  };
}
function _l(r) {
  return cr.userNamed(_p(r) ? r : kl(r));
}
function br() {
  return process.platform !== "win32" && vu();
}
function e_(r) {
  return r.code === "Failed" && r.telemetryCode === "ENOENT";
}
function t_(r, l = Su) {
  return l ? r : void 0;
}
async function yl(r, l, m, F) {
  let Z = { namespace: "log", sessionId: l, channel: "debug" },
    Q = await Ha.run(!0, () => r.append(Z, [{ data: m }], { markLatest: F, singleName: br() }));
  if (Q.ok) return "landed";
  return F && Q.error.code === "InvalidArgument" && Q.error.argument === "opts.markLatest"
    ? "refused"
    : "dropped";
}
class yp {
  deps;
  minLevel;
  filter;
  toStderr;
  filePath;
  runtimeDebugEnabled = !1;
  hasFormattedOutput = !1;
  stderrNames = [];
  debugFromLaunch;
  storageV5;
  writer = null;
  redirect = null;
  unflushedChunks = [];
  backlog = {
    chain: Promise.resolve(),
    length: 0,
    appendSince: 0,
    stuck: "no",
    droppedCount: 0,
    droppedTotal: 0,
  };
  appendOldest = this.appendOldestChunks.bind(this);
  backendLinesLogged = 0;
  exiting = !1;
  exitHandlerRegistered = !1;
  successor = null;
  writtenBytes = -1;
  rotating = !1;
  resolvedLogPath = null;
  overrideDirectory = null;
  rotationTarget = null;
  latestMarked = !1;
  latestRefused = !1;
  relativeLogsDirs = new Map();
  plainFiles = new ja((r, l) => {
    this.deps.writeToStderr(`Debug log not written to ${r.replace(pp, sl)}: ${l}
`);
  });
  constructor(r) {
    this.deps = r;
    if (((this.storageV5 = t_(r.storageV5)), r.launchIdentity !== void 0)) {
      ((this.minLevel = r.launchIdentity.minLevel),
        (this.filter = r.launchIdentity.filter),
        (this.toStderr = r.launchIdentity.toStderr),
        (this.filePath = r.launchIdentity.filePath),
        (this.debugFromLaunch = r.launchIdentity.debugFromLaunch));
      return;
    }
    let l = Array.isArray(r.argv) ? r.argv : [],
      m = bu(),
      F;
    if (m !== void 0) F = m(l);
    else {
      let te = l.indexOf("--");
      F = te === -1 ? l : l.slice(0, te);
    }
    let Z = r.env.CLAUDE_CODE_DEBUG_LOG_LEVEL?.toLowerCase().trim();
    this.minLevel = Z && YS(Z) ? Z : "debug";
    let Q = F.find((te) => te.startsWith("--debug="));
    ((this.filter = Q ? Fu(Q.substring(8)) : null),
      (this.toStderr = F.includes("--debug-to-stderr") || F.includes("-d2e")));
    let ee = null;
    for (let [te, ge] of F.entries()) {
      if (ge.startsWith("--debug-file=")) {
        ee = hp(ge.substring(13));
        break;
      }
      if (ge === "--debug-file" && te + 1 < F.length) {
        ee = hp(F[te + 1]);
        break;
      }
    }
    ((this.filePath = ee),
      (this.debugFromLaunch =
        u(r.env.DEBUG) ||
        u(r.env.DEBUG_SDK) ||
        F.includes("--debug") ||
        F.includes("-d") ||
        this.toStderr ||
        Q !== void 0 ||
        this.filePath !== null));
  }
  isDebugMode() {
    return this.runtimeDebugEnabled || this.debugFromLaunch;
  }
  writeOnlyInDebugMode() {
    this.deps.isAnt = !1;
  }
  mayWrite(r) {
    return this.takesLevel(r) && (this.deps.isAnt || this.isDebugMode());
  }
  drainsSyncAtExit() {
    return !(E() && this.storageV5 !== void 0 && this.deps.syncExitDrain === !1);
  }
  launchIdentity() {
    return {
      minLevel: this.minLevel,
      filter: this.filter,
      toStderr: this.toStderr,
      filePath: this.filePath,
      debugFromLaunch: this.debugFromLaunch,
      isAnt: this.deps.isAnt,
      isTestEnvironment: this.deps.isTestEnvironment,
    };
  }
  enableDebugLogging() {
    let r = this.isDebugMode() || this.deps.isAnt;
    return ((this.runtimeDebugEnabled = !0), r);
  }
  logPath() {
    return (
      this.filePath ??
      (this.overrideDirectory !== null && this.overrideDirectory === this.logsDir()
        ? cn(this.overrideDirectory, `${this.deps.sessionId()}.txt`)
        : null) ??
      this.resolvedLogPath ??
      this.logsDir() ??
      this.defaultLogPath()
    );
  }
  defaultLogPath(r = this.deps.sessionId()) {
    return cn(this.deps.configHomeDir(), "debug", `${r}.txt`);
  }
  learnedOverrideDirectory() {
    return this.overrideDirectory;
  }
  isArmed() {
    return this.storageV5 !== void 0;
  }
  takesLevel(r) {
    return bl[r] >= bl[this.minLevel];
  }
  log(r, { level: l } = { level: "debug" }) {
    if (!this.takesLevel(l)) return;
    let m = this.deps.limits?.();
    if (m === void 0) {
      this.emit(r, l);
      return;
    }
    m.emitWithin(r, (F) => this.emit(F, l));
  }
  nameInStderr(r, l) {
    let m = r.trim();
    if (this.toStderr && s_(m) && !this.stderrNames.some(([F]) => F === m)) {
      let F = i_(m),
        Z = F === void 0 ? l : `${l}: ${F} …`;
      this.stderrNames = [...this.stderrNames, [m, Z]].sort(([Q], [ee]) => ee.length - Q.length);
    }
  }
  emit(r, l) {
    if (!this.shouldLog(r)) return;
    let m = ci(r).trim();
    for (let [Q, ee] of this.stderrNames) m = m.replaceAll(Q, () => ee);
    ((m = lp(m)),
      (m = m.includes(`
`)
        ? vc(s(m))
        : m.replace(pp, sl)));
    let Z = `${new Date().toISOString()} [${l.toUpperCase()}] ${m}
`;
    if (this.toStderr) {
      this.deps.writeToStderr(Z);
      return;
    }
    this.write(Z);
  }
  write(r) {
    let l = this.getWriter(),
      m = QS;
    if (this.storageV5 !== void 0) {
      if (((m = { sessionId: this.deps.sessionId(), fromBackend: Ha.getStore() === !0 }), m.fromBackend))
        this.backendLinesLogged++;
    }
    if ((l.write({ origin: m, content: r }), this.exiting)) l.flush();
  }
  async flush() {
    let r = this.backendLinesLogged;
    if ((this.writer?.flush(), await this.drained(), this.storageV5 !== void 0 && this.successor))
      return this.successor.flush();
    for (let l = 0; this.backendLinesLogged !== r && l < 3; l++)
      ((r = this.backendLinesLogged), this.writer?.flush(), await this.drained());
    if (this.backlog.droppedCount > 0 && this.backlog.length === 0 && !this.successor)
      (this.write(""), this.writer?.flush(), await this.drained());
  }
  async drained() {
    if (this.isAppendStuck()) return;
    let r = this.backlog.chain.then(() => !0);
    do if (await xe(r, fp)) return;
    while (!this.isAppendStuck());
  }
  isAppendStuck() {
    let r = this.backlog,
      { appendSince: l } = r;
    if (r.stuck === "no" && l !== 0 && Date.now() - l >= qS)
      ((r.stuck = "suspected"), setTimeout(ZS, fp, r, l).unref());
    return r.stuck === "yes";
  }
  dispose(r) {
    this.redirect = r;
    try {
      this.writer?.dispose();
    } finally {
      ((this.redirect = null), (this.writer = null));
    }
  }
  succeed(r) {
    ((this.runtimeDebugEnabled = r.runtimeDebugEnabled),
      (this.hasFormattedOutput = r.hasFormattedOutput),
      (this.stderrNames = r.stderrNames),
      (this.unflushedChunks = r.unflushedChunks),
      (this.backlog = r.backlog),
      (this.plainFiles = r.plainFiles),
      (this.exitHandlerRegistered = r.exitHandlerRegistered),
      (r.successor = this),
      r.dispose((l) => {
        this.write(l);
      }));
  }
  handleExit() {
    if (this.successor) {
      this.successor.handleExit();
      return;
    }
    if (((this.exiting = !0), this.backlog.droppedCount > 0))
      try {
        this.write("");
      } catch {}
    (this.writer?.flush(), this.drainSync());
  }
  async maybeRotate(r, l, m = $S) {
    let F = E() && this.storageV5 !== void 0 ? this.storageV5.hostFiles : void 0;
    if (this.writtenBytes < 0)
      if (F) {
        let Z = await F.stat(_l(r));
        this.writtenBytes = Z.ok && Z.value.kind !== "absent" ? Z.value.size : 0;
      } else
        this.writtenBytes = await WS(r)
          .then((Z) => Z.size)
          .catch(() => 0);
    else this.writtenBytes += l;
    if (this.writtenBytes <= m || this.rotating) return;
    this.rotating = !0;
    try {
      let Z = r.endsWith(".txt") ? `${r.slice(0, -4)}.1.txt` : `${r}.1`;
      if (F) {
        let Q = _l(r),
          ee = _l(Z),
          te = await F.rename(Q, ee);
        if (!te.ok && !e_(te.error)) {
          if ((await F.delete(ee, { missingOk: !0 }), !(await F.rename(Q, ee)).ok))
            await F.delete(Q, { missingOk: !0 });
        }
      } else
        try {
          await cp(r, Z);
        } catch (Q) {
          if (!_(Q)) (await Sl(Z).catch(() => {}), await cp(r, Z).catch(() => Sl(r).catch(() => {})));
        }
      this.writtenBytes = 0;
    } finally {
      this.rotating = !1;
    }
  }
  shouldLog(r) {
    if (this.deps.isTestEnvironment && !this.toStderr && this.filePath === null) return !1;
    if (!this.deps.isAnt && !this.isDebugMode()) return !1;
    if (typeof process > "u" || typeof process.versions > "u" || typeof process.versions.node > "u")
      return !1;
    return Nu(r, this.filter);
  }
  resolveDirToFile(r) {
    return ((this.resolvedLogPath = cn(r, `${this.deps.sessionId()}.txt`)), this.resolvedLogPath);
  }
  userNamedPath() {
    let r = this.filePath ?? this.logsDir() ?? null;
    if (r !== null) this.plainFiles.nameByUser(r);
    return r;
  }
  logsDir() {
    let r = this.deps.env.CLAUDE_CODE_DEBUG_LOGS_DIR;
    if (!r || _p(r) || process.platform === "win32") return r;
    try {
      let l = this.relativeLogsDirs.get(r) ?? `${kl()}${GS}${r}`;
      return (this.relativeLogsDirs.set(r, l), l);
    } catch {
      return r;
    }
  }
  openToRead(r) {
    return (this.userNamedPath(), br() ? this.plainFiles.open(r, "read") : BS(r, "r"));
  }
  append(r, l) {
    return br() ? this.plainFiles.append(r, l) : US(r, l);
  }
  appendSync(r, l) {
    if (br()) this.plainFiles.appendSync(r, l);
    else a().appendFileSync(r, l);
  }
  async appendGroup(r, l, m, F) {
    if (this.storageV5 !== void 0 && r.arm === "v5") {
      await this.appendV5AndMark(this.storageV5, l, m);
      return;
    }
    if (r.target === null || !this.writesFiles()) return;
    if (F) await up(Zn(r.target), { recursive: !0 }).catch(() => {});
    let Z = r;
    try {
      await this.append(r.target, m);
    } catch (Q) {
      if (!kr(Q)) throw Q;
      if (this.storageV5 === void 0)
        ((Z = { ...r, target: this.resolveDirToFile(r.target) }), await this.append(Z.target, m));
      else {
        if (
          ((this.overrideDirectory = r.target),
          (Z = Sp(l, r.configHome, r.target, r.target)),
          Z.arm === "v5")
        ) {
          await this.appendV5AndMark(this.storageV5, l, m);
          return;
        }
        await up(Zn(Z.target), { recursive: !0 }).catch(() => {});
        try {
          await this.append(Z.target, m);
        } catch {
          return;
        }
      }
    }
    if (br() && (await this.plainFiles.isFolderMoved(Z.target))) return;
    if (Z.rotate) {
      if (Z.target !== this.rotationTarget) ((this.rotationTarget = Z.target), (this.writtenBytes = -1));
      await this.maybeRotate(Z.target, Buffer.byteLength(m)).catch(mp);
    }
    if (Z.pointLatest) this.markLatestSymlink();
  }
  async appendV5AndMark(r, l, m) {
    let F = E(),
      Z = F && !this.latestMarked && !this.latestRefused,
      Q = await yl(r, l.sessionId, m, Z);
    if (Q === "refused")
      ((this.latestRefused = !0),
        (Q = await yl(r, l.sessionId, m, !1)),
        this.log(
          "debug log: the storage backend refused markLatest; <debug folder>/latest is not pointed in this process",
          { level: "warn" },
        ));
    if (
      Q === "dropped" &&
      br() &&
      this.writesFiles() &&
      (await this.plainFiles.removePlanted(this.defaultLogPath(l.sessionId)))
    )
      Q = await yl(r, l.sessionId, m, Z && !this.latestRefused);
    if (Q !== "landed") return;
    if (Z && !this.latestRefused) this.latestMarked = !0;
    else if (!F) this.markLatestSymlink();
  }
  markLatestSymlink() {
    if (!this.latestMarked && this.writesFiles()) ((this.latestMarked = !0), this.updateLatestSymlink());
  }
  isSessionDiskless() {
    try {
      return this.deps.diskless?.() === !0;
    } catch {
      return !0;
    }
  }
  writesFiles() {
    if (this.isSessionDiskless()) return !1;
    try {
      return (
        this.deps.defaultFile?.() !== !1 ||
        this.filePath !== null ||
        this.deps.env.CLAUDE_CODE_DEBUG_LOGS_DIR !== void 0
      );
    } catch {
      return !1;
    }
  }
  async appendOldestChunks() {
    let r = this.backlog,
      l = this.unflushedChunks[0],
      m = l?.queued;
    if (m === void 0) return;
    let F = 0,
      Z = 0,
      Q = !1;
    for (let { content: ee, queued: te } of this.unflushedChunks) {
      if (
        te === void 0 ||
        te.owner !== m.owner ||
        te.decision.arm !== m.decision.arm ||
        te.decision.target !== m.decision.target ||
        te.origin.sessionId !== m.origin.sessionId ||
        te.origin.fromBackend !== m.origin.fromBackend ||
        (F > 0 && Z + ee.length > zS)
      )
        break;
      (F++, (Z += ee.length), (Q ||= te.needMkdir));
    }
    if (
      ((r.appendSince = Date.now()),
      await m.owner
        .appendGroup(
          m.decision,
          m.origin,
          this.unflushedChunks
            .slice(0, F)
            .map((ee) => ee.content)
            .join(""),
          Q,
        )
        .catch(mp),
      (r.appendSince = 0),
      (r.stuck = "no"),
      this.unflushedChunks[0] === l)
    )
      (this.unflushedChunks.splice(0, F), (r.length -= Z));
  }
  drainSync() {
    if (this.unflushedChunks.length === 0) return;
    if (
      ((this.backlog.length = 0),
      !this.drainsSyncAtExit() || !this.writesFiles() || this.isAppendStuck())
    ) {
      this.unflushedChunks.length = 0;
      return;
    }
    let r = [];
    for (let l of this.unflushedChunks.splice(0)) {
      if (l.target === null) continue;
      let m = r.at(-1);
      if (m !== void 0 && m.armed === l.armed && (!l.armed || m.target === l.target)) m.parts.push(l);
      else r.push({ target: l.target, armed: l.armed, parts: [l] });
    }
    for (let { target: l, armed: m, parts: F } of r) {
      let Z = m ? l : this.logPath(),
        Q = F.map((ee) => ee.content).join("");
      try {
        a().mkdirSync(Zn(Z));
      } catch {}
      try {
        this.appendSync(Z, Q);
      } catch (ee) {
        if (kr(ee))
          try {
            if (!m) this.appendSync(this.resolveDirToFile(Z), Q);
            else {
              let te = (be, me) => {
                  try {
                    this.appendSync(cn(Z, `${be}.txt`), me);
                  } catch {}
                },
                ge = F[0]?.sessionId,
                fe = "";
              for (let be of F) {
                if (be.sessionId !== ge) (te(ge, fe), (ge = be.sessionId), (fe = ""));
                fe += be.content;
              }
              te(ge, fe);
            }
          } catch {}
      }
    }
  }
  droppedLineTotal() {
    return this.backlog.droppedTotal;
  }
  takeDroppedNote() {
    let { droppedCount: r } = this.backlog;
    if (r === 0) return "";
    return (
      (this.backlog.droppedCount = 0),
      `${new Date().toISOString()} [WARN] debug messages not logged: ${r} since the line above, because writes to this log were over 10 s behind, with over 1 MiB waiting
`
    );
  }
  groupLines(r) {
    let l = r[0];
    if (l === void 0) return [];
    let m = this.userNamedPath(),
      F = this.isSessionDiskless();
    if (F && (this.storageV5 === void 0 || m !== null)) return [];
    if (this.storageV5 === void 0)
      return [
        {
          decision: { target: this.logPath(), arm: "raw", configHome: "", rotate: !0, pointLatest: !0 },
          origin: l.origin,
          lines: r,
        },
      ];
    let Z = [];
    for (let Q of r) {
      if (F && Q.origin.fromBackend) continue;
      let ee = Z.at(-1);
      if (
        ee !== void 0 &&
        ee.origin.sessionId === Q.origin.sessionId &&
        ee.origin.fromBackend === Q.origin.fromBackend
      )
        ee.lines.push(Q);
      else
        Z.push({
          decision: F ? XS : Sp(Q.origin, this.deps.configHomeDir(), m, this.overrideDirectory),
          origin: Q.origin,
          lines: [Q],
        });
    }
    return Z;
  }
  getWriter() {
    if (this.writer) return this.writer;
    let r = null,
      l = this.storageV5 !== void 0;
    if (
      ((this.writer = _u({
        writeBatch: (m) => {
          if (this.redirect) {
            this.redirect(m.map((Q) => Q.content).join(""));
            return;
          }
          if (this.exiting) {
            for (let Q of this.groupLines(m))
              this.unflushedChunks.push({
                target: Q.decision.target,
                sessionId: Q.origin.sessionId,
                armed: l,
                content: this.takeDroppedNote() + Q.lines.map((ee) => ee.content).join(""),
              });
            this.drainSync();
            return;
          }
          let F = this.writesFiles(),
            Z = this.backlog;
          this.isAppendStuck();
          for (let Q of this.groupLines(m)) {
            if (Q.decision.arm === "raw" && !F) continue;
            if (
              Z.droppedCount > 0
                ? Z.length >= gp / 2
                : Z.length >= gp && Date.now() - (this.unflushedChunks[0]?.queued?.at ?? 1 / 0) >= VS
            ) {
              ((Z.droppedCount += Q.lines.length), (Z.droppedTotal += Q.lines.length));
              continue;
            }
            let ee = this.takeDroppedNote() + Q.lines.map((fe) => fe.content).join("");
            if (ee === "") continue;
            let te = Q.decision.arm === "raw" ? Zn(Q.decision.target) : null,
              ge = te !== null && (Q.origin.fromBackend || r !== te);
            if (te !== null) r = te;
            (this.unflushedChunks.push({
              target: Q.decision.target,
              sessionId: Q.origin.sessionId,
              armed: l,
              content: ee,
              queued: {
                at: Date.now(),
                owner: this,
                decision: Q.decision,
                origin: Q.origin,
                needMkdir: ge,
              },
            }),
              (Z.length += ee.length),
              (Z.chain = JS(() => Z.chain.then(this.appendOldest))));
          }
        },
        sizeOf: (m) => m.content.length,
        flushIntervalMs: 1000,
        maxBufferSize: 100,
        immediateMode: this.isDebugMode(),
      })),
      this.deps.registerCleanup(async () => {
        (this.writer?.dispose(), await this.drained());
      }),
      !this.exitHandlerRegistered)
    )
      ((this.exitHandlerRegistered = !0), this.deps.onExit(this.handleExit.bind(this)));
    return this.writer;
  }
  async updateLatestSymlink() {
    try {
      let r = this.logPath();
      if (jS(r).toLowerCase() === "latest") return;
      let l = cn(Zn(r), "latest");
      if ((await HS(l).catch(() => null))?.isSymbolicLink()) await Sl(l).catch(() => {});
      await KS(r, l);
    } catch {}
  }
}
class bp {
  instance = void 0;
  init = {};
  defaultFile = !0;
  limits = void 0;
  setInstance(r) {
    this.instance = r;
  }
  setInit(r) {
    this.init = r;
  }
  disableDefaultFile() {
    this.defaultFile = !1;
  }
  setLimits(r) {
    this.limits = r;
  }
}
var n_ = new d(() => new bp());
function r_() {
  return ne(n_);
}
function o_(r, l) {
  return new yp({
    argv: process.argv,
    env: process.env,
    sessionId: () => mu(),
    configHomeDir: () => T(),
    onExit: (m) => {
      process.on("exit", m);
    },
    registerCleanup: (m) => {
      pr(m);
    },
    writeToStderr: (m) => {
      sc(m, { mayDrop: !0 });
    },
    isAnt: l?.isAnt ?? !1,
    isTestEnvironment: l?.isTestEnvironment ?? !1,
    launchIdentity: l,
    storageV5: r.init.storageV5 !== void 0 && r.init.configHome === de() ? r.init.storageV5 : void 0,
    syncExitDrain: r.init.syncExitDrain,
    diskless: () => S(),
    defaultFile: () => r.defaultFile,
    limits: () => r.limits,
  });
}
function kp() {
  let r = r_(),
    l = r.instance;
  if (l) return l;
  let m = o_(r);
  return (r.setInstance(m), m);
}
function Rs() {
  return kp().mayWrite("debug");
}
function s_(r) {
  return /\s|:\/\//.test(r);
}
function i_(r) {
  return /^[\w./-]+(?=\s)/.exec(r)?.[0];
}
function t(r, l = { level: "debug" }) {
  kp().log(r, l);
}
function vp(r) {
  let l = 0;
  for (let m = 0; m < r.length; m++) l = ((l << 5) - l + r.charCodeAt(m)) | 0;
  return l;
}
import { delimiter as vl } from "path";
var xl = [
  "GIT_EXEC_PATH",
  "DEVELOPER_DIR",
  "GIT_TEXTDOMAINDIR",
  "LD_PRELOAD",
  "LD_LIBRARY_PATH",
  "LD_AUDIT",
  "GCONV_PATH",
  "NLSPATH",
  "LOCPATH",
  "PSMODULEPATH",
  "DYLD_INSERT_LIBRARIES",
  "DYLD_LIBRARY_PATH",
  "DYLD_FRAMEWORK_PATH",
  "DYLD_FALLBACK_LIBRARY_PATH",
  "DYLD_FALLBACK_FRAMEWORK_PATH",
  "DYLD_VERSIONED_LIBRARY_PATH",
  "DYLD_VERSIONED_FRAMEWORK_PATH",
  "OPENSSL_CONF",
  "OPENSSL_CONF_INCLUDE",
  "OPENSSL_MODULES",
  "OPENSSL_ENGINES",
];
function El(r, l, m) {
  if (r === "GIT_EXEC_PATH") return l.includes(vl) ? [l, ...l.split(vl)] : [l];
  if (
    r === "DEVELOPER_DIR" ||
    r === "GIT_TEXTDOMAINDIR" ||
    r === "OPENSSL_CONF" ||
    r === "OPENSSL_CONF_INCLUDE" ||
    r === "OPENSSL_MODULES" ||
    r === "OPENSSL_ENGINES"
  )
    return [l];
  if (m) return l.split(vl);
  if (r === "LD_PRELOAD") return l.split(/[\s:]+/).filter((F) => F !== "");
  if (r === "LD_LIBRARY_PATH") return l.split(/[:;\n]/);
  return l.split(":");
}
var Cl = "/dev/null/none";
y();
N();
var Cp = "bot_protected_tengu_lucky_comet",
  a_ = /^(?:\$ORIGIN|\$\{ORIGIN\})(?:\/|$)/,
  l_ = xl.filter((r) => /^(?:LD|DYLD)_/.test(r));
function xp(r) {
  let l = {};
  if (process.platform === "win32") return l;
  for (let m of l_) {
    let F = r[m];
    if (!F) continue;
    let Z = m === "LD_PRELOAD" || m === "LD_AUDIT",
      Q = El(m, F, !1),
      ee = Q.filter(
        (te) =>
          te.startsWith("/") ||
          (m.startsWith("LD_") && a_.test(te)) ||
          (Z && te !== "" && !te.includes("/")),
      );
    if (ee.length < Q.length || (m === "LD_PRELOAD" && /[^\S ]/.test(F))) l[m] = ee.join(":") || void 0;
  }
  return Object.keys(l).length === 0 || w(Cp, !0) ? l : {};
}
function Ts(r) {
  if (process.platform !== "linux" || !r.LD_LIBRARY_PATH) return;
  let l = String(r.LD_LIBRARY_PATH)
    .replace(/^[:;\n]+|[:;\n]+$/g, "")
    .replace(/[:;\n]{2,}/g, (m) => (new Set(m).size > 1 ? ":" : m.charAt(0)));
  if (l !== r.LD_LIBRARY_PATH && w(Cp, !0)) r.LD_LIBRARY_PATH = l || Cl;
}
var d_ = "bot_protected_tengu_glimmering_meadow",
  Ep = o(new Set(), (r) => r.clear());
function ws(r) {
  if (Ep.size === 0 || !w(d_, !0)) return xp(r);
  let l = {};
  for (let [m, F = ""] of Object.entries(r)) {
    let Z = process.platform === "win32" ? m.toUpperCase() : m,
      Q = xl.some((te) => te === Z) ? El(Z, F, !1) : [],
      ee = Q.filter((te) => !Ep.has(te));
    if (ee.length < Q.length)
      l[m] =
        Z === "OPENSSL_CONF_INCLUDE"
          ? process.platform === "win32"
            ? "//./NUL/none"
            : Cl
          : Z === "GIT_EXEC_PATH"
            ? void 0
            : ee.join(":") || void 0;
  }
  return { ...l, ...xp({ ...r, ...l }) };
}
function H(r) {
  if (typeof r !== "object" || r === null) return !1;
  let l = Object.getPrototypeOf(r);
  return l === Object.prototype || l === null;
}
var wt = 2147483647;
var u_ = 1000;
function c_() {
  return { eventQueue: [], sink: null, droppedEventCount: 0 };
}
function p_(r, l) {
  if (r.eventQueue.length >= u_) (r.eventQueue.shift(), r.droppedEventCount++);
  r.eventQueue.push(l);
}
class Rp {
  state = c_();
}
var g_ = new d(() => new Rp());
function f_() {
  return ne(g_);
}
function X(r, l) {
  let m = f_().state;
  if (m.sink === null) {
    p_(m, { eventName: r, metadata: l, async: !1 });
    return;
  }
  m.sink.logEvent(r, l);
}
i();
Me();
function kt(r, l) {
  X("tengu_feature_ok", { ...l, feature_name: Ae(r) });
}
function ao(r, l, m) {
  X("tengu_feature_bad", { ...m, feature_name: Ae(r), error_code: pi(l) });
}
function xn(r, l, m) {
  X("tengu_feature_sad", { ...m, feature_name: Ae(r), error_code: pi(l) });
}
async function K(r, l, m) {
  try {
    let F = await l();
    return (kt(r), F);
  } catch (F) {
    throw (ao(r, m?.(F) ?? "error"), F);
  }
}
var lo = /^memver_[A-Za-z0-9_-]{1,120}$/;
function h_(r) {
  if (r.length !== 22) return;
  let l = BigInt(58),
    m = 0n;
  for (let F of r) {
    let Z = "123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz".indexOf(F);
    if (Z < 0) return;
    m = m * l + BigInt(Z);
  }
  return m;
}
function wp(r) {
  let l = r.lastIndexOf("_");
  if (l < 0) return;
  let m = r.slice(l + 1);
  if (!m.startsWith("01")) return;
  let F = h_(m.slice(2));
  if (F === void 0) return;
  let Z = F.toString(16).padStart(32, "0");
  if (Z.length !== 32) return;
  return `${Z.slice(0, 8)}-${Z.slice(8, 12)}-${Z.slice(12, 16)}-${Z.slice(16, 20)}-${Z.slice(20, 32)}`;
}
function Ap(r) {
  return wp(r) ?? r;
}
function In(r) {
  if (!e(r)) return;
  let { id: l, directory_id: m, transport: F, plugin_id_hash: Z } = r;
  switch (r.type) {
    case "anthropic":
      return q(l) ? { type: "anthropic", id: l } : void 0;
    case "claude_ai_connector":
      return q(l) && (m === null || q(m))
        ? { type: "claude_ai_connector", id: Ap(l), directory_id: m }
        : void 0;
    case "client_configured":
      return (F === "stdio" || F === "http" || F === "in_process") && (Z === void 0 || q(Z))
        ? { type: "client_configured", transport: F, ...(Z !== void 0 && { plugin_id_hash: Z }) }
        : void 0;
    default:
      return;
  }
}
var m_ = "third_party",
  S_ = "local",
  Er = "unknown";
function uo(r) {
  return (
    r === m_ || r === S_ || r === Er || (typeof r === "string" && /^[\w.-]{1,128}@[\w.-]{1,64}$/.test(r))
  );
}
function ks(r) {
  return (
    typeof r === "string" &&
    /^[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}$/.test(r) &&
    /[1-9a-f]/.test(r)
  );
}
var __ = 256;
function q(r) {
  return typeof r === "string" && r.length > 0 && r.length <= __ && !/[\x00-\x1f\x7f]/.test(r);
}
function vn(r) {
  let l = [];
  for (let m in r) if (Object.hasOwn(r, m)) l.push(m);
  return l;
}
function Ds(r) {
  return vn(r).flatMap((l) => {
    let m = r[l];
    return m === void 0 ? [] : [[l, m]];
  });
}
function Ve(r) {
  return r.startsWith("\uFEFF") ? r.slice(1) : r;
}
A();
h();
function Tp() {
  return "prod";
}
var co = ["", "-staging-oauth", "-local-oauth", "-custom-oauth"];
function po() {
  if (process.env.CLAUDE_CODE_CUSTOM_OAUTH_URL) return "-custom-oauth";
  switch (Tp()) {
    case "local":
      return "-local-oauth";
    case "staging":
      return "-staging-oauth";
    case "prod":
      return "";
  }
}
function xs() {
  return po() === "-staging-oauth";
}
var b_ = 31536000;
var oA = Math.round(b_ / 86400);
var Rl = {
  BASE_API_URL: "https://api.anthropic.com",
  CONSOLE_AUTHORIZE_URL: "https://platform.claude.com/oauth/authorize",
  CLAUDE_AI_AUTHORIZE_URL: "https://claude.com/cai/oauth/authorize",
  CLAUDE_AI_ORIGIN: "https://claude.ai",
  TOKEN_URL: "https://platform.claude.com/v1/oauth/token",
  API_KEY_URL: "https://api.anthropic.com/api/oauth/claude_cli/create_api_key",
  ROLES_URL: "https://api.anthropic.com/api/oauth/claude_cli/roles",
  CONSOLE_SUCCESS_URL:
    "https://platform.claude.com/buy_credits?returnUrl=/oauth/code/success%3Fapp%3Dclaude-code",
  CLAUDEAI_SUCCESS_URL: "https://platform.claude.com/oauth/code/success?app=claude-code",
  MANUAL_REDIRECT_URL: "https://platform.claude.com/oauth/code/callback",
  CLIENT_ID: "9d1c250a-e61b-44d9-88ed-5944d1962f5e",
  DESIGN_CLIENT_ID: "59637612-477b-4836-a601-b0589eda7704",
  CHATS_CLIENT_ID: "00000000-0000-4000-8000-00000000c4a9",
  OAUTH_FILE_SUFFIX: "",
  PLUGINS_SCOPE_REGISTERED: !0,
  PROJECTS_SCOPES_REGISTERED: !0,
  PRIVACY_CONSENTS_SCOPE_REGISTERED: !0,
  HYBRID_SETTINGS_SCOPE_REGISTERED: !0,
  MCP_PROXY_URL: "https://mcp-proxy.anthropic.com",
  MCP_PROXY_PATH: "/v1/mcp/{server_id}",
};
var k_ = void 0;
var v_ = ["https://claude.fedstart.com", ...[]];
function x_() {
  switch (Tp()) {
    case "local":
      return Rl;
    case "staging":
      return k_ ?? Rl;
    case "prod":
      return Rl;
  }
}
function Is() {
  let r = x_(),
    l = process.env.CLAUDE_CODE_CUSTOM_OAUTH_URL;
  if (l) {
    let F = l.replace(/\/$/, "");
    if (!v_.includes(F)) throw Error("CLAUDE_CODE_CUSTOM_OAUTH_URL is not an approved endpoint.");
    r = {
      ...r,
      BASE_API_URL: F,
      CONSOLE_AUTHORIZE_URL: `${F}/oauth/authorize`,
      CLAUDE_AI_AUTHORIZE_URL: `${F}/oauth/authorize`,
      CLAUDE_AI_ORIGIN: F,
      TOKEN_URL: `${F}/v1/oauth/token`,
      API_KEY_URL: `${F}/api/oauth/claude_cli/create_api_key`,
      ROLES_URL: `${F}/api/oauth/claude_cli/roles`,
      CONSOLE_SUCCESS_URL: `${F}/oauth/code/success?app=claude-code`,
      CLAUDEAI_SUCCESS_URL: `${F}/oauth/code/success?app=claude-code`,
      MANUAL_REDIRECT_URL: `${F}/oauth/code/callback`,
      OAUTH_FILE_SUFFIX: "-custom-oauth",
      PLUGINS_SCOPE_REGISTERED: !1,
      PROJECTS_SCOPES_REGISTERED: !1,
      PRIVACY_CONSENTS_SCOPE_REGISTERED: !1,
      HYBRID_SETTINGS_SCOPE_REGISTERED: !1,
      SCOPES_CLEARED_BY: ["CLAUDE_CODE_CUSTOM_OAUTH_URL"],
    };
  }
  let m = process.env.CLAUDE_CODE_OAUTH_CLIENT_ID;
  if (m)
    r = {
      ...r,
      CLIENT_ID: m,
      PLUGINS_SCOPE_REGISTERED: !1,
      PROJECTS_SCOPES_REGISTERED: !1,
      PRIVACY_CONSENTS_SCOPE_REGISTERED: !1,
      HYBRID_SETTINGS_SCOPE_REGISTERED: !1,
      SCOPES_CLEARED_BY: [...(r.SCOPES_CLEARED_BY ?? []), "CLAUDE_CODE_OAUTH_CLIENT_ID"],
    };
  return r;
}
var E_ = String.fromCharCode(0),
  C_ = /^\.[0-9a-f]{16}\.aside$/;
function R_(r) {
  if (r.charCodeAt(0) !== 46) return !1;
  return Ye(r).some((l) => C_.test(l));
}
function w_(r) {
  return typeof r === "string" && /^[. ]+$/.test(r);
}
function ye(r) {
  return !(
    typeof r !== "string" ||
    r.length === 0 ||
    w_(r) ||
    r.includes("/") ||
    r.includes("\\") ||
    r.includes(E_) ||
    R_(r)
  );
}
function fo(r) {
  return r.length > 0 && r.every(ye);
}
function Pn(r) {
  return Ye(r).some((l) => l.endsWith(".jsonl"));
}
function Ye(r) {
  let l = ii.get(r);
  if (l !== void 0) return l;
  let m = Object.freeze(A_(r));
  if (ii.size >= T_) ii.clear();
  return (ii.set(r, m), m);
}
function A_(r) {
  let l = r.toLowerCase(),
    m = l.indexOf(":");
  return m === -1 ? [wl(l)] : [wl(l), wl(l.slice(0, m))];
}
var ii = new Map(),
  T_ = 32768;
function wl(r) {
  let l = r.length;
  while (l > 0) {
    let m = r.charCodeAt(l - 1);
    if (m !== 46 && m !== 32) break;
    l -= 1;
  }
  return l === r.length ? r : r.slice(0, l);
}
function ai(r, l, m) {
  return m === void 0 ? r : { ...r, [l]: m };
}
function O_(r, l, m, F) {
  let Q = ai({ namespace: "transcript", projectKey: r, sessionId: l }, "agentId", m);
  return ai(Q, "agentRelPath", F);
}
function P_(r, l, m) {
  let Z = ai({ namespace: "log", sessionId: r, channel: l }, "agentId", m?.agentId);
  return ai(Z, "runId", m?.runId);
}
var z = {
  transcript: O_,
  journal: (r, l, m) => ({
    namespace: "transcript",
    projectKey: r,
    sessionId: l,
    agentRelPath: m,
    journal: !0,
  }),
  sessionJournal: (r, l, m) => ({
    namespace: "transcript",
    projectKey: r,
    sessionId: l,
    sessionJournal: m,
  }),
  history: () => ({ namespace: "history" }),
  log: P_,
  globalConfig: () => ({ namespace: "globalConfig" }),
  globalConfigCopy: (r, l) => ({ namespace: "globalConfig", kind: r, stamp: l }),
  userSettings: () => ({ namespace: "settings", layer: "user" }),
  projectSettings: (r) => ({ namespace: "settings", layer: "project", projectKey: r }),
  localSettings: (r) => ({ namespace: "settings", layer: "local", consentRootKey: r }),
  task: (r, l) => ({ namespace: "task", listId: r, taskId: l }),
  taskListMeta: (r) => ({ namespace: "task", listId: r, meta: !0 }),
  taskListHighWaterMark: (r) => ({ namespace: "task", listId: r, highWaterMark: !0 }),
  memory: (r, l) => ({ namespace: "memory", projectKey: r, relPath: l }),
  pluginRegistry: (r) => ({ namespace: "pluginRegistry", file: r }),
  marketplaceCache: (r, l) => ({ namespace: "marketplaceCache", marketplace: r, form: l }),
  marketplaceTree: (r, l) => ({ namespace: "marketplaceCache", marketplace: r, relPath: l }),
  pluginCache: (r, l, m, F) => ({
    namespace: "pluginCache",
    marketplace: r,
    plugin: l,
    version: m,
    relPath: F,
  }),
  cache: (r, l) => ({ namespace: "cache", store: r, id: l }),
  paste: (r) => ({ namespace: "paste", id: r }),
  state: (r) => ({ namespace: "state", id: r }),
  pluginAssetCache: (r) => ({ namespace: "pluginAssetCache", digest: r }),
  plan: (r) => ({ namespace: "plan", name: r }),
  daemon: (r) => ({ namespace: "daemon", relPath: r }),
  feedbackDraft: (r) => ({ namespace: "feedbackDraft", draftId: r }),
  agentMemory: (r, l) => ({ namespace: "agentMemory", layer: "user", agentType: r, relPath: l }),
  identity: () => ({ namespace: "identity" }),
  team: (r) => ({ namespace: "team", team: r }),
  sidecar: (r, l, m) => ({ namespace: "sidecar", projectKey: r, sessionId: l, relPath: m }),
  mailbox: (r, l) => ({ namespace: "mailbox", team: r, teammate: l }),
  scratch: (r, l) => ({ namespace: "scratch", sessionId: r, relPath: l }),
  userConfigDir: (r, l) => ({ namespace: "userConfigDir", dir: r, relPath: l }),
  fileHistory: (r, l) => ({ namespace: "fileHistory", sessionId: r, backupFileName: l }),
  job: (r, l) => ({ namespace: "job", jobId: r, relPath: l }),
  jobTimeline: (r) => ({ namespace: "jobTimeline", jobId: r }),
  recording: (r, l, m) => ({ namespace: "recording", projectKey: r, sessionId: l, stamp: m }),
  sessionLog: (r, l, m) => ({
    namespace: "sessionLog",
    projectKey: r,
    year: l.year,
    month: l.month,
    day: l.day,
    logName: m,
  }),
  jobPins: () => ({ namespace: "jobsRoot", file: "pins" }),
  jobDraft: (r) => ({ namespace: "jobsRoot", draftKey: r }),
  session: (r) => ({ namespace: "session", file: r }),
  bridgePointer: (r, l) => ({ namespace: "bridgePointer", projectKey: r, ...(l && { host: l }) }),
  sessionAliases: (r) => ({ namespace: "sessionAliases", projectKey: r }),
  dirSyncRecord: (r, l) => ({ namespace: "dirSyncRecord", projectKey: r, sessionId: l }),
};
y();
h();
import { delimiter as Op, dirname as dA, isAbsolute as I_, join as L_ } from "path";
var D_ = "/dev/fd/none";
var M_ = o(new Map(), (r) => r.clear()),
  pA = o(new Map(), (r) => r.clear()),
  gA = o(new Set(), (r) => r.clear());
function at(r, l) {
  let m = M_.get(r);
  if (m === void 0 && r === "security" && process.platform === "darwin") {
    let F = l ? l.PATH : or("PATH"),
      Z = go(F);
    if (Z !== F) m = Bun.which(r, { PATH: Z });
  }
  return m === null ? L_(D_, r) : (m ?? r);
}
function go(r = "") {
  return r.split(Op).filter(I_).join(Op) || "/usr/bin";
}
import { once as Pp } from "events";
import { createWriteStream as F_, existsSync as N_, lstatSync as U_ } from "fs";
import { dirname as H_, join as Ip } from "path";
h();
var B_ = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
function V(r) {
  if (typeof r !== "string") return null;
  return B_.test(r) ? r : null;
}
async function mo(r, l, m) {
  return K_(r, l, "w", m);
}
var W_ = 262144;
async function K_(r, l, m, F) {
  if (F !== void 0 && F.hoverRestOn && (m === "w" || l.length > 0)) return j_(F.source, l, m);
  let Z = F_(r, { mode: 384, flags: m });
  try {
    let Q = "";
    for (let ee of l)
      if (
        ((Q +=
          Yn(JSON.stringify(ee), ee) +
          `
`),
        Q.length >= W_)
      ) {
        let te = Z.write(Q);
        if (((Q = ""), !te)) await Pp(Z, "drain");
      }
    if (Q !== "") Z.write(Q);
    (Z.end(), await Pp(Z, "finish"));
  } catch (Q) {
    throw (Z.destroy(), Q);
  }
}
async function j_(r, l, m) {
  let { backend: F, key: Z } = r,
    Q = l.map((te) => ({
      data:
        Yn(JSON.stringify(te), te) +
        `
`,
    }));
  if (m === "w") {
    let te = await F.replaceRecords(Z, Q, { publishDiscipline: "inPlace", mode: 384 });
    if (!te.ok) throw Error("transcript stream replace failed", { cause: te.error });
    return;
  }
  let ee = await F.append(Z, Q);
  if (!ee.ok) throw Error("transcript stream append failed", { cause: ee.error });
}
var lt = 200;
function G_(r) {
  return Math.abs(vp(r)).toString(36);
}
function Ln(r) {
  return r.replace(/[^a-zA-Z0-9]/g, "-");
}
function Dt(r) {
  let l = Ln(r);
  if (l.length <= lt) return l;
  return `${l.slice(0, lt)}-${G_(r)}`;
}
var Al = 143,
  $_ = Ho(() => {
    let r = de();
    if (r === null || process.platform !== "linux" || jd("--session-mirror")) return !1;
    let l = [Ip(r, "projects"), r].find(N_);
    try {
      return (U_(Ip(l ?? H_(r), "x".repeat(Al + 1))), !1);
    } catch (m) {
      return m instanceof Error && "code" in m && m.code === "ENAMETOOLONG";
    }
  }, Fn);
function Nn(r) {
  let l = Bo() ?? Dt(r);
  if (l.length <= Al || !$_()) return l;
  let m = `-${wo("sha256").update(r).digest("hex").slice(0, 16)}`;
  return l.slice(0, Al - m.length) + m;
}
O();
h();
import { realpathSync as V_ } from "fs";
import { isAbsolute as z_, relative as q_, resolve as J_, sep as Y_ } from "path";
function X_(r) {
  let l = J_(r ?? "."),
    m;
  try {
    m = V_(l);
  } catch {
    m = l;
  }
  return k(m);
}
function Ce(r, l) {
  let m = X_(r);
  return (
    (l === void 0 ? Bo() : l.CLAUDE_CONFIG_DIR ? Ui(l.CLAUDE_CODE_PROJECT_DIR_NAME) : void 0) ?? Dt(m)
  );
}
function vs(r) {
  return typeof r === "object" && r !== null && "type" in r && r.type === "agent_metadata";
}
function ho(r, l) {
  let m = q_(l, r),
    F = m.split(Y_);
  if (F[0] === ".." || z_(m)) return null;
  if (F.length < 2 || F[0] === void 0 || F[1] === void 0) return null;
  let Z = F[0],
    Q = F[1];
  if (F.length === 2 && Q.endsWith(".jsonl"))
    return { projectKey: Z, sessionId: Q.replace(/\.jsonl$/, "") };
  if (F.length >= 4) {
    let ee = F.slice(2),
      te = ee.length - 1;
    return (
      (ee[te] = J(ee, ee.length - 1).replace(/\.jsonl$/, "")),
      { projectKey: Z, sessionId: Q, subpath: ee.join("/") }
    );
  }
  return null;
}
var yr = [
    "Agent",
    "Artifact",
    "AskUserQuestion",
    "Bash",
    "ClaudeDesign",
    "CronCreate",
    "CronDelete",
    "CronList",
    "Edit",
    "EndConversation",
    "EnterPlanMode",
    "EnterWorktree",
    "ExitPlanMode",
    "ExitWorktree",
    "Glob",
    "Grep",
    "ListAgents",
    "ListMcpResourcesTool",
    "LSP",
    "Monitor",
    "NotebookEdit",
    "OfferChromeSetup",
    "PowerShell",
    "Projects",
    "propose_skills",
    "PushNotification",
    "Read",
    "ReadMcpResourceDirTool",
    "ReadMcpResourceTool",
    "ReadNotifications",
    "RemoteTrigger",
    "ReportFindings",
    "ScheduleWakeup",
    "SendFeedback",
    "SendMessage",
    "SendUserFile",
    "SendUserMessage",
    "SetGoal",
    "ShareOnboardingGuide",
    "ShowOnboardingRolePicker",
    "Skill",
    "SubagentHandback",
    "TaskCreate",
    "TaskGet",
    "TaskList",
    "TaskStop",
    "TaskUpdate",
    "TodoWrite",
    "ToolSearch",
    "WaitForMcpServers",
    "WebFetch",
    "WebSearch",
    "Workflow",
    "Write",
  ],
  Cr = {
    Task: "Agent",
    KillShell: "TaskStop",
    KillBash: "TaskStop",
    ListPeers: "ListAgents",
    Brief: "SendUserMessage",
    ListMcpResources: "ListMcpResourcesTool",
    ReadMcpResource: "ReadMcpResourceTool",
    ReadMcpResourceDir: "ReadMcpResourceDirTool",
    ProposeGoal: "SetGoal",
  };
function pe() {
  return Vi.of(B().host);
}
function _o(r) {
  pe().invalidateAll(r);
}
var Pe = [
    "PreToolUse",
    "PostToolUse",
    "PostToolUseFailure",
    "PostToolBatch",
    "Notification",
    "UserPromptSubmit",
    "UserPromptExpansion",
    "SessionStart",
    "SessionEnd",
    "Stop",
    "StopFailure",
    "Interrupt",
    "SubagentStart",
    "SubagentStop",
    "PreCompact",
    "PostCompact",
    "PreModelSwitch",
    "PostModelSwitch",
    "PermissionRequest",
    "PermissionDenied",
    "Setup",
    "TeammateIdle",
    "TaskCreated",
    "TaskCompleted",
    "Elicitation",
    "ElicitationResult",
    "ConfigChange",
    "WorktreeCreate",
    "WorktreeRemove",
    "InstructionsLoaded",
    "CwdChanged",
    "FileChanged",
    "DirectoryAdded",
    "MessageDisplay",
    "PreSkillShellCommand",
  ],
  Us = ["clear", "resume", "logout", "prompt_input_exit", "other"],
  Fs = "__SYSTEM_PROMPT_DYNAMIC_BOUNDARY__";
var Ps = ["userSettings", "projectSettings", "localSettings", "flagSettings", "policySettings"];
var Z_ = ["userSettings", "projectSettings", "localSettings"],
  Q_ = ["projectSettings", "localSettings"],
  $A = new Set(Q_),
  ey = { userSettings: "user", projectSettings: "project", localSettings: "local" },
  VA = Z_.map((r) => [ey[r], r]);
var Ls = "--settings (inline JSON)",
  Ns = ["auto", "bypassPermissions"],
  So = "organizationFreeFormSettings";
export {
  rt,
  R,
  Ms,
  I,
  v,
  _t,
  Ko,
  Ft,
  Qn,
  $o,
  zo,
  Br,
  pn,
  Vo,
  Yo,
  Jo,
  Xo,
  u,
  ie,
  p,
  he,
  qo,
  Ne,
  Oe,
  c,
  Zo,
  er,
  Qo,
  A,
  fn,
  St,
  ot,
  o,
  y,
  P,
  Ae,
  Me,
  g,
  Wr,
  es,
  W,
  ts,
  ae,
  C,
  n,
  Ue,
  ns,
  rs,
  _,
  Y,
  os,
  jr,
  i,
  Fe,
  gn,
  w,
  N,
  Gr,
  Kr,
  Ht,
  mn,
  M,
  _e,
  xe,
  L,
  Et,
  yt,
  k,
  j,
  hn,
  $r,
  He,
  Be,
  st,
  ss,
  le,
  We,
  zr,
  Se,
  _n,
  je,
  Ct,
  Vr,
  Yr,
  tr,
  Jr,
  nr,
  Bt,
  Ie,
  Sn,
  En,
  O,
  Xr,
  Wt,
  qr,
  jt,
  yn,
  rr,
  Zr,
  or,
  Re,
  sr,
  T,
  de,
  is,
  h,
  bt,
  E,
  d,
  x,
  as,
  ls,
  ir,
  Te,
  ar,
  ds,
  Cn,
  B,
  ne,
  us,
  cs,
  ps,
  fs,
  gs,
  bn,
  S,
  lr,
  On,
  ms,
  hs,
  ue,
  Gt,
  f,
  it,
  Qr,
  eo,
  dr,
  ur,
  Ge,
  cr,
  pr,
  e,
  D,
  Kt,
  Ot,
  Ke,
  $t,
  _s,
  zt,
  Ee,
  to,
  ve,
  no,
  An,
  $e,
  Rn,
  Tn,
  Vt,
  fr,
  Ss,
  At,
  Es,
  gr,
  ys,
  G,
  mr,
  Cs,
  U,
  s,
  bs,
  b,
  re,
  oe,
  hr,
  ro,
  we,
  Rt,
  oo,
  wn,
  _r,
  se,
  Yt,
  a,
  kn,
  so,
  Os,
  Sr,
  ce,
  Tt,
  io,
  As,
  J,
  Jt,
  ze,
  Xt,
  Dn,
  Rs,
  t,
  Ts,
  ws,
  H,
  wt,
  X,
  kt,
  ao,
  xn,
  K,
  lo,
  In,
  Er,
  uo,
  ks,
  q,
  vn,
  Ds,
  Ve,
  co,
  po,
  xs,
  Is,
  ye,
  fo,
  Pn,
  Ye,
  z,
  at,
  go,
  V,
  mo,
  lt,
  Ln,
  Dt,
  Nn,
  Ce,
  vs,
  ho,
  yr,
  Cr,
  pe,
  _o,
  Pe,
  Us,
  Fs,
  Ps,
  Ls,
  Ns,
  So,
};
