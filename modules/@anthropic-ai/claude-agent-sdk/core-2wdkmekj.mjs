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
import { n, rs, i, $t } from "./core-8et0tpj6.mjs";
import { an, Fr } from "./core-ayx7fzcv.mjs";
import { Dr, Q } from "./core-71mfk7xy.mjs";
import { AsyncLocalStorage as k } from "async_hooks";
import { constants as y } from "fs";
import {
  appendFile as E,
  copyFile as S,
  lstat as P,
  mkdir as O,
  open as w,
  readdir as p,
  readFile as l,
  stat as u,
  unlink as B,
  writeFile as g,
} from "fs/promises";
i();
class F {
  async read(e, t) {
    if (t?.regularOnly !== !0) return l(e, "utf8");
    if ((await u(e)).isFile()) {
      try {
        return await l(e, { encoding: "utf8", flag: y.O_RDONLY | Dr });
      } catch (r) {
        if (!rs(r) || r.code !== "EAGAIN" || r.syscall !== "open") throw r;
      }
      if ((await u(e)).isFile()) return l(e, "utf8");
    }
    throw Object.assign(Error("ENXIO: not a regular file"), { code: "ENXIO", path: e });
  }
  readBytes(e) {
    return l(e);
  }
  write(e, t, r) {
    return g(e, t, { encoding: "utf8", mode: r });
  }
  async mkdir(e, t, r = !0) {
    try {
      await O(e, { recursive: r, mode: t });
    } catch (o) {
      if (n(o) !== "EEXIST") throw o;
    }
  }
  atomicWrite(e, t, r, o) {
    return o?.refuseLinks === !0 ? Fr(e, t, { mode: r, refuseLinks: !0 }) : an(e, t, r);
  }
  delete(e) {
    return B(e);
  }
  list(e) {
    return p(e);
  }
  append(e, t, r) {
    return E(e, t, { encoding: "utf8", mode: r });
  }
  writeExclusive(e, t, r) {
    return g(e, t, { encoding: "utf8", flag: "wx", mode: r });
  }
  writeBytesExclusive(e, t, r) {
    return g(e, t, { flag: "wx", mode: r });
  }
  copy(e, t) {
    return S(e, t);
  }
  async stat(e) {
    return { mtimeMs: (await u(e)).mtimeMs };
  }
  async lstat(e) {
    try {
      let t = await P(e);
      return {
        isSymbolicLink: t.isSymbolicLink(),
        isFile: t.isFile(),
        isDirectory: t.isDirectory(),
        mtimeMs: t.mtimeMs,
        nlink: t.nlink,
        size: t.size,
      };
    } catch (t) {
      if (n(t) === "ENOENT") return;
      throw t;
    }
  }
  async listEntries(e) {
    return (await p(e, { withFileTypes: !0 })).map((r) => ({
      name: r.name,
      isDirectory: r.isDirectory(),
      isFile: r.isFile(),
    }));
  }
  async readRange(e, t, r) {
    (c("readRange", "offset", t), c("readRange", "length", r));
    let o = await w(e, "r");
    try {
      return await h(o, t, r);
    } finally {
      await o.close();
    }
  }
  async readTail(e, t, r) {
    c("readTail", "maxBytes", t);
    let o = r?.noFollow ? y.O_RDONLY | Q : "r",
      s = r?.noFollow === !0 && r.recheckName === !0 && Q === 0,
      a = await w(e, o);
    try {
      let m = s ? await a.stat({ bigint: !0 }) : await a.stat();
      if (r?.noFollow && !m.isFile())
        throw Object.assign(Error("ENXIO: not a regular file"), {
          code: "ENXIO",
          path: e,
          isFIFO: m.isFIFO(),
        });
      let d = s ? await N(e, m) : "the opened file";
      if (d === "a link")
        throw Object.assign(Error("ELOOP: refusing a link or other special file"), {
          code: "ELOOP",
          path: e,
        });
      if (d === "another file")
        throw Object.assign(Error("EAGAIN: the name changed during the read; read again"), {
          code: "EAGAIN",
          path: e,
        });
      let f = Number(m.size),
        b = Math.min(t, f);
      return await h(a, f - b, b);
    } finally {
      await a.close();
    }
  }
}
async function N(e, t) {
  try {
    let r = await P(e, { bigint: !0 });
    if (!r.isFile()) return "a link";
    return $t(r, t) ? "another file" : "the opened file";
  } catch (r) {
    if (n(r) === "ENOENT") return "another file";
    throw r;
  }
}
function c(e, t, r) {
  if (!Number.isInteger(r) || r < 0)
    throw RangeError(`${e}: ${t} must be a non-negative integer, got ${r}`);
}
async function h(e, t, r) {
  if (r === 0) return Buffer.alloc(0);
  let o = Buffer.alloc(r),
    s = 0;
  while (s < r) {
    let { bytesRead: a } = await e.read(o, s, r - s, t + s);
    if (a === 0) break;
    s += a;
  }
  return s === r ? o : Buffer.from(o.subarray(0, s));
}
var v = new k();
function qt() {
  return v.getStore() ?? new F();
}
export { qt };
