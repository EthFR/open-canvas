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
  I,
  v,
  o,
  y,
  n,
  Y,
  i,
  N,
  L,
  O,
  h,
  d,
  it,
  Qr,
  eo,
  ur,
  Ge,
  U,
  hr,
  se,
  a,
  kn,
  so,
  Rs,
  t,
} from "./core-8et0tpj6.mjs";
import { me } from "./core-ayx7fzcv.mjs";
import { Q } from "./core-71mfk7xy.mjs";
import { l } from "./core-58bhf36n.mjs";
import { createHash as ae } from "crypto";
function Je(e) {
  if (typeof e !== "string" && !ArrayBuffer.isView(e))
    throw Object.assign(TypeError("sha256Hex: the data is neither text nor bytes"), {
      code: "ERR_INVALID_ARG_TYPE",
    });
  return ae("sha256").update(e).digest("hex");
}
import {
  appendFileSync as ne,
  closeSync as Qe,
  constants as k,
  fstatSync as qe,
  lstatSync as et,
  openSync as tt,
} from "fs";
import {
  appendFile as nt,
  link as Jo,
  lstat as re,
  open as rt,
  readlink as Zo,
  realpath as Qo,
  stat as qo,
  unlink as es,
} from "fs/promises";
O();
y();
O();
i();
import { isUtf8 as le } from "buffer";
import { closeSync as ce, fstatSync as de, openSync as ue, readlinkSync as fe } from "fs";
import { open as he, readlink as pt, realpath as gt } from "fs/promises";
i();
function H(e, r) {
  if (!Rs()) return;
  let { resolvedPath: c, isSymlink: s } = se(e, r);
  if (s) t(`Reading through symlink: ${r} -> ${c}`);
}
function pe(e, r, c) {
  let s = e.statSync(r);
  return (x(s, r, c), s);
}
function x(e, r, c) {
  if (e.isDirectory())
    throw Object.assign(Error("EISDIR: illegal operation on a directory, read"), {
      code: "EISDIR",
      errno: -21,
      syscall: "read",
      path: r,
    });
  if (!e.isFile()) throw T(r);
  if (c !== void 0 && e.size > c)
    throw Object.assign(Error("File exceeds maxBytes limit"), {
      code: "ERR_FILE_TOO_LARGE",
      path: r,
      size: e.size,
      maxBytes: c,
    });
}
function T(e) {
  return Object.assign(Error("Not a regular file (device, FIFO, or socket)"), {
    code: "ERR_NOT_REGULAR_FILE",
    path: e,
  });
}
var A = 10485760;
function ge() {
  return process.platform !== "darwin" && process.platform !== "win32";
}
function we(e, r) {
  let { resolvedPath: c, isCanonical: s } = se(a(), r);
  if (s) return c;
  return Y(e) ? r : void 0;
}
function ye(e, r, c = A) {
  let f = [];
  try {
    const s = I(f, U`readUnsizedFileBytesSync(${e})`, 0);
    if (r?.(e)) throw T(e);
    let u = ue(e, hr());
    try {
      let b;
      try {
        b = de(u);
      } catch {}
      if (b !== void 0) x(b, e, c);
      if (r !== void 0 && ge()) {
        let S;
        try {
          S = fe(`/proc/self/fd/${u}`);
        } catch (P) {
          S = we(P, e);
        }
        if (r(S)) throw T(e);
      }
      let E = so(u, c + 8, "stream");
      return (F(E.length, e, c), E);
    } finally {
      try {
        ce(u);
      } catch {}
    }
  } catch (m) {
    var p = m,
      g = 1;
  } finally {
    v(f, p, g);
  }
}
async function be(e, r) {
  let c = await kn(e, A + 8, "stream");
  return (F(c.length, r, A), c);
}
function F(e, r, c) {
  if (c === void 0) return;
  if (e > c)
    throw Object.assign(Error("File exceeds maxBytes limit"), {
      code: "ERR_FILE_TOO_LARGE",
      path: r,
      size: e,
      maxBytes: c,
    });
}
function Oo(e) {
  return e != null && typeof e === "object" && "code" in e && e.code === "ERR_FILE_TOO_LARGE";
}
function R(e) {
  if (e.byteLength === 0) return "utf8";
  if (e.byteLength >= 2) {
    if (e[0] === 255 && e[1] === 254) return "utf16le";
  }
  if (e.byteLength >= 3 && e[0] === 239 && e[1] === 187 && e[2] === 191) return "utf8";
  return "utf8";
}
var C = 4096,
  z = 8000,
  Oe = 1114111;
function Ee(e) {
  return e.subarray(0, z).includes(0);
}
function Se(e) {
  let r = Math.min(e.byteLength, C),
    c = new DataView(e.buffer, e.byteOffset, r);
  if (r < 4 || c.getUint32(0, !0) !== 65279) return !1;
  for (let s = 4; s + 4 <= r; s += 4) if (c.getUint32(s, !0) > Oe) return !1;
  return !0;
}
function ke(e) {
  let r = R(e.subarray(0, C));
  if (r === "utf16le" && Se(e)) return { encoding: r, notText: "utf32le" };
  if (r === "utf16le" && e.byteLength % 2 !== 0) return { encoding: r, notText: "utf16le_odd_length" };
  if (r !== "utf8") return { encoding: r };
  if (e.byteLength >= 2 && e[0] === 254 && e[1] === 255) return { encoding: r, notText: "utf16be" };
  if (Ee(e))
    return {
      encoding:
        e.byteLength % 2 === 0 &&
        [e.subarray(0, z), e].every(
          (s) => !/[^\u0001-\u08ff\p{P}\p{S}\p{M}\p{Z}]/u.test(new TextDecoder("utf-16le").decode(s)),
        )
          ? "utf16le"
          : r,
      notText: "nul",
    };
  return le(e) ? { encoding: r } : { encoding: r, notText: "not_utf8" };
}
function K(e) {
  let { buffer: r, bytesRead: c } = a().readSync(e, { length: C });
  return R(r.subarray(0, c));
}
function V(e) {
  let r = 0,
    c = 0;
  for (let s = 0; s < e.length; s++)
    if (
      e[s] ===
      `
`
    )
      if (s > 0 && e[s - 1] === "\r") r++;
      else c++;
  return r > c ? "CRLF" : "LF";
}
function ve(e, r, c) {
  let s = a(),
    u = Re(s, e, r, c);
  return (H(s, e), u);
}
function Re(e, r, c, s) {
  let u = pe(e, r, c);
  s?.(u);
  let f = c === void 0 && u.size === 0 ? ye(r) : void 0,
    m,
    p;
  if (f !== void 0) ((p = R(f)), (m = f.toString(p)));
  else if (c === void 0) ((p = K(r)), (m = e.readFileSync(r, { encoding: p })));
  else {
    let { buffer: E, bytesRead: S } = e.readSync(r, { length: c + 1 });
    F(S, r, c);
    let P = E.subarray(0, S);
    ((p = R(P)), (m = P.toString(p)));
  }
  let g = V(m.slice(0, 4096)),
    b = m.replaceAll(
      `\r
`,
      `
`,
    );
  return { content: b, encoding: p, lineEndings: g, ...j(m), ...(b !== m && { textWithCrlf: m }) };
}
function j(e) {
  return e.includes(`\r
`) && /(?:^|[^\r])\n/.test(e)
    ? { textWithMixedEndings: e }
    : {};
}
function Xe(e, r, c) {
  return ve(e, r, c).content;
}
async function kr(e, r, c) {
  let f = [];
  try {
    let s = a();
    H(s, e);
    x(await s.stat(e), e, r);
    const u = I(f, await he(e, hr()), 1);
    return await G(u, e, r, c);
  } catch (m) {
    var p = m,
      g = 1;
  } finally {
    var b = v(f, p, g);
    b && (await b);
  }
}
async function G(e, r, c, s) {
  let u = await e.stat();
  (x(u, r, c), s?.(u));
  let f;
  if (c !== void 0) ((f = await kn(e, c + 1, "file", u.size)), F(f.length, r, c));
  else if (u.size === 0) f = await be(e, r);
  else f = await e.readFile();
  let { notText: m } = ke(f),
    p = R(f.subarray(0, C)),
    g = f.toString(p),
    b = V(g.slice(0, 4096)),
    E = g.replaceAll(
      `\r
`,
      `
`,
    );
  return {
    content: E,
    encoding: p,
    lineEndings: b,
    ...(m && { notText: m }),
    ...j(g),
    ...(E !== g && { textWithCrlf: g }),
  };
}
var $t = o({ noFollowAny: "untried", localVolumes: void 0 }, (e) => {
  ((e.noFollowAny = "untried"), (e.localVolumes = void 0));
});
var Wt = Symbol("no procfs"),
  Mt = Symbol("descriptor path unreadable");
var Ht = Symbol("boundRead.linkToNothing");
O();
i();
import { AsyncLocalStorage as Ce } from "async_hooks";
O();
i();
var pn = new Ce(),
  Te = "walked:",
  gn = `${Te}root:`;
h();
i();
i();
i();
L();
O();
var J = new Int32Array(2);
class D {
  max;
  maxSize;
  ttl;
  #s = 0;
  #u;
  #t = new Map();
  #n = [];
  #r = [];
  #i = [];
  #c = [];
  #e = J;
  #a = 0;
  constructor({ max: e = 0, maxSize: r = 0, ttl: c = 0, sizeCalculation: s }) {
    ((this.max = e), (this.maxSize = r), (this.ttl = c), (this.#u = s));
  }
  get size() {
    return this.#t.size;
  }
  get calculatedSize() {
    return this.#s;
  }
  get(e) {
    let r = this.#t.get(e);
    if (r === void 0) return;
    if (this.#o(r)) {
      this.#l(r);
      return;
    }
    if (this.#e[0] !== r) (this.#d(r), this.#f(r));
    return this.#r[r];
  }
  peek(e) {
    let r = this.#t.get(e);
    return r === void 0 || this.#o(r) ? void 0 : this.#r[r];
  }
  has(e) {
    return this.peek(e) !== void 0;
  }
  set(e, r, c) {
    let s = 0;
    if (r !== void 0 && this.maxSize > 0) {
      if (((s = c?.size || (this.#u?.(r, e) ?? 0)), !(s >= 1)))
        throw TypeError("An entry needs a size of 1 or more");
    }
    if (r === void 0 || s > this.maxSize) return (this.delete(e), this);
    let u = this.#t.get(e),
      f = u !== void 0 && this.#r[u] === r;
    if (u !== void 0) this.#d(u);
    else {
      if (this.max > 0 && this.#t.size === this.max) this.#l(this.#e[1]);
      if (((u = this.#a || this.#t.size + 1), u * 2 === this.#e.length)) this.#m();
      ((this.#a = this.#e[u * 2 + 1]), this.#t.set(e, u), (this.#n[u] = e));
    }
    if ((this.#f(u), this.ttl > 0)) {
      let m = performance.now(),
        p = c?.ttl ?? this.ttl;
      this.#c[u] = m && p && m + p;
    }
    if (!f) {
      if (((this.#r[u] = r), this.maxSize > 0)) {
        ((this.#s += s - (this.#i[u] ?? 0)), (this.#i[u] = s));
        while (this.#s > this.maxSize) this.#l(this.#e[1]);
      }
    }
    return this;
  }
  delete(e) {
    let r = this.#t.get(e);
    if (r !== void 0) this.#l(r);
    return r !== void 0;
  }
  clear() {
    (this.#t.clear(),
      (this.#n = []),
      (this.#r = []),
      (this.#i = []),
      (this.#c = []),
      (this.#e = J),
      (this.#a = this.#s = 0));
  }
  purgeStale() {
    for (let e of this.#t.values()) if (this.#o(e)) this.#l(e);
  }
  *keys() {
    for (let e = this.#e[0]; e; e = this.#e[e * 2]) {
      let r = this.#n[e];
      if (r === void 0) return;
      if (!this.#o(e)) yield r;
    }
  }
  *entries() {
    for (let e = this.#e[0]; e; e = this.#e[e * 2]) {
      let r = this.#n[e];
      if (r === void 0) return;
      if (!this.#o(e)) yield [r, this.#r[e]];
    }
  }
  *rkeys() {
    for (let e = this.#e[1]; e; e = this.#e[e * 2 + 1]) {
      let r = this.#n[e];
      if (r === void 0) return;
      if (!this.#o(e)) yield r;
    }
  }
  dump() {
    let e = [];
    for (let r = this.#e[1]; r; r = this.#e[r * 2 + 1]) {
      let c = this.#r[r];
      e.push([this.#n[r], this.maxSize === 0 ? { value: c } : { value: c, size: this.#i[r] }]);
    }
    return e;
  }
  load(e) {
    this.clear();
    for (let [r, c] of e) this.set(r, c.value, c);
  }
  #o(e) {
    if (this.ttl === 0) return !1;
    let r = this.#c[e];
    return r !== 0 && performance.now() > r;
  }
  #l(e) {
    if ((this.#t.delete(this.#n[e]), (this.#n[e] = this.#r[e] = void 0), this.maxSize > 0))
      ((this.#s -= this.#i[e]), (this.#i[e] = 0));
    (this.#d(e), (this.#e[e * 2 + 1] = this.#a), (this.#a = e));
  }
  #d(e) {
    let r = this.#e,
      c = r[e * 2],
      s = r[e * 2 + 1];
    ((r[c * 2 + 1] = s), (r[s * 2] = c));
  }
  #f(e) {
    let r = this.#e,
      c = r[0];
    ((r[e * 2] = c), (r[e * 2 + 1] = 0), (r[c * 2 + 1] = r[0] = e));
  }
  #m() {
    let e = this.#e,
      r = Math.min(e.length * 2 + 60, (this.max || 1 / 0) + 1);
    ((this.#e = new Int32Array(r * 2)),
      this.#e.set(e),
      (this.#n = Z(this.#n, r)),
      (this.#r = Z(this.#r, r)));
  }
}
function Z(e, r) {
  let c = Array(r);
  for (let s = 1; s < e.length; s++) c[s] = e[s];
  return c;
}
function en(e, r, c = 100) {
  let s = new D({ max: c }),
    u = (...f) => {
      let m = r(...f),
        p = s.get(m);
      if (p !== void 0) return p;
      let g = e(...f);
      return (s.set(m, g), g);
    };
  return (
    (u.cache = {
      clear: () => s.clear(),
      size: () => s.size,
      delete: (f) => s.delete(f),
      get: (f) => s.peek(f),
      has: (f) => s.has(f),
      set: (f, m) => void s.set(f, m),
    }),
    u
  );
}
N();
N();
N();
i();
var ze = "Note: your current working directory is",
  qi = `File does not exist. ${ze}`;
N();
var Fo = process.platform === "darwin";
i();
var Ye = new Set(["ENOENT", "ENOTDIR"]);
function Ve(e) {
  let r = n(e);
  return r !== void 0 && Ye.has(r);
}
function je(e) {
  return Ve(e) ? { kind: "absent" } : { kind: "fs", error: e };
}
function Ao(e) {
  return e.kind === "fs" ? (n(e.error) ?? "unknown") : e.kind;
}
async function w(e) {
  try {
    return ur(await e);
  } catch (r) {
    return Ge(je(r));
  }
}
function _(e, r) {
  return Object.assign(Ze(r), { code: r, path: e });
}
function Ze(e) {
  switch (e) {
    case "ELOOP":
      return new Error("refusing a symlinked path");
    case "ENXIO":
      return new Error("refusing a non-regular file");
    case "EISDIR":
      return new Error("refusing a directory at the leaf");
    case "ENOTDIR":
      return new Error("refusing a non-directory node on a write path");
    case "EFBIG":
      return new Error("refusing a file over the size cap");
    case it:
      return new Error("refusing a value that has a second name (hard link)");
    case Qr:
      return new Error("refusing a value whose opened object is no longer at its key");
    case eo:
      return new Error("refusing a hardened read the host cannot verify");
  }
}
var ot = 384,
  M = 438;
async function st(e, r, c = ot) {
  let s = await w(re(e));
  if (!s.ok && s.error.kind !== "absent") return Ge(s.error);
  if (s.ok && !s.value.isFile()) return Ge(ie(e, s.value));
  return w(rt(e, r | Q, c));
}
function at(e) {
  return { kind: "fs", error: _(e, it) };
}
function ie(e, r) {
  return { kind: "fs", error: _(e, r.isSymbolicLink() ? "ELOOP" : "ENXIO") };
}
async function lt(e, r, c, s = M) {
  return ct(await st(e, r | me, s), e, c);
}
async function ct(e, r, c) {
  if (!e.ok) return e;
  let s = await w(e.value.stat());
  if (s.ok && s.value.isFile() && !(c && s.value.nlink > 1)) return e;
  if ((await w(e.value.close()), !s.ok)) return s;
  return Ge(s.value.isFile() ? at(r) : ie(r, s.value));
}
async function Ro(e, r, c = lt) {
  let s = await c(e, k.O_WRONLY | k.O_CREAT | k.O_APPEND, !0);
  if (!s.ok) return s;
  let u = s.value;
  try {
    if (l() !== "windows") return await w(u.appendFile(r));
    let f = await w(u.stat());
    if (!f.ok) return f;
    let m = Buffer.from(r, "utf8"),
      p = 0;
    while (p < m.length) {
      let g = await w(u.write(m, p, m.length - p, f.value.size + p));
      if (!g.ok) return g;
      if (g.value.bytesWritten <= 0)
        return Ge({ kind: "fs", error: Error("the append stopped making progress") });
      p += g.value.bytesWritten;
    }
    return ur(void 0);
  } finally {
    await w(u.close());
  }
}
async function To(e, r, c = M) {
  let s = await w(re(e));
  if (!s.ok && s.error.kind !== "absent") return s;
  let u = s.ok ? W(e, s.value) : void 0;
  return u === void 0 ? w(nt(e, r, { mode: c })) : Ge({ kind: "fs", error: u });
}
function wo(e, r) {
  if (l() === "windows") {
    let s = et(e, { throwIfNoEntry: !1 }),
      u = s && W(e, s);
    if (u) throw u;
    ne(e, r);
    return;
  }
  let c = tt(e, k.O_WRONLY | k.O_CREAT | k.O_APPEND | Q | me, M);
  try {
    let s = W(e, qe(c));
    if (s) throw s;
    ne(c, r);
  } finally {
    Qe(c);
  }
}
function W(e, r) {
  if (!r.isFile()) return _(e, r.isSymbolicLink() ? "ELOOP" : "ENXIO");
  return r.nlink > 1 ? _(e, it) : void 0;
}
class oe {
  available = void 0;
  probing = void 0;
  procUnreadableLogged = !1;
}
var gs = new d(() => new oe());
export { Je, Oo, Xe, kr, en, Ao, Ro, To, wo };
