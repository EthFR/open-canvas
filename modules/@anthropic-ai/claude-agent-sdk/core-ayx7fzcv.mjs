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
import { o, y, g, n, i, M, L, h, Ke, $t } from "./core-8et0tpj6.mjs";
import { l } from "./core-58bhf36n.mjs";
import { randomBytes as He } from "crypto";
i();
y();
import * as we from "fs/promises";
import {
  closeSync as ln,
  constants as d,
  fchmodSync as fn,
  fstatSync as un,
  fsync as $e,
  fsyncSync as dn,
  ftruncateSync as wn,
  lstatSync as hn,
  openSync as mn,
  readFileSync as pn,
  readSync as gn,
  realpathSync as yn,
  renameSync as En,
  unlinkSync as On,
  writeFileSync as bn,
} from "fs";
import {
  lstat as x,
  open as P,
  realpath as Xe,
  rename as he,
  stat as Je,
  unlink as F,
  writeFile as je,
} from "fs/promises";
import { basename as pe, dirname as k, isAbsolute as ge, join as ye } from "path";
import { promisify as Ve } from "util";
import { constants as j, createWriteStream as Lt } from "fs";
import { copyFile as Ct, lstat as We, open as Me, readlink as Wt } from "fs/promises";
i();
var Be = new Set(["ENOENT", "ENOTDIR", "ELOOP", "EMLINK", "EFTYPE", "EISDIR", "ENAMETOOLONG", "EINVAL"]);
async function sn(e, t, r) {
  let a = (w) => {
      let N = n(w);
      if (r?.throwTransient && (N === void 0 || !Be.has(N))) throw w;
      return null;
    },
    s = l() === "windows",
    u = s ? void 0 : j.O_NOFOLLOW,
    c = s ? 0 : (j.O_NONBLOCK ?? 0);
  if (u === void 0) {
    let w = await We(e).catch(a);
    if (w === null || !w.isFile()) return null;
  }
  let O;
  try {
    O = await Me(e, j.O_RDONLY | (u ?? 0) | c);
  } catch (w) {
    return a(w);
  }
  try {
    let w = await O.stat();
    if (!w.isFile() || w.size > t || (r?.oneName && w.nlink > 1)) return null;
    for (let N of [w.size, t]) {
      let { buffer: B, bytesRead: I } = await O.read(Buffer.alloc(N + 1), 0, N + 1, 0);
      if (I <= N) return B.toString("utf-8", 0, I);
    }
    return null;
  } catch (w) {
    return a(w);
  } finally {
    await O.close();
  }
}
h();
var Ue = !1;
function ae() {
  return Ue;
}
function De() {
  return !1;
}
function se({ served: e }) {
  if (!ae()) return !1;
  return e ? !1 : De();
}
import { constants as Ye } from "fs";
var me =
    process.platform === "darwin"
      ? 16777216
      : process.platform === "linux" || process.platform === "android"
        ? 524288
        : 0,
  jt = process.platform === "darwin" ? 536870912 : 0,
  No = process.platform === "linux" || process.platform === "android" ? 2097152 : 0,
  Vt = process.platform === "linux" || process.platform === "android" ? 4194304 | Ye.O_DIRECTORY : 0;
L();
var qt = new Set(
    "drvfs 9p virtiofs cifs smb3 smbfs nfs nfs4 ntfs ntfs3 fuseblk vfat exfat msdos".split(" "),
  ),
  Zt = new Set(
    [
      "ext2 ext3 ext4 xfs btrfs zfs f2fs jfs reiserfs nilfs2 bcachefs tmpfs ramfs rootfs squashfs erofs",
      "proc sysfs devtmpfs devpts mqueue hugetlbfs cgroup cgroup2 pstore bpf debugfs tracefs securityfs",
      "configfs fusectl binfmt_misc nsfs rpc_pipefs efivarfs selinuxfs nfsd",
    ].flatMap((e) => e.split(" ")),
  );
function ce(e) {
  return e.replace(/\\([0-7]{3})/g, (t, r) => String.fromCharCode(parseInt(r, 8)));
}
var Ge = new Set(["EXDEV", "EPERM", "EEXIST", "EBUSY"]);
function le(e, t) {
  return e === "EACCES" || e === "EROFS" || (e === "EPERM" && t === "/dev/null");
}
function ze(e, t, r) {
  return r !== void 0 && k(r) !== k(t) && k(e) !== k(t);
}
function Qe() {
  return se({ served: !1 });
}
function qe(e, t) {
  return `Could not rewrite ${e} in place: this file has other names on disk (it is hard-linked, ${t} names in all), and writing it in place would change the file under every one of those names. The file was not changed. If another program has this file open, close it and try again. Otherwise, save to another path.`;
}
function V(e) {
  return Object.assign(
    new g(
      `Could not rewrite ${e} in place: it is a link or other special file, or this file system cannot confirm it is the file that was opened.`,
      "in-place write refused: a link, a special file or no file id at the target",
    ),
    { code: "ELOOP", path: e },
  );
}
async function fe(e, t) {
  let r;
  try {
    r = await x(e, { bigint: !0 });
  } catch (a) {
    if (n(a) !== "ENOENT") return a instanceof Error ? a : V(e);
    return ue(e);
  }
  if (!r.isFile() || Ke(r.ino) || Ke(t.ino)) return V(e);
  if (r.nlink > 1n) return Ee(e, Number(r.nlink));
  return $t(r, t) ? ue(e) : void 0;
}
function ue(e) {
  return Object.assign(
    new g(
      `Could not rewrite ${e} in place: could not confirm that this path still leads to the file that was opened. The file was not changed. If another program has this file open, close it and try again. Otherwise, save to another path.`,
      "in-place write refused: could not confirm the path leads to the opened file",
    ),
    { code: "EAGAIN", path: e },
  );
}
function Ee(e, t) {
  return Object.assign(
    new g(qe(e, t), "in-place write refused: the target has other names (a hard link)"),
    { code: "EMLINK", path: e },
  );
}
var Oe = new Set(["EPERM", "EBUSY", "EACCES"]);
function Ze(e) {
  return `${e}.tmp.${He(4).toString("hex")}`;
}
function Mo(e) {
  return /\.tmp\.(?:[0-9a-f]{8}|\d+\.[0-9a-f]{12})$/.test(e);
}
var be = 4,
  Se = 50,
  Ne = Array.from({ length: be - 1 }, () => Se);
var _e = [100, 200, 400],
  Ln = _e.length + 2,
  et = Ne.slice(1),
  q = o(new Set(), (e) => e.clear()),
  tt = 26985,
  nt = 50,
  rt = "/proc/self/mounts",
  it = 1048576,
  Z = o(new Set(), (e) => e.clear()),
  In = new Int32Array(new SharedArrayBuffer(4));
function Te(e, t, r = be - 1) {
  if (process.platform !== "win32") return !1;
  let a = n(e);
  return a !== void 0 && Oe.has(a) && t < r;
}
var Re = 128;
async function ot(e) {
  try {
    return ((await x(e)).mode & Re) === 0;
  } catch {
    return !1;
  }
}
async function at(e, t, r = Ne) {
  let a = !1;
  for (let s = 0; ; s++)
    try {
      return (await e(), a);
    } catch (u) {
      if (Te(u, s, r.length)) {
        if (s === 0 && t !== void 0 && (await ot(t))) throw u;
        ((a = !0), await M(r[s]));
        continue;
      }
      throw u;
    }
}
function st(e, t) {
  let r = n(e);
  if (r !== void 0 && Oe.has(r) && ge(t)) q.add(t);
}
async function ct(e, t, r = he, a = !1) {
  let s = async () => r(e, t),
    u = !a && !q.has(t);
  try {
    await s();
    return;
  } catch (c) {
    if (!Te(c, 0)) throw c;
    try {
      if (((await x(t)).mode & Re) === 0) throw c;
    } catch (O) {
      if (O === c) throw c;
      u &&= n(O) !== "ENOENT";
    }
  }
  await M(Se);
  try {
    await at(s, void 0, u ? _e : et);
  } catch (c) {
    if (u) st(c, t);
    throw c;
  }
}
var lt = new Set(["ENOSPC", "EIO", "EDQUOT", "EFBIG"]),
  ft = new Set([...lt, "EROFS", "ENOENT"]),
  ut = 67108864,
  ee = process.platform === "win32" ? 0 : d.O_NONBLOCK;
async function dt(e, t, r = process.platform) {
  return (await Fe(e, t, r)).kind === "pass";
}
async function Fe(e, t, r = process.platform) {
  if (r !== "win32") return { kind: "pass" };
  try {
    return { kind: (await x(e)).isFile() ? "pass" : "refuse" };
  } catch (a) {
    if (n(a) === "ENOENT") return { kind: t ? "pass" : "refuse" };
    return { kind: "failed", error: a };
  }
}
async function ke(e, t = !1) {
  if (!t) {
    let a = await Fe(e, !0);
    if (a.kind === "refuse") return { kind: "unavailable", screened: { kind: "refuse" } };
    if (a.kind === "failed") return { kind: "unavailable", screened: a };
  }
  let r;
  try {
    r = await P(e, process.platform === "win32" ? d.O_RDONLY : d.O_RDONLY | (t ? 0 : d.O_NOFOLLOW) | ee);
  } catch (a) {
    return n(a) === "ENOENT" ? { kind: "absent" } : { kind: "unavailable" };
  }
  try {
    let a = await r.stat({ bigint: !0 });
    if (!a.isFile() || a.size > BigInt(ut)) return { kind: "unavailable" };
    return {
      kind: "snapshot",
      bytes: new Uint8Array(await r.readFile()),
      mode: Number(a.mode) & 4095,
      ino: a.ino,
    };
  } catch {
    return { kind: "unavailable" };
  } finally {
    await r.close().catch(() => {});
  }
}
async function wt(e, t, r = !1) {
  if (!r && !(await dt(e, !0))) return !1;
  let a;
  try {
    a = await P(
      e,
      process.platform === "win32"
        ? "w"
        : d.O_WRONLY | d.O_CREAT | d.O_TRUNC | (r ? 0 : d.O_NOFOLLOW) | ee,
      t.mode,
    );
  } catch {
    return !1;
  }
  try {
    if (!(await a.stat()).isFile()) return (await a.close().catch(() => {}), !1);
    return (await a.writeFile(t.bytes), await a.chmod(t.mode).catch(() => {}), await a.close(), !0);
  } catch {
    return (await a.close().catch(() => {}), !1);
  }
}
async function ht(e, t, r) {
  try {
    await e.truncate(0);
    let a = 0;
    while (a < t.length) {
      let { bytesWritten: s } = await e.write(t, a, t.length - a, a);
      if (s === 0) return !1;
      a += s;
    }
    return (await e.chmod(r).catch(() => {}), !0);
  } catch {
    return !1;
  }
}
async function mt(e, t, r, a) {
  try {
    let s = await x(e, { bigint: !0 });
    if (!s.isFile()) return !1;
    if ($t(s, t)) return !0;
    if (n(a) !== "ESTALE") return !1;
    let u = await ke(e);
    return u.kind === "snapshot" && !pt(u.bytes, r);
  } catch {
    return !1;
  }
}
function pt(e, t) {
  let r = typeof t === "string" ? Buffer.from(t) : t;
  return e.length <= r.length && Buffer.compare(e, r.subarray(0, e.length)) === 0;
}
var gt = {
  restored: "original target restored",
  removed: "partial target removed",
  partial: "target left partial — treat contents as torn",
  untouched: "target untouched",
  replaced: "another writer's file left at the target",
};
function W(e, t, r) {
  try {
    if (e instanceof Error)
      ((e.message = `${e.message}; ${t !== void 0 ? `new contents preserved at ${t}; ` : ""}${gt[r]}`),
        Object.assign(e, { ...(t !== void 0 && { preservedTmp: t }), targetOutcome: r }));
  } catch {}
  return e;
}
function xe(e) {
  let t = n(e);
  return t === "EINVAL" || t === "ENOTSUP" || t === "EPERM" || t === "ENOSYS";
}
async function G(e, t = !1) {
  try {
    try {
      await e.sync();
    } catch (r) {
      if (n(r) !== void 0) throw r;
      await Ve($e)(e.fd);
    }
  } catch (r) {
    if (!xe(r) && !(t && n(r) === "EBADF")) throw r;
    return r;
  }
}
function yt(e) {
  return n(e) === "EPERM" && process.platform !== "win32";
}
function Et(e) {
  return Object.assign(
    Error(
      "EIO: the drive did not confirm that it stored the new content, so nothing was saved. The drive, or the storage behind it, may be full or failing.",
      { cause: e },
    ),
    { code: "EIO" },
  );
}
async function Ot(e, t) {
  if (!yt(t)) return;
  if (
    (await G(e).catch(() => {
      return;
    })) === void 0
  )
    throw Et(t);
}
class z extends Error {
  target;
  constructor(e) {
    super("beforePublish refused the write; nothing was published");
    this.target = e;
    this.name = "PublishRefusedError";
  }
}
async function bt(e, t) {
  if (t === void 0 || process.platform === "win32") return e;
  try {
    await (await P(t, d.O_RDONLY | d.O_DIRECTORY | d.O_NOFOLLOW)).close();
  } catch (r) {
    switch (n(r)) {
      case "ENOENT":
      case "ELOOP":
      case "ENOTDIR":
        return e;
      case "EACCES":
      case "EPERM":
        if (await St(t)) return e;
        throw r;
      default:
        throw r;
    }
  }
  return ye(t, pe(e));
}
async function St(e) {
  let t = process.getuid?.();
  if (t === void 0) return !1;
  try {
    return (await x(e)).uid !== t;
  } catch {
    return !1;
  }
}
var de = 3;
async function Nt(e, t) {
  if (t !== "win32") return !1;
  try {
    return (await x(e), !0);
  } catch (r) {
    return n(r) === "ENOENT" ? !1 : { cause: r };
  }
}
function _t(e, t) {
  return Object.assign(
    Error(
      "EEXIST: name already taken (exclusive create)",
      typeof t === "object" ? { cause: t.cause } : void 0,
    ),
    { code: "EEXIST", syscall: "lstat", path: e },
  );
}
async function ve(e, t, r) {
  for (let a = 1; ; a++) {
    let s = Ze(e),
      u = await Nt(s, t);
    if (u !== !1) {
      if (a < de) continue;
      throw _t(s, u);
    }
    try {
      return await r(s);
    } catch (c) {
      if (n(c) === "EEXIST" && a < de) continue;
      throw c;
    }
  }
}
async function Tt(e, t, r, a = process.platform) {
  return ve(e, a, async (s) => {
    try {
      return (await je(s, t, { encoding: "utf8", mode: r, flag: "wx" }), s);
    } catch (u) {
      if (n(u) !== "EEXIST") await F(s).catch(() => {});
      throw u;
    }
  });
}
async function Rt(e, t, r = process.platform) {
  return ve(e, r, async (a) => ({
    fh: await P(a, r === "win32" ? "wx" : d.O_WRONLY | d.O_CREAT | d.O_EXCL, t),
    tmp: a,
  }));
}
function Ae(e) {
  if (ge(e) && !e.startsWith("/proc/")) Z.add(e);
}
function Ft(e) {
  (Z.delete(e), q.delete(e));
}
function kt(e, t, r, a) {
  if (process.platform !== "linux" || n(e) !== "EBUSY" || k(t) !== k(r) || Z.has(r)) return !1;
  if (a) return (Ae(r), !1);
  return !0;
}
function xt(e, t) {
  return e
    .split(
      `
`,
    )
    .some((r) => ce(r.split(" ")[1] ?? "") === t);
}
async function vt(e, t, r, a) {
  if (!kt(e, t, r, a)) return !1;
  try {
    if ((await we.statfs(k(r))).type !== tt) return !1;
  } catch {
    return !1;
  }
  let s = !1;
  try {
    let u = await P(rt, d.O_RDONLY | me);
    try {
      let c = Buffer.allocUnsafe(it),
        O = 0;
      while (O < c.length) {
        let { bytesRead: N } = await u.read(c, O, c.length - O, null);
        if (N === 0) break;
        O += N;
      }
      let w = ye(await Xe(k(r)), pe(r));
      s = xt(c.toString("utf8", 0, O), w);
    } finally {
      await u.close();
    }
  } catch {}
  if (s) return (Ae(r), !1);
  return (await F(t).catch(() => {}), await M(nt), !0);
}
async function an(e, t, r, a) {
  return Fr(e, t, { mode: r, renameFn: a });
}
function Fr(e, t, r) {
  return Q(e, t, r, !1);
}
async function Q(e, t, r, a) {
  let {
      mode: s,
      createMode: u,
      exactMode: c,
      flush: O,
      flushForgivesEbadf: w,
      followSymlinks: N,
      inPlaceOnTempCreateRefused: B,
      stagingDir: I,
      rewriteInPlace: te,
      renameFn: Pe,
      beforePublish: U,
    } = r,
    C = r.refuseLinks === !0 && N !== !0,
    H = C && process.platform === "win32",
    K = s ?? u,
    X = () => {
      if (U !== void 0 && !U()) throw new z(e);
    },
    ne = await bt(e, I),
    Le = N === !0 || process.platform === "win32" ? 0 : d.O_NOFOLLOW,
    T,
    v = !1,
    J = !1,
    re = !1,
    ie = async (E) => {
      if (te !== void 0) {
        X();
        try {
          await te();
        } catch (R) {
          let Y = E ?? (re ? T : void 0);
          if (
            Y !== void 0 &&
            R instanceof Error &&
            "targetOutcome" in R &&
            R.targetOutcome === "partial"
          )
            ((v = !0),
              (R.message = `${R.message.replace(/\.?$/, ".")} A complete copy of the text that was not saved is at ${Y}. If the file is missing or damaged, copy that one to its place.`));
          throw R;
        }
        let S = E ?? T;
        if (S !== void 0) await F(S).catch(() => {});
        return;
      }
      let f = await ke(e, N === !0),
        b = f.kind === "snapshot" && !C ? f : void 0,
        _ = f.kind === "snapshot" && C ? f : void 0;
      if (H && f.kind === "unavailable" && f.screened !== void 0)
        throw f.screened.kind === "failed" ? f.screened.error : V(e);
      X();
      let m = await P(
          e,
          process.platform === "win32"
            ? d.O_WRONLY | (H ? 0 : d.O_CREAT)
            : d.O_WRONLY | d.O_CREAT | Le | ee,
          c ?? K,
        ),
        p;
      try {
        p = await m.stat({ bigint: !0 });
      } catch (S) {
        throw (await m.close().catch(() => {}), (v = E !== void 0), W(S, E, "untouched"));
      }
      let A = p.isCharacterDevice();
      if (!p.isFile() && !A)
        throw (
          await m.close().catch(() => {}),
          Object.assign(Error("refusing the in-place arm on a non-regular target"), {
            code: "ENXIO",
            path: e,
          })
        );
      if (!A && p.nlink > 1n && (C || Qe()))
        throw (await m.close().catch(() => {}), Ee(e, Number(p.nlink)));
      if (U !== void 0 && !U()) {
        if ((await m.close().catch(() => {}), f.kind === "absent" && p.size === 0n && !A))
          await F(e).catch(() => {});
        throw new z(e);
      }
      if (C && (!A || H)) {
        let S = await fe(e, p);
        if (S !== void 0) throw (await m.close().catch(() => {}), S);
      }
      let D = !1;
      try {
        if (!A) (await m.truncate(0), (D = !0));
        await m.writeFile(t, { encoding: "utf8" });
        let S = A ? void 0 : (c ?? (f.kind !== "absent" ? s : void 0));
        if (S !== void 0) await m.chmod(S).catch(() => {});
        if (O === !0) await G(m, w === !0);
        await m.close();
      } catch (S) {
        let R = D && (await mt(e, p, t, S)),
          Y =
            D &&
            !R &&
            _?.ino !== void 0 &&
            _.ino === p.ino &&
            (await fe(e, p)) === void 0 &&
            (await ht(m, _.bytes, _.mode)) &&
            (await m.close().then(
              () => !0,
              () => !1,
            ));
        if ((await m.close().catch(() => {}), !D)) throw ((v = E !== void 0), W(S, E, "untouched"));
        if (((v = E !== void 0), R)) throw W(S, E, "replaced");
        let Ie =
          Y || (b !== void 0 && (await wt(e, b, N === !0)))
            ? "restored"
            : (await F(e).then(
                  () => !0,
                  (Ce) => n(Ce) === "ENOENT",
                ))
              ? "removed"
              : "partial";
        throw W(S, E, Ie);
      }
      let oe = E ?? T;
      if (oe !== void 0) await F(oe).catch(() => {});
    };
  try {
    try {
      if (c !== void 0 || O === !0) {
        let f = await Rt(ne, c ?? K),
          b = f.fh;
        T = f.tmp;
        let _ = !1,
          m;
        try {
          if ((await b.writeFile(t, { encoding: "utf8" }), (re = !0), c !== void 0))
            try {
              await b.chmod(c);
            } catch (p) {
              if (!xe(p)) throw p;
            }
          if (O === !0) {
            let p = await G(b, w === !0);
            await Ot(b, p);
          }
        } catch (p) {
          ((_ = !0), (m = p));
        }
        if (!_) J = !0;
        try {
          await b.close();
        } catch (p) {
          if (!_) throw ((v = !0), W(p, T, "untouched"));
        }
        if (_) throw m;
      } else ((T = await Tt(ne, t, K)), (J = !0));
    } catch (f) {
      if (B !== !0) throw f;
      if (J) throw f;
      if (!le(n(f), e)) throw f;
      if (
        !(await Je(e).then(
          () => !0,
          () => !1,
        ))
      )
        throw f;
      await ie(void 0);
      return;
    }
    if (T === void 0) throw Error("staging block exited without a staging file");
    let E = T;
    try {
      let f = Pe ?? he;
      (await ct(E, e, (b, _) => (X(), f(b, _))), Ft(e));
    } catch (f) {
      let b = n(f),
        _ = ze(E, e, I);
      if (_ && b === "EXDEV" && r.sandboxMayBeOn === !1) {
        (await F(E).catch(() => {}), (T = void 0), await Q(e, t, { ...r, stagingDir: void 0 }, a));
        return;
      }
      let m = B === !0 && _ && le(b, e);
      if (b === void 0 || !(Ge.has(b) || m || (a && !ft.has(b)))) throw f;
      if (await vt(f, E, e, a)) {
        ((T = void 0), await Q(e, t, r, !0));
        return;
      }
      await ie(E);
    }
  } catch (E) {
    if (T !== void 0 && !v) await F(T).catch(() => {});
    throw E;
  }
}
export { sn, me, No, Mo, an, Fr };
