"use strict";
((exports.id = 846),
  (exports.ids = [846]),
  (exports.modules = {
    "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/google/protobuf/struct_pb.js"(
      e,
      t,
      n,
    ) {
      n.d(t, { WT: () => a, _k: () => i });
      var r,
        s = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        ),
        o = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/message.js",
        );
      (!(function (e) {
        e[(e.NULL_VALUE = 0)] = "NULL_VALUE";
      })(r || (r = {})),
        s.C.util.setEnumType(r, "google.protobuf.NullValue", [{ no: 0, name: "NULL_VALUE" }]));
      class i extends o.Q {
        constructor(e) {
          (super(), (this.fields = {}), s.C.util.initPartial(e, this));
        }
        toJson(e) {
          const t = {};
          for (const [n, r] of Object.entries(this.fields)) t[n] = r.toJson(e);
          return t;
        }
        fromJson(e, t) {
          if ("object" != typeof e || null == e || Array.isArray(e))
            throw new Error("cannot decode google.protobuf.Struct from JSON " + s.C.json.debug(e));
          for (const [t, n] of Object.entries(e)) this.fields[t] = a.fromJson(n);
          return this;
        }
        static fromBinary(e, t) {
          return new i().fromBinary(e, t);
        }
        static fromJson(e, t) {
          return new i().fromJson(e, t);
        }
        static fromJsonString(e, t) {
          return new i().fromJsonString(e, t);
        }
        static equals(e, t) {
          return s.C.util.equals(i, e, t);
        }
      }
      ((i.runtime = s.C),
        (i.typeName = "google.protobuf.Struct"),
        (i.fields = s.C.util.newFieldList(() => [
          { no: 1, name: "fields", kind: "map", K: 9, V: { kind: "message", T: a } },
        ])));
      class a extends o.Q {
        constructor(e) {
          (super(), (this.kind = { case: void 0 }), s.C.util.initPartial(e, this));
        }
        toJson(e) {
          switch (this.kind.case) {
            case "nullValue":
              return null;
            case "numberValue":
              if (!Number.isFinite(this.kind.value))
                throw new Error("google.protobuf.Value cannot be NaN or Infinity");
              return this.kind.value;
            case "boolValue":
            case "stringValue":
              return this.kind.value;
            case "structValue":
            case "listValue":
              return this.kind.value.toJson(
                Object.assign(Object.assign({}, e), { emitDefaultValues: !0 }),
              );
          }
          throw new Error("google.protobuf.Value must have a value");
        }
        fromJson(e, t) {
          switch (typeof e) {
            case "number":
              this.kind = { case: "numberValue", value: e };
              break;
            case "string":
              this.kind = { case: "stringValue", value: e };
              break;
            case "boolean":
              this.kind = { case: "boolValue", value: e };
              break;
            case "object":
              null === e
                ? (this.kind = { case: "nullValue", value: r.NULL_VALUE })
                : Array.isArray(e)
                  ? (this.kind = { case: "listValue", value: u.fromJson(e) })
                  : (this.kind = { case: "structValue", value: i.fromJson(e) });
              break;
            default:
              throw new Error("cannot decode google.protobuf.Value from JSON " + s.C.json.debug(e));
          }
          return this;
        }
        static fromBinary(e, t) {
          return new a().fromBinary(e, t);
        }
        static fromJson(e, t) {
          return new a().fromJson(e, t);
        }
        static fromJsonString(e, t) {
          return new a().fromJsonString(e, t);
        }
        static equals(e, t) {
          return s.C.util.equals(a, e, t);
        }
      }
      ((a.runtime = s.C),
        (a.typeName = "google.protobuf.Value"),
        (a.fields = s.C.util.newFieldList(() => [
          { no: 1, name: "null_value", kind: "enum", T: s.C.getEnumType(r), oneof: "kind" },
          { no: 2, name: "number_value", kind: "scalar", T: 1, oneof: "kind" },
          { no: 3, name: "string_value", kind: "scalar", T: 9, oneof: "kind" },
          { no: 4, name: "bool_value", kind: "scalar", T: 8, oneof: "kind" },
          { no: 5, name: "struct_value", kind: "message", T: i, oneof: "kind" },
          { no: 6, name: "list_value", kind: "message", T: u, oneof: "kind" },
        ])));
      class u extends o.Q {
        constructor(e) {
          (super(), (this.values = []), s.C.util.initPartial(e, this));
        }
        toJson(e) {
          return this.values.map((e) => e.toJson());
        }
        fromJson(e, t) {
          if (!Array.isArray(e))
            throw new Error("cannot decode google.protobuf.ListValue from JSON " + s.C.json.debug(e));
          for (let t of e) this.values.push(a.fromJson(t));
          return this;
        }
        static fromBinary(e, t) {
          return new u().fromBinary(e, t);
        }
        static fromJson(e, t) {
          return new u().fromJson(e, t);
        }
        static fromJsonString(e, t) {
          return new u().fromJsonString(e, t);
        }
        static equals(e, t) {
          return s.C.util.equals(u, e, t);
        }
      }
      ((u.runtime = s.C),
        (u.typeName = "google.protobuf.ListValue"),
        (u.fields = s.C.util.newFieldList(() => [
          { no: 1, name: "values", kind: "message", T: a, repeated: !0 },
        ])));
    },
    "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/google/protobuf/timestamp_pb.js"(
      e,
      t,
      n,
    ) {
      n.d(t, { D: () => i });
      var r = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/message.js",
        ),
        s = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        ),
        o = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js",
        );
      class i extends r.Q {
        constructor(e) {
          (super(), (this.seconds = s.M.zero), (this.nanos = 0), o.C.util.initPartial(e, this));
        }
        fromJson(e, t) {
          if ("string" != typeof e)
            throw new Error(`cannot decode google.protobuf.Timestamp from JSON: ${o.C.json.debug(e)}`);
          const n = e.match(
            /^([0-9]{4})-([0-9]{2})-([0-9]{2})T([0-9]{2}):([0-9]{2}):([0-9]{2})(?:Z|\.([0-9]{3,9})Z|([+-][0-9][0-9]:[0-9][0-9]))$/,
          );
          if (!n)
            throw new Error(
              "cannot decode google.protobuf.Timestamp from JSON: invalid RFC 3339 string",
            );
          const r = Date.parse(
            n[1] + "-" + n[2] + "-" + n[3] + "T" + n[4] + ":" + n[5] + ":" + n[6] + (n[8] ? n[8] : "Z"),
          );
          if (Number.isNaN(r))
            throw new Error(
              "cannot decode google.protobuf.Timestamp from JSON: invalid RFC 3339 string",
            );
          if (r < Date.parse("0001-01-01T00:00:00Z") || r > Date.parse("9999-12-31T23:59:59Z"))
            throw new Error(
              "cannot decode message google.protobuf.Timestamp from JSON: must be from 0001-01-01T00:00:00Z to 9999-12-31T23:59:59Z inclusive",
            );
          return (
            (this.seconds = s.M.parse(r / 1e3)),
            (this.nanos = 0),
            n[7] && (this.nanos = parseInt("1" + n[7] + "0".repeat(9 - n[7].length)) - 1e9),
            this
          );
        }
        toJson(e) {
          const t = 1e3 * Number(this.seconds);
          if (t < Date.parse("0001-01-01T00:00:00Z") || t > Date.parse("9999-12-31T23:59:59Z"))
            throw new Error(
              "cannot encode google.protobuf.Timestamp to JSON: must be from 0001-01-01T00:00:00Z to 9999-12-31T23:59:59Z inclusive",
            );
          if (this.nanos < 0)
            throw new Error(
              "cannot encode google.protobuf.Timestamp to JSON: nanos must not be negative",
            );
          let n = "Z";
          if (this.nanos > 0) {
            const e = (this.nanos + 1e9).toString().substring(1);
            n =
              "000000" === e.substring(3)
                ? "." + e.substring(0, 3) + "Z"
                : "000" === e.substring(6)
                  ? "." + e.substring(0, 6) + "Z"
                  : "." + e + "Z";
          }
          return new Date(t).toISOString().replace(".000Z", n);
        }
        toDate() {
          return new Date(1e3 * Number(this.seconds) + Math.ceil(this.nanos / 1e6));
        }
        static now() {
          return i.fromDate(new Date());
        }
        static fromDate(e) {
          const t = e.getTime();
          return new i({ seconds: s.M.parse(Math.floor(t / 1e3)), nanos: (t % 1e3) * 1e6 });
        }
        static fromBinary(e, t) {
          return new i().fromBinary(e, t);
        }
        static fromJson(e, t) {
          return new i().fromJson(e, t);
        }
        static fromJsonString(e, t) {
          return new i().fromJsonString(e, t);
        }
        static equals(e, t) {
          return o.C.util.equals(i, e, t);
        }
      }
      ((i.runtime = o.C),
        (i.typeName = "google.protobuf.Timestamp"),
        (i.fields = o.C.util.newFieldList(() => [
          { no: 1, name: "seconds", kind: "scalar", T: 3 },
          { no: 2, name: "nanos", kind: "scalar", T: 5 },
        ])));
    },
    "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/google/varint.js"(
      e,
      t,
      n,
    ) {
      function r() {
        let e = 0,
          t = 0;
        for (let n = 0; n < 28; n += 7) {
          let r = this.buf[this.pos++];
          if (((e |= (127 & r) << n), !(128 & r))) return (this.assertBounds(), [e, t]);
        }
        let n = this.buf[this.pos++];
        if (((e |= (15 & n) << 28), (t = (112 & n) >> 4), !(128 & n)))
          return (this.assertBounds(), [e, t]);
        for (let n = 3; n <= 31; n += 7) {
          let r = this.buf[this.pos++];
          if (((t |= (127 & r) << n), !(128 & r))) return (this.assertBounds(), [e, t]);
        }
        throw new Error("invalid varint");
      }
      function s(e, t, n) {
        for (let r = 0; r < 28; r += 7) {
          const s = e >>> r,
            o = !(s >>> 7 == 0 && 0 == t),
            i = 255 & (o ? 128 | s : s);
          if ((n.push(i), !o)) return;
        }
        const r = ((e >>> 28) & 15) | ((7 & t) << 4),
          s = !!(t >> 3);
        if ((n.push(255 & (s ? 128 | r : r)), s)) {
          for (let e = 3; e < 31; e += 7) {
            const r = t >>> e,
              s = !(r >>> 7 == 0),
              o = 255 & (s ? 128 | r : r);
            if ((n.push(o), !s)) return;
          }
          n.push((t >>> 31) & 1);
        }
      }
      n.d(t, {
        Gn: () => b,
        Hc: () => u,
        LJ: () => i,
        _Q: () => a,
        cV: () => s,
        f7: () => d,
        ls: () => r,
      });
      const o = 4294967296;
      function i(e) {
        const t = "-" === e[0];
        t && (e = e.slice(1));
        const n = 1e6;
        let r = 0,
          s = 0;
        function i(t, i) {
          const a = Number(e.slice(t, i));
          ((s *= n), (r = r * n + a), r >= o && ((s += (r / o) | 0), (r %= o)));
        }
        return (i(-24, -18), i(-18, -12), i(-12, -6), i(-6), t ? f(r, s) : c(r, s));
      }
      function a(e, t) {
        let n = c(e, t);
        const r = 2147483648 & n.hi;
        r && (n = f(n.lo, n.hi));
        const s = u(n.lo, n.hi);
        return r ? "-" + s : s;
      }
      function u(e, t) {
        if (
          (({ lo: e, hi: t } = (function (e, t) {
            return { lo: e >>> 0, hi: t >>> 0 };
          })(e, t)),
          t <= 2097151)
        )
          return String(o * t + e);
        const n = 16777215 & ((e >>> 24) | (t << 8)),
          r = (t >> 16) & 65535;
        let s = (16777215 & e) + 6777216 * n + 6710656 * r,
          i = n + 8147497 * r,
          a = 2 * r;
        const u = 1e7;
        return (
          s >= u && ((i += Math.floor(s / u)), (s %= u)),
          i >= u && ((a += Math.floor(i / u)), (i %= u)),
          a.toString() + l(i) + l(s)
        );
      }
      function c(e, t) {
        return { lo: 0 | e, hi: 0 | t };
      }
      function f(e, t) {
        return ((t = ~t), e ? (e = 1 + ~e) : (t += 1), c(e, t));
      }
      const l = (e) => {
        const t = String(e);
        return "0000000".slice(t.length) + t;
      };
      function d(e, t) {
        if (e >= 0) {
          for (; e > 127; ) (t.push((127 & e) | 128), (e >>>= 7));
          t.push(e);
        } else {
          for (let n = 0; n < 9; n++) (t.push((127 & e) | 128), (e >>= 7));
          t.push(1);
        }
      }
      function b() {
        let e = this.buf[this.pos++],
          t = 127 & e;
        if (!(128 & e)) return (this.assertBounds(), t);
        if (((e = this.buf[this.pos++]), (t |= (127 & e) << 7), !(128 & e)))
          return (this.assertBounds(), t);
        if (((e = this.buf[this.pos++]), (t |= (127 & e) << 14), !(128 & e)))
          return (this.assertBounds(), t);
        if (((e = this.buf[this.pos++]), (t |= (127 & e) << 21), !(128 & e)))
          return (this.assertBounds(), t);
        ((e = this.buf[this.pos++]), (t |= (15 & e) << 28));
        for (let t = 5; 128 & e && t < 10; t++) e = this.buf[this.pos++];
        if (128 & e) throw new Error("invalid varint");
        return (this.assertBounds(), t >>> 0);
      }
    },
    "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/is-message.js"(
      e,
      t,
      n,
    ) {
      n.d(t, { K: () => s });
      var r = n(
        "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/message.js",
      );
      function s(e, t) {
        if (null === e || "object" != typeof e) return !1;
        if (!Object.getOwnPropertyNames(r.Q.prototype).every((t) => t in e && "function" == typeof e[t]))
          return !1;
        const n = e.getType();
        return (
          null !== n &&
          "function" == typeof n &&
          "typeName" in n &&
          "string" == typeof n.typeName &&
          (void 0 === t || n.typeName == t.typeName)
        );
      }
    },
    "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/message.js"(
      e,
      t,
      n,
    ) {
      n.d(t, { Q: () => r });
      class r {
        equals(e) {
          return this.getType().runtime.util.equals(this.getType(), this, e);
        }
        clone() {
          return this.getType().runtime.util.clone(this);
        }
        fromBinary(e, t) {
          const n = this.getType().runtime.bin,
            r = n.makeReadOptions(t);
          return (n.readMessage(this, r.readerFactory(e), e.byteLength, r), this);
        }
        fromJson(e, t) {
          const n = this.getType(),
            r = n.runtime.json,
            s = r.makeReadOptions(t);
          return (r.readMessage(n, e, s, this), this);
        }
        fromJsonString(e, t) {
          let n;
          try {
            n = JSON.parse(e);
          } catch (e) {
            throw new Error(
              `cannot decode ${this.getType().typeName} from JSON: ${e instanceof Error ? e.message : String(e)}`,
            );
          }
          return this.fromJson(n, t);
        }
        toBinary(e) {
          const t = this.getType().runtime.bin,
            n = t.makeWriteOptions(e),
            r = n.writerFactory();
          return (t.writeMessage(this, r, n), r.finish());
        }
        toJson(e) {
          const t = this.getType().runtime.json,
            n = t.makeWriteOptions(e);
          return t.writeMessage(this, n);
        }
        toJsonString(e) {
          var t;
          const n = this.toJson(e);
          return JSON.stringify(
            n,
            null,
            null !== (t = null == e ? void 0 : e.prettySpaces) && void 0 !== t ? t : 0,
          );
        }
        toJSON() {
          return this.toJson({ emitDefaultValues: !0 });
        }
        getType() {
          return Object.getPrototypeOf(this).constructor;
        }
      }
    },
    "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/private/assert.js"(
      e,
      t,
      n,
    ) {
      function r(e, t) {
        if (!e) throw new Error(t);
      }
      function s(e) {
        if ("number" != typeof e) throw new Error("invalid int 32: " + typeof e);
        if (!Number.isInteger(e) || e > 2147483647 || e < -2147483648)
          throw new Error("invalid int 32: " + e);
      }
      function o(e) {
        if ("number" != typeof e) throw new Error("invalid uint 32: " + typeof e);
        if (!Number.isInteger(e) || e > 4294967295 || e < 0) throw new Error("invalid uint 32: " + e);
      }
      function i(e) {
        if ("number" != typeof e) throw new Error("invalid float 32: " + typeof e);
        if (Number.isFinite(e) && (e > 34028234663852886e22 || e < -34028234663852886e22))
          throw new Error("invalid float 32: " + e);
      }
      n.d(t, { bn: () => s, e1: () => o, vA: () => r, wO: () => i });
    },
    "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-base64.js"(
      e,
      t,
      n,
    ) {
      n.d(t, { K: () => i });
      let r = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".split(""),
        s = [];
      for (let e = 0; e < r.length; e++) s[r[e].charCodeAt(0)] = e;
      ((s["-".charCodeAt(0)] = r.indexOf("+")), (s["_".charCodeAt(0)] = r.indexOf("/")));
      const o =
          "object" == typeof globalThis && "function" == typeof globalThis.Buffer
            ? globalThis.Buffer
            : void 0,
        i = {
          dec(e) {
            let t = (3 * e.length) / 4;
            "=" == e[e.length - 2] ? (t -= 2) : "=" == e[e.length - 1] && (t -= 1);
            let n,
              r = new Uint8Array(t),
              o = 0,
              i = 0,
              a = 0;
            for (let t = 0; t < e.length; t++) {
              if (((n = s[e.charCodeAt(t)]), void 0 === n))
                switch (e[t]) {
                  case "=":
                    i = 0;
                  case "\n":
                  case "\r":
                  case "\t":
                  case " ":
                    continue;
                  default:
                    throw Error("invalid base64 string.");
                }
              switch (i) {
                case 0:
                  ((a = n), (i = 1));
                  break;
                case 1:
                  ((r[o++] = (a << 2) | ((48 & n) >> 4)), (a = n), (i = 2));
                  break;
                case 2:
                  ((r[o++] = ((15 & a) << 4) | ((60 & n) >> 2)), (a = n), (i = 3));
                  break;
                case 3:
                  ((r[o++] = ((3 & a) << 6) | n), (i = 0));
              }
            }
            if (1 == i) throw Error("invalid base64 string.");
            return r.subarray(0, o);
          },
          enc(e) {
            if (void 0 !== o && e instanceof Uint8Array && e.byteLength > 0)
              return o.from(e.buffer, e.byteOffset, e.byteLength).toString("base64");
            let t,
              n = "",
              s = 0,
              i = 0;
            for (let o = 0; o < e.length; o++)
              switch (((t = e[o]), s)) {
                case 0:
                  ((n += r[t >> 2]), (i = (3 & t) << 4), (s = 1));
                  break;
                case 1:
                  ((n += r[i | (t >> 4)]), (i = (15 & t) << 2), (s = 2));
                  break;
                case 2:
                  ((n += r[i | (t >> 6)]), (n += r[63 & t]), (s = 0));
              }
            return (s && ((n += r[i]), (n += "="), 1 == s && (n += "=")), n);
          },
        };
    },
    "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js"(
      e,
      t,
      n,
    ) {
      n.d(t, { M: () => o });
      var r = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/private/assert.js",
        ),
        s = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/google/varint.js",
        );
      const o = (function () {
        const e = new DataView(new ArrayBuffer(8));
        if (
          "function" == typeof BigInt &&
          "function" == typeof e.getBigInt64 &&
          "function" == typeof e.getBigUint64 &&
          "function" == typeof e.setBigInt64 &&
          "function" == typeof e.setBigUint64 &&
          ("object" != typeof process ||
            "object" != typeof process.env ||
            "1" !== process.env.BUF_BIGINT_DISABLE)
        ) {
          const t = BigInt("-9223372036854775808"),
            n = BigInt("9223372036854775807"),
            r = BigInt("0"),
            s = BigInt("18446744073709551615");
          return {
            zero: BigInt(0),
            supported: !0,
            parse(e) {
              const r = "bigint" == typeof e ? e : BigInt(e);
              if (r > n || r < t) throw new Error(`int64 invalid: ${e}`);
              return r;
            },
            uParse(e) {
              const t = "bigint" == typeof e ? e : BigInt(e);
              if (t > s || t < r) throw new Error(`uint64 invalid: ${e}`);
              return t;
            },
            enc(t) {
              return (
                e.setBigInt64(0, this.parse(t), !0),
                { lo: e.getInt32(0, !0), hi: e.getInt32(4, !0) }
              );
            },
            uEnc(t) {
              return (
                e.setBigInt64(0, this.uParse(t), !0),
                { lo: e.getInt32(0, !0), hi: e.getInt32(4, !0) }
              );
            },
            dec: (t, n) => (e.setInt32(0, t, !0), e.setInt32(4, n, !0), e.getBigInt64(0, !0)),
            uDec: (t, n) => (e.setInt32(0, t, !0), e.setInt32(4, n, !0), e.getBigUint64(0, !0)),
          };
        }
        const t = (e) => (0, r.vA)(/^-?[0-9]+$/.test(e), `int64 invalid: ${e}`),
          n = (e) => (0, r.vA)(/^[0-9]+$/.test(e), `uint64 invalid: ${e}`);
        return {
          zero: "0",
          supported: !1,
          parse: (e) => ("string" != typeof e && (e = e.toString()), t(e), e),
          uParse: (e) => ("string" != typeof e && (e = e.toString()), n(e), e),
          enc: (e) => ("string" != typeof e && (e = e.toString()), t(e), (0, s.LJ)(e)),
          uEnc: (e) => ("string" != typeof e && (e = e.toString()), n(e), (0, s.LJ)(e)),
          dec: (e, t) => (0, s._Q)(e, t),
          uDec: (e, t) => (0, s.Hc)(e, t),
        };
      })();
    },
    "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto3.js"(
      e,
      t,
      n,
    ) {
      n.d(t, { C: () => be });
      var r = n(
        "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/private/assert.js",
      );
      const s = Symbol("@bufbuild/protobuf/enum-type"),
        o = new WeakMap();
      function i(e, t, n, r) {
        (o.set(e, { typeName: t, values: n, opt: r }), void 0 !== e[s] && delete e[s]);
      }
      function a(e, t, n) {
        const r = Object.create(null),
          s = Object.create(null),
          o = [];
        for (const e of t) {
          const t = u(e);
          (o.push(t), (r[e.name] = t), (s[e.no] = t));
        }
        return { typeName: e, values: o, findName: (e) => r[e], findNumber: (e) => s[e] };
      }
      function u(e) {
        return "localName" in e ? e : Object.assign(Object.assign({}, e), { localName: e.name });
      }
      var c,
        f,
        l = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/message.js",
        ),
        d = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-int64.js",
        );
      function b(e, t, n) {
        if (t === n) return !0;
        if (e == c.BYTES) {
          if (!(t instanceof Uint8Array && n instanceof Uint8Array)) return !1;
          if (t.length !== n.length) return !1;
          for (let e = 0; e < t.length; e++) if (t[e] !== n[e]) return !1;
          return !0;
        }
        switch (e) {
          case c.UINT64:
          case c.FIXED64:
          case c.INT64:
          case c.SFIXED64:
          case c.SINT64:
            return t == n;
        }
        return !1;
      }
      function m(e, t) {
        switch (e) {
          case c.BOOL:
            return !1;
          case c.UINT64:
          case c.FIXED64:
          case c.INT64:
          case c.SFIXED64:
          case c.SINT64:
            return 0 == t ? d.M.zero : "0";
          case c.DOUBLE:
          case c.FLOAT:
            return 0;
          case c.BYTES:
            return new Uint8Array(0);
          case c.STRING:
            return "";
          default:
            return 0;
        }
      }
      function p(e, t) {
        switch (e) {
          case c.BOOL:
            return !1 === t;
          case c.STRING:
            return "" === t;
          case c.BYTES:
            return t instanceof Uint8Array && !t.byteLength;
          default:
            return 0 == t;
        }
      }
      function h(e) {
        const t = e.field.localName,
          n = Object.create(null);
        return (
          (n[t] = (function (e) {
            const t = e.field;
            if (t.repeated) return [];
            if (void 0 !== t.default) return t.default;
            switch (t.kind) {
              case "enum":
                return t.T.values[0].no;
              case "scalar":
                return m(t.T, t.L);
              case "message":
                const e = t.T,
                  n = new e();
                return e.fieldWrapper ? e.fieldWrapper.unwrapField(n) : n;
              case "map":
                throw "map fields are not allowed to be extensions";
            }
          })(e)),
          [n, () => n[t]]
        );
      }
      (!(function (e) {
        ((e[(e.DOUBLE = 1)] = "DOUBLE"),
          (e[(e.FLOAT = 2)] = "FLOAT"),
          (e[(e.INT64 = 3)] = "INT64"),
          (e[(e.UINT64 = 4)] = "UINT64"),
          (e[(e.INT32 = 5)] = "INT32"),
          (e[(e.FIXED64 = 6)] = "FIXED64"),
          (e[(e.FIXED32 = 7)] = "FIXED32"),
          (e[(e.BOOL = 8)] = "BOOL"),
          (e[(e.STRING = 9)] = "STRING"),
          (e[(e.BYTES = 12)] = "BYTES"),
          (e[(e.UINT32 = 13)] = "UINT32"),
          (e[(e.SFIXED32 = 15)] = "SFIXED32"),
          (e[(e.SFIXED64 = 16)] = "SFIXED64"),
          (e[(e.SINT32 = 17)] = "SINT32"),
          (e[(e.SINT64 = 18)] = "SINT64"));
      })(c || (c = {})),
        (function (e) {
          ((e[(e.BIGINT = 0)] = "BIGINT"), (e[(e.STRING = 1)] = "STRING"));
        })(f || (f = {})));
      var g = n(
        "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/proto-base64.js",
      );
      function w(e, t, n) {
        T(t, e);
        const r = t.runtime.bin.makeReadOptions(n),
          s = (function (e, t) {
            if (!t.repeated && ("enum" == t.kind || "scalar" == t.kind)) {
              for (let n = e.length - 1; n >= 0; --n) if (e[n].no == t.no) return [e[n]];
              return [];
            }
            return e.filter((e) => e.no === t.no);
          })(e.getType().runtime.bin.listUnknownFields(e), t.field),
          [o, i] = h(t);
        for (const e of s) t.runtime.bin.readField(o, r.readerFactory(e.data), t.field, e.wireType, r);
        return i();
      }
      function y(e, t, n, r) {
        T(t, e);
        const s = t.runtime.bin.makeReadOptions(r),
          o = t.runtime.bin.makeWriteOptions(r);
        if (N(e, t)) {
          const n = e
            .getType()
            .runtime.bin.listUnknownFields(e)
            .filter((e) => e.no != t.field.no);
          e.getType().runtime.bin.discardUnknownFields(e);
          for (const t of n) e.getType().runtime.bin.onUnknownField(e, t.no, t.wireType, t.data);
        }
        const i = o.writerFactory();
        let a = t.field;
        (a.opt ||
          a.repeated ||
          ("enum" != a.kind && "scalar" != a.kind) ||
          (a = Object.assign(Object.assign({}, t.field), { opt: !0 })),
          t.runtime.bin.writeField(a, n, i, o));
        const u = s.readerFactory(i.finish());
        for (; u.pos < u.len; ) {
          const [t, n] = u.tag(),
            r = u.skip(n, t);
          e.getType().runtime.bin.onUnknownField(e, t, n, r);
        }
      }
      function N(e, t) {
        const n = e.getType();
        return (
          t.extendee.typeName === n.typeName &&
          !!n.runtime.bin.listUnknownFields(e).find((e) => e.no == t.field.no)
        );
      }
      function T(e, t) {
        (0, r.vA)(
          e.extendee.typeName == t.getType().typeName,
          `extension ${e.typeName} can only be applied to message ${e.extendee.typeName}`,
        );
      }
      function k(e, t) {
        const n = e.localName;
        if (e.repeated) return t[n].length > 0;
        if (e.oneof) return t[e.oneof.localName].case === n;
        switch (e.kind) {
          case "enum":
          case "scalar":
            return e.opt || e.req
              ? void 0 !== t[n]
              : "enum" == e.kind
                ? t[n] !== e.T.values[0].no
                : !p(e.T, t[n]);
          case "message":
            return void 0 !== t[n];
          case "map":
            return Object.keys(t[n]).length > 0;
        }
      }
      function v(e, t) {
        const n = e.localName,
          r = !e.opt && !e.req;
        if (e.repeated) t[n] = [];
        else if (e.oneof) t[e.oneof.localName] = { case: void 0 };
        else
          switch (e.kind) {
            case "map":
              t[n] = {};
              break;
            case "enum":
              t[n] = r ? e.T.values[0].no : void 0;
              break;
            case "scalar":
              t[n] = r ? m(e.T, e.L) : void 0;
              break;
            case "message":
              t[n] = void 0;
          }
      }
      var I = n(
        "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/is-message.js",
      );
      function E(e, t) {
        return (0, I.K)(t) || !e.fieldWrapper ? t : e.fieldWrapper.wrapField(t);
      }
      (c.DOUBLE, c.FLOAT, c.INT64, c.UINT64, c.INT32, c.UINT32, c.BOOL, c.STRING, c.BYTES);
      const S = { ignoreUnknownFields: !1 },
        O = { emitDefaultValues: !1, enumAsInteger: !1, useProtoFieldName: !1, prettySpaces: 0 };
      const _ = Symbol(),
        F = Symbol();
      function B(e) {
        if (null === e) return "null";
        switch (typeof e) {
          case "object":
            return Array.isArray(e) ? "array" : "object";
          case "string":
            return e.length > 100 ? "string" : `"${e.split('"').join('\\"')}"`;
          default:
            return String(e);
        }
      }
      function j(e, t, n, s, o) {
        let i = n.localName;
        if (n.repeated) {
          if (((0, r.vA)("map" != n.kind), null === t)) return;
          if (!Array.isArray(t))
            throw new Error(`cannot decode field ${o.typeName}.${n.name} from JSON: ${B(t)}`);
          const a = e[i];
          for (const e of t) {
            if (null === e)
              throw new Error(`cannot decode field ${o.typeName}.${n.name} from JSON: ${B(e)}`);
            switch (n.kind) {
              case "message":
                a.push(n.T.fromJson(e, s));
                break;
              case "enum":
                const t = J(n.T, e, s.ignoreUnknownFields, !0);
                t !== F && a.push(t);
                break;
              case "scalar":
                try {
                  a.push(U(n.T, e, n.L, !0));
                } catch (t) {
                  let r = `cannot decode field ${o.typeName}.${n.name} from JSON: ${B(e)}`;
                  throw (
                    t instanceof Error && t.message.length > 0 && (r += `: ${t.message}`),
                    new Error(r)
                  );
                }
            }
          }
        } else if ("map" == n.kind) {
          if (null === t) return;
          if ("object" != typeof t || Array.isArray(t))
            throw new Error(`cannot decode field ${o.typeName}.${n.name} from JSON: ${B(t)}`);
          const r = e[i];
          for (const [e, i] of Object.entries(t)) {
            if (null === i)
              throw new Error(`cannot decode field ${o.typeName}.${n.name} from JSON: map value null`);
            let a;
            try {
              a = A(n.K, e);
            } catch (e) {
              let r = `cannot decode map key for field ${o.typeName}.${n.name} from JSON: ${B(t)}`;
              throw (
                e instanceof Error && e.message.length > 0 && (r += `: ${e.message}`),
                new Error(r)
              );
            }
            switch (n.V.kind) {
              case "message":
                r[a] = n.V.T.fromJson(i, s);
                break;
              case "enum":
                const e = J(n.V.T, i, s.ignoreUnknownFields, !0);
                e !== F && (r[a] = e);
                break;
              case "scalar":
                try {
                  r[a] = U(n.V.T, i, f.BIGINT, !0);
                } catch (e) {
                  let r = `cannot decode map value for field ${o.typeName}.${n.name} from JSON: ${B(t)}`;
                  throw (
                    e instanceof Error && e.message.length > 0 && (r += `: ${e.message}`),
                    new Error(r)
                  );
                }
            }
          }
        } else
          switch ((n.oneof && ((e = e[n.oneof.localName] = { case: i }), (i = "value")), n.kind)) {
            case "message":
              const r = n.T;
              if (null === t && "google.protobuf.Value" != r.typeName) return;
              let a = e[i];
              (0, I.K)(a)
                ? a.fromJson(t, s)
                : ((e[i] = a = r.fromJson(t, s)),
                  r.fieldWrapper && !n.oneof && (e[i] = r.fieldWrapper.unwrapField(a)));
              break;
            case "enum":
              const u = J(n.T, t, s.ignoreUnknownFields, !1);
              switch (u) {
                case _:
                  v(n, e);
                  break;
                case F:
                  break;
                default:
                  e[i] = u;
              }
              break;
            case "scalar":
              try {
                const r = U(n.T, t, n.L, !1);
                r === _ ? v(n, e) : (e[i] = r);
              } catch (e) {
                let r = `cannot decode field ${o.typeName}.${n.name} from JSON: ${B(t)}`;
                throw (
                  e instanceof Error && e.message.length > 0 && (r += `: ${e.message}`),
                  new Error(r)
                );
              }
          }
      }
      function A(e, t) {
        if (e === c.BOOL)
          switch (t) {
            case "true":
              t = !0;
              break;
            case "false":
              t = !1;
          }
        return U(e, t, f.BIGINT, !0).toString();
      }
      function U(e, t, n, s) {
        if (null === t) return s ? m(e, n) : _;
        switch (e) {
          case c.DOUBLE:
          case c.FLOAT:
            if ("NaN" === t) return Number.NaN;
            if ("Infinity" === t) return Number.POSITIVE_INFINITY;
            if ("-Infinity" === t) return Number.NEGATIVE_INFINITY;
            if ("" === t) break;
            if ("string" == typeof t && t.trim().length !== t.length) break;
            if ("string" != typeof t && "number" != typeof t) break;
            const s = Number(t);
            if (Number.isNaN(s)) break;
            if (!Number.isFinite(s)) break;
            return (e == c.FLOAT && (0, r.wO)(s), s);
          case c.INT32:
          case c.FIXED32:
          case c.SFIXED32:
          case c.SINT32:
          case c.UINT32:
            let o;
            if (
              ("number" == typeof t
                ? (o = t)
                : "string" == typeof t &&
                  t.length > 0 &&
                  t.trim().length === t.length &&
                  (o = Number(t)),
              void 0 === o)
            )
              break;
            return (e == c.UINT32 || e == c.FIXED32 ? (0, r.e1)(o) : (0, r.bn)(o), o);
          case c.INT64:
          case c.SFIXED64:
          case c.SINT64:
            if ("number" != typeof t && "string" != typeof t) break;
            const i = d.M.parse(t);
            return n ? i.toString() : i;
          case c.FIXED64:
          case c.UINT64:
            if ("number" != typeof t && "string" != typeof t) break;
            const a = d.M.uParse(t);
            return n ? a.toString() : a;
          case c.BOOL:
            if ("boolean" != typeof t) break;
            return t;
          case c.STRING:
            if ("string" != typeof t) break;
            try {
              encodeURIComponent(t);
            } catch (e) {
              throw new Error("invalid UTF8");
            }
            return t;
          case c.BYTES:
            if ("" === t) return new Uint8Array(0);
            if ("string" != typeof t) break;
            return g.K.dec(t);
        }
        throw new Error();
      }
      function J(e, t, n, r) {
        if (null === t) return "google.protobuf.NullValue" == e.typeName ? 0 : r ? e.values[0].no : _;
        switch (typeof t) {
          case "number":
            if (Number.isInteger(t)) return t;
            break;
          case "string":
            const r = e.findName(t);
            if (void 0 !== r) return r.no;
            if (n) return F;
        }
        throw new Error(`cannot decode enum ${e.typeName} from JSON: ${B(t)}`);
      }
      function D(e) {
        return !(!e.repeated && "map" != e.kind && (e.oneof || "message" == e.kind || e.opt || e.req));
      }
      function L(e, t, n) {
        if ("map" == e.kind) {
          (0, r.vA)("object" == typeof t && null != t);
          const s = {},
            o = Object.entries(t);
          switch (e.V.kind) {
            case "scalar":
              for (const [t, n] of o) s[t.toString()] = $(e.V.T, n);
              break;
            case "message":
              for (const [e, t] of o) s[e.toString()] = t.toJson(n);
              break;
            case "enum":
              const t = e.V.T;
              for (const [e, r] of o) s[e.toString()] = V(t, r, n.enumAsInteger);
          }
          return n.emitDefaultValues || o.length > 0 ? s : void 0;
        }
        if (e.repeated) {
          (0, r.vA)(Array.isArray(t));
          const s = [];
          switch (e.kind) {
            case "scalar":
              for (let n = 0; n < t.length; n++) s.push($(e.T, t[n]));
              break;
            case "enum":
              for (let r = 0; r < t.length; r++) s.push(V(e.T, t[r], n.enumAsInteger));
              break;
            case "message":
              for (let e = 0; e < t.length; e++) s.push(t[e].toJson(n));
          }
          return n.emitDefaultValues || s.length > 0 ? s : void 0;
        }
        switch (e.kind) {
          case "scalar":
            return $(e.T, t);
          case "enum":
            return V(e.T, t, n.enumAsInteger);
          case "message":
            return E(e.T, t).toJson(n);
        }
      }
      function V(e, t, n) {
        var s;
        if (((0, r.vA)("number" == typeof t), "google.protobuf.NullValue" == e.typeName)) return null;
        if (n) return t;
        const o = e.findNumber(t);
        return null !== (s = null == o ? void 0 : o.name) && void 0 !== s ? s : t;
      }
      function $(e, t) {
        switch (e) {
          case c.INT32:
          case c.SFIXED32:
          case c.SINT32:
          case c.FIXED32:
          case c.UINT32:
            return ((0, r.vA)("number" == typeof t), t);
          case c.FLOAT:
          case c.DOUBLE:
            return (
              (0, r.vA)("number" == typeof t),
              Number.isNaN(t)
                ? "NaN"
                : t === Number.POSITIVE_INFINITY
                  ? "Infinity"
                  : t === Number.NEGATIVE_INFINITY
                    ? "-Infinity"
                    : t
            );
          case c.STRING:
            return ((0, r.vA)("string" == typeof t), t);
          case c.BOOL:
            return ((0, r.vA)("boolean" == typeof t), t);
          case c.UINT64:
          case c.FIXED64:
          case c.INT64:
          case c.SFIXED64:
          case c.SINT64:
            return (
              (0, r.vA)("bigint" == typeof t || "string" == typeof t || "number" == typeof t),
              t.toString()
            );
          case c.BYTES:
            return ((0, r.vA)(t instanceof Uint8Array), g.K.enc(t));
        }
      }
      var x,
        M = n(
          "../../node_modules/.pnpm/@bufbuild+protobuf@1.10.1_patch_hash=887e81d0794850d64aff662a2dd25f9c777b23bb19a1551637b2d2c2d2d37390/node_modules/@bufbuild/protobuf/dist/esm/google/varint.js",
        );
      !(function (e) {
        ((e[(e.Varint = 0)] = "Varint"),
          (e[(e.Bit64 = 1)] = "Bit64"),
          (e[(e.LengthDelimited = 2)] = "LengthDelimited"),
          (e[(e.StartGroup = 3)] = "StartGroup"),
          (e[(e.EndGroup = 4)] = "EndGroup"),
          (e[(e.Bit32 = 5)] = "Bit32"));
      })(x || (x = {}));
      class G {
        constructor(e) {
          ((this.stack = []),
            (this.textEncoder = null != e ? e : new TextEncoder()),
            (this.chunks = []),
            (this.buf = []));
        }
        finish() {
          this.chunks.push(new Uint8Array(this.buf));
          let e = 0;
          for (let t = 0; t < this.chunks.length; t++) e += this.chunks[t].length;
          let t = new Uint8Array(e),
            n = 0;
          for (let e = 0; e < this.chunks.length; e++)
            (t.set(this.chunks[e], n), (n += this.chunks[e].length));
          return ((this.chunks = []), t);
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
          let e = this.finish(),
            t = this.stack.pop();
          if (!t) throw new Error("invalid state, fork stack empty");
          return ((this.chunks = t.chunks), (this.buf = t.buf), this.uint32(e.byteLength), this.raw(e));
        }
        tag(e, t) {
          return this.uint32(((e << 3) | t) >>> 0);
        }
        raw(e) {
          return (
            this.buf.length && (this.chunks.push(new Uint8Array(this.buf)), (this.buf = [])),
            this.chunks.push(e),
            this
          );
        }
        uint32(e) {
          for ((0, r.e1)(e); e > 127; ) (this.buf.push((127 & e) | 128), (e >>>= 7));
          return (this.buf.push(e), this);
        }
        int32(e) {
          return ((0, r.bn)(e), (0, M.f7)(e, this.buf), this);
        }
        bool(e) {
          return (this.buf.push(e ? 1 : 0), this);
        }
        bytes(e) {
          return (this.uint32(e.byteLength), this.raw(e));
        }
        string(e) {
          let t = this.textEncoder.encode(e);
          return (this.uint32(t.byteLength), this.raw(t));
        }
        float(e) {
          (0, r.wO)(e);
          let t = new Uint8Array(4);
          return (new DataView(t.buffer).setFloat32(0, e, !0), this.raw(t));
        }
        double(e) {
          let t = new Uint8Array(8);
          return (new DataView(t.buffer).setFloat64(0, e, !0), this.raw(t));
        }
        fixed32(e) {
          (0, r.e1)(e);
          let t = new Uint8Array(4);
          return (new DataView(t.buffer).setUint32(0, e, !0), this.raw(t));
        }
        sfixed32(e) {
          (0, r.bn)(e);
          let t = new Uint8Array(4);
          return (new DataView(t.buffer).setInt32(0, e, !0), this.raw(t));
        }
        sint32(e) {
          return ((0, r.bn)(e), (e = ((e << 1) ^ (e >> 31)) >>> 0), (0, M.f7)(e, this.buf), this);
        }
        sfixed64(e) {
          let t = new Uint8Array(8),
            n = new DataView(t.buffer),
            r = d.M.enc(e);
          return (n.setInt32(0, r.lo, !0), n.setInt32(4, r.hi, !0), this.raw(t));
        }
        fixed64(e) {
          let t = new Uint8Array(8),
            n = new DataView(t.buffer),
            r = d.M.uEnc(e);
          return (n.setInt32(0, r.lo, !0), n.setInt32(4, r.hi, !0), this.raw(t));
        }
        int64(e) {
          let t = d.M.enc(e);
          return ((0, M.cV)(t.lo, t.hi, this.buf), this);
        }
        sint64(e) {
          let t = d.M.enc(e),
            n = t.hi >> 31,
            r = (t.lo << 1) ^ n,
            s = ((t.hi << 1) | (t.lo >>> 31)) ^ n;
          return ((0, M.cV)(r, s, this.buf), this);
        }
        uint64(e) {
          let t = d.M.uEnc(e);
          return ((0, M.cV)(t.lo, t.hi, this.buf), this);
        }
      }
      class C {
        constructor(e, t) {
          ((this.varint64 = M.ls),
            (this.uint32 = M.Gn),
            (this.buf = e),
            (this.len = e.length),
            (this.pos = 0),
            (this.view = new DataView(e.buffer, e.byteOffset, e.byteLength)),
            (this.textDecoder = null != t ? t : new TextDecoder()));
        }
        tag() {
          let e = this.uint32(),
            t = e >>> 3,
            n = 7 & e;
          if (t <= 0 || n < 0 || n > 5)
            throw new Error("illegal tag: field no " + t + " wire type " + n);
          return [t, n];
        }
        skip(e, t) {
          let n = this.pos;
          switch (e) {
            case x.Varint:
              for (; 128 & this.buf[this.pos++]; );
              break;
            case x.Bit64:
              this.pos += 4;
            case x.Bit32:
              this.pos += 4;
              break;
            case x.LengthDelimited:
              let n = this.uint32();
              this.pos += n;
              break;
            case x.StartGroup:
              for (;;) {
                const [e, n] = this.tag();
                if (n === x.EndGroup) {
                  if (void 0 !== t && e !== t) throw new Error("invalid end group tag");
                  break;
                }
                this.skip(n, e);
              }
              break;
            default:
              throw new Error("cant skip wire type " + e);
          }
          return (this.assertBounds(), this.buf.subarray(n, this.pos));
        }
        assertBounds() {
          if (this.pos > this.len) throw new RangeError("premature EOF");
        }
        int32() {
          return 0 | this.uint32();
        }
        sint32() {
          let e = this.uint32();
          return (e >>> 1) ^ -(1 & e);
        }
        int64() {
          return d.M.dec(...this.varint64());
        }
        uint64() {
          return d.M.uDec(...this.varint64());
        }
        sint64() {
          let [e, t] = this.varint64(),
            n = -(1 & e);
          return ((e = ((e >>> 1) | ((1 & t) << 31)) ^ n), (t = (t >>> 1) ^ n), d.M.dec(e, t));
        }
        bool() {
          let [e, t] = this.varint64();
          return 0 !== e || 0 !== t;
        }
        fixed32() {
          return this.view.getUint32((this.pos += 4) - 4, !0);
        }
        sfixed32() {
          return this.view.getInt32((this.pos += 4) - 4, !0);
        }
        fixed64() {
          return d.M.uDec(this.sfixed32(), this.sfixed32());
        }
        sfixed64() {
          return d.M.dec(this.sfixed32(), this.sfixed32());
        }
        float() {
          return this.view.getFloat32((this.pos += 4) - 4, !0);
        }
        double() {
          return this.view.getFloat64((this.pos += 8) - 8, !0);
        }
        bytes() {
          let e = this.uint32(),
            t = this.pos;
          return ((this.pos += e), this.assertBounds(), this.buf.subarray(t, t + e));
        }
        string() {
          return this.textDecoder.decode(this.bytes());
        }
      }
      const X = Symbol("@bufbuild/protobuf/unknown-fields"),
        q = { readUnknownFields: !0, readerFactory: (e) => new C(e) },
        R = { writeUnknownFields: !0, writerFactory: () => new G() };
      function W(e, t, n, r, s) {
        let { repeated: o, localName: i } = n;
        switch (
          (n.oneof &&
            ((e = e[n.oneof.localName]).case != i && delete e.value, (e.case = i), (i = "value")),
          n.kind)
        ) {
          case "scalar":
          case "enum":
            const a = "enum" == n.kind ? c.INT32 : n.T;
            let u = P;
            if (("scalar" == n.kind && n.L > 0 && (u = Y), o)) {
              let n = e[i];
              if (r == x.LengthDelimited && a != c.STRING && a != c.BYTES) {
                let e = t.uint32() + t.pos;
                for (; t.pos < e; ) n.push(u(t, a));
              } else n.push(u(t, a));
            } else e[i] = u(t, a);
            break;
          case "message":
            const l = n.T;
            o
              ? e[i].push(K(t, new l(), s, n))
              : (0, I.K)(e[i])
                ? K(t, e[i], s, n)
                : ((e[i] = K(t, new l(), s, n)),
                  !l.fieldWrapper || n.oneof || n.repeated || (e[i] = l.fieldWrapper.unwrapField(e[i])));
            break;
          case "map":
            let [d, b] = (function (e, t, n) {
              const r = t.uint32(),
                s = t.pos + r;
              let o, i;
              for (; t.pos < s; ) {
                const [r] = t.tag();
                switch (r) {
                  case 1:
                    o = P(t, e.K);
                    break;
                  case 2:
                    switch (e.V.kind) {
                      case "scalar":
                        i = P(t, e.V.T);
                        break;
                      case "enum":
                        i = t.int32();
                        break;
                      case "message":
                        i = K(t, new e.V.T(), n, void 0);
                    }
                }
              }
              if (
                (void 0 === o && (o = m(e.K, f.BIGINT)),
                "string" != typeof o && "number" != typeof o && (o = o.toString()),
                void 0 === i)
              )
                switch (e.V.kind) {
                  case "scalar":
                    i = m(e.V.T, f.BIGINT);
                    break;
                  case "enum":
                    i = e.V.T.values[0].no;
                    break;
                  case "message":
                    i = new e.V.T();
                }
              return [o, i];
            })(n, t, s);
            e[i][d] = b;
        }
      }
      function K(e, t, n, r) {
        const s = t.getType().runtime.bin,
          o = null == r ? void 0 : r.delimited;
        return (s.readMessage(t, e, o ? r.no : e.uint32(), n, o), t);
      }
      function Y(e, t) {
        const n = P(e, t);
        return "bigint" == typeof n ? n.toString() : n;
      }
      function P(e, t) {
        switch (t) {
          case c.STRING:
            return e.string();
          case c.BOOL:
            return e.bool();
          case c.DOUBLE:
            return e.double();
          case c.FLOAT:
            return e.float();
          case c.INT32:
            return e.int32();
          case c.INT64:
            return e.int64();
          case c.UINT64:
            return e.uint64();
          case c.FIXED64:
            return e.fixed64();
          case c.BYTES:
            return e.bytes();
          case c.FIXED32:
            return e.fixed32();
          case c.SFIXED32:
            return e.sfixed32();
          case c.SFIXED64:
            return e.sfixed64();
          case c.SINT64:
            return e.sint64();
          case c.UINT32:
            return e.uint32();
          case c.SINT32:
            return e.sint32();
        }
      }
      function Z(e, t, n, s) {
        (0, r.vA)(void 0 !== t);
        const o = e.repeated;
        switch (e.kind) {
          case "scalar":
          case "enum":
            let i = "enum" == e.kind ? c.INT32 : e.T;
            if (o)
              if (((0, r.vA)(Array.isArray(t)), e.packed))
                !(function (e, t, n, r) {
                  if (!r.length) return;
                  e.tag(n, x.LengthDelimited).fork();
                  let [, s] = ee(t);
                  for (let t = 0; t < r.length; t++) e[s](r[t]);
                  e.join();
                })(n, i, e.no, t);
              else for (const r of t) H(n, i, e.no, r);
            else H(n, i, e.no, t);
            break;
          case "message":
            if (o) {
              (0, r.vA)(Array.isArray(t));
              for (const r of t) z(n, s, e, r);
            } else z(n, s, e, t);
            break;
          case "map":
            (0, r.vA)("object" == typeof t && null != t);
            for (const [r, o] of Object.entries(t)) Q(n, s, e, r, o);
        }
      }
      function Q(e, t, n, s, o) {
        (e.tag(n.no, x.LengthDelimited), e.fork());
        let i = s;
        switch (n.K) {
          case c.INT32:
          case c.FIXED32:
          case c.UINT32:
          case c.SFIXED32:
          case c.SINT32:
            i = Number.parseInt(s);
            break;
          case c.BOOL:
            ((0, r.vA)("true" == s || "false" == s), (i = "true" == s));
        }
        switch ((H(e, n.K, 1, i), n.V.kind)) {
          case "scalar":
            H(e, n.V.T, 2, o);
            break;
          case "enum":
            H(e, c.INT32, 2, o);
            break;
          case "message":
            ((0, r.vA)(void 0 !== o), e.tag(2, x.LengthDelimited).bytes(o.toBinary(t)));
        }
        e.join();
      }
      function z(e, t, n, r) {
        const s = E(n.T, r);
        n.delimited
          ? e.tag(n.no, x.StartGroup).raw(s.toBinary(t)).tag(n.no, x.EndGroup)
          : e.tag(n.no, x.LengthDelimited).bytes(s.toBinary(t));
      }
      function H(e, t, n, s) {
        (0, r.vA)(void 0 !== s);
        let [o, i] = ee(t);
        e.tag(n, o)[i](s);
      }
      function ee(e) {
        let t = x.Varint;
        switch (e) {
          case c.BYTES:
          case c.STRING:
            t = x.LengthDelimited;
            break;
          case c.DOUBLE:
          case c.FIXED64:
          case c.SFIXED64:
            t = x.Bit64;
            break;
          case c.FIXED32:
          case c.SFIXED32:
          case c.FLOAT:
            t = x.Bit32;
        }
        return [t, c[e].toLowerCase()];
      }
      function te(e) {
        if (void 0 === e) return e;
        if ((0, I.K)(e)) return e.clone();
        if (e instanceof Uint8Array) {
          const t = new Uint8Array(e.byteLength);
          return (t.set(e), t);
        }
        return e;
      }
      function ne(e) {
        return e instanceof Uint8Array ? e : new Uint8Array(e);
      }
      class re {
        constructor(e, t) {
          ((this._fields = e), (this._normalizer = t));
        }
        findJsonName(e) {
          if (!this.jsonNames) {
            const e = {};
            for (const t of this.list()) e[t.jsonName] = e[t.name] = t;
            this.jsonNames = e;
          }
          return this.jsonNames[e];
        }
        find(e) {
          if (!this.numbers) {
            const e = {};
            for (const t of this.list()) e[t.no] = t;
            this.numbers = e;
          }
          return this.numbers[e];
        }
        list() {
          return (this.all || (this.all = this._normalizer(this._fields)), this.all);
        }
        byNumber() {
          return (
            this.numbersAsc ||
              (this.numbersAsc = this.list()
                .concat()
                .sort((e, t) => e.no - t.no)),
            this.numbersAsc
          );
        }
        byMember() {
          if (!this.members) {
            this.members = [];
            const e = this.members;
            let t;
            for (const n of this.list())
              n.oneof ? n.oneof !== t && ((t = n.oneof), e.push(t)) : e.push(n);
          }
          return this.members;
        }
      }
      function se(e, t) {
        const n = ie(e);
        return t ? n : le(fe(n));
      }
      const oe = ie;
      function ie(e) {
        let t = !1;
        const n = [];
        for (let r = 0; r < e.length; r++) {
          let s = e.charAt(r);
          switch (s) {
            case "_":
              t = !0;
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
              (n.push(s), (t = !1));
              break;
            default:
              (t && ((t = !1), (s = s.toUpperCase())), n.push(s));
          }
        }
        return n.join("");
      }
      new Set([
        "break",
        "case",
        "catch",
        "class",
        "const",
        "continue",
        "debugger",
        "default",
        "delete",
        "do",
        "else",
        "export",
        "extends",
        "false",
        "finally",
        "for",
        "function",
        "if",
        "import",
        "in",
        "instanceof",
        "new",
        "null",
        "return",
        "super",
        "switch",
        "this",
        "throw",
        "true",
        "try",
        "typeof",
        "var",
        "void",
        "while",
        "with",
        "yield",
        "enum",
        "implements",
        "interface",
        "let",
        "package",
        "private",
        "protected",
        "public",
        "static",
        "Object",
        "bigint",
        "number",
        "boolean",
        "string",
        "object",
        "globalThis",
        "Uint8Array",
        "Partial",
      ]);
      const ae = new Set(["constructor", "toString", "toJSON", "valueOf"]),
        ue = new Set([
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
        ]),
        ce = (e) => `${e}$`,
        fe = (e) => (ue.has(e) ? ce(e) : e),
        le = (e) => (ae.has(e) ? ce(e) : e);
      class de {
        constructor(e) {
          ((this.kind = "oneof"),
            (this.repeated = !1),
            (this.packed = !1),
            (this.opt = !1),
            (this.req = !1),
            (this.default = void 0),
            (this.fields = []),
            (this.name = e),
            (this.localName = se(e, !1)));
        }
        addField(e) {
          ((0, r.vA)(e.oneof === this, `field ${e.name} not one of ${this.name}`), this.fields.push(e));
        }
        findField(e) {
          if (!this._lookup) {
            this._lookup = Object.create(null);
            for (let e = 0; e < this.fields.length; e++)
              this._lookup[this.fields[e].localName] = this.fields[e];
          }
          return this._lookup[e];
        }
      }
      const be =
        ((me = (e) =>
          new re(e, (e) =>
            (function (e) {
              var t, n, r, s, o, i;
              const a = [];
              let u;
              for (const l of "function" == typeof e ? e() : e) {
                const e = l;
                if (
                  ((e.localName = se(l.name, void 0 !== l.oneof)),
                  (e.jsonName = null !== (t = l.jsonName) && void 0 !== t ? t : oe(l.name)),
                  (e.repeated = null !== (n = l.repeated) && void 0 !== n && n),
                  "scalar" == l.kind && (e.L = null !== (r = l.L) && void 0 !== r ? r : f.BIGINT),
                  (e.delimited = null !== (s = l.delimited) && void 0 !== s && s),
                  (e.req = null !== (o = l.req) && void 0 !== o && o),
                  (e.opt = null !== (i = l.opt) && void 0 !== i && i),
                  void 0 === l.packed &&
                    (e.packed =
                      "enum" == l.kind || ("scalar" == l.kind && l.T != c.BYTES && l.T != c.STRING)),
                  void 0 !== l.oneof)
                ) {
                  const t = "string" == typeof l.oneof ? l.oneof : l.oneof.name;
                  ((u && u.name == t) || (u = new de(t)), (e.oneof = u), u.addField(e));
                }
                a.push(e);
              }
              return a;
            })(e),
          )),
        (pe = (e) => {
          for (const t of e.getType().fields.byMember()) {
            if (t.opt) continue;
            const n = t.localName,
              r = e;
            if (t.repeated) r[n] = [];
            else
              switch (t.kind) {
                case "oneof":
                  r[n] = { case: void 0 };
                  break;
                case "enum":
                  r[n] = 0;
                  break;
                case "map":
                  r[n] = {};
                  break;
                case "scalar":
                  r[n] = m(t.T, t.L);
              }
          }
        }),
        {
          syntax: "proto3",
          json: {
            makeReadOptions: function (e) {
              return e ? Object.assign(Object.assign({}, S), e) : S;
            },
            makeWriteOptions: function (e) {
              return e ? Object.assign(Object.assign({}, O), e) : O;
            },
            readMessage(e, t, n, r) {
              if (null == t || Array.isArray(t) || "object" != typeof t)
                throw new Error(`cannot decode message ${e.typeName} from JSON: ${B(t)}`);
              r = null != r ? r : new e();
              const s = new Map(),
                o = n.typeRegistry;
              for (const [i, a] of Object.entries(t)) {
                const t = e.fields.findJsonName(i);
                if (t) {
                  if (t.oneof) {
                    if (null === a && "scalar" == t.kind) continue;
                    const n = s.get(t.oneof);
                    if (void 0 !== n)
                      throw new Error(
                        `cannot decode message ${e.typeName} from JSON: multiple keys for oneof "${t.oneof.name}" present: "${n}", "${i}"`,
                      );
                    s.set(t.oneof, i);
                  }
                  j(r, a, t, n, e);
                } else {
                  let t = !1;
                  if ((null == o ? void 0 : o.findExtension) && i.startsWith("[") && i.endsWith("]")) {
                    const s = o.findExtension(i.substring(1, i.length - 1));
                    if (s && s.extendee.typeName == e.typeName) {
                      t = !0;
                      const [e, o] = h(s);
                      (j(e, a, s.field, n, s), y(r, s, o(), n));
                    }
                  }
                  if (!t && !n.ignoreUnknownFields)
                    throw new Error(
                      `cannot decode message ${e.typeName} from JSON: key "${i}" is unknown`,
                    );
                }
              }
              return r;
            },
            writeMessage(e, t) {
              const n = e.getType(),
                r = {};
              let s;
              try {
                for (s of n.fields.byNumber()) {
                  if (!k(s, e)) {
                    if (s.req) throw "required field not set";
                    if (!t.emitDefaultValues) continue;
                    if (!D(s)) continue;
                  }
                  const n = L(s, s.oneof ? e[s.oneof.localName].value : e[s.localName], t);
                  void 0 !== n && (r[t.useProtoFieldName ? s.name : s.jsonName] = n);
                }
                const o = t.typeRegistry;
                if (null == o ? void 0 : o.findExtensionFor)
                  for (const s of n.runtime.bin.listUnknownFields(e)) {
                    const i = o.findExtensionFor(n.typeName, s.no);
                    if (i && N(e, i)) {
                      const n = w(e, i, t),
                        s = L(i.field, n, t);
                      void 0 !== s && (r[i.field.jsonName] = s);
                    }
                  }
              } catch (e) {
                const t = s
                    ? `cannot encode field ${n.typeName}.${s.name} to JSON`
                    : `cannot encode message ${n.typeName} to JSON`,
                  r = e instanceof Error ? e.message : String(e);
                throw new Error(t + (r.length > 0 ? `: ${r}` : ""));
              }
              return r;
            },
            readScalar: (e, t, n) => U(e, t, null != n ? n : f.BIGINT, !0),
            writeScalar(e, t, n) {
              if (void 0 !== t) return n || p(e, t) ? $(e, t) : void 0;
            },
            debug: B,
          },
          bin: {
            makeReadOptions: function (e) {
              return e ? Object.assign(Object.assign({}, q), e) : q;
            },
            makeWriteOptions: function (e) {
              return e ? Object.assign(Object.assign({}, R), e) : R;
            },
            listUnknownFields(e) {
              var t;
              return null !== (t = e[X]) && void 0 !== t ? t : [];
            },
            discardUnknownFields(e) {
              delete e[X];
            },
            writeUnknownFields(e, t) {
              const n = e[X];
              if (n) for (const e of n) t.tag(e.no, e.wireType).raw(e.data);
            },
            onUnknownField(e, t, n, r) {
              const s = e;
              (Array.isArray(s[X]) || (s[X] = []), s[X].push({ no: t, wireType: n, data: r }));
            },
            readMessage(e, t, n, r, s) {
              const o = e.getType(),
                i = s ? t.len : t.pos + n;
              let a, u;
              for (; t.pos < i && (([a, u] = t.tag()), !0 !== s || u != x.EndGroup); ) {
                const n = o.fields.find(a);
                if (n) W(e, t, n, u, r);
                else {
                  const n = t.skip(u, a);
                  r.readUnknownFields && this.onUnknownField(e, a, u, n);
                }
              }
              if (s && (u != x.EndGroup || a !== n)) throw new Error("invalid end group tag");
            },
            readField: W,
            writeMessage(e, t, n) {
              const r = e.getType();
              for (const s of r.fields.byNumber())
                if (k(s, e)) Z(s, s.oneof ? e[s.oneof.localName].value : e[s.localName], t, n);
                else if (s.req)
                  throw new Error(
                    `cannot encode field ${r.typeName}.${s.name} to binary: required field not set`,
                  );
              return (n.writeUnknownFields && this.writeUnknownFields(e, t), t);
            },
            writeField(e, t, n, r) {
              void 0 !== t && Z(e, t, n, r);
            },
          },
          util: Object.assign(
            Object.assign(
              {},
              {
                setEnumType: i,
                initPartial(e, t) {
                  if (void 0 === e) return;
                  const n = t.getType();
                  for (const r of n.fields.byMember()) {
                    const n = r.localName,
                      s = t,
                      o = e;
                    if (null != o[n])
                      switch (r.kind) {
                        case "oneof":
                          const e = o[n].case;
                          if (void 0 === e) continue;
                          const t = r.findField(e);
                          let i = o[n].value;
                          (t && "message" == t.kind && !(0, I.K)(i, t.T)
                            ? (i = new t.T(i))
                            : t && "scalar" === t.kind && t.T === c.BYTES && (i = ne(i)),
                            (s[n] = { case: e, value: i }));
                          break;
                        case "scalar":
                        case "enum":
                          let a = o[n];
                          (r.T === c.BYTES && (a = r.repeated ? a.map(ne) : ne(a)), (s[n] = a));
                          break;
                        case "map":
                          switch (r.V.kind) {
                            case "scalar":
                            case "enum":
                              if (r.V.T === c.BYTES)
                                for (const [e, t] of Object.entries(o[n])) s[n][e] = ne(t);
                              else Object.assign(s[n], o[n]);
                              break;
                            case "message":
                              const e = r.V.T;
                              for (const t of Object.keys(o[n])) {
                                let r = o[n][t];
                                (e.fieldWrapper || (r = new e(r)), (s[n][t] = r));
                              }
                          }
                          break;
                        case "message":
                          const u = r.T;
                          if (r.repeated) s[n] = o[n].map((e) => ((0, I.K)(e, u) ? e : new u(e)));
                          else {
                            const e = o[n];
                            u.fieldWrapper
                              ? "google.protobuf.BytesValue" === u.typeName
                                ? (s[n] = ne(e))
                                : (s[n] = e)
                              : (s[n] = (0, I.K)(e, u) ? e : new u(e));
                          }
                      }
                  }
                },
                equals: (e, t, n) =>
                  t === n ||
                  (!(!t || !n) &&
                    e.fields.byMember().every((e) => {
                      const r = t[e.localName],
                        s = n[e.localName];
                      if (e.repeated) {
                        if (r.length !== s.length) return !1;
                        switch (e.kind) {
                          case "message":
                            return r.every((t, n) => e.T.equals(t, s[n]));
                          case "scalar":
                            return r.every((t, n) => b(e.T, t, s[n]));
                          case "enum":
                            return r.every((e, t) => b(c.INT32, e, s[t]));
                        }
                        throw new Error(`repeated cannot contain ${e.kind}`);
                      }
                      switch (e.kind) {
                        case "message":
                          let t = r,
                            n = s;
                          return (
                            e.T.fieldWrapper &&
                              (void 0 === t || (0, I.K)(t) || (t = e.T.fieldWrapper.wrapField(t)),
                              void 0 === n || (0, I.K)(n) || (n = e.T.fieldWrapper.wrapField(n))),
                            e.T.equals(t, n)
                          );
                        case "enum":
                          return b(c.INT32, r, s);
                        case "scalar":
                          return b(e.T, r, s);
                        case "oneof":
                          if (r.case !== s.case) return !1;
                          const o = e.findField(r.case);
                          if (void 0 === o) return !0;
                          switch (o.kind) {
                            case "message":
                              return o.T.equals(r.value, s.value);
                            case "enum":
                              return b(c.INT32, r.value, s.value);
                            case "scalar":
                              return b(o.T, r.value, s.value);
                          }
                          throw new Error(`oneof cannot contain ${o.kind}`);
                        case "map":
                          const i = Object.keys(r).concat(Object.keys(s));
                          switch (e.V.kind) {
                            case "message":
                              const t = e.V.T;
                              return i.every((e) => t.equals(r[e], s[e]));
                            case "enum":
                              return i.every((e) => b(c.INT32, r[e], s[e]));
                            case "scalar":
                              const n = e.V.T;
                              return i.every((e) => b(n, r[e], s[e]));
                          }
                      }
                    })),
                clone(e) {
                  const t = e.getType(),
                    n = new t(),
                    r = n;
                  for (const n of t.fields.byMember()) {
                    const t = e[n.localName];
                    let s;
                    if (n.repeated) s = t.map(te);
                    else if ("map" == n.kind) {
                      s = r[n.localName];
                      for (const [e, n] of Object.entries(t)) s[e] = te(n);
                    } else
                      s =
                        "oneof" == n.kind
                          ? n.findField(t.case)
                            ? { case: t.case, value: te(t.value) }
                            : { case: void 0 }
                          : te(t);
                    r[n.localName] = s;
                  }
                  for (const n of t.runtime.bin.listUnknownFields(e))
                    t.runtime.bin.onUnknownField(r, n.no, n.wireType, n.data);
                  return n;
                },
              },
            ),
            { newFieldList: me, initFields: pe },
          ),
          makeMessageType(e, t, n) {
            return (function (e, t, n, r) {
              var s;
              const o =
                  null !== (s = null == r ? void 0 : r.localName) && void 0 !== s
                    ? s
                    : t.substring(t.lastIndexOf(".") + 1),
                i = {
                  [o]: function (t) {
                    (e.util.initFields(this), e.util.initPartial(t, this));
                  },
                }[o];
              return (
                Object.setPrototypeOf(i.prototype, new l.Q()),
                Object.assign(i, {
                  runtime: e,
                  typeName: t,
                  fields: e.util.newFieldList(n),
                  fromBinary: (e, t) => new i().fromBinary(e, t),
                  fromJson: (e, t) => new i().fromJson(e, t),
                  fromJsonString: (e, t) => new i().fromJsonString(e, t),
                  equals: (t, n) => e.util.equals(i, t, n),
                }),
                i
              );
            })(this, e, t, n);
          },
          makeEnum: function (e, t, n) {
            const r = {};
            for (const e of t) {
              const t = u(e);
              ((r[t.localName] = t.no), (r[t.no] = t.localName));
            }
            return (i(r, e, t, n), r);
          },
          makeEnumType: a,
          getEnumType: function (e) {
            const t = (function (e) {
              const t = e[s];
              if (t) return t;
              const n = o.get(e);
              if (!n) return;
              const r = a(
                n.typeName,
                n.values.map((t) => ({ no: t.no, name: t.name, localName: e[t.no] })),
                n.opt,
              );
              return ((e[s] = r), o.delete(e), r);
            })(e);
            return ((0, r.vA)(t, "missing enum type on enum object"), t);
          },
          makeExtension(e, t, n) {
            return (function (e, t, n, r) {
              let s;
              return {
                typeName: t,
                extendee: n,
                get field() {
                  if (!s) {
                    const n = "function" == typeof r ? r() : r;
                    ((n.name = t.split(".").pop()),
                      (n.jsonName = `[${t}]`),
                      (s = e.util.newFieldList([n]).list()[0]));
                  }
                  return s;
                },
                runtime: e,
              };
            })(this, e, t, n);
          },
        });
      var me, pe;
    },
  }));
