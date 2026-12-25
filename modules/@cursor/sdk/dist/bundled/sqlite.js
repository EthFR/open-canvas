// @bun
var rE = Object.defineProperty;
var nE = (t) => t;
function eE(t, r) {
  this[t] = nE.bind(null, r);
}
var sE = (t, r) => {
  for (var e in r) rE(t, e, { get: r[e], enumerable: !0, configurable: !0, set: eE.bind(r, e) });
};
var p = (t, r, e) => () => {
  if (t)
    try {
      r = t((t = 0));
    } catch (s) {
      e = [s];
    }
  if (e) throw e[0];
  return r;
};
function N(t, r) {
  if (!t) throw Error(r);
}
function ui(t) {
  if (typeof t !== "number") throw Error("invalid int 32: " + typeof t);
  if (!Number.isInteger(t) || t > uE || t < cE) throw Error("invalid int 32: " + t);
}
function $h(t) {
  if (typeof t !== "number") throw Error("invalid uint 32: " + typeof t);
  if (!Number.isInteger(t) || t > aE || t < 0) throw Error("invalid uint 32: " + t);
}
function ag(t) {
  if (typeof t !== "number") throw Error("invalid float 32: " + typeof t);
  if (!Number.isFinite(t)) return;
  if (t > iE || t < oE) throw Error("invalid float 32: " + t);
}
var iE = 340282346638528860000000000000000000000,
  oE = -340282346638528860000000000000000000000,
  aE = 4294967295,
  uE = 2147483647,
  cE = -2147483648;
function lE(t) {
  let r = t[ug];
  if (r) return r;
  let e = fw.get(t);
  if (!e) return;
  let s = pw(
    e.typeName,
    e.values.map((i) => ({ no: i.no, name: i.name, localName: t[i.no] })),
    e.opt,
  );
  return ((t[ug] = s), fw.delete(t), s);
}
function Ay(t) {
  let r = lE(t);
  return (N(r, "missing enum type on enum object"), r);
}
function dw(t, r, e, s) {
  if ((fw.set(t, { typeName: r, values: e, opt: s }), t[ug] !== void 0)) delete t[ug];
}
function pw(t, r, e) {
  let s = Object.create(null),
    i = Object.create(null),
    o = [];
  for (let a of r) {
    let u = Oy(a);
    (o.push(u), (s[a.name] = u), (i[a.no] = u));
  }
  return {
    typeName: t,
    values: o,
    findName(a) {
      return s[a];
    },
    findNumber(a) {
      return i[a];
    },
  };
}
function ky(t, r, e) {
  let s = {};
  for (let i of r) {
    let o = Oy(i);
    ((s[o.localName] = o.no), (s[o.no] = o.localName));
  }
  return (dw(s, t, r, e), s);
}
function Oy(t) {
  if ("localName" in t) return t;
  return Object.assign(Object.assign({}, t), { localName: t.name });
}
var ug, fw;
var hw = p(() => {
  ((ug = Symbol("@bufbuild/protobuf/enum-type")), (fw = new WeakMap()));
});
class m {
  equals(t) {
    return this.getType().runtime.util.equals(this.getType(), this, t);
  }
  clone() {
    return this.getType().runtime.util.clone(this);
  }
  fromBinary(t, r) {
    let e = this.getType(),
      s = e.runtime.bin,
      i = s.makeReadOptions(r);
    return (s.readMessage(this, i.readerFactory(t), t.byteLength, i), this);
  }
  fromJson(t, r) {
    let e = this.getType(),
      s = e.runtime.json,
      i = s.makeReadOptions(r);
    return (s.readMessage(e, t, i, this), this);
  }
  fromJsonString(t, r) {
    let e;
    try {
      e = JSON.parse(t);
    } catch (s) {
      throw Error(
        `cannot decode ${this.getType().typeName} from JSON: ${s instanceof Error ? s.message : String(s)}`,
      );
    }
    return this.fromJson(e, r);
  }
  toBinary(t) {
    let r = this.getType(),
      e = r.runtime.bin,
      s = e.makeWriteOptions(t),
      i = s.writerFactory();
    return (e.writeMessage(this, i, s), i.finish());
  }
  toJson(t) {
    let r = this.getType(),
      e = r.runtime.json,
      s = e.makeWriteOptions(t);
    return e.writeMessage(this, s);
  }
  toJsonString(t) {
    var r;
    let e = this.toJson(t);
    return JSON.stringify(
      e,
      null,
      (r = t === null || t === void 0 ? void 0 : t.prettySpaces) !== null && r !== void 0 ? r : 0,
    );
  }
  toJSON() {
    return this.toJson({ emitDefaultValues: !0 });
  }
  getType() {
    return Object.getPrototypeOf(this).constructor;
  }
}
function Ly(t, r, e, s) {
  var i;
  let o =
      (i = s === null || s === void 0 ? void 0 : s.localName) !== null && i !== void 0
        ? i
        : r.substring(r.lastIndexOf(".") + 1),
    a = {
      [o]: function (u) {
        (t.util.initFields(this), t.util.initPartial(u, this));
      },
    }[o];
  return (
    Object.setPrototypeOf(a.prototype, new m()),
    Object.assign(a, {
      runtime: t,
      typeName: r,
      fields: t.util.newFieldList(e),
      fromBinary(u, l) {
        return new a().fromBinary(u, l);
      },
      fromJson(u, l) {
        return new a().fromJson(u, l);
      },
      fromJsonString(u, l) {
        return new a().fromJsonString(u, l);
      },
      equals(u, l) {
        return t.util.equals(a, u, l);
      },
    }),
    a
  );
}
var $y = () => {};
function Dy() {
  let t = 0,
    r = 0;
  for (let s = 0; s < 28; s += 7) {
    let i = this.buf[this.pos++];
    if (((t |= (i & 127) << s), (i & 128) == 0)) return (this.assertBounds(), [t, r]);
  }
  let e = this.buf[this.pos++];
  if (((t |= (e & 15) << 28), (r = (e & 112) >> 4), (e & 128) == 0))
    return (this.assertBounds(), [t, r]);
  for (let s = 3; s <= 31; s += 7) {
    let i = this.buf[this.pos++];
    if (((r |= (i & 127) << s), (i & 128) == 0)) return (this.assertBounds(), [t, r]);
  }
  throw Error("invalid varint");
}
function lg(t, r, e) {
  for (let o = 0; o < 28; o = o + 7) {
    let a = t >>> o,
      u = !(a >>> 7 == 0 && r == 0),
      l = (u ? a | 128 : a) & 255;
    if ((e.push(l), !u)) return;
  }
  let s = ((t >>> 28) & 15) | ((r & 7) << 4),
    i = r >> 3 != 0;
  if ((e.push((i ? s | 128 : s) & 255), !i)) return;
  for (let o = 3; o < 31; o = o + 7) {
    let a = r >>> o,
      u = a >>> 7 != 0,
      l = (u ? a | 128 : a) & 255;
    if ((e.push(l), !u)) return;
  }
  e.push((r >>> 31) & 1);
}
function gw(t) {
  let r = t[0] === "-";
  if (r) t = t.slice(1);
  let e = 1e6,
    s = 0,
    i = 0;
  function o(a, u) {
    let l = Number(t.slice(a, u));
    if (((i *= e), (s = s * e + l), s >= cg)) ((i = i + ((s / cg) | 0)), (s = s % cg));
  }
  return (o(-24, -18), o(-18, -12), o(-12, -6), o(-6), r ? Uy(s, i) : yw(s, i));
}
function Cy(t, r) {
  let e = yw(t, r),
    s = e.hi & 2147483648;
  if (s) e = Uy(e.lo, e.hi);
  let i = ww(e.lo, e.hi);
  return s ? "-" + i : i;
}
function ww(t, r) {
  if ((({ lo: t, hi: r } = mE(t, r)), r <= 2097151)) return String(cg * r + t);
  let e = t & 16777215,
    s = ((t >>> 24) | (r << 8)) & 16777215,
    i = (r >> 16) & 65535,
    o = e + s * 6777216 + i * 6710656,
    a = s + i * 8147497,
    u = i * 2,
    l = 1e7;
  if (o >= l) ((a += Math.floor(o / l)), (o %= l));
  if (a >= l) ((u += Math.floor(a / l)), (a %= l));
  return u.toString() + Ry(a) + Ry(o);
}
function mE(t, r) {
  return { lo: t >>> 0, hi: r >>> 0 };
}
function yw(t, r) {
  return { lo: t | 0, hi: r | 0 };
}
function Uy(t, r) {
  if (((r = ~r), t)) t = ~t + 1;
  else r += 1;
  return yw(t, r);
}
function Jw(t, r) {
  if (t >= 0) {
    while (t > 127) (r.push((t & 127) | 128), (t = t >>> 7));
    r.push(t);
  } else {
    for (let e = 0; e < 9; e++) (r.push((t & 127) | 128), (t = t >> 7));
    r.push(1);
  }
}
function Fy() {
  let t = this.buf[this.pos++],
    r = t & 127;
  if ((t & 128) == 0) return (this.assertBounds(), r);
  if (((t = this.buf[this.pos++]), (r |= (t & 127) << 7), (t & 128) == 0))
    return (this.assertBounds(), r);
  if (((t = this.buf[this.pos++]), (r |= (t & 127) << 14), (t & 128) == 0))
    return (this.assertBounds(), r);
  if (((t = this.buf[this.pos++]), (r |= (t & 127) << 21), (t & 128) == 0))
    return (this.assertBounds(), r);
  ((t = this.buf[this.pos++]), (r |= (t & 15) << 28));
  for (let e = 5; (t & 128) !== 0 && e < 10; e++) t = this.buf[this.pos++];
  if ((t & 128) != 0) throw Error("invalid varint");
  return (this.assertBounds(), r >>> 0);
}
var cg = 4294967296,
  Ry = (t) => {
    let r = String(t);
    return "0000000".slice(r.length) + r;
  };
function fE() {
  let t = new DataView(new ArrayBuffer(8));
  if (
    typeof BigInt === "function" &&
    typeof t.getBigInt64 === "function" &&
    typeof t.getBigUint64 === "function" &&
    typeof t.setBigInt64 === "function" &&
    typeof t.setBigUint64 === "function" &&
    (typeof process != "object" ||
      typeof process.env != "object" ||
      process.env.BUF_BIGINT_DISABLE !== "1")
  ) {
    let i = BigInt("-9223372036854775808"),
      o = BigInt("9223372036854775807"),
      a = BigInt("0"),
      u = BigInt("18446744073709551615");
    return {
      zero: BigInt(0),
      supported: !0,
      parse(l) {
        let g = typeof l == "bigint" ? l : BigInt(l);
        if (g > o || g < i) throw Error(`int64 invalid: ${l}`);
        return g;
      },
      uParse(l) {
        let g = typeof l == "bigint" ? l : BigInt(l);
        if (g > u || g < a) throw Error(`uint64 invalid: ${l}`);
        return g;
      },
      enc(l) {
        return (t.setBigInt64(0, this.parse(l), !0), { lo: t.getInt32(0, !0), hi: t.getInt32(4, !0) });
      },
      uEnc(l) {
        return (t.setBigInt64(0, this.uParse(l), !0), { lo: t.getInt32(0, !0), hi: t.getInt32(4, !0) });
      },
      dec(l, g) {
        return (t.setInt32(0, l, !0), t.setInt32(4, g, !0), t.getBigInt64(0, !0));
      },
      uDec(l, g) {
        return (t.setInt32(0, l, !0), t.setInt32(4, g, !0), t.getBigUint64(0, !0));
      },
    };
  }
  let e = (i) => N(/^-?[0-9]+$/.test(i), `int64 invalid: ${i}`),
    s = (i) => N(/^[0-9]+$/.test(i), `uint64 invalid: ${i}`);
  return {
    zero: "0",
    supported: !1,
    parse(i) {
      if (typeof i != "string") i = i.toString();
      return (e(i), i);
    },
    uParse(i) {
      if (typeof i != "string") i = i.toString();
      return (s(i), i);
    },
    enc(i) {
      if (typeof i != "string") i = i.toString();
      return (e(i), gw(i));
    },
    uEnc(i) {
      if (typeof i != "string") i = i.toString();
      return (s(i), gw(i));
    },
    dec(i, o) {
      return Cy(i, o);
    },
    uDec(i, o) {
      return ww(i, o);
    },
  };
}
var S;
var Pr = p(() => {
  S = fE();
});
var h, rt;
var Nr = p(() => {
  (function (t) {
    ((t[(t.DOUBLE = 1)] = "DOUBLE"),
      (t[(t.FLOAT = 2)] = "FLOAT"),
      (t[(t.INT64 = 3)] = "INT64"),
      (t[(t.UINT64 = 4)] = "UINT64"),
      (t[(t.INT32 = 5)] = "INT32"),
      (t[(t.FIXED64 = 6)] = "FIXED64"),
      (t[(t.FIXED32 = 7)] = "FIXED32"),
      (t[(t.BOOL = 8)] = "BOOL"),
      (t[(t.STRING = 9)] = "STRING"),
      (t[(t.BYTES = 12)] = "BYTES"),
      (t[(t.UINT32 = 13)] = "UINT32"),
      (t[(t.SFIXED32 = 15)] = "SFIXED32"),
      (t[(t.SFIXED64 = 16)] = "SFIXED64"),
      (t[(t.SINT32 = 17)] = "SINT32"),
      (t[(t.SINT64 = 18)] = "SINT64"));
  })(h || (h = {}));
  (function (t) {
    ((t[(t.BIGINT = 0)] = "BIGINT"), (t[(t.STRING = 1)] = "STRING"));
  })(rt || (rt = {}));
});
function jt(t, r, e) {
  if (r === e) return !0;
  if (t == h.BYTES) {
    if (!(r instanceof Uint8Array) || !(e instanceof Uint8Array)) return !1;
    if (r.length !== e.length) return !1;
    for (let s = 0; s < r.length; s++) if (r[s] !== e[s]) return !1;
    return !0;
  }
  switch (t) {
    case h.UINT64:
    case h.FIXED64:
    case h.INT64:
    case h.SFIXED64:
    case h.SINT64:
      return r == e;
  }
  return !1;
}
function lt(t, r) {
  switch (t) {
    case h.BOOL:
      return !1;
    case h.UINT64:
    case h.FIXED64:
    case h.INT64:
    case h.SFIXED64:
    case h.SINT64:
      return r == 0 ? S.zero : "0";
    case h.DOUBLE:
    case h.FLOAT:
      return 0;
    case h.BYTES:
      return new Uint8Array(0);
    case h.STRING:
      return "";
    default:
      return 0;
  }
}
function mg(t, r) {
  switch (t) {
    case h.BOOL:
      return r === !1;
    case h.STRING:
      return r === "";
    case h.BYTES:
      return r instanceof Uint8Array && !r.byteLength;
    default:
      return r == 0;
  }
}
var Tr = p(() => {
  Pr();
  Nr();
});
class xw {
  constructor(t) {
    ((this.stack = []),
      (this.textEncoder = t !== null && t !== void 0 ? t : new TextEncoder()),
      (this.chunks = []),
      (this.buf = []));
  }
  finish() {
    this.chunks.push(new Uint8Array(this.buf));
    let t = 0;
    for (let s = 0; s < this.chunks.length; s++) t += this.chunks[s].length;
    let r = new Uint8Array(t),
      e = 0;
    for (let s = 0; s < this.chunks.length; s++)
      (r.set(this.chunks[s], e), (e += this.chunks[s].length));
    return ((this.chunks = []), r);
  }
  fork() {
    return (
      this.stack.push({ chunks: this.chunks, buf: this.buf }),
      (this.chunks = []),
      (this.buf = []),
      this
    );
  }
  join() {
    let t = this.finish(),
      r = this.stack.pop();
    if (!r) throw Error("invalid state, fork stack empty");
    return ((this.chunks = r.chunks), (this.buf = r.buf), this.uint32(t.byteLength), this.raw(t));
  }
  tag(t, r) {
    return this.uint32(((t << 3) | r) >>> 0);
  }
  raw(t) {
    if (this.buf.length) (this.chunks.push(new Uint8Array(this.buf)), (this.buf = []));
    return (this.chunks.push(t), this);
  }
  uint32(t) {
    $h(t);
    while (t > 127) (this.buf.push((t & 127) | 128), (t = t >>> 7));
    return (this.buf.push(t), this);
  }
  int32(t) {
    return (ui(t), Jw(t, this.buf), this);
  }
  bool(t) {
    return (this.buf.push(t ? 1 : 0), this);
  }
  bytes(t) {
    return (this.uint32(t.byteLength), this.raw(t));
  }
  string(t) {
    let r = this.textEncoder.encode(t);
    return (this.uint32(r.byteLength), this.raw(r));
  }
  float(t) {
    ag(t);
    let r = new Uint8Array(4);
    return (new DataView(r.buffer).setFloat32(0, t, !0), this.raw(r));
  }
  double(t) {
    let r = new Uint8Array(8);
    return (new DataView(r.buffer).setFloat64(0, t, !0), this.raw(r));
  }
  fixed32(t) {
    $h(t);
    let r = new Uint8Array(4);
    return (new DataView(r.buffer).setUint32(0, t, !0), this.raw(r));
  }
  sfixed32(t) {
    ui(t);
    let r = new Uint8Array(4);
    return (new DataView(r.buffer).setInt32(0, t, !0), this.raw(r));
  }
  sint32(t) {
    return (ui(t), (t = ((t << 1) ^ (t >> 31)) >>> 0), Jw(t, this.buf), this);
  }
  sfixed64(t) {
    let r = new Uint8Array(8),
      e = new DataView(r.buffer),
      s = S.enc(t);
    return (e.setInt32(0, s.lo, !0), e.setInt32(4, s.hi, !0), this.raw(r));
  }
  fixed64(t) {
    let r = new Uint8Array(8),
      e = new DataView(r.buffer),
      s = S.uEnc(t);
    return (e.setInt32(0, s.lo, !0), e.setInt32(4, s.hi, !0), this.raw(r));
  }
  int64(t) {
    let r = S.enc(t);
    return (lg(r.lo, r.hi, this.buf), this);
  }
  sint64(t) {
    let r = S.enc(t),
      e = r.hi >> 31,
      s = (r.lo << 1) ^ e,
      i = ((r.hi << 1) | (r.lo >>> 31)) ^ e;
    return (lg(s, i, this.buf), this);
  }
  uint64(t) {
    let r = S.uEnc(t);
    return (lg(r.lo, r.hi, this.buf), this);
  }
}
class Sw {
  constructor(t, r) {
    ((this.varint64 = Dy),
      (this.uint32 = Fy),
      (this.buf = t),
      (this.len = t.length),
      (this.pos = 0),
      (this.view = new DataView(t.buffer, t.byteOffset, t.byteLength)),
      (this.textDecoder = r !== null && r !== void 0 ? r : new TextDecoder()));
  }
  tag() {
    let t = this.uint32(),
      r = t >>> 3,
      e = t & 7;
    if (r <= 0 || e < 0 || e > 5) throw Error("illegal tag: field no " + r + " wire type " + e);
    return [r, e];
  }
  skip(t, r) {
    let e = this.pos;
    switch (t) {
      case L.Varint:
        while (this.buf[this.pos++] & 128);
        break;
      case L.Bit64:
        this.pos += 4;
      case L.Bit32:
        this.pos += 4;
        break;
      case L.LengthDelimited:
        let s = this.uint32();
        this.pos += s;
        break;
      case L.StartGroup:
        for (;;) {
          let [i, o] = this.tag();
          if (o === L.EndGroup) {
            if (r !== void 0 && i !== r) throw Error("invalid end group tag");
            break;
          }
          this.skip(o, i);
        }
        break;
      default:
        throw Error("cant skip wire type " + t);
    }
    return (this.assertBounds(), this.buf.subarray(e, this.pos));
  }
  assertBounds() {
    if (this.pos > this.len) throw RangeError("premature EOF");
  }
  int32() {
    return this.uint32() | 0;
  }
  sint32() {
    let t = this.uint32();
    return (t >>> 1) ^ -(t & 1);
  }
  int64() {
    return S.dec(...this.varint64());
  }
  uint64() {
    return S.uDec(...this.varint64());
  }
  sint64() {
    let [t, r] = this.varint64(),
      e = -(t & 1);
    return ((t = ((t >>> 1) | ((r & 1) << 31)) ^ e), (r = (r >>> 1) ^ e), S.dec(t, r));
  }
  bool() {
    let [t, r] = this.varint64();
    return t !== 0 || r !== 0;
  }
  fixed32() {
    return this.view.getUint32((this.pos += 4) - 4, !0);
  }
  sfixed32() {
    return this.view.getInt32((this.pos += 4) - 4, !0);
  }
  fixed64() {
    return S.uDec(this.sfixed32(), this.sfixed32());
  }
  sfixed64() {
    return S.dec(this.sfixed32(), this.sfixed32());
  }
  float() {
    return this.view.getFloat32((this.pos += 4) - 4, !0);
  }
  double() {
    return this.view.getFloat64((this.pos += 8) - 8, !0);
  }
  bytes() {
    let t = this.uint32(),
      r = this.pos;
    return ((this.pos += t), this.assertBounds(), this.buf.subarray(r, r + t));
  }
  string() {
    return this.textDecoder.decode(this.bytes());
  }
}
var L;
var Ky = p(() => {
  Pr();
  (function (t) {
    ((t[(t.Varint = 0)] = "Varint"),
      (t[(t.Bit64 = 1)] = "Bit64"),
      (t[(t.LengthDelimited = 2)] = "LengthDelimited"),
      (t[(t.StartGroup = 3)] = "StartGroup"),
      (t[(t.EndGroup = 4)] = "EndGroup"),
      (t[(t.Bit32 = 5)] = "Bit32"));
  })(L || (L = {}));
});
function Yy(t, r, e, s) {
  let i;
  return {
    typeName: r,
    extendee: e,
    get field() {
      if (!i) {
        let o = typeof s == "function" ? s() : s;
        ((o.name = r.split(".").pop()),
          (o.jsonName = `[${r}]`),
          (i = t.util.newFieldList([o]).list()[0]));
      }
      return i;
    },
    runtime: t,
  };
}
function fg(t) {
  let r = t.field.localName,
    e = Object.create(null);
  return ((e[r] = dE(t)), [e, () => e[r]]);
}
function dE(t) {
  let r = t.field;
  if (r.repeated) return [];
  if (r.default !== void 0) return r.default;
  switch (r.kind) {
    case "enum":
      return r.T.values[0].no;
    case "scalar":
      return lt(r.T, r.L);
    case "message":
      let e = r.T,
        s = new e();
      return e.fieldWrapper ? e.fieldWrapper.unwrapField(s) : s;
    case "map":
      throw "map fields are not allowed to be extensions";
  }
}
function jy(t, r) {
  if (!r.repeated && (r.kind == "enum" || r.kind == "scalar")) {
    for (let e = t.length - 1; e >= 0; --e) if (t[e].no == r.no) return [t[e]];
    return [];
  }
  return t.filter((e) => e.no === r.no);
}
var dg = p(() => {
  Tr();
});
var Ht, pg, Hy, _w;
var Wy = p(() => {
  ((Ht = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".split("")), (pg = []));
  for (let t = 0; t < Ht.length; t++) pg[Ht[t].charCodeAt(0)] = t;
  pg[45] = Ht.indexOf("+");
  pg[95] = Ht.indexOf("/");
  ((Hy =
    typeof globalThis === "object" && typeof globalThis.Buffer === "function"
      ? globalThis.Buffer
      : void 0),
    (_w = {
      dec(t) {
        let r = (t.length * 3) / 4;
        if (t[t.length - 2] == "=") r -= 2;
        else if (t[t.length - 1] == "=") r -= 1;
        let e = new Uint8Array(r),
          s = 0,
          i = 0,
          o,
          a = 0;
        for (let u = 0; u < t.length; u++) {
          if (((o = pg[t.charCodeAt(u)]), o === void 0))
            switch (t[u]) {
              case "=":
                i = 0;
              case `
`:
              case "\r":
              case "\t":
              case " ":
                continue;
              default:
                throw Error("invalid base64 string.");
            }
          switch (i) {
            case 0:
              ((a = o), (i = 1));
              break;
            case 1:
              ((e[s++] = (a << 2) | ((o & 48) >> 4)), (a = o), (i = 2));
              break;
            case 2:
              ((e[s++] = ((a & 15) << 4) | ((o & 60) >> 2)), (a = o), (i = 3));
              break;
            case 3:
              ((e[s++] = ((a & 3) << 6) | o), (i = 0));
              break;
          }
        }
        if (i == 1) throw Error("invalid base64 string.");
        return e.subarray(0, s);
      },
      enc(t) {
        if (Hy !== void 0 && t instanceof Uint8Array && t.byteLength > 0)
          return Hy.from(t.buffer, t.byteOffset, t.byteLength).toString("base64");
        let r = "",
          e = 0,
          s,
          i = 0;
        for (let o = 0; o < t.length; o++)
          switch (((s = t[o]), e)) {
            case 0:
              ((r += Ht[s >> 2]), (i = (s & 3) << 4), (e = 1));
              break;
            case 1:
              ((r += Ht[i | (s >> 4)]), (i = (s & 15) << 2), (e = 2));
              break;
            case 2:
              ((r += Ht[i | (s >> 6)]), (r += Ht[s & 63]), (e = 0));
              break;
          }
        if (e) {
          if (((r += Ht[i]), (r += "="), e == 1)) r += "=";
        }
        return r;
      },
    }));
});
function Xy(t, r, e) {
  Vy(r, t);
  let s = r.runtime.bin.makeReadOptions(e),
    i = jy(t.getType().runtime.bin.listUnknownFields(t), r.field),
    [o, a] = fg(r);
  for (let u of i) r.runtime.bin.readField(o, s.readerFactory(u.data), r.field, u.wireType, s);
  return a();
}
function zy(t, r, e, s) {
  Vy(r, t);
  let i = r.runtime.bin.makeReadOptions(s),
    o = r.runtime.bin.makeWriteOptions(s);
  if (Ew(t, r)) {
    let g = t
      .getType()
      .runtime.bin.listUnknownFields(t)
      .filter((y) => y.no != r.field.no);
    t.getType().runtime.bin.discardUnknownFields(t);
    for (let y of g) t.getType().runtime.bin.onUnknownField(t, y.no, y.wireType, y.data);
  }
  let a = o.writerFactory(),
    u = r.field;
  if (!u.opt && !u.repeated && (u.kind == "enum" || u.kind == "scalar"))
    u = Object.assign(Object.assign({}, r.field), { opt: !0 });
  r.runtime.bin.writeField(u, e, a, o);
  let l = i.readerFactory(a.finish());
  while (l.pos < l.len) {
    let [g, y] = l.tag(),
      _ = l.skip(y, g);
    t.getType().runtime.bin.onUnknownField(t, g, y, _);
  }
}
function Ew(t, r) {
  let e = t.getType();
  return (
    r.extendee.typeName === e.typeName &&
    !!e.runtime.bin.listUnknownFields(t).find((s) => s.no == r.field.no)
  );
}
function Vy(t, r) {
  N(
    t.extendee.typeName == r.getType().typeName,
    `extension ${t.typeName} can only be applied to message ${t.extendee.typeName}`,
  );
}
var Zy = p(() => {
  dg();
});
function hg(t, r) {
  let e = t.localName;
  if (t.repeated) return r[e].length > 0;
  if (t.oneof) return r[t.oneof.localName].case === e;
  switch (t.kind) {
    case "enum":
    case "scalar":
      if (t.opt || t.req) return r[e] !== void 0;
      if (t.kind == "enum") return r[e] !== t.T.values[0].no;
      return !mg(t.T, r[e]);
    case "message":
      return r[e] !== void 0;
    case "map":
      return Object.keys(r[e]).length > 0;
  }
}
function Bw(t, r) {
  let e = t.localName,
    s = !t.opt && !t.req;
  if (t.repeated) r[e] = [];
  else if (t.oneof) r[t.oneof.localName] = { case: void 0 };
  else
    switch (t.kind) {
      case "map":
        r[e] = {};
        break;
      case "enum":
        r[e] = s ? t.T.values[0].no : void 0;
        break;
      case "scalar":
        r[e] = s ? lt(t.T, t.L) : void 0;
        break;
      case "message":
        r[e] = void 0;
        break;
    }
}
var qw = p(() => {
  Tr();
});
function Q(t, r) {
  if (t === null || typeof t != "object") return !1;
  if (!Object.getOwnPropertyNames(m.prototype).every((s) => s in t && typeof t[s] == "function"))
    return !1;
  let e = t.getType();
  if (e === null || typeof e != "function" || !("typeName" in e) || typeof e.typeName != "string")
    return !1;
  return r === void 0 ? !0 : e.typeName == r.typeName;
}
var Rh = () => {};
function gg(t, r) {
  if (Q(r) || !t.fieldWrapper) return r;
  return t.fieldWrapper.wrapField(r);
}
var jb;
var bw = p(() => {
  Nr();
  Rh();
  jb = {
    "google.protobuf.DoubleValue": h.DOUBLE,
    "google.protobuf.FloatValue": h.FLOAT,
    "google.protobuf.Int64Value": h.INT64,
    "google.protobuf.UInt64Value": h.UINT64,
    "google.protobuf.Int32Value": h.INT32,
    "google.protobuf.UInt32Value": h.UINT32,
    "google.protobuf.BoolValue": h.BOOL,
    "google.protobuf.StringValue": h.STRING,
    "google.protobuf.BytesValue": h.BYTES,
  };
});
function pE(t) {
  return t ? Object.assign(Object.assign({}, Gy), t) : Gy;
}
function hE(t) {
  return t ? Object.assign(Object.assign({}, Qy), t) : Qy;
}
function rJ() {
  return {
    makeReadOptions: pE,
    makeWriteOptions: hE,
    readMessage(t, r, e, s) {
      if (r == null || Array.isArray(r) || typeof r != "object")
        throw Error(`cannot decode message ${t.typeName} from JSON: ${Jt(r)}`);
      s = s !== null && s !== void 0 ? s : new t();
      let i = new Map(),
        o = e.typeRegistry;
      for (let [a, u] of Object.entries(r)) {
        let l = t.fields.findJsonName(a);
        if (l) {
          if (l.oneof) {
            if (u === null && l.kind == "scalar") continue;
            let g = i.get(l.oneof);
            if (g !== void 0)
              throw Error(
                `cannot decode message ${t.typeName} from JSON: multiple keys for oneof "${l.oneof.name}" present: "${g}", "${a}"`,
              );
            i.set(l.oneof, a);
          }
          My(s, u, l, e, t);
        } else {
          let g = !1;
          if (
            (o === null || o === void 0 ? void 0 : o.findExtension) &&
            a.startsWith("[") &&
            a.endsWith("]")
          ) {
            let y = o.findExtension(a.substring(1, a.length - 1));
            if (y && y.extendee.typeName == t.typeName) {
              g = !0;
              let [_, q] = fg(y);
              (My(_, u, y.field, e, y), zy(s, y, q(), e));
            }
          }
          if (!g && !e.ignoreUnknownFields)
            throw Error(`cannot decode message ${t.typeName} from JSON: key "${a}" is unknown`);
        }
      }
      return s;
    },
    writeMessage(t, r) {
      let e = t.getType(),
        s = {},
        i;
      try {
        for (i of e.fields.byNumber()) {
          if (!hg(i, t)) {
            if (i.req) throw "required field not set";
            if (!r.emitDefaultValues) continue;
            if (!wE(i)) continue;
          }
          let a = i.oneof ? t[i.oneof.localName].value : t[i.localName],
            u = tJ(i, a, r);
          if (u !== void 0) s[r.useProtoFieldName ? i.name : i.jsonName] = u;
        }
        let o = r.typeRegistry;
        if (o === null || o === void 0 ? void 0 : o.findExtensionFor)
          for (let a of e.runtime.bin.listUnknownFields(t)) {
            let u = o.findExtensionFor(e.typeName, a.no);
            if (u && Ew(t, u)) {
              let l = Xy(t, u, r),
                g = tJ(u.field, l, r);
              if (g !== void 0) s[u.field.jsonName] = g;
            }
          }
      } catch (o) {
        let a = i
            ? `cannot encode field ${e.typeName}.${i.name} to JSON`
            : `cannot encode message ${e.typeName} to JSON`,
          u = o instanceof Error ? o.message : String(o);
        throw Error(a + (u.length > 0 ? `: ${u}` : ""));
      }
      return s;
    },
    readScalar(t, r, e) {
      return Dh(t, r, e !== null && e !== void 0 ? e : rt.BIGINT, !0);
    },
    writeScalar(t, r, e) {
      if (r === void 0) return;
      if (e || mg(t, r)) return yg(t, r);
      return;
    },
    debug: Jt,
  };
}
function Jt(t) {
  if (t === null) return "null";
  switch (typeof t) {
    case "object":
      return Array.isArray(t) ? "array" : "object";
    case "string":
      return t.length > 100 ? "string" : `"${t.split('"').join('\\"')}"`;
    default:
      return String(t);
  }
}
function My(t, r, e, s, i) {
  let o = e.localName;
  if (e.repeated) {
    if ((N(e.kind != "map"), r === null)) return;
    if (!Array.isArray(r))
      throw Error(`cannot decode field ${i.typeName}.${e.name} from JSON: ${Jt(r)}`);
    let a = t[o];
    for (let u of r) {
      if (u === null) throw Error(`cannot decode field ${i.typeName}.${e.name} from JSON: ${Jt(u)}`);
      switch (e.kind) {
        case "message":
          a.push(e.T.fromJson(u, s));
          break;
        case "enum":
          let l = Iw(e.T, u, s.ignoreUnknownFields, !0);
          if (l !== wg) a.push(l);
          break;
        case "scalar":
          try {
            a.push(Dh(e.T, u, e.L, !0));
          } catch (g) {
            let y = `cannot decode field ${i.typeName}.${e.name} from JSON: ${Jt(u)}`;
            if (g instanceof Error && g.message.length > 0) y += `: ${g.message}`;
            throw Error(y);
          }
          break;
      }
    }
  } else if (e.kind == "map") {
    if (r === null) return;
    if (typeof r != "object" || Array.isArray(r))
      throw Error(`cannot decode field ${i.typeName}.${e.name} from JSON: ${Jt(r)}`);
    let a = t[o];
    for (let [u, l] of Object.entries(r)) {
      if (l === null)
        throw Error(`cannot decode field ${i.typeName}.${e.name} from JSON: map value null`);
      let g;
      try {
        g = gE(e.K, u);
      } catch (y) {
        let _ = `cannot decode map key for field ${i.typeName}.${e.name} from JSON: ${Jt(r)}`;
        if (y instanceof Error && y.message.length > 0) _ += `: ${y.message}`;
        throw Error(_);
      }
      switch (e.V.kind) {
        case "message":
          a[g] = e.V.T.fromJson(l, s);
          break;
        case "enum":
          let y = Iw(e.V.T, l, s.ignoreUnknownFields, !0);
          if (y !== wg) a[g] = y;
          break;
        case "scalar":
          try {
            a[g] = Dh(e.V.T, l, rt.BIGINT, !0);
          } catch (_) {
            let q = `cannot decode map value for field ${i.typeName}.${e.name} from JSON: ${Jt(r)}`;
            if (_ instanceof Error && _.message.length > 0) q += `: ${_.message}`;
            throw Error(q);
          }
          break;
      }
    }
  } else {
    if (e.oneof) ((t = t[e.oneof.localName] = { case: o }), (o = "value"));
    switch (e.kind) {
      case "message":
        let a = e.T;
        if (r === null && a.typeName != "google.protobuf.Value") return;
        let u = t[o];
        if (Q(u)) u.fromJson(r, s);
        else if (((t[o] = u = a.fromJson(r, s)), a.fieldWrapper && !e.oneof))
          t[o] = a.fieldWrapper.unwrapField(u);
        break;
      case "enum":
        let l = Iw(e.T, r, s.ignoreUnknownFields, !1);
        switch (l) {
          case Jg:
            Bw(e, t);
            break;
          case wg:
            break;
          default:
            t[o] = l;
            break;
        }
        break;
      case "scalar":
        try {
          let g = Dh(e.T, r, e.L, !1);
          switch (g) {
            case Jg:
              Bw(e, t);
              break;
            default:
              t[o] = g;
              break;
          }
        } catch (g) {
          let y = `cannot decode field ${i.typeName}.${e.name} from JSON: ${Jt(r)}`;
          if (g instanceof Error && g.message.length > 0) y += `: ${g.message}`;
          throw Error(y);
        }
        break;
    }
  }
}
function gE(t, r) {
  if (t === h.BOOL)
    switch (r) {
      case "true":
        r = !0;
        break;
      case "false":
        r = !1;
        break;
    }
  return Dh(t, r, rt.BIGINT, !0).toString();
}
function Dh(t, r, e, s) {
  if (r === null) {
    if (s) return lt(t, e);
    return Jg;
  }
  switch (t) {
    case h.DOUBLE:
    case h.FLOAT:
      if (r === "NaN") return Number.NaN;
      if (r === "Infinity") return Number.POSITIVE_INFINITY;
      if (r === "-Infinity") return Number.NEGATIVE_INFINITY;
      if (r === "") break;
      if (typeof r == "string" && r.trim().length !== r.length) break;
      if (typeof r != "string" && typeof r != "number") break;
      let i = Number(r);
      if (Number.isNaN(i)) break;
      if (!Number.isFinite(i)) break;
      if (t == h.FLOAT) ag(i);
      return i;
    case h.INT32:
    case h.FIXED32:
    case h.SFIXED32:
    case h.SINT32:
    case h.UINT32:
      let o;
      if (typeof r == "number") o = r;
      else if (typeof r == "string" && r.length > 0) {
        if (r.trim().length === r.length) o = Number(r);
      }
      if (o === void 0) break;
      if (t == h.UINT32 || t == h.FIXED32) $h(o);
      else ui(o);
      return o;
    case h.INT64:
    case h.SFIXED64:
    case h.SINT64:
      if (typeof r != "number" && typeof r != "string") break;
      let a = S.parse(r);
      return e ? a.toString() : a;
    case h.FIXED64:
    case h.UINT64:
      if (typeof r != "number" && typeof r != "string") break;
      let u = S.uParse(r);
      return e ? u.toString() : u;
    case h.BOOL:
      if (typeof r !== "boolean") break;
      return r;
    case h.STRING:
      if (typeof r !== "string") break;
      try {
        encodeURIComponent(r);
      } catch (l) {
        throw Error("invalid UTF8");
      }
      return r;
    case h.BYTES:
      if (r === "") return new Uint8Array(0);
      if (typeof r !== "string") break;
      return _w.dec(r);
  }
  throw Error();
}
function Iw(t, r, e, s) {
  if (r === null) {
    if (t.typeName == "google.protobuf.NullValue") return 0;
    return s ? t.values[0].no : Jg;
  }
  switch (typeof r) {
    case "number":
      if (Number.isInteger(r)) return r;
      break;
    case "string":
      let i = t.findName(r);
      if (i !== void 0) return i.no;
      if (e) return wg;
      break;
  }
  throw Error(`cannot decode enum ${t.typeName} from JSON: ${Jt(r)}`);
}
function wE(t) {
  if (t.repeated || t.kind == "map") return !0;
  if (t.oneof) return !1;
  if (t.kind == "message") return !1;
  if (t.opt || t.req) return !1;
  return !0;
}
function tJ(t, r, e) {
  if (t.kind == "map") {
    N(typeof r == "object" && r != null);
    let s = {},
      i = Object.entries(r);
    switch (t.V.kind) {
      case "scalar":
        for (let [a, u] of i) s[a.toString()] = yg(t.V.T, u);
        break;
      case "message":
        for (let [a, u] of i) s[a.toString()] = u.toJson(e);
        break;
      case "enum":
        let o = t.V.T;
        for (let [a, u] of i) s[a.toString()] = Pw(o, u, e.enumAsInteger);
        break;
    }
    return e.emitDefaultValues || i.length > 0 ? s : void 0;
  }
  if (t.repeated) {
    N(Array.isArray(r));
    let s = [];
    switch (t.kind) {
      case "scalar":
        for (let i = 0; i < r.length; i++) s.push(yg(t.T, r[i]));
        break;
      case "enum":
        for (let i = 0; i < r.length; i++) s.push(Pw(t.T, r[i], e.enumAsInteger));
        break;
      case "message":
        for (let i = 0; i < r.length; i++) s.push(r[i].toJson(e));
        break;
    }
    return e.emitDefaultValues || s.length > 0 ? s : void 0;
  }
  switch (t.kind) {
    case "scalar":
      return yg(t.T, r);
    case "enum":
      return Pw(t.T, r, e.enumAsInteger);
    case "message":
      return gg(t.T, r).toJson(e);
  }
}
function Pw(t, r, e) {
  var s;
  if ((N(typeof r == "number"), t.typeName == "google.protobuf.NullValue")) return null;
  if (e) return r;
  let i = t.findNumber(r);
  return (s = i === null || i === void 0 ? void 0 : i.name) !== null && s !== void 0 ? s : r;
}
function yg(t, r) {
  switch (t) {
    case h.INT32:
    case h.SFIXED32:
    case h.SINT32:
    case h.FIXED32:
    case h.UINT32:
      return (N(typeof r == "number"), r);
    case h.FLOAT:
    case h.DOUBLE:
      if ((N(typeof r == "number"), Number.isNaN(r))) return "NaN";
      if (r === Number.POSITIVE_INFINITY) return "Infinity";
      if (r === Number.NEGATIVE_INFINITY) return "-Infinity";
      return r;
    case h.STRING:
      return (N(typeof r == "string"), r);
    case h.BOOL:
      return (N(typeof r == "boolean"), r);
    case h.UINT64:
    case h.FIXED64:
    case h.INT64:
    case h.SFIXED64:
    case h.SINT64:
      return (N(typeof r == "bigint" || typeof r == "string" || typeof r == "number"), r.toString());
    case h.BYTES:
      return (N(r instanceof Uint8Array), _w.enc(r));
  }
}
var Gy, Qy, Jg, wg;
var nJ = p(() => {
  Pr();
  Wy();
  dg();
  Zy();
  qw();
  bw();
  Tr();
  Tr();
  Nr();
  Rh();
  ((Gy = { ignoreUnknownFields: !1 }),
    (Qy = { emitDefaultValues: !1, enumAsInteger: !1, useProtoFieldName: !1, prettySpaces: 0 }));
  ((Jg = Symbol()), (wg = Symbol()));
});
function yE(t) {
  return t ? Object.assign(Object.assign({}, eJ), t) : eJ;
}
function JE(t) {
  return t ? Object.assign(Object.assign({}, sJ), t) : sJ;
}
function uJ() {
  return {
    makeReadOptions: yE,
    makeWriteOptions: JE,
    listUnknownFields(t) {
      var r;
      return (r = t[ci]) !== null && r !== void 0 ? r : [];
    },
    discardUnknownFields(t) {
      delete t[ci];
    },
    writeUnknownFields(t, r) {
      let s = t[ci];
      if (s) for (let i of s) r.tag(i.no, i.wireType).raw(i.data);
    },
    onUnknownField(t, r, e, s) {
      let i = t;
      if (!Array.isArray(i[ci])) i[ci] = [];
      i[ci].push({ no: r, wireType: e, data: s });
    },
    readMessage(t, r, e, s, i) {
      let o = t.getType(),
        a = i ? r.len : r.pos + e,
        u,
        l;
      while (r.pos < a) {
        if ((([u, l] = r.tag()), i === !0 && l == L.EndGroup)) break;
        let g = o.fields.find(u);
        if (!g) {
          let y = r.skip(l, u);
          if (s.readUnknownFields) this.onUnknownField(t, u, l, y);
          continue;
        }
        iJ(t, r, g, l, s);
      }
      if (i && (l != L.EndGroup || u !== e)) throw Error("invalid end group tag");
    },
    readField: iJ,
    writeMessage(t, r, e) {
      let s = t.getType();
      for (let i of s.fields.byNumber()) {
        if (!hg(i, t)) {
          if (i.req)
            throw Error(`cannot encode field ${s.typeName}.${i.name} to binary: required field not set`);
          continue;
        }
        let o = i.oneof ? t[i.oneof.localName].value : t[i.localName];
        oJ(i, o, r, e);
      }
      if (e.writeUnknownFields) this.writeUnknownFields(t, r);
      return r;
    },
    writeField(t, r, e, s) {
      if (r === void 0) return;
      oJ(t, r, e, s);
    },
  };
}
function iJ(t, r, e, s, i) {
  let { repeated: o, localName: a } = e;
  if (e.oneof) {
    if (((t = t[e.oneof.localName]), t.case != a)) delete t.value;
    ((t.case = a), (a = "value"));
  }
  switch (e.kind) {
    case "scalar":
    case "enum":
      let u = e.kind == "enum" ? h.INT32 : e.T,
        l = Sg;
      if (e.kind == "scalar" && e.L > 0) l = SE;
      if (o) {
        let q = t[a];
        if (s == L.LengthDelimited && u != h.STRING && u != h.BYTES) {
          let I = r.uint32() + r.pos;
          while (r.pos < I) q.push(l(r, u));
        } else q.push(l(r, u));
      } else t[a] = l(r, u);
      break;
    case "message":
      let g = e.T;
      if (o) t[a].push(xg(r, new g(), i, e));
      else if (Q(t[a])) xg(r, t[a], i, e);
      else if (((t[a] = xg(r, new g(), i, e)), g.fieldWrapper && !e.oneof && !e.repeated))
        t[a] = g.fieldWrapper.unwrapField(t[a]);
      break;
    case "map":
      let [y, _] = xE(e, r, i);
      t[a][y] = _;
      break;
  }
}
function xg(t, r, e, s) {
  let i = r.getType().runtime.bin,
    o = s === null || s === void 0 ? void 0 : s.delimited;
  return (i.readMessage(r, t, o ? s.no : t.uint32(), e, o), r);
}
function xE(t, r, e) {
  let s = r.uint32(),
    i = r.pos + s,
    o,
    a;
  while (r.pos < i) {
    let [u] = r.tag();
    switch (u) {
      case 1:
        o = Sg(r, t.K);
        break;
      case 2:
        switch (t.V.kind) {
          case "scalar":
            a = Sg(r, t.V.T);
            break;
          case "enum":
            a = r.int32();
            break;
          case "message":
            a = xg(r, new t.V.T(), e, void 0);
            break;
        }
        break;
    }
  }
  if (o === void 0) o = lt(t.K, rt.BIGINT);
  if (typeof o != "string" && typeof o != "number") o = o.toString();
  if (a === void 0)
    switch (t.V.kind) {
      case "scalar":
        a = lt(t.V.T, rt.BIGINT);
        break;
      case "enum":
        a = t.V.T.values[0].no;
        break;
      case "message":
        a = new t.V.T();
        break;
    }
  return [o, a];
}
function SE(t, r) {
  let e = Sg(t, r);
  return typeof e == "bigint" ? e.toString() : e;
}
function Sg(t, r) {
  switch (r) {
    case h.STRING:
      return t.string();
    case h.BOOL:
      return t.bool();
    case h.DOUBLE:
      return t.double();
    case h.FLOAT:
      return t.float();
    case h.INT32:
      return t.int32();
    case h.INT64:
      return t.int64();
    case h.UINT64:
      return t.uint64();
    case h.FIXED64:
      return t.fixed64();
    case h.BYTES:
      return t.bytes();
    case h.FIXED32:
      return t.fixed32();
    case h.SFIXED32:
      return t.sfixed32();
    case h.SFIXED64:
      return t.sfixed64();
    case h.SINT64:
      return t.sint64();
    case h.UINT32:
      return t.uint32();
    case h.SINT32:
      return t.sint32();
  }
}
function oJ(t, r, e, s) {
  N(r !== void 0);
  let i = t.repeated;
  switch (t.kind) {
    case "scalar":
    case "enum":
      let o = t.kind == "enum" ? h.INT32 : t.T;
      if (i)
        if ((N(Array.isArray(r)), t.packed)) EE(e, o, t.no, r);
        else for (let a of r) Ch(e, o, t.no, a);
      else Ch(e, o, t.no, r);
      break;
    case "message":
      if (i) {
        N(Array.isArray(r));
        for (let a of r) aJ(e, s, t, a);
      } else aJ(e, s, t, r);
      break;
    case "map":
      N(typeof r == "object" && r != null);
      for (let [a, u] of Object.entries(r)) _E(e, s, t, a, u);
      break;
  }
}
function _E(t, r, e, s, i) {
  (t.tag(e.no, L.LengthDelimited), t.fork());
  let o = s;
  switch (e.K) {
    case h.INT32:
    case h.FIXED32:
    case h.UINT32:
    case h.SFIXED32:
    case h.SINT32:
      o = Number.parseInt(s);
      break;
    case h.BOOL:
      (N(s == "true" || s == "false"), (o = s == "true"));
      break;
  }
  switch ((Ch(t, e.K, 1, o), e.V.kind)) {
    case "scalar":
      Ch(t, e.V.T, 2, i);
      break;
    case "enum":
      Ch(t, h.INT32, 2, i);
      break;
    case "message":
      (N(i !== void 0), t.tag(2, L.LengthDelimited).bytes(i.toBinary(r)));
      break;
  }
  t.join();
}
function aJ(t, r, e, s) {
  let i = gg(e.T, s);
  if (e.delimited) t.tag(e.no, L.StartGroup).raw(i.toBinary(r)).tag(e.no, L.EndGroup);
  else t.tag(e.no, L.LengthDelimited).bytes(i.toBinary(r));
}
function Ch(t, r, e, s) {
  N(s !== void 0);
  let [i, o] = cJ(r);
  t.tag(e, i)[o](s);
}
function EE(t, r, e, s) {
  if (!s.length) return;
  t.tag(e, L.LengthDelimited).fork();
  let [, i] = cJ(r);
  for (let o = 0; o < s.length; o++) t[i](s[o]);
  t.join();
}
function cJ(t) {
  let r = L.Varint;
  switch (t) {
    case h.BYTES:
    case h.STRING:
      r = L.LengthDelimited;
      break;
    case h.DOUBLE:
    case h.FIXED64:
    case h.SFIXED64:
      r = L.Bit64;
      break;
    case h.FIXED32:
    case h.SFIXED32:
    case h.FLOAT:
      r = L.Bit32;
      break;
  }
  let e = h[t].toLowerCase();
  return [r, e];
}
var ci, eJ, sJ;
var lJ = p(() => {
  Ky();
  bw();
  Tr();
  qw();
  Nr();
  Rh();
  ((ci = Symbol("@bufbuild/protobuf/unknown-fields")),
    (eJ = { readUnknownFields: !0, readerFactory: (t) => new Sw(t) }),
    (sJ = { writeUnknownFields: !0, writerFactory: () => new xw() }));
});
function mJ() {
  return {
    setEnumType: dw,
    initPartial(t, r) {
      if (t === void 0) return;
      let e = r.getType();
      for (let s of e.fields.byMember()) {
        let i = s.localName,
          o = r,
          a = t;
        if (a[i] == null) continue;
        switch (s.kind) {
          case "oneof":
            let u = a[i].case;
            if (u === void 0) continue;
            let l = s.findField(u),
              g = a[i].value;
            if (l && l.kind == "message" && !Q(g, l.T)) g = new l.T(g);
            else if (l && l.kind === "scalar" && l.T === h.BYTES) g = Uh(g);
            o[i] = { case: u, value: g };
            break;
          case "scalar":
          case "enum":
            let y = a[i];
            if (s.T === h.BYTES) y = s.repeated ? y.map(Uh) : Uh(y);
            o[i] = y;
            break;
          case "map":
            switch (s.V.kind) {
              case "scalar":
              case "enum":
                if (s.V.T === h.BYTES) for (let [P, I] of Object.entries(a[i])) o[i][P] = Uh(I);
                else Object.assign(o[i], a[i]);
                break;
              case "message":
                let q = s.V.T;
                for (let P of Object.keys(a[i])) {
                  let I = a[i][P];
                  if (!q.fieldWrapper) I = new q(I);
                  o[i][P] = I;
                }
                break;
            }
            break;
          case "message":
            let _ = s.T;
            if (s.repeated) o[i] = a[i].map((q) => (Q(q, _) ? q : new _(q)));
            else {
              let q = a[i];
              if (_.fieldWrapper)
                if (_.typeName === "google.protobuf.BytesValue") o[i] = Uh(q);
                else o[i] = q;
              else o[i] = Q(q, _) ? q : new _(q);
            }
            break;
        }
      }
    },
    equals(t, r, e) {
      if (r === e) return !0;
      if (!r || !e) return !1;
      return t.fields.byMember().every((s) => {
        let i = r[s.localName],
          o = e[s.localName];
        if (s.repeated) {
          if (i.length !== o.length) return !1;
          switch (s.kind) {
            case "message":
              return i.every((a, u) => s.T.equals(a, o[u]));
            case "scalar":
              return i.every((a, u) => jt(s.T, a, o[u]));
            case "enum":
              return i.every((a, u) => jt(h.INT32, a, o[u]));
          }
          throw Error(`repeated cannot contain ${s.kind}`);
        }
        switch (s.kind) {
          case "message":
            let a = i,
              u = o;
            if (s.T.fieldWrapper) {
              if (a !== void 0 && !Q(a)) a = s.T.fieldWrapper.wrapField(a);
              if (u !== void 0 && !Q(u)) u = s.T.fieldWrapper.wrapField(u);
            }
            return s.T.equals(a, u);
          case "enum":
            return jt(h.INT32, i, o);
          case "scalar":
            return jt(s.T, i, o);
          case "oneof":
            if (i.case !== o.case) return !1;
            let l = s.findField(i.case);
            if (l === void 0) return !0;
            switch (l.kind) {
              case "message":
                return l.T.equals(i.value, o.value);
              case "enum":
                return jt(h.INT32, i.value, o.value);
              case "scalar":
                return jt(l.T, i.value, o.value);
            }
            throw Error(`oneof cannot contain ${l.kind}`);
          case "map":
            let g = Object.keys(i).concat(Object.keys(o));
            switch (s.V.kind) {
              case "message":
                let y = s.V.T;
                return g.every((q) => y.equals(i[q], o[q]));
              case "enum":
                return g.every((q) => jt(h.INT32, i[q], o[q]));
              case "scalar":
                let _ = s.V.T;
                return g.every((q) => jt(_, i[q], o[q]));
            }
            break;
        }
      });
    },
    clone(t) {
      let r = t.getType(),
        e = new r(),
        s = e;
      for (let i of r.fields.byMember()) {
        let o = t[i.localName],
          a;
        if (i.repeated) a = o.map(_g);
        else if (i.kind == "map") {
          a = s[i.localName];
          for (let [u, l] of Object.entries(o)) a[u] = _g(l);
        } else if (i.kind == "oneof")
          a = i.findField(o.case) ? { case: o.case, value: _g(o.value) } : { case: void 0 };
        else a = _g(o);
        s[i.localName] = a;
      }
      for (let i of r.runtime.bin.listUnknownFields(t))
        r.runtime.bin.onUnknownField(s, i.no, i.wireType, i.data);
      return e;
    },
  };
}
function _g(t) {
  if (t === void 0) return t;
  if (Q(t)) return t.clone();
  if (t instanceof Uint8Array) {
    let r = new Uint8Array(t.byteLength);
    return (r.set(t), r);
  }
  return t;
}
function Uh(t) {
  return t instanceof Uint8Array ? t : new Uint8Array(t);
}
var fJ = p(() => {
  hw();
  Tr();
  Nr();
  Rh();
});
function Eg(t, r, e) {
  return {
    syntax: t,
    json: rJ(),
    bin: uJ(),
    util: Object.assign(Object.assign({}, mJ()), { newFieldList: r, initFields: e }),
    makeMessageType(s, i, o) {
      return Ly(this, s, i, o);
    },
    makeEnum: ky,
    makeEnumType: pw,
    getEnumType: Ay,
    makeExtension(s, i, o) {
      return Yy(this, s, i, o);
    },
  };
}
var Nw = p(() => {
  hw();
  $y();
  dg();
  nJ();
  lJ();
  fJ();
});
class Fh {
  constructor(t, r) {
    ((this._fields = t), (this._normalizer = r));
  }
  findJsonName(t) {
    if (!this.jsonNames) {
      let r = {};
      for (let e of this.list()) r[e.jsonName] = r[e.name] = e;
      this.jsonNames = r;
    }
    return this.jsonNames[t];
  }
  find(t) {
    if (!this.numbers) {
      let r = {};
      for (let e of this.list()) r[e.no] = e;
      this.numbers = r;
    }
    return this.numbers[t];
  }
  list() {
    if (!this.all) this.all = this._normalizer(this._fields);
    return this.all;
  }
  byNumber() {
    if (!this.numbersAsc)
      this.numbersAsc = this.list()
        .concat()
        .sort((t, r) => t.no - r.no);
    return this.numbersAsc;
  }
  byMember() {
    if (!this.members) {
      this.members = [];
      let t = this.members,
        r;
      for (let e of this.list())
        if (e.oneof) {
          if (e.oneof !== r) ((r = e.oneof), t.push(r));
        } else t.push(e);
    }
    return this.members;
  }
}
function Tw(t, r) {
  let e = hJ(t);
  if (r) return e;
  return IE(bE(e));
}
function dJ(t) {
  return Tw(t, !1);
}
function hJ(t) {
  let r = !1,
    e = [];
  for (let s = 0; s < t.length; s++) {
    let i = t.charAt(s);
    switch (i) {
      case "_":
        r = !0;
        break;
      case "0":
      case "1":
      case "2":
      case "3":
      case "4":
      case "5":
      case "6":
      case "7":
      case "8":
      case "9":
        (e.push(i), (r = !1));
        break;
      default:
        if (r) ((r = !1), (i = i.toUpperCase()));
        e.push(i);
        break;
    }
  }
  return e.join("");
}
var pJ,
  BE,
  qE,
  gJ = (t) => `${t}$`,
  bE = (t) => {
    if (qE.has(t)) return gJ(t);
    return t;
  },
  IE = (t) => {
    if (BE.has(t)) return gJ(t);
    return t;
  };
var vw = p(() => {
  pJ = hJ;
  ((BE = new Set(["constructor", "toString", "toJSON", "valueOf"])),
    (qE = new Set([
      "getType",
      "clone",
      "equals",
      "fromBinary",
      "fromJson",
      "fromJsonString",
      "toBinary",
      "toJson",
      "toJsonString",
      "toObject",
    ])));
});
class Aw {
  constructor(t) {
    ((this.kind = "oneof"),
      (this.repeated = !1),
      (this.packed = !1),
      (this.opt = !1),
      (this.req = !1),
      (this.default = void 0),
      (this.fields = []),
      (this.name = t),
      (this.localName = dJ(t)));
  }
  addField(t) {
    (N(t.oneof === this, `field ${t.name} not one of ${this.name}`), this.fields.push(t));
  }
  findField(t) {
    if (!this._lookup) {
      this._lookup = Object.create(null);
      for (let r = 0; r < this.fields.length; r++)
        this._lookup[this.fields[r].localName] = this.fields[r];
    }
    return this._lookup[t];
  }
}
var wJ = p(() => {
  vw();
});
function Bg(t, r) {
  var e, s, i, o, a, u;
  let l = [],
    g;
  for (let y of typeof t == "function" ? t() : t) {
    let _ = y;
    if (
      ((_.localName = Tw(y.name, y.oneof !== void 0)),
      (_.jsonName = (e = y.jsonName) !== null && e !== void 0 ? e : pJ(y.name)),
      (_.repeated = (s = y.repeated) !== null && s !== void 0 ? s : !1),
      y.kind == "scalar")
    )
      _.L = (i = y.L) !== null && i !== void 0 ? i : rt.BIGINT;
    if (
      ((_.delimited = (o = y.delimited) !== null && o !== void 0 ? o : !1),
      (_.req = (a = y.req) !== null && a !== void 0 ? a : !1),
      (_.opt = (u = y.opt) !== null && u !== void 0 ? u : !1),
      y.packed === void 0)
    )
      if (r) _.packed = y.kind == "enum" || (y.kind == "scalar" && y.T != h.BYTES && y.T != h.STRING);
      else _.packed = !1;
    if (y.oneof !== void 0) {
      let q = typeof y.oneof == "string" ? y.oneof : y.oneof.name;
      if (!g || g.name != q) g = new Aw(q);
      ((_.oneof = g), g.addField(_));
    }
    l.push(_);
  }
  return l;
}
var kw = p(() => {
  wJ();
  vw();
  Nr();
});
var n;
var nt = p(() => {
  Nw();
  Tr();
  kw();
  n = Eg(
    "proto3",
    (t) => new Fh(t, (r) => Bg(r, !0)),
    (t) => {
      for (let r of t.getType().fields.byMember()) {
        if (r.opt) continue;
        let e = r.localName,
          s = t;
        if (r.repeated) {
          s[e] = [];
          continue;
        }
        switch (r.kind) {
          case "oneof":
            s[e] = { case: void 0 };
            break;
          case "enum":
            s[e] = 0;
            break;
          case "map":
            s[e] = {};
            break;
          case "scalar":
            s[e] = lt(r.T, r.L);
            break;
          case "message":
            break;
        }
      }
    },
  );
});
var c;
var Ow = p(() => {
  Nw();
  kw();
  c = Eg(
    "proto2",
    (t) => new Fh(t, (r) => Bg(r, !1)),
    (t) => {
      for (let r of t.getType().fields.byMember()) {
        let e = r.localName,
          s = t;
        if (r.repeated) {
          s[e] = [];
          continue;
        }
        switch (r.kind) {
          case "oneof":
            s[e] = { case: void 0 };
            break;
          case "map":
            s[e] = {};
            break;
          case "scalar":
          case "enum":
          case "message":
            break;
        }
      }
    },
  );
});
var ft,
  vr,
  et,
  xt,
  Wt,
  Xt,
  zt,
  Kh,
  Vt,
  mt,
  qg,
  bg,
  Zt,
  St,
  Gt,
  Qt,
  Mt,
  tr,
  rr,
  Yh,
  nr,
  er,
  jh,
  Hh,
  Ig,
  Pg,
  sr,
  _t,
  ir,
  or,
  ar,
  ur,
  cr,
  Wh,
  U,
  lr,
  R,
  Ng,
  Tg,
  vg,
  Ag,
  kg,
  Og,
  Ar,
  mr,
  fr,
  dr,
  Et,
  pr,
  Lg;
var Lw = p(() => {
  Ow();
  (function (t) {
    ((t[(t.EDITION_UNKNOWN = 0)] = "EDITION_UNKNOWN"),
      (t[(t.EDITION_LEGACY = 900)] = "EDITION_LEGACY"),
      (t[(t.EDITION_PROTO2 = 998)] = "EDITION_PROTO2"),
      (t[(t.EDITION_PROTO3 = 999)] = "EDITION_PROTO3"),
      (t[(t.EDITION_2023 = 1000)] = "EDITION_2023"),
      (t[(t.EDITION_2024 = 1001)] = "EDITION_2024"),
      (t[(t.EDITION_1_TEST_ONLY = 1)] = "EDITION_1_TEST_ONLY"),
      (t[(t.EDITION_2_TEST_ONLY = 2)] = "EDITION_2_TEST_ONLY"),
      (t[(t.EDITION_99997_TEST_ONLY = 99997)] = "EDITION_99997_TEST_ONLY"),
      (t[(t.EDITION_99998_TEST_ONLY = 99998)] = "EDITION_99998_TEST_ONLY"),
      (t[(t.EDITION_99999_TEST_ONLY = 99999)] = "EDITION_99999_TEST_ONLY"),
      (t[(t.EDITION_MAX = 2147483647)] = "EDITION_MAX"));
  })(ft || (ft = {}));
  c.util.setEnumType(ft, "google.protobuf.Edition", [
    { no: 0, name: "EDITION_UNKNOWN" },
    { no: 900, name: "EDITION_LEGACY" },
    { no: 998, name: "EDITION_PROTO2" },
    { no: 999, name: "EDITION_PROTO3" },
    { no: 1000, name: "EDITION_2023" },
    { no: 1001, name: "EDITION_2024" },
    { no: 1, name: "EDITION_1_TEST_ONLY" },
    { no: 2, name: "EDITION_2_TEST_ONLY" },
    { no: 99997, name: "EDITION_99997_TEST_ONLY" },
    { no: 99998, name: "EDITION_99998_TEST_ONLY" },
    { no: 99999, name: "EDITION_99999_TEST_ONLY" },
    { no: 2147483647, name: "EDITION_MAX" },
  ]);
  vr = class vr extends m {
    constructor(t) {
      super();
      ((this.file = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new vr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(vr, t, r);
    }
  };
  vr.runtime = c;
  vr.typeName = "google.protobuf.FileDescriptorSet";
  vr.fields = c.util.newFieldList(() => [{ no: 1, name: "file", kind: "message", T: et, repeated: !0 }]);
  et = class et extends m {
    constructor(t) {
      super();
      ((this.dependency = []),
        (this.publicDependency = []),
        (this.weakDependency = []),
        (this.messageType = []),
        (this.enumType = []),
        (this.service = []),
        (this.extension = []),
        c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new et().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new et().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new et().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(et, t, r);
    }
  };
  et.runtime = c;
  et.typeName = "google.protobuf.FileDescriptorProto";
  et.fields = c.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9, opt: !0 },
    { no: 2, name: "package", kind: "scalar", T: 9, opt: !0 },
    { no: 3, name: "dependency", kind: "scalar", T: 9, repeated: !0 },
    { no: 10, name: "public_dependency", kind: "scalar", T: 5, repeated: !0 },
    { no: 11, name: "weak_dependency", kind: "scalar", T: 5, repeated: !0 },
    { no: 4, name: "message_type", kind: "message", T: xt, repeated: !0 },
    { no: 5, name: "enum_type", kind: "message", T: St, repeated: !0 },
    { no: 6, name: "service", kind: "message", T: Mt, repeated: !0 },
    { no: 7, name: "extension", kind: "message", T: mt, repeated: !0 },
    { no: 8, name: "options", kind: "message", T: rr, opt: !0 },
    { no: 9, name: "source_code_info", kind: "message", T: fr, opt: !0 },
    { no: 12, name: "syntax", kind: "scalar", T: 9, opt: !0 },
    { no: 14, name: "edition", kind: "enum", T: c.getEnumType(ft), opt: !0 },
  ]);
  xt = class xt extends m {
    constructor(t) {
      super();
      ((this.field = []),
        (this.extension = []),
        (this.nestedType = []),
        (this.enumType = []),
        (this.extensionRange = []),
        (this.oneofDecl = []),
        (this.reservedRange = []),
        (this.reservedName = []),
        c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(xt, t, r);
    }
  };
  xt.runtime = c;
  xt.typeName = "google.protobuf.DescriptorProto";
  xt.fields = c.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9, opt: !0 },
    { no: 2, name: "field", kind: "message", T: mt, repeated: !0 },
    { no: 6, name: "extension", kind: "message", T: mt, repeated: !0 },
    { no: 3, name: "nested_type", kind: "message", T: xt, repeated: !0 },
    { no: 4, name: "enum_type", kind: "message", T: St, repeated: !0 },
    { no: 5, name: "extension_range", kind: "message", T: Wt, repeated: !0 },
    { no: 8, name: "oneof_decl", kind: "message", T: Zt, repeated: !0 },
    { no: 7, name: "options", kind: "message", T: nr, opt: !0 },
    { no: 9, name: "reserved_range", kind: "message", T: Xt, repeated: !0 },
    { no: 10, name: "reserved_name", kind: "scalar", T: 9, repeated: !0 },
  ]);
  Wt = class Wt extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Wt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(Wt, t, r);
    }
  };
  Wt.runtime = c;
  Wt.typeName = "google.protobuf.DescriptorProto.ExtensionRange";
  Wt.fields = c.util.newFieldList(() => [
    { no: 1, name: "start", kind: "scalar", T: 5, opt: !0 },
    { no: 2, name: "end", kind: "scalar", T: 5, opt: !0 },
    { no: 3, name: "options", kind: "message", T: zt, opt: !0 },
  ]);
  Xt = class Xt extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Xt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(Xt, t, r);
    }
  };
  Xt.runtime = c;
  Xt.typeName = "google.protobuf.DescriptorProto.ReservedRange";
  Xt.fields = c.util.newFieldList(() => [
    { no: 1, name: "start", kind: "scalar", T: 5, opt: !0 },
    { no: 2, name: "end", kind: "scalar", T: 5, opt: !0 },
  ]);
  zt = class zt extends m {
    constructor(t) {
      super();
      ((this.uninterpretedOption = []), (this.declaration = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(zt, t, r);
    }
  };
  zt.runtime = c;
  zt.typeName = "google.protobuf.ExtensionRangeOptions";
  zt.fields = c.util.newFieldList(() => [
    { no: 999, name: "uninterpreted_option", kind: "message", T: U, repeated: !0 },
    { no: 2, name: "declaration", kind: "message", T: Vt, repeated: !0 },
    { no: 50, name: "features", kind: "message", T: R, opt: !0 },
    { no: 3, name: "verification", kind: "enum", T: c.getEnumType(Kh), opt: !0, default: Kh.UNVERIFIED },
  ]);
  (function (t) {
    ((t[(t.DECLARATION = 0)] = "DECLARATION"), (t[(t.UNVERIFIED = 1)] = "UNVERIFIED"));
  })(Kh || (Kh = {}));
  c.util.setEnumType(Kh, "google.protobuf.ExtensionRangeOptions.VerificationState", [
    { no: 0, name: "DECLARATION" },
    { no: 1, name: "UNVERIFIED" },
  ]);
  Vt = class Vt extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Vt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(Vt, t, r);
    }
  };
  Vt.runtime = c;
  Vt.typeName = "google.protobuf.ExtensionRangeOptions.Declaration";
  Vt.fields = c.util.newFieldList(() => [
    { no: 1, name: "number", kind: "scalar", T: 5, opt: !0 },
    { no: 2, name: "full_name", kind: "scalar", T: 9, opt: !0 },
    { no: 3, name: "type", kind: "scalar", T: 9, opt: !0 },
    { no: 5, name: "reserved", kind: "scalar", T: 8, opt: !0 },
    { no: 6, name: "repeated", kind: "scalar", T: 8, opt: !0 },
  ]);
  mt = class mt extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new mt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(mt, t, r);
    }
  };
  mt.runtime = c;
  mt.typeName = "google.protobuf.FieldDescriptorProto";
  mt.fields = c.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9, opt: !0 },
    { no: 3, name: "number", kind: "scalar", T: 5, opt: !0 },
    { no: 4, name: "label", kind: "enum", T: c.getEnumType(bg), opt: !0 },
    { no: 5, name: "type", kind: "enum", T: c.getEnumType(qg), opt: !0 },
    { no: 6, name: "type_name", kind: "scalar", T: 9, opt: !0 },
    { no: 2, name: "extendee", kind: "scalar", T: 9, opt: !0 },
    { no: 7, name: "default_value", kind: "scalar", T: 9, opt: !0 },
    { no: 9, name: "oneof_index", kind: "scalar", T: 5, opt: !0 },
    { no: 10, name: "json_name", kind: "scalar", T: 9, opt: !0 },
    { no: 8, name: "options", kind: "message", T: er, opt: !0 },
    { no: 17, name: "proto3_optional", kind: "scalar", T: 8, opt: !0 },
  ]);
  (function (t) {
    ((t[(t.DOUBLE = 1)] = "DOUBLE"),
      (t[(t.FLOAT = 2)] = "FLOAT"),
      (t[(t.INT64 = 3)] = "INT64"),
      (t[(t.UINT64 = 4)] = "UINT64"),
      (t[(t.INT32 = 5)] = "INT32"),
      (t[(t.FIXED64 = 6)] = "FIXED64"),
      (t[(t.FIXED32 = 7)] = "FIXED32"),
      (t[(t.BOOL = 8)] = "BOOL"),
      (t[(t.STRING = 9)] = "STRING"),
      (t[(t.GROUP = 10)] = "GROUP"),
      (t[(t.MESSAGE = 11)] = "MESSAGE"),
      (t[(t.BYTES = 12)] = "BYTES"),
      (t[(t.UINT32 = 13)] = "UINT32"),
      (t[(t.ENUM = 14)] = "ENUM"),
      (t[(t.SFIXED32 = 15)] = "SFIXED32"),
      (t[(t.SFIXED64 = 16)] = "SFIXED64"),
      (t[(t.SINT32 = 17)] = "SINT32"),
      (t[(t.SINT64 = 18)] = "SINT64"));
  })(qg || (qg = {}));
  c.util.setEnumType(qg, "google.protobuf.FieldDescriptorProto.Type", [
    { no: 1, name: "TYPE_DOUBLE" },
    { no: 2, name: "TYPE_FLOAT" },
    { no: 3, name: "TYPE_INT64" },
    { no: 4, name: "TYPE_UINT64" },
    { no: 5, name: "TYPE_INT32" },
    { no: 6, name: "TYPE_FIXED64" },
    { no: 7, name: "TYPE_FIXED32" },
    { no: 8, name: "TYPE_BOOL" },
    { no: 9, name: "TYPE_STRING" },
    { no: 10, name: "TYPE_GROUP" },
    { no: 11, name: "TYPE_MESSAGE" },
    { no: 12, name: "TYPE_BYTES" },
    { no: 13, name: "TYPE_UINT32" },
    { no: 14, name: "TYPE_ENUM" },
    { no: 15, name: "TYPE_SFIXED32" },
    { no: 16, name: "TYPE_SFIXED64" },
    { no: 17, name: "TYPE_SINT32" },
    { no: 18, name: "TYPE_SINT64" },
  ]);
  (function (t) {
    ((t[(t.OPTIONAL = 1)] = "OPTIONAL"),
      (t[(t.REPEATED = 3)] = "REPEATED"),
      (t[(t.REQUIRED = 2)] = "REQUIRED"));
  })(bg || (bg = {}));
  c.util.setEnumType(bg, "google.protobuf.FieldDescriptorProto.Label", [
    { no: 1, name: "LABEL_OPTIONAL" },
    { no: 3, name: "LABEL_REPEATED" },
    { no: 2, name: "LABEL_REQUIRED" },
  ]);
  Zt = class Zt extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Zt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(Zt, t, r);
    }
  };
  Zt.runtime = c;
  Zt.typeName = "google.protobuf.OneofDescriptorProto";
  Zt.fields = c.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9, opt: !0 },
    { no: 2, name: "options", kind: "message", T: ir, opt: !0 },
  ]);
  St = class St extends m {
    constructor(t) {
      super();
      ((this.value = []),
        (this.reservedRange = []),
        (this.reservedName = []),
        c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new St().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new St().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new St().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(St, t, r);
    }
  };
  St.runtime = c;
  St.typeName = "google.protobuf.EnumDescriptorProto";
  St.fields = c.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9, opt: !0 },
    { no: 2, name: "value", kind: "message", T: Qt, repeated: !0 },
    { no: 3, name: "options", kind: "message", T: or, opt: !0 },
    { no: 4, name: "reserved_range", kind: "message", T: Gt, repeated: !0 },
    { no: 5, name: "reserved_name", kind: "scalar", T: 9, repeated: !0 },
  ]);
  Gt = class Gt extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Gt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(Gt, t, r);
    }
  };
  Gt.runtime = c;
  Gt.typeName = "google.protobuf.EnumDescriptorProto.EnumReservedRange";
  Gt.fields = c.util.newFieldList(() => [
    { no: 1, name: "start", kind: "scalar", T: 5, opt: !0 },
    { no: 2, name: "end", kind: "scalar", T: 5, opt: !0 },
  ]);
  Qt = class Qt extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Qt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(Qt, t, r);
    }
  };
  Qt.runtime = c;
  Qt.typeName = "google.protobuf.EnumValueDescriptorProto";
  Qt.fields = c.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9, opt: !0 },
    { no: 2, name: "number", kind: "scalar", T: 5, opt: !0 },
    { no: 3, name: "options", kind: "message", T: ar, opt: !0 },
  ]);
  Mt = class Mt extends m {
    constructor(t) {
      super();
      ((this.method = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Mt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Mt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Mt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(Mt, t, r);
    }
  };
  Mt.runtime = c;
  Mt.typeName = "google.protobuf.ServiceDescriptorProto";
  Mt.fields = c.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9, opt: !0 },
    { no: 2, name: "method", kind: "message", T: tr, repeated: !0 },
    { no: 3, name: "options", kind: "message", T: ur, opt: !0 },
  ]);
  tr = class tr extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new tr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new tr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new tr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(tr, t, r);
    }
  };
  tr.runtime = c;
  tr.typeName = "google.protobuf.MethodDescriptorProto";
  tr.fields = c.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9, opt: !0 },
    { no: 2, name: "input_type", kind: "scalar", T: 9, opt: !0 },
    { no: 3, name: "output_type", kind: "scalar", T: 9, opt: !0 },
    { no: 4, name: "options", kind: "message", T: cr, opt: !0 },
    { no: 5, name: "client_streaming", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 6, name: "server_streaming", kind: "scalar", T: 8, opt: !0, default: !1 },
  ]);
  rr = class rr extends m {
    constructor(t) {
      super();
      ((this.uninterpretedOption = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new rr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new rr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new rr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(rr, t, r);
    }
  };
  rr.runtime = c;
  rr.typeName = "google.protobuf.FileOptions";
  rr.fields = c.util.newFieldList(() => [
    { no: 1, name: "java_package", kind: "scalar", T: 9, opt: !0 },
    { no: 8, name: "java_outer_classname", kind: "scalar", T: 9, opt: !0 },
    { no: 10, name: "java_multiple_files", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 20, name: "java_generate_equals_and_hash", kind: "scalar", T: 8, opt: !0 },
    { no: 27, name: "java_string_check_utf8", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 9, name: "optimize_for", kind: "enum", T: c.getEnumType(Yh), opt: !0, default: Yh.SPEED },
    { no: 11, name: "go_package", kind: "scalar", T: 9, opt: !0 },
    { no: 16, name: "cc_generic_services", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 17, name: "java_generic_services", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 18, name: "py_generic_services", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 23, name: "deprecated", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 31, name: "cc_enable_arenas", kind: "scalar", T: 8, opt: !0, default: !0 },
    { no: 36, name: "objc_class_prefix", kind: "scalar", T: 9, opt: !0 },
    { no: 37, name: "csharp_namespace", kind: "scalar", T: 9, opt: !0 },
    { no: 39, name: "swift_prefix", kind: "scalar", T: 9, opt: !0 },
    { no: 40, name: "php_class_prefix", kind: "scalar", T: 9, opt: !0 },
    { no: 41, name: "php_namespace", kind: "scalar", T: 9, opt: !0 },
    { no: 44, name: "php_metadata_namespace", kind: "scalar", T: 9, opt: !0 },
    { no: 45, name: "ruby_package", kind: "scalar", T: 9, opt: !0 },
    { no: 50, name: "features", kind: "message", T: R, opt: !0 },
    { no: 999, name: "uninterpreted_option", kind: "message", T: U, repeated: !0 },
  ]);
  (function (t) {
    ((t[(t.SPEED = 1)] = "SPEED"),
      (t[(t.CODE_SIZE = 2)] = "CODE_SIZE"),
      (t[(t.LITE_RUNTIME = 3)] = "LITE_RUNTIME"));
  })(Yh || (Yh = {}));
  c.util.setEnumType(Yh, "google.protobuf.FileOptions.OptimizeMode", [
    { no: 1, name: "SPEED" },
    { no: 2, name: "CODE_SIZE" },
    { no: 3, name: "LITE_RUNTIME" },
  ]);
  nr = class nr extends m {
    constructor(t) {
      super();
      ((this.uninterpretedOption = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new nr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new nr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new nr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(nr, t, r);
    }
  };
  nr.runtime = c;
  nr.typeName = "google.protobuf.MessageOptions";
  nr.fields = c.util.newFieldList(() => [
    { no: 1, name: "message_set_wire_format", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 2, name: "no_standard_descriptor_accessor", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 3, name: "deprecated", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 7, name: "map_entry", kind: "scalar", T: 8, opt: !0 },
    { no: 11, name: "deprecated_legacy_json_field_conflicts", kind: "scalar", T: 8, opt: !0 },
    { no: 12, name: "features", kind: "message", T: R, opt: !0 },
    { no: 999, name: "uninterpreted_option", kind: "message", T: U, repeated: !0 },
  ]);
  er = class er extends m {
    constructor(t) {
      super();
      ((this.targets = []),
        (this.editionDefaults = []),
        (this.uninterpretedOption = []),
        c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new er().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new er().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new er().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(er, t, r);
    }
  };
  er.runtime = c;
  er.typeName = "google.protobuf.FieldOptions";
  er.fields = c.util.newFieldList(() => [
    { no: 1, name: "ctype", kind: "enum", T: c.getEnumType(jh), opt: !0, default: jh.STRING },
    { no: 2, name: "packed", kind: "scalar", T: 8, opt: !0 },
    { no: 6, name: "jstype", kind: "enum", T: c.getEnumType(Hh), opt: !0, default: Hh.JS_NORMAL },
    { no: 5, name: "lazy", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 15, name: "unverified_lazy", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 3, name: "deprecated", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 10, name: "weak", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 16, name: "debug_redact", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 17, name: "retention", kind: "enum", T: c.getEnumType(Ig), opt: !0 },
    { no: 19, name: "targets", kind: "enum", T: c.getEnumType(Pg), repeated: !0 },
    { no: 20, name: "edition_defaults", kind: "message", T: sr, repeated: !0 },
    { no: 21, name: "features", kind: "message", T: R, opt: !0 },
    { no: 22, name: "feature_support", kind: "message", T: _t, opt: !0 },
    { no: 999, name: "uninterpreted_option", kind: "message", T: U, repeated: !0 },
  ]);
  (function (t) {
    ((t[(t.STRING = 0)] = "STRING"),
      (t[(t.CORD = 1)] = "CORD"),
      (t[(t.STRING_PIECE = 2)] = "STRING_PIECE"));
  })(jh || (jh = {}));
  c.util.setEnumType(jh, "google.protobuf.FieldOptions.CType", [
    { no: 0, name: "STRING" },
    { no: 1, name: "CORD" },
    { no: 2, name: "STRING_PIECE" },
  ]);
  (function (t) {
    ((t[(t.JS_NORMAL = 0)] = "JS_NORMAL"),
      (t[(t.JS_STRING = 1)] = "JS_STRING"),
      (t[(t.JS_NUMBER = 2)] = "JS_NUMBER"));
  })(Hh || (Hh = {}));
  c.util.setEnumType(Hh, "google.protobuf.FieldOptions.JSType", [
    { no: 0, name: "JS_NORMAL" },
    { no: 1, name: "JS_STRING" },
    { no: 2, name: "JS_NUMBER" },
  ]);
  (function (t) {
    ((t[(t.RETENTION_UNKNOWN = 0)] = "RETENTION_UNKNOWN"),
      (t[(t.RETENTION_RUNTIME = 1)] = "RETENTION_RUNTIME"),
      (t[(t.RETENTION_SOURCE = 2)] = "RETENTION_SOURCE"));
  })(Ig || (Ig = {}));
  c.util.setEnumType(Ig, "google.protobuf.FieldOptions.OptionRetention", [
    { no: 0, name: "RETENTION_UNKNOWN" },
    { no: 1, name: "RETENTION_RUNTIME" },
    { no: 2, name: "RETENTION_SOURCE" },
  ]);
  (function (t) {
    ((t[(t.TARGET_TYPE_UNKNOWN = 0)] = "TARGET_TYPE_UNKNOWN"),
      (t[(t.TARGET_TYPE_FILE = 1)] = "TARGET_TYPE_FILE"),
      (t[(t.TARGET_TYPE_EXTENSION_RANGE = 2)] = "TARGET_TYPE_EXTENSION_RANGE"),
      (t[(t.TARGET_TYPE_MESSAGE = 3)] = "TARGET_TYPE_MESSAGE"),
      (t[(t.TARGET_TYPE_FIELD = 4)] = "TARGET_TYPE_FIELD"),
      (t[(t.TARGET_TYPE_ONEOF = 5)] = "TARGET_TYPE_ONEOF"),
      (t[(t.TARGET_TYPE_ENUM = 6)] = "TARGET_TYPE_ENUM"),
      (t[(t.TARGET_TYPE_ENUM_ENTRY = 7)] = "TARGET_TYPE_ENUM_ENTRY"),
      (t[(t.TARGET_TYPE_SERVICE = 8)] = "TARGET_TYPE_SERVICE"),
      (t[(t.TARGET_TYPE_METHOD = 9)] = "TARGET_TYPE_METHOD"));
  })(Pg || (Pg = {}));
  c.util.setEnumType(Pg, "google.protobuf.FieldOptions.OptionTargetType", [
    { no: 0, name: "TARGET_TYPE_UNKNOWN" },
    { no: 1, name: "TARGET_TYPE_FILE" },
    { no: 2, name: "TARGET_TYPE_EXTENSION_RANGE" },
    { no: 3, name: "TARGET_TYPE_MESSAGE" },
    { no: 4, name: "TARGET_TYPE_FIELD" },
    { no: 5, name: "TARGET_TYPE_ONEOF" },
    { no: 6, name: "TARGET_TYPE_ENUM" },
    { no: 7, name: "TARGET_TYPE_ENUM_ENTRY" },
    { no: 8, name: "TARGET_TYPE_SERVICE" },
    { no: 9, name: "TARGET_TYPE_METHOD" },
  ]);
  sr = class sr extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new sr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new sr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new sr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(sr, t, r);
    }
  };
  sr.runtime = c;
  sr.typeName = "google.protobuf.FieldOptions.EditionDefault";
  sr.fields = c.util.newFieldList(() => [
    { no: 3, name: "edition", kind: "enum", T: c.getEnumType(ft), opt: !0 },
    { no: 2, name: "value", kind: "scalar", T: 9, opt: !0 },
  ]);
  _t = class _t extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new _t().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _t().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _t().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(_t, t, r);
    }
  };
  _t.runtime = c;
  _t.typeName = "google.protobuf.FieldOptions.FeatureSupport";
  _t.fields = c.util.newFieldList(() => [
    { no: 1, name: "edition_introduced", kind: "enum", T: c.getEnumType(ft), opt: !0 },
    { no: 2, name: "edition_deprecated", kind: "enum", T: c.getEnumType(ft), opt: !0 },
    { no: 3, name: "deprecation_warning", kind: "scalar", T: 9, opt: !0 },
    { no: 4, name: "edition_removed", kind: "enum", T: c.getEnumType(ft), opt: !0 },
  ]);
  ir = class ir extends m {
    constructor(t) {
      super();
      ((this.uninterpretedOption = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ir().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ir().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ir().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(ir, t, r);
    }
  };
  ir.runtime = c;
  ir.typeName = "google.protobuf.OneofOptions";
  ir.fields = c.util.newFieldList(() => [
    { no: 1, name: "features", kind: "message", T: R, opt: !0 },
    { no: 999, name: "uninterpreted_option", kind: "message", T: U, repeated: !0 },
  ]);
  or = class or extends m {
    constructor(t) {
      super();
      ((this.uninterpretedOption = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new or().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new or().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new or().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(or, t, r);
    }
  };
  or.runtime = c;
  or.typeName = "google.protobuf.EnumOptions";
  or.fields = c.util.newFieldList(() => [
    { no: 2, name: "allow_alias", kind: "scalar", T: 8, opt: !0 },
    { no: 3, name: "deprecated", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 6, name: "deprecated_legacy_json_field_conflicts", kind: "scalar", T: 8, opt: !0 },
    { no: 7, name: "features", kind: "message", T: R, opt: !0 },
    { no: 999, name: "uninterpreted_option", kind: "message", T: U, repeated: !0 },
  ]);
  ar = class ar extends m {
    constructor(t) {
      super();
      ((this.uninterpretedOption = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ar().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ar().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ar().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(ar, t, r);
    }
  };
  ar.runtime = c;
  ar.typeName = "google.protobuf.EnumValueOptions";
  ar.fields = c.util.newFieldList(() => [
    { no: 1, name: "deprecated", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 2, name: "features", kind: "message", T: R, opt: !0 },
    { no: 3, name: "debug_redact", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 4, name: "feature_support", kind: "message", T: _t, opt: !0 },
    { no: 999, name: "uninterpreted_option", kind: "message", T: U, repeated: !0 },
  ]);
  ur = class ur extends m {
    constructor(t) {
      super();
      ((this.uninterpretedOption = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ur().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ur().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ur().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(ur, t, r);
    }
  };
  ur.runtime = c;
  ur.typeName = "google.protobuf.ServiceOptions";
  ur.fields = c.util.newFieldList(() => [
    { no: 34, name: "features", kind: "message", T: R, opt: !0 },
    { no: 33, name: "deprecated", kind: "scalar", T: 8, opt: !0, default: !1 },
    { no: 999, name: "uninterpreted_option", kind: "message", T: U, repeated: !0 },
  ]);
  cr = class cr extends m {
    constructor(t) {
      super();
      ((this.uninterpretedOption = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new cr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new cr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new cr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(cr, t, r);
    }
  };
  cr.runtime = c;
  cr.typeName = "google.protobuf.MethodOptions";
  cr.fields = c.util.newFieldList(() => [
    { no: 33, name: "deprecated", kind: "scalar", T: 8, opt: !0, default: !1 },
    {
      no: 34,
      name: "idempotency_level",
      kind: "enum",
      T: c.getEnumType(Wh),
      opt: !0,
      default: Wh.IDEMPOTENCY_UNKNOWN,
    },
    { no: 35, name: "features", kind: "message", T: R, opt: !0 },
    { no: 999, name: "uninterpreted_option", kind: "message", T: U, repeated: !0 },
  ]);
  (function (t) {
    ((t[(t.IDEMPOTENCY_UNKNOWN = 0)] = "IDEMPOTENCY_UNKNOWN"),
      (t[(t.NO_SIDE_EFFECTS = 1)] = "NO_SIDE_EFFECTS"),
      (t[(t.IDEMPOTENT = 2)] = "IDEMPOTENT"));
  })(Wh || (Wh = {}));
  c.util.setEnumType(Wh, "google.protobuf.MethodOptions.IdempotencyLevel", [
    { no: 0, name: "IDEMPOTENCY_UNKNOWN" },
    { no: 1, name: "NO_SIDE_EFFECTS" },
    { no: 2, name: "IDEMPOTENT" },
  ]);
  U = class U extends m {
    constructor(t) {
      super();
      ((this.name = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new U().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new U().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new U().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(U, t, r);
    }
  };
  U.runtime = c;
  U.typeName = "google.protobuf.UninterpretedOption";
  U.fields = c.util.newFieldList(() => [
    { no: 2, name: "name", kind: "message", T: lr, repeated: !0 },
    { no: 3, name: "identifier_value", kind: "scalar", T: 9, opt: !0 },
    { no: 4, name: "positive_int_value", kind: "scalar", T: 4, opt: !0 },
    { no: 5, name: "negative_int_value", kind: "scalar", T: 3, opt: !0 },
    { no: 6, name: "double_value", kind: "scalar", T: 1, opt: !0 },
    { no: 7, name: "string_value", kind: "scalar", T: 12, opt: !0 },
    { no: 8, name: "aggregate_value", kind: "scalar", T: 9, opt: !0 },
  ]);
  lr = class lr extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new lr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new lr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new lr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(lr, t, r);
    }
  };
  lr.runtime = c;
  lr.typeName = "google.protobuf.UninterpretedOption.NamePart";
  lr.fields = c.util.newFieldList(() => [
    { no: 1, name: "name_part", kind: "scalar", T: 9, req: !0 },
    { no: 2, name: "is_extension", kind: "scalar", T: 8, req: !0 },
  ]);
  R = class R extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new R().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new R().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new R().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(R, t, r);
    }
  };
  R.runtime = c;
  R.typeName = "google.protobuf.FeatureSet";
  R.fields = c.util.newFieldList(() => [
    { no: 1, name: "field_presence", kind: "enum", T: c.getEnumType(Ng), opt: !0 },
    { no: 2, name: "enum_type", kind: "enum", T: c.getEnumType(Tg), opt: !0 },
    { no: 3, name: "repeated_field_encoding", kind: "enum", T: c.getEnumType(vg), opt: !0 },
    { no: 4, name: "utf8_validation", kind: "enum", T: c.getEnumType(Ag), opt: !0 },
    { no: 5, name: "message_encoding", kind: "enum", T: c.getEnumType(kg), opt: !0 },
    { no: 6, name: "json_format", kind: "enum", T: c.getEnumType(Og), opt: !0 },
  ]);
  (function (t) {
    ((t[(t.FIELD_PRESENCE_UNKNOWN = 0)] = "FIELD_PRESENCE_UNKNOWN"),
      (t[(t.EXPLICIT = 1)] = "EXPLICIT"),
      (t[(t.IMPLICIT = 2)] = "IMPLICIT"),
      (t[(t.LEGACY_REQUIRED = 3)] = "LEGACY_REQUIRED"));
  })(Ng || (Ng = {}));
  c.util.setEnumType(Ng, "google.protobuf.FeatureSet.FieldPresence", [
    { no: 0, name: "FIELD_PRESENCE_UNKNOWN" },
    { no: 1, name: "EXPLICIT" },
    { no: 2, name: "IMPLICIT" },
    { no: 3, name: "LEGACY_REQUIRED" },
  ]);
  (function (t) {
    ((t[(t.ENUM_TYPE_UNKNOWN = 0)] = "ENUM_TYPE_UNKNOWN"),
      (t[(t.OPEN = 1)] = "OPEN"),
      (t[(t.CLOSED = 2)] = "CLOSED"));
  })(Tg || (Tg = {}));
  c.util.setEnumType(Tg, "google.protobuf.FeatureSet.EnumType", [
    { no: 0, name: "ENUM_TYPE_UNKNOWN" },
    { no: 1, name: "OPEN" },
    { no: 2, name: "CLOSED" },
  ]);
  (function (t) {
    ((t[(t.REPEATED_FIELD_ENCODING_UNKNOWN = 0)] = "REPEATED_FIELD_ENCODING_UNKNOWN"),
      (t[(t.PACKED = 1)] = "PACKED"),
      (t[(t.EXPANDED = 2)] = "EXPANDED"));
  })(vg || (vg = {}));
  c.util.setEnumType(vg, "google.protobuf.FeatureSet.RepeatedFieldEncoding", [
    { no: 0, name: "REPEATED_FIELD_ENCODING_UNKNOWN" },
    { no: 1, name: "PACKED" },
    { no: 2, name: "EXPANDED" },
  ]);
  (function (t) {
    ((t[(t.UTF8_VALIDATION_UNKNOWN = 0)] = "UTF8_VALIDATION_UNKNOWN"),
      (t[(t.VERIFY = 2)] = "VERIFY"),
      (t[(t.NONE = 3)] = "NONE"));
  })(Ag || (Ag = {}));
  c.util.setEnumType(Ag, "google.protobuf.FeatureSet.Utf8Validation", [
    { no: 0, name: "UTF8_VALIDATION_UNKNOWN" },
    { no: 2, name: "VERIFY" },
    { no: 3, name: "NONE" },
  ]);
  (function (t) {
    ((t[(t.MESSAGE_ENCODING_UNKNOWN = 0)] = "MESSAGE_ENCODING_UNKNOWN"),
      (t[(t.LENGTH_PREFIXED = 1)] = "LENGTH_PREFIXED"),
      (t[(t.DELIMITED = 2)] = "DELIMITED"));
  })(kg || (kg = {}));
  c.util.setEnumType(kg, "google.protobuf.FeatureSet.MessageEncoding", [
    { no: 0, name: "MESSAGE_ENCODING_UNKNOWN" },
    { no: 1, name: "LENGTH_PREFIXED" },
    { no: 2, name: "DELIMITED" },
  ]);
  (function (t) {
    ((t[(t.JSON_FORMAT_UNKNOWN = 0)] = "JSON_FORMAT_UNKNOWN"),
      (t[(t.ALLOW = 1)] = "ALLOW"),
      (t[(t.LEGACY_BEST_EFFORT = 2)] = "LEGACY_BEST_EFFORT"));
  })(Og || (Og = {}));
  c.util.setEnumType(Og, "google.protobuf.FeatureSet.JsonFormat", [
    { no: 0, name: "JSON_FORMAT_UNKNOWN" },
    { no: 1, name: "ALLOW" },
    { no: 2, name: "LEGACY_BEST_EFFORT" },
  ]);
  Ar = class Ar extends m {
    constructor(t) {
      super();
      ((this.defaults = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ar().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ar().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ar().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(Ar, t, r);
    }
  };
  Ar.runtime = c;
  Ar.typeName = "google.protobuf.FeatureSetDefaults";
  Ar.fields = c.util.newFieldList(() => [
    { no: 1, name: "defaults", kind: "message", T: mr, repeated: !0 },
    { no: 4, name: "minimum_edition", kind: "enum", T: c.getEnumType(ft), opt: !0 },
    { no: 5, name: "maximum_edition", kind: "enum", T: c.getEnumType(ft), opt: !0 },
  ]);
  mr = class mr extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new mr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(mr, t, r);
    }
  };
  mr.runtime = c;
  mr.typeName = "google.protobuf.FeatureSetDefaults.FeatureSetEditionDefault";
  mr.fields = c.util.newFieldList(() => [
    { no: 3, name: "edition", kind: "enum", T: c.getEnumType(ft), opt: !0 },
    { no: 4, name: "overridable_features", kind: "message", T: R, opt: !0 },
    { no: 5, name: "fixed_features", kind: "message", T: R, opt: !0 },
  ]);
  fr = class fr extends m {
    constructor(t) {
      super();
      ((this.location = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(fr, t, r);
    }
  };
  fr.runtime = c;
  fr.typeName = "google.protobuf.SourceCodeInfo";
  fr.fields = c.util.newFieldList(() => [
    { no: 1, name: "location", kind: "message", T: dr, repeated: !0 },
  ]);
  dr = class dr extends m {
    constructor(t) {
      super();
      ((this.path = []),
        (this.span = []),
        (this.leadingDetachedComments = []),
        c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new dr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new dr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new dr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(dr, t, r);
    }
  };
  dr.runtime = c;
  dr.typeName = "google.protobuf.SourceCodeInfo.Location";
  dr.fields = c.util.newFieldList(() => [
    { no: 1, name: "path", kind: "scalar", T: 5, repeated: !0, packed: !0 },
    { no: 2, name: "span", kind: "scalar", T: 5, repeated: !0, packed: !0 },
    { no: 3, name: "leading_comments", kind: "scalar", T: 9, opt: !0 },
    { no: 4, name: "trailing_comments", kind: "scalar", T: 9, opt: !0 },
    { no: 6, name: "leading_detached_comments", kind: "scalar", T: 9, repeated: !0 },
  ]);
  Et = class Et extends m {
    constructor(t) {
      super();
      ((this.annotation = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Et().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Et().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Et().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(Et, t, r);
    }
  };
  Et.runtime = c;
  Et.typeName = "google.protobuf.GeneratedCodeInfo";
  Et.fields = c.util.newFieldList(() => [
    { no: 1, name: "annotation", kind: "message", T: pr, repeated: !0 },
  ]);
  pr = class pr extends m {
    constructor(t) {
      super();
      ((this.path = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(pr, t, r);
    }
  };
  pr.runtime = c;
  pr.typeName = "google.protobuf.GeneratedCodeInfo.Annotation";
  pr.fields = c.util.newFieldList(() => [
    { no: 1, name: "path", kind: "scalar", T: 5, repeated: !0, packed: !0 },
    { no: 2, name: "source_file", kind: "scalar", T: 9, opt: !0 },
    { no: 3, name: "begin", kind: "scalar", T: 5, opt: !0 },
    { no: 4, name: "end", kind: "scalar", T: 5, opt: !0 },
    { no: 5, name: "semantic", kind: "enum", T: c.getEnumType(Lg), opt: !0 },
  ]);
  (function (t) {
    ((t[(t.NONE = 0)] = "NONE"), (t[(t.SET = 1)] = "SET"), (t[(t.ALIAS = 2)] = "ALIAS"));
  })(Lg || (Lg = {}));
  c.util.setEnumType(Lg, "google.protobuf.GeneratedCodeInfo.Annotation.Semantic", [
    { no: 0, name: "NONE" },
    { no: 1, name: "SET" },
    { no: 2, name: "ALIAS" },
  ]);
});
var hr, kr, Or, $w, gr;
var yJ = p(() => {
  Ow();
  Lw();
  hr = class hr extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new hr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new hr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new hr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(hr, t, r);
    }
  };
  hr.runtime = c;
  hr.typeName = "google.protobuf.compiler.Version";
  hr.fields = c.util.newFieldList(() => [
    { no: 1, name: "major", kind: "scalar", T: 5, opt: !0 },
    { no: 2, name: "minor", kind: "scalar", T: 5, opt: !0 },
    { no: 3, name: "patch", kind: "scalar", T: 5, opt: !0 },
    { no: 4, name: "suffix", kind: "scalar", T: 9, opt: !0 },
  ]);
  kr = class kr extends m {
    constructor(t) {
      super();
      ((this.fileToGenerate = []),
        (this.protoFile = []),
        (this.sourceFileDescriptors = []),
        c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new kr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new kr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new kr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(kr, t, r);
    }
  };
  kr.runtime = c;
  kr.typeName = "google.protobuf.compiler.CodeGeneratorRequest";
  kr.fields = c.util.newFieldList(() => [
    { no: 1, name: "file_to_generate", kind: "scalar", T: 9, repeated: !0 },
    { no: 2, name: "parameter", kind: "scalar", T: 9, opt: !0 },
    { no: 15, name: "proto_file", kind: "message", T: et, repeated: !0 },
    { no: 17, name: "source_file_descriptors", kind: "message", T: et, repeated: !0 },
    { no: 3, name: "compiler_version", kind: "message", T: hr, opt: !0 },
  ]);
  Or = class Or extends m {
    constructor(t) {
      super();
      ((this.file = []), c.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Or().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Or().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Or().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(Or, t, r);
    }
  };
  Or.runtime = c;
  Or.typeName = "google.protobuf.compiler.CodeGeneratorResponse";
  Or.fields = c.util.newFieldList(() => [
    { no: 1, name: "error", kind: "scalar", T: 9, opt: !0 },
    { no: 2, name: "supported_features", kind: "scalar", T: 4, opt: !0 },
    { no: 3, name: "minimum_edition", kind: "scalar", T: 5, opt: !0 },
    { no: 4, name: "maximum_edition", kind: "scalar", T: 5, opt: !0 },
    { no: 15, name: "file", kind: "message", T: gr, repeated: !0 },
  ]);
  (function (t) {
    ((t[(t.NONE = 0)] = "NONE"),
      (t[(t.PROTO3_OPTIONAL = 1)] = "PROTO3_OPTIONAL"),
      (t[(t.SUPPORTS_EDITIONS = 2)] = "SUPPORTS_EDITIONS"));
  })($w || ($w = {}));
  c.util.setEnumType($w, "google.protobuf.compiler.CodeGeneratorResponse.Feature", [
    { no: 0, name: "FEATURE_NONE" },
    { no: 1, name: "FEATURE_PROTO3_OPTIONAL" },
    { no: 2, name: "FEATURE_SUPPORTS_EDITIONS" },
  ]);
  gr = class gr extends m {
    constructor(t) {
      super();
      c.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new gr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return c.util.equals(gr, t, r);
    }
  };
  gr.runtime = c;
  gr.typeName = "google.protobuf.compiler.CodeGeneratorResponse.File";
  gr.fields = c.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9, opt: !0 },
    { no: 2, name: "insertion_point", kind: "scalar", T: 9, opt: !0 },
    { no: 15, name: "content", kind: "scalar", T: 9, opt: !0 },
    { no: 16, name: "generated_code_info", kind: "message", T: Et, opt: !0 },
  ]);
});
var M;
var $g = p(() => {
  nt();
  M = class M extends m {
    constructor(t) {
      super();
      ((this.fileName = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new M().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new M().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new M().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(M, t, r);
    }
  };
  M.runtime = n;
  M.typeName = "google.protobuf.SourceContext";
  M.fields = n.util.newFieldList(() => [{ no: 1, name: "file_name", kind: "scalar", T: 9 }]);
});
var dt;
var Rw = p(() => {
  nt();
  dt = class dt extends m {
    constructor(t) {
      super();
      ((this.typeUrl = ""), (this.value = new Uint8Array(0)), n.util.initPartial(t, this));
    }
    toJson(t) {
      var r;
      if (this.typeUrl === "") return {};
      let e = this.typeUrlToName(this.typeUrl),
        s =
          (r = t === null || t === void 0 ? void 0 : t.typeRegistry) === null || r === void 0
            ? void 0
            : r.findMessage(e);
      if (!s)
        throw Error(
          `cannot encode message google.protobuf.Any to JSON: "${this.typeUrl}" is not in the type registry`,
        );
      let o = s.fromBinary(this.value).toJson(t);
      if (e.startsWith("google.protobuf.") || o === null || Array.isArray(o) || typeof o !== "object")
        o = { value: o };
      return ((o["@type"] = this.typeUrl), o);
    }
    fromJson(t, r) {
      var e;
      if (t === null || Array.isArray(t) || typeof t != "object")
        throw Error(
          `cannot decode message google.protobuf.Any from JSON: expected object but got ${t === null ? "null" : Array.isArray(t) ? "array" : typeof t}`,
        );
      if (Object.keys(t).length == 0) return this;
      let s = t["@type"];
      if (typeof s != "string" || s == "")
        throw Error('cannot decode message google.protobuf.Any from JSON: "@type" is empty');
      let i = this.typeUrlToName(s),
        o =
          (e = r === null || r === void 0 ? void 0 : r.typeRegistry) === null || e === void 0
            ? void 0
            : e.findMessage(i);
      if (!o)
        throw Error(
          `cannot decode message google.protobuf.Any from JSON: ${s} is not in the type registry`,
        );
      let a;
      if (i.startsWith("google.protobuf.") && Object.prototype.hasOwnProperty.call(t, "value"))
        a = o.fromJson(t.value, r);
      else {
        let u = Object.assign({}, t);
        (delete u["@type"], (a = o.fromJson(u, r)));
      }
      return (this.packFrom(a), this);
    }
    packFrom(t) {
      ((this.value = t.toBinary()), (this.typeUrl = this.typeNameToUrl(t.getType().typeName)));
    }
    unpackTo(t) {
      if (!this.is(t.getType())) return !1;
      return (t.fromBinary(this.value), !0);
    }
    unpack(t) {
      if (this.typeUrl === "") return;
      let r = t.findMessage(this.typeUrlToName(this.typeUrl));
      if (!r) return;
      return r.fromBinary(this.value);
    }
    is(t) {
      if (this.typeUrl === "") return !1;
      let r = this.typeUrlToName(this.typeUrl),
        e = "";
      if (typeof t === "string") e = t;
      else e = t.typeName;
      return r === e;
    }
    typeNameToUrl(t) {
      return `type.googleapis.com/${t}`;
    }
    typeUrlToName(t) {
      if (!t.length) throw Error(`invalid type url: ${t}`);
      let r = t.lastIndexOf("/"),
        e = r >= 0 ? t.substring(r + 1) : t;
      if (!e.length) throw Error(`invalid type url: ${t}`);
      return e;
    }
    static pack(t) {
      let r = new dt();
      return (r.packFrom(t), r);
    }
    static fromBinary(t, r) {
      return new dt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new dt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new dt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(dt, t, r);
    }
  };
  dt.runtime = n;
  dt.typeName = "google.protobuf.Any";
  dt.fields = n.util.newFieldList(() => [
    { no: 1, name: "type_url", kind: "scalar", T: 9 },
    { no: 2, name: "value", kind: "scalar", T: 12 },
  ]);
});
var st, Lr, wr, Xh, zh, $r, yr, Y;
var Dw = p(() => {
  nt();
  $g();
  Rw();
  (function (t) {
    ((t[(t.PROTO2 = 0)] = "PROTO2"), (t[(t.PROTO3 = 1)] = "PROTO3"), (t[(t.EDITIONS = 2)] = "EDITIONS"));
  })(st || (st = {}));
  n.util.setEnumType(st, "google.protobuf.Syntax", [
    { no: 0, name: "SYNTAX_PROTO2" },
    { no: 1, name: "SYNTAX_PROTO3" },
    { no: 2, name: "SYNTAX_EDITIONS" },
  ]);
  Lr = class Lr extends m {
    constructor(t) {
      super();
      ((this.name = ""),
        (this.fields = []),
        (this.oneofs = []),
        (this.options = []),
        (this.syntax = st.PROTO2),
        (this.edition = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Lr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Lr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Lr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Lr, t, r);
    }
  };
  Lr.runtime = n;
  Lr.typeName = "google.protobuf.Type";
  Lr.fields = n.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9 },
    { no: 2, name: "fields", kind: "message", T: wr, repeated: !0 },
    { no: 3, name: "oneofs", kind: "scalar", T: 9, repeated: !0 },
    { no: 4, name: "options", kind: "message", T: Y, repeated: !0 },
    { no: 5, name: "source_context", kind: "message", T: M },
    { no: 6, name: "syntax", kind: "enum", T: n.getEnumType(st) },
    { no: 7, name: "edition", kind: "scalar", T: 9 },
  ]);
  wr = class wr extends m {
    constructor(t) {
      super();
      ((this.kind = Xh.TYPE_UNKNOWN),
        (this.cardinality = zh.UNKNOWN),
        (this.number = 0),
        (this.name = ""),
        (this.typeUrl = ""),
        (this.oneofIndex = 0),
        (this.packed = !1),
        (this.options = []),
        (this.jsonName = ""),
        (this.defaultValue = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new wr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wr, t, r);
    }
  };
  wr.runtime = n;
  wr.typeName = "google.protobuf.Field";
  wr.fields = n.util.newFieldList(() => [
    { no: 1, name: "kind", kind: "enum", T: n.getEnumType(Xh) },
    { no: 2, name: "cardinality", kind: "enum", T: n.getEnumType(zh) },
    { no: 3, name: "number", kind: "scalar", T: 5 },
    { no: 4, name: "name", kind: "scalar", T: 9 },
    { no: 6, name: "type_url", kind: "scalar", T: 9 },
    { no: 7, name: "oneof_index", kind: "scalar", T: 5 },
    { no: 8, name: "packed", kind: "scalar", T: 8 },
    { no: 9, name: "options", kind: "message", T: Y, repeated: !0 },
    { no: 10, name: "json_name", kind: "scalar", T: 9 },
    { no: 11, name: "default_value", kind: "scalar", T: 9 },
  ]);
  (function (t) {
    ((t[(t.TYPE_UNKNOWN = 0)] = "TYPE_UNKNOWN"),
      (t[(t.TYPE_DOUBLE = 1)] = "TYPE_DOUBLE"),
      (t[(t.TYPE_FLOAT = 2)] = "TYPE_FLOAT"),
      (t[(t.TYPE_INT64 = 3)] = "TYPE_INT64"),
      (t[(t.TYPE_UINT64 = 4)] = "TYPE_UINT64"),
      (t[(t.TYPE_INT32 = 5)] = "TYPE_INT32"),
      (t[(t.TYPE_FIXED64 = 6)] = "TYPE_FIXED64"),
      (t[(t.TYPE_FIXED32 = 7)] = "TYPE_FIXED32"),
      (t[(t.TYPE_BOOL = 8)] = "TYPE_BOOL"),
      (t[(t.TYPE_STRING = 9)] = "TYPE_STRING"),
      (t[(t.TYPE_GROUP = 10)] = "TYPE_GROUP"),
      (t[(t.TYPE_MESSAGE = 11)] = "TYPE_MESSAGE"),
      (t[(t.TYPE_BYTES = 12)] = "TYPE_BYTES"),
      (t[(t.TYPE_UINT32 = 13)] = "TYPE_UINT32"),
      (t[(t.TYPE_ENUM = 14)] = "TYPE_ENUM"),
      (t[(t.TYPE_SFIXED32 = 15)] = "TYPE_SFIXED32"),
      (t[(t.TYPE_SFIXED64 = 16)] = "TYPE_SFIXED64"),
      (t[(t.TYPE_SINT32 = 17)] = "TYPE_SINT32"),
      (t[(t.TYPE_SINT64 = 18)] = "TYPE_SINT64"));
  })(Xh || (Xh = {}));
  n.util.setEnumType(Xh, "google.protobuf.Field.Kind", [
    { no: 0, name: "TYPE_UNKNOWN" },
    { no: 1, name: "TYPE_DOUBLE" },
    { no: 2, name: "TYPE_FLOAT" },
    { no: 3, name: "TYPE_INT64" },
    { no: 4, name: "TYPE_UINT64" },
    { no: 5, name: "TYPE_INT32" },
    { no: 6, name: "TYPE_FIXED64" },
    { no: 7, name: "TYPE_FIXED32" },
    { no: 8, name: "TYPE_BOOL" },
    { no: 9, name: "TYPE_STRING" },
    { no: 10, name: "TYPE_GROUP" },
    { no: 11, name: "TYPE_MESSAGE" },
    { no: 12, name: "TYPE_BYTES" },
    { no: 13, name: "TYPE_UINT32" },
    { no: 14, name: "TYPE_ENUM" },
    { no: 15, name: "TYPE_SFIXED32" },
    { no: 16, name: "TYPE_SFIXED64" },
    { no: 17, name: "TYPE_SINT32" },
    { no: 18, name: "TYPE_SINT64" },
  ]);
  (function (t) {
    ((t[(t.UNKNOWN = 0)] = "UNKNOWN"),
      (t[(t.OPTIONAL = 1)] = "OPTIONAL"),
      (t[(t.REQUIRED = 2)] = "REQUIRED"),
      (t[(t.REPEATED = 3)] = "REPEATED"));
  })(zh || (zh = {}));
  n.util.setEnumType(zh, "google.protobuf.Field.Cardinality", [
    { no: 0, name: "CARDINALITY_UNKNOWN" },
    { no: 1, name: "CARDINALITY_OPTIONAL" },
    { no: 2, name: "CARDINALITY_REQUIRED" },
    { no: 3, name: "CARDINALITY_REPEATED" },
  ]);
  $r = class $r extends m {
    constructor(t) {
      super();
      ((this.name = ""),
        (this.enumvalue = []),
        (this.options = []),
        (this.syntax = st.PROTO2),
        (this.edition = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $r().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $r().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $r().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($r, t, r);
    }
  };
  $r.runtime = n;
  $r.typeName = "google.protobuf.Enum";
  $r.fields = n.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9 },
    { no: 2, name: "enumvalue", kind: "message", T: yr, repeated: !0 },
    { no: 3, name: "options", kind: "message", T: Y, repeated: !0 },
    { no: 4, name: "source_context", kind: "message", T: M },
    { no: 5, name: "syntax", kind: "enum", T: n.getEnumType(st) },
    { no: 6, name: "edition", kind: "scalar", T: 9 },
  ]);
  yr = class yr extends m {
    constructor(t) {
      super();
      ((this.name = ""), (this.number = 0), (this.options = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new yr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new yr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new yr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(yr, t, r);
    }
  };
  yr.runtime = n;
  yr.typeName = "google.protobuf.EnumValue";
  yr.fields = n.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9 },
    { no: 2, name: "number", kind: "scalar", T: 5 },
    { no: 3, name: "options", kind: "message", T: Y, repeated: !0 },
  ]);
  Y = class Y extends m {
    constructor(t) {
      super();
      ((this.name = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Y().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Y().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Y().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Y, t, r);
    }
  };
  Y.runtime = n;
  Y.typeName = "google.protobuf.Option";
  Y.fields = n.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9 },
    { no: 2, name: "value", kind: "message", T: dt },
  ]);
});
var Rr, Jr, xr;
var JJ = p(() => {
  Dw();
  $g();
  nt();
  Rr = class Rr extends m {
    constructor(t) {
      super();
      ((this.name = ""),
        (this.methods = []),
        (this.options = []),
        (this.version = ""),
        (this.mixins = []),
        (this.syntax = st.PROTO2),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Rr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Rr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Rr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Rr, t, r);
    }
  };
  Rr.runtime = n;
  Rr.typeName = "google.protobuf.Api";
  Rr.fields = n.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9 },
    { no: 2, name: "methods", kind: "message", T: Jr, repeated: !0 },
    { no: 3, name: "options", kind: "message", T: Y, repeated: !0 },
    { no: 4, name: "version", kind: "scalar", T: 9 },
    { no: 5, name: "source_context", kind: "message", T: M },
    { no: 6, name: "mixins", kind: "message", T: xr, repeated: !0 },
    { no: 7, name: "syntax", kind: "enum", T: n.getEnumType(st) },
  ]);
  Jr = class Jr extends m {
    constructor(t) {
      super();
      ((this.name = ""),
        (this.requestTypeUrl = ""),
        (this.requestStreaming = !1),
        (this.responseTypeUrl = ""),
        (this.responseStreaming = !1),
        (this.options = []),
        (this.syntax = st.PROTO2),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Jr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Jr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Jr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Jr, t, r);
    }
  };
  Jr.runtime = n;
  Jr.typeName = "google.protobuf.Method";
  Jr.fields = n.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9 },
    { no: 2, name: "request_type_url", kind: "scalar", T: 9 },
    { no: 3, name: "request_streaming", kind: "scalar", T: 8 },
    { no: 4, name: "response_type_url", kind: "scalar", T: 9 },
    { no: 5, name: "response_streaming", kind: "scalar", T: 8 },
    { no: 6, name: "options", kind: "message", T: Y, repeated: !0 },
    { no: 7, name: "syntax", kind: "enum", T: n.getEnumType(st) },
  ]);
  xr = class xr extends m {
    constructor(t) {
      super();
      ((this.name = ""), (this.root = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xr, t, r);
    }
  };
  xr.runtime = n;
  xr.typeName = "google.protobuf.Mixin";
  xr.fields = n.util.newFieldList(() => [
    { no: 1, name: "name", kind: "scalar", T: 9 },
    { no: 2, name: "root", kind: "scalar", T: 9 },
  ]);
});
var Dr;
var xJ = p(() => {
  Pr();
  nt();
  Dr = class Dr extends m {
    constructor(t) {
      super();
      ((this.seconds = S.zero), (this.nanos = 0), n.util.initPartial(t, this));
    }
    fromJson(t, r) {
      if (typeof t !== "string")
        throw Error(`cannot decode google.protobuf.Duration from JSON: ${n.json.debug(t)}`);
      let e = t.match(/^(-?[0-9]+)(?:\.([0-9]+))?s/);
      if (e === null)
        throw Error(`cannot decode google.protobuf.Duration from JSON: ${n.json.debug(t)}`);
      let s = Number(e[1]);
      if (s > 315576000000 || s < -315576000000)
        throw Error(`cannot decode google.protobuf.Duration from JSON: ${n.json.debug(t)}`);
      if (((this.seconds = S.parse(s)), typeof e[2] == "string")) {
        let i = e[2] + "0".repeat(9 - e[2].length);
        if (((this.nanos = parseInt(i)), s < 0 || Object.is(s, -0))) this.nanos = -this.nanos;
      }
      return this;
    }
    toJson(t) {
      if (Number(this.seconds) > 315576000000 || Number(this.seconds) < -315576000000)
        throw Error("cannot encode google.protobuf.Duration to JSON: value out of range");
      let r = this.seconds.toString();
      if (this.nanos !== 0) {
        let e = Math.abs(this.nanos).toString();
        if (((e = "0".repeat(9 - e.length) + e), e.substring(3) === "000000")) e = e.substring(0, 3);
        else if (e.substring(6) === "000") e = e.substring(0, 6);
        if (((r += "." + e), this.nanos < 0 && Number(this.seconds) == 0)) r = "-" + r;
      }
      return r + "s";
    }
    static fromBinary(t, r) {
      return new Dr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Dr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Dr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Dr, t, r);
    }
  };
  Dr.runtime = n;
  Dr.typeName = "google.protobuf.Duration";
  Dr.fields = n.util.newFieldList(() => [
    { no: 1, name: "seconds", kind: "scalar", T: 3 },
    { no: 2, name: "nanos", kind: "scalar", T: 5 },
  ]);
});
var Cr;
var SJ = p(() => {
  nt();
  Cr = class Cr extends m {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Cr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Cr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Cr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Cr, t, r);
    }
  };
  Cr.runtime = n;
  Cr.typeName = "google.protobuf.Empty";
  Cr.fields = n.util.newFieldList(() => []);
});
var Ur;
var _J = p(() => {
  nt();
  Ur = class Ur extends m {
    constructor(t) {
      super();
      ((this.paths = []), n.util.initPartial(t, this));
    }
    toJson(t) {
      function r(e) {
        let s = !1,
          i = [];
        for (let o = 0; o < e.length; o++) {
          let a = e.charAt(o);
          switch (a) {
            case "_":
              s = !0;
              break;
            case "0":
            case "1":
            case "2":
            case "3":
            case "4":
            case "5":
            case "6":
            case "7":
            case "8":
            case "9":
              (i.push(a), (s = !1));
              break;
            default:
              if (s) ((s = !1), (a = a.toUpperCase()));
              i.push(a);
              break;
          }
        }
        return i.join("");
      }
      return this.paths
        .map((e) => {
          if (e.match(/_[0-9]?_/g) || e.match(/[A-Z]/g))
            throw Error(
              'cannot encode google.protobuf.FieldMask to JSON: lowerCamelCase of path name "' +
                e +
                '" is irreversible',
            );
          return r(e);
        })
        .join(",");
    }
    fromJson(t, r) {
      if (typeof t !== "string")
        throw Error("cannot decode google.protobuf.FieldMask from JSON: " + n.json.debug(t));
      if (t === "") return this;
      function e(s) {
        if (s.includes("_"))
          throw Error(
            "cannot decode google.protobuf.FieldMask from JSON: path names must be lowerCamelCase",
          );
        let i = s.replace(/[A-Z]/g, (o) => "_" + o.toLowerCase());
        return i[0] === "_" ? i.substring(1) : i;
      }
      return ((this.paths = t.split(",").map(e)), this);
    }
    static fromBinary(t, r) {
      return new Ur().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ur().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ur().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ur, t, r);
    }
  };
  Ur.runtime = n;
  Ur.typeName = "google.protobuf.FieldMask";
  Ur.fields = n.util.newFieldList(() => [{ no: 1, name: "paths", kind: "scalar", T: 9, repeated: !0 }]);
});
var Vh, it, V, Bt;
var EJ = p(() => {
  nt();
  (function (t) {
    t[(t.NULL_VALUE = 0)] = "NULL_VALUE";
  })(Vh || (Vh = {}));
  n.util.setEnumType(Vh, "google.protobuf.NullValue", [{ no: 0, name: "NULL_VALUE" }]);
  it = class it extends m {
    constructor(t) {
      super();
      ((this.fields = {}), n.util.initPartial(t, this));
    }
    toJson(t) {
      let r = {};
      for (let [e, s] of Object.entries(this.fields)) r[e] = s.toJson(t);
      return r;
    }
    fromJson(t, r) {
      if (typeof t != "object" || t == null || Array.isArray(t))
        throw Error("cannot decode google.protobuf.Struct from JSON " + n.json.debug(t));
      for (let [e, s] of Object.entries(t)) this.fields[e] = V.fromJson(s);
      return this;
    }
    static fromBinary(t, r) {
      return new it().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new it().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new it().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(it, t, r);
    }
  };
  it.runtime = n;
  it.typeName = "google.protobuf.Struct";
  it.fields = n.util.newFieldList(() => [
    { no: 1, name: "fields", kind: "map", K: 9, V: { kind: "message", T: V } },
  ]);
  V = class V extends m {
    constructor(t) {
      super();
      ((this.kind = { case: void 0 }), n.util.initPartial(t, this));
    }
    toJson(t) {
      switch (this.kind.case) {
        case "nullValue":
          return null;
        case "numberValue":
          if (!Number.isFinite(this.kind.value))
            throw Error("google.protobuf.Value cannot be NaN or Infinity");
          return this.kind.value;
        case "boolValue":
          return this.kind.value;
        case "stringValue":
          return this.kind.value;
        case "structValue":
        case "listValue":
          return this.kind.value.toJson(Object.assign(Object.assign({}, t), { emitDefaultValues: !0 }));
      }
      throw Error("google.protobuf.Value must have a value");
    }
    fromJson(t, r) {
      switch (typeof t) {
        case "number":
          this.kind = { case: "numberValue", value: t };
          break;
        case "string":
          this.kind = { case: "stringValue", value: t };
          break;
        case "boolean":
          this.kind = { case: "boolValue", value: t };
          break;
        case "object":
          if (t === null) this.kind = { case: "nullValue", value: Vh.NULL_VALUE };
          else if (Array.isArray(t)) this.kind = { case: "listValue", value: Bt.fromJson(t) };
          else this.kind = { case: "structValue", value: it.fromJson(t) };
          break;
        default:
          throw Error("cannot decode google.protobuf.Value from JSON " + n.json.debug(t));
      }
      return this;
    }
    static fromBinary(t, r) {
      return new V().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new V().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new V().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(V, t, r);
    }
  };
  V.runtime = n;
  V.typeName = "google.protobuf.Value";
  V.fields = n.util.newFieldList(() => [
    { no: 1, name: "null_value", kind: "enum", T: n.getEnumType(Vh), oneof: "kind" },
    { no: 2, name: "number_value", kind: "scalar", T: 1, oneof: "kind" },
    { no: 3, name: "string_value", kind: "scalar", T: 9, oneof: "kind" },
    { no: 4, name: "bool_value", kind: "scalar", T: 8, oneof: "kind" },
    { no: 5, name: "struct_value", kind: "message", T: it, oneof: "kind" },
    { no: 6, name: "list_value", kind: "message", T: Bt, oneof: "kind" },
  ]);
  Bt = class Bt extends m {
    constructor(t) {
      super();
      ((this.values = []), n.util.initPartial(t, this));
    }
    toJson(t) {
      return this.values.map((r) => r.toJson());
    }
    fromJson(t, r) {
      if (!Array.isArray(t))
        throw Error("cannot decode google.protobuf.ListValue from JSON " + n.json.debug(t));
      for (let e of t) this.values.push(V.fromJson(e));
      return this;
    }
    static fromBinary(t, r) {
      return new Bt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bt, t, r);
    }
  };
  Bt.runtime = n;
  Bt.typeName = "google.protobuf.ListValue";
  Bt.fields = n.util.newFieldList(() => [
    { no: 1, name: "values", kind: "message", T: V, repeated: !0 },
  ]);
});
var qt;
var BJ = p(() => {
  Pr();
  nt();
  qt = class qt extends m {
    constructor(t) {
      super();
      ((this.seconds = S.zero), (this.nanos = 0), n.util.initPartial(t, this));
    }
    fromJson(t, r) {
      if (typeof t !== "string")
        throw Error(`cannot decode google.protobuf.Timestamp from JSON: ${n.json.debug(t)}`);
      let e = t.match(
        /^([0-9]{4})-([0-9]{2})-([0-9]{2})T([0-9]{2}):([0-9]{2}):([0-9]{2})(?:Z|\.([0-9]{3,9})Z|([+-][0-9][0-9]:[0-9][0-9]))$/,
      );
      if (!e) throw Error("cannot decode google.protobuf.Timestamp from JSON: invalid RFC 3339 string");
      let s = Date.parse(
        e[1] + "-" + e[2] + "-" + e[3] + "T" + e[4] + ":" + e[5] + ":" + e[6] + (e[8] ? e[8] : "Z"),
      );
      if (Number.isNaN(s))
        throw Error("cannot decode google.protobuf.Timestamp from JSON: invalid RFC 3339 string");
      if (s < Date.parse("0001-01-01T00:00:00Z") || s > Date.parse("9999-12-31T23:59:59Z"))
        throw Error(
          "cannot decode message google.protobuf.Timestamp from JSON: must be from 0001-01-01T00:00:00Z to 9999-12-31T23:59:59Z inclusive",
        );
      if (((this.seconds = S.parse(s / 1000)), (this.nanos = 0), e[7]))
        this.nanos = parseInt("1" + e[7] + "0".repeat(9 - e[7].length)) - 1e9;
      return this;
    }
    toJson(t) {
      let r = Number(this.seconds) * 1000;
      if (r < Date.parse("0001-01-01T00:00:00Z") || r > Date.parse("9999-12-31T23:59:59Z"))
        throw Error(
          "cannot encode google.protobuf.Timestamp to JSON: must be from 0001-01-01T00:00:00Z to 9999-12-31T23:59:59Z inclusive",
        );
      if (this.nanos < 0)
        throw Error("cannot encode google.protobuf.Timestamp to JSON: nanos must not be negative");
      let e = "Z";
      if (this.nanos > 0) {
        let s = (this.nanos + 1e9).toString().substring(1);
        if (s.substring(3) === "000000") e = "." + s.substring(0, 3) + "Z";
        else if (s.substring(6) === "000") e = "." + s.substring(0, 6) + "Z";
        else e = "." + s + "Z";
      }
      return new Date(r).toISOString().replace(".000Z", e);
    }
    toDate() {
      return new Date(Number(this.seconds) * 1000 + Math.ceil(this.nanos / 1e6));
    }
    static now() {
      return qt.fromDate(new Date());
    }
    static fromDate(t) {
      let r = t.getTime();
      return new qt({ seconds: S.parse(Math.floor(r / 1000)), nanos: (r % 1000) * 1e6 });
    }
    static fromBinary(t, r) {
      return new qt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qt, t, r);
    }
  };
  qt.runtime = n;
  qt.typeName = "google.protobuf.Timestamp";
  qt.fields = n.util.newFieldList(() => [
    { no: 1, name: "seconds", kind: "scalar", T: 3 },
    { no: 2, name: "nanos", kind: "scalar", T: 5 },
  ]);
});
var bt, It, Pt, Nt, Tt, vt, At, kt, Ot;
var qJ = p(() => {
  nt();
  Nr();
  Pr();
  bt = class bt extends m {
    constructor(t) {
      super();
      ((this.value = 0), n.util.initPartial(t, this));
    }
    toJson(t) {
      return n.json.writeScalar(h.DOUBLE, this.value, !0);
    }
    fromJson(t, r) {
      try {
        this.value = n.json.readScalar(h.DOUBLE, t);
      } catch (e) {
        let s = 'cannot decode message google.protobuf.DoubleValue from JSON"';
        if (e instanceof Error && e.message.length > 0) s += `: ${e.message}`;
        throw Error(s);
      }
      return this;
    }
    static fromBinary(t, r) {
      return new bt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bt, t, r);
    }
  };
  bt.runtime = n;
  bt.typeName = "google.protobuf.DoubleValue";
  bt.fields = n.util.newFieldList(() => [{ no: 1, name: "value", kind: "scalar", T: 1 }]);
  bt.fieldWrapper = {
    wrapField(t) {
      return new bt({ value: t });
    },
    unwrapField(t) {
      return t.value;
    },
  };
  It = class It extends m {
    constructor(t) {
      super();
      ((this.value = 0), n.util.initPartial(t, this));
    }
    toJson(t) {
      return n.json.writeScalar(h.FLOAT, this.value, !0);
    }
    fromJson(t, r) {
      try {
        this.value = n.json.readScalar(h.FLOAT, t);
      } catch (e) {
        let s = 'cannot decode message google.protobuf.FloatValue from JSON"';
        if (e instanceof Error && e.message.length > 0) s += `: ${e.message}`;
        throw Error(s);
      }
      return this;
    }
    static fromBinary(t, r) {
      return new It().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new It().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new It().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(It, t, r);
    }
  };
  It.runtime = n;
  It.typeName = "google.protobuf.FloatValue";
  It.fields = n.util.newFieldList(() => [{ no: 1, name: "value", kind: "scalar", T: 2 }]);
  It.fieldWrapper = {
    wrapField(t) {
      return new It({ value: t });
    },
    unwrapField(t) {
      return t.value;
    },
  };
  Pt = class Pt extends m {
    constructor(t) {
      super();
      ((this.value = S.zero), n.util.initPartial(t, this));
    }
    toJson(t) {
      return n.json.writeScalar(h.INT64, this.value, !0);
    }
    fromJson(t, r) {
      try {
        this.value = n.json.readScalar(h.INT64, t);
      } catch (e) {
        let s = 'cannot decode message google.protobuf.Int64Value from JSON"';
        if (e instanceof Error && e.message.length > 0) s += `: ${e.message}`;
        throw Error(s);
      }
      return this;
    }
    static fromBinary(t, r) {
      return new Pt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pt, t, r);
    }
  };
  Pt.runtime = n;
  Pt.typeName = "google.protobuf.Int64Value";
  Pt.fields = n.util.newFieldList(() => [{ no: 1, name: "value", kind: "scalar", T: 3 }]);
  Pt.fieldWrapper = {
    wrapField(t) {
      return new Pt({ value: t });
    },
    unwrapField(t) {
      return t.value;
    },
  };
  Nt = class Nt extends m {
    constructor(t) {
      super();
      ((this.value = S.zero), n.util.initPartial(t, this));
    }
    toJson(t) {
      return n.json.writeScalar(h.UINT64, this.value, !0);
    }
    fromJson(t, r) {
      try {
        this.value = n.json.readScalar(h.UINT64, t);
      } catch (e) {
        let s = 'cannot decode message google.protobuf.UInt64Value from JSON"';
        if (e instanceof Error && e.message.length > 0) s += `: ${e.message}`;
        throw Error(s);
      }
      return this;
    }
    static fromBinary(t, r) {
      return new Nt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Nt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Nt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Nt, t, r);
    }
  };
  Nt.runtime = n;
  Nt.typeName = "google.protobuf.UInt64Value";
  Nt.fields = n.util.newFieldList(() => [{ no: 1, name: "value", kind: "scalar", T: 4 }]);
  Nt.fieldWrapper = {
    wrapField(t) {
      return new Nt({ value: t });
    },
    unwrapField(t) {
      return t.value;
    },
  };
  Tt = class Tt extends m {
    constructor(t) {
      super();
      ((this.value = 0), n.util.initPartial(t, this));
    }
    toJson(t) {
      return n.json.writeScalar(h.INT32, this.value, !0);
    }
    fromJson(t, r) {
      try {
        this.value = n.json.readScalar(h.INT32, t);
      } catch (e) {
        let s = 'cannot decode message google.protobuf.Int32Value from JSON"';
        if (e instanceof Error && e.message.length > 0) s += `: ${e.message}`;
        throw Error(s);
      }
      return this;
    }
    static fromBinary(t, r) {
      return new Tt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Tt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Tt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Tt, t, r);
    }
  };
  Tt.runtime = n;
  Tt.typeName = "google.protobuf.Int32Value";
  Tt.fields = n.util.newFieldList(() => [{ no: 1, name: "value", kind: "scalar", T: 5 }]);
  Tt.fieldWrapper = {
    wrapField(t) {
      return new Tt({ value: t });
    },
    unwrapField(t) {
      return t.value;
    },
  };
  vt = class vt extends m {
    constructor(t) {
      super();
      ((this.value = 0), n.util.initPartial(t, this));
    }
    toJson(t) {
      return n.json.writeScalar(h.UINT32, this.value, !0);
    }
    fromJson(t, r) {
      try {
        this.value = n.json.readScalar(h.UINT32, t);
      } catch (e) {
        let s = 'cannot decode message google.protobuf.UInt32Value from JSON"';
        if (e instanceof Error && e.message.length > 0) s += `: ${e.message}`;
        throw Error(s);
      }
      return this;
    }
    static fromBinary(t, r) {
      return new vt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(vt, t, r);
    }
  };
  vt.runtime = n;
  vt.typeName = "google.protobuf.UInt32Value";
  vt.fields = n.util.newFieldList(() => [{ no: 1, name: "value", kind: "scalar", T: 13 }]);
  vt.fieldWrapper = {
    wrapField(t) {
      return new vt({ value: t });
    },
    unwrapField(t) {
      return t.value;
    },
  };
  At = class At extends m {
    constructor(t) {
      super();
      ((this.value = !1), n.util.initPartial(t, this));
    }
    toJson(t) {
      return n.json.writeScalar(h.BOOL, this.value, !0);
    }
    fromJson(t, r) {
      try {
        this.value = n.json.readScalar(h.BOOL, t);
      } catch (e) {
        let s = 'cannot decode message google.protobuf.BoolValue from JSON"';
        if (e instanceof Error && e.message.length > 0) s += `: ${e.message}`;
        throw Error(s);
      }
      return this;
    }
    static fromBinary(t, r) {
      return new At().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new At().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new At().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(At, t, r);
    }
  };
  At.runtime = n;
  At.typeName = "google.protobuf.BoolValue";
  At.fields = n.util.newFieldList(() => [{ no: 1, name: "value", kind: "scalar", T: 8 }]);
  At.fieldWrapper = {
    wrapField(t) {
      return new At({ value: t });
    },
    unwrapField(t) {
      return t.value;
    },
  };
  kt = class kt extends m {
    constructor(t) {
      super();
      ((this.value = ""), n.util.initPartial(t, this));
    }
    toJson(t) {
      return n.json.writeScalar(h.STRING, this.value, !0);
    }
    fromJson(t, r) {
      try {
        this.value = n.json.readScalar(h.STRING, t);
      } catch (e) {
        let s = 'cannot decode message google.protobuf.StringValue from JSON"';
        if (e instanceof Error && e.message.length > 0) s += `: ${e.message}`;
        throw Error(s);
      }
      return this;
    }
    static fromBinary(t, r) {
      return new kt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new kt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new kt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(kt, t, r);
    }
  };
  kt.runtime = n;
  kt.typeName = "google.protobuf.StringValue";
  kt.fields = n.util.newFieldList(() => [{ no: 1, name: "value", kind: "scalar", T: 9 }]);
  kt.fieldWrapper = {
    wrapField(t) {
      return new kt({ value: t });
    },
    unwrapField(t) {
      return t.value;
    },
  };
  Ot = class Ot extends m {
    constructor(t) {
      super();
      ((this.value = new Uint8Array(0)), n.util.initPartial(t, this));
    }
    toJson(t) {
      return n.json.writeScalar(h.BYTES, this.value, !0);
    }
    fromJson(t, r) {
      try {
        this.value = n.json.readScalar(h.BYTES, t);
      } catch (e) {
        let s = 'cannot decode message google.protobuf.BytesValue from JSON"';
        if (e instanceof Error && e.message.length > 0) s += `: ${e.message}`;
        throw Error(s);
      }
      return this;
    }
    static fromBinary(t, r) {
      return new Ot().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ot().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ot().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ot, t, r);
    }
  };
  Ot.runtime = n;
  Ot.typeName = "google.protobuf.BytesValue";
  Ot.fields = n.util.newFieldList(() => [{ no: 1, name: "value", kind: "scalar", T: 12 }]);
  Ot.fieldWrapper = {
    wrapField(t) {
      return new Ot({ value: t });
    },
    unwrapField(t) {
      return t.value;
    },
  };
});
var E = p(() => {
  nt();
  Pr();
  yJ();
  JJ();
  Rw();
  Lw();
  xJ();
  SJ();
  _J();
  $g();
  EJ();
  BJ();
  Dw();
  qJ();
});
function f(t, r, e) {
  return (Object.defineProperty(t, r, { value: e, writable: !0, enumerable: !0, configurable: !0 }), e);
}
function bJ(t, r, e) {
  if (e.charAt(0) !== "#") return { kind: "scalar", T: Number(e) };
  let s = r[Number(e.slice(1))];
  return typeof s === "function" ? { kind: "message", T: s } : { kind: "enum", T: t.getEnumType(s) };
}
function NE(t) {
  if (t === "?") return { opt: !0 };
  if (t === "*") return { repeated: !0 };
  return t === void 0 ? PE : { oneof: t };
}
function TE(t, r) {
  let [e, ...s] = r,
    i = e.split("|"),
    o = [];
  for (let a = 1; a < i.length; a++) {
    let u = i[a].split(" "),
      l,
      g = u[u.length - 1];
    if (g !== void 0 && g.charAt(0) === "=") ((l = g.slice(1)), u.pop());
    let y = Number(u[0]),
      _ = u[1],
      q = u[2],
      P = u[3],
      I = q.charAt(q.length - 1);
    if (I === "?" || I === "*") ((P = I), (q = q.slice(0, -1)));
    let D = q.indexOf(",");
    if (D !== -1) {
      let Lh = { no: y, name: _, kind: "map", K: Number(q.slice(0, D)), V: bJ(t, s, q.slice(D + 1)) };
      if (l !== void 0) Lh.jsonName = l;
      o.push(Lh);
      continue;
    }
    let ai = Object.assign({ no: y, name: _ }, bJ(t, s, q), NE(P));
    if (l !== void 0) ai.jsonName = l;
    o.push(ai);
  }
  return o;
}
function vE(t) {
  let r = t[0],
    e = r.indexOf("|");
  return e === -1 ? r : r.slice(0, e);
}
function AE(t) {
  return "$" in t && typeof t.$ === "function" && "$p" in t && typeof t.$p === "function";
}
function IJ(t) {
  if (!AE(t)) throw TypeError(`${t.name} has no compact message descriptor`);
  return t;
}
function kE(t, r) {
  let e = (t.charAt(0) + t.slice(1).replace(/[A-Z]/g, (i) => "_" + i)).toLowerCase() + "_",
    s = [];
  for (let i of r) {
    if (!i.toLowerCase().startsWith(e)) return r.slice();
    let o = i.slice(e.length);
    if (o === "" || /^[0-9]/.test(o)) return r.slice();
    s.push(o);
  }
  return s;
}
function OE(t) {
  return (t.charAt(0) + t.slice(1).replace(/[A-Z]/g, (r) => "_" + r)).toUpperCase() + "_";
}
function w(t, r, e, s, i) {
  let o = e.slice(e.lastIndexOf(".") + 1),
    a,
    u;
  if (i === 1) {
    let y = OE(o);
    ((u = s.map((_) => _[1])), (a = u.map((_) => y + _)));
  } else ((a = s.map((y) => y[1])), (u = i === void 0 ? kE(o, a) : i));
  let l = {},
    g = [];
  for (let y = 0; y < s.length; y++) {
    let _ = s[y][0];
    ((l[u[y]] = _), (l[_] = u[y]), g.push({ no: _, name: a[y] }));
  }
  return (t.util.setEnumType(l, r + e, g), l);
}
var PE, d;
var B = p(() => {
  E();
  PE = {};
  d = class d extends m {
    static get typeName() {
      let t = IJ(this);
      return f(t, "typeName", t.$p() + vE(t.$()));
    }
    static get fields() {
      let t = IJ(this),
        r = t.$(),
        e = t.runtime,
        s = () => TE(e, r);
      return f(t, "fields", e.util.newFieldList(s));
    }
  };
});
var Zh = "agent.v1.",
  j,
  yn,
  Cw,
  PJ,
  Uw,
  Fr,
  li,
  mi,
  fi,
  di,
  pi,
  hi,
  gi,
  wi,
  yi,
  Ji,
  xi,
  Si,
  _i;
var NJ = p(() => {
  E();
  B();
  j = class j extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return Zh;
    }
  };
  ((yn = w(
    n,
    Zh,
    "SubagentExecutionEnvironment",
    [
      [0, "UNSPECIFIED"],
      [1, "LOCAL"],
      [2, "CLOUD"],
    ],
    1,
  )),
    (Cw = w(
      n,
      Zh,
      "SubagentBackgroundReason",
      [
        [0, "UNSPECIFIED"],
        [1, "AGENT_REQUEST"],
        [2, "USER_REQUEST"],
        [3, "QUEUED_FOLLOW_UP"],
      ],
      1,
    )),
    (PJ = w(
      n,
      Zh,
      "BackgroundTaskCompletionReason",
      [
        [0, "UNSPECIFIED"],
        [1, "TASK_FINISHED"],
        [2, "TASK_PROGRESS"],
        [3, "WORKER_REPARENTED"],
        [4, "WORKER_MESSAGE"],
        [5, "WORKER_NEEDS_ATTENTION"],
        [6, "PROJECT_SESSION_MESSAGE"],
      ],
      1,
    )),
    (Uw = w(
      n,
      Zh,
      "TaskMode",
      [
        [0, "UNSPECIFIED"],
        [1, "AGENT"],
        [2, "PLAN"],
      ],
      1,
    )));
  Fr = class Fr extends j {
    constructor(t) {
      super();
      ((this.type = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fr, t, r);
    }
    static $() {
      return [
        "SubagentType|1 unspecified #0 type|2 computer_use #1 type|3 custom #2 type|4 explore #3 type|5 media_review #4 type|6 bash #5 type|7 browser_use #6 type|8 shell #7 type|9 vm_setup_helper #8 type|10 debug #9 type|11 cursor_guide #10 type|12 watch_video #11 type|13 computer_use_v2 #12 type",
        li,
        mi,
        _i,
        fi,
        di,
        pi,
        gi,
        hi,
        wi,
        yi,
        Ji,
        xi,
        Si,
      ];
    }
  };
  li = class li extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new li().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new li().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new li().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(li, t, r);
    }
    static $() {
      return ["SubagentTypeUnspecified"];
    }
  };
  mi = class mi extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new mi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(mi, t, r);
    }
    static $() {
      return ["SubagentTypeComputerUse"];
    }
  };
  fi = class fi extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new fi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fi, t, r);
    }
    static $() {
      return ["SubagentTypeExplore"];
    }
  };
  di = class di extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new di().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new di().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new di().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(di, t, r);
    }
    static $() {
      return ["SubagentTypeMediaReview"];
    }
  };
  pi = class pi extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new pi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pi, t, r);
    }
    static $() {
      return ["SubagentTypeBash"];
    }
  };
  hi = class hi extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new hi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new hi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new hi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(hi, t, r);
    }
    static $() {
      return ["SubagentTypeShell"];
    }
  };
  gi = class gi extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new gi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(gi, t, r);
    }
    static $() {
      return ["SubagentTypeBrowserUse"];
    }
  };
  wi = class wi extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new wi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wi, t, r);
    }
    static $() {
      return ["SubagentTypeVmSetupHelper"];
    }
  };
  yi = class yi extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new yi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new yi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new yi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(yi, t, r);
    }
    static $() {
      return ["SubagentTypeDebug"];
    }
  };
  Ji = class Ji extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ji().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ji().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ji().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ji, t, r);
    }
    static $() {
      return ["SubagentTypeCursorGuide"];
    }
  };
  xi = class xi extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new xi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xi, t, r);
    }
    static $() {
      return ["SubagentTypeWatchVideo"];
    }
  };
  Si = class Si extends j {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Si().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Si().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Si().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Si, t, r);
    }
    static $() {
      return ["SubagentTypeComputerUseV2"];
    }
  };
  _i = class _i extends j {
    constructor(t) {
      super();
      ((this.name = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _i().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _i().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _i().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_i, t, r);
    }
    static $() {
      return ["SubagentTypeCustom|1 name 9"];
    }
  };
});
var Rg = "agent.v1.",
  Dg,
  Ei,
  Bi,
  LE,
  ot,
  TJ,
  vJ;
var Cg = p(() => {
  E();
  B();
  Dg = class Dg extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return Rg;
    }
  };
  Ei = class Ei extends Dg {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ei().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ei().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ei().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ei, t, r);
    }
    static $() {
      return ["NetworkPolicyLoggingConfig|1 decision_log_path 9?|2 log_format 9?"];
    }
  };
  Bi = class Bi extends Dg {
    constructor(t) {
      super();
      ((this.deny = []), (this.allow = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bi, t, r);
    }
    static $() {
      return [
        "NetworkPolicy|1 version 13?|2 default_action #0?|3 deny 9*|4 allow 9*|5 logging #1?",
        LE,
        Ei,
      ];
    }
  };
  LE = w(
    n,
    Rg,
    "NetworkPolicy.DefaultAction",
    [
      [0, "UNSPECIFIED"],
      [1, "ALLOW"],
      [2, "DENY"],
    ],
    1,
  );
  ot = class ot extends Dg {
    constructor(t) {
      super();
      ((this.type = TJ.UNSPECIFIED),
        (this.additionalReadwritePaths = []),
        (this.additionalReadonlyPaths = []),
        (this.readBoundary = vJ.UNSPECIFIED),
        (this.additionalReadPaths = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ot().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ot().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ot().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ot, t, r);
    }
    static $() {
      return [
        "SandboxPolicy|1 type #0|2 network_access 8?|3 additional_readwrite_paths 9*|4 additional_readonly_paths 9*|5 debug_output_dir 9?|7 disable_tmp_write 8?|8 allowlist_escalated 8?|9 enable_shared_build_cache 8?|10 network_policy #1?|11 network_policy_strict 8?|12 capture_denies 8?|13 skip_statsig_defaults 8?|14 read_boundary #2|15 additional_read_paths 9*|16 allow_user_override_read_paths 8?|17 private_tmp 8?",
        TJ,
        Bi,
        vJ,
      ];
    }
  };
  ((TJ = w(
    n,
    Rg,
    "SandboxPolicy.Type",
    [
      [0, "UNSPECIFIED"],
      [1, "INSECURE_NONE"],
      [2, "WORKSPACE_READWRITE"],
      [3, "WORKSPACE_READONLY"],
    ],
    1,
  )),
    (vJ = w(
      n,
      Rg,
      "SandboxPolicy.ReadBoundaryMode",
      [
        [0, "UNSPECIFIED"],
        [1, "SYSTEM"],
        [2, "WORKSPACE"],
      ],
      1,
    )));
});
var $E = "agent.v1.",
  Gh,
  Kr,
  Yr,
  H,
  pt;
var Jn = p(() => {
  E();
  B();
  Gh = class Gh extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return $E;
    }
  };
  Kr = class Kr extends Gh {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Kr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Kr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Kr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Kr, t, r);
    }
    static $() {
      return ["Range|1 start #0|2 end #0", Yr];
    }
  };
  Yr = class Yr extends Gh {
    constructor(t) {
      super();
      ((this.line = 0), (this.column = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Yr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Yr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Yr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Yr, t, r);
    }
    static $() {
      return ["Position|1 line 13|2 column 13"];
    }
  };
  H = class H extends Gh {
    constructor(t) {
      super();
      ((this.filePath = ""),
        (this.sizeBytes = S.zero),
        (this.lineCount = S.zero),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new H().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new H().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new H().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(H, t, r);
    }
    static $() {
      return ["OutputLocation|1 file_path 9|2 size_bytes 3|3 line_count 3"];
    }
  };
  pt = class pt extends Gh {
    constructor(t) {
      super();
      ((this.requestId = ""), (this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pt, t, r);
    }
    static $() {
      return ["SmartModeApproval|1 request_id 9|2 reason 9"];
    }
  };
});
var RE = "agent.v1.",
  AJ,
  jr;
var kJ = p(() => {
  E();
  B();
  AJ = class AJ extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return RE;
    }
  };
  jr = class jr extends AJ {
    constructor(t) {
      super();
      ((this.hookEventName = ""), (this.content = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new jr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new jr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new jr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(jr, t, r);
    }
    static $() {
      return ["HookAdditionalContext|1 hook_event_name 9|2 content 9"];
    }
  };
});
var _n = "agent.v1.",
  C,
  OJ,
  DE,
  CE,
  qi,
  bi,
  Ii,
  Pi,
  Ni,
  LJ,
  Ti,
  vi,
  Ai,
  $J,
  xn,
  Sn,
  ki,
  RJ,
  Oi,
  Li,
  $i,
  Ri,
  Di,
  Ci;
var DJ = p(() => {
  E();
  Cg();
  Jn();
  B();
  C = class C extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return _n;
    }
  };
  ((OJ = w(
    n,
    _n,
    "TimeoutBehavior",
    [
      [0, "UNSPECIFIED"],
      [1, "CANCEL"],
      [2, "BACKGROUND"],
    ],
    1,
  )),
    (DE = w(
      n,
      _n,
      "ShellBackgroundReason",
      [
        [0, "UNSPECIFIED"],
        [1, "TIMEOUT"],
        [2, "USER_REQUEST"],
      ],
      1,
    )),
    (CE = w(
      n,
      _n,
      "ShellAbortReason",
      [
        [0, "UNSPECIFIED"],
        [1, "USER_ABORT"],
        [2, "TIMEOUT"],
      ],
      1,
    )));
  qi = class qi extends C {
    constructor(t) {
      super();
      ((this.parsingFailed = !1),
        (this.executableCommands = []),
        (this.hasRedirects = !1),
        (this.hasCommandSubstitution = !1),
        (this.redirects = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qi, t, r);
    }
    static $() {
      return [
        "ShellCommandParsingResult|1 parsing_failed 8|2 executable_commands #0*|3 has_redirects 8|4 has_command_substitution 8|5 all_redirects_are_dev_null 8?|6 redirects #1*",
        Ii,
        Pi,
      ];
    }
  };
  bi = class bi extends C {
    constructor(t) {
      super();
      ((this.type = ""), (this.value = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new bi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bi, t, r);
    }
    static $() {
      return ["ShellCommandParsingResult.ExecutableCommandArg|1 type 9|2 value 9"];
    }
  };
  Ii = class Ii extends C {
    constructor(t) {
      super();
      ((this.name = ""), (this.args = []), (this.fullText = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ii().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ii().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ii().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ii, t, r);
    }
    static $() {
      return ["ShellCommandParsingResult.ExecutableCommand|1 name 9|2 args #0*|3 full_text 9", bi];
    }
  };
  Pi = class Pi extends C {
    constructor(t) {
      super();
      ((this.operator = ""),
        (this.destinationFds = []),
        (this.targetNodeType = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Pi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pi, t, r);
    }
    static $() {
      return [
        "ShellCommandParsingResult.Redirect|1 operator 9|2 destination_fds 13*|3 target_node_type 9|4 target_text 9?",
      ];
    }
  };
  Ni = class Ni extends C {
    constructor(t) {
      super();
      ((this.commands = []),
        (this.suggestedSandboxMode = LJ.UNSPECIFIED),
        (this.classificationFailed = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ni().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ni().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ni().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ni, t, r);
    }
    static $() {
      return [
        "CommandClassifierResult|1 commands #0*|2 suggested_sandbox_mode #1|3 classification_failed 8",
        Ti,
        LJ,
      ];
    }
  };
  LJ = w(
    n,
    _n,
    "CommandClassifierResult.SuggestedSandboxMode",
    [
      [0, "UNSPECIFIED"],
      [1, "SANDBOX"],
      [2, "NO_SANDBOX"],
      [3, "UNDETERMINED"],
    ],
    1,
  );
  Ti = class Ti extends C {
    constructor(t) {
      super();
      ((this.name = ""),
        (this.arguments = []),
        (this.subcommandTokens = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ti().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ti().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ti().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ti, t, r);
    }
    static $() {
      return [
        "CommandClassifierResult.ClassifiedCommand|1 name 9|2 arguments 9*|3 suggested_allowlist_entry 9?|4 subcommand_tokens 9*",
      ];
    }
  };
  vi = class vi extends C {
    constructor(t) {
      super();
      ((this.pattern = ""), (this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new vi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(vi, t, r);
    }
    static $() {
      return [
        "ShellOutputNotificationConfig|1 pattern 9|2 reason 9|3 debounce 1?|4 notification_limit 5?",
      ];
    }
  };
  Ai = class Ai extends C {
    constructor(t) {
      super();
      ((this.kind = $J.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ai().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ai().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ai().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ai, t, r);
    }
    static $() {
      return ["ShellHookApprovalRequirement|1 kind #0|2 reason 9?", $J];
    }
  };
  $J = w(
    n,
    _n,
    "ShellHookApprovalRequirement.Kind",
    [
      [0, "UNSPECIFIED"],
      [1, "FORCE_PROMPT"],
    ],
    1,
  );
  xn = class xn extends C {
    constructor(t) {
      super();
      ((this.command = ""),
        (this.workingDirectory = ""),
        (this.timeout = 0),
        (this.toolCallId = ""),
        (this.simpleCommands = []),
        (this.hasInputRedirect = !1),
        (this.hasOutputRedirect = !1),
        (this.isBackground = !1),
        (this.skipApproval = !1),
        (this.timeoutBehavior = OJ.UNSPECIFIED),
        (this.closeStdin = !1),
        (this.adminCommandDenylist = []),
        (this.smartModeClassifierAllowed = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xn, t, r);
    }
    static $() {
      return [
        "ShellArgs|1 command 9|2 working_directory 9|3 timeout 5|4 tool_call_id 9|5 simple_commands 9*|6 has_input_redirect 8|7 has_output_redirect 8|8 parsing_result #0|9 requested_sandbox_policy #1?|10 file_output_threshold_bytes 4?|11 is_background 8|12 skip_approval 8|13 timeout_behavior #2|14 hard_timeout 5?|15 description 9?|16 classifier_result #3?|17 close_stdin 8|18 output_notification #4?|19 smart_mode_approval #5?|20 hook_approval_requirement #6?|21 conversation_id 9?|22 admin_command_denylist 9*|23 request_id 9?|24 secret_scope_id 9?|25 smart_mode_classifier_allowed 8|26 desktop_lease_actor_id 9?",
        qi,
        ot,
        OJ,
        Ni,
        vi,
        pt,
        Ai,
      ];
    }
  };
  Sn = class Sn extends C {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Sn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Sn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Sn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Sn, t, r);
    }
    static $() {
      return [
        "ShellResult|1 success #0 result|2 failure #1 result|3 timeout #2 result|4 rejected #3 result|5 spawn_error #4 result|7 permission_denied #5 result|101 sandbox_policy #6?|102 is_background 8?|103 terminals_folder 9?|104 pid 13?",
        Oi,
        Li,
        $i,
        Ri,
        Ci,
        Di,
        ot,
      ];
    }
  };
  ki = class ki extends C {
    constructor(t) {
      super();
      ((this.kind = RJ.UNSPECIFIED), (this.memoryLimitBytes = S.zero), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ki().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ki().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ki().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ki, t, r);
    }
    static $() {
      return ["ShellOomKill|1 kind #0|2 memory_limit_bytes 4", RJ];
    }
  };
  RJ = w(
    n,
    _n,
    "ShellOomKill.Kind",
    [
      [0, "UNSPECIFIED"],
      [1, "COMMAND_KILLED"],
      [2, "COMMAND_FAILED"],
      [3, "UNCONFIRMED"],
    ],
    1,
  );
  Oi = class Oi extends C {
    constructor(t) {
      super();
      ((this.command = ""),
        (this.workingDirectory = ""),
        (this.exitCode = 0),
        (this.signal = ""),
        (this.stdout = ""),
        (this.stderr = ""),
        (this.executionTime = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Oi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Oi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Oi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Oi, t, r);
    }
    static $() {
      return [
        "ShellSuccess|1 command 9|2 working_directory 9|3 exit_code 5|4 signal 9|5 stdout 9|6 stderr 9|7 execution_time 5|8 output_location #0?|9 shell_id 13?|10 interleaved_output 9?|11 pid 13?|12 ms_to_wait 5?|13 local_execution_time_ms 5?|14 background_reason #1?|15 output_head 9?|16 output_tail 9?|17 elided_chars 13?",
        H,
        DE,
      ];
    }
  };
  Li = class Li extends C {
    constructor(t) {
      super();
      ((this.command = ""),
        (this.workingDirectory = ""),
        (this.exitCode = 0),
        (this.signal = ""),
        (this.stdout = ""),
        (this.stderr = ""),
        (this.executionTime = 0),
        (this.aborted = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Li().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Li().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Li().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Li, t, r);
    }
    static $() {
      return [
        "ShellFailure|1 command 9|2 working_directory 9|3 exit_code 5|4 signal 9|5 stdout 9|6 stderr 9|7 execution_time 5|8 output_location #0?|9 interleaved_output 9?|10 abort_reason #1?|11 aborted 8|12 local_execution_time_ms 5?|13 output_head 9?|14 output_tail 9?|15 elided_chars 13?|16 oom_kill #2?",
        H,
        CE,
        ki,
      ];
    }
  };
  $i = class $i extends C {
    constructor(t) {
      super();
      ((this.command = ""),
        (this.workingDirectory = ""),
        (this.timeoutMs = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $i().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $i().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $i().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($i, t, r);
    }
    static $() {
      return ["ShellTimeout|1 command 9|2 working_directory 9|3 timeout_ms 5"];
    }
  };
  Ri = class Ri extends C {
    constructor(t) {
      super();
      ((this.command = ""),
        (this.workingDirectory = ""),
        (this.reason = ""),
        (this.isReadonly = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ri().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ri().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ri().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ri, t, r);
    }
    static $() {
      return ["ShellRejected|1 command 9|2 working_directory 9|3 reason 9|4 is_readonly 8"];
    }
  };
  Di = class Di extends C {
    constructor(t) {
      super();
      ((this.command = ""),
        (this.workingDirectory = ""),
        (this.error = ""),
        (this.isReadonly = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Di().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Di().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Di().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Di, t, r);
    }
    static $() {
      return ["ShellPermissionDenied|1 command 9|2 working_directory 9|3 error 9|4 is_readonly 8"];
    }
  };
  Ci = class Ci extends C {
    constructor(t) {
      super();
      ((this.command = ""),
        (this.workingDirectory = ""),
        (this.error = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ci().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ci().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ci().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ci, t, r);
    }
    static $() {
      return ["ShellSpawnError|1 command 9|2 working_directory 9|3 error 9"];
    }
  };
});
var UE = "agent.v1.",
  CJ,
  En;
var UJ = p(() => {
  E();
  DJ();
  B();
  CJ = class CJ extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return UE;
    }
  };
  En = class En extends CJ {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new En().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new En().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new En().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(En, t, r);
    }
    static $() {
      return ["ShellToolCall|1 args #0|2 result #1|3 description 9?", xn, Sn];
    }
  };
});
var FE = "agent.v1.",
  Lt,
  Bn,
  qn,
  Ui,
  Fi,
  Ki,
  Yi,
  ji,
  Hi,
  Wi;
var FJ = p(() => {
  E();
  B();
  Lt = class Lt extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return FE;
    }
  };
  Bn = class Bn extends Lt {
    constructor(t) {
      super();
      ((this.path = ""), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bn, t, r);
    }
    static $() {
      return ["DeleteArgs|1 path 9|2 tool_call_id 9"];
    }
  };
  qn = class qn extends Lt {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qn, t, r);
    }
    static $() {
      return [
        "DeleteResult|1 success #0 result|2 file_not_found #1 result|3 not_file #2 result|4 permission_denied #3 result|5 file_busy #4 result|6 rejected #5 result|7 error #6 result",
        Ui,
        Fi,
        Ki,
        Yi,
        ji,
        Hi,
        Wi,
      ];
    }
  };
  Ui = class Ui extends Lt {
    constructor(t) {
      super();
      ((this.path = ""),
        (this.deletedFile = ""),
        (this.fileSize = S.zero),
        (this.prevContent = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ui().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ui().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ui().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ui, t, r);
    }
    static $() {
      return ["DeleteSuccess|1 path 9|2 deleted_file 9|3 file_size 3|4 prev_content 9"];
    }
  };
  Fi = class Fi extends Lt {
    constructor(t) {
      super();
      ((this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fi, t, r);
    }
    static $() {
      return ["DeleteFileNotFound|1 path 9"];
    }
  };
  Ki = class Ki extends Lt {
    constructor(t) {
      super();
      ((this.path = ""), (this.actualType = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ki().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ki().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ki().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ki, t, r);
    }
    static $() {
      return ["DeleteNotFile|1 path 9|2 actual_type 9"];
    }
  };
  Yi = class Yi extends Lt {
    constructor(t) {
      super();
      ((this.path = ""),
        (this.clientVisibleError = ""),
        (this.isReadonly = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Yi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Yi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Yi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Yi, t, r);
    }
    static $() {
      return ["DeletePermissionDenied|1 path 9|2 client_visible_error 9|3 is_readonly 8"];
    }
  };
  ji = class ji extends Lt {
    constructor(t) {
      super();
      ((this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ji().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ji().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ji().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ji, t, r);
    }
    static $() {
      return ["DeleteFileBusy|1 path 9"];
    }
  };
  Hi = class Hi extends Lt {
    constructor(t) {
      super();
      ((this.path = ""), (this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Hi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Hi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Hi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Hi, t, r);
    }
    static $() {
      return ["DeleteRejected|1 path 9|2 reason 9"];
    }
  };
  Wi = class Wi extends Lt {
    constructor(t) {
      super();
      ((this.path = ""), (this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Wi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wi, t, r);
    }
    static $() {
      return ["DeleteError|1 path 9|2 error 9"];
    }
  };
});
var KE = "agent.v1.",
  KJ,
  bn;
var YJ = p(() => {
  E();
  FJ();
  B();
  KJ = class KJ extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return KE;
    }
  };
  bn = class bn extends KJ {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new bn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bn, t, r);
    }
    static $() {
      return ["DeleteToolCall|1 args #0|2 result #1", Bn, qn];
    }
  };
});
var YE = "agent.v1.",
  Gi,
  Xi,
  zi,
  Vi,
  Zi,
  In;
var jJ = p(() => {
  E();
  B();
  Gi = class Gi extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return YE;
    }
  };
  Xi = class Xi extends Gi {
    constructor(t) {
      super();
      ((this.globPattern = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xi, t, r);
    }
    static $() {
      return ["GlobToolArgs|1 target_directory 9?|2 glob_pattern 9"];
    }
  };
  zi = class zi extends Gi {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zi, t, r);
    }
    static $() {
      return ["GlobToolResult|1 success #0 result|2 error #1 result", Zi, Vi];
    }
  };
  Vi = class Vi extends Gi {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Vi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vi, t, r);
    }
    static $() {
      return ["GlobToolError|1 error 9"];
    }
  };
  Zi = class Zi extends Gi {
    constructor(t) {
      super();
      ((this.pattern = ""),
        (this.path = ""),
        (this.files = []),
        (this.totalFiles = 0),
        (this.clientTruncated = !1),
        (this.ripgrepTruncated = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Zi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zi, t, r);
    }
    static $() {
      return [
        "GlobToolSuccess|1 pattern 9|2 path 9|3 files 9*|4 total_files 5|5 client_truncated 8|6 ripgrep_truncated 8",
      ];
    }
  };
  In = class In extends Gi {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new In().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new In().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new In().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(In, t, r);
    }
    static $() {
      return ["GlobToolCall|1 args #0|2 result #1", Xi, zi];
    }
  };
});
var jE = "agent.v1.",
  at,
  Pn,
  Nn,
  Qi,
  Mi,
  to,
  ro,
  no,
  eo,
  so,
  io,
  oo;
var HJ = p(() => {
  E();
  Cg();
  B();
  at = class at extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return jE;
    }
  };
  Pn = class Pn extends at {
    constructor(t) {
      super();
      ((this.pattern = ""), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Pn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pn, t, r);
    }
    static $() {
      return [
        "GrepArgs|1 pattern 9|2 path 9?|3 glob 9?|4 output_mode 9?|5 context_before 5?|6 context_after 5?|7 context 5?|8 case_insensitive 8?|9 type 9?|10 head_limit 5?|11 multiline 8?|12 sort 9?|13 sort_ascending 8?|14 tool_call_id 9|15 sandbox_policy #0?|16 offset 5?",
        ot,
      ];
    }
  };
  Nn = class Nn extends at {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Nn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Nn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Nn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Nn, t, r);
    }
    static $() {
      return ["GrepResult|1 success #0 result|2 error #1 result", Mi, Qi];
    }
  };
  Qi = class Qi extends at {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qi, t, r);
    }
    static $() {
      return ["GrepError|1 error 9"];
    }
  };
  Mi = class Mi extends at {
    constructor(t) {
      super();
      ((this.pattern = ""),
        (this.path = ""),
        (this.outputMode = ""),
        (this.workspaceResults = {}),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Mi().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Mi().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Mi().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Mi, t, r);
    }
    static $() {
      return [
        "GrepSuccess|1 pattern 9|2 path 9|3 output_mode 9|4 workspace_results 9,#0|5 active_editor_result #0?",
        to,
      ];
    }
  };
  to = class to extends at {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new to().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new to().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new to().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(to, t, r);
    }
    static $() {
      return ["GrepUnionResult|1 count #0 result|2 files #1 result|3 content #2 result", ro, eo, so];
    }
  };
  ro = class ro extends at {
    constructor(t) {
      super();
      ((this.counts = []),
        (this.totalFiles = 0),
        (this.totalMatches = 0),
        (this.clientTruncated = !1),
        (this.ripgrepTruncated = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ro().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ro().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ro().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ro, t, r);
    }
    static $() {
      return [
        "GrepCountResult|1 counts #0*|2 total_files 5|3 total_matches 5|4 client_truncated 8|5 ripgrep_truncated 8|6 head_limit_applied 5?|7 offset_applied 5?",
        no,
      ];
    }
  };
  no = class no extends at {
    constructor(t) {
      super();
      ((this.file = ""), (this.count = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new no().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new no().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new no().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(no, t, r);
    }
    static $() {
      return ["GrepFileCount|1 file 9|2 count 5"];
    }
  };
  eo = class eo extends at {
    constructor(t) {
      super();
      ((this.files = []),
        (this.totalFiles = 0),
        (this.clientTruncated = !1),
        (this.ripgrepTruncated = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new eo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new eo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new eo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(eo, t, r);
    }
    static $() {
      return [
        "GrepFilesResult|1 files 9*|2 total_files 5|3 client_truncated 8|4 ripgrep_truncated 8|5 head_limit_applied 5?|6 offset_applied 5?",
      ];
    }
  };
  so = class so extends at {
    constructor(t) {
      super();
      ((this.matches = []),
        (this.totalLines = 0),
        (this.totalMatchedLines = 0),
        (this.clientTruncated = !1),
        (this.ripgrepTruncated = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new so().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new so().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new so().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(so, t, r);
    }
    static $() {
      return [
        "GrepContentResult|1 matches #0*|2 total_lines 5|3 total_matched_lines 5|4 client_truncated 8|5 ripgrep_truncated 8|6 head_limit_applied 5?|7 offset_applied 5?",
        io,
      ];
    }
  };
  io = class io extends at {
    constructor(t) {
      super();
      ((this.file = ""), (this.matches = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new io().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new io().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new io().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(io, t, r);
    }
    static $() {
      return ["GrepFileMatch|1 file 9|2 matches #0*", oo];
    }
  };
  oo = class oo extends at {
    constructor(t) {
      super();
      ((this.lineNumber = 0),
        (this.content = ""),
        (this.contentTruncated = !1),
        (this.isContextLine = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new oo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new oo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new oo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(oo, t, r);
    }
    static $() {
      return ["GrepContentMatch|1 line_number 5|2 content 9|3 content_truncated 8|4 is_context_line 8"];
    }
  };
});
var HE = "agent.v1.",
  WJ,
  Tn;
var XJ = p(() => {
  E();
  HJ();
  B();
  WJ = class WJ extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return HE;
    }
  };
  Tn = class Tn extends WJ {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Tn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Tn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Tn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Tn, t, r);
    }
    static $() {
      return ["GrepToolCall|1 args #0|2 result #1", Pn, Nn];
    }
  };
});
var VJ = "agent.v1.",
  vn,
  zJ,
  ao,
  uo,
  co,
  lo,
  mo,
  Sr;
var Fw = p(() => {
  E();
  B();
  vn = class vn extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return VJ;
    }
  };
  zJ = w(
    n,
    VJ,
    "CursorRuleSource",
    [
      [0, "UNSPECIFIED"],
      [1, "TEAM"],
      [2, "USER"],
    ],
    1,
  );
  ao = class ao extends vn {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ao().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ao().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ao().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ao, t, r);
    }
    static $() {
      return ["CursorRuleTypeGlobal"];
    }
  };
  uo = class uo extends vn {
    constructor(t) {
      super();
      ((this.globs = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new uo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new uo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new uo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(uo, t, r);
    }
    static $() {
      return ["CursorRuleTypeFileGlobs|1 globs 9*"];
    }
  };
  co = class co extends vn {
    constructor(t) {
      super();
      ((this.description = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new co().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new co().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new co().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(co, t, r);
    }
    static $() {
      return ["CursorRuleTypeAgentFetched|1 description 9"];
    }
  };
  lo = class lo extends vn {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new lo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new lo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new lo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(lo, t, r);
    }
    static $() {
      return ["CursorRuleTypeManuallyAttached"];
    }
  };
  mo = class mo extends vn {
    constructor(t) {
      super();
      ((this.type = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new mo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(mo, t, r);
    }
    static $() {
      return [
        "CursorRuleType|1 global #0 type|2 file_globbed #1 type|3 agent_fetched #2 type|4 manually_attached #3 type",
        ao,
        uo,
        co,
        lo,
      ];
    }
  };
  Sr = class Sr extends vn {
    constructor(t) {
      super();
      ((this.fullPath = ""),
        (this.content = ""),
        (this.source = zJ.UNSPECIFIED),
        (this.environments = []),
        (this.disabledEnvironments = []),
        (this.scopedTo = []),
        (this.frontmatter = ""),
        (this.warnings = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Sr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Sr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Sr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Sr, t, r);
    }
    static $() {
      return [
        "CursorRule|1 full_path 9|2 content 9|3 type #0|4 source #1|5 git_remote_origin 9?|6 parse_error 9?|7 environments 9*|8 disabled_environments 9*|9 plugin 9?|10 marketplace 9?|11 plugin_id 9?|12 marketplace_id 9?|13 scoped_to 9*|14 frontmatter 9|15 is_required 8?|16 warnings 9*|17 body_omitted 8?|18 is_saved_user_rule 8?",
        mo,
        zJ,
      ];
    }
  };
});
var WE = "agent.v1.",
  kn,
  An,
  fo,
  po,
  ho,
  go,
  wo;
var ZJ = p(() => {
  E();
  Fw();
  B();
  kn = class kn extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return WE;
    }
  };
  An = class An extends kn {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new An().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new An().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new An().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(An, t, r);
    }
    static $() {
      return ["ReadToolCall|1 args #0|2 result #1", fo, po];
    }
  };
  fo = class fo extends kn {
    constructor(t) {
      super();
      ((this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fo, t, r);
    }
    static $() {
      return ["ReadToolArgs|1 path 9|2 offset 5?|3 limit 5?|5 include_line_numbers 8?"];
    }
  };
  po = class po extends kn {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new po().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new po().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new po().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(po, t, r);
    }
    static $() {
      return ["ReadToolResult|1 success #0 result|2 error #1 result", go, wo];
    }
  };
  ho = class ho extends kn {
    constructor(t) {
      super();
      ((this.startLine = 0), (this.endLine = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ho().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ho().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ho().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ho, t, r);
    }
    static $() {
      return ["ReadRange|1 start_line 13|2 end_line 13"];
    }
  };
  go = class go extends kn {
    constructor(t) {
      super();
      ((this.output = { case: void 0 }),
        (this.isEmpty = !1),
        (this.exceededLimit = !1),
        (this.totalLines = 0),
        (this.fileSize = 0),
        (this.path = ""),
        (this.relatedCursorRulePaths = []),
        (this.relatedCursorRules = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new go().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new go().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new go().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(go, t, r);
    }
    static $() {
      return [
        "ReadToolSuccess|1 content 9 output|6 data 12 output|9 data_blob_id 12 output|10 content_blob_id 12 output|2 is_empty 8|3 exceeded_limit 8|4 total_lines 13|5 file_size 13|7 path 9|8 read_range #0?|11 include_line_numbers 8?|12 related_cursor_rule_paths 9*|13 related_cursor_rules #1*",
        ho,
        Sr,
      ];
    }
  };
  wo = class wo extends kn {
    constructor(t) {
      super();
      ((this.errorMessage = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new wo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wo, t, r);
    }
    static $() {
      return ["ReadToolError|1 error_message 9"];
    }
  };
});
var GJ = "agent.v1.",
  ut,
  Kw,
  W,
  On,
  yo,
  Jo,
  xo,
  So,
  Ln,
  _o,
  Eo,
  Bo,
  qo;
var Ug = p(() => {
  E();
  B();
  ut = class ut extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return GJ;
    }
  };
  Kw = w(
    n,
    GJ,
    "TodoStatus",
    [
      [0, "UNSPECIFIED"],
      [1, "PENDING"],
      [2, "IN_PROGRESS"],
      [3, "COMPLETED"],
      [4, "CANCELLED"],
    ],
    1,
  );
  W = class W extends ut {
    constructor(t) {
      super();
      ((this.id = ""),
        (this.content = ""),
        (this.status = Kw.UNSPECIFIED),
        (this.createdAt = S.zero),
        (this.updatedAt = S.zero),
        (this.dependencies = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new W().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new W().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new W().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(W, t, r);
    }
    static $() {
      return [
        "TodoItem|1 id 9|2 content 9|3 status #0|4 created_at 3|5 updated_at 3|6 dependencies 9*",
        Kw,
      ];
    }
  };
  On = class On extends ut {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new On().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new On().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new On().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(On, t, r);
    }
    static $() {
      return ["UpdateTodosToolCall|1 args #0|2 result #1", yo, Jo];
    }
  };
  yo = class yo extends ut {
    constructor(t) {
      super();
      ((this.todos = []), (this.merge = !1), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new yo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new yo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new yo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(yo, t, r);
    }
    static $() {
      return ["UpdateTodosArgs|1 todos #0*|2 merge 8", W];
    }
  };
  Jo = class Jo extends ut {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Jo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Jo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Jo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Jo, t, r);
    }
    static $() {
      return ["UpdateTodosResult|1 success #0 result|2 error #1 result", xo, So];
    }
  };
  xo = class xo extends ut {
    constructor(t) {
      super();
      ((this.todos = []), (this.totalCount = 0), (this.wasMerge = !1), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xo, t, r);
    }
    static $() {
      return ["UpdateTodosSuccess|1 todos #0*|2 total_count 5|3 was_merge 8", W];
    }
  };
  So = class So extends ut {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new So().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new So().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new So().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(So, t, r);
    }
    static $() {
      return ["UpdateTodosError|1 error 9"];
    }
  };
  Ln = class Ln extends ut {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ln().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ln().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ln().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ln, t, r);
    }
    static $() {
      return ["ReadTodosToolCall|1 args #0|2 result #1", _o, Eo];
    }
  };
  _o = class _o extends ut {
    constructor(t) {
      super();
      ((this.statusFilter = []), (this.idFilter = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _o().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _o().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _o().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_o, t, r);
    }
    static $() {
      return ["ReadTodosArgs|1 status_filter #0*|2 id_filter 9*", Kw];
    }
  };
  Eo = class Eo extends ut {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Eo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Eo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Eo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Eo, t, r);
    }
    static $() {
      return ["ReadTodosResult|1 success #0 result|2 error #1 result", Bo, qo];
    }
  };
  Bo = class Bo extends ut {
    constructor(t) {
      super();
      ((this.todos = []), (this.totalCount = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bo, t, r);
    }
    static $() {
      return ["ReadTodosSuccess|1 todos #0*|2 total_count 5", W];
    }
  };
  qo = class qo extends ut {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qo, t, r);
    }
    static $() {
      return ["ReadTodosError|1 error 9"];
    }
  };
});
var XE = "agent.v1.",
  $t,
  bo,
  Io,
  Po,
  No,
  To,
  vo,
  Ao,
  ko,
  $n;
var QJ = p(() => {
  E();
  B();
  $t = class $t extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return XE;
    }
  };
  bo = class bo extends $t {
    constructor(t) {
      super();
      ((this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new bo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bo, t, r);
    }
    static $() {
      return ["EditArgs|1 path 9|6 stream_content 9?"];
    }
  };
  Io = class Io extends $t {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Io().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Io().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Io().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Io, t, r);
    }
    static $() {
      return [
        "EditResult|1 success #0 result|2 file_not_found #1 result|3 read_permission_denied #2 result|4 write_permission_denied #3 result|6 rejected #4 result|7 error #5 result",
        Po,
        No,
        To,
        vo,
        Ao,
        ko,
      ];
    }
  };
  Po = class Po extends $t {
    constructor(t) {
      super();
      ((this.path = ""), (this.afterFullFileContent = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Po().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Po().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Po().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Po, t, r);
    }
    static $() {
      return [
        "EditSuccess|1 path 9|3 lines_added 5?|4 lines_removed 5?|5 diff_string 9?|6 before_full_file_content 9?|7 after_full_file_content 9|8 message 9?",
      ];
    }
  };
  No = class No extends $t {
    constructor(t) {
      super();
      ((this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new No().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new No().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new No().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(No, t, r);
    }
    static $() {
      return ["EditFileNotFound|1 path 9"];
    }
  };
  To = class To extends $t {
    constructor(t) {
      super();
      ((this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new To().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new To().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new To().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(To, t, r);
    }
    static $() {
      return ["EditReadPermissionDenied|1 path 9"];
    }
  };
  vo = class vo extends $t {
    constructor(t) {
      super();
      ((this.path = ""), (this.error = ""), (this.isReadonly = !1), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new vo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(vo, t, r);
    }
    static $() {
      return ["EditWritePermissionDenied|1 path 9|2 error 9|3 is_readonly 8"];
    }
  };
  Ao = class Ao extends $t {
    constructor(t) {
      super();
      ((this.path = ""), (this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ao().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ao().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ao().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ao, t, r);
    }
    static $() {
      return ["EditRejected|1 path 9|2 reason 9"];
    }
  };
  ko = class ko extends $t {
    constructor(t) {
      super();
      ((this.path = ""), (this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ko().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ko().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ko().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ko, t, r);
    }
    static $() {
      return ["EditError|1 path 9|2 error 9|5 model_visible_error 9?"];
    }
  };
  $n = class $n extends $t {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new $n().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $n().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $n().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($n, t, r);
    }
    static $() {
      return ["EditToolCall|1 args #0|2 result #1", bo, Io];
    }
  };
});
var zE = "agent.v1.",
  ht,
  Rn,
  Dn,
  Oo,
  Rt,
  Lo,
  $o,
  Ro,
  Do,
  Co,
  Uo;
var Yw = p(() => {
  E();
  Cg();
  B();
  ht = class ht extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return zE;
    }
  };
  Rn = class Rn extends ht {
    constructor(t) {
      super();
      ((this.path = ""), (this.ignore = []), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Rn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Rn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Rn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Rn, t, r);
    }
    static $() {
      return ["LsArgs|1 path 9|2 ignore 9*|3 tool_call_id 9|4 sandbox_policy #0?|5 timeout_ms 13?", ot];
    }
  };
  Dn = class Dn extends ht {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Dn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Dn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Dn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Dn, t, r);
    }
    static $() {
      return [
        "LsResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 timeout #3 result",
        Oo,
        $o,
        Ro,
        Do,
      ];
    }
  };
  Oo = class Oo extends ht {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Oo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Oo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Oo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Oo, t, r);
    }
    static $() {
      return ["LsSuccess|1 directory_tree_root #0", Rt];
    }
  };
  Rt = class Rt extends ht {
    constructor(t) {
      super();
      ((this.absPath = ""),
        (this.childrenDirs = []),
        (this.childrenFiles = []),
        (this.childrenWereProcessed = !1),
        (this.fullSubtreeExtensionCounts = {}),
        (this.numFiles = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Rt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Rt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Rt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Rt, t, r);
    }
    static $() {
      return [
        "LsDirectoryTreeNode|1 abs_path 9|2 children_dirs #0*|3 children_files #1*|4 children_were_processed 8|5 full_subtree_extension_counts 9,5|6 num_files 5",
        Rt,
        Lo,
      ];
    }
  };
  Lo = class Lo extends ht {
    constructor(t) {
      super();
      ((this.name = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Lo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Lo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Lo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Lo, t, r);
    }
    static $() {
      return ["LsDirectoryTreeNode.File|1 name 9|2 terminal_metadata #0?", Co];
    }
  };
  $o = class $o extends ht {
    constructor(t) {
      super();
      ((this.path = ""), (this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $o().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $o().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $o().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($o, t, r);
    }
    static $() {
      return ["LsError|1 path 9|2 error 9"];
    }
  };
  Ro = class Ro extends ht {
    constructor(t) {
      super();
      ((this.path = ""), (this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ro().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ro().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ro().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ro, t, r);
    }
    static $() {
      return ["LsRejected|1 path 9|2 reason 9"];
    }
  };
  Do = class Do extends ht {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Do().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Do().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Do().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Do, t, r);
    }
    static $() {
      return ["LsTimeout|1 directory_tree_root #0", Rt];
    }
  };
  Co = class Co extends ht {
    constructor(t) {
      super();
      ((this.lastCommands = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Co().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Co().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Co().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Co, t, r);
    }
    static $() {
      return [
        "TerminalMetadata|1 cwd 9?|2 last_commands #0*|3 last_modified_ms 3?|4 current_command #0?",
        Uo,
      ];
    }
  };
  Uo = class Uo extends ht {
    constructor(t) {
      super();
      ((this.command = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Uo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Uo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Uo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Uo, t, r);
    }
    static $() {
      return ["TerminalMetadata.Command|1 command 9|2 exit_code 5?|3 timestamp_ms 3?|4 duration_ms 3?"];
    }
  };
});
var VE = "agent.v1.",
  MJ,
  Cn;
var tx = p(() => {
  E();
  Yw();
  B();
  MJ = class MJ extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return VE;
    }
  };
  Cn = class Cn extends MJ {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Cn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Cn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Cn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Cn, t, r);
    }
    static $() {
      return ["LsToolCall|1 args #0|2 result #1", Rn, Dn];
    }
  };
});
var ZE = "agent.v1.",
  jw;
var rx = p(() => {
  E();
  B();
  jw = w(
    n,
    ZE,
    "DiagnosticSeverity",
    [
      [0, "UNSPECIFIED"],
      [1, "ERROR"],
      [2, "WARNING"],
      [3, "INFORMATION"],
      [4, "HINT"],
    ],
    1,
  );
});
var GE = "agent.v1.",
  _r,
  Un,
  Fo,
  Ko,
  Yo,
  jo,
  Ho,
  Wo,
  Xo;
var nx = p(() => {
  E();
  rx();
  Jn();
  B();
  _r = class _r extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return GE;
    }
  };
  Un = class Un extends _r {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Un().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Un().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Un().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Un, t, r);
    }
    static $() {
      return ["ReadLintsToolCall|1 args #0|2 result #1", Fo, Ko];
    }
  };
  Fo = class Fo extends _r {
    constructor(t) {
      super();
      ((this.paths = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fo, t, r);
    }
    static $() {
      return ["ReadLintsToolArgs|1 paths 9*"];
    }
  };
  Ko = class Ko extends _r {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ko().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ko().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ko().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ko, t, r);
    }
    static $() {
      return ["ReadLintsToolResult|1 success #0 result|2 error #1 result", Yo, Xo];
    }
  };
  Yo = class Yo extends _r {
    constructor(t) {
      super();
      ((this.fileDiagnostics = []),
        (this.totalFiles = 0),
        (this.totalDiagnostics = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Yo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Yo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Yo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Yo, t, r);
    }
    static $() {
      return ["ReadLintsToolSuccess|1 file_diagnostics #0*|2 total_files 5|3 total_diagnostics 5", jo];
    }
  };
  jo = class jo extends _r {
    constructor(t) {
      super();
      ((this.path = ""),
        (this.diagnostics = []),
        (this.diagnosticsCount = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new jo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new jo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new jo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(jo, t, r);
    }
    static $() {
      return ["FileDiagnostics|1 path 9|2 diagnostics #0*|3 diagnostics_count 5", Ho];
    }
  };
  Ho = class Ho extends _r {
    constructor(t) {
      super();
      ((this.severity = jw.UNSPECIFIED),
        (this.message = ""),
        (this.source = ""),
        (this.code = ""),
        (this.isStale = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ho().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ho().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ho().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ho, t, r);
    }
    static $() {
      return [
        "DiagnosticItem|1 severity #0|2 range #1|3 message 9|4 source 9|5 code 9|6 is_stale 8",
        jw,
        Wo,
      ];
    }
  };
  Wo = class Wo extends _r {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Wo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wo, t, r);
    }
    static $() {
      return ["DiagnosticRange|1 start #0|2 end #0", Yr];
    }
  };
  Xo = class Xo extends _r {
    constructor(t) {
      super();
      ((this.errorMessage = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xo, t, r);
    }
    static $() {
      return ["ReadLintsToolError|1 error_message 9"];
    }
  };
});
var QE = "agent.v1.",
  v,
  Fn,
  zo,
  Vo,
  Zo,
  Go,
  Hr,
  Kn,
  Qo,
  Yn,
  jn,
  Hn,
  Wn,
  Mo,
  ta,
  ra,
  na,
  Xn,
  zn,
  ea,
  sa,
  ia,
  oa;
var Hw = p(() => {
  E();
  Jn();
  B();
  v = class v extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return QE;
    }
  };
  Fn = class Fn extends v {
    constructor(t) {
      super();
      ((this.name = ""),
        (this.args = {}),
        (this.toolCallId = ""),
        (this.providerIdentifier = ""),
        (this.toolName = ""),
        (this.smartModeApprovalOnly = !1),
        (this.skipApproval = !1),
        (this.serverIdentifier = ""),
        (this.symbolicPathArguments = []),
        (this.argumentsRepaired = !1),
        (this.refuseSavedSecrets = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fn, t, r);
    }
    static $() {
      return [
        "McpArgs|1 name 9|2 args 9,#0|3 tool_call_id 9|4 provider_identifier 9|5 tool_name 9|6 smart_mode_approval #1?|7 smart_mode_approval_only 8|8 skip_approval 8|9 server_identifier 9|10 symbolic_path_arguments #2*|11 arguments_repaired 8|12 refuse_saved_secrets 8",
        V,
        pt,
        zo,
      ];
    }
  };
  zo = class zo extends v {
    constructor(t) {
      super();
      ((this.path = ""), (this.sha256 = ""), (this.sizeBytes = S.zero), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zo, t, r);
    }
    static $() {
      return ["McpSymbolicPathArgument|1 path 9|2 sha256 9|3 size_bytes 3"];
    }
  };
  Vo = class Vo extends v {
    constructor(t) {
      super();
      ((this.text = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Vo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vo, t, r);
    }
    static $() {
      return ["McpTextContent|1 text 9|2 output_location #0?", H];
    }
  };
  Zo = class Zo extends v {
    constructor(t) {
      super();
      ((this.data = new Uint8Array(0)), (this.mimeType = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Zo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zo, t, r);
    }
    static $() {
      return ["McpImageContent|1 data 12|2 mime_type 9"];
    }
  };
  Go = class Go extends v {
    constructor(t) {
      super();
      ((this.content = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Go().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Go().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Go().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Go, t, r);
    }
    static $() {
      return ["McpToolResultContentItem|1 text #0 content|2 image #1 content", Vo, Zo];
    }
  };
  Hr = class Hr extends v {
    constructor(t) {
      super();
      ((this.body = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Hr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Hr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Hr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Hr, t, r);
    }
    static $() {
      return ["SystemReminder|1 body 9"];
    }
  };
  Kn = class Kn extends v {
    constructor(t) {
      super();
      ((this.content = []),
        (this.isError = !1),
        (this.systemReminders = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Kn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Kn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Kn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Kn, t, r);
    }
    static $() {
      return [
        "McpSuccess|1 content #0*|2 is_error 8|3 structured_content #1|4 system_reminders #2*|5 result_meta #1|6 mcp_app_document #3",
        Go,
        it,
        Hr,
        Qo,
      ];
    }
  };
  Qo = class Qo extends v {
    constructor(t) {
      super();
      ((this.uri = ""), (this.mimeType = ""), (this.text = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qo, t, r);
    }
    static $() {
      return ["McpAppDocument|1 uri 9|2 mime_type 9|3 text 9|4 meta_json 9?"];
    }
  };
  Yn = class Yn extends v {
    constructor(t) {
      super();
      ((this.reason = ""), (this.isReadonly = !1), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Yn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Yn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Yn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Yn, t, r);
    }
    static $() {
      return ["McpRejected|1 reason 9|2 is_readonly 8"];
    }
  };
  jn = class jn extends v {
    constructor(t) {
      super();
      ((this.error = ""), (this.isReadonly = !1), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new jn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new jn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new jn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(jn, t, r);
    }
    static $() {
      return ["McpPermissionDenied|1 error 9|2 is_readonly 8"];
    }
  };
  Hn = class Hn extends v {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Hn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Hn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Hn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Hn, t, r);
    }
    static $() {
      return ["ListMcpResourcesExecArgs|1 server 9?"];
    }
  };
  Wn = class Wn extends v {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Wn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wn, t, r);
    }
    static $() {
      return [
        "ListMcpResourcesExecResult|1 success #0 result|2 error #1 result|3 rejected #2 result",
        ta,
        ra,
        na,
      ];
    }
  };
  Mo = class Mo extends v {
    constructor(t) {
      super();
      ((this.uri = ""), (this.server = ""), (this.annotations = {}), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Mo().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Mo().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Mo().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Mo, t, r);
    }
    static $() {
      return [
        "ListMcpResourcesExecResult.McpResource|1 uri 9|2 name 9?|3 description 9?|4 mime_type 9?|5 server 9|6 annotations 9,9",
      ];
    }
  };
  ta = class ta extends v {
    constructor(t) {
      super();
      ((this.resources = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ta().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ta().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ta().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ta, t, r);
    }
    static $() {
      return ["ListMcpResourcesSuccess|1 resources #0*", Mo];
    }
  };
  ra = class ra extends v {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ra().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ra().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ra().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ra, t, r);
    }
    static $() {
      return ["ListMcpResourcesError|1 error 9"];
    }
  };
  na = class na extends v {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new na().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new na().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new na().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(na, t, r);
    }
    static $() {
      return ["ListMcpResourcesRejected|1 reason 9"];
    }
  };
  Xn = class Xn extends v {
    constructor(t) {
      super();
      ((this.server = ""), (this.uri = ""), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xn, t, r);
    }
    static $() {
      return [
        "ReadMcpResourceExecArgs|1 server 9|2 uri 9|3 download_path 9?|4 tool_call_id 9|5 smart_mode_approval #0?",
        pt,
      ];
    }
  };
  zn = class zn extends v {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zn, t, r);
    }
    static $() {
      return [
        "ReadMcpResourceExecResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 not_found #3 result",
        ea,
        sa,
        ia,
        oa,
      ];
    }
  };
  ea = class ea extends v {
    constructor(t) {
      super();
      ((this.uri = ""),
        (this.content = { case: void 0 }),
        (this.annotations = {}),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ea().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ea().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ea().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ea, t, r);
    }
    static $() {
      return [
        "ReadMcpResourceSuccess|1 uri 9|2 name 9?|3 description 9?|4 mime_type 9?|5 text 9 content|6 blob 12 content|7 annotations 9,9|8 download_path 9?|9 output_location #0?|10 meta_json 9?",
        H,
      ];
    }
  };
  sa = class sa extends v {
    constructor(t) {
      super();
      ((this.uri = ""), (this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new sa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new sa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new sa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(sa, t, r);
    }
    static $() {
      return ["ReadMcpResourceError|1 uri 9|2 error 9"];
    }
  };
  ia = class ia extends v {
    constructor(t) {
      super();
      ((this.uri = ""), (this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ia().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ia().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ia().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ia, t, r);
    }
    static $() {
      return ["ReadMcpResourceRejected|1 uri 9|2 reason 9"];
    }
  };
  oa = class oa extends v {
    constructor(t) {
      super();
      ((this.uri = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new oa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new oa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new oa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(oa, t, r);
    }
    static $() {
      return ["ReadMcpResourceNotFound|1 uri 9"];
    }
  };
});
var ME = "agent.v1.",
  Fg,
  aa,
  ua,
  Vn;
var ex = p(() => {
  E();
  Hw();
  B();
  Fg = class Fg extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return ME;
    }
  };
  aa = class aa extends Fg {
    constructor(t) {
      super();
      ((this.error = ""),
        (this.readToolDefReminder = ""),
        (this.systemReminders = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new aa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new aa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new aa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(aa, t, r);
    }
    static $() {
      return ["McpToolError|1 error 9|2 read_tool_def_reminder 9|3 system_reminders #0*", Hr];
    }
  };
  ua = class ua extends Fg {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ua().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ua().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ua().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ua, t, r);
    }
    static $() {
      return [
        "McpToolResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 permission_denied #3 result",
        Kn,
        aa,
        Yn,
        jn,
      ];
    }
  };
  Vn = class Vn extends Fg {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Vn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vn, t, r);
    }
    static $() {
      return ["McpToolCall|1 args #0|2 result #1|3 description 9?", Fn, ua];
    }
  };
});
var tB = "aiserver.v1.",
  Wr,
  ca,
  Zn,
  Gn,
  Qn,
  la,
  ma,
  fa;
var Ww = p(() => {
  E();
  B();
  Wr = class Wr extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return tB;
    }
  };
  ca = class ca extends Wr {
    constructor(t) {
      super();
      ((this.line = 0), (this.column = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ca().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ca().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ca().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ca, t, r);
    }
    static $() {
      return ["CursorPosition|1 line 5|2 column 5"];
    }
  };
  Zn = class Zn extends Wr {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Zn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zn, t, r);
    }
    static $() {
      return ["CursorRange|1 start_position #0|2 end_position #0", ca];
    }
  };
  Gn = class Gn extends Wr {
    constructor(t) {
      super();
      ((this.text = ""), (this.lineNumber = 0), (this.isSignature = !1), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Gn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Gn, t, r);
    }
    static $() {
      return ["DetailedLine|1 text 9|2 line_number 2|3 is_signature 8"];
    }
  };
  Qn = class Qn extends Wr {
    constructor(t) {
      super();
      ((this.relativeWorkspacePath = ""),
        (this.contents = ""),
        (this.detailedLines = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qn, t, r);
    }
    static $() {
      return [
        "CodeBlock|1 relative_workspace_path 9|2 file_contents 9?|9 file_contents_length 5?|3 range #0|4 contents 9|5 signatures #1|6 override_contents 9?|7 original_contents 9?|8 detailed_lines #2*|10 file_git_context #3",
        Zn,
        la,
        Gn,
        fa,
      ];
    }
  };
  la = class la extends Wr {
    constructor(t) {
      super();
      ((this.ranges = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new la().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new la().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new la().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(la, t, r);
    }
    static $() {
      return ["CodeBlock.Signatures|1 ranges #0*", Zn];
    }
  };
  ma = class ma extends Wr {
    constructor(t) {
      super();
      ((this.commit = ""),
        (this.author = ""),
        (this.date = ""),
        (this.message = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ma().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ma().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ma().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ma, t, r);
    }
    static $() {
      return ["GitCommit|1 commit 9|2 author 9|3 date 9|4 message 9"];
    }
  };
  fa = class fa extends Wr {
    constructor(t) {
      super();
      ((this.commits = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fa, t, r);
    }
    static $() {
      return ["FileGit|1 commits #0*", ma];
    }
  };
});
var rB = "aiserver.v1.",
  sx,
  Mn;
var ix = p(() => {
  E();
  Ww();
  B();
  sx = class sx extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return rB;
    }
  };
  Mn = class Mn extends sx {
    constructor(t) {
      super();
      ((this.score = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Mn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Mn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Mn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Mn, t, r);
    }
    static $() {
      return ["CodeResult|1 code_block #0|2 score 2", Qn];
    }
  };
});
var nB = "agent.v1.",
  wa,
  te,
  da,
  pa,
  ha,
  ga;
var ox = p(() => {
  E();
  ix();
  B();
  wa = class wa extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return nB;
    }
  };
  te = class te extends wa {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new te().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new te().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new te().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(te, t, r);
    }
    static $() {
      return ["SemSearchToolCall|1 args #0|2 result #1", da, pa];
    }
  };
  da = class da extends wa {
    constructor(t) {
      super();
      ((this.query = ""),
        (this.targetDirectories = []),
        (this.explanation = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new da().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new da().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new da().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(da, t, r);
    }
    static $() {
      return ["SemSearchToolArgs|1 query 9|2 target_directories 9*|3 explanation 9"];
    }
  };
  pa = class pa extends wa {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pa, t, r);
    }
    static $() {
      return ["SemSearchToolResult|1 success #0 result|2 error #1 result", ha, ga];
    }
  };
  ha = class ha extends wa {
    constructor(t) {
      super();
      ((this.results = ""), (this.codeResults = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ha().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ha().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ha().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ha, t, r);
    }
    static $() {
      return ["SemSearchToolSuccess|1 results 9|2 code_results #0*", Mn];
    }
  };
  ga = class ga extends wa {
    constructor(t) {
      super();
      ((this.errorMessage = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ga().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ga().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ga().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ga, t, r);
    }
    static $() {
      return ["SemSearchToolError|1 error_message 9"];
    }
  };
});
var eB = "agent.v1.",
  Xr,
  re,
  ya,
  Ja,
  ne,
  xa,
  Sa,
  ee;
var ax = p(() => {
  E();
  Ug();
  B();
  Xr = class Xr extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return eB;
    }
  };
  re = class re extends Xr {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new re().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new re().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new re().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(re, t, r);
    }
    static $() {
      return ["CreatePlanToolCall|1 args #0|2 result #1", Ja, ne];
    }
  };
  ya = class ya extends Xr {
    constructor(t) {
      super();
      ((this.name = ""), (this.todos = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ya().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ya().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ya().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ya, t, r);
    }
    static $() {
      return ["Phase|1 name 9|2 todos #0*", W];
    }
  };
  Ja = class Ja extends Xr {
    constructor(t) {
      super();
      ((this.plan = ""),
        (this.todos = []),
        (this.overview = ""),
        (this.name = ""),
        (this.isProject = !1),
        (this.phases = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ja().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ja().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ja().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ja, t, r);
    }
    static $() {
      return [
        "CreatePlanArgs|1 plan 9|2 todos #0*|3 overview 9|4 name 9|5 is_project 8|6 phases #1*",
        W,
        ya,
      ];
    }
  };
  ne = class ne extends Xr {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), (this.planUri = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ne().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ne().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ne().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ne, t, r);
    }
    static $() {
      return ["CreatePlanResult|1 success #0 result|2 error #1 result|3 plan_uri 9", xa, Sa];
    }
  };
  xa = class xa extends Xr {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new xa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xa, t, r);
    }
    static $() {
      return ["CreatePlanSuccess"];
    }
  };
  Sa = class Sa extends Xr {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Sa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Sa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Sa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Sa, t, r);
    }
    static $() {
      return ["CreatePlanError|1 error 9"];
    }
  };
  ee = class ee extends Xr {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ee().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ee().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ee().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ee, t, r);
    }
    static $() {
      return ["CreatePlanRequestResponse|1 result #0", ne];
    }
  };
});
var sB = "agent.v1.",
  gt,
  _a,
  Ea,
  Ba,
  qa,
  ba,
  Ia,
  se,
  ie,
  Pa,
  Na;
var ux = p(() => {
  E();
  B();
  gt = class gt extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return sB;
    }
  };
  _a = class _a extends gt {
    constructor(t) {
      super();
      ((this.searchTerm = ""), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _a().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _a().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _a().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_a, t, r);
    }
    static $() {
      return ["WebSearchArgs|1 search_term 9|2 tool_call_id 9"];
    }
  };
  Ea = class Ea extends gt {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ea().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ea().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ea().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ea, t, r);
    }
    static $() {
      return ["WebSearchResult|1 success #0 result|2 error #1 result|3 rejected #2 result", Ba, qa, ba];
    }
  };
  Ba = class Ba extends gt {
    constructor(t) {
      super();
      ((this.references = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ba().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ba().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ba().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ba, t, r);
    }
    static $() {
      return ["WebSearchSuccess|1 references #0*", Ia];
    }
  };
  qa = class qa extends gt {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qa, t, r);
    }
    static $() {
      return ["WebSearchError|1 error 9"];
    }
  };
  ba = class ba extends gt {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ba().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ba().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ba().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ba, t, r);
    }
    static $() {
      return ["WebSearchRejected|1 reason 9"];
    }
  };
  Ia = class Ia extends gt {
    constructor(t) {
      super();
      ((this.title = ""), (this.url = ""), (this.chunk = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ia().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ia().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ia().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ia, t, r);
    }
    static $() {
      return ["WebSearchReference|1 title 9|2 url 9|3 chunk 9"];
    }
  };
  se = class se extends gt {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new se().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new se().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new se().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(se, t, r);
    }
    static $() {
      return ["WebSearchToolCall|1 args #0|2 result #1", _a, Ea];
    }
  };
  ie = class ie extends gt {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ie().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ie().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ie().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ie, t, r);
    }
    static $() {
      return ["WebSearchRequestResponse|1 approved #0 result|2 rejected #1 result", Pa, Na];
    }
  };
  Pa = class Pa extends gt {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Pa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pa, t, r);
    }
    static $() {
      return ["WebSearchRequestResponse.Approved"];
    }
  };
  Na = class Na extends gt {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Na().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Na().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Na().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Na, t, r);
    }
    static $() {
      return ["WebSearchRequestResponse.Rejected|1 reason 9"];
    }
  };
});
var iB = "agent.v1.",
  Xw,
  oe,
  ae;
var cx = p(() => {
  E();
  Hw();
  B();
  Xw = class Xw extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return iB;
    }
  };
  oe = class oe extends Xw {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new oe().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new oe().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new oe().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(oe, t, r);
    }
    static $() {
      return ["ListMcpResourcesToolCall|1 args #0|2 result #1", Hn, Wn];
    }
  };
  ae = class ae extends Xw {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ae().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ae().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ae().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ae, t, r);
    }
    static $() {
      return ["ReadMcpResourceToolCall|1 args #0|2 result #1", Xn, zn];
    }
  };
});
var mx = "agent.v1.",
  le,
  ue,
  Ta,
  va,
  Aa,
  ce,
  lx,
  ka;
var fx = p(() => {
  E();
  B();
  le = class le extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return mx;
    }
  };
  ue = class ue extends le {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ue().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ue().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ue().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ue, t, r);
    }
    static $() {
      return ["ApplyAgentDiffToolCall|1 args #0|2 result #1", Ta, va];
    }
  };
  Ta = class Ta extends le {
    constructor(t) {
      super();
      ((this.agentId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ta().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ta().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ta().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ta, t, r);
    }
    static $() {
      return ["ApplyAgentDiffArgs|1 agent_id 9"];
    }
  };
  va = class va extends le {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new va().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new va().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new va().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(va, t, r);
    }
    static $() {
      return ["ApplyAgentDiffResult|1 success #0 result|2 error #1 result", Aa, ka];
    }
  };
  Aa = class Aa extends le {
    constructor(t) {
      super();
      ((this.appliedChanges = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Aa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Aa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Aa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Aa, t, r);
    }
    static $() {
      return ["ApplyAgentDiffSuccess|1 applied_changes #0*", ce];
    }
  };
  ce = class ce extends le {
    constructor(t) {
      super();
      ((this.path = ""), (this.changeType = lx.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ce().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ce().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ce().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ce, t, r);
    }
    static $() {
      return [
        "AppliedAgentChange|1 path 9|2 change_type #0|3 before_content 9?|4 after_content 9?|5 error 9?|6 message_for_model 9?",
        lx,
      ];
    }
  };
  lx = w(
    n,
    mx,
    "AppliedAgentChange.ChangeType",
    [
      [0, "UNSPECIFIED"],
      [1, "CREATED"],
      [2, "MODIFIED"],
      [3, "DELETED"],
    ],
    1,
  );
  ka = class ka extends le {
    constructor(t) {
      super();
      ((this.error = ""), (this.appliedChanges = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ka().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ka().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ka().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ka, t, r);
    }
    static $() {
      return ["ApplyAgentDiffError|1 error 9|2 applied_changes #0*", ce];
    }
  };
});
var oB = "agent.v1.",
  wt,
  me,
  fe,
  Oa,
  La,
  $a,
  zr,
  Ra,
  Da,
  Ca,
  Ua;
var dx = p(() => {
  E();
  B();
  wt = class wt extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return oB;
    }
  };
  me = class me extends wt {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new me().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new me().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new me().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(me, t, r);
    }
    static $() {
      return ["AskQuestionToolCall|1 args #0|2 result #1", fe, zr];
    }
  };
  fe = class fe extends wt {
    constructor(t) {
      super();
      ((this.title = ""),
        (this.questions = []),
        (this.runAsync = !1),
        (this.asyncOriginalToolCallId = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fe().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fe().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fe().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fe, t, r);
    }
    static $() {
      return [
        "AskQuestionArgs|1 title 9|2 questions #0*|5 run_async 8|6 async_original_tool_call_id 9",
        Oa,
      ];
    }
  };
  Oa = class Oa extends wt {
    constructor(t) {
      super();
      ((this.id = ""),
        (this.prompt = ""),
        (this.options = []),
        (this.allowMultiple = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Oa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Oa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Oa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Oa, t, r);
    }
    static $() {
      return [
        "AskQuestionArgs.Question|1 id 9|2 prompt 9|3 options #0*|4 allow_multiple 8|5 prompt_markdown 9?",
        La,
      ];
    }
  };
  La = class La extends wt {
    constructor(t) {
      super();
      ((this.id = ""), (this.label = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new La().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new La().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new La().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(La, t, r);
    }
    static $() {
      return ["AskQuestionArgs.Option|1 id 9|2 label 9"];
    }
  };
  $a = class $a extends wt {
    constructor(t) {
      super();
      ((this.interactionId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $a().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $a().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $a().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($a, t, r);
    }
    static $() {
      return ["AskQuestionAsync|1 interaction_id 9"];
    }
  };
  zr = class zr extends wt {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zr, t, r);
    }
    static $() {
      return [
        "AskQuestionResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 async #3 result",
        Ra,
        Ca,
        Ua,
        $a,
      ];
    }
  };
  Ra = class Ra extends wt {
    constructor(t) {
      super();
      ((this.answers = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ra().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ra().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ra().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ra, t, r);
    }
    static $() {
      return ["AskQuestionSuccess|1 answers #0*", Da];
    }
  };
  Da = class Da extends wt {
    constructor(t) {
      super();
      ((this.questionId = ""),
        (this.selectedOptionIds = []),
        (this.freeformText = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Da().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Da().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Da().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Da, t, r);
    }
    static $() {
      return ["AskQuestionSuccess.Answer|1 question_id 9|2 selected_option_ids 9*|3 freeform_text 9"];
    }
  };
  Ca = class Ca extends wt {
    constructor(t) {
      super();
      ((this.errorMessage = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ca().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ca().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ca().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ca, t, r);
    }
    static $() {
      return ["AskQuestionError|1 error_message 9"];
    }
  };
  Ua = class Ua extends wt {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ua().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ua().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ua().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ua, t, r);
    }
    static $() {
      return ["AskQuestionRejected|1 reason 9"];
    }
  };
});
var aB = "agent.v1.",
  Qh,
  de,
  pe,
  Fa,
  Ka;
var px = p(() => {
  E();
  B();
  Qh = class Qh extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return aB;
    }
  };
  de = class de extends Qh {
    constructor(t) {
      super();
      ((this.url = ""), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new de().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new de().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new de().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(de, t, r);
    }
    static $() {
      return ["FetchArgs|1 url 9|2 tool_call_id 9"];
    }
  };
  pe = class pe extends Qh {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pe().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pe().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pe().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pe, t, r);
    }
    static $() {
      return ["FetchResult|1 success #0 result|2 error #1 result", Fa, Ka];
    }
  };
  Fa = class Fa extends Qh {
    constructor(t) {
      super();
      ((this.url = ""),
        (this.content = ""),
        (this.statusCode = 0),
        (this.contentType = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fa, t, r);
    }
    static $() {
      return ["FetchSuccess|1 url 9|2 content 9|3 status_code 5|4 content_type 9"];
    }
  };
  Ka = class Ka extends Qh {
    constructor(t) {
      super();
      ((this.url = ""), (this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ka().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ka().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ka().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ka, t, r);
    }
    static $() {
      return ["FetchError|1 url 9|2 error 9"];
    }
  };
});
var uB = "agent.v1.",
  hx,
  he;
var gx = p(() => {
  E();
  px();
  B();
  hx = class hx extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return uB;
    }
  };
  he = class he extends hx {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new he().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new he().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new he().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(he, t, r);
    }
    static $() {
      return ["FetchToolCall|1 args #0|2 result #1", de, pe];
    }
  };
});
var cB = "agent.v1.",
  Dt,
  Ya,
  ja,
  Ha,
  Wa,
  Xa,
  ge,
  we,
  za,
  Va;
var wx = p(() => {
  E();
  B();
  Dt = class Dt extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return cB;
    }
  };
  Ya = class Ya extends Dt {
    constructor(t) {
      super();
      ((this.targetModeId = ""), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ya().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ya().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ya().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ya, t, r);
    }
    static $() {
      return ["SwitchModeArgs|1 target_mode_id 9|2 explanation 9?|3 tool_call_id 9"];
    }
  };
  ja = class ja extends Dt {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ja().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ja().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ja().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ja, t, r);
    }
    static $() {
      return ["SwitchModeResult|1 success #0 result|2 error #1 result|3 rejected #2 result", Ha, Wa, Xa];
    }
  };
  Ha = class Ha extends Dt {
    constructor(t) {
      super();
      ((this.fromModeId = ""), (this.toModeId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ha().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ha().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ha().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ha, t, r);
    }
    static $() {
      return ["SwitchModeSuccess|1 from_mode_id 9|2 to_mode_id 9"];
    }
  };
  Wa = class Wa extends Dt {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Wa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wa, t, r);
    }
    static $() {
      return ["SwitchModeError|1 error 9"];
    }
  };
  Xa = class Xa extends Dt {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xa, t, r);
    }
    static $() {
      return ["SwitchModeRejected|1 reason 9"];
    }
  };
  ge = class ge extends Dt {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ge().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ge().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ge().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ge, t, r);
    }
    static $() {
      return ["SwitchModeToolCall|1 args #0|2 result #1", Ya, ja];
    }
  };
  we = class we extends Dt {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new we().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new we().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new we().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(we, t, r);
    }
    static $() {
      return ["SwitchModeRequestResponse|1 approved #0 result|2 rejected #1 result", za, Va];
    }
  };
  za = class za extends Dt {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new za().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new za().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new za().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(za, t, r);
    }
    static $() {
      return ["SwitchModeRequestResponse.Approved"];
    }
  };
  Va = class Va extends Dt {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Va().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Va().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Va().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Va, t, r);
    }
    static $() {
      return ["SwitchModeRequestResponse.Rejected|1 reason 9"];
    }
  };
});
var lB = "agent.v1.",
  Er,
  Za,
  Ga,
  Qa,
  Ma,
  ye,
  Je,
  tu,
  ru;
var yx = p(() => {
  E();
  B();
  Er = class Er extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return lB;
    }
  };
  Za = class Za extends Er {
    constructor(t) {
      super();
      ((this.description = ""), (this.referenceImagePaths = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Za().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Za().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Za().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Za, t, r);
    }
    static $() {
      return [
        "GenerateImageArgs|1 description 9|2 file_path 9?|5 reference_image_paths 9*|6 aspect_ratio 9?",
      ];
    }
  };
  Ga = class Ga extends Er {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ga().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ga().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ga().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ga, t, r);
    }
    static $() {
      return ["GenerateImageResult|1 success #0 result|2 error #1 result", Qa, Ma];
    }
  };
  Qa = class Qa extends Er {
    constructor(t) {
      super();
      ((this.filePath = ""), (this.imageData = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qa().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qa().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qa().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qa, t, r);
    }
    static $() {
      return ["GenerateImageSuccess|1 file_path 9|2 image_data 9"];
    }
  };
  Ma = class Ma extends Er {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ma().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ma().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ma().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ma, t, r);
    }
    static $() {
      return ["GenerateImageError|1 error 9"];
    }
  };
  ye = class ye extends Er {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ye().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ye().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ye().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ye, t, r);
    }
    static $() {
      return ["GenerateImageToolCall|1 args #0|2 result #1", Za, Ga];
    }
  };
  Je = class Je extends Er {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Je().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Je().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Je().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Je, t, r);
    }
    static $() {
      return ["GenerateImageRequestResponse|1 approved #0 result|2 rejected #1 result", tu, ru];
    }
  };
  tu = class tu extends Er {
    constructor(t) {
      super();
      ((this.description = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new tu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new tu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new tu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(tu, t, r);
    }
    static $() {
      return ["GenerateImageRequestResponse.Approved|1 description 9"];
    }
  };
  ru = class ru extends Er {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ru().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ru().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ru().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ru, t, r);
    }
    static $() {
      return ["GenerateImageRequestResponse.Rejected|1 reason 9"];
    }
  };
});
var Kg = "agent.v1.",
  _e,
  Jx,
  mB,
  xx,
  xe,
  Se,
  nu,
  eu,
  su,
  iu;
var Sx = p(() => {
  E();
  B();
  _e = class _e extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return Kg;
    }
  };
  ((Jx = w(
    n,
    Kg,
    "RecordingMode",
    [
      [0, "UNSPECIFIED"],
      [1, "START_RECORDING"],
      [2, "SAVE_RECORDING"],
      [3, "DISCARD_RECORDING"],
    ],
    1,
  )),
    (mB = w(
      n,
      Kg,
      "RequestedFilePathRejectedReason",
      [
        [0, "UNSPECIFIED"],
        [1, "SLASHES_NOT_ALLOWED"],
      ],
      1,
    )),
    (xx = w(
      n,
      Kg,
      "RecordScreenFailureKind",
      [
        [0, "UNSPECIFIED"],
        [1, "INVALID_MODE"],
        [2, "STAGING_IO"],
        [3, "DISPLAY_UNAVAILABLE"],
        [4, "FFMPEG_START_FAILED"],
        [5, "NO_ACTIVE_RECORDING"],
        [6, "SAVE_IN_PROGRESS"],
        [7, "FFMPEG_STOP_FAILED"],
        [8, "PROXY_MISSING"],
        [9, "PROXY_INVALID"],
        [10, "RENDERER_UNAVAILABLE"],
        [11, "RENDER_FAILED"],
        [12, "ARTIFACT_WRITE_FAILED"],
        [13, "INTERNAL"],
        [14, "DESKTOP_HELD"],
        [15, "HOOK_REJECTED"],
        [16, "EXEC_FAILED"],
      ],
      1,
    )));
  xe = class xe extends _e {
    constructor(t) {
      super();
      ((this.mode = Jx.UNSPECIFIED), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xe().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xe().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xe().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xe, t, r);
    }
    static $() {
      return [
        "RecordScreenArgs|1 mode #0|2 tool_call_id 9|3 save_as_filename 9?|4 desktop_lease_actor_id 9?",
        Jx,
      ];
    }
  };
  Se = class Se extends _e {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Se().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Se().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Se().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Se, t, r);
    }
    static $() {
      return [
        "RecordScreenResult|1 start_success #0 result|2 save_success #1 result|3 discard_success #2 result|4 failure #3 result",
        nu,
        eu,
        su,
        iu,
      ];
    }
  };
  nu = class nu extends _e {
    constructor(t) {
      super();
      ((this.wasPriorRecordingCancelled = !1),
        (this.wasSaveAsFilenameIgnored = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new nu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new nu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new nu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(nu, t, r);
    }
    static $() {
      return [
        "RecordScreenStartSuccess|1 was_prior_recording_cancelled 8|2 was_save_as_filename_ignored 8",
      ];
    }
  };
  eu = class eu extends _e {
    constructor(t) {
      super();
      ((this.path = ""), (this.recordingDurationMs = S.zero), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new eu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new eu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new eu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(eu, t, r);
    }
    static $() {
      return [
        "RecordScreenSaveSuccess|1 path 9|2 recording_duration_ms 3|3 requested_file_path_rejected_reason #0?",
        mB,
      ];
    }
  };
  su = class su extends _e {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new su().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new su().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new su().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(su, t, r);
    }
    static $() {
      return ["RecordScreenDiscardSuccess"];
    }
  };
  iu = class iu extends _e {
    constructor(t) {
      super();
      ((this.error = ""), (this.kind = xx.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new iu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new iu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new iu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(iu, t, r);
    }
    static $() {
      return ["RecordScreenFailure|1 error 9|2 kind #0", xx];
    }
  };
});
var fB = "agent.v1.",
  _x,
  Ee;
var Ex = p(() => {
  E();
  Sx();
  B();
  _x = class _x extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return fB;
    }
  };
  Ee = class Ee extends _x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ee().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ee().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ee().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ee, t, r);
    }
    static $() {
      return ["RecordScreenToolCall|1 args #0|2 result #1", xe, Se];
    }
  };
});
var Mh = "agent.v1.",
  A,
  Vr,
  Bx,
  qx,
  bx,
  Ct,
  ou,
  au,
  uu,
  cu,
  lu,
  mu,
  fu,
  du,
  pu,
  hu,
  gu,
  wu,
  yu,
  Ju,
  xu,
  Su,
  _u,
  Eu,
  Be,
  Bu,
  qe;
var Ix = p(() => {
  E();
  B();
  A = class A extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return Mh;
    }
  };
  ((Vr = w(
    n,
    Mh,
    "MouseButton",
    [
      [0, "UNSPECIFIED"],
      [1, "LEFT"],
      [2, "RIGHT"],
      [3, "MIDDLE"],
      [4, "BACK"],
      [5, "FORWARD"],
    ],
    1,
  )),
    (Bx = w(
      n,
      Mh,
      "ScrollDirection",
      [
        [0, "UNSPECIFIED"],
        [1, "UP"],
        [2, "DOWN"],
        [3, "LEFT"],
        [4, "RIGHT"],
      ],
      1,
    )),
    (qx = w(
      n,
      Mh,
      "KeyStroke",
      [
        [0, "UNSPECIFIED"],
        [1, "TAP"],
        [2, "DOWN"],
        [3, "UP"],
      ],
      1,
    )),
    (bx = w(
      n,
      Mh,
      "ComputerUseDriver",
      [
        [0, "UNSPECIFIED"],
        [1, "XDOTOOL"],
        [2, "NATIVE_X11"],
      ],
      1,
    )));
  Ct = class Ct extends A {
    constructor(t) {
      super();
      ((this.x = 0), (this.y = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ct().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ct().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ct().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ct, t, r);
    }
    static $() {
      return ["Coordinate|1 x 5|2 y 5"];
    }
  };
  ou = class ou extends A {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.actions = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ou().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ou().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ou().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ou, t, r);
    }
    static $() {
      return [
        "ComputerUseArgs|1 tool_call_id 9|2 actions #0*|3 description 9?|4 bind_unmapped_characters 8?|5 desktop_lease_actor_id 9?|6 screenshot_settle_ms 5?|10 native_x11_driver #1?|11 mark_monitor_busy 8?|9 full_resolution_screenshot 8?|12 capture_name_prefix 9?|13 omit_inline_screenshot 8?|14 batch #2?|15 stale_frame_check 8?|16 lossy_screenshot_quality 5?",
        cu,
        uu,
        au,
      ];
    }
  };
  au = class au extends A {
    constructor(t) {
      super();
      ((this.expectChangeSteps = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new au().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new au().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new au().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(au, t, r);
    }
    static $() {
      return ["ComputerUseBatch|1 allow_destructive 8?|2 expect_change_steps 5*"];
    }
  };
  uu = class uu extends A {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new uu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new uu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new uu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(uu, t, r);
    }
    static $() {
      return [
        "NativeX11Driver|1 typing_delay_ms 5?|2 allow_fallback 8?|3 interpolate 8?|4 typing_words_per_minute 5?|5 max_move_ms 5?",
      ];
    }
  };
  cu = class cu extends A {
    constructor(t) {
      super();
      ((this.action = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new cu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new cu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new cu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(cu, t, r);
    }
    static $() {
      return [
        "ComputerUseAction|1 mouse_move #0 action|2 click #1 action|3 mouse_down #2 action|4 mouse_up #3 action|5 drag #4 action|6 scroll #5 action|7 type #6 action|8 key #7 action|9 wait #8 action|10 screenshot #9 action|11 cursor_position #10 action",
        lu,
        mu,
        fu,
        du,
        pu,
        hu,
        gu,
        wu,
        yu,
        Ju,
        xu,
      ];
    }
  };
  lu = class lu extends A {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new lu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new lu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new lu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(lu, t, r);
    }
    static $() {
      return ["MouseMoveAction|1 coordinate #0", Ct];
    }
  };
  mu = class mu extends A {
    constructor(t) {
      super();
      ((this.button = Vr.UNSPECIFIED), (this.count = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new mu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(mu, t, r);
    }
    static $() {
      return ["ClickAction|1 coordinate #0?|2 button #1|3 count 5|4 modifier_keys 9?", Ct, Vr];
    }
  };
  fu = class fu extends A {
    constructor(t) {
      super();
      ((this.button = Vr.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fu, t, r);
    }
    static $() {
      return ["MouseDownAction|1 button #0", Vr];
    }
  };
  du = class du extends A {
    constructor(t) {
      super();
      ((this.button = Vr.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new du().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new du().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new du().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(du, t, r);
    }
    static $() {
      return ["MouseUpAction|1 button #0", Vr];
    }
  };
  pu = class pu extends A {
    constructor(t) {
      super();
      ((this.path = []), (this.button = Vr.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pu, t, r);
    }
    static $() {
      return ["DragAction|1 path #0*|2 button #1|3 modifier_keys 9?", Ct, Vr];
    }
  };
  hu = class hu extends A {
    constructor(t) {
      super();
      ((this.direction = Bx.UNSPECIFIED), (this.amount = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new hu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new hu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new hu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(hu, t, r);
    }
    static $() {
      return ["ScrollAction|1 coordinate #0?|2 direction #1|3 amount 5|4 modifier_keys 9?", Ct, Bx];
    }
  };
  gu = class gu extends A {
    constructor(t) {
      super();
      ((this.text = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new gu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(gu, t, r);
    }
    static $() {
      return ["TypeAction|1 text 9"];
    }
  };
  wu = class wu extends A {
    constructor(t) {
      super();
      ((this.key = ""), (this.stroke = qx.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new wu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wu, t, r);
    }
    static $() {
      return ["KeyAction|1 key 9|2 hold_duration_ms 5?|3 stroke #0", qx];
    }
  };
  yu = class yu extends A {
    constructor(t) {
      super();
      ((this.durationMs = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new yu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new yu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new yu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(yu, t, r);
    }
    static $() {
      return ["WaitAction|1 duration_ms 5"];
    }
  };
  Ju = class Ju extends A {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ju().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ju().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ju().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ju, t, r);
    }
    static $() {
      return ["ScreenshotAction"];
    }
  };
  xu = class xu extends A {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new xu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xu, t, r);
    }
    static $() {
      return ["CursorPositionAction"];
    }
  };
  Su = class Su extends A {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Su().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Su().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Su().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Su, t, r);
    }
    static $() {
      return ["ComputerUseResult|1 success #0 result|2 error #1 result", _u, Bu];
    }
  };
  _u = class _u extends A {
    constructor(t) {
      super();
      ((this.actionCount = 0), (this.durationMs = 0), (this.typing = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _u().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _u().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _u().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_u, t, r);
    }
    static $() {
      return [
        "ComputerUseSuccess|1 action_count 5|2 duration_ms 5|3 screenshot 9?|4 log 9?|5 screenshot_path 9?|6 cursor_position #0?|7 settle_ms 5?|9 driver #1?|10 monitor_busy_marked 8?|11 full_resolution_screenshot #2?|12 typing #3*|13 batch_stopped 8?",
        Ct,
        bx,
        Eu,
        Be,
      ];
    }
  };
  Eu = class Eu extends A {
    constructor(t) {
      super();
      ((this.path = ""),
        (this.sha256 = ""),
        (this.sizeBytes = 0),
        (this.width = 0),
        (this.height = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Eu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Eu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Eu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Eu, t, r);
    }
    static $() {
      return [
        "ComputerUseFullResolutionScreenshot|1 path 9|2 sha256 9|3 size_bytes 13|4 width 5|5 height 5",
      ];
    }
  };
  Be = class Be extends A {
    constructor(t) {
      super();
      ((this.method = ""),
        (this.chars = 0),
        (this.atoms = 0),
        (this.typedAtoms = 0),
        (this.aborted = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Be().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Be().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Be().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Be, t, r);
    }
    static $() {
      return [
        "ComputerUseTyping|1 method 9|2 chars 5|3 atoms 5|4 typed_atoms 5|5 aborted 8|6 check 9?|7 verified 5?|8 unchecked 9?|9 landing 9?",
      ];
    }
  };
  Bu = class Bu extends A {
    constructor(t) {
      super();
      ((this.error = ""),
        (this.actionCount = 0),
        (this.durationMs = 0),
        (this.typing = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bu, t, r);
    }
    static $() {
      return [
        "ComputerUseError|1 error 9|2 action_count 5|3 duration_ms 5|4 log 9?|5 screenshot 9?|6 screenshot_path 9?|7 driver #0?|8 monitor_busy_marked 8?|9 typing #1*|10 action_count_unknown 8?",
        bx,
        Be,
      ];
    }
  };
  qe = class qe extends A {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new qe().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qe().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qe().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qe, t, r);
    }
    static $() {
      return ["ComputerUseToolCall|1 args #0|2 result #1", ou, Su];
    }
  };
});
var dB = "agent.v1.",
  tg,
  be,
  Ie,
  qu,
  bu;
var Px = p(() => {
  E();
  B();
  tg = class tg extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return dB;
    }
  };
  be = class be extends tg {
    constructor(t) {
      super();
      ((this.shellId = 0), (this.chars = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new be().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new be().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new be().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(be, t, r);
    }
    static $() {
      return ["WriteShellStdinArgs|1 shell_id 13|2 chars 9"];
    }
  };
  Ie = class Ie extends tg {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ie().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ie().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ie().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ie, t, r);
    }
    static $() {
      return ["WriteShellStdinResult|1 success #0 result|2 error #1 result", qu, bu];
    }
  };
  qu = class qu extends tg {
    constructor(t) {
      super();
      ((this.shellId = 0), (this.terminalFileLengthBeforeInputWritten = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qu, t, r);
    }
    static $() {
      return ["WriteShellStdinSuccess|1 shell_id 13|2 terminal_file_length_before_input_written 13"];
    }
  };
  bu = class bu extends tg {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new bu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bu, t, r);
    }
    static $() {
      return ["WriteShellStdinError|1 error 9"];
    }
  };
});
var pB = "agent.v1.",
  Nx,
  Pe;
var Tx = p(() => {
  E();
  Px();
  B();
  Nx = class Nx extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return pB;
    }
  };
  Pe = class Pe extends Nx {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Pe().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pe().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pe().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pe, t, r);
    }
    static $() {
      return ["WriteShellStdinToolCall|1 args #0|2 result #1", be, Ie];
    }
  };
});
var hB = "agent.v1.",
  vu,
  Iu,
  Pu,
  Nu,
  Tu,
  Ne;
var vx = p(() => {
  E();
  B();
  vu = class vu extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return hB;
    }
  };
  Iu = class Iu extends vu {
    constructor(t) {
      super();
      ((this.unexpectedActionOutcomes = ""),
        (this.relevantInstructions = ""),
        (this.scenarioAnalysis = ""),
        (this.criticalSynthesis = ""),
        (this.nextSteps = ""),
        (this.toolCallId = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Iu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Iu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Iu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Iu, t, r);
    }
    static $() {
      return [
        "ReflectArgs|1 unexpected_action_outcomes 9|2 relevant_instructions 9|3 scenario_analysis 9|4 critical_synthesis 9|5 next_steps 9|6 tool_call_id 9",
      ];
    }
  };
  Pu = class Pu extends vu {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Pu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pu, t, r);
    }
    static $() {
      return ["ReflectResult|1 success #0 result|2 error #1 result", Nu, Tu];
    }
  };
  Nu = class Nu extends vu {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Nu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Nu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Nu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Nu, t, r);
    }
    static $() {
      return ["ReflectSuccess"];
    }
  };
  Tu = class Tu extends vu {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Tu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Tu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Tu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Tu, t, r);
    }
    static $() {
      return ["ReflectError|1 error 9"];
    }
  };
  Ne = class Ne extends vu {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ne().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ne().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ne().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ne, t, r);
    }
    static $() {
      return ["ReflectToolCall|1 args #0|2 result #1", Iu, Pu];
    }
  };
});
var gB = "agent.v1.",
  rg,
  Te,
  Zr,
  Au,
  ve;
var Ax = p(() => {
  E();
  B();
  rg = class rg extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return gB;
    }
  };
  Te = class Te extends rg {
    constructor(t) {
      super();
      ((this.installCommand = ""),
        (this.startCommand = ""),
        (this.dockerfileContents = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Te().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Te().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Te().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Te, t, r);
    }
    static $() {
      return ["SetupVmEnvironmentArgs|2 install_command 9|3 start_command 9|4 dockerfile_contents 9"];
    }
  };
  Zr = class Zr extends rg {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Zr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zr, t, r);
    }
    static $() {
      return ["SetupVmEnvironmentResult|1 success #0 result", Au];
    }
  };
  Au = class Au extends rg {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Au().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Au().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Au().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Au, t, r);
    }
    static $() {
      return ["SetupVmEnvironmentSuccess"];
    }
  };
  ve = class ve extends rg {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ve().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ve().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ve().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ve, t, r);
    }
    static $() {
      return ["SetupVmEnvironmentToolCall|1 args #0|2 result #1", Te, Zr];
    }
  };
});
var wB = "agent.v1.",
  Ru,
  ku,
  Ou,
  Lu,
  $u,
  Ae;
var kx = p(() => {
  E();
  B();
  Ru = class Ru extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return wB;
    }
  };
  ku = class ku extends Ru {
    constructor(t) {
      super();
      ((this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ku().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ku().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ku().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ku, t, r);
    }
    static $() {
      return ["StartGrindExecutionArgs|1 explanation 9?|2 tool_call_id 9"];
    }
  };
  Ou = class Ou extends Ru {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ou().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ou().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ou().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ou, t, r);
    }
    static $() {
      return ["StartGrindExecutionResult|1 success #0 result|2 error #1 result", Lu, $u];
    }
  };
  Lu = class Lu extends Ru {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Lu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Lu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Lu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Lu, t, r);
    }
    static $() {
      return ["StartGrindExecutionSuccess"];
    }
  };
  $u = class $u extends Ru {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $u().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $u().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $u().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($u, t, r);
    }
    static $() {
      return ["StartGrindExecutionError|1 error 9"];
    }
  };
  Ae = class Ae extends Ru {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ae().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ae().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ae().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ae, t, r);
    }
    static $() {
      return ["StartGrindExecutionToolCall|1 args #0|2 result #1", ku, Ou];
    }
  };
});
var yB = "agent.v1.",
  Ku,
  Du,
  Cu,
  Uu,
  Fu,
  ke;
var Ox = p(() => {
  E();
  B();
  Ku = class Ku extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return yB;
    }
  };
  Du = class Du extends Ku {
    constructor(t) {
      super();
      ((this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Du().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Du().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Du().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Du, t, r);
    }
    static $() {
      return ["StartGrindPlanningArgs|1 explanation 9?|2 tool_call_id 9"];
    }
  };
  Cu = class Cu extends Ku {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Cu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Cu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Cu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Cu, t, r);
    }
    static $() {
      return ["StartGrindPlanningResult|1 success #0 result|2 error #1 result", Uu, Fu];
    }
  };
  Uu = class Uu extends Ku {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Uu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Uu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Uu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Uu, t, r);
    }
    static $() {
      return ["StartGrindPlanningSuccess"];
    }
  };
  Fu = class Fu extends Ku {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fu, t, r);
    }
    static $() {
      return ["StartGrindPlanningError|1 error 9"];
    }
  };
  ke = class ke extends Ku {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ke().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ke().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ke().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ke, t, r);
    }
    static $() {
      return ["StartGrindPlanningToolCall|1 args #0|2 result #1", Du, Cu];
    }
  };
});
var JB = "agent.v1.",
  Ut,
  Yu,
  ju,
  Hu,
  Wu,
  Xu,
  Oe,
  Le,
  zu,
  Vu;
var Lx = p(() => {
  E();
  Jn();
  B();
  Ut = class Ut extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return JB;
    }
  };
  Yu = class Yu extends Ut {
    constructor(t) {
      super();
      ((this.url = ""), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Yu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Yu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Yu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Yu, t, r);
    }
    static $() {
      return ["WebFetchArgs|1 url 9|2 tool_call_id 9"];
    }
  };
  ju = class ju extends Ut {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ju().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ju().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ju().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ju, t, r);
    }
    static $() {
      return ["WebFetchResult|1 success #0 result|2 error #1 result|3 rejected #2 result", Hu, Wu, Xu];
    }
  };
  Hu = class Hu extends Ut {
    constructor(t) {
      super();
      ((this.url = ""), (this.markdown = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Hu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Hu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Hu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Hu, t, r);
    }
    static $() {
      return ["WebFetchSuccess|1 url 9|2 markdown 9|3 output_location #0?", H];
    }
  };
  Wu = class Wu extends Ut {
    constructor(t) {
      super();
      ((this.url = ""), (this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Wu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wu, t, r);
    }
    static $() {
      return ["WebFetchError|1 url 9|2 error 9"];
    }
  };
  Xu = class Xu extends Ut {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xu, t, r);
    }
    static $() {
      return ["WebFetchRejected|1 reason 9"];
    }
  };
  Oe = class Oe extends Ut {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Oe().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Oe().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Oe().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Oe, t, r);
    }
    static $() {
      return ["WebFetchToolCall|1 args #0|2 result #1", Yu, ju];
    }
  };
  Le = class Le extends Ut {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Le().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Le().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Le().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Le, t, r);
    }
    static $() {
      return ["WebFetchRequestResponse|1 approved #0 result|2 rejected #1 result", zu, Vu];
    }
  };
  zu = class zu extends Ut {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new zu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zu, t, r);
    }
    static $() {
      return ["WebFetchRequestResponse.Approved"];
    }
  };
  Vu = class Vu extends Ut {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Vu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vu, t, r);
    }
    static $() {
      return ["WebFetchRequestResponse.Rejected|1 reason 9"];
    }
  };
});
var Rx = "agent.v1.",
  De,
  $x,
  $e,
  Zu,
  Gu,
  Qu,
  Mu,
  Re;
var Dx = p(() => {
  E();
  B();
  De = class De extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return Rx;
    }
  };
  $x = w(
    n,
    Rx,
    "BugfixVerdict",
    [
      [0, "UNSPECIFIED"],
      [1, "FIXED"],
      [2, "FALSE_POSITIVE"],
      [3, "COULD_NOT_FIX"],
      [4, "RESOLVED_BY_OTHER_FIX"],
    ],
    1,
  );
  $e = class $e extends De {
    constructor(t) {
      super();
      ((this.bugId = ""),
        (this.bugTitle = ""),
        (this.verdict = $x.UNSPECIFIED),
        (this.explanation = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $e().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $e().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $e().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($e, t, r);
    }
    static $() {
      return [
        "BugfixResultItem|1 bug_id 9|2 bug_title 9|3 verdict #0|4 explanation 9|5 severity 9?",
        $x,
      ];
    }
  };
  Zu = class Zu extends De {
    constructor(t) {
      super();
      ((this.summary = ""), (this.results = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Zu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zu, t, r);
    }
    static $() {
      return ["ReportBugfixResultsArgs|1 summary 9|2 results #0*", $e];
    }
  };
  Gu = class Gu extends De {
    constructor(t) {
      super();
      ((this.results = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Gu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Gu, t, r);
    }
    static $() {
      return ["ReportBugfixResultsSuccess|1 results #0*", $e];
    }
  };
  Qu = class Qu extends De {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qu, t, r);
    }
    static $() {
      return ["ReportBugfixResultsError|1 error 9"];
    }
  };
  Mu = class Mu extends De {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Mu().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Mu().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Mu().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Mu, t, r);
    }
    static $() {
      return ["ReportBugfixResultsResult|1 success #0 result|2 error #1 result", Gu, Qu];
    }
  };
  Re = class Re extends De {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Re().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Re().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Re().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Re, t, r);
    }
    static $() {
      return ["ReportBugfixResultsToolCall|1 args #0|2 result #1", Zu, Mu];
    }
  };
});
var xB = "agent.v1.",
  sc,
  tc,
  rc,
  nc,
  ec,
  Ce;
var Cx = p(() => {
  E();
  Jn();
  B();
  sc = class sc extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return xB;
    }
  };
  tc = class tc extends sc {
    constructor(t) {
      super();
      ((this.filePaths = []), (this.commitHashes = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new tc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new tc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new tc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(tc, t, r);
    }
    static $() {
      return [
        "AiAttributionArgs|5 file_paths 9*|2 start_line 5?|3 end_line 5?|6 commit_hashes 9*|7 output_mode 9?|9 max_commits 5?|10 include_line_ranges 8?",
      ];
    }
  };
  rc = class rc extends sc {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new rc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new rc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new rc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(rc, t, r);
    }
    static $() {
      return ["AiAttributionResult|1 success #0 result|2 error #1 result", nc, ec];
    }
  };
  nc = class nc extends sc {
    constructor(t) {
      super();
      ((this.attributionText = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new nc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new nc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new nc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(nc, t, r);
    }
    static $() {
      return ["AiAttributionSuccess|1 attribution_text 9|2 output_location #0?", H];
    }
  };
  ec = class ec extends sc {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ec().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ec().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ec().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ec, t, r);
    }
    static $() {
      return ["AiAttributionError|1 error 9"];
    }
  };
  Ce = class Ce extends sc {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ce().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ce().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ce().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ce, t, r);
    }
    static $() {
      return ["AiAttributionToolCall|1 args #0|2 result #1", tc, rc];
    }
  };
});
var Yg = "agent.v1.",
  k,
  Ux,
  Fx,
  Kx,
  ic,
  oc,
  ac,
  uc,
  cc,
  lc,
  mc,
  fc,
  dc,
  pc,
  hc,
  gc,
  wc,
  yc,
  Gr,
  Jc,
  xc,
  Sc,
  _c,
  Ec,
  Bc,
  Ue;
var Yx = p(() => {
  E();
  B();
  k = class k extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return Yg;
    }
  };
  ((Ux = w(
    n,
    Yg,
    "MergePrMode",
    [
      [0, "UNSPECIFIED"],
      [1, "MERGE"],
      [2, "AUTO"],
      [3, "DISABLE_AUTO"],
    ],
    1,
  )),
    (Fx = w(
      n,
      Yg,
      "MergePrMethod",
      [
        [0, "UNSPECIFIED"],
        [1, "MERGE"],
        [2, "SQUASH"],
      ],
      1,
    )),
    (Kx = w(
      n,
      Yg,
      "PullRequestStatus",
      [
        [0, "UNSPECIFIED"],
        [1, "OPEN"],
        [2, "CLOSED"],
      ],
      1,
    )));
  ic = class ic extends k {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.action = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ic().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ic().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ic().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ic, t, r);
    }
    static $() {
      return [
        "PrManagementArgs|1 tool_call_id 9|2 create_pr #0 action|3 update_pr #1 action|4 post_comment #2 action|5 resolve_comment #3 action|6 get_ci_status #4 action|7 set_pr_status #5 action|8 merge_pr #6 action|9 list_prs #7 action|10 get_pr #8 action|11 get_comments #9 action|12 get_pr_details #10 action|13 list_open_prs #11 action|14 edit_comment #12 action",
        oc,
        ac,
        uc,
        cc,
        mc,
        hc,
        gc,
        wc,
        yc,
        fc,
        dc,
        pc,
        lc,
      ];
    }
  };
  oc = class oc extends k {
    constructor(t) {
      super();
      ((this.title = ""),
        (this.body = ""),
        (this.branchName = ""),
        (this.addLabels = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new oc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new oc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new oc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(oc, t, r);
    }
    static $() {
      return [
        "CreatePrAction|1 title 9|2 body 9|3 base_branch 9?|4 draft 8?|5 branch_name 9|6 add_labels 9*|7 repo_url 9?|8 skip_branch_prefix_check 8?|9 stack_on_pr_number 3?",
      ];
    }
  };
  ac = class ac extends k {
    constructor(t) {
      super();
      ((this.addLabels = []), (this.removeLabels = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ac().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ac().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ac().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ac, t, r);
    }
    static $() {
      return [
        "UpdatePrAction|1 pr_url 9?|2 title 9?|3 body 9?|4 base_branch 9?|5 branch_name 9?|6 add_labels 9*|7 remove_labels 9*|8 repo_url 9?|9 stack_on_pr_number 3?|10 clear_stack 8?|11 draft 8?",
      ];
    }
  };
  uc = class uc extends k {
    constructor(t) {
      super();
      ((this.body = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new uc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new uc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new uc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(uc, t, r);
    }
    static $() {
      return [
        "PostCommentAction|1 pr_url 9?|2 branch_name 9?|3 body 9|4 repo_url 9?|5 in_reply_to 3?|6 path 9?|7 line 5?|8 start_line 5?|9 side 9?|10 reply_to_reference 9?",
      ];
    }
  };
  cc = class cc extends k {
    constructor(t) {
      super();
      ((this.commentId = S.zero), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new cc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new cc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new cc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(cc, t, r);
    }
    static $() {
      return [
        "ResolveCommentAction|1 pr_url 9?|2 branch_name 9?|3 comment_id 3|4 repo_url 9?|5 comment_reference 9?",
      ];
    }
  };
  lc = class lc extends k {
    constructor(t) {
      super();
      ((this.commentReference = ""), (this.body = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new lc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new lc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new lc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(lc, t, r);
    }
    static $() {
      return [
        "EditCommentAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?|4 comment_reference 9|5 body 9",
      ];
    }
  };
  mc = class mc extends k {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new mc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(mc, t, r);
    }
    static $() {
      return ["GetCiStatusAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?"];
    }
  };
  fc = class fc extends k {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new fc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fc, t, r);
    }
    static $() {
      return ["GetCommentsAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?"];
    }
  };
  dc = class dc extends k {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new dc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new dc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new dc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(dc, t, r);
    }
    static $() {
      return ["GetPrDetailsAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?"];
    }
  };
  pc = class pc extends k {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new pc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pc, t, r);
    }
    static $() {
      return ["ListOpenPrsAction|1 repo_url 9?|2 branch_name 9?|3 page 5?"];
    }
  };
  hc = class hc extends k {
    constructor(t) {
      super();
      ((this.status = Kx.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new hc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new hc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new hc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(hc, t, r);
    }
    static $() {
      return ["SetPrStatusAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?|4 status #0", Kx];
    }
  };
  gc = class gc extends k {
    constructor(t) {
      super();
      ((this.mode = Ux.UNSPECIFIED),
        (this.method = Fx.UNSPECIFIED),
        (this.expectedMemberHeadShas = {}),
        (this.downstack = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new gc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(gc, t, r);
    }
    static $() {
      return [
        "MergePrAction|1 pr_url 9?|2 branch_name 9?|3 repo_url 9?|4 mode #0|5 method #1|6 expected_head_sha 9?|7 expected_member_head_shas 9,9|8 downstack 8",
        Ux,
        Fx,
      ];
    }
  };
  wc = class wc extends k {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new wc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wc, t, r);
    }
    static $() {
      return ["ListPrsArgs|1 limit 5?"];
    }
  };
  yc = class yc extends k {
    constructor(t) {
      super();
      ((this.prUrl = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new yc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new yc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new yc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(yc, t, r);
    }
    static $() {
      return ["GetPrArgs|1 pr_url 9"];
    }
  };
  Gr = class Gr extends k {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Gr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Gr, t, r);
    }
    static $() {
      return [
        "PrManagementResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 registered #3 result|5 needs_confirmation #4 result|6 read #5 result",
        xc,
        Sc,
        _c,
        Ec,
        Bc,
        Jc,
      ];
    }
  };
  Jc = class Jc extends k {
    constructor(t) {
      super();
      ((this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Jc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Jc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Jc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Jc, t, r);
    }
    static $() {
      return ["PrManagementRead|1 message 9"];
    }
  };
  xc = class xc extends k {
    constructor(t) {
      super();
      ((this.prUrl = ""), (this.prNumber = 0), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xc, t, r);
    }
    static $() {
      return ["PrManagementSuccess|1 pr_url 9|2 pr_number 5|3 message 9"];
    }
  };
  Sc = class Sc extends k {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Sc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Sc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Sc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Sc, t, r);
    }
    static $() {
      return ["PrManagementError|1 error 9"];
    }
  };
  _c = class _c extends k {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _c().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _c().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _c().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_c, t, r);
    }
    static $() {
      return ["PrManagementRejected|1 reason 9"];
    }
  };
  Ec = class Ec extends k {
    constructor(t) {
      super();
      ((this.message = ""),
        (this.title = ""),
        (this.body = ""),
        (this.branchName = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ec().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ec().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ec().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ec, t, r);
    }
    static $() {
      return [
        "PrManagementRegistered|1 message 9|2 title 9|3 body 9|4 base_branch 9?|5 draft 8?|6 branch_name 9",
      ];
    }
  };
  Bc = class Bc extends k {
    constructor(t) {
      super();
      ((this.message = ""),
        (this.discoveredPrUrl = ""),
        (this.discoveredPrNumber = 0),
        (this.discoveredPrTitle = ""),
        (this.branchName = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bc, t, r);
    }
    static $() {
      return [
        "PrManagementNeedsConfirmation|1 message 9|2 discovered_pr_url 9|3 discovered_pr_number 5|4 discovered_pr_title 9|5 branch_name 9",
      ];
    }
  };
  Ue = class Ue extends k {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ue().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ue().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ue().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ue, t, r);
    }
    static $() {
      return ["PrManagementToolCall|1 args #0|2 result #1", ic, Gr];
    }
  };
});
var SB = "agent.v1.",
  Ft,
  qc,
  bc,
  Ic,
  Pc,
  Nc,
  Fe,
  Ke,
  Tc,
  vc;
var jx = p(() => {
  E();
  B();
  Ft = class Ft extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return SB;
    }
  };
  qc = class qc extends Ft {
    constructor(t) {
      super();
      ((this.serverIdentifier = ""), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qc, t, r);
    }
    static $() {
      return ["McpAuthArgs|1 server_identifier 9|2 tool_call_id 9|3 plugin_id 9?"];
    }
  };
  bc = class bc extends Ft {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new bc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bc, t, r);
    }
    static $() {
      return ["McpAuthResult|1 success #0 result|2 error #1 result|3 rejected #2 result", Ic, Pc, Nc];
    }
  };
  Ic = class Ic extends Ft {
    constructor(t) {
      super();
      ((this.serverIdentifier = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ic().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ic().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ic().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ic, t, r);
    }
    static $() {
      return ["McpAuthSuccess|1 server_identifier 9"];
    }
  };
  Pc = class Pc extends Ft {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Pc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pc, t, r);
    }
    static $() {
      return ["McpAuthError|1 error 9"];
    }
  };
  Nc = class Nc extends Ft {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Nc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Nc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Nc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Nc, t, r);
    }
    static $() {
      return ["McpAuthRejected|1 reason 9"];
    }
  };
  Fe = class Fe extends Ft {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Fe().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fe().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fe().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fe, t, r);
    }
    static $() {
      return ["McpAuthToolCall|1 args #0|2 result #1", qc, bc];
    }
  };
  Ke = class Ke extends Ft {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ke().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ke().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ke().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ke, t, r);
    }
    static $() {
      return ["McpAuthRequestResponse|1 approved #0 result|2 rejected #1 result", Tc, vc];
    }
  };
  Tc = class Tc extends Ft {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Tc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Tc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Tc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Tc, t, r);
    }
    static $() {
      return ["McpAuthRequestResponse.Approved"];
    }
  };
  vc = class vc extends Ft {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new vc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(vc, t, r);
    }
    static $() {
      return ["McpAuthRequestResponse.Rejected|1 reason 9"];
    }
  };
});
var _B = "agent.v1.",
  Qr,
  Ac,
  Ye,
  je,
  kc,
  Oc,
  Lc,
  He;
var Hx = p(() => {
  E();
  B();
  Qr = class Qr extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return _B;
    }
  };
  Ac = class Ac extends Qr {
    constructor(t) {
      super();
      ((this.taskId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ac().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ac().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ac().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ac, t, r);
    }
    static $() {
      return ["AwaitArgs|1 task_id 9|2 block_until_ms 13?|3 regex 9?"];
    }
  };
  Ye = class Ye extends Qr {
    constructor(t) {
      super();
      ((this.taskId = ""),
        (this.runtimeMs = S.zero),
        (this.outputFilePath = ""),
        (this.outputLength = S.zero),
        (this.regexRequested = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ye().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ye().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ye().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ye, t, r);
    }
    static $() {
      return [
        "AwaitTaskComplete|1 task_id 9|2 runtime_ms 4|3 output_file_path 9|4 output_length 4|5 regex_requested 8|6 regex_match 9?|7 exit_code 17?|8 wake_reason 9?",
      ];
    }
  };
  je = class je extends Qr {
    constructor(t) {
      super();
      ((this.taskId = ""),
        (this.runtimeMs = S.zero),
        (this.outputFilePath = ""),
        (this.outputLength = S.zero),
        (this.regexRequested = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new je().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new je().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new je().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(je, t, r);
    }
    static $() {
      return [
        "AwaitTaskStillRunning|1 task_id 9|2 runtime_ms 4|3 output_file_path 9|4 output_length 4|5 regex_requested 8|6 regex_match 9?|7 wake_reason 9?",
      ];
    }
  };
  kc = class kc extends Qr {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new kc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new kc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new kc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(kc, t, r);
    }
    static $() {
      return ["AwaitError|1 error 9"];
    }
  };
  Oc = class Oc extends Qr {
    constructor(t) {
      super();
      ((this.awaitResult = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Oc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Oc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Oc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Oc, t, r);
    }
    static $() {
      return ["AwaitSuccess|1 complete #0 await_result|2 still_running #1 await_result", Ye, je];
    }
  };
  Lc = class Lc extends Qr {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Lc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Lc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Lc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Lc, t, r);
    }
    static $() {
      return [
        "AwaitResult|1 complete #0 result|2 still_running #1 result|3 error #2 result|4 success #3 result",
        Ye,
        je,
        kc,
        Oc,
      ];
    }
  };
  He = class He extends Qr {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new He().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new He().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new He().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(He, t, r);
    }
    static $() {
      return ["AwaitToolCall|1 args #0|2 result #1", Ac, Lc];
    }
  };
});
var EB = "agent.v1.",
  Uc,
  $c,
  Rc,
  Dc,
  Cc,
  We;
var Wx = p(() => {
  E();
  B();
  Uc = class Uc extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return EB;
    }
  };
  $c = class $c extends Uc {
    constructor(t) {
      super();
      ((this.filePath = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $c().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $c().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $c().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($c, t, r);
    }
    static $() {
      return ["BlameByFilePathArgs|1 file_path 9|2 start_line 5?|3 end_line 5?"];
    }
  };
  Rc = class Rc extends Uc {
    constructor(t) {
      super();
      ((this.content = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Rc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Rc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Rc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Rc, t, r);
    }
    static $() {
      return ["BlameByFilePathSuccess|1 content 9"];
    }
  };
  Dc = class Dc extends Uc {
    constructor(t) {
      super();
      ((this.errorMessage = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Dc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Dc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Dc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Dc, t, r);
    }
    static $() {
      return ["BlameByFilePathError|1 error_message 9"];
    }
  };
  Cc = class Cc extends Uc {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Cc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Cc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Cc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Cc, t, r);
    }
    static $() {
      return ["BlameByFilePathResult|1 success #0 result|2 error #1 result", Rc, Dc];
    }
  };
  We = class We extends Uc {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new We().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new We().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new We().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(We, t, r);
    }
    static $() {
      return ["BlameByFilePathToolCall|1 args #0|2 result #1", $c, Cc];
    }
  };
});
var BB = "agent.v1.",
  Hc,
  Fc,
  Kc,
  Yc,
  jc,
  Xe;
var Xx = p(() => {
  E();
  B();
  Hc = class Hc extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return BB;
    }
  };
  Fc = class Fc extends Hc {
    constructor(t) {
      super();
      ((this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fc, t, r);
    }
    static $() {
      return ["GetMcpToolsArgs|1 server 9?|2 tool_name 9?|3 pattern 9?|4 tool_call_id 9"];
    }
  };
  Kc = class Kc extends Hc {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Kc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Kc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Kc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Kc, t, r);
    }
    static $() {
      return ["GetMcpToolsAgentResult|1 success #0 result|2 error #1 result", Yc, jc];
    }
  };
  Yc = class Yc extends Hc {
    constructor(t) {
      super();
      ((this.content = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Yc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Yc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Yc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Yc, t, r);
    }
    static $() {
      return ["GetMcpToolsSuccess|1 content 9|2 output_file_path 9?"];
    }
  };
  jc = class jc extends Hc {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new jc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new jc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new jc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(jc, t, r);
    }
    static $() {
      return ["GetMcpToolsError|1 error 9"];
    }
  };
  Xe = class Xe extends Hc {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Xe().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xe().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xe().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xe, t, r);
    }
    static $() {
      return ["GetMcpToolsToolCall|1 args #0|2 result #1", Fc, Kc];
    }
  };
});
var qB = "agent.v1.",
  Zc,
  Wc,
  Xc,
  zc,
  Vc,
  ze;
var zx = p(() => {
  E();
  B();
  Zc = class Zc extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return qB;
    }
  };
  Wc = class Wc extends Zc {
    constructor(t) {
      super();
      ((this.title = ""),
        (this.file = ""),
        (this.startLine = 0),
        (this.endLine = 0),
        (this.description = ""),
        (this.severity = ""),
        (this.category = ""),
        (this.rationale = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Wc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wc, t, r);
    }
    static $() {
      return [
        "ReportBugArgs|1 title 9|2 file 9|3 start_line 5|4 end_line 5|5 description 9|6 severity 9|7 category 9|8 rationale 9",
      ];
    }
  };
  Xc = class Xc extends Zc {
    constructor(t) {
      super();
      ((this.output = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xc, t, r);
    }
    static $() {
      return ["ReportBugSuccess|1 output 9"];
    }
  };
  zc = class zc extends Zc {
    constructor(t) {
      super();
      ((this.errorMessage = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zc, t, r);
    }
    static $() {
      return ["ReportBugError|1 error_message 9"];
    }
  };
  Vc = class Vc extends Zc {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Vc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vc, t, r);
    }
    static $() {
      return ["ReportBugResult|1 success #0 result|2 error #1 result", Xc, zc];
    }
  };
  ze = class ze extends Zc {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ze().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ze().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ze().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ze, t, r);
    }
    static $() {
      return ["ReportBugToolCall|1 args #0|2 result #1", Wc, Vc];
    }
  };
});
var bB = "agent.v1.",
  rl,
  Gc,
  Qc,
  Mc,
  tl,
  Ve;
var Vx = p(() => {
  E();
  B();
  rl = class rl extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return bB;
    }
  };
  Gc = class Gc extends rl {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Gc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Gc, t, r);
    }
    static $() {
      return ["CommunicateUpdateArgs|1 current_step 9?|3 final_summary 9?|4 completed_subtitle 9?"];
    }
  };
  Qc = class Qc extends rl {
    constructor(t) {
      super();
      ((this.currentStep = ""), (this.messageIndex = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qc, t, r);
    }
    static $() {
      return ["CommunicateUpdateSuccess|1 current_step 9|3 message_index 13"];
    }
  };
  Mc = class Mc extends rl {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Mc().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Mc().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Mc().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Mc, t, r);
    }
    static $() {
      return ["CommunicateUpdateError|1 error 9"];
    }
  };
  tl = class tl extends rl {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new tl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new tl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new tl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(tl, t, r);
    }
    static $() {
      return ["CommunicateUpdateResult|1 success #0 result|2 error #1 result", Qc, Mc];
    }
  };
  Ve = class Ve extends rl {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ve().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ve().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ve().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ve, t, r);
    }
    static $() {
      return ["CommunicateUpdateToolCall|1 args #0|2 result #1", Gc, tl];
    }
  };
});
var IB = "agent.v1.",
  ol,
  nl,
  el,
  sl,
  il,
  Ze;
var Zx = p(() => {
  E();
  B();
  ol = class ol extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return IB;
    }
  };
  nl = class nl extends ol {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new nl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new nl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new nl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(nl, t, r);
    }
    static $() {
      return ["SendFinalSummaryArgs|1 final_summary 9?"];
    }
  };
  el = class el extends ol {
    constructor(t) {
      super();
      ((this.finalSummary = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new el().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new el().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new el().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(el, t, r);
    }
    static $() {
      return ["SendFinalSummarySuccess|1 final_summary 9"];
    }
  };
  sl = class sl extends ol {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new sl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new sl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new sl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(sl, t, r);
    }
    static $() {
      return ["SendFinalSummaryError|1 error 9"];
    }
  };
  il = class il extends ol {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new il().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new il().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new il().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(il, t, r);
    }
    static $() {
      return ["SendFinalSummaryResult|1 success #0 result|2 error #1 result", el, sl];
    }
  };
  Ze = class Ze extends ol {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ze().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ze().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ze().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ze, t, r);
    }
    static $() {
      return ["SendFinalSummaryToolCall|1 args #0|2 result #1", nl, il];
    }
  };
});
var Qx = "agent.v1.",
  tn,
  Gx,
  al,
  ul,
  Ge,
  cl,
  ll,
  Mr,
  Qe;
var Mx = p(() => {
  E();
  B();
  tn = class tn extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return Qx;
    }
  };
  Gx = w(
    n,
    Qx,
    "ReplaceEnvMode",
    [
      [0, "UNSPECIFIED"],
      [1, "CUSTOM"],
      [2, "CLEAN_SLATE"],
      [3, "DEFAULT"],
    ],
    1,
  );
  al = class al extends tn {
    constructor(t) {
      super();
      ((this.repoUrl = ""), (this.ref = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new al().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new al().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new al().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(al, t, r);
    }
    static $() {
      return ["RepoCheckoutRefOverride|1 repo_url 9|2 ref 9"];
    }
  };
  ul = class ul extends tn {
    constructor(t) {
      super();
      ((this.installScript = ""), (this.dockerfileContents = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ul().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ul().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ul().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ul, t, r);
    }
    static $() {
      return ["ReplaceEnvConfig|1 install_script 9|2 dockerfile_contents 9"];
    }
  };
  Ge = class Ge extends tn {
    constructor(t) {
      super();
      ((this.mode = Gx.UNSPECIFIED), (this.checkoutRefOverrides = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ge().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ge().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ge().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ge, t, r);
    }
    static $() {
      return ["ReplaceEnvArgs|1 config #0|2 mode #1|3 checkout_ref_overrides #2*", ul, Gx, al];
    }
  };
  cl = class cl extends tn {
    constructor(t) {
      super();
      ((this.setupLogs = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new cl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new cl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new cl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(cl, t, r);
    }
    static $() {
      return ["ReplaceEnvSuccess|1 setup_logs 9"];
    }
  };
  ll = class ll extends tn {
    constructor(t) {
      super();
      ((this.errorMessage = ""), (this.setupLogs = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ll().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ll().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ll().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ll, t, r);
    }
    static $() {
      return ["ReplaceEnvFailure|1 error_message 9|2 setup_logs 9"];
    }
  };
  Mr = class Mr extends tn {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Mr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Mr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Mr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Mr, t, r);
    }
    static $() {
      return ["ReplaceEnvResult|1 success #0 result|2 failure #1 result", cl, ll];
    }
  };
  Qe = class Qe extends tn {
    constructor(t) {
      super();
      ((this.associatedPodKey = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qe().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qe().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qe().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qe, t, r);
    }
    static $() {
      return ["ReplaceEnvToolCall|1 args #0|2 result #1|3 associated_pod_key 9", Ge, Mr];
    }
  };
});
var PB = "agent.v1.",
  hl,
  ml,
  fl,
  dl,
  pl,
  Me;
var tS = p(() => {
  E();
  B();
  hl = class hl extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return PB;
    }
  };
  ml = class ml extends hl {
    constructor(t) {
      super();
      ((this.toolCallId = ""),
        (this.prUrl = ""),
        (this.addLabels = []),
        (this.removeLabels = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ml().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ml().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ml().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ml, t, r);
    }
    static $() {
      return ["EditPrLabelsArgs|1 tool_call_id 9|2 pr_url 9|4 add_labels 9*|5 remove_labels 9*"];
    }
  };
  fl = class fl extends hl {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fl, t, r);
    }
    static $() {
      return ["EditPrLabelsResult|1 success #0 result|2 error #1 result", dl, pl];
    }
  };
  dl = class dl extends hl {
    constructor(t) {
      super();
      ((this.prUrl = ""), (this.prNumber = 0), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new dl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new dl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new dl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(dl, t, r);
    }
    static $() {
      return ["EditPrLabelsSuccess|1 pr_url 9|2 pr_number 5|3 message 9"];
    }
  };
  pl = class pl extends hl {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pl, t, r);
    }
    static $() {
      return ["EditPrLabelsError|1 error 9"];
    }
  };
  Me = class Me extends hl {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Me().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Me().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Me().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Me, t, r);
    }
    static $() {
      return ["EditPrLabelsToolCall|1 args #0|2 result #1", ml, fl];
    }
  };
});
var NB = "agent.v1.",
  rn,
  gl,
  wl,
  yl,
  Jl,
  xl,
  Sl,
  ts;
var rS = p(() => {
  E();
  B();
  rn = class rn extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return NB;
    }
  };
  gl = class gl extends rn {
    constructor(t) {
      super();
      ((this.checkName = ""), (this.tldr = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new gl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(gl, t, r);
    }
    static $() {
      return [
        "RecordCiInvestigationFinding|1 check_name 9|2 details_url 9?|3 tldr 9|4 root_cause 9?|5 failing_signal 9?|6 suggested_next_step 9?|7 diff_relation 9?|8 diff_relation_evidence 9?|9 flake_assessment 9?|10 flake_evidence 9?|11 rerun_available 8?|12 rerun_evidence 9?|13 recommended_action 9?|14 recommended_action_evidence 9?|15 confidence 9?",
      ];
    }
  };
  wl = class wl extends rn {
    constructor(t) {
      super();
      ((this.summary = ""), (this.themes = []), (this.checkKeys = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new wl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wl, t, r);
    }
    static $() {
      return [
        "RecordCiInvestigationOverall|1 summary 9|2 themes 9*|3 recommended_action 9?|4 recommended_action_evidence 9?|5 check_keys 9*",
      ];
    }
  };
  yl = class yl extends rn {
    constructor(t) {
      super();
      ((this.findings = []), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new yl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new yl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new yl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(yl, t, r);
    }
    static $() {
      return ["RecordCiInvestigationFindingsArgs|1 findings #0*|2 overall #1?|3 tool_call_id 9", gl, wl];
    }
  };
  Jl = class Jl extends rn {
    constructor(t) {
      super();
      ((this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Jl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Jl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Jl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Jl, t, r);
    }
    static $() {
      return ["RecordCiInvestigationFindingsSuccess|1 message 9"];
    }
  };
  xl = class xl extends rn {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xl, t, r);
    }
    static $() {
      return ["RecordCiInvestigationFindingsError|1 error 9"];
    }
  };
  Sl = class Sl extends rn {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Sl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Sl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Sl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Sl, t, r);
    }
    static $() {
      return ["RecordCiInvestigationFindingsResult|1 success #0 result|2 error #1 result", Jl, xl];
    }
  };
  ts = class ts extends rn {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ts().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ts().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ts().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ts, t, r);
    }
    static $() {
      return ["RecordCiInvestigationFindingsToolCall|1 args #0|2 result #1", yl, Sl];
    }
  };
});
var eS = "agent.v1.",
  X,
  nS,
  _l,
  El,
  rs,
  Bl,
  ql,
  bl,
  Il,
  Pl,
  Nl,
  ns,
  Tl,
  vl,
  Al,
  es;
var sS = p(() => {
  E();
  B();
  X = class X extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return eS;
    }
  };
  nS = w(
    n,
    eS,
    "SendMessageReplyState",
    [
      [0, "UNSPECIFIED"],
      [1, "ANSWERED"],
      [2, "SKIPPED"],
    ],
    1,
  );
  _l = class _l extends X {
    constructor(t) {
      super();
      ((this.content = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _l().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _l().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _l().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_l, t, r);
    }
    static $() {
      return ["SendMessageText|1 content 9"];
    }
  };
  El = class El extends X {
    constructor(t) {
      super();
      ((this.url = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new El().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new El().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new El().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(El, t, r);
    }
    static $() {
      return ["SendMessageAttachment|1 url 9|2 alt 9?"];
    }
  };
  rs = class rs extends X {
    constructor(t) {
      super();
      ((this.message = { case: void 0 }), (this.questions = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new rs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new rs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new rs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(rs, t, r);
    }
    static $() {
      return [
        "SendMessageArgs|1 text #0 message|2 attachment #1 message|3 reply_to 9?|4 replace_previous_message 8?|6 questions #2*|8 edits_message_id 9?",
        _l,
        El,
        ql,
      ];
    }
  };
  Bl = class Bl extends X {
    constructor(t) {
      super();
      ((this.timestamp = S.zero), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bl, t, r);
    }
    static $() {
      return ["SendMessageEditedMessage|1 args #0|2 timestamp 4", rs];
    }
  };
  ql = class ql extends X {
    constructor(t) {
      super();
      ((this.id = ""), (this.prompt = ""), (this.kind = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ql().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ql().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ql().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ql, t, r);
    }
    static $() {
      return ["SendMessageQuestion|1 id 9|2 prompt 9|3 choice #0 kind|4 task_key 9?", bl];
    }
  };
  bl = class bl extends X {
    constructor(t) {
      super();
      ((this.options = []), (this.multiple = !1), (this.allowCustom = !1), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new bl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bl, t, r);
    }
    static $() {
      return ["SendMessageChoiceQuestion|1 options #0*|2 multiple 8|3 allow_custom 8", Il];
    }
  };
  Il = class Il extends X {
    constructor(t) {
      super();
      ((this.id = ""), (this.label = ""), (this.recommended = !1), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Il().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Il().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Il().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Il, t, r);
    }
    static $() {
      return ["SendMessageQuestionOption|1 id 9|2 label 9|3 description 9?|4 recommended 8|5 image 9?"];
    }
  };
  Pl = class Pl extends X {
    constructor(t) {
      super();
      ((this.questionId = ""), (this.value = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Pl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pl, t, r);
    }
    static $() {
      return ["SendMessageAnswer|1 question_id 9|2 choice #0 value", Nl];
    }
  };
  Nl = class Nl extends X {
    constructor(t) {
      super();
      ((this.selectedOptionIds = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Nl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Nl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Nl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Nl, t, r);
    }
    static $() {
      return ["SendMessageChoiceAnswer|1 selected_option_ids 9*|2 other_text 9?"];
    }
  };
  ns = class ns extends X {
    constructor(t) {
      super();
      ((this.state = nS.UNSPECIFIED), (this.answers = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ns().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ns().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ns().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ns, t, r);
    }
    static $() {
      return ["SendMessageReply|1 state #0|2 answers #1*", nS, Pl];
    }
  };
  Tl = class Tl extends X {
    constructor(t) {
      super();
      ((this.timestamp = S.zero), (this.messageId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Tl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Tl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Tl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Tl, t, r);
    }
    static $() {
      return [
        "SendMessageSuccess|1 timestamp 4|2 message_id 9|3 thread_id 9?|5 edited_message #0?|6 reply_to_unknown 8?",
        Bl,
      ];
    }
  };
  vl = class vl extends X {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new vl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(vl, t, r);
    }
    static $() {
      return ["SendMessageError|1 error 9"];
    }
  };
  Al = class Al extends X {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Al().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Al().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Al().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Al, t, r);
    }
    static $() {
      return ["SendMessageResult|1 success #0 result|2 error #1 result", Tl, vl];
    }
  };
  es = class es extends X {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new es().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new es().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new es().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(es, t, r);
    }
    static $() {
      return ["SendMessageToolCall|1 args #0|2 result #1", rs, Al];
    }
  };
});
var TB = "agent.v1.",
  Rl,
  kl,
  Ol,
  Ll,
  $l,
  ss;
var iS = p(() => {
  E();
  B();
  Rl = class Rl extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return TB;
    }
  };
  kl = class kl extends Rl {
    constructor(t) {
      super();
      ((this.bcIds = []),
        (this.sources = []),
        (this.statuses = []),
        (this.includeTeamWide = !1),
        (this.includeArchived = !1),
        (this.includeTranscript = !1),
        (this.activeSince = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new kl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new kl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new kl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(kl, t, r);
    }
    static $() {
      return [
        "FetchCloudAgentDataArgs|4 bc_ids 9*|6 sources 9*|7 statuses 9*|8 include_team_wide 8|9 include_archived 8|10 limit 5?|12 include_transcript 8|13 active_since 9",
      ];
    }
  };
  Ol = class Ol extends Rl {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ol().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ol().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ol().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ol, t, r);
    }
    static $() {
      return ["FetchCloudAgentDataResult|1 success #0 result|2 error #1 result", Ll, $l];
    }
  };
  Ll = class Ll extends Rl {
    constructor(t) {
      super();
      ((this.summary = ""),
        (this.agentCount = 0),
        (this.writtenPaths = []),
        (this.unavailableBcIds = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ll().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ll().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ll().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ll, t, r);
    }
    static $() {
      return [
        "FetchCloudAgentDataSuccess|1 summary 9|2 agent_count 5|3 written_paths 9*|4 unavailable_bc_ids 9*",
      ];
    }
  };
  $l = class $l extends Rl {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $l().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $l().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $l().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($l, t, r);
    }
    static $() {
      return ["FetchCloudAgentDataError|1 error 9"];
    }
  };
  ss = class ss extends Rl {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ss().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ss().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ss().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ss, t, r);
    }
    static $() {
      return ["FetchCloudAgentDataToolCall|1 args #0|2 result #1", kl, Ol];
    }
  };
});
var vB = "agent.v1.",
  Kl,
  Dl,
  Cl,
  Ul,
  Fl,
  is;
var oS = p(() => {
  E();
  B();
  Kl = class Kl extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return vB;
    }
  };
  Dl = class Dl extends Kl {
    constructor(t) {
      super();
      ((this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Dl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Dl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Dl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Dl, t, r);
    }
    static $() {
      return ["SendToUserArgs|1 message 9"];
    }
  };
  Cl = class Cl extends Kl {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Cl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Cl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Cl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Cl, t, r);
    }
    static $() {
      return ["SendToUserSuccess"];
    }
  };
  Ul = class Ul extends Kl {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ul().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ul().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ul().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ul, t, r);
    }
    static $() {
      return ["SendToUserError|1 error 9"];
    }
  };
  Fl = class Fl extends Kl {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fl, t, r);
    }
    static $() {
      return ["SendToUserResult|1 success #0 result|2 error #1 result", Cl, Ul];
    }
  };
  is = class is extends Kl {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new is().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new is().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new is().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(is, t, r);
    }
    static $() {
      return ["SendToUserToolCall|1 args #0|2 result #1", Dl, Fl];
    }
  };
});
var AB = "agent.v1.",
  F,
  os,
  Yl,
  jl,
  Hl,
  Wl,
  Xl,
  zl,
  Vl,
  Zl,
  Gl,
  as,
  us,
  Ql,
  Ml,
  tm;
var aS = p(() => {
  E();
  B();
  F = class F extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return AB;
    }
  };
  os = class os extends F {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.target = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new os().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new os().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new os().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(os, t, r);
    }
    static $() {
      return [
        "ConnectScmArgs|1 tool_call_id 9|2 github #0 target|3 gitlab #1 target|4 bitbucket #2 target|5 azure_devops #3 target|6 reconnect 8?|7 repo_url 9?|8 instance_host 9?",
        Wl,
        Yl,
        jl,
        Hl,
      ];
    }
  };
  Yl = class Yl extends F {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Yl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Yl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Yl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Yl, t, r);
    }
    static $() {
      return ["ConnectScmGitlab|1 instance_id 9?"];
    }
  };
  jl = class jl extends F {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new jl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new jl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new jl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(jl, t, r);
    }
    static $() {
      return ["ConnectScmBitbucket|1 instance_id 9?"];
    }
  };
  Hl = class Hl extends F {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Hl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Hl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Hl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Hl, t, r);
    }
    static $() {
      return ["ConnectScmAzureDevops"];
    }
  };
  Wl = class Wl extends F {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Wl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wl, t, r);
    }
    static $() {
      return ["ConnectScmGithub|1 repository #0|2 ghe_application 9?", Xl];
    }
  };
  Xl = class Xl extends F {
    constructor(t) {
      super();
      ((this.owner = ""), (this.repo = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xl, t, r);
    }
    static $() {
      return ["ConnectScmGithubRepository|1 owner 9|2 repo 9"];
    }
  };
  zl = class zl extends F {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zl, t, r);
    }
    static $() {
      return [
        "ConnectScmResult|1 success #0 result|2 error #1 result|3 rejected #2 result|4 scm_target 9?",
        Vl,
        Zl,
        Gl,
      ];
    }
  };
  Vl = class Vl extends F {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Vl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vl, t, r);
    }
    static $() {
      return ["ConnectScmSuccess"];
    }
  };
  Zl = class Zl extends F {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Zl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zl, t, r);
    }
    static $() {
      return ["ConnectScmError|1 error 9"];
    }
  };
  Gl = class Gl extends F {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Gl().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gl().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gl().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Gl, t, r);
    }
    static $() {
      return ["ConnectScmRejected|1 reason 9"];
    }
  };
  as = class as extends F {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new as().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new as().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new as().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(as, t, r);
    }
    static $() {
      return ["ConnectScmToolCall|1 args #0|2 result #1", os, zl];
    }
  };
  us = class us extends F {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new us().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new us().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new us().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(us, t, r);
    }
    static $() {
      return [
        "ConnectScmRequestResponse|1 approved #0 result|2 rejected #1 result|3 failed #2 result",
        Ql,
        Ml,
        tm,
      ];
    }
  };
  Ql = class Ql extends F {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ql().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ql().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ql().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ql, t, r);
    }
    static $() {
      return ["ConnectScmRequestResponse.Approved|1 scm_target 9?"];
    }
  };
  Ml = class Ml extends F {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ml().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ml().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ml().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ml, t, r);
    }
    static $() {
      return ["ConnectScmRequestResponse.Rejected|1 reason 9|2 recorded_args #0?", os];
    }
  };
  tm = class tm extends F {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new tm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new tm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new tm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(tm, t, r);
    }
    static $() {
      return ["ConnectScmRequestResponse.Failed|1 error 9"];
    }
  };
});
var cS = "agent.v1.",
  sm,
  uS,
  cs,
  ls,
  rm,
  nm,
  em;
var lS = p(() => {
  E();
  B();
  sm = class sm extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return cS;
    }
  };
  uS = w(
    n,
    cS,
    "ConversationSearchSource",
    [
      [0, "UNSPECIFIED"],
      [1, "LOCAL"],
      [2, "CLOUD_CACHE"],
    ],
    1,
  );
  cs = class cs extends sm {
    constructor(t) {
      super();
      ((this.query = ""), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new cs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new cs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new cs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(cs, t, r);
    }
    static $() {
      return ["ConversationSearchArgs|1 query 9|2 tool_call_id 9|3 limit 5?"];
    }
  };
  ls = class ls extends sm {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ls().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ls().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ls().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ls, t, r);
    }
    static $() {
      return ["ConversationSearchResult|1 success #0 result|2 error #1 result", rm, em];
    }
  };
  rm = class rm extends sm {
    constructor(t) {
      super();
      ((this.hits = []),
        (this.truncated = !1),
        (this.partial = !1),
        (this.rebuilding = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new rm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new rm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new rm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(rm, t, r);
    }
    static $() {
      return ["ConversationSearchSuccess|1 hits #0*|2 truncated 8|3 partial 8|4 rebuilding 8", nm];
    }
  };
  nm = class nm extends sm {
    constructor(t) {
      super();
      ((this.conversationId = ""),
        (this.title = ""),
        (this.source = uS.UNSPECIFIED),
        (this.updatedAtMs = S.zero),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new nm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new nm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new nm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(nm, t, r);
    }
    static $() {
      return [
        "ConversationSearchHit|1 conversation_id 9|2 title 9|3 source #0|4 updated_at_ms 3|5 snippet 9?",
        uS,
      ];
    }
  };
  em = class em extends sm {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new em().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new em().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new em().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(em, t, r);
    }
    static $() {
      return ["ConversationSearchError|1 error 9"];
    }
  };
});
var kB = "agent.v1.",
  mS,
  ms;
var fS = p(() => {
  E();
  lS();
  B();
  mS = class mS extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return kB;
    }
  };
  ms = class ms extends mS {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ms().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ms().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ms().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ms, t, r);
    }
    static $() {
      return ["SearchConversationsToolCall|1 args #0|2 result #1", cs, ls];
    }
  };
});
var dS = "agent.v1.",
  Kt,
  hs,
  im,
  om,
  fs,
  am,
  ds,
  um,
  cm,
  lm,
  ps;
var pS = p(() => {
  E();
  B();
  Kt = class Kt extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return dS;
    }
  };
  hs = w(
    n,
    dS,
    "GoalStatus",
    [
      [0, "UNSPECIFIED"],
      [1, "ACTIVE"],
      [2, "PAUSED"],
      [3, "COMPLETE"],
      [4, "CLEARED"],
    ],
    1,
  );
  im = class im extends Kt {
    constructor(t) {
      super();
      ((this.objective = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new im().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new im().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new im().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(im, t, r);
    }
    static $() {
      return ["CreateGoalArgs|1 objective 9"];
    }
  };
  om = class om extends Kt {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new om().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new om().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new om().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(om, t, r);
    }
    static $() {
      return ["CreateGoalSuccess"];
    }
  };
  fs = class fs extends Kt {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fs, t, r);
    }
    static $() {
      return ["GoalError|1 error 9"];
    }
  };
  am = class am extends Kt {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new am().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new am().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new am().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(am, t, r);
    }
    static $() {
      return ["CreateGoalResult|1 success #0 result|2 error #1 result", om, fs];
    }
  };
  ds = class ds extends Kt {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ds().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ds().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ds().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ds, t, r);
    }
    static $() {
      return ["CreateGoalToolCall|1 args #0|2 result #1", im, am];
    }
  };
  um = class um extends Kt {
    constructor(t) {
      super();
      ((this.status = hs.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new um().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new um().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new um().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(um, t, r);
    }
    static $() {
      return ["UpdateGoalArgs|1 status #0", hs];
    }
  };
  cm = class cm extends Kt {
    constructor(t) {
      super();
      ((this.status = hs.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new cm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new cm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new cm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(cm, t, r);
    }
    static $() {
      return ["UpdateGoalSuccess|1 status #0", hs];
    }
  };
  lm = class lm extends Kt {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new lm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new lm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new lm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(lm, t, r);
    }
    static $() {
      return ["UpdateGoalResult|1 success #0 result|2 error #1 result", cm, fs];
    }
  };
  ps = class ps extends Kt {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ps().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ps().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ps().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ps, t, r);
    }
    static $() {
      return ["UpdateGoalToolCall|1 args #0|2 result #1", um, lm];
    }
  };
});
var zw = "agent.v1.",
  J,
  gS,
  mm,
  fm,
  dm,
  pm,
  hm,
  gm,
  gs,
  wm,
  ym,
  Jm,
  hS,
  xm,
  Sm,
  ws,
  _m,
  Em,
  Bm,
  qm,
  ys,
  bm,
  Im,
  Pm,
  Nm,
  Js,
  Tm,
  vm,
  Am,
  km,
  xs,
  Om,
  Lm,
  $m,
  Rm,
  Ss,
  Dm,
  Cm,
  Um,
  Fm,
  _s,
  Es,
  Km,
  Ym,
  jm,
  Hm,
  Wm,
  Bs,
  Xm,
  zm,
  Vm,
  Zm,
  qs,
  bs,
  Is,
  Ps,
  Gm,
  Qm,
  Mm,
  Ns,
  Ts,
  tf,
  rf,
  nf,
  ef,
  sf,
  vs,
  As,
  of,
  ks,
  af,
  uf,
  cf,
  Os,
  lf,
  mf,
  ff,
  df,
  pf,
  hf,
  gf,
  wf,
  yf,
  Ls,
  Jf,
  xf,
  Sf,
  _f,
  $s,
  Ef,
  Bf,
  qf,
  bf,
  If,
  Rs,
  Pf,
  Nf,
  Tf,
  vf,
  Af,
  Ds;
var wS = p(() => {
  E();
  B();
  J = class J extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return zw;
    }
  };
  gS = w(
    n,
    zw,
    "CreateAgentPlacementApprovalState",
    [
      [0, "UNSPECIFIED"],
      [1, "REQUIRED"],
      [2, "DENIED"],
    ],
    1,
  );
  mm = class mm extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.agentIds = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new mm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(mm, t, r);
    }
    static $() {
      return ["GetAgentStatusArgs|1 tool_call_id 9|2 agent_ids 9*"];
    }
  };
  fm = class fm extends J {
    constructor(t) {
      super();
      ((this.bcId = ""),
        (this.name = ""),
        (this.lifecycle = ""),
        (this.turnInFlight = !1),
        (this.lastTerminalTurnStatus = ""),
        (this.prUrl = ""),
        (this.lastActivityAtMs = S.zero),
        (this.prs = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fm, t, r);
    }
    static $() {
      return [
        "GetAgentStatusWorker|1 bc_id 9|2 name 9|3 lifecycle 9|4 turn_in_flight 8|5 last_terminal_turn_status 9|6 pr_url 9|7 last_activity_at_ms 4|8 prs #0*",
        dm,
      ];
    }
  };
  dm = class dm extends J {
    constructor(t) {
      super();
      ((this.url = ""), (this.state = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new dm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new dm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new dm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(dm, t, r);
    }
    static $() {
      return ["GetAgentStatusPr|1 url 9|2 state 9"];
    }
  };
  pm = class pm extends J {
    constructor(t) {
      super();
      ((this.workers = []), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pm, t, r);
    }
    static $() {
      return ["GetAgentStatusSuccess|1 workers #0*|2 message 9", fm];
    }
  };
  hm = class hm extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new hm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new hm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new hm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(hm, t, r);
    }
    static $() {
      return ["GetAgentStatusError|1 error 9"];
    }
  };
  gm = class gm extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new gm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(gm, t, r);
    }
    static $() {
      return ["GetAgentStatusResult|1 success #0 result|2 error #1 result", pm, hm];
    }
  };
  gs = class gs extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new gs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(gs, t, r);
    }
    static $() {
      return ["GetAgentStatusToolCall|1 args #0|2 result #1", mm, gm];
    }
  };
  wm = class wm extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""),
        (this.agentId = ""),
        (this.message = ""),
        (this.delivery = ""),
        (this.title = ""),
        (this.trackedTaskKeys = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new wm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wm, t, r);
    }
    static $() {
      return [
        "SendToAgentArgs|1 tool_call_id 9|2 agent_id 9|3 message 9|4 delivery 9|5 title 9|6 model 9?|7 tracked_task_keys 9*",
      ];
    }
  };
  ym = class ym extends J {
    constructor(t) {
      super();
      ((this.workerBcId = ""),
        (this.deliveredAs = ""),
        (this.message = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ym().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ym().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ym().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ym, t, r);
    }
    static $() {
      return ["SendToAgentSuccess|1 worker_bc_id 9|2 delivered_as 9|3 message 9|4 recipient #0?", Jm];
    }
  };
  Jm = class Jm extends J {
    constructor(t) {
      super();
      ((this.kind = hS.UNSPECIFIED),
        (this.id = ""),
        (this.displayName = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Jm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Jm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Jm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Jm, t, r);
    }
    static $() {
      return ["SendToAgentRecipient|1 kind #0|2 id 9|3 display_name 9", hS];
    }
  };
  hS = w(
    n,
    zw,
    "SendToAgentRecipient.Kind",
    [
      [0, "UNSPECIFIED"],
      [1, "MAIN_BOT"],
      [2, "PROJECT_SESSION"],
    ],
    1,
  );
  xm = class xm extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xm, t, r);
    }
    static $() {
      return ["SendToAgentError|1 error 9"];
    }
  };
  Sm = class Sm extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Sm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Sm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Sm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Sm, t, r);
    }
    static $() {
      return ["SendToAgentResult|1 success #0 result|2 error #1 result", ym, xm];
    }
  };
  ws = class ws extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ws().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ws().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ws().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ws, t, r);
    }
    static $() {
      return ["SendToAgentToolCall|1 args #0|2 result #1", wm, Sm];
    }
  };
  _m = class _m extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""),
        (this.agentId = ""),
        (this.mode = ""),
        (this.maxTurns = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _m().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _m().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _m().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_m, t, r);
    }
    static $() {
      return ["ReadAgentTranscriptArgs|1 tool_call_id 9|2 agent_id 9|3 mode 9|4 max_turns 13"];
    }
  };
  Em = class Em extends J {
    constructor(t) {
      super();
      ((this.transcript = ""), (this.truncated = !1), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Em().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Em().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Em().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Em, t, r);
    }
    static $() {
      return ["ReadAgentTranscriptSuccess|1 transcript 9|2 truncated 8"];
    }
  };
  Bm = class Bm extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bm, t, r);
    }
    static $() {
      return ["ReadAgentTranscriptError|1 error 9"];
    }
  };
  qm = class qm extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qm, t, r);
    }
    static $() {
      return ["ReadAgentTranscriptResult|1 success #0 result|2 error #1 result", Em, Bm];
    }
  };
  ys = class ys extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ys().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ys().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ys().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ys, t, r);
    }
    static $() {
      return ["ReadAgentTranscriptToolCall|1 args #0|2 result #1", _m, qm];
    }
  };
  bm = class bm extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""),
        (this.prompt = ""),
        (this.labels = {}),
        (this.trackedTaskKeys = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new bm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bm, t, r);
    }
    static $() {
      return [
        "CreateAgentArgs|1 tool_call_id 9|2 prompt 9|3 name 9?|4 model 9?|5 base_branch 9?|6 machine_type 9?|7 worker_id 9?|8 pool 9?|9 labels 9,9|10 environment_build_id 9?|11 environment_id 9?|12 repo_url 9?|13 tracked_task_keys 9*|14 fork_from 9?|15 fork_turns 13?|16 new_tracked_task #0?",
        As,
      ];
    }
  };
  Im = class Im extends J {
    constructor(t) {
      super();
      ((this.agentId = ""), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Im().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Im().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Im().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Im, t, r);
    }
    static $() {
      return ["CreateAgentSuccess|1 agent_id 9|2 message 9|3 tracked_task_created #0?", ks];
    }
  };
  Pm = class Pm extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Pm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pm, t, r);
    }
    static $() {
      return ["CreateAgentError|1 error 9|2 placement_approval_state #0?", gS];
    }
  };
  Nm = class Nm extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Nm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Nm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Nm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Nm, t, r);
    }
    static $() {
      return ["CreateAgentResult|1 success #0 result|2 error #1 result", Im, Pm];
    }
  };
  Js = class Js extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Js().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Js().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Js().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Js, t, r);
    }
    static $() {
      return ["CreateAgentToolCall|1 args #0|2 result #1", bm, Nm];
    }
  };
  Tm = class Tm extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.prompt = ""), (this.labels = {}), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Tm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Tm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Tm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Tm, t, r);
    }
    static $() {
      return [
        "CreateProjectArgs|1 tool_call_id 9|2 prompt 9|3 name 9?|4 model 9?|5 base_branch 9?|6 machine_type 9?|7 worker_id 9?|8 pool 9?|9 labels 9,9|10 environment_build_id 9?|11 environment_id 9?|12 repo_url 9?",
      ];
    }
  };
  vm = class vm extends J {
    constructor(t) {
      super();
      ((this.agentId = ""), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new vm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(vm, t, r);
    }
    static $() {
      return ["CreateProjectSuccess|1 agent_id 9|2 message 9"];
    }
  };
  Am = class Am extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Am().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Am().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Am().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Am, t, r);
    }
    static $() {
      return ["CreateProjectError|1 error 9|2 placement_approval_state #0?", gS];
    }
  };
  km = class km extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new km().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new km().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new km().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(km, t, r);
    }
    static $() {
      return ["CreateProjectResult|1 success #0 result|2 error #1 result", vm, Am];
    }
  };
  xs = class xs extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new xs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xs, t, r);
    }
    static $() {
      return ["CreateProjectToolCall|1 args #0|2 result #1", Tm, km];
    }
  };
  Om = class Om extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.agentId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Om().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Om().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Om().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Om, t, r);
    }
    static $() {
      return ["StartProjectUpdatesArgs|1 tool_call_id 9|2 agent_id 9"];
    }
  };
  Lm = class Lm extends J {
    constructor(t) {
      super();
      ((this.agentId = ""),
        (this.untilMs = S.zero),
        (this.wasOn = !1),
        (this.message = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Lm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Lm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Lm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Lm, t, r);
    }
    static $() {
      return ["StartProjectUpdatesSuccess|1 agent_id 9|2 until_ms 3|3 was_on 8|4 message 9"];
    }
  };
  $m = class $m extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $m().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $m().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $m().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($m, t, r);
    }
    static $() {
      return ["StartProjectUpdatesError|1 error 9"];
    }
  };
  Rm = class Rm extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Rm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Rm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Rm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Rm, t, r);
    }
    static $() {
      return ["StartProjectUpdatesResult|1 success #0 result|2 error #1 result", Lm, $m];
    }
  };
  Ss = class Ss extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ss().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ss().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ss().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ss, t, r);
    }
    static $() {
      return ["StartProjectUpdatesToolCall|1 args #0|2 result #1", Om, Rm];
    }
  };
  Dm = class Dm extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.agentId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Dm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Dm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Dm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Dm, t, r);
    }
    static $() {
      return ["StopProjectUpdatesArgs|1 tool_call_id 9|2 agent_id 9"];
    }
  };
  Cm = class Cm extends J {
    constructor(t) {
      super();
      ((this.agentId = ""), (this.wasOn = !1), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Cm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Cm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Cm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Cm, t, r);
    }
    static $() {
      return ["StopProjectUpdatesSuccess|1 agent_id 9|2 was_on 8|3 message 9"];
    }
  };
  Um = class Um extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Um().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Um().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Um().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Um, t, r);
    }
    static $() {
      return ["StopProjectUpdatesError|1 error 9"];
    }
  };
  Fm = class Fm extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fm, t, r);
    }
    static $() {
      return ["StopProjectUpdatesResult|1 success #0 result|2 error #1 result", Cm, Um];
    }
  };
  _s = class _s extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new _s().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _s().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _s().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_s, t, r);
    }
    static $() {
      return ["StopProjectUpdatesToolCall|1 args #0|2 result #1", Dm, Fm];
    }
  };
  Es = class Es extends J {
    constructor(t) {
      super();
      ((this.kind = ""), (this.id = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Es().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Es().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Es().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Es, t, r);
    }
    static $() {
      return ["ManageAccessTarget|1 kind 9|2 id 9"];
    }
  };
  Km = class Km extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.action = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Km().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Km().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Km().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Km, t, r);
    }
    static $() {
      return ["ManageAccessArgs|1 tool_call_id 9|2 action 9|3 target #0?", Es];
    }
  };
  Ym = class Ym extends J {
    constructor(t) {
      super();
      ((this.name = ""),
        (this.grantedBy = ""),
        (this.grantedAtMs = S.zero),
        (this.scope = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ym().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ym().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ym().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ym, t, r);
    }
    static $() {
      return ["ManageAccessGrant|1 target #0|2 name 9|3 granted_by 9|4 granted_at_ms 4|5 scope 9", Es];
    }
  };
  jm = class jm extends J {
    constructor(t) {
      super();
      ((this.decision = ""), (this.grants = []), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new jm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new jm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new jm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(jm, t, r);
    }
    static $() {
      return ["ManageAccessSuccess|1 decision 9|2 grants #0*|3 message 9", Ym];
    }
  };
  Hm = class Hm extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Hm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Hm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Hm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Hm, t, r);
    }
    static $() {
      return ["ManageAccessError|1 error 9"];
    }
  };
  Wm = class Wm extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Wm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wm, t, r);
    }
    static $() {
      return ["ManageAccessResult|1 success #0 result|2 error #1 result", jm, Hm];
    }
  };
  Bs = class Bs extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Bs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bs, t, r);
    }
    static $() {
      return ["ManageAccessToolCall|1 args #0|2 result #1", Km, Wm];
    }
  };
  Xm = class Xm extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.agentId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xm, t, r);
    }
    static $() {
      return ["StopAgentArgs|1 tool_call_id 9|2 agent_id 9"];
    }
  };
  zm = class zm extends J {
    constructor(t) {
      super();
      ((this.workerBcId = ""), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zm, t, r);
    }
    static $() {
      return ["StopAgentSuccess|1 worker_bc_id 9|2 message 9"];
    }
  };
  Vm = class Vm extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Vm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vm, t, r);
    }
    static $() {
      return ["StopAgentError|1 error 9"];
    }
  };
  Zm = class Zm extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Zm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zm, t, r);
    }
    static $() {
      return ["StopAgentResult|1 success #0 result|2 error #1 result", zm, Vm];
    }
  };
  qs = class qs extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new qs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qs, t, r);
    }
    static $() {
      return ["StopAgentToolCall|1 args #0|2 result #1", Xm, Zm];
    }
  };
  bs = class bs extends J {
    constructor(t) {
      super();
      ((this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new bs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bs, t, r);
    }
    static $() {
      return ["TrackedTaskDocumentInput|1 path 9|2 label 9?"];
    }
  };
  Is = class Is extends J {
    constructor(t) {
      super();
      ((this.url = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Is().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Is().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Is().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Is, t, r);
    }
    static $() {
      return ["TrackedTaskUrlInput|1 url 9|2 label 9?"];
    }
  };
  Ps = class Ps extends J {
    constructor(t) {
      super();
      ((this.target = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ps().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ps().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ps().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ps, t, r);
    }
    static $() {
      return [
        "TrackedTaskLinkInput|1 agent_id 9 target|2 pr_url 9 target|3 document #0 target|4 url #1 target",
        bs,
        Is,
      ];
    }
  };
  Gm = class Gm extends J {
    constructor(t) {
      super();
      ((this.url = ""),
        (this.openedByAgentId = ""),
        (this.countsForCompletion = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Gm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Gm, t, r);
    }
    static $() {
      return ["TrackedTaskPrLinkView|1 url 9|2 opened_by_agent_id 9|3 counts_for_completion 8"];
    }
  };
  Qm = class Qm extends J {
    constructor(t) {
      super();
      ((this.target = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qm, t, r);
    }
    static $() {
      return [
        "TrackedTaskLinkView|1 agent_id 9 target|2 pr #0 target|3 document #1 target|4 url #2 target",
        Gm,
        bs,
        Is,
      ];
    }
  };
  Mm = class Mm extends J {
    constructor(t) {
      super();
      ((this.key = ""),
        (this.title = ""),
        (this.statusId = ""),
        (this.statusLabel = ""),
        (this.owner = ""),
        (this.parentKey = ""),
        (this.links = []),
        (this.updatedAtMs = S.zero),
        (this.ownerSessionId = ""),
        (this.version = S.zero),
        (this.tag = ""),
        (this.internalNotes = ""),
        (this.tags = []),
        (this.externalNotes = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Mm().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Mm().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Mm().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Mm, t, r);
    }
    static $() {
      return [
        "TrackedTaskView|1 key 9|2 title 9|3 status_id 9|4 status_label 9|5 owner 9|6 parent_key 9|7 links #0*|8 updated_at_ms 4|9 owner_session_id 9|10 version 4|11 tag 9|12 internal_notes 9|13 tags 9*|14 external_notes 9",
        Qm,
      ];
    }
  };
  Ns = class Ns extends J {
    constructor(t) {
      super();
      ((this.id = ""),
        (this.label = ""),
        (this.category = ""),
        (this.taskCount = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ns().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ns().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ns().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ns, t, r);
    }
    static $() {
      return ["TrackedTaskStatusView|1 id 9|2 label 9|3 category 9|4 task_count 13|5 description 9?"];
    }
  };
  Ts = class Ts extends J {
    constructor(t) {
      super();
      ((this.id = ""),
        (this.label = ""),
        (this.color = ""),
        (this.taskCount = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ts().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ts().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ts().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ts, t, r);
    }
    static $() {
      return ["TrackedTaskTagView|1 id 9|2 label 9|3 color 9|4 task_count 13"];
    }
  };
  tf = class tf extends J {
    constructor(t) {
      super();
      ((this.name = ""), (this.sessionId = ""), (this.isYou = !1), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new tf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new tf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new tf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(tf, t, r);
    }
    static $() {
      return ["TrackedTaskMemberView|1 name 9|2 session_id 9|3 is_you 8"];
    }
  };
  rf = class rf extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""),
        (this.keys = []),
        (this.statusCategories = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new rf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new rf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new rf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(rf, t, r);
    }
    static $() {
      return [
        "ListTrackedTasksArgs|1 tool_call_id 9|2 keys 9*|3 status_categories 9*|4 owner 9?|5 linked_agent_id 9?|6 cursor 9?|7 include_description 8?",
      ];
    }
  };
  nf = class nf extends J {
    constructor(t) {
      super();
      ((this.tasks = []),
        (this.statuses = []),
        (this.members = []),
        (this.olderClosedCount = 0),
        (this.truncated = !1),
        (this.matchingCount = 0),
        (this.message = ""),
        (this.tags = []),
        (this.nextCursor = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new nf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new nf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new nf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(nf, t, r);
    }
    static $() {
      return [
        "ListTrackedTasksSuccess|1 tasks #0*|2 statuses #1*|3 members #2*|4 older_closed_count 13|5 truncated 8|6 matching_count 13|7 message 9|8 tags #3*|9 next_cursor 9",
        Mm,
        Ns,
        tf,
        Ts,
      ];
    }
  };
  ef = class ef extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ef().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ef().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ef().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ef, t, r);
    }
    static $() {
      return ["ListTrackedTasksError|1 error 9"];
    }
  };
  sf = class sf extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new sf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new sf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new sf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(sf, t, r);
    }
    static $() {
      return ["ListTrackedTasksResult|1 success #0 result|2 error #1 result", nf, ef];
    }
  };
  vs = class vs extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new vs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(vs, t, r);
    }
    static $() {
      return ["ListTrackedTasksToolCall|1 args #0|2 result #1", rf, sf];
    }
  };
  As = class As extends J {
    constructor(t) {
      super();
      ((this.title = ""), (this.links = []), (this.tags = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new As().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new As().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new As().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(As, t, r);
    }
    static $() {
      return [
        "NewTrackedTask|1 client_ref 9?|2 title 9|3 status 9?|4 owner 9?|5 parent 9?|6 links #0*|7 tag 9?|8 internal_notes 9?|9 tags 9*|10 description 9?|11 external_notes 9?",
        Ps,
      ];
    }
  };
  of = class of extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.tasks = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new of().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new of().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new of().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(of, t, r);
    }
    static $() {
      return ["CreateTrackedTasksArgs|1 tool_call_id 9|2 tasks #0*", As];
    }
  };
  ks = class ks extends J {
    constructor(t) {
      super();
      ((this.clientRef = ""), (this.key = ""), (this.version = S.zero), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ks().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ks().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ks().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ks, t, r);
    }
    static $() {
      return ["TrackedTaskCreated|1 client_ref 9|2 key 9|3 version 4"];
    }
  };
  af = class af extends J {
    constructor(t) {
      super();
      ((this.created = []), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new af().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new af().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new af().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(af, t, r);
    }
    static $() {
      return ["CreateTrackedTasksSuccess|1 created #0*|2 message 9", ks];
    }
  };
  uf = class uf extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new uf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new uf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new uf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(uf, t, r);
    }
    static $() {
      return ["CreateTrackedTasksError|1 error 9"];
    }
  };
  cf = class cf extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new cf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new cf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new cf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(cf, t, r);
    }
    static $() {
      return ["CreateTrackedTasksResult|1 success #0 result|2 error #1 result", af, uf];
    }
  };
  Os = class Os extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Os().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Os().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Os().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Os, t, r);
    }
    static $() {
      return ["CreateTrackedTasksToolCall|1 args #0|2 result #1", of, cf];
    }
  };
  lf = class lf extends J {
    constructor(t) {
      super();
      ((this.anchor = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new lf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new lf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new lf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(lf, t, r);
    }
    static $() {
      return ["TrackedTaskPosition|1 before_key 9 anchor|2 after_key 9 anchor"];
    }
  };
  mf = class mf extends J {
    constructor(t) {
      super();
      ((this.key = ""),
        (this.addLinks = []),
        (this.removeLinks = []),
        (this.version = S.zero),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new mf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(mf, t, r);
    }
    static $() {
      return [
        "TrackedTaskUpdate|1 key 9|2 title 9?|3 status 9?|4 owner 9?|5 parent 9?|6 position #0?|7 add_links #1*|8 remove_links #1*|9 version 4|10 tag 9?|11 internal_notes 9?|12 tags #2?|13 description 9?|14 external_notes 9?",
        lf,
        Ps,
        ff,
      ];
    }
  };
  ff = class ff extends J {
    constructor(t) {
      super();
      ((this.ids = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ff().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ff().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ff().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ff, t, r);
    }
    static $() {
      return ["TrackedTaskTagIds|1 ids 9*"];
    }
  };
  df = class df extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.updates = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new df().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new df().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new df().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(df, t, r);
    }
    static $() {
      return ["UpdateTrackedTasksArgs|1 tool_call_id 9|2 updates #0*", mf];
    }
  };
  pf = class pf extends J {
    constructor(t) {
      super();
      ((this.key = ""),
        (this.field = ""),
        (this.currentValue = ""),
        (this.changedBy = ""),
        (this.changedAtMs = S.zero),
        (this.currentVersion = S.zero),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pf, t, r);
    }
    static $() {
      return [
        "TrackedTaskConflict|1 key 9|2 field 9|3 current_value 9|4 changed_by 9|5 changed_at_ms 4|6 current_version 4",
      ];
    }
  };
  hf = class hf extends J {
    constructor(t) {
      super();
      ((this.key = ""),
        (this.version = S.zero),
        (this.title = ""),
        (this.statusLabel = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new hf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new hf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new hf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(hf, t, r);
    }
    static $() {
      return ["TrackedTaskUpdated|1 key 9|2 version 4|3 title 9|4 status_label 9"];
    }
  };
  gf = class gf extends J {
    constructor(t) {
      super();
      ((this.updated = []), (this.conflicts = []), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new gf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(gf, t, r);
    }
    static $() {
      return ["UpdateTrackedTasksSuccess|1 updated #0*|2 conflicts #1*|3 message 9", hf, pf];
    }
  };
  wf = class wf extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new wf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wf, t, r);
    }
    static $() {
      return ["UpdateTrackedTasksError|1 error 9"];
    }
  };
  yf = class yf extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new yf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new yf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new yf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(yf, t, r);
    }
    static $() {
      return ["UpdateTrackedTasksResult|1 success #0 result|2 error #1 result", gf, wf];
    }
  };
  Ls = class Ls extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ls().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ls().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ls().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ls, t, r);
    }
    static $() {
      return ["UpdateTrackedTasksToolCall|1 args #0|2 result #1", df, yf];
    }
  };
  Jf = class Jf extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.keys = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Jf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Jf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Jf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Jf, t, r);
    }
    static $() {
      return ["DeleteTrackedTasksArgs|1 tool_call_id 9|2 keys 9*"];
    }
  };
  xf = class xf extends J {
    constructor(t) {
      super();
      ((this.deletedKeys = []),
        (this.unparentedKeys = []),
        (this.message = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xf, t, r);
    }
    static $() {
      return ["DeleteTrackedTasksSuccess|1 deleted_keys 9*|2 unparented_keys 9*|3 message 9"];
    }
  };
  Sf = class Sf extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Sf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Sf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Sf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Sf, t, r);
    }
    static $() {
      return ["DeleteTrackedTasksError|1 error 9"];
    }
  };
  _f = class _f extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _f().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _f().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _f().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_f, t, r);
    }
    static $() {
      return ["DeleteTrackedTasksResult|1 success #0 result|2 error #1 result", xf, Sf];
    }
  };
  $s = class $s extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new $s().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $s().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $s().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($s, t, r);
    }
    static $() {
      return ["DeleteTrackedTasksToolCall|1 args #0|2 result #1", Jf, _f];
    }
  };
  Ef = class Ef extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ef().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ef().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ef().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ef, t, r);
    }
    static $() {
      return ["TrackedTaskStatusInput|1 id 9?|2 label 9?|3 icon 9?|4 category 9?|5 description 9?"];
    }
  };
  Bf = class Bf extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.statuses = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bf, t, r);
    }
    static $() {
      return ["UpdateTrackedTaskStatusesArgs|1 tool_call_id 9|2 statuses #0*", Ef];
    }
  };
  qf = class qf extends J {
    constructor(t) {
      super();
      ((this.statuses = []), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qf, t, r);
    }
    static $() {
      return ["UpdateTrackedTaskStatusesSuccess|1 statuses #0*|2 message 9", Ns];
    }
  };
  bf = class bf extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new bf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bf, t, r);
    }
    static $() {
      return ["UpdateTrackedTaskStatusesError|1 error 9"];
    }
  };
  If = class If extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new If().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new If().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new If().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(If, t, r);
    }
    static $() {
      return ["UpdateTrackedTaskStatusesResult|1 success #0 result|2 error #1 result", qf, bf];
    }
  };
  Rs = class Rs extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Rs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Rs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Rs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Rs, t, r);
    }
    static $() {
      return ["UpdateTrackedTaskStatusesToolCall|1 args #0|2 result #1", Bf, If];
    }
  };
  Pf = class Pf extends J {
    constructor(t) {
      super();
      ((this.label = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Pf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pf, t, r);
    }
    static $() {
      return ["TrackedTaskTagInput|1 id 9?|2 label 9|3 color 9?"];
    }
  };
  Nf = class Nf extends J {
    constructor(t) {
      super();
      ((this.toolCallId = ""), (this.tags = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Nf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Nf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Nf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Nf, t, r);
    }
    static $() {
      return ["UpdateTrackedTaskTagsArgs|1 tool_call_id 9|2 tags #0*", Pf];
    }
  };
  Tf = class Tf extends J {
    constructor(t) {
      super();
      ((this.tags = []), (this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Tf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Tf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Tf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Tf, t, r);
    }
    static $() {
      return ["UpdateTrackedTaskTagsSuccess|1 tags #0*|2 message 9", Ts];
    }
  };
  vf = class vf extends J {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new vf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(vf, t, r);
    }
    static $() {
      return ["UpdateTrackedTaskTagsError|1 error 9"];
    }
  };
  Af = class Af extends J {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Af().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Af().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Af().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Af, t, r);
    }
    static $() {
      return ["UpdateTrackedTaskTagsResult|1 success #0 result|2 error #1 result", Tf, vf];
    }
  };
  Ds = class Ds extends J {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ds().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ds().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ds().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ds, t, r);
    }
    static $() {
      return ["UpdateTrackedTaskTagsToolCall|1 args #0|2 result #1", Nf, Af];
    }
  };
});
var Vw = "agent.v1.",
  Z,
  yS,
  JS,
  kf,
  Of,
  Lf,
  $f,
  Rf,
  Df,
  Cf,
  Cs,
  Uf,
  Ff,
  Kf,
  Yf,
  Us;
var xS = p(() => {
  E();
  B();
  Z = class Z extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return Vw;
    }
  };
  ((yS = w(
    n,
    Vw,
    "WriteCanvasFailReason",
    [
      [0, "UNSPECIFIED"],
      [1, "TYPECHECK_FAILED"],
      [2, "COMPILE_FAILED"],
      [3, "TOO_LARGE"],
      [4, "UNAVAILABLE"],
      [5, "NOT_FOUND"],
      [6, "REFUSED"],
    ],
    1,
  )),
    (JS = w(
      n,
      Vw,
      "ReadCanvasFailReason",
      [
        [0, "UNSPECIFIED"],
        [1, "NOT_FOUND"],
        [2, "UNAVAILABLE"],
        [3, "REFUSED"],
        [4, "INVALID_REFERENCE"],
      ],
      1,
    )));
  kf = class kf extends Z {
    constructor(t) {
      super();
      ((this.line = 0), (this.character = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new kf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new kf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new kf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(kf, t, r);
    }
    static $() {
      return ["CloudCanvasToolDiagnosticPosition|1 line 5|2 character 5"];
    }
  };
  Of = class Of extends Z {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Of().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Of().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Of().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Of, t, r);
    }
    static $() {
      return ["CloudCanvasToolDiagnosticRange|1 start #0|2 end #0", kf];
    }
  };
  Lf = class Lf extends Z {
    constructor(t) {
      super();
      ((this.message = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Lf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Lf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Lf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Lf, t, r);
    }
    static $() {
      return ["CloudCanvasToolDiagnostic|1 message 9|2 code 9?|3 severity 5?|4 range #0?", Of];
    }
  };
  $f = class $f extends Z {
    constructor(t) {
      super();
      ((this.contents = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $f().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $f().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $f().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($f, t, r);
    }
    static $() {
      return ["WriteCanvasArgs|1 contents 9|2 canvas_id 9?|3 title 9?"];
    }
  };
  Rf = class Rf extends Z {
    constructor(t) {
      super();
      ((this.canvasId = ""), (this.url = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Rf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Rf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Rf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Rf, t, r);
    }
    static $() {
      return [
        "WriteCanvasSuccess|1 canvas_id 9|2 title 9?|3 url 9|4 page_url 9?|5 audience_notice 9?|6 read_warning 9?",
      ];
    }
  };
  Df = class Df extends Z {
    constructor(t) {
      super();
      ((this.reason = yS.UNSPECIFIED), (this.diagnostics = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Df().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Df().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Df().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Df, t, r);
    }
    static $() {
      return ["WriteCanvasFailure|1 reason #0|2 diagnostics #1*|3 detail 9?", yS, Lf];
    }
  };
  Cf = class Cf extends Z {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Cf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Cf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Cf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Cf, t, r);
    }
    static $() {
      return ["WriteCanvasResult|1 success #0 result|2 failure #1 result", Rf, Df];
    }
  };
  Cs = class Cs extends Z {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Cs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Cs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Cs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Cs, t, r);
    }
    static $() {
      return ["WriteCanvasToolCall|1 args #0|2 result #1", $f, Cf];
    }
  };
  Uf = class Uf extends Z {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Uf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Uf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Uf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Uf, t, r);
    }
    static $() {
      return ["ReadCanvasArgs|1 canvas_id 9?|2 url 9?"];
    }
  };
  Ff = class Ff extends Z {
    constructor(t) {
      super();
      ((this.canvasId = ""), (this.url = ""), (this.source = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ff().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ff().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ff().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ff, t, r);
    }
    static $() {
      return ["ReadCanvasSuccess|1 canvas_id 9|2 title 9?|3 url 9|4 source 9"];
    }
  };
  Kf = class Kf extends Z {
    constructor(t) {
      super();
      ((this.reason = JS.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Kf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Kf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Kf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Kf, t, r);
    }
    static $() {
      return ["ReadCanvasFailure|1 reason #0|2 detail 9?", JS];
    }
  };
  Yf = class Yf extends Z {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Yf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Yf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Yf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Yf, t, r);
    }
    static $() {
      return ["ReadCanvasResult|1 success #0 result|2 failure #1 result", Ff, Kf];
    }
  };
  Us = class Us extends Z {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Us().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Us().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Us().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Us, t, r);
    }
    static $() {
      return ["ReadCanvasToolCall|1 args #0|2 result #1", Uf, Yf];
    }
  };
});
var OB = "agent.v1.",
  nn,
  jf,
  Hf,
  Wf,
  Xf,
  zf,
  Vf,
  Fs;
var SS = p(() => {
  E();
  B();
  nn = class nn extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return OB;
    }
  };
  jf = class jf extends nn {
    constructor(t) {
      super();
      ((this.prompt = ""),
        (this.referenceImagePaths = []),
        (this.keyframes = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new jf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new jf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new jf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(jf, t, r);
    }
    static $() {
      return [
        "GenerateVideoArgs|1 prompt 9|2 file_path 9?|3 image_path 9?|4 reference_image_paths 9*|5 duration_seconds 13?|6 aspect_ratio 9?|7 resolution 9?|8 last_frame_path 9?|9 keyframes #0*",
        Hf,
      ];
    }
  };
  Hf = class Hf extends nn {
    constructor(t) {
      super();
      ((this.imagePath = ""), (this.timestampSeconds = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Hf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Hf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Hf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Hf, t, r);
    }
    static $() {
      return ["GenerateVideoKeyframe|1 image_path 9|2 timestamp_seconds 1"];
    }
  };
  Wf = class Wf extends nn {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Wf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wf, t, r);
    }
    static $() {
      return [
        "GenerateVideoResult|1 success #0 result|2 error #1 result|1000 uploaded #2 result",
        Xf,
        Vf,
        zf,
      ];
    }
  };
  Xf = class Xf extends nn {
    constructor(t) {
      super();
      ((this.filePath = ""), (this.durationSeconds = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xf, t, r);
    }
    static $() {
      return ["GenerateVideoSuccess|1 file_path 9|2 duration_seconds 13"];
    }
  };
  zf = class zf extends nn {
    constructor(t) {
      super();
      ((this.url = ""), (this.durationSeconds = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zf, t, r);
    }
    static $() {
      return ["GenerateVideoUploaded|1 url 9|2 duration_seconds 13"];
    }
  };
  Vf = class Vf extends nn {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Vf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vf, t, r);
    }
    static $() {
      return ["GenerateVideoError|1 error 9"];
    }
  };
  Fs = class Fs extends nn {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Fs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fs, t, r);
    }
    static $() {
      return ["GenerateVideoToolCall|1 args #0|2 result #1", jf, Wf];
    }
  };
});
var LB = "agent.v1.",
  en,
  Zf,
  Gf,
  Qf,
  Mf,
  td,
  rd,
  Ks;
var _S = p(() => {
  E();
  B();
  en = class en extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return LB;
    }
  };
  Zf = class Zf extends en {
    constructor(t) {
      super();
      ((this.query = ""),
        (this.allowedXHandles = []),
        (this.excludedXHandles = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Zf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zf, t, r);
    }
    static $() {
      return [
        "XSearchArgs|1 query 9|2 from_date 9?|3 to_date 9?|4 allowed_x_handles 9*|5 excluded_x_handles 9*",
      ];
    }
  };
  Gf = class Gf extends en {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Gf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Gf, t, r);
    }
    static $() {
      return ["XSearchResult|1 success #0 result|2 error #1 result|3 rejected #2 result", Qf, td, rd];
    }
  };
  Qf = class Qf extends en {
    constructor(t) {
      super();
      ((this.answer = ""), (this.citations = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qf, t, r);
    }
    static $() {
      return ["XSearchSuccess|1 answer 9|2 citations #0*", Mf];
    }
  };
  Mf = class Mf extends en {
    constructor(t) {
      super();
      ((this.url = ""), (this.title = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Mf().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Mf().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Mf().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Mf, t, r);
    }
    static $() {
      return ["XSearchCitation|1 url 9|2 title 9"];
    }
  };
  td = class td extends en {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new td().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new td().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new td().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(td, t, r);
    }
    static $() {
      return ["XSearchError|1 error 9"];
    }
  };
  rd = class rd extends en {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new rd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new rd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new rd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(rd, t, r);
    }
    static $() {
      return ["XSearchRejected|1 reason 9"];
    }
  };
  Ks = class Ks extends en {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ks().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ks().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ks().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ks, t, r);
    }
    static $() {
      return ["XSearchToolCall|1 args #0|2 result #1", Zf, Gf];
    }
  };
});
var $B = "agent.v1.",
  js,
  nd,
  ed,
  sd,
  id,
  od,
  Ys;
var ES = p(() => {
  E();
  B();
  js = class js extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return $B;
    }
  };
  nd = class nd extends js {
    constructor(t) {
      super();
      ((this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new nd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new nd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new nd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(nd, t, r);
    }
    static $() {
      return [
        "GetPrCodeTourArgs|1 tool_call_id 9|2 revision_id 9?|3 section_id 9?|4 head_sha 9?|5 pr_url 9?",
      ];
    }
  };
  ed = class ed extends js {
    constructor(t) {
      super();
      ((this.revisionId = ""),
        (this.status = ""),
        (this.headSha = ""),
        (this.feedback = ""),
        (this.updatedAtMs = S.zero),
        (this.isCurrent = !1),
        (this.markdown = ""),
        (this.source = ""),
        (this.prUrl = ""),
        (this.editedByBcId = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ed().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ed().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ed().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ed, t, r);
    }
    static $() {
      return [
        "PrCodeTourRevisionSnapshot|1 revision_id 9|2 status 9|3 head_sha 9|4 feedback 9|5 updated_at_ms 3|6 is_current 8|7 markdown 9|8 source 9|9 pr_url 9|10 edited_by_bc_id 9",
      ];
    }
  };
  sd = class sd extends js {
    constructor(t) {
      super();
      ((this.revisions = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new sd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new sd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new sd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(sd, t, r);
    }
    static $() {
      return ["GetPrCodeTourSuccess|1 revisions #0*|2 section_id 9?", ed];
    }
  };
  id = class id extends js {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new id().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new id().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new id().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(id, t, r);
    }
    static $() {
      return ["GetPrCodeTourError|1 error 9"];
    }
  };
  od = class od extends js {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new od().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new od().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new od().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(od, t, r);
    }
    static $() {
      return ["GetPrCodeTourResult|1 success #0 result|2 error #1 result", sd, id];
    }
  };
  Ys = class Ys extends js {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ys().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ys().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ys().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ys, t, r);
    }
    static $() {
      return ["GetPrCodeTourToolCall|1 args #0|2 result #1", nd, od];
    }
  };
});
var qS = "agent.v1.",
  md,
  BS,
  ad,
  ud,
  cd,
  ld,
  Hs;
var bS = p(() => {
  E();
  B();
  md = class md extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return qS;
    }
  };
  BS = w(
    n,
    qS,
    "UpdatePrCodeTourExecutionMode",
    [
      [0, "UNSPECIFIED"],
      [1, "SERVER_SCHEDULED"],
      [2, "CLIENT_REQUIRED"],
      [3, "SKIPPED"],
      [4, "EDITED"],
    ],
    1,
  );
  ad = class ad extends md {
    constructor(t) {
      super();
      ((this.feedback = ""),
        (this.toolCallId = ""),
        (this.scopeCommitHashes = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ad().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ad().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ad().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ad, t, r);
    }
    static $() {
      return [
        "UpdatePrCodeTourArgs|1 feedback 9|2 tool_call_id 9|3 base_sha 9?|4 head_sha 9?|5 source_revision_id 9?|6 revision_id 9?|7 markdown 9?|8 heading 9?|9 artifact_path 9?|10 artifact_alt 9?|11 scope_commit_hashes 9*|12 explicit_user_prompt 9?|13 pr_url 9?",
      ];
    }
  };
  ud = class ud extends md {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ud().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ud().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ud().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ud, t, r);
    }
    static $() {
      return ["UpdatePrCodeTourResult|1 success #0 result|2 error #1 result", cd, ld];
    }
  };
  cd = class cd extends md {
    constructor(t) {
      super();
      ((this.revisionId = ""),
        (this.message = ""),
        (this.executionMode = BS.UNSPECIFIED),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new cd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new cd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new cd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(cd, t, r);
    }
    static $() {
      return ["UpdatePrCodeTourSuccess|1 revision_id 9|2 message 9|3 execution_mode #0", BS];
    }
  };
  ld = class ld extends md {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ld().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ld().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ld().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ld, t, r);
    }
    static $() {
      return ["UpdatePrCodeTourError|1 error 9"];
    }
  };
  Hs = class Hs extends md {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Hs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Hs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Hs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Hs, t, r);
    }
    static $() {
      return ["UpdatePrCodeTourToolCall|1 args #0|2 result #1", ad, ud];
    }
  };
});
var PS = "agent.v1.",
  Xs,
  IS,
  fd,
  dd,
  pd,
  hd,
  gd,
  Ws;
var NS = p(() => {
  E();
  B();
  Xs = class Xs extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return PS;
    }
  };
  IS = w(
    n,
    PS,
    "ExecuteOutcome",
    [
      [0, "UNSPECIFIED"],
      [1, "COMPLETED"],
      [2, "FAILED"],
      [3, "CANCELLED"],
    ],
    1,
  );
  fd = class fd extends Xs {
    constructor(t) {
      super();
      ((this.code = ""), (this.toolCallId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fd, t, r);
    }
    static $() {
      return ["ExecuteArgs|1 code 9|2 tool_call_id 9"];
    }
  };
  dd = class dd extends Xs {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new dd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new dd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new dd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(dd, t, r);
    }
    static $() {
      return ["ExecuteResult|1 success #0 result|2 error #1 result|3 rejected #2 result", pd, hd, gd];
    }
  };
  pd = class pd extends Xs {
    constructor(t) {
      super();
      ((this.output = ""), (this.outcome = IS.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pd, t, r);
    }
    static $() {
      return ["ExecuteSuccess|1 output 9|2 outcome #0", IS];
    }
  };
  hd = class hd extends Xs {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new hd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new hd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new hd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(hd, t, r);
    }
    static $() {
      return ["ExecuteError|1 error 9"];
    }
  };
  gd = class gd extends Xs {
    constructor(t) {
      super();
      ((this.reason = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new gd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(gd, t, r);
    }
    static $() {
      return ["ExecuteRejected|1 reason 9"];
    }
  };
  Ws = class Ws extends Xs {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ws().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ws().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ws().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ws, t, r);
    }
    static $() {
      return ["ExecuteToolCall|1 args #0|2 result #1", fd, dd];
    }
  };
});
var RB = "agent.v1.",
  TS,
  zs;
var vS = p(() => {
  E();
  B();
  TS = class TS extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return RB;
    }
  };
  zs = class zs extends TS {
    constructor(t) {
      super();
      ((this.fullPath = ""),
        (this.content = ""),
        (this.description = ""),
        (this.environments = []),
        (this.disabledEnvironments = []),
        (this.disableModelInvocation = !1),
        (this.globs = []),
        (this.scopedTo = []),
        (this.argumentHint = ""),
        (this.disableUserInvocation = !1),
        (this.hostDeclared = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zs, t, r);
    }
    static $() {
      return [
        "AgentSkill|1 full_path 9|2 content 9|3 description 9|4 parse_error 9?|5 environments 9*|6 disabled_environments 9*|7 git_remote_origin 9?|8 disable_model_invocation 8|9 plugin 9?|10 marketplace 9?|11 plugin_id 9?|12 marketplace_id 9?|13 globs 9*|14 scoped_to 9*|15 argument_hint 9|16 disable_user_invocation 8|1000 host_declared 8",
      ];
    }
  };
});
var kS = "agent.v1.",
  b,
  AS,
  wd,
  yd,
  Jd,
  sn,
  xd,
  Sd,
  _d,
  Ed,
  Bd,
  qd,
  bd,
  Id,
  Pd,
  Nd,
  Td,
  vd,
  Ad,
  kd,
  Od,
  Ld,
  $d,
  Rd,
  Dd,
  Cd,
  Ud,
  Fd,
  Kd,
  Yd,
  jd,
  Hd,
  Wd,
  Xd,
  zd,
  Vd,
  Zd,
  Gd,
  Qd,
  Md,
  tp,
  rp,
  np,
  ep,
  sp,
  ip,
  op,
  ap,
  up,
  Vs,
  cp,
  lp,
  mp,
  fp,
  dp,
  pp,
  hp,
  gp,
  wp;
var OS = p(() => {
  E();
  Jn();
  Yw();
  Fw();
  vS();
  B();
  b = class b extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return kS;
    }
  };
  AS = w(
    n,
    kS,
    "SelectedPluginCapabilityType",
    [
      [0, "UNSPECIFIED"],
      [1, "COMMAND"],
      [2, "SKILL"],
      [3, "SUBAGENT"],
    ],
    1,
  );
  wd = class wd extends b {
    constructor(t) {
      super();
      ((this.dataOrBlobId = { case: void 0 }),
        (this.uuid = ""),
        (this.path = ""),
        (this.mimeType = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new wd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wd, t, r);
    }
    static $() {
      return [
        "SelectedImage|1 blob_id 12 data_or_blob_id|8 data 12 data_or_blob_id|9 blob_id_with_data #0 data_or_blob_id|10 prompt_upload_ref #1 data_or_blob_id|2 uuid 9|3 path 9|4 dimension #2|7 mime_type 9",
        yd,
        sn,
        Jd,
      ];
    }
  };
  yd = class yd extends b {
    constructor(t) {
      super();
      ((this.blobId = new Uint8Array(0)), (this.data = new Uint8Array(0)), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new yd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new yd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new yd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(yd, t, r);
    }
    static $() {
      return ["SelectedImage.BlobIdWithData|1 blob_id 12|2 data 12"];
    }
  };
  Jd = class Jd extends b {
    constructor(t) {
      super();
      ((this.width = 0), (this.height = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Jd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Jd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Jd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Jd, t, r);
    }
    static $() {
      return ["SelectedImage.Dimension|1 width 5|2 height 5"];
    }
  };
  sn = class sn extends b {
    constructor(t) {
      super();
      ((this.uploadId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new sn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new sn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new sn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(sn, t, r);
    }
    static $() {
      return ["PromptUploadRef|1 upload_id 9"];
    }
  };
  xd = class xd extends b {
    constructor(t) {
      super();
      ((this.dataOrBlobId = { case: void 0 }),
        (this.uuid = ""),
        (this.filename = ""),
        (this.mimeType = ""),
        (this.path = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xd, t, r);
    }
    static $() {
      return [
        "SelectedDocument|1 blob_id 12 data_or_blob_id|8 data 12 data_or_blob_id|9 blob_id_with_data #0 data_or_blob_id|10 prompt_upload_ref #1 data_or_blob_id|2 uuid 9|3 filename 9|4 mime_type 9|7 path 9",
        Sd,
        sn,
      ];
    }
  };
  Sd = class Sd extends b {
    constructor(t) {
      super();
      ((this.blobId = new Uint8Array(0)), (this.data = new Uint8Array(0)), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Sd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Sd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Sd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Sd, t, r);
    }
    static $() {
      return ["SelectedDocument.BlobIdWithData|1 blob_id 12|2 data 12"];
    }
  };
  _d = class _d extends b {
    constructor(t) {
      super();
      ((this.dataOrBlobId = { case: void 0 }),
        (this.uuid = ""),
        (this.path = ""),
        (this.mimeType = ""),
        (this.filename = ""),
        (this.materializeToFilesystem = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _d().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _d().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _d().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_d, t, r);
    }
    static $() {
      return [
        "SelectedVideo|1 blob_id 12 data_or_blob_id|8 data 12 data_or_blob_id|9 blob_id_with_data #0 data_or_blob_id|11 signed_url #1 data_or_blob_id|13 prompt_upload_ref #2 data_or_blob_id|2 uuid 9|3 path 9|4 fps 2?|7 mime_type 9|10 filename 9|12 materialize_to_filesystem 8",
        Ed,
        Bd,
        sn,
      ];
    }
  };
  Ed = class Ed extends b {
    constructor(t) {
      super();
      ((this.blobId = new Uint8Array(0)), (this.data = new Uint8Array(0)), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ed().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ed().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ed().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ed, t, r);
    }
    static $() {
      return ["SelectedVideo.BlobIdWithData|1 blob_id 12|2 data 12"];
    }
  };
  Bd = class Bd extends b {
    constructor(t) {
      super();
      ((this.url = ""),
        (this.key = ""),
        (this.expiresAtUnixMs = S.zero),
        (this.refreshAfterUnixMs = S.zero),
        (this.conversationId = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bd, t, r);
    }
    static $() {
      return [
        "SelectedVideo.SignedUrl|1 url 9|2 key 9|3 expires_at_unix_ms 3|4 refresh_after_unix_ms 3|5 conversation_id 9",
      ];
    }
  };
  qd = class qd extends b {
    constructor(t) {
      super();
      ((this.dataOrBlobId = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qd, t, r);
    }
    static $() {
      return ["ExtraContextEntry|1 data 9 data_or_blob_id|2 blob_id 12 data_or_blob_id"];
    }
  };
  bd = class bd extends b {
    constructor(t) {
      super();
      ((this.content = ""), (this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new bd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bd, t, r);
    }
    static $() {
      return ["SelectedFile|1 content 9|2 path 9|3 relative_path 9?"];
    }
  };
  Id = class Id extends b {
    constructor(t) {
      super();
      ((this.content = ""), (this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Id().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Id().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Id().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Id, t, r);
    }
    static $() {
      return ["SelectedCodeSelection|1 content 9|2 path 9|3 relative_path 9?|4 range #0", Kr];
    }
  };
  Pd = class Pd extends b {
    constructor(t) {
      super();
      ((this.content = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Pd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pd, t, r);
    }
    static $() {
      return ["SelectedTerminal|1 content 9|2 title 9?|3 path 9?"];
    }
  };
  Nd = class Nd extends b {
    constructor(t) {
      super();
      ((this.content = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Nd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Nd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Nd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Nd, t, r);
    }
    static $() {
      return ["SelectedTerminalSelection|1 content 9|2 title 9?|3 path 9?|4 range #0", Kr];
    }
  };
  Td = class Td extends b {
    constructor(t) {
      super();
      ((this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Td().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Td().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Td().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Td, t, r);
    }
    static $() {
      return ["SelectedFolder|1 path 9|2 relative_path 9?|3 directory_tree #0", Rt];
    }
  };
  vd = class vd extends b {
    constructor(t) {
      super();
      ((this.url = ""), (this.uuid = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new vd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(vd, t, r);
    }
    static $() {
      return [
        "SelectedExternalLink|1 url 9|2 uuid 9|3 pdf_content 9?|4 is_pdf 8?|5 filename 9?|6 blob_id 12?",
      ];
    }
  };
  Ad = class Ad extends b {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ad().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ad().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ad().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ad, t, r);
    }
    static $() {
      return ["SelectedCursorRule|1 rule #0", Sr];
    }
  };
  kd = class kd extends b {
    constructor(t) {
      super();
      ((this.content = ""), (this.fullContentLengthCharCount = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new kd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new kd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new kd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(kd, t, r);
    }
    static $() {
      return ["SelectedGitDiff|1 content 9|2 full_content_length_char_count 5"];
    }
  };
  Od = class Od extends b {
    constructor(t) {
      super();
      ((this.content = ""), (this.fullContentLengthCharCount = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Od().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Od().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Od().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Od, t, r);
    }
    static $() {
      return ["SelectedGitDiffFromBranchToMain|1 content 9|2 full_content_length_char_count 5"];
    }
  };
  Ld = class Ld extends b {
    constructor(t) {
      super();
      ((this.sha = ""), (this.message = ""), (this.diff = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ld().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ld().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ld().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ld, t, r);
    }
    static $() {
      return ["SelectedGitCommit|1 sha 9|2 message 9|3 description 9?|4 diff 9"];
    }
  };
  $d = class $d extends b {
    constructor(t) {
      super();
      ((this.number = 0), (this.url = ""), (this.folderPath = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $d().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $d().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $d().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($d, t, r);
    }
    static $() {
      return [
        "SelectedPullRequest|1 number 5|2 url 9|3 title 9?|4 folder_path 9|5 summary_json 9?|6 description 9?|7 blob_id 12?",
      ];
    }
  };
  Rd = class Rd extends b {
    constructor(t) {
      super();
      ((this.prUrl = ""),
        (this.filePath = ""),
        (this.startLine = 0),
        (this.endLine = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Rd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Rd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Rd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Rd, t, r);
    }
    static $() {
      return [
        "SelectedGitPRDiffSelection|1 pr_url 9|2 file_path 9|3 start_line 5|4 end_line 5|5 diff_content 9?|6 blob_id 12?",
      ];
    }
  };
  Dd = class Dd extends b {
    constructor(t) {
      super();
      ((this.pluginId = ""),
        (this.capabilityType = AS.UNSPECIFIED),
        (this.sourcePath = ""),
        (this.snapshotToken = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Dd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Dd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Dd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Dd, t, r);
    }
    static $() {
      return [
        "SelectedPluginCapabilityRef|1 plugin_id 9|2 capability_type #0|3 source_path 9|4 snapshot_token 9|5 resolved_commit_sha 9?",
        AS,
      ];
    }
  };
  Cd = class Cd extends b {
    constructor(t) {
      super();
      ((this.name = ""), (this.content = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Cd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Cd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Cd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Cd, t, r);
    }
    static $() {
      return [
        "SelectedCursorCommand|1 name 9|2 content 9|3 plugin_capability #0?|4 full_path 9?|5 display_name 9?|6 repo_source #1?",
        Dd,
        Ud,
      ];
    }
  };
  Ud = class Ud extends b {
    constructor(t) {
      super();
      ((this.repoUrl = ""), (this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ud().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ud().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ud().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ud, t, r);
    }
    static $() {
      return ["SelectedRepoSlashSource|1 repo_url 9|2 path 9"];
    }
  };
  Fd = class Fd extends b {
    constructor(t) {
      super();
      ((this.docId = ""), (this.name = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fd, t, r);
    }
    static $() {
      return ["SelectedDocumentation|1 doc_id 9|2 name 9"];
    }
  };
  Kd = class Kd extends b {
    constructor(t) {
      super();
      ((this.agentId = ""), (this.name = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Kd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Kd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Kd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Kd, t, r);
    }
    static $() {
      return ["SelectedPastChat|1 agent_id 9|2 name 9"];
    }
  };
  Yd = class Yd extends b {
    constructor(t) {
      super();
      ((this.name = ""), (this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Yd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Yd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Yd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Yd, t, r);
    }
    static $() {
      return ["RecentAgent|1 name 9|2 path 9|3 overview 9?"];
    }
  };
  jd = class jd extends b {
    constructor(t) {
      super();
      ((this.recentAgents = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new jd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new jd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new jd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(jd, t, r);
    }
    static $() {
      return ["RecentAgentsContext|1 recent_agents #0*", Yd];
    }
  };
  Hd = class Hd extends b {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Hd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Hd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Hd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Hd, t, r);
    }
    static $() {
      return ["CallFrame|1 function_name 9?|2 url 9?|3 line_number 5?|4 column_number 5?"];
    }
  };
  Wd = class Wd extends b {
    constructor(t) {
      super();
      ((this.callFrames = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Wd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wd, t, r);
    }
    static $() {
      return ["StackTrace|1 call_frames #0*|2 raw_stack_trace 9?", Hd];
    }
  };
  Xd = class Xd extends b {
    constructor(t) {
      super();
      ((this.message = ""),
        (this.timestamp = 0),
        (this.level = ""),
        (this.clientName = ""),
        (this.sessionId = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xd, t, r);
    }
    static $() {
      return [
        "SelectedConsoleLog|1 message 9|2 timestamp 1|3 level 9|4 client_name 9|5 session_id 9|6 stack_trace #0?|7 object_data_json 9?",
        Wd,
      ];
    }
  };
  zd = class zd extends b {
    constructor(t) {
      super();
      ((this.element = ""),
        (this.xpath = ""),
        (this.textContent = ""),
        (this.extra = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zd, t, r);
    }
    static $() {
      return [
        "SelectedUIElement|1 element 9|2 xpath 9|3 text_content 9|4 extra 9|5 component 9?|6 component_props_json 9?",
      ];
    }
  };
  Vd = class Vd extends b {
    constructor(t) {
      super();
      ((this.name = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Vd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vd, t, r);
    }
    static $() {
      return ["SelectedSubagent|1 name 9"];
    }
  };
  Zd = class Zd extends b {
    constructor(t) {
      super();
      ((this.browserId = ""), (this.url = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Zd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zd, t, r);
    }
    static $() {
      return ["SelectedBrowser|1 browser_id 9|2 url 9|3 page_title 9?"];
    }
  };
  Gd = class Gd extends b {
    constructor(t) {
      super();
      ((this.repoUrl = ""), (this.label = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Gd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Gd, t, r);
    }
    static $() {
      return ["SelectedRepository|1 repo_url 9|2 label 9"];
    }
  };
  Qd = class Qd extends b {
    constructor(t) {
      super();
      ((this.environmentPublicId = ""), (this.label = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qd().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qd().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qd().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qd, t, r);
    }
    static $() {
      return ["SelectedEnvironment|1 environment_public_id 9|2 label 9"];
    }
  };
  Md = class Md extends b {
    constructor(t) {
      super();
      ((this.filesToCommit = []),
        (this.filesToExcludeFromCommit = []),
        (this.shouldStageAllChanges = !1),
        (this.filesToCommitWithStatus = []),
        (this.filesToExcludeFromCommitWithStatus = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Md().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Md().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Md().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Md, t, r);
    }
    static $() {
      return [
        "SelectedAgenticGitActionCommitParams|1 files_to_commit 9*|2 files_to_exclude_from_commit 9*|3 should_stage_all_changes 8|4 create_pr_draft 8?|5 files_to_commit_with_status #0*|6 files_to_exclude_from_commit_with_status #0*",
        rp,
      ];
    }
  };
  tp = class tp extends b {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new tp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new tp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new tp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(tp, t, r);
    }
    static $() {
      return ["SelectedAgenticGitActionCreateBranchParams"];
    }
  };
  rp = class rp extends b {
    constructor(t) {
      super();
      ((this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new rp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new rp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new rp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(rp, t, r);
    }
    static $() {
      return ["SelectedAgenticGitFileWithStatus|1 path 9|2 status 9?"];
    }
  };
  np = class np extends b {
    constructor(t) {
      super();
      ((this.filesToPush = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new np().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new np().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new np().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(np, t, r);
    }
    static $() {
      return ["SelectedAgenticGitActionPushParams|1 files_to_push 9*|2 create_pr_draft 8?"];
    }
  };
  ep = class ep extends b {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ep().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ep().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ep().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ep, t, r);
    }
    static $() {
      return ["SelectedAgenticGitActionFixMergeConflictsParams|1 base_branch 9?|2 pr_url 9?"];
    }
  };
  sp = class sp extends b {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new sp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new sp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new sp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(sp, t, r);
    }
    static $() {
      return ["SelectedAgenticGitActionBabysitPrInCloudParams|1 base_branch 9?"];
    }
  };
  ip = class ip extends b {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ip().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ip().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ip().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ip, t, r);
    }
    static $() {
      return ["SelectedAgenticGitActionUpdateBranchParams|1 base_branch 9?"];
    }
  };
  op = class op extends b {
    constructor(t) {
      super();
      ((this.remoteBranch = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new op().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new op().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new op().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(op, t, r);
    }
    static $() {
      return ["SelectedAgenticGitActionPullLocallyParams|1 remote_branch 9"];
    }
  };
  ap = class ap extends b {
    constructor(t) {
      super();
      ((this.params = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ap().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ap().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ap().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ap, t, r);
    }
    static $() {
      return [
        "SelectedAgenticGitAction|2 commit_params #0 params|6 commit_and_push_params #0 params|3 push_params #1 params|7 create_pr_params #1 params|8 create_pr_with_changes_params #0 params|4 fix_merge_conflicts_params #2 params|11 babysit_pr_in_cloud_params #3 params|14 apply_locally_params #4 params|15 checkout_branch_params #4 params|12 create_branch_and_commit_params #0 params|13 create_branch_commit_and_push_params #0 params|16 update_branch_params #5 params|17 create_branch_params #6 params|5 branch_context #7?|9 path_to_template_file 9?|10 path_to_template_dir 9?",
        Md,
        np,
        ep,
        sp,
        op,
        ip,
        tp,
        up,
      ];
    }
  };
  up = class up extends b {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new up().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new up().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new up().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(up, t, r);
    }
    static $() {
      return ["SelectedGitBranchContext|1 current_branch 9?|2 base_branch 9?|3 agent_branch_prefix 9?"];
    }
  };
  Vs = class Vs extends b {
    constructor(t) {
      super();
      ((this.selectedImages = []),
        (this.extraContext = []),
        (this.extraContextEntries = []),
        (this.files = []),
        (this.codeSelections = []),
        (this.terminals = []),
        (this.terminalSelections = []),
        (this.folders = []),
        (this.externalLinks = []),
        (this.cursorRules = []),
        (this.cursorCommands = []),
        (this.documentations = []),
        (this.uiElements = []),
        (this.consoleLogs = []),
        (this.gitCommits = []),
        (this.pastChats = []),
        (this.gitPrDiffSelections = []),
        (this.selectedPullRequests = []),
        (this.selectedSubagents = []),
        (this.selectedVideos = []),
        (this.selectedBrowsers = []),
        (this.selectedDocuments = []),
        (this.selectedSkills = []),
        (this.selectedRepositories = []),
        (this.selectedEnvironments = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Vs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vs, t, r);
    }
    static $() {
      return [
        "SelectedContext|1 selected_images #0*|2 invocation_context #1?|3 extra_context 9*|16 extra_context_entries #2*|4 files #3*|5 code_selections #4*|6 terminals #5*|7 terminal_selections #6*|8 folders #7*|9 external_links #8*|10 cursor_rules #9*|18 git_diff #10?|11 git_diff_from_branch_to_main #11?|12 cursor_commands #12*|13 documentations #13*|14 ui_elements #14*|15 console_logs #15*|17 git_commits #16*|19 past_chats #17*|20 git_pr_diff_selections #18*|21 selected_pull_requests #19*|22 selected_subagents #20*|23 selected_videos #21*|24 selected_browsers #22*|25 selected_documents #23*|26 selected_skills #24*|27 recent_agents_context #25?|34 selected_agentic_git_action #26?|35 selected_repositories #27*|36 selected_environments #28*",
        wd,
        cp,
        qd,
        bd,
        Id,
        Pd,
        Nd,
        Td,
        vd,
        Ad,
        kd,
        Od,
        Cd,
        Fd,
        zd,
        Xd,
        Ld,
        Kd,
        Rd,
        $d,
        Vd,
        _d,
        Zd,
        xd,
        zs,
        jd,
        ap,
        Gd,
        Qd,
      ];
    }
  };
  cp = class cp extends b {
    constructor(t) {
      super();
      ((this.data = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new cp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new cp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new cp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(cp, t, r);
    }
    static $() {
      return [
        "InvocationContext|1 slack_thread #0 data|2 github_pr #1 data|3 ide_state #2 data|4 microsoft_teams_thread #3 data|10 blob_id 12 data",
        lp,
        fp,
        pp,
        mp,
      ];
    }
  };
  lp = class lp extends b {
    constructor(t) {
      super();
      ((this.thread = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new lp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new lp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new lp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(lp, t, r);
    }
    static $() {
      return [
        "InvocationContext.SlackThread|1 thread 9|2 channel_name 9?|3 channel_purpose 9?|4 channel_topic 9?|5 sender_name 9?|6 sender_id 9?|7 sender_type 9?|8 is_directly_addressed 8?|9 message_permalink 9?",
      ];
    }
  };
  mp = class mp extends b {
    constructor(t) {
      super();
      ((this.thread = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new mp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(mp, t, r);
    }
    static $() {
      return [
        "InvocationContext.MicrosoftTeamsThread|1 thread 9|2 channel_name 9?|3 team_name 9?|4 channel_description 9?|5 team_description 9?",
      ];
    }
  };
  fp = class fp extends b {
    constructor(t) {
      super();
      ((this.title = ""), (this.description = ""), (this.comments = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fp, t, r);
    }
    static $() {
      return [
        "InvocationContext.GithubPR|1 title 9|2 description 9|3 comments 9|4 ci_failures 9?|5 code_tour_view #0?",
        dp,
      ];
    }
  };
  dp = class dp extends b {
    constructor(t) {
      super();
      ((this.headSha = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new dp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new dp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new dp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(dp, t, r);
    }
    static $() {
      return [
        "InvocationContext.GithubPR.CodeTourView|1 head_sha 9|2 current_revision_id 9?|3 visible_section_id 9?|4 visible_step_id 9?|5 path_scope_prefix 9?",
      ];
    }
  };
  pp = class pp extends b {
    constructor(t) {
      super();
      ((this.visibleFiles = []),
        (this.recentlyViewedFiles = []),
        (this.currentlyViewedPrs = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pp, t, r);
    }
    static $() {
      return [
        "InvocationContext.IdeState|1 visible_files #0*|2 recently_viewed_files #0*|3 currently_viewed_prs #1*",
        hp,
        wp,
      ];
    }
  };
  hp = class hp extends b {
    constructor(t) {
      super();
      ((this.path = ""), (this.totalLines = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new hp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new hp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new hp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(hp, t, r);
    }
    static $() {
      return [
        "InvocationContext.IdeState.File|1 path 9|2 relative_path 9?|3 cursor_position #0?|4 total_lines 5|5 active_command 9?",
        gp,
      ];
    }
  };
  gp = class gp extends b {
    constructor(t) {
      super();
      ((this.line = 0), (this.text = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new gp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(gp, t, r);
    }
    static $() {
      return ["InvocationContext.IdeState.File.CursorPosition|1 line 5|2 text 9"];
    }
  };
  wp = class wp extends b {
    constructor(t) {
      super();
      ((this.number = 0), (this.url = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new wp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wp, t, r);
    }
    static $() {
      return [
        "InvocationContext.IdeState.ViewedPullRequest|1 number 5|2 url 9|3 title 9?|4 folder_path 9?|5 summary_json 9?|6 description 9?",
      ];
    }
  };
});
var ct = "agent.v1.",
  x,
  ng,
  LS,
  $S,
  RS,
  DB,
  CB,
  UB,
  DS,
  FB,
  yp,
  Zs,
  Jp,
  xp,
  Sp,
  _p,
  Ep,
  Bp,
  qp,
  bp,
  Ip,
  Pp,
  Np,
  Tp,
  vp,
  Ap,
  Gs,
  kp,
  Op,
  Lp,
  $p,
  Rp,
  Br,
  Dp,
  Cp,
  Up,
  Fp,
  Kp,
  Yp,
  jp,
  Hp,
  Wp,
  Xp,
  zp,
  Vp,
  Zp,
  Gp,
  Qp,
  on,
  Mp,
  th,
  CS,
  rh,
  nh,
  an,
  un,
  qr,
  eh,
  Qs,
  sh,
  Ms,
  cn,
  ih,
  oh,
  ln,
  ah,
  mn,
  uh,
  ch,
  lh,
  mh,
  fh,
  dh,
  ti,
  ph,
  hh,
  gh,
  wh,
  ri,
  fn,
  dn,
  ni,
  pn,
  yh,
  Jh,
  xh,
  tt,
  Sh,
  _h,
  Eh,
  US,
  Bh,
  qh,
  bh;
var jg = p(() => {
  E();
  NJ();
  UJ();
  YJ();
  jJ();
  XJ();
  ZJ();
  Ug();
  QJ();
  tx();
  nx();
  ex();
  ox();
  ax();
  ux();
  cx();
  fx();
  dx();
  gx();
  wx();
  yx();
  Ex();
  Ix();
  Tx();
  vx();
  Ax();
  kx();
  Ox();
  Lx();
  Dx();
  Cx();
  Yx();
  jx();
  Hx();
  Wx();
  Xx();
  zx();
  Vx();
  Zx();
  Mx();
  tS();
  rS();
  sS();
  iS();
  oS();
  aS();
  fS();
  pS();
  wS();
  xS();
  SS();
  _S();
  ES();
  bS();
  NS();
  kJ();
  OS();
  B();
  x = class x extends d {
    static get runtime() {
      return f(this, "runtime", n);
    }
    static $p() {
      return ct;
    }
  };
  ((ng = w(
    n,
    ct,
    "AgentMode",
    [
      [0, "UNSPECIFIED"],
      [1, "AGENT"],
      [2, "ASK"],
      [3, "PLAN"],
      [4, "DEBUG"],
      [5, "TRIAGE"],
      [7, "MULTITASK"],
      [8, "CUSTOM"],
    ],
    1,
  )),
    (LS = w(
      n,
      ct,
      "SubagentRunStatus",
      [
        [0, "UNSPECIFIED"],
        [1, "RUNNING"],
        [2, "BACKGROUNDED"],
        [3, "SUCCESS"],
        [4, "ERROR"],
        [5, "ABORTED"],
      ],
      1,
    )),
    ($S = w(
      n,
      ct,
      "SubagentDispatchTool",
      [
        [0, "UNSPECIFIED"],
        [1, "TASK"],
        [2, "CREATE_AGENT"],
        [3, "SEND_TO_AGENT"],
        [4, "CREATE_PROJECT"],
      ],
      1,
    )),
    (RS = w(
      n,
      ct,
      "CustomModeSource",
      [
        [0, "UNSPECIFIED"],
        [1, "AGENT_SKILL"],
        [2, "PLUGIN_SKILL"],
        [3, "REPO_SKILL"],
        [4, "MANAGED_SKILL"],
      ],
      1,
    )),
    (DB = w(
      n,
      ct,
      "SimulatedMsgReason",
      [
        [0, "UNSPECIFIED"],
        [1, "PLAN_EXECUTION"],
        [2, "COMMIT_REMINDER"],
        [3, "BACKGROUND_TASK_COMPLETION"],
        [4, "DIFF_TAB_COMMIT"],
        [5, "DIFF_TAB_COMMIT_AND_PUSH"],
        [6, "DIFF_TAB_PUSH"],
        [7, "DIFF_TAB_CREATE_PR"],
        [8, "DIFF_TAB_FIX_MERGE_CONFLICTS"],
        [9, "USER_SENT_TO_SUBAGENT"],
        [10, "USER_INTERRUPTED_SUBAGENT"],
        [11, "USER_QUEUED_TO_SUBAGENT"],
        [12, "BABYSIT_PR_IN_CLOUD"],
        [13, "CI_PANEL_INVESTIGATE_FAILURE"],
        [14, "MULTITASK"],
        [15, "BUILD_IN_PARALLEL"],
        [16, "MULTITASK_SPLIT_PRS"],
        [17, "APPLY_LOCALLY"],
        [18, "CHECKOUT_BRANCH"],
        [19, "DIFF_TAB_UPDATE_BRANCH"],
        [20, "PR_TAB_BUGBOT_FIX"],
        [22, "RUN_BUGBOT_REVIEW"],
        [23, "RUN_SECURITY_REVIEW"],
        [24, "FSD_APPLY_FINDING"],
        [25, "FSD_UNDO_FINDING"],
        [26, "FSD_START"],
        [27, "FSD_PR_INTERRUPT"],
        [28, "SUBSCRIPTION"],
        [29, "DIFF_TAB_CREATE_BRANCH"],
        [30, "AGENT_STORE_CONFLICT"],
        [31, "GOAL_CONTINUATION"],
        [32, "PROJECT_KICKOFF"],
        [33, "MARKDOWN_PROMPT_BUTTON"],
        [34, "USER_QUICK_ACTION"],
        [35, "INTERACTION_RESPONSE"],
        [36, "DESKTOP_CONTROL"],
      ],
      1,
    )),
    (CB = w(
      n,
      ct,
      "SubscriptionSource",
      [
        [0, "UNSPECIFIED"],
        [1, "SLACK"],
        [2, "GITHUB"],
        [3, "LINEAR"],
        [4, "ORIGIN"],
        [5, "FACTORY"],
      ],
      1,
    )),
    (UB = w(
      n,
      ct,
      "ReplyAudience",
      [
        [0, "UNSPECIFIED"],
        [1, "USER"],
        [2, "AGENT"],
      ],
      1,
    )),
    (DS = w(
      n,
      ct,
      "TurnRunStatus",
      [
        [0, "UNSPECIFIED"],
        [1, "RUNNING"],
        [2, "COMPLETED"],
        [3, "FAILED"],
        [4, "INTERRUPTED"],
      ],
      1,
    )),
    (FB = w(
      n,
      ct,
      "TurnInterruptReason",
      [
        [0, "UNSPECIFIED"],
        [1, "CANCELLED"],
        [2, "MAX_STEPS"],
      ],
      1,
    )));
  yp = class yp extends x {
    constructor(t) {
      super();
      ((this.description = ""),
        (this.prompt = ""),
        (this.attachments = []),
        (this.mode = Uw.UNSPECIFIED),
        (this.respondingToMessageIds = []),
        (this.environment = yn.UNSPECIFIED),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new yp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new yp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new yp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(yp, t, r);
    }
    static $() {
      return [
        "TaskArgs|1 description 9|2 prompt 9|3 subagent_type #0|4 model 9?|5 resume 9?|6 agent_id 9?|7 attachments 9*|8 mode #1|9 responding_to_message_ids 9*|10 environment #2|11 machine #3?",
        Fr,
        Uw,
        yn,
        Zs,
      ];
    }
  };
  Zs = class Zs extends x {
    constructor(t) {
      super();
      ((this.machine = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Zs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zs, t, r);
    }
    static $() {
      return [
        "TargetMachine|1 same_machine #0 machine|2 new_cloud_vm #1 machine|3 self_hosted_worker #2 machine|4 self_hosted_pool #3 machine",
        Jp,
        xp,
        Sp,
        _p,
      ];
    }
  };
  Jp = class Jp extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Jp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Jp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Jp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Jp, t, r);
    }
    static $() {
      return ["SameMachineTarget"];
    }
  };
  xp = class xp extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new xp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xp, t, r);
    }
    static $() {
      return [
        "NewCloudVmTarget|1 environment_build_id 9?|2 base_branch 9?|4 environment_id 9?|5 repo_url 9?",
      ];
    }
  };
  Sp = class Sp extends x {
    constructor(t) {
      super();
      ((this.workerId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Sp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Sp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Sp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Sp, t, r);
    }
    static $() {
      return ["SelfHostedWorkerTarget|1 worker_id 9"];
    }
  };
  _p = class _p extends x {
    constructor(t) {
      super();
      ((this.labels = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _p().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _p().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _p().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_p, t, r);
    }
    static $() {
      return ["SelfHostedPoolTarget|1 pool 9?|2 labels #0*", Ep];
    }
  };
  Ep = class Ep extends x {
    constructor(t) {
      super();
      ((this.key = ""), (this.value = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ep().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ep().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ep().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ep, t, r);
    }
    static $() {
      return ["SelfHostedWorkerLabel|1 key 9|2 value 9"];
    }
  };
  Bp = class Bp extends x {
    constructor(t) {
      super();
      ((this.conversationSteps = []),
        (this.isBackground = !1),
        (this.backgroundReason = Cw.UNSPECIFIED),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bp, t, r);
    }
    static $() {
      return [
        "TaskSuccess|1 conversation_steps #0*|2 agent_id 9?|3 is_background 8|4 duration_ms 4?|5 result_suffix 9?|6 background_reason #1|7 transcript_path 9?",
        Br,
        Cw,
      ];
    }
  };
  qp = class qp extends x {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qp, t, r);
    }
    static $() {
      return ["TaskError|1 error 9"];
    }
  };
  bp = class bp extends x {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new bp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bp, t, r);
    }
    static $() {
      return ["TaskResult|1 success #0 result|2 error #1 result", Bp, qp];
    }
  };
  Ip = class Ip extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ip().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ip().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ip().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ip, t, r);
    }
    static $() {
      return ["TaskToolCall|1 args #0|2 result #1|3 cloud_agent_bc_id 9?", yp, bp];
    }
  };
  Pp = class Pp extends x {
    constructor(t) {
      super();
      ((this.path = ""), (this.branchName = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Pp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Pp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Pp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Pp, t, r);
    }
    static $() {
      return ["SetActiveBranchArgs|1 path 9|2 branch_name 9"];
    }
  };
  Np = class Np extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Np().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Np().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Np().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Np, t, r);
    }
    static $() {
      return ["SetActiveBranchSuccess"];
    }
  };
  Tp = class Tp extends x {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Tp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Tp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Tp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Tp, t, r);
    }
    static $() {
      return ["SetActiveBranchError|1 error 9"];
    }
  };
  vp = class vp extends x {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new vp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new vp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new vp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(vp, t, r);
    }
    static $() {
      return ["SetActiveBranchResult|1 success #0 result|2 error #1 result", Np, Tp];
    }
  };
  Ap = class Ap extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Ap().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ap().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ap().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ap, t, r);
    }
    static $() {
      return ["SetActiveBranchToolCall|1 args #0|2 result #1", Pp, vp];
    }
  };
  Gs = class Gs extends x {
    constructor(t) {
      super();
      ((this.tool = { case: void 0 }), (this.hookAdditionalContexts = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Gs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Gs, t, r);
    }
    static $() {
      return [
        "ToolCall|1 shell_tool_call #0 tool|3 delete_tool_call #1 tool|4 glob_tool_call #2 tool|5 grep_tool_call #3 tool|8 read_tool_call #4 tool|9 update_todos_tool_call #5 tool|10 read_todos_tool_call #6 tool|12 edit_tool_call #7 tool|13 ls_tool_call #8 tool|14 read_lints_tool_call #9 tool|15 mcp_tool_call #10 tool|16 sem_search_tool_call #11 tool|17 create_plan_tool_call #12 tool|18 web_search_tool_call #13 tool|19 task_tool_call #14 tool|20 list_mcp_resources_tool_call #15 tool|21 read_mcp_resource_tool_call #16 tool|22 apply_agent_diff_tool_call #17 tool|23 ask_question_tool_call #18 tool|24 fetch_tool_call #19 tool|25 switch_mode_tool_call #20 tool|28 generate_image_tool_call #21 tool|29 record_screen_tool_call #22 tool|30 computer_use_tool_call #23 tool|31 write_shell_stdin_tool_call #24 tool|32 reflect_tool_call #25 tool|33 setup_vm_environment_tool_call #26 tool|34 truncated_tool_call #27 tool|35 start_grind_execution_tool_call #28 tool|36 start_grind_planning_tool_call #29 tool|37 web_fetch_tool_call #30 tool|38 report_bugfix_results_tool_call #31 tool|39 ai_attribution_tool_call #32 tool|40 pr_management_tool_call #33 tool|41 mcp_auth_tool_call #34 tool|42 await_tool_call #35 tool|43 blame_by_file_path_tool_call #36 tool|44 get_mcp_tools_tool_call #37 tool|45 report_bug_tool_call #38 tool|46 set_active_branch_tool_call #39 tool|48 communicate_update_tool_call #40 tool|49 send_final_summary_tool_call #41 tool|51 replace_env_tool_call #42 tool|52 edit_pr_labels_tool_call #43 tool|53 record_ci_investigation_findings_tool_call #44 tool|55 send_message_tool_call #45 tool|56 fetch_cloud_agent_data_tool_call #46 tool|58 send_to_user_tool_call #47 tool|68 connect_scm_tool_call #48 tool|69 search_conversations_tool_call #49 tool|70 create_goal_tool_call #50 tool|71 update_goal_tool_call #51 tool|73 get_agent_status_tool_call #52 tool|74 send_to_agent_tool_call #53 tool|75 read_agent_transcript_tool_call #54 tool|76 create_agent_tool_call #55 tool|77 stop_agent_tool_call #56 tool|79 write_canvas_tool_call #57 tool|80 read_canvas_tool_call #58 tool|81 generate_video_tool_call #59 tool|82 x_search_tool_call #60 tool|83 get_origin_pr_code_tour_tool_call #61 tool|84 update_origin_pr_code_tour_tool_call #62 tool|85 list_tracked_tasks_tool_call #63 tool|86 create_tracked_tasks_tool_call #64 tool|87 update_tracked_tasks_tool_call #65 tool|88 delete_tracked_tasks_tool_call #66 tool|89 update_tracked_task_statuses_tool_call #67 tool|90 create_project_tool_call #68 tool|91 update_tracked_task_tags_tool_call #69 tool|93 stop_project_updates_tool_call #70 tool|94 start_project_updates_tool_call #71 tool|95 manage_access_tool_call #72 tool|1000 execute_tool_call #73 tool|54 hook_additional_contexts #74*|57 tool_call_id 9?|59 started_at_ms 4?|60 completed_at_ms 4?",
        En,
        bn,
        In,
        Tn,
        An,
        On,
        Ln,
        $n,
        Cn,
        Un,
        Vn,
        te,
        re,
        se,
        Ip,
        oe,
        ae,
        ue,
        me,
        he,
        ge,
        ye,
        Ee,
        qe,
        Pe,
        Ne,
        ve,
        Rp,
        Ae,
        ke,
        Oe,
        Re,
        Ce,
        Ue,
        Fe,
        He,
        We,
        Xe,
        ze,
        Ap,
        Ve,
        Ze,
        Qe,
        Me,
        ts,
        es,
        ss,
        is,
        as,
        ms,
        ds,
        ps,
        gs,
        ws,
        ys,
        Js,
        qs,
        Cs,
        Us,
        Fs,
        Ks,
        Ys,
        Hs,
        vs,
        Os,
        Ls,
        $s,
        Rs,
        xs,
        Ds,
        _s,
        Ss,
        Bs,
        Ws,
        jr,
      ];
    }
  };
  kp = class kp extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new kp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new kp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new kp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(kp, t, r);
    }
    static $() {
      return ["TruncatedToolCallArgs"];
    }
  };
  Op = class Op extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Op().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Op().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Op().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Op, t, r);
    }
    static $() {
      return ["TruncatedToolCallSuccess"];
    }
  };
  Lp = class Lp extends x {
    constructor(t) {
      super();
      ((this.error = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Lp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Lp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Lp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Lp, t, r);
    }
    static $() {
      return ["TruncatedToolCallError|1 error 9"];
    }
  };
  $p = class $p extends x {
    constructor(t) {
      super();
      ((this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new $p().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new $p().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new $p().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals($p, t, r);
    }
    static $() {
      return ["TruncatedToolCallResult|1 success #0 result|2 error #1 result", Op, Lp];
    }
  };
  Rp = class Rp extends x {
    constructor(t) {
      super();
      ((this.originalStepBlobId = new Uint8Array(0)),
        (this.originalStepSizeBytes = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Rp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Rp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Rp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Rp, t, r);
    }
    static $() {
      return [
        "TruncatedToolCall|1 original_step_blob_id 12|2 args #0|3 result #1|4 original_step_size_bytes 13|5 preview #2",
        kp,
        $p,
        Gs,
      ];
    }
  };
  Br = class Br extends x {
    constructor(t) {
      super();
      ((this.message = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Br().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Br().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Br().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Br, t, r);
    }
    static $() {
      return [
        "ConversationStep|1 assistant_message #0 message|2 tool_call #1 message|3 thinking_message #2 message",
        rh,
        Gs,
        nh,
      ];
    }
  };
  Dp = class Dp extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Dp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Dp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Dp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Dp, t, r);
    }
    static $() {
      return ["TriggeringUserInfo|1 auth_id 9?|2 user_id 5?|3 followup_id 9?"];
    }
  };
  Cp = class Cp extends x {
    constructor(t) {
      super();
      ((this.parentToolCallId = ""),
        (this.environment = yn.UNSPECIFIED),
        (this.status = LS.UNSPECIFIED),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Cp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Cp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Cp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Cp, t, r);
    }
    static $() {
      return [
        "SubagentRunState|1 parent_tool_call_id 9|2 subagent_id 9?|3 environment #0|4 status #1|5 title 9?|6 detail 9?|7 transcript_path 9?|8 output_path 9?|9 completed_timestamp_ms 4?|10 completion_reason #2?",
        yn,
        LS,
        PJ,
      ];
    }
  };
  Up = class Up extends x {
    constructor(t) {
      super();
      ((this.stepIndex = 0),
        (this.toolCallId = ""),
        (this.tool = $S.UNSPECIFIED),
        (this.backgrounded = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Up().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Up().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Up().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Up, t, r);
    }
    static $() {
      return ["SubagentDispatchStep|1 step_index 13|2 tool_call_id 9|3 tool #0|4 backgrounded 8", $S];
    }
  };
  Fp = class Fp extends x {
    constructor(t) {
      super();
      ((this.id = ""), (this.label = ""), (this.source = RS.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Fp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Fp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Fp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Fp, t, r);
    }
    static $() {
      return [
        "SubmittedCustomMode|1 id 9|2 label 9|5 source #0|6 source_path 9?|7 source_hash 9?|10 managed_skill_id 9?|11 plugin_id 9?|12 plugin_snapshot_token 9?",
        RS,
      ];
    }
  };
  Kp = class Kp extends x {
    constructor(t) {
      super();
      ((this.id = ""), (this.label = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Kp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Kp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Kp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Kp, t, r);
    }
    static $() {
      return ["SubmittedExitedCustomMode|1 id 9|2 label 9"];
    }
  };
  Yp = class Yp extends x {
    constructor(t) {
      super();
      ((this.nextMode = ng.UNSPECIFIED), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Yp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Yp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Yp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Yp, t, r);
    }
    static $() {
      return ["CustomModeExitIntent|1 next_mode #0|2 exited_mode #1", ng, Kp];
    }
  };
  jp = class jp extends x {
    constructor(t) {
      super();
      ((this.intent = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new jp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new jp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new jp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(jp, t, r);
    }
    static $() {
      return ["CustomModeIntent|1 enter #0 intent|2 exit #1 intent", Fp, Yp];
    }
  };
  Hp = class Hp extends x {
    constructor(t) {
      super();
      ((this.interactionId = ""), (this.skippedQuestionIds = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Hp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Hp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Hp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Hp, t, r);
    }
    static $() {
      return [
        "InteractionResponseMetadata|1 interaction_id 9|2 response #0?|3 skipped_question_ids 9*",
        qh,
      ];
    }
  };
  Wp = class Wp extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Wp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Wp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Wp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Wp, t, r);
    }
    static $() {
      return [
        "SubscriptionEventDisplay|1 display_label 9?|2 resource_url 9?|3 subscription_id 9?|5 headline_action 9?|6 headline_subject 9?",
      ];
    }
  };
  Xp = class Xp extends x {
    constructor(t) {
      super();
      ((this.sideChatBcId = ""), (this.counterpartLabel = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Xp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Xp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Xp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Xp, t, r);
    }
    static $() {
      return [
        "PeerSideChatMessage|1 side_chat_bc_id 9|2 counterpart_label 9|3 counterpart_root_bc_id 9?",
      ];
    }
  };
  zp = class zp extends x {
    constructor(t) {
      super();
      ((this.planId = ""), (this.planTitle = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new zp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new zp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new zp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(zp, t, r);
    }
    static $() {
      return ["ExecutePlanInfo|1 plan_id 9|2 plan_title 9"];
    }
  };
  Vp = class Vp extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Vp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Vp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Vp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Vp, t, r);
    }
    static $() {
      return [
        "ProjectDetails|1 name 9?|2 subagent #0?|3 side_chat #1?|4 init_description 9?|5 local #2?",
        Gp,
        Qp,
        Zp,
      ];
    }
  };
  Zp = class Zp extends x {
    constructor(t) {
      super();
      ((this.projectId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Zp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Zp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Zp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Zp, t, r);
    }
    static $() {
      return ["LocalProjectDetails|1 project_id 9"];
    }
  };
  Gp = class Gp extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Gp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Gp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Gp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Gp, t, r);
    }
    static $() {
      return ["ProjectSubagentDetails|2 store_dir 9?"];
    }
  };
  Qp = class Qp extends x {
    constructor(t) {
      super();
      ((this.storeDir = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qp, t, r);
    }
    static $() {
      return ["ProjectSideChatDetails|1 store_dir 9"];
    }
  };
  on = class on extends x {
    constructor(t) {
      super();
      ((this.text = ""),
        (this.messageId = ""),
        (this.mode = ng.UNSPECIFIED),
        (this.conversationStateBlobId = new Uint8Array(0)),
        (this.hookAdditionalContexts = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new on().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new on().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new on().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(on, t, r);
    }
    static $() {
      return [
        "UserMessage|1 text 9|2 message_id 9|3 selected_context #0?|4 mode #1|5 is_simulated_msg 8?|6 best_of_n_group_id 9?|7 try_use_best_of_n_promotion 8?|8 rich_text 9?|9 simulated_msg_reason #2?|10 conversation_state_blob_id 12|11 subagent_system_reminder 9?|13 triggering_user_info #3?|14 execute_plan_info #4?|15 simulated_message_metadata #5?|16 prompt_reference_id 9?|17 thread_id 9?|18 text_blob_id 12?|19 rich_text_blob_id 12?|21 hook_additional_contexts #6*|22 custom_mode_intent #7?|23 project_details #8?|24 turn_steer 8?|25 started_at_ms 4?|26 completed_at_ms 4?|27 sent_by_agent_id 9?|28 sent_by_voice_call 8?|29 sender #9?|30 forked_context 9?|31 reply_to 9?|32 reply_audience #10?|33 reply_to_tool_call_id 9?|34 during_voice_call 8?|35 inherits_voice_call 8?|36 voice_calls_read_utterances 8?|37 summarized_tool_call_id 9?|38 sender_time_zone 9?|39 reply_quote 9?|40 system_written_kickoff 8?",
        Vs,
        ng,
        DB,
        Dp,
        zp,
        Mp,
        jr,
        jp,
        Vp,
        th,
        UB,
      ];
    }
  };
  Mp = class Mp extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new Mp().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Mp().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Mp().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Mp, t, r);
    }
    static $() {
      return [
        "UserMessage.SimulatedMessageMetadata|1 title 9?|2 task_id 9?|3 fsd_finding_action 9?|4 url 9?|5 subscription_source #0?|6 subscription_event_display #1?|7 interaction_response #2?|8 tool_call_id 9?|9 peer_side_chat #3?",
        CB,
        Wp,
        Hp,
        Xp,
      ];
    }
  };
  th = class th extends x {
    constructor(t) {
      super();
      ((this.kind = CS.UNSPECIFIED),
        (this.id = ""),
        (this.displayName = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new th().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new th().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new th().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(th, t, r);
    }
    static $() {
      return ["MessageSender|1 kind #0|2 id 9|3 display_name 9", CS];
    }
  };
  CS = w(
    n,
    ct,
    "MessageSender.Kind",
    [
      [0, "UNSPECIFIED"],
      [1, "AGENT"],
      [2, "VOICE_CALL"],
      [3, "MAIN_BOT"],
      [4, "PROJECT"],
      [5, "PROJECT_SLACK"],
      [6, "PROJECT_TEAMMATE"],
    ],
    1,
  );
  rh = class rh extends x {
    constructor(t) {
      super();
      ((this.text = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new rh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new rh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new rh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(rh, t, r);
    }
    static $() {
      return ["AssistantMessage|1 text 9|2 started_at_ms 4?|3 completed_at_ms 4?"];
    }
  };
  nh = class nh extends x {
    constructor(t) {
      super();
      ((this.text = ""), (this.durationMs = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new nh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new nh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new nh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(nh, t, r);
    }
    static $() {
      return [
        "ThinkingMessage|1 text 9|2 duration_ms 13|3 started_at_ms 4?|4 completed_at_ms 4?|5 narration 8?",
      ];
    }
  };
  an = class an extends x {
    constructor(t) {
      super();
      ((this.command = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new an().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new an().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new an().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(an, t, r);
    }
    static $() {
      return ["ShellCommand|1 command 9"];
    }
  };
  un = class un extends x {
    constructor(t) {
      super();
      ((this.stdout = ""), (this.stderr = ""), (this.exitCode = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new un().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new un().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new un().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(un, t, r);
    }
    static $() {
      return ["ShellOutput|1 stdout 9|2 stderr 9|3 exit_code 5"];
    }
  };
  qr = class qr extends x {
    constructor(t) {
      super();
      ((this.turn = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qr().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qr().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qr().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qr, t, r);
    }
    static $() {
      return [
        "ConversationTurn|1 agent_conversation_turn #0 turn|2 shell_conversation_turn #1 turn",
        cn,
        ln,
      ];
    }
  };
  eh = class eh extends x {
    constructor(t) {
      super();
      ((this.plan = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new eh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new eh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new eh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(eh, t, r);
    }
    static $() {
      return ["ConversationPlan|1 plan 9"];
    }
  };
  Qs = class Qs extends x {
    constructor(t) {
      super();
      ((this.id = ""), (this.path = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Qs().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Qs().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Qs().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Qs, t, r);
    }
    static $() {
      return ["PlanRegistryEntry|1 id 9|2 path 9"];
    }
  };
  sh = class sh extends x {
    constructor(t) {
      super();
      ((this.conversationId = ""),
        (this.goalId = ""),
        (this.objective = ""),
        (this.status = hs.UNSPECIFIED),
        (this.idleContinuationsWithoutToolCalls = 0),
        (this.continuationCount = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new sh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new sh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new sh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(sh, t, r);
    }
    static $() {
      return [
        "GoalState|1 conversation_id 9|2 goal_id 9|3 objective 9|4 status #0|5 idle_continuations_without_tool_calls 13|6 active_duration_ms 4?|7 last_accrued_at_ms 4?|8 continuation_count 13|9 agent_session_id 9?|11 context_tokens_added 3?",
        hs,
      ];
    }
  };
  Ms = class Ms extends x {
    constructor(t) {
      super();
      ((this.turn = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Ms().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Ms().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Ms().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Ms, t, r);
    }
    static $() {
      return [
        "ConversationTurnStructure|1 agent_conversation_turn #0 turn|2 shell_conversation_turn #1 turn",
        ih,
        ah,
      ];
    }
  };
  cn = class cn extends x {
    constructor(t) {
      super();
      ((this.steps = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new cn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new cn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new cn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(cn, t, r);
    }
    static $() {
      return ["AgentConversationTurn|1 user_message #0|2 steps #1*|3 request_id 9?", on, Br];
    }
  };
  ih = class ih extends x {
    constructor(t) {
      super();
      ((this.userMessage = new Uint8Array(0)),
        (this.steps = []),
        (this.sendMessageStepIndices = []),
        (this.subagentDispatchSteps = []),
        (this.dynamicToolNames = []),
        (this.longReasoningReminderExposureLogged = !1),
        (this.assistantTextStepIndices = []),
        (this.appSecretsRequestStepIndices = []),
        (this.preferenceChangeStepIndices = []),
        (this.unfoldedStepIndices = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ih().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ih().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ih().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ih, t, r);
    }
    static $() {
      return [
        "AgentConversationTurnStructure|1 user_message 12|2 steps 12*|3 request_id 9?|4 encrypted_model 9?|5 dynamic_tool_count 13?|6 send_message_step_indices 13*|7 routed_model_display_name 9?|8 subagent_dispatch_steps #0*|9 dynamic_tool_names 9*|10 user_message_id 9?|11 long_reasoning_reminder #1?|12 long_reasoning_reminder_exposure_logged 8|13 assistant_text_step_indices 13*|14 assistant_text_steps_recorded 8?|15 app_secrets_request_step_indices 13*|16 preference_change_step_indices 13*|17 run #2?|18 thread_id 9?|19 unfolded_step_indices 13*",
        Up,
        oh,
        ri,
      ];
    }
  };
  oh = class oh extends x {
    constructor(t) {
      super();
      ((this.remainingDelayCalls = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new oh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new oh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new oh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(oh, t, r);
    }
    static $() {
      return ["LongReasoningReminderState|1 remaining_delay_calls 13"];
    }
  };
  ln = class ln extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ln().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ln().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ln().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ln, t, r);
    }
    static $() {
      return ["ShellConversationTurn|1 shell_command #0|2 shell_output #1", an, un];
    }
  };
  ah = class ah extends x {
    constructor(t) {
      super();
      ((this.shellCommand = new Uint8Array(0)),
        (this.shellOutput = new Uint8Array(0)),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ah().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ah().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ah().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ah, t, r);
    }
    static $() {
      return ["ShellConversationTurnStructure|1 shell_command 12|2 shell_output 12"];
    }
  };
  mn = class mn extends x {
    constructor(t) {
      super();
      ((this.summary = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new mn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(mn, t, r);
    }
    static $() {
      return ["ConversationSummary|1 summary 9"];
    }
  };
  uh = class uh extends x {
    constructor(t) {
      super();
      ((this.summarizedMessages = []),
        (this.summary = ""),
        (this.windowTail = 0),
        (this.summaryMessage = new Uint8Array(0)),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new uh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new uh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new uh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(uh, t, r);
    }
    static $() {
      return [
        "ConversationSummaryArchive|1 summarized_messages 12*|2 summary 9|3 window_tail 13|4 summary_message 12",
      ];
    }
  };
  ch = class ch extends x {
    constructor(t) {
      super();
      ((this.id = ""), (this.label = ""), (this.estimatedTokens = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ch().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ch().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ch().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ch, t, r);
    }
    static $() {
      return [
        "PromptTokenBreakdownCategory|1 id 9|2 label 9|3 estimated_tokens 13|4 character_count 13?",
      ];
    }
  };
  lh = class lh extends x {
    constructor(t) {
      super();
      ((this.totalUsedTokens = 0),
        (this.maxTokens = 0),
        (this.categories = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new lh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new lh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new lh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(lh, t, r);
    }
    static $() {
      return [
        "PromptTokenBreakdownSnapshot|1 total_used_tokens 13|2 max_tokens 13|3 categories #0*",
        ch,
      ];
    }
  };
  mh = class mh extends x {
    constructor(t) {
      super();
      ((this.sourceType = ""),
        (this.messageIndex = 0),
        (this.contentPath = ""),
        (this.startOffset = 0),
        (this.endOffset = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new mh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new mh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new mh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(mh, t, r);
    }
    static $() {
      return [
        "PromptContextSourceRef|1 source_type 9|3 message_index 13|4 content_path 9|5 start_offset 13|6 end_offset 13",
      ];
    }
  };
  fh = class fh extends x {
    constructor(t) {
      super();
      ((this.id = ""),
        (this.kind = ""),
        (this.label = ""),
        (this.categoryId = ""),
        (this.estimatedTokens = 0),
        (this.characterCount = 0),
        (this.contentAvailable = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fh, t, r);
    }
    static $() {
      return [
        "PromptContextNode|1 id 9|2 parent_id 9?|3 kind 9|4 label 9|5 category_id 9|6 estimated_tokens 13|7 character_count 13|9 content_available 8|11 source #0?|12 inline_content 9?",
        mh,
      ];
    }
  };
  dh = class dh extends x {
    constructor(t) {
      super();
      ((this.schemaVersion = 0), (this.nodes = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new dh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new dh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new dh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(dh, t, r);
    }
    static $() {
      return ["PromptContextUsageTree|1 schema_version 13|2 nodes #0*", fh];
    }
  };
  ti = class ti extends x {
    constructor(t) {
      super();
      ((this.usedTokens = 0), (this.maxTokens = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ti().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ti().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ti().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ti, t, r);
    }
    static $() {
      return [
        "ConversationTokenDetails|1 used_tokens 13|2 max_tokens 13|3 breakdown #0?|4 prompt_context_usage_tree #1?",
        lh,
        dh,
      ];
    }
  };
  ph = class ph extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new ph().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ph().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ph().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ph, t, r);
    }
    static $() {
      return ["FileState|1 content 9?|2 initial_content 9?"];
    }
  };
  hh = class hh extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new hh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new hh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new hh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(hh, t, r);
    }
    static $() {
      return ["FileStateStructure|1 content 12?|2 initial_content 12?"];
    }
  };
  gh = class gh extends x {
    constructor(t) {
      super();
      ((this.durationMs = S.zero), (this.timestampMs = S.zero), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new gh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new gh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new gh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(gh, t, r);
    }
    static $() {
      return ["StepTiming|1 duration_ms 4|2 timestamp_ms 4"];
    }
  };
  wh = class wh extends x {
    constructor(t) {
      super();
      ((this.completedTurnCountCapped = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new wh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new wh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new wh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(wh, t, r);
    }
    static $() {
      return [
        "TurnTelemetryState|1 completed_turn_count_capped 13|2 last_completed_turn_timestamp_ms 4?|3 last_non_sharing_commit_timestamp_ms 4?|4 privacy_recorded_since_ms 4?|5 privacy_recorded_root_prompt_count 13?|6 privacy_recorded_root_prompt_tail 4?",
      ];
    }
  };
  ri = class ri extends x {
    constructor(t) {
      super();
      ((this.runId = ""),
        (this.status = DS.UNSPECIFIED),
        (this.startedAtMs = S.zero),
        (this.attemptCount = 0),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ri().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ri().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ri().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ri, t, r);
    }
    static $() {
      return [
        "TurnRunRecord|1 run_id 9|2 status #0|3 started_at_ms 4|4 finished_at_ms 4?|5 attempt_count 13|6 interrupt_reason #1?",
        DS,
        FB,
      ];
    }
  };
  fn = class fn extends x {
    constructor(t) {
      super();
      ((this.rootPromptMessagesJson = []),
        (this.turns = []),
        (this.todos = []),
        (this.pendingToolCalls = []),
        (this.fileStates = {}),
        (this.summaryArchives = []),
        (this.plans = {}),
        (this.communicateUpdateHistory = []),
        (this.communicateUpdateStatesByParentToolCallId = {}),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new fn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new fn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new fn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(fn, t, r);
    }
    static $() {
      return [
        "ConversationState|1 root_prompt_messages_json 9*|8 turns #0*|3 todos #1*|4 pending_tool_calls 9*|5 token_details #2|6 summary #3?|7 plan #4?|9 summary_archive #5?|10 file_states 9,#6|11 summary_archives #5*|12 plans 9,#7|13 communicate_update_history #8*|14 communicate_update_final_summary 9?|15 communicate_update_completed_subtitle 9?|16 communicate_update_states_by_parent_tool_call_id 9,#9",
        qr,
        W,
        ti,
        mn,
        eh,
        uh,
        ph,
        Qs,
        dn,
        ni,
      ];
    }
  };
  dn = class dn extends x {
    constructor(t) {
      super();
      ((this.step = ""), (this.messageIndex = 0), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new dn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new dn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new dn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(dn, t, r);
    }
    static $() {
      return ["CommunicateUpdateHistoryEntry|1 step 9|3 message_index 13"];
    }
  };
  ni = class ni extends x {
    constructor(t) {
      super();
      ((this.history = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new ni().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new ni().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new ni().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(ni, t, r);
    }
    static $() {
      return ["CommunicateUpdateTurnState|1 history #0*|2 final_summary 9?|3 completed_subtitle 9?", dn];
    }
  };
  pn = class pn extends x {
    constructor(t) {
      super();
      ((this.createdTimestampMs = S.zero),
        (this.lastUsedTimestampMs = S.zero),
        (this.environment = yn.UNSPECIFIED),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new pn().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new pn().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new pn().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(pn, t, r);
    }
    static $() {
      return [
        "SubagentPersistedState|1 conversation_state #0|2 created_timestamp_ms 4|3 last_used_timestamp_ms 4|4 subagent_type #1|5 model_id 9?|6 environment #2|7 cloud_subagent #3?|8 first_class_bc_id 9?|9 cloud_requested_environment_build_id 9?|10 machine #4?|11 attached_video_unavailable #5?",
        tt,
        Fr,
        yn,
        Jh,
        Zs,
        yh,
      ];
    }
  };
  yh = class yh extends x {
    constructor(t) {
      super();
      ((this.videoPaths = []), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new yh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new yh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new yh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(yh, t, r);
    }
    static $() {
      return ["AttachedVideoUnavailable|1 video_paths 9*"];
    }
  };
  Jh = class Jh extends x {
    constructor(t) {
      super();
      ((this.bcId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Jh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Jh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Jh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Jh, t, r);
    }
    static $() {
      return ["CloudSubagentReference|1 bc_id 9|2 transcript_path 9?"];
    }
  };
  xh = class xh extends x {
    constructor(t) {
      super();
      ((this.repoPath = ""), (this.branchName = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new xh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new xh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new xh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(xh, t, r);
    }
    static $() {
      return ["TrackedGitRepo|1 repo_path 9|2 branch_name 9"];
    }
  };
  tt = class tt extends x {
    constructor(t) {
      super();
      ((this.rootPromptMessagesJson = []),
        (this.turns = []),
        (this.todos = []),
        (this.pendingToolCalls = []),
        (this.previousWorkspaceUris = []),
        (this.fileStates = {}),
        (this.fileStatesV2 = {}),
        (this.summaryArchives = []),
        (this.turnTimings = []),
        (this.subagentStates = {}),
        (this.selfSummaryCount = 0),
        (this.readPaths = []),
        (this.plans = {}),
        (this.trackedGitRepoBranches = []),
        (this.communicateUpdateHistory = []),
        (this.subagentThreads = {}),
        (this.communicateUpdateStatesByParentToolCallId = {}),
        (this.subagentRunsByParentToolCallId = {}),
        (this.subagentStateRefs = {}),
        (this.completedAskQuestionToolCallIds = []),
        (this.durableSkillBlocks = []),
        (this.recentUserMessageIds = []),
        (this.mentionedAgentIds = []),
        (this.voiceCallUtterances = []),
        (this.voiceCallTimeTaskIds = []),
        (this.writesVoiceCallUtterances = !1),
        (this.threadSummaries = {}),
        (this.recentThreadReplies = []),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new tt().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new tt().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new tt().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(tt, t, r);
    }
    static $() {
      return [
        "ConversationStateStructure|1 root_prompt_messages_json 12*|8 turns 12*|3 todos 12*|4 pending_tool_calls 9*|5 token_details #0|6 summary 12?|7 plan 12?|9 previous_workspace_uris 9*|10 mode #1?|11 summary_archive 12?|12 file_states 9,12|15 file_states_v2 9,#2|13 summary_archives 12*|14 turn_timings #3*|16 subagent_states 9,#4|17 self_summary_count 13|18 read_paths 9*|19 active_branch_name 9?|20 plans 9,#5|21 tracked_git_repo_branches #6*|22 agent_type 9?|23 communicate_update_history #7*|24 subagent_threads 9,9|25 communicate_update_final_summary 9?|28 communicate_update_completed_subtitle 9?|29 communicate_update_states_by_parent_tool_call_id 9,#8|30 subagent_runs_by_parent_tool_call_id 9,#9|26 conversation_started_timestamp_ms 4?|27 conversation_started_time_zone 9?|31 subagent_state_refs 9,12|32 goal_state #10?|33 is_root_project_conversation 8?|34 completed_ask_question_tool_call_ids 9*|35 durable_skill_blocks 9*|36 durable_custom_mode_id 9?|37 message_count_at_last_compaction 13?|38 recent_user_message_ids 9*|39 recent_user_message_ids_older_turn_count 13?|40 turn_telemetry #11?|42 mentioned_agent_ids 9*|43 voice_call_utterances #12*|44 voice_call_pending_answer #13?|45 voice_call_time_task_ids 9*|46 writes_voice_call_utterances 8|47 voice_calls_read_utterances 8?|49 user_time_zone 9?|50 project_coordinator_system_section 9?|51 project_coordinator_system_section_communication_rules 8?|52 last_run #14?|53 thread_summaries 9,#15|54 recent_thread_replies #16*|55 turns_cleared 8?|56 project_prompt_turn_count 13?",
        ti,
        ng,
        hh,
        gh,
        pn,
        Qs,
        xh,
        dn,
        ni,
        Cp,
        sh,
        wh,
        Eh,
        Bh,
        ri,
        _h,
        Sh,
      ];
    }
  };
  Sh = class Sh extends x {
    constructor(t) {
      super();
      ((this.messageId = ""), (this.rootId = ""), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Sh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Sh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Sh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Sh, t, r);
    }
    static $() {
      return ["ThreadReply|1 message_id 9|2 root_id 9"];
    }
  };
  _h = class _h extends x {
    constructor(t) {
      super();
      ((this.replyCount = 0),
        (this.lastReplyAtMs = S.zero),
        (this.preview = ""),
        (this.participantIds = []),
        (this.createdAtMs = S.zero),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new _h().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new _h().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new _h().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(_h, t, r);
    }
    static $() {
      return [
        "ThreadSummary|1 reply_count 13|2 last_reply_at_ms 4|3 preview 9|4 participant_ids 9*|5 created_at_ms 4",
      ];
    }
  };
  Eh = class Eh extends x {
    constructor(t) {
      super();
      ((this.id = ""),
        (this.kind = US.UNSPECIFIED),
        (this.text = ""),
        (this.answersMessageIds = []),
        (this.failed = !1),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Eh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Eh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Eh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Eh, t, r);
    }
    static $() {
      return ["VoiceCallUtterance|1 id 9|2 kind #0|3 text 9|4 answers_message_ids 9*|5 failed 8", US];
    }
  };
  US = w(
    n,
    ct,
    "VoiceCallUtterance.Kind",
    [
      [0, "UNSPECIFIED"],
      [1, "SEND"],
      [2, "TERMINAL"],
    ],
    1,
  );
  Bh = class Bh extends x {
    constructor(t) {
      super();
      ((this.messageIds = []),
        (this.readsUtterances = !1),
        (this.endedOnSend = !1),
        (this.reopenedTerminalId = ""),
        n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new Bh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new Bh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new Bh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(Bh, t, r);
    }
    static $() {
      return [
        "VoiceCallPendingAnswer|1 message_ids 9*|2 reads_utterances 8|3 ended_on_send 8|4 reopened_terminal_id 9",
      ];
    }
  };
  qh = class qh extends x {
    constructor(t) {
      super();
      ((this.id = 0), (this.result = { case: void 0 }), n.util.initPartial(t, this));
    }
    static fromBinary(t, r) {
      return new qh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new qh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new qh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(qh, t, r);
    }
    static $() {
      return [
        "InteractionResponse|1 id 13|2 web_search_request_response #0 result|3 ask_question_interaction_response #1 result|4 switch_mode_request_response #2 result|7 create_plan_request_response #3 result|8 setup_vm_environment_result #4 result|9 web_fetch_request_response #5 result|10 pr_management_result #6 result|11 mcp_auth_request_response #7 result|12 generate_image_request_response #8 result|13 replace_env_result #9 result|14 connect_scm_request_response #10 result|15 send_message_reply_response #11 result",
        ie,
        bh,
        we,
        ee,
        Zr,
        Le,
        Gr,
        Ke,
        Je,
        Mr,
        us,
        ns,
      ];
    }
  };
  bh = class bh extends x {
    constructor(t) {
      super();
      n.util.initPartial(t, this);
    }
    static fromBinary(t, r) {
      return new bh().fromBinary(t, r);
    }
    static fromJson(t, r) {
      return new bh().fromJson(t, r);
    }
    static fromJsonString(t, r) {
      return new bh().fromJsonString(t, r);
    }
    static equals(t, r) {
      return n.util.equals(bh, t, r);
    }
    static $() {
      return ["AskQuestionInteractionResponse|1 result #0", zr];
    }
  };
});
class Ih {}
function KB({ array: t, selector: r, max: e, settleRejections: s, onSettled: i }) {
  let o = Math.min(t.length, e >= 1 ? e : 1);
  return new Promise((a, u) => {
    let l = 0,
      g = 0,
      y = !1,
      _ = (P) => {
        ((y = !0), u(P));
      },
      q = () => {
        while (!y && g < o && l < t.length) {
          let P = l++,
            I;
          try {
            I = Promise.resolve(r(t[P]));
          } catch (D) {
            _(D);
            return;
          }
          (g++,
            I.then(
              (D) => {
                if ((g--, y)) return;
                (i(P, { status: "fulfilled", value: D }), q());
              },
              (D) => {
                if ((g--, y)) return;
                if (!s) {
                  _(D);
                  return;
                }
                (i(P, { status: "rejected", reason: D }), q());
              },
            ));
        }
        if (!y && g === 0 && l === t.length) a();
      };
    q();
  });
}
async function Zw(t, r, e) {
  let { max: s = 4 } = e ?? {},
    i = [];
  return (
    await KB({
      array: t,
      selector: r,
      max: s,
      settleRejections: !1,
      onSettled: (o, a) => {
        if (a.status === "fulfilled") i[o] = a.value;
      },
    }),
    i
  );
}
var FS = () => {};
import { randomUUID as YB } from "crypto";
import { closeSync as jB, openSync as HB, readSync as WB } from "fs";
function zB(t) {
  if (KS) return;
  try {
    if (Ph === void 0) Ph = HB(XB, "r");
    let r = Buffer.alloc(t),
      e = 0;
    while (e < t) {
      let s = WB(Ph, r, e, t - e, null);
      if (s <= 0) return;
      e += s;
    }
    return r;
  } catch {
    if (((KS = !0), Ph !== void 0)) {
      try {
        jB(Ph);
      } catch {}
      Ph = void 0;
    }
    return;
  }
}
function VB(t) {
  let r = t[6] ?? 0,
    e = t[8] ?? 0;
  ((t[6] = (r & 15) | 64), (t[8] = (e & 63) | 128));
  let s = t.toString("hex");
  return `${s.slice(0, 8)}-${s.slice(8, 12)}-${s.slice(12, 16)}-${s.slice(16, 20)}-${s.slice(20)}`;
}
function Hg() {
  let t = zB(16);
  if (t === void 0) return YB({ disableEntropyCache: !0 });
  return VB(t);
}
var XB = "/dev/urandom",
  Ph,
  KS = !1;
var YS = () => {};
function jS(t) {
  return t
    .replace(/[^a-zA-Z0-9]/g, "-")
    .replace(/-+/g, "-")
    .replace(/^-+|-+$/g, "");
}
function ZB(t) {
  return /^[A-Za-z]:[\\/]/.test(t) || t.startsWith("\\\\") || t.startsWith("//");
}
function GB(t, ...r) {
  if (!ZB(t)) return [t.replace(/\/+$/, ""), ...r].join("/");
  let s = t.replace(/\//g, "\\").replace(/\\+$/, ""),
    i = r.map((o) => o.replace(/\//g, "\\"));
  if (s.length === 0) return ["", "", ...i].join("\\");
  return [s, ...i].join("\\");
}
function Gw(t, r) {
  return GB(t, ".cursor", "projects", jS(r));
}
var Nh = p(() => {
  FS();
  YS();
});
var VK, QB, ZK;
var HS = p(() => {
  ((VK = Array.from({ length: 256 }, (t, r) => r.toString(16).padStart(2, "0"))),
    (QB = new Uint8Array(1024)),
    (ZK = QB.length));
});
function Yt(t, r) {
  return { symbol: t, defaultValue: r };
}
function Wg(t) {
  let r = new AbortController();
  if (t.aborted)
    return (
      r.abort(t.reason),
      {
        signal: r.signal,
        abort(s) {
          r.abort(s);
        },
        unlink() {},
      }
    );
  let e = () => r.abort(t.reason);
  return (
    t.addEventListener("abort", e, { once: !0 }),
    {
      signal: r.signal,
      abort(s) {
        (t.removeEventListener("abort", e), r.abort(s));
      },
      unlink() {
        t.removeEventListener("abort", e);
      },
    }
  );
}
class br {
  values;
  signal;
  parent;
  name;
  constructor(t, r, e, s) {
    if (((this.parent = t), (this.values = e || new Map()), (this.name = s), r)) this.signal = r;
    else if (t) this.signal = t.signal;
    else this.signal = new AbortController().signal;
  }
  get canceled() {
    return this.signal.aborted;
  }
  get reason() {
    return this.signal.reason;
  }
  get(t) {
    if (this.values.has(t.symbol)) return this.values.get(t.symbol);
    if (this.parent) return this.parent.get(t);
    return t.defaultValue;
  }
  with(t, r) {
    let e = new Map(this.values);
    return (e.set(t.symbol, r), new br(this, void 0, e));
  }
  withCancel() {
    let t = Wg(this.signal);
    return [new br(this, t.signal), (e) => t.abort(e)];
  }
  withUnlinkableCancel() {
    let t = Wg(this.signal);
    return [new br(this, t.signal), (e) => t.abort(e), () => t.unlink()];
  }
  withTimeout(t) {
    let r = Wg(this.signal),
      e = new br(this, r.signal),
      s = setTimeout(() => {
        r.abort(Error("context deadline exceeded"));
      }, t);
    return (
      r.signal.addEventListener(
        "abort",
        () => {
          clearTimeout(s);
        },
        { once: !0 },
      ),
      e
    );
  }
  withDeadline(t) {
    let r = t.getTime() - Date.now();
    if (r <= 0) {
      let e = Wg(this.signal);
      return (e.abort(Error("context deadline exceeded")), new br(this, e.signal));
    }
    return this.withTimeout(r);
  }
  withTimeoutAndCancel(t) {
    let [r, e] = this.withCancel();
    return [r.withTimeout(t), e];
  }
  withName(t) {
    return new br(this, void 0, void 0, t);
  }
  withDetached() {
    return new br(this, new AbortController().signal);
  }
  getParent() {
    return this.parent;
  }
  getPath() {
    return MB(this);
  }
}
function MB(t) {
  let r = [],
    e = t;
  while (e) {
    if (e.name) r.unshift(e.name);
    e = e.getParent();
  }
  return r;
}
function Ir() {
  return new br();
}
function i1(t) {
  if (typeof t === "boolean") return t;
  if (typeof process > "u") return !1;
  let r = process.env ?? {};
  if ("NO_COLOR" in r) return !1;
  if (r.TERM === "dumb") return !1;
  let e = r.FORCE_COLOR;
  if (e === "1" || e === "true") return !0;
  if (e === "0") return !1;
  return process.stdout?.isTTY ?? !1;
}
function o1(t) {
  let e = (P) => (I) => (t ? `\x1B[${P.join(";")}m${I}\x1B[0m` : I),
    s = e([2]),
    i = e([90]),
    o = e([31]),
    a = e([32]),
    u = e([33]),
    l = e([34]),
    g = e([35]),
    y = e([36]),
    _ = e([1]),
    q = e([1, 31]);
  return {
    dim: s,
    gray: i,
    red: o,
    green: a,
    yellow: u,
    blue: l,
    magenta: g,
    cyan: y,
    bold: _,
    level: (P, I) => {
      switch (P) {
        case "debug":
          return g(I);
        case "info":
          return l(I);
        case "warn":
          return u(I);
        case "error":
          return q(I);
        default:
          return P;
      }
    },
  };
}
function a1(t) {
  return {
    indent: " ".repeat(t.indent ?? t1),
    maxDepth: t.maxDepth ?? r1,
    maxEntries: t.maxEntries ?? n1,
    maxArrayLength: t.maxArrayLength ?? e1,
    maxStringLength: t.maxStringLength ?? s1,
    includeTimestamp: t.includeTimestamp ?? !0,
    timestampFormat: t.timestampFormat ?? "time",
    includeContextPath: t.includeContextPath ?? !0,
    inlineSerializer: t.inlineSerializer,
  };
}
function u1(t, r) {
  let e = t.toISOString();
  return r === "date-time" ? e : e.slice(11, 23);
}
function WS(t) {
  return typeof t === "object" && t !== null && "getPath" in t && typeof t.getPath === "function";
}
function Qw(t) {
  if (typeof t !== "object" || t === null) return !1;
  return "message" in t || "stack" in t || "name" in t || "cause" in t;
}
function c1(t) {
  return (
    typeof t === "object" &&
    t !== null &&
    "kind" in t &&
    t.kind === "summary" &&
    "summary" in t &&
    typeof t.summary === "string"
  );
}
function l1(t, r) {
  if (t.length <= r) return t;
  return `${t.slice(0, r)}...`;
}
function m1(t, r, e, s) {
  if (!r.inlineSerializer) return t;
  try {
    let i = r.inlineSerializer(t, { path: e, depth: s });
    return i === void 0 ? t : i;
  } catch {
    return t;
  }
}
function hn(t, r, e, s, i, o) {
  let a = m1(t, r, o, s);
  if (c1(a)) return e.dim(`<${a.summary}>`);
  if (((t = a), t === null)) return e.gray("null");
  if (t === void 0) return e.gray("undefined");
  if (typeof t === "string") {
    let u = l1(t, r.maxStringLength);
    return e.green(JSON.stringify(u));
  }
  if (typeof t === "number") return e.yellow(String(t));
  if (typeof t === "boolean") return e.magenta(String(t));
  if (typeof t === "bigint") return e.yellow(`${t}n`);
  if (typeof t === "symbol") return e.cyan(t.toString());
  if (typeof t === "function") {
    let u = t.name ? ` ${t.name}` : "";
    return e.dim(`[Function${u}]`);
  }
  if (t instanceof Date) {
    let u = Number.isNaN(t.getTime()) ? "Invalid Date" : t.toISOString();
    return e.green(u);
  }
  if (t instanceof RegExp) return e.cyan(t.toString());
  if (Qw(t)) return zS(t, r, e, s, i, o);
  if (Array.isArray(t)) return XS(t, r, e, s, i, o);
  if (typeof ArrayBuffer < "u" && t instanceof ArrayBuffer) return e.dim(`ArrayBuffer(${t.byteLength})`);
  if (typeof ArrayBuffer < "u" && typeof ArrayBuffer.isView === "function" && ArrayBuffer.isView(t)) {
    let u = t,
      l = u.constructor?.name ?? "TypedArray";
    return e.dim(`${l}(${u.byteLength})`);
  }
  if (t instanceof Map) return f1(t, r, e, s, i, o);
  if (t instanceof Set) return XS(Array.from(t.values()), r, e, s, i, o);
  return typeof t === "object" ? d1(t, r, e, s, i, o) : e.dim(`[${typeof t}]`);
}
function zS(t, r, e, s, i, o) {
  if (i.has(t)) return e.dim("[Circular]");
  i.add(t);
  let a = typeof t.name === "string" ? t.name : "Error",
    u = typeof t.message === "string" ? t.message : "",
    l = u ? `${a}: ${u}` : a,
    g = e.red(l);
  if ("cause" in t && t.cause !== void 0) {
    let y = hn(t.cause, r, e, s + 1, i, o.concat("cause"));
    g = `${g} ${e.dim("cause=")}${y}`;
  }
  return (i.delete(t), g);
}
function XS(t, r, e, s, i, o) {
  if (s >= r.maxDepth) return e.dim(`[Array(${t.length})]`);
  if (i.has(t)) return e.dim("[Circular]");
  if ((i.add(t), t.length === 0)) {
    let y = e.dim("[]");
    return (i.delete(t), y);
  }
  let a = Math.min(t.length, r.maxArrayLength),
    u = t.slice(0, a).map((y, _) => hn(y, r, e, s + 1, i, o.concat(_)));
  if (t.length > a) u.push(e.dim(`... ${t.length - a} more`));
  let l = e.dim(", "),
    g = `${e.dim("[")}${u.join(l)}${e.dim("]")}`;
  return (i.delete(t), g);
}
function f1(t, r, e, s, i, o) {
  if (s >= r.maxDepth) return e.dim(`Map(${t.size})`);
  if (i.has(t)) return e.dim("[Circular]");
  i.add(t);
  let a = Array.from(t.entries()),
    u = Math.min(a.length, r.maxEntries),
    l = a.slice(0, u).map(([_, q]) => {
      let P = hn(_, r, e, s + 1, i, o.concat("<key>")),
        I = hn(q, r, e, s + 1, i, o.concat(String(_)));
      return `${P} ${e.dim("=>")} ${I}`;
    });
  if (a.length > u) l.push(e.dim(`... ${a.length - u} more`));
  let g = e.dim(", "),
    y = `${e.dim("Map{")}${l.join(g)}${e.dim("}")}`;
  return (i.delete(t), y);
}
function d1(t, r, e, s, i, o) {
  if (s >= r.maxDepth) {
    let _ = t?.constructor?.name ?? "Object";
    return e.dim(`[${_}]`);
  }
  if (i.has(t)) return e.dim("[Circular]");
  i.add(t);
  let a = Object.entries(t);
  if (a.length === 0) {
    let _ = e.dim("{}");
    return (i.delete(t), _);
  }
  let u = Math.min(a.length, r.maxEntries),
    l = a.slice(0, u).map(([_, q]) => {
      let P = hn(q, r, e, s + 1, i, o.concat(_));
      return `${e.cyan(_)}: ${P}`;
    });
  if (a.length > u) l.push(e.dim(`... ${a.length - u} more`));
  let g = e.dim(", "),
    y = `${e.dim("{")}${l.join(g)}${e.dim("}")}`;
  return (i.delete(t), y);
}
function p1(t = {}) {
  let r = a1(t),
    e = o1(i1(t.useColors)),
    s = t.console ?? console;
  return {
    log: (i, o) => {
      let a = [];
      if (r.includeTimestamp) a.push(e.dim(u1(o.timestamp, r.timestampFormat)));
      let u = o.level.toUpperCase().padEnd(5);
      a.push(e.level(o.level, u));
      let l = o.level === "error" ? e.bold(o.message) : o.message;
      if ((a.push(l), r.includeContextPath && WS(o.context))) {
        let q = o.context.getPath();
        if (q.length > 0) a.push(e.dim(`ctx=${q.join("/")}`));
      }
      let g = new WeakSet();
      if (!WS(o.context) && o.context && Object.keys(o.context).length > 0) {
        let q = hn(o.context, r, e, 0, g, ["context"]);
        a.push(`${e.dim("context=")}${q}`);
      }
      if (o.metadata && Object.keys(o.metadata).length > 0) {
        let q = hn(o.metadata, r, e, 0, g, ["metadata"]);
        a.push(`${e.dim("meta=")}${q}`);
      }
      let y = [a.join(" ")];
      if (o.error !== void 0) {
        let q = Qw(o.error) ? zS(o.error, r, e, 0, g, ["error"]) : hn(o.error, r, e, 0, g, ["error"]);
        if (
          ((y[0] = `${y[0]} ${e.dim("error=")}${q}`), Qw(o.error) && typeof o.error.stack === "string")
        ) {
          let P = o.error.stack
            .split(
              `
`,
            )
            .slice(1);
          for (let I of P) {
            let D = I.trim();
            if (D) y.push(`${r.indent}${e.dim(D)}`);
          }
        }
      }
      let _ = y.join(`
`);
      switch (o.level) {
        case "debug":
        case "info":
          s.log(_);
          break;
        case "warn":
          s.warn(_);
          break;
        case "error":
          s.error(_);
          break;
        default: {
          let q = o.level;
          throw Error(`Unhandled log level: ${String(q)}`);
        }
      }
    },
  };
}
function y1(t) {
  return t.get(w1);
}
function VS(t) {
  function r(e, s) {
    let i = new Date();
    y1(e).log(e, { ...s, timestamp: i, logger: t });
  }
  return {
    debug: (e, s, i) => {
      r(e, { level: "debug", message: s, context: e, metadata: i });
    },
    info: (e, s, i) => {
      r(e, { level: "info", message: s, context: e, metadata: i });
    },
    warn: (e, s, i) => {
      r(e, { level: "warn", message: s, context: e, metadata: i });
    },
    error: (e, s, i, o) => {
      r(e, { level: "error", message: s, context: e, error: i, metadata: o });
    },
  };
}
var t1 = 2,
  r1 = 6,
  n1 = 50,
  e1 = 40,
  s1 = 200,
  h1,
  g1,
  w1;
var ZS = p(() => {
  Th();
  ((h1 = p1()), (g1 = { log: (t, r) => h1.log(t, r) }), (w1 = Yt(Symbol("loggerBackend"), g1)));
});
var nY, eY, sY, iY, oY;
var GS = p(() => {
  ((nY = Yt(Symbol("otel.span"), void 0)),
    (eY = Yt(Symbol("otel.root_span"), void 0)),
    (sY = Yt(Symbol("otel.root_start_ms"), void 0)),
    (iY = Yt(Symbol("otel.suppress_child_spans"), !1)),
    (oY = Yt(Symbol("otel.inheritable_span_attributes"), {})));
});
var Th = p(() => {
  HS();
  ZS();
  GS();
});
function Xg(t) {
  return t.get(x1);
}
function zg(t) {
  if (t instanceof Promise) t.catch(() => {});
}
function QS(t, r) {
  let e = { name: t, type: "counter", description: r?.description, labelNames: r?.labelNames };
  return {
    increment: (s, i, o) => {
      let a = Xg(s);
      zg(a.increment(s, e, i ?? 1, o));
    },
    record: (s, i, o) => {
      let a = Xg(s);
      zg(a.record(s, e, i, o));
    },
  };
}
function Mw(t, r) {
  let e = { name: t, type: "histogram", description: r?.description, labelNames: r?.labelNames };
  return {
    histogram: (s, i, o) => {
      let a = Xg(s);
      zg(a.histogram(s, e, i, o));
    },
    record: (s, i, o) => {
      let a = Xg(s);
      zg(a.record(s, e, i, o));
    },
  };
}
var J1, x1;
var ty = p(() => {
  Th();
  ((J1 = { record: () => {}, increment: () => {}, gauge: () => {}, histogram: () => {} }),
    (x1 = Yt(Symbol("metricsBackend"), J1)));
});
class ry {
  serialize(t) {
    return _1.encode(t);
  }
  deserialize(t) {
    return S1.decode(t);
  }
  getBlobType() {
    return { kind: "string" };
  }
}
class yt {
  proto;
  constructor(t) {
    this.proto = t;
  }
  serialize(t) {
    return t.toBinary();
  }
  deserialize(t) {
    return this.proto.fromBinary(t);
  }
  getBlobType() {
    return { kind: "proto", typeName: this.proto.typeName };
  }
}
function K(t) {
  if (typeof Buffer < "u") return Buffer.from(t).toString("hex");
  let r = "";
  for (let e = 0; e < t.length; e++) r += E1[t[e]];
  return r;
}
function q1(t) {
  if (Buffer.byteLength(t, "utf8") !== t.length) return;
  try {
    let r = new Uint8Array(t.length / 2);
    if (Buffer.from(r.buffer, r.byteOffset, r.byteLength).write(t, "hex") === r.length) return r;
  } catch {}
  return;
}
function G(t) {
  let r = t.trim().toLowerCase();
  if (r.length % 2 !== 0) throw Error("Invalid hex string length");
  if (r.length >= B1 && typeof Buffer < "u") {
    let s = q1(r);
    if (s !== void 0) return s;
  }
  let e = new Uint8Array(r.length / 2);
  for (let s = 0; s < r.length; s += 2) e[s / 2] = parseInt(r.slice(s, s + 2), 16);
  return e;
}
var S1,
  _1,
  Vg,
  E1,
  B1 = 64;
var Zg = p(() => {
  ((S1 = new TextDecoder()), (_1 = new TextEncoder()));
  Vg = new ry();
  E1 = Array.from({ length: 256 }, (t, r) => r.toString(16).padStart(2, "0"));
});
function b1(t) {
  let r = t.buffer;
  if (r instanceof ArrayBuffer) return new Uint8Array(r, t.byteOffset, t.byteLength);
  return new Uint8Array(t);
}
async function MS(t) {
  let r = await crypto.subtle.digest("SHA-256", b1(t));
  return new Uint8Array(r);
}
var SY, _Y;
var t_ = p(() => {
  ty();
  ((SY = Mw("agent_kv.in_memory.get_blob.duration_ms", {
    description: "Duration of InMemoryBlobStore getBlob operations in milliseconds",
  })),
    (_Y = Mw("agent_kv.in_memory.set_blob.duration_ms", {
      description: "Duration of InMemoryBlobStore setBlob operations in milliseconds",
    })));
});
function T1(t, r) {
  (P1.warn(t, "Subagent state ref blob not found; restoring without its transcript", r),
    N1.increment(t, 1, { reader: r.reader, fallback: r.fallback }));
}
async function r_(t, r, e) {
  let s = { ...(r.subagentStates ?? {}) },
    i = Object.entries(r.subagentStateRefs ?? {});
  if (i.length === 0) return s;
  let o = await Zw(
      i,
      async ([u, l]) => {
        let g = await e.getBlob(t, l);
        if (g === void 0) return { kind: "missing", subagentId: u, blobIdHex: K(l) };
        try {
          return { kind: "loaded", subagentId: u, state: pn.fromBinary(g) };
        } catch (y) {
          return { kind: "failed", error: y };
        }
      },
      { max: I1 },
    ),
    a = o.find((u) => u.kind === "failed");
  if (a !== void 0 && a.kind === "failed") throw a.error;
  for (let u of o)
    if (u.kind === "loaded") s[u.subagentId] = u.state;
    else if (u.kind === "missing") {
      let l = s[u.subagentId] !== void 0;
      T1(t, {
        reader: "resolve",
        fallback: l ? "inline" : "dropped",
        subagentId: u.subagentId,
        blobIdHex: u.blobIdHex,
      });
    }
  return s;
}
var I1 = 8,
  P1,
  N1;
var n_ = p(() => {
  Th();
  ty();
  jg();
  Nh();
  Zg();
  ((P1 = VS("@anysphere/agent-kv:subagent-states")),
    (N1 = QS("agent_kv.subagent_state_ref.missing_blob", {
      description:
        "Subagent state refs whose blob was missing, counted per read until a checkpoint rewrites the ref. fallback=inline kept the entry saved beside the ref (usually a transcript-free summary), dropped omitted the subagent, superseded kept a newer in-memory state.",
      labelNames: ["reader", "fallback"],
    })));
});
import * as O from "zod/v4";
function A1() {
  let t = new Uint8Array(e_);
  return (crypto.getRandomValues(t), K(t));
}
function s_(t) {
  return typeof t === "string" && t.length === e_ * 2 && v1.test(t);
}
function k1() {
  if (ny === null)
    ny = O.object({
      agentId: O.string(),
      latestRootBlobId: O.custom((t) => t instanceof Uint8Array, { error: "Expected Uint8Array" }),
      name: O.string(),
      createdAt: O.number(),
      mode: O.enum(ey),
      isRunEverything: O.boolean(),
      approvalMode: O.enum(sy).optional(),
      lastUsedModel: O.string().optional(),
      lastDebugServerPort: O.number().int().positive().optional(),
      currentPlanUri: O.string().optional(),
      subagentInfo: O.object({
        parentAgentId: O.string().min(1),
        rootParentAgentId: O.string().min(1),
        toolCallId: O.string().min(1),
        typeName: O.string().min(1),
      }).optional(),
      blobEncryptionKey: O.string().optional(),
    });
  return ny;
}
function L1(t) {
  return O1.has(t);
}
function R1(t) {
  return $1.has(t);
}
function D1(t) {
  return typeof t === "object" && t !== null;
}
function Gg(t, r) {
  let e = D1(t) && r in t ? t[r] : void 0;
  return typeof e === "string" && e.length > 0 ? e : void 0;
}
function C1(t) {
  if (!t || typeof t !== "object") return;
  let r = Gg(t, "parentAgentId"),
    e = Gg(t, "rootParentAgentId"),
    s = Gg(t, "toolCallId"),
    i = Gg(t, "typeName");
  if (r === void 0 || e === void 0 || s === void 0 || i === void 0) return;
  return { parentAgentId: r, rootParentAgentId: e, toolCallId: s, typeName: i };
}
class Mg {
  serialize(t) {
    let r = K(t.latestRootBlobId);
    return Vg.serialize(JSON.stringify({ ...t, latestRootBlobId: r }));
  }
  deserialize(t) {
    let r = JSON.parse(Vg.deserialize(t)),
      e = Qg(r.agentId),
      s = typeof r.latestRootBlobId === "string" ? G(r.latestRootBlobId) : e.latestRootBlobId,
      i = r.isRunEverything === !0,
      o = r.mode;
    if (o === "auto-run") ((o = "default"), (i = !0));
    let a = typeof o === "string" && L1(o) ? o : "default",
      u = r.approvalMode,
      l = typeof u === "string" && R1(u) ? u : void 0,
      g = C1(r.subagentInfo),
      y = s_(r.blobEncryptionKey) ? r.blobEncryptionKey : e.blobEncryptionKey;
    return k1().parse({
      ...e,
      ...r,
      mode: a,
      isRunEverything: i,
      approvalMode: l,
      latestRootBlobId: s,
      subagentInfo: g,
      blobEncryptionKey: y,
    });
  }
  getBlobType() {
    return { kind: "json" };
  }
}
async function o_(t, r, e) {
  let s = new fn(),
    i = [],
    o = r.turns;
  for (let u of o) {
    let l = await e.getBlob(t, u);
    if (!l) continue;
    let g = i_.deserialize(l),
      y;
    switch (g.turn.case) {
      case "agentConversationTurn": {
        let _ = g.turn.value,
          q = await e.getBlob(t, _.userMessage);
        if (!q) continue;
        let P = F1.deserialize(q),
          I = [];
        for (let ai of _.steps) {
          let Lh = await e.getBlob(t, ai);
          if (Lh) {
            let tE = K1.deserialize(Lh);
            I.push(tE);
          }
        }
        let D = new cn({ userMessage: P, steps: I });
        y = new qr({ turn: { case: "agentConversationTurn", value: D } });
        break;
      }
      case "shellConversationTurn": {
        let _ = g.turn.value,
          q = await e.getBlob(t, _.shellCommand);
        if (!q) continue;
        let P = j1.deserialize(q),
          I = await e.getBlob(t, _.shellOutput);
        if (!I) continue;
        let D = H1.deserialize(I),
          ai = new ln({ shellCommand: P, shellOutput: D });
        y = new qr({ turn: { case: "shellConversationTurn", value: ai } });
        break;
      }
    }
    if (!y) continue;
    i.push(y);
  }
  s.turns = i;
  let a = [];
  for (let u of r.todos) {
    let l = await e.getBlob(t, u);
    if (l) {
      let g = U1.deserialize(l);
      a.push(g);
    }
  }
  if (((s.todos = a), r.summary)) {
    let u = await e.getBlob(t, r.summary);
    if (u) {
      let l = Y1.deserialize(u);
      s.summary = l;
    }
  }
  return s;
}
class tw {
  blobStore;
  metadataStore;
  conversationStateStructure;
  serde = new yt(tt);
  fixedRootBlobId;
  constructor(t, r, e = {}) {
    this.blobStore = t;
    this.metadataStore = r;
    ((this.conversationStateStructure = new tt()), (this.fixedRootBlobId = e.fixedRootBlobId));
  }
  subscribeToMetadata(t, r) {
    return this.metadataStore.subscribe(t, () => {
      r(this.metadataStore.get(t));
    });
  }
  setMetadata(t, r) {
    this.metadataStore.set(t, r);
  }
  getMetadata(t) {
    return this.metadataStore.get(t);
  }
  getId() {
    return this.getMetadata("agentId");
  }
  getBlobStore() {
    return this.blobStore;
  }
  getConversationStateStructure() {
    return this.conversationStateStructure;
  }
  async getLastRequestIdFromConversation(t) {
    let r = this.conversationStateStructure.turns;
    if (r.length === 0) return null;
    for (let e = r.length - 1; e >= 0; e--) {
      let s = r[e],
        i = await this.blobStore.getBlob(t, s);
      if (!i) continue;
      let o = i_.deserialize(i);
      if (o.turn.case === "agentConversationTurn") return o.turn.value.requestId ?? null;
    }
    return null;
  }
  async getFullConversation(t) {
    return this.deserializeConversationStateStructure(t, this.conversationStateStructure);
  }
  async deserializeConversationStateStructure(t, r) {
    return o_(t, r, this.blobStore);
  }
  async getFullConversationWithSubagents(t) {
    let r = this.conversationStateStructure,
      e = await this.deserializeConversationStateStructure(t, r),
      s = {},
      i = await r_(t, r, this.blobStore);
    for (let [o, a] of Object.entries(i))
      if (a.conversationState) {
        let u = await this.deserializeConversationStateStructure(t, a.conversationState);
        s[o] = {
          conversationState: u,
          createdTimestampMs: a.createdTimestampMs,
          lastUsedTimestampMs: a.lastUsedTimestampMs,
          subagentType: a.subagentType,
        };
      }
    return { conversationState: e, subagentStates: s };
  }
  getLatestCheckpoint() {
    return this.getConversationStateStructure();
  }
  async handleCheckpoint(t, r) {
    let e = this.serde.serialize(r),
      s = this.fixedRootBlobId ?? (await MS(e));
    (await this.blobStore.setBlob(t, s, e),
      this.setMetadata("latestRootBlobId", s),
      (this.conversationStateStructure = r));
  }
  async resetFromDb(t) {
    await this.tryResetFromDb(t);
  }
  async tryResetFromDb(t) {
    try {
      let r = this.getMetadata("latestRootBlobId");
      if (!r || r.length === 0) return ((this.conversationStateStructure = new tt()), !1);
      let e = await this.blobStore.getBlob(t, r);
      if (!e) return ((this.conversationStateStructure = new tt()), !1);
      let s = this.serde.deserialize(e);
      return ((this.conversationStateStructure = s), !0);
    } catch {
      return ((this.conversationStateStructure = new tt()), !1);
    }
  }
  async dispose() {
    if (this.blobStore instanceof Ih) await this.blobStore.dispose();
  }
}
var ey,
  sy,
  e_ = 32,
  v1,
  ny = null,
  Qg = (t) => ({
    agentId: t ?? crypto.randomUUID(),
    latestRootBlobId: new Uint8Array(),
    name: "New Agent",
    mode: "default",
    isRunEverything: !1,
    approvalMode: void 0,
    createdAt: Date.now(),
    lastUsedModel: void 0,
    lastDebugServerPort: void 0,
    currentPlanUri: void 0,
    subagentInfo: void 0,
    blobEncryptionKey: A1(),
  }),
  O1,
  $1,
  U1,
  F1,
  K1,
  i_,
  Y1,
  j1,
  H1;
var a_ = p(() => {
  jg();
  Ug();
  Nh();
  t_();
  Zg();
  n_();
  ((ey = ["default", "plan", "debug", "search"]),
    (sy = ["allowlist", "unrestricted", "auto-review"]),
    (v1 = /^[0-9a-f]+$/));
  O1 = new Set(ey);
  $1 = new Set(sy);
  ((U1 = new yt(W)),
    (F1 = new yt(on)),
    (K1 = new yt(Br)),
    (i_ = new yt(Ms)),
    (Y1 = new yt(mn)),
    (j1 = new yt(an)),
    (H1 = new yt(un)));
});
var rw = p(() => {
  a_();
  Zg();
});
import { readFileSync as Z1 } from "fs";
function tq(t) {
  let r = u_();
  return r === void 0
    ? { runId: t, pid: process.pid }
    : { runId: t, pid: process.pid, startTimeTicks: r };
}
function ly(t, r) {
  return { ...t, [cy]: tq(r) };
}
function sw(t) {
  if (t === void 0) return {};
  let r = { ...t };
  return (delete r[cy], r);
}
function rq(t) {
  return typeof t === "object" && t !== null && !Array.isArray(t);
}
function nq(t) {
  let r = t?.[cy];
  if (!rq(r)) return null;
  let { runId: e, pid: s, startTimeTicks: i } = r;
  if (typeof e !== "string" || e.length === 0) return null;
  if (typeof s !== "number" || !Number.isInteger(s) || s <= 0) return null;
  if (typeof i === "number" && Number.isFinite(i)) return { runId: e, pid: s, startTimeTicks: i };
  return { runId: e, pid: s };
}
function eq(t) {
  if (t.pid === process.pid) {
    let s = u_();
    if (t.startTimeTicks !== void 0 && s !== void 0 && t.startTimeTicks !== s) return !1;
    return !0;
  }
  let r = !0;
  try {
    process.kill(t.pid, 0);
  } catch (s) {
    let i = typeof s === "object" && s !== null && "code" in s ? s.code : void 0;
    if (i === "ESRCH" || i === "EINVAL") return !1;
    r = !1;
  }
  if (t.startTimeTicks === void 0 || process.platform !== "linux") return !0;
  let e = c_(t.pid);
  if (e === void 0) return !r;
  return e === t.startTimeTicks;
}
function my(t, r) {
  return !t || t === r;
}
function sq(t) {
  let r = t.activeRunId;
  if (!r) return { kind: "clear" };
  let e = t.runStatus;
  if (e == null || G1.has(e)) return { kind: "clear" };
  let s = nq(t.metadata);
  if (s !== null && s.runId === r) {
    if ((t.isOwnerAlive ?? eq)(s)) return { kind: "busy", runId: r, ownerPid: s.pid };
    return { kind: "orphan", runId: r, reason: "dead_owner" };
  }
  if (Q1.has(e)) return { kind: "orphan", runId: r, reason: "missing_owner" };
  return { kind: "busy", runId: r };
}
function fy(t, r) {
  return `Agent ${t} already has active run ${r}. Cancel it with Agent.cancelRun("${r}") or preempt it with send(message, { local: { force: true } }).`;
}
function dy(t) {
  return `run ${t} started first`;
}
function py(t, r) {
  if (r === void 0) return t;
  let e =
    t instanceof Error && Object.isExtensible(t)
      ? t
      : Error(t instanceof Error ? t.message : String(t), { cause: t });
  return (Object.defineProperty(e, iq, { value: r, configurable: !0, writable: !0 }), e);
}
async function hy(t, r, e = {}) {
  let s = await t.getAgent(r),
    i;
  for (let a = 0; a < M1 && i === void 0; a++) {
    let u = s?.activeRunId;
    if (!u) return {};
    let l = await t.getRun(r, u),
      g = await t.getAgent(r);
    if (g?.activeRunId === u) i = { activeRunId: u, runStatus: l?.status, metadata: g.metadata };
    s = g;
  }
  if (i === void 0) {
    let a = s?.activeRunId;
    return a ? { busy: { runId: a } } : {};
  }
  let o = sq({ ...i, isOwnerAlive: e.isOwnerAlive });
  if (o.kind === "orphan")
    return (
      await t.markRunTerminal(r, o.runId, { status: "CANCELLED", errorCode: "orphaned_process" }),
      { closedRunId: o.runId }
    );
  if (o.kind === "busy") return { busy: { runId: o.runId, ownerPid: o.ownerPid } };
  return {};
}
function u_() {
  if (uy === null) uy = process.platform === "linux" ? c_(process.pid) : void 0;
  return uy;
}
function c_(t) {
  try {
    let r = Z1(`/proc/${t}/stat`, "utf8"),
      e = r.lastIndexOf(")");
    if (e < 0) return;
    let s = Number(r.slice(e + 2).split(" ")[19]);
    return Number.isFinite(s) ? s : void 0;
  } catch {
    return;
  }
}
var cy = "localRunOwner",
  G1,
  Q1,
  M1 = 3,
  uy = null,
  eg,
  iq = "closedOrphanRunId";
var iw = p(() => {
  ((G1 = new Set([
    "finished",
    "error",
    "cancelled",
    "expired",
    "FINISHED",
    "ERROR",
    "CANCELLED",
    "EXPIRED",
  ])),
    (Q1 = new Set(["running", "RUNNING"])));
  eg = class eg extends Error {
    code = "agent_busy";
    runId;
    constructor({ agentId: t, runId: r, message: e }) {
      super(e ?? fy(t, r));
      ((this.name = "ActiveRunBusyError"), (this.runId = r));
    }
  };
});
function Jy() {
  return { value: void 0, done: !0 };
}
class J_ {
  subscribersByRun = new Map();
  async publishRunEventAppended(t) {
    let r = this.subscribersByRun.get(t.runId);
    if (!r) return;
    for (let e of r) {
      if (e.closed) continue;
      let s = e.waiters.shift();
      if (s) s({ value: t, done: !1 });
      else e.queue.push(t);
    }
  }
  subscribeRunEvents(t) {
    let r = { closed: !1, queue: [], waiters: [] },
      e = this.subscribersByRun.get(t.runId) ?? new Set();
    (e.add(r), this.subscribersByRun.set(t.runId, e));
    let s = t.signal,
      i = () => {
        if ((s?.removeEventListener("abort", i), r.closed)) return;
        if (((r.closed = !0), e.delete(r), e.size === 0)) this.subscribersByRun.delete(t.runId);
        while (r.waiters.length > 0) r.waiters.shift()?.(Jy());
      };
    if (s?.aborted) i();
    else s?.addEventListener("abort", i, { once: !0 });
    return {
      [Symbol.asyncIterator]: () => ({
        next: async () => {
          let o = r.queue.shift();
          if (o) return { value: o, done: !1 };
          if (r.closed || s?.aborted) return (i(), Jy());
          return new Promise((a) => {
            r.waiters.push(a);
          });
        },
        return: async () => (i(), Jy()),
      }),
    };
  }
}
function x_() {
  return new J_();
}
class xy {
  onIdle;
  counts = new Map();
  constructor(t) {
    this.onIdle = t;
  }
  retain(t) {
    this.counts.set(t, (this.counts.get(t) ?? 0) + 1);
    let r = !1;
    return async () => {
      if (r) return;
      r = !0;
      let e = (this.counts.get(t) ?? 1) - 1;
      if (e > 0) {
        this.counts.set(t, e);
        return;
      }
      (this.counts.delete(t), await this.onIdle(t));
    };
  }
}
import { chmodSync as yq, existsSync as Jq, mkdirSync as xq } from "fs";
function Ah(t) {
  if (!Jq(t)) xq(t, { recursive: !0, mode: S_ });
  try {
    yq(t, S_);
  } catch {}
}
var S_ = 448;
var Sy = () => {};
import { AsyncLocalStorage as Sq } from "async_hooks";
function __() {
  return Bq.getStore() ?? Eq;
}
var _q, Eq, Bq, E_;
var B_ = p(() => {
  ((_q = { warn: console.warn.bind(console), error: console.error.bind(console) }),
    (Eq = _q),
    (Bq = new Sq()));
  E_ = {
    warn(...t) {
      __().warn(...t);
    },
    error(...t) {
      __().error(...t);
    },
  };
});
function Iq(t) {
  if (typeof t !== "object" || t === null) return !1;
  let { code: r, errcode: e, errno: s } = t;
  if (typeof r === "string" && r.startsWith("SQLITE_BUSY")) return !0;
  return [e, s].some((i) => typeof i === "number" && (i & 255) === qq);
}
function kh(t) {
  let r = Date.now() + q_,
    e = () => r - Date.now(),
    s = () => t.exec(`PRAGMA busy_timeout = ${Math.max(1, e())}`);
  for (let i = 1; ; i++)
    try {
      if ((s(), t.get("PRAGMA journal_mode")?.journal_mode !== "wal"))
        (s(), t.exec("PRAGMA journal_mode = WAL"));
      t.exec(`PRAGMA busy_timeout = ${q_}`);
      return;
    } catch (o) {
      let a = e();
      if (!Iq(o) || a <= 0 || i >= bq) throw o;
      let u = Math.min(a, 10 * 2 ** (i - 1));
      Atomics.wait(new Int32Array(new SharedArrayBuffer(4)), 0, 0, u);
    }
}
function z(t, r) {
  t.exec("BEGIN IMMEDIATE");
  try {
    let e = r();
    return (t.exec("COMMIT"), e);
  } catch (e) {
    try {
      t.exec("ROLLBACK");
    } catch {}
    throw e;
  }
}
var _y,
  qq = 5,
  q_ = 5000,
  bq = 8;
var sg = p(() => {
  _y = class _y extends Error {
    constructor(t, r) {
      super(t, r);
      this.name = "NoSqliteDriverError";
    }
  };
});
import { win32 as b_ } from "path";
function N_(t, r = process.platform) {
  if (r !== "win32") return t;
  let e = b_.resolve(t);
  if (!(t.length + P_ > I_ || e.length + P_ > I_)) return t;
  return b_.toNamespacedPath(e);
}
var I_ = 259,
  P_ = 8;
var T_ = () => {};
import { Database as Pq } from "bun:sqlite";
class v_ {
  db;
  statements = new Map();
  constructor(t) {
    this.db = t;
  }
  exec(t) {
    this.db.run(t);
  }
  run(t, r = []) {
    let { changes: e } = this.prepare(t).run(...r);
    return { changes: e };
  }
  get(t, r = []) {
    return this.prepare(t).get(...r) ?? void 0;
  }
  all(t, r = []) {
    return this.prepare(t).all(...r);
  }
  close() {
    (this.statements.clear(), this.db.close());
  }
  prepare(t) {
    let r = this.statements.get(t);
    if (!r) ((r = this.db.prepare(t)), this.statements.set(t, r));
    return r;
  }
}
function Nq(t) {
  return new v_(new Pq(t, { create: !0 }));
}
var A_ = () => {};
var k_ = {};
sE(k_, { openNodeSqliteDriver: () => Tq });
function Tq() {
  throw Error(
    "node:sqlite is not available in this runtime (the @cursor/sdk/bundled entry targets Bun, which uses bun:sqlite)",
  );
}
function vq(t) {
  if (
    (typeof t === "object" && t !== null && "code" in t && typeof t.code === "string"
      ? t.code
      : void 0) === "ERR_UNKNOWN_BUILTIN_MODULE"
  )
    return !0;
  return (t instanceof Error ? t.message.toLowerCase() : String(t).toLowerCase()).includes(
    "node:sqlite",
  );
}
function Aq() {
  return "Bun" in globalThis;
}
async function Oh(t) {
  let r = N_(t);
  if (Aq()) {
    let s = await Promise.resolve().then(() => (A_(), {}));
    return Nq(r);
  }
  let e;
  try {
    e = await Promise.resolve().then(() => k_);
  } catch (s) {
    if (vq(s))
      throw new _y(
        "node:sqlite is not available in this runtime. The default local agent store requires Node >= 22.13 (or another runtime that implements node:sqlite). Configure a JsonlLocalAgentStore instead.",
        { cause: s },
      );
    throw s;
  }
  return e.openNodeSqliteDriver(r);
}
var ow = p(() => {
  sg();
  T_();
});
import { existsSync as kq, lstatSync as Oq, mkdirSync as Lq, rmdirSync as $q, rmSync as O_ } from "fs";
import { basename as Rq, dirname as Ey } from "path";
function By(t) {
  let r = new Set(),
    e = t;
  while (e !== void 0 && e !== null && !r.has(e)) {
    if ((r.add(e), typeof e !== "object")) return typeof e === "string" && e.toLowerCase().includes($_);
    let s = e;
    if (s.code === "SQLITE_CANTOPEN") return !0;
    if (s.code === "ERR_SQLITE_ERROR" && typeof s.errcode === "number" && (s.errcode & 255) === Dq)
      return !0;
    if (typeof s.message === "string" && s.message.toLowerCase().includes($_)) return !0;
    e = s.cause;
  }
  return !1;
}
var si,
  L_ =
    "Local agent storage could not open its database, so this run is continuing in memory. Its checkpoint may be unavailable after the process exits.",
  Dq = 14,
  $_ = "unable to open database file",
  aw;
var R_ = p(() => {
  rw();
  Nh();
  B_();
  ow();
  sg();
  si = new Mg();
  aw = class aw extends Ih {
    dbPath;
    driverPromise;
    driver;
    openDriver;
    keepOtherFiles;
    openDisabled = !1;
    memoryBlobs = new Map();
    deletedBlobIds = new Set();
    degradationWarning;
    degradationListeners = new Set();
    metadata;
    listeners = {
      agentId: new Set(),
      latestRootBlobId: new Set(),
      name: new Set(),
      createdAt: new Set(),
      mode: new Set(),
      isRunEverything: new Set(),
      approvalMode: new Set(),
      lastUsedModel: new Set(),
      lastDebugServerPort: new Set(),
      currentPlanUri: new Set(),
      subagentInfo: new Set(),
    };
    persistScheduled = !1;
    metadataUnpersisted = !1;
    storedMetadataHex;
    isDisposing = !1;
    disposePromise;
    static async initAndLoad(t, r) {
      let e = new aw(t, r);
      return (await e.getDriver(), e);
    }
    constructor(t, r) {
      super();
      this.dbPath = t;
      ((this.openDriver = r?.openDriver ?? Oh), (this.keepOtherFiles = r?.keepOtherFiles ?? !1));
      let e = Rq(Ey(this.dbPath));
      this.metadata = Qg(e);
    }
    onLocalStoreDegraded(t) {
      if ((this.degradationListeners.add(t), this.degradationWarning !== void 0))
        this.notifyDegradationListener(t, this.degradationWarning);
      return () => {
        this.degradationListeners.delete(t);
      };
    }
    get isDegraded() {
      return this.degradationWarning !== void 0;
    }
    async getDriver() {
      if (this.openDisabled) return;
      if (this.driver) return this.driver;
      if (!this.driverPromise) {
        let r = (async () => {
          let e = Ey(this.dbPath);
          if (!kq(e)) Lq(e, { recursive: !0 });
          let s = await this.openDriver(this.dbPath);
          try {
            this.initializeDriver(s);
          } catch (i) {
            throw (s.close(), i);
          }
          return ((this.driver = s), s);
        })().catch((e) => {
          if (this.driverPromise === r) this.driverPromise = void 0;
          throw e;
        });
        this.driverPromise = r;
      }
      try {
        return await this.driverPromise;
      } catch (t) {
        if (By(t)) {
          ((this.openDisabled = !0), this.degrade(t));
          return;
        }
        throw t;
      }
    }
    degrade(t) {
      if (this.degradationWarning !== void 0) return;
      ((this.degradationWarning = L_), E_.warn(L_, t instanceof Error ? t.message : String(t)));
      for (let r of this.degradationListeners)
        this.notifyDegradationListener(r, this.degradationWarning);
    }
    notifyDegradationListener(t, r) {
      try {
        t(r);
      } catch {}
    }
    rememberBlob(t, r) {
      this.memoryBlobs.set(t, Uint8Array.from(r));
    }
    readRememberedBlob(t) {
      let r = this.memoryBlobs.get(t);
      return r === void 0 ? void 0 : Uint8Array.from(r);
    }
    async withDriver(t, r) {
      try {
        let e = await this.getDriver();
        if (!e) return t();
        return r(e);
      } catch (e) {
        if (!By(e)) throw e;
        return (this.degrade(e), t());
      }
    }
    initializeDriver(t) {
      (kh(t),
        t.exec(`PRAGMA synchronous = NORMAL;
       PRAGMA user_version = 1;
       CREATE TABLE IF NOT EXISTS blobs (id TEXT PRIMARY KEY, data BLOB);
       CREATE TABLE IF NOT EXISTS meta (key TEXT PRIMARY KEY, value TEXT);`));
      let r = t.get("SELECT value FROM meta WHERE key = ?", ["0"]);
      if (r?.value) ((this.metadata = si.deserialize(G(r.value))), (this.storedMetadataHex = r.value));
      else {
        let e = K(si.serialize(this.metadata));
        (t.run("INSERT OR REPLACE INTO meta (key, value) VALUES (?, ?)", ["0", e]),
          (this.storedMetadataHex = e));
      }
      this.metadataUnpersisted = !1;
    }
    async getBlob(t, r) {
      if (this.isDisposing) return;
      let e = K(r);
      if (this.deletedBlobIds.has(e)) return;
      let s = this.readRememberedBlob(e);
      if (s !== void 0) return s;
      return this.withDriver(
        () => {
          return;
        },
        (i) => {
          let o = i.get("SELECT data FROM blobs WHERE id = ?", [e]);
          return o?.data == null ? void 0 : new Uint8Array(o.data);
        },
      );
    }
    async listBlobIds() {
      if (this.isDisposing) return [];
      let t = new Set(this.memoryBlobs.keys()),
        r = await this.withDriver(
          () => [],
          (e) => e.all("SELECT id FROM blobs ORDER BY id ASC").map((s) => s.id),
        );
      for (let e of r) t.add(e);
      return [...t].filter((e) => !this.deletedBlobIds.has(e)).sort();
    }
    async deleteBlob(t) {
      if (this.isDisposing) return;
      (this.memoryBlobs.delete(t),
        await this.withDriver(
          () => {
            this.deletedBlobIds.add(t);
          },
          (r) => {
            (r.run("DELETE FROM blobs WHERE id = ?", [t]), this.deletedBlobIds.delete(t));
          },
        ));
    }
    async setBlob(t, r, e) {
      if (this.isDisposing) return;
      let s = K(r);
      await this.withDriver(
        () => {
          (this.deletedBlobIds.delete(s), this.rememberBlob(s, e));
        },
        (i) => {
          (i.run("INSERT OR REPLACE INTO blobs (id, data) VALUES (?, ?)", [s, Buffer.from(e)]),
            this.memoryBlobs.delete(s),
            this.deletedBlobIds.delete(s));
        },
      );
    }
    async setBlobLocallyOnly(t, r, e) {
      return Promise.resolve();
    }
    async compareAndSetRoot({ expected: t, next: r, blobs: e = [], metadata: s = {} }) {
      if (this.isDisposing) return !1;
      let i = await this.withDriver(
        () => {
          return;
        },
        (o) =>
          z(o, () => {
            let a = o.get("SELECT value FROM meta WHERE key = ?", ["0"]),
              u = a?.value ? si.deserialize(G(a.value)) : this.metadata;
            if (K(u.latestRootBlobId) !== K(t)) return;
            let l = [];
            for (let [_, q] of e)
              (o.run("INSERT OR IGNORE INTO blobs (id, data) VALUES (?, ?)", [_, Buffer.from(q)]),
                l.push(_));
            let g = { ...u, ...s, latestRootBlobId: r },
              y = K(si.serialize(g));
            return (
              o.run("INSERT OR REPLACE INTO meta (key, value) VALUES (?, ?)", ["0", y]),
              { updated: g, hex: y, ids: l }
            );
          }),
      );
      if (i === void 0) return !1;
      for (let o of i.ids) this.deletedBlobIds.delete(o);
      return (
        (this.metadata = i.updated),
        (this.storedMetadataHex = i.hex),
        (this.metadataUnpersisted = !1),
        !0
      );
    }
    async flush(t) {
      return Promise.resolve();
    }
    get(t) {
      return this.metadata[t];
    }
    reloadMetadata() {
      let t = this.driver;
      if (t === void 0 || this.isDisposing || this.metadataUnpersisted) return;
      let r = t.get("SELECT value FROM meta WHERE key = ?", ["0"]);
      if (r?.value && r.value !== this.storedMetadataHex)
        ((this.metadata = si.deserialize(G(r.value))), (this.storedMetadataHex = r.value));
    }
    valuesEqual(t, r, e) {
      if (t === "latestRootBlobId") {
        if (!(r instanceof Uint8Array) || !(e instanceof Uint8Array)) return r === e;
        let s = r,
          i = e;
        if (s === i) return !0;
        if (!s || !i) return !1;
        if (s.length !== i.length) return !1;
        for (let o = 0; o < s.length; o++) if (s[o] !== i[o]) return !1;
        return !0;
      }
      return r === e;
    }
    schedulePersist() {
      if (this.isDisposing || !this.driver) return;
      if (this.persistScheduled) return;
      ((this.persistScheduled = !0),
        queueMicrotask(() => {
          if (((this.persistScheduled = !1), this.isDisposing || !this.driver)) return;
          this.persistMetadata();
        }));
    }
    set(t, r) {
      let e = this.metadata[t];
      if (this.valuesEqual(t, e, r)) return;
      if (((this.metadata = { ...this.metadata, [t]: r }), (this.metadataUnpersisted = !0), this.driver))
        this.schedulePersist();
      let s = this.listeners[t];
      if (s && s.size > 0)
        queueMicrotask(() => {
          s.forEach((i) => {
            i();
          });
        });
    }
    persistMetadata() {
      let t = this.driver;
      if (!t) return;
      let r = K(si.serialize(this.metadata));
      try {
        (t.run("INSERT OR REPLACE INTO meta (key, value) VALUES (?, ?)", ["0", r]),
          (this.storedMetadataHex = r),
          (this.metadataUnpersisted = !1));
      } catch (e) {
        if (!By(e)) throw e;
        this.degrade(e);
      }
    }
    subscribe(t, r) {
      let e = this.listeners[t];
      if (e) return (e.add(r), () => e.delete(r));
      return () => {};
    }
    async dispose() {
      if (this.disposePromise) return this.disposePromise;
      if (!this.driverPromise) return;
      return (
        (this.disposePromise = this.cleanup().then(() => {
          ((this.driverPromise = void 0), (this.driver = void 0));
        })),
        this.disposePromise
      );
    }
    async cleanup() {
      if (!this.driverPromise) return;
      let t = await this.driverPromise.catch(() => {
        return;
      });
      if (!t) {
        ((this.driverPromise = void 0), (this.driver = void 0));
        return;
      }
      if (((this.persistScheduled = !1), this.metadataUnpersisted)) this.persistMetadata();
      this.isDisposing = !0;
      let r = t.get("SELECT value FROM meta WHERE key = ?", ["0"]),
        e = 0;
      if (r?.value) {
        let o = G(r.value);
        e = si.deserialize(o).latestRootBlobId.length;
      }
      let i = t.get("SELECT COUNT(*) AS count FROM blobs")?.count ?? 0;
      if ((t.close(), e === 0 && i === 0)) {
        ((this.driverPromise = void 0), (this.driver = void 0));
        let o = Ey(this.dbPath);
        try {
          if (this.keepOtherFiles && Oq(o).isDirectory()) {
            for (let a of ["", "-wal", "-shm", "-journal"])
              O_(`${this.dbPath}${a}`, { recursive: !0, force: !0 });
            $q(o);
          } else O_(o, { recursive: !0, force: !0 });
        } catch {}
      }
    }
  };
});
import { createHash as Cq } from "crypto";
import { statSync as Uq } from "fs";
import { rm as Fq } from "fs/promises";
import { join as ig } from "path";
class by {
  options;
  stores = new Map();
  closing = new Map();
  holds = new xy((t) => this.closeAgent(t));
  writes = new Map();
  constructor(t) {
    this.options = t;
  }
  async loadLatest(t) {
    let { sqliteStore: r, agentStore: e } = await this.getOrCreate(t);
    r.reloadMetadata();
    let s = e.getMetadata("latestRootBlobId");
    if (!s || s.length === 0) return null;
    return (await e.resetFromDb(Ir()), e.getConversationStateStructure());
  }
  async saveCheckpoint(t, r) {
    let e = this.getOrCreate(t).then(
      async ({ agentStore: s }) => (
        await s.handleCheckpoint(Ir(), r),
        K(s.getMetadata("latestRootBlobId"))
      ),
    );
    this.writes.set(e, t);
    try {
      return { blobId: await e, storeKind: "local-sqlite" };
    } finally {
      this.writes.delete(e);
    }
  }
  async getBlobStore(t) {
    return (await this.getOrCreate(t)).sqliteStore;
  }
  hasAgent(t) {
    if (this.stores.has(t)) return !0;
    try {
      return (Uq(ig(this.options.stateRoot, "agents", qy(t), "store.db")), !0);
    } catch (r) {
      return !(r instanceof Error && "code" in r && r.code === "ENOENT");
    }
  }
  async listCheckpointBlobIds(t) {
    return this.withBlobStore(t, (r) => r.listBlobIds());
  }
  async withBlobStore(t, r) {
    let e = this.retainAgent(t),
      s = this.getOrCreate(t).then((i) => r(i.sqliteStore));
    this.writes.set(s, t);
    try {
      return await s;
    } finally {
      (this.writes.delete(s), await e());
    }
  }
  async getFullConversation(t) {
    let { sqliteStore: r, agentStore: e } = await this.getOrCreate(t);
    return (r.reloadMetadata(), await e.resetFromDb(Ir()), e.getFullConversation(Ir()));
  }
  async dispose() {
    let t = [...this.stores],
      r = [...this.writes];
    this.stores.clear();
    let e,
      s = new Promise((o) => {
        e = setTimeout(o, Kq);
      }),
      i = t.map(async ([o, a]) => {
        let u = Promise.race([Promise.allSettled(r.filter(([, l]) => l === o).map(([l]) => l)), s])
          .then(() => a.ready)
          .then(
            (l) => l.sqliteStore.dispose(),
            () => {
              return;
            },
          );
        this.closing.set(o, u);
        try {
          await u;
        } finally {
          if (this.closing.get(o) === u) this.closing.delete(o);
        }
      });
    (Promise.allSettled(i).then(() => clearTimeout(e)), await Promise.all(i));
  }
  retainAgent(t) {
    return this.holds.retain(t);
  }
  async closeAgent(t) {
    let r = this.stores.get(t);
    if (
      !r ||
      r.opened?.sqliteStore.isDegraded ||
      (r.afterClose && !r.opened) ||
      [...this.writes.values()].includes(t)
    )
      return;
    this.stores.delete(t);
    let e = r.ready.then(
      (s) => s.sqliteStore.dispose(),
      () => {
        return;
      },
    );
    this.closing.set(t, e);
    try {
      await e;
    } finally {
      if (this.closing.get(t) === e) this.closing.delete(t);
    }
  }
  async deleteAgent(t) {
    let r = this.stores.get(t);
    if (r) {
      this.stores.delete(t);
      let s = await r.ready.catch(() => {
        return;
      });
      if (s)
        await s.sqliteStore.dispose().catch(() => {
          return;
        });
    }
    let e = ig(this.options.stateRoot, "agents", qy(t));
    await Fq(e, { recursive: !0, force: !0 });
  }
  async getOrCreate(t) {
    let r = this.stores.get(t);
    if (r) return r.ready;
    let e = {
      afterClose: this.closing.has(t),
      ready: this.createEntry(t).then(
        (s) => ((e.opened = s), s),
        (s) => {
          if (this.stores.get(t) === e) this.stores.delete(t);
          throw s;
        },
      ),
    };
    return (this.stores.set(t, e), e.ready);
  }
  async createEntry(t) {
    await this.closing.get(t)?.catch(() => {
      return;
    });
    let r = ig(this.options.stateRoot, "agents"),
      e = ig(r, qy(t));
    (Ah(this.options.stateRoot), Ah(r), Ah(e));
    await Promise.resolve().then(() => R_());
    let i = await aw.initAndLoad(ig(e, "store.db"), { keepOtherFiles: !0 });
    try {
      i.set("agentId", t);
      let o = new tw(i, i);
      return (await o.resetFromDb(Ir()), { sqliteStore: i, agentStore: o });
    } catch (o) {
      throw (
        await i.dispose().catch(() => {
          return;
        }),
        o
      );
    }
  }
}
function qy(t) {
  return `agent-${Cq("sha256").update(t).digest("hex")}`;
}
var Kq = 5000;
var D_ = p(() => {
  rw();
  Th();
  Sy();
});
function C_() {
  return `agent-${Hg()}`;
}
function Iy() {
  return `run-${Hg()}`;
}
var U_ = p(() => {
  Nh();
});
function og(t) {
  return Yq.has(t);
}
var Yq;
var F_ = p(() => {
  Yq = new Set(["FINISHED", "ERROR", "CANCELLED", "EXPIRED"]);
});
import { dirname as jq, join as Hq } from "path";
function Y_(t) {
  if (t.length === 0) return [];
  let r = [];
  for (let e = 0; e < t.length; e += K_) r.push(t.slice(e, e + K_));
  return r;
}
function ii() {
  return new Date().toISOString();
}
function uw(t) {
  return t ? new Date(t) : null;
}
function oi(t, r) {
  if (!t) return r;
  return JSON.parse(t);
}
function wn(t) {
  return JSON.stringify(t);
}
function gn(t) {
  return t ? wn(t) : null;
}
function Wq(t) {
  if (t.model === null) return null;
  return {
    id: t.model,
    ...(t.model_params_json !== null ? { params: oi(t.model_params_json, []) } : {}),
    ...(t.model_max_mode === 1 ? { maxMode: !0 } : {}),
  };
}
function Py(t) {
  let r = t?.params;
  return r && r.length > 0 ? wn(r) : null;
}
function Ny(t) {
  return t?.maxMode === !0 ? 1 : null;
}
function j_(t) {
  return t != null && (t.includes("\x00") || !t.isWellFormed()) ? JSON.stringify(t) : null;
}
function Ty(t) {
  return {
    agentId: t.agent_id,
    workspaceRef: t.workspace_ref,
    status: t.status,
    activeRunId: t.active_run_id,
    latestCheckpointRef: oi(t.latest_checkpoint_ref_json, null),
    name: t.name,
    createdAt: new Date(t.created_at),
    updatedAt: new Date(t.updated_at),
    metadata: oi(t.metadata_json, {}),
  };
}
function cw(t) {
  return {
    runId: t.run_id,
    requestId: t.request_id,
    agentId: t.agent_id,
    turnNumber: t.turn_number,
    status: t.status,
    model: Wq(t),
    startCheckpointRef: oi(t.start_checkpoint_ref_json, null),
    latestCheckpointRef: oi(t.latest_checkpoint_ref_json, null),
    errorCode: t.error_code,
    usageRef: t.usage_ref,
    usage: oi(t.usage_json ?? null, null),
    result: oi(t.result_json, t.result),
    resume: t.resume ?? null,
    createdAt: new Date(t.created_at),
    updatedAt: new Date(t.updated_at),
    startedAt: uw(t.started_at),
    finishedAt: uw(t.finished_at),
    cancelledAt: uw(t.cancelled_at),
    expiredAt: uw(t.expired_at),
  };
}
function H_(t) {
  let r = t?.limit ?? 50,
    e = t?.cursor ? Number.parseInt(t.cursor, 10) : 0,
    s = Number.isFinite(e) && e > 0 ? e : 0;
  return { limit: r, offset: s };
}
class lw {
  options;
  driverPromise;
  disposed = !1;
  resumeColumn = !1;
  static async open(t) {
    let r = new lw(t);
    return (await r.getDriver(), r);
  }
  constructor(t) {
    this.options = t;
  }
  get stateRoot() {
    return this.options.stateRoot;
  }
  get dbPath() {
    return Hq(this.options.stateRoot, "index.db");
  }
  async createAgent(t) {
    let r = await this.getDriver();
    return z(r, () => {
      let e = t.agentId ?? C_(),
        s = Iy(),
        i = ii();
      (r.run(
        `INSERT INTO agents (
          agent_id, workspace_ref, status, active_run_id,
          latest_checkpoint_ref_json, name,
          metadata_json, created_at, updated_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [e, t.workspaceRef, "IDLE", s, null, t.name ?? null, wn(t.metadata ?? {}), i, i],
      ),
        r.run(
          `INSERT INTO runs (
          run_id, request_id, agent_id, turn_number, status, model, model_params_json,
          start_checkpoint_ref_json, latest_checkpoint_ref_json,
          error_code, usage_ref, usage_json, result,
          created_at, updated_at, started_at, finished_at,
          cancelled_at, expired_at, model_max_mode
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
          [
            s,
            t.requestId ?? null,
            e,
            1,
            "QUEUED",
            t.model?.id ?? null,
            Py(t.model),
            null,
            null,
            null,
            null,
            null,
            null,
            i,
            i,
            null,
            null,
            null,
            null,
            Ny(t.model),
          ],
        ));
      let o = this.getAgentFromDb(r, e),
        a = this.getRunFromDb(r, e, s);
      if (!o || !a) throw Error(`Failed to create agent ${e}`);
      return { agent: o, run: a };
    });
  }
  async createFollowUpRun(t, r) {
    let e = await this.getAgent(t);
    if (!e) throw Error(`Agent ${t} not found`);
    if (e.status === "ARCHIVED")
      throw Error(`Cannot create follow-up run on archived agent ${t}. Unarchive it first.`);
    let s = await hy(this, t);
    if (s.busy !== void 0) throw new eg({ agentId: t, runId: s.busy.runId });
    let i;
    try {
      i = await this.insertFollowUpRun(t, r);
    } catch (o) {
      throw py(o, s.closedRunId);
    }
    return s.closedRunId === void 0 ? i : { ...i, closedOrphanRunId: s.closedRunId };
  }
  async insertFollowUpRun(t, r) {
    let e = await this.getDriver();
    return z(e, () => {
      let s = this.getAgentFromDb(e, t);
      if (!s) throw Error(`Agent ${t} not found`);
      if (s.status === "ARCHIVED")
        throw Error(`Cannot create follow-up run on archived agent ${t}. Unarchive it first.`);
      if (s.activeRunId) {
        let g = this.getRunFromDb(e, t, s.activeRunId);
        if (g && !og(g.status)) throw new eg({ agentId: t, runId: s.activeRunId });
      }
      let i =
        r.resumeAfterTurn === void 0
          ? void 0
          : e.get(
              "SELECT run_id FROM runs WHERE agent_id = ? AND turn_number > ? AND started_at IS NOT NULL LIMIT 1",
              [t, r.resumeAfterTurn],
            );
      if (i) throw new eg({ agentId: t, runId: i.run_id, message: dy(i.run_id) });
      let o = e.get("SELECT COUNT(*) as count FROM runs WHERE agent_id = ?", [t]),
        a = Iy(),
        u = ii();
      (e.run(
        `INSERT INTO runs (
          run_id, request_id, agent_id, turn_number, status, model, model_params_json,
          start_checkpoint_ref_json, latest_checkpoint_ref_json,
          error_code, usage_ref, usage_json, result,
          created_at, updated_at, started_at, finished_at,
          cancelled_at, expired_at, model_max_mode
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [
          a,
          r.requestId ?? null,
          t,
          (o?.count ?? 0) + 1,
          "QUEUED",
          r.model?.id ?? null,
          Py(r.model),
          gn(s.latestCheckpointRef),
          s.latestCheckpointRef ? gn(s.latestCheckpointRef) : null,
          null,
          null,
          null,
          null,
          u,
          u,
          null,
          null,
          null,
          null,
          Ny(r.model),
        ],
      ),
        e.run(
          "UPDATE agents SET active_run_id = ?, status = ?, metadata_json = ?, updated_at = ? WHERE agent_id = ?",
          [a, "IDLE", wn(sw({ ...s.metadata, ...r.metadata })), u, t],
        ));
      let l = this.getRunFromDb(e, t, a);
      if (!l) throw Error(`Failed to create run ${a}`);
      return l;
    });
  }
  async listAgents(t) {
    let r = await this.getDriver(),
      { limit: e, offset: s } = H_(t),
      i = r.all("SELECT * FROM agents ORDER BY updated_at DESC LIMIT ? OFFSET ?", [e + 1, s]),
      o = i.slice(0, e),
      a = i.length > e ? String(s + e) : void 0;
    return { items: o.map(Ty), ...(a ? { nextCursor: a } : {}) };
  }
  async getAgent(t) {
    let r = await this.getDriver();
    return this.getAgentFromDb(r, t);
  }
  async listRuns(t, r) {
    let e = await this.getDriver(),
      { limit: s, offset: i } = H_(r),
      o = e.all("SELECT * FROM runs WHERE agent_id = ? ORDER BY turn_number ASC LIMIT ? OFFSET ?", [
        t,
        s + 1,
        i,
      ]),
      a = o.slice(0, s),
      u = o.length > s ? String(i + s) : void 0;
    return { items: a.map(cw), ...(u ? { nextCursor: u } : {}) };
  }
  async getRun(t, r) {
    let e = await this.getDriver();
    return this.getRunFromDb(e, t, r);
  }
  async markRunStarting(t, r, e) {
    let s = e?.resume ?? null,
      i = await this.getDriver();
    (z(i, () => {
      this.addResumeColumn(i);
      let o = this.requireRunFromDb(i, t, r);
      if (og(o.status)) throw Error(`Cannot start terminal run ${r}`);
      let a = this.getAgentFromDb(i, t);
      if (!a) throw Error(`Agent ${t} not found`);
      if (a.activeRunId !== r) throw Error(`Cannot start run ${r}: agent ${t} has moved to another run`);
      let u = ii();
      (i.run(
        `UPDATE agents
          SET active_run_id = ?,
              status = CASE
                WHEN status = 'ARCHIVED' THEN status
                ELSE 'RUNNING'
              END,
              metadata_json = ?,
              updated_at = ?
          WHERE agent_id = ?`,
        [r, wn(ly(a.metadata, r)), u, t],
      ),
        i.run(
          "UPDATE runs SET request_id = COALESCE(?, request_id), resume = COALESCE(?, resume), status = ?, started_at = COALESCE(started_at, ?), updated_at = ? WHERE run_id = ? AND agent_id = ?",
          [e?.requestId ?? null, s, "RUNNING", u, u, r, t],
        ));
    }),
      (this.resumeColumn = !0));
  }
  async patchCheckpoint(t, r, e) {
    let s = await this.getDriver();
    z(s, () => {
      this.requireRunFromDb(s, t, r);
      let i = ii();
      (s.run(
        `UPDATE runs
          SET latest_checkpoint_ref_json = ?,
              updated_at = ?
          WHERE run_id = ? AND agent_id = ?`,
        [gn(e), i, r, t],
      ),
        s.run(
          `UPDATE agents
          SET latest_checkpoint_ref_json = ?,
              updated_at = ?
          WHERE agent_id = ?`,
          [gn(e), i, t],
        ));
    });
  }
  async markRunTerminal(t, r, e) {
    let s = await this.getDriver();
    z(s, () => {
      let i = this.requireRunFromDb(s, t, r);
      if (og(i.status)) {
        if (e.usage !== void 0 && (i.usage === null || i.usage === void 0)) {
          let y = e.usage === null ? null : JSON.stringify(e.usage);
          s.run("UPDATE runs SET usage_json = ? WHERE run_id = ? AND agent_id = ?", [y, r, t]);
        }
        return;
      }
      let o = ii(),
        a = e.usage !== void 0 ? e.usage : (i.usage ?? null),
        u = a === null || a === void 0 ? null : JSON.stringify(a),
        l = e.result ?? i.result;
      s.run(
        `UPDATE runs
          SET status = ?,
              error_code = COALESCE(?, error_code),
              usage_ref = COALESCE(?, usage_ref),
              usage_json = ?,
              result = ?,
              result_json = ?,
              updated_at = ?,
              finished_at = CASE WHEN ? = 'FINISHED' THEN ? ELSE finished_at END,
              cancelled_at = CASE WHEN ? = 'CANCELLED' THEN ? ELSE cancelled_at END,
              expired_at = CASE WHEN ? = 'EXPIRED' THEN ? ELSE expired_at END
          WHERE run_id = ? AND agent_id = ?`,
        [
          e.status,
          e.errorCode ?? null,
          e.usageRef ?? null,
          u,
          l,
          j_(l),
          o,
          e.status,
          o,
          e.status,
          o,
          e.status,
          o,
          r,
          t,
        ],
      );
      let g = this.getAgentFromDb(s, t);
      if (!g) throw Error(`Agent ${t} not found`);
      if (!my(g.activeRunId, r)) return;
      s.run(
        `UPDATE agents
          SET active_run_id = NULL,
              status = CASE
                WHEN status = 'ARCHIVED' THEN status
                WHEN ? = 'ERROR' THEN 'ERROR'
                ELSE 'IDLE'
              END,
              metadata_json = ?,
              updated_at = ?
          WHERE agent_id = ?`,
        [e.status, wn(sw(g.metadata)), o, t],
      );
    });
  }
  async cancelRun(t, r) {
    await this.markRunTerminal(t, r, { status: "CANCELLED" });
  }
  async archiveAgent(t) {
    let r = await this.getDriver();
    z(r, () => {
      if (!this.getAgentFromDb(r, t)) throw Error(`Agent ${t} not found`);
      let s = ii();
      r.run("UPDATE agents SET status = 'ARCHIVED', updated_at = ? WHERE agent_id = ?", [s, t]);
    });
  }
  async unarchiveAgent(t) {
    let r = await this.getDriver();
    z(r, () => {
      if (!this.getAgentFromDb(r, t)) throw Error(`Agent ${t} not found`);
      let s = ii();
      r.run("UPDATE agents SET status = 'IDLE', updated_at = ? WHERE agent_id = ?", [s, t]);
    });
  }
  async deleteAgent(t) {
    let r = await this.getDriver();
    z(r, () => {
      let e = this.getAgentFromDb(r, t);
      if (!e) throw Error(`Agent ${t} not found`);
      if (e.activeRunId) {
        let s = this.getRunFromDb(r, t, e.activeRunId);
        if (s && !og(s.status))
          throw Error(
            `Cannot delete agent ${t}: active run ${e.activeRunId} is not terminal. Call run.cancel() first.`,
          );
      }
      (r.run("DELETE FROM runs WHERE agent_id = ?", [t]),
        r.run("DELETE FROM agents WHERE agent_id = ?", [t]));
    });
  }
  async upsertAgentRecord(t) {
    let r = await this.getDriver();
    z(r, () => {
      let e = this.getAgentFromDb(r, t.agentId),
        s = t.createdAt.toISOString(),
        i = t.updatedAt.toISOString();
      if (e) {
        r.run(
          `UPDATE agents SET
            workspace_ref = ?,
            status = ?,
            active_run_id = ?,
            latest_checkpoint_ref_json = ?,
            name = ?,
            metadata_json = ?,
            updated_at = ?
          WHERE agent_id = ?`,
          [
            t.workspaceRef,
            t.status,
            t.activeRunId,
            gn(t.latestCheckpointRef),
            t.name,
            wn(t.metadata),
            i,
            t.agentId,
          ],
        );
        return;
      }
      r.run(
        `INSERT INTO agents (
          agent_id, workspace_ref, status, active_run_id,
          latest_checkpoint_ref_json, name,
          metadata_json, created_at, updated_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [
          t.agentId,
          t.workspaceRef,
          t.status,
          t.activeRunId,
          gn(t.latestCheckpointRef),
          t.name,
          wn(t.metadata),
          s,
          i,
        ],
      );
    });
  }
  async upsertRunRecord(t) {
    let r = await this.getDriver();
    (z(r, () => {
      this.addResumeColumn(r);
      let e = this.getRunFromDb(r, t.agentId, t.runId),
        s = t.createdAt.toISOString(),
        i = t.updatedAt.toISOString(),
        o = t.startedAt?.toISOString() ?? null,
        a = t.finishedAt?.toISOString() ?? null,
        u = t.cancelledAt?.toISOString() ?? null,
        l = t.expiredAt?.toISOString() ?? null,
        g = t.usage === null || t.usage === void 0 ? null : JSON.stringify(t.usage),
        y = [
          t.requestId ?? null,
          t.turnNumber,
          t.status,
          t.model?.id ?? null,
          Py(t.model),
          gn(t.startCheckpointRef),
          gn(t.latestCheckpointRef),
          t.errorCode,
          t.usageRef,
          g,
          t.result,
          i,
          o,
          a,
          u,
          l,
          Ny(t.model),
          j_(t.result),
          t.resume ?? null,
        ];
      if (e) {
        r.run(
          `UPDATE runs SET
            request_id = ?,
            turn_number = ?,
            status = ?,
            model = ?,
            model_params_json = ?,
            start_checkpoint_ref_json = ?,
            latest_checkpoint_ref_json = ?,
            error_code = ?,
            usage_ref = ?,
            usage_json = ?,
            result = ?,
            updated_at = ?,
            started_at = ?,
            finished_at = ?,
            cancelled_at = ?,
            expired_at = ?,
            model_max_mode = ?,
            result_json = ?,
            resume = ?
          WHERE run_id = ? AND agent_id = ?`,
          [...y, t.runId, t.agentId],
        );
        return;
      }
      r.run(
        `INSERT INTO runs (
          run_id, request_id, agent_id, turn_number, status, model, model_params_json,
          start_checkpoint_ref_json, latest_checkpoint_ref_json,
          error_code, usage_ref, usage_json, result,
          created_at, updated_at, started_at, finished_at,
          cancelled_at, expired_at, model_max_mode, result_json, resume
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [t.runId, ...y.slice(0, 1), t.agentId, ...y.slice(1, 11), s, ...y.slice(11)],
      );
    }),
      (this.resumeColumn = !0));
  }
  async listAllAgentRecords() {
    return (await this.getDriver()).all("SELECT * FROM agents", []).map(Ty);
  }
  async listAllRunRecords(t) {
    let r = await this.getDriver();
    if (t && t.length > 0) {
      let s = [];
      for (let i of Y_(t)) {
        let o = i.map(() => "?").join(", "),
          a = r.all(`SELECT * FROM runs WHERE agent_id IN (${o})`, [...i]);
        s.push(...a.map(cw));
      }
      return s;
    }
    return r.all("SELECT * FROM runs", []).map(cw);
  }
  async deleteRunRecordsForAgents(t) {
    if (t.length === 0) return;
    let r = await this.getDriver();
    z(r, () => {
      for (let e of Y_(t)) {
        let s = e.map(() => "?").join(", ");
        r.run(`DELETE FROM runs WHERE agent_id IN (${s})`, [...e]);
      }
    });
  }
  async deleteRunRecordsByKeys(t) {
    if (t.length === 0) return;
    let r = await this.getDriver();
    z(r, () => {
      for (let { agentId: e, runId: s } of t)
        r.run("DELETE FROM runs WHERE agent_id = ? AND run_id = ?", [e, s]);
    });
  }
  async dispose() {
    if (((this.disposed = !0), !this.driverPromise)) return;
    let t = await this.driverPromise.catch(() => {
      return;
    });
    if (t) t.close();
    this.driverPromise = void 0;
  }
  async getDriver() {
    if (this.disposed) throw Error("SqliteAgentRunStore has been disposed");
    if (this.driverPromise) return this.driverPromise;
    let r = (async () => {
      let e = jq(this.dbPath);
      Ah(e);
      let s = await Oh(this.dbPath);
      try {
        this.resumeColumn = Xq(s);
      } catch (i) {
        throw (s.close(), i);
      }
      return s;
    })().catch((e) => {
      if (this.driverPromise === r) this.driverPromise = void 0;
      throw e;
    });
    return ((this.driverPromise = r), r);
  }
  addResumeColumn(t) {
    if (this.resumeColumn) return;
    try {
      t.exec("ALTER TABLE runs ADD COLUMN resume TEXT");
    } catch (r) {
      if (!String(r).includes("duplicate column name")) throw r;
    }
  }
  getAgentFromDb(t, r) {
    let e = t.get("SELECT * FROM agents WHERE agent_id = ?", [r]);
    return e ? Ty(e) : null;
  }
  getRunFromDb(t, r, e) {
    let s = t.get("SELECT * FROM runs WHERE run_id = ? AND agent_id = ?", [e, r]);
    return s ? cw(s) : null;
  }
  requireRunFromDb(t, r, e) {
    let s = this.getRunFromDb(t, r, e);
    if (!s) throw Error(`Run ${e} not found for agent ${r}`);
    return s;
  }
}
function Xq(t) {
  (kh(t),
    t.exec(`PRAGMA synchronous = NORMAL;
     PRAGMA foreign_keys = ON;
     CREATE TABLE IF NOT EXISTS agents (
       agent_id TEXT PRIMARY KEY,
       workspace_ref TEXT NOT NULL,
       status TEXT NOT NULL,
       active_run_id TEXT,
       latest_checkpoint_ref_json TEXT,
       name TEXT,
       metadata_json TEXT NOT NULL DEFAULT '{}',
       created_at TEXT NOT NULL,
       updated_at TEXT NOT NULL
     );
     CREATE TABLE IF NOT EXISTS runs (
       run_id TEXT PRIMARY KEY,
       request_id TEXT,
       agent_id TEXT NOT NULL REFERENCES agents(agent_id),
       turn_number INTEGER NOT NULL,
       status TEXT NOT NULL,
       model TEXT,
       model_params_json TEXT,
       start_checkpoint_ref_json TEXT,
       latest_checkpoint_ref_json TEXT,
       error_code TEXT,
       usage_ref TEXT,
       usage_json TEXT,
       result TEXT,
       created_at TEXT NOT NULL,
       updated_at TEXT NOT NULL,
       started_at TEXT,
       finished_at TEXT,
       cancelled_at TEXT,
       expired_at TEXT,
       model_max_mode INTEGER,
       result_json TEXT,
       resume TEXT,
       UNIQUE(agent_id, turn_number)
     );`));
  let r = t.all("PRAGMA table_info(runs)");
  if (!r.some((e) => e.name === "request_id")) t.exec("ALTER TABLE runs ADD COLUMN request_id TEXT");
  if (!r.some((e) => e.name === "model_params_json"))
    t.exec("ALTER TABLE runs ADD COLUMN model_params_json TEXT");
  if (!r.some((e) => e.name === "result")) t.exec("ALTER TABLE runs ADD COLUMN result TEXT");
  if (!r.some((e) => e.name === "usage_json")) t.exec("ALTER TABLE runs ADD COLUMN usage_json TEXT");
  if (!r.some((e) => e.name === "model_max_mode"))
    t.exec("ALTER TABLE runs ADD COLUMN model_max_mode INTEGER");
  if (!r.some((e) => e.name === "result_json")) t.exec("ALTER TABLE runs ADD COLUMN result_json TEXT");
  return r.some((e) => e.name === "resume");
}
var K_ = 100;
var W_ = p(() => {
  U_();
  iw();
  Sy();
  ow();
  sg();
  F_();
});
function X_(t) {
  if (!t) return 0;
  if (!/^\d+$/.test(t)) throw Error(`Invalid run event offset ${t}`);
  let r = Number.parseInt(t, 10);
  if (!Number.isFinite(r) || r < 0) throw Error(`Invalid run event offset ${t}`);
  return r;
}
import { existsSync as zq, mkdirSync as Vq } from "fs";
import { dirname as Zq, join as Gq } from "path";
function Qq() {
  return new Date().toISOString();
}
function z_(t) {
  return {
    runId: t.run_id,
    seq: t.seq,
    offset: t.offset,
    eventType: t.event_type,
    payload: t.payload_json ? JSON.parse(t.payload_json) : null,
    payloadRef: t.payload_ref,
    idempotencyKey: t.idempotency_key,
    createdAt: new Date(t.created_at),
  };
}
class mw {
  options;
  driverPromise;
  disposed = !1;
  static async open(t) {
    let r = new mw(t);
    return (await r.getDriver(), r);
  }
  constructor(t) {
    this.options = t;
  }
  get dbPath() {
    return Gq(this.options.stateRoot, "index.db");
  }
  async appendRunEvent(t) {
    let r = await this.getDriver();
    r.exec("BEGIN IMMEDIATE");
    try {
      let e = t.idempotencyKey ?? null;
      if (e) {
        let u = r.get(
          `SELECT *
            FROM run_events
            WHERE run_id = ? AND idempotency_key = ?
            LIMIT 1`,
          [t.runId, e],
        );
        if (u) return (r.exec("COMMIT"), z_(u));
      }
      let i =
          (r.get("SELECT MAX(seq) as max_seq FROM run_events WHERE run_id = ?", [t.runId])?.max_seq ??
            0) + 1,
        o = String(i),
        a = Qq();
      return (
        r.run(
          `INSERT INTO run_events (
          run_id, seq, offset, event_type, payload_json, payload_ref, idempotency_key, created_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
          [t.runId, i, o, t.eventType, JSON.stringify(t.payload ?? null), t.payloadRef ?? null, e, a],
        ),
        r.exec("COMMIT"),
        {
          runId: t.runId,
          seq: i,
          offset: o,
          eventType: t.eventType,
          payload: t.payload ?? null,
          payloadRef: t.payloadRef ?? null,
          idempotencyKey: e,
          createdAt: new Date(a),
        }
      );
    } catch (e) {
      try {
        r.exec("ROLLBACK");
      } catch {}
      throw e;
    }
  }
  async listRunEvents(t) {
    let r = await this.getDriver(),
      e = X_(t.afterOffset),
      s = t.limit ?? 100,
      i = r.all(
        `SELECT *
        FROM run_events
        WHERE run_id = ? AND seq > ?
        ORDER BY seq ASC
        LIMIT ?`,
        [t.runId, e, s + 1],
      ),
      o = i.length > s,
      a = i.slice(0, s).map(z_);
    return { events: a, ...(o && a.length > 0 ? { nextOffset: a[a.length - 1]?.offset } : {}) };
  }
  async deleteRunEvents(t) {
    (await this.getDriver()).run("DELETE FROM run_events WHERE run_id = ?", [t.runId]);
  }
  async dispose() {
    if (((this.disposed = !0), !this.driverPromise)) return;
    let t = await this.driverPromise.catch(() => {
      return;
    });
    if (t) t.close();
    this.driverPromise = void 0;
  }
  async getDriver() {
    if (this.disposed) throw Error("SqliteRunEventStore has been disposed");
    if (this.driverPromise) return this.driverPromise;
    let r = (async () => {
      let e = Zq(this.dbPath);
      if (!zq(e)) Vq(e, { recursive: !0 });
      let s = await Oh(this.dbPath);
      try {
        Mq(s);
      } catch (i) {
        throw (s.close(), i);
      }
      return s;
    })().catch((e) => {
      if (this.driverPromise === r) this.driverPromise = void 0;
      throw e;
    });
    return ((this.driverPromise = r), r);
  }
}
function Mq(t) {
  if (
    (kh(t),
    t.exec(`PRAGMA synchronous = NORMAL;
     PRAGMA foreign_keys = ON;
     CREATE TABLE IF NOT EXISTS run_events (
       run_id TEXT NOT NULL,
       seq INTEGER NOT NULL,
       offset TEXT NOT NULL,
       event_type TEXT NOT NULL,
       payload_json TEXT,
       payload_ref TEXT,
       idempotency_key TEXT,
       created_at TEXT NOT NULL,
       PRIMARY KEY (run_id, seq),
       UNIQUE(run_id, offset)
     );`),
    !t.all("PRAGMA table_info(run_events)").some((e) => e.name === "idempotency_key"))
  )
    t.exec("ALTER TABLE run_events ADD COLUMN idempotency_key TEXT");
  t.exec(`CREATE UNIQUE INDEX IF NOT EXISTS run_events_idempotency_key_idx
      ON run_events (run_id, idempotency_key)
      WHERE idempotency_key IS NOT NULL`);
}
var V_ = p(() => {
  ow();
  sg();
});
async function tb(t) {
  await Promise.resolve().then(() => D_());
  return new by({ stateRoot: t.stateRoot });
}
async function rb(t) {
  await Promise.resolve().then(() => W_());
  return lw.open(t);
}
async function nb(t) {
  await Promise.resolve().then(() => V_());
  return mw.open(t);
}
function eb() {
  return x_();
}
async function Z_(t) {
  return {
    store: await rb(t),
    checkpointStore: await tb(t),
    eventStore: await nb(t),
    eventNotifier: eb(),
  };
}
var G_ = () => {};
rw();
Th();
function vh(t) {
  return {
    agentId: t.agentId,
    cwd: t.workspaceRef,
    status: W1(t.status),
    activeRunId: t.activeRunId ?? null,
    latestCheckpoint: t.latestCheckpointRef ? iy(t.latestCheckpointRef) : null,
    name: t.name ?? null,
    createdAt: t.createdAt.getTime(),
    updatedAt: t.updatedAt.getTime(),
    sdkMetadata: t.metadata,
  };
}
function ei(t) {
  let r = t.finishedAt?.getTime() ?? t.cancelledAt?.getTime() ?? t.expiredAt?.getTime() ?? null;
  return {
    runId: t.runId,
    requestId: t.requestId ?? null,
    agentId: t.agentId,
    turnNumber: t.turnNumber,
    status: z1(t.status),
    model: t.model ?? null,
    result: t.result ?? null,
    error: t.errorCode ?? null,
    usageRef: t.usageRef ?? null,
    usage: t.usage ?? null,
    resume: t.resume ?? null,
    createdAt: t.createdAt.getTime(),
    updatedAt: t.updatedAt.getTime(),
    startedAt: t.startedAt?.getTime() ?? null,
    endedAt: r,
    startCheckpointRef: t.startCheckpointRef ? iy(t.startCheckpointRef) : null,
    latestCheckpointRef: t.latestCheckpointRef ? iy(t.latestCheckpointRef) : null,
  };
}
function nw(t) {
  return {
    agentId: t.agentId,
    workspaceRef: t.cwd,
    status: X1(t.status),
    activeRunId: t.activeRunId ?? null,
    latestCheckpointRef: t.latestCheckpoint ? oy(t.latestCheckpoint) : null,
    name: t.name ?? null,
    createdAt: new Date(t.createdAt),
    updatedAt: new Date(t.updatedAt),
    metadata: t.sdkMetadata ?? {},
  };
}
function ew(t) {
  let r = V1(t.status),
    e = t.endedAt ? new Date(t.endedAt) : null;
  return {
    runId: t.runId,
    requestId: t.requestId ?? null,
    agentId: t.agentId,
    turnNumber: t.turnNumber,
    status: r,
    model: t.model ?? null,
    startCheckpointRef: t.startCheckpointRef ? oy(t.startCheckpointRef) : null,
    latestCheckpointRef: t.latestCheckpointRef ? oy(t.latestCheckpointRef) : null,
    errorCode: t.error ?? null,
    result: t.result ?? null,
    usageRef: t.usageRef ?? null,
    usage: t.usage ?? null,
    resume: t.resume ?? null,
    createdAt: new Date(t.createdAt),
    updatedAt: new Date(t.updatedAt),
    startedAt: t.startedAt ? new Date(t.startedAt) : null,
    finishedAt: r === "FINISHED" ? e : null,
    cancelledAt: r === "CANCELLED" ? e : null,
    expiredAt: r === "EXPIRED" ? e : null,
  };
}
function iy(t) {
  return { schemaVersion: 1, rootBlobId: t.blobId };
}
function oy(t) {
  return { blobId: t.rootBlobId, storeKind: "local-agent-store" };
}
function W1(t) {
  switch (t) {
    case "IDLE":
      return "idle";
    case "RUNNING":
      return "running";
    case "ERROR":
      return "error";
    case "ARCHIVED":
      return "archived";
    default:
      throw Error("unexpected agent lifecycle status");
  }
}
function X1(t) {
  switch (t) {
    case "idle":
      return "IDLE";
    case "running":
      return "RUNNING";
    case "error":
      return "ERROR";
    case "archived":
      return "ARCHIVED";
    default:
      throw Error("unexpected local agent status");
  }
}
function z1(t) {
  switch (t) {
    case "QUEUED":
      return "queued";
    case "CREATING":
      return "running";
    case "RUNNING":
      return "running";
    case "FINISHED":
      return "finished";
    case "ERROR":
      return "error";
    case "CANCELLED":
      return "cancelled";
    case "EXPIRED":
      return "expired";
    default:
      throw Error("unexpected run lifecycle status");
  }
}
function V1(t) {
  switch (t) {
    case "queued":
      return "QUEUED";
    case "running":
      return "RUNNING";
    case "finished":
      return "FINISHED";
    case "error":
      return "ERROR";
    case "cancelled":
      return "CANCELLED";
    case "expired":
      return "EXPIRED";
    default:
      throw Error("unexpected local run status");
  }
}
var ay = Symbol.for("@cursor/sdk/followUpClaim");
iw();
jg();
Ww();
iw();
function l_(t, r) {
  if (!r?.agentIds?.length && r?.cwd === void 0) return !0;
  if (r.agentIds?.length && !r.agentIds.includes(t.agentId)) return !1;
  if (r.cwd !== void 0 && t.cwd !== r.cwd) return !1;
  return !0;
}
function m_(t, r) {
  if (!r?.agentIds?.length && !r?.blobIds?.length) return !0;
  if (r.agentIds?.length && !r.agentIds.includes(t.agentId)) return !1;
  if (r.blobIds?.length && !r.blobIds.includes(t.blobId)) return !1;
  return !0;
}
function f_(t, r) {
  let e = [...t].sort((u, l) => u.localeCompare(l)),
    s = r?.limit ?? 50,
    i = e;
  if (r?.cursor) i = e.filter((u) => u > r.cursor);
  let o = i.slice(0, s),
    a = o.at(-1);
  return { items: o, ...(i.length > s && a ? { nextCursor: a } : {}) };
}
function gy(t, r) {
  if (!r?.agentIds?.length && !r?.runIds?.length) return !0;
  if (r.agentIds?.length && !r.agentIds.includes(t.agentId)) return !1;
  if (r.runIds?.length && !r.runIds.includes(t.runId)) return !1;
  return !0;
}
function d_(t, r) {
  let s = [...(r?.cwd === void 0 ? t : t.filter((l) => l.cwd === r.cwd))].sort(aq),
    i = r?.limit ?? 50,
    o = s;
  if (r?.cursor) {
    let l = mq(r.cursor);
    o = s.filter((g) => cq(g, l));
  }
  let a = o.slice(0, i),
    u = a.at(-1);
  return {
    items: a.map((l) => structuredClone(l)),
    ...(o.length > i && u ? { nextCursor: h_({ updatedAt: u.updatedAt, agentId: u.agentId }) } : {}),
  };
}
function p_(t, r) {
  let e = [...t].sort(uq),
    s = r?.limit ?? 50,
    i = e;
  if (r?.cursor) {
    let u = fq(r.cursor);
    i = e.filter((l) => lq(l, u));
  }
  let o = i.slice(0, s),
    a = o.at(-1);
  return {
    items: o.map((u) => structuredClone(u)),
    ...(i.length > s && a ? { nextCursor: h_({ turnNumber: a.turnNumber, runId: a.runId }) } : {}),
  };
}
function aq(t, r) {
  if (r.updatedAt !== t.updatedAt) return r.updatedAt - t.updatedAt;
  return r.agentId.localeCompare(t.agentId);
}
function uq(t, r) {
  if (t.turnNumber !== r.turnNumber) return t.turnNumber - r.turnNumber;
  return t.runId.localeCompare(r.runId);
}
function cq(t, r) {
  if (t.updatedAt < r.updatedAt) return !0;
  if (t.updatedAt > r.updatedAt) return !1;
  return t.agentId < r.agentId;
}
function lq(t, r) {
  if (t.turnNumber > r.turnNumber) return !0;
  if (t.turnNumber < r.turnNumber) return !1;
  return t.runId > r.runId;
}
function h_(t) {
  return Buffer.from(JSON.stringify(t), "utf8").toString("base64url");
}
function mq(t) {
  let r = g_(t);
  if (typeof r.updatedAt !== "number" || typeof r.agentId !== "string")
    throw Error("Invalid agent list cursor");
  return { updatedAt: r.updatedAt, agentId: r.agentId };
}
function fq(t) {
  let r = g_(t);
  if (typeof r.turnNumber !== "number" || typeof r.runId !== "string")
    throw Error("Invalid run list cursor");
  return { turnNumber: r.turnNumber, runId: r.runId };
}
function dq(t) {
  return typeof t === "object" && t !== null && !Array.isArray(t);
}
function g_(t) {
  try {
    let r = JSON.parse(Buffer.from(t, "base64url").toString("utf8"));
    if (dq(r)) return r;
  } catch {}
  throw Error("Invalid list cursor");
}
Nh();
import { createHash as w_ } from "crypto";
import { existsSync as wy, renameSync as pq } from "fs";
import { homedir as hq } from "os";
import { join as yy } from "path";
function y_(t) {
  let r = yy(Gw(hq(), t), "sdk-agent-store"),
    e = yy(r, w_("sha256").update(t).digest("hex"));
  if (wy(e)) return e;
  let s = gq(t);
  if (s === void 0) return e;
  let i = yy(r, s);
  if (!wy(i)) return e;
  try {
    return (pq(i, e), e);
  } catch {
    return wy(i) ? i : e;
  }
}
function gq(t) {
  try {
    return w_("md5").update(t).digest("hex");
  } catch (r) {
    if (wq(r)) return;
    throw r;
  }
}
function wq(t) {
  if (!(t instanceof Error)) return !1;
  return t.code === "ERR_OSSL_EVP_UNSUPPORTED" || t.message === "Digest method not supported";
}
function sb(t) {
  let r = new Uint8Array(t.length);
  return (r.set(t), r);
}
function Q_(t) {
  return {
    runId: t.runId,
    seq: t.seq,
    offset: t.offset,
    eventType: t.eventType,
    payload: t.payload ?? null,
    payloadRef: t.payloadRef ?? null,
    idempotencyKey: t.idempotencyKey ?? null,
    createdAt: t.createdAt.getTime(),
  };
}
function ib(t) {
  return (
    typeof t === "object" &&
    t !== null &&
    "upsertAgentRecord" in t &&
    typeof t.upsertAgentRecord === "function" &&
    "listAllAgentRecords" in t &&
    typeof t.listAllAgentRecords === "function"
  );
}
function ob(t) {
  return (
    typeof t === "object" &&
    t !== null &&
    "appendRunEvent" in t &&
    typeof t.appendRunEvent === "function"
  );
}
function ab(t) {
  return (
    typeof t === "object" &&
    t !== null &&
    "listCheckpointBlobIds" in t &&
    typeof t.listCheckpointBlobIds === "function" &&
    "getBlobStore" in t &&
    typeof t.getBlobStore === "function"
  );
}
async function M_(t) {
  return (await t.listAllAgentRecords()).map((e) => e.agentId);
}
function ub(t) {
  return {
    append: async (r) => {
      let e = await t.appendRunEvent({
        runId: r.runId,
        eventType: r.eventType,
        payload: r.payload,
        payloadRef: r.payloadRef,
        idempotencyKey: r.idempotencyKey,
      });
      return Q_(e);
    },
    list: async (r) => {
      let e = await t.listRunEvents({
        runId: r.runId,
        afterOffset: r.afterOffset ?? void 0,
        limit: r.limit,
      });
      return {
        items: e.events.map(Q_),
        ...(e.nextOffset !== void 0 ? { nextOffset: e.nextOffset } : {}),
      };
    },
    delete: async (r) => {
      let e = r.filter.runIds ?? [];
      for (let s of e) await t.deleteRunEvents({ runId: s });
    },
  };
}
function cb(t) {
  let r = Ir();
  return {
    get: async ({ agentId: e, blobId: s }) => {
      let i = G(s);
      if (!t.checkpointStore.hasAgent(e)) return null;
      return t.checkpointStore.withBlobStore(e, async (o) => {
        let a = await o.getBlob(r, i);
        return a ? sb(a) : null;
      });
    },
    create: ({ agentId: e, blobId: s, data: i }) =>
      t.checkpointStore.withBlobStore(e, async (o) => {
        if (await o.getBlob(r, G(s))) throw Error(`Checkpoint blob ${s} already exists for agent ${e}`);
        await o.setBlob(r, G(s), i);
      }),
    update: ({ agentId: e, blobId: s, data: i }) =>
      t.checkpointStore.withBlobStore(e, async (o) => {
        if (!(await o.getBlob(r, G(s)))) throw Error(`Checkpoint blob ${s} not found for agent ${e}`);
        await o.setBlob(r, G(s), i);
      }),
    delete: async (e) => {
      let s =
          e.filter.agentIds && e.filter.agentIds.length > 0 ? e.filter.agentIds : await M_(t.runStore),
        i = e.filter.blobIds;
      for (let o of s) {
        if (i?.length) {
          await t.checkpointStore.withBlobStore(o, async (a) => {
            for (let u of i) await a.deleteBlob(u);
          });
          continue;
        }
        await t.checkpointStore.deleteAgent(o);
      }
    },
    list: async (e) => {
      let s = e?.filter,
        i = s?.agentIds && s.agentIds.length > 0 ? s.agentIds : await M_(t.runStore),
        o = [];
      for (let a of i) {
        let u = await t.checkpointStore.listCheckpointBlobIds(a);
        for (let l of u) if (m_({ agentId: a, blobId: l }, s)) o.push(l);
      }
      return f_(o, s);
    },
  };
}
async function lb(t, r) {
  return (await t.runStore.listAllRunRecords([r])).map((s) => s.runId);
}
function mb(t) {
  return {
    get: async ({ agentId: r }) => {
      let e = await t.runStore.getAgent(r);
      return e ? vh(e) : null;
    },
    create: async ({ agent: r }) => {
      if (await t.runStore.getAgent(r.agentId)) throw Error(`Agent ${r.agentId} already exists`);
      await t.runStore.upsertAgentRecord(nw(r));
      let s = await t.runStore.getAgent(r.agentId);
      if (!s) throw Error(`Failed to create agent ${r.agentId}`);
      return vh(s);
    },
    update: async ({ agent: r }) => {
      if (!(await t.runStore.getAgent(r.agentId))) throw Error(`Agent ${r.agentId} not found`);
      await t.runStore.upsertAgentRecord(nw(r));
      let s = await t.runStore.getAgent(r.agentId);
      if (!s) throw Error(`Failed to update agent ${r.agentId}`);
      return vh(s);
    },
    delete: async ({ filter: r }) => {
      let e = (await t.runStore.listAllAgentRecords()).map(vh).filter((s) => l_(s, r));
      if (e.length === 0) throw Error("No agents matched delete filter");
      for (let s of e) {
        let i = await lb(t, s.agentId);
        for (let o of i) await t.eventStore.deleteRunEvents({ runId: o });
        (await t.checkpointStore.deleteAgent(s.agentId), await t.runStore.deleteAgent(s.agentId));
      }
    },
    list: async (r) => {
      let e = (await t.runStore.listAllAgentRecords()).map(vh);
      return d_(e, r?.filter);
    },
  };
}
function fb(t) {
  return {
    get: async ({ agentId: r, runId: e }) => {
      let s = await t.runStore.getRun(r, e);
      return s ? ei(s) : null;
    },
    create: async ({ run: r }) => {
      if (await t.runStore.getRun(r.agentId, r.runId))
        throw Error(`Run ${r.runId} already exists for agent ${r.agentId}`);
      await t.runStore.upsertRunRecord(ew(r));
      let s = await t.runStore.getRun(r.agentId, r.runId);
      if (!s) throw Error(`Failed to create run ${r.runId} for agent ${r.agentId}`);
      return ei(s);
    },
    update: async ({ run: r }) => {
      if (!(await t.runStore.getRun(r.agentId, r.runId)))
        throw Error(`Run ${r.runId} not found for agent ${r.agentId}`);
      await t.runStore.upsertRunRecord(ew(r));
      let s = await t.runStore.getRun(r.agentId, r.runId);
      if (!s) throw Error(`Failed to update run ${r.runId} for agent ${r.agentId}`);
      return ei(s);
    },
    delete: async (r) => {
      let e = r.filter,
        s = e?.agentIds && e.agentIds.length > 0 ? e.agentIds : void 0,
        i = (await t.runStore.listAllRunRecords(s)).map(ei).filter((o) => gy(o, e));
      if (i.length === 0) return;
      for (let o of i) await t.eventStore.deleteRunEvents({ runId: o.runId });
      await t.runStore.deleteRunRecordsByKeys(i.map((o) => ({ agentId: o.agentId, runId: o.runId })));
    },
    list: async (r) => {
      let e = r?.filter,
        i = (await t.runStore.listAllRunRecords(e?.agentIds)).map(ei).filter((o) => gy(o, e));
      return p_(i, e);
    },
  };
}
class vy {
  stateRoot;
  workspaceRef;
  agents;
  checkpoints;
  runs;
  runEvents;
  deps;
  static async open(t) {
    let r = t.stateRoot ?? y_(t.workspaceRef);
    await Promise.resolve().then(() => G_());
    let s = await Z_({ stateRoot: r, workspaceRef: t.workspaceRef }),
      { store: i, eventStore: o, checkpointStore: a } = s;
    if (!ib(i)) throw Error("SqliteLocalAgentStore requires SqliteAgentRunStore from local runtime");
    if (!ob(o)) throw Error("SqliteLocalAgentStore requires SqliteRunEventStore from local runtime");
    if (!ab(a))
      throw Error("SqliteLocalAgentStore requires LocalAgentCheckpointStore from local runtime");
    return new vy({
      stateRoot: r,
      workspaceRef: t.workspaceRef,
      runStore: i,
      checkpointStore: a,
      eventStore: o,
    });
  }
  constructor(t) {
    ((this.stateRoot = t.stateRoot),
      (this.workspaceRef = t.workspaceRef),
      (this.deps = {
        runStore: t.runStore,
        checkpointStore: t.checkpointStore,
        eventStore: t.eventStore,
      }),
      (this.agents = mb(this.deps)),
      (this.checkpoints = cb(this.deps)),
      (this.runs = fb(this.deps)),
      (this.runEvents = ub(t.eventStore)));
    let r = async (...i) => ei(await t.runStore.createFollowUpRun(...i)),
      { runs: e, agents: s } = this;
    Reflect.set(this, ay, (i) => (i.runs === e && i.agents === s ? r : void 0));
  }
  retainAgent(t) {
    return this.deps.checkpointStore.retainAgent(t);
  }
  async dispose() {
    await Promise.all([
      this.deps.runStore.dispose(),
      this.deps.eventStore.dispose(),
      this.deps.checkpointStore.dispose(),
    ]);
  }
}
export { vy as SqliteLocalAgentStore };
